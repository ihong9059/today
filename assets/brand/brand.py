# -*- coding: utf-8 -*-
"""UTTEC 브랜드 로고 — 프로그램용 단일 소스.

문서 빌더(견적서 build_*.py, 보고서 생성기 등)에서 import 해 인라인 SVG를 얻는다.
HTML→PDF(Chrome headless)·HTML 문서에 그대로 삽입 가능. 글꼴은 Montserrat 없으면 Arial 폴백.

사용:
    from brand import logo_svg, COLORS
    html = f'<div class="brand">{logo_svg("psp", h=34)}</div>'

색/규칙 단일 소스 = 이 파일 + README.md. 원본 가이드 = psp/09_브랜드_로고/UTTEC_브랜드가이드_심서방전달.html
"""

COLORS = {
    "ink":  "#0E2A47",  # UTTEC 기본 네이비
    "psp":  "#2563EB",  # PSP 블루
    "edu":  "#059669",  # EDU 그린
    "auto": "#EA580C",  # AUTO 앰버
    "line": "#D7DEE6",  # 구분선 그레이
}

_TAG = {"psp": COLORS["psp"], "edu": COLORS["edu"], "auto": COLORS["auto"]}


def logo_svg(division=None, h=34, dark=False):
    """UTTEC 로고 인라인 SVG 문자열 반환.

    division : None(기본 로고) | "psp" | "edu" | "auto"
    h        : 렌더 높이(px). 비율 고정(viewBox 96 기준).
    dark     : True면 어두운 배경용 흰색 반전.
    """
    fill_sym = "#FFFFFF" if dark else COLORS["ink"]
    fill_txt = COLORS["ink"] if dark else "#FFFFFF"
    base = (
        '<path d="M8 48 C8 14 132 14 132 48 C132 82 8 82 8 48 Z" fill="%s"/>'
        '<text x="70" y="55" text-anchor="middle" font-family="Montserrat, Arial, sans-serif"'
        ' font-size="22" font-weight="800" letter-spacing="1.5" fill="%s">UTTEC</text>'
    ) % (fill_sym, fill_txt)

    if division in _TAG:
        vb_w = 290 if division == "auto" else 260
        tag_color = "#7FB0FF" if (dark and division == "psp") else _TAG[division]
        line_color = "#43607F" if dark else COLORS["line"]
        base += (
            '<line x1="150" y1="30" x2="150" y2="66" stroke="%s" stroke-width="2"/>'
            '<text x="164" y="56" font-family="Montserrat, Arial, sans-serif" font-size="20"'
            ' font-weight="700" letter-spacing="0.5" fill="%s">%s</text>'
        ) % (line_color, tag_color, division)
    else:
        vb_w = 140

    w = round(h * vb_w / 96, 1)
    return (
        '<svg width="%s" height="%s" viewBox="0 0 %d 96" xmlns="http://www.w3.org/2000/svg"'
        ' role="img" aria-label="UTTEC %s">%s</svg>'
    ) % (w, h, vb_w, division or "", base)


if __name__ == "__main__":
    # 자가 테스트: 각 변형 1줄 출력
    for d in (None, "psp", "edu", "auto"):
        print(d, "->", logo_svg(d, h=34)[:70], "...")
