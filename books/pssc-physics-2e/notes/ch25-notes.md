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

---

# ch25 录入笔记 — 续录批次（p.456–462）

录入员批次：cont-ch25（2026-11-16）。范围：p.456–462（全章收尾）。**实际正文止于 p.460**：p.461 为空白页，p.462 为 Part IV 分隔页（印 "part IV"，属 main.typ 的 `#part`，不录入本章）。至此全章 p.444–460 录完。

## 1. 完成情况与逐页看图清单

- 写入文件：`books/pssc-physics-2e/chapters/ch25.typ`（末尾追加）、本笔记、`build/agents/cont-ch25/` 临时文件。未改其它文件，未 git。
- **逐页看图确认**（200 dpi 整页 + 400–420 dpi 分栏放大）：
  - p.455 ✔（只核断点：右栏末句与已录一致，无改动）
  - p.456 ✔（25-7 Conservation of Energy；zoom 确认两处 ΔQ 均无下标、斜体 from/to/and/net/all、Hirn 句）
  - p.457 ✔（辐射段；zoom 确认 Fig. 25-5 图题全文）
  - p.458 ✔（宇宙学段 + FOR HOME, DESK, AND LAB 起始；zoom 确认题 6 ΔV/Δx/FΔx/PΔV、题 11 两处分数均为 1/3、11(b) 为 **0.6025 × 10²⁴**、题 12 各指数）
  - p.459 ✔（题 13 续–25；zoom 确认 13(a) 压强 1.02 × 10⁵、体积 **2.4 × 10⁻² m³**（非 2.24）、题 17 的 14 kg/2 meters/7 kg/twenty falls、题 25 的 A/B 斜体）
  - p.460 ✔（题 26–31 + FURTHER READING；zoom 确认 29(c) 为 2.2 × 10⁶、28 题 closed 斜体、书目 **HOLTON** 拼写与各年份章号）
  - p.461 ✔（空白页）
  - p.462 ✔（Part IV 分隔页，两条横线间印 "part IV"，无其他文字；不录入）
- 编译核对：导出 d-14、c-15…c-19 共 6 页 PNG，与原书 p.455–460 逐段对照（节标题编号 25-7、公式记号、斜体、题号 * 标记、书目条目均核对）。

## 2. #unclear 与 todofig 清单

- **#unclear：无**。
- **todofig（1 处）**：`FIG 25-5`（p.457 右栏底部）：照片（带全反射壁容器剖面画，hot/cold 两物体，"to vacuum pump"），待插图批次裁剪/重绘。
- 既有 25-1…25-4 未动。

## 3. 结构处理

- `== Conservation of Energy` 不手写节号，编译自动续编为 25-7（已核对渲染）。
- 章末习题即 FOR HOME, DESK, AND LAB 栏目本身（p.458–460，31 题），按 ch23 先例整体并入 `#sidebar`；带 * 的 15 题（1、3、4、5、7、8、9、10、14、16、18、19、20、21、26）用 `#short-problem("25-N")`，N 取题末括注节号。
- FURTHER READING 用 `=== FURTHER READING`（同 ch23），7 条书目书名用 `_…_` 斜体。

## 4. 记号取舍（照扫描）

- ΔQ、ΔW 行内写 `$Delta Q$`/`$Delta W$`，与上批 p.455 一致。题 6 的 ΔV、Δx、FΔx、PΔV 同。
- 题目行内堆叠分数 ⅓ 用 `$frac(1,3)$`（沿用本章 p.447 先例）。
- 单位上标在题目正文中用 Unicode（newtons/m²、m³，同 ch19 口径）；数值指数用数学 `$2.24 times 10^(-2)$`。
- 温度 300°K、273°K、25°C 等正文直排（沿用上批口径）。

## 5. 疑似原书问题（均照录，未改）

1. **题 13(a) 体积 2.4 × 10⁻² m³**：与题 12 的 2.24 × 10⁻² m³ 不同（同为 1 atm、273°K/20°C 一摩尔量级）。420 dpi 放大确认为 "2.4 × 10⁻²"，原书如此（题 13(a) 是 32 g 氧气，恰为 1 摩尔，2.24 才对——但按底线照录，待核对员/负责人定）。
2. **题 11 两处分数均为 1/3**（原子运动 1/3 + 质心运动 1/3，其余 1/3 未说明去向）。420 dpi 确认非 2/3，照录；11(b) 按 12.4 J/°K × 3 = 37.2 J 可自洽。
3. **题 11(b) 分子数 0.6025 × 10²⁴**：与正文 6.02 × 10²³ 写法不同（数值等价），420 dpi 确认照录。
4. 无其它疑点。题 8 "By how much does the average kinetic energy … change" 语法完整，无缺词。

## 6. 表外写法

- 无新词条。书目格式（全大写作者名、斜体书名、出版年：丛书名、章号括注）沿用 ch02/ch23 先例。

## 7. 单章编译结果

- `build/agents/new-ch25a/main.typ`（未改）：**无错误、无警告**（exit 0，无输出）。PDF 共 19 页，正文 c-5–c-19 共 15 页（p.444–460）。

## 8. 障碍

- 无。MuPDF `unknown keyword: 'Qq'` 警告为已知无害项。ViewImage 对空白页 p.461 返回空白图，用文字层确认为空页。
- 注：orange-book 运行页眉把节号渲染为 "25.7"（模板已知限制，目录同），未处理。

---

## 终校记录（Part III，2026-11-24，待主会话登记）

终校员批次：ProofIII-ch25（2026-11-24）。范围：印刷页 p.444–462 全部 19 页 + 书末 Answers p.683–684（ch25 条目）。只核对、不修订源码；本节差异清单待主会话登记后再改。

### 1. 实际逐页看图清单（200 dpi 整页，疑点另放大）

- p.444 ✔、p.445 ✔、p.446 ✔、**p.447 ✘（右栏整栏漏录，见第 2 节 D1）**、p.448 ✔、p.449 ✔、p.450 ✔、p.451 ✔、p.452 ✔、p.453 ✔、p.454 ✔、p.455 ✔、p.456 ✔、p.457 ✔、p.458 ✔、p.459 ✔、p.460 ✔。
- p.461 ✔（空白页，确认无任何文字）；p.462 ✔（两横线间印 "part IV"，无其他文字；属 main.typ `#part`，已正确排除）。
- p.683 ✔、p.684 ✔（Answers 的 chapter 25 区块逐条核对；p.683 起始 3 条、p.684 其余 12 条）。
- 全部页面均用 ViewImage 看图核对，未以 OCR 文字层为依据；OCR 仅用于渲染定位。

### 2. 差异清单（印刷页｜源码位置｜当前内容→扫描正确内容｜分类｜证据文件）

证据均在 `build/agents/ProofIII-ch25/`。

- **D1**　p.447｜`chapters/ch25.typ:78`（"…replace $m v^2$ by $frac(1,3) m v^2$. In a" 之后、`// p.448` #sidebar 之前）｜当前从左栏末 "In a" 直接跳到 p.448 框注；扫描右栏整栏漏录，应补：承接 "In a **manner of speaking, only** $frac(1,3)$ **of the molecular motions are perpendicular to the wall—the other** $frac(2,3)$ **are parallel to the wall at right angles to each other. Consequently, the gas pressure is**" + 行间公式 $P = frac(1,3)(m v^2) frac(N, V)$ + "**Now since** $frac(m v^2, 2)$ **is the kinetic energy** $E_K$," + 行间公式 $frac(1,3) m v^2 = frac(2,3)(frac(m v^2, 2)) = frac(2,3) E_K$ + "**We can, therefore, write our expression for the pressure as**" + 行间公式 $P = frac(2,3) E_K frac(N, V)$ + 三段正文（"This equation says that the pressure is ⅔ of the kinetic energy…determining the pressure."／"Finally, in a gas the molecular speeds…contributions of the individual molecules."／"We should be careful to say that the kinetic energy…average kinetic energy in this motion."，末段 *averaged* 为斜体，末句 600 dpi 确认带逗号："This is the center-of-mass motion, and the gas pressure therefore depends on…"）｜**录入订正（整栏漏文，本章唯一重大差异）**｜`scan/p0447.png`、`z447-rightcol.png`、`z447-eqs-600.png`、`z447-rightcol-tail600.png`
  - 佐证：现源码 §25-2 的 "The molecular model, as we found in the last section, predicts that $P = (frac(2,3) E_K) frac(N, V)$" 正以该栏末公式为前提，缺文后逻辑悬空。
- **D2**　p.446｜`figures/ch25-figures.typ` `fig-25-1()`｜(a) 图内只有字母 A；扫描墙上有 "area A of wall" 文字标签并带弧线指示，应补该标注｜录入订正（插图标注缺漏）｜`scan/p0446.png`
- **D3**　p.448｜`fig-25-2()`｜坐标轴字母错位：扫描 z 轴竖直（垂直墙面）、y 向右、x 斜向观察者且三轴均有标签；当前 x 水平、y 竖直、斜轴无标签——与框内正文 "we have chosen z as the direc-tion perpendicular to the wall" 矛盾｜录入订正（插图内容）｜`scan/p0448.png`
- **D4**　p.448｜`fig-25-2()`｜阴影三角形错位：图题 "in the shaded right triangle $v^2 = v_parallel^2 + v_z^2$" 指顶点为 v–v∥–v_z 的三角形；当前 `fill: shade` 画的是 v_x–v_y–v∥ 三角形，与图题不符｜录入订正（插图内容）｜`scan/p0448.png`
- **D5**　p.450｜`fig-25-3()`｜三处：① (a) 添加了原书没有的 "v" 标签（500 dpi 放大确认 (a) 无任何字母）；② 原书三幅画只有 (a)、(b) 两个标号（第三幅无标号，图题以 "(b)" 概括转动与振动），当前加了 "(c)"，属编造标号；③ 原书每幅画有三脚坐标架（三条细轴交于中心），当前全部缺｜录入订正（插图内容；第③项的繁简取舍可与负责人商定）｜`z450-fig25-3a.png`、`scan/p0450.png`
- **D6**　p.454｜`fig-25-4()`｜当前新增原书没有的图内标注：两个 $m$、$h$ 尺寸线（双箭头）、"insulated container"、"paddle wheel"；原书图内无任何文字，仅图题提到 h 与 m｜存疑待裁定（有助理解的添加 vs 忠实原则；Part IV 批次口径为按扫描恢复，删否请负责人定）｜`scan/p0454.png`

### 3. 疑点撤销（终校过程中排除）

- p.458 题 12(b)：200 dpi 初读疑作 "1.24 joules"（与正文 12.4 J/(mole·°K) 矛盾）；900 dpi 放大确认为 **12.4 joules**，源码正确，疑点撤销。证据：`z458-p12b.png`。
- 渲染 Answers 时页码换算曾差一页（p0683.png/p0684.png 实为印刷页 p.682/p.683），已按 PDF 页 = 印刷页 + 24 重渲染并以页眉页码确认；ch25 答案区块实际跨印刷页 p.683–684，与 `answers.typ` 注释一致。

### 4. 口径说明（不算差异）

- p.453 Mayer/Joule 生卒年连接号原书为 en dash（1814–1878、1818–1898），源码作连字符，沿用既有章口径，照录不改。
- p.449 k 大分式分母 "(273° K)" °K 间有空格、数据列表 "273°K" 紧排——扫描确认与源码及既有笔记一致。
- REVISIONS.md 已登记的存疑照录项（v̄/公式无横线混用、v⊥ 与 v∥ 不呼应、V⃗′ 未定义、题 13(a) 2.4 × 10⁻²、题 11 两处 1/3、11(b) 0.6025 × 10²⁴）本次复核均与扫描一致，维持照录，非新发现。
- 旧笔记第 2 节所列 todofig（25-1…25-4、25-5）已全部完成替换（现状为 CeTZ 重绘 ×4 + 灰度位图 ×1），无占位遗留。

### 5. 逐项结论（无差异项）

- 正文逐字：p.444–460 除 D1 外与扫描逐字一致（含斜体 state/from/to/and/net/all/is/many/closed/A/B、破折号、引号）。
- 公式：p.445–449、451–452、455 各行间/行内公式的字母、横线记号、分数、指数、小数点、单位（newtons/m²、joule/molecule-°K、273°K）全部一致。
- 节标题：25-1…25-7 与页眉一致；框注标题、FOR HOME 栏目题一致。
- 页界注释：`/* p.445 */`（plus the｜energy）、`/* p.457 */`（transfer｜mechanism）、`/* p.458 */`（ex｜perience）、`/* p.459 */`（at｜one atmospheric）、`/* p.460 */`（题 26 前）及各 `// p.N` 行全部落在真跨页点，无同页跨栏误标。
- FOR HOME 题号：1–31 连续无缺号；星号题 1,3,4,5,7,8,9,10,14,16,18,19,20,21,26 与扫描一致（题 13 无星）；各题节号括注与 `#short-problem("25-N")` 一致。
- 图题：Fig. 25-1…25-5 图题全文与扫描逐字一致；正文引用 Fig. 25-1/2/3/4/5 位置一致；25-5 位图四标签（totally reflecting walls/hot/cold/to vacuum pump）齐全、裁剪完整。
- Answers：ch25 恰 15 条（题号 1,3,4,5,7,8,9,10,14,16,18,19,20,21,26），文字与 `back-matter/answers.typ` 逐字一致；普通 Problems 无答案，未编造。
- 章末完整：正文止于 p.460 FURTHER READING 末条 SANDFORT；p.461 空白、p.462 Part IV 扉页正确排除（与 REVISIONS.md 已登记口径一致）。

### 6. 未决项

1. **D1（p.447 右栏缺文）**：待主会话登记 REVISIONS 后由修订批次补录；补录时以上方转录为准（末段 *averaged* 斜体、末句 "motion, and" 逗号已经 600 dpi 确认）。
2. **D2–D5**：插图内容修订待合入（D5 第③项三脚坐标架的取舍可商定）。
3. **D6**：Fig. 25-4 新增标注删否待负责人裁定。
4. 无新增 `#unclear`；本章原登记存疑项无变化。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.444–460；成书 PDF 页 635–654（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：5 个图位（CeTZ 函数 4 个，其中相对复核前改动 4 个）；图类订正见第十五节。带 * 题 15 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
