# ch02 插图批次报告 — 第 2 章 6 张照片（p.9–12）

插图员：ch02 插图员（fig-ch02 批次）。范围：Fig. 2-1 … Fig. 2-6，共 6 张，**全部是照片／半色调 → 保留灰度裁剪位图**，不用 CeTZ、不做二值化、不自动描摹、不给照片补画标注。

处理做法：按 `.claude/skills/digitize-book/figures.md` 的照片流程——`render-pages.py` 渲染整页 + 100px 网格 → ViewImage 看整页与网格图定位 → 临时脚本做像素级边界统计并输出局部放大图 → `crop-figure.py` 按 rect 裁剪为灰度 PNG（csGRAY）→ 逐张 ViewImage 核对 → 替换 `ch02.typ` 的 6 处 `#todofig` → 单章编译 → 导出 PNG 逐图核对。

改动文件（均在允许写范围内）：
- `books/pssc-physics-2e/figures/fig2-1.png` … `fig2-6.png`（新建 6 张灰度位图）
- `books/pssc-physics-2e/chapters/ch02.typ`（6 处 `#todofig` → `#fig`，各补 1 行 `// 图来源`）
- `books/pssc-physics-2e/notes/ch02-figures-notes.md`（本报告）
- `build/agents/fig-ch02/` 下临时文件：`pages/`（p0007–p0012 整页 + `*-grid.png` + `zoom-*.png` 局部放大）、`main.typ`、`out.pdf`、`c-*.png`、`edges.py`、`verify-captions.py`

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 `git add/commit/push`。

---

## ① 6 张图各自的印刷页与最终 rect

rect 为 **200 dpi 整页像素坐标** `(x0,y0,x1,y1)`，与 `render-pages.py --dpi 200 --grid 100` 的网格数字、`crop-figure.py --rect` 一致。页码映射由脚本 `SEGMENTS`（印刷页 p.2–302 → PDF 页 +22）自动换算，未手估。

| 图号 | 内容 | 印刷页 | PDF 页 | 最终 rect | 输出 PNG |
|---|---|---|---|---|---|
| 2-1 | 尼亚加拉瀑布（通栏大照片，含虚线旧瀑布轮廓） | p.9 | 31 | `285,990,1609,1843` | 1324×853 |
| 2-2 | 子弹击穿灯泡高速摄影 | p.10 左栏 | 32 | `292,193,925,944` | 633×751 |
| 2-3 | 蜂鸟高速摄影 | p.10 左栏 | 32 | `144,1138,921,1763` | 777×625 |
| 2-4 | 35-mm 电影胶片条（五格跳水画面，带齿孔） | p.11 左栏 | 33 | `247,120,880,1794` | 633×1674 |
| 2-5 | 子弹击穿玩具气球多闪频连续画面 | p.11 右栏 | 33 | `1007,119,1637,1888` | 630×1769 |
| 2-6 | 手持频闪观测盘的人 | p.12 左栏 | 34 | `244,1244,872,1910` | 628×666 |

边界确定依据：先看整页图 + 网格图读大致范围，再用临时脚本 `edges.py` 对渲染页逐行/逐列统计「暗像素比例」与「非白像素比例」，合并成连续段得到照片四边（并读出图注起点作分界校验），再输出 8 张局部放大图（`zoom-*.png`）确认边界性质。首轮候选 rect 曾偏松/偏紧，按像素统计收紧后重裁为表中最终值。

## ② 每张是否核对过裁剪结果

**6 张全部核对过**，且都用 ViewImage 看了最终输出 PNG（不是只看整页图）：确认只剩目标照片、无正文/页眉/图注/相邻照片混入，主体未被切掉，无多余白边，灰度层次连续（csGRAY 未二值化）。

逐张要点：
- **2-1**：瀑布水流、虚线、桥拱与树木完整；照片下边缘处桥拱水平收口是**原书照片自身边界**（`zoom-p9-falls-bottom` 确认），非裁剪所致；四边无白边、无文字。
- **2-2**：灯泡、子弹、灯座碎玻璃完整，深色背景四周干净；首轮 `y1=950` 底部有一丝白边，收紧到 `944` 后消除。
- **2-3**：浅灰背景，暗像素法失效，改用非白像素行分析 + `zoom-p10-hum-top/bottom` 确认上边界 y≈1138、底边 y≈1760、图注 1790 起；首轮 `1150–1790` 曾切掉顶部并碰到图注行，已收紧为 `1138–1763`；蜂鸟翅尖、尾羽、喙完整，底部浅色空白带已消除。
- **2-4**：最上/最下齿孔与五格跳水画面完整，左右齿孔无切边；图注 `2-4 Producing…` 起点 y≈1821，未混入。
- **2-5**：最上格是**被照片上边缘截去上半的半只气球，属原书内容**（`zoom-p11-top` 确认），非裁剪缺陷；末格瘪塌气球完整；图注 `2-5 These pictures…` 起点 y≈1912，未混入。与 2-4 底边不齐平（2-5 更低），按各自边界分别裁剪。
- **2-6**：人、手、黑色频闪盘、金属丝圆圈轨迹完整；头顶纯黑圆顶剪影在原书里印到照片浅灰矩形上边框之外、与框内头发连成一体（`zoom-p12-strobe-top` 确认），属原书内容；首轮 `y0=1251` 把圆顶最上方约 5px 齐平切掉，上移到 `1244` 后圆顶完整保留。

## ③ 图题编号前缀是否已去掉、其余文字与出处是否逐字照录

- **已去掉**：6 处 caption 开头的 `2-1 ` … `2-6 ` 前缀全部删除；`#fig` 组件自动输出 `Fig. 2-1` … `Fig. 2-6`，未在 caption 里重复编号（该处理已登记在 `REVISIONS.md`，本次未改该文件）。
- **其余文字与出处逐字照录**：用 `verify-captions.py` 把每条 `#fig` 的 caption 与紧邻 `// FIG 2-N` 注释里登记的「原书图注全文」去掉 `2-N ` 前缀后做**字符串精确比对**，6/6 完全一致（字符数 461 / 263 / 466 / 591 / 384 / 128）。
- 出处括注全部保留：`(United Press Photo.)`（2-1）、`(Courtesy: Harold E. Edgerton.)`（2-2、2-5）、`(From Crawford H. Greenewalt, "Hummingbirds," American Museum of Natural History.)`（2-3）；2-4、2-6 原书无出处括注，照录无、未添加。
- 6 条 `// FIG 2-N: …` 注释**原样保留**，并各补一行 `// 图来源：扫描裁剪 p.N`（p.9 / p.10 / p.10 / p.11 / p.11 / p.12）。
- `#todofig` 残留 **0**；`// 图来源` 行数 **6**。

## ④ 单章编译结果

- `build/agents/fig-ch02/main.typ` 按任务给定内容建立（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(1)`、`#include "/books/pssc-physics-2e/chapters/ch02.typ"`）。
- 命令：`typst compile build/agents/fig-ch02/main.typ build/agents/fig-ch02/out.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**EXIT=0，stdout / stderr 均为空，无错误、无警告**。共 14 页。
- 导出 PNG：`--ppi 90 --pages 5-12`（另补 13–14 以覆盖位于 page 13 的 Fig. 2-6），逐页 ViewImage 核对：

| 图号 | 成书页 | 核对 |
|---|---|---|
| 2-1 | c-7 | 照片完整，图题 `Fig. 2-1 Niagara Falls … (United Press Photo.)` 正确 |
| 2-2 | c-8 | 照片完整，图题 `Fig. 2-2 This high-speed photograph … (Courtesy: Harold E. Edgerton.)` 正确 |
| 2-3 | c-9 | 照片完整，图题含 `(From Crawford H. Greenewalt, "Hummingbirds," American Museum of Natural History.)` 正确 |
| 2-4 | c-11 | 图号图题正确，见⑤（成书页上下被裁切） |
| 2-5 | c-12 | 图号图题正确（含 `(Courtesy: Harold E. Edgerton.)`），见⑤ |
| 2-6 | c-13 | 照片完整（含头顶圆顶剪影），图题 `Fig. 2-6 Using a hand stroboscope. …` 正确 |

- 无黄色待重绘占位框、无空白框、无重复图号；c-5/c-6/c-10/c-14 为纯正文页，无插图。
- PDF 图像对象数据（`get_image_rects`）：6 张 **sx=sy 全部等比缩放，无拉伸变形**（0.3211 / 0.6717 / 0.5472 / 0.6717 / 0.6749 / 0.6771）。
- 文本层：`Fig. 2-1` … `Fig. 2-6`、`United Press Photo`、`Harold E. Edgerton`、`Hummingbirds` 均可搜到（图题是真文字，不是位图）。`Crawford H. Greenewalt` 未连续命中是排版换行把 `Crawford` 与 `H. Greenewalt` 拆成两行所致，`Greenewalt` 出现 1 次、内容完整。照片本身是位图，「图中文字」一项不适用。

## ⑤ 未完成或障碍

1. **2-4 / 2-5 在成书 PDF 中上下被页面裁切（需主会话处理，本批次未擅自改格式）**：这两张是竖长条（633×1674、630×1769），按任务指定的 `image(..., width: 100%)` 等比放大后高度为 1124.5pt / 1193.9pt，超过 A4 页高 841.89pt，而 `figure` 不跨页，导致图片矩形超出页面：2-4（page 11）`y0=-134 → y1=990 pt`、2-5（page 12）`y0=-169 → y1=1025 pt`，即上下各约 12–13% 落在页外。页面截图 c-11 只显示约 3 格（原 5 格）、c-12 只显示约 8–9 格（原 13 格）。**这不是拉伸变形**（sx=sy 等比），也不是裁剪 PNG 不完整（6 张 PNG 已逐张核对完整，PDF 内嵌图像数据亦完整）。本批次按任务要求统一使用 `#fig("N-M", image(..., width: 100%))[…]` 替换格式，未擅自加 `height` 约束、未改 `common/series.typ`（不在允许写范围内）。建议主会话在整书通读／版式阶段决定处理方式：例如为超高竖图单独改用 `height` 等比约束（宽度不再 100%）、允许 figure 跨页、或拆成多幅并排。
2. **2-6 顶部含约 56px 白色页边**：为完整保留原书中超出照片矩形上边框的黑色圆顶剪影，rect 顶部带入一小段白页边（非正文、非页眉）；c-13 观感可接受。
3. **原书自身边界照录、未修补**：2-1 桥拱在照片底边水平收口、2-5 首格半只气球、2-6 头顶剪影越框，均属原书扫描内容，按「不补画、不臆造」原样保留，未作任何修补或替换。
4. **Git Bash 偶发 `add_item ... failed, errno 1` 挂载错误**：运行 `edges.py` 首轮与一次文本层检查时出现，重跑同一命令即恢复，未影响产物（`ch02-notes.md` 亦记录过此现象）。
5. 其余无遗留：6 张图均已替换、编译通过、逐图核对完成；未发现看不清或无法定位的照片，未用别的图或空白顶替。
