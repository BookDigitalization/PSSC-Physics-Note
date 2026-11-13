# ch14 录入报告（第 14 章 The Particle Model of Light，全章 p.241–253）

> **来源标注**：本笔记由主会话复核补写（第五批录入 agent `new-ch14` 未产出笔记），依据 `books/pssc-physics-2e/chapters/ch14.typ`、扫描页与该 agent 的 build 产物（`build/agents/new-ch14/`，含页面 PNG、`clip/` 裁剪图、`main.typ`、`out.pdf`）。逐页清单依据 `pages/` 下 PNG 文件名如实列出，并由本补写员用 ViewImage 抽查 p.241、p.253 确认；不代该 agent 断言「逐页看图」等无法证实的过程细节。

日期：2026-11-13

## 1. 章号、印刷页范围、章名与派工范围

- 章号：**第 14 章**；单章编译文件 `build/agents/new-ch14/main.typ` 用 `#counter(heading).update(13)` + `#include ch14.typ`。
- 印刷页范围：**p.241–253（13 个印刷页，全章）**；源码页界标记 `// p.241`…`// p.253` 齐全（含行内 `/* p.243 */`、`/* p.244 */`、`/* p.245 */`、`/* p.246 */`、`/* p.248 */`、`/* p.249 */`、`/* p.250 */`）。
- 章名：**`= The Particle Model of Light`**（以 `ch14.typ:1` 第一行为准）。章首页右半艺术字作 "chapter 14 / The particle model of light"（小写），按 TERMINOLOGY 口径不作大小写依据。
- 派工范围：第五批 `new-ch14`，全章 p.241–253 一次录完，无续录批次、无遗留正文。
- 章内结构：§14-1…§14-8（8 个 `==` 节标题，编号由 `series.typ` 自动生成）、Table 1（p.246 反平方实验数据，11 行）、FOR HOME, DESK, AND LAB（第 1–29 题，含带 `*` 的 short problems）、FURTHER READING（4 条书目：HOLTON & ROLLER、JAFFE、JENKINS & WHITE、MAGIE）。
- 改动文件：新建 `chapters/ch14.typ`；本笔记（补写）。临时文件在 `build/agents/new-ch14/`。未改其它文件，未 git 提交。

## 2. 逐页看图清单（p.241…p.253）

依据 `build/agents/new-ch14/pages/` 下页面 PNG 文件名列出（13 张整页渲染图）：

| 印刷页 | 页面 PNG | 主要内容 |
|---|---|---|
| p.241 | `p0241.png` | 章首页（右半大字章号／章名）、章引言：粒子模型、$3 times 10^8$ m/sec |
| p.242 | `p0242.png` | §14-1 Reflection、§14-2 Refraction 起、Fig. 14-1/14-2 |
| p.243 | `p0243.png` | 滚球模型、Fig. 14-3、Snell 定律 $sin theta_u / sin theta_l$ |
| p.244 | `p0244.png` | Fig. 14-4 频闪照片、$v_u sin theta_u = v_l sin theta_l$ |
| p.245 | `p0245.png` | Fig. 14-5 矢量图、§14-3 Source Strength and Intensity of Illumination 起 |
| p.246 | `p0246.png` | Table 1（反平方实验数据）、Fig. 14-6 双坐标图 |
| p.247 | `p0247.png` | Fig. 14-7、标准烛光／foot-candle 脚注、§14-4 Light Pressure、§14-5 Absorption and Heating |
| p.248 | `p0248.png` | §14-5 续、§14-6 Some Difficulties with the Particle Theory |
| p.249 | `p0249.png` | §14-7 The Speed of Light and the Theory of Refraction 起（Fizeau／Cornu） |
| p.250 | `p0250.png` | Fig. 14-8（Fizeau 频闪盘）、Fig. 14-9（Michelson 八面转镜，标 22 miles） |
| p.251 | `p0251.png` | 水中／二硫化碳光速实验、§14-8 The Status of the Particle Model、FOR HOME, DESK, AND LAB 起、Fig. 14-10 |
| p.252 | `p0252.png` | 第 6–14 题、Fig. 14-11 |
| p.253 | `p0253.png` | 全章末页：第 19(b)(c)–29 题、FURTHER READING 4 条书目 |

- 同目录另有 `clip/` 下 30 余张局部放大裁剪图（如 `p241a/b/first.png`、`p243eq*.png`、`p247fn/frac.png`、`table1.png`、`fig146.png`、`p250miles*.png`、`p253l1/l2.png` 等）、`c-1.png…c-15.png` 单章编译导出核对图、`main.typ`、`out.pdf`／`recheck.pdf`。
- 本补写员用 ViewImage 抽查确认 **p.241**（章首页 "chapter 14 / The particle model of light"，正文 "In Chapter 9 we built a molecular model of a gas…"）与 **p.253**（末页第 19(b)–29 题、FURTHER READING 四条书目），与 `ch14.typ` 一致；其余页以 build 产物文件名为据列出，未逐页重看。

## 3. #todofig 清单（11 处）与 #unclear 统计

Grep `ch14.typ` 的 `#todofig\(`，共 **11 处**（`14-1`…`14-11`），均带 `// FIG` 注释（类型／印刷页／图题全文／图中标注）：

| 图号 | 类型 | 印刷页 | 图题要点 |
|---|---|---|---|
| 14-1 | 照片（长时间曝光） | p.242 左栏下 | A time exposure of a ball being reflected from a steel plate. |
| 14-2 | 线条图 | p.242 右栏上 | The diffuse reflection of particles. |
| 14-3 | 照片（长时间曝光） | p.243 右栏中 | A time exposure of a ball bearing rolling from a higher to a lower surface. |
| 14-4 | 照片（频闪×2） | p.244 右栏 | Two stroboscopic pictures of the ball bearing shown in Fig. 14-3. |
| 14-5 | 线条图（矢量图） | p.245 左上 | A vector diagram illustrating what happens in Fig. 14-3 and 14-4. |
| 14-6 | 坐标图（两幅并排） | p.246 下方通栏 | 左：I 随 r 的反平方曲线；右：I 随 $1/r^2$ 的直线 |
| 14-7 | 线条图 | p.247 左上 | 点光源辐射、$4 pi r^2$ 与 $16 pi r^2$ |
| 14-8 | 线条图 | p.250 上部通栏 | Timing a light pulse with a stroboscope（Fizeau 装置） |
| 14-9 | 线条图 | p.250 中部通栏 | Michelson 八面转镜（标 22 miles） |
| 14-10 | 线条图 | p.251 下方通栏 | For Problem 2. |
| 14-11 | 线条图 | p.252 右栏 | For Problem 14. |

- 插图批次注意：14-1、14-3、14-4 为照片（宜 `crop-figure.py` 灰度裁剪）；14-2、14-5、14-6、14-7、14-8、14-9、14-10、14-11 为线条／坐标图（宜 CeTZ 重绘）。图中标注（$v_u$、$theta_u$、Intensity I、$1/r^2$、22 miles、light source、A/B/6m 等）已记在 `// FIG` 注释里。14-10、14-11 内嵌于 `#sidebar` 有序列表项中。
- **`#unclear`：0 处**（Grep `#unclear|#dnote` 全章无匹配）；**数字版注 `#dnote`：0 处**。
- 原书脚注 1 处（p.247 foot-candle 括注），用 `#set footnote(numbering: "*")` + `#footnote[…]`（`ch14.typ:131`、`:133`），属原书内容照录，非数字版注。

## 4. 疑似原书错误／存疑照录

- Grep 源码注释（`// FIG`、`#unclear`、数字版注 `#dnote`，以及「疑似／存疑／印作／照录／漏印」等词）：`// FIG` 均为常规图题登记，无 `#unclear`、无 `#dnote`、无疑似原书错误／存疑登记 → **无**。
- 说明：以上结论仅依据源码注释检索与抽查页核对，本补写员未对全章逐字重核；若需逐字核对，应另安排核对批次。

## 5. 单章编译结果

- 命令（本补写员亲自跑一次）：
  `typst compile build/agents/new-ch14/main.typ build/agents/new-ch14/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- `build/agents/new-ch14/main.typ`：`#import "/common/series.typ": *` + `#show: series` + `#counter(heading).update(13)` + `#include ch14.typ`。
- 结果：**EXIT=0，stderr 为空 —— 无错误、无警告**；输出 `verify.pdf` 共 **15 页**（模板 front matter 4 页 + 正文 11 页；页数经 `uv run python` + PyMuPDF 统计）。
- 产物写入 `build/agents/new-ch14/verify.pdf`；目录内原有 `out.pdf`、`recheck.pdf` 为前次编译产物，未改动。

## 6. 停点／剩余工作

- **p.241–253 全章录完**，含章末 FOR HOME, DESK, AND LAB（第 1–29 题）与 FURTHER READING，章内无遗留正文、无续录批次。
- 剩余工作仅为**插图批次**替换 11 处 `#todofig`（章 14 目前无 `figures/ch14-figures.typ`）。
