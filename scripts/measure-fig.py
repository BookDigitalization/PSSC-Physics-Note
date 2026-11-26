"""CeTZ 图逐点测量：把重绘图与扫描图裁剪对齐叠合，输出偏差数值与叠合图。

一律经 uv 调用（需 opencv/numpy/pymupdf，用 --with 临时提供）：
  uv run --with opencv-python-headless --with numpy --with pymupdf python scripts/measure-fig.py \
      --chapter 14 --fig fig-14-5 --page 246 --rect 120,300,1700,900 --out build/meas/14-5

--rect 为扫描页上"只含该图（不含图题和正文）"的矩形，单位是 200 dpi 整页像素
（与 render-pages.py --grid 的网格数字一致）。--page 为印刷页码。
输出：<out>-overlay.png（扫描=红，重绘=青，重合=黑）、<out>-scan.png、<out>-render.png，
以及终端数值：墨迹外框宽高比差、平均／95% 位置偏差（占外框宽度的 %）。
判读：宽高比差 >3% 说明整体比例不对；平均偏差 >1.5% 或 95% 偏差 >5% 说明有构件位置不准，
再看叠合图定位具体点，量坐标后改 figures/chNN-figures.typ。
"""
from __future__ import annotations
import argparse, subprocess, sys
from pathlib import Path
import cv2, numpy as np, pymupdf

SEG = ((2, 302, 22), (303, 686, 24))
def pdf_page(p):
    for lo, hi, off in SEG:
        if lo <= p <= hi: return p + off
    raise SystemExit("page out of range")

def ink_bbox(mask):
    rows = np.where(mask.sum(1) >= 2)[0]; cols = np.where(mask.sum(0) >= 2)[0]
    return cols[0], rows[0], cols[-1] + 1, rows[-1] + 1

def main():
    a = argparse.ArgumentParser()
    a.add_argument("--chapter", required=True); a.add_argument("--fig", required=True)
    a.add_argument("--page", type=int, required=True); a.add_argument("--rect", required=True)
    a.add_argument("--out", required=True); a.add_argument("--width", default="16cm")
    a.add_argument("--args", default="", help="传给图函数的参数，如 'true'")
    a.add_argument("--pdf", default="original/Physics, 2nd Edition.pdf")
    g = a.parse_args()
    out = Path(g.out); out.parent.mkdir(parents=True, exist_ok=True)
    ch = g.chapter.zfill(2)
    typ = out.with_suffix(".typ")
    typ.write_text(f'#import "/common/series.typ": *\n#import "/books/pssc-physics-2e/figures/ch{ch}-figures.typ": *\n'
                   f'#set page(width: {g.width}, height: auto, margin: 3mm)\n#{g.fig}({g.args})\n')
    r = subprocess.run(["typst", "compile", str(typ), str(out.with_suffix(".pdf")), "--root", ".",
                        "--font-path", "fonts", "--ignore-system-fonts"], capture_output=True, text=True)
    if r.returncode: sys.exit(r.stderr)
    rp = pymupdf.open(out.with_suffix(".pdf"))[0].get_pixmap(dpi=300, colorspace=pymupdf.csGRAY)
    ren = np.frombuffer(rp.samples, np.uint8).reshape(rp.height, rp.width)
    d = pymupdf.open(g.pdf)[pdf_page(g.page) - 1]
    x0, y0, x1, y1 = [int(v) * 1.5 for v in g.rect.split(",")]
    sp = d.get_pixmap(dpi=300, clip=pymupdf.Rect(x0 / 300 * 72, y0 / 300 * 72, x1 / 300 * 72, y1 / 300 * 72), colorspace=pymupdf.csGRAY)
    scn = np.frombuffer(sp.samples, np.uint8).reshape(sp.height, sp.width)
    sm = scn < 150; rm = ren < 150
    sb = ink_bbox(sm); rb = ink_bbox(rm)
    sm = sm[sb[1]:sb[3], sb[0]:sb[2]]; rm = rm[rb[1]:rb[3], rb[0]:rb[2]]
    sh, sw = sm.shape; rh, rw = rm.shape
    ar_s, ar_r = sw / sh, rw / rh
    print(f"scan ink bbox {sw}x{sh}px  render ink bbox {rw}x{rh}px")
    print(f"aspect w/h: scan {ar_s:.3f} render {ar_r:.3f}  diff {100*(ar_r/ar_s-1):+.1f}%")
    rr = cv2.resize(rm.astype(np.uint8) * 255, (sw, sh), interpolation=cv2.INTER_AREA) > 60
    k = max(1, round(sw / 400)); ker = np.ones((k, k), np.uint8)
    sd = cv2.dilate(sm.astype(np.uint8), ker) > 0; rd = cv2.dilate(rr.astype(np.uint8), ker) > 0
    dt_r = cv2.distanceTransform((~rd).astype(np.uint8), cv2.DIST_L2, 3)
    dt_s = cv2.distanceTransform((~sd).astype(np.uint8), cv2.DIST_L2, 3)
    e1 = dt_r[sd] / sw * 100; e2 = dt_s[rd] / sw * 100
    print(f"scan->render deviation (% of width): mean {e1.mean():.2f}  p95 {np.percentile(e1,95):.2f}  max {e1.max():.2f}")
    print(f"render->scan deviation (% of width): mean {e2.mean():.2f}  p95 {np.percentile(e2,95):.2f}  max {e2.max():.2f}")
    ov = np.full((sh, sw, 3), 255, np.uint8)
    ov[sd] = (0, 0, 255); ov[rd] = (255, 200, 0); ov[sd & rd] = (0, 0, 0)
    cv2.imwrite(str(out) + "-overlay.png", ov)
    cv2.imwrite(str(out) + "-scan.png", (~sm).astype(np.uint8) * 255)
    cv2.imwrite(str(out) + "-render.png", (~rr).astype(np.uint8) * 255)
    print("wrote", str(out) + "-overlay.png (red=scan, cyan=render, black=overlap)")

main()
