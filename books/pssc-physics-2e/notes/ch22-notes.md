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
