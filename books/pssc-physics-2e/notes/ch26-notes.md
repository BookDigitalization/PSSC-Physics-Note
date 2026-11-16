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
