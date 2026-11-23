# Ch.32 Exploring the Atom 插图批次笔记

## 处理范围

章文件 `chapters/ch32.typ` 原有 20 处 `#todofig`，全部替换为 `#fig`，处理后 `#todofig` 残留数 = 0。

### CeTZ 矢量重绘（13 张）

写入 `figures/ch32-figures.typ`，每个函数 `fig-32-M()`，图中文字均为真文字。

| 图号 | 印刷页 | 内容 |
|---|---|---|
| 32-1 | p.595 | 干草捆剖面与子弹束路径（含反弹径迹） |
| 32-4 | p.598 | 卢瑟福氢原子模型（椭圆轨道 + electron + 核内 + 号） |
| 32-6 | p.599 | 势能山机械模型立体线描（等高椭圆、放射线、h=k/r 剖面） |
| 32-8 | p.600 | 瞄准误差 b 与散射角 θ |
| 32-9 | p.600 | 圆锥曲线：三个双锥与截平面（ellipse / parabola / hyperbola） |
| 32-11 | p.601 | b 对 θ 关系曲线（0°–180°） |
| 32-12 | p.602 | 瞄准误差减小 → 散射角增大的多条径迹 |
| 32-13 | p.602 | 球面散射帽（145° / 75° / 5°） |
| 32-14 | p.603 | α 粒子均匀喷洒靶区（四原子与半径 b 圆） |
| 32-15 | p.603 | N_θ 对 θ 曲线 + Geiger-Marsden 方块数据点 + 小角度插图 |
| 32-16 | p.604 | 骤然上升短程力实线 vs 实验虚线（120° 对齐） |
| 32-19 | p.609 | Problem 13：圆孔与中央圆锥 |
| 32-20 | p.609 | Problem 14：截顶圆锥与圆孔 |

### 灰度位图（7 张）

均由 `scripts/crop-figure.py` 从扫描 PDF 按 200 dpi 真实像素坐标裁剪，输出 `figures/fig32-M.png`，逐张 ViewImage 确认主体完整、无正文/图题/相邻图混入。

| 图号 | 印刷页 | rect (x0,y0,x1,y1)，200 dpi 真实像素 | 尺寸 |
|---|---|---|---|
| 32-2 | p.596 | 250,1495,1640,1972 | 1390×477 |
| 32-3 | p.597 | 978,188,1604,1116 | 626×928 |
| 32-5 | p.598 | 253,678,887,1157 | 634×479 |
| 32-7 | p.599 | 256,1130,1644,1880 | 1388×750 |
| 32-10 | p.601 | 263,1153,1652,1944 | 1389×791 |
| 32-17 | p.605 | 265,190,898,798 | 633×608 |
| 32-18 | p.605 | 1021,1461,1652,1938 | 631×477 |

定位方法：先用 `--grid 100` 网格图读近似范围；32-2/5/7/10/17 用灰底像素占比（205–250）逐列/逐行 iter 求最长连续段收敛到矩形边界；32-3/18 为暗底亮线半色调，灰度检测失效，改用块均值 + 暗区检测确定边界。所有 rect 均以 ViewImage 复核。

## 存疑处

1. **p.611 五幅科学家肖像**（Arthur H. Compton、Max Planck、Albert Einstein、Louis de Broglie、Niels Bohr）是未编号的 `#plainfig` 占位块，仍显示 "portrait photograph — illustration pending redraw"。它们不属于本次指定的 20 处 `#todofig`，故未处理。若要求全书无占位框，需另行裁剪这五幅肖像。
2. **Fig. 32-6** 为写实立体线描的近似重绘：透视底面 + 等高椭圆 + 放射经线 + 阴影剖面三角形；与原书曲面的细节有简化，语义与 `h = k/r` 标注均保留。
3. **Fig. 32-9** 截平面用平行四边形近似（椭圆/抛物线/双曲线三种倾角），下方侧视小示意简化为三角 + 箭头。
4. **Fig. 32-13** 球帽用灰色填充圆弓形表示，未逐点描摹原书点画纹理。
5. **Fig. 32-14** 靶区散点为确定性伪随机分布（`calc.rem` 生成），保持"均匀喷洒"语义，非原图像素级对应。
6. Fig. 32-5、32-18 原图为暗底亮线半色调，裁剪后亮线略淡，但仍可辨识全部轨迹与标注。

## 编译与核对结果

- 单章编译：`typst compile build/agents/fig32self/main.typ build/agents/fig32self/out.pdf --root . --font-path fonts --ignore-system-fonts` —— **无错误、无警告**，输出 26 页（front matter 4 页）。
- 逐图核对：`pdftoppm -r 130` 导出全部 26 页 PNG，对含图页（5, 7–19, 21, 23, 24）逐张 ViewImage 核对坐标、刻度、曲线走向、箭头、字母、出界、重叠、打结、空白框、文字粘连。
- 发现并修复：
  - Fig. 32-8 中局部变量 `theta` 遮蔽了数学符号 `$theta$`，导致点数组被当作内容转储到画布（14 行红色浮点数组）。已把变量改名为 `tharc`，重编译后数组消失，θ 弧与标签正常。
  - Fig. 32-15 小角度插图横轴刻度由 `$...\;...$` 改为纯文本空格分隔，避免分号式连写。
- 文本层验证：`pdftotext build/agents/fig32self/out.pdf -` 中 20 个图号全部命中；图中真文字 `electron`、`nucleus`、`aiming error`、`ellipse`、`parabola`、`hyperbola`、`145`、`75`、`5`、`0° 15° 30° 45° 60°`、`charge`、`ℎ = 𝑘/𝑟`、`180` 均可检索。

## 边界声明

只写了：`chapters/ch32.typ`、`figures/ch32-figures.typ`、`figures/fig32-*.png`（7 张）、本笔记、`build/agents/fig32self/` 下临时文件。未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、别的章文件、`original/`；未执行 git add/commit/push；未写 `build/pssc-physics-2e.pdf`。

## 补记：p.611 五幅无编号肖像（主会话处理，2026-11-23）

子 agent 报告 p.611 五幅科学家肖像（Arthur H. Compton、Max Planck、Albert Einstein、Louis de Broglie、Niels Bohr）因原书无图号，仍以 `#plainfig` + "illustration pending redraw" 提示框占位。为彻底清除全书插图占位，主会话补处理：

- 渲染印刷页 611（PDF 635）200 dpi 网格图，按真实像素坐标裁剪五张灰度位图（页面 1831×2309）：
  - `fig32-portrait-compton.png` rect 278,118,765,632
  - `fig32-portrait-planck.png` rect 923,159,1450,720
  - `fig32-portrait-einstein.png` rect 980,952,1620,1272
  - `fig32-portrait-debroglie.png` rect 284,1528,800,1905
  - `fig32-portrait-bohr.png` rect 923,1495,1560,1905
- 首轮探查发现 Einstein 顶部混入 "Max Planck" 题注、de Broglie 顶部混入正文末行，收紧上边界后重裁；五张逐张 ViewImage 确认只剩肖像、主体完整、无题注/正文混入。
- 章文件保留无编号 `#plainfig` 结构与人名题注，提示框替换为 `image(..., width: 100%)`；底部照片致谢行原正文已照录，未重复添加。
- 单章编译无错误无警告，PDF 第 26 页渲染确认五幅照片完整、题注与致谢行可读、提示框清除、无重叠出界。
