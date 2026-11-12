# 并行录入 / 独立核对：给子 agent 的通用简报

主会话派 agent 时，在任务里写清**章号、文件、印刷页范围、节分界**，并让 agent 先读本文。本文把 PSSC 录入的坑固定下来。

## 一、先读

1. `CLAUDE.md`（质量要求、编号、orange-book 版式、插图规则、**Python 一律 uv**、不要做的事）。
2. `.claude/skills/digitize-book/SKILL.md`、`verify-scans.md`、`pitfalls.md`；图多的段另读 `figures.md`。
3. `common/TERMINOLOGY.md`：已登记的处理方式**一开始就照着写**；表里没有的一律照原书，别自行现代化；发现新写法记在报告里。
4. `books/pssc-physics-2e/CHAPTERS.md`：章号／印刷页范围／Part 归属；章标题以扫描章首页为准。
5. 样板：`books/pssc-physics-2e/chapters/` 已有章文件、`common/series.typ`（可用组件）。

## 二、组件与写法（已编译验证）

- 章 `= 章名`（章号自动）；节 `== 节名`（`series.typ` 已把模板默认 `2.3` 覆盖成原书 `2-3`，**节标题里不要再手写节号**）；`=== 小标题`（已配置为不编号、不进目录与书签）。强调写法：原书斜体用 `_…_`，粗体用 `*…*`；第一批各章口径不一，已登记 `common/TERMINOLOGY.md` 待定表，整书统一前不要自行批量替换。
- **`#include` 不继承 `main.typ` 的通配导入**：每个章文件开头必须自带 `#import "/common/series.typ": *`（可放在 `= 章名` 之后），否则报 `unknown variable: todofig`。第一批 6 个 agent 都踩过这个坑。
- `#part(...)` 只在 `main.typ` 用，由主会话统一写，章文件不要写 Part。
- 编号一律连字符 `-`：节 `2-3`、图 `Fig. 2-1`、图版 `18-A`。**不要写 `·`**。
- **正文录入批次不重绘图**：遇到图一律写 `#todofig("2-1")[原书图题照录]` 占位，并在紧邻的注释里登记 `// FIG 2-1: 类型（照片／线条图／图版）、印刷页、图题全文`。图题里的 `(Courtesy: …)`、`(United Press Photo.)` 等出处必须照录。`just todo` 会列出所有 todofig。
  **第一批 ch01–ch06 的 46 张图已在插图批次完成（2026-11-12）**：29 张 CeTZ 重绘、17 张灰度裁剪位图，做法见 `figures.md`；后续章仍按"占位 → 插图批次替换"推进。
  正式写法：`#fig("2-1", fig-2-1())[图题]`（CeTZ）或 `#fig("2-1", image("/books/.../figures/fig2-1.png", width: 100%))[图题]`（照片）。`#fig` **自动输出 `Fig. 2-1` 前缀**，Caption 不要自带编号；组件内已设好 `outlined: false`，不要改。`fig-canvas` / `px-canvas` 已实现（cetz 0.4.2），CeTZ 图统一用 `common/series.typ` 的样式常量，不要另定颜色线宽。
- 习题 `#exercise("2")[+ …]`；带 `*` 的 short problem `#short-problem("2-3")[…]`；书末答案 `#answers("2-3")[+ …]`。**只有 short problems 有答案**。
- 栏目（FOR HOME, DESK, AND LAB 等）用 `#sidebar[…]`；看不清的字 `#unclear[猜测]`；数字版注 `#dnote[…]`。
- 公式用 Typst 原生数学，单位写文本 `"cm/sec"`；不要按 SI 改写原书单位。常见坑：`(a+b)h/2` 会被解析成 `(a+b)·(h/2)`，要写 `((a+b)h)/2`；负分数 `-frac(1,2)`；`#h(…)` 后紧跟 `(` 会被当函数参数，写 `\(`。行间公式默认不编号（`series.typ` 已关闭模板编号）。
- 标点用英文标点；**断字连字符还原成完整词**（排版还原，不算改内容）；OCR 伪影按 TERMINOLOGY 处理。
- 页界：`// p.N` 单独一行（段落之间）或 `/* p.N */` 行内（段落中间，别断行），标在**该印刷页内容开始处**；彩色图版页写 `// plate 18-A`。
- 已知模板限制：目录与 Part 小目录的层级编号硬编码 `1.1`，正文节号是 `1-1`。**不要为统一它去改章文件或 `common/`。**

## 三、渲染扫描与自检

- **页码映射由脚本处理**：PDF 24–324 → p.2–302（−22），PDF 325–326 为无页码彩色图版，PDF 327–710 → p.303–686（−24）。命令：
  `uv run python scripts/render-pages.py "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf" 9-13 --dpi 200 --out build/pages/<代号>`
  输出目录、临时脚本、solo 编译文件都放自己的子目录（`build/agents/<代号>/`），不要用共享根目录。
- **逐页看图再录入，绝不复制 OCR 文字层**。200–220 dpi 整页图可读；看不清时用 PyMuPDF `clip` 局部放大到 300–500 dpi（经 `uv run`，脚本写自己的目录）。注意双栏阅读顺序、章首页右半的大章号／章名、分数／指数、正负号、单位、图注出处、题号。
- **只录任务指定的印刷页段**，不要自行扩大范围，也不要跳过某页去写后面的内容。没看完的页在报告里如实列出，绝不臆造。
- 用书末 `ANSWERS TO SHORT PROBLEMS`（p.679 起，只覆盖带 `*` 的题）反推模糊数字最可靠；普通 Problems 没答案，CHECKLIST 里单列。疑似原书自身错误**照录**，报告里列出（页码、原文、疑点）。
- **只编译单章，不要编译整书**。自己建 `build/agents/<代号>/main.typ`：
  ```
  #import "/common/series.typ": *
  #show: series
  #counter(heading).update(章号-1)
  #include "/books/pssc-physics-2e/chapters/chNN.typ"
  ```
  编译：`typst compile build/agents/<代号>/main.typ build/agents/<代号>/out.pdf --root . --font-path fonts --ignore-system-fonts`；导出 PNG 加 `"build/agents/<代号>/c-{p}.png" --ppi 80 --pages 5-12`（模板 front matter 占前 4 页，正文从第 5 页起；按实际页数调整范围）。下载 `@preview` 包要代理时，在**同一条命令里**设 `$env:HTTPS_PROXY="http://127.0.0.1:7897"`（见 `CLAUDE.local.md`）。必须无错误、无警告。
- 录完导出 PNG，与原书对应页**逐段核对内容**（文字、公式、数字、图中标注），不核对版面。

## 四、不要做的事

- 不改：`common/` 下任何文件、`books/pssc-physics-2e/main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、别人的章节文件、`original/`。不运行 `git add/commit/push`，不写 `build/pssc-physics-2e.pdf`。
- 不改写、删节、"纠正"原书说法；不替原书改数字；不把 cgs/cm/sec 换成 SI。
- 核对员不要改 `exercise("…")` 标签字符串和各级标题文字（答案区在引用它们）。
- **不要用裸 `python`/`pip`**，一律 `uv run`。

## 五、最终报告（简短）

除口头回报外，把同一份报告写到 `books/pssc-physics-2e/notes/chNN-notes.md`（只写自己章号的文件）。内容：

录入员：①完成页范围、**逐页列出哪些页确实看了图**、改了哪些文件；②所有 `#unclear`、不确定处和 `todofig` 清单（页码＋位置＋依据）；③疑似原书错误；④新发现的表外写法；⑤单章编译结果（无错误无警告？）；⑥缺的组件或障碍；⑦本段之外还有哪些页未录入。
核对员：①核对了哪些页、哪些没能逐字核到；②改正的每一处（页码、位置、改前→改后、依据）；③仍不确定处；④疑似原书错误；⑤表外写法；⑥编译结果。
页码一律取自源码里的 `/* p.N */` 或 `// p.N` 标记，不要估。
