# PSSC Physics, Second Edition — 数字版

PSSC《Physics, Second Edition》（D. C. Heath and Company，© 1965）的 Typst 数字重排与中文衍生版本。**非官方版本**，与原出版社（D. C. Heath and Company / Educational Services Incorporated）无关，也不代表原出版社认可。

## 本次发布包含三个版本

| 版本 | 发布文件 | 规模与说明 |
|---|---|---|
| 英文数字重排版 | `pssc-physics-2e-<tag>.pdf` | 949 页 / 361 书签。忠实原书内容（文字、公式、数据、编号、插图全部重建），采用现代教材版式，不保留原书双栏版面。 |
| 简体中文翻译版 | `pssc-physics-2e-zh-hans-<tag>.pdf` | 881 页 / 361 书签。以英文数字版源码为底本逐句翻译，结构、图号、公式与英文版一一对应。 |
| 中文改编版（自学教材） | `pssc-physics-2e-adapted-<tag>.pdf` | 909 页。独立改写的中文自学教材：保留原书章节、图号与编号公式，补充的推导、例题与说明一律放在带标题的栏目框内，与原书内容区分。 |

## 校验与改动记录

- 每个 PDF 随附同名 `.sha256` 文件，可用 `sha256sum -c <file>.sha256` 校验。
- 英文版与中文翻译版相对原书／英文底本的全部改动见随附 `pssc-physics-2e-<tag>-REVISIONS.md`、`pssc-physics-2e-zh-hans-<tag>-REVISIONS.md`。
- 中文改编版的已知疑点与约定见仓库 `books/pssc-physics-2e-adapted/notes/v1/KNOWN-ISSUES.md`。

## 版权说明

PSSC 后续 College Physics 版本版权页声明：1960 年第一版、1965 年第二版及 Advanced Topics 中的材料自 1970-12-31 起可供所有出版社用于英文出版，翻译版本自 1975-12-31 起开放使用。本仓库的英文重排版与中文版本据此公开发布。

原书扫描件不随本发行版提供。仅供学习使用。
