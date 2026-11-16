# ch23 录入笔记（前半：p.402–414）

录入员：第 23 章前半批次。范围 p.402–414（章 23 Work and Kinetic Energy 全章 p.402–421 的前 13 页；p.415–421 留给后续批次）。Part III。

## ① 完成页范围 / 逐页看图清单 / 改动文件

- 完成印刷页：**p.402–414（共 13 页）**。p.401 为 ch22 末页，未录入任何前一章残留；p.402 为本章章首页（左半 "chapter 23 / Work and kinetic energy" 为装饰大字，未录入；右半为正文）。
- 逐页看图（整页 200 dpi，ViewImage 逐张）：**p0402、p0403、p0404、p0405、p0406、p0407、p0408、p0409、p0410、p0411、p0412、p0413、p0414 —— 13 页全部看过**。
- 局部放大（clip，放 `build/agents/new-ch23a/clips/`，经 `uv run python`；共 8 轮批量生成 25 张，均针对公式/图注逐字确认，**未用于补写正文**）：
  - p.406：图 23-4 图注、右栏全部公式（F=ma、v²=2ax、E_K=mv²/2 等）
  - p.407：左栏全部公式（v²=v₁²+2a′Δx、mv²/2=…、ma′Δx=F′Δx）、右栏 `F_x` 下标（600 dpi 确认为小写 x，非 A）、图 23-5 图注
  - p.408：图 23-6 图注（1/30）、右栏（确认 "force F" 无下标）、图 23-7 图注
  - p.409：图 23-8 图注（确认 "shown **at** equal time intervals"）、图 23-9 图注
  - p.410：图 23-10 图注（末尾 Δx₂ − Δx₁ = Δs）、右栏公式（确认 ΔE_K(**tot**)）
  - p.411：四行 E_K 展开式（含交叉项 (m₁V₁+m₂V₂)v_c）
  - p.412–414：每页左右栏放大；p.412 括号句与 ΔE_K(**total**)、p.413 `v'₂ = ³⁄₂ v₁`（非 ½）、p.414 加框栏目全部公式
- 改动/新建文件（仅在允许范围内）：
  - `books/pssc-physics-2e/chapters/ch23.typ`（新建，本批次全部正文）
  - `books/pssc-physics-2e/notes/ch23-notes.md`（新建，本文）
  - `build/agents/new-ch23a/`：`main.typ`、`out.pdf`、`check-5..15.png`、`pages/p0402..p0415.png`、`clips/*.png`、`clip.py`…`clip8.py`（临时）
- 未执行 git 操作；未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`。

## ② unclear / todofig 清单

- `#unclear`：**0 处**。所有字均看图确认；看不清处一律放大后再录，未凭常识/OCR 补写。
- `#todofig`（**14 个**，全部按 `#todofig("23-N")[图题]` + 紧邻 `// FIG 23-N: 类型、印刷页、图题全文` 注释；未重绘、未裁剪）：

| 图号 | 印刷页 | 类型 |
|---|---|---|
| 23-1 | p.404 | 线条插画（山地与两辆缆车，标 "2 F"） |
| 23-2 | p.405 | 线条插画（缆车，标 d、2 d、F） |
| 23-3 | p.405 | 线条图（绳端石块绕柱，标 F） |
| 23-4 | p.406 | 线条图（水平面质量受力，E_K=mv²/2=Fx） |
| 23-5 | p.407 | 线条图（力—位移曲线下小矩形，F_A/F_B/F_C） |
| 23-6 | p.408 | 照片（台球碰撞多重闪光） |
| 23-7 | p.408 | 线条图（力—分离矩形图） |
| 23-8 | p.409 | 线条图（两质量相互作用位置—时间图，Time −2…12） |
| 23-9 | p.409 | 线条图（起止位置上下两线） |
| 23-10 | p.410 | 线条图（短时间间隔起止位置） |
| 23-11 | p.411 | 线条图（力—分离矩形，阴影 Δs） |
| 23-12a | p.412 | 线条图（力—分离曲线，Range of interaction） |
| 23-12b | p.412 | 线条图（力—分离曲线，阴影 F·Δs） |
| 23-13 | p.413 | 线条图（力—分离曲线下阴影面积） |

- 章节结构：8 节（23-1 Energy Transfer；23-2 Work: A Measure of Energy Transfer；23-3 More About the Definition of Work；23-4 Kinetic Energy；23-5 The Transfer of Kinetic Energy From One Mass to Another；23-6 Another Look at the Simple Collision；23-7 Conservation of Kinetic Energy in Elastic Interactions；23-8 Kinetic Energy and Momentum），节号由 `series.typ` 自动生成，未手写。
- 章标题：按扫描章首页装饰字 "Work and kinetic energy" + 目录 Title Case，写 `= Work and Kinetic Energy`（CHAPTERS.md 书签仅作定位）。
- 页界：13 个标记全覆盖 p.402–414。段间用 `// p.N`；段落中间跨页用行内 `/* p.N */` 不断行：`/* p.403 */`（"hold energy in/* p.403 */ stored form"）、`/* p.407 */`（"a certain mv²/2,/* p.407 */ a certain kinetic energy"）。p.408→409、p.409→410、p.410→411 因原书插图插在未完句与续句之间（与 ch21 同理，图按内容顺序置于本页正文之后），用 `// p.N` 段间、续句另起段，内容逐字保留。
- 本段**未出现表格**（任务提到的"实验数据表"不在这 13 页内），故未用 `#table`；无带 `*` 的 short problem（章末 Problems 在 p.415 之后），故未用 `#short-problem`；栏目按 `#sidebar` 处理的是 p.414 加框栏目 "ON THE DERIVATION OF THE FORMULAS FOR v'₁ AND v'₂"（原书 p.414 下半页双栏，按左栏→右栏顺序合并为单栏）。
- 脚注：p.412 一条 `*` 脚注，按 ch21 处理在文件顶部 `#set footnote(numbering: "*")`，正文以 `#footnote[...]` 录入（含 "always \"against the motion.\""）。
- 图题处理：按 ch21 样板 / `series.typ`，`#todofig` 的 Caption 去掉原书 "23-N " 编号前缀（组件自动输出 `Fig. 23-N`），编号与图题全文登记在紧邻的 `// FIG` 注释里。

## ③ 疑似原书错误 / 体例不一（均照录，未改）

1. p.410 用 `ΔE_K(tot)`，p.412 用 `ΔE_K(total)`：同一"总动能变化"的下标文字两处不同，均放大确认，照录，疑原书体例不一（非内容错误）。
2. p.412 括号句 `($v_1 = v_2 = v_c$ at that instant so $V_1 = V_2 = 0$)`：措辞/标点略拗，按 600 dpi 放大图照录（$v_c$ 与 at 之间无逗号）。
3. 扫描左缘裁切导致节号/图号印作 "3-2"(p.403)、"3-3"(p.405)、"3-5"(p.407)、"3-13"(p.413) 等（页眉为 23-2/23-3/23-5/23-13）；节号由组件生成不受影响，图号按序列还原为 23-N 并在 `// FIG` 注释注明。**属扫描裁切，非原书错误**。
4. p.414 框内 "no energy transfers from one body to the other"、"use the + or − sign" 等照录。
- **未发现确凿的原书内容/数字错误**。

## ④ 识别订正（看图确认，避免凭常识补写）

- p.413 `v'₂ = ³⁄₂ v₁`（初看整页误以为 ½；600 dpi 放大确认为 3/2，与 m₁ = 3m₂ 弹性碰撞一致）。
- p.408 "m₂ is pushed forward with force **F**"（无下标 1）。
- p.407 "The work **F_x** Δx, when the force **F_x** retards the motion"（下标为小写 x，非 F_A）。
- p.409 图 23-8 图注 "shown **at** equal time intervals"（非 of）。
- p.414 框内 "putting this value of **v'₁** into v'₂ = v'₁ + v₁"（非 v'₂）。
- 断字还原（pre-cisely→precisely、cook-ing→cooking、there-fore→therefore 等）；OCR 文字层仅用于定位，未复制。

## ⑤ 新发现的表外写法（供 TERMINOLOGY 登记参考，未改源码）

- 矢量：本章力/动量/速度矢量扫描为斜体字母加半箭头（`F`、`p`、`v`）。TERMINOLOGY 待定项指向 ch06，故沿用 ch06 的 Typst 原生 `$arrow(bold(F))$` / `$arrow(bold(p))$` / `$arrow(bold(v))` 写法，全章一致；供整书统一时参考。
- 斜体强调：按 TERMINOLOGY 待定项建议用 `_…_` 表原书斜体；本段标了 p.406 整句定义斜体、`_internal_`、`_kinetic energy_`、`_change_`、`_definition_`、`_intermediate stages_`、`_elastic collision_` 及 p.404 单位定义斜体句。未自行批量替换。
- 分数：Typst 数学模式 `/` 渲染为竖式分数，与 `frac` 一致；本段行内分数用 `/`（`$m v^2 / 2$`、`$1 / 30$`、`$1/2$`、`$3/2$`），独立大分式用 `frac(...)`。负指数 `$10^(-N)$` 本段无实例。
- `force × distance moved.` 定义行（p.403）用 `$ "force" times "distance moved." $`。
- 方括号 `[...]`（p.406 `[from Section 5-8, Equation (3)]`、p.412 `[Fig. 23-12 (a)]`）按 ch21 转义为 `\[...\]`，避免被解析为 content block。

## ⑥ 单章编译结果

- `build/agents/new-ch23a/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(22)` / `#include "/books/pssc-physics-2e/chapters/ch23.typ"`。
- `typst compile build/agents/new-ch23a/main.typ build/agents/new-ch23a/out.pdf --root . --font-path fonts --ignore-system-fonts`：**exit 0，无任何输出 → 无错误、无警告**。
- 产物 PDF 15 页（模板 front matter 4 页 + 正文 11 页）。导出 `check-5.png`…`check-15.png`（`--ppi 100 --pages 5-15`）**逐页核对**：章号 23、节号 23-1…23-8、全部行间/行内公式（含四行 E_K 展开式、v'₁/v'₂ 分式、因式分解）、`[ ]` 字面方括号、`*` 脚注、14 个 todofig 占位与图题、`#sidebar` 框均渲染正确，无解析错误、无多余空格、无孤立标题。

## ⑦ 障碍

- Git Bash 在 `clip2.py` 触发已知 `add_item` 崩溃（`fatal error - add_item ... errno 1`），按预案改用 **PowerShell** 跑同一 `uv run` / `typst compile` 命令，文件不受影响。
- `clip6.py` 首次 exit 1 且无输出，重跑成功（疑似瞬时）。
- 裁剪轮次已尽量控制（8 轮，每轮批量生成所需 clip，非逐张裁剪），正文优先写入文件；未使用 OCR 文字层补写。
- 章首页左半为装饰大字、右半为正文；双栏按"先左栏自上而下、再右栏自上而下"录入。

## ⑧ 本段之外未录入 / 停点

- 未录入：**p.415–421**（本章余下 7 页），含 p.415 的 "DISCOVERY OF THE NEUTRON" 加框栏目、图 23-14、章末 Problems 等。
- **停点**：本批次止于 **p.414 右栏末句 "but observation shows"（未完句）**。已渲染 p.415 首部确认：p.415 左栏首句为 "that the kinetic energy of the balls is almost the same after they interact as it was before."，与 p.414 末句合成 "but observation shows that the kinetic energy of the balls is almost the same after they interact as it was before."
- **下一批从 p.415 接续**：在 `ch23.typ` 末尾 `#sidebar` 之后，以行内 `/* p.415 */` 接 "that the kinetic energy of the balls is almost the same after they interact as it was before."，随后录入 p.415–421 余下全部内容（含 "DISCOVERY OF THE NEUTRON" 栏目、图 23-14、章末 Problems 与 short problems）。
