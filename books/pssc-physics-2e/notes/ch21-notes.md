# ch21 录入笔记（前半：p.358–367）

录入员：第 21 章录入员（前半）。Part III。章标题以扫描章首页 p.358 为准（`Universal gravitation and the solar system`），按项目惯例用 Title Case 写成 `= Universal Gravitation and the Solar System`（见 TERMINOLOGY「章标题大小写按 Contents 的 Title Case，章首页大字装饰不作内容依据」；与 CHAPTERS.md 一致）。

## ① 完成页范围、逐页看图清单、改动文件

完成 **p.358–367 共 10 印刷页**（PDF 382–391，由 `render-pages.py` 按 SEGMENTS 自动换算：印刷页 +24）。p.368–377 未录入，留给后续批次。

渲染命令：
`uv run python scripts/render-pages.py "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf" 358-367 --dpi 200 --out build/agents/new-ch21a/pages`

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

导出 `typst compile … "build/agents/new-ch21a/c-{p}.png" --ppi 120`（12 页；模板 front matter 占 4 页，正文 c-5…c-12 共 8 页），**逐页 ViewImage 核对**：章标题、6 个节标题（编号渲染为 `21-1`…`21-6` 连字符形式）、14 个 `todofig` 占位框、3 个表格全部数值与指数、负指数括号形式（`10⁻⁶`/`10⁻³` 正确显示为上标，未出现 `10⁻ 6`）、`4/60`/`8/60` 竖式分数、`R³/T² = K` 行间公式、方括号 `[he]`/`[Fig. 21-7(a)]`、3 处 `*` 脚注、跨页断字还原、末页停点句——均与扫描一致。页眉/目录的 `21.1` 层级编号是模板已知硬编码限制（CLAUDE.md、parallel-brief 明确不改章文件），正文节号仍为 `21-1`。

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
