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
