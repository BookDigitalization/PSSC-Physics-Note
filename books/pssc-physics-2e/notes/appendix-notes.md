# 书末 Appendix 录入报告（p.663–668）

录入员批次：backmatter-appendix
日期：2026-11-16

## 1. 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/back-matter/appendix.typ`，录入书末 Appendix 全部 **p.663–668（6 页）**，含三部分：
  1. `Table of Trigonometric Functions`（sin 表 p.663–664、tan 表 p.665–666，各 90 行）
  2. `Physical Constants and Conversion Factors`（p.667，9 条物理常数 + 3 条换算因子）
  3. `Table of the Elements`（p.668，103 个元素 + 表下 Note）
- 印刷页→PDF 映射：p.663–668 = PDF 687–692（printed + 24，见 `scripts/render-pages.py` 的 `SEGMENTS`）。p.669 起的 Index 未录入，留后续批次。
- 逐页看图（220 dpi 整页 + 50 px 网格叠图）确认的页：**p.663、664、665、666、667、668**，全部 6 页。
- 局部放大核对项（均用 PyMuPDF 自建 `clip.py` 裁切、OCR 词坐标只作定位、未抄 OCR 文本）：
  - 三角函数表：400 dpi 左右半页切片（p.663–666 各 8 片）；表头 `header663.png` 600 dpi、右端 800 dpi；表尾 `footer663.png` 500 dpi；**89° 行 `row89.png` 700 dpi**（确认 sin 表末行为 `1.000` 而非 `1.0000`、tan 表末列为 `∞`）。
  - 常数页：`p667-top.png` / `p667-bottom.png` 450 dpi，逐条核对指数、单位与分数写法。
  - 元素表：`p668-e1-c1.png`…`p668-e6-c2.png` 400 dpi 六块（按扫描左栏→右栏顺序）；表下 Note `p668-note.png` 500 dpi。
- 改动文件：仅 `back-matter/appendix.typ` 与本报告；临时文件在 `build/agents/backmatter-appendix/`。未 git、未改其它文件。

## 2. #unclear 清单

- 无。所有存疑处均已用高 dpi 局部放大确认，未使用 `#unclear`。

## 3. #todofig 清单

- 无。原书附录 p.663–668 为纯表格与文字，无插图，未使用 `#todofig`。

## 4. 表头与跨列写法

- 一级标题：`#heading(level: 1, numbering: none)[Appendix]`；三个二级标题同样 `level: 2, numbering: none`（title 照原书写全称）。`series.typ` 的 `show heading.where(level: 2): set heading(numbering: section-numbering)` 被元素上显式 `numbering: none` 覆盖，编译确认标题无编号。
- 每部分首页保留原书 `APPENDIX 1/2/3` 粗体标号行：`#align(center)[#text(weight: "bold")[APPENDIX 1]]`。
- 三角函数表用 `#table`：`columns: (1.5em, 3.6em×11, 1.6em)` 共 13 列（左角度 + 11 数值 + 右补角），`inset: (x: 1pt, y: 0.4pt)`、`stroke: none`、整体 `#text(size: 8pt)[#table(...)]`。
  - 跨列表头：`table.cell(colspan: 13)[#align(center)[sin (read down)]]`（tan/cot 表同理）；中部 `table.hline()` 分隔上下两半。
  - 顶部列标 `.0`–`.9` 只标前 10 个数值列，第 11 列无表头；底部列标 `.9`–`.0` 对应第 2–12 列（供 cos/cot 由下往上读），与扫描完全一致。
  - 页界：p.664 插入在 sin 表 `45°` 行前、p.666 插入在 tan 表 `45°` 行前，用 `// p.N` 行注释不断行。
- 常数表照原书文字 + Typst 数学：负指数统一写 `10^(-11)` 等带括号形式；单位用引号字符串（`"m/sec"`、`"joule"/"°K"`、`("newton"-m^2)/("elem. ch.")^2` 等）保留 cgs/原书形式，不按 SI 改写；薄空格用 `thin`。
- 元素表拆为两个 `#table`（匹配扫描左栏→右栏列序），表头 `table.header([ELEMENT], [SYMBOL], [ATOMIC \ NUMBER], [ATOMIC MASS \ (in amu)])`，4 列；原子量为放射性元素的加括号照录。
- 表下 Note 用 `#emph[...]` 斜体，换行用 `\`，逐字照录。

## 5. 单章编译与数值核对结果

- 编译 harness：`build/agents/backmatter-appendix/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(34)`、include `appendix.typ`）。
- 编译命令：
  `typst compile build/agents/backmatter-appendix/main.typ build/agents/backmatter-appendix/out.pdf --root . --font-path fonts --ignore-system-fonts`
  → **无错误、无警告**（exit 0，stdout/stderr 均为空）。typst 0.15.1。
- 成书 PDF 共 8 页：第 1–4 页为 orange-book 模板自动生成的封面／版权页／目录／Chapter 34 页眉页（目录列出 4 个标题且均无编号，符合规则）；正文在**第 5–8 页**。
- PNG 导出（`pdftoppm -r 150`）逐页与扫描对照，并做**逐行数值硬核对**（非仅目测版面）：
  - `verify_out.py`：从 `pdftotext -layout` 文本层提取全部度数行，与核对后的 TSV 逐格比对 —— **SIN 90 行、TAN 90 行，共 1,980 个数值，0 处不符**（含 89° 行 `1.000…` 与 `∞`、右补角度数）。
  - `verify_elem.py`：元素表 **103 行，0 处不符**（名称、符号、原子序数、原子量全匹配）。
  - 常数页：编译文本层 + 400 dpi 成书图与扫描 p.667 逐条核对，9 条常数 + 3 条换算因子的数值、指数、单位、分数形式全部一致；`PHYSICAL CONSTANTS` / `CONVERSION FACTORS` 小标题保留。
  - 表头 500 dpi 裁剪复核：`.0`–`.9` 带前导点、第 11 列无表头、`sin (read down)` / `cos (read up)` 跨列居中正确；表下 Note 600 dpi 裁剪确认斜体且文字逐字一致。

## 6. 障碍与处理

- **Git Bash `add_item` 崩溃**：连续裁切 p.667 切片时 Git Bash 报 `fatal error - add_item ... failed` / `Exit Code: -1073741819`。按用户预指示改用 PowerShell 执行 `uv run python` 与 `typst`，全程顺利。
- **TSV 带 UTF-8 BOM**：首次生成 `appendix.typ` 首行出现 BOM（`[﻿0°]`）。`gen.py` 读取改为 `encoding="utf-8-sig"`，重新生成后输出无 BOM。
- **多余花括号**：初次 `#text(size: 8pt)[{#table(...)}]` 导致成书表格上方渲染出一个孤立 `{`。改为 `#text(size: 8pt)[#table(...)]`（去掉花括号）并去掉尾部 `)}]`→`)]`，重新生成、编译、复核后消失。
- **PIL 不可用**：`uv run python -c "from PIL import Image"` 报 `ModuleNotFoundError`；仅影响读 PNG 尺寸，用 PyMuPDF `get_pixmap` 尺寸替代，不影响录入。
- **MuPDF `unknown keyword: 'Qq'`**：已知无害警告（见 `pitfalls.md`），用 `pymupdf.TOOLS.mupdf_display_errors(False)` 抑制，不影响图像与文本定位。

## 7. 停点

- **附录 p.663–668 全部完结**，无遗留录入停点。无 `#unclear`、无 `#todofig`。下一批从 p.669 Index 起，本次未动。
