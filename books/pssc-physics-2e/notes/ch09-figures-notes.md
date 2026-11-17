# ch09 插图批次报告（补写）— The Nature of a Gas，19 张图

> 本报告由主会话复核补写（插图 agent 回报已写但文件未落地），依据 `chapters/ch09.typ` 的 `#fig` 调用、`// FIG` 与 `// 图来源` 注释、`figures/ch09-figures.typ` 与 `figures/fig9-*.png` 产物、`build/agents/fig-ch09/` 产物及 agent 回报，如实标注来源。
>
> 正文侧改动已完整落地（todofig=0、`#fig` 调用 19 处、单章编译 rc=0）。本次补写未改任何 `.typ` 源码，未执行 git add/commit/push；Python 调用一律经 `uv`（本次仅以 `uv run --with pillow` 读取 PNG 元数据）。
>
> **来源补记**：补写中发现 agent 报告实际落在根目录 `notes/ch09-figures-notes.md`（错放目录，故主会话按 `books/pssc-physics-2e/notes/` 验收时未见）。本报告凡标注"agent 报告"的 rect 与文本层结论均引自该文件。

- 章标题：The Nature of a Gas
- 插图规模：19 张 = **CeTZ 矢量重绘 13 张** + **灰度位图裁剪 6 张**
- 扫描页范围：印刷页 p.162–p.177（PDF 184–199）
- CeTZ 导出函数（见 `figures/ch09-figures.typ`）：`fig-9-2/3/4/5/6/7/8/9/10/11/14a/16/17`

## ① 逐图清单（图号 / 类型 / 印刷页 / 内容简述）

内容简述取自 `// FIG N-M:` 注释，印刷页与 PDF 页取自 `// 图来源：` 行。

| 图号 | 类型 | 印刷页(PDF) | 内容简述 |
|---|---|---|---|
| 9-1 | 灰度位图裁剪 | p.162 (184) | 半色调示意图：碘的三种状态（晶体／液体／气体中的球状分子），标注 Crystal / Liquid / Gas；(From Linus Pauling…) |
| 9-2 | CeTZ 重绘 | p.162 (184) | 房间中氧气分子的小立方体示意 + 右侧放大一个分子；棱长 5 × 10⁻⁶ m、分子直径 2.4 × 10⁻¹⁰ m，尺寸数字为真文字 |
| 9-3 | CeTZ 重绘 | p.163 (185) | 方框内气体分子沿虚线路径运动、彼此及与器壁碰撞，示意气体压强来源 |
| 9-4 | CeTZ 重绘 | p.164 (186) | 两个面积不同的活塞：左活塞面积为右的 4 倍、上叠 4 倍书／砝码，单位面积承载质量相同 |
| 9-5 | CeTZ 重绘 | p.164 (186) | U 形水银管 + 右侧球形容器 V₀，阀门开启；标注 V₀ / mercury / valve open |
| 9-6 | CeTZ 重绘 | p.164 (186) | 同装置，阀门关闭、左管水银柱升高；标注 V₀ / mercury / valve shut / extra height |
| 9-7 | CeTZ 重绘 | p.165 (187) | 坐标图：纵轴 Pressure (cm of mercury) 0–80，横轴 Number of molecules per m³ 0–3.0 × 10²⁵，刻度数字为真文字 |
| 9-8 | CeTZ 重绘 | p.166 (188) | 活塞圆筒上叠放书本，筒内空气被压缩；Boyle 定律演示，筒壁刻度数字为真文字 |
| 9-9 | CeTZ 重绘 | p.167 (189) | 方格坐标图：N/V 随压载书本数略升，横轴 Mass pressing down (number of books) 0–5 |
| 9-10 | CeTZ 重绘 | p.168 (190) | 三条并排温标：基本气体温标、开氏温标 0–450 °K、摄氏温标 −273–200 °C，下方 physical scale 与相变点方框（Helium boils、Oxygen melts/boils、Dry Ice vaporizes、Ammonia melts/boils、Ice melts、Potassium melts、Water boils、Lithium melts），刻度与文字为真文字 |
| 9-11 | CeTZ 重绘 | p.170 (192) | 分子速度测量装置：烘箱、三道狭缝、旋转圆筒；标注 oven / 1st slit / 2nd slit / 3rd slit / revolving cylinder；(From O. Oldenberg…) |
| 9-12 | 灰度位图裁剪 | p.171 (193) | 半色调照片：布朗运动径迹（颗粒每 20 秒曝光一次的位置连线） |
| 9-13 | 灰度位图裁剪 | p.172 (194) | 点分布半色调图：Perrin 悬浮颗粒随深度分布，底部密集（`#fig` 用 `width: 38%`） |
| 9-14a | CeTZ 重绘 | p.173 (195) | 三联图 (a) 线条装置图：light source / mirror / camera / to vacuum pump，镜面运动使反射光斑在底片上留下波状径迹 |
| 9-14b | 灰度位图裁剪 | p.173 (195) | 光斑径迹照片：曝光时室内气压等于大气压 |
| 9-14c | 灰度位图裁剪 | p.173 (195) | 光斑径迹照片：气压降至约 1 × 10⁻⁵ 大气压，分子碰撞效应更明显 |
| 9-15 | 灰度位图裁剪 | p.174 (196) | 半色调照片：大麦哲伦云星空，距地球 1.75 × 10⁵ 光年 |
| 9-16 | CeTZ 重绘 | p.176 (198) | 气压计题图：封闭竖管内水银柱、下方皿中水银；标注 empty (no air) / h = ? / mercury；For Problem 14 |
| 9-17 | CeTZ 重绘 | p.177 (199) | 钟形曲线题图：纵轴 Number of trials，横轴 Start 与 Net distance in one direction moved in a given time；For Problem 29 |

核对：`#fig` 调用 19 处（9-1…9-17，含 9-14a/b/c），与批次报数 19 一致；`todofig` 残留 0。位图 6 张（9-1、9-12、9-13、9-14b、9-14c、9-15），与"ch09 6 张位图"的回报数量相符。

## ② 位图 rect 与裁剪坐标

6 张位图均位于 `figures/fig9-*.png`。章源码 `// 图来源：` 行只记录印刷页／PDF 页及"灰度 PNG，未二值化"；**agent 报告（`notes/ch09-figures-notes.md`）明确给出了 6 张的裁剪 rect**（`scripts/crop-figure.py --dpi 200`，未二值化），照录如下：

| 图号 | 印刷页(PDF) | `--rect`（x0,y0,x1,y1 @200dpi） | 输出 | 尺寸 |
|---|---|---|---|---|
| 9-1 碘三态半色调图 | p.162 (184) | `250,800,830,1660` | fig9-1.png | 580×860 |
| 9-12 布朗运动径迹 | p.171 (193) | `935,165,1520,965` | fig9-12.png | 585×800 |
| 9-13 Perrin 颗粒分布 | p.172 (194) | `700,1265,900,2040` | fig9-13.png | 200×775 |
| 9-14b 常压光斑径迹 | p.173 (195) | `845,1375,1700,1600` | fig9-14b.png | 855×225 |
| 9-14c 低压光斑径迹 | p.173 (195) | `845,1825,1700,1950` | fig9-14c.png | 855×125 |
| 9-15 大麦哲伦云 | p.174 (196) | `230,655,1520,1860` | fig9-15.png | 1290×1205 |

- 尺寸列与主会话以 `uv run --with pillow` 读出的 PNG 元数据一致，交叉印证。
- agent 报告记录：9-13 为 200×775 窄长图，章文件用 `width: 38%` 防溢出；9-14b/9-14c 为同排两条并列径迹，分别裁成两张。
- agent 报告记录坐标校准流程：先 `render-pages.py --dpi 200 --grid 100` 叠网格，再用 PyMuPDF 文字块定位图题 y 边界，局部放大确认左右边界，裁后逐张 ViewImage 复核。9-2 与 9-14a 曾试裁位图，后按"线条／示意图必须 CeTZ 且数字为真文字"的底线改回 CeTZ 并删除误裁 PNG。

## ③ 存疑 / TODO

`grep -n -E '#unclear|TODO' books/pssc-physics-2e/chapters/ch09.typ` 结果照录：

```
(none)
```

即章文件内无 `#unclear`、无 TODO 标记。agent 报告（`notes/ch09-figures-notes.md`）另记下列呈现层处理，非内容改动，如实照录：

1. 9-4 原图为带排线阴影的写实装置画，重绘保留"大／小活塞＋书堆＋气体区"拓扑，属简化示意（未逐笔描摹排线）；书脊数字 1–4/1 照录为真文字。
2. 9-10 相变点方框很小，用 5pt 字号排两／三行容纳全部文字，未删节条目、未添加原书没有的标注。
3. 9-14a 的光源／相机／真空泵画成简化方块示意，光路方向按原图（光源→镜→相机）保留。
4. 13 张 CeTZ 图的刻度（0–80、0–3.0×10²⁵、0–100、0–5、0–450 °K、−273–200 °C、0–5.00×10⁻²⁴）均可在 200 dpi 网格图上辨认、逐字照录，未凭正文或常识补数；照片内既有文字随灰度位图原样保留，未二次描字或补画。

首轮导出发现 Fig. 9-17 的 `Start` 与横轴标题重叠，已重排坐标（加高画布、错层）并重新编译复核，现两者清晰分离。

## ④ 编译复核（主会话亲自跑）

- 入口：`build/agents/fig-ch09/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(8)`、`#include "/books/pssc-physics-2e/chapters/ch09.typ"`）。
- 命令：`typst compile build/agents/fig-ch09/main.typ build/agents/fig-ch09/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**rc=0，stdout/stderr 全空——无错误、无警告**。产物 `verify.pdf` 共 **28 页**。
- 同目录另有 agent 留下的 `out.pdf`、`recheck.pdf`、`check/pg-*.png` 等产物，可交叉印证。

## ⑤ 文本层验证

**来源：agent 报告 `notes/ch09-figures-notes.md` 第三节**（主会话按要求未重跑 `pdftotext`）。agent 用 PyMuPDF（`build/agents/fig-ch09/textcheck.py`）在 `out.pdf` 文本层逐词检查，报告下列词全部命中，证明 CeTZ 图中文字非位图：`valve open`、`valve shut`、`extra height`、`Pressure (cm of mercury)`、`Number of molecules per m`、`Mass pressing down`、`(number of books)`、`Dry Ice`、`Helium`、`Lithium`、`physical`、`1st slit`/`2nd slit`/`3rd slit`、`revolving cylinder`、`light source`、`to vacuum pump`、`camera`、`no air`、`Number of trials`、`Net distance in one direction`、`Start`。19 张图题均为 `Fig. 9-N …`，无自带编号前缀、无占位框、无溢出裁切。agent 报告未逐条给出命中行号，故此处不虚构行号。

## ⑥ 未完成事项

**无**。19 张图全部落地，todofig=0，编译 rc=0 无警告。
