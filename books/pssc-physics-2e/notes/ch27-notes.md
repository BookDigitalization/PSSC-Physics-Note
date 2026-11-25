# ch27 录入报告（前半批次 new-ch27a）

录入员批次：**第 27 章前半**，Coulomb's Law and the Elementary Electric Charge，印刷页 **p.483–493**（全章 p.483–505 的前 11 页）。p.494–505 未动，留给后续批次。

## ① 完成页范围与逐页看图清单

已录入 p.483–493 全部内容，写入 `books/pssc-physics-2e/chapters/ch27.typ`。以下 11 页**全部逐页看过整页图**（200 dpi 渲染，`build/agents/new-ch27a/pages/p0483.png…p0493.png`）：

| 印刷页 | 看图 | 放大核对区域（PyMuPDF clip 400–600 dpi） |
|---|---|---|
| p.483 | ✔ | 章首页左栏全文三段（引言、27-1 节两段半）、脚注全文、10⁹ 上标、square 斜体 |
| p.484 | ✔ | 右栏全文三段、27-1 图题全文、斜体长句 "the force of one individual electric particle…" |
| p.485 | ✔ | 右栏全文四段＋行间公式 F = kQq/r²、27-2 / 27-3 图题（含 q_A/q_B = F_A/F_B 下标公式，500 dpi） |
| p.486 | ✔ | 左栏全文三段（Coulomb's law 斜体、opposite 斜体、Section 27-5）、右栏 27-3 节首段、Fig. 20-1 引用 |
| p.487 | ✔ | 27-5 / 27-6 / 27-7 图题全文（矢量记号 F⃗、F⃗₁…）、右栏正文三段（positive、not 斜体；box on page 491 引用） |
| p.488 | ✔ | 27-8 图题全文（四分图）、左右栏正文四段 |
| p.489 | ✔ | 整页图 27-9：总图题＋六条子图题 (a)–(f) 逐条确认 |
| p.490 | ✔ | 左栏全文（含 27-4 节标题）、27-10 / 27-11 图题、右栏正文 |
| p.491 | ✔ | 框内栏目全文（含 27-12 图题、1/r²、¼、4×¼=1、1/20）、框外左右栏正文、10⁻⁶ / 10⁻¹⁵ 上标；"below you" 后标点 600 dpi 复核 |
| p.492 | ✔ | 27-13 / 27-14 图题全文、右栏正文三段 |
| p.493 | ✔ | 左栏全文四段半、27-15 / 27-16 / 27-17 图题全文 |

页界标记（源码内）：`// p.483`、`/* p.484 */`、`// p.485`、`/* p.486 */`、`/* p.487 */`、`/* p.488 */`、`/* p.489 */`（行内，嵌在还原词 sur|face 之间）、`// p.490`、`/* p.491 */`、`/* p.492 */`、`/* p.493 */`。

**跨页点说明**：p.488 末行 "every metal sur-" 与 p.490 首行 "face." 之间隔整页图版 p.489。已按规则还原完整词，并写成 `sur/* p.489 */face`（块注释不产生空格，渲染为连续的 "surface"，页界标记仍精确落在原断点）。p.490 首行 "face. This rearrangement…" 因此位于 `/* p.489 */` 之后紧邻处，`// p.490` 单独标记放在该页第一段（"In the next section…"）前作辅助定位，源码有注释说明。

**双栏阅读顺序**：全部按左栏→右栏；p.491 加框栏目原书为框内双栏小字，按左栏→右栏顺序合并为单栏 `#sidebar`（处理方式同 ch23 的 p.414 栏目）。

改动文件：`chapters/ch27.typ`（新建）、本报告、`build/agents/new-ch27a/`（临时文件：main.typ、zoom*.py、渲染 PNG、out.pdf、c-*.png）。未动其它文件，未 git。

## ② unclear / todofig 清单

**`#unclear`：0 处。** 全部文字经放大核对后确认清晰，无凭 OCR 补写的内容。

**`#todofig`：17 幅**（27-1 … 27-17 全部），每幅均有紧邻 `// FIG 27-N` 注释记录类型、印刷页与图题全文：

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 27-1 | 照片＋线条图（(a) 扭秤示意 (b) 原始论文素描） | p.484 左栏 |
| 27-2 | 线条图（电荷平分三球示意） | p.485 左栏上 |
| 27-3 | 线条图（比较两电荷，F_A、F_B 矢量） | p.485 左栏下 |
| 27-4 | 半色调矢量场图（⊕/⊖ 中心辐射白箭头） | p.486 下部跨全宽 |
| 27-5 | 线条图（三固定电荷矢量合成） | p.487 左栏上 |
| 27-6 | 线条图（平面两电荷对 C 施力） | p.487 左栏下 |
| 27-7 | 线条图（均匀带电平面力场） | p.487 右栏上 |
| 27-8 | 半色调场线图四分（(a)–(d)） | p.488 顶部跨全宽 |
| 27-9 | 照片六张（草籽场线图样，子图题 (a)–(f) 已录入注释） | p.489 整页 |
| 27-10 | 线条图（平行板力场） | p.490 右栏上 |
| 27-11 | 电子显微镜照片（2500 ×） | p.490 右栏中 |
| 27-12 | 线条图（圆锥俯视立体示意，框内） | p.491 框内右栏 |
| 27-13 | 多重曝光照片（1 mm 网格、标尺 0–50） | p.492 顶部跨全宽 |
| 27-14 | 线条图（(a) 实物布置 (b) 示意画法） | p.492 左栏 |
| 27-15 | 线条图（电池反接示意） | p.493 右栏上 |
| 27-16 | 照片（micro-microbalance 全貌） | p.493 右栏中 |
| 27-17 | 照片（极板特写） | p.493 右栏下 |

图在数字版中的位置：跟随正文流放在原书所在页的内容区（个别整页图／跨全宽图因正文连续性放在相关段落后，FIG 注释均写明原书印刷页与位置）。

## ③ 疑似原书问题（均照录，未改）

1. **p.491 框内首段**："The plane is directly below you**:** and you look down on it" —— 冒号后接 "and"，语法上更常见为分号。经 600 dpi 放大复核，字形为上下两点（冒号），照录。**建议登记待定**（若后续批次或核对员在其它章见到同版式分号字形，可一并裁定）。
2. **p.493**："shown in Fig. 27-16 and 27-17" —— 通常应作 "Figs."，原书如此，照录。
3. **p.493**："the sphere moved under gravitation alone" —— 用 "gravitation"（非 gravity），同段上文皆用 "gravitational force"，原书如此，照录。
4. **p.487**："(A proof is outlined in the box on page 491.)" —— 指向 p.491 框，无误。

## ④ 新发现的表外写法（未登记进 TERMINOLOGY，仅报告）

- "grass seed"（p.488 正文，集合单数）与 "grass seeds"（p.489 图题）并存，均照原书。
- "micro-microgram"、"micro-microbalance"（p.491–493）：原书连字符复合词（旧式 micro-micro = pico-），照录，未加数字版注。
- "uncanceled"（p.484 两处）：美式拼写，照录。
- 章首段首词小型大写 "SO FAR,"，按 ch23 "ALTHOUGH" 先例录为全大写。

## ⑤ 单章编译结果

`typst compile build/agents/new-ch27a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（补图 27-8 前后各验证一次）。

导出 PNG（c-5…c-11，共 7 页正文）已与原书对应页逐段核对：章标题、四节标题（27-1 Force vs. Distance、27-2 Electric Charge and Electric Force、27-3 Electric Force Fields、27-4 Measuring Small Electric Forces，自动编号正确）、行间公式 F = kQq/r²、框内全部分数公式（1/r²、r²、¼、4×¼=1、1/20）、上标（10⁹、10⁻⁶、10⁻¹⁵）、图题矢量记号（F⃗、F⃗₁F⃗₂F⃗₃）、27-3 图题下标公式 q_A/q_B = F_A/F_B、跨页还原词 "surface"、脚注（* 编号）——渲染均正确。

## ⑥ 障碍

无。MuPDF `unknown keyword: 'Qq'` 警告为已知无害项。`#table` 本章未涉及（实验数据表在 p.494–505 后半批次）。

## ⑦ 停点（下一批接续）

- 本批止于 **p.493 左栏末句**："Let us note one more thing. As we haul the"（句子未完）。
- 下一批从 **p.494** 顶部接续 "As we haul the" 的宾语（p.494 未见，不得臆测）。
- 未录入页：p.494–505（含 27-5 节、实验数据表与章末 Problems）；p.493 右栏三幅插图已占位，无正文遗留。

---

# ch27 录入报告（续录批次：p.494–505，全章完）

> **本续录报告由主会话复核补写**（第九批录入 agent 因服务端错误中断未产出报告），依据 `chapters/ch27.typ` 源码、扫描页与 `build/agents/cont-ch27/` 遗留产物写成。正文本身未由本报告作者改动，以下内容均为对现状的核对记录。

## ① 完成范围与逐页看图清单

- 续录 `books/pssc-physics-2e/chapters/ch27.typ` 末尾：p.494–505，覆盖 §27-4 末段收尾、§27-5 The Elementary Charge（p.494 起，含 Table 1 与 Fig. 27-19 柱状图）、§27-6 A Large Electric Balance（p.497）、§27-7 The Constant in Coulomb's Law（p.498）、§27-8 Conservation of Charge（p.500）、§27-9 The Electric Charge of Electrons and Other Particles of Matter（p.500）、FOR HOME, DESK, AND LAB 栏目（题 1–24）与 FURTHER READING。**全章（p.483–505）至此录完。**
- 断点衔接：p.493/494 跨页句按 p.494 扫描续完，行内拼接 `As we haul the/* p.494 */ charged sphere up and down between the metal plates, it moves at the same terminal velocity...`（源码 ch27.typ:129），与扫描一致。
- 其余跨页点（均经扫描核对）：
  - p.494/495 `you see that they are` → `all multiples of 0.00560 kg`（行内 `are/* p.495 */`）；
  - p.495/496 `When the plates are` → `uncharged and no electric force is acting`（行内 `are/* p.496 */`）；
  - p.496/497 `differences in the electric` → `force on each sphere`（行内 `electric/* p.497 */`）；
  - p.500/501 断词还原 `several ele-` + `mentary charges`（行内 `ele/* p.501 */mentary`，词界标记嵌在还原词内，同前半批 `sur/* p.489 */face` 做法）；
  - p.502/503、p.503/504 在 FOR HOME 栏目内（题 5→6、题 12→13）；题 24 止于 p.504，p.505 左栏为题 22、24 的插图，右栏为 FURTHER READING。
- 改动文件：`chapters/ch27.typ`（末尾续写）、本笔记、`build/agents/cont-ch27/` 临时文件。未动其它文件，未 git。
- **逐页看图清单（13/13 全部整页复核，主会话 2026-11-16 逐页看图）**：p0493（断点核对）、p0494、p0495、p0496、p0497、p0498、p0499、p0500、p0501、p0502、p0503、p0504、p0505（`build/agents/cont-ch27/pages/`，cont-ch27 agent 渲染遗留）。另 `build/agents/cont-ch27/` 根目录存有 45 张 z494…z505 局部放大裁剪（系 cont-ch27 agent 的图题/数字核对遗留产物）。
- 页界标记（源码内，本批新增）：`the/* p.494 */`（行内）、`are/* p.495 */`（行内）、`are/* p.496 */`（行内）、`electric/* p.497 */`（行内）、`// p.498`、`// p.499`、`Coulomb's law./* p.500 */`（行内）、`ele/* p.501 */mentary`（行内）、`// p.502`、`// p.503`、`// p.504`、`// p.505`。

## ② unclear / todofig 清单

- `#unclear`：**全章 0 处**（本批亦无新增）。
- `#todofig`：**全章 31 个，本批新增 14 个**（27-18、27-19、27-22…27-33，均占位待插图批次，`// FIG` 注释登记类型与印刷页）：
  - 27-18（p.494 中部跨全宽）线条图六分（Terminal Velocity / Driving Force 两列 (a)(b)(c)，标 v⃗₀、F⃗_e、F⃗_g、2F⃗_e）
  - 27-19（p.495 左栏下部）柱状图（五袋弹子质量，A–E）
  - 27-22（p.498 顶部跨全宽）线条图（(a) 加大极板面积 (b) 加大板距 2d）
  - 27-23（p.499 右栏上下两幅）照片（大电力天平 (a)(b)）
  - 27-24（p.501 右栏上部）线条图两幅 ((a) electron multiplier＋counter (b) metal bottle)
  - 27-25…27-33（p.502–505）FOR HOME 栏目内习题插图 9 幅（For Problem 2、3、4、5、6、7、12、22、24），其中 27-30 为坐标图（y 轴 Force of repulsion in 10⁻⁷ newtons，刻度 0/2.0/4.0；曲线在 x≈1.15 处陡升至峰后缓降）
- **录入遗漏（见 ③-2）**：Fig. 27-20、27-21 无 todofig 占位。

## ③ 疑似原书问题与录入疑点

1. **p.495 Fig. 27-19 图号漏印（疑似原书问题，已在源码注释登记）**：扫描 p.496 图题 "The masses of the five bags of marbles. …" 前无 "27-19" 编号前缀，而正文两处称 "as in Fig. 27-19" / "plotting these masses as in Fig. 27-19"，疑似原书漏印图号。源码 `// FIG 27-19` 注释已照录此情况，todofig 仍按正文引用号取 "27-19"。
2. **Fig. 27-20、27-21 缺 todofig 占位（录入遗漏，非原书问题；主会话复核发现，未代改正文）**：扫描 p.496 页顶跨全宽有两幅柱状图并带图题——
   - 27-20 The terminal velocities (measured in units convenient for this experiment) due to the electric part of the driving force acting on several plastic spheres. The terminal velocity due to the gravitational part of the driving force has been subtracted from the observed values.
   - 27-21 The terminal velocities of Fig. 27-20 replotted in order of increasing magnitude. Note that the magnitudes cluster around certain values which are whole-number multiples of the lowest one.
   正文（p.496，源码 ch27.typ:180）引用了 "plotted in Fig. 27-20" 与 "(Fig. 27-21)"，但 `chapters/ch27.typ` 中**没有** `#todofig("27-20")` / `#todofig("27-21")`，也没有对应 `// FIG 27-20` / `// FIG 27-21` 注释。需后续批次补两处占位（连同 `// FIG` 注释登记）。本报告按约定不代改正文。
3. 无其它疑似原书错误。本批数字经逐页看图核对一致（0.00560/0.02800/… kg、1030/1120/580/860、6.8/13.5/20.4/27.3、6.7×10⁻⁴、3.1×10⁻³、2.9×10⁻¹⁵、2.8×10⁻¹⁴、1.4×10⁻¹⁴、3.55×10⁻³、2.5×10¹¹、2.4×10⁻²⁸、2.306×10⁻²⁸、2×10⁻⁶⁴、10³⁶、6×10²³ 等，q = 3.55…/1.4… = 2.5×10¹¹ 算式自洽 ✓）。
4. 注意（非错误）：p.503 Fig. 27-30 坐标轴下方有铅笔手写 "distance from large sphere in cm"，非印刷内容，源码注释已注明未录。

## ④ 新发现的表外写法

- 无新词条。Table 1（p.495）用 `#table` 四列呈现，`SUPPOSED NUMBER OF MARBLES` 与 `MASS PER MARBLE` 两列照原书留空（扫描确认空白）；分式 `2\/sqrt(3)` cm（题 3 图 27-26 标注）写入 FIG 注释。
- 原书脚注续用 `*` 编号（章文件顶部 `#set footnote(numbering: "*")` 沿用前半批），本批新增 2 条：p.498（Eric Rogers，影片 "Coulomb Force Constant."）、p.499（影片 "Millikan Experiment."），原书分别印作 * 与 **，由脚注计数器自动编号呈现。

## ⑤ 章末要素统计

- FOR HOME, DESK, AND LAB：1 处 `#sidebar`，题 1–24（题 1–5 原书 p.502、题 6–12 原书 p.503、题 13–24 原书 p.504；p.503、p.505 页眉均为 FOR HOME, DESK, AND LAB，章末无独立 Problems 标题，源码注释已登记）。
- short-problem（带 `*`）：**7 处**——题 1（27-1）、题 8、9、10、11（27-3×4）、题 16（27-6）、题 20（27-7），与扫描页星号逐一吻合。
- FURTHER READING：3 条书目（BORN、MAGIE、MILLIKAN），标点逐字核对一致。
- Table 1：1 处 `#table`（p.495）。无独立 `#exercise`。

## ⑥ 单章编译结果

- `typst compile build/agents/new-ch27a/main.typ build/agents/new-ch27a/verify.pdf --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（stdout/stderr 均空，rc=0，2026-11-16 主会话亲跑复核）。
- 输出 **20 页**（模板 front matter 4 页 + 正文 16 页），Table 1、行间公式（q = 3.55×10⁻³/1.4×10⁻¹⁴ = 2.5×10¹¹、k = F r²/q₁q₂ 三行推导、最终 Coulomb 定律）与 FURTHER READING 均完整呈现。

## ⑦ 旧停点表述已被取代

- 本笔记前半 §⑦「p.494–505 未动，留给后续批次」的停点表述**已被本续录批次取代**：全章 **p.483–505 已录完**，无遗留正文页。旧正文一字未改（本报告为 append-only 追加）。
- 后续工作：插图批次（27-1…27-33，**含补建 27-20、27-21 占位**，共应有 33 张 todofig，现存 31 张）、逐章核对。

---

## 终校记录（Part IV，2026-11-24，待主会话登记）

### 核对范围与方法

- 对象：`chapters/ch27.typ`、`figures/ch27-figures.typ`、`figures/fig27-*.png` 位图；正文印刷页 p.483–505（23 页）逐页看图，另看 p.684 书末 Answers 的 chapter 27 区块。
- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 483-505 --dpi 200 --out build/agents/ProofIV-ch27/scan`（输出 `p0483.png`…`p0505.png`）；答案页 `p0681`…`p0685` 同命令。
- 放大：`uv run --with pymupdf python build/agents/ProofIV-ch27/zoom.py`，550 dpi 裁剪 p.496 两幅柱状图到 `build/agents/ProofIV-ch27/zoom/`。OCR 文字层仅用于定位，未作录入依据。
- 本轮**只核对、未修订任何源码/登记表**；REVISIONS.md 第三节已登记的 ch27 存疑项（p.491 框内冒号 `below you:`、p.493 `Fig. 27-16 and 27-17` / `gravitation alone`、p.495 Fig. 27-19 图号漏印、p.503 Fig. 27-30 铅笔手写轴标、p.496 Fig. 27-20/21 补建占位）复核后确认仍照原样，不计为新发现。

### 逐页看图清单（23/23 全部整页看过）

| 印刷页 | 看图 | 印刷页 | 看图 | 印刷页 | 看图 |
|---|---|---|---|---|---|
| p.483 | ✔ | p.490 | ✔ | p.497 | ✔ |
| p.484 | ✔ | p.491 | ✔ | p.498 | ✔ |
| p.485 | ✔ | p.492 | ✔ | p.499 | ✔ |
| p.486 | ✔ | p.493 | ✔ | p.500 | ✔ |
| p.487 | ✔ | p.494 | ✔ | p.501 | ✔ |
| p.488 | ✔ | p.495 | ✔ | p.502 | ✔ |
| p.489 | ✔ | p.496 | ✔（另 550 dpi 放大两图） | p.503 | ✔ |
| | | | | p.504 | ✔ |
| | | | | p.505 | ✔ |

另：p.684（Answers chapter 27 区块，定位用 p.681–683、p.685）。

### 逐项结论

1. **正文逐字／公式／数字／单位**：p.483–505 正文、行间公式（`$F=frac(kQq,r^2)$`、q_A/q_B=F_A/F_B、`$F = k frac(q_1 q_2, r^2)$`、q 的除法、k 的三行推导、最终 Coulomb 定律）、指数（10⁹、10⁻⁶、10⁻¹⁵、6×10²³、2×10⁻⁶⁴、10³⁶、2.306×10⁻²⁸ 等）、分数（¼、1/4、1/20、1/r²、2/√3 cm）、正负号与小数点（0.00560、0.02800、3.55×10⁻³、2.4×10⁻²⁸、2.306×10⁻²⁸ 等），**与扫描全部一致，无新录入错误**。
2. **节标题与小标题**：27-1…27-9 全部 9 个节标题文字与源码 `==` 标题一致；框内小标题 `THE ELECTRIC FORCE ON A CHARGE ABOVE A UNIFORMLY CHARGED PLANE`、`FOR HOME, DESK, AND LAB`、`FURTHER READING` 均一致。
3. **页界注释 `/* p.N */`**：14 处跨页点逐一按扫描核对，标记位置全部精确落在原书断点（含 `sur/* p.489 */face`、`ele/* p.501 */mentary` 两处嵌入还原词的断词），无错位、无漏标。
4. **跨页断词**：`surface`、`elementary` 还原正确；`As we haul the/* p.494 */ charged sphere…` 拼接正确。
5. **题号连续性**：FOR HOME, DESK, AND LAB 题 1–24 连续无跳号（p.502: 1–5；p.503: 6–12；p.504: 13–24）；章末无独立 Problems 标题，与源码注释一致。
6. **图号图题／出处／引用**：Fig. 27-1…27-33 共 33 幅，编号连续无缺；各图题文字、出处与正文引用（含 Fig. 20-1、Sections 27-1/27-2/27-3/27-4/27-6/27-7、Section 28-3、Section 26-13、Sections 8-3/8-7）均与扫描一致。27-19 图号漏印、27-20/21 补建占位已登记，复核无变化。
7. **图中标注**：CeTZ 重绘各图的子图号、电荷符号、矢量记号、标注文字（27-12 锥面标注、27-14 (a)(b)、27-18 六行对照、27-24 (a)(b)、27-27 四角电荷、习题图 27-25…27-33）整体与对应扫描图一致；**唯 p.496 图 27-20/27-21 的纵轴刻度与轴标题有差异，见下**。
8. **带星 short problems ↔ Answers**：本章 24 道习题中带星题恰为 7 道（题 1、8、9、10、11、16、20，源码分别 `#short-problem("27-1")`、`"27-3"`×4、`"27-6"`、`"27-7"`）；p.684 Answers 的 chapter 27 区块恰好这 7 条，题号与文字／数值全部对应且算式自洽（题 1：4.0×10⁻⁵→1.0×10⁻⁵ N；题 16：1.4×10⁻¹⁴/10=1.4×10⁻¹⁵ N；题 20：2.306×10⁻²⁸×10¹²≈2.3×10⁻¹⁶ N）。普通题（2–7、12–15、17–19、21–24）书末无答案，源码未编造答案。↔ 对应无误。

### 差异清单（待主会话裁定；本轮未改源码）

| # | 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|---|
| 1 | p.496 | `figures/ch27-figures.typ:268-283`（`fig-27-20`） | 纵轴刻度源码标 `5/10/15/20/30`（**缺 25**）→ 扫描为 `0/5/10/15/20/25/30`；纵轴标题源码 `Terminal velocity due to electrical driving force`（全小写、漏 `Due`）→ 扫描 `Terminal Velocity Due to Electrical Driving Force`（标题式大写） | 录入订正（插图重绘文字／刻度与扫描不符） | `build/agents/ProofIV-ch27/zoom/p496-fig27-20.png`；整页 `build/agents/ProofIV-ch27/scan/p0496.png` |
| 2 | p.496 | `figures/ch27-figures.typ:285-303`（`fig-27-21`） | 纵轴刻度源码仅标顶端 `30`（**缺 5/10/15/20/25**）→ 扫描为 `0/5/10/15/20/25/30`；纵轴标题同 #1（小写且漏 `Due`）→ `Terminal Velocity Due to Electrical Driving Force` | 录入订正（同上） | `build/agents/ProofIV-ch27/zoom/p496-fig27-21.png`；整页 `build/agents/ProofIV-ch27/scan/p0496.png` |

### 未决项

1. 差异 #1、#2 为插图重绘的刻度／轴标题，须按「先登记（TERMINOLOGY／REVISIONS）再改 `ch27-figures.typ`」口径处理；本轮只登记，未改源码。
2. 存疑（不作为确定差异）：`fig-27-20` 与 `fig-27-21` 的柱高数组数值并非严格互为重排（如 13 的个数 11 vs 13、28 的个数 3 vs 2），而正文称 27-21 为 27-20 的 "replotted in order of increasing magnitude"。两图聚类特征（6.8/13.5/20.4/27.3 四簇）一致、扫描柱高本身为半定量示意，逐柱不可精确核对；若插图批次追求完全自洽，可令两数组互为排序，但不改任何正文数字或结论。证据：同 #1、#2 放大图。
3. 已登记的 ch27 存疑项均维持「照录」，本轮未发现其它需要新增登记的原书排印疑点。
4. 本轮未编译整书、未 git 操作，未改 `chapters/`、`figures/`、`back-matter/`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、`common/`、`main.typ`。

### 主会话复核合入（2026-11-24）

- 已按 `REVISIONS.md` 第十节合入 Fig. 27-20/27-21 两处订正：纵轴改为 0/5/10/15/20/25/30 均匀刻度（柱高按同一比例缩放），轴标题改为 `Terminal Velocity Due to Electrical Driving Force`。主会话已看图确认扫描刻度与标题。
- 成书复核：`build/agents/ProofIV-review/book-27-20.png` 显示 8 格刻度与 Title Case 标题，无溢出；`just check` 967 页 / 361 书签、无警告。
- 未决：柱高数组非严格互为重排，属半定量示意，维持原数组，不改正文数字。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.483–505；成书 PDF 页 685–714（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：33 个图位（CeTZ 函数 24 个，其中相对复核前改动 24 个）；图类订正见第十五节。带 * 题 7 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：ch27 图整体重写（27-19/20/21 灰底白柱；27-12、27-20 标注）。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
