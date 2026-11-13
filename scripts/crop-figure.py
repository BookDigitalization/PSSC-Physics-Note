"""从原书扫描页裁剪照片／半色调插图，输出灰度 PNG 到 figures/。

一律经 uv 调用：
  uv run python scripts/crop-figure.py "original/...pdf" --page 9 \
      --rect 120,300,1700,900 --dpi 200 --out books/pssc-physics-2e-zh/figures/fig2-1.png

--rect 是整页像素坐标 (x0,y0,x1,y1)，按 --dpi 计，与
  uv run python scripts/render-pages.py ... --dpi 200 --grid 100
输出的网格数字一致（用网格图读坐标，不要凭缩放显示估）。
印刷页码 -> PDF 页序的映射与 render-pages.py 的 SEGMENTS 保持一致。

照片／写实插画保留灰度层次，不做二值化（会毁掉半色调细节）；
线条图、坐标图、矢量图一律 CeTZ 重绘，不要用本脚本输出位图顶替。
"""
from __future__ import annotations

import argparse
from pathlib import Path

import pymupdf

# 印刷页码 -> PDF 页序(1 起计)，与 scripts/render-pages.py 的 SEGMENTS 同步。
SEGMENTS = ((2, 302, 22), (303, 686, 24))


def printed_to_pdf(page_no: int) -> int:
    for lo, hi, offset in SEGMENTS:
        if lo <= page_no <= hi:
            return page_no + offset
    raise SystemExit(f"印刷页 {page_no} 不在 p.2–686 范围内；前置页请用 render-pages.py --raw")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("pdf", help="原书扫描 PDF 路径")
    ap.add_argument("--page", type=int, required=True, help="印刷页码，如 9")
    ap.add_argument("--rect", required=True, help="x0,y0,x1,y1（--dpi 下的整页像素坐标）")
    ap.add_argument("--dpi", type=int, default=200)
    ap.add_argument("--out", required=True, help="输出 PNG 路径")
    args = ap.parse_args()

    pymupdf.TOOLS.mupdf_display_errors(False)
    src = Path(args.pdf)
    if not src.is_file():
        raise SystemExit(f"找不到扫描 PDF：{src}")

    try:
        x0, y0, x1, y1 = (float(v) for v in args.rect.split(","))
    except ValueError:
        raise SystemExit("--rect 需要四个数字：x0,y0,x1,y1")
    if not (x0 < x1 and y0 < y1):
        raise SystemExit("--rect 必须满足 x0 < x1 且 y0 < y1")

    doc = pymupdf.open(src)
    pdf_page = printed_to_pdf(args.page)
    page = doc[pdf_page - 1]
    scale = 72.0 / args.dpi
    clip = pymupdf.Rect(x0 * scale, y0 * scale, x1 * scale, y1 * scale)
    page_width, page_height = page.rect.width / scale, page.rect.height / scale
    if x1 > page_width + 1 or y1 > page_height + 1:
        raise SystemExit(
            f"--rect 超出页面：{args.dpi} dpi 下整页约 {page_width:.0f}×{page_height:.0f} px"
        )

    pix = page.get_pixmap(
        dpi=args.dpi, clip=clip, colorspace=pymupdf.csGRAY, alpha=False
    )
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    pix.save(out)
    print(f"{out}  <- PDF {pdf_page} (p.{args.page}), {pix.width}×{pix.height} px, gray")


if __name__ == "__main__":
    main()
