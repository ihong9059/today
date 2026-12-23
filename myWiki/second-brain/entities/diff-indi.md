---
title: diff-indi — 위시캣 #160096 STM32 차이값 계측기 실행 vault
type: entity
created: 2026-12-23
updated: 2026-12-23 2차 (클라이언트 실체 **삼회산업 손창우** 사용자 확정 — 정회성(hea44442002)은 위시캣 계정 표기, 연락처 010-9305-8613. diff-indi CLAUDE.md 단일화 완료) / 1차 (신설 — wishket 카드 `2026-12-23-001` 흡수: #160096 수주 확정(240만=FW180+PC60/60일, Tier 1)에 따른 실행 vault 분리. locker·livecow 경량 패턴, wishket-claude가 vault 셋업·자료 이관 완료)
tags: [vault, delivery, 위시캣, 160096, STM32, AD7714, UC1608, RS485, 계측기, NDA, 경량vault]
links: [위시캣활동, vault-registry, ai-direction, locker, livecow]
---

# diff-indi — 위시캣 #160096 STM32 차이값 계측기 실행 vault

## 한 줄 정의

위시캣 **#160096**(STM32 산업용 차이값 계측기 DIFF INDICATOR 26-1215, **2026-12-22 전화 미팅 → 수주 확정**, 240만=FW180+PC60 / 60일, Tier 1)의 **실행 본부** — `C:\todo\diff-indi`(2026-12-23 신설, wishket-claude 수행). **경량 실행 vault**(SELF_ID 없음·broker 미합류·로컬 git only — locker·livecow·binschans-coffee 패턴). 볼륨 팽창·양산 전환 시 full 셋업 재검토.

## 프로젝트 요지

- **용도**: 원자력 취수구 수위차 측정 + 이물질 제거설비(Trash Rack) 구동 신호. 향후 압력 등 확장 → 장기 파트너십 여지.
- **구성**: HW는 클라이언트 설계 완료 → **FW + LCD UI + PC 모니터링 수탁**. A·B 2채널(4~20mA/±5V) → **AD7714 24bit Σ-Δ ADC** → DIFF 연산 → **UC1608 LCD**(4-wire SPI) 3열 + 4키 설정 + MCP4822 DAC 4~20mA 3출력 + 74HC595 8릴레이 + RS-485(SN65HVD11) CSV. MCU = **STM32F051C8T6**(M0·64KB Flash·**8KB RAM**·FPU무).
- **클라이언트**: ✅ **삼회산업 손창우** (2026-12-23 사용자 확정). 위시캣 계정 표기 = 정회성(hea44442002), 연락처 = 010-9305-8613(12-22 미팅 발신 번호). 계약서·세금계산서 명의는 체결 시 삼회산업 기준 재확인.

## vault 셋업 (2026-12-23, wishket-claude)

- work-start/end skill + CLAUDE.md(회로 검증 3대 리스크·Flash 2중 의미 인계) + 최초 커밋 25파일.
- 자료 이관: 클라이언트 원자료(SPEC·회로도 3장·PARTS·데이터시트 16종) → `01_클라이언트자료`(**NDA**) / 영업자료 → `00_영업인계` / wishket 원본 → `위시캣/_archive/` 종결 롤링.
- 착수 시 확인점 3건(회로도 연결 검증 — LCD·ADC·RS-485·펌웨어 SWD 경로) 인계 저장됨.

## 책임 분리

- **diff-indi vault** = FW·PC 모니터링 개발 실행 일체. myWiki 인지는 staleness hook 등재 검토(경량 vault — `check-vault-status.py` VAULT_MAP 추가 후보).
- **wishketProject** = 영업·계약·대금 lifecycle(revenue 이벤트는 wishket → myWiki 카드).
- **myWiki(본 entity)** = 상태·결정·사업 자산 인지.

## 관련 페이지

- [[위시캣활동]] § 2026-12-23 — 수주 lifecycle
- [[vault-registry]] — 경량 실행 vault 표
- [[ai-direction]] § 2026-12-23 — "위시캣 수주 → 경량 실행 vault 분리" 반복 패턴
