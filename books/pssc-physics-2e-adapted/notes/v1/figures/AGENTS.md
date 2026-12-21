# notes/v1/figures — 插图资产与 CeTZ 模块

## OVERVIEW
讲义全部插图的来源目录：546 张裁图 PNG + 26 个 `chNN-figures.typ`（CeTZ 重绘，共 301 个 `fig-N-M()`，约 8.5k 行）。只放图与图源码，不放正文。

## STRUCTURE
```
fig-N-M.png / fig-N-Ma.png   扫描页裁图（灰度；彩色图版 plate-*.png；答案图 ans-*.png）
part-1…4.png                 Part 扉页图
chNN-figures.typ             该章图模块，导出 fig-N-M() 函数
```

## WHERE TO LOOK
| 要做的事 | 位置 |
|---|---|
| 调重绘图的坐标、线形、标注 | 对应 `chNN-figures.typ` 里的 `fig-N-M()` |
| 重裁照片 | 用 `tools/crop.py` 重裁后覆盖同名 `fig-N-M.png` |
| 判断某图是裁图还是重绘 | 章文件头注释的插图清单，或本目录该章 .typ 里有无同名函数 |
| 找共享绘图辅助 | 各模块文件顶部（只在该文件内共享） |

## CODE MAP
- 模块头固定：`#import "@preview/cetz:0.4.2": canvas, draw`；需要矢量记号才加 `#import "../lib.typ": vect`（仅 ch20/21/24/27 四个模块）。
- 图函数：`#let fig-N-M() = canvas(length: 1cm, { import draw: *; … })`；大图模块用局部 `plot(w, h, xr, yr, …)` 绘图框架（ch05 43 个图、ch23 16 个图共享一套）。
- 局部辅助只在本文件内共享：`p(x, y)` 像素→cm 映射、`fs` 字号、`lw` 线宽、`sm()` 平滑、`crv/dline/sline/dot` 线型。跨章不复用，改动只影响本模块。

## CONVENTIONS
- 坐标来源写进文件头注释：在扫描页上按 dpi 像素量取（`tools/render.py … --grid 100`），y 向下，经本地映射换成 cm；何时量的、哪个 dpi 要记下。
- 标注一律真文字：`text(size: 8pt)[…]`，中文、希腊字母、单位照原书；不用图片贴片或路径描字冒充标注。
- 图内不写图题——题注由章节里的 `#fig(...)[…]` 给；图号也由 `#fig` 的 tag 生成。
- 与扫描页不完全一致的图，在图函数上方写 `// 近似：…` 说明简化点；ch26–28 做过与原图叠加校验，其余章未做。
- 颜色只用于彩色图版（`plate-*.png` 由 crop.py 的 `color` 参数生成）；其余一律灰度。

## ANTI-PATTERNS
- 不在章节文件里内联写 CeTZ；绘图源码只放本目录的章模块。
- 哪些图该裁图而不是重绘：分流规则见根 AGENTS.md。
- 重绘不得凭空补标签、刻度、数据点或箭头；原书没有的不加。
- 不改命名：裁图 `fig-N-M[a…].png`（章节号不补零），函数 `fig-N-M()`；改名会断对应章的 `#fig` 调用与 import 符号表。
- 删/改导出函数必须同步该章的 `#import "figures/chNN-figures.typ": …` 符号列表，否则编译报未定义。

## COMMANDS
```bash
# 在原书页上打网格量坐标（输出 tmp/pages/pdfNNN-grid.png）
uv run --with pypdfium2 --with pillow python -I tools/render.py 100 472 --grid 100
# 重裁：坐标为网格图上读到的像素值，默认 150 dpi 框、按 200 dpi 输出
uv run --with pypdfium2 --with pillow python -I tools/crop.py 472 x0 y0 x1 y1 notes/v1/figures/fig-25-2.png 150
```

## NOTES
- `figures/` 的 PNG 正常入库；`.gitignore` 挡的是 `*.pdf`、`original/`、`fonts/`、`build/`、`tmp/`、`output/`、`.venv/`、`AGENTS.local.md` 等，不含本目录。
- 裁完必须打开 PNG 检查：不能带进相邻正文或图题，也不能把图截断。
