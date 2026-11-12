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
