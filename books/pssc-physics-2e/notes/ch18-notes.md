# Ch.18《Light Waves》录入笔记（前半批：p.295–305）

> 录入员：第 18 章录入员（前半）。范围：Part II，章 18 Light Waves 全章 p.295–316 的前 11 页。
> p.306–316 留给后续批次，**本批未写**。
> 报告路径按项目约定落在 `books/pssc-physics-2e/notes/`（与 ch01–ch16 各 notes 同目录；任务里写的 `notes/ch18-notes.md`、`chapters/ch18.typ` 均为相对分册目录的简写）。

## ① 完成页范围

- 完成：**印刷页 p.295–305**，共 11 页（章 18 章首页 p.295 → 节 18-8 中途 p.305）。
- 未录入：p.306–316（11 页），以及彩色图版位图 18-A…18-H 的重绘／裁剪（按要求留插图批次）。
- 章文件第一行 `= Light Waves` + `#import "/common/series.typ": *`；8 个节标题均不手写节号，由模板自动编号 **18-1 … 18-8**（与原书节号逐一对上）。
- 改动文件：
  - 新建 `books/pssc-physics-2e/chapters/ch18.typ`（本批正文）
  - 新建本笔记 `books/pssc-physics-2e/notes/ch18-notes.md`
  - 临时文件全部在 `build/agents/new-ch18a/`：`main.typ`、`clips.py`、`clips2.py`、`out.pdf`、`pages/`（渲染页 PNG 与 grid）、`clips/`（局部放大图）、`c-5.png … c-13.png`（导出核对 PNG）
  - **未改**任何其它文件；未执行 git 操作。

## ② 逐页看图清单

`uv run python scripts/render-pages.py "original/…pdf" 295-305 --dpi 200 --grid 100 --out build/agents/new-ch18a/pages`（另单独跑过 295-305 不带 grid 的整页图），输出 `p0295.png … p0305.png`。**11 页整页图全部用 ViewImage 逐页看过**，双栏按"左栏从上到下 → 右栏从上到下"顺序录入：

| 印刷页 | PDF 页 | 是否看整页图 | 备注 |
|---|---|---|---|
| p.295 | 317 | ✔ | 章首页；右半为装饰，左栏节 18-1 |
| p.296 | 318 | ✔ | 公式、Fig. 18-1 |
| p.297 | 319 | ✔ | 节 18-2、Fig. 18-2 |
| p.298 | 320 | ✔ | Fig. 18-3、图版 18-A 引用、节 18-3 |
| p.299 | 321 | ✔ | 节 18-4、Fig. 18-4 |
| p.300 | 322 | ✔ | TABLE 1、多公式、Fig. 18-5、图版 18-B 引用 |
| p.301 | 323 | ✔ | Fig. 18-6、节 18-5、图版 18-C/18-D 引用 |
| p.302 | 324 | ✔ | Fig. 18-7、节 18-6 |
| p.303 | 327 | ✔ | +24 偏移后首张；Fig. 18-8、18-9 |
| p.304 | 328 | ✔ | 多分数公式、Fig. 18-10/11/12 |
| p.305 | 329 | ✔ | 节 18-7、18-8、Fig. 18-13、停止点 |

- **页码偏移核对**：脚本 `SEGMENTS` 自动处理，p.302→PDF 324、p.303→PDF 327，已跳过彩色图版 PDF 325–326。用内容连续性验证渲染未错位：p.302 右栏末 "…have traveled away from the sources along" 与 p.303 右栏首 "almost parallel paths (Fig. 18-8)." 正好承接，**未使用 `--raw`**。
- **放大复核**：先渲染 p.296、p.300 的 `--grid 100` 图读真实像素坐标，再用 `clips.py`（26 张）+ `clips2.py`（6 张补裁）一次性按 clip 区域 400dpi 放大，集中复核负指数、分数、数据表、图注、疑似漏字。**共两轮裁剪**，之后即写入文件。
- 另用 `--raw 324-325` 渲染彩色图版插页 PDF 325–326 查看各图版图题（只读查看，不裁剪／不重绘／不写位图文件）。

## ③ `#unclear` 与 `#todofig` 清单

### `#unclear`
**无。** 全部正文、公式、数据、图注经整页 200dpi + 局部 400dpi 放大确认，未留猜测。

### `#todofig`（编号插图占位，13 张）

| 图号 | 印刷页 | 类型 | 图题要点 |
|---|---|---|---|
| 18-1 | p.296 左栏 | 线条图 | This apparatus resembles the setup … (Section 18-3). |
| 18-2 | p.297 下部横跨双栏 | 半色调示意图 | Young's experiment. The sunlight reaching the screen from the pinholes S1 and S2 … |
| 18-3 | p.298 上部横跨双栏 | 线条图（波纹干涉） | Waves from a line source … the slit width is less than the wavelength. |
| 18-4 | p.299 下部横跨双栏 | 半色调示意图 | Because the source is far from the slits …（**原书图注无编号前缀**） |
| 18-5 | p.300 左栏 | 照片（红光条纹） | Interference pattern produced with red light. … Fig. 18-B, opposite page 302. |
| 18-6 | p.301 上部横跨双栏 | 半色调／线条混合 | Observing a two-slit interference pattern. … retina of your eye. |
| 18-7 | p.302 右栏 | 两张照片 | A diffraction pattern of straight waves … Far away the two patterns are the same. |
| 18-8 | p.303 左栏大图 | 线条图（光路） | Light rays from the various sources to a distant point P … different lengths. |
| 18-9 | p.303 右栏小图 | 线条图 | When sin θ = λ/w, waves from the sources cancel. |
| 18-10 | p.304 右上 | 线条图 | When sin θ = 2λ/w, there is cancellation. |
| 18-11 | p.304 右中 | 线条图 | When sin θ = 3λ/2w, partial reinforcement occurs. |
| 18-12 | p.304 右下 | 坐标曲线图 | A single-slit diffraction pattern … distance from the center line. |
| 18-13 | p.305 右栏 | 照片 | When two identical, fairly wide slits … (Courtesy: Bruno Rossi, "Optics," Addison-Wesley Publishing Co., 1957.) |

每张均配 `// FIG N-M:` 注释，写明类型、印刷页、原书图注全文；图注里的出处致谢、`(Section 18-3)`、`(Courtesy: …)`、`opposite page 302` 均照录。

### 彩色图版占位（4 个，`#todofig("18-X")[图题全文照录]`）

正文引用图版共 4 个编号，各放一个占位；`// FIG` 注释统一注明「彩色图版，PDF 325–326，不占印刷页码，留插图批次」。图题按 PDF 325 图版页逐字照录：

| 图版 | 首次引用 | 图题全文 |
|---|---|---|
| 18-A | p.298 "Such a picture is reproduced in Fig. 18-A opposite page 302."（p.299 再引用） | Interference pattern produced by white light passing through two narrow slits. |
| 18-B | p.300 "…by making some measurements of Fig. 18-B."（p.300 Fig. 18-5 图注再引用） | Interference patterns of red light and blue-violet light made with exactly the same setup used to make the white light interference pattern in Fig. 18-A. |
| 18-C | p.301 节 18-5 "…the photograph in Fig. 18-C." | White light passing through a single slit produced this pattern. |
| 18-D | p.301 节 18-5 "Figure 18-D shows…"（p.305 节 18-7 再引用） | With the same setup as in Fig. 18-C, red light produced this pattern. Both patterns are called diffraction patterns. |

- **未占位但被引用**：`Fig. 18-14 (a)`、`Fig. 18-14 (b)` 在 p.305 节 18-8 正文中被引用，但**图本身在 p.306**（下一批），本批不占位，已在 ch18.typ 末尾注明。
- 图版 18-E、18-F、18-G、18-H 在本批正文未被引用，未占位（留后续批次／插图批次）。

### 其它组件
本批范围内**没有** `FOR HOME, DESK, AND LAB` 栏目、带 `*` 的 short problems、章末 Problems，`#sidebar` / `#short-problem` / `#exercise` 均未使用（应在 p.306–316）。

## ④ 疑似原书错误

**经放大复核，本批未发现原书印刷错误。** 记录两处曾疑似、已排除者：

1. p.296 右栏 "No matter how vary d or L, the screen is always uniformly illuminated."——200dpi 整页图疑似漏 "we"；400dpi 放大确认原书为 **"No matter how we vary d or L"**（有 we），非错误，已照录。
2. 扫描左缘裁切造成的编号残影：p.297 节标题／Fig. 18-2 图注开头显示 "3-2"、p.303 Fig. 18-8 图注开头仅剩 "8"、p.302 图注 "8" 等，实为 "18-2"、"18-8" 等被裁；按页眉（`18-2 · INTERFERENCE OF LIGHT WAVES: YOUNG'S EXPERIMENT`）与图号连续序列还原，**非原书错误**，已在相应 `// FIG` 注释里注明。

## ⑤ 表外写法／新发现（登记供主会话参考，未改 TERMINOLOGY／REVISIONS）

- **彩色图版实际到 18-H**：CHAPTERS.md / AGENTS.md 记为 "18-A … 18-G"，但 PDF 326 上还有 **18-H**（"Formation of a white light diffraction pattern from the diffraction patterns of the spectral colors."）及整段说明 "How a Colored Diffraction Pattern Is Formed by White Light"。本批正文只引用 18-A…18-D。
- **章首页装饰字**为 "Light waves"（w 小写、两行艺术字）。按 `common/TERMINOLOGY.md`「已定：照录」中"章标题大小写按 Contents 的 Title Case；章首页大字装饰的艺术字大小写不作为内容依据"，章名采用 **"Light Waves"**（与 CHAPTERS.md、ch16 的 `= Waves and Light` 口径一致）。
- **TABLE 1 用普通大写 "A"** 表示 angstrom（"4000 A"、"< 4500 A"、"1 A = 10⁻¹⁰ m"），**不是**带圈 Å；照录 "A"。
- **Fig. 18-4 图注无编号前缀**（直接以 "Because" 开头），而正文引用作 "Fig. 18-4"；按 `fig` 组件口径，todofig caption 不带编号，组件自动输出 "Fig. 18-4"。
- 负指数全部按项目统一写法 `$10^(-N)$`（本批出现 10⁻¹、10⁻⁴、10⁻⁷、10⁻⁹、10⁻¹⁰）。
- `λ_red`、`λ_b-v` 下标用正体字符串 `lambda_("red")`、`lambda_("b-v")`；`(3/2) λ/w`、`(5/2) λ/w` 用括号保证分数解析。

## ⑥ 单章编译结果

- `build/agents/new-ch18a/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(17)` / `#include "…/chapters/ch18.typ"`。
- `typst compile build/agents/new-ch18a/main.typ build/agents/new-ch18a/out.pdf --root . --font-path fonts --ignore-system-fonts`：**Exit 0，typst 无任何输出 → 无错误、无警告**。输出 13 页（模板 front matter 4 页 + 正文 9 页）。
- 导出 `c-5.png … c-13.png`（`--ppi 110 --pages 5-13`）**9 张全部用 ViewImage 逐段核对**：章号 18、节号 18-1…18-8、正文、全部公式（竖排分数、`10^(-N)`、`≈`、`times`、下标）、TABLE 1 全部数值、`Fig. 18-1 … 18-13` 与图版 18-A…18-D 占位图题、页界 `/* p.N */` 行内注释处文字连贯无多余空格，**无文字重叠／截断／异常空白**。
- 已知模板限制（目录／页眉硬编码 `18.2` 形式）未处理，按 `parallel-brief.md` 要求不动章文件与 `common/`。

## ⑦ 障碍

无实质障碍。两点说明：
- 自建 clip 脚本运行时 MuPDF 打印 `syntax error: unknown keyword: 'Qq'`（扫描 PDF 内容流中的杂物；`render-pages.py` 内已用 `mupdf_display_errors(False)` 抑制）。**不影响 PNG 生成与编译**，所有放大图正常输出。
- 彩色图版位图按要求本批不处理，仅查看图题；未调用 `crop-figure.py`，未写任何 `figures/` 文件。

## ⑧ 停点（前半批记录；已由第 ⑨ 节「续录批次（p.306–316）」取代，不再有效）

- 本批结束于 **p.305 右栏、节 18-8 Resolution** 倒数段落的**未完句**：

  > "… It is difficult to decide, from looking at the screen, whether the pattern is that of two separate sources or of a single odd-shaped source. **When the hole is so small, or**"

- **下一批从 p.306 的第一句接续这句**（即以 "When the hole is so small, or …" 的后半开头，续完该句），不要另起新段、不要重复前面的文字。ch18.typ 末尾已写 `//` 注释标明停止点。
- 下一批还需处理：p.306 起的 **Fig. 18-14 (a)/(b)** 占位、节 18-8 余下内容、p.306–316 的其余节／栏目（FOR HOME, DESK, AND LAB）／带 `*` 的 short problems／章末 Problems，以及图版 18-E…18-H 的引用（若正文出现）。

## ⑨ 续录批次（p.306–316）—— 收尾

> 录入员：第 18 章续录员（收尾）。**本批取代第 ⑧ 节停点**：ch18.typ 末尾原有的 `// 本批停止点：…`／`// Fig. 18-14 (a)/(b) …` 两行注释已删除，未完句已在 p.306 续完。第 ⑧ 节仅作前半批历史记录保留，不再有效。

### ① 完成页范围

- 完成：**印刷页 p.306–314 的全部正文**（节 18-8 余下、18-9、18-10、18-11、18-12、FOR HOME, DESK, AND LAB 题 1–31、FURTHER READING 6 条）。
- **p.315 为空白页、p.316 为 "part III" 扉页**（下一 Part 的分隔页）。按 `AGENTS.md`／`parallel-brief.md`，`#part(...)` 只在 `main.typ` 用、章文件不写 Part，故二者均不录入章文件；p.316 也非本章正文。
- 续句处理：在 `When the hole is so small, or` 后以行内 `/* p.306 */` 紧接 `the sources are so close …`，**不另起新段、不重复前文**。跨页断句 7 处（`/* p.306 */`–`/* p.310 */`、`/* p.313 */`、`/* p.314 */`）用行内标记，段落间用 `// p.311`、`// p.312`。
- 改动文件：`books/pssc-physics-2e/chapters/ch18.typ`（续录 p.306–314）、`books/pssc-physics-2e/notes/ch18-notes.md`（本小节、第 ⑧ 节标题注）、`build/agents/cont-ch18b/` 下临时文件（`main.typ`、`clips.py`、`clips2.py`、`clips3.py`、`pages/`、`clips/`、`c-5.png … c-20.png`、`hi-16.png`、`out.pdf`）。**未改其它任何文件，未执行 git 操作。**
- 新增 4 个节标题（自动编号 18-9 … 18-12）与 `=== FURTHER READING`；章标题与 `#import` 未动，p.295–305 已有正文未重写。

### ② 逐页看图清单

渲染（Git Bash 下 `uv run` 正常，未出现 `add_item` 崩溃）：
`uv run python scripts/render-pages.py "original/…pdf" 305-316 --dpi 200 --out build/agents/cont-ch18b/pages`
另渲染 `--raw 324-325`（彩色图版 PDF 325–326）、`--grid 100` 网格页 7 张、3 轮 clip 400dpi 放大（`clips.py` 25 张 + `clips2.py` 16 张 + `clips3.py` 5 张，共 46 张）。**12 页整页图 p0305…p0316 全部用 ViewImage 逐页看过**：

| 印刷页 | PDF 页 | 整页图 | 备注 |
|---|---|---|---|
| p.305 | 329 | ✔ | 只核断点：右栏末未完句 "When the hole is so small, or" |
| p.306 | 330 | ✔ | 续句、Fig. 18-14 (a)/(b) 图注、节 18-8 余下、跨左右栏段 |
| p.307 | 331 | ✔ | Fig. 18-15、节 18-9、图版 18-E/18-F/18-G 引用 |
| p.308 | 332 | ✔ | Fig. 18-16/18-17、`6 times 10^(-7)`／`10^(-8)` meter、em dash、引号 |
| p.309 | 333 | ✔ | 分数段、脚注、Fig. 18-18/18-19、节 18-10 |
| p.310 | 334 | ✔ | Fig. 18-20/18-21、节 18-11、图版 18-H 引用 |
| p.311 | 335 | ✔ | 节 18-12 Conclusion（含 "dead spots" 段） |
| p.312 | 336 | ✔ | FOR HOME, DESK, AND LAB 题 1–13、Fig. 18-22 |
| p.313 | 337 | ✔ | Fig. 18-23、题 14–28(b) |
| p.314 | 338 | ✔ | 题 28(c)(d)–31、FURTHER READING 6 条 |
| p.315 | 339 | ✔ | 空白页，无内容 |
| p.316 | 340 | ✔ | "part III" 扉页，非本章正文 |

- 彩色图版：另用 `--raw 324-325` 渲染 PDF 325–326 并逐页看图题（18-A … 18-H）。
- 页码偏移：脚本 `SEGMENTS` 自动处理（p.305→PDF 329，+24），正文页未用 `--raw`。

### ③ `#unclear` 与 `#todofig` 清单

**`#unclear`：无。** 全部正文、公式、数字、图注、人名经 200dpi 整页 + 400dpi 放大确认，未留猜测。

**新增编号 `todofig` 10 张**（各配 `// FIG N-M:` 注释：类型、印刷页、图题全文）：18-14、18-15、18-16、18-17、18-18、18-19、18-20、18-21、18-22、18-23。
- **Fig. 18-14 (a)/(b)**：p.306 上部横跨双栏，前半批正文已引用（"In Fig. 18-14 (a)/(b)…"）、图在本批补占位；图注以 `(a) … (b) … (See Fig. 18-15.)` 全文照录。
- **Fig. 18-15** 图注扫描左缘被裁（显示 "-15"），按序列还原为 18-15，已在 `// FIG` 注释注明；出处 `(Courtesy: Francis Sears, "Principles of Physics, III," Addison-Wesley Publishing Co.)` 照录。
- Fig. 18-22（"For Problem 6."）、Fig. 18-23（"For Problem 12. The light rays pass obliquely through a single slit."）按 ch17 先例放在对应题的 `+` 列表项内，以保证题号 1–31 连续。

**新增彩色图版 `todofig` 4 个**（18-E、18-F、18-G、18-H），`// FIG` 注释统一注明「彩色图版，PDF 325–326，不占印刷页码，留插图批次」，图题按图版页逐字照录：

| 图版 | 首次引用 | 图题全文 |
|---|---|---|
| 18-E | p.307 "(Fig. 18-E opposite page 302)" | Interference seen in white light reflected by a thin soap film. The film fills a circular aperture. The picture was taken shortly after the film had drained enough so that the upper region is less than λ/4 thick for all wavelengths of visible light. |
| 18-F | p.307 "(Fig. 18-F opposite page 302)"（p.308、题 27 再引） | Bright interference seen in red light reflected from the same soap film. Top: at almost the same time that Fig. 18-E was photographed. Below: at a later time. Because the film has drained more, the dark region extends farther down at the top. |
| 18-G | p.307 "(Fig. 18-G opposite page 303)"（题 23/26/28 再引） | An interference pattern produced when light of one spectral color is reflected from the two sides of an air wedge made by separating two pieces of plate glass by a thin sheet inserted at the left end. |
| 18-H | p.310 "Fig. 18-H"（题 10 再引） | Formation of a white light diffraction pattern from the diffraction patterns of the spectral colors. |

- 图版 18-A…18-D 前半批已占位，未动。
- 图版页说明文字（PDF 326 的 "HOW A COLORED DIFFRACTION PATTERN IS FORMED BY WHITE LIGHT" 及整段说明）属插页说明、非印刷页正文，按前半批口径不录入，仅留插图批次。

**其它组件**：`#sidebar` 1 个（FOR HOME, DESK, AND LAB，题 1–31 全部并入；章末无独立 Problems 标题，故**未用** `#exercise`）；`#short-problem` 10 个（题 1、7、9、10、13、19、23、24、25、26，参数按 `(Section N.)` 写 `18-1`／`18-3`／`18-4`／`18-5`／`18-6`／`18-8`／`18-9`×4）；p.309 原书脚注 `* Clearly, the wavelength we are using is the wavelength in the soap film.` 用 `#footnote(numbering: "*")` 呈现，`*` 标记已核对。

### ④ 疑似原书错误

**未发现原书印刷错误。** 记录 3 处曾疑似、经 400dpi 放大排除者：

1. p.309 左栏 "Beam No. 2 … has a longer path than beam No. 2 reflected from the top surface"：200dpi 整页目视曾误读为重复 "No. 2"（疑原书错），400dpi 放大确认原书为 **"than the beam reflected from the top surface"**（无 "No. 2"），照录，非错误。
2. p.311 右栏 "Nearly, this same note may be clearly audible"：200dpi 整页目视疑为 "Nearly"，400dpi 放大确认原书为 **"Nearby"**，照录。
3. p.311 "You may have noticed …" 段引号：200dpi 整页目视疑整段带引号，400dpi 放大确认仅 "dead spots" 带引号、段落首尾无引号，照录。

另：p.310 左栏 "There is no reflection when the film is 1/2 λ thick"、右栏 "at the thickness 1/4 λ … travels an extra distance 1/2 λ"、Fig. 18-21 图注 "when the film is λ/2 thick. The extra distance traveled by b is λ." 均经 400dpi 放大逐字确认，无分数误植。

### ⑤ 表外写法／新发现（登记供主会话，未改 TERMINOLOGY／REVISIONS）

- 破折号：原书 em dash（"wedges—air between plate glass, for instance—show"、"spectrum—yellow or red"）用 Typst `---` 呈现；图号连字符按项目规则写 `-`（原书 "Fig. 18-17 through 18-21" 印作长划）。
- 斜体：`_resolution_`（p.306）、`_maxima_`（题 5）、FURTHER READING 书名 `_…_`，沿用前半批 `_…_` 口径（TERMINOLOGY 待定表未统一前不批量替换）。
- 分数一律 Typst 数学 `$1/2 lambda$`、`$3/2 lambda$`、`$lambda/4$`、`$lambda/2$`、`$3/4 c$`、`$1/10$` 等；负指数 `$6 times 10^(-7)$`、`$10^(-8)$`、`$3 times 10^(-9)$` 括号形式。已核对渲染无 `1/(2λ)` 误排（hi-16.png + PDF 文本层）。
- 断字还原：p.310 左栏末 "unre-" + 右栏首 "flected" → "unreflected"（排版还原）。
- 原书 `(Section N.)` 标注照录在题目文字内；`#short-problem` 参数按章-节补成 `18-N`（与 ch02/ch06/ch17 口径一致）。
- 数字照原书：`.02 cm`、`.01 cm`、`.01-cm slit`（无前导 0）、`0.32 cm`、`5400 angstroms`、`5600 A`、`6100 A`、`0.09 mm`、`3 × 10⁻⁹ sec`。题 7 指数经放大确认为 **10⁻⁹**（非 10⁻⁸）。
- FURTHER READING 人名逐字核对：FINK/LUTYENS、MAGIE（"See especially Thomas Young."）、MURCHIE、VAN BERGEIJK/PIERCE/DAVID, JR.、WEISSKOPF、WIGHTMAN（"Chapters XII and XIV"）。
- 彩色图版实际到 **18-H**（前半批 ⑤ 节已登记），本批正文引用 18-E…18-H 四个，全部占位。

### ⑥ 单章编译结果

- `build/agents/cont-ch18b/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(17)` / `#include "…/chapters/ch18.typ"`。
- `typst compile build/agents/cont-ch18b/main.typ build/agents/cont-ch18b/out.pdf --root . --font-path fonts --ignore-system-fonts`：**Exit 0，typst 无任何输出 → 无错误、无警告**。输出 20 页（front matter 4 + 正文 16）。
- 导出 `c-5.png … c-20.png`（`--ppi 80`）16 张，另 `hi-16.png`（`--ppi 200`）复核分数。**全部用 ViewImage 逐段核对**：续句连贯无多余空格、节号 18-9…18-12、公式（负指数、`1/2 λ` 系列、`λ/4`、`3/4 c`、脚注 `*`）、Fig. 18-14…18-23 及图版 18-E…18-H 占位图题、题号 1–31 连续、`*` 与 `(Section N.)`、FURTHER READING 6 条、斜体与破折号；无文字重叠／截断／异常空白。
- 已知模板限制（目录／页眉硬编码 `18.2` 形式）未处理，按 `parallel-brief.md` 不动章文件与 `common/`。

### ⑦ 障碍

无实质障碍。说明：
- Git Bash 跑 `uv run` 未出现 `add_item` 崩溃，无需改用 PowerShell。
- 彩色图版本批不处理，仅查看图题；未调用 `crop-figure.py`，未写任何 `figures/` 文件。
- p.315 空白、p.316 为 Part III 扉页，均非本章正文，未录入（`#part` 由 `main.typ` 统一处理）。

### ⑧ 停点

- **第 18 章 Light Waves 全章 p.295–316 已录完**（p.315 空白、p.316 为下一 Part 扉页，不录入）。第 ⑧ 节（前半批）停点已被本批取代，ch18.typ 中过时注释已删除。
- 遗留（留插图批次，非录入范围）：编号插图 18-1…18-23 共 23 张、彩色图版 18-A…18-H 共 8 张的重绘／裁剪。
- 后续批次：整书通读、CHECKLIST／REVISIONS 登记、发版（不由本批处理）。
## ⑩ 内容终校记录（2026-11-24，Part II；只核不改源码）

### 实际看图范围与证据

- 已逐页查看本任务范围内 **p.295–314 全 20 页**的扫描（p.302→303 使用页码映射跳过 PDF 325–326 彩色图版）：`build/agents/ProofCh17Ch18/scans/p0295.png` … `p0314.png`。已按双栏顺序核对正文、公式、数据、标点、图注出处、图内结构/标注、正文引用、习题及 FURTHER READING。
- 已逐页查看当前成书 PDF 对应的重排图页（证据位于 `build/agents/ProofCh17Ch18/book/`，包括 p.445–p.452、p.454–p.460、p.463–p.468、p.469–p.471 等章节页），并对照 `chapters/ch18.typ` 与 `figures/ch18-figures.typ`。彩色图版 PDF 325–326 由主会话另行核对，本节只记录主会话已回报的差异。
- 已查看书末答案扫描 `build/agents/ProofCh17Ch18/scans/p0682.png`。Chapter 18 带 `*` 的 short problems 为 1、7、9、10、13、19、23、24、25、26；与章末源码题号及答案块逐项对应，未见题号错配。普通题 2–6、8、11–12、14–18、20–22、27–31 不在答案范围，未擅自补答。

### 确定差异（需后续登记/修订；本轮未修复）

1. **p.307，彩色图版 Fig. 18-F 图题，`chapters/ch18.typ` 第 267 行**：源码图题开头为 `Bright interference seen in red light reflected from the same soap film.`；主会话以 500 dpi 局部扫描证据 `build/agents/part2-plates/caption-F.png` 核对，原书开头为 **`Right: interference seen in red light reflected from the same soap film.`**。这是图题文字差异，不是版式差异；彩色图版修订已由主会话登记到 `REVISIONS.md`，本节不改源。
2. **PDF 326 彩色图版说明（印刷页码不占正文页，位于 p.302 与 p.303 之间）**：扫描左下另有标题 **`How a Colored Diffraction Pattern Is Formed by White Light`** 及其完整两段说明文字；当前 `ch18.typ` 只调用 Fig. 18-H 图像/图题，未录入该说明。证据：`build/agents/part2-plates/explanation-H.png`。这是漏录的原书插页说明，不能以“非正文”删去；由主会话决定后续录入位置。本轮不改章源。
3. **Fig. 18-H 图内字母**：扫描中的 A/B 是图版位图中的印刷字母，当前 `figures/plate18-H.png` 仍以位图呈现，未作为 Typst 真文字重建。证据同为 `build/agents/part2-plates/explanation-H.png` 及主会话彩色图版核对记录。这是项目“图中文字应为真文字”的数字化待处理项，不是原书文字差异；本轮不重绘图版。

### 与扫描一致、未发现差异

- p.295–314 正文英文、公式、负指数/分数、旧单位和 Table 1（p.300 的普通 `A`，非 `Å`）逐页一致；节标题、页界断句、脚注、图注出处和正文 Fig. 18-1–18-23 引用均一致，未发现上述三项外的确定文字/数字录入错误。
- Fig. 18-1–18-23 的 CeTZ 重绘/灰度位图逐图对照，点源/狭缝/屏、波前方向、中心线、θ、w、λ、1/2λ、区间 1–4、薄膜反射/透射光线 a/b、解析度面板 I₁/I₂、习题图中的 60 cm/玻璃板/相位调节器等语义与扫描相符。现代重绘的线条几何比例、人物/照片改为示意线图及单栏尺寸属于项目允许的重现内容不重现版面，未列差异。
- 18-A–18-H 图像顺序、主体完整性和颜色由主会话核对；本节不重复处理彩色位图。
- p.312–314 习题 1–31、星号分布、`(Section N.)` 标注、Fig. 18-22/18-23 题图及六条 FURTHER READING 均核对无缺题、重复题或题号错位。

### 原书疑点/照录项复核

- p.297/18-2 左缘残缺编号、p.303/18-8 左缘残缺编号均为扫描裁切，按连续图号还原，不是正文错误；p.307 Fig. 18-15 左缘残缺编号同型。
- p.300 Table 1 的 `4000 A`、`< 4500 A`、`1 A = 10^(-10) m` 按原书照录；p.301 的 `1.4`、p.303–305 的 `lambda/w` 系列、p.308–310 的薄膜厚度分数均经局部放大核实，未按现代单位或常识改写。
- p.309 脚注 `Clearly, the wavelength we are using is the wavelength in the soap film.`、p.311 `"dead spots"` 引号及 `Nearby` 均与扫描一致。

### 未核范围

- 本节未重做彩色图版 PDF 325–326 的裁剪或重绘（仅纳入主会话提供的三项证据）；未修改 `ch18.typ`、图源、位图、共享登记表；未编译、未跑测试/格式化。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.295–314；成书 PDF 页 431–462（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：31 个图位（CeTZ 函数 19 个，其中相对复核前改动 11 个）；图类订正见第十五节。带 * 题 10 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 18-2、18-3、18-8–18-10、18-14、18-20–18-23 重画；彩色图版 18-A…18-H 复核通过。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
