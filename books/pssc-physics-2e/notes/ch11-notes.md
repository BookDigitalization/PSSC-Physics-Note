# ch11 录入报告（How Light Behaves，印刷页 p.188–199）

录入员批次：new2-ch11（2026-11-13）。改动文件：`books/pssc-physics-2e/chapters/ch11.typ`（新建）、本报告、`build/agents/new2-ch11/` 下临时文件（main.typ、zoom.py、clip 图、渲染页、编译输出）。未动其它任何文件，未 git。

## ① 完成页范围与逐页看图清单

全章 12 页（p.188–199）全部看图录入，逐页用 ViewImage 查看渲染图（200 dpi）：

| 印刷页 | PDF 页 | 看图 | 内容 |
|---|---|---|---|
| p.188 | 210 | ✔ | 章首（右半为大章号装饰，未录）、引言段、11-1 Sources of Light |
| p.189 | 211 | ✔ | 11-1 续、11-2 Transparent, Colored, and Opaque Materials |
| p.190 | 212 | ✔ | 11-2 续；图 11-1、11-2a、11-2b |
| p.191 | 213 | ✔ | 11-2 续、11-3 Reflection；图 11-3 |
| p.192 | 214 | ✔ | 11-3 续；图 11-4 |
| p.193 | 215 | ✔ | 图 11-5、11-4 Light-Sensitive Devices、11-5 Invisible Light |
| p.194 | 216 | ✔ | 11-5 续、11-6 How Light Travels |
| p.195 | 217 | ✔ | 11-6 续（图 11-6 在 p.194 右栏下部）、11-7 Diffraction；图 11-7、11-8 |
| p.196 | 218 | ✔ | 11-7 续；图 11-9a、11-9b |
| p.197 | 219 | ✔ | 11-7 续、11-8 The Speed of Light；图 11-10、速度公式 |
| p.198 | 220 | ✔ | FOR HOME, DESK, AND LAB 第 1–10 题 |
| p.199 | 221 | ✔ | 第 11–19 题、FURTHER READING |

另对以下疑难点用 PyMuPDF clip 放大到 450 dpi 复核（脚本 `build/agents/new2-ch11/zoom.py`）：
- p.197 公式 `c = (2 × 1.47 × 10^11 m)/(980 sec) = 3.00 × 10^8 m/sec`（分子、分母、结果逐一确认）
- p.197 "16 min 20 sec rather than 22 min as Roemer found"、"1.47 × 10^11 meters"
- p.194 "1.5 × 10^11 meters"
- p.189 "a thick stack of ten or twenty pieces of clear glass"、_absorbed_ 斜体
- p.199 第 18 题 "4.8 × 10^3 km"、2.7 sec；第 19 题 "1.5 × 10^11 m"、"2.3 × 10^11 m"
- p.198 第 1 题 "Chrome trim on car"（非 Section trim）
- p.197 左栏续句 "did not assume that the plane was beyond the point where we saw it, because we believe that light travels fast indeed!"

## ② #unclear 与 todofig 清单

**#unclear：无。** 全部文字、数字、公式在 200–450 dpi 下均确认可读。

**#todofig：12 处**（正文录入批次一律占位，待插图批次）：

| 图号 | 类型 | 印刷页 | 图题（照录于源码注释） |
|---|---|---|---|
| 11-1 | 照片 | p.190 左上 | This photograph shows the apparent bending of a meter stick… |
| 11-2(a) | 照片 | p.190 左中 | The "floating" coin. See Fig. 11-2(b). |
| 11-2(b) | 照片 | p.190 左下 | The position of camera and containers used in photographing… |
| 11-3 | 照片 | p.191 下部（通栏） | Regular and diffuse reflection. … |
| 11-4 | 照片 | p.192 下部（通栏） | Nearly perfect reflection. Is the picture right-side up? … |
| 11-5 | 照片 | p.193 左上 | Photograph of a flatiron taken by its own invisible "light." … |
| 11-6 | 照片 | p.194 右下 | The formation of shadows. … |
| 11-7 | 照片 | p.195 右上 | Light beams are invisible. … |
| 11-8 | 照片 | p.195 右中 | If fine particles are introduced into the air, as above, … |
| 11-9(a) | 照片 | p.196 左下 | A simple way to observe diffraction. |
| 11-9(b) | 照片 | p.196 右上 | A diffraction pattern similar to one seen through a slit formed by two fingers. … |
| 11-10 | 照片 | p.197 左上 | Shadow of a small hole. … |

全章 12 图均为照片（无线条图）。编号说明：原书图注作 `11-2a`/`11-2b`、`11-9a`/`11-9b`，正文引用作 `Fig. 11-2(a)`、`Fig. 11-9 (a)` 等；todofig 编号取正文引用写法（`11-2(a)` 等），图题逐字照录，已在源码注释说明。图题无编号前缀问题。

## ③ 疑似原书错误

无发现。公式数值自洽（2 × 1.47 × 10^11 / 980 ≈ 3.0 × 10^8 m/sec）。

## ④ 新发现的表外写法

- 本章节标题层级：章首引言段无节号（= 之后、11-1 之前的段落），与 ch02 开头一致，无需新登记。
- 图注子图编号 `11-2a`/`11-2b`（无点、无括号）与正文引用 `Fig. 11-2(a)` 并存，同 ch02 的 `Fig. 2-5` 情形，建议照录（已在源码注释记录，未改 TERMINOLOGY——按简报由主会话统一登记）。

## ⑤ 单章编译结果

`typst compile build/agents/new2-ch11/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（Exit 0，无任何输出）。导出 c-5…c-13 共 9 页 PNG，与原书 p.188–199 逐段核对：文字、公式、图题、题号、数字（含全部指数）均一致。

## ⑥ 结构说明（供主会话核对）

- 章末 Problems 即 FOR HOME, DESK, AND LAB 栏目（编号 1–19，无独立 Problems 节），按任务要求全部并入 `#sidebar`；带 `*` 的第 1、2、4、11、12、13 题用 `#short-problem("11-1"/"11-2"/"11-5"/"11-6")`。
- 第 1 题对象列表（Camera／Chrome trim on car 等）用 grid 两列重建。
- FURTHER READING 用 `=== FURTHER READING`（不编号），书目格式照录（全大写作者名、斜体书名）。
- 页界标记：段间 `// p.188`…`// p.198`；段中跨页 6 处用 `/* p.N */` 行内注释（p.189→190、190→191、191→192、193→194 含断词 elec-tric、194→195、195→196、196→197）；sidebar 内 p.198→199 界标在第 14 题条目起始处（`// p.199` 行，位于枚举项之间，符合 ch02 惯例）。

## ⑦ 障碍与停点

无障碍。本段之外未录入的页：无（全章 12 页完整）。Part II 扉页 p.187 由 main.typ 处理，未写。后续插图批次需处理 12 张照片的裁剪（均为半色调照片，建议灰度位图）。
