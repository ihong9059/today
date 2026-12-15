# UTTEC 브랜드 로고 자산 (전사 공용 단일 소스)

> 앞으로 **모든 서류**(견적서·제안서·보고서·웹·이메일·슬라이드)는 이 폴더의 로고·색을 기준으로 사용한다.
> 원본 가이드(상세 규칙): `C:\todo\psp\09_브랜드_로고\UTTEC_브랜드가이드_심서방전달.html`
> 엔티티: [[uttec]] (myWiki). 색/규칙 변경은 **여기 + 원본 가이드**에서만.

## 로고 = 레몬형 심볼 + UTTEC 워드마크 (+ 사업부 태그)
글꼴 Montserrat(없으면 Arial 폴백) · 비율·간격 임의 변경 금지.

## 파일 목록
| 파일 | 용도 |
|---|---|
| `uttec-logo.svg` | **기본 로고**(네이비, 밝은 배경). 파비콘·헤더 겸용 |
| `uttec-logo-white.svg` | 어두운 배경용(흰색 반전) |
| `uttec-psp.svg` / `uttec-edu.svg` / `uttec-auto.svg` | 3대 사업부 변형(태그+포인트색) |
| `brand.py` | 프로그램용 — `from brand import logo_svg, COLORS` |
| `brand.css` | 웹/HTML 색상 변수(`--uttec-*`) |
| `logo-snippet.html` | 복사·붙여넣기용 인라인 SVG/`<img>` 예시 |
| `png/` | 래스터(PPTX·Word·이메일)용 PNG. `make-png.py`로 생성 |

## 색상
| 용도 | HEX |
|---|---|
| UTTEC 네이비(기본) | `#0E2A47` |
| PSP 블루 | `#2563EB` |
| EDU 그린 | `#059669` |
| AUTO 앰버 | `#EA580C` |
| 구분선 그레이 | `#D7DEE6` |

## 문서별 삽입 방법
- **견적서(표준 엔진)**: 자동 적용됨 — `templates/견적서/render.py`가 헤더에 로고를 넣고 브랜드색(네이비→블루)을 씀. 별도 작업 불요.
- **HTML 문서**: `logo-snippet.html`의 인라인 SVG를 붙여넣거나 `<img src=".../assets/brand/uttec-logo.svg">`. 색은 `brand.css` 변수 사용.
- **HTML→PDF**: 인라인 SVG 권장(로컬 폰트 규칙 `feedback_pdf_local_font_no_type3` 준수 — 웹폰트 미사용, Arial 폴백으로 Type3 0).
- **Python 문서 빌더**: `sys.path.insert(0, r"C:\todo\today\assets\brand")` 후 `from brand import logo_svg` → `logo_svg("psp", h=34)`.
- **PPTX·Word·이메일**: `png/` 의 PNG(투명 배경) 삽입. 없으면 `python make-png.py` 로 생성.

## 사용 규칙 (가이드 §5)
- ✔ 밝은 배경=네이비 채움 / 어두운 배경=흰색 반전.
- ✔ 로고 주변 심볼 높이의 ½ 이상 여백(clear space).
- ✔ 최소 가로 120px. 그 이하는 심볼만.
- ✘ 비율 왜곡·색 임의 변경·그림자/외곽선 추가·태그 폰트 교체 금지.
