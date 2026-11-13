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

---

# ch13 续录报告（第 13 章 Refraction，p.231–240 收尾）

录入员批次：cont-ch13
日期：2026-11-13

## 1. 完成页范围与看图清单

- 续录 p.231–240，本章（p.220–240）现已完整：§13-8 后半、§13-9、§13-10、§13-11、
  Table 4、Fig. 13-13…13-32、FOR HOME, DESK, AND LAB（第 1–34 题）、FURTHER READING。
- 断句处理：p.230 末句 "This aperture produces a" 在同一段末尾以行内标记接上
  `/* p.231 */ narrow beam of light.`，p.230 段落其余文字未改。
- 改动文件：`books/pssc-physics-2e/chapters/ch13.typ`（只在末尾续写 + 接断句）；本报告。
  临时文件（渲染页、放大 clip、单章编译）在 `build/agents/cont-ch13/`。未改其它文件，未 git。
- 逐页看图清单（200 dpi 整页全部看过，另 350–700 dpi 局部放大）：
  - p.231 整页 + 右栏上下两段 + 左栏三图及图注
  - p.232 整页 + 左栏（Table 4 逐位核对）+ 右栏首段 + 图 13-16 三组小图
  - p.233 整页 + 左栏上段 + 右栏图 13-17
  - p.234 整页 + 右栏三图及图注
  - p.235 整页 + 左栏（透镜公式）+ 右栏图 13-21、13-22
  - p.236 整页 + 左右栏两处公式段；图 13-23 标注
  - p.237 整页 + 左右栏上下段（第 1–11 题、图 13-24/13-25/13-26）
  - p.238 整页 + 左右栏上下段（第 11–26 题、图 13-27/13-28）；第 12 题句末标点放大 700 dpi
  - p.239 整页 + 图 13-29 四格 + 右栏图 13-30、13-31 与第 27–30 题
  - p.240 整页 + 左栏第 31–34 题 + 右栏 FURTHER READING
- OCR 文字层未复制；页码映射由 `scripts/render-pages.py`（p.231→PDF 253 … p.240→PDF 262）。

## 2. #unclear 清单

无。所有字句均放大确认后录入；无黄底标注。

## 3. #todofig 清单（本批新增 20 处，均带 // FIG 注释）

| 图号 | 类型 | 印刷页 | 图题要点 |
|---|---|---|---|
| 13-13 | 照片×4 | p.231 左栏上 | Light bent by passing through a glass block with non-parallel faces. |
| 13-14 | 照片 | p.231 左栏中 | A beam of white light diverging … The divergence is exaggerated.（incident beam / refracted beam） |
| 13-15 | 照片+线条图 | p.231 左栏下 | The dispersion of white light by a prism into a colored spectrum.（(a) Aperture、Screen 与光谱色标；(b) white→violet/green/red） |
| 13-16 | 照片×3 组 | p.232 下部通栏 | Experiments with a prism. (a)(b)(c) …（长图注全文照录） |
| 13-17 | 线条图 | p.233 右栏 | Construction of a lens by the process of subdividing prismatic sections. |
| 13-18 | 照片×3 | p.234 右栏上 | The experiments diagramed in Fig. 13-17. |
| 13-19 | 照片 | p.234 右栏中 | Convergence of light by a cylindrical lens … focus along a line. |
| 13-20 | 线条图 | p.234 右栏下 | A lens with surfaces of unequal radii.（标 f） |
| 13-21 | 线条图 | p.235 右栏上 | The principal foci of a lens. …（axis、f） |
| 13-22 | 线条图 | p.235 右栏中 | The shorter the radius of the surface of a lens, the shorter the focal length.（R = 9/6、6/3） |
| 13-23 | 线条图 | p.236 顶部通栏 | The formation of a real image by a converging lens.（H_o、F_1、F_2、S_o、S_i、f、H_i） |
| 13-24 | 线条图 | p.237 左栏 | For Problem 1.（surface、1、2、3、4） |
| 13-25 | 线条图 | p.237 左栏下 | For Problem 4.（surface） |
| 13-26 | 线条图 | p.237 右栏 | For Problem 7.（45°、45°、substance X、30°、60°、air） |
| 13-27 | 线条图 | p.238 左栏 | For Problem 16.（A、B） |
| 13-28 | 线条图 | p.238 右栏 | For Problem 22.（water / glass / air，60°） |
| 13-29 | 线条图 | p.239 顶部通栏 | For Problem 26.（(a)–(d) 四盒与出射光束） |
| 13-30 | 线条图 | p.239 右栏 | For Problem 27.（三段 5 cm） |
| 13-31 | 线条图 | p.239 右栏下 | For Problem 28.（平行光射入 45° 棱镜） |
| 13-32 | 线条图 | p.240 顶部通栏 | For Problem 34.（(a)–(d) 四盒与出射光束） |

本章累计 32 处 todofig（13-1…13-32），全部留在插图批次处理。

## 4. 疑似原书错误 / 存疑点

- p.238 第 12 题句末作 "(Section 5.)."——右括号后又多一个句点（700 dpi 放大确认，非污点）。
  已照录，未改。
- p.237 第 6 题 "(a)What are the sines …" 缺 (a) 与 What 之间的空格（扫描如此），照录。
- p.236 两处同一关系式写法次序不同：左栏印 $S_iS_o = f^2$，右栏印 $S_oS_i = f^2$；内容等价，照录不统一。
- p.231 图 13-15 图注下方有一个孤立短竖线（印刷瑕疵），未录。
- p.239 第 29 题 "(Section 10.)" 前空格略紧，按正常空格录；无实质差异。

## 5. 表外写法（新发现，未改源码，待登记）

- 角度一律用 Unicode `°`（4°、30°、41.8°、90° 等），与本章前批一致；三棱镜写法照原书
  "30°-60°-90°"（原书用短横连接）。
- 习题图内嵌在 `#sidebar` 的有序列表项中（`+ #todofig(...)`），沿用 ch02 p.18 的处理。
- 带 * 的题用 `#short-problem("13-N")`，N 取该题括注的 Section 号（1→13-1、5→13-5、
  6→13-6、7→13-7、8→13-8、10→13-10、11→13-11），与本章 11 节编号一一对应。
- 本章 Problems 即 FOR HOME, DESK, AND LAB 栏目（无独立 Problems 标题），故按任务要求并入
  `#sidebar`，未另用 `#exercise("13")`；FURTHER READING 用 `=== FURTHER READING`（同 ch11）。

## 6. 单章编译结果

- `build/agents/cont-ch13/main.typ`（`#counter(heading).update(12)` + include ch13.typ）
- `typst compile … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**，
  共 22 页（模板 front matter 4 页，正文 18 页）。
- 导出 80/140 ppi PNG 逐段核对：续录段文字、Table 4 六色数值、五处公式
  （透镜公式、$S_iS_o=f^2$、$S_oS_i=f^2$、两处 $H$ 比）、34 道题号连续、图注与页界均一致。
- 公式核对：`1/f = (n-1)(1/R_1 + 1/R_2)` 渲染为真分数与自适应括号；行内 $H_i/H_o$ 等为小型
  分式，与扫描排式相符。

## 7. 障碍

- 无。Git Bash 偶发 `add_item … failed` 崩溃，重跑即过；PyMuPDF 输出
  `unknown keyword: 'Qq'` 为扫描页无害解析警告，不影响图像。

## 8. 本章状态

- p.220–240 全部录入完毕；章末无遗留正文。剩余工作仅为插图批次替换 32 处 todofig。

