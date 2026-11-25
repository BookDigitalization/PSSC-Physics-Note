# Ch.4 录入报告 — Functions and Scaling（p.40–p.45）

录入员：第 4 章录入员。范围：印刷页 p.40–p.45（章 4 开头，Part I — The Universe），共 6 页。
只录这一段；p.46–p.53 留后续批次，未写。

## ① 完成页范围 / 逐页看图 / 改动文件

完成 p.40–p.45 全部 6 页，逐页均**确实看了扫描图**（非仅 OCR）：

| 印刷页 | 整页图 | 放大核对 |
|---|---|---|
| p.40 | p0040.png（200 dpi） | p0040_rt / p0040_rb（400 dpi，章首页右栏正文首尾） |
| p.41 | p0041.png | p0041_lt / _lb / _rt / _rb（400 dpi，表格、公式群、图 4-1 刻度）；p41_k（500 dpi，`= k.` 标点） |
| p.42 | p0042.png | p0042_lt / _lb / _rt / _rb（400 dpi，A=L²/A=πR²/A∝L²、图 4-2 题注、斜体词） |
| p.43 | p0043.png | p0043_lt / _lb / _rt / _rb（400 dpi，球体积三行推导、表格、图 4-3/4-4 刻度） |
| p.44 | p0044.png | p0044_lt / _lb / _rt / _rb（400 dpi，立方体表格、图 4-5 刻度、power laws 公式群） |
| p.45 | p0045.png | p0045_lt / _lb / _rt / _rb + _bottom（400 dpi）；p45_eqs / p45_left / p45_final（500 dpi，编号公式）；p45_combining / p45_note（600 dpi，逗号与撇号） |

改动文件：
- `books/pssc-physics-2e/chapters/ch04.typ`（新建，章文件）
- `books/pssc-physics-2e/notes/ch04-notes.md`（本报告）
- `build/agents/ch04/` 下临时文件：`main.typ`、`pages/`、`zoom/`、`zoom.py`、`zoom2.py`、`zoom3.py`、`scope/`、`extract.py`、`out.pdf`、`c-1..c-10.png`、`rendered.txt`
- 未改：`common/`、`books/pssc-physics-2e/main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、别人的章文件、`original/`；未执行 git add/commit/push；未写 `build/pssc-physics-2e.pdf`。

## ② #unclear 与 todofig 清单

**#unclear：无。** 所有正文、数字、刻度、公式经放大确认清晰，无凭猜测补写。

**todofig 占位（6 个，本批次不重绘）：** 页码取源码 `// p.N` / `/* p.N */` 标记，与 FIG 注释印刷页一致。

| 图号 | 源码位置（最近页界标记） | 类型 | 依据 |
|---|---|---|---|
| Fig. 4-1 | `/* p.41 */` 区，p.41 | 线条图（坐标图） | 扫描 p.41 右栏下；纵轴 Weight (lb.) 300/600/900/1200/1500，横轴 Volume (ft³) 1/2/3/4 |
| Fig. 4-2 | `// p.42` 区，p.42 | 线条图（带方格的两个相似图形） | 扫描 p.42 右上 |
| Fig. 4-3 | `/* p.43 */` 区，p.43 | 线条图（两个相似不规则图形） | 扫描 p.43 左上；图内标 L、M、L′、M′ |
| Fig. 4-4 | `/* p.43 */` 区，p.43 | 线条图（坐标图） | 扫描 p.43 右下；纵轴 0/20/40/60/80/100，横轴 0/2/4/6/8/10 |
| Fig. 4-5 | `/* p.44 */` 区，p.44 | 线条图（坐标图） | 扫描 p.44 左下；纵轴 0…70，横轴 0/1/2/3/4 |
| Fig. 4-6 | `/* p.45 */` 区，p.45 | 线条图（点光源锥形示意图） | 扫描 p.45 下部跨栏；标 P、4 m²、6 m、12 m、16 m² |

图题全文（含出处，本题注无 Courtesy/From 出处）已写入 `#todofig(...)` 与紧邻的 `// FIG` 注释；图内刻度/标注亦记入 `// FIG` 注释供插图批次重绘。未调用 px-canvas、未 import cetz、未裁剪位图。三张数据表用 `#table` 重建（表格是文字非图）。

**已在放大中排除的不确定处（均非 `#unclear`）：**
- p.41 `= k.` 末尾为句点（初看疑逗号，500 dpi 确认）。
- p.45 右栏 "at distances d′ and d" 为**单撇 prime** `d'`（600 dpi 确认；放大中曾疑双撇），与公式 `(d')²` 一致。
- p.45 左栏 "Combining this relation with I ∝ 1/A we find that"，`1/A` 后**无逗号**（600 dpi 确认）。
- 图 4-4 纵轴标签：400 dpi 放大读作 `Area in (m²)`，整页图似 `Area (m²)`；已按放大图记入 FIG 注释。此为图内标注，不在正文，待插图批次重绘时复核。

## ③ 疑似原书错误（照录，附依据）

以下均经放大核对确为**原书如此**，非录入错误，照录不改：

- p.41（`/* p.41 */` 区）图 4-1 题注 "would the graph be steeper? or less steep?"：问号后 "or" 小写，标点非常规。400/500 dpi 确认。
- p.43（`/* p.43 */` 区）图 4-3 题注 "…(M′ is also twice M) the area of the larger figure is four times…"：括号后无逗号。400 dpi 确认。
- p.45（`/* p.45 */` 区）"Combining this relation with I ∝ 1/A we find that"：分词结构后通常应有逗号，原书无。600 dpi 确认。
- p.44（`/* p.44 */` 区）"such as W = kV, A = kL², V = kL³, which we discussed here"：`discussed here` 措辞照录（属旧式表述，非错误）。

数据自洽，未发现需改动原书数字之处：铁重 440/880/1320 pounds 与 k = 440 pounds per cubic foot 一致；正方形面积 1/4/9/16 m²、立方体体积 1/8/27 m³ 与图 4-1/4-4/4-5 刻度及曲线一致；`I₁/I₂ = d₂²/d₁²` 与 `I ∝ 1/d²` 一致。

## ④ 表外写法（TERMINOLOGY.md 未登记）

- **章名**：章首页装饰大字作 "Functions and scaling"（"scaling" 小写 s，句子式大小写），左半为装饰非正文；章标题按原书目录/书签 title case 写 `= Functions and Scaling`，与 ch01.typ 的 `= An Introduction to Physics` 一致。CHAPTERS.md 书签仅作定位。
- 章首引导词 `VERY OFTEN` 全大写（small caps 式），照录。
- 弯引号 `“ ”`（"is proportional to"、"varies directly"、"go up as"、"pyramid"）；em dash `—`（data—tables、scales—one、times—that is、quantities—the、same—that is、k/d²—intensity）。
- 分数字符 `¼`（图 4-6 题注两处）：属散文中的分数符号，未写成数学公式。
- 单位上标用 Unicode 文本 `ft³` / `m²` / `m³`，不换算 SI。
- 数学：`∝` 用 Typst `prop`、`π` 用 `pi`、撇号用 `'`（prime）、下标文字用 `_"one sample"` / `_"another sample"`；分式一律 `frac(...)` 避免 `/` 优先级歧义。
- 表格末尾省略点行（原书以点表示表延续）用 3 行 `[.]` 保留。
- **带编号公式 (1)(2)(3)**：`series.typ` 已关闭模板自动编号；用 `#grid` 三列（引导词 `means`/`and that` / 公式 / 右对齐编号）保留原书编号，使正文 "combining (1) and (2)"、"relation (3)" 引用不悬空。
- 强调词（原书斜体）按简报用 `*…*`：proportionality constant、any、linear equation、linear relation、not、all、mathematical function、height and；三张表格标题亦用 `*…*`。
- 页界标记：`// p.40`、`/* p.41 */`、`// p.42`、`/* p.43 */`、`/* p.44 */`、`/* p.45 */`（段落中间用行内标记且不断行）。

## ⑤ 单章编译结果

- `main.typ`（内容按任务给定）：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(3)` / `#include ".../ch04.typ"`。
- 命令：`typst compile build/agents/ch04/main.typ build/agents/ch04/out.pdf --root . --font-path fonts --ignore-system-fonts` → **EXIT=0，stdout/stderr 均为空：无错误、无警告**。
- 导出 PNG：`"build/agents/ch04/c-{p}.png" --ppi 80 --pages 1-4`（按任务）；因前 4 页为模板 front matter，另补导 5-10 页。逐页（c-5…c-10）核对文字、数字、公式、编号 (1)(2)(3)、三张表格、6 个 todofig 图题、图中特殊字符（∝ π ¼ ² ³ 弯引号 破折号），并导出数字版文本层复核：**内容完整、无重复、无缺失、无截断/重叠**（c-9→c-10 为段落跨页，非重复）。只核对内容，不核对版面。

## ⑥ 障碍 / 说明

- 首次编译报 `unknown variable: todofig`。最小实验确认：`#include` 的章文件是**独立作用域，不继承 main.typ 的 `#import`**（main.typ 自身能解析 `todofig`，被 include 的文件不能）。按「出错只改自己的章文件」，在 `ch04.typ` 标题**之后**加 `#import "/common/series.typ": *`（第一行仍为 `= 章名`），main.typ 保持任务给定内容不变，重编译通过。未改 `common/`。
- Git Bash 偶发 `*** fatal error - add_item ... errno 1`（Cygwin 初始化），重试或改用单条命令即恢复。
- PyMuPDF 渲染时输出 `MuPDF error: syntax error: unknown keyword: 'Qq'`（原扫描 PDF 的 OCR 文字层无害警告），图片正常生成。
- 模板 front matter 占 4 页，任务给的 `--pages 1-4` 落在封面/版权/目录/空白；正文在第 5-10 页，故补导 5-10 页用于核对。
- 已知模板限制（按 CLAUDE.md 不改）：目录节号显示 `4.1/4.2/4.3`（点号），正文节号为 `4-1/4-2/4-3`；未改 `common/` 或章文件去统一它。
- 本段**无** FOR HOME, DESK, AND LAB 栏目、**无**带 `*` 的 short problem、**无**章末 Problems（在 p.46–53），均未编造；未写 Part、未手写节号、未写 `===` 小标题。

## ⑦ 本段之外未录入的页

- 本任务范围外但同属章 4：**p.46–p.53（共 8 页）未录入**，留后续批次。
- 全书其它章节、彩色图版插页（18-A…18-G）、书末 Appendix/Index/Answers to Short Problems 均不属本任务范围，未录入。

---

# Ch.4 续录报告 — p.45 接续至 p.53（补完整章）

录入员：第 4 章续录员。断点确认：ch04.typ 原止于 p.45 的 Fig. 4-6 图注；对照扫描 p.45 确认该页全部内容（右栏 `I₁/I₂ = d₂²/d₁²` 与图 4-6）此前已录完，续录从 **p.46 第 1 段**起，至 **p.53 章末**（FURTHER READING 末条），第 4 章至此录完。

## ① 完成页范围 / 逐页看图 / 改动文件

完成 p.46–p.53 全部 8 页（p.45 复核确认无遗漏），逐页均**确实看了扫描图**：

| 印刷页 | 整页图（200 dpi） | 放大核对（450–600 dpi） |
|---|---|---|
| p.45 | p0045.png | （复核断点，未改动既有内容） |
| p.46 | p0046.png | p46_lt / _lb / _rt / _rb（公式、斜体表格标题、α Centauri、图 4-7 标注） |
| p.47 | p0047.png | p47_lt / _lb / _rt / _rb；p47_indeed…indeed3（600 dpi，"and indeed," 后逗号） |
| p.48 | p0048.png | p48_head / _lb / _rm / _rt / _rb（节标题、Galileo 引文省略号、(12)²、1728） |
| p.49 | p0049.png | p49_lt / _rt / _rm（Galileo 引文、(1/12)³、图 4-8a/4-8b/4-9 图题） |
| p.50 | p0050.png | p50_lt / _lm / _lm2（600 dpi，"temperature, nature of skin"）/ _lb / _rm（strength = k(thickness)² 公式） |
| p.51 | p0051.png | p51_lt / _lb / _rt（10⁻³ 确认，非 10⁻⁵）/ _rb |
| p.52 | p0052.png | p52_lt / _lb / _rt / _rb（栏目题 1–16、星标位置、气压表全部指数） |
| p.53 | p0053.png | p53_lt / _lb / _rt / _rb（题 17–26、FURTHER READING 三条书目） |

改动文件：
- `books/pssc-physics-2e/chapters/ch04.typ`（在既有内容末尾续写 p.46–53，未动既有内容）
- `books/pssc-physics-2e/notes/ch04-notes.md`（本报告追加）
- `build/agents/cont-ch04/` 下临时文件：`main.typ`、`pages/`、`zoom.py`、`p46_*…p53_*` 放大图、`out.pdf`、`c-5…c-19.png`
- 未改：`common/`、`books/pssc-physics-2e/main.typ`、CHAPTERS.md、REVISIONS.md、CHECKLIST.md、TERMINOLOGY.md、别人的章文件、`original/`；未执行 git。

## ② #unclear 与 todofig 清单

**#unclear：无。** 所有文字、数字、指数、图题经放大确认清晰。

**新增 todofig 占位（4 个，本批次不重绘）：**

| 图号 | 类型 | 印刷页 | 依据 |
|---|---|---|---|
| Fig. 4-7 | 线条图（坐标曲线，灰底网格） | p.46 | 扫描 p.46 右栏下；纵轴 Intensity 0/1，横轴 Distance (m) 0–50，数据点 I₁、¼I₁、1/9 I₁、1/16 I₁、1/25 I₁ |
| Fig. 4-8a | 照片（半色调） | p.49 | 扫描 p.49 左栏中；图上有刻度尺与手写 "4 inches" 括线 |
| Fig. 4-8b | 照片（半色调） | p.49 | 扫描 p.49 左栏下 |
| Fig. 4-9 | 雕版版画（Galileo 骨骼图） | p.49 | 扫描 p.49 右栏下 |

图题全文与图内标注均写入 `#todofig` 与紧邻 `// FIG` 注释。已有的 6 个 `#fig(...)`（4-1…4-6）未动。

## ③ 疑似原书错误 / 特殊写法（照录，附依据）

- p.47（`== Interpolation and Extrapolation` 区）"…absolute zero, and indeed, no lower temperature can be produced."：600 dpi 确认 "indeed" 后是**逗号**（整页图易误读为句点）。
- p.50（`/* p.50 */` 区）"keeping other factors, like the temperature, nature of skin, and so on, constant."：600 dpi 确认为 "temperature, nature of skin"——读起来稍怪（temperature 与 nature of skin 并列），**确为原书原文**，照录。
- p.48 Galileo 引文省略号为**间隔三点** ". . ."（含句点后接省略号的 "size. . . ." 四点形式），照录。
- p.50 行内 "(amount of water)/(original weight)" 为斜线分式写法，照录。
- p.46 表格标题为**斜体** "_Intensity of a Lamp versus Distance from Lamp_"（与 p.41/43/44 三张小标题体例不同），斜体按 parallel-brief 用 `_…_`；**本续录批次全部原书斜体均用 `_…_`**（interpolation、Extrapolation、they、书名等），与既有批次 `*…*` 口径不同，属 TERMINOLOGY 待定项，未回改既有内容。
- p.52/53 **FOR HOME, DESK, AND LAB 即本章习题节**（题 1–26），全章无单独的 "Problems — Chapter 4" 块，故**未用** `#exercise`；带 `*` 的题（1、2、5、6、7、10、12、13、19、26）按任务要求用 `#short-problem("4-N")[…]`（节号按题末 "(Section N.)" 对应 4-1…4-5），整栏目置于 `#sidebar[…]` 内。
- `#short-problem` 组件固定在题前输出 `\*`，故星标呈现在题号之前（原书为 "1.*"）；题号写入组件 body（`1\. …`），内容无缺失，仅星号与题号顺序由组件决定，特此说明。

## ④ 单章编译结果

- `build/agents/cont-ch04/main.typ`（任务给定内容）：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(3)` / `#include ".../ch04.typ"`。
- 命令：`typst compile build/agents/cont-ch04/main.typ build/agents/cont-ch04/out.pdf --root . --font-path fonts --ignore-system-fonts` → **EXIT=0，stdout/stderr 均空：无错误、无警告**（一次修复后通过：表格表头 `$atmospheres$` 被 Typst 当函数调用，改为斜体标记 `_atmospheres_`）。
- 导出 PNG：`--ppi 80 --pages 5-20`（正文 c-5…c-19，共 15 页；c-10=p.45 起，c-12…c-19 对应 p.46…p.53）。逐页与原书 p.46–53 核对：文字、公式（16=I₁/I₂、d₂=√(16×(10 m)²)=40 m、V=4π/3 R³、strength=k(thickness)²、(1/12)²/(1/12)³、10¹¹/10⁵/10¹⁶、10⁻³、10⁻⁵、4.0×10³ kg、3.4×10²）、斜体表格与气压表 14 行指数、10 个星标位置、FURTHER READING 三条书目——内容完整、无重复、无缺失。

## ⑤ 障碍 / 说明

- `#atmospheres`（数学模式整词）被解析为函数调用导致编译错误；表头改用 `_atmospheres_` 斜体标记，`$degree C.$` 不受影响。
- 首次续录遗漏 Fig. 4-9 占位（导出核对时发现），已补 `#todofig("4-9")` + `// FIG 4-9` 注释并重编译。
- Git Bash 偶发 `*** fatal error - add_item …`（Cygwin 初始化崩溃），重试即恢复，与内容无关。
- PyMuPDF 输出 `MuPDF error: unknown keyword: 'Qq'`（OCR 文字层无害警告），图片正常。
- 页界行内标记：p.46→47 断在 "No/wonder"、p.47→48 断在 "to/admit"、p.50→51 断在 "must/be used."、p.52→53 断在 "5500/meters"（题 16 中，位于 sidebar 内容块内），均为 `/* p.N */` 行内且不断行。
- 习题子项 (a)(b)(c) 以独立段落照录，未加缩进/未用 enum（组件无先例，版式由模板统一）；未编造答案——short problems 的答案属书末 Answers to Short Problems，不在本任务范围。

## ⑥ 本段之外未录入的页

- 第 4 章 **p.40–53 已录完**，本批次后无遗留。书末 Answers to Short Problems 中 4-1…4-5 的答案条目、其它章节、图版插页、Appendix/Index 不属本任务范围。

## ⑦ 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.40–53，扫描路径 `build/agents/ch04-proof/scan/p0040.png`–`p0053.png`；逐页查看并对照当前 `chapters/ch04.typ`。
- 内容结论：正文、公式、幂指数、数字、单位、Fig. 4-1–4-9 图号/图题/出处/正文引用、FOR HOME, DESK, AND LAB 习题 1–26、FURTHER READING 与跨页衔接均与扫描一致，未发现录入错误。
- 已登记的 p.41 `steeper? or less steep?` 和 p.43 图题括号后无逗号均为原书排印，继续照录。
- 本轮只核对内容；目录、页眉、分页和其它版面问题后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.40–53；成书 PDF 页 69–86（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：10 个图位（CeTZ 函数 7 个，其中相对复核前改动 7 个）；图类订正见第十五节。带 * 题 10 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：强调 9 处粗体改斜体（含 height _and_）；习题 15 表整表同页；§4-3 公式行距。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
