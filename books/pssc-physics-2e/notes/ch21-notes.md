# ch21 录入笔记（前半：p.358–367）

录入员：第 21 章录入员（前半）。Part III。章标题以扫描章首页 p.358 为准（`Universal gravitation and the solar system`），按项目惯例用 Title Case 写成 `= Universal Gravitation and the Solar System`（见 TERMINOLOGY「章标题大小写按 Contents 的 Title Case，章首页大字装饰不作内容依据」；与 CHAPTERS.md 一致）。

## ① 完成页范围、逐页看图清单、改动文件

完成 **p.358–367 共 10 印刷页**（PDF 382–391，由 `render-pages.py` 按 SEGMENTS 自动换算：印刷页 +24）。p.368–377 未录入，留给后续批次。

渲染命令：
`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 358-367 --dpi 200 --out build/agents/new-ch21a/pages`

**10 页整页图（200 dpi）全部逐页 ViewImage 看过**，`p0358.png`…`p0367.png`：

| 印刷页 | 整页图 | 另做的 400 dpi 局部放大（都在 `build/agents/new-ch21a/clips/`） |
|---|---|---|
| p.358 | p0358.png | p358-right-top、p358-cap21-1 |
| p.359 | p0359.png | p359-left-cap21-2、p359-left-cap21-3a、p359-right-top、p359-right-cap21-3b、p359-cap21-3a-full、p359-cap21-2-full、p359-cap21-3a-no、p359-cap21-3b-full |
| p.360 | p0360.png | —（整页清晰） |
| p.361 | p0361.png | p361-left-quote、p361-left-foot、p361-right-mid、p361-right-bot |
| p.362 | p0362.png | p362-right-cap、p362-cap21-7b-head |
| p.363 | p0363.png | p363-left-frac、p363-right-cap、p363-cap21-8-head、p363-right-bottom2 |
| p.364 | p0364.png | p364-left-frac、p364-right-cap、p364-left-top2 |
| p.365 | p0365.png | p365-t1、p365-t1-note、p365-t2、p365-bot |
| p.366 | p0366.png | p366-right-top、p366-caps |
| p.367 | p0367.png | p367-left-cap、p367-t3、p367-right-bot、p367-fig21-12-cap |

放大共 4 轮（clip.py / clip2.py / clip3.py / clip4.py 及两条 `uv run python -c` 单行），集中在数据表、公式/分数/指数、长引文与长图注；正文优先写入文件，未在个别字上反复裁剪。

改动文件（仅这些）：
- 新建 `books/pssc-physics-2e/chapters/ch21.typ`
- 新建 `books/pssc-physics-2e/notes/ch21-notes.md`（本文件）
- 临时文件全部在 `build/agents/new-ch21a/`：`pages/`（10 张整页图）、`clips/`（约 30 张放大图）、`clip*.py`、`main.typ`、`out.pdf`、`c-1.png`…`c-12.png`

未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git。

## ② `#unclear` / 不确定处 / `todofig` 清单

**`#unclear`：无。** 所有录入文字均经 200 dpi 整页 + 400 dpi 局部放大确认，没有凭常识／记忆／OCR 补写的内容。

**`todofig` 共 14 张，全部 `#todofig` + 紧邻 `// FIG …` 注释（含类型、印刷页、图题全文），不重绘不裁剪：**

| 图号 | 类型 | 印刷页 | 图题（首句） |
|---|---|---|---|
| 21-1 | 照片（北极星一小时曝光星迹） | p.358 | A one-hour time exposure … (Yerkes Observatory Photograph.) |
| 21-2 | 线条图（火星视运动星图） | p.359 左栏 | The peculiar apparent motion of the planet Mars … (From: R. H. Baker, "Astronomy," D. Van Nostrand Co., Inc.) |
| 21-3a | 线条图（Eudoxus 同心球） | p.359 左栏 | Eudoxus's planetary system. … |
| 21-3b | 线条图（多层球体体系） | p.359 右栏 | Here a planet is mounted on the surface of the innermost sphere. … |
| 21-4 | 线条图（托勒密体系） | p.360 右栏 | A simplified diagram of the Ptolemaic system of planetary motions. |
| 21-5 | 线条图（单行星本轮运动） | p.360 右栏 | The motion of a single planet in the Ptolemaic system. … |
| 21-6 | 线条图（哥白尼同心轨道，带拉丁文环铭） | p.361 右栏 | The orbits of the planets according to the planetary system of Copernicus. |
| 21-7a | 线条图（第谷地心体系） | p.362 右栏 | Tycho Brahe's geocentric system. |
| 21-7b | 雕版插图（墙象限仪） | p.362 右栏 | Tycho Brahe's mural quadrant. … |
| 21-8 | 线条图（五种正多面体，(a)–(f) 六幅） | p.363 右栏 | Kepler's law of planetary orbits was based on the five regular solids. … |
| 21-9 | 线条图（等面积定律椭圆） | p.364 右栏 | Kepler's law of equal areas. … |
| 21-10 | 线条图（主要行星近似轨道） | p.366 左栏 | Approximate orbits of the principal planets. … |
| 21-11 | 线条图（斜视角共面轨道） | p.366（下半页全宽） | The orbits of the known planets as seen from an angle. … |
| 21-12 | 线条图（行星与太阳大小比较） | p.367 左栏 | The approximate sizes of the planets compared to the sun. … |

**图号还原（非正文文字，故未用 `#unclear`，已在 `// FIG` 注释里如实记录）**：p.359 图 21-3a 原书扫描印作 `-3a`、p.367 图 21-12 印作 `1-12`、p.363 节标题 `21-5` 印作 `I-5`——均为扫描页**左缘裁切缺首字符**（同页 21-3b、21-11 编号完整可证），按图号/节号序列还原为 `21-3a`、`21-12`；节标题不手写编号，自动 21-5，不受影响。

**数据表 3 个（Typst `#table`）**：Table 1 `Kepler's Third Law`（p.365，6×5）、Table 2 `The Solar System`（p.365，11×6，含 Moon 行前有横线分隔）、Table 3 `A Scale Model of the Solar System`（p.367，10×3）。所有 `×10^N` 用 Typst 数学，负指数按任务要求写 `$10^(-N)$` 括号形式；正指数统一 `$10^(N)$`。

**其它不确定处（已定，照录）**：
- Table 1 的 `R³/T²` 列与 `MODERN VALUES` 列**仅 Mercury 行**带 `× 10⁻⁶` / `× 10¹⁸`，其余 5 行只有数值（7.52、3.352 等）——放大确认原书排版如此，逐格照录，**未替其它行补写指数**。
- Table 2：Sun 的后两列为 `—`；Venus 自转周期 `2.6 × 10⁶(?)`（数值后带括号问号）；Pluto 三格 `?`；Moon 行独立（前有横线）。
- Table 3：Sun 的 DISTANCE 格为空白；Pluto 的 OBJECT IN THE MODEL 为 `?`；Nearest star `8 × 10³ km`。
- 章首页左半 `chapter 21` / 装饰性大字章名不录入（右半为正文，与任务描述方向相反，按实际扫描处理）；导语首词 `THERE` 为小型大写装饰，照录为 `THERE`。
- 三处脚注原书每页各以 `*` 单独编号 → `#set footnote(numbering: "*")`（同 ch16）；引文内 `[he]`、正文 `[Fig. 21-7(a)]`、`[Fig. 21-7(b)]` 的方括号照录，源码用 `\[ \]` 转义。
- 双栏跨栏/跨页续接按叙述连贯性合并（断字还原），并在页界处标 `/* p.N */`：p.358→359 `(Fig.` + `21-2).`；p.359→360 `The form of this` + `question`；p.360 左→右栏 `consulted at` + `the creation`；p.361 左→右栏 `por-` + `tion` → `portion`；p.361→362 `there seemed` + `to be`；p.362→363 `777 stars so` + `accurately`；p.363→364 `hypoth-` + `esis` → `hypothesis`；p.364→365 `searching; for` + `all the planets`；p.365 左→右栏 `at` + `last`；p.366→367 `What is the` + `essential`。
- p.359、p.361、p.366、p.367 左栏为整栏插图、右栏为正文续接；单栏重排时图 `todofig` / 表格位置按内容顺序调整，并在源码注释里标明印刷页（如 `// 图 21-12 与 Table 3 原书印于 p.367 左栏…`）。

## ③ 疑似原书错误 / 存疑（照录，未改）

- 未发现需要改动的原书数字或结论错误。
- p.359 图 21-3a、p.367 图 21-12 的图号缺首字符、p.363 节号 `I-5`：判断为扫描左缘裁切，非原书内容错误；已按编号体系还原并在注释登记。
- 章首页装饰性大字章名用小写 `Universal gravitation and the solar system`，按 TERMINOLOGY 不作为内容依据。
- `The question as to whether or not the earth moved was a very serious one.`（p.361）、`…the planetary systems can be equivalent, as are the systems of Tycho Brahe and of Copernicus`（p.367）等措辞按放大扫描照录，未替原书「修语法」。

**200 dpi 整页初看曾误读、经 400 dpi 放大纠正（依据均为对应 clip，非原书错误）**：
| 位置 | 初看 | 放大确认 | 依据 clip |
|---|---|---|---|
| p.362 图 21-7b | `over 4-foot radius` | **over 6-foot radius** | p362-cap21-7b-head |
| p.361 哥白尼引文 | `apparent behavior of the earth` | **of the others** | p361-left-quote |
| p.361 节 21-3 首句 | `The question was as to whether…` | **The question as to whether…** | p361-right-bot |
| p.363 图 21-8 图注 | `octahedron, These` | **octahedron. These** | p363-right-cap |
| p.363 脚注 | `By a regular solid we mean` | **By a regular solid body we mean** | p363-right-bottom2 |
| p.367 | `can be equivalently` | **can be equivalent** | p367-right-bot |
| p.366 | `Copernician system` | **Copernican system** | p366-right-top |
| p.364 图 21-9 | `closest to the Sun` | **closest to the sun** | p364-right-cap |
| p.359 图 21-3a | `Eudoxus' planetary system` | **Eudoxus's planetary system** | p359-cap21-3a-no |

## ④ 新发现的表外写法（记录，未改 TERMINOLOGY）

- 天文数据表大量 `× 10^N`（含负指数 `10⁻⁶`、`10⁻³`、`10¹⁸` 等）；按任务要求负指数写 `$10^(-N)$`。
- 表头单位上标：`(A.U.)³/(DAY)²`、`M³/SEC²`（表头用 Unicode 上标文本，数据用 Typst 数学）；`R³/T²` 用 `$R^3/T^2$`。TERMINOLOGY「单位上标 Unicode vs Typst 数学」仍属待定项，此处未自行统一，先照录。
- `A.U.`（astronomical unit）旧单位；`4/60`、`8/60` 竖式分数（`$4/60$`、`$8/60$`）；`$17 degree$`；`6-foot radius`；`4.4 × 10⁹`；`1.34 × 10⁻³`。
- 数值后带括号问号 `2.6 × 10⁶(?)`、表格内 `?` 与 `—`、`—`（em dash）破折号。
- 引文内 `\[he\]`（方括号表编者插入词）、罗马数字定律编号 `I. II. III.`、开普勒引文里的 spaced dots `. . .`。
- 原文用方括号引用 `[Fig. 21-7(a)]` 而非圆括号，照录。

## ⑤ 单章编译结果

自建 `build/agents/new-ch21a/main.typ`：
```
#import "/common/series.typ": *
#show: series
#counter(heading).update(20)
#include "/books/pssc-physics-2e/chapters/ch21.typ"
```
命令：`typst compile build/agents/new-ch21a/main.typ build/agents/new-ch21a/out.pdf --root . --font-path fonts --ignore-system-fonts`

**通过：Exit 0，stdout/stderr 均空 → 无错误、无警告。** 初次编译曾报 3 处 `unexpected closing bracket`（`\[Fig. 21-7(a)]`、`\[Fig. 21-7(b)]`、`\[he]` 只转义了开括号），已把闭括号补成 `\]` 后复编通过。

导出 `typst compile … "build/agents/new-ch21a/c-{p}.png" --ppi 120`（12 页；模板 front matter 占 4 页，正文 c-5…c-12 共 8 页），**逐页 ViewImage 核对**：章标题、6 个节标题（编号渲染为 `21-1`…`21-6` 连字符形式）、14 个 `todofig` 占位框、3 个表格全部数值与指数、负指数括号形式（`10⁻⁶`/`10⁻³` 正确显示为上标，未出现 `10⁻ 6`）、`4/60`/`8/60` 竖式分数、`R³/T² = K` 行间公式、方括号 `[he]`/`[Fig. 21-7(a)]`、3 处 `*` 脚注、跨页断字还原、末页停点句——均与扫描一致。页眉/目录的 `21.1` 层级编号是模板已知硬编码限制（AGENTS.md、parallel-brief 明确不改章文件），正文节号仍为 `21-1`。

## ⑥ 障碍

- 扫描 PDF 内容流含 MuPDF `syntax error: unknown keyword: 'Qq'` 警告（渲染/clip 时打印），不影响出图，与 `render-pages.py` 用 `mupdf_display_errors(False)` 抑制的同类信息一致。
- 章首页、p.359/p.361/p.366/p.367 的「左栏整栏图 + 右栏正文续接」以及多处跨页断字，双栏阅读顺序需要逐处判断；已按内容连贯合并并在注释标明印刷页。
- p.365 的 Table 1/Table 2 原书跨双栏印于页首，单栏重排时按内容顺序移到引用段之后（源码有说明注释）。
- 无缺组件；`todofig`、`table`、`footnote`、`#set footnote(numbering: "*")` 均由 `common/series.typ` 与 Typst 原生提供。
- 额外核对停点时，`render-pages.py … 368` 整页渲染两次被 SIGTERM 中断（未生成 p0368.png）；改用 PyMuPDF 轻量 `clip` 渲染页首成功，未影响本批任何内容（p.368 本就不属本批范围）。

## ⑦ 停点（下一批从这里接续）

本批最后一页为 **p.367**，右栏正文结束于未完句：

> `When we wish to explain planetary motions, however, the situation is different. In the first place we should certainly suspect that the`

（该句在 p.367 右栏末换行断开，`the` 之后的内容在 p.368。）

**下一批（p.368–377）请从 p.368 页首续完这一句**：已额外渲染 p.368 页首 clip 核对衔接（仅用于定位，未录入）——p.368 左栏首行是顶格的段落续行 `dynamical explanation will be easier to arrive at and to understand, …`，与本批末的 `…suspect that the` 直接拼成 `…suspect that the dynamical explanation will be easier to arrive at …`。下一批从该续行开始，按 p.368 扫描逐页录入直到章 21 结束（p.377）。p.368 之后应包含本章余下正文、章末 `FOR HOME, DESK, AND LAB` 栏目与带 `*` 的 short problems（本批 p.358–367 内未出现任何习题或栏目框，`#exercise`/`#short-problem`/`#sidebar` 均未使用）；p.368 左栏下部已出现新节标题（21-7 起）。`ch21.typ` 末尾已留接续注释；节计数当前到 `21-6`，后续新节由 `== 节名` 自动续编 `21-7`…。

> 提醒：本文件只写 p.358–367，未看、未录 p.368–377 的任何内容；跨页未完句已按 p.367 原样保留，不补写。

## 续录批次（p.368–377，第七批）

> 本续录报告由主会话复核补写（第七批录入 agent 因服务端错误中断未产出报告），依据 `books/pssc-physics-2e/chapters/ch21.typ`、`original/Physics, 2nd Edition.pdf` 扫描页与该 agent 的 `build/agents/cont-ch21b/` 产物。如实标注来源，不虚构「agent 逐页看图」等无法证实的过程细节：下列逐页清单依据 `pages/` 下实际存在的 PNG 文件名列出，主会话另用 ViewImage 抽查 p.368 确认断点衔接。本次只追加本报告，不改任何 `.typ` 源码；build 产物缺口（见第 6 节）如实报告，不掩盖。

### 1. 完成页范围与断点衔接

- 完成印刷页 **p.368–377**，补完整章（全章 p.358–377）。正文已写入 `chapters/ch21.typ`（自 `/* p.368 */` 起），本补写仅补记录，不重录正文、不改 `.typ`。
- **断点衔接（以源码实际内容描述）**：前半批停在 p.367 右栏末未完句 `…we should certainly suspect that the`。`ch21.typ:190` 在该句后紧跟行内 `/* p.368 */` 标记，续文为 `dynamical explanation will be easier to arrive at and to understand, the simpler the description of the motion.` —— 与 p.368 左栏顶格续行直接拼成完整句 `…suspect that the dynamical explanation will be easier to arrive at and to understand, the simpler the description of the motion.`，未凭记忆补写。ViewImage 抽查 `p0368.png` 左栏首行确为 `dynamical explanation will be easier to arrive at and to understand, the simpler the description of the motion.`，与源码一致。
- 另：p.368 左栏末 `…we shall find that a simple` 与右栏首 `law of force between chunks of matter leads to…` 为同一句跨栏续接，`ch21.typ:232` 有专门注释说明，并按阅读顺序合并为一段（`ch21.typ:233`）。
- 本批新增 5 节（`== 节名` 自动编号 21-7 … 21-11）：21-7 Newton（p.368 右栏）、21-8 Universal Gravitation（p.370）、21-9 Some of Newton's Later Accomplishments（p.372）、21-10 Laboratory Tests of the Law of Universal Gravitation（p.372）、21-11 A Small Discrepancy（p.375）。`ch21.typ:223–224` 另记 FIG 21-12 / TABLE 3 位置说明与 p.368 续句说明。

### 2. 逐页看图清单（依据 `build/agents/cont-ch21b/pages/` 下 PNG 文件名如实列出）

`pages/` 下共 **11 张 200 dpi 整页图**：`p0367.png`（断点核对）、`p0368.png`、`p0369.png`、`p0370.png`、`p0371.png`、`p0372.png`、`p0373.png`、`p0374.png`、`p0375.png`、`p0376.png`、`p0377.png`。同目录顶层另有约 50 张放大 clip（`p368-left/right/ltop/rtop`、`p369-*`、`p370-*`、`p371-*`、`p372-*`、`p373-*`、`p374-*`、`p375-*`、`p376-*`、`p377-*`、`p377-reading.png` 等，未单独建 `clips/` 子目录）、`clip.py`、`main.typ`、`verify.pdf`、`recheck.pdf`；**无 `out.pdf`**（见第 6 节）。主会话抽查：`p0368.png`（断点衔接）。

| 印刷页 | PNG 文件 | 源码对应内容要点（页码取自源码 `/* p.N */` / `// p.N` 标记） |
|---|---|---|
| p.367 | `p0367.png` | 断点核对：前半批末未完句 `…suspect that the`；Fig. 21-12、TABLE 3（前半批已录） |
| p.368 | `p0368.png` | 顶格续行拼句；参考系、地心／日心对比 3 段；跨栏续句合并；节 21-7 Newton（右栏） |
| p.369 | `p0369.png` | 月球运动与 apple、`$2.7 times 10^(-3)$ m/sec²`；`$a = (4 pi^2 R)/T^2$`、`$F = 4 pi^2 K m/R^2$`；Fig. 21-13（Sir Isaac Newton） |
| p.370 | `p0370.png` | Fig. 21-14 图题；节 21-8 Universal Gravitation；`$F = (4 pi^2 K_s) m/R^2$`、`$g = (4 pi^2 K_e)/R_e^2$`、`$a_m/g = R_e^2/R_m^2$` |
| p.371 | `p0371.png` | Newton 1665–1666 引文；`$F_"1-2" = G m_1 m_2/R^2$` 与 `$F_"2-1"$`；Fig. 21-15 图题；Huygens/Hooke 脚注 |
| p.372 | `p0372.png` | 节 21-9（Neptune 发现）；Fig. 21-16（Principia 1687 书页）；节 21-10 Laboratory Tests… 起 |
| p.373 | `p0373.png` | 地球质量与 `$G$` 估算、`$g = G m_e/R_e^2$`；Cavendish 实验（`/* p.373 */` 在 p.372→373 段） |
| p.374 | `p0374.png` | `/* p.374 */ $G = 0.667 times 10^(-10)$`；Fig. 21-17（卡文迪许扭秤）；长脚注；`$5 1/2$` 倍水密度 |
| p.375 | `p0375.png` | Fig. 21-18（卡文迪许原始论文装置图）；节 21-11 A Small Discrepancy（Mercury 轨道／Einstein） |
| p.376 | `p0376.png` | `#sidebar[FOR HOME, DESK, AND LAB]` 起（p.376–377 共 27 题）；`/* p.377 */` 落在题 17(c) 段中 |
| p.377 | `p0377.png` | 习题续至题 27；`=== FURTHER READING` 7 条书目，章末收尾 |

### 3. todofig / unclear 统计（Grep `ch21.typ`）

- **`#todofig`：全章共 20 张**；前半批 14 张（21-1 … 21-12，含 21-3a/3b、21-7a/7b）未动，**本批新增 6 张**，编号清单：**21-13**（p.369）、**21-14**（p.370）、**21-15**（p.371）、**21-16**（p.372）、**21-17**（p.374）、**21-18**（p.375）。全部占位、未重绘未裁剪，紧邻均有 `// FIG 21-N: 类型、印刷页、图题全文` 注释。
- **`#unclear`：全章 0 处**（Grep 无匹配），本批新增 0 处。
- 数据表：本批无新增（TABLE 1 / 2 在 p.365、TABLE 3 在 p.367，均属前半批）。负指数沿用 `$10^(-N)$` 括号形式。
- `#short-problem`：全章 8 处，均为本批新增（前半批 0 处）。

### 4. 疑似原书错误／存疑照录（查源码 `// FIG` 注释）

- 本批 6 条 `// FIG` 注释中 **4 条**记录扫描左缘裁切导致图号缺首字符（均按编号序列还原、照录，判定为裁切非原书内容错误，未擅自「纠正」正文）：
  - `// FIG 21-13`（`ch21.typ:262`）：原书图号印作 `-13`（缺 `21`），还原 21-13
  - `// FIG 21-14`（`ch21.typ:268`）：印作 `1-14`（缺 `2`），还原 21-14
  - `// FIG 21-16`（`ch21.typ:327`）：印作 `1-16`（缺 `2`），还原 21-16
  - `// FIG 21-17`（`ch21.typ:352`）：印作 `1-17`（缺 `2`），还原 21-17
- `// FIG 21-15`（`ch21.typ:313`）、`// FIG 21-18`（`ch21.typ:364`）：**无**存疑／错误记录。
- 另有节标题注释（非 `// FIG`）：`ch21.typ:235` 记节 21-7 原书页首无节号（按位置补），`ch21.typ:367` 记节 21-11 原书编号左缘裁切印作 `·11`（据页眉 21-11 还原）；均照录、未改节名。
- 前半批 `// FIG 21-3a`（`-3a`）、`// FIG 21-12`（`1-12`）与节号 `I-5` 属同类，不属本批，已在旧笔记 ③ 登记。
- 结论：本批未发现需改动的原书数字或结论错误；裁切缺字均按编号体系还原并在注释登记。

### 5. 章末要素统计（Grep `ch21.typ`）

- **FOR HOME, DESK, AND LAB**：1 处（`#sidebar`，`ch21.typ:375–376`，p.376–377），栏目内 **27 题**（`^\s*\+ ` 计 27），无独立 Problems 标题。
- **FURTHER READING**：1 处（`=== FURTHER READING`，`ch21.typ:465`），**7 条书目**（ANDRADE；BONDI；COHEN；GAMOW；HOLTON & ROLLER；KOESTLER；WEISSKOPF），章末以书目结束。
- **`#short-problem`：8 处**（全章＝本批新增 8），节号 21-4、21-5（4 处）、21-7、21-8（2 处）；题文 `(Section N.)` 照录。
- 脚注：文件头 `#set footnote(numbering: "*")`（`ch21.typ:5`）；本批含多处 `#footnote`（p.370 Huygens/Hooke 注、p.374 Cavendish 悬丝注等）。

### 6. 单章编译结果与该 agent 的 build 产物状态（如实报告）

- **`build/agents/cont-ch21b/main.typ` 存在**（127 B，内容：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(20)` / `#include "/books/pssc-physics-2e/chapters/ch21.typ"`），**未缺失**。
- **`out.pdf` 不存在**：第七批 agent 因服务端错误中断时未生成 out.pdf，如实记录、不掩盖。目录内 `verify.pdf`（288934 B）与 `recheck.pdf`（288934 B）存在。
- 主会话按任务要求亲自运行：`typst compile build/agents/cont-ch21b/main.typ build/agents/cont-ch21b/verify.pdf --root . --font-path fonts --ignore-system-fonts` → **退出码 0，stdout/stderr 均为空：无错误、无警告**，**编译未失败**。
- `uv run python`（pymupdf）复核 `verify.pdf` **共 21 页**。
- 目录内另有 11 张 `pages/` 整页图、约 50 张放大 clip（顶层）、`clip.py`；**未导出 `c-*.png` 核对图**（与 cont-ch19b 不同），故本批没有 agent 导出的逐页渲染核对图；可核者为 `pages/` 扫描图、主会话 ViewImage 抽查 `p0368.png` 与本次编译产物。
- 结论：main.typ 未缺失、编译未失败；唯一产物缺口是 `out.pdf` 缺失，属第七批中断遗留，已如实说明。

### 7. 与旧笔记的关系（append-only 声明）

- 旧第 **⑦** 节「停点」所写「p.368–377 留给后续批次」**已被本续录批次取代**：ch21 全章 p.358–377 现已补齐，无未录入页。
- 旧正文（①–⑦ 各节，含末行提醒「本文件只写 p.358–367，未看、未录 p.368–377」）**一字不改**，保持 append-only——该提醒描述的是前半批当时的状态，仍是历史事实，不予改动；本次只在文件末尾追加本报告。不改任何 `chapters/*.typ`，不改 CHECKLIST / CHAPTERS / REVISIONS / main.typ，不执行 git 提交。

### 8. 正文疑点

- **未发现明显截断或遗漏**：p.368 断点句完整续完（ViewImage 抽查 `p0368.png`）、p.368 跨栏续句已按源码注释合并、章末 FOR HOME 27 题 + FURTHER READING 7 条书目齐全、单章编译无错误无警告、21 页。
- 唯一可核实的遗留是 build 产物缺口（`out.pdf` 缺失、无 `c-*.png` 导出核对图），属第七批中断遗留的记录／产物问题，非正文内容问题；已如实列出，不自行补写正文。若后续核对发现正文缺漏，只在报告中列为疑点。

## 终校记录（Part III，2026-11-24，待主会话登记）

> 只核对、不修订源码。本节由终校 agent 追加；所有差异均为「扫描 — 源码」对照结果，先登记、待主会话合入。页码一律取自源码 `/* p.N */` / `// p.N` 标记。

### 1. 实际逐页看过的页

**印刷页 p.358–377 共 20 页，全部用 ViewImage 逐页看过**（200 dpi 整页图 `build/agents/ProofIII-ch21/scan/p0358.png … p0377.png`），另对疑点做了 300–900 dpi 放大（脚本与放大图在 `build/agents/ProofIII-ch21/zoom/`，脚本 `zoom_clip*.py`、`find_answers.py`）：

| 印刷页 | 整页核对 | 追加放大（`ProofIII-ch21/zoom/`） |
|---|---|---|
| p.358 | ✔ 正文两段 + Fig. 21-1 图注 | — |
| p.359 | ✔ 正文 + Fig. 21-2/3a/3b 图注 | p359-fig21-3a、p359-3a-top-900、p359-3a-bottom-900 |
| p.360 | ✔ 正文 + 节标题 21-1/21-2 + Fig. 21-4/5 图注 | p360-fig21-4（600 dpi） |
| p.361 | ✔ 正文（两段哥白尼引文）+ 脚注 + Fig. 21-6 图注 | p361-fig21-6-900（铭文） |
| p.362 | ✔ 正文 + 节 21-4 + Fig. 21-7a/7b 图注 | p362-fig21-7a（600 dpi） |
| p.363 | ✔ 正文 + 节 21-5 + 脚注 + Fig. 21-8 图注 | — |
| p.364 | ✔ 正文 + Fig. 21-9 图注 | — |
| p.365 | ✔ Table 1、Table 2 逐格 + 正文 + 脚注 | — |
| p.366 | ✔ 定律 I/II/III + 公式 + 节 21-6 + Fig. 21-10/11 图注 | — |
| p.367 | ✔ 正文 + Fig. 21-12 图注 + Table 3 逐格 | — |
| p.368 | ✔ 跨页续句 + 正文 + 节 21-7 | — |
| p.369 | ✔ 正文 + 牛顿引文 + 两处行间公式 + Fig. 21-13 图注 | — |
| p.370 | ✔ 正文 + 节 21-8 + 五处行间公式 + 脚注 | p370-fig21-14-formulas（600 dpi） |
| p.371 | ✔ 正文 + 1665–1666 引文 + 两处公式 + Fig. 21-15 | — |
| p.372 | ✔ 正文 + 节 21-9 + Fig. 21-16 图注 | — |
| p.373 | ✔ 正文 + 节 21-10 + 两处公式 | — |
| p.374 | ✔ 正文（G、10⁻⁸ newtons、5½）+ 长脚注 + Fig. 21-17 图注 | — |
| p.375 | ✔ Fig. 21-18 图注 + 节 21-11 + 两段正文 | p375-fig18-topleft/center/right（600 dpi） |
| p.376 | ✔ FOR HOME 题 1–16（含 *） | — |
| p.377 | ✔ 题 16(c) 续–27 + FURTHER READING 7 条 | p377-further-reading-500（500 dpi） |

书末答案：ch21 答案位于**印刷页 p.683**（OCR 文字层定位，`find_answers.py`；仅用于定位），300 dpi 整页看图（`zoom/p683-answers-300.png`）。

### 2. 逐项结论

- **正文逐字**：p.358–377 全部正文（含三处脚注、四段长引文、牛顿 1665–1666 引文的古拼写 `ye orb` / `Mathematicks`）与扫描逐字一致，未发现漏词、错词、断词还原错误。
- **公式/数字/单位**：`a = (4 pi^2 R)/T^2`、`F = m a = (m 4 pi^2 R)/T^2`、`F = 4 pi^2 K m/R^2`、`F = (4 pi^2 K_s) m/R^2`、`g = F/m = (4 pi^2 K_e)/R_e^2`、`a_m = (4 pi^2 K_e)/R_m^2`、`a_m/g = R_e^2/R_m^2`、`F_"1-2"`/`F_"2-1"` 两式、`G = 0.667 times 10^(-10) ("m"^3)/("kg-sec"^2)`、`2.7 times 10^(-3)` m/sec²、`4/60`、`8/60`、`10^(-8)` newtons、`5 1/2`、`1.34 times 10^(-3)`、`4.4 times 10^9`、`17 degree`、`R^3/T^2 = K` —— 全部与扫描一致（含正负号、指数、小数点）。
- **节标题**：21-1 … 21-11 九个 `==` 节名与扫描逐字一致；p.363 印作 `I-5`、p.375 印作 `·11` 为已登记的左缘裁切，非新发现。
- **页界注释 `/* p.N */`**：12 处跨页标记逐处核对**全部落在真跨页点**——(Fig.→21-2)、(The form of this→question)、(there seemed→to be)、(777 stars so→accurately)、(hypothesis→would agree，对应原书断字 hypoth-esis)、(searching; for→all the planets)、(What is the→essential)、(suspect that the→dynamical)、(there must→be an acceleration)、(They→were both)、(Of these, the→original six)、(It is→G = 0.667…)、(16(c) field→strength)。同页跨栏续接（p.360 `consulted at`→`the creation`、p.361 `por-`→`tion`、p.365 `at`→`last`、p.368 `a simple`→`law of force`）源码未加标记，正确。
- **跨页断词**：p.363→364 `hypoth-`/`esis` 还原为 `hypothesis` 后再标页界，处理正确。
- **FOR HOME, DESK, AND LAB**：27 题号连续无缺重；带 `*`（short problems）恰为题 **2、6、8、9、10、13、14、15** 共 8 处，与源码 8 处 `#short-problem`（21-4、21-5×4、21-7、21-8×2）一一对应。
- **书末 Answers（p.683）**：`chapter 21` 区块 8 条答案（2、6、8、9、10、13、14、15）题号与正文带星题一一对应，答案文字逐字一致（含 `4.75 times 10^23 thin "m"^2`、`(8^3)^(1/2) = 23`、`K_e = 9.9 times 10^12`、`(sqrt(2) - 1) = 0.41` 等）；无多答、无缺答、无误挂。普通 Problems 无答案，源码也未编造。
- **图号/图题/出处**：Fig. 21-1 … 21-18 共 18 幅的图注逐字一致（含 `(Yerkes Observatory Photograph.)`、`(From: R. H. Baker, "Astronomy," D. Van Nostrand Co., Inc.)`）；正文引用（Fig. 21-2、21-3、21-4、21-5、21-6、21-6 and 21-7、21-7(a)、21-7(b)、21-8、21-9、21-10、21-14、21-15、21-17、21-18、Figure 21-10）与扫描一致。已登记的图号裁切（-3a、1-12、-13、1-14、1-16、1-17）为旧项。
- **位图 4 张**（`fig21-1.png`、`fig21-7b.png`、`fig21-13.png`、`fig21-16.png`）：逐张与扫描比对，内容、裁切范围与原书一致；fig21-16 右缘文字截断与原书图版自身的裁切一致，非裁剪错误。
- **表格**：Table 1（6 行）、Table 2（11 行，含 Venus `2.6 × 10⁶(?)`、Pluto 三格 `?`、Moon 行横线分隔）、Table 3（11 行，含 Sun 空距离格、`8 × 10³ km`）逐格核对全部一致；Table 1 仅 Mercury 行带指数为已登记原书排印。

### 3. 差异明细（每条：印刷页｜源码位置｜当前 → 扫描正确｜分类｜证据）

| # | 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|---|
| D1 | p.377 | `chapters/ch21.typ` GAMOW 条 | `Doubleday Anchor, 1962; Science Study Series.` → 原书作 `1962:`（冒号，非分号） | 录入订正 | `build/agents/ProofIII-ch21/zoom/p377-further-reading-500.png` |
| D2 | p.377 | `chapters/ch21.typ` HOLTON 条 | `HOLTON, G. and ROLLER, D. H. D.,` → 原书 `HOLTON, G., and ROLLER, D. H. D.,`（G. 后有逗号） | 录入订正 | 同上 |
| D3 | p.377 | `chapters/ch21.typ` KOESTLER 条 | `Doubleday Anchor, 1963: Science Study Series.` → 原书作 `1962:` | 录入订正 | 同上 |
| D4 | p.375 | `figures/ch21-figures.typ` fig-21-18 | 缺左上滑轮旁 `m` 标签；且缺滑轮垂绳末端的小重锤球（原书垂绳下端画一小球） | 录入订正（插图标注） | `zoom/p375-fig18-topleft-600.png` |
| D5 | p.370 | `figures/ch21-figures.typ` fig-21-14 | 图内上下两处公式标注作 `$arrow(F)_e = …$`、`$arrow(F)_M = …$` → 原书公式标签 F **无矢量箭头**（图中两个力矢量 F_e/F_M 本身带箭头，正确保留） | 录入订正（插图标注） | `zoom/p370-fig21-14-formulas.png` |
| D6 | p.359 | `figures/ch21-figures.typ` fig-21-3a | CeTZ 画三个圆（r=44/40.5/30.5）→ 原书仅**两个靠近的同心粗圆**；CeTZ 第二旋转箭头画在自添 30.5 内圆底部（253°→287°、端点切向指 ENE）→ 原书两个轮缘箭头均紧贴外圆对（约 135° 处尖端指 WSW、约 305–310° 处尖端指 SW）。两箭头是否分属双圆的两条线在 900 dpi 下仍不能分辨，如实登记 | 录入订正（插图内容，按扫描重绘） | `zoom/p359-fig21-3a.png`、`zoom/p359-3a-top-900.png`、`zoom/p359-3a-bottom-900.png` |
| D7 | p.361 | `figures/ch21-figures.typ` fig-21-6 | 中心太阳符号 CeTZ 画了 8 根放射短线 → 原书为 ☉（圆中点）**无放射线**；Terra 小圆内原书为新月 ☽ 符号，CeTZ 以「实点+白点」近似 | 录入订正（插图标注；☽ 可列次要） | `zoom/p361-fig21-6-900.png` |
| D8 | p.360 | `figures/ch21-figures.typ` fig-21-4 | 布局与扫描差异较大：原书 Earth 在左上并带月球轨道大圆（Moon 在圆上）、轨道为以 Earth 为心的**弧线**且多条弧上有方向小箭头、行星符号为「中心点＋小本轮圆＋辐状短线」；CeTZ 将 Earth 画于画面中部、轨道画成完整同心圆、行星用「点＋单外环」，无方向箭头与轮辐线。语义要素（标签全集、本轮结构、Saturn 轨道越出画面）在，构图需按扫描重排 | 录入订正（插图内容，按扫描重绘） | `zoom/p360-fig21-4.png` |

### 4. 存疑复核与次要差异（不改源码）

- **Fig. 21-6 三处黄底存疑铭文复核**（图源既有 TODO/`yb[]` 项）：900 dpi 下 IV 圈 `biennis` **可确认**；VI 圈字形与 `nono mense reducitur`、VII 圈与 `diebus reducitur` 相符，且与哥白尼《De revolutionibus》原文一致（`lxxx` 上划线可见）。建议按流程解除存疑，由负责人确认后改源码（本批不动）。证据：`zoom/p361-fig21-6-900.png`。
- **Fig. 21-7a**：结构一致（圆心在 S、Earth 在下带月球大小圆、行星点在各圆顶部、沿弧标注齐全）；原书太阳符号为纯星芒（无水平横线），CeTZ 多画一根横线——次要风格差异，不强制改。
- **Fig. 21-18 `q`/`m` 标签竖向位置**：原书 `q` 在锥尖正下、`m` 在横梁中线高度，CeTZ `m` 略低于梁——次要，随 D4 一并微调即可。
- 原书自身疑点：本批**未发现新的**原书排印问题；已登记项（图号裁切 6 处、节号裁切 2 处、Table 1 仅首行带指数等）维持照录。

### 5. 未决项

- D1–D3（书目 3 处标点/年份）与 D4–D8（插图 5 项）待主会话登记后合入；合入前不改源码。
- Fig. 21-6 VI/VII 铭文读法与 `☽` 新月符号的呈现方式，待负责人裁定。
- Fig. 21-3a 双圆两箭头的归属（外圈一条还是两圈各一条）900 dpi 仍不能分辨，重绘时按「双圆＋箭头位置/指向与扫描一致」处理即可，无需强行裁定归属。

### 6. 验收口径

- 本批为**内容终校**：正文、公式、表格、页界、栏目题号、答案对应、图号图题全部核对；插图只核内容与标注，版面呈现不在本批范围。
- 未修改任何源码；`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、`chapters/`、`figures/`、`back-matter/` 均未动；未执行 git 操作。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.358–377；成书 PDF 页 517–546（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：20 个图位（CeTZ 函数 16 个，其中相对复核前改动 13 个）；图类订正见第十五节。带 * 题 8 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 21-6 铭文订正（bima / Venus / Mercurius … dierum）、21-14 椭圆闭合；Table 2 整表同页。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
