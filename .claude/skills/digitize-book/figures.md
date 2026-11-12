# 插图重绘细则（figures/）

PSSC 这本书图极多：线条示意图、坐标图、光路图、波形图、实验装置图，以及大量高速摄影／半色调照片。本文只写插图特有的做法；规则以 `CLAUDE.md` 为准。

## 一、录入前先读

1. `CLAUDE.md`（"工作流程""质量要求"）、`common/TERMINOLOGY.md`、`common/series.typ` 的组件（`fig`、`plate`、`todofig`、`plainfig`、`unclear`、`sidebar`）。`px-canvas` 尚未实现，接入 CeTZ 前不要调用。
2. 版式参考：`books/pssc-physics-2e/main.typ` 与已有章文件。**数字版是单栏现代教材版式**，不要按原书双栏给图定尺寸。

## 二、判断：重绘还是保留位图

- 一律 **CeTZ 矢量重绘**：示意图、几何图、坐标图、光路／波形／受力图、刻度、电路图、线条装置图。图中文字、数字、字母必须是真文字（`$A$`、`$30°$`），不得留在位图里。
- 保留位图：照片、半色调写实插画（Edgerton 高速摄影、星系照片、器械照片）、彩色图版插页 18-A…18-G。用原扫描裁剪 + 去底色／二值化 PNG，放 `figures/`，源码注释记来源印刷页与图号。
- **不要用自动描摹（vtracer 等）把位图转 SVG**：原扫描精度低，描摹不会增加细节，还会把图中的字弄错。
- 需要在照片上加文字标注时，用 `--blank` 涂掉原有文字再用 CeTZ 补。

## 三、取坐标

- 渲染页面：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf" 9-13 --dpi 200 --grid 100 --out build/pages/<代号>`；网格图 `*-grid.png` 上标的是**真实像素坐标**，按数字读，不要凭显示缩小的图估。
- 单幅图读坐标：用 PyMuPDF 按 clip 区域放大渲染（经 `uv run`），dpi 与整页渲染一致；网格数字就是整页坐标，不用换算。
- 页面尺寸：原 PDF 页 659×830 pt，200 dpi 下约 1831×2308 px；换算写在脚本里，别手算。
- 原图是印刷品，不必描到像素级一致，**但拓扑、比例、标注位置要对**：点的相对位置、交点、平行／垂直、虚实线、箭头方向、字母位置。原图里量不出的关系按物理含义画（如抛物线画成对称），不要照抄印刷歪斜。

## 四、画

- 每幅图一个文件 `figures/fig2-1.typ`（按图号），导出 `fig-2-1(width: …)`；同页几幅小图可放同一文件。文件头注释写：图号、原书印刷页码、读坐标时的 dpi。
- `#px-canvas(w, h, origin: …, width: …, (p, u) => { import cetz.draw: *; … })`：**尚未实现**，坐标设计是直接用原书页面像素坐标（y 向下），`origin` 取图左下角的页面坐标。插图批次统一 cetz 版本后由主会话接入 `common/series.typ`，届时再开放给章文件使用。
- 正文录入批次先用 `#todofig("2-1")[原书图题照录]` 占位并登记图号／页码／类型；`fig`/`plate` 必须保持 `numbering: none, outlined: false`，否则模板的插图目录会编译报错。
- 章文件里 `#fig("2-1", fig-2-1())[Caption]`；**第一个参数写原书图号，与自动编号不一致会编译报错**。彩色图版用 `#plate("18-A", ...)`；习题里无编号小图用 `#plainfig(...)`。
- CeTZ 陷阱：自己的变量／参数不要叫 `fill`、`stroke`、`line`、`circle`、`arc`、`content`、`group`（会遮住 `cetz.draw` 同名函数）；点线样式别叫 `dot`（遮住数学里的 `dot`）。
- 图里看不清的刻度值、数字：用 `#unclear[猜测]`；在 CeTZ 画布里黄底要自己画 `box(fill: rgb("#ffe58f"), …)`，并在源码写 TODO、提交说明列页码，**不得凭常识补**。
- 图注（Caption）照原书，含 `(Courtesy: …)`、`(From …)` 等出处一律保留；图号 `Fig. 2-1` 的呈现由模板统一，正文引用照原书。

## 五、编译与自检

- 不要编译整本书（别人的章还没写完）。各自建 `build/solo-<代号>/main.typ` 单独编译，命令见 [parallel-brief.md](parallel-brief.md)。输出必须**无错误、无警告**。
- 导出 PNG 后逐页看图，与原书对应页对照：图元素齐全、字母位置对、没有线条错乱或标注压线；**每幅图都要核对**。
- `just todo` 会扫 `figures/*.typ` 里的 TODO/`unclear`。

## 六、分工与备忘

- 只写分给你的文件（章文件、`figures/` 里以你的代号开头的文件、自己的备忘），**不要改别人的文件，不要 git add / commit**，不要改 `main.typ`、`CHECKLIST.md`、`REVISIONS.md`。
- 备忘里写：看不清的字／数字、疑似原书错误（照录，附依据）、新发现的表外写法、哪些图只按物理关系重建、编译情况与未解决问题。
- 完成后回报：写了哪些文件、页范围是否录全、做了哪些图、编译是否无错误无警告、没把握的地方。
