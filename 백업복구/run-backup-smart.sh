#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────
# 영리한(증분) PC 전체 백업 → mac USB SSD.  Git Bash 전용 (PowerShell 금지: 바이너리 파이프 깨짐)
#
#   사용:  bash run-backup-smart.sh            # 증분 백업 (변경된 파일만 전송)
#          bash run-backup-smart.sh --full     # 새 베이스라인(level-0) 강제 — snar 초기화 후 풀 백업
#
#   구PC 스크립트(run-backup-to-mac.sh)와 차이:
#     - 구: 폴더별 tar.gz 1개. 재실행 시 "완료 폴더 통째 SKIP" → 폴더 내부 변경은 영영 반영 안 됨.
#     - 신: GNU tar --listed-incremental(.snar)로 **파일 단위 증분**. 매 실행마다 바뀐 파일만
#           작은 증분 아카이브로 추가 전송. 안 바뀐 ~45개 폴더는 수 KB만 오감 → 느린 회선에서 큰 이득.
#
#   동작:
#     폴더별 체인 = archives/<folder>/<실행시각>.tar.gz  (첫 아카이브=L0 풀, 이후=증분)
#     + snar/<folder>.snar (증분 상태, 로컬 정본 + SSD 사본)
#     첫 실행 = 모든 폴더 L0 = 사실상 풀 백업(B). 이후 실행 = 자동 증분.
#     신규 최상위 폴더 = snar 없음 → 자동 L0(풀)로 편입.
#
#   크래시 안전: tar는 .snar.tmp에 쓰고, 업로드+gzip -t 무결성 통과 후에만 .snar로 승격.
#               업로드 실패 시 .snar 원복 → 다음 실행에서 해당 변경분 재시도(유실 없음).
#
#   복원: restore-smart.sh (폴더별 체인을 시각순으로 순차 추출). 새PC_복구가이드.html 참조.
# ──────────────────────────────────────────────────────────────────────────
set -u -o pipefail

FULL=0
[ "${1:-}" = "--full" ] && FULL=1

# ── mac 접속: 직결 이더넷(~50MB/s) 우선 → Tailscale(0.7MB/s) 폴백 ─────────────
# 직결 = mac ens9 169.254.225.107/16 (NM con 'direct-pc' 고정) ↔ PC 이더넷 9 169.254.225.106
MAC=uttec@169.254.225.107
if ssh -o ConnectTimeout=5 "$MAC" true 2>/dev/null; then
  echo "[회선] 직결 이더넷 ($MAC, ~50MB/s)"
else
  MAC=uttec@100.90.158.36
  echo "[회선] ⚠️ LAN 불통 → Tailscale 폴백 ($MAC, 느림)"
fi

SET=myhome-lenovo-rolling
DEST=/mnt/backup-ssd/pc-backup/$SET
HERE="$(cd "$(dirname "$0")" && pwd)"
RUN="$(date +%Y%m%d-%H%M%S)"
SNAR_LOCAL="$HERE/.snar"           # .snar 로컬 정본 (빠름). git에 안 올라가게 .gitignore 권장
mkdir -p "$SNAR_LOCAL"

# ── SSD 자동 마운트 (오늘 사고 재발 방지: SSD가 연결돼도 unmount면 내장디스크에 쓰일 뻔) ──
echo "[SSD] 마운트 확인/연결..."
ssh "$MAC" "mountpoint -q /mnt/backup-ssd || sudo mount /dev/disk/by-label/backup-ssd /mnt/backup-ssd 2>&1 || true"
if ! ssh "$MAC" "mountpoint -q /mnt/backup-ssd"; then
  echo "❌ backup-ssd 마운트 실패. SSD(라벨 backup-ssd) 연결 상태 확인 필요. 중단."; exit 1
fi
ssh "$MAC" "df -h /mnt/backup-ssd | tail -1"

# junction/raw·캐시 제외 목록 (todo/ 접두어 제거해 /c/todo 기준 상대경로로)
sed 's|^todo/||' "$HERE/tar-excludes.txt" > /tmp/tar-ex-rel.txt
ssh "$MAC" "mkdir -p '$DEST/snar' '$DEST/archives'"

# ── 원자적 업로드: stdin → .part → gzip -t 무결성 → mv ──────────────────────
upload() {  # upload <원격 상대경로>  ← stdin
  ssh "$MAC" "mkdir -p \"\$(dirname '$DEST/$1')\" && cat > '$DEST/$1.part' && gzip -t '$DEST/$1.part' && mv '$DEST/$1.part' '$DEST/$1'"
}

# ── 폴더 1개 증분 백업 (크래시 안전) ──────────────────────────────────────
backup_one() {  # backup_one <표시이름> <아카이브하위경로> <tar 인자...>
  local name="$1"; local sub="$2"; shift 2
  local snar="$SNAR_LOCAL/$name.snar"
  local tmp="$snar.tmp"
  local kind="증분"
  if [ "$FULL" = 1 ] || [ ! -f "$snar" ]; then rm -f "$snar"; kind="풀(L0)"; fi
  # 기존 snar를 tmp로 복사해 거기에만 기록 → 성공 시에만 정본 승격
  if [ -f "$snar" ]; then cp "$snar" "$tmp"; else rm -f "$tmp"; fi
  local out="archives/$sub/$RUN.tar.gz"
  if tar --listed-incremental="$tmp" --warning=no-file-changed -czf - "$@" | upload "$out"; then
    mv "$tmp" "$snar"
    scp -q "$snar" "$MAC:$DEST/snar/$name.snar"
    local sz; sz=$(ssh "$MAC" "du -h '$DEST/$out' | cut -f1")
    printf "  ✅ %-22s %-7s %s\n" "$name" "$kind" "$sz"
  else
    rm -f "$tmp"
    printf "  ❌ %-22s 실패(다음 실행에서 재시도)\n" "$name"
  fi
}

echo "=== 백업 시작  set=$SET  run=$RUN  mode=$([ $FULL = 1 ] && echo FULL || echo 증분) ==="
cd /c/todo

# ① 루트 낱개 파일 (Windows 예약어 'nul' 제외)
find . -maxdepth 1 -type f ! -name nul -print0 > /tmp/rootfiles.lst
backup_one "_rootfiles" "_rootfiles" --null --files-from=/tmp/rootfiles.lst

# ② 숨김 폴더 (.claude / .vscode)
backup_one "_dotdirs" "_dotdirs" .claude .vscode

# ③ 최상위 폴더별 (신규 폴더 자동 편입)
for d in */ ; do
  d=${d%/}
  backup_one "$d" "$d" --exclude-from=/tmp/tar-ex-rel.txt "$d"
done

# ④ 사용자 홈 (~/.claude / .claude.json / .ssh) — 대용량 캐시류 제외
cd ~
backup_one "home-claude" "home-claude" \
  --exclude='.claude/cache' --exclude='.claude/tmp' --exclude='.claude/debug' \
  --exclude='.claude/telemetry' --exclude='.claude/paste-cache' \
  --exclude='.claude/shell-snapshots' --exclude='.claude/downloads' \
  .claude .claude.json .ssh

# ⑤ 복구 메타 standalone 사본 (tar 없이 바로 열람·복원 스크립트)
scp -q "$HERE/restore-smart.sh" "$HERE/새PC_복구가이드.html" "$HERE/tar-excludes.txt" \
       "$HERE/junctions.json" "$HERE/restore-junctions.ps1" "$HERE/scan-junctions.py" \
       "$MAC:$DEST/" 2>/dev/null
scp -q -r "$HERE/env-meta" "$MAC:$DEST/" 2>/dev/null

# ⑥ 실행 로그 + 요약
ssh "$MAC" "echo '$RUN  mode=$([ $FULL = 1 ] && echo FULL || echo incr)' >> '$DEST/MANIFEST.txt'"
echo "=== 완료 요약 ==="
ssh "$MAC" "echo '아카이브 폴더수:' \$(ls '$DEST/archives' | wc -l); echo '세트 총량:' \$(du -sh '$DEST' | cut -f1); echo '최근 실행:'; tail -3 '$DEST/MANIFEST.txt'"
echo "DEST=$DEST"
