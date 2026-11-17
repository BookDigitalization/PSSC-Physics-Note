# Ch.4 插图重绘报告 — Functions and Scaling（p.41–p.45）

插图员：第 4 章插图员。6 张图全部为线条图／坐标图，一律 **CeTZ 矢量重绘**，未裁剪位图、未自动描摹。
逐页看图：p.40–p.45 整页（200 dpi，含 `--grid 100` 网格图）＋ 6 张图局部放大（450–600 dpi），
放大图与临时脚本均在 `build/agents/fig-ch04/` 下。

## ① 6 张图各自做法与图中标注清单

图文件 `books/pssc-physics-2e/figures/ch04-figures.typ`：顶部
`#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size`，
导出 `fig-4-1()`…`fig-4-6()`，均为 `fig-canvas(w, h, { import cetz…; import cetz.draw: *; … })`。
抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；坐标轴 `fig-stroke` + `mark: (end: ">")`，刻度短线
`fig-thin-stroke`，图中文字全部 `content(...)` + `text(size: fig-font-size)[…]` 真文字。
变量名为 `curve`/`pr`/`gx`/`gy`/`wy`/`vx`/`L`/`i` 等，未占用 fill/stroke/line/circle/arc/content/group。

| 图号 | 印刷页 | 画布 | 做法 | 图中标注清单 |
|---|---|---|---|---|
| 4-1 | p.41 | 110×70 | 带箭头坐标轴；直线 `W=440V` 过原点；分段竖线作相似三角形竖边；实心圆数据点 | 纵轴 `Weight (lb.)`（竖排，逆时针 90°）刻度 300/600/900/1200/1500；横轴 `Volume (ft³)` 刻度 1/2/3/4；直线过 (1,440)、(2,880)、(3,1320)，3 个实心点；3 条由横轴刻度上引的竖直辅助细线 |
| 4-2 | p.42 | 120×100 | 同一不规则轮廓缩放：小图左上（22×28）、大图右下（66×84，线性尺寸 3 倍）；两图内均画 7×9 均匀方格，方格线端点由扫描线与轮廓求交精确裁剪 | 无数字刻度、无字母。轮廓为带右侧凹口＋右下小凸耳的豆形；两图方格数相同、单个方格线性尺寸 3 倍（面积 9 倍），对应题注 "measuring corresponding squares" |
| 4-3 | p.43 | 120×76 | 轮廓水平镜像（凹口在左，与扫描图一致）；小图左（30×35）、大图右（60×70，2 倍）；每个图形 2 条过中心的弦（左上-右下、左下-右上） | 小图内 `L`、`M`，大图内 `L'`、`M'`（数学斜体＋撇号，真文字）；无方格、无数字 |
| 4-4 | p.43 | 110×78 | 带箭头坐标轴；5×5 细网格（横每 2、纵每 20）；`A=L²` 用 41 点分段 `line` 逼近抛物线；4 个空心圆 | 纵轴 `Area in (m²)`（竖排）刻度 0/20/40/60/80/100；横轴 `Length of Edge in Meters` 刻度 0/2/4/6/8/10；空心圆在 (2,4)、(4,16)、(6,36)、(8,64)；曲线终点 (10,100) |
| 4-5 | p.44 | 100×86 | 带箭头坐标轴；4×7 细网格（横每 1、纵每 10）；`V=L³` 用 41 点分段 `line` 逼近三次曲线；4 个空心圆 | 纵轴 `Volume (m³)`（竖排）刻度 0/10/20/30/40/50/60/70；横轴 `Length (m)` 刻度 0/1/2/3/4；空心圆在 (0,0)、(2,8)、(3,27)、(4,64)；曲线终点 (4,64)。**x=1 处原书无圈，未补** |
| 4-6 | p.45 | 170×62 | 点 P 实心点＋字母；4 条从 P 向右张开的锥形光束射线（上下各 2 条，含 1 条短内线）＋1 条中部独立短斜线；2 条带右箭头的水平距离线；2 条向下弯的分段折线引线箭头 | 点 `P`；`4 m²`、`16 m²`（各带弧线引线箭头，近处/远处）；`6 m`、`12 m`（两条水平箭头线上方）；无其它数字 |

章文件 `chapters/ch04.typ`：6 处 `#todofig("4-M")[图题]` 全部换成 `#fig("4-M", fig-4-M())[图题]`
（图题用正则从原占位逐字提取后原样放回，含 `steeper? or less steep?`、`¼`、`$L'$` 等原书标点，未"纠正"；
Caption 不带编号，`Fig. 4-M` 由组件自动输出）。顶部加
`#import "/books/pssc-physics-2e/figures/ch04-figures.typ": *`；保留紧邻的 `// FIG` 注释，
各补一行 `// 图来源：CeTZ 重绘 p.N`（p.41/42/43/43/44/45）。`#todofig` 残留 0。

## ② 文本层验证结果（pdftotext -layout，硬检查通过）

`pdftotext -layout build/agents/fig-ch04/out.pdf -`（另存 `build/agents/fig-ch04/text.txt`，438 行）。

- **轴标全部为完整可搜字符串**：`Weight (lb.)`(L98)、`Volume (ft³)`(L118)、`Area in (m²)`(L257)、
  `Length of Edge in Meters`(L273)、`Volume (m³)`(L318)、`Length (m)`(L339)。
  三处竖排轴标用 cetz `content(..., angle: 90deg, ...)`，在 `-layout` 下仍输出为完整单词，未被拆成单字符。
- **刻度数字**：1500/1200/900/600/300、100/80/60/40/20/0、70/60/…/0、横轴 1/2/3/4 与 0/2/…/10 均在文本层。
- **Fig 4-6 图内标注**：`4 m²`、`16 m²`、`6 m`、`12 m`、`P` 均在（L423–428）。
- **Fig 4-3 图内字母**：𝐿′、𝐿、𝑀′、𝑀（数学斜体真文字）均出现在图区文本层。
- 图题 `Fig. 4-1`…`Fig. 4-6`、`steeper? or less steep?`(L121) 均可搜。
- 单位上标 `ft³`/`m²`/`m³` 为 Unicode 真文字，可搜。

逐图 PNG 对照（`--ppi 90 --pages 5-12`，c-5…c-12）：4-1 在 c-6、4-2 在 c-7、4-3 在 c-8、
4-4 在 c-9、4-5 在 c-10、4-6 在 c-12（c-11 为 §4-3 正文公式页）。核对了坐标轴方向、刻度数值、
曲线走向、方格数量、字母位置、图题；6 张图均无出界、重叠、截断或元素缺失。

## ③ 看不清／存疑处（不得凭常识补）

**无看不清的数字，故无黄底标注、无需列"看不清页码"。** p.41–p.45 全部刻度与数字均经
450–600 dpi 放大逐字确认。

- 第一批 `ch04-notes.md` 记录的唯一存疑：**Fig 4-4 纵轴标题**在 400 dpi 放大读作 `Area in (m²)`、
  整页图似 `Area (m²)`（p.43）。本次用 600 dpi 紧裁剪
  `build/agents/fig-ch04/zoom/fig4-4-axis.png` 复核，清晰为 **`Area in (m²)`（含 in）**，存疑消除，按此重绘。
- **数据点严格按扫描图，未凭常识补**：Fig 4-5 表格有 1 m→1 m³，但扫描图 x=1 处无空心圆（600 dpi 确认），
  未补；Fig 4-4 圈在 x=2/4/6/8（4 个，非表格的 1/2/3/4 m），Fig 4-5 圈在 x=0/2/3/4（4 个）——均逐个
  数自放大图，照录未改。Fig 4-1 只标 (1,440)/(2,880)/(3,1320) 三个点，与登记一致。
- **示意性近似（非数字、非数据，不涉及补刻度）**：Fig 4-2 方格按放大图目测取 7 列×9 行均匀网格
  （原书无数字刻度；边界格被轮廓裁剪，行列数在凹口/凸耳处不可逐格精确点清）；Fig 4-6 的弧线引线箭头
  用分段折线近似；Fig 4-1 直线右端按扫描图延长到约 (3.4, 1496) 处，该处原书未标数值。
  以上均按扫描图所见绘制，未添加任何原书没有的刻度或数据。

## ④ 单章编译结果

- `build/agents/fig-ch04/main.typ`（内容按任务给定：`#import "/common/series.typ": *` / `#show: series` /
  `#counter(heading).update(3)` / `#include ".../ch04.typ"`）。
- 命令：`typst compile build/agents/fig-ch04/main.typ build/agents/fig-ch04/out.pdf --root . --font-path fonts --ignore-system-fonts`
  → **EXIT=0，stdout/stderr 均为空：无错误、无警告**。
- 导出 PNG：`… "build/agents/fig-ch04/c-{p}.png" --ppi 90 --pages 5-12` → EXIT=0，生成 c-5…c-12 共 8 张。
- `fonts/` 为空，但 Typst 内置字体可正常编译，无字体缺失警告。

## ⑤ 未完成或障碍

**6 张图全部完成，无未完成项、无阻断障碍。** 说明：

- cetz 0.4.2 无 `clip`；Fig 4-2 的"图形内方格"用 `build/agents/fig-ch04/gen.py` 以扫描线求
  网格线与轮廓的交点，把每条网格线裁成落在轮廓内的线段（凹口处自然断成两段），硬编码为 `line()`
  语句，保证端点贴合轮廓——未裁位图、未用 vtracer 之类自动描摹。轮廓用 Catmull-Rom 平滑的密集点列
  ＋ `line(..., close: true)` 分段逼近（figures.md 允许"分段 line 逼近曲线"）。图文件由该脚本生成后
  经编译验证。
- 原书 4-4/4-5 为灰底白色网格坐标纸；按批次规范重绘为白底 + `fig-thin-stroke` 细网格 + 带箭头
  坐标轴（属"重现内容、不重现版面"），网格数量与原书一致（4-4 为 5×5、4-5 为 4×7）。
- 4-4/4-5 原点处纵轴与横轴各标一个 `0`（登记注释两轴刻度均含 0），位置错开不重叠；原书仅在左下角
  共用一个 `0`，此处按登记照录。
- 改动文件仅：`figures/ch04-figures.typ`（新建）、`chapters/ch04.typ`、`notes/ch04-figures-notes.md`
  （本报告）、`build/agents/fig-ch04/` 下临时文件（clip.py、clip2.py、clip3.py、gen.py、
  patch-ch04.py、main.typ、pages/、zoom/、generated.typ、out.pdf、text.txt、c-5…c-12.png）。
- 未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、
  别人的章文件、`original/`；未执行 `git add/commit/push`；未写 `build/pssc-physics-2e.pdf`。

---

# 第二批：4 处剩余 `#todofig`（2026-11-17）

插图员：ch04 插图员。处理 ch04 中余下 4 处占位：Fig. 4-7、4-8a、4-8b、4-9。
按 `// FIG` 注释判型：4-7 为坐标曲线图 → CeTZ 矢量重绘；4-8a/4-8b 为半色调照片、
4-9 为雕版版画 → 灰度 PNG 裁剪。无一处把线条图裁成位图，未自动描摹。
逐页看图：p.46（4-7）、p.49（4-8a/4-8b/4-9）整页 200 dpi + `--grid 100`；
4-7 另用 pymupdf `clip` 600/400 dpi 放大确认刻度与曲线；p.49 用 50 px 细网格
（`build/agents/fig-ch04/zoom_grid.py` 生成 `p0049-left-*.png`、`p0049-right.png`）逐张定 rect。
临时图与脚本均在 `build/agents/fig-ch04/` 下。

## ① 4 张图各自做法

| 图号 | 印刷页 | 类型 | 做法 | 图中标注清单 |
|---|---|---|---|---|
| 4-7 | p.46 | 线条图（坐标曲线图，灰底网格） | `fig-4-7()` 追加到 `figures/ch04-figures.typ` 末尾，`fig-canvas(180,96)`；带箭头坐标轴、细网格、`I/I₁=(10/d)²` 用 81 点分段 `line` 逼近、5 个实心数据点 | 纵轴 `Intensity`（竖排）刻度 0/1；横轴 `Distance (m)` 刻度 0/10/20/30/40/50；5 点标注 $I_1$、$1/4 I_1$、$1/9 I_1$、$1/16 I_1$、$1/25 I_1$（真文字数学），分别在 d=10/20/30/40/50 |
| 4-8a | p.49 | 照片（半色调） | `scripts/crop-figure.py` 裁灰度 PNG | 图含顶部刻度尺、手写“4 inches”括线、野牛与瞪羚两根腿骨、骨上“1770”手写号（均为位图原样保留，不补画标注） |
| 4-8b | p.49 | 照片（半色调） | 同上 | 瞪羚腿骨放大图，单根骨头，无图内文字 |
| 4-9 | p.49 | 雕版版画（Galileo 骨骼示意） | 同上 | 上方小细骨 + 下方大粗骨两根，无数字标注 |

章文件 `chapters/ch04.typ`：4 处 `#todofig(...)` 全部替换为
`#fig(...)`——4-7 用 `fig-4-7()`，4-8a/4-8b/4-9 用
`image("/books/pssc-physics-2e/figures/fig4-N.png", width: 100%)`。
图题逐字照录原占位（含破折号 `—`、`¼`、撇号 `’` 等原书标点，未改）；
各保留 `// FIG 4-N:` 注释并补一行 `// 图来源：CeTZ 重绘 p.46` / `// 图来源：扫描裁剪 p.49`。
图文件已有 `#import ".../ch04-figures.typ": *`，直接复用未重复添加。全章 `#todofig` 残留 0。

## ② 照片裁剪 rect（`--dpi 200`，印刷页 p.49 = PDF 71）

| 输出 PNG | --page | --rect (x0,y0,x1,y1) | 尺寸 |
|---|---|---|---|
| `figures/fig4-8a.png` | 49 | `248,600,862,1275` | 614×675 px, gray |
| `figures/fig4-8b.png` | 49 | `262,1450,882,1820` | 620×370 px, gray |
| `figures/fig4-9.png` | 49 | `1015,1515,1655,1908` | 640×393 px, gray |

裁后逐张 ViewImage 核对：4-8a 仅含刻度尺/括线/两根腿骨，无上方正文、无下方 4-8a 图注；
4-8b 仅一根骨头，无相邻图注；4-9 含大小两根骨，无正文、无 4-9 图注；三张均未切掉主体边缘、
灰度层次保留未二值化。

## ③ 看不清／存疑处

**无需黄底标注、无凭常识补的数字。** 4-7 的五个分母（4/9/16/25）与 0–50 刻度经 p.46 400/600 dpi
放大逐字确认，与章内表格（§4-3 的 distance/intensity 表）互证；4-7 纵轴顶端只标 `1`、底端 `0`，
按扫描照录，未补写 1/4、1/9 等纵轴刻度数字（原书无）。照片内手写体（4 inches、1770）为位图原样，
不作录入也不"纠正"。

## ④ 单章编译与核对结果

- 复用 `build/agents/fig-ch04/main.typ`（`#counter(heading).update(3)`）。
- `typst compile … --root . --font-path fonts --ignore-system-fonts`：**EXIT=0，无错误、无警告**。
- 文本层（pymupdf `get_text()`）：`Intensity`、`Distance (m)`、`1/25` 均可搜
  （`1/25` 亦见于 §4-3 表格，图区实测 `Distance (m)` 单独命中第 13 页，证实 CeTZ 图中文字为真文字）；
  四个图题 `Fig. 4-7`/`4-8a`/`4-8b`/`4-9` 均可搜。
- 导出含图页 PNG 逐图核对：p13=4-7（坐标轴方向、刻度、曲线陡降趋平走向、5 点标注齐全不重叠、无出界）、
  p16=4-8a、p17=4-8b、p18=4-9（位图完整、无正文混入、图题正确显示于图下）。四图均通过。

## ⑤ 未完成或障碍

**4 处全部完成，无未完成项、无阻断障碍，无黄底 TODO。**
改动文件仅：`chapters/ch04.typ`、`figures/ch04-figures.typ`（追加 fig-4-7）、
`figures/fig4-8a.png`/`fig4-8b.png`/`fig4-9.png`（新建）、本报告、`build/agents/fig-ch04/` 临时文件。
未改 `common/`、`main.typ`、其它章与其它报告、`original/`；未执行 git 操作。
