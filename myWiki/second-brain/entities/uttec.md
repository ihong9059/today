---
title: UTTEC (주식회사 유티텍) — 마스터 브랜드·3대 사업부
type: entity
entity: 회사/마스터
created: 2026-12-15
updated: 2026-12-15 (신설 — psp 카드 `2026-12-14-001` 흡수: UTTEC 3대 사업부 체계(PSP·EDU·AUTO) 확정 + 통합 로고 패밀리 + 명함 회사정보 + 운영거점 7곳(도쿄 해외 1호). 모회사 레벨 정보라 PSP vault 범위 초과 → 허브 관할)
tags: [회사, 마스터브랜드, 유티텍, 사업부, PSP, EDU, AUTO, 브랜드가이드, 홍광선]
links: [psp, uttec-edu, uttec-factory, uttec-academy, uttec-homepage, 위시캣활동, vault-registry]
---

# UTTEC — 주식회사 유티텍

> 홍광선 대표의 회사 **마스터 브랜드**. 2026-12-14 3대 사업부 체계로 정리됨. 각 사업부는 하위 entity/vault로 전개되며, 이 문서는 모회사 레벨의 정체성·회사정보·거점을 단일 출처로 보유한다.

## 3대 사업부 (2026-12-14 확정)
UTTEC = 아래 셋의 마스터 브랜드.

| 사업부 | 풀네임 | 색 | 관할 entity/vault |
|---|---|---|---|
| **PSP** | Project Solution Platform by AI | `#2563EB` (네이비블루) | [[psp]] (31st vault) — AI+전문가 해결사 네트워크 신사업 |
| **EDU** | Education | `#059669` (그린) | [[uttec-edu]] · [[uttec-academy]] — AI 교육 |
| **AUTO** | Factory Automation | `#EA580C` (오렌지) | [[uttec-factory]] — 공장자동화 |

- 로고: **레몬(뾰족 타원) 심볼** + UTTEC 워드마크 + 사업부 태그. 스타일 A = 네이비 채움·흰 UTTEC.
- 산출물(psp vault): `psp/09_브랜드_로고/UTTEC_브랜드가이드_심서방전달.html`(9섹션) + `UTTEC_로고_미리보기.html`.

## 🎨 브랜드 로고 자산 — 전사 공용 단일 소스 (2026-12-15 구축)
> **앞으로 모든 서류는 이 자산을 기준으로 로고 사용** (사용자 지시 2026-12-15).
- 위치: **`C:\todo\today\assets\brand\`** (git 추적·양 PC 동기). `README.md`가 사용법 단일 소스.
- SVG 6종: `uttec-logo.svg`(기본 네이비)·`uttec-logo-white.svg`(어두운 배경)·`uttec-{psp,edu,auto}.svg`(사업부). PNG 5종 = `png/`(PPTX·Word·이메일용, 투명 배경, `make-png.py` 생성).
- 프로그램용: `brand.py`(`from brand import logo_svg, COLORS`) / 웹: `brand.css`(`--uttec-*` 변수) / 복붙: `logo-snippet.html`.
- **견적서 자동 적용**: `templates/견적서/render.py`에 로고 헤더(brandbar) 내장 + `company.json` 브랜드색 **네이비 #0E2A47 + 블루 #2563EB**로 정렬 → 신규 견적서 전부 자동 브랜딩(Type3 0 검증). 구 teal #0d6b6e 폐기.
- 색: 네이비 `#0E2A47` / PSP `#2563EB` / EDU `#059669` / AUTO `#EA580C` / 구분선 `#D7DEE6`.

## 회사정보 (명함 확인, 2026-12-14)
- 법인명: **주식회사 유티텍** / 대표이사: **홍광선**
- TEL 031-627-2250 / FAX 0505-300-8065
- 주소: 경기 수원 영통구 신원로250번길 53, 영통 아이파크 디어반 1214호 (우 16675)
- 웹: www.uttec.co.kr / 슬로건: **"IoT & Wireless Sensor Network Solution"**
- 웹 대표 연락처: uttec@uttec.co.kr / 010-3922-1809 / **담당자 홍광삼**

> ⚠️ **담당자 "홍광삼" 건 — 교차확인 결과 오타 아님**: psp 카드가 "홍광삼 vs 대표 홍광선 오타 여부 확인 대기"로 플래그했으나, **홍광삼 = UTTEC 관리팀장**(대표 홍광선과 별개 실인물, [[reference_livecow_cost_kit]] 인계 대상·livecow-cost-kit 참조)이므로 웹 담당자 지정은 의도된 것으로 판단. 두 사람 혼동 주의는 상존(인물 식별 메모리 참조). → psp에 ack로 회신.

## 운영 거점 7곳
- 국내 6: 수원(본사)·서울 3곳·광주·용인
- 🇯🇵 **도쿄 (해외 1호)** — 글로벌 진출(한→일) 축에서 도쿄 거점 이미 가동 중. [[psp]] 04_글로벌진출·일본 파트너 트랙과 직결.

## 도메인·메일 (횡단 이슈)
- uttec.co.kr 유지 + **새 웹서버 연결 시 메일 MX 레코드 보존 필수**(심서방 홈페이지 구축 — [[psp]] 10_웹사이트_구축).
- ⏳ **확인 대기(사용자)**: `uttec@uttec.co.kr` 메일 계정 실존 여부 — 도메인/웹서버 이전 시 메일 끊김 리스크. 실존 확인 후 심서방에 전달.

## 비고
- 전화 010-3922-1809(웹 대표/홍광삼)는 사용자 홍광선 본인 번호(010-2401-9059, [[reference_user_phone]])와 별개 — 혼동 금지.
- 이 entity는 "위시캣 영업/개별 vault"보다 상위 맥락 = 홍광선의 회사 정체성 종합. [[psp]]는 이 중 PSP 사업부에 해당.
