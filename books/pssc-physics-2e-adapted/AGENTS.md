# PROJECT KNOWLEDGE BASE

**Generated:** 2026-12-11
**Commit:** f8717d1
**Branch:** master

## OVERVIEW
PSSC《Physics, Second Edition》(D. C. Heath, 1965) 扫描 PDF → 可独立阅读的中文 Typst 自学教材：保留原书章节/节号/图号/表号与带编号公式，改写并补推导，非官方。`notes/v1/` 已覆盖全书 34 章 + 4 个 Part 扉页 + 附录 1–3 + 索引 + 短题答案，约 909 页、零编译警告。

## STRUCTURE
```
original/                 原书扫描 PDF（只读，不入库，永不发布；715 页）
fonts/                    OFL 中文字体（Noto Serif/Sans SC、LXGW WenKai），不入库
tools/                    render.py 渲染原书页/网格；crop.py 裁图（均 uv 运行）
notes/v1/                 当前讲义版本（源码主体，见 notes/v1/AGENTS.md）
  ├── main.typ            组装全书
  ├── lib.typ             共享样式与组件的唯一来源（142 行，34 章全 import）
  ├── ch01…ch34.typ       各章正文
  ├── appendix/answers/index-1/index-2/parts.typ
  └── figures/            裁图 PNG + CeTZ 模块（见 figures/AGENTS.md）
.agents/skills/           book-to-typst-self-study 工作流 skill（开工前先读）
output/ tmp/              成品 PDF 与临时渲染，不入库
```

## SOURCE BOOK
- `original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf`：715 页，页面 659×830 pt，每页是整页扫描图 + 一层 OCR 文字。
- 结构：4 个 Part（I The Universe / II Optics and Waves / III Mechanics / IV Electricity and Atomic Structure）→ 34 章 → 节（如 `2-3`）→ 章末 Problems；书末 Appendix、Index、Answers to Short Problems。
- 页码映射：PDF 1–21 为前置页（罗马页码）；PDF 23 = Part I 扉页；PDF 24–324 的印刷页 = PDF−22；PDF 325–326 为彩色图版 18-A…18-H（不占页码）；PDF 327–710 的印刷页 = PDF−24；PDF 711–715 空白/封底。
- 第 26–34 章章首 PDF 页：488、507、530、552、570、596、618、636、662（ch26 488–506、ch27 507–529、ch28 530–551、ch29 552–569、ch30 570–594、ch31 596–617、ch32 618–634、ch33 636–661、ch34 662–683）；附录 687–692，索引 693–702，短题答案 703–710。

## WHERE TO LOOK
| 任务 | 位置 | 备注 |
|---|---|---|
| 讲义源码、章节骨架、编译 | `notes/v1/AGENTS.md` | 具体到文件与组件 |
| 重绘图/裁图 | `notes/v1/figures/AGENTS.md` | 坐标来源、命名、分流规则 |
| 工作流与推导模式 | `.agents/skills/book-to-typst-self-study/SKILL.md` | 开始新章前读 |
| 渲染原书页量坐标 | `tools/render.py` | `--grid 100` 打网格 |
| 裁照片/半色调 | `tools/crop.py` | 150 dpi 定框、200 dpi 输出 |
| 进度、待办疑点 | `notes/v1/KNOWN-ISSUES.md`、本文件 STATUS | 修完一条同步更新 |
| 术语 | `notes/v1/GLOSSARY.md` | 分章源表 `glossary-chNN.md` |

## CODE MAP
`notes/v1/lib.typ` 是唯一改一处波及全书的中枢（细节见 `notes/v1/AGENTS.md`）：
- `book` / `chapter-start(n)` / `sec-numbering` — 页面、字体、标题编号、封面、目录
- `fig` / `plate` / `tbl` — 图、彩色图版、表
- `srceq(tag, eq)` — **只给原书带编号公式**，补充推导禁用
- `vect` / `prob` — 矢量记号、章末习题
- 栏目框 `route keypoints note selftest labbox example derive unclear`（不可跨页变体 `dv` `nt`，原书方框 `srcbox`）

## CONVENTIONS
- Typst 多文件项目：`#import "lib.typ": *`，书籍级 `#show` 规则在 `lib.typ`。
- 编译必须带字体路径：`--font-path fonts --ignore-system-fonts`（系统无中文字体）；西文 Libertinus Serif，数学 New Computer Modern Math；LXGW WenKai 在 Typst 中族名为 `霞鶩文楷`。
- Python 一律经 uv：`uv run --with … python -I …`；本机 `pdftoppm`/`pdftotext` 不存在，PyMuPDF 不可用。
- 讲义用中文，术语用现行中文物理术语；原书 cgs/老单位数值照原书给出，需要换算时在正文写明。
- 节号/图号/表号/公式号/数值一律照原书，且必须与扫描页核对，不凭记忆补写；原书错照录。
- 图分流：照片/半色调/手绘透视/带阴影立体图 → 灰度裁图 PNG；线条图/示意结构 → CeTZ `@preview/cetz:0.4.2` 重绘，标注用真文字；彩色图版才用 `color`。
- 中文行内注释与换行用 `/* */`，不用 `//`（show 规则会吞掉中文字符间换行并截断句子）。
- 字体只用开源字体：Noto Serif/Sans SC、LXGW WenKai（`fonts/`，OFL）；禁用 SimSun、微软雅黑等商业字体。
- 新建讲义开新版本目录 `notes/vN/`，不覆盖已有版本；不改动 `original/`。
- 版权：原书材料已开放使用，但对外发布成品须标“非官方”；不得自行 push 或发布。

## WORKFLOW（按章并行）
1. 每章一个子代理（后台、可并行），只改自己的 `chNN.typ`、`figures/chNN-figures.typ`、`figures/fig-*.png`、`glossary-chNN.md` 与 `tmp/` 下文件；`main.typ`、`lib.typ`、`GLOSSARY.md`、`KNOWN-ISSUES.md` 由主会话统一改。
2. 派发时给出：PDF 页范围、页码映射、工具用法、栏目框规则、图的规则，并要求逐页对照渲染图核对。
3. 完成后主会话：把章加入 `main.typ`、整本编译、抽样看缩略图、合并术语表、把子代理报告的疑点写进 `KNOWN-ISSUES.md`。
4. 共用组件的缺陷集中在 `lib.typ` 修，不让各章自建包装。

## ANTI-PATTERNS
- 章节不得自建 `note`/`nt`/`plate`/`derive` 等包装：共享组件只在 `lib.typ` 定义（本目录现状见 notes/v1/AGENTS.md）。
- 非原书内容（补充推导、例题、说明）不得混入正文，只能放栏目框。
- 不得以 OCR 文字层为内容依据：已见 `o f`、`Newton' s`、分数乱码（`'/so` 实为 1/50）、页眉混入正文；公式、数据、图中标注一律看渲染页。
- 看不清不猜：`#unclear[…]` 标黄并登记 `KNOWN-ISSUES.md`（全书仅 `appendix.typ:185` sin 12.8° 一处）。
- 不“修正”原书、不凭记忆补数值、不统一各章不一致的原书数据；原书错照录。
- 不把扫描页图片或 PDF 成品提交进 git；只提交源码。

## COMMANDS
```bash
# 编译整书（仓库根目录执行；字体参数不可省）
typst compile --root . --font-path fonts --ignore-system-fonts notes/v1/main.typ output/pssc-notes-v1.pdf

# 渲染原书页（量坐标用 --grid，输出 tmp/pages/pdfNNN[-grid].png）
uv run --with pypdfium2 --with pillow python -I tools/render.py 100 472 --grid 100

# 裁图（坐标为网格图上读到的像素值，默认 150 dpi 框、200 dpi 输出）
uv run --with pypdfium2 --with pillow python -I tools/crop.py 472 x0 y0 x1 y1 notes/v1/figures/fig-25-2.png 150
```

## STATUS（2026-11-20 收尾）
- `notes/v1/` 覆盖原书全部内容：第 1–34 章（Part I–IV）、各 Part 扉页与开篇图页、两页人物图版（PDF 595、635）、附录 1–3、索引、短题答案；整本 909 页、零编译警告。
- 已完成：全书逐页对照扫描页校对；分数专项核对（约 600 处）；补充推导全部复算（补充框、要点、自测）；术语统一；局部包装并回 `lib.typ`；脚注/栏目顺序统一；ch26–28 线条图重绘并做与原图叠加校验；图 12-18、15-6、15-9 按原图重绘；索引三栏版面调整；2026-11-20 完成 Part I、III、IV（ch01–10、ch19–34）逐章润色（只改语言），汇总见 `KNOWN-ISSUES.md` 文末。
- 未做（已知局限）：非 ch26–28 的线条图叠加校验；少数图仍为裁图（照片、手绘透视、带阴影立体图，见 `KNOWN-ISSUES.md`）；原书自身的错误照原书保留。
- 待核对项、疑似原书错误、近似重绘统一记在 `notes/v1/KNOWN-ISSUES.md`；术语在 `notes/v1/GLOSSARY.md`（已去重，各章 `glossary-chNN.md` 保留作来源）。

## NOTES
- 2026-11-18 方向调整：此前的“忠实翻译 + orange-book 重排”路线已放弃，相关文件已从工作区删除（仍可在 git 历史、分支 `archive/en-draft`、tag `en-draft-final` 中找到）。不要沿用那套规则（禁止改写、不删节、统一模板）；现在允许改写和补推导，只是仍用 Typst 排版。
- 本机环境（SSH 别名、下载代理、uv 路径）见 `AGENTS.local.md`（不入库）。
- 本机 `typst` 0.15.1；CeTZ 固定 `@preview/cetz:0.4.2`。
