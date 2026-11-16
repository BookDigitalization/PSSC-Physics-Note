# ch25 录入笔记 — 第 25 章前半（p.444–455）

录入员批次：new-ch25a（2026-11-16）。范围：Chapter 25 "Heat, Molecular Motion, and Conservation of Energy" 印刷页 p.444–455（全章 p.444–462 的前 12 页）；p.456–462 留给后续批次。

## 1. 完成情况与逐页看图清单

- 写入文件：`books/pssc-physics-2e/chapters/ch25.typ`（新建）、本笔记、`build/agents/new-ch25a/` 临时文件。未改其它文件，未 git。
- **逐页看图确认**（200 dpi 整页 + 局部 450–900 dpi 放大）：
  - p.444 ✔（章首页：左半装饰大字，右半单栏导语两段；zoom 确认 ice 段落措辞）
  - p.445 ✔（25-1 Gas Pressure 起；zoom 确认 v̄/F̄ 横线、F = mvn/t 无横线、最终公式 F = (mv/t)(vtA N/V) = mv²A N/V 无横线）
  - p.446 ✔（zoom 确认 P = F/A = mv² N/V 无横线、图题 "velocity v." 无横线、正文 "momentum mv̄" 有横线）
  - p.447 ✔（zoom 确认 ⅓/⅔ 各分数与 P = ⅓(mv²) N/V）
  - p.448 ✔（整页框注 TAKING ACCOUNT…；zoom 确认图题 v² = v∥² + v_z²、正文 v̄_x² = v̄_y² = v̄_z² 带横线、v⊥ = v_z）
  - p.449 ✔（zoom 确认数据列表、k 大分式、分子分母 "joule"/"molecule-°K"、E_K = mv²/2 无横线、3/2 kT、2.07 × 10⁻²³ T）
  - p.450 ✔（Fig. 25-3；zoom 确认 O₂, N₂, CH₄ 逗号）
  - p.451 ✔（zoom 确认矢量记号为粗体箭头 V⃗、v⃗；E_K 公式用普通斜体 v、V；动量公式 M_b 下标小写；"is" 斜体）
  - p.452 ✔（900 dpi zoom 确认 (m₁ + m₂)V⃗′ 为撇号 prime、V⃗_c 为下标 c；45.7/115.4 分数）
  - p.453 ✔（Mayer/Joule 星号脚注）
  - p.454 ✔（Fig. 25-4；25-5 Heat Flow）
  - p.455 ✔（zoom 确认 ΔW + ΔQ、½(3)(2)² = 6、6/4.185 ≈ 1.45、calorie 星号脚注全文）
- 编译核对：导出 c-5…c-14 共 10 页 PNG，与扫描逐段对照（标题、公式、横线/箭头记号、分数、脚注位置均核对）。

## 2. #unclear 与 todofig 清单

- **#unclear：无**。本批没有无法辨认的字。
- **todofig（4 处，均待插图批次重绘）**：
  - `FIG 25-1`（p.446 右栏，(a) 在左栏下部）：线条图，分子射向墙面 A + 虚线轨迹 + vt 距离标注。
  - `FIG 25-2`（p.448 框内右部）：线条图，三维坐标中速度矢量分量分解（v_x、v_y、v_z、v∥、阴影直角三角形）。**注意**：图在 #sidebar 框内。
  - `FIG 25-3`（p.450 上部跨全宽）：线条图，单原子/双原子分子质心运动与转动振动的三幅立体示意。
  - `FIG 25-4`（p.454 上部跨全宽）：钢笔线条画，Joule 实验装置（滑轮、重物、绝缘容器、桨轮）。

## 3. 记号取舍（照扫描，供核对员复核）

- p.445–446 叙述中分子速度/动量用 **v̄ 带横线**（$overline(v)$）：velocity v̄、mv̄、mv̄n、F̄t = mv̄n。但**公式与图题中为普通斜体 v**（F = mvn/t、vtA、mv²、图题 "velocity v."）。两处并存，按扫描照录。
- p.448 平均值横线仅出现在 "that is, v̄_x² = v̄_y² = v̄_z²" 行内与随后的行间公式；其前一行 "average values of v_x², v_y², and v_z²" 无横线（zoom 已区分）。
- p.451–452 矢量为**粗体箭头**（$arrow(bold(V))$、$arrow(bold(v))$，同 ch22/ch23 写法）；运动学公式 E_K = ½M_b v² + … 中为普通斜体。
- p.452 "(m₁ + m₂)V⃗′ = (m₁ + m₂)V⃗_c."：第一个是**撇号**（V⃗′），第二个是下标 c，900 dpi 确认。V⃗′ 未在正文定义，疑与 ch22 的碰后速度记号衔接，照录。
- E_K 下标照 ch23 用 $E_K$（Typst 渲染斜体 K；原书为正体 K，与既有章一致，未单独处理）。
- 度符号：正文与公式用 ° 字符（与 ch09 "200°~K" 一致）。数据列表 T = 273°K 紧排；k 公式分母原书印 "(273° K)"（°K 之间有空格），照录。

## 4. 疑似原书问题（均照录，未改）

1. **p.445–446 横线记号不一致**：叙述中 v̄/F̄ 带横线（表平均），但同一推导的行内公式 F = mvn/t、行间 F = (mv/t)(vtA N/V) = mv²A N/V 及图题均无横线。原书如此。
2. **p.448 框注**："And since v⊥ = v_z" 中的 v⊥（⊥）与图题中的 v∥（∥）并用，v⊥ 未在图题出现（图题用 v∥ 表示面内分量）。逻辑可读（v⊥ 即垂直墙面分量 = v_z），照录。
3. **p.452 V⃗′ 未定义**即与 V⃗_c 画等号（见上），照录。
4. **p.449 单位 "joule/molecule-°K"** 分隔符：600 dpi 下为横线形（连字符），不是中点 ·。照录为 "molecule-°K"；若核对员认为应是 "·"，属可商榷点。

## 5. 表外写法（TERMINOLOGY 未登记，本批按扫描处理）

- 无新词条。°K / °C 的写法沿用 ch09 先例（文本中 ° 字符直排）。
- 行内堆叠分数（如 45.7/115.4、m₁/(m₁+m₂)）按原书堆排形式用 `frac()`，与 ch23 惯例一致。

## 6. 单章编译结果

- `build/agents/new-ch25a/main.typ`：`#counter(heading).update(24)` + include ch25.typ。
- `typst compile … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（PDF 共 14 页，正文 c-5–c-14 共 10 页）。
- 期间修复一次编译错误：`$CH_4$` 多字母标识符需引号，改为 `$"CH"_4$`。
- 脚注：章首 `#set footnote(numbering: "*")`（同 ch23），两处脚注（p.453 Mayer/Joule、p.455 calorie）星号渲染正常。

## 7. 障碍

- 无实质障碍。Git Bash 一次 `add_item` 崩溃（已知坑），改用 PowerShell 后正常。
- 页索引注意：p.N ↔ doc[N+23]（0-based），曾两次拿错页，已用文字层核对后纠正。

## 8. 停点（下一批接续）

- 本批止于 **p.455 右栏末句 "We shall stick to joules. One unit is enough."**（其下为 calorie 星号脚注，已录）。
- **p.456 以新节标题 "25-7 Conservation of Energy" 开始**（左栏顶部），下一批从该节标题接续，直至 p.462 章末（含 Problems）。
