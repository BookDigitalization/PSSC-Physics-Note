"""按原书印刷页码渲染 PSSC Physics 第二版的扫描页（PyMuPDF）。

一律经 uv 调用：
  uv run python scripts/render-pages.py "original/...pdf" 9-13 --dpi 150
  uv run python scripts/render-pages.py "original/...pdf" 9-13 --dpi 200 --grid 100 --out build/pages/a
  uv run python scripts/render-pages.py "original/...pdf" 0-21 --raw --dpi 150   # 前置页/插页按 PDF 页序(0 起计)
"""
from __future__ import annotations

import argparse
from pathlib import Path

import pymupdf

# 2026-11-12 核对：印刷页码 -> PDF 页序(1 起计)。
# PDF 1-21 为前置页(罗马页码)，PDF 22 空白，PDF 23 为 Part I 扉页(原书 p.1)。
SEGMENTS = ((2, 302, 22), (303, 686, 24))
# 不占印刷页码的彩色图版插页：PDF 页(1 起计) -> 图版号范围。
# 经 PDF 326 扫描核实：该页除 18-G 外另有 18-H，故彩色图版范围为 18-A…18-H
# （权威表原只记到 18-G，已订正）。此处的值仅作渲染日志标注，不构成编号范围声明；
# 范围以 books/pssc-physics-2e/CHAPTERS.md 为准。
PLATES = {325: "18-A", 326: "18-G"}


def printed_to_pdf(page_no: int) -> int:
    for lo, hi, offset in SEGMENTS:
        if lo <= page_no <= hi:
            return page_no + offset
    raise ValueError(
        f"印刷页 {page_no} 不在已核对范围内（p.2-686）；前置页与图版插页请用 --raw"
    )


def parse_range(spec: str) -> list[int]:
    pages: list[int] = []
    for part in spec.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            a, b = part.split("-", 1)
            pages.extend(range(int(a), int(b) + 1))
        else:
            pages.append(int(part))
    return pages


def draw_grid(page: pymupdf.Page, dpi: int, step: int) -> None:
    """在页面上叠真实像素坐标网格（只改内存中的页，不写回原 PDF）。"""
    scale = 72.0 / dpi
    width_px = page.rect.width / scale
    height_px = page.rect.height / scale
    for x in range(0, int(width_px) + 1, step):
        px = x * scale
        page.draw_line((px, 0), (px, page.rect.height), color=(0.1, 0.6, 0.8), width=0.35)
        if x % (step * 2) == 0 and px + 12 < page.rect.width:
            page.insert_text((px + 2, 10), str(x), fontsize=6, color=(0.1, 0.4, 0.7))
    for y in range(0, int(height_px) + 1, step):
        py = y * scale
        page.draw_line((0, py), (page.rect.width, py), color=(0.1, 0.6, 0.8), width=0.35)
        if y % (step * 2) == 0 and py + 10 < page.rect.height:
            page.insert_text((2, py + 8), str(y), fontsize=6, color=(0.1, 0.4, 0.7))


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("pdf", help="原书扫描 PDF 路径")
    ap.add_argument("pages", help="页范围，如 9-13,20；--raw 时为 PDF 页序(0 起计)")
    ap.add_argument("--dpi", type=int, default=150)
    ap.add_argument("--grid", type=int, default=0, help="网格像素间距（如 100），同时输出 *-grid.png")
    ap.add_argument("--out", default="build/pages")
    ap.add_argument("--raw", action="store_true", help="按 PDF 页序(0 起计)，用于前置页与图版插页")
    args = ap.parse_args()

    pymupdf.TOOLS.mupdf_display_errors(False)
    src = Path(args.pdf)
    if not src.is_file():
        raise SystemExit(f"找不到扫描 PDF：{src}")
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    doc = pymupdf.open(src)

    for n in parse_range(args.pages):
        if args.raw:
            pdf_page = n + 1
            stem = f"raw-{n:04d}"
        else:
            pdf_page = printed_to_pdf(n)
            stem = f"p{n:04d}"
        if not 1 <= pdf_page <= doc.page_count:
            raise SystemExit(f"PDF 页 {pdf_page} 超出范围（共 {doc.page_count} 页）")
        page = doc[pdf_page - 1]
        pix = page.get_pixmap(dpi=args.dpi, alpha=False)
        pix.save(out / f"{stem}.png")
        print(f"{stem}.png  <- PDF {pdf_page}" + (f"  (plate {PLATES[pdf_page]})" if pdf_page in PLATES else ""))
        if args.grid:
            draw_grid(page, args.dpi, args.grid)
            page.get_pixmap(dpi=args.dpi, alpha=False).save(out / f"{stem}-grid.png")
            print(f"{stem}-grid.png  (grid {args.grid}px)")


if __name__ == "__main__":
    main()
