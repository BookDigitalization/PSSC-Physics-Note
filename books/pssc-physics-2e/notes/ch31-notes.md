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

## 8. 停点（下一批接续）

- 本批止于 p.583 左栏末句：`Charges will be supplied to the plates by the current in the wire, and during the pro-`（"pro-" 为跨页断词的前半，源文件照录；p.584 以 "cess of charging…" 之类续完该词——下一批录入时把 p.583 末尾的 `pro-` 与 p.584 首词按原书合并还原，并在 `/* p.584 */` 标注页界）。
- 待录入：p.584–593（§31-7 后半、§31-8 起、章末 Problems）。
