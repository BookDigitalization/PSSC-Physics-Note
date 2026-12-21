"""把照片/半色调图从扫描页裁成 PNG（默认灰度）。用法：
uv run --with pypdfium2 --with pillow python -I tools/crop.py <PDF页号> <x0> <y0> <x1> <y1> <输出.png> [框所用的dpi，默认150] [color]
框坐标是在 render.py <dpi> --grid 页面图上读出的像素坐标；输出按 200 dpi 重新渲染后裁剪。
末尾加 color 则保留彩色（彩色图版用）。裁完务必 Read 输出的 PNG 检查：不能带进相邻正文或图题，也不能把图截断。"""
import sys, pypdfium2 as pdfium
SRC = "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf"
pg, x0, y0, x1, y1 = map(int, sys.argv[1:6]); out = sys.argv[6]
dpi = int(sys.argv[7]) if len(sys.argv) > 7 else 150
color = len(sys.argv) > 8 and sys.argv[8] == "color"
k = 200 / dpi
im = pdfium.PdfDocument(SRC)[pg - 1].render(scale=200 / 72).to_pil()
im = im.convert("RGB" if color else "L")
im.crop(tuple(round(v * k) for v in (x0, y0, x1, y1))).save(out)
