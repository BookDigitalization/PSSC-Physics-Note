# ch03 录入报告（Space and Its Measures，p.22–27）

录入员：第 3 章录入员（并行批次一）。批次范围：印刷页 p.22–p.27（章 3 开头，Part I — The Universe）。
页码一律取自源码 `// p.N` / `/* p.N */` 标记。

## ① 完成页范围、逐页看图情况、改动文件

- 完成印刷页 **p.22–27（共 6 页）**，对应扫描 PDF 页 44–49（映射 −22），未扩大、未跳页。
- **逐页确实看了图（200 dpi 整页图，ViewImage）**：
  - `p0022.png`（p.22，章首页）
  - `p0023.png`（p.23）
  - `p0024.png`（p.24）
  - `p0025.png`（p.25）
  - `p0026.png`（p.26）
  - `p0027.png`（p.27）
  六页整页图全部看过，再录入。
- 另做了逐块精读，确保逐字准确：
  - 350 dpi 按栏分块（左/右栏 × 上/下半）：6 页共 24 张；p.25 左栏因行首被裁，另以放宽左边界（x0=40）的 450 dpi 补 2 张。
  - 500 dpi 精细放大 19 张，专用于确认指数（10⁻⁷、10³、10⁻²、10⁻³、10⁻⁶、10⁶、2.54×10⁻²、10⁻¹⁰、10⁻⁸、6×10¹³、4×10¹⁶、10⁸、10¹²）、分式公式、表格符号、脚注、图注全文（含 `(Courtesy: …)`）。
  - 放大图与临时脚本均放在 `build/agents/ch03/` 下。
- 改动/新建文件（仅限允许范围）：
  - `books/pssc-physics-2e/chapters/ch03.typ`（新建，章文件）
  - `books/pssc-physics-2e/notes/ch03-notes.md`（本报告）
  - `build/agents/ch03/` 下临时产物：`pages/`（渲染 PNG）、`clip.py`、`zoom.py`、`zoom2.py`、`zoom3.py`、`fixmath.py`、`main.typ`、`diag.typ`、`diag.pdf`、`out.pdf`、`c-1.png`…`c-9.png`
- 未改任何其它文件；未执行 git add/commit/push；未写 `build/pssc-physics-2e.pdf`。

## ② #unclear 与 todofig 清单（页码＋位置＋依据）

**#unclear：无。** 6 页正文、表格、公式、图注经 350/500 dpi 放大后均可辨认，未凭常识/OCR 文字层补写，故未使用 `#unclear`。

**todofig 共 7 处**（本批次不重绘，均写占位并紧邻 `// FIG 图号: 类型、印刷页、图题全文` 注释）：

| 图号 | 页码 | 位置（原书双栏） | 类型 | 依据（放大图） |
|---|---|---|---|---|
| 3-1 | p.24 | 右栏上部，3-2 节正文中 | 线条图（虚线三角测量示意图，标注 T/A/B/C/D/E） | p0024.png、p0024_RT.png、y24_cap31.png |
| 3-2 | p.25 | 右栏上部 | 线条图（基线示意图，图内 far object / direction 1 / direction 2 / base line） | p0025.png、p0025_RT.png、y25_cap32.png |
| 3-3 | p.25 | 右栏中下部 | 照片（上下两幅城市/公路视差照片） | p0025.png、p0025_RB.png、z25_cap33.png |
| 3-4 | p.26 | 左栏整栏 | 线条图（几何示意图，图内 to far star / near star / d / b / l / s / camera / image of … 等） | p0026.png、p0026_LT.png、p0026_LB.png、z26_cap34.png |
| 3-5 | p.26 | 右栏上部 | 照片（Barnard's Star 天文底片三图叠印） | p0026.png、y26_cap35_full.png |
| 3-6a | p.27 | 页顶跨栏 | 照片（三幅木星与伽利略卫星天文照片，图内日期/时刻/罗马数字 I–IV） | p0027.png、y27_cap36a_full.png |
| 3-6b | p.27 | 右栏中部 | 照片（Palomar 200-in. 望远镜拍摄的木星） | p0027.png、z27_cap36b.png |

- 图注出处照录：3-6a 的 `(Courtesy: Yerkes Observatory.)` 已录入 caption。
- 图内标注文字（因本批次不重绘）只在 `// FIG` 注释里登记类型与出处信息，未录入正文；未调用 `px-canvas`、未 import cetz、未裁剪位图。
- 唯一需说明的辨认结论：p.23 表格 `1 Angstrom (A)` 的符号在 500 dpi 下为普通大写 `A`（非 `Å`），按原样照录，未自行改为 Å。

## ③ 疑似原书错误

**未发现疑似原书错误**，全部照录，未订正任何数字或结论。几处曾怀疑、经放大确认无误的地方：

- p.24 右栏 "An example of such a triangulating instrument, for measuring distances by simple sighting, is the range finder found in almost all good cameras." 与 "Just where the sight lines cross is then difficult to say."（200 dpi 曾误读，放大确认原书如此）。
- p.27 图 3-6a 图注 "As we go to distances beyond the earth it is necessary to use telescopes to extend our senses. The planet Jupiter is visible to the unaided eye, but looks like a bright star."（200 dpi 曾误读，放大确认原书如此）。
- 各数量级（10⁻⁷、2.54×10⁻²、6×10¹³ km、4×10¹⁶ meters、10⁸ m、10¹² m）经 500 dpi 逐一确认，与原文一致，未改。

## ④ 表外写法（TERMINOLOGY.md 未列，一律照录，未自行现代化）

1. 章首页装饰：左半为小写 `chapter 3` 与分行大标题 `Space and its measures`（句首大写式），右半才是正文；装饰不是正文，未录入。章名按标准标题式写 `Space and Its Measures`（与 CHAPTERS.md、页眉全大写 `SPACE AND ITS MEASURES` 语义一致，仅大小写为排版还原）。
2. 页眉/页脚（`3-1 · THE UNIT OF DISTANCE 23`、`24 Chapter 3 · SPACE AND ITS MEASURES` 等）按 TERMINOLOGY 已定规则"页眉／页脚混进正文 → 删除"，未录入。
3. 原书正文里图号/节号引用为短横线样（`Fig. 3–1`、`Fig. 3–4`、`Fig. 3–5`、`Section 4–3`），按项目规则（CLAUDE.md 第 67 行，编号一律连字符）统一录为 `3-1`、`4-3` 等。
4. 表格 `1 micron (μ)`（希腊字母 μ）、`1 Angstrom (A)`（大写 A，非 Å），照录。
5. 图号带字母后缀 `3-6a` / `3-6b`；正文统称 `(Fig. 3-6)`，照录。
6. 原书脚注以 `*` 标记（p.25，parallax），非 short problem 的 `*`；项目无普通脚注组件，故作为独立段落照录并保留 `\*`，源码加注释说明，未误用 `#dnote`（数字版注）。
7. 旧/英制单位与写法照录，未换算 SI：`cm`、`m`、`mm`、`km`、`30 feet`、`2.5 miles`、`24-in.`、`200-in.`、`10 percent`、`100 cents = 1 dollar`、`12 pence = 1 shilling`、`20 shillings = 1 pound sterling`、`disc`（英式拼写）、`1790's`、`world-wide`、`laid-out`、`six-month`、`stadia`、`Ptolomies`、`Bombay`、`megabuck`/`megohm`/`microfarad`/`millisecond`。
8. 原书斜体强调词（kilo, centi, milli, micro, mega, megabuck, megohm, microfarad, millisecond, metron, triangulation）按 parallel-brief 约定用 `*…*`（粗体）呈现，文字未改。
9. 表格 `NAMES AND DEFINITIONS OF METRIC UNITS OF DISTANCE` 用 Typst 原生 `#table` 重建（series.typ 无表格组件），标题与 5 行内容照录；表格单元格里的 `=` 用 `#text[=]` 规避 Typst 行首 `= ` 被当标题。
10. 公式用 Typst 原生数学、单位写文本（`"m"`、`"km"` 等）；章文件内数学变量按 Typst 要求写成空格分隔的多字母（`$A T$`、`$frac(A C, D C)$` 等），渲染为斜体连排，内容不变。

## ⑤ 单章编译结果

- 入口 `build/agents/ch03/main.typ`（按任务模板，`#counter(heading).update(2)`）。
- 命令：`typst compile build/agents/ch03/main.typ build/agents/ch03/out.pdf --root . --font-path fonts --ignore-system-fonts`
- **最终结果：EXIT=0，标准输出/错误均为空 —— 无错误、无警告。**
- 过程中两次报错，均只改自己的章文件后解决：
  1. `unknown variable: AT`：Typst 数学中连续大写字母被当标识符，需空格分隔；用 `build/agents/ch03/fixmath.py`（经 `uv run`）在数学模式内把 `AT`/`AC`/`BAC`/`TAC` 等改为 `A T`/`A C`/`B A C`/`T A C`。
  2. `unknown variable: todofig`：`#include` 的文件有独立作用域，看不到 main.typ 的 `#import *`；在 ch03.typ 第一行标题之后加 `#import "/common/series.typ": *`（与并行的 ch02/ch05 章文件一致），第一行仍是 `= 章名`。
- 单章 PDF 共 **9 页**：前 4 页为 orange-book 模板生成的封面/版权/目录/空白页，正文从**第 5 页**开始（第 5–9 页）。
- 导出 PNG：按任务执行 `--ppi 80 --pages 1-4`（`c-1…c-4`，均为模板前置页）；为核对全部内容补导出 `--pages 5-9`（`c-5…c-9`），最后统一重新导出 1–9 页。
- 逐段核对 `c-5…c-9` 与原书 p.22–27：章号显示 `3.`、节号 `3-1`/`3-2`、正文段落、数字、分式公式（AT/DE=AC/DC、AT=60/2×6 m=180 m）、表格 5 行与指数、7 处图题与出处、脚注均齐全一致；不核对版面。
  - 修正一处渲染排版：图 3-4 图注公式后的句号曾被单独折行，改为把公式与句号收进同一个数学块（内容未变），重新编译后干净。
  - 目录/页眉的节号显示为 `3.1`/`3.2`（模板硬编码点号），正文节号为 `3-1`/`3-2`，属 CLAUDE.md 第 94 行已知模板限制，未改章文件/common/。

## ⑥ 障碍

- `fonts/` 目录为空（0 个字体文件），但带 `--font-path fonts --ignore-system-fonts` 编译仍通过且无字体警告（模板自带字体）。
- Git Bash 偶发 `fatal error - add_item ("…", "/", …) failed, errno 1` fork 错误，共遇 3 次（`uv run` / `typst`），均**重试一次即成功**。
- PyMuPDF 渲染时反复输出 `MuPDF error: syntax error: unknown keyword: 'Qq'`（原 PDF 的 OCR 文字层无害警告），PNG 全部正常生成，不影响看图。
- 200 dpi 整页图在 2 处误读（p.24 右栏漏读 "An example of such a triangulating instrument" 并把 "sight lines" 读作 "eight lines"；p.27 图 3-6a 图注误读为 "to see and to learn the make-up of a star?"），均通过 500 dpi clip 放大纠正后录入，**未凭常识或 OCR 文字层补写**。
- 初次按栏分块时 p.25 左栏行首被裁，已用放宽左边界的 450 dpi 图补齐确认。
- 无组件缺失：`todofig`、`table`（Typst 原生）、数学、`\*` 转义均可用；`px-canvas` 未实现，按规则未调用。

## ⑦ 本段之外还有哪些页未录入

- 章 3 全章为 **p.22–39**；本批只录 **p.22–27**，**p.28–39 共 12 页未录入**，留给后续批次，未跳页补写。
- 其余章、彩色图版插页（18-A…18-G）、书末 Appendix/Index/Answers 不在本批范围。
