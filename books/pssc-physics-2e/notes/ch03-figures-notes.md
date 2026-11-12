# ch03 插图批次报告（Space and Its Measures，7 张图）

插图员：第 3 章插图员。范围：ch03 的 7 张插图，3 张 CeTZ 矢量重绘 + 4 张灰度裁剪位图。
扫描页范围为印刷页 p.22–27（PDF 44–49，映射 −22），重点看图/放大页 p.24–27。
所有 Python 调用均经 `uv run`；未改允许范围之外的任何文件；未执行 git add/commit/push。

## ① 7 张图：类型与做法；照片的印刷页与 rect

| 图号 | 印刷页 | 类型 | 做法 |
|---|---|---|---|
| 3-1 | p.24 | 线条图 | **CeTZ 重绘** `fig-3-1()`：虚线三角测量示意图，图中 T/A/B/C/D/E 为真文字 |
| 3-2 | p.25 | 线条图 | **CeTZ 重绘** `fig-3-2()`：基线示意图，far object / direction 1 / direction 2 / base line |
| 3-3 | p.25 | 照片 | **扫描裁剪**：上下两幅城市视差照片，按原书排布一次裁成一张（不拆散） |
| 3-4 | p.26 | 线条图 | **CeTZ 重绘** `fig-3-4()`：近星距离几何图；图题含 $frac(d,b)=frac(l,s)$ 与 $d=b times frac(l,s)$，Caption 照录 |
| 3-5 | p.26 | 照片 | **扫描裁剪**：Barnard's Star 三图叠印天文底片 |
| 3-6a | p.27 | 照片 | **扫描裁剪**：三幅并列木星与伽利略卫星照片，一次裁成一张（含日期、时刻、罗马数字 I–IV） |
| 3-6b | p.27 | 照片 | **扫描裁剪**：Palomar 200-in. 望远镜拍摄的木星 |

照片 rect（200 dpi 整页网格像素坐标，`scripts/crop-figure.py --dpi 200`）：

| 图号 | `--page` | `--rect` | 输出 | 尺寸 |
|---|---|---|---|---|
| 3-3 | 25 | `905,835,1685,1875` | `fig3-3.png` | 780×1040 |
| 3-5 | 26 | `1000,185,1630,900` | `fig3-5.png` | 630×715 |
| 3-6a | 27 | `240,190,1630,640` | `fig3-6a.png` | 1390×450 |
| 3-6b | 27 | `1000,900,1630,1360` | `fig3-6b.png` | 630×460 |

- 每张裁完都用 ViewImage 确认只剩目标照片、无正文/图题/页眉混入、主体未被切。
- 迭代记录：3-6b 初裁 `1000,880,1630,1330` 顶部有白纸横条且木星下缘略被切，改 `y0=900, y1=1360` 重裁后完整；3-5 初裁 `y0=180` 顶部有细白线，改 `y0=185` 重裁后干净。
- 3-3 两幅照片共用一个图号/图题（caption 为 "In these photographs…" 复数），按原书上下排布裁成一张，含两幅之间的留白，未拆散、未丢内容；3-6a 三幅并列一次裁成一张。
- 照片保留灰度层次，**未做二值化、未自动描摹、未补画任何标注**。

## ② 3 张 CeTZ 图的图中标注清单与文本层验证结果

逐字确认依据：`build/agents/fig-ch03/clip.py` 以 400/500/600/800 dpi 对 p.24/25/26 局部放大（`clip-3-1*.png`、`clip-3-2*.png`、`clip-3-4*.png`），逐字辨认后再落笔。

**fig-3-1（p.24）标注清单**：`T`、`A`、`B`、`C`、`D`、`E`；另按原书图内手写数值录入 `60 m`、`2 m`、`6 m`（与正文 "AC = 60 m, DC = 2 m, DE = 6 m" 逐字对应）。
拓扑：T–A–B 共线（视线）、A–C–D 共线（量得基线）、T–C–E 共线（远视线）、D–E；A 处（BAC）、D 处（CDE）各一直角标记；四条线均为虚线。

**fig-3-2（p.25）标注清单**：`far object`（顶点右侧）、`direction 1`（竖排，沿竖直虚线）、`direction 2`（斜线旁）、`base line`（水平实线下方）。三个黑点为 far object 与基线两端；竖直/斜向为虚线，底边为实线。

**fig-3-4（p.26）标注清单**：`to far star`（×2，两条竖直虚线顶端旁）、`near star`、`distance to near star`、`d`、`b`、`base line-diameter of earth's orbit`、`length of path of light in camera`、`l`、`s`、`camera`、`image of far star`、`image of near star`。
几何：两条带向上箭头的竖直虚线、near star 黑点、大三角形（竖直边 d／水平基线 b／斜边）、灰色 camera 矩形内相似小三角形（l／s）及两个像点、5 条指示箭头、外围矩形边框。

**文本层验证**（`pdftotext -layout build/agents/fig-ch03/out.pdf -`，结果存 `out3.txt`）：

- 3-1：`T`(120)、`D`(125)、`2m`(126)、`60 m`(127)、`6m`(127)、`C`(129)、`A`(130)、`E`(130)、`B`(135) —— 六个指定字母全部命中；三个数值的数字与单位字符均在文本层（`-layout` 把 "2 m"/"6 m" 的空格吞成 "2m"/"6m"）。
- 3-2：`far object`(191)、`direction 1`(192)、`direction 2`(197)、`base line`(202) —— 四个标注**完整字符串全部命中**。
- 3-4：`to/far/star`×2、`near/star`、`distance/to near/star`、`d`、`b`、`base line-diameter/of earth's orbit`、`length of path of/light in camera`、`l`、`s`、`camera`、`image of/far star`、`image of/near star`（约 221–267 行）全部命中。

**硬检查结论**：三张线条图的所有图中文字均为可选中、可搜索的真文字，没有任何文字留在位图里。

> 说明（唯一与扫描图的风格差异）：3-2 的 `direction 2` 原书沿斜线斜写。初版用 `trotate(-52deg)` 斜排时，`pdftotext -layout` 将其拆成 `dir`/`ec`/`tio`/`n2` 片段、完整串不可搜；为满足"文本层可搜"硬检查，改为水平排布（**文字内容照录不变**，源码有注释）。其余所有标注的方向、位置、比例均按扫描图。

## ③ 看不清／存疑处（不凭常识补）

1. **p.24，Fig. 3-1 右侧**：`C`/`D`/`E` 与三个数值挤在一起、均为手写斜体，经 800 dpi（`clip-3-1-detail.png`）放大逐字辨认。三个数值后的**单位字符在扫描中形似手写 "m" 或 "3"**；依据正文 "AC = 60 m, DC = 2 m, DE = 6 m"（p.24）判读为 `m` 录入，未凭常识补写其它内容，也未改动任何几何或数字。若主会话复核认为该字符另有所指，请以此处为准调整（这是本批唯一存疑的字形，未用黄底：判为可确认，非"看不清"）。
2. **p.27，Fig. 3-6a**：照片内日期 `August 27, 1916` / `Sept. 4, 1916`、时刻 `12h 50m UT` / `15h 33m UT` 与罗马数字 `I`–`IV` 是照片自带的印刷文字，随灰度照片一并保留（不是真文字、不补画、不描摹），符合 figures.md「照片不补画图中不存在的标注」。放大图 `clip-3-6a.png` 已逐字确认这些字，无辨认存疑。
3. **p.26，Fig. 3-4**：相机内 `l`、`s`、`image of …` 等手写标注在 600 dpi（`clip-3-4-camera.png`）下均可辨认，无存疑；指示箭头原书为手绘曲线，重绘以直线箭头近似（方向/指向一致），无内容缺失。
4. 未发现需要 `#unclear` 或黄底 `box(fill: rgb("#ffe58f"))` 标记的刻度／字母；未编造任何图中不存在的标注。

## ④ 单章编译结果

- 入口 `build/agents/fig-ch03/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(2)`、`#include …/ch03.typ`）。
- 命令：`typst compile build/agents/fig-ch03/main.typ build/agents/fig-ch03/out.pdf --root . --font-path fonts --ignore-system-fonts` → **EXIT=0，标准输出/错误均为空：无错误、无警告**。
- 过程报错一次并解决：`import cetz.draw: *` 把 cetz 的同名 `rotate` 变换带进来，遮蔽了 Typst 原生 `rotate`（报 "Rotate takes a single z-angle…"）。在 import 前用 `let trotate = rotate` 捕获 Typst 原生函数后通过。
- 单章 PDF 共 **13 页**（模板 front matter 4 页，正文第 5–13 页）。导出 PNG `--ppi 90 --pages 5-13`（任务指定 5-12；因 3-6b 落在第 13 页，补导第 13 页以逐图核对）。
- 逐图对照（ViewImage）：`c-7`(3-1)、`c-8`(3-2)、`c-9`(3-3)、`c-10`(3-4)、`c-11`(3-5)、`c-12`(3-6a)、`c-13`(3-6b)，核对虚线/箭头方向、字母与标注位置、相似三角形比例、灰色相机、照片完整性、图题出处（3-6a 的 `(Courtesy: Yerkes Observatory.)` 照录）。7 处 `#todofig` 全部替换、无残留，章文件顶部已加 `#import "/books/pssc-physics-2e/figures/ch03-figures.typ": *`，`// FIG` 注释保留并各补一行 `// 图来源：…`。

## ⑤ 未完成或障碍

- **无未完成项**：7 张图全部完成，7 处占位全部替换。
- 障碍：Git Bash 偶发 `fatal error - add_item … errno 1` fork 错误（约 4 次，涉及 `uv run` / `typst`），均重试一次即成功；`fonts/` 为空但带 `--font-path fonts --ignore-system-fonts` 编译正常（模板自带字体）；`pdfinfo` 曾报一次 `Syntax Error: Suspects object is wrong type (boolean)`（无害，页数读取正常）。
- 改动文件（仅限允许范围）：`books/pssc-physics-2e/figures/ch03-figures.typ`（新建）、`fig3-3.png`/`fig3-5.png`/`fig3-6a.png`/`fig3-6b.png`（新建）、`books/pssc-physics-2e/chapters/ch03.typ`、`books/pssc-physics-2e/notes/ch03-figures-notes.md`（本报告）；`build/agents/fig-ch03/` 下临时文件：`pages/`、`clip.py`、`clip-*.png`、`main.typ`、`out.pdf`、`out*.txt`、`c-*.png`。
- 未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git add/commit/push。
