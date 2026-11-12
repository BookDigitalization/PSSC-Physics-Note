---
name: digitize-book
description: PSSC《Physics, Second Edition》及同类英文扫描教材的数字化工作流——用 orange-book/Typst 重排、逐章对照扫描核对、改订（订正原书错误、处理 OCR 伪影与旧术语）、整书版面通读、发版。开始新一册、核对某一章、做用词替换或加脚注、检查成书 PDF、打 tag 发版时使用。
---

# PSSC Physics 数字化工作流

本 skill 只讲"怎么做"。**规则在别处，先读规则再动手**：

1. `CLAUDE.md`：项目规则（内容忠实、英文编号、orange-book 彩色现代教材版式、字体、插图做法、**Python 一律 uv**、发版规则）。
2. `common/TERMINOLOGY.md`：用词／符号／单位对照表，以及 OCR 伪影与断字的处理规则（还原／加注／照录／待定）。
3. `books/pssc-physics-2e/REVISIONS.md`：相对原书的全部改动；`CHECKLIST.md`：逐章核对记录。

## 五个阶段

| 阶段 | 做什么 | 细则 |
|---|---|---|
| 1 录入 | 渲染扫描页，逐页看图录入 Typst，页界用 `/* p.N */` 标注 | `CLAUDE.md` 的"工作流程" |
| 2 逐章核对 | 对着放大的扫描逐项核对文字、数字、图中标注，结论写进 CHECKLIST | [verify-scans.md](verify-scans.md) |
| 3 改订 | A：原书错误；B：OCR 伪影、断字、术语与单位。先登记，再改源码 | [revise-book.md](revise-book.md) |
| 4 版面通读 | `scripts/audit-pdf.py` 自动检查 + 缩略图目测 | 见下"版面通读" |
| 5 发版 | `just tag` → 项目负责人确认 → 推送 tag，Actions 编译并发布 Release | 见下"发版" |

**插图多、需并行重绘时**看 [figures.md](figures.md)；派子 agent 时的通用简报见 [parallel-brief.md](parallel-brief.md)；踩过的坑见 [pitfalls.md](pitfalls.md)。

## 必须遵守的几条

- **先登记，再改源码。** 术语／符号处理先进 `TERMINOLOGY.md`，具体改动进 `REVISIONS.md`，然后才改 `.typ`。
- **哪些要先问项目负责人**：任何改变原书数字或结论的改动（题目、答案、例题）、新的用词处理方式、推送到远程、打 tag、公开 Release。"原书错误"不要自行判断后直接改。
- **不要凭常识补内容或猜数字，也不要复制 OCR 文字层。** 看不清写 `#unclear[猜测]`；可用书末答案、算式反推并在 REVISIONS 里写明依据。
- **页码必须从源码 `/* p.N */` 标记里取，不要估**；原书页码与 PDF 页序是分段映射（见 `CLAUDE.md`）。
- 每批改动后 `just check`（必须"无错误、无警告"）再提交；提交信息用文件传入（`git commit -F`）。**不要自行 push**。
- **所有 Python 调用一律 `uv run ...`**，禁止裸 `python` / `pip`。

## 版面通读

```
just check
uv run python scripts/audit-pdf.py build/pssc-physics-2e.pdf --sheets build/sheets
```

脚本检查：字体是否都是 OFL 开源字体、书签目标页、目录页码与页脚是否一致、相邻文字行重叠、页底孤立标题、字数过少的页，并生成缩略图，逐张看整体版面（溢出、被截断的图、意外空白页）。

- `OVERLAP` 里图中旋转标注、独立公式的命中通常是误报，要放大看。
- `ORPHAN` 里答案行开头的命中是正常换页，不用管。
- 数字版是**单栏现代教材版式**，不是原书双栏论文式版面；核对内容，不核对原书版面。

## 发版

版权已由项目负责人确认开放（PSSC College Physics 版本版权页声明：1960 第一版、1965 第二版及 Advanced Topics 材料自 1970-12-31 起可供所有出版社用于英文出版，翻译版自 1975-12-31 起开放），**无版权风险**。仍须标明"非官方数字重排版"，原扫描件不发布。

PDF 不入库，由 GitHub Actions 编译后作为 Release 附件发布（`.github/workflows/release.yml`，初始化阶段待实现）。

1. 本机 `just check` 通过，`just todo` 无遗留，`REVISIONS.md`、`TERMINOLOGY.md` 与源码一致，工作区干净。
2. `just tag 0.1.0`：检查后在本地打 tag `pssc-physics-2e-v0.1.0`（不推送）。
3. 向项目负责人确认后再 `git push origin pssc-physics-2e-v0.1.0`。
4. Release 说明模板 `.github/release-notes.md` 含"非官方数字重排版"声明，不得删除；封面和说明里不要让读者误以为是原出版社的官方版本。

## 开始新内容时

1. 读上面三份文档，沿用 `books/pssc-physics-2e/main.typ` 的分区与 `chapters/` 命名（ch01–ch34）。
2. 不重复造组件：用 `common/series.typ` 里的 `fig`、`plate`、`exercise`、`short-problem`、`answers`、`sidebar`、`dnote` 等。
3. 编号一律连字符 `-`（章 2、节 2-3、图 2-1），不要写 `·`。
4. 本册新出现的旧词、旧单位、符号写法，先加进 `TERMINOLOGY.md` 的候选表再请负责人定；表里没有的一律照原书。
