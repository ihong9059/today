---
title: PSP (Project Solution Platform by AI)
type: entity
entity: 사업/vault
created: 2026-12-13
updated: 2026-12-13
tags: [신사업, psp, 해결사네트워크, vault, broker]
links: [vault-registry, 위시캣활동, ai-direction]
classification: 극비
---

# PSP — Project Solution Platform by AI

> 홍광선 대표(UTTEC)의 전략 신사업. 전용 vault `C:\todo\psp`(psp-claude, 31st). **myWiki가 psp 진행을 관할·참조하는 entity** (상세 실행은 psp vault 소관, 여기엔 상태·결정·횡단이슈만 cascade).

## 정의
소기업의 복합기술 **다품종 소량생산** 과제를, 지역 **지부**가 현장 접수·해결하고 **본부(UTTEC)**가 AI·전문가로 심층 백업하며, 해결을 지식·인재로 축적하는 **복리형 해결사 네트워크**. 중개(위시캣·프리랜서 플랫폼)가 아니라 **해결 + 축적 + 육성**이 차별.

## 수익 3축 (사용자 확정)
① **프로젝트 개발비**(건별·주력) / ② **완성품 소량 생산·납품**(반복·UTTEC 양산역량=LTV축) / ③ **신규 지부 교육**(확장·프랜차이즈형).

## 확장 2축 (사용자 확정)
- **국가**: 한국 → 일본 → 베트남 → 인도네시아 → 중국 → 미국
- **분야**: 전기·전자(PCB·FW→PLC→공장자동화→계측→AI) → 기계(진동·분쇄) → 화학 (본진=PCB·펌웨어, 동심원 확장)

## 본부 = UTTEC
홍광선 대표(FW/SW·AI·영상·RTOS). **위시캣 영업 = 이 네트워크의 소싱 채널로 편입**. 기존 수주(weflo·examSeat·gigaRF·idaenc·livecow·binschans)가 ①개발·②양산의 실증 레퍼런스이자 첫 파이프라인.

## 실증 (실적 포트폴리오 2026)
2026 검토·지원 ~97건 → 미팅 ~15건 → 수주·실행 7건. 분야 1~5단계(전기·전자 전반)가 이미 실적으로 채워짐 = 분야 로드맵이 가동 중인 역량. 최대 단일 수주 9,800만(방산 계측). → psp `09_실적_포트폴리오/`.

## IP 전략
사업모델=영업비밀(극비), 기술 구현(AI 매칭 엔진·지식 자동변환)만 **BM 특허** 좁게 출원(KAMP·온디맨드 제조가 선행기술). 한국 우선출원→PCT. → psp `08_IP전략/특허전략.md`.

## 경쟁 지형
5축 전부 통합한 동일 사업자 없음(공백). 축별 강자=Gigster(SW 해결)·EnCata(HW 에이전시)·Xometry(양산)·**KAMP(한국 정부, 가장 근접: AI+전문가+교육)**. 해자=통합·복리·프랜차이즈. → psp `06_참고자료/경쟁사_비교평가.html`(living).

## 상태 (2026-12-13)
- vault 신설(12/13) → **standalone→broker 승격(12/13)**. 산출물 5종(개요서·사업계획서·경쟁비교·실적·IP) 극비 HTML/MD.
- **사용자 결정 6건 대기**: 법인주체·투자규모·파일럿지역·수익분배율·지부모델·일본파트너 → 확정 시 재무 구체화. (psp `07_질문_인박스/`)

## 책임 분리 / 통신
- **실행·전략 박제 = psp-claude** (psp vault 내부). myWiki는 운영 디테일 불요.
- **상태·결정·횡단이슈 = psp `_inbox/outbox-staging/` → broker → myWiki pending** 카드로 cascade. myWiki work-start가 자동 흡수. staleness hook(check-vault-status)이 psp log.md > 본 entity 뒤처짐 자동 감지.

## 관련
- [[vault-registry]] (31st) · [[위시캣활동]] (소싱 채널·실적 원천) · [[project_psp_vault]](메모리)
- 양산 역량 연계: [[livecow]] · [[weflo]] · [[examseat]]
