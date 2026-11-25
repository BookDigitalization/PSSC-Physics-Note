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

# ch23 录入笔记（续录批次：p.415–421）

录入员：第 23 章续录（收尾）批次。全章 p.402–421 至此完整。

## ① 完成页范围 / 逐页看图清单 / 改动文件

- 完成印刷页：**p.415–421（共 7 页）**，从 p.414 右栏末断句 "but observation shows" 行内 `/* p.415 */` 续接，补完整章。
- 逐页看图（整页 200 dpi，ViewImage 逐张）：**p0414（只核断点）、p0415、p0416、p0417、p0418、p0419、p0420、p0421 —— 8 页全部看过**。
- 局部放大（clip，放 `build/agents/cont-ch23/clips/`，经 `uv run python`；共 5 轮批量生成 30 张，均针对公式/图注/题号逐字确认，**未用于补写正文**）：
  - p.415：主文左右栏、DISCOVERY OF THE NEUTRON 框左右栏（全部公式 v'_p、v'_N、比值 ≈ 7.5、m ≈ 1.00 m_p）、图 23-14 图题
  - p.416：右栏公式 W_a/F_ax、W 合式、图 23-15 图题（补裁图题尾部确认 F_t、E_K）
  - p.417：左栏末行 "average mv²"（500 dpi 确认 **v 上无横杠**，斜体 m v²）、图 23-16 图题
  - p.418：左右栏整栏（23-11 Conclusion、FOR HOME 题 1–7 细节）
  - p.419：左右栏整栏（题 8–19、图 23-17/23-18 图题与坐标轴标注）
  - p.420：左右栏整栏（题 19 续–30、W_b 公式行 600 dpi 确认末尾 **4 个点**、题 30 Note 公式竖式分式、题 25 Note 与 (a) 项位置）
  - p.421：左右栏整栏（题 31–34、图 23-19/20/21 图题、FURTHER READING 四条书目）
- 改动/新建文件（仅在允许范围内）：
  - `books/pssc-physics-2e/chapters/ch23.typ`（末尾追加本批次全部内容；删除过时停点注释并改写为衔接说明）
  - `books/pssc-physics-2e/notes/ch23-notes.md`（追加本小节）
  - `build/agents/cont-ch23/`：`main.typ`、`out.pdf`、`clip.py`、`pages/p0414..p0421.png`、`clips/*.png`、`c-*.png`、`d-*.png`（临时）
- 未执行 git 操作；未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`。

## ② 结构与页界

- 新增节：23-9 Work and Kinetic Energy When More Than One Force Acts（p.416）；23-10 Loss of Kinetic Energy in a Frictional Interaction（p.417）；23-11 Conclusion（p.418）；=== FURTHER READING（p.421，不编号三级标题，按 ch01–ch04 先例）。节号由组件生成。
- 新增栏目：DISCOVERY OF THE NEUTRON（p.415 下半页框栏，按左栏→右栏合并为单栏 `#sidebar`，图 23-14 按内容顺序置于左右栏文字之间）；FOR HOME, DESK, AND LAB（p.418 右栏–p.421，**本章全部编号题 1–34 即该栏目内容**，按 ch21 先例并入 `#sidebar`，未用 `#exercise`）。
- 页界标记：`/* p.415 */`（断句续接处，行内）、`/* p.416 */`（"collide with particles which / are invisible to us"，因框栏隔断，置于续段行首）、`/* p.417 */`（"outside agency / to the moving body"）、`/* p.418 */`（"a temperature rise is / usually observed"）、`/* p.419 */`（FOR HOME 题 8 行首）、`/* p.420 */`（题 19 句中 "How does m₁ / compare with m₂"）、`/* p.421 */`（FOR HOME 题 31 行首）。
- 带 * 题（9 个）：4（23-3）、6、7、8（23-4）、14（23-5）、16、17、18（23-7）、19（23-8），均 `#short-problem("节号")` 包裹，括号内节号照录。
- 图 23-17、23-18、23-19、23-20、23-21 占位均置于所属列表项内部（缩进续行），避免打断 `+` 列表编号（首轮编译发现图在列表项之间会使编号重启，已修复并复验）。

## ③ unclear / todofig 清单

- `#unclear`：**0 处**。
- `#todofig`（**7 个**，均附 `// FIG 23-N: 类型、印刷页、图题全文` 注释）：

| 图号 | 印刷页 | 类型 |
|---|---|---|
| 23-14 | p.415 | 示意图（查德威克装置：Po、Be、α particles、invisible particles、H、protons or other nuclei） |
| 23-15 | p.416 | 线条图（桌面滑块，标 F_m、v、①、②、F_t） |
| 23-16 | p.417 | 点绘插画（橡皮泥球落地碰撞三阶段） |
| 23-17 | p.419 | 线条插画三幅 (a)(b)(c)（米尺与两木块；图号扫描印作 3-17，据序列还原） |
| 23-18 | p.419 | 坐标图（Force in Newtons 0–4 / Distance s in meters 0–3 过原点直线） |
| 23-19 | p.421 | 线条图（干冰盘两力 F₁、F₂ 夹角 90°；图号扫描印作 3-19，还原） |
| 23-20 | p.421 | 线条图（滑块受 60° 力 F；图号扫描印作 1-20，还原） |
| 23-21 | p.421 | 线条插画（马蹄形磁铁与钢球虚线轨迹） |

- 图题处理：23-17/18/19/20/21 原书图题即 "For Problem N."，无编号前缀问题；23-14/15/16 图题全文照录于注释与 caption。

## ④ 疑似原书错误 / 体例注意（均照录，未改）

1. **p.415 右栏 "as Fig. 22-8 shows."**：按上下文（m₁ 停止、m₂ 以 v₁ 前进）应指本章 Fig. 23-8（p.409）。400 dpi 放大确认原书确印 "22–8"，疑似原书笔误，**照录**，源码加注，待负责人核。
2. p.416 公式 `W_b = F_(b x) x ....` 末尾为 **4 个点**（600 dpi 确认；同页其余省略号为 3 点），疑原书句末省略号带句点体例，照录。
3. p.415 框内下标 p/N、p.416 图题下标 m/t/K 原书均印正体；本章节内已有记号（$E_K$、$v_c$、$F_x$ 等）按前批为斜体下标，本批沿用斜体以保持章内一致（未逐处改用引号正体），登记供整书统一时参考。
4. p.415 断句续接：原书框栏 ON THE DERIVATION...（p.414）与 DISCOVERY OF THE NEUTRON（p.415）均插在未完句与续句之间，按 ch23 前批先例框栏居中、续句另起段行内 `/* p.N */` 接排。

## ⑤ 识别订正（看图确认，避免凭常识补写）

- 图 23-15 标注为 **F_m / F_t**（整页初看误作 F_f1/F_f2；400 dpi 放大确认下标为 m 与 t），图题同。
- p.417 "the average $m v^2$ of its"：500 dpi 确认 v 上**无**横杠。
- p.416 "3000 joules/sec (power of 3000 watts)**,** driving the boat"（逗号非句号）。
- p.420 题 21 "a mass of about 10 kg"（非 10¹ kg）与 "$10^4$ kg"；题 24 "(a) $m_2 = .01 m_1$"（小数点前无 0，照录）。
- p.421 图 23-21 图题 "23-21 For Problem 33."；FURTHER READING 四条书目逐字核对（ANDRADE _An Approach to Modern Physics_ 1956 Chapter 2；BONNER & PHILLIPS _Principles of Physical Science_ 1957 Chapter 10；GAMOW _Gravity_ 1962 Chapters 4 and 6；HOLTON & ROLLER _Foundations of Modern Physical Science_ 1958 Chapter 18）。
- 断字还原（perma-nently、trans-ferred、mo-mentum 等）；OCR 文字层仅用于定位，未复制。

## ⑥ 单章编译结果

- `typst compile build/agents/cont-ch23/main.typ build/agents/cont-ch23/out.pdf --root . --font-path fonts --ignore-system-fonts`：**exit 0，无任何输出 → 无错误、无警告**（两轮：初版与列表编号修复版均通过）。
- 产物 PDF 22 页（模板 front matter 4 页 + 正文 18 页）。导出 `c-14..c-22.png`、`d-19..d-22.png`（100 ppi）**逐页核对**：断句衔接（"but observation shows / that the kinetic energy..."）、DISCOVERY OF THE NEUTRON 框全部公式、23-9 三式（含 `W_b = F_(b x) x ....`）、23-10/23-11 两节、FOR HOME 题 1–34 编号连续（修复列表中断问题后复验）、9 个 short-problem 带星样式、图 23-14–23-21 占位与图题、FURTHER READING，均渲染正确，无解析错误、无多余空格、无孤立标题。

## ⑦ 障碍

- `clip.py` 期间的 MuPDF `unknown keyword: 'Qq'` 警告为已知可忽略；一次 `uv run python -c` exit 1 无输出（W_b 裁剪），重跑成功（疑似瞬时，与前批 clip6.py 同象）。
- Git Bash 本批未复现 `add_item` 崩溃，全部命令在 Git Bash 完成。
- 首轮编译发现 FOR HOME 列表中 `#todofig` 放在列表项之间会使编号重启（16 起重计为 1）；把图占位缩进并入所属列表项内修复，复验通过。此坑建议登记 pitfalls（列表项之间的块元素会终止 `+` 列表）。
- ViewImage 对同一路径（及内容相同图）去重：d-19.png 与 c-19.png 内容一致被判"identical"，改用 cp 新文件名重看（实际页 19 未变化，无需重看）。

## ⑧ 全章状态

- **ch23 全章 p.402–421 已录完**（前批 p.402–414 + 本批 p.415–421），无遗留页。
- 全章 todofig 共 21 个（23-1…23-13 前批 14 个 + 本批 7 个），待插图批次替换。

# 终校记录（Part III，2026-11-24，待主会话登记）

终校员：第 23 章内容终校批次。范围印刷页 p.402–421（20 页），对照对象 `chapters/ch23.typ`、`figures/ch23-figures.typ` 与 5 张位图（fig23-1/2/6/16/21.png）、书末 Answers。只核对，不改源码。扫描图用上一轮已渲染的 `build/agents/ProofIII-ch23/scan/p0402.png … p0421.png`（200 dpi 全页）逐页 ViewImage；疑点用 PyMuPDF 按印刷页换算（PDF 页 = 印刷页 + 24）放大到 400–600 dpi。

## ① 实际逐页看过的页

- **p.402、p.403、p.404、p.405、p.406、p.407、p.408、p.409、p.410、p.411、p.412、p.413、p.414、p.415、p.416、p.417、p.418、p.419、p.420、p.421 —— 20 页全部用 ViewImage 看图**，双栏按左→右阅读顺序逐段与源码比对。
- 局部放大（`build/agents/ProofIII-ch23/zoom/`，经 `uv run --with pymupdf python`）：
  - `p408-someplace.png`（600 dpi，p.408 左栏首段 someplace 确认）
  - `p411-regained.png`（600 dpi，p.411 右栏顶 "has been regained" 确认，撤销低分辨率误读）
  - `p407-fig23-5.png`（450 dpi，图 23-5 列数与箭头方向）
  - `p406-fig23-4.png`（450 dpi，图 23-4 虚线细节）
  - `p409-fig23-8.png`（400 dpi，图 23-8 箭头比例与 d/位移比例）
  - `p416-wb-dots.png`（600 dpi，`W_b = F_(b x) x ....` 4 点复核）
  - `answers-p682.png`、`answers-p683.png`（200 dpi，书末 Answers chapter 23 区块）
- 5 张位图 fig23-1/2/6/16/21.png 逐一与扫描对应图核对（内容、标注、裁切完整）。

## ② 逐项结论

- **正文逐字**：20 页正文（含两个加框栏目 ON THE DERIVATION…、DISCOVERY OF THE NEUTRON、FOR HOME, DESK, AND LAB 全部 34 题、FURTHER READING 四条书目）逐段比对，除下表 1 条外全部与扫描一致。
- **公式**：全部行内/行间公式逐式核对——F=ma、v²=2ax、E_K=mv²/2、v²=v₁²+2a′Δx、四行 E_K 展开式（含交叉项）、ΔE_K(tot)=FΔx₂−FΔx₁、框内因式分解三式、v'₁/v'₂ 分式、查德威克框内 v'_p/v'_N 与 ≈7.5、m≈1.00 m_p、W_a/W_b 合式、p²/(2m) 等，均与扫描一致；`ΔE_K(tot)`（p.410）与 `ΔE_K(total)`（p.412）两种写法并存为已登记照录项。
- **节标题**：23-1…23-11 共 11 节 + 无编号 FURTHER READING，名称逐字一致；扫描左缘裁切的节号/图号（3-2、3-3、3-5、3-13、3-17、3-19、1-20）与旧笔记登记一致，非新发现。
- **页界标记**：13 处（前批）+ 7 处（续批）逐一验证——行内 8 处（p.403、407、415、416、417、418、420 及段间 404/405 等断点）与段间 `// p.N` 全部落在真跨页点；p.409→410、p.410→411 的段间标记（原书插图插在未完句与续句之间）为既定处理方式；**未发现同页跨栏误标**。
- **FOR HOME 题号连续性**：1–34 连续无缺号；带 * 题 9 个（4、6、7、8、14、16、17、18、19）位置与原书一致；图 23-17 插在题 11 句中（图题 For Problem 5）与原书版面一致。
- **图号/图题/引用**：Fig. 23-1…23-21 图题全文与扫描逐字一致（含出处句式）；正文引用（Fig. 23-1…23-16、23-8 交叉引用等）全部存在且编号正确；`as Fig. 22-8 shows.`（p.415）为已登记存疑照录项，本次放大复核原书确印 "22-8"。
- **图中标注/刻度/箭头/子图**：CeTZ 重绘 13 幅逐幅与扫描对照——23-3、23-7、23-9、23-10、23-11、23-12a/b、23-13、23-14、23-15、23-17、23-18、23-19、23-20 内容一致；23-4、23-5、23-8 有下表所列差异。
- **短答题与书末答案**：9 个带 * 题与 `back-matter/answers.typ` chapter 23 区块题号一一对应（4/6/7/8/14/16/17/18/19），答案文字与原书 p.683 逐字一致（含题 17、18 长答案与题 19 "Mass of m₁ < mass of m₂."）；普通 Problems 无答案，未发现编造。

## ③ 差异清单

| 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|
| p.408 | `chapters/ch23.typ:123`（§23-5 首段第 1 句） | `comes from somewhere` → `comes from someplace`（后半句 `goes somewhere` 不变） | 录入订正 | `ProofIII-ch23/zoom/p408-someplace.png`（600 dpi） |
| p.406 | `figures/ch23-figures.typ` fig-23-4（末态方块与 F 箭头） | 右侧末态方块轮廓与第二个 F 箭头为实线 → 原书均为**虚线**（末态示意画法；初态方块与首个 F 箭头为实线不变） | 录入订正（插图内容） | `ProofIII-ch23/zoom/p406-fig23-4.png` |
| p.407 | `figures/ch23-figures.typ` fig-23-5（标注框下箭头） | F_A/F_B/F_C 白框下方箭头朝上（指向框）→ 原书朝**下**（指向横轴；框上方箭头朝上不变） | 录入订正（插图内容） | `ProofIII-ch23/zoom/p407-fig23-5.png` |
| p.409 | `figures/ch23-figures.typ` fig-23-8（速度箭头与布局比例） | m₂ 速度箭头用 0.55 倍刻度（m₁ 用 1.1），末速比画成约 1.5:1 → 原书两质量箭头基本同刻度，末态 v₂′ 箭头为全图最长、约 v₁′ 的 3 倍（与 v'₂ = 3/2 v₁、v'₁ = 1/2 v₁ 的正文一致）；且相互作用期间位移与 d 之比原书约 0.77（重绘为 1.41） | 录入订正（插图内容） | `ProofIII-ch23/zoom/p409-fig23-8.png` |

- 原书斜体口径（**不改源码**，属 TERMINOLOGY 待定范围）：若干原书斜体强调当前未标，如 p.403 "depend on the _force_ exerted by the cable?"、p.406 "_in terms_ of the motion"；而已标处（_unit force times unit distance_、_internal_、_net_、_elastic collision_、_inelastic_、_potential energy_ 等）与扫描一致。待整书斜体方案定稿时一并处理，不单独改。

## ④ 已登记存疑项复核（均维持照录，无新发现）

- p.415 `as Fig. 22-8 shows.`：本次整页 + 上下文复核，原书确印 22-8，维持存疑照录。
- p.416 `W_b = F_(b x) x ....`：600 dpi 复核确为 4 点（`x. . . .`），维持照录。
- p.410/412 `ΔE_K(tot)` / `ΔE_K(total)`：放大复核确认两处各自写法，维持照录。
- p.412 脚注（`* This merely means…`）与正文 `#footnote` 内容逐字一致。
- p.413 `v'₂ = ³⁄₂ v₁`、p.414 框内 `v'₂ = v'₁ + v₁`：复核无误。

## ⑤ 未决项

1. 上表 4 条待主会话登记后合入（1 条正文 + 3 条插图）；插图 3 条建议随 ch23 插图批次统一修。
2. 斜体漏标清单待整书斜体口径（TERMINOLOGY 待定项）定稿后统一处理。
3. p.415 "Fig. 22-8" 维持存疑，待负责人裁定（非本批新增）。
4. 本章 21 幅 todofig 已在插图批次全部替换（无占位遗留）；插图重绘几何差异（上表 3 条）不影响文字层。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.402–421；成书 PDF 页 581–606（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：22 个图位（CeTZ 函数 17 个，其中相对复核前改动 17 个）；图类订正见第十五节。带 * 题 9 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
