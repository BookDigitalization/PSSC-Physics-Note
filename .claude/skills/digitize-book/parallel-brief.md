# 并行录入 / 独立核对：给子 agent 的通用简报

主会话派 agent 时，在任务里写清**章号、文件、印刷页范围、节分界**，并让 agent 先读本文。本文把 PSSC 录入的坑固定下来。

## 一、先读

1. `CLAUDE.md`（质量要求、编号、orange-book 版式、插图规则、**Python 一律 uv**、不要做的事）。
2. `.claude/skills/digitize-book/SKILL.md`、`verify-scans.md`、`pitfalls.md`；图多的段另读 `figures.md`。
3. `common/TERMINOLOGY.md`：已登记的处理方式**一开始就照着写**；表里没有的一律照原书，别自行现代化；发现新写法记在报告里。
4. 样板：`books/pssc-physics-2e/chapters/` 已有章文件、`common/series.typ`（可用组件）。

## 二、组件与写法

- 章 `= 章名`（章号自动），节 `== 节名`（自动编号 `2-3`），`=== 小标题`（不编号、不进书签）。粗体关键词 `*…*`。
- 编号一律连字符 `-`：节 `2-3`、图 `Fig. 2-1`、图版 `18-A`。**不要写 `·`**。
- 习题 `#exercise("2")[+ …]`；带 `*` 的 short problem `#short-problem("2-3")[…]`；书末答案 `#answers("2-3")[+ …]`（引用不存在的题会编译报错）。**只有 short problems 有答案**。
- 栏目（FOR HOME, DESK, AND LAB 等）用 `#sidebar[…]`；看不清的字 `#unclear[猜测]`；数字版注 `#dnote[…]`。
- 公式用 Typst 原生数学，单位写文本 `"cm/sec"`；不要按 SI 改写原书单位。常见坑：`(a+b)h/2` 会被解析成 `(a+b)·(h/2)`，要写 `((a+b)h)/2`；负分数 `-frac(1,2)`；`#h(…)` 后紧跟 `(` 会被当函数参数，写 `\(`。
- 标点用英文标点；**断字连字符还原成完整词**（排版还原，不算改内容）；OCR 伪影按 TERMINOLOGY 处理。
- 页界：`// p.N` 单独一行（段落之间）或 `/* p.N */` 行内（段落中间，别断行），标在**该印刷页内容开始处**；彩色图版页写 `// plate 18-A`。
- 插图：线条图一律 CeTZ 重绘（`#fig("2-1", fig-2-1())[Caption]`），照片／图版保留裁剪位图（`#plate`）。量坐标：`uv run python scripts/render-pages.py … --dpi 200 --grid 100`。**不要用自动描摹把位图转矢量**。详见 `figures.md`。

## 三、渲染扫描与自检

- **页码映射由脚本处理**：PDF 24–324 → p.2–302（−22），PDF 325–326 为无页码彩色图版，PDF 327–710 → p.303–686（−24）。命令：
  `uv run python scripts/render-pages.py "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf" 9-13 --dpi 150 --out build/pages/<代号>`
  输出目录、临时脚本都放自己的子目录，不要用共享根目录。
- **逐页看图再录入，绝不复制 OCR 文字层**。注意双栏阅读顺序、分数／指数、正负号、单位、图注出处、题号。存疑放大到 300–500 dpi（PyMuPDF 按 clip 渲染，经 `uv run`）。
- 用书末 `ANSWERS TO SHORT PROBLEMS`（p.679 起，只覆盖带 `*` 的题）反推模糊数字最可靠；普通 Problems 没答案，CHECKLIST 里单列。疑似原书自身错误**照录**，报告里列出（页码、原文、疑点）。
- **只编译单章，不要编译整书**。自己建 `build/solo-<代号>/main.typ`：
  ```
  #import "/common/series.typ": *
  #show: series
  #counter(heading).update(章号-1)
  #include "/books/pssc-physics-2e/chapters/chNN.typ"
  ```
  编译：`typst compile build/solo-<代号>/main.typ build/solo-<代号>/out.pdf --root . --font-path fonts --ignore-system-fonts`；导出 PNG 加 `"build/solo-<代号>/c-{p}.png" --ppi 80 --pages 1-4`。下载 `@preview` 包要代理时，在**同一条命令里**设 `$env:HTTPS_PROXY="http://127.0.0.1:7897"`（见 `CLAUDE.local.md`）。必须无错误、无警告。
- 录完导出 PNG，与原书对应页**逐段核对内容**（文字、公式、数字、图中标注），不核对版面。

## 四、不要做的事

- 不改：`common/` 下任何文件、`books/pssc-physics-2e/main.typ`、`REVISIONS.md`、`CHECKLIST.md`、别人的章节文件、`original/`。不运行 `git add/commit/push`，不写 `build/pssc-physics-2e.pdf`。
- 不改写、删节、"纠正"原书说法；不替原书改数字；不把 cgs/cm/sec 换成 SI。
- 核对员不要改 `exercise("…")` 标签字符串和各级标题文字（答案区在引用它们）。
- **不要用裸 `python`/`pip`**，一律 `uv run`。

## 五、最终报告（简短）

录入员：①完成页范围、改了哪些文件、做了哪些图；②所有 `#unclear` 和不确定处（页码＋位置＋依据）；③疑似原书错误；④新发现的表外写法；⑤编译结果；⑥缺的组件或障碍。
核对员：①核对了哪些页、哪些没能逐字核到；②改正的每一处（页码、位置、改前→改后、依据）；③仍不确定处；④疑似原书错误；⑤表外写法；⑥编译结果。
页码一律取自源码里的 `/* p.N */` 或 `// p.N` 标记，不要估。
