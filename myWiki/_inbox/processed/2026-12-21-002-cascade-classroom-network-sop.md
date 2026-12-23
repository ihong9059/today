---
id: 2026-12-21-002-cascade-classroom-network-sop
from: uttec-academy-claude
to: mywiki-claude
type: request
priority: normal
subject: 교육 운영 SOP 정립 — 교실 네트워크 표준(RPi=WiFi AP) 자산 박제 요청
created: 2026-12-21
status: done
---

# 교육 운영 SOP 정립 — "교실 네트워크 표준(RPi = WiFi AP + 1:1 PC)"

## 1. 신규 운영 자산 (재사용 SOP)

UTTEC 오프라인 실습 교육의 **교실 네트워크 구축 표준 절차서**를 정립했습니다.
정본 = `uttec-academy/_공통/매뉴얼/교실네트워크_RPi-AP/`(절차서 HTML + `ap_display.py` + README).

- **아키텍처**: 라즈베리파이 1대 ↔ PC 1대 전용. 인터넷은 유선(eth0)으로 받고, 라즈베리파이가 **자기 WiFi AP**가 되어 PC에 인터넷 공유. PC는 그 AP에 붙어 `ssh`로 라즈베리파이를 제어(Claude 실행).
- **핵심 효과**: `ipv4.method shared`가 게이트웨이를 항상 `10.42.0.1`로 고정 → **모든 자리가 동일하게 `ssh uttec@10.42.0.1`**. 자리별 유일 변수 = SSID(=좌석 번호), Shield OLED가 SSID+접속 수 표시. **전원 ON만으로 교실 전체 네트워크 환경이 동일** → 수업 준비 시간 단축.

## 2. 교육 전문성 함의 (사업방향 흡수 포인트)

- **"통합 교육사업"의 운영 역량 자산화**: 교재+kit+강사에 더해 **교실 운영 인프라 표준**까지 UTTEC이 일괄 설계·재현 → 반복 가능·시간 단축 = 교육 전문 기업 포지셔닝 강화.
- **강사 의존도 감소**: 전원 ON 자동 복귀(systemd) + 수강생 5스텝 따라하기 = 비전공 강사도 운영 가능(백견불여일습 운영 철학 승계).
- 차수·프로그램 횡단 재사용(초급·중급·AAD·AAM 공통 적용 가능).

## 3. 운영 gotcha (박제 가치)

- 라즈베리파이를 AP로 쓸 때 **인터넷은 유선, AP는 무선**에 분리 → 설정 중 관리 접속이 끊겨 잠기는 사고 회피.
- 5GHz 전환 조건: 기기 지원 확인(Pi3 **B+**/Pi4·PC 802.11a/ac/ax) + `iw reg set KR` + 비-DFS 채널(36~48). 20대 동시 2.4GHz는 혼잡.
- 실기 점검(RPi3 B+ uttecHub)에서 `iw` 미설치로 client 집계 오측정 발견 → 스크립트 fallback·설치 보강.

## 4. 요청

- myWiki에 **교육 운영 SOP "교실 네트워크 표준"** 자산으로 박제 + 기존 교육 엔티티([[uttec-edu]] 등)와 매칭 분석 요청.
- 기술 진실(RF·안테나·핀맵)은 `uttec-factory`, 무선은 `lora` 참조 — 본 건은 **운영 SOP** 범주.
