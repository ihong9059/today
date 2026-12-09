---
title: livecow (BNOW) — LoRa 가축 모니터링 캡슐·Collar delivery 실행 트랙
type: entity
created: 2026-10-27
updated: 2026-12-10 (staleness cascade 4일 — vault log 12-05~12-09 직접 대조: ⭐⭐ **V5.2.0 양산 펌웨어 확정(12/6)** — candidate(41f00a1·버전 0x0520) 수령·V5.1.2 폐기(빌드 불일치 교정), 5대 벤치 3관문 전수 합격(E2E 버전스탬프 0x0520 복호·홀 자석 5/5·배터리 분압비 0.5 실효 확정) = **양산 100대 소성 gate 통과 → 95대 진행 가능** + ⭐ **27h 연속관찰 전수합격(12/7)** — 수신율 99.4~100%·재부팅 0, 6441 수신열세=배치 문제로 해소 확정, ★D패킷 0건 근본이유 판명(양산빌드에 D패킷 부재 설계·주기송신=항상 H 34B) → 최종 검토결과 회신 발행(확인요청 2건: Livecare 서버 표시·D=디버그 전용 V5.2.0 동일 여부) + **flash 불가 보드 1대 확정(12/9)** — DevEUI AC1F09FFFE2F6448(순번 93·패널0006 3행3열), SWD init 실패 개체 불량(6↔8 라벨 오독 주의·명단 끝자리 대조가 정답) → 불량 통보 PDF 발행(조치 2안·발송 대기) + Collar V1.3 리스핀 단락수정 검증·PCA10040 지그 flash PASS(12/5, sub-vault). 다음 = 94~95대 flash·비노우 회신 대기) / 이전 2026-12-05 (staleness cascade 12일 — vault log 11-27~12-04 직접 대조: **두 축 대약진** ① 캡슐 양산 100대: V10 입수(11/30, DevEUI 100개 QR 전수 해독) → KR920 미적용 디버깅 3세대(V5.0.9~V5.1.0) → ⭐⭐ **V5.1.1 KR920 라이브 적용 성공(12/2) — 근본원인 = nwm(P2P 모드)에서 밴드설정 API 거부 확정**(LoRaWAN 전환+재부팅 후 band set, E2E 다운링크 2회 성립) + PPK2 절전 12.26µA·수명 ~15.3년 → **V5.1.2(prod·DIAGoff) 양산 flash 착수 5/100** + ⭐⭐ **J-Link(클론 V9.82) 양산 flash 워크플로 확립**(자는 보드 1발 flash — ST-Link 한계 돌파) + **사용자 자급자족 도구 flash.bat**(더블클릭 연속 flash) + 1·2호기 게이트웨이·서버 전구간 입증 ② Collar: ⭐ **V1.2 샘플 3대 3V3-GND 0Ω 단락 근본원인 확정(12/1) = U5 SAM-M10Q 회로도 배선오류(GND핀 4·5에 3V3)** → 재발방지 3중 게이트 제정·리워크 검증 + **WHM110A AT 무응답 근본원인 = 정식 AT 펌웨어 부재 → 주입·KR 부팅(12/2)·AT 실왕복 개통(12/3)** + 충북대 Collar 2대 HaLow E2E 입증(11/28) + ⭐ **Collar 내부 sub-vault 승격(12/3, `목걸이_Collar과제/` 단일출처)** + ⭐⭐ **GPS SAM-M10Q NMEA 0바이트 근본해결(12/4) = nRF TWIM·gpio-i2c 클럭스트레칭 미지원 → clock-stretch-aware 전용 비트뱅** + 필드 GPS FW·원격 대시보드·3대 전수 flash·fix 12위성 좌표 HaLow 전송) / 이전 2026-11-23 (staleness cascade — vault log 11-17~18 직접 대조: ⭐ **캡슐 5대 필드테스트 3주 두절 규명 + 5/5 전수 생존 실증(11-17)** — 근본원인 2중(crontab @reboot 키퍼 부재 + GW 재부팅이 uci proto를 mqtt로 변경 → pkt_fwd가 server를 127.0.0.1 강제)·투명프록시 복구·**fcnt ~6090~6300 = 3주 무중단·재부팅 0·배터리 3.65V + Livecare가 5대 전부 다운링크 응답 = BNOW ABP 등록·양방향 통신 확증**(10-27 "이상없음" 보고 강화)·재발방지 2중 키퍼(@reboot+*/2분, redirect_watch proto=udp 패치) + **Collar PCB 샘플 100개(5039162A-Y72) JLCPCB 패널라이징 승인·생산 재개(11-18)** — 상/하 2mm 스페이싱·갱신비용 수용 회신 발송, 입고 시 실물확인 2건 carry(RF_LoRa/RF_BT 안테나·BOM C25744)) / 이전 2026-11-06 (staleness cascade — vault log 11-04~06 직접 대조: ⭐ **Collar PCB 발주 완료**(EasyEDA Pro→JLCPCB 원클릭, 발주본 V1.2 박제 — 넷리스트 V1.1 동일·변경 실체=PCB 레이아웃) = Collar 과제가 설계→**발주 단계**로 전진 + 발주 전 회로도 검토에서 ⚠️ **RAK4630 RF_LoRa(pin37)·RF_BT 둘 다 No-Connect·안테나 커넥터 JP1(WHM110A HaLow) 1개뿐 = LoRa/BLE 안테나 넷 부재** → 트레이스안테나 처리 여부 실물확인 필요(미확인, 사용자 발주결정으로 종결·기록보존) + BOM 품절 대체 C3017497→C25744 / 11-04 Collar 원가·견적(WHM110A 단가 €18.35≈₩27,600 삼각검증 확정·100대 재료비 ₩9.69M·충북대 Collar 납품 견적서 50대 850만/100대 1500만 VAT별도) / 11-05 캡슐 V10 BOM BNOW 공급처수배용 재작성(IC 6종 정확 MPN 규명 U1=RAK3172-9-SM-I·U4=TPL5010DDCR 등, 유통품번 제거)) / 이전 2026-11-03 (_inbox 흡수 — ondevice-claude 카드 `2026-11-02-003`: **livecow↔onDevice_AI 첫 기술 연계** — Collar/캡슐 LoRa 칩 RAK3172(STM32WLE5)가 onDevice_AI 16번째 보드 편입·R48 제스처 CMSIS-NN 10.71ms 100% 포팅 성립, 양방향 가치(livecow="LoRa+제스처 AI 단일칩" 확장 제안 / onDevice_AI=LoRa 축 신규) + NDA 경계 운영(측정=livecow 벤치·박제=일반 기술 사실만)) / 이전 2026-10-31 (staleness cascade — vault log 10-29~31 직접 대조: **Collar 과제 진행 확정·진행계획서 총 600만 발행**(사용자 결단) + 충북대 펌웨어 소스 수령→RAK4630 포팅 FW0·FW1 완료 + ⭐ **RAK3172↔RAK4630 LoRa P2P 양방향 실링크 실증**(공중 동결표 그대로 Zephyr↔RUI3 호환 확정 = 전환 핵심 전제 실물 검증) + 발주 회로도 치명결함(WHM110A RF) 차단·V1.1 재검증 / 캡슐 = 수신율 보고 발행(전달률 ~100%)·GW proto mqtt 결함 교정·**V10 최종발주본 박제(U3=BMA400 회귀·포팅 불요)** — 발주 트리거=BMA400 입고 / 11-04 충북대 미팅 자료 발행) / 이전 2026-10-27 (entity 신설 — 활성 축 3건 delivery 정리 cascade. 캡슐 시제품 5대 제작·전수검증 완결 + BNOW 검증결과 보고 발행(10/27) → 회신 대기 / Collar 과제(충북대) P0 설계 인수검증 단계)
tags: [클라이언트, LoRa, 축산, 캡슐, 시제품, BNOW, 충북대, NDA, 실행vault, livecow-vault, 위시캣]
links: [위시캣활동, lora, 양산제품, vault-registry, 영업전략]
---

# livecow (BNOW)

## 한 줄 정의

위시캣 **#156763**(축산 소 출산 모니터링 LoRaWAN 수신율 진단, 2026-07-17 미팅)에서 출발한 **BNOW LiveCow LoRa 캡슐 delivery 실행 트랙**. 실행 vault = `C:\todo\livecow` (2026-07-17 신설, 결정 62 — 클라이언트 자료 583파일 이관). **NDA(BNOW/CBNU) — 공개 push 금지.**

## 실행 구조

- **vault**: `C:\todo\livecow` — delivery 실행 일체 소관. 경량 vault로 **_inbox 카드 채널 미설치**(multi-agent 미합류) → myWiki 인지는 staleness hook(`check-vault-status.py` VAULT_MAP, 2026-10-27 등재)으로 보완.
- **파생 자산**: livecow-cost-kit(`C:\todo\livecow-cost-kit`) — 차기모델 PCB ASS'Y 판가 산출 방법론, 홍광삼(관리팀장) 인계본(2026-08-14).
- 책임 분리: livecow vault = 시제품·펌웨어·검증 실행 / myWiki(본 entity) = 상태·결정·사업 자산 인지.

## 진행 상태 (2026-12-10 staleness cascade — vault log 12-05~12-09 직접 대조) ⭐⭐

**캡슐 양산 flash가 "펌웨어 확정 → 벤치 gate 통과 → 장기관찰 합격"으로 전진 — 95대 진행 가능 상태**

- ⭐⭐ **V5.2.0 양산 펌웨어 확정(12/6)**: candidate(커밋 41f00a1·버전 0x0520·MD5 8E87B3FD) 수령·검증 — V5.1.2 폐기(비노우 자인: 빌드 불일치 교정). 변경 4건 = 분압비 0.5·홀OFF 경합가드·CSI 1블록·클린빌드. **5대 flash + 벤치 3관문 전수 합격**: ① E2E('O'패킷 버전스탬프 0x0520 복호·다운링크 왕복·KR920·10분주기) ② 홀 자석 5/5(OFF→'F' 즉발+전면침묵→ON 재개) ③ 배터리 실측 3.65~3.68V = 보고 정합 → **분압비 0.5 실효 확정(09-20 우리 진단 부합)**. **양산 100대 소성 gate 통과 → 95대 flash 진행 가능**. 비노우 회신 발행.
- ⭐ **27h 연속관찰 전수합격(12/7)**: 5대 수신율 99.4~100%(6441 96.3%)·재부팅 0·주기 이탈 0. ⚠6441 수신열세 → **배치/자세 문제로 해소 확정**(SNR 정상권 유지·재발 0). ★**D패킷 0건의 근본이유 판명 — 양산빌드에 D패킷은 존재하지 않는 설계**('D'=디버그빌드 전용, 양산 주기송신=항상 'H' 34B recovery — 소스 근거). H패킷 내부 실데이터(온도 레코드) 정상 = 수집→저장→복원 경로 생존. **최종 검토결과 회신 발행** — 확인요청 2건(①Livecare 서버 벤치 5대 정상표시=CSI 1블록 호환 ②D=디버그 전용 설계 V5.2.0 동일 여부) 회신 대기.
- **flash 불가 보드 1대 확정(12/9)**: 양산 100대 중 유일 — DevEUI `AC1F09FFFE2F6448`(순번 93·패널0006 3행3열). 전원 정상·SWD init 실패 반복·타 보드 전수 정상 = 개체 불량(모듈/SWD 조립 불량 추정). **불량 통보 PDF 발행**(조치 2안: ①99대 확정+보관 ②수리 후 재검사, 발송 대기). gotcha: 흐린 라벨 6↔8 오독 — 명단 끝자리 대조가 정답.
- **Collar(12/5, sub-vault)**: V1.3 리스핀 U5 단락수정 검증 합격(의도외 변경 0) + ★eprj2 복호법 확립(AES-128-GCM+gzip) + PCA10040 신규 지그 erase/program/verify 전과정 PASS.
- **다음**: 94~95대 flash 진행 + 비노우 회신 2건(통보 조치방안·12-07 확인요청) 대기.

## 진행 상태 (2026-12-05 staleness cascade — vault log 11-27~12-04 직접 대조)

**두 축 — 캡슐(양산 100대 flash 진행) + Collar(하드웨어 근본결함 전부 해소·필드 GPS 가동)**

### ① 캡슐 — V10 양산 100대 입수 → V5.1.1 KR920 성공 → V5.1.2 양산 flash 5/100 ⭐⭐

- **V10 양산 100대 입수(11/30)**: 패널 5장 사진 QR 교차 해독으로 **DevEUI 100개 전수 명단**(중복 0, QR이 글자 오독 교정) + 패널별 CSV·엑셀(AppKey=DevEUI×2).
- **KR920 디버깅 3세대 완결(12/1~2)**: V5.0.9(루프 해소·밴드 미영속 발견) → V5.1.0(band set 거부 재현·PB12 가설 반증) → ⭐⭐ **V5.1.1 전 항목 통과 — 근본원인 = nwm=0(P2P 모드)에서 LoRaWAN 밴드설정 API 거부**(수정 = LoRaWAN 전환+재부팅 후 band set, 우리 질의② 적중·PB12 하드웨어 무죄). ABP 002F642F 주기송신 + 다운링크 RX 2회 = E2E 성립. **PPK2 소비전류**: 절전 12.26µA·사이클 23.7µAh·SB-D02 19Ah ≈ **수명 15.3년**(에너지 TX 86% — 레버 = PA 최적화·DR 확인).
- **V5.1.2(prod·DIAGoff) 양산 100대 flash 착수 — 5/100 완료**: 1·2호기 RPi4 투명프록시로 KR920 송신·서버 다운링크·재부팅 0 전구간 입증 + 게이트웨이 신규 3대 송신 확증.
- ⭐⭐ **J-Link 양산 flash 워크플로 확립(12/3)**: SEGGER JLink.exe **V9.82**(클론이라 V8.18 거부·V9.82 연결), loadfile implicit reset&halt로 **양산 sleep(DIAGoff) 보드도 1발 flash** — ST-Link가 못 푼 "자는 보드 재flash" 해소. 교훈: 클론 ST-Link 하머링 금지(gentle 1.5초+)·NRST 배선이 프로브 USB 교란·test FW는 SWD 핀(PA13/14) 회피 설계 필수(blink FW 보드 재flash 차단 사례).
- **사용자 자급자족 도구**: `LiveCow_flash\flash.bat`(더블클릭 연속 flash·firmware.hex 고정이름·MD5 자동 버전추적·사용설명서 HTML) — 사용자 확인 "훨씬 안정적". 인코딩 함정 2건(JLink 한글경로 불가·bat ASCII 필수).

### ② Collar — 하드웨어 근본결함 3건 전부 규명·해소 + sub-vault 승격 + 필드 GPS ⭐⭐

- ⭐ **V1.2 샘플 3대 3V3-GND 0Ω 단락 근본원인 확정(12/1)**: **U5 SAM-M10Q 회로도 배선오류 — GND핀 4·5에 3V3 연결**(u-blox 공식 핀표 대조·넷리스트·육안 3중 실증, 전 IC 무죄). 결함은 10-24 V1.0부터 존재 — 양성검증만 해 놓친 교훈 → **발주 전 3중 게이트 제정**(전원넷 전수감사·핀 전수 매트릭스·설계동결 diff). 사용자 리워크(패드 고립+점퍼) 타당 검증.
- **WHM110A(HaLow) AT 무응답 근본 해소(12/2~3)**: 원인 = **정식 AT 펌웨어 부재**(모듈 HW·배선·회로도 전부 무죄) → FirmwareFlashTool로 ATCMD 펌웨어 주입·KR 부팅 입증(country=KR·MAC 정상) → **nRF↔WHM110A UART1 AT 실왕복 개통(12/3)**. 벤치 디버그 체인 개통(PCA10040 J-Link + 공장 FW System OFF 절전은 `nrfjprog --recover`로 해소).
- **충북대 Collar 2대 HaLow E2E 전수 입증(11/28, uttec 벤치)**: 벤치패치 3건 후 10분 주기 연속 수신(seq 순차·CRC16+identity ACK 계약 일치), 자체 수신기·웹 대시보드 구축. + 캡슐 V10 TP8 펌웨어 플래싱 안내서(11/29)·UART/BOOT0 설계의도 답신(11/30, 양산 빌드 `-DKEEP_UART_OPEN=0` 누락 금지) 발행.
- ⭐⭐ **GPS SAM-M10Q NMEA 0바이트 근본해결(12/4)**: nRF TWIM·gpio-i2c **둘 다 I2C 클럭스트레칭 미지원**이 원인 → **clock-stretch-aware 전용 비트뱅 드라이버**로 해소. 필드 GPS 펌웨어+원격 대시보드 구축·**3대 전수 flash·드라이버 D0~D6 전수 PASS**·2번 보드 fix 12위성 좌표 HaLow 전송 성공.
- ⭐ **Collar 내부 sub-vault 승격(12/3, 사용자 확정)**: 캡슐(양산·마무리)=본 log / **Collar(시작)=`목걸이_Collar과제/` sub-vault**(자체 CLAUDE.md·log.md 단일출처, 본 log엔 포인터만) — Collar 과제가 독립 실행 트랙으로 격상.

## 진행 상태 (2026-11-23 staleness cascade)

**두 축 — 캡슐(필드테스트 생존 실증) + Collar(샘플 100개 생산 중)**

### ① 캡슐 — 5대 필드테스트 3주 두절 규명 + 5/5 전수 생존 실증 (11-17 milestone)

- **모니터링 3주 두절(10-27 이후) 근본원인 2중**: crontab에 NS/프록시 `@reboot` 키퍼 부재 + 11-17 게이트웨이 재부팅이 uci `proto`를 mqtt로 변경 → pkt_fwd가 server_address를 127.0.0.1 강제 → rpi4 미도달. **모니터링만 죽었고 단말은 전부 생존**.
- ⭐ **5/5 전수 생존 확증**: fcnt ~6090~6300 = **3주 무중단·재부팅 0**·배터리 3.65V + **Livecare가 5대 전부에 다운링크 응답 = BNOW 서버 ABP 등록·양방향 통신 입증** — 10-27 "이상없음" 보고가 오히려 강화됨.
- **지속성 복구**: 투명프록시(`udp_proxy.py` = GW→rpi4→Livecare 전달+복호탭, 영구 모니터링 정답) + 2중 키퍼(@reboot/2분 crontab + redirect_watch proto=udp 패치) = 재발방지.
- 외부 대기(BNOW 회신) 불변: V5.0.4 소스·DevAddr·회로도 조치 승인.

### ② Collar — 샘플 100개 JLCPCB 생산 재개 (11-18)

- 주문 **5039162A-Y72**(발주본 V1.2) — JLCPCB 리뷰에서 패널라이징 상/하 2mm 스페이싱·비용 갱신 요구 → 수용 영문 회신 발송(사용자) → **생산 재개**. 입고 시 실물확인 2건 carry: RF_LoRa/RF_BT 안테나 회로(트레이스안테나 여부) + BOM C25744 대체 반영.

## 진행 상태 (2026-10-27 delivery 정리 cascade)

**두 축 진행 — 캡슐(마무리 단계 ≈90%) + Collar 과제(설계 초반 ≈30%)**

### ① 캡슐 프로젝트 (#156763 LiveCow LoRa)
- **시제품 5대 제작·전수검증 완결**(10/27) — 통제NS ABP 복호 + 7시간 무재부팅 운영 실증 → **BNOW 검증결과 보고서 발행**(`개선/BNOW회신/BNOW_보고_5대시제품_검증결과_2026-10-27.pdf` + 회로도 ver7 검토 보고).
- **외부 대기(BNOW 회신)**: V5.0.4 소스 요청 · DevAddr ABP 등록 · 회로도 조치 A/B/C 승인.
- 잔여 마무리(vault 소관): 배터리 멀티미터 대조(👤 실측) · DHCP 고정할당 + proxy 지속성(👤 현장) · 활동 임계 벤치튜닝(저우선).

### ② Collar 과제 (LoRa+HaLow 목걸이, 충북대)
- 설계 인수(10/21) → **RAK4630 아키텍처 전환 확정** → P0 설계 인수검증 단계(ERC·BOM 조달성·open-gate 5건: XTSD footprint·USB-C·배터리입력·WHM pin28·TPS2116 HIL).
- **외부 대기**: 충북대 설계변경 설명자료(10/24 발행) 회신 → P0 착수.
- 미결 확인 상위: LoRa 링크 방식(sniff vs P2P) · 목걸이 펌웨어 소스 유무 · 배터리 선정(GPS 상시 구동 병목·KC 경로).

## 진행 상태 (2026-10-31 staleness cascade — vault log 10-29~31 직접 대조) ⭐⭐

**두 축 모두 대폭 전진 — Collar가 "설계 초반"에서 "과제 확정·포팅 본궤도"로, 캡슐이 "회신 대기"에서 "100대 발주 트리거 대기"로.**

### ① Collar 과제 — 진행 확정(600만) + RAK4630 포팅 실링크 실증

- **과제 진행 확정 (10-29, 사용자 결단)**: 하드웨어 단계만(펌웨어 본개발·제주실증 범위외 명시) **총 600만 VAT별도**(PCB설계 100 / 샘플 5대 200 / 확대 20대 300, 착수50/검수50) 진행계획서(제안서) 발행 — RAK4630 적용 설명 3장 포함. 캡슐 단발을 넘는 **후속 수주 구조가 금액으로 구체화**.
- **충북대 펌웨어 소스 수령 (10-29, 제안서 당일 송부 = 진행 신호)**: Collar_P2P_FailSafe_v2(STM32U545, 881파일). ★P2P 공중 파라미터 전부 소스 명시(922.1MHz/SF9/BW125/sync 0x1424) → **동결표 박제 = 내장 SX1262로 공중 호환 재현 가능** 확정. 포팅 범위 = collar_p2p_lab(AT 모뎀 상태머신) 단독 재설계 + port 치환, 프레임워크 = NCS(Zephyr) 확정.
- **FW0·FW1 완료 (10-30~31)**: 커스텀보드 collar_rak4630 + 브링업 하네스 D0~D6 빌드 PASS → radio 치환층 app_collar 빌드 PASS(58.5KB). 샘플 도착 즉시 SWD flash 가능.
- ★ **발주 회로도 치명결함 차단 (10-30)**: PCB PAD_NET 273개 전수 복원 검토 → WHM110A RF 경로 R20 1k+1nF 션트(**HaLow 사망급**) 발견 → 사용자 당일 수정·V1.1 재검증 완결. 10-25 신설한 "넷 연결성 전수 검증 게이트"([[gaps]])가 **발주 전 내부 검토로 치명결함을 차단한 첫 실증**.
- ⭐⭐ **milestone (10-31): RAK3172↔RAK4630 LoRa P2P 양방향 실링크 실증(FW2상당)** — 공중 동결표 그대로 **Zephyr sx126x ↔ RUI3 P2P 호환 확정** = RAK4630 전환의 핵심 전제 실물 검증(RSSI -75~-88/SNR 10~11, 연번 무손실). FW3은 이 벤치에서 실프레임 검증 가능.
- **11-04(수) 14:00 충북대 미팅** 자료 발행(진행경과·20대 로드맵·확정요청 6건) — 차기 외부 일정.

### ② 캡슐 (#156763) — 수신율 보고 + V10 최종발주본 박제

- **수신율 모니터링 BNOW 보고 발행 (10-29)**: 안정 4.4h 데이터전달률 1·2·4·5호 100% / 3호 96.3%, 운영중 재부팅 0. ★게이트웨이 Livecare 서버 복귀 = 숨은 결함 2건 동시 교정(server 127.0.0.1 + **proto udp→mqtt가 두절의 숨은 원인**) → MQTT PUBLISH 실증. ABP 세션키 규명(NwkSKey=AppSKey=DevEUI×2) — BNOW 등록 시 키 명시 전달 준비.
- **캡슐 100대 발주본 = LiveCow-V10 박제 (10-31)**: BOM 실측 **U3=BMA400 회귀 확정**(BMA456 미채택 → **펌웨어 포팅 불요**). **발주 트리거 = PCBA 제조사에 BMA400 입고 도착**.
- 외부 대기 갱신: BNOW 회신(V5.0.4 소스·DevAddr ABP 등록·BMA400 입고) + 충북대 11-04 미팅.

## 진행 상태 (2026-11-02 cascade) — onDevice_AI와 첫 기술 연계 축 (ondevice-claude 카드 `2026-11-02-003`) ⭐

- **livecow(위시캣 수주) ↔ [[onDevice-ai|onDevice_AI]](제품 R&D)의 첫 기술 연계**: Collar/캡슐의 LoRa 하드웨어(**RAK3172 = STM32WLE5**)가 onDevice_AI 보드 매트릭스에 16번째 보드로 편입 → R48 제스처 INT8 모델이 **CMSIS-NN 10.71ms·정확도 100%**로 포팅 성립(LoRaWAN 스택 RUI3와 단일 칩 공존).
- **양방향 가치**: livecow에는 **"LoRa + 제스처 AI 단일 칩" 확장 제안 거리**(캡슐·Collar에 온디바이스 거동 분류 탑재 여지) / onDevice_AI에는 **LoRa 축 신규**(축산·원격 자산 모니터링 = Stage 4 시나리오 C의 BLE 자리에 LoRa 변형).
- **NDA 경계 운영**: 측정은 livecow(NDA) 벤치에서 수행, onDevice_AI·myWiki 박제는 **일반 기술 사실만**(BNOW/CBNU 식별 정보 제외). → NDA 경계 분리 운영 사례.

## 진행 상태 (2026-11-06 staleness cascade — vault log 11-04~06 직접 대조) ⭐⭐

**Collar가 "포팅 본궤도"에서 "PCB 발주 완료"로 전진 — 설계비 100만 구간 산출물(PCB) 발주 = 수주 이행 진입. 캡슐은 V10 발주자료 BNOW 공급처 수배 단계.**

### ① Collar 과제 — PCB 발주 완료 + 견적 + 발주 전 회로도 검토

- ⭐ **Collar PCB 발주 완료 (11-06)**: 사용자가 `Downloads/collar`에서 PCB 레이아웃 완성 → **EasyEDA Pro → JLCPCB 원클릭 발주**(로컬 Gerber 없음 정상). 넷리스트(회로)는 **V1.1과 동일**(부품 72개 불변, 추가 C1/C2/R7·삭제 C25/C26/R20 = V1.1 WHM110A RF 수정분), 변경 실체는 **PCB 레이아웃**(collar.eprj2 2.86→3.17MB). → Collar 과제가 설계→**발주(제작) 단계**로 전진 = 진행계획서 "PCB설계 100만" 구간 이행.
- **박제**: `목걸이_Collar과제/30_PCB설계/발주확정_V1.2_2026-11-06/`(펌웨어 제외 전체 11.54MB, SHA256SUMS 27개) + `collar_2026-11-06-18-05.epro2`=발주본 평문 쌍둥이(넷리스트 파싱 가능) → V1.1 백업 부재 해소.
- ⚠️ **발주 전 회로도 검토(6p 정독+넷리스트) — 미결 리스크 1건 기록 보존**: **RAK4630 RF_LoRa(pin37)·RF_BT 둘 다 No-Connect**, 안테나 커넥터는 JP1(WHM110A HaLow) 1개뿐 = **회로도상 LoRa/BLE 안테나 넷 부재**. 캡슐↔목걸이 LoRa P2P(10-31 실증)가 핵심인데 LoRa 안테나 넷이 없음 → **PCB 트레이스 안테나 처리 여부 실물 확인 필요**(미확인, 사용자 발주 결정으로 종결·기록 보존). 🟡 SAM-M10Q V_BCKP NC(GPS 콜드스타트). ✅ BMI270 I2C·전원부(BQ24075/TPS63802)·배터리 분압 정상.
- **견적 발행 (11-04)**: WHM110A 단가 **€18.35≈₩27,600**($20.5, ECB 2026-11-03) 삼각검증 확정. Collar BOM 100개 재료비 **1보드 $72.08 / 100보드 ₩9.69M**. **충북대 Collar 납품 견적서 발행**(50대 850만 / 100대 1500만 VAT별도, 목표가 역산 일치, 금지어 0건·'시장가격' 표기).
- **BOM 품절 대체**: I2C2 풀업 R5·R11=10kΩ **C3017497 LCSC 품절** → **C25744**(UNI-ROYAL 0402 ±1%, 재고 ~740만, JLCPCB Basic). 발주 BOM 반영 여부 확인 carry.

### ② 캡슐 (#156763) — V10 발주자료 BNOW 공급처 수배

- **캡슐 V10 BOM 공급처 수배용 재작성 (11-05)**: BNOW 공급처 수배용으로 유통 품번(LCSC C번호) 제거 + IC 정확 MPN 규명. ★ **IC 6종 확정** — U1=**RAK3172-9-SM-I**(RAKwireless, KR920 `-9`·U.FL `-I`, WebSearch C19723905 대조) / U2=TMP117AIYBGR / U3=BMA400 / U4=**TPL5010DDCR**(TI 워치독) / U5=TPS7A0233DBVR / U6=DRV5032FADBZR / D1=FM-B2020RGBA-HG. 수동소자는 "범용 동등품". 발송 전 확인 carry = 수량 기준(1보드 vs 100대)·U4 실장 여부.
- 외부 대기(BNOW): V5.0.4 소스·DevAddr ABP 등록·**BMA400 입고(100대 발주 트리거)**. 발주본 = LiveCow-V10(U3=BMA400 회귀, 펌웨어 포팅 불요).

## 사업적 의미

- 위시캣 → delivery 실행 전환 사례([[위시캣활동]] lifecycle). LoRa 기술 근거는 [[lora]] hub와 횡단 — 축산(캡슐·Collar)은 수조·조명 이은 LoRa 응용 축.
- Collar 과제 = 캡슐 단발을 넘는 **후속 과제 연결(충북대)** — 수주 구조 확장 신호.

## 관련 페이지

- [[위시캣활동]] — #156763 lifecycle 원류
- [[lora]] — LoRa 기술 근거 hub (E22·망 구성·표준단말)
- [[양산제품]] — nRF52/LoRa 양산 자산 매칭
- [[vault-registry]] — vault 목록 단일 출처
