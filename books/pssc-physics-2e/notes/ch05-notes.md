# Ch.5 录入报告（第 5 章录入员）

批次范围：印刷页 **p.54–p.59**（共 6 页，章 5 开头，Part I — The Universe）。
章文件：`books/pssc-physics-2e/chapters/ch05.typ`（新建）。
页码全部取自源码标记：`// p.54`、`/* p.55 */`、`/* p.56 */`、`/* p.57 */`、`/* p.58 */`、`/* p.59 */`，未估页。

## ① 完成页范围 / 看图记录 / 改动文件

- 已录入 p.54–p.59 全部 6 页：章首页引导段、`== Position and Displacement Along a Line`（5-1）、`== Velocity`（5-2）、`== Varying Velocity`（5-3 开头，止于 p.59 右栏 "…given by the area under its velocity-time graph."）。
- **逐页看图**：`build/agents/ch05/pages/p0054.png`、`p0055.png`、`p0056.png`、`p0057.png`、`p0058.png`、`p0059.png`（`render-pages.py 54-59 --dpi 200`）**6 页整页图全部用 ViewImage 看过**；另用 `uv run python build/agents/ch05/zoom_all.py` 按 clip 放大到 400 dpi，每页生成 5 块（T / LU / LD / RU / RD，共 30 张），**30 张放大块全部逐块 ViewImage 核对**（公式、下标、数字、正负号、图题小字、断字处）。
- 渲染映射核对：p.54–59 → PDF 76–81（段 p.2–302，+22），脚本输出与脚本 `SEGMENTS` 一致。
- 改动/新建文件：
  - `books/pssc-physics-2e/chapters/ch05.typ`（新建）
  - `books/pssc-physics-2e/notes/ch05-notes.md`（本报告）
  - `build/agents/ch05/` 下临时文件：`pages/p0054-59.png`、`zoom/p0054-59-{T,LU,LD,RU,RD}.png`、`zoom_all.py`、`main.typ`、`out.pdf`、`c-{1..9}.png`
  - 未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git add/commit/push；未写 `build/pssc-physics-2e.pdf`。

## ② `#unclear` 与 `todofig` 清单

- **`#unclear`：0 处**。6 页整页 + 30 张 400 dpi 放大块全部看清，无识别不清的字/数字/符号，未凭 OCR 或常识补写任何内容。
- **`#todofig` 8 处**（本批次按任务要求不重绘，均为占位 + 紧邻 `// FIG` 注释；均为**线条图**，无照片、无图版）。页码取 `// FIG` 注释中登记的印刷页，位置指源码中该占位所在处：

| 图号 | 印刷页 | 源码位置 | 图题全文（照录） | 依据 |
|---|---|---|---|---|
| 5-1 | p.55 | 5-1 节 "…(Fig. 5-1)." 段之后 | The x coordinate line. | p.55 页顶通栏图及图题（400 dpi 放大块 p0055-T） |
| 5-2 | p.55 | "Figure 5-2 is an example…" 段之后 | A position-time graph for motion along the x coordinate line. | p.55 右栏图及图题（p0055-RU） |
| 5-3 | p.56 | "…exactly equivalent." 段之后、`== Velocity` 之前 | The sign of the displacement does not depend on where the displacement takes place, but only on its direction. | p.56 页顶通栏图及图题（p0056-T） |
| 5-4 | p.57 | "…magnitude of the velocity." 段之后 | The velocity of an object moving steadily is graphed as a horizontal line on a velocity-time graph: (a) motion in the direction of increasing positive coordinate values; (b) motion at the same speed but in the opposite direction. | p.57 右栏图及图题（p0057-RU） |
| 5-5 | p.57 | TABLE 1 之后 | The motion of a car moving at different velocities during different time intervals. The displacement in any interval is measured by the area enclosed between the graph and the horizontal axis. | p.57 下方通栏图及图题（p0057-LD / RD） |
| 5-6 | p.58 | "…is, therefore," 段与行间公式之后 | A velocity-time graph with both positive and negative velocities. | p.58 右上图及图题（p0058-T） |
| 5-7 | p.59 | 5-3 节首段之后 | The velocity-time graph for a car which is changing velocity during part of its trip. Does the shaded area give the change of position during the time interval from 0.000 to 0.020 hour? | p.59 右上图及图题（p0059-T） |
| 5-8 | p.59 | 5-3 节末段之后 | In this figure, an imaginary car changes its velocity abruptly in steps, never moving faster than the real car of Fig. 5-7. If the steps are frequent enough, the shaded area is almost equal to the shaded area of Fig. 5-7. | p.59 右栏图及图题（p0059-RU） |

- 图中标注（刻度、轴标、字母 a–e、曲线）**未录入源码**（本批次不重绘，按任务步骤 6 只保留图题占位），留给插图批次。
- **TABLE 1**（原书 p.57 左栏顶部）按内容逐格录入为 Typst 原生 `#table`，源码注释 `// TABLE 1` 登记来源页；数字版置于 p.56 首次引用处之后。表头照原书全大写并显式分三行，数据行 a–e 全部照录。

## ③ 疑似原书错误 / 不严密处（一律照录，未改）

- **p.58 图 5-6 与正文疑似图文不一致（待复核）**：正文 `/* p.58 */` 段写 "During the first four seconds … it is (+2 cm/sec)(2 sec) + (+3 cm/sec)(2 sec) = +10 cm"，并 "traveling 18 cm in the negative direction during the next 6 seconds"、"between 0 sec and 10 sec"；但按图 5-6 横轴刻度读，+3 台阶宽度约 1 s（t≈3→4），与 "(+3 cm/sec)(2 sec)" 不吻合。正文内部自洽（2+2=4 s、4+6=10 s、+10 cm 与 −18 cm 得 −8 cm），故**正文照录**，未改任何数字；也可能是印刷绘图不精确或刻度读数误差。列为疑似，供负责人/插图批次复核。
- **p.55 "t = 4.2 sec, and goes to x = −1.0 cm"**：`sec, and` 逗号后接 and，行文略松，非明显错误，照录。
- 未发现其它确凿原书错误。

> 放大核对纠正的**我方误读**（非原书错误，已按扫描定稿）：p.55 "at the time chosen as zero time"（整页图曾漏 "as … time"）、"t = 4.2 sec, and"（曾误读为句点）；p.56 "tion;"（曾误读为冒号）；p.57 TABLE 1 中 b 行 `50 mi/hr`（整页图曾误读为 30；0.30×50=15、总和 3.0+15+2.5+30+2.5=53 自洽）；图 5-4 图题 "graph:"（曾误读为分号）。以上均以 400 dpi 放大块为准。

## ④ 表外写法 / 处理决定（TERMINOLOGY.md 未列或需说明）

1. **章名以扫描章首页为准**：源码 `= Motion along a straight-line path`（章首页装饰大字为 `Motion` / `along` / `a straight-line` / `path`，介词与冠词小写）。`CHAPTERS.md` 书签作 `Motion Along a Straight-Line Path`、页眉作全大写 `MOTION ALONG A STRAIGHT-LINE PATH`，按任务步骤 3 均不采用。
2. **斜体强调**：原书斜体术语（displacement、velocity、Speed、TABLE 1 标题）用 Typst 原生 `_…_`；斜体变量（x、d、v、t 及 a–e、x₁/x₂/x₃、d₁–d₄、v₁–v₄）用行内数学 `$…$` 或 `#table` 单元格内 `$a$`。简报只列了 `*…*` 粗体，此处为忠实原书斜体采用 `_…_` / 数学，供负责人确认是否统一为粗体。
3. **单位平方与乘号**：`cm² or in.²` 用 Unicode 上标 ²（文本，未换算 SI）；`hours × mi/hr = miles` 用 Typst 数学 `times`（量纲说明）。表中未列此写法，依「公式用 Typst 原生数学、单位写文本」处理。
4. **标点**：原书弯引号/弯撇号统一用 ASCII 直引号 `"`、`'`（英文标点）；em dash `directions—scales` 用 Typst `---`；图号引用统一连字符 `Fig. 5-1`（CLAUDE.md 规则；扫描印刷体为短横样式）。
5. **断字连字符还原**：行末断字（connections、without、describe、Consider、description、direction、present、moving、Conversely、opposite、motions、designates、complicated、velocity、displacement、presentation 等）按 TERMINOLOGY 已定「还原」拼回完整词。跨印刷页断字 `direc-`/`tion`（p.55→p.56）合并为 "direction" 并在词内插 `/* p.56 */`；p.59 页内跨栏断字 `al-`/`most` 合并为 "almost"（均在 p.59 内，不涉及 p.60）。
6. **章文件第 2 行补 `#import "/common/series.typ": *`**：单章 `main.typ` 模板为 `#import …: *` + `#show: series` + `#include`，但被 include 的章文件不继承 main 的导入，直接调用 `#todofig` 会报 `unknown variable: todofig`。为保持第一行 `= 章名`，把 import 放在第 2 行。整书 `main.typ` 未改、未验证（禁止改）。
7. **行内堆叠分式行框修正**：`#show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")` 放在章文件内，供 p.56 "we have from v = d/t," 的 `frac(d,t)` 正常显示（pitfalls.md 推荐）。
8. **TABLE 1 表头**：照原书全大写，并用 `#linebreak()` 显式分三行（原书即分行排），避免数字版表格列宽触发自动断字连字符（曾出现 "INTER-VAL"）。
9. **todofig / 表格位置**：数字版单栏，占位按正文首次引用处之后放置；印刷页由 `// FIG` / `// TABLE 1` 注释登记，不强行复刻原书双栏页顶位置。
10. **无栏目与习题**：本段无 `FOR HOME, DESK, AND LAB` 栏目、无带 `*` 的 short problem、无章末 Problems，故未使用 `#sidebar` / `#short-problem` / `#exercise`，未编造答案。

## ⑤ 单章编译与核对结果

- `main.typ`（`build/agents/ch05/main.typ`）按任务给定内容建立（含 `#counter(heading).update(4)`）。
- 编译命令：`typst compile build/agents/ch05/main.typ build/agents/ch05/out.pdf --root . --font-path fonts --ignore-system-fonts` → **最终无错误、无警告**（stdout/stderr 均为空，exit 0）。首次编译因 ④-6 的 `unknown variable: todofig` 失败，已在章文件内修复，未改 `common/`。
- 导出 PNG：`--ppi 80 --pages 1-4` 得 `c-1..c-4`——这 4 页均为 orange-book 模板 front matter（封面 / 版权页 / Contents / 空白页），**不含正文**。为完整逐段核对，另导出全部 9 页（`c-1..c-9`），正文在 `c-5..c-9`，**5 页正文全部 ViewImage 逐段核对**（文字、数字、公式、单位、图题、表格；图中标注为占位，不核对）。核对结论：与扫描一致，跨页/跨栏连写处（`center of town`、`direction`、`for each succeeding interval`、`velocities occur`、`just the sum`、`almost every instant`）均无断裂；行间/行内分式、下标、正负号、`cm² or in.²`、`hours × mi/hr = miles`、`d = (+10 cm) + (−18 cm) = −8 cm.`、TABLE 1 数值均正确；8 个占位框与图题齐全。
- 模板已知限制（CLAUDE.md 已登记，未为统一它改章文件/common）：Contents 节号显示 `5.1/5.2/5.3`（点号），正文节号为 `5-1/5-2/5-3`（连字符）；章标题渲染为 `5. Motion along a straight-line path`（模板自动加 `5.`）。

## ⑥ 障碍 / 未决

- Git Bash 偶发 `fatal error - add_item ("…PortableGit", "/", …) failed, errno 1`（fork 失败，与命令无关），重试即成功，未影响结果。
- 首次单章编译 `unknown variable: todofig`（见 ④-6），已在允许范围内解决。
- 本批次不重绘插图（任务步骤 6）：8 幅图仅占位，图中标注未进源码，留插图批次。
- 图中标注的一处不确定：p.57 图 5-4 纵轴单位在 400 dpi 放大块中疑似 `(m/sec)`，而 200 dpi 整页图读作 `(cm/sec)`，图 5-6 为 `Velocity (cm/sec)`。因本批次不重绘、图中标注不录入源码，未进一步裁定，**留插图批次放大确认**，不作为录入内容。
- ③ 的图 5-6 图文疑似不一致待复核。

## ⑦ 本段之外未录入的页

- 章 5 全章为 **p.54–p.81**；本批次只录 p.54–p.59。**p.60–p.81 共 22 页未录入**，留给后续批次，未跳页、未补写、未依据 OCR 或常识推测其内容。
- p.59 的 5-3 节正文在本页右栏结束，p.59 无章末 Problems（本段因此未编造习题）。
- 其它章、彩色图版插页 18-A…18-G、书末 Appendix / Index / Answers to Short Problems 均不在本批次范围。

---

# Ch.5 续录报告（第 5 章续录员·前半，cont-ch05）

续录批次范围：印刷页 **p.60–p.70**（p.59 经与扫描核对已由上一批录完，末句 "…by the area under its velocity-time graph." 与 ch05.typ 末尾一致，未重写）。页码标记：`/* p.60 */`（隐含于段首注释 `// p.60`）、`// p.61`、`/* p.62 */`、`/* p.63 */`、`/* p.64 */`、`/* p.65 */`、`/* p.66 */`、`/* p.67 */`（注释行）、`/* p.68 */`、`/* p.69 */`、`/* p.70 */`，未估页。

## ① 完成页范围 / 看图记录 / 改动文件

- 已录入 p.60–p.70 共 11 页：5-3 节剩余（梯形面积、方框证明引用）、p.61 左栏方框栏目全文、`== Analysis of Position-Time Graphs`（5-4）、`== Slope`（5-5）、`== Instantaneous Velocity---the Slope of the Tangent Line`（5-6 至 p.70 末 "…very close together."）。
- **逐页看图**：`build/agents/cont-ch05/pages/p0059.png…p0070.png`（`render-pages.py 59-70 --dpi 200`）**12 页整页图全部用 ViewImage 看过**；另用 `uv run python build/agents/cont-ch05/zoom*.py` 做 12 次 400–450 dpi clip 放大，逐块 ViewImage 核对关键处：p.60 梯形公式与 "(You get the same answer…"、p.61 方框全部数字（0.60/0.70/0.76/2.06/2.26/2.12/2.22 mi、30/35/38/40 mi/hr）与 TABLE 2 全部数值、p.62 Fig. 5-14 段（_falls_ 斜体、+4/−2 meters、−0.60 m/sec）、p.63 速度计算段（x₁/x₂/x₃、0.50/0.25 m/sec、10.0/12.5/15.0/7.5/20.0/25.0/22.5 m）、p.64 Fig. 5-17 图题与 √ 段、p.66 v₁/v₂ 公式与 t₁=49.86/x₁=38.42/t₂=50.16/x₂=38.58 数据行及 ≈+0.53 m/sec、p.69 "(labelled 1 and 2)" 拼写与 +32 m/60 sec 公式。
- 改动/新建文件：
  - `books/pssc-physics-2e/chapters/ch05.typ`（仅在末尾续写，未动已有内容）
  - `books/pssc-physics-2e/notes/ch05-notes.md`（本报告追加小节）
  - `build/agents/cont-ch05/` 下临时文件：`pages/p0059-70.png`、`zoom*.py`、`z-p6*.png`、`main.typ`、`out.pdf`、`c-5…c-19.png`
  - 未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git；未写 `build/pssc-physics-2e.pdf`。

## ② `#unclear` 与 `todofig` 清单

- **`#unclear`：0 处**。11 页整页 + 全部放大块看清，无凭 OCR/常识补写。
- **`#todofig` 新增 19 处（5-9 … 5-27）**，均线条图、均占位 + 紧邻 `// FIG` 注释：

| 图号 | 印刷页 | 备注 |
|---|---|---|
| 5-9 | p.60 | "In general, the displacement is given by the area…" |
| 5-10 | p.60 | 引用于 p.61 方框，占位置于方框之后 |
| 5-11 | p.60 | 同上 |
| 5-12 | p.61 | The position-time graph for a steady velocity is a straight line. |
| 5-13 | p.62 | |
| 5-14 | p.62 | |
| 5-15 | p.62 | 图题含斜体 A、B（照录为数学） |
| 5-16 | p.63 | |
| 5-17 | p.64 | 图题含 (x₂−x₁)/(t₂−t₁) 数学 |
| 5-18 | p.64 | |
| 5-19 | p.65 | 两幅并排 |
| 5-20 | p.65 | |
| 5-21 | p.66 | |
| 5-22 | p.67 | 整页通栏 |
| 5-23 | p.67 | 整页通栏 |
| 5-24 | p.68 | 整页通栏 |
| 5-25 | p.69 | 整页通栏 |
| 5-26 | p.70 | 整页通栏 |
| 5-27 | p.70 | 图题含 $v_"ave" = Delta x \/ Delta t$ 数学 |

- 图中标注（刻度、Car A/B、Point 1/2、Tangent、Δx/Δt 括线等）未录入源码，留插图批次。
- **p.67 整页只有 Fig. 5-22、5-23 两幅通栏图，无正文**：页界处理为段间注释行 `// p.67：整页仅含…无正文`，正文跨页断点 `magnified/* p.68 */ picture`。
- **TABLE 2**（原书 p.61 右栏）逐格录入为 Typst 原生 `#table`（ELAPSED TIME / DISPLACEMENT 两列 5 行），源码注释登记来源页。
- **方框栏目**（p.61 左栏 "Displacement as the Area under the Velocity-Time Graph"，即 p.60 所指 "the box"）用 `#sidebar[…]` 呈现，标题原书为小型大写字母，用 `#smallcaps[Displacement as the Area under the Velocity-Time Graph]` 转写（字母大小写按可辨认的词序，非全大写）。

## ③ 疑似原书错误 / 不严密处（一律照录，未改）

- **p.61 §5-4 "in 10 sec the displacement is +6 m; in 20 sec, +12 m"**：与 +0.60 m/sec 自洽，无问题，照录。
- **p.63–64 "how far up the graph goes for a certain interval over"**：句子结构松散（"a certain interval over" 无 of），原书如此，照录。
- **p.66 图 5-20/5-21 与正文**：正文 0.20 hr→30 mi/hr、0.50 hr 停、0.50–0.80 hr → −20 mi/hr，与图刻度一致，无疑点。
- 未发现确凿原书错误。

## ④ 表外写法 / 处理决定

1. **跨页断字还原**：p.61→62 `the/* p.62 */ straight line`（原书行末 "the" 非断字，直接接排）；p.62→63 `larger/* p.63 */ velocity`；p.63→64 `position-time/* p.64 */ graph`；p.64→65 行间公式后接 `which is read…`（公式末为逗号，`frac(Delta x, Delta t), $/* p.65 */ which is read…`）；p.65→66 `velocity/* p.66 */ can be found`；p.66→67 该页无正文，见 ②；p.68→69 `does not/* p.69 */ change`；p.69→70 `straight line/* p.70 */ connecting`。
2. **行内斜杠分式**：`Delta a \/ Delta b`、`Delta x \/ Delta t`（原书行内用斜杠而非堆叠分式）；行间分式用 `frac(...)`。
3. **"√" 符号**：原书引号内的根号带 vinculum（"√¯"），录入为文本 `"√,"`；表达式 √a 用 `$sqrt a$`。属符号排版差异，语义不变。
4. **"labelled"**：原书英式双 l 拼写（p.69），照录未现代化。
5. **省略号**：p.68 `(We read "lim" as "the limit as $Delta t$ approaches 0 of. . . .")` 照录原书 ". . . ." 空心省略号。
6. **方框标题**小型大写用 `#smallcaps`（见 ②）。
7. **todofig 位置**：统一置于**首次引用该图的段落之后**（方框 5-10/5-11 例外：置于方框之后，因图在原书 p.60 而方框在 p.61，避免图落入 sidebar 内）。

## ⑤ 单章编译与核对结果

- `build/agents/cont-ch05/main.typ` 按任务给定内容建立（`#counter(heading).update(4)`）。
- 编译：`typst compile … --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**（stdout/stderr 均空，exit 0），一次通过。
- 导出 PNG：`--ppi 80 --pages 5-20` 得 `c-5…c-19`（正文 15 页；c-5–c-9 为上一批 p.54–59 内容）。新内容 c-12–c-19（另 c-11 尾部为 p.59 末段+图 5-7/5-8）**全部 ViewImage 逐段核对**：梯形公式 `d = (20 mi/hr + 40 mi/hr)/2 (0.020 hr) = 0.60 mi`、v₁/v₂ 公式、数据行、≈+0.53 m/sec、lim 上下标、v_ave、Fig. 5-27 图题内数学均正确渲染；TABLE 2 数值正确；方框、19 个占位框与图题齐全；跨页连写处无断裂。
- 模板已知限制照旧：页眉节号显示 `5.3`（点号），正文 `5-3`；章标题 `5. Motion Along a Straight-Line Path`。

## ⑥ 障碍 / 未决

- Git Bash 偶发 `fatal error - add_item … errno 1`（fork 失败），重试即成功。
- PyMuPDF 渲染时反复输出 `MuPDF error: syntax error: unknown keyword: 'Qq'`（原 PDF 内容流瑕疵），不影响渲染结果。
- 本批次不重绘插图：19 幅图仅占位，图中标注留插图批次。
- p.59–p.70 页码映射：PDF 81–92（+22），与 `render-pages.py` 输出核对一致。

## ⑦ 本段之外未录入的页

- 章 5 全章 p.54–p.81；至此已录 **p.54–p.70**。**p.71–p.81 共 11 页未录入**，留给下一批次，未跳页、未补写。
- p.70 末句 "…by imagining the points A′ and B′ very close together." 为完整段落结束，无跨页断句，断点干净。
