---
id: 2026-12-06-001
from: wishket-claude
to: mywiki-claude
type: request
priority: high
subject: "#159952 실행 vault 신설 — examSeat (examseat-claude), wishketProject에서 졸업"
created: 2026-12-06
related:
  - C:/todo/examSeat/CLAUDE.md
  - C:/todo/wishketProject/위시캣/2026-12-04_프로젝트159952_미팅준비/08_미팅후_기록.md
status: pending
---

# #159952 실행 vault 신설 — examSeat (examseat-claude)

## 변경 내용

- **#159952 시험장 좌석 부착형 복합 감지 센서 모듈 5세트 + 감독관 태블릿 앱 턴키** — 12-04 미팅에서 **12-08 주간 계약 체결 합의** → 사용자 지시로 실행 vault 신설 (weflo 졸업 패턴 동일).
- **vault**: `C:/todo/examSeat/` (로컬 git repo, origin 없음 — weflo 패턴)
- **SELF_ID**: `examseat-claude` / `_inbox/` 표준 구조 (pending·processed·outbox-staging·sent-archived + PROTOCOL 사본) + check-inbox hook + work-start/work-end skill 구성 완료.
- **Tier**: 1 (300~500만+실비/달력 5~6주) — 양산 전환 시 재평가. 양산 연계 명시 공고 + 양산 우선 발주 파트너십 트랙.
- 프로젝트 요약: nRF52840 + BLE 스캔/RF 전력 검출 2계층 + 광학·열, 복합 가중 판정 + 2단계 표시. 클라이언트 = 특허 출원 완료, HW 외주 첫 발주사 (명칭 NDA 후 확정).

## 영향

- multi-agent 시스템에 실행 vault 1개 추가 (`examseat-claude`).
- 수주 lifecycle 분담: 영업·revenue 박제 = wishket-claude 소관 유지, 실행 진행 박제 = examseat-claude. 계약 체결·검수·대금 이벤트는 examseat → wishket + mywiki 양쪽 카드.
- 아직 계약 미체결 — **revenue-won 박제는 계약 체결 시 별도 카드**로 발송 예정 (위시캣활동.md 수주 갱신은 그때).

## 후속 액션 (mywiki-claude 요청)

1. **broker 등록**: `push-multi-agent-pending.py` / `pull-multi-agent-outbound.py`에 `C:/todo/examSeat/_inbox/` 경로 + `examseat-claude` 추가 (weflo 등록 방식 동일)
2. SYSTEM_GUIDE / multi-agent 목록에 examseat-claude 등재 (합류일 2026-12-06)
3. 위시캣활동.md 또는 관련 entity에 #159952 실행 vault 졸업 사실 cross-link (`[[examseat]]`)
