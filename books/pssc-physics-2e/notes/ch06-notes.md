# ch06 录入报告 — Motion in space（p.82–87）

录入员：第 6 章录入员｜范围：印刷页 p.82–p.87（共 6 页，Part I — The Universe，章 6 开头）
章文件：`books/pssc-physics-2e/chapters/ch06.typ`（新建）

---

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.82–p.87 全 6 页，未跳页、未扩大到 p.88+。**

逐页确实用 `ViewImage` 看过图（整页 + 400 dpi 局部放大），页码取自源码 `// p.N` / `/* p.N */` 标记：

| 印刷页 | 源码页界标记 | 看过的图 | 放大核对部位 |
|---|---|---|---|
| p.82 | `// p.82`（L19） | `p0082.png` | `82title.png`（章首页大字）、`82intro.png`（引言）、`82sec.png`（§6-1 正文）、`82num.png`（5.5 / 1.2 数字） |
| p.83 | `/* p.83 */`（L26，段落中间） | `p0083.png` | `83figa.png`（图 6-1a 及图题）、`83figb.png`（图 6-1b 及图题）、`83left.png`（左栏续文）、`83fig2.png`（图 6-2 及图题）、`83sec.png`（§6-2 开头） |
| p.84 | `/* p.84 */`（L41，段落中间） | `p0084.png` | `84a.png`/`84b.png`（正文、公式、矢量）、`84c.png`（图 6-3 图题）、`84d.png`（图 6-4 图题）、`84eq.png`（dAB+BC=AC, 逗号）、`84a-fig.png`（图内标注） |
| p.85 | `/* p.85 */`（L59，段落中间） | `p0085.png` | `85a.png`/`85b.png`（图 6-5/6-6 及图题）、`85c.png`/`85d.png`（正文、图 6-7 图题、脚注）、`85prime.png`/`85prime-tight.png`（撇号）、`85change.png`（斜体）、`85b-labels.png`（图 6-6 标注） |
| p.86 | `/* p.86 */`（L72，段落中间） | `p0086.png` | `86a.png`/`86b.png`（正文、图 6-8）、`86c.png`/`86d.png`（正文、图 6-9 图题）、`86q2.png`/`86q3.png`（`?.`）、`86change.png`（斜体）、`87fn.png`（脚注，注：p.87） |
| p.87 | `// p.87`（L92） | `p0087.png` | `87a.png`/`87b.png`（§6-3 正文）、`87c.png`/`87d.png`（图 6-10a/6-10b 图题、§6-4 正文、脚注）、`87frac.png`（¼ 形式）、`87cap.png`（k = 1/4.）、`87fn.png`（脚注粗斜体） |

另为确认章名读了**只读核对页**（不录入）：目录页 `front/raw-0016.png`（`chapter 6 Motion in Space`）、第 7 章首页 `chk/p0105.png`（`Mass and the elements`）、第 3/4 章首页 `titlechk/p0022.png` / `p0040.png`。

页眉页脚（如 `84 Chapter 6 · MOTION IN SPACE`、`6-2 • ADDITION AND SUBTRACTION OF DISPLACEMENTS 85`）按 TERMINOLOGY「页眉混入正文删除」不录入；章首页左半 `chapter 6 / Motion in space` 大字装饰不是正文，不录入。

**改动/新建文件（仅限允许范围）**：
- 新建 `books/pssc-physics-2e/chapters/ch06.typ`
- 新建 `books/pssc-physics-2e/notes/ch06-notes.md`（本文件）
- `build/agents/ch06/` 下临时文件：`pages/`、`clips/`、`front/`、`chk/`、`titlechk/`、`clip.py`、`test.typ`/`test.pdf`/`t-*.png`、`main.typ`、`out.pdf`、`c-1..9.png`、`compile.log`

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`、`build/pssc-physics-2e.pdf`；未执行 git add/commit/push。

> 说明：`git status` 另显示 `CLAUDE.md`、`.claude/skills/digitize-book/*`、`common/series.typ`、`scripts/todo.py`、`ch01.typ` 等有改动，这些是本次并行批次其它 agent／项目初始化的既有改动（开始录入前工作区即如此，`common/series.typ` 我一开始读到的已是含 `todofig`/`section-numbering` 的版本），**均非本 agent 所改**；本 agent 全程只写上述自己的两个源码/报告文件与 `build/agents/ch06/` 临时文件。

---

## ② #unclear 与 todofig 清单（页码＋位置＋依据）

**`#unclear`：0 处。** 6 页正文、数字、单位、公式、图题在 200 dpi 整页 + 400 dpi 局部放大下均可辨认，无需猜测，未凭 OCR 文字层补写。

**`todofig`：12 处，全部为线条图（坐标图/矢量图），本批次按任务要求不重绘、不调用 px-canvas / cetz、不裁剪位图。** 页码取源码最近的前置 `/* p.N */` / `// p.N` 标记：

| 图号 | 页码 | 源码行 | 位置 | 类型 | 依据（放大图） |
|---|---|---|---|---|---|
| 6-1a | p.83 | L29 | §6-1 "…position vector, d⃗." 段之后 | 线条图（坐标图） | `83figa.png`，图中四点 (-1,+3)/(+4,+2)/(-2,-2)/(+3,-3) |
| 6-1b | p.83 | L32 | 紧接 6-1a | 线条图（坐标/矢量） | `83figb.png`，自原点四条有向线段 |
| 6-2 | p.83 | L37 | §6-1 末段之后、§6-2 标题之前 | 线条图（矢量坐标图） | `83fig2.png` |
| 6-3 | p.84 | L52 | "Of course…one dimension." 段之后 | 线条图（含 (a)(b) 两幅） | `84c.png`、`84a-fig.png` |
| 6-4 | p.84 | L55 | 紧接 6-3 | 线条图（矢量三角形） | `84d.png` |
| 6-5 | p.85 | L64 | "(For example … origin.)" 段之后 | 线条图（坐标图 + 路径草图） | `85a.png` |
| 6-6 | p.85 | L67 | 紧接 6-5 | 线条图（双原点坐标图） | `85b.png`、`85b-labels.png` |
| 6-7 | p.85 | L70 | 紧接 6-6、`/* p.86 */` 之前 | 线条图（含 (a)(b) 两幅） | `85b.png`/`85d.png` |
| 6-8 | p.86 | L87 | p.86 正文段之后、`// p.87` 之前 | 线条图（三段构造） | `86b.png` |
| 6-9 | p.86 | L90 | 紧接 6-8 | 线条图（上下两组） | `86d.png` |
| 6-10a | p.87 | L102 | §6-3 首段之后 | 线条图（矢量长度比较） | `87c.png` |
| 6-10b | p.87 | L105 | 紧接 6-10a | 线条图（矢量长度比较） | `87c.png`、`87cap.png` |

每个 `#todofig` 紧邻上方均有 `// FIG 图号: 类型、印刷页、图题全文 + 图中标注` 注释；图题全文照录，无 `(Courtesy: …)` 出处需要保留（本段图题均无出处行）。

**仍不确定处（已如实登记，未凭常识补）**：
- 图 6-3(a) 中 A→B 竖直箭头左侧的标注模糊，似为数字 `1` 加一小箭头/字母，未能确认是否为矢量 r⃗；已在 `// FIG 6-3` 注释中写明「留待重绘批次放大核对」，未断言为 r。
- 图 6-6 撇号位置：正文（p.85）写作 `d⃗₁′`、`d⃗₂′`（撇号在下标之后），图内标注为 `d⃗′₁`、`d⃗′₂`（撇号附在 d 上）。两者原书各自如此，分别按各自扫描记录，未统一。
- 图 6-10b 图题 `k = 1/4.` 原书为斜线分数（1 抬起、4 降低），数字版按 Typst 原生数学渲染为横线堆叠分数（内容相同，字形略异，见 ④）。

---

## ③ 疑似原书错误（一律照录，附依据）

**未发现需订正的原书错误。** 以下几处「看起来可疑」均定点放大确认后按原书照录：

| 页码 | 原文 | 疑点与依据 |
|---|---|---|
| p.86 | `to answer the question a⃗ = b⃗ + ?.` | 问号后紧跟句点 `?.`，看似多余。经 `86q3.png` 放大可见两枚独立点（问号自身的点 + 句点），原书如此，照录。 |
| p.87 | `just as ¼x means a number which added four times over gives x` | 曾疑为 `4x`。经 `87frac.png` 放大确认为四分之一 `¼x`（数学上 4×¼x=x 成立），非笔误，照录。 |
| p.84 | `displacement AB + displacement BC = displacement AC,` | 行末是逗号而非句号。经 `84eq.png` 放大确认，照录（后接 `or, using vector notation…`）。 |
| p.82 | `"The car is 5 miles west…"` 与 `"The car is 5.5 miles west and 1.2 miles north…"` | 数字 5 与 5.5/1.2 不同，属两个不同例句（直线/平面），非矛盾，照录。 |
| p.87 | 章首页大字 `Motion in space`（s 小写） | 展示字体惯例（ch3 `Space and its measures`、ch4 `Functions and scaling`、ch7 `Mass and the elements` 同例），非错字；见 ④。 |
| p.87 | 脚注 `the absolute value of −3.5 is 3.5` | 负号与小数照录，未现代化。 |

本段无带 `*` 的 short problem、无章末 Problems、无 `FOR HOME, DESK, AND LAB` 栏目；唯一的 `*` 是 p.87 脚注标记（已按原书脚注处理，见 ④），未编造习题或答案。

---

## ④ 表外写法（TERMINOLOGY 未登记，已在源码注释说明，均未改 common/）

1. **矢量半箭头**：原书「粗体字母 + 上方半箭头」表示矢量，TERMINOLOGY 无条目。统一用 Typst 原生数学 `$arrow(bold(x))$`；带下标 `$arrow(bold(d))_1$`、撇号 `$arrow(bold(d))_1'$`、Δ 矢量 `$Delta arrow(bold(d))$`。渲染为粗斜体字母 + 短右箭头，与原书半箭头一致。
2. **原书脚注（`*` 标记）**：项目组件只有 `#dnote`（会加「数字版注：」前缀，不适用）。改用章文件内 `#set footnote(numbering: "*")` + Typst 原生 `#footnote[...]`，渲染出 `*` 标记与页脚注文，与原书一致。`#set`/`#show` 写在章文件顶部，按 pitfalls.md 只影响本文件。
3. **斜体强调**：原书斜体词（two / vector / position vector / displacement vector / motion / change / absolute value）用 Typst `_…_`（emph，斜体）；`*…*` 在 Typst 为 strong（粗体），按 parallel-brief 保留给粗体关键词。脚注内 `absolute value` 为粗斜体，用 `*_…_*`。变量（x, y, k, A, B, C, O, a, b, d, r, s, t, p, q）用行内数学 `$…$`。
4. **章名大小写**：章首页大字逐字为 `Motion in space`，目录页为 `Motion in Space`、页眉为全大写 `MOTION IN SPACE`。按任务步骤 3「以扫描章首页为准，CHAPTERS.md 仅作定位」及样板 `ch01.typ`（现为 `An introduction to physics`）取 `= Motion in space`。注：本批次 ch03/ch04 采用书签标题式（`Space and Its Measures`/`Functions and Scaling`），ch01/ch02/ch05 采用首页小写式；本文件按首页逐字式，请负责人在整书通读阶段统一裁定。
5. **章文件内 import**：`#include` 的文件有独立作用域，不继承 `main.typ` 的 `#import "/common/series.typ": *`，直接调用 `#todofig` 会报 `unknown variable: todofig`。按「只改自己的章文件」在 `= 章名` 之后补 `#import "/common/series.typ": todofig`（与 ch01/ch02/ch03/ch05 一致，未改 main.typ / common/）。
6. **行内分式行框**：按 pitfalls.md 加 `#show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")`（与 ch05 一致），避免 `$1/4$` 等行内分式撑不出行框。
7. **断字与跨页断词**：换行断字连字符一律还原为完整词（`mo-tion`→motion、`accele-ration`→acceleration、`dis-placements`→displacements、`sev-eral`→several、`with-out`→without、`posi-tion`→position、`half-arrow` 为真连字符词保留）。p.82 末 `start-` + p.83 首 `ing` 还原为 `starting`，因页界落在词中，把 `/* p.83 */` 置于该完整词之后（`starting/* p.83 */ at the origin…`），已编译验证渲染为 `starting` 且注释零宽、不断行。p.84 的 `dis-`/`placements` 为同页左右栏断字，直接拼回 `displacements`，不标页界。
8. **分数呈现**：原书正文 `¼x` 与图题 `k = 1/4.` 均为斜线分数；数字版按「公式用 Typst 原生数学」用 `$1/4$`，渲染为横线堆叠分数。内容值相同，字形差异属呈现层，已在源码注释登记。

---

## ⑤ 单章编译结果

- `build/agents/ch06/main.typ` 内容按指定模板：
  ```
  #import "/common/series.typ": *
  #show: series
  #counter(heading).update(5)
  #include "/books/pssc-physics-2e/chapters/ch06.typ"
  ```
- 命令：`typst compile build/agents/ch06/main.typ build/agents/ch06/out.pdf --root . --font-path fonts --ignore-system-fonts`
- **结果：退出码 0，stdout/stderr 均为空（compile.log 为 0 字节）——无错误、无警告。** 出错时只修改了 `ch06.typ`，未碰 `common/` 或其它文件。
- 成书 9 页：模板前置页 1–4（标题/版权/目录/空白），正文 PDF 页 5–9。节标题渲染为 `6-1` / `6-2` / `6-3` / `6-4`（连字符，符合原书）；页眉中的 `6.2` / `6.3` 是 CLAUDE.md 已登记的模板硬编码 `1.1` 形式，未为统一它改章文件或 common/。
- 导出：`c-{p}.png --ppi 80 --pages 1-4`（按指定参数）；另补导 `--pages 5-9` 以覆盖正文页。逐页用 `ViewImage` 看过 `c-5.png`…`c-9.png`，与原书对应段落逐段核对文字、数字、公式、图中标注，一致；另用 PyMuPDF 文本层复核关键数字与短语（`5.5 miles west and 1.2 miles north`、`5.0 cm`、`? .`、`√ 2`、`10 km/hr`、`3 kilometers northeast`、`k = 2`、`k = 1/4`、`−3.5`、结尾 `The` 等）全部存在。**不核对版面。**
- `fonts/` 为空，但 `--font-path fonts --ignore-system-fonts` 下编译与渲染无警告（模板自带字体），未改动。

---

## ⑥ 障碍

1. **首次编译 `unknown variable: todofig`**：`#include` 文件不继承 main 的通配导入。已在章文件内补 `#import "/common/series.typ": todofig` 解决（见 ④.5），未改其它文件。
2. **`uv run python clip.py` 一次批量 5 个 clip 被 SIGTERM**：改为每批 2–3 个后正常；属临时脚本超时，未影响录入。
3. **Git Bash 偶发 `fatal error - add_item ... errno 1` 崩溃**：重试即恢复，文件内容未受影响。
4. **图 6-3(a) 一处图中标注模糊**：见 ②，已如实登记，未凭常识补。
5. **章名大小写批次内不统一**：见 ④.4，已按任务与样板取首页逐字式并在报告登记，待负责人整书统一。
6. **`--pages 1-4` 落在模板前置页**：orange-book 生成 4 页 front matter，正文从 PDF 第 5 页起；已按指定参数导出 `c-1..4.png`，并另导 `c-5..9.png` 完成内容核对。
7. 本段无需 `#sidebar` / `#short-problem` / `#exercise` / `#answers`；未使用 `px-canvas`、未 import cetz、未裁剪位图。

---

## ⑦ 本段之外未录入的页

- **本章剩余：p.88–p.104（共 17 页）**，属后续批次，本 agent 未录入、未跳看补写。p.87 末句 `In an airplane, the same thing happens. The` 在 `The` 处跨到 p.88，按「只录已确认内容」停在 `The`，未补写 p.88 内容。
- 其它章（ch01–ch05 等第一批范围）由并行批次负责，本 agent 未触碰、未改别人的章文件。
- 书末 Appendix / Index / Answers to Short Problems、彩色图版插页 18-A…18-G 均不在本批次范围。

---

# ch06 续录报告 — Motion in space（p.88–99）

录入员：第 6 章续录员（前半）｜范围：印刷页 p.88–p.99（共 12 页，接续 p.82–87 批次）

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.88–p.99 全 12 页，未跳页、未写入 p.100–104。** p.88 从上批断句 `The` 处行内接上（`The/* p.88 */ airplane is supported…`）。

逐页确实用 `ViewImage` 看过图（整页 + 局部放大），页码取自源码 `// p.N` / `/* p.N */` 标记：

| 印刷页 | 页界标记 | 看过的图 | 放大核对部位 |
|---|---|---|---|
| p.88 | `/* p.88 */`（行内，段中） | `p0088.png` | `88a`–`88i`（左栏全文、图 6-11 图题与图内标注、右栏公式）、`88fig11`（(b) 中 v⃗ 下标） |
| p.89 | `// p.89` | `p0089.png` | `89a`–`89c`（左栏三段）、`89f12`/`89f12top`/`89f13`/`89f13end`（图 6-12/6-13 图题与标注） |
| p.90 | `// p.90` | `p0090.png` | `90r1`/`90r2`（右栏全文）、`90cap14b`/`90cap15b`（图题） |
| p.91 | `/* p.91 */`（行内，段中） | `p0091.png` | `91cap16`/`91cap17`/`91fig17`（图题与图内下标 e/n/v）、`91l2`（左栏正文） |
| p.92 | `/* p.92 */`（行内，段中） | `p0092.png` | `92cap18`/`92cap19`（图题）、`92l2`/`92l3`（左栏正文、Δt→0） |
| p.93 | `// p.93` | `p0093.png` | `93a`/`93eq`/`93eq2`（正文与行间公式）、`93cap20`（图题） |
| p.94 | `// p.94` | `p0094.png` | `94a`/`94l2`/`94l3`（正文与 v⃗_h 公式）、`94r1`/`94r2`（右栏与公式）、`94fn`（脚注） |
| p.95 | `/* p.95 */`（行内，段中） | `p0095.png` | `95a`/`95r`（两栏正文）、`95cap`–`95cap4`（6-23 图题逐行）、`95panelx`/`95panely`（面板内公式） |
| p.96 | `// p.96` | `p0096.png` | `96a`/`96b`/`96c`（左栏全文）、`96fig`/`96cap24b`/`96cap24c`（图 6-24 标注与图题）、`96r2`（右栏） |
| p.97 | `/* p.97 */`（行内，段中） | `p0097.png` | `97cap26`（图 6-26 标注 Δv⃗ = v⃗₁ − v⃗₀）、`97r`（右栏全文、斜体） |
| p.98 | `/* p.98 */`（行内，段中） | `p0098.png` | `98l2`/`98r1`（正文）、`98fig29`/`98cap29`（图 6-29 标注与图题） |
| p.99 | `// p.99` | `p0099.png` | `99r2`–`99r5`（右栏、6-8 节标题与末行）、`99cap31`–`99cap31d`（6-31 图题逐行） |

页眉页脚（如 `88 Chapter 6 · MOTION IN SPACE`、`6-5 · COMPONENTS OF VECTORS 89`）按 TERMINOLOGY 不录入。

**改动/新建文件（仅限允许范围）**：
- `books/pssc-physics-2e/chapters/ch06.typ`（末尾续写 p.88–99；另把顶部注释改为「已录入 p.82–99」、import 行补 `todofig`）
- `books/pssc-physics-2e/notes/ch06-notes.md`（追加本节）
- `build/agents/cont-ch06/` 下临时文件：`pages/`、`clips/`、`clip.py`、`main.typ`、`out.pdf`、`c-5..25.png`、`compile.log`

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git。

## ② #unclear 与 todofig 清单

**`#unclear`：0 处。** 12 页正文、数字、公式在 200 dpi 整页 + 400 dpi 局部放大下均可辨认。

**`todofig`：19 处**（p.88–99 全部插图，本批次按任务要求不重绘）：6-11(p.88)、6-12/6-13(p.89)、6-14/6-15(p.90)、6-16/6-17(p.91)、6-18/6-19(p.92)、6-20/6-21(p.93)、6-22(p.94)、6-23(p.95)、6-24(p.96)、6-25/6-26/6-27(p.97)、6-28/6-29(p.98)、6-30/6-31(p.99)。每处上方有 `// FIG 6-N: 类型、印刷页、图题全文 + 图内标注` 注释。类型：6-18 为**照片**（频闪照片，插图批次需裁剪位图），其余为线条图/示意图。

**仍不确定处（已登记，未凭常识补）**：
- 图 6-11(b) 中 v⃗ 的下标似作大写 `G`（正文为小写 `v_g`），已在 `// FIG 6-11` 注释写明，留待重绘批次核对。
- 图 6-23 面板内小标注（a_h = 0 m/sec² 等）按整页图辨认，个别字符未逐字放大（面板公式与图题公式一致，风险低）。
- 图 6-17 图内下标与图题一致取小写 e/n/v（放大确认）。

## ③ 疑似原书错误（一律照录）

| 页码 | 原文 | 疑点与依据 |
|---|---|---|
| p.88 | `It is a line north of length proportional to 250 km/hr.` | 语序特殊（"a line north of length…"）。放大确认原书如此，照录。 |
| p.91 | 图 6-17 图题下标为小写 `R_e, R_n, R_v` | 与「east, north, vertical」首字母对应但小写，非笔误版式，照录。 |
| p.96 | 图 6-24(b) 内标注 `Δv⃗ = a⃗Δt` | 与图题 `Δv⃗ = v⃗₂ − v⃗₁` 表述不同但物理一致（平均加速度定义），原书如此，照录。 |
| p.99 | 节 6-8 标题 `The Description of Motion; Frames of Reference` | 分号分隔，与其它节标题风格不同，原书如此。 |

无带 `*` 的 short problem、无章末 Problems、无 FOR HOME, DESK, AND LAB 栏目（p.94 的 `*` 为原书脚注标记，沿用上批的原生 `#footnote` + `#set footnote(numbering: "*")` 做法）。

## ④ 表外写法（本批新用，未改 common/）

1. **两类矢量记号并存**（TERMINOLOGY 待定条目补充实例）：
   - 粗体矢量（位移 d、加速度 a、Δv、AB/BC/AC、R）：`$arrow(bold(...))$`；多字母矢量 Typst 不接受 `bold(AB)`，写成 `$arrow(bold("AB"))$`（粗体正体，与原书粗斜体略异，待整书统一）。
   - 斜体速度矢量（v 带半箭头）：`$arrow(v)_("w")$`，下标用引号保持正体（原书下标 w/c/b/a/g/h/v/n/i 均为正体）；变量性下标 `$arrow(v)_1$`、`$arrow(v)_("t")$`（p.94 的 v_t 下标 t 原书近正体，统一按正体处理）。
   - 速率（无箭头）：`$v_("g")$` 等。
2. **行间公式对齐**：多行公式用 `&` 对齐（p.88 的 255 km/hr 行、p.93 的 = v⃗_i + a⃗t 行、p.94 的 v⃗_t 两行），原书换行处对应。
3. **极限记号**：沿用 ch05 的 `lim_(Delta t -> 0)`（下标在侧不在下，与原书 lim 下方 Δt→0 版式略异，内容相同）。
4. **图中断句**：页界落在句中且图属上页/下页时，页界标记放在紧邻图块之后（p.93 `// p.93` 在图 6-19 后、p.96 `// p.96` 在图 6-23 后），句子跨图由段落空行自然衔接。
5. **90°**：`$90 degree$`（p.99）。

## ⑤ 单章编译结果

- `build/agents/cont-ch06/main.typ` 按指定模板（counter update(5)）。
- 首编报 `unknown variable: todofig`（章文件只 import 了 fig）→ 在章文件 import 行补 `todofig`；再报 `unknown variable: AB` → 多字母矢量改 `$arrow(bold("AB"))$。
- **最终：无错误、无警告**（compile.log 0 字节）。成书 25 页；正文 PDF 页 17–25 为本批新增内容。
- 导出 `c-5..25.png`（--ppi 80），逐页用 ViewImage 看过 c-17…c-25（本批内容），与原书 p.88–99 逐段核对文字、公式、数字、图题一致；另用 PyMuPDF 文本层复核关键短语（`airplane is supported by the air`、`255 km/hr`、`0.86 mi/hr`、`0.98 m/sec`、`9.8 m/sec²`×6、`1/30`（分式堆叠）、`ground speed`、`fivefold magnification`、`Frames of Reference`、末行 `In fact,` 等）全部命中。**不核对版面。**

## ⑥ 障碍

1. Git Bash 偶发 `fatal error - add_item errno 1` 崩溃与一次 clip SIGTERM，重试即恢复。
2. `#include` 不继承通配导入（todofig）与多字母数学标识符（AB）两处编译错误，均在本文件内修复，未改 common/。
3. 本批无其它阻塞；p.100–104（含章末 Problems）留待下一批次。

## ⑦ 本段之外未录入的页

- **本章剩余：p.100–p.104**（章末 Problems，含 short problems 与答案区对应的题号），下一批次续录；本批止于 p.99 末行 `In fact,`（原书句未完，句子在 p.100 继续）。

---

# ch06 续录报告（收尾）— Motion in Space（p.100–104）

录入员：第 6 章续录员（收尾）｜范围：印刷页 p.100–p.104（共 5 页，接续 p.88–99 批次），本章至此录完。

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.100–p.104 全 5 页，未跳页、未越过 p.104。** p.100 从上批断句 `In fact,` 处行内接上（`In fact,/* p.100 */ dancing to music implies…`）。

逐页确实用 `ViewImage` 看过图（200 dpi 整页 + 350–700 dpi 局部放大），页码取自源码 `// p.N` / `/* p.N */` 标记：

| 印刷页 | 页界标记 | 看过的图 | 放大核对部位 |
|---|---|---|---|
| p.100 | `/* p.100 */`（行内，段中） | `pages/p0100.png` | `p100_L1`/`p100_L2`（左栏全文）、`p100_R1`（图 6-32 图内标注 R₁/R₂/R₃ 与图题）、`p100_R2`（右栏全文） |
| p.101 | `/* p.101 */`（行内，段中） | `pages/p0101.png` | `p101_L1`/`p101_L2`/`p101_L3`（左栏两段 + §6-9 标题 + 正文）、`p101_head`（节标题逐字）、`p101_cap`/`p101_cap2`（图 6-34 图题逐行、4080 rpm、出处 F. N. M. Brown） |
| p.102 | `/* p.102 */`（行内，段中） | `pages/p0102.png` | `p102_L1`–`p102_L4`（左栏四段）、`p102_speed`/`p102_speed2`（三个 10 的幂：10⁸/10⁴/10⁵）、`p102_R1`/`p102_R2`/`p102_R3`（§6-10 全文与结尾） |
| p.103 | `// p.103` | `pages/p0103.png` | `p103_L1`/`p103_L2`/`p103_L3`（FOR HOME 标题、第 1–9 题）、`p103_R1`/`p103_R2`/`p103_R3`（第 9(b)–24 题）、`p103_q15`（第 15 题末行标点） |
| p.104 | `// p.104`（sidebar 内，第 19 题 (a) 之前） | `pages/p0104.png` | `p104_top`（两栏首行对照）、`p104_L1`（第 20–23 题）、`p104_L2`（第 24 题）、`p104_q20d`（average **vector** acceleration）、`p104_R1`（第 25 题）、`p104_FR`/`p104_FR2`（FURTHER READING 全文与末行） |

页眉页脚（`100 Chapter 6 · MOTION IN SPACE`、`6-9 · KINEMATICS AND DYNAMICS 101`、`FOR HOME, DESK, AND LAB 103`）按 TERMINOLOGY「页眉混入正文删除」不录入。

**改动/新建文件（仅限允许范围）**：
- `books/pssc-physics-2e/chapters/ch06.typ`：删去 `// p.100 起由下一批次续录…` 注释；从 `In fact,` 处续写 p.100–104；顶部注释改为「已录入 p.82–104」；import 行补 `sidebar, short-problem`（`#include` 独立作用域所需）。
- `books/pssc-physics-2e/notes/ch06-notes.md`（追加本节）
- `build/agents/cont2-ch06/` 下临时文件：`pages/`、`clip.py`、`main.typ`、`out.pdf`、`c-1..29.png`、若干 350–700 dpi 局部 PNG

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git。

## ② #unclear 与 todofig 清单

**`#unclear`：0 处。** 5 页正文、数字、单位、图题在整页 + 局部放大下均可辨认，未凭 OCR 或常识补写。

**`todofig`：3 处**（本批全部插图，按任务要求只占位、不重绘）：

| 图号 | 页码 | 类型 | 位置与依据 |
|---|---|---|---|
| 6-32 | p.100 右栏上 | 线条图（飞机 + 三条位置矢量） | 紧随「…represented by vectors (Fig. 6-32).」段；标注 present position / future position / past position / P / R⃗₁（past）/ R⃗₂（present，竖直）/ R⃗₃（future）；依据 `p100_R1.png` |
| 6-33 | p.100 底部通栏 | 照片（长曝光光迹） | 紧随「…curve illustrated in Fig. 6-33…」段；轮缘光点画出摆线、轮心光点为直线；依据 `pages/p0100.png`、`p100_L2.png` |
| 6-34 | p.101 右栏 | 照片（两幅半色调叠置） | 紧随 §6-9 正文段（该段在 p.102 引 `(Fig. 6-34)`）；上＝旋转球带走气流，下＝4080 rpm 螺旋桨涡流；出处 `(Courtesy: F. N. M. Brown.)` 照录；依据 `p101_cap.png`、`p101_cap2.png` |

每处上方均有 `// FIG 6-N: 类型、印刷页、图题全文 + 图内标注` 注释，并注明「待插图批次重绘/裁剪」；图题已去掉 `6-N` 编号前缀（`#todofig` 自动加 `Fig. 6-N`）。

## ③ 疑似原书错误／存疑处（一律照录）

| 页码 | 原文 | 疑点与处理 |
|---|---|---|
| p.103 | 第 15 题：`axes are respectively 4.00 m. 2.50 m, and 8.50 m?` | `4.00 m` 后是**句点**而非逗号（`p103_q15.png` 700 dpi 确认两处标点不同）。疑为原书误排，照录，未改。 |
| p.104 | 右栏首行 `(c) Does the direction of this velocity vector (relative to the earth) change?` | **归属存疑**：版面顺序上它紧接上一栏末尾第 24 题 (b)（本页两栏等高、显系章末平衡栏，断栏正好落在此行），故按版面顺序并入第 24 题作 (c)；但语义上「this velocity vector」也可能指第 19 题（圆周运动物体 2.0 m/sec 的速度）——第 19 题的 (a)(b) 恰在本页左栏顶端。两种读法都读得通，**原书未见题号可判**，未凭推测拆分，按印刷顺序录入并在本表登记。 |
| p.103 | 第 1 题 `(Section 2.)` 左括号后有一个空档 | 系两端对齐的字距，非字符，按 `(Section 2.)` 录入。 |
| p.104 | 第 20 题 (d) `average vector acceleration` | 初读易误作 `velocity`；`p104_q20d.png` 600 dpi 确认是 `vector`，无错。 |

`(Section N.)` 的 N 是**章内节序**（2→6-2、3→6-3、4→6-4、5→6-5、6→6-6、7→6-7、8→6-8），已据此写 `#short-problem("6-N")`；正文他处引节用 `Section 6-1` 写法（p.90 已有），两种写法并存，均照原书。

## ④ 表外写法（本批新用，未改 common/）

1. **章末习题并入 sidebar**：原书 p.103 只有 `FOR HOME, DESK, AND LAB` 栏目标题，25 道题全在该栏目下，**无独立 `Problems` 标题**，故按 ch02 做法整体放进 `#sidebar[…]`，用 `+` 自动编号（1–25 连续），未用 `#exercise`。
2. **带 `*` 的题**：`#short-problem("6-N")[…]` 内嵌在对应编号项里（1、5、7、13、14、16、17、18、21、22 共 10 题；书末 ANSWERS 应覆盖这些题，本批未核答案区）。渲染为编号后跟 `*`，与 ch02 一致。
3. **`FURTHER READING`**：用 `=== FURTHER READING`（与 ch01–ch04 同），三条书目各一段；原书作者名为**小型大写**，按 ch02 既有做法录为全大写（`GALILEO GALILEI`、`HOLTON, G., and ROLLER, D. H. D.`、`ROGERS, ERIC M.`），书名用 `_…_`，末条书名前的长划线用 `—`（`_Vectors—A Programmed Text for Introductory Physics._`）。
4. **指数与单位**：`$3 times 10^8 "m/sec"$`、`$2 times 10^4 "m/sec"$`、`$10^5 "m/sec"$`（单位放数学内，与 ch06 前文 `$9.8 "m/sec"^2$` 的口径一致）；角度 `$90 degree$`、`$30 degree$`。
5. **引用图号**：`Fig. 6-32/6-33/6-34/6-18/6-21` 照原书用连字符；正文 `Fig. 6-33` 与 `Fig. 6–33` 两种字形同页并存（原书排字为短横），统一写 `6-33`。

## ⑤ 单章编译结果

- `build/agents/cont2-ch06/main.typ`：
  ```
  #import "/common/series.typ": *
  #show: series
  #counter(heading).update(5)
  #include "/books/pssc-physics-2e/chapters/ch06.typ"
  ```
- 命令：`typst compile build/agents/cont2-ch06/main.typ build/agents/cont2-ch06/out.pdf --root . --font-path fonts --ignore-system-fonts`
- **退出码 0，stdout/stderr 全空——无错误、无警告。** 成书 29 页；本批新增内容落在 PDF 第 25–29 页（`c-25`…`c-29.png`）。
- 逐段核对：对 `c-25`…`c-29.png` 与原书 p.100–104 对照（文字、数字、单位、图题、题号），并用 PyMuPDF 文本层复核关键串：`In fact, dancing to music`、`happens within them`、`hangs out of the window`、`Copernicus pointed out`、`treats of the description of motion`、`bookkeeping`、`trial-and-error`、`very close to 3 × 108 m/sec`、`2 × 104`、`105 m/sec`、`4080 rpm`、`F. N. M. Brown`、`(5)(6 km/hr, west)`、`4.00 m. 2.50 m`、`average vector acceleration`、`320 km/hr`、`4.0 m/sec`、`FURTHER READING` 等，全部命中。**不核对版面。**
- 题号 1–25 连续、无跳号（sidebar 的 `+` 列表跨 3 页自动续号）。

## ⑥ 障碍

1. Git Bash 偶发 `fatal error - add_item … errno 1` 崩溃、个别 clip 调用被 SIGTERM；重试即恢复，未影响文件。
2. 无组件缺口：`#sidebar`、`#short-problem` 已在 `series.typ` 实现，仅在章文件 import 行补提（`#include` 不继承 `main.typ` 的 `*`）。
3. p.104 右栏首行 `(c)` 的归题只能按版面顺序判定（见 ③），如需按语义改挂第 19 题，请负责人裁定后一次性调整。

## ⑦ 本段之外未录入的页

- **本章（Ch. 6 Motion in Space）p.82–104 已全部录完**，无遗漏页。
- 第 7 章（p.105 起）及其它章不在本批范围；书末 ANSWERS TO SHORT PROBLEMS 与本章 10 道带 `*` 题的答案核对未做（不在本批任务内）。

## 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.82–104，扫描路径 `build/agents/ch06-proof/scan/p0082.png`–`p0104.png`，另查看 p.679–680 与多处 500–900 dpi 局部证据；与当前 `chapters/ch06.typ`、`figures/ch06-figures.typ`、`back-matter/answers.typ` 对照。
- 章文件正文、公式/数字/单位、图题文字/出处/正文引用、题 1–25、题 24(b)(c) 归属及跨页衔接未发现确定录入错误；p.84 Fig. 6-3 标注继续保留 `#unclear[1 ?]`，待负责人裁定。
- 发现多处向量重绘改变物理内容：Fig. 6-8/9、6-13、6-14、6-16、6-19、6-20、6-21、6-22、6-23、6-24、6-25/26、6-27、6-28、6-29、6-31，涉及方向、比例、切向关系、刻度、单位、头端构造及向量数量；待登记后按扫描修订。
- 书末答案发现确定问题：第 6 章题 17 当前 `along a curve` 应为扫描的 `along any path`；p.680 的 `23`、`27`、`28` 三条属于第 9 章续答，当前错误挂在第 6 章，应归回第 9 章。不得为第 6 章补造题号或答案。
- 本轮只核对内容，版面后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.82–104；成书 PDF 页 121–152（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：36 个图位（CeTZ 函数 33 个，其中相对复核前改动 32 个）；图类订正见第十五节。带 * 题 10 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：p.93 句号与括号位置、p.99 方括号；p.103 题 15 `4.00 m.`→`4.00 m,`（原书印刷错误，已标注原书写法）；Fig. 6-22 标签重叠已调整。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
