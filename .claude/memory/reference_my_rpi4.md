---
name: my-rpi4
description: "my-rpi4 (RPi4) — 2026-12-25 재설치, uttec/uttec, Tailscale 현 IP 100.125.222.49 (.18 변경 미적용), 회사망 uttec1"
metadata: 
  node_type: memory
  type: reference
  originSessionId: b32565a9-03ba-4a2e-b080-09e2cc6bcfe1
---

**my-rpi4** = RPi4 (MAC eth0 `dc:a6:32:7a:b7:ad` / wlan0 `...ae`):

- 2026-12-25 **RPi OS Lite(no desktop) 재설치**. 계정 `uttec` / pw `uttec`, 이 PC 공개키(id_ed25519) 등록 → 키 인증 가능
- Tailscale 1.106.6, 노드명 `my-rpi4`. ⚠️ **현 IP = 100.125.222.49** — 12/25 admin console에서 100.79.131.18로 변경 시도했으나 **미적용 확인**(12/25 08시경 재검증: tailnet에 .18 보유 노드 없음). 사용자 재적용 또는 .49 유지 결정 대기
- 🚨 **함정: `ping 100.79.131.18` 응답 ≠ my-rpi4**. 100.64/10은 ISP CGNAT 대역과 겹침 — tailnet에 해당 IP 노드가 없으면 패킷이 외부로 나가 CGNAT 장비가 응답할 수 있음(TTL 51·지연 편차·패킷로스가 단서). 검증은 반드시 `tailscale status`/`tailscale ping`으로
- 회사망: WiFi `uttec1`(pw a123456789, 공유기 192.168.1.1) + 유선 DHCP. 12/25 당시 eth0=192.168.1.32·wlan0=192.168.1.33
- 🚨 **교훈: "ethernet LED 무점멸 + tailscale offline" = 부팅 불발 증상이었음. 원인 = USB 전원 케이블 불량** (사용자 확정). Pi 네트워크 진단 전에 PWR/ACT LED·전원부터 — 정상 작동 장비(livecow 등)와 어댑터 교체 테스트가 최速 변인 분리
- 구 카드(12/20까지 집에서 5일 연속 가동)의 WiFi 프로파일: AP 모드 `uttecRpi4`(priority 100) 구성이었음 — 교실 네트워크 SOP 계열. 재설치로 소멸

관련: [[usbipd-wsl-ext4-sdcard]], [[rpi-ics-dhcp-setup]]
