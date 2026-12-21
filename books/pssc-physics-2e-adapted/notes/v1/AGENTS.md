# notes/v1 — PSSC 中文 Typst 自学教材（当前版本）

## OVERVIEW
PSSC《Physics, 2nd Ed.》的全书中文改写讲义：34 章 + 4 个 Part 扉页 + 附录/索引/短题答案，约 909 页。源码只在本目录，成品 PDF 在 `output/`（不入库）；原书扫描件在 `original/`（只读，不入库）。全书约定见仓库根 `AGENTS.md`。

## STRUCTURE
```
main.typ           组装：book.with(...) → part-N() → include ch01…ch34 → appendix → 三栏索引 → answers
lib.typ            全部共用样式与组件（唯一来源，142 行）
parts.typ          Part I–IV 扉页 + 人物图版 plates-4a/plates-4b
ch01.typ…ch34.typ  各章正文（最长 ch08 886 行，ch24 779）
appendix.typ       附录 1–3：三角表、常数与换算、元素表（2925 行）
answers.typ        短题答案，两栏，局部 ans/ch/part/ansfig 辅助
index-1.typ        索引 A–L（937 行）；index-2.typ 索引 L–Z（913 行），手工 ie/sub/seealso
figures/           546 张裁图 + 26 个 chNN-figures.typ（CeTZ 模块，301 个 fig-N-M()）
glossary-chNN.md   33 个分章术语源表，`english = 中文` 一行一对
GLOSSARY.md        合并术语表（864 行，主会话维护）
KNOWN-ISSUES.md    疑点、原书疑误、近似重绘、未核对项（219 行，唯一汇总）
```

## WHERE TO LOOK
| 要做的事 | 位置 |
|---|---|
| 改框、图、公式等共享行为 | `lib.typ`，改完全书重编译 |
| 加一章 | 新 `chNN.typ` 照现有骨架，再在 `main.typ` 的 Part 顺序里 include |
| 补推导 | `#derive(title: "补充推导：…")[…]` 或 `#dv`，框内公式不编号 |
| 改某张重绘图 | `figures/chNN-figures.typ` 的 `fig-N-M()`（细节见 `figures/AGENTS.md`） |
| 术语 | 先改 `glossary-chNN.md`，合并进 `GLOSSARY.md` 由主会话做 |
| 疑点/原书错 | 正文 `#unclear[…]` + 记入 `KNOWN-ISSUES.md` |

## CODE MAP
`lib.typ` 导出的全部组件（章节统一 `#import "lib.typ": *`）：
- `book`（页面/字体/标题编号/封面/目录）、`chapter-start(n)`（把章计数设到 n）、`sec-numbering`
- `fig(tag, path|content, width)[题]` → 标签 `fig-<tag>`；`plate(...)` 彩色图版；`tbl(tag, cap, body)` → `tab:<tag>`
- `srceq(tag, eq)` → `eq:<tag>`，**只给原书编号公式**；补充推导禁止使用
- `vect(x)` 矢量记号；`prob(n, body, star:)` 章末习题条目（`star: true` = 原书带 * 的短题）
- 栏目框：`route` `keypoints` `note` `selftest` `labbox` `example` `derive` `unclear`；不可跨页变体 `dv` `nt`；`srcbox` 原书自带方框

## CONVENTIONS
- 补充推导、例题、说明只进 `#derive`/`#dv`/`#example`/`#note` 等栏目框，正文只承载原书内容。
- 正文引图/表/式用中文文字（“图 8-1”“表 20-1”“方程 (1)”），不用 `@fig`/`@tab` 交叉引用。
- 页边界标 `// p.NN`（整行）或 `/* p.NN */`（行内）；中文行内注释必须用 `/* */`（`//` 会截断句子的原因见根文件）。
- 章末通常顺序：习题 `#labbox[#prob…]` → `=== 进一步阅读` → `#keypoints` → `#selftest`（个别章在进一步阅读后夹一个 note，如 ch08）；`#route` 永远是章名下第一块。
- 插图：图号由 `#fig` 的 tag 生成；某图是裁图还是重绘，看章头注释的插图清单或 `figures/chNN-figures.typ` 有无同名函数（分流与命名规则见根 `AGENTS.md`、`figures/AGENTS.md`）。
- 分工边界（`main.typ`、`lib.typ`、`GLOSSARY.md`、`KNOWN-ISSUES.md` 归主会话统一改）见根 `AGENTS.md`。

## ANTI-PATTERNS
- 待并回 `lib.typ` 的同名包装（本目录现状）：ch06 的 `_nb`（重定义 note/derive/example/keypoints/selftest）、ch20/ch22 的 `nt`、ch18 的 `plate`；为什么只能有一处定义见根 AGENTS.md。
- 不在 chNN.typ 内联写 CeTZ 绘图；绘图源码只进 `figures/chNN-figures.typ`。
- 不绕过 `lib.typ` 改书的页面/编号行为（字体、页边、章号计数），否则 34 章一起漂移。
- OCR、原书数值、字体、发布与版本目录的禁令见根 `AGENTS.md`，此处不复述。

## UNIQUE STYLES
- 章头注释模板：中英章名 + 印刷页/PDF 页范围 + 公式策略（“本章原书没有带编号的公式…故不使用 srceq”）+ 图来源清单（哪些裁图、哪些 CeTZ）。
- 单位换算只出现在正文或 `note` 里，不进图注、表格与图中标注。
- 数学写法：`$slash$` 代 `/`，另有 `$times$` `$approx$` `$prop$` `$quad$`；下标加引号 `v_"i"`、`m_"g"`。

## COMMANDS
```bash
# 编译整书（在仓库根目录执行；字体参数的理由见根 AGENTS.md）
typst compile --root . --font-path fonts --ignore-system-fonts notes/v1/main.typ output/pssc-notes-v1.pdf
# 抽查若干页为 PNG
typst compile --format png --ppi 150 --pages 5-8 notes/v1/main.typ 'tmp/p{p}.png'
# 渲染原书页（量坐标用 --grid）与裁图；uv 用法见根 AGENTS.md
uv run --with pypdfium2 --with pillow python -I tools/render.py 100 472 --grid 100
uv run --with pypdfium2 --with pillow python -I tools/crop.py 472 x0 y0 x1 y1 notes/v1/figures/fig-25-2.png 150
```

## NOTES
- 页码映射与各章章首 PDF 页见根 `AGENTS.md`。
- `<sec-N-M>` 标签只有 28 章用（ch03、ch08、ch10、ch11、ch16、ch18 不用），仅作锚点；正文跨章引节写“8-7 节”这类文字。
- `KNOWN-ISSUES.md` 是待办与已知缺陷的唯一汇总，修完一条就更新该条。
