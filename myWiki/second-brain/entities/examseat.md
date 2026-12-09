---
title: examSeat — 위시캣 #159952 시험장 좌석 센서 실행 vault
type: entity
created: 2026-12-10
updated: 2026-12-10 (신설 — _inbox 카드 3장 흡수(wishket `2026-12-06-001` + examseat `2026-12-06-002`·`2026-12-08-002`): vault 신설(12-06)·broker 등록 완료(12-10). 12/11(목) 클라이언트 미팅 예정, 위시캣 거래 이력 "2026.12/400만/계약 체결" 표기 확인 — revenue-won은 사용자 확정 선언 대기)
tags: [실행vault, 위시캣, 159952, 시험장, 좌석센서, nRF52840, BLE, RF검출, 태블릿앱, 턴키, Tier1, 양산파트너십, examseat-vault]
links: [위시캣활동, vault-registry, weflo, 양산제품, ai-direction]
---

# examSeat — 위시캣 #159952 실행 vault (30th)

## 한 줄 정의

위시캣 **#159952 시험장 좌석 부착형 복합 감지 센서 모듈 5세트 + 감독관 태블릿 앱 턴키**의 실행 vault. 12-04 미팅에서 12-08 주간 계약 체결 합의 → **wishketProject에서 졸업**(weflo 패턴 fork, 2026-12-06 신설).

## vault 정보

| 항목 | 값 |
|---|---|
| 위치 | `C:\todo\examSeat\` (로컬 git repo, origin 없음 — weflo 패턴) |
| SELF_ID | `examseat-claude` |
| 합류 | 2026-12-06 신설 → **2026-12-10 broker 양방향 등록 완료** |
| Tier | 1 (300~500만 + 부품 실비 / 달력 5~6주) — **양산 전환 시 재평가** |
| _inbox | 표준 구조(pending·processed·outbox-staging·sent-archived) + check-inbox hook + work-start/end skill |

## 프로젝트 요약

- **기술**: nRF52840 + BLE 스캔/RF 전력 검출 2계층 + 광학·열 감지, 복합 가중 판정 + 2단계 표시. 감독관 안드로이드 태블릿 1:N 무음 관제 앱.
- **클라이언트**: 특허 출원 완료, **HW 외주 첫 발주사**(명칭 NDA 후 확정). 전국 시험장 **양산 우선 발주 파트너십** 명시.
- **수주 의미**: 계약 체결 시 위시캣 수주 2건째(#153090 이후) — 상세 lifecycle은 [[위시캣활동]] § 2026-12-05 #159952.

## 수주 lifecycle 분담 (weflo 패턴 동일)

- **영업·revenue 박제** = wishket-claude 소관 유지 / **실행 진행 박제** = examseat-claude.
- 계약 체결·검수·대금 이벤트 = examseat → wishket + mywiki 양쪽 카드.
- **revenue-won 박제는 계약 체결 사용자 확정 선언 시 별도 카드** — 선반영 금지. (12-08 위시캣 거래 이력에 "2026.12 / 400만 / 계약 체결" 표기 확인됨, 사용자 확정 대기)

## 진행 상태 (2026-12-10 흡수 기준)

- 12-04 미팅 → 12-08 주간 계약 체결 합의 → 💰 **12/7 클라이언트 프로젝트 대금 위시캣 결제(에스크로 예치, 12/10 메일 확인)** → **12/11(목) 클라이언트 미팅 예정**.
- broker 등록(12-10): `pull-multi-agent-outbound.py` LOCAL_VAULTS + `push-multi-agent-pending.py` 라우팅에 examSeat 등재 — outbox 자동 sync 가동. (등록 전 발생분 카드는 수동 배달로 처리됨)

## 관련 페이지

- [[위시캣활동]] — #159952 영업 lifecycle (최단 수주 기록 2일)
- [[vault-registry]] — 30th 등재
- [[weflo]] — 실행 vault 졸업 패턴 선례 (21st)
