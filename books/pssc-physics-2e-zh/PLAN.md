# PSSC《物理学》第二版 中文版 — 计划

## 决定（2026-11-13，项目负责人）
- 放弃英文版：已归档到分支 `archive/en-draft`、tag `en-draft-final`，主线只保留中文版。
- 直接以原书扫描 PDF 为源翻译；不经英文 Typst 中转。
- 术语：采用**现行**中文物理术语；译法**重视保留原书风味**（语气、叙述方式、例子与设问，不改写成现代教科书腔）。
- 版式：现代教材风格（orange-book 彩色章节），与英文版决定一致。
- 字体：Noto Serif/Sans SC、LXGW WenKai（OFL），`fonts/` 为指向 `../Self-Learning-Series-…/fonts` 的符号链接，不入库。

## 目录
```
books/pssc-physics-2e-zh/
  main.typ  chapters/chNN.typ  figures/  back-matter/  notes/
  PLAN.md  CHECKLIST.md  REVISIONS.md
common/series.typ        样式与组件（已改为 lang: zh、图/图版/习题中文标签）
common/TERMINOLOGY-zh.md 术语表（先登记，再入稿）
```

## 阶段
1. **基础设施**（已完成大半）：归档、改名、series 中文化、字体、可编译骨架。
2. **术语表**：按章建立 英文→中文 对照（人名保留原文或通行译名；单位照原书 cm/sec、Å 等，单位名用现行中文名并在首次出现处标注）。
3. **逐章翻译录入**：`uv run python scripts/render-pages.py … 页码` 渲染原书页，看图译录；公式用 Typst 数学；`// p.N` 标页码；图用 `#fig` / `#todofig`，图中文字译为中文。
4. **插图批次**：CeTZ 重绘线条图（文字中文化），照片裁剪为灰度 PNG。
5. **后置部分**：Appendix、Index（中英对照索引）、短题答案。
6. **核对与发版**：术语一致性检查、`just check`、`just todo`，Release 注明“非官方中文翻译与数字重排版”。

## 章节顺序
Part I（1–10）→ Part II（11–18）→ Part III（19–25）→ Part IV（26–34）。页码表沿用归档分支里的 `CHAPTERS.md`。
