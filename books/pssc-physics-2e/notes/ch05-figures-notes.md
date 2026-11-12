# Ch.5 插图批次报告（第 5 章插图员）

范围：ch05 的 8 张插图（Fig. 5-1 … 5-8），全部线条图／坐标图 → 一律 CeTZ 矢量重绘。
印刷页 p.55–p.59。规范以 `.claude/skills/digitize-book/figures.md` 为准。

看图依据：`uv run python scripts/render-pages.py … 54-59 --dpi 200 --grid 100 --out build/agents/fig-ch05/pages`
得到 6 页整页图 + 100px 网格图；再用 `build/agents/fig-ch05/zoom.py`（500 dpi，8 张）与
`zoom2.py`（400–800 dpi，7 张补裁）按 clip 放大逐字确认刻度、数字、轴标、阴影边界、竖线位置。
所有 200 dpi 整页图、网格图与放大图均用 ViewImage 看过。

改动/新建文件（仅允许范围内）：
- `books/pssc-physics-2e/figures/ch05-figures.typ`（新建，8 个 `fig-5-M()`）
- `books/pssc-physics-2e/chapters/ch05.typ`（8 处 `#todofig`→`#fig`、加图文件 import、补 `// 图来源`）
- `books/pssc-physics-2e/notes/ch05-figures-notes.md`（本报告）
- `build/agents/fig-ch05/` 下临时文件：`pages/`、`zoom/`、`zoom.py`、`zoom2.py`、`probe*.typ`、`main.typ`、`out.pdf`、`out.txt`、`c-*.png`

未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、
其它章文件、`original/`；未执行 git add/commit/push。

---

## ① 8 张图各自做法与读到的刻度／轴标清单

统一：`fig-canvas(w,h,{…})`，x∈[0,w]、y∈[0,h]（y 向上）；坐标轴 `fig-stroke` + `mark:(end:">")`，
刻度短线 `fig-thin-stroke`，文字 `text(size: fig-font-size)[…]`（真文字），阴影 `rgb("#E8E8E8")`，
虚线 `stroke:(paint:fig-ink,dash:"dashed")`。竖排轴标用 `rot(90deg, …)`。

| 图 | 页 | 做法 | 刻度 / 轴标 / 图中文字（逐字） | 阴影·虚线·字母 |
|---|---|---|---|---|
| 5-1 | 55 | 水平 x 轴线（右端箭头）+ 19 条短刻度线 + 4 个向下箭头 + 标签 | 刻度 `−9 −8 −7 −6 −5 −4 −3 −2 −1 0 +1 +2 +3 +4 +5 +6 +7 +8 +9`；轴标 `x`；箭头上方 `$x_3$`→−5、`origin`→0、`$x_1$`→+3、`$x_2$`→+7 | 无阴影 |
| 5-2 | 55 | 双坐标轴 + 竖排轴标 + 一条连续折线（密集 `line` 近似原书光滑曲线） | 纵轴 `Position x (cm)`：`+2.0 +1.0 0.0 −1.0`；横轴 `Time (seconds)`：`1 2 3 4 5 6`；曲线 (0,+1.0)→峰(≈1.5,+2.0)→平台(+0.5)→过 0→(≈4.7,−1.0) | 无阴影、无虚线 |
| 5-3 | 56 | 水平位置刻度线（原书无轴箭头）+ 13 条短刻度线 + 4 组区间竖短线 + 4 个方向箭头 + 两行公式文字 | 刻度 `−6 −5 −4 −3 −2 −1 0 +1 +2 +3 +4 +5 +6`；轴标 `Position x (cm)`；四组两行公式：`$d_1 = (-5)-(-3)$ / $= -2 "cm"$`、`$d_2 = 0-(-2)$ / $= +2 "cm"$`、`$d_3 = 3-1$ / $= +2 "cm"$`、`$d_4 = 4-6$ / $= -2 "cm"$` | 箭头 d₁ 左、d₂ 右、d₃ 右、d₄ 左 |
| 5-4 | 57 | 两个小图各一套坐标轴 + 共用竖排轴标 + 水平粗线 + (a)(b) 标号 | 纵轴 `Velocity (m/sec)`：`+3 +2 +1 0 −1 −2 −3`；横轴 `Time (seconds)`：`1 2 3 4 5 6 7 8`（两图各一） | (a) 水平线 +3、(b) 水平线 −3；无阴影 |
| 5-5 | 57 | 双坐标轴 + 主/中间短刻度 + 阶梯线（9 段 `line`）+ 矩形阴影 + 4 条竖直虚线 + 字母 a–e | 纵轴 `Velocity (mi/hr)`：`0 20 40 60`（中间短刻度 10/30/50）；横轴 `Time (hours)`：`0.00 0.20 0.40 0.60 0.80 1.00 1.20`（中间短刻度 0.10…1.10）；五段 a/b/c/d/e 高度 30/50/25/60/25，区间 0–.10/.10–.40/.40–.50/.50–1.00/1.00–1.10 | 阴影仅 a 段（0.00–0.10, 0–30）；虚线 t=0.40/0.50/1.00/1.10（v=25→0）；字母 `$a$…$e$` |
| 5-6 | 58 | 双坐标轴 + 刻度 + 阶梯线（6 段）+ 图内 Time (sec) | 纵轴 `Velocity (cm/sec)`：`+3 +2 +1 0 −1 −2 −3`；横轴 `Time (sec)`：`1 2 3 4 5 6 7 8 9 10`；+2 段 t=0→2、+3 段 t=2→4、−3 段 t=4→10、右端升回 0 | 无阴影、无虚线（+3 台阶见 ③） |
| 5-7 | 59 | 双坐标轴 + 竖排轴标 + 斜升线+平台 + 梯形阴影 + 细竖线 + 2 条竖直虚线 | 纵轴 `Velocity (mi/hr)`：`0 20 40`；横轴 `Elapsed Time (hours)`：`0.000 0.010 0.020 0.030 0.040`；曲线 (0.000,20)→(0.020,40)→平台 40 到 0.040 | 阴影 0.000–0.020 斜升线下梯形；0.020 细竖线；虚线 0.030 / 0.040 |
| 5-8 | 59 | 同 5-7 坐标系 + 粗斜升线/平台 + 6 级小台阶细线 + 梯形阴影 + 0.020 细竖线 | 纵轴 `Velocity (mi/hr)`：`0 20 40`；横轴 `Time (hours)`：`0.000 0.020 0.040`（仅 3 个数字，0.010/0.030 短刻度无数字） | 阴影 0.000–0.020；6 级台阶；无虚线 |

图题逐字照录（含 `$x$`、问句、`0.000`/`0.020` 等数字），`#fig` 自动输出 `Fig. 5-M` 前缀，
Caption 未自带编号；`// FIG` 注释保留并各补一行 `// 图来源：CeTZ 重绘 p.N`。

## ② 文本层验证结果

`pdftotext -layout build/agents/fig-ch05/out.pdf - | grep …` 全部命中（图中文字是真文字，非位图）：

- 5-1：`−9 … +9` 全部 19 个刻度、`𝑥3 / origin / 𝑥1 / 𝑥2`、`Fig. 5-1`
- 5-2：`Position x (cm)`、`+2.0`、`0.0`、`Time (seconds)`、`Fig. 5-2`
- 5-3：`= −2 cm / = +2 cm / = +2 cm / = −2 cm`、`−6 … +6`、`Position x (cm)`、`Fig. 5-3`
- 5-4：`Velocity (m/sec)`、`Time (seconds)`、`+3/+2/…`、`(a)`、`(b)`、`Fig. 5-4`
- 5-5：`Velocity (mi/hr)`、`Time (hours)`、`0.00 0.20 0.40 0.60 0.80 1.00 1.20`、`Fig. 5-5`
- 5-6：`Velocity (cm/sec)`、`Time (sec)`、`Fig. 5-6`
- 5-7：`Velocity (mi/hr)`、`Elapsed Time (hours)`、`0.000 0.010 0.020 0.030 0.040`、`Fig. 5-7`
- 5-8：`Velocity (mi/hr)`、`Time (hours)`、`0.000 0.020 0.040`、`Fig. 5-8`

## ③ 看不清／存疑处（不得凭常识补）

1. **Fig. 5-6 的 +3 台阶疑点（notes 已登记，重点复核）**：`ch05-notes.md` ③ 记「按 200 dpi 整页图
   读 +3 台阶宽约 1 s（t≈3→4），与正文 `(+3 cm/sec)(2 sec)` 不吻合」。本批次用 500 dpi（`zoom/fig5-6.png`）
   与 700 dpi（`zoom/fig5-6b.png`）clip 放大逐字复核：**+2 段右端上升竖线对齐横轴刻度 2，+3 段右端
   下降到 −3 的长竖线对齐刻度 4，−3 段右端升回 0 的竖线对齐刻度 10**；故 +3 台阶横跨 **t=2→4（宽 2 秒）**，
   与正文一致。处理：**按 700 dpi 放大图照原书画 t=2→4，未凭正文或常识修正/补数据**；notes 的「约 1 s」
   系 200 dpi 整页图误读。最终渲染（c-10）竖线位置与放大图一致。
2. **Fig. 5-4 纵轴单位与 5-6 不一致**：500 dpi / 400 dpi 放大均读作 `Velocity (m/sec)`（括号内单个 `m`，
   无 `c`）；200 dpi 整页图曾读作 `(cm/sec)`（`ch05-notes.md` ⑥ 亦记此疑点）。5-6 放大明确为
   `Velocity (cm/sec)`。处理：**两图各自照放大图照录**（5-4 `m/sec`、5-6 `cm/sec`），未按正文
   `−5 cm/sec` 或常识统一/修正；登记疑点供负责人整书通读裁定（若为原书印刷错误，按 REVISIONS.md 流程处理，
   本批次不改）。
3. **Fig. 5-8 阴影上边界**：400/800 dpi 放大下 0.000–0.020 整体为浅灰到斜升线，阶梯水平段与斜升线
   之间的小三角与大片阴影色差极小，难以绝对判定阴影是「斜升线下的梯形」还是「阶梯下方矩形并集」。
   处理：按 400 dpi 完整图整体观感画成 **0.000–0.020 斜升线下的梯形阴影 + 6 级阶梯细线**（与 5-7 阴影
   区形状一致，体现「与 5-7 对比」）。台阶级数按放大图约 6 级（原书未标级数，属图形近似，不涉及数字/刻度）。
4. **无看不清的数字**：8 张图的刻度数字、轴标、公式在 500–800 dpi 放大下全部看清，
   **未使用黄底 `#unclear` 标注，无 TODO 遗留**。
5. **版式处理（非数据改动，供知悉）**：按 `figures.md`／任务指令，坐标图统一给横轴右端、纵轴上端加方向
   箭头（原书这些坐标轴无箭头）；5-1 保留原书 x 轴箭头；5-3 位置刻度线按原书不加箭头。负号用 ASCII `-`
   以便 `pdftotext` 可搜（原书印刷为长减号 `−`，数字与符号语义未改）。5-2 原书为光滑曲线，用密集折线
   `line(..points)` 近似（见 ⑤ 技术记录）；5-8 台阶级数按图近似。

## ④ 单章编译结果

`build/agents/fig-ch05/main.typ` 按任务给定内容建立（含 `#counter(heading).update(4)`）：
```
#import "/common/series.typ": *
#show: series
#counter(heading).update(4)
#include "/books/pssc-physics-2e/chapters/ch05.typ"
```
命令：`typst compile build/agents/fig-ch05/main.typ build/agents/fig-ch05/out.pdf --root . --font-path fonts --ignore-system-fonts`
→ **无错误、无警告**（stdout/stderr 为空，exit 0）；最终版（修复后重编译）同样通过。
输出 11 页；`--ppi 90 --pages 5-12` 导出 `c-5 … c-11` 共 7 张 PNG，逐图 ViewImage 与原书对照：
坐标轴方向、刻度数值、图线走向、阴影边界、字母位置、图题均核对。
首次渲染发现并修正两处渲染问题：5-2 曲线被 `bezier` 拆成 4 段碎片（改为连续折线）、
5-7/5-8 横轴箭头与 0.040 刻度/虚线重合（横轴右端延到 97）；修正后重新编译、导出、放大复核通过。
另用 `uv run python`（clip 300 dpi）放大渲染输出的 5-2 区域确认曲线连续。

## ⑤ 未完成或障碍

- 无未完成图：8 张图全部 CeTZ 重绘、编译、PNG 对照、文本层验证完成。疑点见 ③，均按放大图/原书处理，
  未擅自改动；建议负责人复核 5-4 单位。
- 技术记录／障碍：
  - Git Bash 偶发 `fatal error - add_item (…PortableGit…, "/", …) failed, errno 1`（fork 失败），重试即成功。
  - PyMuPDF 渲染原书页输出 `MuPDF error: syntax error: unknown keyword: 'Qq'`（扫描 PDF 自带 OCR 文字层
    的语法错误），不影响图像输出。
  - `fonts/` 为空目录，但 `--ignore-system-fonts` 编译仍成功（未报缺字体）。
  - CeTZ 0.4.2：`polygon()` 是「正多边形」签名（首参为 `sides`），任意多边形填充改用
    `line(..points, close: true, fill: …, stroke: none)`；`cetz.draw` 导出的 `rotate` 会遮蔽 Typst 内置
    `rotate`，竖排轴标用模块级 `#let rot = rotate` 别名；`bezier(a,b,c,d)` 四点参数在本版本会画成
    互不相连的碎片，5-2 因此改用密集折线。
  - 图中 CeTZ `mark:(end:">")` 箭头为空心小三角（原书为实心），属样式差异，未改数据。
  - 正文 TABLE 1 在单章输出中跨页（c-8/c-9），属既有章文件表格的分页行为，非插图问题，本批次未改正文。
