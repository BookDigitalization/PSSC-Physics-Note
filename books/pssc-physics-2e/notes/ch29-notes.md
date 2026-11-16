# ch29 录入报告（前半：p.528–537）

录入员批次：new-ch29a（第 29 章 Electric Circuits，Part IV，前 10 页）
日期：2026-11-16

## 1. 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/chapters/ch29.typ`，录入 **p.528–537**（§29-1 全部、§29-2 全部、§29-3 全部、§29-4 大部分；p.538–545 未动）。
- 逐页看图（200 dpi 整页 + 多处 300–400 dpi 局部放大）确认的页：**p.528、529、530、531、532、533、534、535、536、537** 全部 10 页。
- 局部放大核对项：p.530 矢量记号与公式 `ℰ = El`（clip-530-rc）；p.531 图 29-4 图题原文 "The area El"（clip-531-cap2）、公式 `ℰ = E₁l₁ + E₂l₂`（clip-531-eq）、`qV yields correct results`（clip-531-qV）、斜体范围（clip-531-ital：仅 uncharged 斜体，"In fact" 正体）；p.529 图 29-2a 图题编号写法 "29-2a"（clip-529-cap）、`required` 斜体（clip-529-req2）；p.533 节标题 "29-2 Measurement of Potential Difference"（clip-533-h2）；p.536 脚注全文（clip-536-fn2）；p.530 `l_2` 后无逗号（clip-530-l2）；p.538 首行（clip-538-top，仅用于确认接续点）。
- 改动文件：仅 `chapters/ch29.typ`（新建）与本报告；临时文件在 `build/agents/new-ch29a/`。未 git、未改其它文件。

## 2. #unclear 清单

- 无。所有存疑处均已用局部放大确认，未使用 `#unclear`。

## 3. #todofig 清单（14 张，全部待插图批次）

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 29-1 | 照片（电池＋金属杯＋平行板） | p.529 左栏 |
| 29-2a | 照片（静电计测电势差） | p.529 右栏 |
| 29-2b | 照片（另接电池读数不变） | p.529 右栏 |
| 29-3 | 线条图（电池与弯曲导线） | p.530 左栏 |
| 29-4 | 坐标图（E vs l 阶梯曲线，标 E₁、E₂、l₁、l₂） | p.531 左栏 |
| 29-5a | 半色调示意图（感应电荷分布） | p.532 左栏 |
| 29-5b | 半色调示意图（大量电荷时感应可忽略） | p.532 左栏 |
| 29-6 | 坐标图（能量/ elem ch vs charge，三角形阴影） | p.533 右栏 |
| 29-7 | 线条电路图（伏特计原理） | p.533 右栏 |
| 29-8 | 装置照片＋示意（电子枪实验） | p.534 右栏 |
| 29-9 | 照片（电离气体装置） | p.535 左栏 |
| 29-10a | 坐标图（氩气低电压） | p.535 右栏 |
| 29-10b | 坐标图（氩气高电压，标 10,000） | p.536 左栏 |
| 29-11 | 坐标图（三条温度曲线 2100°K/2035°K/1925°K） | p.537 左栏 |

说明：图 29-2a/29-2b、29-5a/29-5b、29-10a/29-10b 原书图号即如此印（无空格），正文引用作 "Fig. 29-2 (a)" 等，`#todofig` 编号按图题原样写 "29-2a" 等。

## 4. 疑似原书错误／特殊之处（均照录，未改）

- **p.530 右栏**："…a poor conductor for the length $l_2$ charge will accumulate…" —— `l_2` 与 `charge` 之间无逗号（语法上应有一逗号），放大确认原书如此（clip-530-l2），照录。
- **p.532 右栏**："As elementary charges pass between them, the plates discharging, the potential V also goes to zero…" —— "the plates discharging" 独立主格结构，措辞 unusual 但放大可见，照录。
- p.536 脚注 "To make these measurements it is necessary…" —— measurements 后无逗号，照录。
- 记号：EMF 用手写体 E（ℰ），源码用 `$cal(E)$`；矢量场强 E 上带箭头（p.530 两处 "magnitude of Ē"），沿用既有章的 `$arrow(bold(E))$` 写法（TERMINOLOGY 中矢量记号统一问题仍待定，接入时一并处理）。

## 5. 新发现的表外写法

- ½qV 的 ½：原书为单字符 ½，源码用行内 `$1\/2 q V$`（线形分数，不用堆叠 frac），本批 3 处。
- `(ΔV)(1 elem. ch.)`、`(1 elem. ch.)V`：单位串 "elem. ch." 写成数学内文本 `(1 "elem. ch.")`。
- 其余沿用 TERMINOLOGY 已定项目；未发现新的 OCR 伪影（本次全部看图录入，未用 OCR 文字层）。

## 6. 单章编译结果

- `typst compile build/agents/new-ch29a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（exit 0，无输出）。
- 单章文件 `build/agents/new-ch29a/main.typ`：`#counter(heading).update(28)` + include ch29.typ。
- 导出 12 页 PNG（c-1…c-12，80 ppi）逐页目测：章标题 "29. Electric Circuits"、节号 29-1…29-4 自动编号正确；公式 `ℰ = El`、`ℰ = E₁l₁ + E₂l₂`、`V = RI`、`1000 × 1.6 × 10⁻¹⁹`、`10⁵`、`3 × 10⁻¹⁵` 渲染正常；斜体（required、uncharged、gas discharges、A./B./C. 小标题、thermal speed）正常；p.536 脚注以 * 编号正常落在页底；14 个 todofig 占位均正常；无溢出、乱码。

## 7. 障碍

- 无实质障碍。Git Bash 首次 `uv run` 触发已知 `add_item` 崩溃，按 pitfalls 改用 PowerShell，全程正常。MuPDF `unknown keyword: 'Qq'` 警告为已知无害项。

## 8. 停点（下一批接续）

- 本批止于 **p.537 右栏末句**："…Secondly, when a gas of identical particles is dense, quantum effects, which we shall"（句子跨页未完）。
- **p.538 左栏首行接续**："study later in this book, become important."（p.538 左栏第 1 段为该句的收尾 "study later in this book, become important. When these effects are included, the improved model is in accurate correspondence with the experimental facts. …"）；p.538 左栏随后出现新节标题 **29-5 An Overall View of a Circuit**。下一批从 p.538 该句接续（源码末行 "quantum effects, which we shall" 后以 `/* p.538 */` 行内注释续写 "study later in this book, become important."）。
