# -*- coding: utf-8 -*-
"""SVG 로고 → 투명 배경 PNG 생성 (PPTX·Word·이메일용).

Chrome headless 스크린샷으로 각 SVG를 4배(384px 높이) 투명 PNG로 렌더.
사용: python make-png.py   → png/ 폴더에 생성
전제: Chrome 설치(견적 엔진과 동일 경로). 글꼴 Montserrat 없으면 Arial 폴백.
"""
import os, subprocess, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
OUT  = os.path.join(HERE, "png")
CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
SCALE_H = 384  # 96*4

# (파일, viewBox 가로)
ITEMS = [
    ("uttec-logo.svg", 140), ("uttec-logo-white.svg", 140),
    ("uttec-psp.svg", 260), ("uttec-edu.svg", 260), ("uttec-auto.svg", 290),
]

def main():
    os.makedirs(OUT, exist_ok=True)
    for svg, vb_w in ITEMS:
        src = os.path.join(HERE, svg)
        if not os.path.exists(src):
            print("[skip] 없음:", svg); continue
        w = round(SCALE_H * vb_w / 96)
        # SVG를 정확한 픽셀 크기로 감싼 임시 HTML (투명 배경)
        html = (
            '<!doctype html><meta charset="utf-8">'
            '<style>html,body{margin:0;background:transparent}'
            'img{display:block;width:%dpx;height:%dpx}</style>'
            '<img src="%s">' % (w, SCALE_H, svg)
        )
        tmp = os.path.join(HERE, "_tmp_%s.html" % svg.replace(".svg", ""))
        with open(tmp, "w", encoding="utf-8") as f:
            f.write(html)
        out = os.path.join(OUT, svg.replace(".svg", ".png"))
        subprocess.run([
            CHROME, "--headless", "--disable-gpu",
            "--default-background-color=00000000",
            "--force-device-scale-factor=1",
            "--window-size=%d,%d" % (w, SCALE_H),
            "--screenshot=" + out, tmp,
        ], check=False)
        os.remove(tmp)
        print("[png]", out if os.path.exists(out) else "(실패) " + out)

if __name__ == "__main__":
    main()
