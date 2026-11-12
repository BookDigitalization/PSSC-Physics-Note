# ch13 录入报告（第 13 章 Refraction，前半）

录入员批次：new-ch13a
日期：2026-11-12

## 1. 完成页范围与看图清单

- 录入 p.220–230（章 13 全章 p.220–240 的前 11 页）；p.231–240 未动，留给后续批次。
- 改动文件：新建 `books/pssc-physics-2e/chapters/ch13.typ`；新建本报告；临时文件在 `build/agents/new-ch13a/`。未改其它文件，未 git。
- 逐页看图清单（200 dpi 整页，全部看过；局部另放大 300–350 dpi）：
  - p.220 整页 + 顶部/中段/底部放大（章首页装饰右半未录入正文，图注在照片上方）
  - p.221 整页 + 右栏放大（确认结论段措辞）
  - p.222 整页 + 右栏放大（结论 (2) 是 *reflected* pencil，不是 refracted；表 1 数值逐字核对）
  - p.223 整页（Fig. 13-3 图注在图下方）
  - p.224 整页（表 2 数值逐字核对）
  - p.225 整页（公式段）
  - p.226 整页（表 3 数值逐字核对）
  - p.227 整页
  - p.228 整页
  - p.229 整页 + 左栏、右栏放大（确认"angle of incidence of 41.8°"及临界角公式块的 we get / or 对齐排版）
  - p.230 整页 + 图 13-12 图注放大（图注逐字核对）
- OCR 文字层未复制；页码映射经 `scripts/render-pages.py`（p.220→PDF 242 等）。

## 2. #unclear 清单

无（本次没有需要黄底标注的字；个别可疑处均已放大确认后照录）。

## 3. #todofig 清单（12 处，均带 // FIG 注释）

| 图号 | 类型 | 印刷页 | 图题要点 |
|---|---|---|---|
| 13-1 | 照片 | p.220 | Light passing from air into water.（图注在照片上方） |
| 13-2 | 照片×4 | p.221 | The refraction of light entering glass at different angles of incidence.（图注在照片上方） |
| 13-3 | 曲线图 | p.223 顶部通栏 | Graph of r versus i.（air 直线 / water 虚线 / glass 实线带点） |
| 13-4 | 曲线图 | p.224 顶部通栏 | Graph of i/r versus i.（air to glass 实线 / air to water 虚线） |
| 13-5 | 线条图 | p.225 | The geometry of refraction from which Snell's law is found. |
| 13-6 | 线条图 | p.225 | The sine of angle A is a/c. |
| 13-7 | 照片 | p.226 | Light passing through a block of glass with parallel faces. |
| 13-8 | 线条图 | p.226 | The angles and their relations for light passing through a block of glass with parallel faces. |
| 13-9 | 插图 | p.228 | The reversibility of light paths. |
| 13-10 | 线条图 | p.228 | Light passing from glass to water through a layer of air. |
| 13-11 | 照片 | p.229 | Pencils of light entering a glass prism from the lower left. … |
| 13-12 | 线条图 | p.230 下部通栏 | The effect of refraction and total reflection on the images seen by a fish. …（长图注，含括号说明） |

注意：13-1、13-2 的图注在原书印于**照片上方**；其余在图下方。图注文字均照录，编号前缀由 `todofig` 自动生成。

## 4. 疑似原书错误 / 存疑点

- 未发现需登记的原书数字错误。表 1、表 2、表 3 数值均与扫描逐字一致。
- p.229 左栏"at the particular angle of incidence of 41.8°."——初读以为是"equal of"，放大后确认为"of"，照录。
- p.222 结论 (2) 为 "the *reflected* pencil is described by the ordinary laws of specular reflection"（不是 refracted），已放大确认，照录。
- p.229 右栏 "In general for light going from medium 1 into medium 2 as in Fig. 13-11, the critical angle…"——此处引用 Fig. 13-11（棱镜照片），与文意略不贴切但为原书原文，照录。
- p.226 表 3 "Glass*" 的值域 "1.5-1.9" 用连字符，照录。
- p.220 图 13-1 图注末尾扫描显示"water.,"两点状痕迹，按常规录为 "water."（放大后无法确认第二个点，按印刷错误处理为句点）。

## 5. 表外写法（新发现，未改源码，待登记）

- 本章节标题编号 13-1…13-8 由 series.typ 自动生成，节标题文字未含编号，与既有口径一致。
- 原书斜体强调（refraction、incident pencil、angle of incidence、index of refraction、total internal reflection、critical angle 等）一律 `_…_`，与 TERMINOLOGY 待定表建议一致。
- p.222 的第一定律斜体句带 `*` 脚注（"In some crystalline substances…"），沿用 ch02 口径：`#set footnote(numbering: "*")` 后 `#footnote[...]`。表 3 的 "Glass*" 表注也用 `#footnote`（同为 * 号）。
- 行内比值 `i/r`、`sin i/sin r`、`AC/FD` 用 `$…\/…$` 斜杠形式（未给章文件加行内分式 show 规则，遵守 TERMINOLOGY"章文件不得自带 show 规则"）。
- 多字母线段记号（AB、ED、AC、FD、AP、PD）按 ch03/ch12 口径写成空格分隔 `$A B$`；显示公式中用 `(A B)/(E D)` 形式的真分数。

## 6. 单章编译结果

- `build/agents/new-ch13a/main.typ`（`#counter(heading).update(12)` + include ch13.typ）
- `typst compile … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**，输出 14 页（正文 10 页）。
- 导出 PNG（c-5…c-14）逐段与原书 p.220–230 核对：文字、公式、三张表的数值、图注、页界均一致。核对中发现并修正两处公式解析问题（`A B/E D` 需写成 `(A B)/(E D)`，否则渲染成 `A^(B/E)D`；`n_wg` 式同样处理）。

## 7. 障碍

- 无实质障碍。Git Bash 偶发 `add_item … failed` 瞬时崩溃，重跑即过，不影响产物。

## 8. 停点

- 本批止于 p.230 末行 "This aperture produces a"（§13-8 第二段中间，句未完）。
- 待下一批次从 p.231 起（§13-8 后续段落、Fig. 13-13…13-15、白光色散及章末 Problems 等）继续，衔接点已在源码尾部注释标明。
