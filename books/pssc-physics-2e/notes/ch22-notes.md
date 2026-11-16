# 第 22 章（前半）录入报告 — p.378–390

> **本报告由 p.385–390 续录 agent 兼写**。p.378–384 段由前一批录入（该 agent 被中断未产出笔记），下文关于 p.378–384 的内容依据 `books/pssc-physics-2e/chapters/ch22.typ` 现有源码、扫描页与 `build/agents/new-ch22c/` 产物如实整理，**不虚构前一批的逐页看图过程**。

录入员：Ch.22 前半续录（Momentum and the Conservation of Momentum，Part III）。日期：2026-11-16。

## 1. 完成页范围与改动文件

- 全章 p.378–401；本报告覆盖 **p.378–390**。其中 **p.378–384 为前一批已录**（本批未改动其正文），**p.385–390 为本批新录**；**p.391–401 留给后续批次，未写**。
- 前一批（p.378–384）成果（据源码整理）：章标题 `= Momentum and the Conservation of Momentum`；节 22-1 Impulse、22-2 Momentum、22-3 Changes in Momentum when Two Bodies Interact；todofig 22-1…22-10；末尾为 p.384 页底 Fig. 22-10 图注（完整句边界）。源码含 `/* p.381 */`、`/* p.382 */`、`/* p.383 */` 跨页标记及跨栏合并注释。
- 本批新增：节 **22-4 The Law of Conservation of Momentum**（p.385）、**22-5 The Center of Mass**（p.387）、**22-6 The Conservation of Momentum in General**（p.390 起首段）；todofig 22-11…22-17 共 7 张。
- 改动文件（仅这些）：
  - `books/pssc-physics-2e/chapters/ch22.typ`：末尾追加 p.385–390 正文（未改动 p.378–384 已有内容与 22-1…22-10 todofig）。
  - `books/pssc-physics-2e/notes/ch22-notes.md`（本文件，新建）。
  - `build/agents/cont-ch22/` 临时文件：`crop.py`～`crop13.py`（分栏裁剪脚本）、`pages/`（24 张 400dpi 左右栏×上下半裁剪 + 若干 500–800dpi 疑点放大）、`out.pdf`、`c-5.png`…`c-13.png`、`r-10.png`、`r-11.png`、`s-9.png`。
- 未修改其它文件；未执行 git 操作。

## 2. 逐页看图清单（p.378–390）

扫描页来源：`build/agents/new-ch22a/pages/p0378.png…p0390.png`（200 dpi 整页，前一批渲染，**本批直接复用，未重新渲染**）。本批另生成 400 dpi 分栏放大图（`build/agents/cont-ch22/pages/`，pymupdf clip × 4，即约 400 dpi）逐块转录，疑点再作 500–800 dpi 放大。

| 印刷页 | 本批看图情况 | 说明 |
|---|---|---|
| p.378–384 | **未逐页看图** | 前一批已录；本批仅依据 ch22.typ 源码、new-ch22c 编译产物与既有注释整理本报告，未改动 |
| p.385 | 4 块 400dpi 分栏放大（lt/lb/rt/rb）全部看过 | 200dpi 整页图 p0385.png 存在但本批首次整页查看未成功（媒体被上下文管理移除），内容以分栏放大为准 |
| p.386 | 200dpi 整页 + lb 放大 + Fig 22-12 图区 3 次放大（6x） | 该页无正文，仅图 22-11 照片、22-12 矢量图与两条图注 |
| p.387 | 200dpi 整页 + lt/lb/rt 放大 + 22-13 图注整条（6x）+ 左栏衔接行、左栏最底行、右栏顶行（6x） | 右栏起句曾误读，经整页重看确认为 "Let us assume that the explosion is over in a very short time…" |
| p.388 | 4 块 400dpi 分栏放大 + 22-14 图注整条（6x）+ 行间公式近似号（8x）+ "3/5" 分数（7x） | |
| p.389 | 4 块 400dpi 分栏放大 | 图 22-15 照片、22-16 矢量图占左/右栏上部，图注全文照录 |
| p.390 | 4 块 400dpi 分栏放大 + 22-17 图注整条（6x） | |
| p.391 | 仅顶部裁剪（`p0391-top-stopcheck.png`，5x），**确认停点用，未录入** | p.391 顶部为 Fig 22-18 整幅图与图注，正文在其下方接续 |

- 页界标记：`// p.385` 单独行（前批末尾的 `// p.384` 已有）；行内 `/* p.386 *//* p.387 */`（p.385→p.387 跨页断词，且 p.386 为整页插图页无正文，故连续两个标记）、`/* p.388 */`（"be-"/"tween" 跨页断词）、`/* p.389 */`（"are equal"/"and opposite" 跨页续句）、`// p.390` 单独行。均不断行。
- 断字还原：p.385→387 "colli-"+"sions" → collisions；p.387→388 "be-"+"tween" → between（断词还原为完整词，标记置于断点处，紧邻源码有注释说明）。
- 双栏顺序：先左栏后右栏；p.386 为整页插图页（无正文）插入在 p.385 与 p.387 之间；p.387 左栏末段（"By measuring the photograph…"前一段）与右栏首段按阅读顺序合并。页眉页脚（如 "22-4 · THE LAW OF CONSERVATION OF MOMENTUM 385"）按规则不录。
- OCR 文字层仅用于定位，未复制；未凭常识/记忆/OCR 补写。

## 3. todofig / unclear 清单

- **`#unclear`：无。** 全部文字、数字、公式、图题均经 200dpi 整页或 400dpi 分栏放大确认，疑点另经 500–800dpi 放大；未写任何 `#unclear`。
- **`#todofig`：本批新增 7 张（22-11 … 22-17）**，全部占位未重绘未裁剪，紧邻均有 `// FIG 22-N: 类型、印刷页、图题全文` 注释；加上前批 22-1…22-10，全章前半共 17 张（已有 10 张未动）：

| 图号 | 类型 | 印刷页 | 图题要点（全文见 ch22.typ 注释与 caption） |
|---|---|---|---|
| 22-11 | 照片（multiple-flash 频闪） | p.386 右栏整栏 | 两球碰撞（201.1 gm 与 85.4 gm），闪频 30/秒，同 Fig. 22-9 装置，自画面顶部进入 |
| 22-12 | 线条图（三面板矢量图） | p.386 页底跨双栏 | (a) 速度矢量 v₂/v₁/v₂′/v₁′，标尺 0–4 m/sec；(b) 动量矢量，0–0.50 kg-m/sec；(c) 矢量加法，竖排标注 ½p⃗₂ + ½p⃗₁ = ½P、½p⃗₁′ + ½p⃗₂′ = ½P；图注含 p⃗₁ + p⃗₂ = p⃗₁′ + p⃗₂′、"1 part in 200" |
| 22-13 | 照片（闪光照片） | p.387 顶部跨双栏 | 高尔夫球撞 putty ball，两球结合向右运动；图注全宽三行 |
| 22-14 | 照片（频闪，标注质心） | p.388 顶部跨双栏 | 同 22-13 碰撞，圆圈数字 ①–⑦ 标质心位置，x 记号；图注含 m₁x₁ = m₂x₂ |
| 22-15 | 照片（multiple-flash） | p.389 左栏上部 | 同 22-11 碰撞标质心 x；质量比约 7:3，质心距比 3:7 |
| 22-16 | 线条图（上下两部分矢量图） | p.389 右栏上部 | (a) 速度矢量（capital V 为质心系速度，由 v 与 −v_c 合成），标尺 0–4 m/sec；(b) 动量（图中轴标作大写 P），0–0.50 kg-m/sec，P⃗₁/P⃗₂ 与 P⃗₁′/P⃗₂′ 反向共线过 cm 点；图注含 "The products mV" |
| 22-17 | 照片（multiple-flash） | p.390 顶部跨双栏 | 活动扳手空中翻滚前行，黑色十字标质心；1/30 秒间隔（叠式分数） |

- **原书图注编号前缀**：p.385 起图注均以 "22-N" 开头（如 "22-11 A multiple-flash photograph…"），按 `common/series.typ` 的约定录入时去掉编号前缀由组件补出 "Fig. 22-N"，与 ch20 批次口径一致。
- **`#short-problem` / `#sidebar` / 表格：均未使用。** 本批范围（p.385–390）内没有章末 Problems、带 `*` 的 short problems，也没有 FOR HOME, DESK, AND LAB 栏目和表格。
- 公式全部用 Typst 数学：矢量沿用全书惯例 `$arrow(bold(x))$`（粗体+箭头）；动量小写 p⃗、总动量大写 P⃗；质心系速度用大写 V⃗（原书如此）；质心速度下标 `$arrow(bold(v))_c$`；近似号原书为 ≃（tilde 上加横线），Typst 写 `tilde.eq`（**本批新用符号**，渲染正确）；负指数本段无；叠式分数（3/2、3/5、1/30、1/2）用 `$3/5$` 等；下标 2a/2b 写 `$arrow(bold(p))_(2a)'$`。
- 强调：p.387 "_center of mass_"（首次定义处）按原书斜体写 `_center of mass_`。

## 4. 疑似原书错误 / 需留意处（均照录，未改）

- **p.388 Fig. 22-14 图注 "The center of mass is located from m₁x₁ = m₂x₂"** —— "is located from" 措辞略怪（现代英语多作 computed/determined from），6x 放大逐字确认原书如此，照录。
- **p.386 Fig. 22-12 (c) 面板竖排标注用 ½**（½p⃗₂ + ½p⃗₁ = ½P、½p⃗₁′ + ½p⃗₂′ = ½P）——与正文 p⃗₁ + p⃗₂ = p⃗₁′ + p⃗₂′ 相差一个 ½ 因子；6x 放大确认图中标注确实带 ½（分母为 2），疑与 (c) 面板矢量按半比例绘制有关，原书如此照录；插图批次重绘时按图注原样。
- p.385 "115.4 gm"：OCR 层作 "I15.4"，经放大确认 115.4，且与 45.7 + 69.7 = 115.4、115.4/45.7 ≈ 2.53 数值自洽。
- p.390 "ball No. 1"：数字 1 字形近 "I"，放大确认为 1。
- p.389 Fig. 22-16 (b) 标尺轴标作大写 "P (kg-m/sec)" 而正文动量符号为小写 p⃗ —— 图中如此，照录（已记入 FIG 注释）。
- **无数值性疑似原书错误。**

## 5. 单章编译结果

- 编译文件：复用 `build/agents/new-ch22c/main.typ`（`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(21)` / `#include ".../ch22.typ"`）。
- `typst compile build/agents/new-ch22c/main.typ build/agents/cont-ch22/out.pdf --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**（exit 0，无输出）。断词修正后重编译仍无错误无警告。
- 导出 PNG（--pages 5–13，--ppi 110；文档共 13 页 = 4 页前置 + 9 页正文）逐段核对：节自动编号 22-1…22-6 正确（连字符格式）；行间/行内公式（矢量箭头、负号 −p⃗₁、−m₂v⃗₂、分式 x₁/x₂、≃、Δt、撇号 p⃗₁′、下标 2a/2b）渲染正确；7 个新 todofig 占位框与图题完整；跨页句 "…other collisions."、"…interactions between bodies…" 渲染无字面连字符残留（首次渲染曾暴露两处 "colli- sions"、"be- tween"，已改为完整词并复检通过）；无文字溢出、重叠、截断、异常空白。
- 另以 6x 裁剪 out.pdf 复核 p.385 段负号（"We draw −p⃗₁"、"resultant of p⃗₁′ and −p⃗₁"）渲染正确。
- 注意（模板已知限制，非本批引入）：orange-book 页眉把节号渲染成 "22.2"（点号），与原书 "22-2" 不一致；目录/页眉编号格式属模板硬编码，按项目约定不在章文件内处理。

## 6. 障碍

- 无实质障碍。MuPDF `unknown keyword: 'Qq'` 警告为扫描 PDF 内容流杂物，可忽略；Git Bash 未出现 `add_item` 崩溃（批量渲染改用已生成的现成图 + PowerShell 编译）。
- 本批 p.385 首次整页 ViewImage 因上下文管理被移除，改为 400dpi 分栏放大逐块转录，未影响准确性。
- Python 一律 `uv run`；只编译单章，未编译整书；未用裸 python/pip。

## 7. 停点（下一批接续）

- 本批录入至 **印刷页 p.390 末**：22-6 节正文至行间公式
  > `$ arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))_(2a)' + arrow(bold(p))_(2b)'. $`

  之前为 "If we put this expression for p⃗₂′ into the preceding equation we get"。该公式以句点结束，**完整句边界**；ch22.typ 源码末尾已加停点注释。
- **下一批从 p.391 接续**：p.391 顶部是 **Fig. 22-18 整幅跨双栏图**（单球 1 带 p⃗₁ 矢量；复合体 2a+2b 两球以轻弹簧相连；碰后 1′ 与 p⃗₂′）及其图注（首行为 "22-18 The single ball labeled No. 1 collides with body No. 2, which is made of two parts. Part 2b is attached to ball 2a by a light spring…"，本批只看了顶部裁剪用于确认停点，图注全文未录）。正文在图注下方接续 22-6 节（承接 "If we put this expression… we get [equation]" 之后）。下一批应先录 Fig. 22-18 图注与 p.391 其余内容。
- **p.391–401 全部留给后续批次，本文件不写。**

---

# 第 22 章续录批次（收尾）报告 — p.391–401

录入员：Ch.22 续录收尾（Momentum and the Conservation of Momentum，Part III）。日期：2026-11-16。

## 1. 完成页范围与改动文件

- 本批录入 **p.391–401，全章 p.378–401 至此录完**（p.378–390 为前两批已录，未重写）。
- 改动文件（仅这些）：
  - `books/pssc-physics-2e/chapters/ch22.typ`：末尾追加 p.391–401 全部内容；**删除源码末尾的过时停点注释**（"本批止于 p.390 末……p.391 起由后续批次续录"）。唯一一处对既有内容的改动是**渲染 bug 修正**（见第 8 节）：`arrow(bold(p))_(2a)'` → `arrow(bold(p))'_(2a)`（含前一批 p.390 的 4 处与本批 2 处，共 6 处），属记号渲染修正，非内容改动。
  - `books/pssc-physics-2e/notes/ch22-notes.md`（本文件，追加本节）。
  - `build/agents/cont-ch22b/` 临时文件：`crop.py`（pymupdf 裁剪脚本）、`jobs*.json`（10 份裁剪任务）、`pages/`（12 张 200dpi 整页 + 约 45 张 4–8 倍局部放大）、`out.pdf`、`c-5.png…c-22.png`、`t.typ`、`t*.png`（Typst 下标行为测试用例）、`z-*.png`（编译产物放大核对）。
- 未修改其它文件；未执行 git 操作。

## 2. 断点衔接与页界标记

- 上批停点（p.390 末行间公式 $arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))'_(2a) + arrow(bold(p))'_(2b)$，完整句）与本批首段（"If we put this expression…" 公式）经 p.390 整页图核对吻合，无缝衔接。
- p.391 顶部版式（按扫描判定）：**Fig. 22-18 整幅跨双栏图 + 图注一行 + 其下双栏正文**（22-6 续）。已按 `#todofig("22-18")[…]` 占位后接正文。
- 页界标记：`/* p.392 */`（"two objects that/we have studied" 跨页续句）、`/* p.393 */`（"the mass of the ball is/included" 跨页断词，还原为 included）、题 12 内 `/* p.398 */`（句间断点，题 12 跨 p.397/398）、题 20 内 `/* p.399 */`（"He must/release" 跨页断词，还原为 release）、题 26 内 `/* p.400 */`（"a 1.0-kg/piece" 跨页续句）、`// p.401`（Fig. 22-27 图注注释处）。均不断行。
- 双栏阅读顺序：先左栏后右栏；p.391 左栏末段（"By looking at the balls…"）与右栏首段按阅读顺序合并；p.392 左栏末段与右栏首段同。p.394、p.395 为整页插图页（无正文），图占位按引用位置置于 ROCKETS 栏目内，页界以注释标明。
- 章末结构：p.397–401 为 FOR HOME, DESK, AND LAB（题 1–32，单个 `#sidebar`，带 * 题用 `#short-problem`）；p.401 右栏 FURTHER READING 用 `=== FURTHER READING`（与 ch21 口径一致）。

## 3. 逐页看图清单

| 印刷页 | 看图情况 |
|---|---|
| p.390 | 200dpi 整页（断点核对） |
| p.391 | 200dpi 整页 + 图注行 5x + 左栏上部公式段 5x |
| p.392 | 200dpi 整页 + 左栏上部 5x（F 下标）+ 右栏 supernova 段 5x 两张（½ 因子、Californium 句） |
| p.393 | 200dpi 整页 + ROCKETS 标题/首段 5x + 两行间公式 5x + 左栏 4x + 右栏 4x |
| p.394 | 200dpi 整页 + Fig. 22-19 图注 4x + Fig. 22-20a 图注 4x（两张）+ 纵轴标签 6x（两张） |
| p.395 | 200dpi 整页 + 图注 4x + 图注左缘 6x + Key/纵轴 4x + 纵轴标签 6x |
| p.396 | 200dpi 整页 + 左栏 4x + 右栏 4x + 脚注 5x + 下标 8x（m_t/m_o 两张）+ (9/10)^n 行 8x |
| p.397 | 200dpi 整页 + 题 1–3 4x + 题 8–11 4x + 题 4–7 4x + Fig. 22-21 图内标注 3x + 图注左缘 5x |
| p.398 | 200dpi 整页 + 题 12–15 4x + 题 17–18 4x + 题 19–20 4x + 题 16 4x |
| p.399 | 200dpi 整页 + 题 20 续 4x + 题 24(b)–25 4x + 20(c) 标点 8x 两张 + 图注左缘 5x、图注 5x |
| p.400 | 200dpi 整页 + 题 27 4x + 题 28 4x + 题 30–32 4x |
| p.401 | 200dpi 整页 + 图与图注 4x + FURTHER READING 4x + 图注左缘 5x |

OCR 文字层仅用于定位，未复制；未凭常识/记忆/OCR 补写。

## 4. todofig / unclear 清单

- **`#unclear`：无。** 全部文字、数字、公式、图题均经 4–8 倍放大确认。
- **判断说明**：题 20(c) "his breathing time, $t_"B"$," 处标点在 8 倍下形近句点，但按句子结构（与句末 "t_T." 对照）判为逗号；低置信但唯一合理解读，特此记录。
- **`#todofig`：本批新增 11 张（22-18、22-19、22-20a、22-20b、22-21、22-22、22-23、22-24、22-25、22-26、22-27）**，全部占位未重绘，紧邻均有 `// FIG 22-N: 类型、印刷页、图题全文` 注释。加上前两批 22-1…22-17，全章共 28 张待重绘。

| 图号 | 类型 | 印刷页 | 备注 |
|---|---|---|---|
| 22-18 | 线条图（跨双栏，左右两半以竖线分隔） | p.391 顶部 | 球 1 带动量矢量 p⃗₁ 撞复合体（2a+2b 轻弹簧相连），右侧碰后情景 |
| 22-19 | 线条插画（四个钟面 + 宇航员 + ghost） | p.394 上半页 | 图内标注 mass Δm thrown at this time、v_e t、(Δv)t |
| 22-20a | 坐标图（纵轴 m/m₀，横轴 Speed v 至 5v_e） | p.394 下半页 | 图内标注 1/10 bursts、continuous ejection；纵轴标签为旋转的 m/m₀ |
| 22-20b | 坐标图（放大起始段，Key 三种 burst） | p.395 | **原书图注编号印作 "20b"**（无 22- 前缀），据 p.394 "22-20a" 与正文引用还原 |
| 22-21 | 线条图（两面板 (a)(b)：小车 + thread） | p.397 页底 | **原书图注无编号**（仅 "For Problem 11."），编号据正文引用 [Fig. 22-21 (a)]/[Fig. 22-21(b)] 还原；图内标注 impulse = 10 newton-seconds、m₁ = 2 kg、m₂ = ½ kg、v₁ = 20 cm/sec、v₂ = ? |
| 22-22 | 线条图（两层轨道小车，0.87 m / 0.45 m） | p.398 页底 | |
| 22-23 | 线条图（火箭橇 + 水槽 + scoop） | p.399 左栏上部 | **扫描左缘裁切使图号印作 "-23"**，据同页 "22-24" 与正文引用还原 |
| 22-24 | 照片（multiple-flash，两球碰撞） | p.399 右栏 | |
| 22-25 | 线条图（框架 + 1 kg/4 kg 质量 + putty 挡块） | p.400 右栏上部 | |
| 22-26 | 线条图（平台 + 小车 + 三脚架相机） | p.400 右栏中部 | |
| 22-27 | 坐标图（F-t 两矩形脉冲 F₁₋₂/F₂₋₁） | p.401 左栏上部 | **扫描左缘裁切使图号印作 "-27"**，据正文引用 Figure 22-27 还原 |

- 原书图注编号前缀（"22-18 The single ball…"）按惯例由组件补出，caption 不自带编号；"20b"/"-23"/"-27" 异常前缀已在 FIG 注释中记录（同 ch15 "i-14"、ch23 "3-17" 口径）。
- **新用组件/写法**：
  - ROCKETS 特别栏目（p.393 下部 – p.396，原书为框线整宽栏目、中间夹三张整页插图页）用单个 `#sidebar`（居中加粗标题），Fig. 22-19/22-20a/22-20b 的 todofig 置于栏目内引用位置之后。
  - FOR HOME, DESK, AND LAB（题 1–32）单个 `#sidebar`，`+` 列表 + `#short-problem`（节号 22-1/22-2/22-4/22-5/22-6/22-7），题图 todofig 置于引用题之后（ch02/ch13 口径）。
  - 原书星号脚注（p.396 "mass left over.*"）用 `#footnote[...]`（与 ch06/ch08 一致；Typst 呈现为数字标号，内容照录）。
  - 正体下标：$m_"t"$（当时总质量）、$m_"o"$（original，原始总质量）、$v_"e"$（exhaust）、$t_"B"$、$t_"T"$ 均按原书正体小写/大写字母用 `"…"` 形式。
  - 非粗体矢量（ROCKETS 栏目内 v⃗）用 `arrow(v)`（原书此栏目矢量不作粗体）；题 12 与 22-7 节的粗体矢量沿用 `arrow(bold(...))`；题 32 的斜体 $F_(1-2)$、$F_(2-1)$（图中标注的量，非粗体）照原书。
  - `<<`（题 20 的 m₀ ≪ M）、`3000°C`（文本）、行内斜线分式 $v \/ v_"e"$、$8/2$。

## 5. 疑似原书错误 / 需留意处（均照录，未改）

- **图注编号印制异常**（见上表）：p.395 "20b"、p.399 "-23"、p.401 "-27"；同页 p.399 的 "22-24" 却完整——更像原书排印/装裁问题而非扫描裁切，但无法判定，照录并注释。
- p.397 题 11 图注无编号（"For Problem 11."），而正文引用 Fig. 22-21——原书如此。
- p.392 "the light takes only a short period to die down"（非 lasts）——8x 确认。
- p.400 题 30(b) "instead of having a uniform motion of the center of mass" 措辞略怪（现代英语多作 about），原书如此照录。
- p.396 ROCKETS 栏目 m_t 与 m_o 两种下标并存（t=burst 时总质量、o=original 总质量），原书如此。
- p.392 "falling off by the factor ½ every 55 nights (with the same half-life as the new radioactive element Californium)"——史实背景（Cf-254 超新星理论），照录。
- **无数值性疑似原书错误。** 整页初读的几处数字误读已在放大核验中订正：题 20(d) 为 **v = 50 m/sec**（非 30）、题 22 为 **0.5 m/sec**（非 0.3）、p.392 为 "conserved; what"（分号）。

## 6. 单章编译结果

- 编译文件：`build/agents/new-ch22c/main.typ`（复用）；输出 `build/agents/cont-ch22b/out.pdf`，共 22 页（4 页前置 + 18 页正文）。
- `typst compile … --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**（exit 0，无输出；含修复后复编译）。
- 导出 PNG（110ppi，c-5…c-22）逐页核对：本批内容位于 c-14–c-22，已逐页目检——22-7 节编号（连字符）、22-18…22-27 占位框与图题、ROCKETS 与 FOR HOME 栏目框、行间/行内公式（矢量箭头、下标 1-2/2-1/2a/2b、½ 与 1/9 等分式、负指数 10^(-27)、10^(-4)）、题 1–32 编号与 * 号、页底脚注、FURTHER READING 斜体书名均渲染正确；无溢出、重叠、截断、异常空白。
- **发现并修正 Typst 渲染坑（新登记候选）**：多字符括号组下标后跟撇号——`arrow(bold(p))_(2a)'` 会把括号渲染成下标字面字符（p⃗₍₂ₐ₎′）；改写为撇号在前 `arrow(bold(p))'_(2a)` 后正确（p⃗′₂ₐ）。经最小用例（t.typ）验证：`p_(2a)` 无撇号时不出现括号，问题仅在"括号组 + 随后撇号"组合。本批与前批受影响的 6 处已全部修正（前批 p.390 两处行间公式同受影响，其报告"渲染正确"的结论有误，此处一并更正）。建议登记 `pitfalls.md`。

## 7. 障碍

- Git Bash 在导出 PNG 时发生一次 `add_item` 崩溃（简报预警过），改用 PowerShell 执行同一 `uv run` 后正常；其余命令 Git Bash 正常。
- MuPDF `unknown keyword: 'Qq'` 警告为扫描 PDF 内容流杂物，图像与编译均正常，可忽略。
- Python 一律 `uv run`；只编译单章；未用裸 python/pip。

## 8. 停点（本批为收尾批）

- **全章 p.378–401 正文已录完**：22-1…22-7 节、ROCKETS 栏目、FOR HOME, DESK, AND LAB（题 1–32）、FURTHER READING。无遗留页。
- 遗留事项（供后续批次）：
  - 28 张 `#todofig`（22-1…22-17、22-18…22-20b、22-21…22-27）待插图批次重绘/裁剪；
  - `#short-problem` 节号（22-1、22-2、22-4、22-5、22-6、22-7）需与书末 ANSWERS TO SHORT PROBLEMS 的答案编号核对（本批未查书末答案页）；
  - 上节第 6 条的 Typst 下标坑建议登记 `pitfalls.md`（并行 agent 共用知识，本批按权限未改该文件）。
