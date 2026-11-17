# ch02 插图批次报告（fig-ch02）

处理范围：`books/pssc-physics-2e/chapters/ch02.typ` 中全部 4 处 `#todofig`。
本批未新增/修改任何位图，未改动 `common/`、其它章文件、`main.typ`，未执行 git 操作。

## 1. 图号与做法清单

| 图号 | 印刷页 | 类型（依 `// FIG` 注释） | 做法 | 章文件调用 |
|---|---|---|---|---|
| 2-7 | p.13 | 线条图（三幅小图：观察者透过频闪盘看唱机转盘箭头） | CeTZ 矢量重绘 `fig-2-7()`，三幅小图分别重绘头部侧面、手持带缝圆盘、透视唱机转盘；第 1、3 幅含虚线视线，第 2 幅无视线；图中无文字标注 | `#fig("2-7", fig-2-7())[...]` |
| 2-8 | p.18 | 线条图（三柱 + 斜线背景的视错觉图） | CeTZ 矢量重绘 `fig-2-8()`，外框、7 条向右收敛的透视斜线、三根圆顶柱（左低右高）与数字 1/2/3（真文字） | `#fig("2-8", fig-2-8())[For Problem 1.]` |
| 2-9 | p.19 | 线条装置图（落球计时装置，多标注） | CeTZ 矢量重绘 `fig-2-9()`，铁架台、试管夹与落球小管、上下 masonite 圆盘（上盘带槽）、中央立柱（顶端虚线切口）、木质底座上的唱机转盘与复写纸/极坐标纸、胶带；8 组英文标注全部为真文字 | `#fig("2-9", fig-2-9())[For Problem 14.]` |
| 2-10 | p.20 | 线条图（光源/狭缝/旋转塑料圆盘/屏） | CeTZ 矢量重绘 `fig-2-10()`，筒状光源、竖直狭缝板、四象限圆盘（左上+右下实心黑、右上+左下浅底斜线）、转动箭头、右侧屏；4 组英文标注全部为真文字 | `#fig("2-10", fig-2-10())[For Problem 18.]` |

新增文件：`books/pssc-physics-2e/figures/ch02-figures.typ`（4 个 `fig-2-N()` 函数）。
章文件在 `#import "/common/series.typ": *` 后新增 `#import "/books/pssc-physics-2e/figures/ch02-figures.typ": *`。
每条 `// FIG` 注释均保留，并在紧邻下方补 `// 图来源：CeTZ 重绘 p.N`；4 处图题逐字保留原 `#todofig` caption（这 4 条 caption 均不以 `2-N ` 开头，无需去前缀）。

## 2. 照片 rect

本批 4 图全部为线条示意图/装置图，按规则一律 CeTZ 重绘，**未裁剪任何照片**。
（Fig. 2-1…2-6 为上一批次已完成的灰度位图照片，本次未改动。）

## 3. 存疑与处理

- **Fig. 2-9 图中标注与章文件 `// FIG` 注释不一致**：章文件原注释写作 “machine discs fastened to two ends of wood block 6 inches between dropping slit”；扫描放大逐字核对后实为 “masonite discs / fastened to two / ends of wood block / 6 inches between / top of discs”。图中真文字按扫描录入；为遵守“保留 `// FIG` 注释”，原注释未改，仅在新增的图来源行注明更正。
- **Fig. 2-7 人头与握盘手部**：原图为较写实的铅笔线条，重绘为简化轮廓的矢量示意；三幅小图的核心差异（视线虚线的有无、狭缝方位、唱片上箭头方位）已逐幅区分。原图无文字标注，不存在读不清的刻度。
- **Fig. 2-10 圆盘扇区**：右上扇区在扫描中另有一小块点状区，重绘统一以浅底+放射斜线示意，四象限（两黑两透明）与顺时针转向与扫描一致。
- **没有看不清的数字/刻度**：4 图中唯一数字为 Fig. 2-8 的 1/2/3 与 Fig. 2-9 的 “6 inches”，均清晰可辨且已作为真文字录入，故未使用黄底 `box` 猜测标注，无 `// TODO`。

## 4. 编译结果

单章 main 沿用既有 `build/agents/fig-ch02/main.typ`：

```
#import "/common/series.typ": *
#show: series
#counter(heading).update(1)
#include "/books/pssc-physics-2e/chapters/ch02.typ"
```

命令（在 `D:/Playground/Physics` 下）：

```
typst compile build/agents/fig-ch02/main.typ build/agents/fig-ch02/out.pdf --root . --font-path fonts --ignore-system-fonts
```

**无错误、无警告**（stdout/stderr 均为空）；输出 24 页。
逐图导出 PNG 核对：`typst compile … "build/agents/fig-ch02/v-{p}.png" --pages 15,20,22,23 --ppi 130`，
分别对应 Fig. 2-7（p.15）、2-8（p.20）、2-9（p.22）、2-10（p.23）。逐图目视确认：
- 2-7 三幅小图齐全，虚线视线仅见于第 1、3 幅，无出框；
- 2-8 外框/收敛斜线/三柱/数字齐全，数字在柱脚左侧；
- 2-9 装置与 8 组标注齐全，微调后 `cut to get disc around post` 不再被引线穿过，`masonite discs…` 与立柱有间隙且未越框；
- 2-10 光源→狭缝→四象限圆盘→屏与 4 组标注齐全，转向箭头可见。
（首轮编译曾报 `range` 的 step 参数错误，已改为 `step:` 命名参数，复编译通过。）

## 5. 文本层可搜性

用 `pdftotext -layout build/agents/fig-ch02/out.pdf -` 验证，图中文字均可检索到：
`tube clamp`、`to drop ball`、`through slot`、`ring stand`、`slot`、`disc of`、`carbon`、`polar`、`coordinate`、`paper`、`masonite discs`、`fastened to two`、`ends of wood block`、`6 inches between`、`top of discs`、`cut to get disc`、`around post`、`tape`、`phonograph`、`turntable`、`light source`、`plastic disc`、`screen` 均命中；
Fig. 2-8 数字 1/2/3 亦为文字（非位图）。
图题亦在文本层，形如 `Fig. 2-7 The principle of the stroboscope. …`。

## 6. 未完成或障碍

无。4 处 todofig 已全部替换为 CeTZ 图，单章编译干净，逐图核对完成。
待主会话统一跑 `just check` / `just todo` 并抽查。
