---
title: examSeat 졸업 — 실행 vault 분리의 2트랙 패턴 확정 + 더블 미팅 주간
type: thought
created: 2026-12-10
updated: 2026-12-10
tags: [실행vault, 졸업패턴, broker, examSeat, weflo, 더블미팅, 파이프라인수렴]
links: [examseat, weflo, vault-registry, 위시캣활동, ai-direction]
---

# examSeat 졸업 — 실행 vault 분리의 2트랙 패턴 확정

## 패턴: [사실 A] + [사실 B] → [판단 C]

- **A**: [[weflo]](#157235, 8/4) — 계약 후 본격 진행 시점에 wishket에서 졸업, SELF_ID 부여 + broker 합류. 이후 검수·납품까지 실행 전 과정을 자체 vault가 담당.
- **B**: [[examseat]](#159952, 12/6) — 계약 "합의" 신호 시점에 동일 구조로 신설(weflo 패턴 fork 명시), 12/10 broker 등록으로 합류 완결. 상세 lifecycle = [[위시캣활동]] § 2026-12-10, 등재 = [[vault-registry]] 30th.
- **C (판단)**: 실행 vault 분리에 **2트랙이 확정**됐다.
  1. **수주 전 골격 트랙** (plc-retrofit → idaenc → locker): 수주 불확실 단계. SELF_ID 미부여·broker 미합류·경량. 자료 인계와 NDA 격리가 목적.
  2. **졸업 트랙** (weflo → examSeat): 계약 신호 확정 단계. **즉시 full 셋업**(SELF_ID + _inbox 표준 + work-start/end + broker 양방향). 영업·revenue는 wishket 잔류, 실행 박제만 이관.
  - 골격 트랙 vault가 계약 확정되면 졸업 트랙으로 승격(idaenc가 다음 후보 — 이미 계약 체결·단계1 착수로 승격 조건 충족 상태).

## 운영 교훈 — broker 등록은 vault 신설과 동시에

examSeat는 신설(12/6)~등록(12/10) 4일간 outbox 카드가 **silent skip**되어 수동 배달 3건 발생. vault-registry 신설 동기였던 "n8n 라우팅 누락 한 달 silent 정체"의 경량 재연. **신설 체크리스트에서 broker 등록을 후속 작업이 아니라 신설 당일 항목으로** 당겨야 한다.

## 더블 미팅 주간 (12/11 #159952 + 12/12 #158606)

양산 파트너십 턴키(Tier 1→양산 재평가)와 방산 계측 SW(9,800만, Tier 3 경계)가 같은 주에 수주 직결 국면으로 동시 수렴. 둘 다 성사 시 2027-Q1 리소스 중첩(기존 감시: #158606·#159914·카시메기)에 examSeat 실행 5~6주가 추가 — **착수 일정 분산이 협상 항목**이 된다.
