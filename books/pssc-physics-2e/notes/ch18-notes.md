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

- **彩色图版实际到 18-H**：CHAPTERS.md / CLAUDE.md 记为 "18-A … 18-G"，但 PDF 326 上还有 **18-H**（"Formation of a white light diffraction pattern from the diffraction patterns of the spectral colors."）及整段说明 "How a Colored Diffraction Pattern Is Formed by White Light"。本批正文只引用 18-A…18-D。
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

## ⑧ 停点（下一批从这里接续）

- 本批结束于 **p.305 右栏、节 18-8 Resolution** 倒数段落的**未完句**：

  > "… It is difficult to decide, from looking at the screen, whether the pattern is that of two separate sources or of a single odd-shaped source. **When the hole is so small, or**"

- **下一批从 p.306 的第一句接续这句**（即以 "When the hole is so small, or …" 的后半开头，续完该句），不要另起新段、不要重复前面的文字。ch18.typ 末尾已写 `//` 注释标明停止点。
- 下一批还需处理：p.306 起的 **Fig. 18-14 (a)/(b)** 占位、节 18-8 余下内容、p.306–316 的其余节／栏目（FOR HOME, DESK, AND LAB）／带 `*` 的 short problems／章末 Problems，以及图版 18-E…18-H 的引用（若正文出现）。
