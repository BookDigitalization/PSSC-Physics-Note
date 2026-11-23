# Ch.34 插图批次笔记（Quantum Systems and the Structure of Atoms, p.638–662）

## 处理图号与类型（占位 18 → 0）

全部 18 处 `#todofig` 已替换为 `#fig`，图题逐字照录、无自带编号前缀；保留 `// FIG 34-M:` 注释并补 `// 图来源：` 行；章文件顶部已加 `#import "/books/pssc-physics-2e/figures/ch34-figures.typ": *`。

**CeTZ 矢量重绘（8 张）**，均写入 `figures/ch34-figures.typ` 并导出函数 `fig-34-M()`：

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 34-1 | 电子碰撞实验装置线条图 | p.640 |
| 34-2 | 汞/铯能级图 | p.641 |
| 34-3 | 电子碰撞能量变化三幅示意 | p.643 |
| 34-6 | 光子碰撞能量变化四幅示意 | p.647 |
| 34-7a | 氢原子能级图 | p.648 |
| 34-10 | 环形窄水槽水波两幅示意 | p.654 |
| 34-13 | 真空管电路（For Problem 4） | p.657 |
| 34-14 | 四级台阶能级机械模型（For Problem 7） | p.658 |

**灰度位图（10 张）**，均为 `crop-figure.py` 按 200 dpi 真实像素坐标裁剪或合成，逐张 ViewImage 单独确认只剩目标、主体完整、无正文/图号/图题/相邻图混入：

| 图号 | 印刷页 | rect（200 dpi 整页像素坐标 x0,y0,x1,y1） | 输出 |
|---|---|---|---|
| 34-4 | p.644 | 合成：整框 x251,y119,x1580,y1954；保留照片带 y280–370 / 710–800 / 1114–1205 / 1605–1690 / 1695–1810（x40–870）与右侧四个能级图 x870–1320,y275–1800 | fig34-4.png（1329×1835） |
| 34-5 | p.645 | 965,1685,1615,1792 | fig34-5.png（650×107） |
| 34-7b | p.648 | 252,1196,892,1331 | fig34-7b.png（640×135） |
| 34-7c | p.648 | 253,1507,895,1708 | fig34-7c.png（642×201） |
| 34-8 | p.651 | 245,205,1650,1390（四幅驻波照片整体） | fig34-8.png（1405×1185） |
| 34-9a | p.653 | 252,179,889,813（左栏） | fig34-9a.png（637×634） |
| 34-9b | p.653 | 1014,183,1644,814（右栏上） | fig34-9b.png（630×631） |
| 34-9c | p.653 | 1013,1100,1643,1683（右栏下） | fig34-9c.png（630×583） |
| 34-11 | p.655 | 250,1598,895,1785（含波长数字标注） | fig34-11.png（645×187） |
| 34-12 | p.656 | 328,203,830,508（上下两幅） | fig34-12.png（502×305） |

注：34-4 原书为整页栏目框，照片、解释性正文段落与右侧能级图交错排布。解释性 (a)–(d) 段落已在章文件 sidebar 中作为**可检索真文字**录入，故从图中剔除，仅保留四组光谱照片（含 7.0/8.4/8.9/9.9/10.4 ev 能量标签）与右侧四个能级图；能级图内小字（2537A、6.67、4.86、7.8±0.1、8.8 等）属原图固有标注，保留在位图中。该图竖长，章内用 `height: 19cm` 等比缩放，未超页。

## 逐图核对结果

全部 18 图已在高分辨率导出页上 ViewImage 核对：坐标/刻度/曲线走向/箭头方向/字母标注/出界/重叠/打结/空白框/文字粘连。

发现并已修正：图 34-2 两处 `ionization` 标签初始被电离阴影区的圆点遮挡（`content` 默认居中锚点使文字左半落入阴影带），把标签右移后重编译复核，已完整显示。其余图未见出界、打结、X 形椭圆、文字粘连或空白框。

## 存疑处（均为示意简化，非内容错误）

- 34-3 / 34-6：原书为较写实的 "bill-board" 卡通风格（电子/光子带条纹 load、原子画成矩形能级板、stipple 电离区）。CeTZ 重绘保留了 before/after、load、能级板、箭头、关键标注与物理含义；stipple 密度、条纹数、线条细节为近似。
- 34-7a：能级位置按简化示意绘制（原书图题亦声明 "considerably simplified ... scale does not permit drawing the fine structure"），Lyman α/β/γ 与 Balmer Hα…Hδ 起点未严格按 13.6/n² 比例。
- 34-10：环形窄水槽波纹用参数正弦折线近似；(b) 的非整数倍波长用两种周期曲线交叉表示"波峰波谷不重合、趋于抵消"，为示意。
- 34-14：三维台阶为简化透视示意，平台 A/B/C/D 与地面 G 的相对高度、油灰球数量/位置为近似。
- 34-1：真空泵管、绝缘体与测量通道的几何连接为示意，按原书标注（to high speed vacuum pump、gas、electron energy measurement made here、electron after collisions in gas、insulator、conductor、V_A）逐项还原。
- 裁剪照片中若含原书波长刻度小字（34-5、34-11），该小字随位图保留，不在文本层（图中无其它需真文字的标注）。

## 单章编译结果

`typst compile build/agents/fig34self/main.typ build/agents/fig34self/out.pdf --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（stderr/stdout 均为空）。`pdfinfo`：32 页（模板 front matter 4 页 + 正文 28 页，A4）。

## 文本层验证结果

`pdftotext build/agents/fig34self/out.pdf -` 检索：18 个图号 `Fig. 34-1 … Fig. 34-9c` 全部可检索；图中真文字如 `ionization`、`Balmer series`、`Lyman series`、`ground state`、`photon absorbed`、`same as`、`mercury`、`cesium`、`energy levels of atom` 均可搜到。图 34-1 的多行标注在文本层被断行（如 `to high speed` / `vacuum pump`、`electron energy` / `measurement made here`、`electron after` / `collisions in gas`），但文字均可检索。照片类图中文字随位图保留（非文本层），属原图固有部分。

## 边界

仅写：`chapters/ch34.typ`、`figures/ch34-figures.typ`、`figures/fig34-*.png`、本笔记、`build/agents/fig34self/` 下临时文件。未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、别的章文件、`original/`；未执行 git add/commit/push，未写 `build/pssc-physics-2e.pdf`。
