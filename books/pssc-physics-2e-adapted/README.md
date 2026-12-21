# PSSC 物理学自学教材（非官方中文改写本）

依据 PSSC《Physics, Second Edition》（D. C. Heath, 1965）整理的中文自学教材，用 Typst 排版。保留原书章节、图号与有编号的公式；补充推导、例题、说明一律放在带标题的栏目框里，与原书内容区分。非官方，与原出版社无关；与原书有出入之处以原书为准。

## 状态

全书已完成：第 1–34 章（Part I–IV）、各 Part 扉页、附录 1–3、索引、短题答案，909 页、零编译警告（2026-11-20）。已知疑点见 `notes/v1/KNOWN-ISSUES.md`。

## 目录

```
original/        原书扫描 PDF（不入库，不发布）
fonts/           开源中文字体（不入库）
tools/           render.py 渲染原书页；crop.py 裁剪插图
notes/v1/        讲义源码：main.typ、lib.typ（共用样式）、chNN.typ、figures/
.agents/skills/  生成讲义用的工作流 skill
```

## 编译

需要 `typst` 0.15 与 `fonts/` 中的字体（Noto Serif/Sans SC、LXGW WenKai）；CeTZ 包首次编译时自动下载。

```
typst compile --root . --font-path fonts --ignore-system-fonts notes/v1/main.typ output/pssc-notes-v1.pdf
```

## 辅助脚本（Python 一律经 uv）

```
uv run --with pypdfium2 --with pillow python -I tools/render.py 100 <PDF页…> [--grid 100]
uv run --with pypdfium2 --with pillow python -I tools/crop.py <PDF页> x0 y0 x1 y1 out.png [dpi] [color]
```

页码映射：PDF 24–324 印刷页 = PDF − 22；PDF ≥ 327 印刷页 = PDF − 24；PDF 325–326 为彩色图版。

## 约定

- 公式编号用原书编号（`srceq`），补充推导不编号；图号表号照原书。
- 数据、图中标注以渲染的页面图为准，OCR 文字层仅用于定位。
- 术语表见 `notes/v1/GLOSSARY.md`。
- 开发约定与工作流程见 `AGENTS.md`（目录级细节见 `notes/v1/AGENTS.md`、`notes/v1/figures/AGENTS.md`）。
