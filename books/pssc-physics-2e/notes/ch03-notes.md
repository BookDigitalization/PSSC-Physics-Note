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
3. 原书正文里图号/节号引用为短横线样（`Fig. 3–1`、`Fig. 3–4`、`Fig. 3–5`、`Section 4–3`），按项目规则（AGENTS.md 第 67 行，编号一律连字符）统一录为 `3-1`、`4-3` 等。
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
  - 目录/页眉的节号显示为 `3.1`/`3.2`（模板硬编码点号），正文节号为 `3-1`/`3-2`，属 AGENTS.md 第 94 行已知模板限制，未改章文件/common/。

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

---

# ch03 续录报告（p.28–39，接续批次）

录入员：第 3 章续录员。批次范围：印刷页 p.28–p.39（从 p.28 页首接续到全章末，补齐章尾栏目与 Problems）。
页码一律取自源码 `// p.N` / `/* p.N */` 标记。

## ① 完成页范围、逐页看图情况、改动文件

- 断点确认：`p0027.png`（200 dpi 整页）显示 p.27 右栏末段止于 "Closer to us they would be so many glowing suns."，与已录内容完全一致，p.27 无遗漏；续录自 p.28 起。
- 完成印刷页 **p.28–39（共 12 页）**，对应扫描 PDF 页 50–61（映射 −22），未扩大、未跳页。全章 p.22–39 至此录完。
- **逐页确实看了图（200 dpi 整页图，ViewImage）**：
  - `p0027.png`（p.27，断点核对）
  - `p0028.png`（p.28）
  - `p0029.png`（p.29）
  - `p0030.png`（p.30）
  - `p0031.png`（p.31）
  - `p0032.png`（p.32）
  - `p0033.png`（p.33）
  - `p0034.png`（p.34）
  - `p0035.png`（p.35）
  - `p0036.png`（p.36）
  - `p0037.png`（p.37）
  - `p0038.png`（p.38）
  - `p0039.png`（p.39）
  13 页整页图全部看过，再录入。
- 另做放大精读（脚本 `build/agents/cont-ch03/zoom1.py`…`zoom4.py`，经 `uv run`）：
  - 350–500 dpi 分栏/分块约 60 张：三个表格逐行（Table 1 左右两半、Table 2、Table 3）、全部 9 处图注全文（3-7/3-8/3-9/3-10a/3-10b/3-11a/3-11b/3-13/3-14/3-15）、p.34 与 p.36 全部公式、p.35 有效数字各数、FOR HOME, DESK, AND LAB 全部 31 条（p.37–39）、FURTHER READING 五条书目。
  - 600 dpi 单独复核 p.38 第 13 题指数（整页初读 10⁴ 为误读，放大确认为 **10⁸**；2.5 × 10¹⁷ m 同时确认）。
  - 放大图与临时脚本均放在 `build/agents/cont-ch03/` 下。
- 改动/新建文件（仅限允许范围）：
  - `books/pssc-physics-2e/chapters/ch03.typ`（在既有内容末尾续写，未动已有内容与已有 `#fig`）
  - `books/pssc-physics-2e/notes/ch03-notes.md`（本报告追加小节）
  - `build/agents/cont-ch03/` 下临时产物：`pages/`、`zoom1.py`…`zoom4.py`、`png.py`、`main.typ`、`out.pdf`、`c-*.png`、`z*.png`、`compile.log`、`zoom1.log`
- 未改任何其它文件；未执行 git；未写 `build/pssc-physics-2e.pdf`。

## ② #unclear 与 todofig 清单（页码＋位置＋依据）

**#unclear：无。** 12 页正文、三个表、公式、图注、31 条习题经 350–600 dpi 放大后均可辨认，未凭常识/OCR 文字层补写。

**todofig 共 11 处**（本批次不重绘，均写占位并紧邻 `// FIG 图号: 类型、印刷页、图题全文` 注释）：

| 图号 | 页码 | 位置（原书双栏） | 类型 | 依据（放大图） |
|---|---|---|---|---|
| 3-7 | p.28 | 页顶跨栏大图 | 照片（200-in. Palomar 望远镜拍摄的武仙座球状星团） | p0028.png、z0028_cap37.png |
| 3-8 | p.29 | 页顶跨栏大图 | 照片（48-in. Schmidt 望远镜拍摄的仙女座大星云） | p0029.png、z0029_cap38.png |
| 3-9 | p.30 | 左栏上部 | 照片（Palomar 200-in. Hale 望远镜拍摄的后发座星系团） | p0030.png、z0030_cap39.png |
| 3-10a | p.30 | 右栏中部 | 照片（千分卡尺与直尺） | p0030.png、z0030_cap310a.png |
| 3-10b | p.30 | 右栏下部 | 线条图（千分卡尺简化结构示意，图内标注 Pitch） | p0030.png、z0030_cap310b.png |
| 3-11a | p.31 | 右栏上部 | 照片（毫米刻度尺上的人发，图内标注 mm） | p0031.png、z0031_cap311a.png |
| 3-11b | p.31 | 右栏中下部 | 照片（显微镜下小刻度尺上的人发，图内标注 0.1–0.6） | p0031.png、z0031_cap311b.png |
| 3-12 | p.32 | 右栏大部 | 线条图（(a) 扇形刻度盘定位一点；(b) 圆柱体积内定位一点） | p0032.png |
| 3-13 | p.33 | 右栏大部 | 线条图（手掌网格面积测量图） | p0033.png、z0033_cap313.png |
| 3-14 | p.35 | 左栏中下部 | 照片（图 3-7 局部放大，两颗亮星星像有四芒） | p0035.png、z0035_cap314.png |
| 3-15 | p.38 | 左栏下部（Problem 12 图，在 FOR HOME, DESK, AND LAB 栏目内） | 线条图（小艇俯视图与三支视线箭头） | p0038.png、z0038_cap315.png |

- 图注全文照录，无 Courtesy 出处行（本批图注均无出处致谢）。
- 图 3-15 的 `#todofig("3-15")` 位于 `#sidebar` 内（原书如此，属于栏目第 12 题配图），沿 ch02 先例。

## ③ 疑似原书错误

**未发现疑似原书错误**，全部照录。两处初读存疑、放大后确认原书如此：

1. p.38 第 13 题 "It appears to be 10⁸ times as bright as star B"：200 dpi 整页初读为 10⁴，600 dpi 放大确认上标为 8，照录 10⁸。
2. p.28 表 Table 1 中 10⁹ 行 "Mean length of Earth's shadow"：字面略奇（指地影在月轨处的长度），放大确认原书如此，照录。

## ④ 表外写法（TERMINOLOGY.md 未列，一律照录，未自行现代化）

1. 表格标题三行式：`TABLE 1`（小号大写）+ `Distance`（大号粗斜体）+ 斜体副题；Table 2/3 无专名词只有斜体副题。用居中行 + Typst 原生 `#table` 重建，表头 `LENGTH IN METERS / ASSOCIATED DISTANCE`，空行单元格照录（Table 1 的 10¹⁶–10¹⁴、Table 3 的 10⁻¹¹、10⁻¹³）。
2. p.39 第 23 题 `33 1/3 RPM` 录为 `$33 1/3$ RPM`；p.39 第 27 题 `height = .84 cm` 保留省略前导 0 的 `.84`；`90 deg`（非 °）照录。
3. p.37–38 习题角度写法 `45°`、`90°`（度符号）照录；p.38 第 14 题小节 (a)(b)(c) 独立成段缩进。
4. 竖式加法（p.36 两处）用行间数学 `$ \\ $` 换行叠排、和数用 `overline(…)` 呈现原书和数上方横线；内容照录。
5. FURTHER READING：作者姓与名全大写照录、书名斜体 `_…_`、出版社/年份/章页括注照录（`(Pages 7-20)` 用连字符，原书为 7–20，按编号规则录 7-20）。
6. 原书斜体词照录强调：`Do _not_ attempt`、`Star _A_/_B_`、`_significant figures_`。
7. 原书编号引用 `Fig. 3–6`、`Fig. 3–7`、`Fig. 3–11 (a)`、`(Section 7.)` 等按项目规则录为连字符形式，`(Section N.)` 句点照录。
8. FOR HOME, DESK, AND LAB 沿 ch02 先例：`#sidebar` + 编号列表，带 * 条目用 `#short-problem("3-N")`（3-1×4、3-2×2、3-3×3、3-5×1、3-7×1，节号取自各题末 `(Section N.)`）；普通条目 `+ …`。

## ⑤ 单章编译结果

- 入口 `build/agents/cont-ch03/main.typ`（`#counter(heading).update(2)`），命令：
  `typst compile build/agents/cont-ch03/main.typ build/agents/cont-ch03/out.pdf --root . --font-path fonts --ignore-system-fonts`
- **最终结果：EXIT=0，标准输出/错误均为空 —— 无错误、无警告。**
- 过程中一次报错：`#h(1em)(b)` 紧跟括号被解析为函数调用（parallel-brief 已知坑），改为 `#h(1em) (b)`（加空格，仅本批新增行，`sed` 全局替换本文件内该模式）后通过。未改 `common/`。
- 单章 PDF 共 **24 页**：前 4 页为模板前置页，正文第 5–24 页（p.22–39 全章 + 章尾栏目）。
- 导出 PNG（`png.py`，等效 80 ppi，`c-5…c-24`），逐页与原书 p.28–39 核对：
  - c-13/c-14：Table 1 全部 13 行（左右两半、空行、两行单元格）、Fig. 3-7/3-8 图注、Table 2 全部 7 行 ✓
  - c-15/c-16：Fig. 3-9/3-10a/3-10b 图注、§3-3、Table 3 全部 10 行、Fig. 3-11a/3-11b、§3-4 开头 ✓
  - c-17/c-18/c-19：§3-4 正文（p.32→33 页中断句 "We have run out of dimensions" 连贯）、§3-5、Fig. 3-12/3-13、p.34 公式块（1 m = 100 cm; 3 m² = 3 × 100 cm × 100 cm = 3 × 10⁴ cm²）、§3-6、Fig. 3-14、§3-7、6.37×10⁶/6.374/6.370/3×10⁻⁵ ✓
  - c-20：两处竖式加法（27.8/1.324/0.66→29.784；27.8/1.3/0.7→29.8）、减法与面积/误差公式（1.57−1.55=0.02 m=2×10⁻² m；A=2.30230×10⁻² m²；Error=0.02×10⁻² m²）、p.37 各段（3.76 m²、2×3.76=7.52 m²）✓
  - c-21…c-23：FOR HOME, DESK, AND LAB 第 1–31 条全部在框内、带 * 条目呈现 * 与节号、Fig. 3-15 占位、第 30 题时刻表、p.38→39 断点（第 21 题 (c)→(d)）连贯 ✓
  - c-24：FURTHER READING 五条书目齐全，止于 Weisskopf ✓
  - 目录/页眉节号仍为模板点号样式（3.1 等），属已知模板限制，未改。

## ⑥ 障碍

- 首次写放大脚本时页索引公式写错（`doc[pno-22]`，正确为 0 基 `doc[pno+21]`），裁出空白图，已发现并修正。
- `uv run` 对原 PDF 反复输出 `MuPDF error: syntax error: unknown keyword: 'Qq'`（OCR 层无害警告），不影响出图。
- 一次 `uv run … | tail` 管道触发 SIGTERM/EXIT=1，改为输出重定向到日志文件后正常。
- Git Bash heredoc 写临时脚本正常；无其它障碍。无组件缺失。

## ⑦ 本段之外还有哪些页未录入

- **无**：章 3 全章 p.22–39 已录完（前批 p.22–27 + 本批 p.28–39）。
- 其余章、彩色图版插页（18-A…18-G）、书末 Appendix/Index/Answers 不在本批范围。

## ⑦ 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.22–39，扫描路径 `build/agents/ch03-proof/scan/p0022.png`–`p0039.png`，另查看 `zoom/p30-micrometer.png` 等 600 dpi 局部证据；与当前 `chapters/ch03.typ` 逐页对照。
- 发现 6 处章文件内容差异，待登记后修订：p.30 左栏/右栏正文顺序；p.34 漏 `wish`；p.34 漏 `which is`；p.35 `meter by meter` 误录为 `by meter`；p.36 误用逗号结束误差公式；p.39 第24题(f) `36.00` 后分号误录为句点。
- 发现 Fig. 3-10b 图内内容差异：扫描含横尺 10、20，圆盘 0、25、50、75 及两处字母 `l`；当前 CeTZ 图内容不一致，待按扫描修订。Fig. 3-1 单位字符仍按既有依据照录。
- 其余正文、表格、公式/数字/单位、图号图题/出处/引用、习题 1–31、带星题与 p.679 答案对应、跨页衔接未发现问题。本轮只核对内容，版面后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.22–39；成书 PDF 页 43–68（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：18 个图位（CeTZ 函数 7 个，其中相对复核前改动 7 个）；图类订正见第十五节。带 * 题 11 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：强调：kilo/centi/milli/micro/mega/megohm/microfarad/millisecond/metron/triangulation 粗体改斜体；Table 1 整表同页。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
