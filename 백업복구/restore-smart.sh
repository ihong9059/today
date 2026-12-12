#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────
# run-backup-smart.sh 증분 체인 복원.  SSD가 붙은 머신(mac 또는 새PC)에서 실행.
#
#   사용:  bash restore-smart.sh <복원대상_디렉토리> [폴더이름]
#     예)  bash restore-smart.sh /tmp/restore            # 전체 복원
#          bash restore-smart.sh /tmp/restore gigaRF     # 특정 폴더만
#
#   원리: 폴더별 archives/<folder>/*.tar.gz 를 **파일명(실행시각) 오름차순**으로
#         순차 추출. 첫 아카이브=L0(풀), 이후=증분. GNU tar의 -G(--incremental)로
#         삭제분까지 정확히 재현. 순서가 핵심이므로 정렬 추출 필수.
#
#   복원 후: junction은 restore-junctions.ps1 (Windows)로 재생성.
# ──────────────────────────────────────────────────────────────────────────
set -u
TARGET="${1:?복원 대상 디렉토리를 지정하세요}"
ONLY="${2:-}"
SET=myhome-lenovo-rolling
BASE="$(cd "$(dirname "$0")" && pwd)"
# SSD 마운트 경로 자동 탐색 (스크립트가 SSD 사본에서 돌면 ../.. 가 세트 루트)
if [ -d "$BASE/archives" ]; then DEST="$BASE"; else DEST="/mnt/backup-ssd/pc-backup/$SET"; fi
[ -d "$DEST/archives" ] || { echo "❌ archives 없음: $DEST"; exit 1; }

mkdir -p "$TARGET"
echo "=== 복원  from=$DEST  to=$TARGET ==="
for fdir in "$DEST/archives"/*/ ; do
  name=$(basename "$fdir")
  [ -n "$ONLY" ] && [ "$name" != "$ONLY" ] && continue
  echo "▶ $name"
  # 실행시각(파일명) 오름차순 = L0 → 증분 순서
  for arc in $(ls "$fdir"*.tar.gz 2>/dev/null | sort); do
    echo "    + $(basename "$arc")"
    tar --incremental -xzf "$arc" -C "$TARGET" || echo "    ⚠️ 추출 경고: $arc"
  done
done
echo "=== 완료.  junction 재생성은 Windows에서 restore-junctions.ps1 실행 ==="
