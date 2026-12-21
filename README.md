# PSSC《Physics, Second Edition》数字化项目

PSSC《Physics, Second Edition》（D. C. Heath and Company，© 1965）的 Typst 源码重排与中文衍生版本仓库。原书版权材料已开放使用（见各分册说明）；本仓库各版本均为**非官方**版本，与原出版社无关。

## 三个版本

| 版本 | 目录 | 说明 | 成书规模 |
|---|---|---|---|
| 英文数字重排版 | `books/pssc-physics-2e/` | 忠实原书内容、以现代教材版式（orange-book）重新排版的英文数字版；34 章 + 书末，逐章核对记录见该目录 `CHECKLIST.md` | 949 页 / 361 书签 |
| 简体中文翻译版 | `books/pssc-physics-2e-zh-hans/` | 以英文数字版源码为底本逐句翻译，版式与结构同英文版；术语表见 `common/TERMINOLOGY-zh.md` | 881 页 / 361 书签 |
| 中文改编版（自学教材） | `books/pssc-physics-2e-adapted/` | 独立改写的中文自学教材：保留原书章节、图号与编号公式，补充的推导、例题与说明一律置于带标题的栏目框，与原书内容区分；源码在 `notes/v1/` | 909 页 |

三个版本内容相互独立：英文版与翻译版共用 `common/` 样式与 `scripts/` 工具；中文改编版是自成一体的子项目，自带 `AGENTS.md`、`README.md`、`tools/`、`notes/v1/` 与 `.agents/skills/`，构建方式见 `books/pssc-physics-2e-adapted/README.md`。

## 仓库结构

```
books/
  pssc-physics-2e/            英文数字重排版（orange-book）
  pssc-physics-2e-zh-hans/    简体中文翻译版（orange-book）
  pssc-physics-2e-adapted/    中文改编版（自学教材，notes/v1）
common/                       英文版 / 翻译版共用样式与术语表
scripts/                      辅助脚本（渲染原书页、核对、审计；Python 一律经 uv）
notes/                        英文版插图批次记录
original/                     原书扫描 PDF（只读，不入库）
fonts/                        OFL 字体（不入库）
build/                        编译产物（不入库）
justfile                      构建与检查配方
AGENTS.md                     项目约定（先读）
```

## 构建

环境：Typst 0.15.1、uv、just；字体放入 `fonts/`（不入库）。

```bash
# 英文数字版（949 页）
just check

# 简体中文翻译版（881 页）
just check-zh

# 中文改编版（909 页；需另备 LXGW WenKai 等中文字体到其 fonts/）
cd books/pssc-physics-2e-adapted
typst compile --root . --font-path fonts --ignore-system-fonts notes/v1/main.typ output/pssc-notes-v1.pdf
```

- 遗留检查：`just todo`（英文版/翻译版）。
- 只提交源码；`*.pdf`、`original/`、`fonts/`、`build/`、`output/`、`tmp/` 均不入库。
- Python 一律经 `uv run`，禁止裸 `python` / `pip`。

## 版权与发布

- 原书材料自 1970-12-31 起可供英文出版使用，翻译版自 1975-12-31 起开放（依据项目负责人提供的版权页声明）。
- 各版本均为非官方数字重排版 / 衍生版本，须标明"非官方"，不得暗示原出版社认可。
- 对外发布（push tag / Release）须项目负责人明确同意。
