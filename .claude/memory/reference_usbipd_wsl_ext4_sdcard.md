---
name: usbipd-wsl-ext4-sdcard
description: "USB 리더의 SD카드 ext4(rootfs)를 Windows에서 판독하는 SOP — wsl --mount 불가, usbipd-win attach가 정답"
metadata: 
  node_type: memory
  type: reference
  originSessionId: b32565a9-03ba-4a2e-b080-09e2cc6bcfe1
---

**USB 카드리더 SD의 Linux 파티션(ext4) 판독 SOP** (2026-12-25 my-rpi4 진단에서 확립):

1. `wsl --mount \\.\PHYSICALDRIVEn` 은 USB 카드리더에서 **ERROR_INVALID_DRIVE로 실패** (removable 디스크 Hyper-V attach 불가 — 알려진 제약)
2. 정답 = **usbipd-win** (`C:\Program Files\usbipd-win\usbipd.exe`, v5.3.0 설치됨. winget 없는 PC라 GitHub MSI 직설치):
   - 관리자: `usbipd bind --force --busid 7-4` (이 PC는 **UsbDk 필터 존재 → --force 필수**, busid는 `usbipd list`에서 확인)
   - `usbipd attach --wsl --busid 7-4` (WSL 인스턴스 하나 실행 중이어야 함: `wsl -e sh -c "sleep 600"` 백그라운드)
   - WSL에서 `lsblk` → `mount -o ro /dev/sdX2 /mnt/sd` → 자유 판독 (journalctl -D, NM 프로파일, lease 등)
   - 복원: `umount` → `usbipd detach` → 관리자 `usbipd unbind` → E: 재등장
3. 복원 후 Windows가 "스캔하여 수정하시겠습니까?" 물으면 **"스캔 없이 계속"** (더티비트 흔적일 뿐, chkdsk가 Pi 부트 파티션 건드리면 FOUND.000 부작용 위험)
4. RPi 포렌식 체크포인트: NM lease 파일 mtime(DHCP 이력), `/var/lib/systemd/timesync/clock` mtime(마지막 가동 시각), cloud-init-output.log(부팅 횟수·eth0 상태), `/var/lib/tailscale/tailscaled.state`(노드 정체)

관련: [[my-rpi4]], [[rpi-ics-dhcp-setup]]
