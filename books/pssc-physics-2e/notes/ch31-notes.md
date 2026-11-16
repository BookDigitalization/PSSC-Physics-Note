# ch31 录入笔记（第 31 章前半，p.572–583）

录入员批次：new-ch31a（2026-11-16）

## 1. 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/chapters/ch31.typ`：章 31 *Electromagnetic Induction and Electromagnetic Waves*（Part IV）前 12 页，p.572–583 全部录入。p.584–593 未写。
- 临时文件：`build/agents/new-ch31a/`（main.typ、渲染页、放大 clip、编译产物）。
- 逐页看图清单（ViewImage 整页 + 关键区域 450 dpi 放大）：
  - p.572 ✔（章首页；右栏 §31-1 开头；放大核对 P/Q 斜体、"move" 斜体、"Figure 29-2 shows these charges registering on an electrometer."）
  - p.573 ✔（图 31-1、31-2、31-3）
  - p.574 ✔（图 31-4、31-5；§31-3 起始）
  - p.575 ✔（脚注 * Historically…；图 31-6、31-7；通量定义；450 dpi 放大公式 φ_B = B_⊥A，确认 B_⊥ 为粗体、B 无箭头）
  - p.576 ✔（图 31-8a、31-8b、31-9；MAGNETIC FLUX 方框）
  - p.577 ✔（图 31-10；情形复查段落）
  - p.578 ✔（图 31-11a、31-11b、31-11c）
  - p.579 ✔（§31-4、§31-5；放大核对 F_magnetic = IlB 斜体、正文 v⃗ 带箭头斜体、B⃗ 带箭头粗体、ε I Δt = −I l B v Δt 与 or ε Δt = −l B v Δt、"is I Δt"）
  - p.580 ✔（§31-6；图 31-12、31-13；公式 2πrE = −Δφ_B/Δt）
  - p.581 ✔（图 31-14；放大核对右栏首行 "the lines of E" 为普通斜体无箭头）
  - p.582 ✔（图 31-15 长图题逐字放大核对，E⃗ 带箭头；§31-7 起始）
  - p.583 ✔（图 31-16a、31-16b、31-17；放大核对左栏：B⃗ 带箭头粗体、E⃗ 带箭头斜体、"any lines of B" 普通斜体）
- 页界标记：p.572→573（"completed|outside"）、573→574（"hold|the magnet"）、574→575（"induced|in the loop"）、575→576（"outside the|field"）、577→578（"de|creases"，断词已还原为完整词 de/* p.578 */creases）、579→580（"of the|induced EMF"）、581→582（"way we|predict"）、582→583（公式后 "|the circulation law"），均为行内 `/* p.N */`。

## 2. #unclear 清单

无。全部文字均已在 200 dpi 整页或 450 dpi 放大图中确认。

## 3. #todofig 清单（21 处，全部待插图批次）

| 图号 | 类型（初判） | 印刷页 |
|---|---|---|
| 31-1、31-2、31-3 | 照片（装置模型，灰度半色调） | p.573 |
| 31-4、31-5 | 照片（装置模型） | p.574 |
| 31-6、31-7 | 照片（电磁铁装置） | p.575 |
| 31-8a、31-8b、31-9 | 立体线条图（灰度渲染） | p.576 |
| 31-10 | 照片（双手压弹簧圈） | p.577 |
| 31-11a、31-11b、31-11c | 照片（旋转框装置） | p.578 |
| 31-12、31-13 | 立体喷修示意图 | p.580 |
| 31-14 | 线条图（betatron） | p.581 |
| 31-15 | 线条图（四幅矢量分布 (a)–(d)） | p.582 |
| 31-16a、31-16b、31-17 | 立体喷修示意图 | p.583 |

每处均带 `// FIG 31-N: 类型、印刷页、图题全文` 注释；图中标注（v、P、Q、I、A、I = 0、R Q S P、area A、Δφ_B、E = Δφ_B/2πr、1/r、(a)–(d)、B 等）已记入注释。

## 4. 疑似原书错误

- 未发现。p.572 "Figure 29-2 shows these charges registering on an electrometer." 是对前章图的前向引用，属原书如此（ch29 图 29-2 确为静电计照片），照录。
- p.582 "[Fig. 30-7 (a)]" 用方括号（本章其余引用多用圆括号），照录。

## 5. 新发现的记号写法（供 TERMINOLOGY 待定表参考，未改表）

- 磁场矢量：正文带箭头粗体（$arrow(bold(B))$，p.579/582/583），§31-3 通量语境为粗体无箭头（$bold(B)$、$bold(B)_(perp)$，p.575–576），"field strength, B"、"any lines of B" 为普通斜体（p.575/583）。本章按扫描逐处区分录入。
- 电场矢量：$arrow(E)$（斜体带箭头，p.582–583）；量值/普通指称 $E$ 普通斜体。
- 速度矢量：$arrow(v)$（斜体带箭头，p.579）。
- EMF 符号沿用 ch29 的 $cal(E)$；扫描原字形为 ε。
- 断词跨页还原：`de/* p.578 */creases`（注释置于词中间，渲染正确）。

## 6. 单章编译结果

- `typst compile build/agents/new-ch31a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**。
- 导出 PNG（c-5…c-13，模板前置 4 页后共 9 页正文）逐页目测核对：节号自动 31-1…31-7 正常、公式排列正常（连续两个行间公式上下排布、"or" 行内、φ_B 下标、B_⊥、1\/r）、脚注 * 正常、MAGNETIC FLUX 用 #sidebar + smallcaps（ch05/ch24 先例）。
- 修复 1 处：断词 "de-creases" → "decreases"（连字符为原书换行连字符，已还原）。

## 7. 障碍

- Git Bash 再次出现 `add_item` 崩溃，`uv run` / 文件操作改用 PowerShell 完成（按简报预案）。
- 放大脚本 `zoom.py` 首版页索引差一（pymupdf 0 起计），已修正为 `pdf[seg-1]`；仅影响临时脚本，不影响源码。

## 8. 停点（下一批接续，已由续录批次完成）

- 本批止于 p.583 左栏末句：`Charges will be supplied to the plates by the current in the wire, and during the pro-`（"pro-" 为跨页断词的前半，源文件照录；p.584 以 "cess of charging…" 之类续完该词——下一批录入时把 p.583 末尾的 `pro-` 与 p.584 首词按原书合并还原，并在 `/* p.584 */` 标注页界）。
- 待录入：p.584–593（§31-7 后半、§31-8 起、章末 Problems）。

---

# 续录批次（p.584–593）

录入员批次：cont-ch31（2026-11-16）。承接 new-ch31a 的 p.572–583，补齐整章。

## 1. 完成范围

- 在 `books/pssc-physics-2e/chapters/ch31.typ` 末尾续录 p.584–593：§31-7 后半（Maxwell 对安培环路定律的修正、"等效电流"推导）、§31-8 *The Mechanism of Electromagnetic Radiation*、§31-9 *Evidence for Electromagnetic Radiation; The Electromagnetic Spectrum*、章末 **FOR HOME, DESK, AND LAB** 习题 1–31（跨 p.590–593）、**FURTHER READING**。至此 ch31 全章 p.572–593 录入完毕。
- 章末无独立 Problems 标题，FOR HOME 栏目即本章习题栏，故全部并入单个 `#sidebar`；带 `*` 的题用 `#short-problem("节号")`。
- 未重写已有 p.572–583 正文（仅按衔接需要调整 p.583 末尾跨页断词及图注释位置）。

## 2. 断点衔接（行内标记，不断行）

| 页界 | 原文衔接 | 源码写法 |
|---|---|---|
| p.583→584 | 跨页断词 `pro-` / `cess` | `pro/* p.584 */cess`（合并为完整词，p.583 末尾过时 `pro-` 断行已删除） |
| p.584→585 | 跨页断词 `elec-` / `tric` | `elec/* p.585 */tric` |
| p.588→589 | 跨页断词 `sig-` / `nals` | `sig/* p.589 */nals` |
| p.589→590 | 正文自然衔接 "…the right kind of" → "atom, we may be able…" | 段间 `// p.590` |
| p.592→593 | 第 24 题续文 "…passes through" → "the doughnut perpendicular…" | `through/* p.593 */` |

## 3. 逐页看图清单（ViewImage 整页 + 关键区域放大）

- p.583 ✔（仅核对末尾跨页断词 `pro-`／p.584 `cess`；调整图 31-16a/b、31-17 注释位置）。
- p.584 ✔（§31-7 Maxwell 修正、充电等效电流；放大核对磁通/电通公式与 K、k 写法；z584-flux）。
- p.585 ✔（等效电流推导 $2 pi r B = 2 pi K I$ 等链式公式；带框 sidebar；图 31-18；z585-*）。
- p.586 ✔（图 31-19、matter 段落；z586-*）。
- p.587 ✔（Maxwell 环路定律推广、图 31-20；z587-*）。
- p.588 ✔（§31-8 开头、Fig. 31-20 图题、辐射机制公式链、radio 段落；z588-*）。
- p.589 ✔（§31-9、Fig. 31-21 长图题、频谱、masers/lasers、断词 sig-nals；z589-*）。
- p.590 ✔（X 射线/γ 射线总结、FOR HOME 栏目开头、习题 1–8；放大确认题 5 标点为 `induced, (b)`（逗号）及其 `5.*` 星号：v590-p5、z590-prob-l）。
- p.591 ✔（习题 9–18、图 31-22/31-23；放大确认第 16 题 `40 newtons/amp-m`：v591-*）。
- p.592 ✔（习题 19–22、图 31-24/31-25、第 24 题开头；z592-prob）。
- p.593 ✔（第 24 题续文与 `$1/240$ second`、习题 25–31、图 31-26、FURTHER READING；v593-p24、z593-prob）。

## 4. #unclear / #todofig 清单

- `#unclear`：无。所有录入文字均经扫描放大确认。
- 新增 `#todofig` 共 9 处（编号续接已有 31-1…31-17）：
  - 31-18（p.585，安培定律佯谬四幅 (a)–(d)）
  - 31-19（p.586）
  - 31-20（p.588，运动电荷的库仑场/磁场 (a)(b)）
  - 31-21（p.589，电磁波谱长图题）
  - 31-22（p.591，For Problem 15）
  - 31-23（p.591，For Problem 16）
  - 31-24（p.592，For Problem 19）
  - 31-25（p.592，For Problem 21）
  - 31-26（p.593，For Problem 22）
- 每处均带 `// FIG 31-N: 类型、印刷页、图题全文` 注释。全书本章 `todofig` 合计 30 处（含 31-1…31-17 及其 a/b/c 子图）。

## 5. 疑似原书错误（均照录，未改写）

- p.585/p.586 等效电流公式中比例常数 `K` 与 `k` 大小写混用，扫描如此。
- p.589 `irasers` 写法少见，扫描确认如此。
- p.591 第 16 题 `40 newtons/amp-m` 数值偏大，扫描确认如此。
- 第 5 题标点曾疑为 `induced.`，放大 p.590 后确认为逗号 `induced, (b)`，照录（非错误）。
- 未发现需改写的原书错误。

## 6. 单章编译结果

- 命令（PowerShell，设 `$env:HTTPS_PROXY="http://127.0.0.1:7897"`）：
  `typst compile build/agents/new-ch31a/main.typ build/agents/cont-ch31/out.pdf --root . --font-path fonts --ignore-system-fonts`
- 最终结果：`COMPILE_EXIT=0`，**无错误、无警告**；`out.pdf` 共 22 页。
- 导出 PNG 逐段核对：c-5…c-22、f-20/f-21、g-17…g-22、v-final-p5-18 等；节号 31-1…31-9 正常、公式排列正常、跨页断词渲染正确、习题编号 1–31 连续、图占位版式正常。
- 本批源码修正记录：
  - 多字母线段标签 `$AB$`/`$BC$`/`$JKL$` 改为斜体文本 `_AB_`/`_BC_`/`_JKL_`（避免 Typst 报 unknown variable）。
  - `#todofig("31-24")`、`#todofig("31-26")` 缩进并入所属列表项，修复图占位导致的题号重启。
  - Fig. 31-21 图占位/图题前移到 "they are all electromagnetic radiation (Fig. 31-21)." 引用段之后。
  - 逐字修正：第 15 题方向问句、第 16 题磁场值与 `when _AB_…`、第 18 题 `would the loop accelerate uniformly`、第 24 题 `$1/240$ second`。
  - 收尾复核：第 5 题（`5.*`）补 `#short-problem("31-3")`，恢复原书星号（此前漏录）；重新编译并导出 v-final-p5-18 确认星号与题号连续。

## 7. 障碍

- Git Bash 多次出现 `add_item` 崩溃（`add_item ("\??\…PortableGit", "/", …) failed`，Exit Code `-1073741819`）；按简报预案改用 PowerShell 执行编译与 uv 命令。
- 局部裁剪脚本首版页索引差一（PyMuPDF 0 起计），已修正；仅影响临时脚本。
- 文本层搜索题干时因换行未命中，改用宽松关键词定位页码；不影响源码。
