---
name: my-rpi4
description: "my-rpi4 (RPi4) — 2026-12-25 재설치, uttec/uttec, Tailscale 100.79.131.18 지정, 회사망 uttec1"
metadata: 
  node_type: memory
  type: reference
  originSessionId: b32565a9-03ba-4a2e-b080-09e2cc6bcfe1
---

**my-rpi4** = RPi4 (MAC eth0 `dc:a6:32:7a:b7:ad` / wlan0 `...ae`):

- 2026-12-25 **RPi OS Lite(no desktop) 재설치**. 계정 `uttec` / pw `uttec`, 이 PC 공개키(id_ed25519) 등록 → 키 인증 가능
- Tailscale 1.106.6, 노드명 `my-rpi4`. 사용자가 admin console에서 **IPv4를 기존 100.79.131.18로 변경** (신규 발급분 100.125.222.49에서 — 다음 가동 시 `ping 100.79.131.18` 재검증 필요)
- 회사망: WiFi `uttec1`(pw a123456789, 공유기 192.168.1.1) + 유선 DHCP. 12/25 당시 eth0=192.168.1.32·wlan0=192.168.1.33
- 🚨 **교훈: "ethernet LED 무점멸 + tailscale offline" = 부팅 불발 증상이었음. 원인 = USB 전원 케이블 불량** (사용자 확정). Pi 네트워크 진단 전에 PWR/ACT LED·전원부터 — 정상 작동 장비(livecow 등)와 어댑터 교체 테스트가 최速 변인 분리
- 구 카드(12/20까지 집에서 5일 연속 가동)의 WiFi 프로파일: AP 모드 `uttecRpi4`(priority 100) 구성이었음 — 교실 네트워크 SOP 계열. 재설치로 소멸

관련: [[usbipd-wsl-ext4-sdcard]], [[rpi-ics-dhcp-setup]]
