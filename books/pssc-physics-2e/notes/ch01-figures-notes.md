# ch01 插图报告 — 7 张照片／写实雕版（灰度裁剪位图）

插图员：第 1 章插图员
章号：1　章文件：`books/pssc-physics-2e/chapters/ch01.typ`
执行规范：`.claude/skills/digitize-book/figures.md`（插图批次，本任务以它为准）；总规则 `CLAUDE.md`
图源：`original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf`（只读，未改）
工具：全部 Python 调用经 `uv run`；渲染/裁剪 PyMuPDF；编译 Typst 0.15.1。

## 做法

7 张全部是照片／写实雕版版画 → 按规范**保留灰度裁剪位图**，不用 CeTZ、不二值化、不自动描摹、不给照片补画标注。

- 渲染：`uv run python scripts/render-pages.py "original/...pdf" 2-6 --dpi 200 --grid 100 --out build/agents/fig-ch01/pages`，得 `p0002..p0006.png` 与 `*-grid.png`（100px 网格、真实像素坐标）。
- 定边界：ViewImage 看整页图与 `*-grid.png`；另写临时脚本 `build/agents/fig-ch01/clip.py` 对 p.3/p.4/p.5 叠加 50px 精细网格 + 红色绝对坐标数字放大复核，读准每条边。
- 裁剪：`uv run python scripts/crop-figure.py ... --page N --rect x0,y0,x1,y1 --dpi 200 --out ...`（csGRAY 灰度）。`--rect` 为 200dpi 整页像素坐标，与网格数字一致。
- **每张裁完均用 ViewImage 看输出**。初版 7 张发现 Fig 1-2 顶部悬挂线圈、Fig 1-3 顶部小玻璃瓶、Fig 1-4 底片上缘略被切，下边界略松；按诊断图坐标**重裁一次**，再逐张 ViewImage 复核通过。

---

## ① 7 张图各自的印刷页与最终 rect

| 图号 | 内容 | 印刷页 | PDF 页 | 最终 rect（200dpi 整页像素 x0,y0,x1,y1） | 输出 PNG（px） |
|---|---|---|---|---|---|
| Fig. 1-1 | 法拉第实验室雕版版画（写实版画，按位图） | p.3 | 25 | `900,190,1690,705` | fig1-1.png 790×515 |
| Fig. 1-2 | 现代物理实验室照片 | p.3 | 25 | `900,965,1690,1530` | fig1-2.png 790×565 |
| Fig. 1-3 | Becquerel 铀盐实验照片 | p.4 | 26 | `250,170,880,615` | fig1-3.png 630×445 |
| Fig. 1-4 | 感光底片曝光照片 | p.4 | 26 | `250,910,880,1380` | fig1-4.png 630×470 |
| Fig. 1-5 | bevatron 加速器照片 | p.5 | 27 | `285,185,1605,1008` | fig1-5.png 1320×823 |
| Fig. 1-6 | 液氢气泡室照片 | p.5 | 27 | `240,1280,880,1900` | fig1-6.png 640×620 |
| Fig. 1-7 | 粒子径迹底片照片 | p.5 | 27 | `1010,1280,1640,1900` | fig1-7.png 630×620 |

印刷页→PDF 页由脚本 `SEGMENTS` 自动换算（p.2–302 = PDF−22）；本段 p.3/4/5 对应 PDF 25/26/27，渲染日志确认。

## ② 每张是否核对过裁剪结果

**7 张全部逐张核对过（初版 1 次 + 重裁后 1 次 ViewImage），最终结论：**

| 图号 | 只剩目标照片 | 主体完整 | 无正文/页眉/图注/相邻照片混入 | 无多余白边 |
|---|---|---|---|---|
| 1-1 | ✓ | 拱顶、书架、人物、地板、右侧桌上仪器全在 | ✓ | ✓ |
| 1-2 | ✓ | 右上悬挂的两个圆环线圈完整、两人/仪器架/地板全在 | ✓ | ✓ |
| 1-3 | ✓ | 顶部小玻璃瓶（瓶身+瓶口）完整、书页/黑感光板/白晶体全在 | ✓ | ✓ |
| 1-4 | ✓ | 黑色底片矩形四边与中央亮斑完整 | ✓ | ✓ |
| 1-5 | ✓ | 厂房钢架、环形磁铁、中央塔架、右侧梯子、地面全在 | ✓（未混入 `1-5` 图注） | ✓ |
| 1-6 | ✓ | 斜梁、金属柜、管线、三脚架、人物、底部台面全在 | ✓（未混入 `1-6` 图注） | ✓ |
| 1-7 | ✓ | 同心圆螺旋径迹、右下角黑色三角形标记完整 | ✓（未混入 `1-7` 图注） | ✓ |

全部输出为灰度 PNG（保留层次），未做二值化、未自动描摹、未补画任何图中标注。

## ③ 图题／出处是否逐字照录

**是，7 条 caption 全部逐字照录、零改动。** 替换用临时脚本 `build/agents/fig-ch01/replace.py`：正则捕获原 `#todofig("1-M")[图题]` 的图题文本，**原样回填**到 `#fig("1-M", image(...))[图题]`，并用 assert 校验恰好 7 处、无 `todofig` 残留。

- 出处逐字照录：1-1 `(From “Life and Letters of Faraday,” by Dr. B. Jones, Longmans, Green.)`；1-5 `(Courtesy: University of California Lawrence Radiation Laboratory.)`；1-2/1-6/1-7 的 `(Fig. 1-1)`、`(Fig. 1-7)`、`(Fig. 1-5)`、`(Fig. 1-5 and 1-6)`、`(Fig. 1-4)` 等交叉引用；弯引号 `“ ”`、弯撇号（Faraday’s、Becquerel’s）、em dash 均照录。
- Caption 不自带图号前缀（`#fig` 自动输出 `Fig. 1-M`）；ch01 原图题本就不带 `1-M ` 前缀，无需删改（与 ch02 的 6 张不同）。
- 紧邻的 `// FIG 1-M: …` 注释**原样保留**，并在其后各补一行 `// 图来源：扫描裁剪 p.N`（共 7 行，p.3/p.4/p.5）。
- **分类差异说明（未改动）**：1-1 的 `// FIG` 注释沿用第一批的「线条图（雕版版画／engraving）」分类；本批次按任务指示与 `figures.md`（雕版版画属写实半色调，保留灰度位图）处理为**位图**。按「保留紧邻的 `// FIG` 注释」要求未改该注释，仅在此说明，供主会话知悉。

## ④ 单章编译结果

- 单章入口 `build/agents/fig-ch01/main.typ`（任务指定 4 行：`#import "/common/series.typ": *` / `#show: series` / `#counter(heading).update(0)` / `#include "/books/pssc-physics-2e/chapters/ch01.typ"`）。
- `typst compile build/agents/fig-ch01/main.typ build/agents/fig-ch01/out.pdf --root . --font-path fonts --ignore-system-fonts` → **exit 0，stdout/stderr 均为空 → 无错误、无警告** ✓（`@preview/orange-book:0.7.1` 已缓存，无需联网）。
- 导出：`typst compile ... "build/agents/fig-ch01/c-{p}.png" --ppi 90 --pages 5-12 --root . --font-path fonts --ignore-system-fonts` → 得 `c-5..c-12` 共 8 页（模板 front matter 占前 4 页）。
- **ViewImage 逐页/逐图核对**：Fig 1-1、1-2 在 c-6，1-3 在 c-7，1-4 在 c-8，1-5 在 c-9，1-6 在 c-10，1-7 在 c-11（c-5 章首页、c-12 为 FURTHER READING，均无插图）。每图：照片显示完整、`Fig. 1-M` 前缀正确（粗体）、图题与出处完整、无拉伸/压扁变形、**无 todofig 黄色占位框或空白框**。✓

## ⑤ 未完成或障碍

1. **无未完成项**：7 张图全部裁剪、核对、替换、编译、导出核对完成。
2. **已知模板限制（CLAUDE.md 已登记，未处理）**：页眉/目录层级编号硬编码为 `1.1`，正文节号为 `1-1`（如 c-8 节标题「1-1 The Tools of Physics」、c-9 页眉「1.1 The Tools of Physics」）。属模板限制，按规则不改章文件、不改 `common/`。
3. **单章排版留白**：7 张图在单章导出中多独占一页、页下留白较多（figure 块不可拆分 + `width: 100%` 浮动所致），属模板浮动行为，非错误；任务范围为插图，未调整模板或 `common/`。
4. **Bash fork 错误**：替换脚本执行时 Git Bash 报 `add_item ... failed` fork 错误（第一批 `ch01-notes.md` 亦记录）；该步与后续 typst 编译/导出改用 **PowerShell** 正常。渲染与裁剪的 `uv run` 在 Bash 下均成功。所有 Python 调用经 `uv run`，未用裸 python/pip。
5. **MuPDF 无害告警**：诊断脚本 `clip.py` 首次运行打印大量 `MuPDF error: syntax error: unknown keyword: 'Qq'`（原扫描 PDF 的 OCR 内容流含非法 token，页面重绘时触发）；已加 `pymupdf.TOOLS.mupdf_display_errors(False)`（与 `crop-figure.py`/`render-pages.py` 一致）抑制后重跑，图像正常，不影响任何裁剪结果。
6. 1-1 的 `// FIG` 注释分类差异见 ③，未擅自改动。

## 改动文件清单

- 新增：`books/pssc-physics-2e/figures/fig1-1.png` … `fig1-7.png`
- 修改：`books/pssc-physics-2e/chapters/ch01.typ`（7 处 `#todofig`→`#fig` + 7 行 `// 图来源`）
- 新增：`books/pssc-physics-2e/notes/ch01-figures-notes.md`（本报告）
- 临时（均在 `build/agents/fig-ch01/`）：`pages/*.png`、`d3/d4/d5a/d5b.png`、`clip.py`、`replace.py`、`main.typ`、`out.pdf`、`c-5..c-12.png`
- **未改**：`common/`、书 `main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、他人章文件、`original/`；未执行 `git add/commit/push`；未编译整书、未写 `build/pssc-physics-2e.pdf`。
