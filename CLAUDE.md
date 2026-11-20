# PSSC Physics 自学教材项目

## 目标

把 PSSC《Physics, Second Edition》（D. C. Heath, © 1965）的扫描 PDF，整理成一套**可独立阅读的中文 Typst 自学教材**：补齐原书省略的推导，解释符号与假设，保留原书章节、图号与公式编号。

使用 skill：`.claude/skills/book-to-typst-self-study`（工作流与推导模式都在里面，开始前先读）。

> 2026-11-18 方向调整：此前的"忠实翻译 + orange-book 重排"路线已放弃，相关文件已从工作区删除（仍可在 git 历史、分支 `archive/en-draft`、tag `en-draft-final` 中找到）。不要沿用那套规则（禁止改写、不删节、统一模板等）；现在允许改写和补推导，只是仍用 Typst 排版。

## 目录

```
original/                原书扫描 PDF（只读，不入库，永不发布）
.claude/skills/          skill 本体
fonts/                   开源中文字体（OFL，复制自旧仓库，不入库）
tools/                   render.py（渲染原书页/网格）、crop.py（裁图）
notes/v1/                当前讲义版本：main.typ、lib.typ、chNN.typ、figures/、GLOSSARY.md、KNOWN-ISSUES.md
output/  tmp/            成品 PDF 与临时渲染（均不入库）
```

新建的讲义放到独立目录（建议 `notes/`，按版本分子目录），不要改动 `original/`。

## 原书概况

- `original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf`：715 页，页面 659×830 pt，每页是整页扫描图 + 一层 OCR 文字。
- 结构：4 个 Part（I The Universe / II Optics and Waves / III Mechanics / IV Electricity and Atomic Structure）→ 34 章 → 节（如 `2-3`）→ 章末 Problems；书末 Appendix、Index、Answers to Short Problems。
- **页码映射**：PDF 1–21 为前置页（罗马页码）；PDF 23 为 Part I 扉页；PDF 24–324 的印刷页 = PDF 页 − 22；PDF 325–326 为彩色图版 18-A…18-H（不占页码）；PDF 327–710 的印刷页 = PDF 页 − 24；PDF 711–715 空白/封底。
- **OCR 文字层只能用于检索定位，不得作为内容依据**：已见 `o f`、`Newton' s`、分数乱码（`'/so` 实为 1/50）、页眉混入正文等错误。公式、数据、图中标注一律看渲染出的页面图。

## 约定

- 默认设置沿用 skill：Typst 多文件项目，保留原书有编号的公式（用 skill 里的 `srceq` 辅助函数），补充推导不编号。
- 讲义用中文，术语用现行中文物理术语；原书 cgs/老单位的数值照原书给出，需要换算时在正文里写明。
- 数值、图号、公式编号必须与扫描页核对，不凭记忆补写。
- 字体只用开源字体，不用 SimSun、微软雅黑等商业字体。`fonts/` 已有 Noto Serif SC、Noto Sans SC、LXGW WenKai（Typst 中的族名为 `霞鶩文楷`）。编译必须带 `--font-path fonts --ignore-system-fonts`；西文与公式用 Libertinus Serif / New Computer Modern(Math)。
- Python 一律经 `uv`（`uv run --with pypdfium2 --with pillow python -I ...`；PyMuPDF 本机不可用），禁止直接 `python` / `pip`。
- 已有讲义版本不覆盖，扩充时开新版本目录。
- 不把扫描页图片或 PDF 成品提交进 git；只提交源码。
- 版权：原书材料已开放使用，但对外发布成品时须标明"非官方"。不得自行 push 或发布。

## 进度（2026-11-20，已收尾：909 页、零编译警告，仅附录 sin 12.8° 一处 `#unclear`）

- `notes/v1/` 已覆盖原书全部内容：第 1–34 章（Part I–IV）、各 Part 扉页与开篇图页、两页人物图版（PDF 595、635）、附录 1–3、索引、短题答案；整本 909 页、零编译警告。
- 第 26–34 章实际章首 PDF 页：488、507、530、552、570、596、618、636、662（ch26=488–506，ch27=507–529，ch28=530–551，ch29=552–569，ch30=570–594，ch31=596–617，ch32=618–634，ch33=636–661，ch34=662–683）；附录 687–692，索引 693–702，短题答案 703–710。
- 校对：已完成全书逐页对照扫描页校对、分数专项核对（约 600 处）、补充推导全部复算（补充框、要点、自测）、术语统一、局部包装并回 lib、脚注/栏目顺序统一；ch26–28 的线条图已重绘并做叠加校验，图 12-18、15-6、15-9 已按原图重绘；索引三栏版面已调整。经过上述工作，Part I–IV 均已逐页核对过。
- 未做（已知局限）：非 ch26–28 的线条图叠加校验；各章里的图仍有少数裁图（照片、手绘透视、带阴影立体图，见 KNOWN-ISSUES.md）；原书自身的错误照原书保留（见 KNOWN-ISSUES.md）。
- 待核对事项、疑似原书错误、近似重绘的图统一记在 `notes/v1/KNOWN-ISSUES.md`；术语在 `notes/v1/GLOSSARY.md`（已去重，各章 `glossary-chNN.md` 保留作来源）。
- 已完成（2026-11-20）：Part I、III、IV（ch01–10、ch19–34）逐章译文润色，只改语言；汇总见 KNOWN-ISSUES.md 文末“Part I、III、IV 逐章润色”。
- 编译：`typst compile --root . --font-path fonts --ignore-system-fonts notes/v1/main.typ output/pssc-notes-v1.pdf`。

## 工作流程（按章并行）

1. 每章一个子代理（后台、可并行），只改自己的 `chNN.typ`、`figures/chNN-figures.typ`、`figures/fig-*.png`、`glossary-chNN.md` 与 `tmp/` 下文件；`main.typ`、`lib.typ`、汇总文件由主会话统一改。
2. 派发时给出：PDF 页范围、页码映射、工具用法、栏目框规则、图的规则、必须逐页对照渲染图核对。
3. 完成后主会话：加入 `main.typ`、整本编译、抽样看缩略图、合并术语表、把子代理报告的疑点写进 `KNOWN-ISSUES.md`。
4. 共用组件的缺陷在 `lib.typ` 中集中修，不让各章自建包装（已有的局部包装 labbox-b、labbox-long、dv/nt、srcbox 待并回 lib）。

## 讲义体例

- 共用样式在 `notes/v1/lib.typ`：`book`、`fig(tag, 路径或内容, width)`、`srceq(tag, 式)`、`tbl(tag, 题, 表)`、`chapter-start(n)`、`vect(x)`，以及栏目框 `route / keypoints / note / selftest / labbox / example / derive / unclear`。
- **非原书内容只能放在栏目框里**（note / derive / example 的补充 / route / keypoints / selftest）；正文是对原书的改写。
- 图：照片、半色调图裁成灰度 PNG（`tools/crop.py`，坐标先用 `tools/render.py … --grid 100` 量取，裁完必须看图）；线条图用 CeTZ（`@preview/cetz:0.4.2`）重绘，标注用真文字；彩色图版才用 `color`。
- 中文行内换行：`lib.typ` 里的 show 规则会吞掉中文字符间的源码换行，行内注释用 `/* */`，不要用 `//`。
- 看不清的内容用 `#unclear[…]` 标黄，并登记到 `KNOWN-ISSUES.md`，不得猜。
