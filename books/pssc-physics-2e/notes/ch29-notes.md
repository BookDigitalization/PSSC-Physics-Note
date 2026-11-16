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
