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

渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf" 335-347 --dpi 200 --out build/agents/new-ch20a/pages`（输出 p0335–p0347，对应 PDF 359–371，符合 −24 映射）。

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
