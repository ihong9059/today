---
name: rpi5-docker-on-ssd
description: RPi5(192.168.0.32) Docker를 UTTEC_SSD ext4 이미지로 이전 + UAS 부팅 열거 실패 → usb-storage quirk 영구 등록 SOP
metadata: 
  node_type: memory
  type: reference
  originSessionId: 040cb9b6-6420-48d4-8e40-5dd2179bd1d2
---

**RPi5** (hostname `uttec`, LAN 192.168.0.32/.33, Tailscale=uttecRpi5 100.79.180.64, Debian 13, 8GB): gigaRF 검토 중 SD 98% 포화 발견 → 2026-12-26 Docker 전체를 SSD로 이전.

**구성** (fstab 체인, 전부 `nofail`):
1. `UUID=DAC2-528E /mnt/ssd exfat` — UTTEC_SSD 1TB ([[UTTEC_SSD 외장 disk + /backup skill]], 백업 디스크에서 이전됨)
2. `/mnt/ssd/dev_ext4.img /mnt/dev ext4 loop` — 100GB 이미지 (9/7 idaenc dev SDK용 기존재: esp/ncs/zephyr)
3. `/mnt/dev/docker → /var/lib/docker` bind + containerd 동일 — 컨테이너: monitor 3종 + zenoh-talker (전부 `unless-stopped`)

**🚨 UAS 부팅 열거 함정** (3회 재부팅으로 확정):
- SanDisk Portable SSD(0781:55b0)는 **부팅 시 UAS 열거가 실패** (uas_eh_abort 반복, mount D-state hang, 케이블/전원 무관) — 핫플러그는 정상이라 110일 가동 중엔 은폐됨
- 해결 = `/boot/firmware/cmdline.txt`에 `usb-storage.quirks=0781:55b0:u` 영구 등록 (완료). USB2 연결이라 성능 손실 없음
- 재부팅 검증 통과: 마운트 체인 4단계 + 컨테이너 4/4 자동기동 + I/O 에러 0

**결과**: SD 98%(690MB) → 55%(13GB 여유). npm/캐시 3.1GB 삭제 + Docker 8.5GB 이전.

**주의**: SSD 분리 시 Docker 데이터 접근 불가(컨테이너 전멸) — nofail이라 부팅은 됨.

**USB 3.0 전환 완료 (2026-12-27)**: SS 케이블로 교체 → **USB 3.0 SuperSpeed(5000Mbps) 링크 negotiation 성공**, 순차 읽기 ~40MB/s → **244~260MB/s**(약 6배). dmesg `new SuperSpeed USB ... bcdDevice=3.05`. quirk `0781:55b0:u` 유지(여전히 usb-storage BOT, UAS는 무시 — 부팅 열거 안정성 우선). ⚠️ 케이블 핫스왑 시 SSD 재열거(sda→sdb)로 /mnt/ssd 스테일 마운트 + Docker ext4 저널 abort 발생 → **재부팅으로 클린 복구**(fstab 체인 nofail 재마운트 + 컨테이너 unless-stopped 자동기동 + USB3 링크 재협상, 전부 검증 통과).
