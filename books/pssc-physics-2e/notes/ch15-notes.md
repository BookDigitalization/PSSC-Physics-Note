# ch15 录入报告（第 15 章 Introduction to Waves，全章 p.254–267）

录入员批次：new-ch15
日期：2026-11-13

## 1. 完成页范围与看图清单

- 录入 p.254–267（章 15 全章，14 印刷页），含 §15-1…§15-6、FOR HOME, DESK, AND LAB（第 1–25 题）、FURTHER READING。Part II。
- 改动文件：新建 `books/pssc-physics-2e/chapters/ch15.typ`；新建本报告；临时文件（渲染页、放大 clip、单章编译）在 `build/agents/new-ch15/`。未改其它文件，未 git。
- 逐页看图清单（200 dpi 整页全部看过，另 400–500 dpi 局部放大）：
  - p.254 整页 + 章标题放大（确认大字作 “Introduction / to waves”，小写 w）
  - p.255 整页 + 左栏上半放大（billiard balls / croquet balls 一句逐字核对）
  - p.256 整页 + 右栏上半及 “1/4 of a second” 放大 + 页底脚注放大
  - p.257 整页 + 右栏 §15-3 全段放大 + 左栏首段放大（“each piece of coil in the left-hand half”）
  - p.258 整页（图 15-5、15-6 图注）
  - p.259 整页 + 图 15-7 图题放大（确认印作 “-7”）
  - p.260 整页 + 图 15-9 图题放大
  - p.261 整页 + §15-4 节标题放大（确认 “15-4”）
  - p.262 整页
  - p.263 整页 + 图 15-13 图题放大（确认印作 “-13”）
  - p.264 整页
  - p.265 整页 + 第 1–6 题、第 9–12 题、图 15-14/15-15/15-16 图题放大
  - p.266 整页 + 第 13–19 题放大
  - p.267 整页 + 第 21–25 题放大
- OCR 文字层未复制；页码映射经 `scripts/render-pages.py`（p.254→PDF 276 … p.267→PDF 289）。

## 2. #unclear 清单

无。全部字句均整页看图并放大确认后录入，没有需要黄底标注的猜测字。

## 3. #todofig 清单（18 处，均带 // FIG 注释）

| 图号 | 类型 | 印刷页 | 图题要点 |
|---|---|---|---|
| 15-1 | 照片（10 幅连续画面） | p.255 右栏 | The generation and motion of a pulse along a spring … movie camera. |
| 15-2 | 照片（连续画面） | p.256 左栏 | The motion of a pulse from right to left … ribbon around one point. |
| 15-3 | 照片＋线条图 | p.257 左栏上 | The relation between the motion of a pulse traveling from right to left … |
| 15-4 | 线条图 | p.257 左栏下 | The relation between the motion of a pulse traveling from left to right …（原书图题印作 “5-4”） |
| 15-5 | 照片（10 幅连续画面） | p.258 左栏 | Two pulses crossing each other. … |
| 15-6 | 线条图（6 幅） | p.258 右栏 | The superposition of two pulses. … |
| 15-7 | 照片（10 幅连续画面） | p.259 左栏 | The superposition of two equal and opposite pulses on a coil spring. …（原书图题印作 “-7”） |
| 15-8 | 线条图（A/B 两幅） | p.259 右栏 | The superposition of two equal and opposite pulses. (A) … (B) … |
| 15-9 | 线条图（5 幅，标 P） | p.260 左栏 | The superposition of two asymmetrical but similar pulses. … |
| 15-10 | 照片（10 幅连续画面） | p.260 右栏 | Reflection of a pulse from a fixed end. … |
| 15-11 | 照片（10 幅连续画面） | p.261 右栏 | A pulse passing from a light spring (right) to a heavy spring. … |
| 15-12 | 照片（13 幅连续画面） | p.262 左栏 | A pulse passing from a heavy spring (left) to a light spring. … |
| 15-13 | 照片（14 幅连续画面） | p.263 左栏 | A pulse on a spring reflected from a junction with a very light thread. …（原书图题印作 “-13”） |
| 15-14 | 线条图 | p.265 左栏 | For Problem 6. A pulse moving to the right.（原书图题印作 “i-14”） |
| 15-15 | 线条图 | p.265 右栏 | For Problem 9. Two equal pulses moving in opposite directions.（原书图题印作 “5-15”） |
| 15-16 | 线条图 | p.265 右栏 | For Problem 12. |
| 15-17 | 照片（13 幅连续画面） | p.266 左栏 | For Problem 13. Superposition of two equal and symmetric pulses. |
| 15-18 | 线条图（(a)(b)(c)） | p.266 右栏 | For Problem 19. |

说明：15-1…15-3、15-5、15-7、15-10…15-13、15-17 均为弹簧／脉冲的电影连续画面照片，
后续插图批次应按 figures.md 裁剪灰度位图；15-4、15-6、15-8、15-9、15-14…15-16、15-18
为线条图，宜 CeTZ 重绘。图内标注（P、A/B、(a)(b)(c)、空心大箭头、pulse / the same pulse an
instant later）已记在 // FIG 注释里。

## 4. 疑似原书错误 / 存疑点（均照录，未改源码）

- **左侧图题首位数字被裁**：p.257 Fig. 15-4 图题印作 “5-4”；p.259 Fig. 15-7 印作 “-7”；
  p.263 Fig. 15-13 印作 “-13”；p.265 Fig. 15-14 印作 “i-14”、Fig. 15-15 印作 “5-15”。
  这些图题都从版心左缘之外起排，页边本身完整（不是扫描裁切），正文引用分别为
  Fig. 15-4、15-7、15-13、15-14、15-15，故按正确图号录入，并在 // FIG 注释里记录原样。
- p.267 第 22 题括注 “(Section 5.)”，但该题问的是 Fig. 15-10（反射，属 §15-4，p.260–261）。
  疑为原书节号误注；照录，`#short-problem` 标签按原文作 “15-5”。
- p.265 第 5 题 “Figure 15-2 shows the displacement of a point on a spring as a pulse goes by.”
  Fig. 15-2 实为弹簧照片的连续画面而非位移—时间图；题干要求“作图”，疑本意指据 15-2 的
  连续画面画图（或应引 Fig. 15-3）。照录。
- p.265 第 1 题 “What is similar in all examples of waves discussed in Section 1? (Section 1.)”
  括注与题干重复，原书如此，照录。
- p.263 正文 “with the reflected pulse right-side up” 与图 15-12 图题 “right side up” 连字符
  不一致；p.262 “right-side up”、p.263 “right-side up”、图 15-11 图题 “upside down”。
  均按原样分别录入，未统一。

## 5. 表外写法（新发现，未改源码，待登记）

- 章标题：章首页大字为 “Introduction / to waves”（小写 waves）。按 TERMINOLOGY
  “章标题按目录 Title Case、章首页艺术字大小写不作依据”，录为 `= Introduction to Waves`；
  与 CHAPTERS.md 书签一致。请主会话确认是否需在 REVISIONS 登记这一处理。
- 原书脚注用 `*` 号（p.256 “coil spring.*”），沿用 ch02/ch13 口径：
  `#set footnote(numbering: "*")` + `#footnote[…]`。
- 分数在正文中排成上下叠式（“¼”），一律写 `$1/4$`（p.256、p.265 第 5 题）。
- 原书用弯引号（“wave of starting”等），按项目惯例录为英文直引号 `"…"`；破折号用 `—`。
- 本章无数据表、无行间公式；公式仅 `$1/4$`。
- 本章 Problems 即 FOR HOME, DESK, AND LAB 栏目（无独立 Problems 标题），按任务要求并入
  `#sidebar`，未用 `#exercise("15")`；FURTHER READING 用 `=== FURTHER READING`（同 ch11/ch13）。
- 带 * 的题用 `#short-problem("15-N")`，N 取该题括注的 Section 号（1→15-1、3/4→15-2、
  7/8/12→15-3、16/17→15-4、22→15-5）。
- 习题图嵌在 sidebar 有序列表项内（`+ #todofig(...)`），沿用 ch02 p.18、ch13 p.237 的处理。
- 原书 “Section 1”“Section 2” 等正文引用保持原样（不改写成 15-1）。

## 6. 单章编译结果

- `build/agents/new-ch15/main.typ`（`#counter(heading).update(14)` + include ch15.typ）。
- `typst compile … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**，
  输出 13 页（模板 front matter 4 页，正文 9 页）。
- 导出 PNG（c-5…c-13，90 ppi）逐段核对：六节标题编号 15-1…15-6 正确；正文文字、
  脚注（* 号）、`1/4` 分数、18 处 todofig 图题、25 道题号连续（1–25）、
  FURTHER READING 六条书目均与原书一致；无溢出或截断。
- 已知模板现象（不改章文件）：页眉的节标题显示为 “15.2 Waves on Coil Springs”（模板
  目录／页眉层级编号硬编码为点号），正文节号仍是 `15-2`。

## 7. 障碍

- 无实质障碍。Git Bash 偶发 `add_item … failed` 崩溃（fork 失败），重跑即过；
  PyMuPDF 输出 `unknown keyword: 'Qq'` 为扫描页无害解析警告。

## 8. 停点

- p.254–267 全章录完，含章末栏目与 FURTHER READING，章内无遗留正文。
- 剩余工作仅为插图批次替换 18 处 `#todofig`（章 15 目前无 figures/ch15-figures.typ）。

## 9. 内容终校（2026-11-24，ProofCh15Ch16）

### 核对范围与证据

- 逐页看扫描整页 **p.254–267（14/14）**，200 dpi 证据在 `build/agents/ProofCh15Ch16/scans/p0254.png` … `p0267.png`；正文、公式、脚注、节号、图题出处、FOR HOME, DESK, AND LAB 题 1–25、FURTHER READING 均逐项对照。
- 章节源位置核对为 `books/pssc-physics-2e/chapters/ch15.typ`；已替换插图及源说明核对 `books/pssc-physics-2e/figures/ch15-figures.typ`、`books/pssc-physics-2e/notes/ch15-figures-notes.md`。当前成书定位页（数字版）与原书印刷页不相同，证据页按上述扫描路径记录。
- 书末 Answers p.681（扫描证据 `build/agents/ProofCh15Ch16/scans/p0681.png`）逐条对照 Chapter 15 源 `books/pssc-physics-2e/back-matter/answers.typ:285–308`：1、3、4、7、8、12 图、16、17、22 的题号／答案及 AN-3 图语义一致；其余普通题无答案，未擅补。

### 确定的扫描—源差异（未改源码）

- **p.257，Fig. 15-4（源 `ch15.typ` 的 `#fig("15-4", fig-15-4())`，`figures/ch15-figures.typ:72–96`）**：原图是单个向右传播的脉冲，正向隆起后接一个平滑的向下 trough，再回到基线；扫描证据 `scans/p0257.png`（图题上方／下方线图）。当前 CeTZ 数字版证据 `build/agents/ProofCh15Ch16/built/b372.png` 的负向 trough 在接入处出现近竖直突跳，且形状不如原图连续平滑，改变波形细节；本轮只登记，未改。

### 插图与题图核对结论

- p.255–266 的照片位图 Fig. 15-1/2/3/5/7/10/11/12/13/17：主体画面序列、传播方向、反射倒置／正立、轻重弹簧关系、图题出处与扫描一致。线图 Fig. 15-8/9 的相位／箭头／A/B/P 语义一致；但 **Fig. 15-6（p.258）、Fig. 15-15（p.265）和 Fig. 15-18（p.266）** 的 CeTZ 脉冲边界出现近竖直接入／脱离（数字版 `built/b375.png`、`b388.png`、`b390.png`），而扫描中的对应脉冲均为平滑曲线；需修正波形函数，非版面问题。本轮未改。
- 原书图题左缘缺字（p.257 `5-4`、p.259 `-7`、p.263 `-13`、p.265 `i-14`／`5-15`）已在既有 notes/REVISIONS 登记，本轮未重复登记为新问题；数字版采用章节图号体系属已知处理。
- p.254 章首页装饰小写 `Introduction / to waves` 与正文目录式标题处理为既有口径；p.256 脚注 `*`、p.265 `$1/4$`、题 1 括注重复、题 22 `(Section 5.)` 及题 5 引 Fig. 15-2 的原书疑点均核实为扫描原样，照录。
- **未完成／限制**：本轮没有修改 `.typ`、位图或公共登记表；Fig. 15-4／15-6／15-15／15-18 的波形差异仅登记待主会话修订。未重新编译或跑测试；数字版页面只用于定位，不作为原书内容依据。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.254–267；成书 PDF 页 355–380（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：18 个图位（CeTZ 函数 8 个，其中相对复核前改动 7 个）；图类订正见第十五节。带 * 题 9 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：pv 脉冲函数起点跳变 bug 修复，15-6、15-8、15-9、15-14–15-18 按扫描重画。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
