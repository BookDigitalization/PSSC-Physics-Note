# ch01 录入报告 — An introduction to physics

录入员：第 1 章录入员
章号：1　章文件：`books/pssc-physics-2e/chapters/ch01.typ`
页码一律取自源码 `// p.N`（第 6/31/46/56 行）与 `/* p.N */`（第 17 行，行内）标记。

---

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.2–p.6（共 5 页，整章），Part I — The Universe。** 本段即第 1 章全部，未扩大、未跳页。

渲染：`uv run python scripts/render-pages.py "original/...pdf" 2-6 --dpi 200 --out build/agents/ch01/pages`，得到 `p0002.png … p0006.png`（p.2→PDF 24 … p.6→PDF 28，映射正确）。

**逐页确实看了图的页（5 页全部逐页看过，每页至少：整页 200dpi + 400dpi 分块 + 疑点 500dpi 精放）：**

| 印刷页 | 整页 200dpi | 400dpi 分块（LT/LB/RT/RB） | 500dpi 精确放大 |
|---|---|---|---|
| p.2 | p0002.png ✓ | p0002-LT/LB/RT/RB ✓ | p0002-verify-mid、p0002-verify-bot ✓ |
| p.3 | p0003.png ✓ | p0003-LT/LB/RT/RB ✓ | p0003-cap1b ✓（cap1/cap2 区域截偏，未采用） |
| p.4 | p0004.png ✓ | p0004-LT/LB/RT/RB ✓ | p0004-senses ✓ |
| p.5 | p0005.png ✓ | p0005-LT/LB/RT/RB ✓ | （400dpi 已清晰） |
| p.6 | p0006.png ✓ | p0006-LT/LB/RT/RB ✓ | p0006-bib ✓ |

**重要教训**：200dpi 整页图会串行、漏词。p.2 "From what we learn in physics" 段在 200dpi 上误读为 "…new questions are always arising."，经 500dpi 放大确认实为 "**new things are made. With new answers in physics, new questions are always arising.**"；"Jupiter. more"（疑句号）确认是 "**Jupiter,** more"（逗号）。凡结论均以放大图为准，未据 OCR 文字层补写（OCR 词坐标仅用于 clip 定位）。

**改动文件：**
- `books/pssc-physics-2e/chapters/ch01.typ`（覆写录入）
- `books/pssc-physics-2e/notes/ch01-notes.md`（本报告）
- `build/agents/ch01/` 临时文件：`main.typ`（单章入口）、`clip.py`/`clip2.py`/`clip3.py`/`clip4.py`/`clip5.py`（放大脚本）、`pages/*.png`、`clips/*.png`、`out.pdf`、`c-*.png`、`diag*.typ`/`diag*.pdf`（诊断）
- **未改**：`common/`、书主 `main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、他人章文件、`original/`；未执行 git add/commit/push；未写 `build/pssc-physics-2e.pdf`。

---

## ② `#unclear` 与 `todofig` 清单

**`#unclear`：0 处。** 5 页所有文字均经 400–500dpi 放大图确认，无看不清需猜测的字。

**`todofig`：7 处**（本批次不重绘，均写 `#todofig("图号")[图题]` + 紧邻 `// FIG 图号: 类型、印刷页、图题全文` 注释）。页码取自源码页界标记；「位置」为源码中所属页界区间与相邻内容：

| 图号 | 类型 | 印刷页（源码标记） | 源码位置 | 依据 |
|---|---|---|---|---|
| Fig. 1-1 | 线条图（雕版版画 engraving） | p.3（`/* p.3 */` 之后、`// p.4` 之前的 p.3 区间） | 第 25 行，紧接 p.3 左栏正文末 | p0003-RT 400dpi、p0003-cap1b 500dpi |
| Fig. 1-2 | 照片 | p.3（同上） | 第 28 行 | p0003-RB 400dpi |
| Fig. 1-3 | 照片 | p.4（`// p.4` 区间） | 第 32 行，节 1-1 标题之前（原书 p.4 左栏） | p0004-LT 400dpi |
| Fig. 1-4 | 照片 | p.4（`// p.4` 区间） | 第 35 行 | p0004-LB 400dpi |
| Fig. 1-5 | 照片 | p.5（`// p.5` 区间） | 第 47 行 | p0005-LT + p0005-RT 400dpi 拼接（图题跨页宽） |
| Fig. 1-6 | 照片 | p.5（`// p.5` 区间） | 第 50 行 | p0005-LB 400dpi |
| Fig. 1-7 | 照片（气泡室径迹） | p.5（`// p.5` 区间） | 第 53 行 | p0005-RB 400dpi |

图题全文（含出处）已逐字照录，含 `(From "Life and Letters of Faraday," by Dr. B. Jones, Longmans, Green.)`、`(Courtesy: University of California Lawrence Radiation Laboratory.)`、各 `(Fig. 1-x)` 交叉引用。

**处理说明（需主会话确认）**：`todofig` 的 caption 未重复开头图号（"1-1 " 等），因组件 `series.typ` 以 `supplement: [Fig. #no]` 呈现图号，重复会渲染成 "Fig. 1-1 — 1-1 An engraving…"。图号已由第一参数与 `// FIG` 注释完整保留。若 `just todo` 要求图号落在 caption 内，请主会话统一决定。

**图中标注未录入/未核对**：本批次插图不重绘，占位框内无图中标注；照片内印字（如 p.4 图 1-3 书上法文刊名）、刻度、图内字母均未录入，留待专门插图批次。

---

## ③ 疑似原书错误（一律照录，附依据）

1. **p.6（源码 `// p.6` 区间，FURTHER READING，BITTER 条）**：`Doubleday Anchor, 1959: Science Study Series.` —— 年份后为**冒号**；紧邻 ANDRADE 条同类位置为句点（`Doubleday Anchor, 1958. Science Study Series, 1965.`）。同一套 "Science Study Series" 标注前后标点不一致，疑似原书排印不一致。已照录 `1959:`。依据：p.6 右栏 500dpi `clips/p0006-bib.png`，可见 "1959:" 两点；400dpi `p0006-RT` 亦同。
2. **p.3（源码 `/* p.3 */` 区间，Fig. 1-1 图题出处）**：`(From "Life and Letters of Faraday," by Dr. B. Jones, Longmans, Green.)` —— 作者署名作 "Dr. B. Jones"、书名无冠词。此写法与常见著录是否一致存疑，但**仅照录、不判定、不改写**，不据外部知识或 OCR 文字层补写。依据：500dpi `clips/p0003-cap1b.png` 字面（"by Dr. B. Jones" 清楚，无其它首字母）；p.3 右栏 OCR 词坐标（仅定位）亦为 `Dr. / B. / Jones,`。
3. **排除的疑似错误（供后续核对员参考，勿改）**：
   - p.2 末 "revolving around Jupiter, more and better tele-" 是**逗号**而非句号，句子 "Once Galileo had put together…Jupiter, more and better telescopes were designed and made." 通顺，非原书错误（200dpi 整页图易误读成句号）。依据 `clips/p0002-verify-bot.png`。
   - p.4 段 1 "Then, to aid his **senses, and** to produce the special circumstances…" —— "senses" 后确有逗号（语法不寻常但原书如此），非录入串行。依据 `clips/p0004-senses.png` 500dpi。已照录。

---

## ④ 表外写法（TERMINOLOGY 未登记／需主会话留意的写法）

- **章名大小写**：章首页装饰逐字为 `An introduction to physics`（"An" 大写、其余小写），与 `CHAPTERS.md` 的 OCR 书签 "An Introduction to Physics" 不同；按任务「章名以扫描章首页为准」照录小写式。依据 `p0002-LT.png`/`p0002-LB.png`。
- **章首全大写**：首句 "WHEN A FLASH of lightning…" 三词全大写（原书章首强调），按字面照录，未改写成 "When a flash"。依据 `p0002-RT.png`。
- **弯引号／弯撇号／em dash**：原书用弯双引号 “ ”、弯撇号 ’（tomorrow’s、Faraday’s、physicists’、Becquerel’s、man’s）、em dash —（wings—a tiny、tools—tools、kit—and、apparatus—a、physicists—perhaps、Magnets—The Education…），按字面录为对应 Unicode 字符。TERMINOLOGY 只说「标点用英文标点」，未细分弯/直。
- **斜体**：`mechanics`、`nuclear physics`、`wanting to know` 及 5 个书名用 Typst `_…_`（emph，斜体）录入；`parallel-brief.md` 只提到粗体 `*…*`，未列斜体写法。
- **编号横线**：原书图题编号与交叉引用中的横线印得较长（近 en dash，如 "Fig. 1–5"、"1-3"），按 TERMINOLOGY「编号分隔符 `-` 不改」统一录为 ASCII 连字符 `-`（`Fig. 1-5` 等），未照原书长横字形。
- **断字还原**：按 TERMINOLOGY「换行断字连字符还原成完整词」，如 `Fara-day`→`Faraday`、`Begin-ning`→`Beginning`、`tele-scope`→`telescope`、`im-possible`→`impossible`、`cad-mium`→`cadmium`、`Gei-ger`→`Geiger`、`build-ing`→`building`、`occa-sionally`→`occasionally`、`Physi-cist`→`Physicist`、`phys-ical`→`physical` 等。**跨页断字**：p.2 末 `tele-` + p.3 首 `scopes` 合为 `telescopes`，源码写 `tele/* p.3 */scopes`（行内页界、不断行），PNG 核对确认渲染为完整词 "telescopes"、无多余空格。
- **本段无公式、无单位**：p.2–6 为导论性文字，未出现 cm/sec、Å 等物理量单位与数学公式，未触发 TERMINOLOGY 单位/符号条目，未做 SI 换算。
- **未使用的组件**：本段无 `FOR HOME, DESK, AND LAB` 栏目、无带 `*` 的 short problem、无章末 Problems，故 `#sidebar` / `#short-problem` / `#exercise` 未使用。章末 `FURTHER READING` 用 `=== FURTHER READING` 小标题 + 普通段落呈现（书目斜体书名照录）。

---

## ⑤ 单章编译结果

- 单章入口 `build/agents/ch01/main.typ`（任务指定内容，`#counter(heading).update(0)`）。
- 命令：`typst compile build/agents/ch01/main.typ build/agents/ch01/out.pdf --root . --font-path fonts --ignore-system-fonts`
- **首次报错** `unknown variable: todofig`。诊断（`diag1`–`diag7`，均在 `build/agents/ch01/`）确认：`#include` 进来的章文件**不继承** main.typ 顶层 `#import "/common/series.typ": *` 的通配导入（diag5 失败；diag6/diag7 在被 include 文件内自行导入则通过；标题后导入不影响渲染）。按「出错只改自己的章文件」，在 `ch01.typ` 第一行 `= 章名` 之后加一行 `#import "/common/series.typ": *`（第 4 行），并在源码注释说明原因。
- **重新编译：exit=0，stdout/stderr 无任何输出 → 无错误、无警告** ✓（typst 0.15.1；`@preview/orange-book:0.7.1` 已缓存，无需联网）。
- **导出 PNG 核对**：按任务 `… "build/agents/ch01/c-{p}.png" --ppi 80 --pages 1-4` 得 `c-1..c-4`——这 4 页是模板前置页（封面 / 版权 / Contents / 空白），**不含正文**；为完成逐段核对，另以同样输出模式加 `--pages 5-12` 得 `c-5..c-8`（全 PDF 共 8 页，正文在 c-5…c-8）。
- **逐段核对结论（不核对版面）**：c-5…c-8 与原书 p.2–6 内容一致——文字、数字（1896/1934/1954/1958/1959/1961/1949/1965）、图题全文与出处、Fig. 交叉引用、斜体、em dash、书目人名（ANDRADE）、"1959:" 冒号、`(Courtesy: …)` 均齐全；`tele/* p.3 */scopes` 渲染为 "telescopes" 无空格；正文节号为 `1-1`/`1-2`（连字符形式，符合原书）；7 个 todofig 占位与图题齐全。

---

## ⑥ 障碍

1. **`#include` 作用域（已解决，但需主会话注意）**：任务给的 `main.typ` 里 `#import "/common/series.typ": *` 无法传递给被 `#include` 的章文件，导致章文件里所有组件（`todofig`、`fig`、`sidebar` 等）`unknown variable`。我在**自己的章文件**内补了一行 `#import "/common/series.typ": *` 解决（未改 `common/`、书主 `main.typ`、他人章文件）。**书主 `main.typ` 若沿用 `#import *` + `#include` 且各章不自行导入，整书编译仍会同样失败**——建议主会话在 `common/series.typ` 或各章模板层面统一处理。
2. **`=== FURTHER READING` 被模板自动编号**：渲染为 "1.2.1 FURTHER READING"（正文标题与 Contents 目录里均为 "1.2.1"），与任务「`=== 小标题` 不编号」的预期不符。编号来自 orange-book 对 level-3 heading 的默认 numbering，非录入错误。按 AGENTS.md「已知模板限制不要为此改章文件」「组件样式只在 `common/series.typ` 定义」及「不得改 `common/` 或其它文件」**未做处理**（若在章文件加 `#show heading.where(level: 3): set heading(numbering: none)` 可关，但可能造成正文无编号、目录仍有 "1.2.1" 的不一致，且属样式层改动，故不擅自做），留待主会话／整书通读阶段决定。
3. **模板目录/页眉层级编号**：Contents 与页眉为 `1.1`/`1.2`/`1.2.1` 形式，正文节号为 `1-1`/`1-2`——AGENTS.md 已登记的已知模板限制，未处理。
4. **插图未重绘**：7 幅图均为 `#todofig` 占位，图中标注（图内字母、刻度、照片内印字）本批次未录入、未核对，留待插图批次；PNG 核对仅覆盖文字/数字/图题/Fig 引用。
5. **工具**：Bash（Git Bash）首次调用报 `add_item ... failed` fork 错误，改用 PowerShell 工具后全部命令（uv 渲染、typst 编译/导出）正常；所有 Python 调用均经 `uv run`，未用裸 python/pip。

---

## ⑦ 本段之外还有哪些页未录入

- **本章（ch01）范围 p.2–6 已全部录入，本章无剩余页。**
- 本段之外、不属于本批次且**未录入**：本书其余印刷页 p.7–686（ch02–ch34 各章；第一批并行 agent 仅各覆盖开头数页，其余仍未录）、彩色图版插页 18-A…18-G（PDF 325–326，不占印刷页码）、书末 Appendix p.663–668 / Index p.669–678 / Answers to Short Problems p.679–686、前置页（PDF 1–21，罗马页码 i–xvii）、Part 扉页 p.1 / 187 / 317 / 463。这些由其它批次／agent 或后续阶段负责，我未录入、未跳页补写。

## ⑧ 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.2–6，扫描渲染 `build/ch01-scan/p0002.png`–`p0006.png`，逐页查看 200 dpi 图像；与当前 `chapters/ch01.typ` 逐段、逐图题对照。
- 内容结论：正文、跨页 `tele/* p.3 */scopes`、节标题 `The Tools of Physics` / `The People of Physics`、7 个图号与图题、图题出处、正文 Fig. 交叉引用、FURTHER READING 条目均与扫描一致；未发现需修改的文字、数字、公式或编号。
- 本轮不核对排版位置；`FURTHER READING` 的模板编号、目录/页眉节号等列为后续版面阶段问题。
- 图像状态已以当前源码为准：7 个图均已使用实际位图/`#fig`，旧录入报告中“`#todofig` 占位”描述为历史状态，不作为本轮结论。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.2–6；成书 PDF 页 15–22（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：7 个图位（CeTZ 函数 0 个，其中相对复核前改动 0 个）；图类订正见第十五节。带 * 题 0 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
