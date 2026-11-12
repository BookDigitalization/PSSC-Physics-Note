# 插图重绘批次执行规范（figures/）

PSSC 这本书图极多：线条示意图、坐标图、光路图、波形图、实验装置图，以及大量高速摄影／半色调照片。本文是**插图批次**的操作手册；总规则以 `CLAUDE.md` 为准。2026-11-12 起 `fig-canvas` / `crop-figure.py` 已实现并编译验证。

## 一、先判断：CeTZ 还是位图

- **一律 CeTZ 矢量重绘**：示意图、几何图、坐标图、光路／波形／受力图、刻度、电路图、线条装置图、矢量图。图中文字、数字、字母必须是真文字（`$A$`、`$30 degree$`），不得留在位图里。
- **保留灰度位图**：照片、半色调写实插图、雕版版画（Edgerton 高速摄影、尼亚加拉瀑布、木星照片、法拉第实验室雕版等）、彩色图版插页 18-A…18-G。用 `scripts/crop-figure.py` 从扫描页按坐标裁剪。
- **不要用自动描摹（vtracer 等）把位图转 SVG**，也不要把线条图偷懒裁成位图——`just todo` 清零不等于任务完成，主会话会逐图核对。
- 照片保留灰度层次，**不做二值化**（会毁掉半色调细节）；不要给照片"补画"图中不存在的标注。

## 二、基础设施（已实现，不要另造）

`common/series.typ` 导出：

| 名称 | 用途 |
|---|---|
| `#fig-canvas(w, h, width: 100%, body)` | CeTZ 画布。抽象坐标 `x ∈ [0,w]`、`y ∈ [0,h]`，**y 向上**，按 `width/w` 自动缩放 |
| `#px-canvas` | `fig-canvas` 的别名（旧称），坐标同样用抽象单位，不再要求量原书像素 |
| `fig-ink`、`fig-stroke`、`fig-thin-stroke`、`fig-font-size` | 统一颜色／线宽／字号，**图文件不得另定** |
| `#fig(no, 图)[Caption]` | 编号插图，图号自动呈现在图题前（`Fig. 2-1 …`） |
| `#plate(no, 图)[Caption]` | 彩色图版插页 |

```typst
// figures/ch04-figures.typ —— 每章一个文件，内含该章所有线条图函数
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#let fig-4-1() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((10, 10), (92, 10), stroke: fig-stroke, mark: (end: ">"))   // x 轴，箭头
  line((10, 10), (10, 55), stroke: fig-stroke, mark: (end: ">"))   // y 轴
  for xx in (20, 40, 60, 80) {
    line((xx, 10), (xx, 11.5), stroke: fig-thin-stroke)
    content((xx, 7), text(size: fig-font-size)[#xx])
  }
  line((10, 10), (90, 50), stroke: fig-stroke)
  content((50, 3), text(size: fig-font-size)[Volume (ft³)])
})
```

CeTZ 陷阱：变量名不要叫 `fill`、`stroke`、`line`、`circle`、`arc`、`content`、`group`（会遮住 `cetz.draw` 同名函数）；`mark: (end: ">")` 是已验证可用的箭头写法。

## 三、照片裁剪

1. 先渲染整页并叠网格：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf" 9-11 --dpi 200 --grid 100 --out build/agents/<代号>/pages`。网格图 `*-grid.png` 上标的是**真实像素坐标**。
2. 看图确定每张照片的矩形边界（不要混入正文、页眉、相邻图或图注），必要时放大确认。
3. 裁剪：`uv run python scripts/crop-figure.py "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf" --page 9 --rect 120,300,1700,900 --dpi 200 --out books/pssc-physics-2e/figures/fig2-1.png`
4. 用 ViewImage 看输出 PNG，确认只剩目标照片、没有正文文字，边界没切掉主体。

脚本按印刷页码自动做分段映射（与 `render-pages.py` 的 `SEGMENTS` 一致），输出灰度 PNG。

## 四、章文件替换

把 `#todofig("N-M")[图题]` 换成：

- 线条图：`#fig("N-M", fig-N-M())[图题]`
- 照片：`#fig("N-M", image("/books/pssc-physics-2e/figures/figN-M.png", width: 100%))[图题]`

并在章文件顶部（`#import "/common/series.typ": *` 附近）加：
`#import "/books/pssc-physics-2e/figures/chNN-figures.typ": *`（只有线条图的章才需要）。

- **Caption 不要自带编号前缀**：`fig` 组件已自动输出 `Fig. 2-1`。原书图注若以 `2-1 ` 开头（ch02 的 6 张），替换时去掉该前缀，其余文字逐字照录；这一处理已在 `REVISIONS.md` 登记。
- 保留紧邻的 `// FIG N-M: …` 注释作为来源记录，并补一行 `// 图来源：CeTZ 重绘 / 扫描裁剪 p.N`。
- `#fig` / `#plate` 必须保持 `numbering: none, outlined: false`（组件内已设好），不要自己改。

## 五、编译与自检

- **只编译单章**：`build/agents/<代号>/main.typ` 里 `#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(章号-1)`、`#include "/books/pssc-physics-2e/chapters/chNN.typ"`；命令见 [parallel-brief.md](parallel-brief.md)。模板 front matter 占前 4 页，导出 PNG 用 `--pages 5-12`。
- 必须**无错误、无警告**。若报 `unknown variable`，检查图文件是否被正确 import、函数名是否写成 `fig-N-M`（Typst 标识符允许连字符）。
- 导出 PNG 后**逐图对照原书扫描**：坐标轴方向、刻度数字、曲线走向、箭头方向、图中字母／矢量记号、图注出处。图中文字要能在成书 PDF 的**文本层里搜到**（`pdftotext` 验证），这是"真文字"的硬检查。
- 看不清的刻度值／数字：CeTZ 画布里用 `box(fill: rgb("#ffe58f"), ...)[猜测]` 标黄，并在源码写 `// TODO`、报告里列出页码与依据，**不得凭常识补**。

## 六、分工与报告

- 每个 agent 只写：自己的 `figures/chNN-figures.typ`、自己章号的 `figures/figN-M.png`、自己的 `chapters/chNN.typ`、`notes/chNN-figures-notes.md`、`build/agents/<代号>/` 下的临时文件。
- 不改：`common/` 下任何文件、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、别人的章文件、`original/`。不执行 `git add/commit/push`。
- 报告写：①处理了哪些图号、各自类型与做法；②每张照片的裁剪页码与 rect；③图中看不清／存疑处；④单章编译结果（无错误无警告？）；⑤文本层是否搜得到图中文字；⑥未完成或障碍。
- 主会话最后统一跑 `just check` 与 `just todo`（应清零），并逐图抽查。
