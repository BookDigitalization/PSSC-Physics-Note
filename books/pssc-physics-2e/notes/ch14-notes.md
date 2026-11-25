# ch14 录入报告（第 14 章 The Particle Model of Light，全章 p.241–253）

> **来源标注**：本笔记由主会话复核补写（第五批录入 agent `new-ch14` 未产出笔记），依据 `books/pssc-physics-2e/chapters/ch14.typ`、扫描页与该 agent 的 build 产物（`build/agents/new-ch14/`，含页面 PNG、`clip/` 裁剪图、`main.typ`、`out.pdf`）。逐页清单依据 `pages/` 下 PNG 文件名如实列出，并由本补写员用 ViewImage 抽查 p.241、p.253 确认；不代该 agent 断言「逐页看图」等无法证实的过程细节。

日期：2026-11-13

## 1. 章号、印刷页范围、章名与派工范围

- 章号：**第 14 章**；单章编译文件 `build/agents/new-ch14/main.typ` 用 `#counter(heading).update(13)` + `#include ch14.typ`。
- 印刷页范围：**p.241–253（13 个印刷页，全章）**；源码页界标记 `// p.241`…`// p.253` 齐全（含行内 `/* p.243 */`、`/* p.244 */`、`/* p.245 */`、`/* p.246 */`、`/* p.248 */`、`/* p.249 */`、`/* p.250 */`）。
- 章名：**`= The Particle Model of Light`**（以 `ch14.typ:1` 第一行为准）。章首页右半艺术字作 "chapter 14 / The particle model of light"（小写），按 TERMINOLOGY 口径不作大小写依据。
- 派工范围：第五批 `new-ch14`，全章 p.241–253 一次录完，无续录批次、无遗留正文。
- 章内结构：§14-1…§14-8（8 个 `==` 节标题，编号由 `series.typ` 自动生成）、Table 1（p.246 反平方实验数据，11 行）、FOR HOME, DESK, AND LAB（第 1–29 题，含带 `*` 的 short problems）、FURTHER READING（4 条书目：HOLTON & ROLLER、JAFFE、JENKINS & WHITE、MAGIE）。
- 改动文件：新建 `chapters/ch14.typ`；本笔记（补写）。临时文件在 `build/agents/new-ch14/`。未改其它文件，未 git 提交。

## 2. 逐页看图清单（p.241…p.253）

依据 `build/agents/new-ch14/pages/` 下页面 PNG 文件名列出（13 张整页渲染图）：

| 印刷页 | 页面 PNG | 主要内容 |
|---|---|---|
| p.241 | `p0241.png` | 章首页（右半大字章号／章名）、章引言：粒子模型、$3 times 10^8$ m/sec |
| p.242 | `p0242.png` | §14-1 Reflection、§14-2 Refraction 起、Fig. 14-1/14-2 |
| p.243 | `p0243.png` | 滚球模型、Fig. 14-3、Snell 定律 $sin theta_u / sin theta_l$ |
| p.244 | `p0244.png` | Fig. 14-4 频闪照片、$v_u sin theta_u = v_l sin theta_l$ |
| p.245 | `p0245.png` | Fig. 14-5 矢量图、§14-3 Source Strength and Intensity of Illumination 起 |
| p.246 | `p0246.png` | Table 1（反平方实验数据）、Fig. 14-6 双坐标图 |
| p.247 | `p0247.png` | Fig. 14-7、标准烛光／foot-candle 脚注、§14-4 Light Pressure、§14-5 Absorption and Heating |
| p.248 | `p0248.png` | §14-5 续、§14-6 Some Difficulties with the Particle Theory |
| p.249 | `p0249.png` | §14-7 The Speed of Light and the Theory of Refraction 起（Fizeau／Cornu） |
| p.250 | `p0250.png` | Fig. 14-8（Fizeau 频闪盘）、Fig. 14-9（Michelson 八面转镜，标 22 miles） |
| p.251 | `p0251.png` | 水中／二硫化碳光速实验、§14-8 The Status of the Particle Model、FOR HOME, DESK, AND LAB 起、Fig. 14-10 |
| p.252 | `p0252.png` | 第 6–14 题、Fig. 14-11 |
| p.253 | `p0253.png` | 全章末页：第 19(b)(c)–29 题、FURTHER READING 4 条书目 |

- 同目录另有 `clip/` 下 30 余张局部放大裁剪图（如 `p241a/b/first.png`、`p243eq*.png`、`p247fn/frac.png`、`table1.png`、`fig146.png`、`p250miles*.png`、`p253l1/l2.png` 等）、`c-1.png…c-15.png` 单章编译导出核对图、`main.typ`、`out.pdf`／`recheck.pdf`。
- 本补写员用 ViewImage 抽查确认 **p.241**（章首页 "chapter 14 / The particle model of light"，正文 "In Chapter 9 we built a molecular model of a gas…"）与 **p.253**（末页第 19(b)–29 题、FURTHER READING 四条书目），与 `ch14.typ` 一致；其余页以 build 产物文件名为据列出，未逐页重看。

## 3. #todofig 清单（11 处）与 #unclear 统计

Grep `ch14.typ` 的 `#todofig\(`，共 **11 处**（`14-1`…`14-11`），均带 `// FIG` 注释（类型／印刷页／图题全文／图中标注）：

| 图号 | 类型 | 印刷页 | 图题要点 |
|---|---|---|---|
| 14-1 | 照片（长时间曝光） | p.242 左栏下 | A time exposure of a ball being reflected from a steel plate. |
| 14-2 | 线条图 | p.242 右栏上 | The diffuse reflection of particles. |
| 14-3 | 照片（长时间曝光） | p.243 右栏中 | A time exposure of a ball bearing rolling from a higher to a lower surface. |
| 14-4 | 照片（频闪×2） | p.244 右栏 | Two stroboscopic pictures of the ball bearing shown in Fig. 14-3. |
| 14-5 | 线条图（矢量图） | p.245 左上 | A vector diagram illustrating what happens in Fig. 14-3 and 14-4. |
| 14-6 | 坐标图（两幅并排） | p.246 下方通栏 | 左：I 随 r 的反平方曲线；右：I 随 $1/r^2$ 的直线 |
| 14-7 | 线条图 | p.247 左上 | 点光源辐射、$4 pi r^2$ 与 $16 pi r^2$ |
| 14-8 | 线条图 | p.250 上部通栏 | Timing a light pulse with a stroboscope（Fizeau 装置） |
| 14-9 | 线条图 | p.250 中部通栏 | Michelson 八面转镜（标 22 miles） |
| 14-10 | 线条图 | p.251 下方通栏 | For Problem 2. |
| 14-11 | 线条图 | p.252 右栏 | For Problem 14. |

- 插图批次注意：14-1、14-3、14-4 为照片（宜 `crop-figure.py` 灰度裁剪）；14-2、14-5、14-6、14-7、14-8、14-9、14-10、14-11 为线条／坐标图（宜 CeTZ 重绘）。图中标注（$v_u$、$theta_u$、Intensity I、$1/r^2$、22 miles、light source、A/B/6m 等）已记在 `// FIG` 注释里。14-10、14-11 内嵌于 `#sidebar` 有序列表项中。
- **`#unclear`：0 处**（Grep `#unclear|#dnote` 全章无匹配）；**数字版注 `#dnote`：0 处**。
- 原书脚注 1 处（p.247 foot-candle 括注），用 `#set footnote(numbering: "*")` + `#footnote[…]`（`ch14.typ:131`、`:133`），属原书内容照录，非数字版注。

## 4. 疑似原书错误／存疑照录

- Grep 源码注释（`// FIG`、`#unclear`、数字版注 `#dnote`，以及「疑似／存疑／印作／照录／漏印」等词）：`// FIG` 均为常规图题登记，无 `#unclear`、无 `#dnote`、无疑似原书错误／存疑登记 → **无**。
- 说明：以上结论仅依据源码注释检索与抽查页核对，本补写员未对全章逐字重核；若需逐字核对，应另安排核对批次。

## 5. 单章编译结果

- 命令（本补写员亲自跑一次）：
  `typst compile build/agents/new-ch14/main.typ build/agents/new-ch14/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- `build/agents/new-ch14/main.typ`：`#import "/common/series.typ": *` + `#show: series` + `#counter(heading).update(13)` + `#include ch14.typ`。
- 结果：**EXIT=0，stderr 为空 —— 无错误、无警告**；输出 `verify.pdf` 共 **15 页**（模板 front matter 4 页 + 正文 11 页；页数经 `uv run python` + PyMuPDF 统计）。
- 产物写入 `build/agents/new-ch14/verify.pdf`；目录内原有 `out.pdf`、`recheck.pdf` 为前次编译产物，未改动。

## 6. 停点／剩余工作

- **p.241–253 全章录完**，含章末 FOR HOME, DESK, AND LAB（第 1–29 题）与 FURTHER READING，章内无遗留正文、无续录批次。
- 剩余工作仅为**插图批次**替换 11 处 `#todofig`（章 14 目前无 `figures/ch14-figures.typ`）。

---

## 2026-11-24 Part II 内容终校（只核，未修复）

核对员：ProofCh13Ch14。**本节是独立内容核对记录，不代表任何源码或图片已经修复。** 本轮仅追加本 notes；不改 `.typ`、位图、公共登记表；没有编译／测试／格式化。不能沿用上文插图批次的“核对通过”作为内容正确结论。

### 实际范围与证据

- **p.241–253 共 13 页全部逐页实际看图**；另实际看 p.681 的 Chapter 14 Answers。200 dpi 整页证据为 `build/agents/ProofCh13Ch14/scans/p0241.png` … `p0253.png`、`p0681.png`。
- 对照完整 `chapters/ch14.typ`、全部 8 幅 CeTZ 实现及 3 幅现有 PNG（实际看图见 `build/agents/ProofCh13Ch14/bitmaps-2.png`、`bitmaps-3.png`），并用既有 `build/pssc-physics-2e.pdf` 渲染图页 `pdf-353.png`、`pdf-357.png`、`pdf-359.png`、`pdf-362.png` … `pdf-365.png`。这些数字是**成书 PDF 页序**，不是原书页码。没有构建新 PDF。
- 覆盖正文、公式、数值、Table 1 十行数据、强调、图注／引用、FOR HOME 1–29 题、FURTHER READING 与星号题答案。**没有未看的指定扫描页**；本轮不进行版式验收，不预先替修复后产物背书。

### 正文、页界与原书如此

- 正文／公式／数值／题目／图题未发现本轮可确定的新增录入差异。Table 1 数据逐格与扫描一致（注意旧 notes 称“11 行”是把表头也计入；实际数据是 10 行），包括 `.70 / 3.2 / 1.6`、`.20 / 33.3 / 1.3`，不能因理论计算而擅改。
- **页界标记误置**：`ch14.typ:43` 的 `/* p.244 */` 当前放在 `materials of different indices` 中的 `different` 前；这些文字全在 p.243，p.244 实际从下一段 `surrounded by the same material on all sides.` 开始，应移到 `:45` 的 `a light particle is` 与 `surrounded` 之间。证据 `scans/p0243.png`、`p0244.png`。
- `ch14.typ:83` 的 `/* p.246 */` 当前放在 `standard` 和 `distance` 间；原书页界在 `dis- / tance` 中，应按断词拼接将页界标在 `dis/* p.246 */tance`，不把整词挪为 p.246 来源。证据 `scans/p0245.png`、`p0246.png`。
- 原书如此、保持照录：p.251 题 4 `experiment of particle model refraction` 语法别扭；p.252 题 7 `super nova` 分开两词；p.252 题 14 图中 `6m` 而题文用 foot-candles（混用单位原书已有）；p.253 JAFFE 书目 `1960:` 冒号；p.250 二硫化碳测得速度印为 `1.71 × 10⁸ m/sec`（与后文约 `3/5` 不完全吻合，也不是可自行改成 1.8 的录入错误）。p.247 标准蜡烛直径放大确认是 **7/8 in.**，当前 `$7/8$` 正确，见 `clip-247.png`。
- p.245 图号、p.251 Fig. 14-10 的扫描首位章号缺笔／裁切，不据此把数字版改成 4-5／4-10；维持既有按章序生成的图号。

### 确定图形内容差异（当前 → 原书）

下列行号均为 `figures/ch14-figures.typ`，原书证据为 scans 下对应印刷页；当前证据为同一工作目录的 `pdf-N.png`。这些涉及方向、通路、量的关系，不是布局美化。

1. **Fig. 14-2，p.242，`:54–67`**：当前只有三条入射，却在每个碰撞点各分出两条反射线（3 入→6 出），还新增 `incident particles` / `reflected particles` 两条原图没有的英文标注。原图是多颗粒子各自**一入一出**，反射方向随局部表面改变；应恢复碰撞对应、一粒子一条反射路径及相应粒子小圆点，去掉新增图中文字，不得用一个碰撞点的两束分裂代替漫反射。（`pdf-353.png`）
2. **Fig. 14-5，p.245，`:83–108`**：
   - 当前 v_u 从界面指向右上，原图应从右上**指向界面**；上面的水平分量也应向左指向交点，当前指右。
   - 当前 v_u 与 v_l 等长、倾角相同（28×28 的两个等大三角形），原书 v_l **更长且更靠近法线**，对应下平面速度增加／折射角减小；不能只保留两个同名标签。
   - 原图下方的水平分量在下三角形**底部**，由竖直法线向左指向 v_l 端点；当前画在界面上、标签却放底部，构成关系不成立。原书上下两根竖直分量箭头也有方向，当前漏箭头。
   - 原图上三角形还标第二个 θ_u（在右上顶角），当前漏；已有 θ_u、θ_l 的弧线在成书中跑到界面两侧而没有围住夹角。
   - 应整体按扫描恢复两速度三角形、分量方向与长度关系，保持两水平分量等长。（`pdf-357.png`）
3. **Fig. 14-6，p.246，`:135–185`**：当前计算圆点多加 r=.35 的位置、用稀疏折线联接，而原书是平滑反平方曲线及其原有圆点；右侧拟合线硬设 `I=1.4(1/r²)`，原图直线在 `(20,30)` 附近、到约 `(25,37.5)`，当前明显更低，改变实验点偏离拟合线的方向／程度。应按原图恢复平滑曲线、计算点位置与直线，不拿 Table 1 的近似 Ir²重新发明一条拟合线。左右图轴名称与主要刻度、实验方块数据没有确定漏项。（`pdf-359.png`）
4. **Fig. 14-7，p.247，`:199–213`**：原图两圆半径为 r、2r，当前半径 21 与 37（非二倍）；原图粒子末端散布在不同距离，连线从点源发出，当前 22 个粒子被统一放在半径 40 的圆上、每条线从半径 9 才开始且多了箭头，变成同一时刻同半径的整齐射线阵列。应恢复二倍半径以及原图不同半径的粒子分布／从源点到粒子的直线，而不新增方向箭头。（`pdf-359.png`）
5. **Fig. 14-8，p.250，`:236–251`**：当前盘上仅中央小圆（轴），原图光线穿过的**偏心小孔**遗漏；当前光路穿盘上缘但没有与之对应的孔。出／回程两端箭头现在分别指向盘前与远镜，不能清楚表达沿同一光路往返；玻璃片后的透射返回线也与远镜—玻璃片一段不共线。应恢复偏心透光孔及其与光路的交会、返回光从远镜经同一孔／玻璃片直达眼睛的连续线、两支相反中段箭头。当前旋转弧错误绕到盘外左侧，原图为盘下方箭头。（`pdf-362.png`）
6. **Fig. 14-9，p.250，`:264–290`**：当前八边形像扁平轮盘而非**侧面反光的八面柱镜**；去程从光源结束于一个点，而远程线起于另一未连接的点；到远镜和返回被合成一条线，**远镜→八面镜另一镜面的返回光路遗漏**；观察者线从底端孤立伸出，没有接上返回路径，转轴旋转箭头也缺失。应恢复光源→第一镜面→远镜→另一镜面→观察者的四段连续路径、往返不同落点／面及旋转示意，`22 miles` 数字本身不改。（`pdf-363.png`）
7. **Fig. 14-10，p.251，`:306–338`**：原图粗糙反射内壁包住四边，在右侧焦点留一个小入口；当前右侧用直线**完全封死**，光线却穿过实壁，会聚点在箱内而非入口。原图左壁也粗糙，当前直线；还额外添加原书未画出的两条箱内二次反射光线（预先提示题 2 要学生作出的预测）。透镜现在是两根折裂曲线而非闭合双凸透镜。应恢复四侧粗糙内壁、右侧小孔、在孔处会聚后照向内壁的两条入射边界光线、完整双凸形；删新增二次反射。（`pdf-364.png`）
8. **Fig. 14-11，p.252，`:349–361`**：原图光源底座位于 A/B 所在同一直线上，未知距离起点就在该光源点；当前灯泡浮在测距线之上，基线无源点，未知距只在灯下空处起算。应将源点与测距起点明确对应，保留 A/B、?、6m；不把 6m 换成 feet。当前各标签无漏字。（`pdf-365.png`）

三幅位图（14-1、14-3、14-4）逐张与 p.242–244 原图比较，反射／折射光迹、两频闪照片与点间距没有发现裁掉的语义内容；无需仅因本轮其余 CeTZ 图有错误而重裁照片。

### short problems / Answers

- 本章星号题 **1、3、4、8、9、14、21、29** 共 8 条，与 p.681 Chapter 14 与 `answers.typ:267–283` 完全对应，没有缺答／错挂章号。
- 逐条文字和数值一致，含题 9 `r/√2 = 0.71r`、题 14 `2 meters.`；题 3“all angles of incidence”与题 4“greater … than in a vacuum”对应本章的模型假说，并非数字版应擅改的现代物理结论。
- 未发现新的原书数字错误需要代负责人决定；上列“原书如此”仍只照录。本轮没有修改 Answers。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.241–253；成书 PDF 页 339–354（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：11 个图位（CeTZ 函数 8 个，其中相对复核前改动 4 个）；图类订正见第十五节。带 * 题 8 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 14-5 方向与箭头、14-9、14-10 按扫描重画；FOR HOME 题头与首题同页。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
