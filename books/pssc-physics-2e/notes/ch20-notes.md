# 第 20 章（前半）录入报告 — p.335–347

录入员：Ch.20 前半（Motion at the Earth's Surface，Part III）。日期：2026-11-13。

## 1. 完成页范围与改动文件

- 完成印刷页 **p.335–347**（全章 p.335–357 的前 13 页）。**p.348–357 留给后续批次，未写**。
- 章标题 `= Motion at the Earth's Surface`：按目录 Title Case；章首页 p.335 右半为装饰大字 "chapter 20" / "Motion at the earth's surface"（小写），依 `TERMINOLOGY.md`「章首页大字装饰不作为内容依据」，不照抄装饰大小写，装饰本身不录。
- 节：`== 节名`（不手写节号，模板自动 20-1 … 20-8）；共 8 节：
  20-1 Weight and the Gravitational Field of the Earth；20-2 Free Fall；
  20-3 Projectile Motion: the Vector Nature of Newton's Law of Motion；
  20-4 Projectile Motion: Determination of the Path；
  20-5 Deflecting Forces and Circular Motion；20-6 Earth Satellites；
  20-7 The Moon's Motion；20-8 Simple Harmonic Motion。
- 改动文件（仅这些）：
  - 新建 `books/pssc-physics-2e/chapters/ch20.typ`
  - 新建 `books/pssc-physics-2e/notes/ch20-notes.md`（本文件）
  - `build/agents/new-ch20a/` 下临时文件：`pages/`（13 张 200dpi 整页）、`clips/`（23 张 400–500dpi 放大 + p0348.png）、`clip.py`～`clip5.py`、`main.typ`、`out.pdf`、`c-5.png`～`c-14.png`
- 未修改任何其它文件；未执行 `git` 操作。

## 2. 逐页看图清单

渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 335-347 --dpi 200 --out build/agents/new-ch20a/pages`（输出 p0335–p0347，对应 PDF 359–371，符合 −24 映射）。

**全部 13 页均 ViewImage 看了 200dpi 整页图**，另用 400/500dpi clip 放大逐字确认公式、数字、表格、图题：

| 印刷页 | 整页图 | 放大确认（clips/） |
|---|---|---|
| p.335 | p0335.png | c01 数字段/公式/½ percent；c22 章首语与节标题 |
| p.336 | p0336.png | c02 TABLE 1；c03/c14 右栏公式与 m_i/m_g 顺序；c17 20-2 两个行间公式；c23 "this net force" |
| p.337 | p0337.png | c04/c13 TABLE 2 全宽、表注、Average acceleration |
| p.338 | p0338.png | c05 右栏；c15 F_v = m g / F_h = 0；c16 F 与 v 的问句 |
| p.339 | p0339.png | c06 轨迹方程 y = −½gt² = −½g(x/v₀)² = −(g/2v₀²)x² |
| p.340 | p0340.png | c18 FIG 20-5 图题/公式；c19 Δv_y/Δt = −g 等 |
| p.341 | p0341.png | （FIG 20-6/20-7 图题由整页确认，属 20-5 节内容） |
| p.342 | p0342.png | c07 FIG 20-8 长图题；c12 四个行间公式 v=2πR/T、a=2πv/T、a=v²/R、a=4π²R/T² |
| p.343 | p0343.png | c08 照片图注（无编号前缀）；c20 a⃗ = −4π²R⃗/T²、F⃗ = ma⃗ = −m4π²R⃗/T² |
| p.344 | p0344.png | c09 算式 10×1/2.4×360°/286°=5.2 sec、F=…=2.5 nt. |
| p.345 | p0345.png | 整页确认（20-6 节、Fig 20-11 图题） |
| p.346 | p0346.png | c10 科学记数法 10⁶/10³；c21 v²/R=g、FIG 20-12 图题 |
| p.347 | p0347.png | c11 负指数 2.7×10⁻³、2.7×10⁻⁴ 公式 |

另渲染 `clips/p0348.png`（p.348 整页，200dpi）**仅用于确认停点，未录入**。

- 页界：`// p.335`、`// p.336`、`// p.339`、`// p.340` 单独行；跨页段落用行内 `/* p.337 */`、`/* p.338 */`、`/* p.341 */`、`/* p.342 */`、`/* p.343 */`、`/* p.344 */`、`/* p.345 */`、`/* p.346 */`、`/* p.347 */`。
- 双栏顺序：先左栏后右栏；跨栏/跨页段落按内容逻辑合并；断字连字符还原为完整词（如 p.341→342 "per-"+"pendicular" → "perpendicular"）。
- 页眉页脚（如 "336 Chapter 20 • MOTION AT THE EARTH'S SURFACE"、"20-2 • FREE FALL 337"）按规则不录。

## 3. unclear / todofig 清单

- **`#unclear`：无。** 所有字词、数字、公式、图题均经整页 200dpi 与 400–500dpi 放大确认；OCR 文字层仅用于定位，未复制；未凭常识/记忆补写任何内容。
- **`#todofig`：14 张**（全部占位，未重绘、未裁剪；紧邻均有 `// FIG 20-N: 类型、印刷页、图题全文` 注释）：

| 图号 | 类型 | 印刷页 | 图题要点（全文见 ch20.typ 注释与 caption） |
|---|---|---|---|
| 20-1 | 线条示意图（地球引力场矢量） | p.336 右栏 | The gravitational field of the earth… 3×10⁶ / 6×10⁶ meters |
| 20-2 | 频闪照片（下落台球） | p.337 右栏 | A flash photograph of a falling billiard ball… 1/30 second… Table 2 |
| 20-3 | 坐标图（速度-时间图） | p.338 右栏上 | A velocity-time graph of a freely falling body… ½gt² |
| 20-4 | 频闪照片（两高尔夫球） | p.339 右栏 | A flash photograph of two golf balls… 15 cm… 1/30 second… Fig. 6-18 |
| 20-5 | 坐标图（抛物线轨迹） | p.340 左栏上 | The path of the second ball in Fig. 20-4… v₀=2 m/sec… 0.38 sec… 0.75 m / −0.7 m |
| 20-6 | 坐标图（多条抛物线） | p.341 左栏上 | Several possible paths for a body projected horizontally… |
| 20-7 | 线条图（速度矢量变化） | p.341 左栏中 | The change in the velocity of a body when a force acts perpendicular to its path… |
| 20-8 | 线条示意图（圆周运动 (a)–(d)） | p.342 左栏 | (a) The path of a body moving in a circle at constant speed… |
| 20-9 | 照片（向心力测量装置） | p.343 顶部跨栏 | An arrangement for measuring the centripetal force…（原书照片说明**无编号前缀**，正文 "Figure 20-9 shows an apparatus…" 指明归属） |
| 20-10 | 频闪照片（puck 圆周运动） | p.344 下部跨栏 | A puck moving in a circle at uniform speed… |
| 20-11 | 频闪照片（绳断后直线运动） | p.345 下部跨栏 | A puck in circular motion photographed at a flash rate of 2.4 per second… |
| 20-12 | 版画（牛顿 "System of the World"） | p.346 左栏下 | A drawing from Newton's "System of the World"… |
| 20-13 | 坐标图（弹簧力-形变曲线） | p.347 右栏中 | The force exerted by a spring as a function of its stretch… |
| 20-14 | 线条示意图（弹簧振子+转盘） | p.347 下部跨栏 | The to-and-fro motion of a mass on a spring…（数字版置于 20-8 节内，Fig. 20-13 之后） |

- **`#short-problem` / `#sidebar`：均未使用。** 本批次范围（p.335–347）内没有章末 Problems、带 `*` 的 short problems，也没有 FOR HOME, DESK, AND LAB 等栏目（这些在 p.348 之后）。
- **数据表**：TABLE 1（p.336，12 行：PLACE/LATITUDE/ALTITUDE, METERS/MAGNITUDE OF THE FIELD, NEWTONS/KG）、TABLE 2（p.337，11 行 + "Average acceleration 9.8" 行，5 列），均用 Typst `#table` 重建，含斜体表注全文。
- 公式全部用 Typst 数学；负指数一律 `$10^(-3)$`、`$10^(-4)$` 括号形式；矢量沿用 ch06/ch19 的 `$arrow(bold(x))$`（粗体+半箭头）。

## 4. 疑似原书错误

**无**（经放大逐项排除初看可疑处）：

- p.342 Fig. 20-8 图题 "The acceleration vector **always points** from the body toward the center…"（整页初看像 "is always points"，放大 c07 确认原书为 "always points"，无误）。
- p.336 "…we have made **m_i equal to m_g**; that is, m_g/m_i = 1."（放大 c14 确认下标顺序 m_i 在前、m_g 在后；非 "m_g equal to m_i"）。
- p.338 "Is Newton's law of motion valid when **F⃗ and v⃗** are in different directions?"（放大 c16 确认是 v⃗ 而非 a⃗）；同页 "F⃗_v = m g⃗ … F⃗_h = 0"（放大 c15 确认下标 v/h 与等号右边 m g⃗）。
- p.336 "…is proportional to **this** net force…"（放大 c23 确认是 this 而非 the）。
- TABLE 1 的 North Pole 9.832 与正文 "9.83 newtons" 精度不同、Banff 1376 / Denver 1638、Java "6° South"、New Zealand "37° South" 均按扫描逐字录入，属原书如此。
- p.347 月球加速度公式的负指数 2.7×10⁻³、factor 2.7×10⁻⁴（放大 c11 确认）。
- p.339 轨迹方程各项、p.340 公式 y = −(gx²)/(2v₀²)、p.344 F = 2.5 nt.、p.346 10⁶/10³ 等均放大确认。

## 5. 单章编译结果

- `build/agents/new-ch20a/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(19)` / `#include "/books/pssc-physics-2e/chapters/ch20.typ"`。
- `typst compile build/agents/new-ch20a/main.typ build/agents/new-ch20a/out.pdf --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**（exit 0，stdout/stderr 均空）。
- 导出 PNG（`--ppi 110 --pages 5-14`，正文 10 页）**逐段核对**：章/节自动编号（20. / 20-1…20-8）正确；全部公式（矢量、分式、π、×、°、负指数 10⁻³/10⁻⁴、科学记数法 10⁶/10³/10⁸）渲染正确；两个表格完整；14 个 todofig 占位框与图题完整；无文字溢出、重叠、异常空白、截断。
- 修改（m g⃗ 数学间距、Fig. 20-14 位置）后重新编译并重新导出，仍无错误无警告，c-14 复核通过。

## 6. 障碍

- 无实质障碍。`fonts/` 目录为空曾为潜在担忧，但 `--ignore-system-fonts` 下编译正常通过，无缺字体报错。
- Python 一律 `uv run`（渲染、裁剪、查页数），未用裸 `python`/`pip`。
- 裁剪轮次：5 个一次性脚本（`clip.py`～`clip5.py`）批量生成放大图，未逐图反复调裁；正文优先写入文件后再统一核对。

## 7. 停点（下一批接续）

- 本批录入至 **印刷页 p.347 结束**：即 20-8 Simple Harmonic Motion 节正文 "When we stretch a spring… this force can be described by" 之后的行间公式 `$\vec F = -k\vec x$`，以及 **Fig. 20-13、Fig. 20-14 的图题全部录完**（p.347 右栏与底部跨栏）。
- **下一批从 p.348 左栏第一句接续**：
  > "Here k is a positive constant, and x⃗ is the displacement of the mass from the position of no distortion of the spring (chosen positive for stretch, negative for compression)."

  其后同段续 "The minus sign in the equation indicates that F⃗ is in the opposite direction from x⃗; thus it is a restoring force which pulls the system back toward its equilibrium position."，并接 "Linear restoring forces such as these always lead to similar to-and-fro motions, called simple harmonic motion…" 等 20-8 节内容；p.348 右栏顶另有 "(This equation is simply the x component of the equation F⃗ = −(m4π²/T²)R⃗.)" 及 Fig. 20-15、20-16 等。
- **p.348–357 全部留给后续批次，本文件不写。**

## 续录批次（p.348–357）

录入员：Ch.20 续录（收尾），日期 2026-11-13。

### 1. 完成页范围与改动文件

- 完成印刷页 **p.348–357**，补完整章（全章 p.335–357）。
- **p.348 首句以扫描重新确认后再录，未抄旧注释转录**：扫描上为 "Here $k$ is a positive constant, and $\vec x$ is the displacement of the mass from the position of no distortion of the spring (chosen positive for stretch, negative for compression)."，$\vec x$ 带矢量记号（旧注释写成普通 `x` 且只到 `compression).`）。ch20.typ 末尾 6 行过时停点注释已删除。
- 改动文件（仅这些）：
  - `books/pssc-physics-2e/chapters/ch20.typ`：删 6 行注释，追加 p.348–357 正文、3 个新节、10 张 todofig、FOR HOME 栏目 39 题、FURTHER READING。未重写已有正文，章标题与 `#import` 未动。
  - `books/pssc-physics-2e/notes/ch20-notes.md`（本文件，追加本节）。
  - `build/agents/cont-ch20b/` 临时文件：`pages/`（11 张 200dpi 整页）、`clips/`（40 张 400dpi 分栏 + 8 张 500–700dpi 疑点 + 2 张 out.pdf 渲染裁剪）、`clip.py`～`clip4.py`、`main.typ`、`out.pdf`、`c-5.png`～`c-23.png`、`r-15.png`～`r-19.png`。
- 未修改任何其它文件；未执行 `git` 操作。
- 新增节：20-9 Experimental Frames of Reference（p.350）、20-10 Fictitious Forces in Accelerated Frames（p.351）、20-11 Newton's Law and the Rotation of the Earth（p.352）。
- 章末栏目：FOR HOME, DESK, AND LAB（p.354–357，39 题）无独立 Problems 标题，按任务要求并入 `#sidebar`；FURTHER READING 用 `=== FURTHER READING`（与 ch01–ch17 惯例一致）。带 `*` 题用 `#short-problem("章-节")`。

### 2. 逐页看图清单

渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 347-357 --dpi 200 --out build/agents/cont-ch20b/pages`（输出 p0347–p0357，对应 PDF 371–381，−24 映射）。

**11 页全部 ViewImage 看了 200dpi 整页图**（p.347 只核断点）；另按「左右栏 × 上下半」生成 400dpi 放大图逐块转录，疑点再作 500–700dpi 二次放大：

| 印刷页 | 整页 | 放大确认要点 |
|---|---|---|
| p.347 | p0347 | 核断点：20-8 节 $\vec F=-k\vec x$ 与 Fig. 20-13/20-14 图题已完整录入，为完整句边界 |
| p.348 | p0348 | Lt/Lb/Rt/Rb：首句 $\vec x$ 矢量；"is simple harmonic motion, as we can tell by **matching** such a motion with…"；Fig. 20-15 "**at** right angles"；Fig. 20-16 括号 "since $\vec R$ is parallel to $\vec F$, and $\vec x$ is parallel to $\vec F_x$"；两组行间公式 |
| p.349 | p0349 | 4 块："The mass **at** N"；"…, **and** this link enables us"；$\vec d$ (Fig. 20-19)；$T=2π√(m/k)$；"the period does _not_ depend on the amplitude R" |
| p.350 | p0350 | 4 块：Fig. 20-19/20-20 图题；$\frac{F_s}{mg}=\frac{d}{l}$ or $F_s=\frac{mg}{l}d$；$F_s=\frac{mg}{l}s$；$\vec F_s=-\frac{mg}{l}\vec s$；$T=2π√(m/k)$ → $T=2π√(l/g)$；20-9 节 |
| p.351 | p0351 | 4 块：20-10 节；"constant speed on a straight, smooth road"（无逗号）；Fig. 20-21 图题；斜体 _simplest_/_not_/_relative to us_/_is_ |
| p.352 | p0352 | 4 块 + q352-frac(700dpi)：20-11 节；"going around a **corner**?"；$4π²mR/T²=(3×10^{-2}\ \text{newton/kg})m$；**$1/300$** 与 **$1/3$ percent**（400dpi 曾误读为 1/360、1/2，700dpi 校正） |
| p.353 | p0353 | 4 块：$10^5$、$10^{-3}$ degree、Fig. 20-22 图题、傅科摆两长段 |
| p.354 | p0354 | 4 块 + q354-p01(550dpi) + q354-p22(600dpi)：题 1–22 星号；题 2 带 `*` 且 "one sixth **of** that"；题 14 "3.00 seconds"；题 22 "that **the** same pilot"、"**Do** these statements" |
| p.355 | p0355 | 4 块 + q355-p30(500dpi)：题 23–33；题 24 $0.91×10^{-30}$/$3.0×10^6$/$1.6×10^{-27}$；题 26–29 带 `*`；题 30 跨栏括号句；题 32 "up-and-down path"；Fig. 20-23 |
| p.356 | p0356 | 4 块：Fig. 20-24 图题；题 34/35；题 36 全文（$A',C',B',D'$、$H',I'$、$A'C'$ vs $AC,BD$） |
| p.357 | p0357 | 4 块 + q357-read + q357-p38(650dpi) + q357-p36a(600dpi) + q357-p39：题 36(a)–(d)（$15°$）、37、38、39*、FURTHER READING 四条书目；确认本章在此页结束 |

- 页界：`// p.348`、`// p.350`、`// p.351`、`// p.352`、`// p.354`、`// p.356` 单独行；`/* p.349 */`（"that produces" 断字还原处）、`/* p.353 */`（"more precise than"）、`/* p.355 */`（题 22(b) "own weight"）、`/* p.357 */`（题 36 主干→(a)）行内，均不断行。
- 断字还原：p.348→349 "pro-"+"duces" → "produces"；p.351 "centrif-"+"ugal" → "centrifugal"；p.352 "accelera-"+"tion" → "acceleration"；p.355 "mid-"+"position" → "midposition"。
- 双栏顺序：先左栏后右栏；题 10(c)、题 30、题 36、题 38 的跨栏段落合并，题 22(b) 跨页合并。页眉页脚不录。

### 3. unclear / todofig 清单

- **`#unclear`：无。** 全部文字、数字、公式、图题、题号、星号、撇号均经 200dpi 整页 + 400dpi 分栏放大确认，疑点再经 500–700dpi 放大；OCR 文字层仅用于定位，未复制；未凭常识／记忆／OCR／notes 转录补写。
- **`#todofig`：本批新增 10 张（20-15 … 20-24）**，全部占位未重绘，紧邻均有 `// FIG 20-N: 类型、印刷页、图题全文` 注释；加上前半批 20-1 … 20-14，全章共 24 张（已有 14 张未动）：

| 图号 | 类型 | 印刷页 | 图题要点（全文见 ch20.typ 注释与 caption） |
|---|---|---|---|
| 20-15 | 坐标图（圆周运动、$\vec R$/$\vec x$、m） | p.348 右栏中 | A mass m is moving around a circle at constant speed… at right angles… |
| 20-16 | 线条图（两相似直角三角形） | p.348 右栏下 | …since $\vec R$ is parallel to $\vec F$, and $\vec x$ is parallel to $\vec F_x$ |
| 20-17 | 坐标图（P、N、$\vec R$、$\vec x$） | p.349 左栏中 | The mass at N was originally displaced from the origin… |
| 20-18 | 线条图（单摆） | p.349 左栏下 | A simple pendulum: a mass m on a string of length l… |
| 20-19 | 线条图（单摆小位移 $\vec s$/$\vec d$） | p.350 左栏上 | When the mass is displaced only a little way… |
| 20-20 | 线条图（重力分解两三角形） | p.350 左栏下 | In the left-hand triangle the weight $m\vec g$… |
| 20-21 | 线条图（involute 曲线） | p.351 右栏上 | If we release a puck… Such a path is called an involute. |
| 20-22 | 线条图（傅科摆地球） | p.353 右栏下 | A Foucault pendulum at the North Pole… |
| 20-23 | 线条图（四弹簧 puck，A/B 销） | p.355 下部跨栏 | For Problem 33. |
| 20-24 | 线条图（旋转平台、J/H′/I′） | p.356 顶部跨栏 | For Problem 36. |

- **`#short-problem`：14 处**（题 1、2、4、6、13、17、18、19、20、26、27、28、29、39）。节号按现有章惯例写完整章-节号，题文里照录 "(Section N.)"：1、2 → 20-1；4、6 → 20-2；13 → 20-3；17–20 → 20-5；26–29 → 20-8；39 → 20-11。
- **数据表**：本批无表格（TABLE 1/2 在前半批）。公式全部 Typst 数学；负指数一律 `$10^(-N)$` 括号形式（$10^(-30)$、$10^(-27)$、$10^(-2)$、$10^(-3)$）；矢量沿用 `$arrow(bold(x))$`。
- **FURTHER READING**：四条书目（BONNER & PHILLIPS；COHEN；GAMOW；HOLTON & ROLLER），书名 `_…_` 斜体，作者名大写照录，含 `(Chapters N)` 注。

### 4. 疑似原书错误 / 需留意处（均照录，未改）

- p.354 题 9(a) "at what time t will **stone and ball** meet?" —— 无 "the"，语法略怪，放大确认原书如此。
- p.352 "An experiment to make sure that $1/3$ percent of $mg$ is used to produce this motion must be more precise" —— 措辞略怪；与前文 "or about $1/300$ of the force of gravity" 数值自洽（$3×10^{-2}/9.8≈1/300≈1/3\%$）。
- p.348 Fig. 20-16 图题 "since $\vec R$ is parallel to $\vec F$, and $\vec x$ is parallel to $\vec F_x$" —— 200dpi 初看疑似自相矛盾，600dpi 放大确认原书无误（初看误读，非原书错）。
- p.356 题 36 混用带撇点 $A',C',B',D'$（旋转平台）与不带撇参考线 $AC,BD$（地面 J），题 37/38 又出现 "As H′ passes A"、"the puck remains at A"（A 不带撇）—— 650dpi 放大逐字照录，未擅自统一。
- 题 1 "9.80 nt/kg"、题 4 "9.81 m/sec²"、题 7 "9.80 nt/kg"、题 14 "3.00 seconds" 等精度差异照录。

### 5. 单章编译结果

- `build/agents/cont-ch20b/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(19)` / `#include "/books/pssc-physics-2e/chapters/ch20.typ"`。
- `typst compile build/agents/cont-ch20b/main.typ build/agents/cont-ch20b/out.pdf --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**（exit 0，stdout/stderr 均空）；改动公式写法后重编译仍无错误无警告。
- 导出 PNG（`--ppi 90 --pages 5-23`，正文 19 页）逐段核对：节自动编号 20-1 … 20-11 正确；全部公式（矢量、分式、π、×、°、负指数、科学记数法、根式）渲染正确；10 个新 todofig 占位框与图题完整；sidebar 39 题编号 1–39 连续、14 个星号题正常；FURTHER READING 四条书目完整；无文字溢出、重叠、截断、异常空白。
- 复核发现 `$4 pi^2 m R / T^2$` 被渲染成 $4π²m\frac{R}{T²}$（分式只覆盖 R），改为 `$(4 pi^2 m R)/(T^2)$`；`$m 4 pi^2 / T^2$`（2 处）、`$m v^2 / r$` 同样改为括号分式，与章内既有写法（`$ (m 4 pi^2 arrow(bold(R)))/(T^2) $`、`$F = (m v^2)/R$`）一致。重编译并重导出 r-15/r-17/r-19 复核通过。另以 6× 裁剪 out.pdf 确认题 36 的 "AC"/"BD" 连写无空格、$1/300$ 与 $1/3$ 分数渲染正确。

### 6. 障碍

- 无实质障碍。MuPDF `unknown keyword: 'Qq'` 警告为扫描 PDF 内容流杂物，图像正常，可忽略；Git Bash 未出现 `add_item` 崩溃，未需改 PowerShell。
- 200dpi 整页图对小分数、矢量箭头、撇号、星号不足以定读，全部经 400–700dpi 放大二次确认；400dpi 曾把 $1/300$/$1/3$ 误读为 $1/360$/$1/2$，700dpi 校正。
- Python 一律 `uv run`（渲染、裁剪、查页数），未用裸 `python`/`pip`；只编译单章，未编译整书。

### 7. 其它

- 本段之外：ch20 全章 p.335–357 已补齐，本章无未录入页。其它章不在本批范围。

## 终校记录（Part III，2026-11-24，待主会话登记）

终校员：Ch.20 内容终校。只核对、未改任何源码（chapters/figures/back-matter/REVISIONS/TERMINOLOGY 均未动，无 git 操作）。

### 1. 实际逐页看过的页

23 页全部用 `build/agents/ProofIII-ch20/scan/p0335.png … p0357.png`（200 dpi 整页）ViewImage 看图核对；疑点用 PyMuPDF 局部放大（450–800 dpi，脚本 `zoom1.py`–`zoom12.py`，输出在 `build/agents/ProofIII-ch20/zoom/`，均经 `uv run`）。另渲染书末 `zoom/ans-p682.png`、`ans-p683.png` 核对 Answers。

| 印刷页 | 内容 | 结论 |
|---|---|---|
| p.335 | 章首导语、§20-1 两段、F⃗=m_g g⃗、9.83/9.78/19.66/19.56、½ percent | 与扫描一致 |
| p.336 | TABLE 1 全 12 行、§20-1 末段、§20-2 首段与 3 个公式、Fig. 20-1 | 文字/表格一致；图题与图见差异 D1、D2 |
| p.337 | Table 2 全 11 行 + Average acceleration 9.8、斜体表注、Fig. 20-2 图题、页界 "if an/* p.338 */" | 与扫描一致 |
| p.338 | terminal velocity 段、v=gt、d=½gt²、§20-3 标题与两段、Fig. 20-3 | 差异 D12（downward 斜体）；其余一致 |
| p.339 | §20-4 标题（原书左缘缺 "2" 印作 1-4，同已登记型）、两段、Fig. 20-4 图题、抛物线公式 | 一致；"v₀, we know" 经 600 dpi 确认为逗号（初疑句点，排除） |
| p.340 | Fig. 20-5 刻度与图题、两段正文、Δv_y/Δt=−g、§20-5 标题、页界 | 与扫描一致 |
| p.341 | 三段正文、Fig. 20-6（v₀=10/5/2/1 m/sec 标注）、Fig. 20-7、页界 "size/* p.342 */" | 一致；Fig. 20-6 纵轴负号漏印见 D3 |
| p.342 | Fig. 20-8 长图题与四幅图、v=2πR/T、a=2πv/T、a=v²/R、a=4π²R/T²、页界 | 文字/公式一致；图见差异 D4–D6 |
| p.343 | a⃗=−4π²R⃗/T²、F⃗=m a⃗=−m4π²R⃗/T²、F=mv²/R、Fig. 20-9 无编号图题、页界 | 与扫描一致 |
| p.344 | 2.4 nt、10×1/2.4、286°、5.2 sec、F=…=2.5 nt.、Fig. 20-10 图题、斜体直线句 | 与扫描一致 |
| p.345 | §20-6 标题（原书左缘缺 "2"）、三段、Fig. 20-11 图题、页界 "The last/* p.346 */" | 与扫描一致 |
| p.346 | v²/R=g、Fig. 20-12 图题全文、6.8×10⁶、8.6、7.6×10³、18,000 mi/hr、93 min、"and" 在公式行内的写法 | 与扫描一致 |
| p.347 | §20-7 全节（27.3 days、2.3×10⁶ sec、3.8×10⁸ m、2.7×10⁻³、2.7×10⁻⁴）、§20-8 首段、F⃗=−k x⃗、Fig. 20-13 | 正文一致；Fig. 20-14 见差异 D7、D8 |
| p.348 | "Here k is…"（x⃗ 带矢量记号，续录笔记已核）、四段、F⃗_x 两式、Fig. 20-15/20-16 | 与扫描一致 |
| p.349 | 四段、T=2π√(m/k)、Fig. 20-17/20-18 | 一致；x⃗ 虚线/弯箭头见观察项 O2、O3 |
| p.350 | F_s 两式、T=2π√(l/g)、§20-9 标题与两段、Fig. 20-19/20-20 | 一致；图几何见观察项 O4、O5 |
| p.351 | §20-9 末段、§20-10 标题与三段（simplest/not/relative to us/is 斜体）、Fig. 20-21 | 与扫描一致 |
| p.352 | 四段、§20-11 标题、4π²mR/T²=(3×10⁻² newton/kg)m、1/300 与 1/3 percent、页界 | 与扫描一致（700 dpi 校正史见续录笔记，本次复核无误） |
| p.353 | Foucault 三段、10⁵、10⁻³ degree、Fig. 20-22、页界 "precise/* p.353 */" | 与扫描一致 |
| p.354 | FOR HOME 题 1–22（星号：1,2,4,6,13,17,18,19,20）、页界 "own/* p.355 */" | 逐题逐字一致 |
| p.355 | 题 22(b) 末–33（星号：26,27,28,29）、Fig. 20-23 | 题文一致；图见差异 D9 |
| p.356 | Fig. 20-24、题 34–36 主干、页界 "table.)/* p.357 */" | 与扫描一致 |
| p.357 | 题 36(a)–(d)、37、38、39*、FURTHER READING 四条书目 | 逐字一致，本章止于本页 |

- 页界标记 13 处行内 `/* p.N */`（p.337–349、353、355、357）与 9 处独立 `// p.N` 逐处与扫描页面断点比对，全部正确。
- 断词还原 4 处（produces、centrifugal、acceleration、midposition）与扫描断点一致。
- FOR HOME 题号 1–39 连续；`#short-problem` 节号引用（Section 1/2/3/5/8/11.）逐题与扫描一致。

### 2. 差异清单（每条：印刷页｜源码位置｜当前内容→扫描正确内容｜分类｜证据）

**确定录入订正（正文）**

- D1｜p.336｜`chapters/ch20.typ:64`（Fig. 20-1 图题）｜`the field on the earth's surface` → `the field at the earth's surface`｜录入订正｜`zoom/fig20-1.png`（450 dpi，图题全文可见）

**确定录入订正（插图内容，待修订合入）**

- D2｜p.336｜`figures/ch20-figures.typ` `fig-20-1`｜重绘三圈各 12 支共 36 支、内圈浮空于 r=24（地表 r=17 之外）、箭头长度向外的更长 → 原书每组 8 支共 24 支、内圈箭头尾端贴地表、长度随高度递减（外圈最短，与场强递减一致）｜录入订正（按扫描重绘）｜`zoom/fig20-1.png`
- D4｜p.342｜`fig-20-8` (a)｜位置矢量尖端标注 `$arrow(bold(v)) = Delta arrow(bold(R)) / Delta t$` → 原书该处为尖端间小位移箭头、标注 `v⃗Δt`；原书 (a) 圆顶部另有旋转弧箭头，重绘缺｜录入订正（按扫描重绘）｜`zoom/p342-fig208a.png`（500 dpi）
- D5｜p.342｜`fig-20-8` (c)｜重绘 4 支箭头从圆周指向圆心 → 原书仅 2 支（`a⃗` 实线 + `a⃗′` 虚线，位于圆左侧）+ 圆下方旋转弧箭头｜录入订正（按扫描重绘）｜`zoom/p342-fig208c.png`（500 dpi）
- D6｜p.342｜`fig-20-8` (d)｜重绘 5 支箭头从 5 个圆周点指向圆心 → 原书为圆周上 1 个物体点 + 从该点指向圆心的 2 支平行箭头（`a⃗` 实线、`a⃗′` 虚线）｜录入订正（按扫描重绘）｜`zoom/p342-fig208c.png`、`zoom/p342-fig208cd.png`
- D7｜p.347｜`fig-20-14`｜重绘为两段锯齿弹簧夹中央滑块 → 原书为一整根弹簧（左右两端固定墙）、单个球、球两侧两个虚线参考圈（对应转盘两个投影位置）、下方两支方向相反的箭头｜录入订正（按扫描重绘）｜`zoom/p347-fig214-spring.png`（400 dpi）
- D8｜p.347｜`fig-20-14` 中心标注｜重绘黄底 `V=8cm`（源码 TODO「依 // FIG 约 V=8cm」）→ 原书转盘中心是装饰性唱片标签文字（镜像手写体，800 dpi 仍无法确读，非 "V=8cm"）｜录入订正：删除该无据标注；若需保留存疑请改 `#unclear` 并走裁定｜`zoom/p347-fig214-center.png`、`zoom/p347-fig214-label.png`（800 dpi）。注：此为全章唯一一处黄底/TODO 类遗留（两批录入笔记的「`#unclear`：无」指正文，插图批次遗留未在其登记范围）
- D9｜p.355｜`fig-20-23`｜重绘每侧两根**并联**弹簧、销 A/B 浮置于弹簧区、底部多画位移 `d` 箭头 → 原书每侧两根**串联**弹簧（左墙→销 A→puck→销 B→右墙），销立在两弹簧接点上、字母在销顶上方，图中**无** d 箭头。串联结构与题 33(a) "two identical springs in series" 语义直接相关｜录入订正（按扫描重绘）｜`zoom/p355-fig2023b.png`、`zoom/p355-fig2023.png`（400 dpi）

**原书如此（照录登记，不改源码）**

- D3｜p.341｜Fig. 20-6 纵轴刻度｜重绘作 −1.5、−2.0 → 原书印作 `1.5`、`2.0`（600 dpi 确认负号漏印；同 p.319 图号缺首字符型）｜原书印刷瑕疵，重绘按轴语义补负号合理，维持现状｜`zoom/p341-fig206-ticks.png`

### 3. 复核排除（初疑→排除，源码不动）

- p.339 左栏 "horizontal velocity v₀" 后标点：初疑句点，600 dpi（`zoom/p339-v0.png`）确认为逗号，源码正确。
- p.337 Table 2 全部 55 个数值、p.336 TABLE 1 全部 48 个数值逐格比对，无一不符。
- 7 张位图裁剪（fig20-2/4/9/10/11/12/21.png）逐张与扫描页比对：内容、范围完整，无图题文字混入（证据：本记录第 1 节对应扫描页 + figures/ 下位图）。
- 书末 Answers（p.682–683）ch20 区块 14 条（1,2,4,6,13,17,18,19,20,26,27,28,29,39）逐字比对一致，题号与正文 14 处 `#short-problem` 完全对应；`answers.typ:430` 的 `// p.683` 页界位置正确（题 19 起在 p.683）。普通 Problems 无答案，未发现编造。

### 4. 观察项（呈现差异，非内容错误，仅供插图/版面阶段参考）

- O1｜Fig. 20-3：原书 gt 用花括号标注、t 标在三角形内底边；重绘用尺寸线双箭头置于轴外侧；原书网格更密（每 5 m/sec、0.5 s 一线）。t、gt、阴影三角形内容一致。
- O2｜Fig. 20-17：x⃗ 原书为虚线箭头（N 处另有直角记号）；重绘为实线箭头。
- O3｜Fig. 20-18：原书 "equilibrium position" 文字有指向虚线弧的小弯箭头；重绘缺。
- O4｜Fig. 20-19：原书 s⃗（沿弦短箭头）与 d⃗（水平箭头）为两支独立箭头；重绘在同一虚线路径上画一支箭头、两个标签并列，指向关系靠标签位置区分。
- O5｜Fig. 20-20：原书左三角形两箭头（m g⃗ 竖直向下、F⃗_s 指向左上）同尾于顶点、虚线闭合成三角形；重绘箭尾置于中部 bob 处，几何布局与原书不同（分解语义一致）。
- O6｜Fig. 20-24：原书为写实人物场景画（J 跪于上方平台、两人坐桌旁）；重绘为简笔人形。全部标注（A′C′B′D′、H′、I′、J、ROTATING PLATFORM、地面 A/C/D、两支旋转箭头）齐全，A/C 横虚线与 D 竖虚线对应正确。
- O7｜p.352 行间公式 4π²mR/T² 原书为斜线式；数字版作堆叠分式（录入批已登记的防歧义写法调整），内容一致。

### 5. 未决项

1. D2、D4–D7、D9 共 6 处插图内容差异待修订合入（按扫描重绘/调整），由主会话登记后执行。
2. D8 的 "V=8cm" 标注建议删除；如主会话认为原书标签文字需保留存疑标注，请改用 `#unclear` 并登记裁定。
3. 观察项 O1–O6 是否按扫描微调，属呈现取舍，留插图/版面阶段决定，不阻塞内容验收。
4. p.356 题 36 带撇/不带撇点号混用、题 9(a) 缺 the 等已登记项本次复核维持照录（见 REVISIONS.md 第三节）。



## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.335–357；成书 PDF 页 487–516（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：24 个图位（CeTZ 函数 17 个，其中相对复核前改动 17 个）；图类订正见第十五节。带 * 题 14 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
