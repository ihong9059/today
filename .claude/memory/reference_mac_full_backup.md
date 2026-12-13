---
name: reference_mac_full_backup
description: "C:\\todo 전체 → mac USB SSD 풀/증분 백업 시스템 (G: /backup skill과 별개)"
metadata: 
  node_type: memory
  type: reference
  originSessionId: c80c1e37-eff0-4730-abf5-940e95cec56f
---

Windows PC `C:\todo` 전체를 mac의 **USB SSD로 백업**하는 시스템. `C:\todo\today\백업복구\`에 스크립트·복구 메타 소재. (주의: 외장 G: `UTTEC_SSD` + `/backup` skill = today·wishketProject만 담는 **별개** 시스템 → [[reference_uttec_ssd_backup]])

**필수 사실 (오늘 사고로 확인):**
- 백업 SSD = mac `sda1`, 119GB, **라벨 `backup-ssd`**, ext4. mac에 연결돼 있어도 **자주 unmount 상태** → `/mnt/backup-ssd`가 빈 폴더(내장 nvme)로 보임. 백업 전 반드시 `sudo mount /dev/disk/by-label/backup-ssd /mnt/backup-ssd`. 신규 smart 스크립트는 이 마운트를 **자동 수행**.
- 데이터 경로: `/mnt/backup-ssd/pc-backup/`. 구 스냅샷 `myhome-lenovo-20261114`(폴더 49 + home-claude 201M, 11/16 완료) 보존. 신규 증분 세트 = `myhome-lenovo-rolling/`.
- mac 접속: **직결 이더넷 `uttec@169.254.225.107`** 우선 → Tailscale `uttec@100.90.158.36`(~0.7MB/s) 폴백. (구 `192.168.0.12`는 틀린 IP였음 — mac WiFi는 .7, 2026-12-13 스크립트에서 169.254.225.107로 교체.)
- **mac 직결 이더넷 설정 (2026-12-13 복원) 🔌**: mac 유선 포트=`ens9`. mac은 NetworkManager 관리라 `sudo ip addr add`가 자동 삭제됨 → **NM 영구 프로파일 필수**: `sudo nmcli con add type ethernet ifname ens9 con-name direct-pc ipv4.method manual ipv4.addresses 169.254.225.107/16 ipv6.method ignore && sudo nmcli con up direct-pc`. PC 측 이더넷 9(Realtek USB GbE)=169.254.225.106/16 APIPA(관리자 권한 없어 고정 못 함 — 재부팅 시 바뀔 수 있음; 영구 고정하려면 관리자 PS `New-NetIPAddress -InterfaceAlias "이더넷 9" -IPAddress 10.0.0.1 -PrefixLength 24` 후 mac·스크립트도 10.0.0.x로). 단일스트림 ~50MB/s, 실데이터(소파일)는 ~3~15MB/s.
- Git Bash 전용 (PowerShell = 바이너리 파이프 깨짐). Windows엔 rsync 없음, **GNU tar 1.35**로 증분.

**스크립트 (2026-12-12 신설):**
- `run-backup-smart.sh` ⭐ — GNU tar `--listed-incremental`(.snar) **파일 단위 증분**. 첫 실행=전 폴더 L0 풀 백업, 이후=변경 파일만. 신규 최상위 폴더 자동 편입. 크래시 안전(.snar.tmp→업로드 성공 시 승격). `--full`=베이스라인 재생성. 체인: `archives/<folder>/<실행시각>.tar.gz`.
- `restore-smart.sh` — 폴더별 체인을 실행시각 오름차순 순차 추출(`tar --incremental`).
- 구 `run-backup-to-mac.sh` = 폴더 단위 통째 SKIP(내부 변경 미반영) → smart로 대체. junction은 `tar-excludes.txt` 제외 후 `restore-junctions.ps1`로 재생성.

**운영:** 사용자 원칙 = 풀 백업(B)을 사무실 LAN에서 밤샘이 아닌 고속 실행. 매 사무실 /work-start 시 백업을 최우선 할일로. 이후 재실행은 증분이라 안 바뀐 ~45폴더는 수 KB만 전송.

**2026-12-13 첫 풀 백업 + 증분 실증 완료 ✅**: `myhome-lenovo-rolling` 세트 — 1회차 풀(54폴더 43G, ~1h45m) + 2회차 증분 검증(today 14G→11M, 변경없는 폴더 4~8K, 신규 psp vault 자동 L0 236K 편입). gzip -t·폴더 대조(로컬 52 = SSD 전부) PASS. **병목 = `today/.git`(5.3G) 매회 재스캔** — tar-excludes에 `.git` 없어 포함됨. .git은 GitHub origin에 있어 제외 가능(사용자 결정 대기). 신규 폴더는 생성이 백업 시작보다 늦으면 그 회차엔 빠지고 **다음 회차에 자동 편입**됨(psp가 실례 — 06:59 백업 시작 후 07:20 생성 → 2회차에 포착).
