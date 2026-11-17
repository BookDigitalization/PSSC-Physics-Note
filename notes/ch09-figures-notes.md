# ch09 插图批次报告（fig-ch09）

处理范围：`books/pssc-physics-2e/chapters/ch09.typ` 全部 **19 处 `#todofig`**（图 9-1、9-2、9-3、9-4、9-5、9-6、9-7、9-8、9-9、9-10、9-11、9-12、9-13、9-14a、9-14b、9-14c、9-15、9-16、9-17）。

章文件顶部原无 figures import，已在 `#import "/common/series.typ": *` 之后新增
`#import "/books/pssc-physics-2e/figures/ch09-figures.typ": *`。
新建 `figures/ch09-figures.typ` 存 13 个 CeTZ 函数 `fig-9-N()`；照片另存 6 张 `figures/fig9-*.png`。
所有 `// FIG` 注释保留，每条 fig 调用上方补一行 `// 图来源：…`；经脚本逐条比对，19 处图题逐字保留（含出处致谢与公式）。

## 一、逐图处理清单

### CeTZ 矢量重绘（13 张，图中文字/数字/字母均为真文字）

| 图号 | 印刷页 (PDF) | 类型与做法 | 函数 |
|---|---|---|---|
| 9-2 | p.162 (184) | 线条＋半色调分子混合图：立方体（内 3 对氧分子）、右侧放大分子，尺寸 `5 × 10⁻⁶ m` / `2.4 × 10⁻¹⁰ m` 为真文字；因尺寸数字须为真文字，判为 CeTZ 而非位图 | `fig-9-2()` |
| 9-3 | p.163 (185) | 容器内黑点分子沿虚线折线路径运动、器壁反弹，箭头示方向；原图无文字 | `fig-9-3()` |
| 9-4 | p.164 (186) | 共用底座上两大四小活塞：左承载 4 本（书脊 1–4）、右 1 本；气体区浅灰阴影 | `fig-9-4()` |
| 9-5 | p.164 (186) | U 形水银管＋右球形容积 V₀，阀门开启、两侧液面等高；标注 V₀、mercury、valve open | `fig-9-5()` |
| 9-6 | p.164 (186) | 同装置阀门关闭、左管液面升高；标注 V₀、mercury、valve shut、extra height | `fig-9-6()` |
| 9-7 | p.165 (187) | 附加压强 vs 单位体积分子数直线图：纵轴 0/20/40/60/80，横轴 0–3.0 ×10²⁵，5 个空心数据点 | `fig-9-7()` |
| 9-8 | p.166 (188) | 活塞圆筒叠书：筒壁刻度 0–100（每 20 标数字）、气体柱浅灰、载物台与 5 册书 | `fig-9-8()` |
| 9-9 | p.167 (189) | 方格坐标图：纵轴 N/V（无刻度数字）、横轴 Mass pressing down (number of books) 0–5，自左下向右上的直线（零载荷时 N/V≠0） | `fig-9-9()` |
| 9-10 | p.168 (190) | 顶部通栏三条温标：基本气体温标 0–5.00 ×10⁻²⁴、开氏 0–450 °K、摄氏 −273–200 °C；下方 9 个相变点方框（Helium boils … Lithium melts）与 physical scale 标注 | `fig-9-10()` |
| 9-11 | p.170 (192) | 分子速度测量装置：oven、三道狭缝（1st/2nd/3rd slit）、虚线分子束、revolving cylinder 与落点 | `fig-9-11()` |
| 9-14a | p.173 (195) | 三联图中 (a) 线条装置图：钟罩、悬镜、光源、相机、真空泵与反射光路；标注 light source、mirror、camera、to vacuum pump | `fig-9-14a()` |
| 9-16 | p.176 (198) | 水银气压计：封闭竖管、水银柱、水银皿；标注 empty (no air)、h = ?、mercury，保留原图外框 | `fig-9-16()` |
| 9-17 | p.177 (199) | 钟形曲线：纵轴 Number of trials、横轴 Start 与 Net distance in one direction moved in a given time，原点 0 | `fig-9-17()` |

### 灰度位图裁剪（6 张，`scripts/crop-figure.py`，`--dpi 200`，未二值化）

| 图号 | 印刷页 (PDF) | `--rect` (x0,y0,x1,y1 @200dpi) | 输出 PNG | 尺寸 | 核对 |
|---|---|---|---|---|---|
| 9-1 碘三态半色调图 | p.162 (184) | `250,800,830,1660` | `figures/fig9-1.png` | 580×860 | Crystal/Liquid/Gas 三组分子及标签完整；无正文/图题 |
| 9-12 布朗运动径迹照片 | p.171 (193) | `935,165,1520,965` | `figures/fig9-12.png` | 585×800 | 灰色方形照片与白色折线完整；无正文/图题 |
| 9-13 Perrin 颗粒分布 | p.172 (194) | `700,1265,900,2040` | `figures/fig9-13.png` | 200×775 | 窄长点状条上下完整（底部最密处未切）；左侧正文未混入 |
| 9-14b 常压光斑径迹 | p.173 (195) | `845,1375,1700,1600` | `figures/fig9-14b.png` | 855×225 | 平缓波浪径迹完整；无图注混入 |
| 9-14c 低压光斑径迹 | p.173 (195) | `845,1825,1700,1950` | `figures/fig9-14c.png` | 855×125 | 剧烈波浪径迹完整；无图注混入 |
| 9-15 大麦哲伦云 | p.174 (196) | `230,655,1520,1860` | `figures/fig9-15.png` | 1290×1205 | 星云主体完整；四边无正文/图题 |

- 9-13 为 200×775 的窄长图，章文件中用 `width: 38%` 防止过高溢出；其余位图用 `width: 100%`。
- 坐标校准：先 `render-pages.py --dpi 200 --grid 100` 叠网格，再用 PyMuPDF 文字块（`build/agents/fig-ch09/blocks.py`）定位图题 y 边界，局部放大预览确认 9-13/9-14 的左右边界；裁后逐张 ViewImage 复核。
- 9-2 与 9-14a 曾试裁位图，后按「线条/示意图必须 CeTZ 且数字为真文字」的底线改回 CeTZ，并删除了误裁的 PNG。

## 二、存疑与底线检查

- **未新增 `#unclear` / `// TODO`**：13 张 CeTZ 图中的刻度值（0–80、0–3.0×10²⁵、0–100、0–5、0–450 °K、−273–200 °C、0–5.00×10⁻²⁴）均可在 200 dpi 网格图上辨认，逐字照录；未凭正文或常识补数。
- 9-4 原图是带排线阴影的写实装置画，重绘保留「大/小活塞＋书堆＋气体区」拓扑，属简化示意（未逐笔描摹排线）；书本上的 1–4/1 为原图书脊数字，照录为真文字。
- 9-10 相变点方框尺寸很小，用 5pt 字号排两/三行以容纳全部文字，未删节原图条目；未给方框添加原书没有的标注。
- 9-14a 的光源/相机/真空泵画成简化方块示意，光路方向按原图（光源→镜→相机）保留。
- 9-12/9-13/9-14b/9-14c/9-15/9-1 的照片内既有文字随灰度位图原样保留，未二次描字或补画。
- 位图均保留灰度层次，未做二值化；线条图无一位图顶替。

## 三、编译与逐图核对

- 单章构建文件：`build/agents/fig-ch09/main.typ`（`#counter(heading).update(8)`）。
- 命令：`typst compile build/agents/fig-ch09/main.typ build/agents/fig-ch09/out.pdf --root . --font-path fonts --ignore-system-fonts`
  → **退出码 0，无错误、无警告**（stdout/stderr 均为空）。
- 导出第 6–28 页 PNG（`--ppi 110`）逐图核对：19 张图全部出现，无占位框、无溢出裁切、无空白图位；图题均为 `Fig. 9-N …`，未自带编号前缀。
- 首轮导出发现 Fig. 9-17 的 `Start` 与横轴标题重叠，已重排该图坐标（加高画布、错层）并重新编译、复核，现两者清晰分离。
- 文本层验证（PyMuPDF，`build/agents/fig-ch09/textcheck.py`）：`valve open`、`valve shut`、`extra height`、`Pressure (cm of mercury)`、`Number of molecules per m`、`Mass pressing down`、`(number of books)`、`Dry Ice`、`Helium`、`Lithium`、`physical`、`1st slit`/`2nd slit`/`3rd slit`、`revolving cylinder`、`light source`、`to vacuum pump`、`camera`、`no air`、`Number of trials`、`Net distance in one direction`、`Start` 均可在输出 PDF 文本层搜到，证明 CeTZ 图中文字非位图。
- 版式观察（非插图错误）：9-12/9-13 因图较高被排到下一页，前页下半留白；图本身完整、无裁切，未为此改动 `common/series.typ` 或章文件版式。

## 四、环境与约束

- 所有 Python 调用经 `uv run`；Git Bash 跑 `uv run python` 时遇 `add_item` 崩溃，按 `pitfalls.md` 改用 PowerShell 执行同一命令，文件未受影响。
- 仅写：`ch09.typ`、`figures/ch09-figures.typ`（新建）、`figures/fig9-*.png`（6 张）、`build/agents/fig-ch09/`、`notes/ch09-figures-notes.md`（本文件）。未改其它文件，未执行 git 操作。
