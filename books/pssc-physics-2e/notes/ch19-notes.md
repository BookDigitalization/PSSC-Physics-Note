# ch19 录入笔记（前半 p.318–327）

录入员：第 19 章录入员（前半）。章 19 Newton's Law of Motion（Part III — Mechanics），全章 p.318–334。

## ① 完成页范围 / 逐页看图清单 / 改动文件

- **完成 p.318–327 共 10 个印刷页**；p.328–334（章末 Problems / FOR HOME, DESK, AND LAB / 书末答案引用等）**未录入**，留给后续批次。p.317 为 Part III 扉页，不录入正文，由 `main.typ` 的 `#part` 处理。
- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 318-327 --dpi 200 --out build/agents/new-ch19a/pages`（输出 p0318.png … p0327.png，映射为 PDF 342–351）。
- **逐页 ViewImage 看图清单（10 张整页图全部看过）**：
  | 印刷页 | 图片 | 主要内容 |
  |---|---|---|
  | p.318 | p0318.png | 章首页：左半装饰大字 "chapter 19" / "Newton's law of motion"；右栏 3 段引论（AUTOMOBILES… / So far… _kinematics_ / _dynamics_ / Newton's law… For example,）；照片 19-1 |
  | p.319 | p0319.png | 跨栏版画 19-2；接上页 "For example," 段；节 19-1；Aristotle / Galileo 讨论；页眉 19-1 · IDEAS ABOUT FORCE AND MOTION |
  | p.320 | p0320.png | 接 "three kinds of motion"；节 19-2 Motion Without Force（Galileo 引文、law of inertia）；图 19-3 |
  | p.321 | p0321.png | 图 19-4（三幅 U 形斜面）；Galileo 斜面实验、惯性原理；末句 "Many of the motions Galileo analyzed, and" |
  | p.322 | p0322.png | 图 19-5a（频闪照片，跨栏）、19-5b、19-5c（照片）；Dry Ice puck 实验；"for about ½ mile!" |
  | p.323 | p0323.png | 节 19-3 Changes in Velocity When a Constant Force Acts；图 19-6（两幅照片）、图 19-7（频闪照片）；末句 "The puck started from rest and moved" |
  | p.324 | p0324.png | TABLE 1（数据表）、斜体表注、公式 Δv = (14 cm/sec²)Δt、图 19-8、节 19-4 |
  | p.325 | p0325.png | TABLE 2（数据表）、斜体表注、图 19-9、节 19-4 续（FΔt 正比）、节 19-5 Inertial Mass |
  | p.326 | p0326.png | 公式 FΔt = mΔv.、inertial mass 定义、双 puck / model railroad cars / 银与金实验 |
  | p.327 | p0327.png | m = m₁ + m₂；flashbulb / 化学反应守恒；节 19-6 Inertial and Gravitational Mass；图 19-10；末句 "In fact, such experiments have been done" |
- **放大裁剪（3 轮批量 + 1 次停点确认，共 31 张 400 dpi clip，全部经 ViewImage 核对）**：
  - `clip.py`（9 张，p.319–321）：图 19-2 编号、节 19-1、p.319 右栏、p.320 左栏、Galileo 引文、图 19-3/19-4 图题、p.321 左右栏引文。
  - `clip2.py`（12 张，p.322–324）：图 19-5a/b/c、19-6、19-7、19-9 图题；"½ mile"；"10/24 second"；TABLE 1 表头与数据、斜体表注、行间公式、p.324 左右栏文字。
  - `clip3.py`（9 张，p.325–327）：TABLE 2 表头与数据、斜体表注、(14/28 cm/sec²)Δt 段、FΔt = mΔv.、m 定义段、"same inertial mass" 段、m = m₁ + m₂、图 19-10 图题、节 19-6 开头。
  - `327-right-bottom.png`：确认 p.327 右栏末句（停点）。
  - 裁剪图与脚本均放 `build/agents/new-ch19a/clips/`、`build/agents/new-ch19a/clip*.py`。
- **OCR 只用于定位，未复制文字层**。所有文字、数字、公式按整页图 + 放大 clip 逐字录入。
- **改动文件（仅限任务允许范围）**：
  - 新建 `books/pssc-physics-2e/chapters/ch19.typ`
  - 新建 `books/pssc-physics-2e/notes/ch19-notes.md`（本文件）
  - `build/agents/new-ch19a/`：`pages/`、`clips/`、`clip.py`、`clip2.py`、`clip3.py`、`main.typ`、`out.pdf`、`c-05.png…c-12.png`、`text.txt`
  - 未改任何其它文件；未执行 git 操作。

## ② unclear / 不确定处 / todofig 清单

- **`#unclear`：0 处**。所有曾不确定的字、数字、编号均经 400 dpi clip 放大确认后录入，未凭常识或记忆补写。
- **插图占位 `#todofig`（12 处，均附 `// FIG 19-N: 类型、印刷页、图题全文` 注释；本批次不重绘、不裁剪）**：
  | 图号 | 印刷页 | 类型 | 图题（去掉编号前缀后的 caption） |
  |---|---|---|---|
  | 19-1 | p.318 右栏下部 | 照片（推/拉小船两幅） | All pushes and pulls are called forces. |
  | 19-2 | p.319 顶部通栏 | 线条画/版画（马车与马） | Steady motion seems to require a steady force.（原书编号作 `9-2`，见③） |
  | 19-3 | p.320 下部通栏 | 线条图（三幅斜面） | From observing motion on inclined planes, Galileo reasoned that motion along a horizontal plane is steady. |
  | 19-4 | p.321 顶部通栏 | 线条图（三幅 U 形轨道） | Galileo observed that a ball tends to rise to its original height regardless of the slope of the incline. With zero slope, the original height can never be reached. Therefore, motion along a horizontal plane should be perpetual. |
  | 19-5a | p.322 顶部通栏 | 频闪照片 | The motion of a Dry Ice puck. It moved from left to right while the light was flashed 24 times in 10 sec, or every $10/24$ sec. The scale at the bottom is in centimeters. Here is a close approach to the ideal situation of motion without force. The puck has a nearly constant displacement in equal time intervals. |
  | 19-5b | p.322 左栏中部 | 照片 | A Dry Ice puck, as described in the text, rests on a smooth glass surface. With such apparatus we can study almost frictionless motion. |
  | 19-5c | p.322 左栏下部 | 照片 | Dry Ice inside the puck changes into a gas which escapes through the hole in the bottom of the puck. |
  | 19-6 | p.323 右栏上部 | 照片两幅 (a)(b) | (a) Unstretched spring loop before being mounted on puck. (b) The loop extended. Whenever this loop is stretched the same definite amount, we seem to get the same force. |
  | 19-7 | p.323 下部通栏 | 频闪照片 | The flash photograph shows the puck being pulled to the right. The light flashes were separated by $10/24$ sec. A constant force was applied by keeping the loop extension constant. The displacement of the puck in each interval marked on the photograph has been measured and appears in Table 1. |
  | 19-8 | p.324 左栏下部 | 照片 | To apply twice the original force, we attach two identical loops to the puck. |
  | 19-9 | p.325 下部通栏 | 频闪照片 | The puck used in the first experiment is accelerated by twice the force used before. The interval between flashes is again $10/24$ second. |
  | 19-10 | p.327 右栏上部 | 线条图/照片（烧瓶 + Dry Ice bearing，图中标注 disc on Dry Ice bearing） | Apparatus used in an experiment to show that inertial mass does not change in chemical reactions. |
- **数据表（用 Typst `#table` 录入，含表头与斜体表注）**：
  - TABLE 1（p.324，`Data from Experiment Shown in Fig. 19-7`）：4 列 × 7 行。**放大后确认** change 列第 1 行为 `2.2`、第 7 行空白（第 N 行记 v(N+1)−v(N)）；数据 4.1/10.4/19.2/30.4/44.0/60.1/78.6、4.1/6.3/8.8/11.2/13.6/16.1/18.5、2.2/2.5/2.4/2.4/2.5/2.4/空。斜体表注含 "The value of $x$ is the position…"（放大后才确认是 `is`，不是 `in`）、`(2.4 cm/flash) (2.4 flashes/sec) = 5.8 cm/sec`、`duration $10/24$ sec.`
  - TABLE 2（p.325，`Data from Experiment Shown in Fig. 19-9`）：4 列 × 5 行。**放大后确认** change 列第 1 行为 `4.7`、第 5 行空白；数据 8.4/21.5/39.3/61.9/89.3、8.4/13.1/17.8/22.6/27.4、4.7/4.7/4.8/4.8/空。斜体表注为 "The flash rate was again 2.4 flashes per second."（放大后确认，不是 `The puck was again…`）。
  - 两表数据均与相邻行差值自洽，未凭常识改动任何数字。
- **图注处理**：按写法样例 `ch16.typ`，todofig 的 caption 去掉原书编号前缀（组件自身呈现 `Fig. 19-N`），含编号的图题全文记录在紧邻的 `// FIG` 注释里；图题正文逐字照录、不删减。

## ③ 疑似原书错误（一律照录，不改数字/说法）

1. **p.319 图 19-2 编号**：放大 clip 清楚显示原书图注编号作 **`9-2`**（首位 `1` 疑漏印；前后图号为 19-1、19-3，页眉为 19-1）。处理：`#todofig("19-2")`（项目编号规范），`// FIG 19-2` 注释里照录原书图题全文 `9-2 Steady motion seems to require a steady force.` 并注明疑点。
2. **p.327 节标题**：放大 clip 显示原书栏内作 **`9-6 Inertial and Gravitational Mass`**（页眉作 `19-6 · INERTIAL AND GRAVITATIONAL MASS`，首位 `1` 疑为栏外装饰大字被裁切/漏印）。处理：节标题只写节名 `== Inertial and Gravitational Mass`，节号由 `series.typ` 自动生成 19-6。
3. **p.319 节标题**：放大 clip 显示栏内作 **`-1 Ideas About Force and Motion`**（页眉作 `19-1 · IDEAS ABOUT FORCE AND MOTION`），同类现象。处理同上，节名照录、节号自动生成 19-1。
4. **p.324 正文**：`under influence of a constant force`（疑漏 `the`，放大确认原书即无 `the`），照录、未补写。
5. **p.326 正文**：`we define $m$ as $F Delta t / Delta v$`（放大确认，不是 `F/a` 或 `F/(Δv/Δt)`；同段后文才写 `m = F/a`），照录、未"纠正"。
6. **p.325 正文**：`we can find pieces that have the same inertial mass, pieces for which $F/a$ is the same.`（放大确认第一个短语是 `same inertial mass`），照录。
7. 表格 change 列 "第 N 行记 v(N+1)−v(N)、末行空白" 是原书表格固有形式，非错误，照录。

## ④ 新发现的表外写法（TERMINOLOGY.md 待定表未覆盖，一律照录，未自行现代化）

- `Dry Ice`（两词首字母大写，商品名式写法）、`cm/flash`、`flashes/sec`、`cm/sec`、`cm/sec²`（Unicode ²，沿用 ch05 既有写法）；公式内单位用 Typst 文本 `"cm/sec"`、`(14 "cm/sec²") Delta t` 等。
- `10/24` 作分数统一写 `$10/24$`（沿用 ch06/ch16 的 `/` 写法）；`½ mile` 写 `$1/2$ mile`；`TABLE 1`/`TABLE 2` 与斜体副标题 `Data from Experiment Shown in Fig. 19-7/19-9`。
- Galileo 引文省略号作 **`. . .`**（点间有空格的老式排版，两处），照录。
- 图引用的括号/空格形式混用：`(Fig. 19-6 a)`、`[Fig. 19-6(b)]`、`Fig. 19-5(a)`、`[Fig. 19-5(c)]`、`(as in Fig. 19-4, top)`，均照录未统一。
- 数字范围用 en dash `–`：`(1564–1642)`、`(1642–1727)`、`(384–322 B.C.)`；破折号用 em dash `—`（`bodies—flying … vibrating—we`、`composition—in fact`）。
- 矢量记号：本批次 p.318–327 **正文未出现半箭头矢量**（`F`、`a`、`Δv` 均为普通斜体量），故未使用 `arrow(bold(x))`；文件头注释已注明沿用 ch06 口径备查。
- 负指数 `$10^(-N)$` 括号形式：本批次无负指数公式，文件注释已声明该写法。
- 本批次范围**未出现**带 `*` 的 short problem、`FOR HOME, DESK, AND LAB` 栏目框或脚注，故未用 `#short-problem` / `#sidebar` / `#set footnote`；这些应在章末 p.328–334。

## ⑤ 单章编译结果

- `build/agents/new-ch19a/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(18)` / `#include "/books/pssc-physics-2e/chapters/ch19.typ"`。
- 命令：`typst compile build/agents/new-ch19a/main.typ build/agents/new-ch19a/out.pdf --root . --font-path fonts --ignore-system-fonts` → **退出码 0，stdout/stderr 均为空：无错误、无警告**。
- 导出 `c-05.png…c-12.png`（正文 8 页，模板 front matter 占前 4 页）逐页 ViewImage 核对内容：文字、公式、表格数据、图题、节号（19-1…19-6 自动编号正确）均与原书一致；页界 `/* p.N */` 行内标记未引入多余空格。
- **修复 1 处渲染问题**：表格下方两处斜体表注原写 `_[...]_`，渲染出字面方括号 `[ ]`（markup 模式下 `[` `]` 被当文本）。改为 `#emph[ ... ]` 后重新编译无错误无警告，重新导出 PNG 确认方括号消失、斜体生效。
- 文本层检查：`pymupdf` 提取 `out.pdf` 全文，确认表头为 `𝑣(cm/flash)` / `Δ𝑣(cm/flash)`（PNG 中斜体 v 易被误读为 r）、`14 cm/sec²`、`cm/flash` 等可搜索可复制。

## ⑥ 障碍 / 缺的组件

- `fonts/` 目录为空，但沿用上一批（new-ch16a 已成功编译出 out.pdf）的同一命令，`--font-path fonts --ignore-system-fonts` 下编译仍通过；未改动字体或 `common/`。
- PyMuPDF 渲染 clip 时反复打印 `MuPDF error: syntax error: unknown keyword: 'Qq'`（原 PDF OCR 层内容流问题），但所有 PNG 正常生成、内容可读，不影响录入。
- ViewImage 对**同一路径重复请求**返回 `[Image unchanged] An identical image is included elsewhere in this request.`，故 p.327 右栏停点改用新的 clip 文件 `327-right-bottom.png` 确认。
- 一次 `grep` 组合命令触发 Git Bash 致命错误（`add_item ... failed, errno 1`），随后改用 Grep 工具完成统计；不影响任何文件。
- 无缺失组件：`todofig`、`table`、`#align`、`#emph`、Typst 数学均可用。

## ⑦ 本段之外未录入的页

- p.328–p.334（本章其余 7 页，含章末 Problems、FOR HOME, DESK, AND LAB、可能的 FURTHER READING 与带 `*` 的 short problems）由后续批次录入。
- p.317（Part III 扉页）不录入。
- 全章图 19-1…19-10 均为 `#todofig` 占位，留待插图批次重绘/裁剪。

## ⑧ 停点（下一批从这里接续）

- **本批次停在 p.327 右栏末句 `In fact, such experiments have been done`**（原书无句号，段落跨页；源码中该句后为行内 `/* p.328 */` 标记，随后是说明注释）。
- 下一批请**从 p.328 开头续完这一句**（`…such experiments have been done …`，具体续文以 p.328 扫描为准，切勿凭记忆补写），再继续节 19-6 余下内容与章末部分。
- 下一批的章文件应**在现有 ch19.typ 末尾追加**，不要重复章首 `= 章名` 与 `#import`；注意 `/* p.328 */` 是本批次的行内页界，追加内容应接在该句之后（必要时把该标记调整为正确的跨页位置）。

## 续录批次（p.328–334，第七批）

> 本续录报告由主会话复核补写（第七批录入 agent 因服务端错误中断未产出报告），依据 `books/pssc-physics-2e/chapters/ch19.typ`、`original/Physics, 2nd Edition.pdf` 扫描页与该 agent 的 `build/agents/cont-ch19b/` 产物。如实标注来源，不虚构「agent 逐页看图」等无法证实的过程细节：下列逐页清单依据 `pages/` 下实际存在的 PNG 文件名列出，主会话另用 ViewImage 抽查 p.328 确认断点衔接。本次只追加本报告，不改任何 `.typ` 源码。

### 1. 完成页范围与断点衔接

- 完成印刷页 **p.328–334**，补完整章（全章 p.318–334）。正文已写入 `chapters/ch19.typ`（自 `/* p.328 */` 起），本补写仅补记录，不重录正文、不改 `.typ`。
- **断点衔接（以源码实际内容描述）**：前半批停在 p.327 右栏末句 `In fact, such experiments have been done`（原书无句号、段落跨页）。`ch19.typ:224` 在该句后紧跟行内 `/* p.328 */` 标记，续文为 `many times over. To within our best experimental accuracy, the inertial masses of all objects are proportional to their gravitational masses.` —— 即 p.328 左栏顶格续行 `many times over. …` 直接拼回、句子完整，未凭记忆补写。ViewImage 抽查 `p0328.png` 左栏首行确为 `many times over. To within our best experimental accuracy, the inertial masses of all objects are proportional to their gravitational masses.`，与源码一致。
- 本批新增 5 节（`== 节名` 自动编号 19-7 … 19-11）：19-7 Newton's Law: Dynamical Measurement of Force; Units（p.328）、19-8 Forces That Change, and Newton's Law（p.329）、19-9 How Forces Add; the Net Force（p.329）、19-10 The Vector Nature of Newton's Law（p.331）、19-11 Forces in Nature（p.331）。文件头另有 `#set footnote(numbering: "*")`（`ch19.typ:5`），p.328 起出现原书 `*` 脚注。

### 2. 逐页看图清单（依据 `build/agents/cont-ch19b/pages/` 下 PNG 文件名如实列出）

`pages/` 下共 **8 张 200 dpi 整页图**：`p0327.png`（断点核对）、`p0328.png`、`p0329.png`、`p0330.png`、`p0331.png`、`p0332.png`、`p0333.png`、`p0334.png`。同目录另有 `clips/` 放大图（`p327-break.png`、`p328-L1…R3`、`p329…p334` 分栏 clip、`cap-19-11…cap-19-19` 图题 clip、`note-p328-end.png`）、`c-05.png…c-19.png`（15 张 out.pdf 导出核对图）、`clip*.py`、`verify.py`、`text.txt`、`main.typ`、`out.pdf`、`verify.pdf`、`recheck.pdf`。主会话抽查：`p0328.png`（断点衔接）。

| 印刷页 | PNG 文件 | 源码对应内容要点（页码取自源码 `/* p.N */` / `// p.N` 标记） |
|---|---|---|
| p.327 | `p0327.png` | 断点核对：前半批末句 `In fact, such experiments have been done`；Fig. 19-10 图题 |
| p.328 | `p0328.png` | 续完断点句；19-6 收尾（kilogram/Sèvres、`m/m_s = a_s/a`）；节 19-7 起与 `*` 脚注；`F = m (Δv)/(Δt)`、`F = ma`、newton 单位 |
| p.329 | `p0329.png` | 节 19-8、19-9；Fig. 19-11 图题；`$10^5$` / `$10^8$ m/sec` 相对论段 |
| p.330 | `p0330.png` | Fig. 19-12 / 19-13 / 19-14 三张图题（矢量加法）；net force 正文 |
| p.331 | `p0331.png` | 节 19-10（`$arrow(bold(F)) Δt = m Δ arrow(bold(v))$`）、节 19-11 Forces in Nature；Fig. 19-15 图题 |
| p.332 | `p0332.png` | `#sidebar[FOR HOME, DESK, AND LAB]` 起（题 1–11）；Fig. 19-16（For Problem 11.） |
| p.333 | `p0333.png` | 题 12–23（`/* p.333 */` 在题 15 前）；Fig. 19-17（For Problem 21.）、Fig. 19-18（For Problem 23.） |
| p.334 | `p0334.png` | 题 24–34（`one/* p.334 */ rope` 跨页断字还原）；Fig. 19-19（For Problem 30.）；`=== FURTHER READING` 5 条书目，章末收尾 |

### 3. todofig / unclear 统计（Grep `ch19.typ`）

- **`#todofig`：全章共 21 张**；前半批 12 张（19-1 … 19-10，含 19-5a/5b/5c）未动，**本批新增 9 张**，编号清单：**19-11**（p.329）、**19-12**（p.330）、**19-13**（p.330）、**19-14**（p.330）、**19-15**（p.331）、**19-16**（p.332）、**19-17**（p.333）、**19-18**（p.333）、**19-19**（p.334）。全部占位、未重绘未裁剪，紧邻均有 `// FIG 19-N: 类型、印刷页、图题全文` 注释。
- **`#unclear`：全章 0 处**（Grep 无匹配），本批新增 0 处。
- 数据表：本批无新增（TABLE 1 / TABLE 2 在前半批）。矢量记号本批首次使用 `$arrow(bold(x))$`（Fig. 19-11…19-15 图注与 19-10 节），沿用 ch06 口径。
- `#short-problem`：全章 16 处，均为本批新增（前半批 0 处）。

### 4. 疑似原书错误／存疑照录（查源码 `// FIG` 注释）

- 本批 9 条 `// FIG` 注释中，仅 **1 处存疑照录**：`// FIG 19-17`（`ch19.typ:372`）记「原书图注无编号前缀，图题全文：For Problem 21.」，源码照录为 `#todofig("19-17")[For Problem 21.]`，未补编号前缀。
- 其余 8 条（19-11…19-16、19-18、19-19）`// FIG` 注释**无**存疑／错误记录。
- 前半批 `// FIG 19-2` 的「原书图注编号作 `9-2`（首位 1 疑漏印）」不属本批范围，已在旧笔记 ③ 登记，正文一字未改。
- 结论：本批未发现需改动的原书数字或结论错误；未新增 REVISIONS／TERMINOLOGY 改动（本补写也不改这些文件）。

### 5. 章末要素统计（Grep `ch19.typ`）

- **FOR HOME, DESK, AND LAB**：1 处（`#sidebar`，`ch19.typ:315–316`，p.332–334），栏目内 **34 题**（`^\s*\+ ` 计 34），无独立 Problems 标题。
- **FURTHER READING**：1 处（`=== FURTHER READING`，`ch19.typ:421`），**5 条书目**（COHEN；GALILEO GALILEI；GAMOW；KOESTLER；MURCHIE），章末以书目结束。
- **`#short-problem`：16 处**（全章＝本批新增 16），节号 19-1 / 19-2 / 19-3 / 19-4 / 19-5 / 19-6 / 19-7 / 19-9；题文 `(Section N.)` 照录。
- 脚注：文件头 `#set footnote(numbering: "*")`（`ch19.typ:5`），本批 p.328 起 1 处 `#footnote`（`ch19.typ:236`，Newton's first/second law 注）。

### 6. 单章编译结果（主会话亲自复核）

- `build/agents/cont-ch19b/main.typ` 存在，内容：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(18)` / `#include "/books/pssc-physics-2e/chapters/ch19.typ"`。
- 命令：`typst compile build/agents/cont-ch19b/main.typ build/agents/cont-ch19b/verify.pdf --root . --font-path fonts --ignore-system-fonts` → **退出码 0，stdout/stderr 均为空：无错误、无警告**。
- `uv run python`（pymupdf）复核 `verify.pdf` **共 19 页**。
- 目录内 `out.pdf`、`recheck.pdf`、`verify.pdf` 均存在；本批产物完整。

### 7. 与旧笔记的关系（append-only 声明）

- 旧第 **⑧** 节「停点」（及第 ① / ⑦ 节所写「p.328–334 留给后续批次」）**已被本续录批次取代**：ch19 全章 p.318–334 现已补齐，无未录入页。
- 旧正文（①–⑧ 各节）**一字不改**，保持 append-only；本次只在文件末尾追加本报告。不改任何 `chapters/*.typ`，不改 CHECKLIST / CHAPTERS / REVISIONS / main.typ，不执行 git 提交。

### 8. 正文疑点

- **未发现明显截断或遗漏**：p.328 断点句完整续完（ViewImage 抽查 `p0328.png`）、章末 FOR HOME 34 题 + FURTHER READING 5 条书目齐全、单章编译无错误无警告、19 页。
- 需留意（非错误，照录）：short-problem 的节号引用只到 19-9，而本批新增节到 19-11（19-10 / 19-11 无 short problem）；题文节号与原书一致，未改。若后续核对发现正文缺漏，只在报告中列为疑点，不自行补写正文。

## 终校记录（Part III，2026-11-24，待主会话登记）

> 只核对、不修订源码。扫描图用 `build/agents/ProofIII-ch19/scan/p0318.png … p0334.png`（200 dpi 全页，17 页全部逐页 ViewImage 看图）；疑点用既有局部放大图或本次新增的 `zoom6.py` / `zoom7.py` 渲染图（400–600 dpi）。页码取自源码 `/* p.N */` 标记，未估算。

### 1. 实际逐页看图清单（17/17 页）

| 印刷页 | 图片 | 结论 |
|---|---|---|
| p.318 | scan/p0318.png + z318-para1.png | **发现差异 D1**（首段漏句）；其余（装饰大字、第 2/3 段、Fig. 19-1 图题）一致 |
| p.319 | scan/p0319.png + z319-cause.png | 一致；图号 `9-2`、节标题 `-1` 为已登记照录 |
| p.320 | scan/p0320.png + z320-fig3-mid.png | 正文一致；**插图差异 D4**（Fig. 19-3 中幅球位） |
| p.321 | scan/p0321.png + z321-no/no2.png + z321-fig4cap/fig4-full.png | 正文一致；图号经 500 dpi 确认实印 `19-4`（前有细竖痕，非 `9-4`）；**插图差异 D5**（Fig. 19-4 箭头与虚线球） |
| p.322 | scan/p0322.png | 一致（19-5a/b/c 图题、½ mile、断点 `and/* p.322 */`） |
| p.323 | scan/p0323.png + z323-fig6cap.png | **发现差异 D2**（Fig. 19-6 图题首词）；其余一致 |
| p.324 | scan/p0324.png + z324-table1.png | 一致；TABLE 1 末列 6 值、第 7 行空白经 500 dpi 确认，源码正确（低分辨率下曾疑第 7 行有 2.4，系行对齐错觉，排除） |
| p.325 | scan/p0325.png | 一致（TABLE 2 第 5 行 change 列确为空白） |
| p.326 | scan/p0326.png | 一致（`m as FΔt/Δv`、`same inertial mass` 等已登记照录项复核无误） |
| p.327 | scan/p0327.png | 正文一致；节标题 `9-6` 已登记照录；**插图差异 D6**（Fig. 19-10 烧瓶形状） |
| p.328 | scan/p0328.png + z328-footnote.png | 一致（断点续句、`m/m_s = a_s/a`、脚注 `*` 全文、19-7 节标题） |
| p.329 | scan/p0329.png | 正文一致；节标题印作 `9-8`（新实例，同型照录，见 §3）；Fig. 19-11 照片标注 F₁ 向左、F₂ 向右与源码注释一致 |
| p.330 | scan/p0330.png | 一致（Fig. 19-12/13/14 图题与矢量布局、右栏正文） |
| p.331 | scan/p0331.png | 一致（矢量式两行、Fig. 19-15 标注）；节标题印作 `9-10` / `9-11`（新实例，同型照录） |
| p.332 | scan/p0332.png | 一致（FOR HOME 栏、题 1–13 内容与星标、Fig. 19-16 轴刻度与图题） |
| p.333 | scan/p0333.png | 一致（题 14–29 题序与星标、Fig. 19-17 图注无编号前缀已登记、Fig. 19-18） |
| p.334 | scan/p0334.png | 一致（题 29 续–34、Fig. 19-19 图题、FURTHER READING 5 条）；**插图差异 D7**（Fig. 19-19 船头方向） |
| p.680–682 | answers/p0680…p0682.png + z682-ans27-31.png | Answers ch19 区块在 p.682：题号与星标完全对应；**发现差异 D3**（答案 27/31 的 F 矢量记号） |

### 2. 差异清单

#### 确定录入订正（文字）

| # | 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|---|
| D1 | p.318 | `chapters/ch19.typ:20`（首段 `...regular progression.` 之后） | 漏录整句 `What makes each of them go?`（位于 `What makes anything move?` 之前） | 录入订正 | `ProofIII-ch19/z318-para1.png`（400 dpi，字迹清晰） |
| D2 | p.323 | `chapters/ch19.typ:97`（Fig. 19-6 图题） | `(a) Unstretched spring loop...` → `(a) Unextended spring loop...` | 录入订正 | `ProofIII-ch19/z323-fig6cap.png`（既有放大图复核） |
| D3 | p.682 | `back-matter/answers.typ:410,412`（ch19 答案 27、31） | `$F = 3.7$ newtons...` / `$F = 200$ newtons...` → F 原书带矢量箭头（`F⃗ = 3.7 newtons, to the right along the dotted line.` / `F⃗ = 200 newtons, in the direction opposite to that of your push.`）；答案 26 的 `a` 为普通斜体、不带箭头 | 录入订正（记号写法按全书矢量口径统一，见 TERMINOLOGY 待定表） | `ProofIII-ch19/z682-ans27-31.png`（600 dpi） |

#### 确定录入订正（插图内容，按扫描恢复）

| # | 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|---|
| D4 | p.320 | `figures/ch19-figures.typ` `fig-19-3()` 中幅 | 小球画在斜面顶端 `(69,29)` → 原书小球在斜面底端（左下），箭头自球沿斜面向上 | 录入订正 | `ProofIII-ch19/z320-fig3-mid.png`（400 dpi） |
| D5 | p.321 | `figures/ch19-figures.typ` `fig-19-4()` 三幅 | 仅水平段有虚线箭头、小球全实线 → 原书三幅的斜面段均有虚线运动箭头（下坡段向下、上坡段向上，带头端），且 top/middle 幅的 final position 小球为虚线圆；另有初始高度虚线参考线 | 录入订正 | `ProofIII-ch19/z321-fig4-full.png`（400 dpi） |
| D6 | p.327 | `figures/ch19-figures.typ` `fig-19-10()` | 烧瓶画成锥形瓶（Erlenmeyer）→ 原书为圆底（球形）烧瓶 + 圆柱颈；瓶内斜置试管与 `disc on Dry Ice bearing` 标注两者一致 | 录入订正 | `ProofIII-ch19/scan/p0327.png`（200 dpi 已可辨） |
| D7 | p.334 | `figures/ch19-figures.typ` `fig-19-19()` | 船尖头朝右、两绳系于船尖 → 原书船尖端/阴影端在左侧，两绳系于船右端；`F₁ = 400 Newtons`、`F₂ = 320 Newtons`、60°/30° 夹角与 canal 标注一致 | 录入订正 | `ProofIII-ch19/scan/p0334.png`（200 dpi 已可辨） |

#### 存疑照录（原书如此，源码不动）

| # | 印刷页 | 现象 | 处理 |
|---|---|---|---|
| S1 | p.329 / p.331 | 节标题栏内印作 `9-8` / `9-10` / `9-11`（首位 `1` 缺失，页眉均作 19-N） | 与已登记的 p.319 `9-2`/`-1`、p.327 `9-6` 同型；数字版节号自动生成 19-N，建议主会话把 REVISIONS 该行扩为「p.319 / p.327 / p.329 / p.331」 |
| S2 | p.321 | Fig. 19-4 图注编号 `19-4` 前有细竖痕（500 dpi 下 `1` 完整在） | 非编号缺字，与 p.279/p.281 细竖线型一致；源码取 19-4 不变，无需登记新差异 |

### 3. 逐项核对结论（无差异项）

- **正文逐字**：p.318–334 全部段落与扫描一致（含 Galileo 两段引文及 `. . .` 省略号写法、`under influence of`、`m as FΔt/Δv` 等已登记照录项复核无误）。
- **公式**：`Δv = (14 cm/sec²)Δt, to the right,`、`Δv = (28 cm/sec²)Δt`、`FΔt = mΔv.`、`m = F/a`、`m/m_s = a_s/a`、`F = mΔv/Δt or F = ma`、矢量式 `F⃗Δt = mΔv⃗ / F⃗ = mΔv⃗/Δt = m⃗a⃗` 均一致。
- **数据表**：TABLE 1（7 行，含表头、斜体表注全文）与 TABLE 2（5 行）逐格一致；TABLE 1 末列 6 值、第 7 行空白，TABLE 2 末列 4 值、第 5 行空白。
- **节标题**：19-1 … 19-11 名称与层级一致；章标题按目录 Title Case 口径不变。
- **页界标记**：13 处 `/* p.N */`（p.318→334 全部跨页点）位置逐一核对正确；跨页断词仅 `one/* p.334 */ rope` 一处，处理正确；`/* p.333 */` 落在题 14 前正确。
- **图号/图题/正文引用**：19-1…19-19（含 19-5a/b/c）图题逐字一致；正文引用形如 `(Fig. 19-6 a)`、`[Fig. 19-6(b)]` 混用为已登记照录；Fig. 19-17 图注无编号前缀为已登记照录；无 todofig 占位（插图阶段已完成，与旧笔记的「21 处 todofig」过时状态不同）。
- **FOR HOME, DESK, AND LAB**：34 题题号连续、题文逐字一致；星标（\*）题号为 1,2,4,6,7,8,12,13,16,17,18,19,25,26,27,31 共 16 处，与源码 `#short-problem` 完全对应；普通题无答案，未编造。
- **Answers 对应**（p.682 `part III, chapter 19`）：16 条答案题号与正文星标一一对应；答案文字除 D3 矢量记号外逐条一致（`v = 20.9 cm/flash`、`(a) 3.0. (b) 3.0.`、`a = 1.5 m/sec²` 等）。
- **FURTHER READING**：导语 + COHEN / GALILEO GALILEI / GAMOW / KOESTLER / MURCHIE 5 条逐字一致（书名斜体、出版信息、`(Chapter 10)` 等）。
- **脚注**：p.328 `*` 脚注全文一致。

### 4. 未决项

- D1–D7 待主会话登记 REVISIONS 并合入（本批只核对，未改任何源码）。
- D3 的矢量记号具体写法（`arrow(bold(F))` 或 `arrow(F)`）依赖 TERMINOLOGY 待定的全书矢量口径，登记时一并定。
- S1 建议并入 REVISIONS 已有 p.319/p.327 同型条目，不新增处理方式。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.318–334；成书 PDF 页 463–486（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：21 个图位（CeTZ 函数 10 个，其中相对复核前改动 7 个）；图类订正见第十五节。带 * 题 16 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 19-10 订正为锥形瓶、19-19 订正为船头朝右（推翻旧登记第 351/352 行）。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
