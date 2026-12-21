"""渲染原书页为 PNG。用法（必须带这两个 --with）：
uv run --with pypdfium2 --with pillow python -I tools/render.py <dpi> <PDF页号...> [--grid 100]
PDF 页号从 1 起；输出 tmp/pages/pdfNNN.png（灰度）。--grid N：每 N 像素画一条带坐标数字的网格线，
坐标即该 dpi 下的像素坐标，量坐标/定裁剪框用。"""
import sys, pypdfium2 as pdfium
from PIL import ImageDraw
SRC = "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf"
a = sys.argv[1:]; grid = 0
if "--grid" in a:
    i = a.index("--grid"); grid = int(a[i + 1]); del a[i:i + 2]
dpi = int(a[0]); d = pdfium.PdfDocument(SRC)
for n in map(int, a[1:]):
    im = d[n - 1].render(scale=dpi / 72).to_pil().convert("L")
    suffix = ""
    if grid:
        im = im.convert("RGB"); g = ImageDraw.Draw(im)
        for x in range(0, im.width, grid):
            g.line([(x, 0), (x, im.height)], fill=(255, 0, 0), width=1); g.text((x + 2, 2), str(x), fill=(255, 0, 0))
        for y in range(0, im.height, grid):
            g.line([(0, y), (im.width, y)], fill=(0, 0, 255), width=1); g.text((2, y + 2), str(y), fill=(0, 0, 255))
        suffix = "-grid"
    im.save(f"tmp/pages/pdf{n:03d}{suffix}.png")
