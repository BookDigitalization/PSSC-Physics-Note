# ch12 录入报告（前半：p.200–210）

录入员批次：new-ch12a（2026-11-12）。范围：章 12 Reflection and Images 的 p.200–210（p.211–219 留给后续批次）。

## ① 完成页范围与看图清单

- 录入范围：p.200–210，含节 12-1 Shadows → 12-8 Astronomical Telescopes（至 p.210 末句 "The heart of the Hale telescope at Mt. Palomar is a parabolic mirror 5 meters in diameter."）。
- 渲染：`build/agents/new-ch12a/pages/p0200.png…p0210.png`（200 dpi），**11 页全部逐页 ViewImage 看图录入**：p.200、201、202、203、204、205、206、207、208、209、210。
- 另做了 6 张局部放大 clip（300–500 dpi，`build/agents/new-ch12a/z-*.png`）：p.200 §12-1 全段、p.201 图 12-3 图注编号（两次，第二次从页左缘起）、p.205 节标题 12-5、p.209 "Section 12-9" 括注、p.210 α 句。
- 修改文件：新建 `chapters/ch12.typ`、本报告；临时文件仅在 `build/agents/new-ch12a/`。未动其它文件，未 git。

## ② #unclear / todofig 清单

- **无 `#unclear`**（全部文字已确认；无凭猜测补写的内容）。
- **todofig 20 个**（全部为占位，图号＋图题照录，`// FIG` 注释含类型／页码／图中标注）：
  - p.200：12-1（照片×2）
  - p.201：12-2（线条图：影的形成截面图，标注 light source/screen/obstacle/a/b/c/d）、12-3（照片×2）
  - p.202：12-4（照片×2）、12-5（素描）
  - p.203：12-6（素描）
  - p.204：12-7a（照片）、12-7b（照片）、12-8（照片＋光路叠加，标注 I/R/50°/50°/P）
  - p.205：12-9（线条图）、12-10（线条图，标注 Mirror/L/M/H/H'/i/r/1/2）
  - p.206：12-11（照片）、12-12（照片）
  - p.207：12-13（线条图）、12-14（照片）
  - p.208：12-15（照片 a/b）、12-16（线条图，F）
  - p.209：12-17（线条图，A/B/F）
  - p.210：12-18、12-19（线条图）、12-20（素描 a/b）
  - 插图批次注意：12-2、12-9、12-10、12-13、12-16、12-17、12-18、12-19 是光路／几何线条图，应 CeTZ 重绘；12-7a/7b、12-15、12-16（原图是照片或照片性质）需按扫描判断。

## ③ 疑似原书错误

1. **p.201 图 12-3 的图注编号印作 "2-3"**（同页 12-1、12-2 编号正常；500 dpi 从页左缘放大确认不是裁切丢字）。应为 12-3。todofig 取 "12-3"（正文引用均为 Fig. 12-3），图注文字逐字照录，源码有注释登记。**未自行改 REVISIONS.md，请主会话登记。**
2. p.209 "…reflected back along the same path to the parabolic mirror **(see also the end of Section 12-9)**"——指向后文 12-9 节，看似可疑但扫描确凿，照录。

## ④ 新发现的表外写法

- 无新术语／单位问题。本段公式仅斜体点名与角记号（$H$、$H'$、$i$、$r$、$alpha$、$f$ 等），已用 Typst 数学。
- 两条反射定律原书为缩排斜体引文，用 `#block(inset: …)`＋斜体呈现（未用色框组件，见 series.typ 无对应组件；如需统一可后议）。

## ⑤ 编译结果

- 单章编译 `build/agents/new-ch12a/main.typ`（counter update(11)）：**无错误、无警告**（EXIT=0，stderr 空）。
- 导出 c-5…c-12.png（8 页正文）逐页目测：节号 12-1…12-8 自动编号正确，todofig 占位与图题正常，斜体/数学正常；曾发现末段被 fig 12-19/12-20 占位框从句中打断，已把两图移到段后，重新编译通过。

## ⑥ 障碍

- 无。PyMuPDF clip 渲染时的 `MuPDF error: syntax error: unknown keyword: 'Qq'` 为原 PDF 内容流噪音，不影响输出图。

## ⑦ 本段之外未录入的页

- **p.211–219**（12-9 节起，含 FOR HOME, DESK, AND LAB、Problems、带 * short problems、FURTHER READING）未录入，留给后续批次。
- 注意：p.210 末句 "The heart of the Hale telescope at Mt. Palomar is a parabolic mirror 5 meters in diameter." 之后 p.211 很可能还有同段后续文字（本批未看 p.211，未录入），后续批次衔接时请从 p.211 开头核对。

## 续录批次（p.211–219，第五批）

> 本节由主会话在第五批正文录入完成后补写，用于纠正旧版第 ⑦ 节与现状的矛盾。页码均取自 `chapters/ch12.typ` 的 `// p.N`／`/* p.N */` 标记；逐页清单依据 `build/agents/cont-ch12/` 下的页面 PNG 文件名如实列出，并由本补写员用 ViewImage 抽查确认。旧正文保持 append-only，未删改。

### 1. 完成页范围与断点衔接

- 续录批次 `cont-ch12` 完成 **p.211–219**（9 个印刷页）；`ch12.typ` 现止于 p.219（章末 `=== FURTHER READING` 四条书目：GRIFFIN、JENKINS & WHITE、LITTLE、MINNAERT）。
- 全章 **p.200–219（20 个印刷页）已全部录完**：旧批 `new-ch12a` 录 p.200–210（见本文件前半），本续录批次补 p.211–219，两批合并为完整一章。
- 断点：旧批止于 p.210 末句 "The heart of the Hale telescope at Mt. Palomar is a parabolic mirror 5 meters in diameter."（`ch12.typ:181`）；续录以 `// p.211`（`ch12.typ:183`）另起段落衔接。
- 续录段页界标记齐全：`// p.211`(:183)、`// p.212`(:193)、`/* p.213 */`(:211)、`// p.214`(:223)、`/* p.215 */`(:253)、`/* p.216 */`(:262)、`// p.217`(:274)、`// p.218`(:313)、`/* p.219 */`(:345)。
- 改动文件：仅在 `chapters/ch12.typ` 末尾续写；本笔记（本节追加）。未改任何其它 `chapters/*.typ`、CHECKLIST／CHAPTERS／REVISIONS／main.typ，未 git 提交。`verify.pdf` 写入 `build/agents/cont-ch12/`。

### 2. 逐页看图清单（p.210 断点核对 + p.211…p.219）

依据 `build/agents/cont-ch12/pages/` 下页面 PNG 文件名列出（10 张整页渲染图）：

| 印刷页 | 页面 PNG | 要点 |
|---|---|---|
| p.210 | `p0210.png` | 断点核对页（旧批末页）：Fig. 12-18/12-19/12-20、末句 "The heart of the Hale telescope…" |
| p.211 | `p0211.png` | 续录首屏：§12-8 续、Fig. 12-21 Hale 望远镜照片 |
| p.212 | `p0212.png` | §12-9 Images and Illusions、Fig. 12-22 |
| p.213 | `p0213.png` | Fig. 12-23、12-24 与像大小／位置公式 |
| p.214 | `p0214.png` | 相似三角形推导、Fig. 12-25 |
| p.215 | `p0215.png` | Fig. 12-26、12-27、§Real and Virtual Images |
| p.216 | `p0216.png` | Fig. 12-28 |
| p.217 | `p0217.png` | FOR HOME, DESK, AND LAB 起始、Fig. 12-29/12-30 |
| p.218 | `p0218.png` | 第 12–13 题、Fig. 12-31/12-32 |
| p.219 | `p0219.png` | 全章末页：第 22–30 题、FURTHER READING |

- 同目录另有覆盖 p.211–p.219 的 `z-*.png` 局部放大裁剪图（如 `z-p211-1022*.png`、`z-p211-rightcol.png`、`z-p212-sub*.png`、`z-p213-eq/frac/sub.png`、`z-p214-*.png`、`z-p215-cap*.png`、`z-p217-*.png`、`z-p218-*.png`、`z-p219-*.png`）、`c-5.png…c-19.png` 单章编译导出核对图（15 张）、`main.typ`、`out.pdf`／`recheck.pdf`。
- 本补写员用 ViewImage 抽查确认 **p.210**、**p.211**、**p.219** 三页，与 `ch12.typ` 内容一致；其余页以 build 产物文件名为据如实列出，未逐页重看，亦不代该批 agent 断言逐页看图的过程细节。

### 3. 本批新增 #todofig 清单与 #unclear 统计

统计方式：Grep `ch12.typ` 的 `#todofig\(`，全章共 **33 处**；以 `// p.211`(:183) 为界按源码行号区分已录段与本批新增。

**本批新增（p.211–219，行 189–323）：12 处**（均带 `// FIG` 注释：类型／印刷页／图题全文）：

| 图号 | 印刷页 | 类型／图题要点 |
|---|---|---|
| 12-21 | p.211 | 照片：Hale 望远镜（箭头指向主镜） |
| 12-22 | p.212 | 照片：抛物面镜成的实像灯泡（厘米刻度尺） |
| 12-23 | p.213 | 线条图：双光线定像的位置与大小 |
| 12-24 | p.213 | 线条图：相似三角形求像物大小比 |
| 12-25 | p.214 | 线条图：另一组相似三角形（$S_i/f$） |
| 12-26 | p.215 | 线条图：球面镜与抛物面镜关系（C、F） |
| 12-27 | p.215 | 素描：凹面镜成放大虚像 |
| 12-28 | p.216 | 线条图：凹面镜虚像的双光线光路 |
| 12-29 | p.217 | 线条图：For Problem 5 |
| 12-30 | p.217 | 线条图：For Problem 6 |
| 12-31 | p.218 | 线条图：For Problem 12（后视镜） |
| 12-32 | p.218 | 线条图：The periscope of Problem 13 |

- **已录段（p.200–210，行 10–179）：21 处** —— `12-1`…`12-20`（`12-7` 拆 `12-7a`／`12-7b` 两个占位）。
- **全章累计 33 处**（`12-1`…`12-32`，含 12-7a/12-7b），编号连续，全部留给插图批次。
- 注：旧第 ② 节写「todofig 20 个」，以本次 Grep 为准实为 **21 处**（12-7a／12-7b 各一）；差异在此注明，旧正文不改。
- **`#unclear`：本批新增 0、全章 0**（Grep `#unclear|#dnote` 全章无匹配）；**数字版注 `#dnote`：全章 0**。

### 4. 疑似原书错误／存疑照录

- Grep `// FIG`、`#unclear`、数字版注：本批续录段（p.211–219）的 `// FIG` 均为常规「类型／页码／图题全文」登记，无 `#unclear`、无 `#dnote`、无「疑似原书错误／存疑」注释 → **本批：无**。
- 全章唯一的疑似原书错误登记在旧段 p.201（`ch12.typ:20`：`// 原书图号印作 "2-3"（应为 12-3，疑似原书漏印 1，见 notes 报告）`），已在旧第 ③ 节记录；p.209 "see also the end of Section 12-9" 照录亦见旧第 ③ 节。本批未新增。

### 5. 单章编译结果

- 命令（本补写员亲自跑一次）：
  `typst compile build/agents/cont-ch12/main.typ build/agents/cont-ch12/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- `build/agents/cont-ch12/main.typ`：`#counter(heading).update(11)` + `#include ch12.typ`（章号 12，与旧批一致）。
- 结果：**EXIT=0，stderr 为空 —— 无错误、无警告**；输出 `verify.pdf` 共 **19 页**（模板 front matter 4 页 + 正文 15 页；页数经 `uv run python` + PyMuPDF 统计）。
- 产物写入 `build/agents/cont-ch12/verify.pdf`；目录内原有 `out.pdf`、`recheck.pdf` 为前次编译产物，未改动。

### 6. 旧第 ⑦ 节「未录入」表述已被取代；p.210 末句预警的处理

- **取代声明**：旧第 ⑦ 节「p.211–219 未录入，留给后续批次」，以及旧第 ① 节标题「前半：p.200–210」／首行「p.211–219 留给后续批次」的表述，已由本续录批次（第五批 `cont-ch12`：p.211–219 录入完成、全章 p.200–219 录完）**取代而失效**。按 append-only 约定，旧正文一律保留、不删改，仅以本节追加说明；自此 `notes/` 与 `chapters/` 状态一致。
- **p.210 末句预警的处理**：旧第 ⑦ 节预警「p.210 末句…之后 p.211 很可能还有同段后续文字（本批未看 p.211），衔接时请从 p.211 开头核对」。续录时经本补写员 ViewImage 抽查 p.210、p.211 扫描页核对：
  1. p.210 右栏末句 "The heart of the Hale telescope at Mt. Palomar is a parabolic mirror 5 meters in diameter." 本身即该段**完整结尾**；
  2. p.211 左栏开头为**另起的新段落** "A metal framework which supports the parabolic mirror is mounted on axles and bearings…"（§12-8 Astronomical Telescopes 续，紧接 Fig. 12-21），并非该末句所属段落的后续文字；
  3. 据此 `ch12.typ` 保留旧末句不动（:181），以独立 `// p.211`（:183）另起段落衔接，**未使用行内 `/* p.211 */` 断句拼接，也没有遗漏同段文字**；预警所担心的「同段后续文字」经看图确认不成立。续录段内其它跨栏／跨页断句（如 `/* p.213 */`、`/* p.215 */`、`/* p.216 */`、`/* p.219 */`）按项目约定用行内注释合并在各自印刷页范围内，与 p.210→p.211 的段落边界无关。
