# ch29 录入报告（前半：p.528–537）

录入员批次：new-ch29a（第 29 章 Electric Circuits，Part IV，前 10 页）
日期：2026-11-16

## 1. 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/chapters/ch29.typ`，录入 **p.528–537**（§29-1 全部、§29-2 全部、§29-3 全部、§29-4 大部分；p.538–545 未动）。
- 逐页看图（200 dpi 整页 + 多处 300–400 dpi 局部放大）确认的页：**p.528、529、530、531、532、533、534、535、536、537** 全部 10 页。
- 局部放大核对项：p.530 矢量记号与公式 `ℰ = El`（clip-530-rc）；p.531 图 29-4 图题原文 "The area El"（clip-531-cap2）、公式 `ℰ = E₁l₁ + E₂l₂`（clip-531-eq）、`qV yields correct results`（clip-531-qV）、斜体范围（clip-531-ital：仅 uncharged 斜体，"In fact" 正体）；p.529 图 29-2a 图题编号写法 "29-2a"（clip-529-cap）、`required` 斜体（clip-529-req2）；p.533 节标题 "29-2 Measurement of Potential Difference"（clip-533-h2）；p.536 脚注全文（clip-536-fn2）；p.530 `l_2` 后无逗号（clip-530-l2）；p.538 首行（clip-538-top，仅用于确认接续点）。
- 改动文件：仅 `chapters/ch29.typ`（新建）与本报告；临时文件在 `build/agents/new-ch29a/`。未 git、未改其它文件。

## 2. #unclear 清单

- 无。所有存疑处均已用局部放大确认，未使用 `#unclear`。

## 3. #todofig 清单（14 张，全部待插图批次）

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 29-1 | 照片（电池＋金属杯＋平行板） | p.529 左栏 |
| 29-2a | 照片（静电计测电势差） | p.529 右栏 |
| 29-2b | 照片（另接电池读数不变） | p.529 右栏 |
| 29-3 | 线条图（电池与弯曲导线） | p.530 左栏 |
| 29-4 | 坐标图（E vs l 阶梯曲线，标 E₁、E₂、l₁、l₂） | p.531 左栏 |
| 29-5a | 半色调示意图（感应电荷分布） | p.532 左栏 |
| 29-5b | 半色调示意图（大量电荷时感应可忽略） | p.532 左栏 |
| 29-6 | 坐标图（能量/ elem ch vs charge，三角形阴影） | p.533 右栏 |
| 29-7 | 线条电路图（伏特计原理） | p.533 右栏 |
| 29-8 | 装置照片＋示意（电子枪实验） | p.534 右栏 |
| 29-9 | 照片（电离气体装置） | p.535 左栏 |
| 29-10a | 坐标图（氩气低电压） | p.535 右栏 |
| 29-10b | 坐标图（氩气高电压，标 10,000） | p.536 左栏 |
| 29-11 | 坐标图（三条温度曲线 2100°K/2035°K/1925°K） | p.537 左栏 |

说明：图 29-2a/29-2b、29-5a/29-5b、29-10a/29-10b 原书图号即如此印（无空格），正文引用作 "Fig. 29-2 (a)" 等，`#todofig` 编号按图题原样写 "29-2a" 等。

## 4. 疑似原书错误／特殊之处（均照录，未改）

- **p.530 右栏**："…a poor conductor for the length $l_2$ charge will accumulate…" —— `l_2` 与 `charge` 之间无逗号（语法上应有一逗号），放大确认原书如此（clip-530-l2），照录。
- **p.532 右栏**："As elementary charges pass between them, the plates discharging, the potential V also goes to zero…" —— "the plates discharging" 独立主格结构，措辞 unusual 但放大可见，照录。
- p.536 脚注 "To make these measurements it is necessary…" —— measurements 后无逗号，照录。
- 记号：EMF 用手写体 E（ℰ），源码用 `$cal(E)$`；矢量场强 E 上带箭头（p.530 两处 "magnitude of Ē"），沿用既有章的 `$arrow(bold(E))$` 写法（TERMINOLOGY 中矢量记号统一问题仍待定，接入时一并处理）。

## 5. 新发现的表外写法

- ½qV 的 ½：原书为单字符 ½，源码用行内 `$1\/2 q V$`（线形分数，不用堆叠 frac），本批 3 处。
- `(ΔV)(1 elem. ch.)`、`(1 elem. ch.)V`：单位串 "elem. ch." 写成数学内文本 `(1 "elem. ch.")`。
- 其余沿用 TERMINOLOGY 已定项目；未发现新的 OCR 伪影（本次全部看图录入，未用 OCR 文字层）。

## 6. 单章编译结果

- `typst compile build/agents/new-ch29a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（exit 0，无输出）。
- 单章文件 `build/agents/new-ch29a/main.typ`：`#counter(heading).update(28)` + include ch29.typ。
- 导出 12 页 PNG（c-1…c-12，80 ppi）逐页目测：章标题 "29. Electric Circuits"、节号 29-1…29-4 自动编号正确；公式 `ℰ = El`、`ℰ = E₁l₁ + E₂l₂`、`V = RI`、`1000 × 1.6 × 10⁻¹⁹`、`10⁵`、`3 × 10⁻¹⁵` 渲染正常；斜体（required、uncharged、gas discharges、A./B./C. 小标题、thermal speed）正常；p.536 脚注以 * 编号正常落在页底；14 个 todofig 占位均正常；无溢出、乱码。

## 7. 障碍

- 无实质障碍。Git Bash 首次 `uv run` 触发已知 `add_item` 崩溃，按 pitfalls 改用 PowerShell，全程正常。MuPDF `unknown keyword: 'Qq'` 警告为已知无害项。

## 8. 停点（下一批接续）

- 本批止于 **p.537 右栏末句**："…Secondly, when a gas of identical particles is dense, quantum effects, which we shall"（句子跨页未完）。
- **p.538 左栏首行接续**："study later in this book, become important."（p.538 左栏第 1 段为该句的收尾 "study later in this book, become important. When these effects are included, the improved model is in accurate correspondence with the experimental facts. …"）；p.538 左栏随后出现新节标题 **29-5 An Overall View of a Circuit**。下一批从 p.538 该句接续（源码末行 "quantum effects, which we shall" 后以 `/* p.538 */` 行内注释续写 "study later in this book, become important."）。

# ch29 录入报告（续录批次：p.538–545，全章完结）

录入员批次：cont-ch29（第 29 章 Electric Circuits，后 8 页收尾）
日期：2026-11-16

## 1. 完成范围与逐页看图清单

- 在 `chapters/ch29.typ` 末尾追加 **p.538–545**：§29-4 收尾一句（跨页拼接）、§29-5 An Overall View of a Circuit 全部、章末栏目 FOR HOME, DESK, AND LAB（习题 1–27，无独立 Problems 标题，并入 `#sidebar`，同 ch27/ch28 做法）、FURTHER READING（`=== FURTHER READING`）。**全章 p.528–545 至此完结**（p.545 右栏空白）。
- 逐页看图（200 dpi 整页 + 大量 300–600 dpi 局部放大）确认的页：**p.537（只核断点）、538、539、540、541、542、543、544、545** 共 9 页。
- 断点衔接：p.537 末行 "…quantum effects, which we shall"（clip au537-bottom-right 重新确认）与 p.538 首行 "study later in this book, become important."（clip a538-top-left 重新确认，未照抄 notes），源码以 `which we shall/* p.538 */ study later` 行内拼接。
- 页界标记：`/* p.538 */`（which we shall→study）、`/* p.539 */`（potential differ→ences）、`/* p.540 */`（This power used is→made up）、`/* p.541 */`（individual poten→tial drops）、`// p.543`、`// p.544`、`// p.545`（均在 #sidebar 内、题间）；p.541→542 断点落在题 8(c) 句中，用行内 `/* p.542 */`（if the process→continues）。
- 改动文件：仅 `chapters/ch29.typ`（末尾追加）与本报告；临时文件在 `build/agents/cont-ch29/`。未 git、未改其它文件。

## 2. #unclear 清单

- 无。所有存疑处均以局部放大确认（含 600 dpi 行级裁剪），未使用 `#unclear`。

## 3. #todofig 清单（本批新增 12 张，全部待插图批次）

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 29-12 | 线条图（二极管：灯丝、板极、螺旋导线接电池） | p.538 右栏下部 |
| 29-13 | 坐标图（上下两幅 I-V 曲线，标 circuit element no. 1 / no. 2） | p.539 左栏上部 |
| 29-14 | 线条电路图（两方框并联于 A、B） | p.539 右栏上部 |
| 29-15 | 坐标图（等效并联 I-V 曲线，实线＋两条虚线） | p.539 右栏中部 |
| 29-16 | 坐标图（等效串联 I-V 曲线，实线＋虚线＋点线；图题含逐句读图说明） | p.540 右栏下部 |
| 29-17 | 线条电路图（题 6 三幅小图 (1)(2)(3)，整页宽框图） | p.541 页底 |
| 29-18 | 线条电路图（平行板＋两开关＋电阻＋电池） | p.541 右栏上部 |
| 29-19 | 线条图（题 12 电子束偏转，跨栏整页宽，标 l = 6 cm、E = 1000 newtons/coulomb、V 2500 volts、矢量 v/v_x） | p.542 页顶 |
| 29-20 | 线条图（题 17 量热器标定安培计装置，标 heat insulation、T₁、T₂、α、β、A） | p.543 左栏中部 |
| 29-21 | 线条图（题 18 串联电路：R₁、R₂、二极管、马达 M、电解槽 A/B 板，标 heating current） | p.543 右栏下部 |
| 29-22a | 坐标图（题 25，直线，轴刻度 5/10/15、200/400/600） | p.544 右栏上部 |
| 29-22b | 坐标图（题 25，饱和曲线） | p.544 右栏中部 |
| 29-22c | 线条电路图（题 25，电阻＋二极管并联，结点 A） | p.544 右栏下部 |

说明：29-17 共 13 个图占位中 29-17 的图题原文只有 "For Problem 6."（无编号前缀，见第 4 节）；todofig 编号取 29-17（正文引用）。

## 4. 疑似原书错误／特殊之处（均照录，未改）

- **p.541 页底图题无图号**：题 6 正文引用 "Fig. 29-17"，但该图图题仅印 "For Problem 6."（600 dpi 页缘起核对无编号前缀），照录，编号按 29-17 处理。
- **p.543 图 29-20 图题编号残缺**：印作 "·20  For Problem 17."（"29-" 未见于扫描，仅余一小点；600 dpi 从页纸左缘起核对），正文题 17 引用 "Figure 29-20"，按 29-20 处理（同 p.527 的 28-18 "8-18" 前例）。
- **p.543 题 17**："…than thermometer $T_1$ and (iii)…" —— T₁ 之后无逗号（600 dpi 确认，语法上应有），照录。
- **p.539**："It can be found by adding the current I₁ that flows through element 1 at the particular value **for** the potential difference and the current I₂ that flows through element 2 at the same value **of** the potential difference." —— for/of 不对称，放大确认原书如此，照录。
- **p.540**："the sum of the potential difference taken in series around the circuit"（difference 单数），照录。
- **p.544 题 25**："In Fig. 29-22(a), … In Fig. 29-22 (b), … as in Fig. 29-22(c)," —— 括号前有无空格不一致，照原书。
- **p.545 Fink 条目**：扫描中书名后可见两个紧邻句号（"_Television_. ."，500 dpi 确认），疑为原书排版重影或印刷斑点（Wilson 条目同类位置仅一个句号），按单句号录入，登记备查。
- p.544 题 25(c)："the total current passing point A in the figure?"（passing 后无 the），照录。

## 5. 新发现的表外写法

- 无新词条。沿用既有约定：斜体一律 `_…_`（automatically、A、B、C、AB、AC、n、v、I、T₁ 等）；单位 °C、°K、gm/cm³、mm² 照原书（Unicode 上标，同 ch25/ch28）；⅓ 写作 `$1\/3$`（同本批 ½ 的线形分数做法）；题内 (a)(b)… 用 `#h(1em)\(a)` 行格式（同 ch28）。
- 1 与 l 的区分：题 17 "(i) the flow of water is **1** gram per second" 的字符与同行 "1°C" 的 1 字形一致，确认为数字 1（600 dpi）。

## 6. 单章编译结果

- `typst compile build/agents/new-ch29a/main.typ build/agents/cont-ch29/out.pdf --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（exit 0，无输出）。
- 导出正文 PNG（c-12…c-18，90 ppi）逐页目测：跨页拼接句读通顺；§29-5 节号自动编号正确；公式 `IV = I₁V + I₂V,`、`IV = IV₁ + IV₂.`、行内 `V = V₁ + V₂`、`I = I₁ + I₂`、`I²R`、`6.4 × 10⁻⁹`、`4.0 × 10¹⁰`、`0.91 × 10⁻³⁰`、`2.5 × 10³ × 1.6 × 10⁻¹⁹`、`6.25 × 10¹⁸`、`5 × 10⁻³`、`1.2 × 10⁻³` 渲染正常；short-problem 星号与 (Section N.) 正常；sidebar 内习题列表编号 1–27 连续（12 张 todofig 均缩进并入所属列表项，编号未重启）；FURTHER READING 两条文献斜体书名正常；无溢出、乱码。

## 7. 障碍

- 无。MuPDF `unknown keyword: 'Qq'` 警告为已知无害项；全程 PowerShell 跑 `uv run` 与 typst。

## 8. 停点

- **全章完结**（p.528–545，p.545 右栏空白，下一页 p.546 起为第 30 章）。本章无遗留录入停点；遗留事项仅 13 张 todofig（插图批次）与本报告第 4 节的照录疑点。

---

## 终校记录（Part IV，2026-11-24，待主会话登记）

核对员：ProofIV-ch29。范围：印刷页 p.528–545（18 页）。对照 `chapters/ch29.typ`、`figures/ch29-figures.typ`、`fig29-*.png`、`back-matter/answers.typ`（p.685）。**本轮只核对，未修改任何源码或登记文件。**

### 1. 实际逐页看过的页

p.528、529、530、531、532、533、534、535、536、537、538、539、540、541、542、543、544、545 —— 共 **18 页全部**用 ViewImage 逐页看 200 dpi 整页图（`build/agents/ProofIV-ch29/scan/p0528.png` … `p0545.png`）。疑点另用 PyMuPDF 局部放大 500–600 dpi，脚本 `build/agents/ProofIV-ch29/zoom.py`，图片在 `build/agents/ProofIV-ch29/zoom/`：`figref529-1.png`、`figref531-1.png`、`fig29-7b-1.png`、`fig29-7c-1.png`、`fig29-16-1.png`、`fig29-16-mid-1.png`（600 dpi）、`fig29-17-1.png`。另单独查看位图 `fig29-1.png`、`fig29-2a.png`、`fig29-5a.png`、`fig29-9.png` 四张。

### 2. 逐项结论

- **正文逐字**：除下列新发现与已登记照录项外，p.528–545 正文与扫描逐字一致，未发现新的漏字、增字、错字或断字还原错误。OCR 文字层全程仅用于定位，未作录入依据。
- **公式／分数／指数／正负号／小数点／单位**：全部一致。核对过 `cal(E)=El`、`cal(E)=E₁l₁+E₂l₂`、`V=RI`、`IV=I₁V+I₂V`、`IV=IV₁+IV₂`、`1000×1.6×10⁻¹⁹`、`3×10⁻¹⁵`、`10⁵`、`6.4×10⁻⁹`、`4.0×10¹⁰`、`3.0×10¹⁰`、`0.91×10⁻³⁰`、`2.5×10³×1.6×10⁻¹⁹`、`6.25×10¹⁸`、`5×10⁻³`、`1.2×10⁻³`、单字符 `½qV`、`⅓`，以及 °K/°C、gm/cm³、mm² 等写法。
- **节标题与小标题**：§29-1…§29-5、小标题 `_A. Ionized Gases._` / `_B. Thermionic Emission._` / `_C. Electrons in Metals._`、`FOR HOME, DESK, AND LAB`、`FURTHER READING` 均与扫描一致；章首页装饰大小写按目录 Title Case 处理（既有约定）。
- **页界注释 `/* p.N */` 与跨页断词**：13 处行内拼接 `view/the`、`pre/vented`、`conductors/by`、`receives/the`、`higher/potential`、`retarding/force`、`and/sometimes`、`ther/mal`、`shall/study`、`differ/ences`、`is/made`、`poten/tial`、`process/continues`，以及 `// p.543`、`// p.544`、`// p.545` 行间标记，断词点与扫描一致，未补字、未断行。
- **习题／栏目题号连续性**：题 1–27 连续，无跳号、无重号；p.545 右栏空白，与录入报告一致。普通 Problems 无答案，未为其编造答案。
- **图号／图题／出处／正文引用**：全章 27 个 `#fig` 占位（含 29-2a/b、29-5a/b、29-10a/b、29-22a/b/c 等子图号），图号与图题逐字与扫描一致；已登记的 p.541 图题无编号 "For Problem 6."、p.543 图号残缺 "·20" 两项复核仍一致，维持照录，不重复列为新发现。新发现 p.529 图号引用空格差异（见第 3 节）。
- **图中标签／刻度／箭头／子图**：刻度（29-4 的 E₁/E₂/l₁/l₂、29-10a 的 100/200/300、29-10b 的 10,000、29-11 的 .4/.8/1.2/1.6 与 20/60/100/140、29-22a/b 的 5/10/15 与 200/400/600）、箭头方向与极性 ±、A/B/C/α/β/T₁/T₂/M/R₁/R₂ 标注均与扫描一致；新发现 3 项插图差异（见第 3 节）。抽查的 4 张位图与扫描对应图内容一致。
- **带星 short problems 与书末 Answers**：ch29 带星题共 **10 条**（1、2、3、4、9、10、14、15、16、22；见 `chapters/ch29.typ` 的 `#short-problem`）。`back-matter/answers.typ:637-657`（印刷 p.685，`chapter 29` 区块）答案恰为 1、2、3、4、9、10、14、15、16、22，**一一对应，无多无少，内容未见差异**；普通题 5–8、11–13、17–21、23–27 无答案，正确。

### 3. 差异清单（每条：印刷页｜源码位置｜当前内容→扫描正确内容｜分类｜证据文件）

1. p.529｜`chapters/ch29.typ:22`｜当前 `Fig. 29-2 (a)` / `Fig. 29-2 (b)`（连字符与括号间有空格）→ 扫描 `Fig. 29-2(a)` / `Fig. 29-2(b)`（**无空格**）｜**录入订正**｜`build/agents/ProofIV-ch29/zoom/figref529-1.png`（500 dpi）。说明：p.531 扫描同类写法作 `Fig. 29-5 (a)` / `Fig. 29-5 (b)`（有空格，证据 `zoom/figref531-1.png`），原书自身混用，建议照录各处原样，即仅把 p.529 两处空格去掉。两处方括号后的逗号扫描与源码均有，无误。
2. p.533｜`figures/ch29-figures.typ:156`（`fig-29-7()` 中 `meter((76, 58), 12)` 采用默认 `needle: true`）｜当前重绘电流计圆圈内画有一条斜指针 → 扫描圆圈**为空、无指针**｜**录入订正（插图）**｜`build/agents/ProofIV-ch29/zoom/fig29-7c-1.png`（500 dpi；另 `fig29-7b-1.png`）。同图 high resistance、current meter、potential difference 标注与两个向下箭头与扫描一致。
3. p.541｜`figures/ch29-figures.typ:279-301`（`fig-29-17()`）｜当前重绘三幅回路下方**未画子图编号** → 扫描每个回路下方均印有 `(1)`、`(2)`、`(3)`｜**录入订正（插图内容遗漏）**｜`build/agents/ProofIV-ch29/zoom/fig29-17-1.png`（500 dpi）。三幅图的 A/B/C 标注、电池极性（左 + 右 −）、(2) 的 A–C 双线与 (3) 的 C 处平行板均与扫描一致。
4. p.540｜`figures/ch29-figures.typ:273-275`（`fig-29-16()` 两条非实线曲线均用 `dash: "dashed"`）｜当前两条均为同种长划虚线 → 扫描最陡一条为长划虚线（dashed）、中间一条为短划虚线／点线；原书图题文字分别称 `dotted curve`（元件 1）与 `dashed curve`（元件 2）｜**存疑待裁定（插图线型，低优先级）**｜`build/agents/ProofIV-ch29/zoom/fig29-16-1.png`（500 dpi）、`zoom/fig29-16-mid-1.png`（600 dpi）。图题文字本身与扫描一致，仅图中线型区分待插图批次确认；不影响文字与数值内容。

### 4. 版式还原／扫描左缘裁切（非录入错误，分类：原书如此）

- p.533｜节标题处｜扫描首字符被左缘裁切，形作 `?9-2 Measurement of Potential Difference`；源码用 `==` 自动编号 29-2，自然正确｜**原书如此**｜`build/agents/ProofIV-ch29/scan/p0533.png`
- p.535｜节标题处｜同类裁切，形作 `?9-4 Current versus Potential Difference`；源码自动编号 29-4｜**原书如此**｜`build/agents/ProofIV-ch29/scan/p0535.png`
- p.539｜Fig. 29-13 图题｜扫描首字符裁切，形作 `?9-13 I-V curves for two circuit elements.`；源码按图序取 29-13（同 p.141／p.319／p.521 等已登记同型）｜**原书如此**｜`build/agents/ProofIV-ch29/scan/p0539.png`

### 5. 未决项与边界说明

- 第 3 节第 4 条 Fig. 29-16 中间曲线线型：扫描为短划虚线（图题称 dotted），源码两条均作 dashed；需插图批次确认是否改用 dotted。此为图中线型呈现问题，不影响文字与数值内容。
- REVISIONS 第三节与本报告前半已登记的存疑照录项（p.530 `l_2` 后无逗号、p.532 "the plates discharging"、p.536 脚注 measurements 后无逗号、p.541 图题无编号、p.543 "·20" 与 T₁ 后无逗号、p.539 for/of、p.540 difference 单数、p.544 括号空格与 passing 后无 the、p.545 Fink 双句号）本次逐页复核仍与扫描一致，维持照录，未重复列为新发现。
- 本轮严格遵守"只核对、不修订"：未改动 `chapters/`、`figures/`、`back-matter/`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、`common/`、`main.typ`；未 git add/commit/push；未编译整书；Python 调用一律经 `uv run`。

### 主会话复核合入（2026-11-24）

- 已按 `REVISIONS.md` 第十节合入 3 条订正：p.529 两处 `Fig. 29-2(a)/(b)` 去空格（p.531 的同类空格原书存在，不改）；Fig. 29-7 电流计去斜指针；Fig. 29-17 三幅回路补 `(1)(2)(3)`。主会话已看图确认指针与子图号。
- 成书复核：`build/agents/ProofIV-review/book-29-17.png` 显示三个子图号位置正确、无重叠。
- 未决：Fig. 29-16 中间曲线线型（dotted/dashed）维持现状，待裁定。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.528–545；成书 PDF 页 741–766（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：27 个图位（CeTZ 函数 20 个，其中相对复核前改动 20 个）；图类订正见第十五节。带 * 题 10 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 29-19 下标 `v_x`→`v_s`（据题 12(d) sidewise velocity）；29-20、29-21 改位图；29-6 阴影按扫描。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
