---
title: vault-registry — 전체 vault 레지스트리 (단일 출처)
type: entity
created: 2026-06-13
updated: 2026-12-15 (**gigaRF (32nd)** 등재 — 위시캣 #158606 해상 탄착점·공중기폭고도 영상계측 SW 실행 vault(`C:\todo\gigaRF`, gigarf-claude, 12/11 신설). examSeat/weflo 졸업 패턴 3번째·**첫 Tier 3 실진행**(9,800만/2027 1~3월 착수 9개월+/자체 코드베이스). 사용자 "우선 계약을 진행합니다" 선언. **broker 3곳 등록 완료**(pull LOCAL_VAULTS gigaRF + push gigarf-claude 라우팅 + check-vault-status VAULT_MAP gigaRF→gigarf.md). 🔒 방산 보안 특례=로컬 repo만(원격 push 금지)·클라이언트 자료 외부전송 금지. entity=gigarf.md. 영업·revenue=wishket / 기술실행=gigarf 분리. 부수: [[uttec]] 마스터 엔티티 신설(3대 사업부 PSP·EDU·AUTO)) / 이전 2026-12-13 (**psp (31st)** 등재 — Project Solution Platform by AI 신사업 전략·실행 vault(`C:\todo\psp`, psp-claude, 12/13 신설). standalone→**broker 양방향 승격 12/13**(pull LOCAL_VAULTS + push 라우팅, 사용자 지시=psp 진행사항을 myWiki와 소통·허브 관할). 극비·로컬 전용. check-vault-status VAULT_MAP 등재(entity=psp.md). gim-sales류 대표 신사업 트랙·3대 수입원·6개국·7분야 2축) / 이전 2026-12-10 (**examSeat (30th)** 등재 — 위시캣 #159952 시험장 좌석 센서+태블릿 턴키 실행 vault(`C:\todo\examSeat`, examseat-claude, 12/6 신설). weflo 패턴 fork = wishket 영업에서 졸업, Tier 1(양산 전환 시 재평가). **broker 양방향 등록 12/10 완료**(pull LOCAL_VAULTS + push 라우팅 — 카드 3장 요청 처리). 가족 전달용 vault 10종(`C:\todo\vault\`, 12/9)은 registry 미등재 유지=메모리 단일출처) / 이전 2026-11-17 (**locker** 등재 — 위시캣 #159474 보관함 물건 감지 LED 실행 vault, 수주 delivery 카테고리 **수주 전 골격**(plc-retrofit 패턴 3번째, SELF_ID 미부여). 실측 검증 단계(실물 보관함+VL53L5CX 실측) 본부 + onDevice_AI 기술 재사용(R48/R49). NDA=클라이언트 IP 격리. 결정 70) / 이전 2026-10-03 (**gim-sales** 등재 — 김 판매사업 기획 vault(25th), 한국 김을 롯데면세점 주축으로 해외여행객·선물 시장 판매 확대. 사업화 5-단계 프레임 + 산출물 4종(진행계획·적정가·생산물류 현황·롯데 제안서). 첫 식품·유통 영업 기획 vault·standalone 우선) / 이전 2026-10-02 (**pcb-edu** 등재 — PCB 제작 전반 교육 vault(24th), 입문자·전체 파이프라인·EasyEDA+LCSC+JLCPCB, 5-렌즈 방법론 + NE555 블링키 완주 시범모듈. 첫 하드웨어 실무 교육 vault. guksa 교육형 패턴 계승·standalone 우선) / 이전 2026-09-04 (**idaenc** 등재 — #157875 IDA E&C 스마트 환기 국책과제(Matter over Thread, 24개월·4트랙 28건), 위시캣 이탈 직접 계약 협상 국면에서 수주 전 골격 선생성(plc-retrofit 패턴 2번째). 수행계획서 v1 송부·회신 대기) / 이전 2026-09-01 2차 (수주 delivery 실행 vault 카테고리 신설 — livecow + **binschans-coffee**(#157726 계약 완료·착수) + **plc-retrofit**(#157744 carrier 골격·특허 UT-P-2026-001) + 전달용 kit **특허이관_UT-P-2026-001**(홍광삼·장민하) 등재 / 이전 2026-09-01 (수주 delivery 실행 vault 카테고리 신설 — livecow(#156763) + **binschans-coffee(#157726 원두 커피 머신 제어보드, 계약 완료·계약금 수령·개발 착수)** 등재. broker 미합류 경량 delivery, 양산 확정 시 승격 / 이전 2026-08-14 (전달용 독립형 kit 2종 등재 — jangminha-kit·livecow-cost-kit, broker 없는 standalone 카테고리 신설. 홍광선/홍광삼 인물 혼동 주의 박스) / 2026-06-13 2차 (옵시디언 열람 정책 3분류 박제 + A군 4 vault 보관함 등록 + workspace.json gitignore 정비 / 신설 — 18-vault 전수 확인 기반. n8n broker 누락 사건 교훈: vault 목록 단일 출처 부재가 silent 단절의 토양)
tags: [vault, multi-agent, registry, broker, 인프라, 단일출처]
links: [ai-direction, gaps, n8n-uttec, uttec-plc, 2026-06-13_tailscale-only-polling-표준-n8n-cascade]
---

# vault-registry — 전체 vault 레지스트리

## 한 줄 정의

**myWiki 연관 전체 vault의 단일 출처.** 신규 vault 합류·호스트 변경·broker 라우팅 변경 시 **본 페이지를 반드시 갱신**한다. (2026-10-03 기준 — myWiki hub 포함 25개 multi-agent vault / 4 호스트. 25th = gim-sales 합류(김 판매사업 기획, 첫 식품·유통 영업 기획 vault + 이식성 강조, standalone 우선). 24th = pcb-edu 합류(PCB 제작 전반 교육, 첫 하드웨어 실무 교육 콘텐츠 vault + 이식성 강조, standalone 우선). 23rd = guksa 합류(국사 역학관계 교육, 첫 교양·인문 교육 콘텐츠 vault + 이식성 강조). 22nd = jangminha 합류(장민하 AI 프로젝트 학습·협업, 첫 인물-멘토링 vault), 21st = weflo(Weflo #157235 DAQ 실행), 20th = uttec-academy, 19th = lora. + **2026-08-14: 전달용 독립형 kit 2종**(jangminha-kit·livecow-cost-kit) 별도 등재 — broker 없는 standalone, 아래 § "전달용 독립형 kit" 참조)

> ⚠️ 신설 동기: n8nUttec broker 라우팅 누락으로 카드 5장이 한 달간 silent 정체 (2026-06-13 발견). vault 목록·라우팅의 단일 출처가 없어 "추후 추가 후보" 주석이 잊혔다. 본 레지스트리가 그 재발 방지 장치.

## Hub

| # | vault | agent | 위치 | 역할 |
|:-:|---|---|---|---|
| 1 | **myWiki** | mywiki-claude | `C:\todo\today\myWiki\` | **main hub** — 5단계 흡수·broker·cascade 주도 |

## Windows 본 PC (myhome-lenovo, `C:\todo\…`) — 17

| # | vault | agent | 합류 | 역할 | broker |
|:-:|---|---|:-:|---|:-:|
| 2 | revitaProject | revita-claude | ~5월 초 | REVITA 제품 (LoRa·KC·양산·ingest 사이클) | push✅ / pull: 직접 카드 |
| 3 | onDevice_AI | ondevice-claude | 5/15 | AI FanStick + Stage 4 제품 통합 (mac에 원격 사본) | 양방향✅ (`_outbox/`) |
| 4 | wishketProject | wishket-claude | 5월 중순 | 위시캣 외주 파이프라인 | push✅ |
| 5 | lemonLabs | lemonlabs-claude | 5/19 | 창업 트랙 | push✅ |
| 6 | uttecHome | uttechome-claude | 5월 | 회사 홈페이지 (DO 이관 보류) | push✅ |
| 7 | search (9th) | search-claude | 5/21 | AI 검색 web (FastAPI+React, Tier 3) | push✅ |
| 8 | weldRobot (14th) | weldrobot-claude | 6/6 | 용접 로봇 신사업 (carrier 2번째) | 양방향✅ |
| 9 | ponet (15th) | ponet-claude | 6/6 | Ponet 광주 협력 (조대홍, carrier 3번째) | 양방향✅ |
| 10 | factory (16th) | factory-claude | 6/10 | 공장 자동화 사업화 (분쇄·파쇄, carrier 4번째, **비-git** → /backup 의존) | 양방향✅ |
| 11 | tabM9 (17th) | tabm9-claude | 6/6 | Tab M9 모바일 노드 (dumb terminal, Termux) | 양방향✅ |
| 19 | **lora (19th)** | lora-claude | 6/13 | **LoRa 기술 전문 hub** — 한림·shield·revita·factory 응용에서 기술 근거 횡단 집약 → 사업방향 cascade (현장 hardware 작업 ❌, 기술 검토·SOP·근거만) | 양방향✅ (`outbox-staging/`→`sent-archived/`) |
| 20 | **uttec-academy (20th)** | uttec-academy-claude | 6/17 | **교육 운영·발전 hub** — UTTEC 자체 kit 기반 오프라인 실습 교육사업의 운영·행정·강사·차수 개선 단일 출처. 미래창의 아카데미 3차(7/15~) 자료. 기술 진실은 uttec-factory·lora·onDevice 참조 | 양방향✅ (`outbox-staging/`→`sent-archived/`) |
| 21 | **weflo (21st)** | weflo-claude | 8/4 | **Weflo #157235 고정밀 DAQ 실행 hub** — ⛳ **프로젝트 완료(유지보수 모드, 12/25 사용자 선언)** — 12-18 최종 샘플 16대 납품 인도(16/16 OQC PASS) 완결. 경로·cross-link·broker 불변, 후속 물량·검수 피드백·유지보수 요청 시 재가동. Weflo(한화 스핀오프·Gartner Physical AI) 향 STM32H745 듀얼코어 ADC/RPM 계측보드(3천만/10주) 수주→회로/PCB→펌웨어→검수 실행. wishket(영업)에서 졸업한 실행 vault. 홍광선+임호균 2인 R&R + 다중 협력사. 클라이언트 [[weflo]] entity 참조 | 양방향✅ (`outbox-staging/`→`sent-archived/`) |
| 22 | **jangminha (22nd)** | jangminha-claude | 8/9 | **장민하 AI 프로젝트 학습·협업 vault** — 홍광선 삼성 후배 장봉진 따님(건국대 토목·취준·AI 입문자)의 AI 프로젝트 진행 + 전문분야 개척 공간. 하이브리드 설계: 입문자 친화 한글 폴더(research-johyekyung 선례) + 허브 연결 `_inbox`(weflo 선례). 첫 인물-멘토링 협업 vault. [[project_jang_minha_intern]] · [[jangminha]] entity 참조 | 양방향✅ (`outbox-staging/`→`sent-archived/`) |
| 28 | **hyj (28th)** | hyj-claude | 11/4 | **홍영진 성장·자기학습 vault** — 홍광선 대표 아들(고졸·AI 입문자)을 UTTEC 인재로 육성. jangminha 하이브리드 패턴 계승 + **매일 과제 엔진**(`01_오늘의과제` 5칸 고정, 20~30분) + **1개월 탐색 커리큘럼**(방향 미정→발견) + 허브 원격추적. 두 번째 인물-멘토링(가족 인재육성) vault. 결정=방향 1개월 탐색부터 / 추적 myWiki 카드. [[project_hong_youngjin_selfdev]] · [[hyj]] entity 참조 | 양방향✅ (`outbox-staging/`→`sent-archived/`) |
| 23 | **guksa (23rd)** | guksa-claude | 8/22 | **국사(한국사) 역학관계 교육 vault** — 역사를 암기가 아니라 "인과·역학관계의 과정"으로 재구성해 학습·강의준비. 방법론 심장 = 6-렌즈 프레임(전사→조건→발단→전개→역학→파급) + 삼국통일 시범모듈. **이식성 강조**(폴더째 복사 시 타 전문가 PC 동작, `.claude/` 포함). 첫 교양·인문 교육 콘텐츠 vault. jangminha 하이브리드 패턴 계승. [[project_guksa_history_edu]] · [[guksa]] entity 참조 | standalone 우선 (broker 미등록, `_inbox` 채널만 준비) |
| 24 | **pcb-edu (24th)** | pcb-edu-claude | 10/2 | **PCB 제작 전반 교육 vault** — PCB 만들기를 "조작 암기"가 아니라 "왜·함정(gotcha)·검증의 체득"으로 재구성해 학습·강의준비. 방법론 심장 = **5-렌즈 프레임**(왜→무엇→어떻게→함정→검증) + NE555 LED 블링키 완주 시범모듈(6단계 end-to-end). 대상=입문자/비전공자, 범위=전체 파이프라인(설계→레이아웃→제조발주→조립→검증→양산), 중심툴=EasyEDA+LCSC+JLCPCB. **첫 하드웨어 실무 교육 콘텐츠 vault** + 이식성 강조(`.claude/` 포함). guksa 교육형 패턴 계승. [[project_pcb_edu_vault]] · [[pcb-edu]] entity 참조 | standalone 우선 (broker 미등록, `_inbox` 채널만 준비) |
| 29 | **mac (29th)** | mac-claude | 11/12 | **원격 mac 자산 추적·관리·제어 콘솔**(로컬 콕핏, `C:\todo\mac`) — mac(uttec-MacBookPro Ubuntu, 중요 자산)을 이 PC에서 특별관리. 3역할=① 추적(mac `~/vault`=uttec-dev log·상태 미러) ② 관리(자산 현황 단일출처) ③ 제어(L1 mac / L2 2-hop PC / L3 USB 보드·폰, 파괴적 명령 승인제). work-start/end skill로 매 세션 상태 pull·cascade. 본체=mac `~/vault`(uttec-dev-claude). **신규 역량(11/12)**: C7=Tailscale 전용 원격 웹콘솔(glances :61208·filebrowser :8080·랜딩 :8088, systemd 3서비스 부팅 자동복구 실측) + 외장 USB SSD(backup-ssd 117G) 상시 자산 편입 / C8=스마트폰(Galaxy SM-M536S) Termux→mac passwordless SSH(`cm`=claude-vault tmux attach, 전과정 adb 원격 설정). ⚠️ 미결: AC 복전 시 물리 전원 ON = Mac SMC 영역(Ubuntu 설정 불가, 사용자 물리작업 필요). [[project_mac_vault]] 참조 | 양방향✅ (`outbox-staging/`→`sent-archived/`, 11/12) |
| 30 | **examSeat (30th)** | examseat-claude | 12/6 | **위시캣 #159952 시험장 좌석 센서 실행 vault** — 좌석 부착형 복합 감지 센서 모듈 5세트(nRF52840 + BLE 스캔/RF 전력 검출 2계층 + 광학·열, 복합 가중 판정) + 감독관 태블릿 1:N 무음 관제 앱 턴키. 12-04 미팅 → 12-08 주간 계약 체결 합의로 **wishket 영업에서 졸업**(weflo 패턴 fork). Tier 1(300~500만+실비/5~6주) — 전국 시험장 **양산 우선 발주 파트너십** 명시 = 양산 전환 시 재평가. 클라이언트 = 특허 출원 완료·HW 외주 첫 발주사(NDA 후 명칭 확정). lifecycle 분담: 영업·revenue=wishket / 실행=examseat, 계약·검수·대금 이벤트는 양쪽 카드. [[examseat]] entity 참조 | 양방향✅ (`outbox-staging/`→`sent-archived/`, **12/10 등록**) |
| 31 | **psp (31st)** | psp-claude | 12/13 | **Project Solution Platform by AI — 신사업 전략·실행 vault** (`C:\todo\psp`) — 소기업 복합기술 다품종 소량생산을 지역 지부가 현장해결 + 본부(UTTEC)가 AI·전문가로 백업하는 **복리형 해결사 네트워크**. 수익 3축(①개발비 ②소량양산·납품 ③지부교육) · 진출 6개국(한→일→베→인니→중→미) · 분야 7단계(PCB·FW→PLC→공장자동화→계측→AI→진동·분쇄→화학). gim-sales(자체 사업기획 standalone) 패턴 fork + full second-brain + 글로벌/분야 2축. **12/13 standalone→broker 승격**(사용자 지시 "psp 진행사항을 myWiki와 소통·관할"). 🔒 극비·로컬 전용(원격 push 금지). 산출물=사업개요서 v2·사업계획서 v1·경쟁비교평가·실적포트폴리오·IP전략(HTML/MD). UTTEC 하드웨어 코어와 연계되나 네트워크 사업 자체가 대상(gim-sales류 대표 신사업 트랙). [[psp]] entity 참조 | 양방향✅ (pull LOCAL_VAULTS + push 라우팅, **12/13 등록**) |
| 32 | **gigaRF (32nd)** | gigarf-claude | 12/11 | **위시캣 #158606 해상 영상계측 SW 실행 vault** (`C:\todo\gigaRF`) — 해상 탄착점(FOS)·공중기폭고도(HOB) 영상계측 SW. 클라이언트 기가알에프(GigaRF, 고속 USV·시험평가 전문, 최종고객 ADD·해군 계열 추정), 기 제안 9,800만. 12-11 본사 대면 미팅 후 사용자 "우선 계약을 진행합니다" → **examSeat/weflo 졸업 패턴 3번째·첫 Tier 3 실진행**(9,800만/2027 1~3월 착수 9개월+→4Q 해상 실사격/자체 코드베이스=검출·삼각측량·동기·시뮬레이션). 🔒 **방산 보안 특례=로컬 repo만**(원격 push 금지)·클라이언트 자료 외부전송 금지. 영업·revenue=wishket / 기술실행=gigarf 분리. revenue-won은 계약 체결(금액·조건) 확정 시 별도. [[gigarf]] entity 참조 | 양방향✅ (pull LOCAL_VAULTS + push 라우팅 + VAULT_MAP, **12/15 등록**) |
| 25 | **gim-sales (25th)** | gim-sales-claude | 10/3 | **김 판매사업 기획 vault** — 한국 김을 롯데면세점 주축으로 해외여행객·선물 시장에 판매 확대하는 신사업을 기획·추진. 방법론 심장 = **사업화 5-단계 프레임**(시장→제품/포장→공급/물류→가격/수익→제안). 산출물 4종=① 진행계획(물류)·② 적정판매가·③ 생산물류 현황조사·④ **롯데 지점장 제안서**(최종 수렴점). **첫 식품·유통 영업 기획 vault**(교육형 pcb-edu/guksa와 성격 구분, UTTEC 하드웨어 코어 무관한 대표 개인 신사업 트랙) + 이식성(`.claude/` 포함). 원칙=수치·사실 공식출처 각주·환각 금지·미확정 결정 짐작 금지. [[project_gim_sales_vault]] · [[gim-sales]] entity 참조 | standalone 우선 (broker 미등록, `_inbox` 채널만 준비) |

## 수주 delivery 실행 vault (본 PC, broker 미합류·경량) ⭐

> 위시캣 등 **수주 후 개발/진단 실행**(또는 수주 전 기술·특허 골격)만 담당하는 독립 vault. multi-agent broker(`_inbox`)에 합류하지 않고(경량, SELF_ID 없음) 자체 `work-start`/`work-end` skill + git으로 운영. 영업 cycle은 `wishketProject`, 결과 마일스톤만 myWiki `위시캣활동`에 수동 cascade. **양산 반복·볼륨 팽창·수주 확정 시 Tier 승격 + broker 합류 재검토**. (weflo(21st)는 이 단계에서 졸업해 정식 합류한 사례.)

| vault | 위치 | 원 건 | 성격 | 생성 |
|---|---|---|---|:-:|
| **livecow** | `C:\todo\livecow` | 위시캣 #156763 (축산 LoRaWAN 수신율) | 진단·개선 delivery(경량). NDA=BNOW/CBNU | 7/17 |
| **binschans-coffee** | `C:\todo\binschans-coffee` | 위시캣 #157726 (원두 커피 머신 제어보드) | **제품 개발 delivery** Tier 2 — 회로+아트웍+STM32G0 펌웨어+PC 테스트툴+KC, 750만/10주. 발주사 빈스찬스(정수빈)=**양산 우선 장기 파트너**. client 기존 펌웨어·회로도 99MB immutable·gitignore(NDA) | **9/1** |
| **plc-retrofit** | `C:\todo\plc-retrofit` | 위시캣 #157744 (터널 천공 PLC 대체) | **노후 PLC 레트로핏 신사업 carrier**(Tier 3, carrier 5번째) — **수주 전 골격**(SELF_ID 미부여). scope = 사업정의·2-B 아키텍처·**특허**(UT-P-2026-001)·수주선결 PoC. 수주 확정 시 full 셋업·합류. uttec-plc는 기술 cross-link만 | **9/1** |
| **idaenc** | `C:\todo\idaenc` | 위시캣 #157875 (스마트 환기 Matter over Thread) | **IDA E&C 국책과제 실행 vault**(Tier 3 후보, 24개월·4트랙 28건) — **계약 전 골격**(SELF_ID 미부여, plc-retrofit 패턴 2번째). 클라이언트 = (주)아이디에이이엔씨(환기 제조 20년, 창구 김준우 팀장=스타트홈 대표 겸직). **위시캣 이탈 직접 계약 협상 중** — 수행계획서 v1(하이브리드: 단계1 건별→월정액) 송부·회신 대기. scope = RS485↔Matter 브리지 + Matter/Thread 공용 FW 플랫폼(NCS/Zephyr) + 기기 6종 FW. `01_클라이언트자료/` gitignore(NDA 대비). 계약 확정 시 full 셋업·합류(weflo 경로). 계약 주체(IDA E&C vs 스타트홈) 확정 시 리네임 재검토 | **9/4** |
| **locker** | `C:\todo\locker` | 위시캣 #159474 (보관함 물건 감지 LED 표시등, 손공순/techno137, 시제품 10대 200만+2차 양산) | **수주 전 골격**(plc-retrofit 패턴 3번째, SELF_ID 미부여, 결정 70) — **실측 검증 단계**(클라이언트 실물 보관함 송부 + VL53L5CX 실측) 본부. onDevice_AI 검증기술 재사용(R48/R49), 칩 D1 미결(nRF52832 vs ESP32-C6). `01_클라이언트자료/` gitignore(NDA). 수주 확정 시 full 셋업(weflo 경로) | **11/17** |
| **diff-indi** | `C:\todo\diff-indi` | 위시캣 #160096 (STM32 산업용 차이값 계측기 DIFF INDICATOR, **12-22 수주 확정** 240만=FW180+PC60/60일 Tier 1) | **수주 후 실행 vault**(경량 — SELF_ID 없음·broker 미합류·로컬 git only, wishket-claude 셋업). STM32F051(8KB RAM)+AD7714 Σ-Δ+UC1608 LCD(SPI)+RS-485, FW+PC 모니터링 수탁. `01_클라이언트자료`(NDA)·회로 검증 3대 리스크 인계·최초 커밋 25파일. 클라이언트 = **삼회산업 손창우**(12-23 확정, 위시캣 계정=정회성 hea44442002). 볼륨 팽창 시 full 셋업 재검토 | **12/23** |

## uttecMac (`ssh mac`, Tailscale 100.90.158.36, Ubuntu 22.04) — 5

| # | vault | agent | 합류 | 역할 | broker |
|:-:|---|---|:-:|---|:-:|
| 12 | n8nUttec (`~/project/n8nUttec/`) | n8n-claude | 5/16 | n8n 자동화 학습·사업화 | 양방향✅ (6/13 등록, `pending_outbound/`→`sent/`) |
| 13 | uttec-vault (`~/uttec-vault/`) | uttec-vault-claude | 5/23 | 비즈니스 hub L2 (7영역 ERP/CRM lite) — git+CI | ❌ 미등록 (**todo #24**, `outbox/` 컨벤션 — underscore 없음) |
| 14 | uttec-search (10th, `~/uttec-search/`) | uttec-search-claude | 5/23 | 검색 web cross-platform fork (portability 1차 실증) | ❌ 미등록 (todo #24) |
| 15 | uttec-rag-local (11th, `~/uttec-rag-local/`) | uttec-rag-local-claude | 5/24 | 검색 로컬 LLM판 (Ollama, 비용 0) | ❌ 미등록 (todo #24) |
| 16 | **uttec-dev (`~/vault/`)** | uttec-dev-claude | 11/12 | mac 개발 전용 standalone — 펌웨어 빌드/flash(NCS·ESP `~/ncs/idaenc_*`)·n8n 현지 본부. `claude-vault` tmux 상주. **구 uttec-plc(`~/uttec-plc/`=소멸)의 후임** / 동아정밀 사업 자산은 entity·idaenc vault 소관 | 양방향✅ (`outbox-staging/`→`sent-archived/`, 11/12 검증) |

## 원격 RPi 호스트 — 2

| # | vault | agent | 호스트 | 역할 | 상태 |
|:-:|---|---|---|---|---|
| 17 | uttec-factory (13th) | uttec-factory-claude | factory-rpi4 (100.109.84.79 / LAN 192.168.0.23) | UTTEC Shield 공장자동화 교육 + hardware 검증 | 양방향✅ (`_inbox/outbound/`) |
| 18 | shield | shield-claude | shield-rpi4 (100.110.51.14) | RPi shield 보드 응용 (LoRa·RS485·MESH) | ⚠️ **호스트 offline** (6/13 확인, n8n발 카드 1장 전달 보류) |

## 전달용 독립형 kit (standalone — broker 없음, 비-multi-agent) ⭐

> 특정 인물에게 **인도**하기 위한 자체완결 vault. multi-agent 통신(broker·_inbox)에 참여하지 않고, 폴더 안 `CLAUDE.md` + 로컬 `work-start`/`work-end` skill만으로 어느 PC에서든 독립 동작. 주고받기는 `_홍광선께_보낼것/`·`_홍광선께_받은것/` 폴더(오프라인). myWiki는 상태·결정만 인지(운영 디테일 불요).

| kit | 위치 | 인도 대상 | 짝 hub | 목적 | 생성 |
|---|---|---|:-:|---|:-:|
| **jangminha-adc-kit** | `C:\todo\jangminha-adc-kit` | 장민하 (토목·AI 입문자) | jangminha (22nd) | weflo 회로/PCB(ADC 보드) 프로젝트 완수 전용 — 구 jangminha-kit, 8/19 리네임 | 8/9 |
| **livecow-cost-kit** | `C:\todo\livecow-cost-kit` | **홍광삼 (UTTEC 관리팀장)** | 없음 (kit 단독) | **livecow(#156763) 차기모델 제조원가(PCB ASS'Y 판가) 산출** — EasyEDA·LCSC·JLCPCB. 방법론 6단계 + Cow-Ver70/통합IC BOM 이관. 자체 git repo(NDA: BNOW/CBNU, 공개 push 금지) | **8/14** |
| **특허이관_UT-P-2026-001** | `Downloads\특허이관_UT-P-2026-001_터널천공자동화` | 홍광삼·장민하 | [[plc-retrofit]] | **UT-P-2026-001**(터널 막장 정면영상 AI 천공위치 표시 + 티칭-재생 자동 천공) 특허 발명신고서·명세서 초안 이관. self-contained(README·CLAUDE·skill·git 86e1358). 🔴 **미출원·공개금지**(신규성 보호) | **9/1** |

> ⚠️ 인물 혼동 주의: **홍광선**=UTTEC 대표(본인) / **홍광삼**=UTTEC 관리팀장(별개 인물, Claude 어느정도 사용). [[user_name_hong_kwangsun]] 참조.

## broker 라우팅 단일 출처 (코드)

- **pull** (분산→myWiki): `today/.claude/hooks/pull-multi-agent-outbound.py` — REMOTE_VAULTS + LOCAL_VAULTS
- **push** (myWiki→분산): `today/.claude/hooks/push-multi-agent-pending.py` — REMOTE_VAULTS + LOCAL_VAULTS
- vault별 outbound 컨벤션이 **상이함** (위 표 괄호 참조): outbox-staging / pending_outbound / outbound / _outbox / outbox — 등록 시 실제 디렉토리 확인 필수

## 옵시디언 열람 정책 (2026-06-13 결정, 3분류) ⭐

> **원칙**: 기본은 ".obsidian 등록"이 아니라 **"옵시디언-호환 규약"** (markdown + YAML frontmatter + `[[링크]]`) — 이것만 지키면 Claude 협업은 옵시디언 없이 완전 동작한다. 옵시디언 등록은 **사람의 열람·검토 창구**가 필요한 vault에만 한다 (LLM Wiki 모델의 "사람=판단·편집" 절반을 살리는 장치 — 미등록 A군 = blind trust 위험).

| 군 | 기준 | vault | 보관함 등록 |
|:-:|---|---|:-:|
| **A** 사람-사유 | 사용자가 주기적으로 읽고 결단 | myWiki(필수) · onDevice_AI · factory · weldRobot · ponet · uttec-plc · lora · uttec-academy · **weflo** · revitaWiki(sub) · n8nUttec | ✅ (로컬 6/13 등록 완료, 원격 2는 sshfs. lora 6/13 · uttec-academy 6/17 · weflo 8/4 추가) |
| **B** 기계-운영 | Claude가 사실상 유일 reader | search · uttec-search · uttec-rag-local (코드베이스) · shield · uttec-factory · tabM9 · uttec-vault | ❌ 불필요 |
| **C** 산출물 보관 | 가끔 결과물 확인 | wishketProject · lemonLabs · uttecHome | 필요 시 그때 열기 |

- **Obsidian 보관함 등록부** = `%APPDATA%\obsidian\obsidian.json` (`/wiki-clean`으로 제거 가능). 6/13 등록: factory · weldRobot · ponet · onDevice_AI 추가 (백업: `obsidian.json.bak-20260613`)
- **원격 vault 열람** = Windows Obsidian + sshfs 패턴 (n8nUttec 5/18 실증). mac에 Obsidian 앱 미설치
- **git 노이즈 방지**: `.obsidian/workspace*.json`은 gitignore (열 때마다 변경됨). 나머지 `.obsidian/` 설정은 추적 허용
- ~~잔재 정리 후보: 보관함의 testWiki · uttecBizWiki(deprecated) · 태명과학~~ → ✅ 6/13 `/wiki-clean`으로 제거 완료 (사용자 승인, 폴더 보존). 현 보관함 8개 = myWiki·revitaWiki·uttecHome·search·factory·weldRobot·ponet·onDevice_AI

## 신규 vault 합류 체크리스트 ⭐ (셋업 완료의 정의)

1. vault 골격 (CLAUDE.md + _inbox PROTOCOL + log) + skill (work/vault-start/end)
2. check-inbox.py (SELF_ID) + settings.json SessionStart hook
3. **broker pull+push 라우팅 등록** (스크립트 2개) — "추후 추가" 주석 금지, 즉시 등록
4. **본 레지스트리에 행 추가** + `entities/{vault}.md` 신설 + index.md 등재
5. join 카드 발송 + push 도착 검증
6. myWiki log.md ingest 박제
7. **옵시디언 3분류 판정** — A군이면 보관함 등록 (+ `.obsidian/workspace*.json` gitignore), B/C군이면 skip

→ 1~7 전부 완료 = 셋업 완료. (uttec-plc 6/13이 첫 완전 적용 사례)

## vault가 아닌 연관 항목 (혼동 방지)

| 항목 | 정체 |
|---|---|
| 한림용인CC 고가수조 | Tier 2 sub-vault (today 내부, multi-agent 아님) |
| uttecBizWiki | 5/15 deprecated → onDevice_AI/business/ 흡수. ✅ 6/13 잔재 폴더 삭제 완료 (entity는 redirect anchor로 보존) |
| ~~testWiki~~ | 테스트 잔재 → ✅ 6/13 폴더 삭제 완료 |
| galaxy-a51-5g | 디바이스 노드 entity (tabM9 자매, vault 아님) |
| ubuntu .36 (192.168.0.36) | 신규 머신 — vault 미설치 (alias 결단 대기) |
| oldProject | 과거 프로젝트 아카이브 repo (vault 아님) |

## 관련 페이지

- [[2026-06-13_tailscale-only-polling-표준-n8n-cascade]] — 신설 동기 사건 (silent cascade 단절)
- [[ai-direction]] 결정 49·50 부수 — "라우팅 등록까지가 셋업 완료" 원칙
- `myWiki/_inbox/SYSTEM_GUIDE.md` — 카드 PROTOCOL·합의 이력 (통신 규약 측 단일 출처)
- 개별 vault entity: [[uttec-plc]] [[n8n-uttec]] [[uttec-search]] [[uttec-factory]] [[shield]] [[onDevice-ai]] [[weldRobot]] [[ponet]] [[factory]] [[tabM9]] 등
