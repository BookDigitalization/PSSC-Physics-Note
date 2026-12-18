"""成书 PDF 自动检查：页数、书签、文本层、字体；可选生成缩略图。

一律经 uv 调用：
  uv run python scripts/audit-pdf.py build/pssc-physics-2e.pdf --sheets build/sheets
  uv run python scripts/audit-pdf.py build/pssc-physics-2e.pdf --strict   # 有问题时退出码 1
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import pymupdf

# 允许的 OFL / Typst 内置字体族名（片段匹配）。
ALLOWED = (
    "New Computer Modern",
    "NewCMMath",  # New Computer Modern Math，OFL 1.1，Typst 公式默认字体
    "NewCM",
    "Libertinus",
    "Noto Serif SC",
    "Noto Sans SC",
    "NotoSerifSC",  # 可变字体实例化后的嵌入名（如 NotoSerifSC-ExtraLight）
    "NotoSansSC",  # 同上（如 NotoSansSC-Thin）
    "LXGW",
    "DejaVu",
)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("pdf")
    ap.add_argument("--sheets", help="生成每 20 页一张缩略图的目录")
    ap.add_argument("--strict", action="store_true", help="发现问题时退出码 1")
    args = ap.parse_args()

    pymupdf.TOOLS.mupdf_display_errors(False)
    src = Path(args.pdf)
    if not src.is_file():
        raise SystemExit(f"找不到 PDF：{src}")
    doc = pymupdf.open(src)
    toc = doc.get_toc()
    print(f"pages: {doc.page_count}")
    print(f"bookmarks: {len(toc)}")

    empty = [i + 1 for i, page in enumerate(doc) if len(page.get_text().strip()) < 20]
    print(f"pages without text layer: {len(empty)}" + (f" -> {empty[:20]}" if empty else ""))

    fonts = set()
    for page in doc:
        for entry in page.get_fonts(full=True):
            fonts.add(entry[3])
    print("fonts: " + (", ".join(sorted(fonts)) or "(none)"))
    bad = sorted(f for f in fonts if not any(a.lower() in f.lower() for a in ALLOWED))
    if bad:
        print("WARN non-OFL/unknown fonts: " + ", ".join(bad))

    if args.sheets:
        out = Path(args.sheets)
        out.mkdir(parents=True, exist_ok=True)
        for start in range(0, doc.page_count, 20):
            doc[start].get_pixmap(dpi=48, alpha=False).save(out / f"sheet-{start + 1:04d}.png")
        print(f"sheets: {(doc.page_count + 19) // 20} -> {out}")

    problems = len(empty) + len(bad) + (0 if toc else 1)
    if args.strict and problems:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
