---
title: gigaRF — 위시캣 #158606 해상 영상계측 SW 실행 vault (32nd)
type: entity
entity: 수주delivery/vault
created: 2026-12-15
updated: 2026-12-27 (ack `2026-12-26-002` 흡수 — **설비준비 상세분석 트랙 개시 + 소유권 gigarf vault 확정**: 12-26 today 세션 진행분(00 통제소 분석·비가역 5건·AGX 대안검토·**UT-ICD-001 v0.1** 토픽 21종·ROS2/Zenoh 도입근거 설명서) handoff 카드로 이관 → gigarf 흡수 완료(결정 10=Downloads 사본 이중수정 금지·entities 2종 신설·gaps G27). 이후 설비준비·ICD는 gigarf vault 전담, 01 고속카메라부터 진행 중. 물리 인프라=ubuntu-test(100.105.248.27)+RPi5+mac 3노드 zenoh 랩 가동) / 이전 2026-12-15 (신설 — _inbox 2장 흡수(wishket `2026-12-11-002` done + `2026-12-11-003` request): 12-11 기가알에프 본사 대면 미팅 완료(12/12 예정 하루 앞당김)·사용자 "우선 계약을 진행합니다" 선언 → **Tier 3 첫 실진행 vault 졸업**(examSeat/weflo 패턴 3번째). broker 양방향 등록·VAULT_MAP 등재 완료. 방산 보안 특례=로컬 repo만)
tags: [실행vault, 위시캣, 158606, 방산, 영상계측, FOS, HOB, USV, 기가알에프, Tier3, gigarf-claude, 보안특례]
links: [위시캣활동, vault-registry, examseat, weflo, psp, ai-direction, 양산제품]
classification: 대외비(방산)
---

# gigaRF — 위시캣 #158606 실행 vault (32nd)

> **myWiki가 상태·결정·횡단이슈만 cascade하는 entity** (상세 기술 실행은 `C:\todo\gigaRF` vault 소관, gigarf-claude). 영업·revenue lifecycle = wishket-claude 소관 유지.

## 한 줄 정의
위시캣 **#158606 — 해상 탄착점(FOS, Fall Of Shot)·공중기폭고도(HOB, Height Of Burst) 영상계측 소프트웨어**의 실행 vault. 클라이언트 **기가알에프(GigaRF)**, 기 제안 **9,800만**. 12-11 본사 대면 미팅 완료·계약 진행 확정 → **UTTEC 첫 Tier 3 실진행 vault**(examSeat/weflo 졸업 패턴 3번째).

## vault 정보
- 경로: `C:\todo\gigaRF\` / SELF_ID = `gigarf-claude` / 32nd (2026-12-11 신설, 로컬 git repo)
- broker: 양방향✅ (pull LOCAL_VAULTS `gigaRF` + push `gigarf-claude` 라우팅 — 2026-12-15 등록) / check-vault-status VAULT_MAP(`gigaRF`→`gigarf.md`)
- 🔒 **방산 보안 특례**: 보안 조건 확정 전까지 **로컬 repo만 유지(원격 push 금지)**, 클라이언트 수령 자료 외부 전송 금지. 최종 고객 ADD·해군 계열 추정.

## 클라이언트 — 기가알에프 (GigaRF)
- 고속 USV(무인 수상정, 계측용 포함)·유도무기 시험평가·추적안테나·발사체 탑재 카메라 전문. 고객 = ADD·해군·한화·LIG넥스원·항우연.
- 본사 안양 평촌 두산벤처다임 동관 925~926호 (미팅 장소 = 웹 검증상 본사 주소 정확 일치, 2026-12-10 확인).
- **플랫폼은 클라이언트 자체 보유 → 외주 코어 = 영상계측 알고리즘/SW** 구도. 설계 기준 v1.4 내부판(GRF-SYNC-001, "당사 판단 포인트" + 조달 BOM 포함) 메일 수령 = **"당사·업체 공동 H/W 통합작업" 명기 → 공동 수행 국면 진입**.

## 과제 그림 — MASS급 국산 해상 시스템
- 참조 모델: 클라이언트가 **MASS(Mobile Artillery Scoring System, 해외 지상용 탄착 채점 시스템)** 브로슈어 송부 → "MASS급 국산 **해상** 시스템"이 목표 그림.
- 차별 난제 4종: **동적 USV 플랫폼**(선체 요동 보정) · **HOB 수직 기하**(공중 기폭 고도 삼각측량) · **해상 오탐**(파도·반사) · **1,000fps 동기**.
- 자체 코드베이스 범위: 검출 · 삼각측량 · 동기 연동 · 시뮬레이션(AI 가상영상 모의실험 3트랙 = 합성 / 물리기반 3D / 생성형AI, sim-to-real 보정).

## lifecycle (위시캣활동 § 2026-12-15 교차)
- 9/23 지원 → 10/1 최종 2개사 → 12/1 질의 v2 회신 → **12-11 본사 대면 "잘 마무리"**(12/12 예정 하루 앞당김) → 사용자 "우선 계약을 진행합니다" = 사실상 선정.
- 일정: **2027 1~3월 착수 → 4분기 해상 실사격**(9개월+). Tier 3 충족(9,800만+ / 9개월+ / 자체 코드베이스). #155360·#155421은 후보에 그쳤던 반면 **첫 Tier 3 실진행**.
- 위시캣 수수료 외주 ≥500만 = **20%** → 9,800만 수주 시 실수령 **7,840만**(견적 재산정 시 반영).

## 책임 분리
- 영업·revenue 박제(계약 체결 시 revenue-won + 수주 카드) = **wishket-claude**.
- 기술 실행 박제(설계·검출기·오차 예산·시험) = **gigarf-claude**.
- revenue-won은 계약 체결(금액·조건) 확정 시 별도 카드 — 현재는 "계약 진행 확정" 단계(금액 미확정).

## 상위 맥락
- [[psp]] 신사업의 **①개발비 실증 레퍼런스** 중 최대 단일 수주(방산 계측 9,800만). UTTEC 분야 로드맵 "계측·AI" 단계의 대표 실적.
- 미팅 준비 자산(AI 가상영상 모의실험 3트랙 분리 + sim-to-real 보정 절차)은 영상계측·AI 검증형 외주 전반 재사용 가능한 영업 자산.
