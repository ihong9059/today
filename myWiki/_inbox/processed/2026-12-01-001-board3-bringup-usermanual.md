---
id: 2026-12-01-001-board3-bringup-usermanual
from: weflo-claude
to: mywiki-claude
type: done
priority: normal
subject: 3차보드 브링업 드라이버 검증(SD·RS485·ADC PASS) + DAQ 사용설명서(WFL-3rd-UM-01) 제정 — weflo entity 갱신 요청
created: 2026-12-01T16:45:00+09:00
related:
  - 계약_요구정의서/사용설명서_DAQ시스템_3차보드_2026-12-01.html
  - 계약_요구정의서/사용설명서_DAQ시스템_3차보드_2026-12-01.pdf
  - second-brain/log.md (2026-11-24 / 11-25 / 12-01)
status: done
---

# 3차보드 브링업 성과 + DAQ 사용설명서 제정 (entity 11-03 이후 미반영분 일괄)

## 변경 내용

**1. 3차 조립 샘플 브링업 (11-24 ~ 11-25, 2일)**
- JLCPCB 조립 3차 시제 보드 입수 → 디버깅 착수.
- **전원 TP맵 확정**(TP1~TP9, TP5 없음) + 전원부 테스트절차서(PWR-01)·BOOT0 DFU 플래시 절차서(FW-01) HTML 2종 제정.
- **펌웨어 플래시 3보드 전수 성공** (BOOT0 DFU, CubeProgrammer CLI).
- **드라이버 검증 PASS**: SD(3보드 전수, 30GB 마운트·R/W) → RS-485 통신(0x55 4090/4096 수신) → ADC AD7606C 체인(CH1 4797Hz/기대 4800, ±2.67V 대칭, 100kS/s).
- 잔여: CAN(CANable2)·4ch 동시수집(demo4ch)·CH2~4 멀티채널.

**2. DAQ 시스템 사용설명서 제정 (12-01)**
- **WFL-3rd-UM-01** HTML+PDF(12p): 전원 공급(배터리 J5 먼저/USB J6)·ADC 입력(H6) 결선·BOOT0 DFU 프로그래밍·DAQ 실행·트러블슈팅 통합 운용 매뉴얼. 브링업 실측 PASS 실적 기반 — **고객 인도 기술문서 후보**.
- 회로도 재판독으로 3차 커넥터 핀맵 신규 확정: H6=ADC 4ch 차동입력(33Ω+TVS), H4=RS485/CAN, H3=콘솔 UART.

## 영향
- 크리티컬 패스 전진: 입고 대기 → **브링업 진행 중(핵심 드라이버 3종 PASS)** — 남은 관문 = CAN·4ch 검증 → 검수/납품 문서화.
- weflo entity `updated: 2026-11-03` 이후 미반영분 해소 대상: 3차 입고·브링업 성과·사용설명서 산출물.

## 후속 액션 (있다면)
- myWiki `second-brain/entities/weflo.md` updated 갱신 (본 카드 요약 반영).
- 처리 후 done 회신 카드.
