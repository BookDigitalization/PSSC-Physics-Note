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
