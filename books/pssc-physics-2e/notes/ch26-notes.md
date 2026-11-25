# ch26 录入报告 — 第 26 章 Some Qualitative Facts About Electricity（前半）

录入员批次：new-ch26a（2026-11-16）

## ① 完成范围与逐页看图清单

- 完成：**印刷页 p.464–474**（全章 p.464–482 的前 11 页）。p.463 是 Part IV 扉页，未录入正文（由 main.typ `#part` 处理）。
- 逐页看图（200 dpi 整页，全部 11 页）：
  - p.464 章首页（左半装饰大字，右半正文；章名按 Contents Title Case 作 "Some Qualitative Facts About Electricity"）
  - p.465、p.466、p.467、p.468、p.469、p.470、p.471、p.472、p.473、p.474
- 局部放大核对（500 dpi / 2.5× clip，`build/agents/new-ch26a/clips/`）：
  - p.464 段 1–2 斜体（gravitational force、magnetic、electric、magnet、electricity 斜体；amber、`"elektron,"` 不斜体）
  - p.466 Fig. 26-2 (a)(b) 图题
  - p.468 p.468 右栏页末标点（"The leaves fall immediately,"**逗号**接 p.469）及 Fig. 26-4 图题
  - p.469 Fig. 26-6 图题
  - p.471 Fig. 26-8 图题
  - p.473 Fig. 26-15 图题（断字 circu-lar → "around the circular form"）、"B" batteries 句（"shoved"）
- 改动文件：`books/pssc-physics-2e/chapters/ch26.typ`（新建）、本笔记、`build/agents/new-ch26a/` 临时文件。未 git，未改其它文件。

## ② unclear / todofig 清单

- `#unclear`：**无**。全部文字均确认后录入。
- `#todofig`：**16 个**（26-1 … 26-16，均在源码 `// FIG 26-N: …` 注释登记类型与印刷页）：
  - 照片：26-1（p.465）、26-2 四幅（p.466 页顶 (a)(b) + p.467 页顶 (c)(d)，合并为一个占位并全录四段图题）、26-3（p.468）、26-7 三幅（p.470）、26-12（p.472）、26-14（p.473）、26-15（p.473）
  - 线条图：26-4（p.468）、26-5（p.468）、26-6（p.469）、26-8（p.471）、26-9（p.471）、26-10（p.471）、26-11（p.472）、26-13（p.472 剖面示意图）、26-16（p.474）
- Fig. 26-2 的 (c)(d) 两幅在 p.467 页顶，图题合并写入 p.466 处的单个 todofig（`// FIG 26-2` 注释已注明分页位置）。

## ③ 疑似原书错误

- 未发现。p.473 "The three radio "B" batteries … equivalent to 180 flashlight cells in series" 与 p.465–466 的电荷描述均照录。
- 注意（非错误）：p.471→472 页界断词 "re-spond"、p.473→474 页界断词 "electrom-eter"，均按规则还原为完整单词 respond / electrometer，页界标记置于词内。

## ④ 新发现的表外写法

- 无新词条。本章无公式、无习题、无 FOR HOME, DESK, AND LAB 栏目；脚注沿用 ch23 口径（`#set footnote(numbering: "*")`，原书以 * 标记，共 5 条：p.465、p.466、p.468、p.473、p.474）。
- 斜体口径照旧：原书斜体用 `_…_`（positively charged、conductors、insulators、electrostatic induction、induced charges、gold-leaf electroscope、electrometer、electric current、steady current、electrically neutral、body _A_ 等）。

## ⑤ 单章编译结果

- `typst compile build/agents/new-ch26a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（12 页：前置 4 页 + 正文 8 页）。
- 导出 PNG（--pages 4-12 --ppi 110）逐页核对：章标题 "26. Some Qualitative Facts About Electricity"、节号 26-1…26-9、5 条脚注在页底、16 个 todofig 占位与图题、结尾停在 "The charged molecular fragments or more complex units are"——均与扫描一致。

## ⑥ 障碍

- 无。扫描页眉（如 `26-2 · ELECTRIC FORCES BETWEEN THE BUILDING BLOCKS OF MATTER`）按规则剔除；MuPDF `unknown keyword: 'Qq'` 警告已知无害。

## ⑦ 停点（下一批接续）

- 本章剩余：**p.475–482**。下一批从 p.475 顶接续，上文末句为：
  "...The charged molecular fragments or more complex units are"（p.474 右栏末，句子未完，**切勿凭上文语境补写，必须从 p.475 扫描看图续录**）。

---

# ch26 录入报告（续录批次：p.475–482，全章完）

> **本续录报告由主会话复核补写**（第九批录入 agent 因服务端错误中断未产出报告），依据 `chapters/ch26.typ` 源码、扫描页与 `build/agents/cont-ch26/` 遗留产物写成。正文本身未由本报告作者改动，以下内容均为对现状的核对记录。

## ① 完成范围与逐页看图清单

- 续录 `books/pssc-physics-2e/chapters/ch26.typ` 末尾：p.475–482，覆盖 §26-10 The Cloud Chamber（p.475）、§26-11 Conductivity of Solutions（p.476）、§26-12 Electrons in Metals（p.477）、§26-13 Diodes, Electron Guns, Cathode-Ray Oscilloscopes（p.479）、FOR HOME, DESK, AND LAB 栏目（题 1–24）与 FURTHER READING。**全章（p.464–482）至此录完，章末为 FURTHER READING 书目。**
- 断点衔接：p.474/475 跨页句按 p.475 扫描续完，行内拼接 `The charged molecular fragments or more complex units are/* p.475 */ called _ions_; and a gas containing ions is said to be _ionized_.`（源码 ch26.typ:170），与扫描一致。
- 其余跨页点（均经扫描核对为干净词边界，无断词还原）：
  - p.476/477 `no outside ionizing agent is` → `needed.`（行内 `is/* p.477 */ needed`）；
  - p.477/478 `the speeds of the particles` → `must increase`；
  - p.479/480 左栏末 `It` → p.480 右栏首 `can therefore be used as a valve`；
  - p.480/481 `and then` → `discharges them suddenly`；
  - p.481/482 在 FOR HOME 栏目内（题 9 → 题 10）。
- 改动文件：`chapters/ch26.typ`（末尾续写）、本笔记、`build/agents/cont-ch26/` 临时文件。未动其它文件，未 git。
- **逐页看图清单（9/9 全部整页复核，主会话 2026-11-16 逐页看图）**：p0474（断点核对）、p0475、p0476、p0477、p0478、p0479、p0480、p0481、p0482（`build/agents/cont-ch26/pages/`，cont-ch26 agent 渲染遗留）。另 `build/agents/cont-ch26/clips/` 存有 12 张局部放大裁剪（p475-cap18、p476-cap19、p478-cap22、p480-cap25/26、p481-cap27、p481/p482 左右栏等，系 cont-ch26 agent 的图题核对遗留产物）。
- 页界标记（源码内，本批新增）：`are/* p.475 */`（行内）、`// p.476`、`/* p.477 */`、`/* p.478 */`、`// p.479`、`/* p.480 */`、`/* p.481 */`、`// p.482`。

## ② unclear / todofig 清单

- `#unclear`：**全章 0 处**（本批亦无新增）。
- `#todofig`：**全章 27 个，本批新增 11 个**（26-17…26-27，均占位待插图批次，`// FIG` 注释登记类型与印刷页）：
  - 照片：26-17（p.475 左栏上部，X 射线电离装置）、26-18（p.475 右栏下部，Blackett 云室 α 径迹）、26-19（p.476 左栏上部，简易扩散云室）、26-20（p.476 左栏下部，α 径迹俯视）、26-22（p.478 页顶跨全宽，热电子发射装置）、26-23（p.479 右栏上部，商品二极管）、26-27（p.481 左栏下部，示波管屏面径迹）
  - 线条图：26-21（p.477 页顶跨全宽，液体导电装置）、26-24（p.479 右栏下部，电子枪）、26-25（p.480 左栏上部，偏转板静电计）、26-26（p.480 左栏下部，第二对偏转板）

## ③ 疑似原书错误

- **无**。本批（p.475–482）未发现疑似原书错误，正文数字与文字经逐页看图核对一致。
- 注意（非错误）：p.479 节标题在扫描左缘被裁去 "26-"（印作 "13 Diodes, …"），按节号序列还原为 26-13，属扫描裁切（同 ch24 图 24-17 先例）；节号由模板自动呈现，不影响内容。

## ④ 新发现的表外写法

- 无新词条。本批无公式、无脚注、无 #table；FOR HOME 栏目写法沿用前半批（`#sidebar` + 有序列表，short-problem 星号题混排）。

## ⑤ 章末要素统计

- FOR HOME, DESK, AND LAB：1 处 `#sidebar`，题 1–24（题 1–9 原书 p.481、题 10–24 原书 p.482，源码有页界注释）。
- short-problem（带 `*`）：**13 处**——题 1、2、4、5、8、9（p.481）＋ 题 10、11、17、18、19、21、24（p.482），节号标注 26-1…26-13，与扫描页星号逐一吻合。
- FURTHER READING：4 条书目（BOYS、FINK & LUTYENS、HOLTON & ROLLER、WEISSKOPF），标点逐字核对一致。
- 无独立 `#exercise`、无 `#table`。

## ⑥ 单章编译结果

- `typst compile build/agents/new-ch26a/main.typ build/agents/new-ch26a/verify.pdf --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（stdout/stderr 均空，rc=0，2026-11-16 主会话亲跑复核）。
- 输出 **19 页**（模板 front matter 4 页 + 正文 15 页），章末 FURTHER READING 完整呈现。

## ⑦ 旧停点表述已被取代

- 本笔记前半 §⑦「本章剩余：p.475–482 / 下一批从 p.475 顶接续」的停点表述**已被本续录批次取代**：全章 **p.464–482 已录完**，无遗留页。旧正文一字未改（本报告为 append-only 追加）。
- 后续工作：插图批次（26-1…26-27 共 27 张 todofig）、逐章核对。

---

## 终校记录（Part IV，2026-11-24，待主会话登记）

> 本次为**只核对、不修订源码**。渲染、看图、放大脚本与证据均在 `build/agents/ProofIV-ch26/`。
> 页码一律按源码 `// p.N` / `/* p.N */` 标记取，不估算。

### ① 实际逐页看过（19/19）

- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 464-482 --dpi 200 --out build/agents/ProofIV-ch26/scan`，输出 `p0464.png`…`p0482.png` 共 19 张（PDF 488–506）。
- **逐页 ViewImage 整页看图**：p.464、465、466、467、468、469、470、471、472、473、474、475、476、477、478、479、480、481、482（全部 19 页，无遗漏）。
- 局部放大：`uv run --with pymupdf python build/agents/ProofIV-ch26/zoom_clips.py` 及 `zoom_clips2.py`，500 dpi，输出 `build/agents/ProofIV-ch26/clips/`（p465 页界两栏、p466 页顶、p472 Fig.26-13、p479 节标题、p480 Fig.26-25/26、p482 公式、几处图号前缀）。
- 对照对象：`chapters/ch26.typ`（全文）、`figures/ch26-figures.typ`（全文）、ch26 相关位图（抽查 `fig26-17.png`、`fig26-2a.png`）、书末 `back-matter/answers.typ` 与扫描 `build/agents/ProofIV-ch26/answers/p0684.png`。

### ② 逐项结论

1. **正文逐字**：19 页逐字对照。除下表 p.465 页界标记误置外，**未发现文字录入差异**；章名 Title Case、斜体、引号、破折号、标点均与扫描一致。本章脚注 5 条（p.465、466、468、473、474）文字一致。
2. **公式/分数/指数/正负号/小数点/单位**：本章无正文公式；仅 p.482 题 22、23 各两处科学记数法（`3×10⁻¹⁰`、`6×10⁻⁶ newton`），500 dpi 放大确认系数、指数、单位与源码一致。图注中的数字（180 flashlight cells、107A、349; 1925、26-11 等）一致。
3. **节标题与小标题**：`26-1`…`26-13` 全部与扫描一致；FURTHER READING 四条书目逐字一致。**p.479 节标题扫描左缘裁去 "26-"，印作 "13 Diodes, Electron Guns, Cathode-Ray Oscilloscopes"**（500 dpi 确认），本批续录笔记 §③ 已登记，源码节号由模板自动生成 26-13，非新发现。
4. **页界注释 `/* p.N */`**：逐点核对源码全部页界标记，**仅 p.465 一处误置**（见下表）；其余位置：p.464→465 `simple/* p.465 */`、p.465→466 `we say the/* p.466 */ object`、p.466→467 `// p.467`、p.467→468 `The/* p.468 */`、p.468→469 `immediately,/* p.469 */`、p.469→470 `charge/* p.470 */`、p.470→471 `// p.471`、p.471→472 `_A_,/* p.472 */`、p.472→473 `observed/* p.473 */`、p.473→474 `electrom/* p.474 */eter`、p.474→475 `are/* p.475 */`、p.475→476 `// p.476`、p.476→477 `is/* p.477 */`、p.477→478 `particles/* p.478 */`、p.478→479 `// p.479`、p.479→480 `It/* p.480 */`、p.480→481 `and then/* p.481 */`、p.481→482 `// p.482` —— 均与扫描实际跨页点吻合。
5. **跨页断词**：`electrom-/eter`（p.473→474）、`The leaves fall immediately,`（p.468 末逗号）、`The charged molecular fragments or more complex units are`（p.474 末）等衔接均按扫描还原；p.475 左栏末 `radia-`→右栏首 `tion` 属**同页分栏**（源码未误标页界），正确。
6. **FOR HOME 栏目题号连续性**：题 1–9 在 p.481、题 10–24 在 p.482，1→24 连续无缺；含 (a)(b)(c) 子问与 (Section N.) 标注均逐字一致。
7. **Fig. 26-N 图号/图题/出处/正文引用**：Fig. 26-1…26-27 共 27 幅，编号、图题全文、出处（Fig. 26-18 Blackett `107A, 349; 1925`、Fig. 26-14 `"B" batteries` / `180 flashlight cells`、Fig. 26-19 `Dry Ice`/`methanol` 等）与扫描逐字一致；正文引用 26-1…26-27 全部存在且正确。图 26-2 的 (a)(b) 在 p.466 页顶、(c)(d) 在 p.467 页顶，源码合并为单个 `#fig`，图题四段文字齐全，与既有笔记登记一致。部分扫描图题首位数字被左缘裁切（如 p.475 图 26-17、p.477 图 26-21、p.481 图 26-27 印作 `6-N`），属扫描裁切，源码按图序取全号 26-N，非录入错误。
8. **图中标签/刻度/箭头/子图**：CeTZ 线条图 26-4/5/6/8/9/10/11/13/16/21/24/25/26 的电荷符号、箭头、子图 (a)(b)(c) 结构与扫描一致；**3 处图中英文标签文字与扫描不符**（见下表，Fig. 26-13/25/26）。照片位图抽查 `fig26-17.png`（lead / A / suction pump 标注齐全）、`fig26-2a.png`，与对应扫描一致。
9. **星号 short problems ↔ 书末 Answers**：正文 13 个星号题（1、2、4、5、8、9、10、11、17、18、19、21、24）；`answers.typ:558–584` 的 chapter 26 块恰好这 13 条，p.684 扫描（PDF 708）左栏 "part IV, chapter 26" 逐条文字与源码答案一致。**普通题 13、22、23 无答案，扫描与源码均无**，未编造。

### ③ 差异清单

| # | 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|---|
| 1 | p.465 | `chapters/ch26.typ:34` | `think that the/* p.466 */ force between two bodies` → `the` 在 p.465 **左栏末**、`force` 在**同页右栏顶**，为同页分栏，此 `/* p.466 */` 应删（真正的跨页点在 `ch26.typ:39` 的 `we say the/* p.466 */ object`，p.466 页顶确为 `object is uncharged…`） | 录入订正（页界标记误置） | `clips/p465-left-bottom.png`、`clips/p465-right-top.png`、`clips/p466-left-top.png`、`scan/p0465.png`、`scan/p0466.png` |
| 2 | p.472 | `figures/ch26-figures.typ:153`（`fig-26-13`） | CeTZ 只标 1 处 `lens`（(66,14)）→ 扫描有 **2 处 `lens`**：中部（指向细导线右侧透镜）与右端（目镜），源码缺中部一处 | 录入订正（图中标签缺漏） | `clips/p472-fig26-13.png`、`scan/p0472.png` |
| 3 | p.480 | `figures/ch26-figures.typ:236`（`fig-26-25`） | `[position when no charge]` → `[position of spot when no charge on deflecting plates]`（扫描全称） | 录入订正（图中标签缩写） | `clips/p480-fig26-25.png`、`scan/p0480.png` |
| 4 | p.480 | `figures/ch26-figures.typ:249, 252`（`fig-26-26`） | `[horizontal deflectors (sweep)]`、`[vertical deflectors (signal)]` → `[horizontal deflectors connected to sweep]`、`[vertical deflectors connected to source of varying charge we want to measure]`（扫描全称） | 录入订正（图中标签缩写） | `clips/p480-fig26-26.png`、`scan/p0480.png` |

### ④ 未决项

- 上述 4 条为本次全部差异，**待主会话登记后按"先登记再改源码"处理**；本次未修改 `chapters/`、`figures/`、`back-matter/`、`REVISIONS.md` 及任何其它源码，未 git add/commit/push，未编译整书。
- p.479 节标题缺 `26-`、若干图号首位被扫描左缘裁切、Fig. 26-2 四幅图题合并呈现——均为既有笔记已登记项，本次复核一致，不列为新发现。
- `fig26-17.png` 位图底部带入原书图题首行（`X rays ionize the air at A. When this air with the ions`），与 Typst caption 文字存在视觉重复；属插图裁切范围问题，内容终校不处理，移交插图／版面阶段。
- 图 26-4、26-6 等在扫描中为示意图，CeTZ 重绘的几何布局与扫描不完全相同（如 Fig. 26-4(b) 金属球上 `+` 号数量），本次按"重现内容、不重现版面"口径未列为差异。

### 主会话复核合入（2026-11-24）

- 已按 `REVISIONS.md` 第十节合入 4 条订正：删除 p.465 误置的 `/* p.466 */`；Fig. 26-13 补第二处 `lens` 与右侧透镜；Fig. 26-25/26 三处标签按扫描恢复全称。主会话已看图确认 p.465 跨栏点与 Fig. 26-13 两处 lens。
- 成书复核：`just check` 967 页 / 361 书签、无警告；`build/agents/ProofIV-review/book-26-13.png` 目测两处 lens 与长标签均在画布内。
- 未决：`fig26-17.png` 底部重复图题首行仍属插图/版面阶段；本轮不改位图。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.464–482；成书 PDF 页 655–684（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：27 个图位（CeTZ 函数 13 个，其中相对复核前改动 13 个）；图类订正见第十五节。带 * 题 13 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
