# PSSC Physics（第二版）数字化项目

## 目标

把 PSSC《Physics, Second Edition》（D. C. Heath and Company，© 1965，1967 印次）的扫描 PDF，用 **Typst 源码重新排版**成可检索、可复制、清晰的数字版 PDF，用于普及教育学习。版权已开放，可公开发布（见"版权与发版"）。

- 不是 OCR 后叠一层文字，也不是照着原书版面复刻：正文、公式、表格、插图全部重建。
- **重现内容，不重现版面**：文字、公式、数据、编号、章节结构必须忠实原书；版式一律用现代教材风格（见下节）。
- 原书是双栏、黑白、论文式的排版。数字版**不保留双栏、原页眉样式、密集小字**，也不追求与原书逐页对应。
- **三个分册**：`books/pssc-physics-2e/`（英文数字版，已结案）、`books/pssc-physics-2e-zh-hans/`（简体中文翻译版，2026-12-18 建立、2026-12-21 翻译完成）与 `books/pssc-physics-2e-adapted/`（中文改编版自学教材，独立子项目，自带 `AGENTS.md`/`README.md`/`notes/v1/`，2026-12-21 并入）。中文翻译版以英文数字版源码为底本翻译，约定见该分册 `README.md`；改编版不共用本文件的样式与模板约定，以 `books/pssc-physics-2e-adapted/AGENTS.md` 为准。

## 版式与模板（硬性要求）

- 唯一模板：`@preview/orange-book:0.7.1`（最低 Typst 0.14，本机 0.15.1）。**不使用** `bookly`、`concise-history` 等其它模板。
- 用 orange-book 的 `book()` 彩色章节体系：主色 `main-color`、彩色章首页与章号、Part 分隔页（`supplement-part: "Part"`、`part-style`）、`supplement-chapter: "Chapter"`、`lang: "en"`。
- 现代教材风格：单栏正文、彩色节标题、彩色提示框/栏目框、带底色的习题与答案区、统一的图题与表格配色。
- 所有颜色、字体、组件样式**只在 `common/series.typ` 中定义**（主色等常量集中管理）；章文件里不得硬编码颜色，也不得直接 import 模板。
- 原书的 `FOR HOME, DESK, AND LAB` 等栏目，改用现代教材的"活动／实验提示框"呈现，内容照录。

## Python 一律使用 uv（强制）

**本项目中任何 Python 调用都必须经 `uv`。禁止直接使用 `python`、`python3`、`py`、`pip`、`python -m ...`，也不要手工建 venv/conda。**

- 依赖由根目录 `pyproject.toml` + `uv.lock` 管理，首次或换机用 `uv sync`。
- 运行脚本：`uv run python scripts/render-pages.py ...`，不要写成 `python scripts/...`。
- 一次性临时脚本或未入锁文件的包：`uv run --with pymupdf python ...`（或 `uvx`），不要全局装包。
- 新增依赖用 `uv add <pkg>`，不要 `pip install` / `uv pip install --system`；`pyproject.toml` 与 `uv.lock` 一起入库。
- `justfile`、GitHub Actions、skill 文档里的配方也必须写成 `uv run ...`；CI 用 `astral-sh/setup-uv` 安装 uv。
- 本文档、源码注释、提交说明里给出的命令示例同样遵守本条。

## 目录约定

```
original/                       原书扫描 PDF（只读，不入库、永不发布）
books/pssc-physics-2e/          英文数字版分册（已结案）
  main.typ                      主文件：orange-book show 规则、front matter、目录、#include 各章
  chapters/ch01.typ … ch34.typ  每章一个文件（34 章）
  figures/                      插图：CeTZ 源码（.typ）或清理后的位图
  back-matter/                  Appendix、Index、Answers to Short Problems
  REVISIONS.md                  相对原书的全部改动
  CHECKLIST.md                  逐章核对记录
books/pssc-physics-2e-zh-hans/  简体中文翻译版分册（2026-12-21 翻译完成）
  main.typ / chapters/ / back-matter/
  README.md                     翻译约定、目录结构、构建与版权
  REVISIONS.md                  相对英文版的修订记录
  CHECKLIST.md                  逐章翻译核对记录
books/pssc-physics-2e-adapted/  中文改编版（自学教材，独立子项目）
  README.md / AGENTS.md         改编版自己的约定与构建说明
  notes/v1/                     讲义源码（main.typ、lib.typ、chNN.typ、figures/）
  tools/                        改编版渲染与裁图脚本
  .agents/skills/               改编版工作流 skill
common/
  series.typ                    英文版共用样式与组件（orange-book 配置 + 自定义组件）
  series-zh.typ                 中文版样式封装（复用 series.typ 组件，lang: zh + region: CN）
  TERMINOLOGY.md                英文版用词／符号／单位对照与订正规则（含 OCR 伪影处理）
  TERMINOLOGY-zh.md             中文版译法／术语对照表（先登记再改源码）
scripts/                   辅助脚本（渲染原书页、比对、构建、版面检查）
fonts/                     OFL 字体（不入库，从 OFL 字体项目获取后放入）
build/                     编译产物（不入库）
```

- `.gitignore` 排除 `*.pdf`、`original/`、`build/`、`fonts/`。**只提交源码**；成书 PDF 不入库，通过 GitHub Release 发布。
- 永远不要修改、移动、删除 `original/` 下的文件。

## 原书情况（2026-11-12 核对）

- `original/Physics, 2nd Edition.pdf`：**715 页**，约 218 MB，页面 659×830 pt，FineReader 生成。每页是整页扫描图 **+ 一层 OCR 文字**；PDF 自带 47 条书签（Part／章级，仅可用于定位，不作为结构依据）。
- 结构：4 个 Part（I The Universe／II Optics and Waves／III Mechanics／IV Electricity and Atomic Structure）→ **34 章** → 节（`2-3 Time and Its Sweep` 形式）→ 章末 Problems（其中带 `*` 并标节号的 short problems 有书末答案）；书末 Appendix（Table of Trigonometric Functions、Physical Constants and Conversion Factors、Table of the Elements）、Index、Answers to Short Problems。
- **页码映射（按印刷页码，不要估）**：
  - PDF 1–21：前置页（封面、版权页、Preface、The Development of This Book、Contents，罗马页码 i–xvii）；PDF 22 空白，PDF 23 为 Part I 扉页（原书 p.1，不印页码）。
  - PDF 24–324：**印刷页 = PDF 页 − 22**（p.2–302）。
  - PDF 325–326：**彩色图版插页（18-A … 18-H），不占印刷页码**，位于原书 p.302 与 p.303 之间。
  - PDF 327–710：**印刷页 = PDF 页 − 24**（p.303–686）。
  - PDF 711–715：末尾空白／封底。
  - 映射已写进 `scripts/render-pages.py` 的 `SEGMENTS` 常量（含 `PLATES` 图版页），由脚本按印刷页码自动换算；`--raw` 按 PDF 页序（0 起计）用于前置页与图版插页。
- **OCR 文字层仅用于检索定位，不得作为录入依据**：已见 `SECOND EOITION`、`o f`、`Newton' s`、分数乱码（`'/so` 实为 1/50）、断字连字符（`na-ture`）、页眉混入正文等错误。一律逐页看图录入。
- 内容元素（保留语义，呈现方式由模板决定）：节号 `2-3`、图号 `Fig. 2-1` 与图题（常含照片出处／致谢）、表格、行内与行间公式、页边小节标题、`FOR HOME, DESK, AND LAB` 栏目、带 `*` 的 short problems、脚注。
- 文字与编号：
  - 正文为英文，**照原书拼写与用词**，不现代化、不改写、不统一英美拼写。
  - 编号分隔符是连字符 `-`（`§2-3`、`Fig. 2-1`、`18-A`），**不要改成 `·` 或 `.`**；`series.typ` 的 numbering 函数用 `"-"` 连接。
  - 原书换行造成的断字连字符，录入时还原为完整单词（属排版还原，不算内容改动）；OCR 造成的错字按"改订"流程登记。
  - 单位与符号照原书（cm/sec、newton、Å、cgs 等），不擅自换算成 SI；数学用 Typst 原生公式，单位写成文本。
  - 标点用英文标点，数字小数点用 `.`。

## 技术栈

- **Typst 0.15.1** + `@preview/orange-book:0.7.1`。模板在 `common/series.typ` 中封装为 `series` 函数（内部 `#import "@preview/orange-book:0.7.1": book` + `#show: book.with(...)`，参数 `title`、`subtitle`、`author`、`lang: "en"`、`main-color`、`supplement-part`、`supplement-chapter`、`part-style`、`copyright` 等以模板 0.7.1 为准）；各书 `main.typ` 用 `#import "/common/series.typ": *` 后 `#show: series`，**不得直接 import 模板**。
- 构建：英文版 `just check`（`typst compile books/pssc-physics-2e/main.typ build/pssc-physics-2e.pdf --root . --font-path fonts --ignore-system-fonts`）；中文版 `just check-zh`（同参数，路径换 `books/pssc-physics-2e-zh-hans/` 与 `build/pssc-physics-2e-zh-hans.pdf`）；中文改编版 `just check-adapted`（以 `books/pssc-physics-2e-adapted` 为 Typst 根目录，字体路径 `books/pssc-physics-2e-adapted/fonts`，入口 `notes/v1/main.typ`）；写作时用 `typst watch`。
  导出某几页 PNG 核对：把输出改成 `"build/check-{p}.png"` 并加 `--pages 5-8 --ppi 150`。
- 字体**只用开源免费字体**（OFL）：西文正文 `New Computer Modern`／`Libertinus Serif`，标题与强调用无衬线 OFL 字体，公式 New Computer Modern；**中文分册**正文 `Noto Serif SC`、标题 `Noto Sans SC`（均 OFL）。**禁止** Times New Roman、SimSun、Microsoft YaHei 等商业／系统字体。字体文件在 `fonts/`（不入库），编译必须带 `--font-path fonts --ignore-system-fonts`；英文字体选择集中在 `common/series.typ`，中文字体集中在 `common/series-zh.typ`。
- 公式必须是真正的 Typst 数学（`$ v = s / t $`），不能是图片；单位写成 `"cm/sec"` 文本。
- Python 3.13 + PyMuPDF（`import pymupdf`）渲染原书页，**一律 `uv run`**：
  `uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 9-13`
  按印刷页码渲染到 `build/pages/p0009.png…`（默认 150 dpi）。
- 插图：线条图／示意图／坐标图／受力图／刻度一律用 **CeTZ**（固定 `@preview/cetz:0.4.2`）矢量重绘，图中文字必须是真文字；照片、半色调写实插图、雕版版画（书中大量高速摄影等）用 `scripts/crop-figure.py` 按网格坐标从扫描页裁剪为**灰度 PNG**（保留层次，不做二值化），放 `figures/`，源码注释记录来源印刷页与图号。彩色图版插页（18-A…18-H）同样保留为位图。**不要用自动描摹（vtracer 等）把位图转 SVG**。
- 量坐标：`uv run python scripts/render-pages.py … --dpi 200 --grid 100` 输出带真实坐标网格的页面图，按网格数字读坐标，不要凭缩放显示估。
- 共用组件（已在 `common/series.typ` 实现并编译验证）：
  - `#part("Part I — The Universe")`：模板的 Part 分隔页函数（由 `series.typ` re-export），只在 `main.typ` 里用，每 Part 一次；章文件里不写 Part。
  - `= 章名`（章号自动），`== 节名`（`series.typ` 已把模板默认的 `2.3` 覆盖成原书的 `2-3`），`=== 小标题`（不编号）。
  - `#fig("2-1", 图)[Caption]`：编号插图，第一参数写原书图号；彩色图版用 `#plate("18-A", 图)[Caption]`。**图号由组件自动呈现在图题前（`Fig. 2-1 …`），Caption 不要自带 `2-1 ` 编号前缀**。两者都设了 `numbering: none, outlined: false`——模板的插图目录要求 figure 有 numbering，不能去掉 `outlined: false`，否则编译报错。
  - `#todofig("2-1")[Caption]`：**插图待重绘占位**，保留原书图号与图题，`just todo` 会列为遗留；专门的插图批次再换成 CeTZ 图或裁剪位图。
  - `#plainfig((图, [（第 4 题）]), …)`：不编号小图，可多幅并排。
  - `#fig-canvas(w, h, width: 100%, body)`：**已实现**（`common/series.typ` 封装 cetz 0.4.2）。抽象坐标 `x ∈ [0,w]`、`y ∈ [0,h]`（y 向上），画布按 `width/w` 自动缩放。配套统一样式常量 `fig-ink`、`fig-stroke`、`fig-thin-stroke`、`fig-font-size`；`px-canvas` 是它的别名。用法见 `.claude/skills/digitize-book/figures.md`。
  - 插图批次按章组织：每章一个 `figures/chNN-figures.typ`（内含该章所有 CeTZ 图的 `fig-N-M()` 导出函数），照片另存 `figures/figN-M.png`；章文件顶部 `#import "/books/pssc-physics-2e/figures/chNN-figures.typ": *`。
  - `#exercise("2")[+ …]`：章末习题；`#short-problem("2-3")[…]`：带 `*` 的 short problem；`#answers("2-3")[+ …]`：书末答案。
  - `#sidebar[…]`：彩色栏目框（FOR HOME, DESK, AND LAB 等）；`#unclear[猜测]`：识别不清的字黄底标出；`#dnote[…]`：数字版注（脚注）。
  - `main.typ` 分区：模板 front matter／Contents → `#part(...)` + `#include` 各章 → back matter → Appendix／Index／Answers to Short Problems（这几部分一级标题不编号，照原书写全称）。
- **已知模板限制（不要为此改章文件）**：orange-book 的目录／Part 小目录把层级编号硬编码为 `1.1` 形式，正文节号按原书是 `1-1`；模板还默认给行间公式编号 `(1.1)`，`series.typ` 已关闭。整书通读阶段再决定是否自定义目录。

## 工作流程（每次处理一段内容）

> 核对扫描、改订、整书版面通读、发版的操作经验与判断标准，见 `.claude/skills/digitize-book/`（`SKILL.md` 入口）；配套脚本 `scripts/audit-pdf.py`、`scripts/replace-terms.py`。

1. 用 `uv run python scripts/render-pages.py` 把要处理的原书页渲染成 PNG（150–200 dpi，放到 `build/pages/`），**逐页看图**再录入。不要凭记忆或"常识"补写，也不要复制 OCR 文字层。
2. 按页录入为 Typst：文字、公式、表格逐字核对；识别不清的字写 `#unclear[猜测]` 并在提交说明里列出页码。
3. 在源码中用注释标出原书页码边界：`// p.9`（前置页用 `// p.ix`，图版页用 `// plate 18-A`）。页界落在段落中间时用行内注释 `……measurement and/* p.9 */ calculation……`，不要断行（单独一行的注释会让前后换行变成多余空格）。
4. 插图：先判断能否 CeTZ 重绘；保留原图号、图题、图中标注字母（F、G、O、s、t 等）与照片出处。看不清的刻度值、数字用黄底标出并在源码写 TODO、提交说明列出页码，不得凭常识补。
5. 编译无错误、无警告后，导出对应内容为 PNG，与原书对应页**逐段核对内容**（文字、公式、数字、图中标注），不核对版面。
6. 一次提交一个或几个小节，提交信息写明范围，例如 `PSSC 2e: Ch.2 §§2-3–2-5 Time and Its Sweep (p.9–13)`。

## 质量要求

- 忠实原文第一：不改写、不删节、不擅自"纠正"原书说法；改动只限已登记的项目：
  - 明显印刷错误／原书错误：经项目负责人确认后可改，源码加 `// 原书作 xxx` 注释，并登记 `books/pssc-physics-2e/REVISIONS.md`；
  - OCR 伪影、断字还原、用词／符号／单位：以 `common/TERMINOLOGY.md` 为准（逐条登记"替换／加注／照录／待定"）。表里没有的一律照原书，不得自行现代化；发现新词条先加进该表，确认后再改源码。
  - 改动顺序：**先登记（TERMINOLOGY.md／REVISIONS.md），再改源码**。数字版注只能用脚注并标明"数字版注"。
- 公式必须是真正的 Typst 数学，不能是图片。
- 生成的 PDF 要有书签（Part／Chapter／Section 三级）、可复制英文文本、可搜索；`document(title: …)` 要写明这是数字重排版，不含糊成官方版本。
- 习题答案与习题编号一致，用 label/ref 交叉引用核对；**只有 short problems 有答案**，不要给普通 Problems 编造答案。
- 风格统一：颜色、字体、组件只在 `common/series.typ` 定义。

## 版权与发版

- **版权状态（项目负责人确认，2026-11-12）**：PSSC 后续 College Physics 版本的版权页声明——1960 年第一版、1965 年第二版及 Advanced Topics 中的材料，自 **1970-12-31** 起可供所有出版社用于英文出版；翻译版本自 **1975-12-31** 起开放使用。据此，本书英文数字重排版**无版权风险，可公开发布**；若后续做中文翻译版，同样在开放范围内。此依据由项目负责人提供，不必再逐次做版权审查。
- 仍须标明"**非官方数字重排版**"（避免读者误认为是原出版社的官方版本）：封面与 Release 说明都要写清这一点。原书扫描件本身仍不发布（项目约定，非版权原因）。
- 成书 PDF 由 GitHub Actions 编译并作为 **GitHub Release 附件**发布，PDF 本身不进 git。
- 发版工作流（初始化阶段待实现）：`.github/workflows/release.yml`；Release 说明模板：`.github/release-notes.md`（含上一条的身份说明，不得删除）。
- tag 格式：`<分册>-v<版本>`，例如 `pssc-physics-2e-v0.1.0`。
- 发版前：
  1. `just check` 无错误、无警告；`just todo` 里没有遗留的 `#unclear` 和 TODO；
  2. `books/pssc-physics-2e/REVISIONS.md`、`common/TERMINOLOGY.md` 已更新，与源码一致；
  3. 工作区干净，所有改动已提交。
- 步骤：`just tag 0.1.0`（检查并在本地打 tag，不推送）→ 项目负责人确认 → `git push origin pssc-physics-2e-v0.1.0`。**推送 tag、公开 Release 仍需项目负责人明确同意（发布审批，与版权无关），不得自行 push。**
- 工作流产出：`<分册>-v<版本>.pdf`、`.pdf.sha256`、`-REVISIONS.md`；构建时检查页数、书签、文本层。

## 不要做的事

- 不要把 PDF 或扫描图片原件提交进 git（裁剪重制的插图 PNG 除外）；成书 PDF 只通过 Release 发布，原扫描件永不发布。
- 不要把 OCR 文字层整段复制入库，不要批量 OCR 后不加校对就入库。
- 不要保留原书的双栏论文式版面，也不要为了"像原书"而放弃 orange-book 的彩色章节与现代教材风格。
- 不要为了排版好看而改动原书的章节结构、编号、图号或措辞（版式可以自由，内容不能动）。
- 不要直接使用 `python` / `pip` 命令（一律 uv）。
