# ch26 录入报告 — 第 26 章 Some Qualitative Facts About Electricity（前半）

录入员批次：new-ch26a（2026-11-16）

## ① 完成范围与逐页看图清单

- 完成：**印刷页 p.464–474**（全章 p.464–482 的前 11 页）。p.463 是 Part IV 扉页，未录入正文（由 main.typ `#part` 处理）。
- 逐页看图（200 dpi 整页，全部 11 页）：
  - p.464 章首页（左半装饰大字，右半正文；章名按 Contents Title Case 作 "Some Qualitative Facts About Electricity"）
  - p.465、p.466、p.467、p.468、p.469、p.470、p.471、p.472、p.473、p.474
- 局部放大核对（500 dpi / 2.5× clip，`build/agents/new-ch26a/clips/`）：
  - p.464 段 1–2 斜体（gravitational force、magnetic、electric、magnet、electricity 斜体；amber、`"elektron,"` 不斜体）
  - p.466 Fig. 26-2 (a)(b) 图题
  - p.468 p.468 右栏页末标点（"The leaves fall immediately,"**逗号**接 p.469）及 Fig. 26-4 图题
  - p.469 Fig. 26-6 图题
  - p.471 Fig. 26-8 图题
  - p.473 Fig. 26-15 图题（断字 circu-lar → "around the circular form"）、"B" batteries 句（"shoved"）
- 改动文件：`books/pssc-physics-2e/chapters/ch26.typ`（新建）、本笔记、`build/agents/new-ch26a/` 临时文件。未 git，未改其它文件。

## ② unclear / todofig 清单

- `#unclear`：**无**。全部文字均确认后录入。
- `#todofig`：**16 个**（26-1 … 26-16，均在源码 `// FIG 26-N: …` 注释登记类型与印刷页）：
  - 照片：26-1（p.465）、26-2 四幅（p.466 页顶 (a)(b) + p.467 页顶 (c)(d)，合并为一个占位并全录四段图题）、26-3（p.468）、26-7 三幅（p.470）、26-12（p.472）、26-14（p.473）、26-15（p.473）
  - 线条图：26-4（p.468）、26-5（p.468）、26-6（p.469）、26-8（p.471）、26-9（p.471）、26-10（p.471）、26-11（p.472）、26-13（p.472 剖面示意图）、26-16（p.474）
- Fig. 26-2 的 (c)(d) 两幅在 p.467 页顶，图题合并写入 p.466 处的单个 todofig（`// FIG 26-2` 注释已注明分页位置）。

## ③ 疑似原书错误

- 未发现。p.473 "The three radio "B" batteries … equivalent to 180 flashlight cells in series" 与 p.465–466 的电荷描述均照录。
- 注意（非错误）：p.471→472 页界断词 "re-spond"、p.473→474 页界断词 "electrom-eter"，均按规则还原为完整单词 respond / electrometer，页界标记置于词内。

## ④ 新发现的表外写法

- 无新词条。本章无公式、无习题、无 FOR HOME, DESK, AND LAB 栏目；脚注沿用 ch23 口径（`#set footnote(numbering: "*")`，原书以 * 标记，共 5 条：p.465、p.466、p.468、p.473、p.474）。
- 斜体口径照旧：原书斜体用 `_…_`（positively charged、conductors、insulators、electrostatic induction、induced charges、gold-leaf electroscope、electrometer、electric current、steady current、electrically neutral、body _A_ 等）。

## ⑤ 单章编译结果

- `typst compile build/agents/new-ch26a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（12 页：前置 4 页 + 正文 8 页）。
- 导出 PNG（--pages 4-12 --ppi 110）逐页核对：章标题 "26. Some Qualitative Facts About Electricity"、节号 26-1…26-9、5 条脚注在页底、16 个 todofig 占位与图题、结尾停在 "The charged molecular fragments or more complex units are"——均与扫描一致。

## ⑥ 障碍

- 无。扫描页眉（如 `26-2 · ELECTRIC FORCES BETWEEN THE BUILDING BLOCKS OF MATTER`）按规则剔除；MuPDF `unknown keyword: 'Qq'` 警告已知无害。

## ⑦ 停点（下一批接续）

- 本章剩余：**p.475–482**。下一批从 p.475 顶接续，上文末句为：
  "...The charged molecular fragments or more complex units are"（p.474 右栏末，句子未完，**切勿凭上文语境补写，必须从 p.475 扫描看图续录**）。
