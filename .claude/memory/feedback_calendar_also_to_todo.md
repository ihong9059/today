---
name: feedback_calendar_also_to_todo
description: /일정(calendar) 스킬로 일정 등록 시 Notion Calendar뿐 아니라 할일(작업보고서+Notion)에도 함께 추가
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 1abc8aaf-caa5-47ae-a334-f9d155368b82
---

`/일정`(calendar) 스킬로 새 일정을 등록할 때는 **Notion Calendar(일정 DB) + 할일(작업보고서 "오늘 할일" 테이블 → Notion 오늘 할일)** 두 곳에 모두 추가한다.

**Why:** 일정을 캘린더에만 넣으면 할일 목록에서 누락되어 당일 체크 시 놓친다. 사용자가 단일 확인 지점(할일)에서 일정까지 보게 하려는 것. 2026-12-21 사용자 명시 지시.

**How to apply:** calendar 스킬 SKILL.md § 2.5에 절차 박제됨 — 작업보고서 "오늘 할일" 테이블 맨 아래 행 추가(출처=`일정`, 👤, 🗓️ 제목+날짜·시간·장소) → `python .claude/hooks/notion-sync.py`로 Notion 전파. 중복 제목+날짜 행은 추가 금지.

관련: [[feedback_todo_notion_sync]] (할일 Notion 단방향 sync 정책), [[reference_google_calendar_mcp]]

참고 — Notion Calendar 앱은 자체 저장소 없이 연결된 Google Calendar + "Notion 데이터베이스 추가"로 붙인 Notion DB를 표시. "📅 일정" DB(ID `82339590-e321-46ec-b62f-43746b265ef6`)를 Notion Calendar에 연결해야 일정 DB 등록분이 캘린더에 보임(2026-12-21 연결 완료).
