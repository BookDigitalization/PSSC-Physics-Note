# ch18 彩色图版插页（18-A … 18-H）录入报告

插图员：第 18 章彩色图版插页录入员
章文件：`books/pssc-physics-2e/chapters/ch18.typ`
图源：`original/Physics, 2nd Edition.pdf`（只读，未改）
执行规范：`CLAUDE.md`、`.claude/skills/digitize-book/figures.md`、`pitfalls.md`；本任务特别要求保留彩色。
工具：一律 `uv run`（PyMuPDF 渲染/裁剪、PIL 微调），Typst 0.15.1 编译。

## 一、定位与页码映射（重要）

- 图版插页位于 PDF 页序 325、326（1 起计，0 起计 raw 索引 324、325），不占印刷页码，夹在印刷 p.302（PDF 324）与 p.303（PDF 327）之间。
- **任务文本写「A–D 在 p.325、E–H 在 p.326，两页各 4 幅」，与扫描实物不符**：逐页 ViewImage 核实，实际为 **PDF 325 含 18-A…18-F 共 6 幅；PDF 326 含 18-G、18-H 共 2 幅**（`render-pages.py` 日志亦标注 PDF 325→plate 18-A、PDF 326→plate 18-G）。本报告按扫描实物裁切，总数仍为 8 幅，图号 A…H 齐全、顺序正确。
- 任务给出的命令 `render-pages.py ... 325-326`（不带 `--raw`）经实测渲染出的是 PDF 349/350，即**印刷 p.325/326 的第 19 章正文**（ViewImage 确认为 TABLE 2、Inertial Mass、19-9 照片），不是图版。故改用 `render-pages.py ... 324-325 --raw` 得到真正的两页图版插页（`raw-0324.png`、`raw-0325.png`），已逐页看图确认。

## 二、裁剪坐标与尺寸

坐标均为 **200 dpi 整页像素 (x0,y0,x1,y1)**，左上原点。用 `--grid 100` 网格图粗定位，再对每个区域叠 50/25/20 px 细网格（临时脚本 `build/agents/plates-18/grid_crop.py`）放大读准四边；OCR 仅用于定位，不作为图像内容依据。

裁剪方式为 **PyMuPDF 直接彩色渲染**（`colorspace=pymupdf.csRGB`，`clip` 为换算后的 PDF point），未灰度化、未二值化、未自动描摹；临时脚本 `build/agents/plates-18/crop_color.py`。输出 `books/pssc-physics-2e/figures/plate18-{A..H}.png`，均为 **RGB 真彩色 PNG**。

| 图版 | 内容 | PDF 页 | 最终 rect（200dpi 像素） | 输出 PNG 尺寸 |
|---|---|---|---|---|
| 18-A | 白光双缝干涉彩色条纹（黄绿白竖纹） | 325 | `300,104,902,301` | 602×197 |
| 18-B | 红 + 蓝紫双缝干涉条纹（上红下紫两条） | 325 | `300,443,902,868` | 602×425 |
| 18-C | 白光单缝衍射彩色条纹（暗底+彩色中央） | 325 | `1000,100,1602,256` | 602×156 |
| 18-D | 红光单缝衍射条纹（红色条带） | 325 | `1000,440,1602,582` | 602×142 |
| 18-E | 白光薄膜干涉（圆形彩色图，黑底） | 325 | `300,1038,902,1652` | 602×614 |
| 18-F | 红光肥皂膜干涉（上下两幅红色圆形图） | 325 | `1000,800,1602,2010` | 602×1210 |
| 18-G | 空气楔单色光干涉（绿色楔形照片） | 326 | `200,100,1145,512` | 945×412 |
| 18-H | 白光衍射条纹合成（顶/底 A、B 标记 + 红绿蓝白四条） | 326 | `985,585,1670,1642` | 685×1057 |

### 裁剪中的两次修正（如实记录）

1. 初版按 100px 网格估读，18-D 下边界取到 y=657，把下方图题文字 "18-D With the same setup…" 裁进图内；细网格复核后条带实际下边为 y≈580、图题从 y≈600 起，改为 y1=582。
2. 同批复核还发现：18-B 紫带底边（初值 828 → 实际 865）、18-E 黑底矩形底边（1617 → 1650）、18-F 下幅照片底边（1908 → 2005）、18-H 顶/底 A、B 字母被切（y0 625→585、y1 1635→1642）均按细网格读数修正。全部重裁后再逐张 ViewImage 复核通过。

### 关于「含图题文字」的处理（与任务字面要求的偏差，请主会话知悉）

任务要求裁剪框「含图题文字」。实际版面中 **18-F 的两幅照片在右栏，而其 "18-F …" 图题在左栏（18-E 图题之下）**，单个矩形无法在不混入相邻图版的前提下同时框住照片与图题；且 18-A…E、G、H 的印刷图题被裁进图内后会与 Typst `#plate(...)[图题]` 的输出重复显示。

因此按项目既有约定（`figures/fig1-1.png` + `ch01.typ` 第 25 行：位图仅含 image，图题由 `#fig(...)[...]` 给出）处理：**8 张 PNG 只含彩色图像本体，图题由 `#plate(...)[原图题全文]` 逐字给出**。成书导出核对确认每幅的 "Plate 18-X …" 图题完整、颜色保留、无重复文字。此偏差仅涉及裁剪框是否含印刷图题文字，图题内容本身一字未改。

## 三、逐图核对结论

**8 张裁剪 PNG 全部逐张 ViewImage 核对（初裁 1 次 + 修正后重裁 1 次），结论：全部只剩目标图像、主体完整、无相邻图版/图题文字/正文混入、无明显多余白边、颜色为彩色。**

| 图版 | 只剩目标图 | 主体完整 | 无相邻图/图题/正文混入 | 彩色保留 |
|---|---|---|---|---|
| A | ✓ | 黄绿白竖纹完整 | ✓ | ✓ |
| B | ✓ | 红、紫两条条带均完整 | ✓ | ✓ |
| C | ✓ | 暗底与彩色中央条纹完整 | ✓ | ✓ |
| D | ✓ | 红色条带完整（已去掉图题） | ✓ | ✓ |
| E | ✓ | 圆形干涉图与黑底四边完整 | ✓ | ✓ |
| F | ✓ | 上下两幅红色圆图均完整 | ✓ | ✓ |
| G | ✓ | 绿色楔形照片四边完整 | ✓ | ✓ |
| H | ✓ | 顶/底 A、B 标记与四条彩色条纹完整 | ✓ | ✓ |

**成书导出逐页核对**：单章 PDF 共 24 页（模板 front matter 占前 4 页），8 幅图版出现在 p.7(A)、p.10(B)、p.11(C、D 两幅)、p.15(E)、p.16(F)、p.17(G)、p.20(H)，顺序为 A→B→C→D→E→F→G→H。逐页 ViewImage 确认：彩色图片完整显示、未变灰、未变形、未被裁切/出界；"Plate 18-X …" 图题完整；对应位置无 `#todofig` 黄色占位框或空白框。F、H 按项目约定用 `height: 20cm` 等比缩放（ch02 的竖图先例），未超 A4 页高。

## 四、图题照录与源码改动

- 8 条 `#todofig("18-X")[图题]` 的 caption 由脚本 `build/agents/plates-18/replace.py` 正则捕获后**原样回填**到 `#plate("18-X", image(...))[图题]`，零改写；$lambda/4$ 等 Typst 数学保持原样。
- 每处紧邻的 `// FIG 18-X: …` 来源注释**原样保留**，其后各补一行 `// 图来源：PDF p.325/326 彩色裁剪（保留彩色，未灰度化/二值化）`。
- `ch18.typ` 的 diff 仅 8 处替换 + 8 行来源注释（24 行变更），未改动其它内容；其余 `#todofig`（18-1…18-23 非图版插图）仍在，属其它批次范围，未处理。

## 五、单章编译结果

- 入口 `build/agents/plates-18/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(17)` / `#include "/books/pssc-physics-2e/chapters/ch18.typ"`。
- `typst compile build/agents/plates-18/main.typ build/agents/plates-18/out.pdf --root . --font-path fonts --ignore-system-fonts` → **exit 0，stdout/stderr 均为空：无错误、无警告**。`@preview/orange-book:0.7.1` 与 cetz 已缓存，未联网。
- PNG 导出：`typst compile ... "build/agents/plates-18/c-{p}.png" --ppi 90 --pages 全页 --root . --font-path fonts --ignore-system-fonts` → exit 0，24 页。

## 六、障碍与说明

1. **页码映射陷阱**：任务给出的不带 `--raw` 命令渲染到的是第 19 章正文而非图版；已通过 `--raw 324-325` 纠正并逐页看图确认。若主会话复现，请用 `--raw`。
2. **图版分布与任务文本不符**：实际 PDF 325 为 6 幅、326 为 2 幅（非各 4 幅），已按实物处理，不影响 A…H 齐全与顺序。
3. **裁剪框「含图题文字」未照字面执行**：原因与处理见第二节，请主会话确认这一取舍；如需改为图内含印刷图题，可重裁（但 18-F 跨栏问题仍在，且会与 Typst 图题重复）。
4. **Git Bash `add_item` 崩溃**：`--grid` 渲染时 Git Bash 报 `fatal error - add_item ... failed`（pitfalls.md 已登记），改用 PowerShell 跑同一条 `uv run` / `typst compile` 正常，未影响文件。
5. **MuPDF 告警**：原扫描 PDF 内容流含非法 token，渲染时可能打印 `unknown keyword: 'Qq'`；脚本已设 `pymupdf.TOOLS.mupdf_display_errors(False)` 抑制，图像正常。
6. **颜色处理**：全程 `csRGB` 渲染、`RGB` 保存，未调用 `crop-figure.py`（该脚本固定 `csGRAY`，会把彩色图版变灰，故按任务要求另写彩色裁剪脚本）。

## 改动文件清单

- 新增：`books/pssc-physics-2e/figures/plate18-A.png` … `plate18-H.png`（8 张 RGB 彩色 PNG）
- 修改：`books/pssc-physics-2e/chapters/ch18.typ`（仅 8 处 todofig→plate + 8 行来源注释）
- 新增：`books/pssc-physics-2e/notes/ch18-figures-notes.md`（本报告）
- 临时（均在 `build/agents/plates-18/`）：`pages-raw/`、`pages-grid/`、`pages-literal/`、`g*-*.png`、`f-*.png`、`grid_crop.py`、`crop_color.py`、`replace.py`、`main.typ`、`out.pdf`、`c-*.png`
- **未改**：`common/`、`main.typ`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、他人章文件、`original/`；未执行 `git add/commit/push`；未编译整书、未写 `build/pssc-physics-2e.pdf`。

---

# ch18 其余 23 幅插图（18-1 … 18-23）重绘/裁剪与核对报告

插图员：第 18 章插图重绘员（fig18c）
日期：2026-11-18
范围：`ch18.typ` 中 23 处 `#todofig`（不含 8 幅 `#plate` 图版，图版调用与 plate18-*.png 一律未动）。

## 〇、接手时的状态与一处必要修复

接手时工作树里 23 处 `#todofig` 已被替换为 `#fig(...)`、`ch18-figures.typ` 已建、4 张照片 PNG 已裁；但尚未编译验证、无本批报告。核对发现 `ch18-figures.typ` 的 `res-panel`（Fig. 18-14 用）函数体漏写 `import cetz.draw: *`，导致 `circle(radius: 1.2)` 解析到 Typst 内置 `circle` 而报 `expected length or auto, found float`，编译失败。**本批补上两行 import**（`import "@preview/cetz:0.4.2" as cetz` 与 `import cetz.draw: *`）后编译通过。其余图函数与章文件替换逐字核对，无改写。

## 一、图号、类型与做法

- **CeTZ 矢量重绘（19 幅）**：18-1（两点光源 d/L/screen）、18-2（Young 装置：white light/barrier/S/S1/S2/screen + 波前弧）、18-3（波纹干涉：source/barrier/S1/S2/screen + light/dark/central maximum）、18-4（源远、近平行光到 slits）、18-6（直灯丝源 S/双缝/人眼）、18-8（点源 A/B/C、宽 w、center line、近平行光线、θ、to P）、18-9（sinθ=λ/w、λ 与 1/2λ、outer/first pair）、18-10（sinθ=2λ/w、4 区间、2λ/λ/1/2λ）、18-11（sinθ=3λ/2w、3/2λ/λ/1/2λ）、18-12（sinc² 单缝衍射强度曲线）、18-14（分辨率两面板 (a)/(b)、S1/S2/pinhole/I1/I2）、18-16/17/18/19（薄膜反射光 1、2，膜厚 λ、λ/4、λ/2）、18-20/21（透射光 a 与两次反射光 b）、18-22（Problem 6：光源/单缝/60 cm/虚像/玻璃板/眼）、18-23（Problem 12：光斜穿单缝、less than 90°/眼）。图中文字、字母、数字、分数一律真文字；样式只用 `common/series.typ` 导出的 `fig-canvas`/`fig-ink`/`fig-stroke`/`fig-thin-stroke`/`fig-font-size`。
- **灰度位图裁剪（4 幅）**：18-5、18-7、18-13、18-15，均存 `figures/fig18-*.png`，灰度、未二值化。

## 二、照片裁剪页码与 rect（200 dpi 整页像素）

| 图号 | 内容 | 印刷页 | rect (@200dpi) |
|---|---|---|---|
| 18-5 | 红光双缝竖条纹 | p.300 | `246,1774,879,1946` |
| 18-7 | 波纹槽两幅（上衍射/下点源干涉） | p.302 | `980,195,1615,1248` |
| 18-13 | 双宽缝干涉/衍射条纹 | p.305 | `1014,646,1641,832` |
| 18-15 | 三张竖排透镜衍射图样（分辨率递增） | p.307 | `248,621,880,1859` |

## 三、逐图核对结论

- 19 幅 CeTZ 图逐一与扫描页对照（渲染 PNG 与原书 p.296–p.313）：点源/光路/薄膜光线方向、A/B/C、w、θ、λ、1/2λ、1/4λ、3/2λ、2λ、区间 1/2/3/4、central maximum、light/dark 等标注齐全、走向正确；sinc² 曲线中央主极大＋递减旁极大正确；18-14 两面板 (a) 可分辨/(b) 重叠不可分辨正确。未见出界、断裂、文字缺失或遮挡。
- 18-8 的 θ 弧线与 θ 字符相对位置略分离（字符在虚线顶端、弧线在下方），属示意重绘的轻微位置差，标注本身齐全、内容无误，不影响核对。
- 4 张裁剪 PNG 逐张 ViewImage：只剩目标图像，主体完整，无正文/图号/图注/相邻图混入，灰度层次保留。
- **看不清的数字：本次 23 幅中无**，无需 `#unclear`，无凭常识补数。

## 四、单章编译结果

- 入口 `build/agents/fig18c/main.typ`：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(17)` / `#include ".../ch18.typ"`。
- `typst compile build/agents/fig18c/main.typ build/agents/fig18c/out.pdf --root . --font-path fonts --ignore-system-fonts` → **exit 0，stdout/stderr 均为空：无错误、无警告**。
- PNG 导出 `c-{p}.png`（ppi 110，34 页）exit 0。图分布：18-1 p6、18-2 p7、18-3 p8、18-4 p10、18-5 p12、18-6 p13、18-7 p15、18-8 p16、18-9/18-10/18-11 p17-18、18-12 p19、18-13/18-14 p20-21、18-15 p22、18-16/18-17 p26、18-18/18-19 p27、18-20 p28、18-21 p29、18-22/18-23 p32；8 幅图版位置与上一批报告一致、未受影响。

## 五、文本层（真文字）硬检查

对整章 PDF 文本层搜索图内标注：`white light`、`barrier`、`screen`、`central maximum`、`point sources`、`pinhole`、`to P`、`center line`、`straight filament source`、`glass plate`、`virtual image of slit`、`light source`、`less than` —— **全部命中**，确认为真文字而非位图。图中数学标注（λ、θ、分数）为 Typst 数学排版。

## 六、障碍与说明

1. `res-panel` 漏 import 的编译错误已修复（见〇节），已记于此供主会话知悉；修复只涉及 `ch18-figures.typ` 加两行 import，不改任何图内容或文案。
2. Git Bash 再次出现 `fatal error - add_item ... failed`（运行 locate 脚本时），按 `pitfalls.md` 改 PowerShell 跑同一条 `uv run` 正常，文件未受影响；`typst compile` 已在 PowerShell 下完成。
3. 全程未改 `common/`、`main.typ`、其它章文件、`original/`；未执行 `git add/commit/push`；未编译整书、未写 `build/pssc-physics-2e.pdf`。

## 改动文件清单（本批）

- 修改：`books/pssc-physics-2e/chapters/ch18.typ`（23 处 todofig→fig，上一批已完成，本批核对确认），`books/pssc-physics-2e/figures/ch18-figures.typ`（补 `res-panel` 两行 import）。
- 核对（未再改动）：`figures/fig18-5.png`、`fig18-7.png`、`fig18-13.png`、`fig18-15.png`。
- 临时（均在 `build/agents/fig18c/`）：`main.typ`、`out.pdf`、`c-*.png`、`pages/`（p.296–304 扫描）、`locate.py`、`locate2.py`。
- 本追加段落：本文件。
