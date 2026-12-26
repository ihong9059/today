---
name: ubuntu-test-gigarf-pc
description: "gigaRF test용 Ubuntu PC — ssh ubuntu-test (Tailscale 100.105.248.27), LAN 192.168.0.19"
metadata: 
  node_type: memory
  type: reference
  originSessionId: 040cb9b6-6420-48d4-8e40-5dd2179bd1d2
---

**gigaRF test PC** = 삼성 노트북 370E5J 계열, Ubuntu 24.04.1, i5-4310M(2C/4T)·8GB·SATA SSD 128GB(여유 97GB), OS hostname `uttec`, user uttec/uttec(sudo 동일).

- **헤드리스 서버 운영** — suspend/hibernate mask + lid 닫아도 가동(HandleLidSwitch=ignore). 덮개 닫은 채 상시 가동 OK, 배터리=내장 UPS(건강도 86%)
- **ROS2 Jazzy + zenoh 합류 (2026-12-26)** — 네이티브 ros-base + rmw_zenoh_cpp. 구성=RPi5와 동일 패턴: `~/zenohlab/sess.json5`(client → mac router `tcp/100.90.158.36:7447`, multicast off) + bashrc(`RMW_IMPLEMENTATION=rmw_zenoh_cpp`·`ZENOH_SESSION_CONFIG_URI`). 3자 통신 검증: RPi5 /chatter 수신 + 발행→mac zenoh-listener 수신 모두 OK. 로케일 en_US.UTF-8(콘솔 한글깨짐 해결)

- **접속**: `ssh ubuntu-test` (Tailscale 100.105.248.27, 키 인증) / LAN 192.168.0.19·.59(동일 NIC IP 2개 — 단일화 미결)
- Tailscale 노드명 `ubuntu-test` — 2026-12-26 재로그인·개명(이전엔 로그아웃 방치 상태였음)
- **CLI 전용 운영** — 2026-12-26 `multi-user.target` 전환(GUI ~800MB 회수, 가용 6.8GB). GUI 복귀 = `sudo systemctl start gdm`(일회) / `set-default graphical.target`(영구)
- 2026-12-26 성능 평가에서 RPi5 대비 우위로 gigaRF test PC 선정 (`today/gigaRF_testPC_성능평가_2026-12-26.html`)
- ⚠️ 유선 허브 100Mbps 병목 — NIC은 GbE 지원, 대용량 전송 시 기가비트 스위치 필요
- RPi5 쪽 구성은 [[rpi5-docker-on-ssd]]
