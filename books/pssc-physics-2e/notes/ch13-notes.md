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


---

## 2026-11-24 Part II 内容终校（只核，未修复）

核对员：ProofCh13Ch14。**本节是独立核对发现，不表示任何正文／插图已修复。** 本轮只追加本 notes；未改 `.typ`、位图或公共登记表，未编译、测试或格式化。

### 实际看图范围与证据

- 已逐页实际看完 **p.220–240 共 21 页**，以及书末 **p.681** 的 chapter 13 答案。整页证据统一在 `build/agents/ProofCh13Ch14/scans/p0220.png` … `p0240.png`、`p0681.png`（200 dpi；p.220→PDF 242，p.240→PDF 262，p.681→PDF 705）。
- 对照 `chapters/ch13.typ` 全章、`figures/ch13-figures.typ` 全部 21 个函数、11 张现有 PNG（另见 `build/agents/ProofCh13Ch14/bitmaps-1.png`、`bitmaps-2.png`）；并阅读既有整书 PDF 的相关图页渲染，`pdf-319.png` 等以**当前成书 PDF 页序**命名，不是原书页码。没有重新构建 PDF。
- 本轮包括正文、公式、四表逐格、强调、栏目 1–34 题、图题与引用、32 幅图内语义，以及 short problem 对 Answers 的关联。未核范围：无未看原书页；本轮不作版式验收，不将此记录当成对修复后产物的验收。

### 确定文字／标点／强调差异（当前 → 扫描）

| 印刷页／源码位置 | 当前 → 应按扫描恢复 | 证据 |
|---|---|---|
| p.223，`ch13.typ:85` | `correct for all pairs of materials, or` → `correct for all pairs of materials that we might use, or`（漏 `that we might use`） | `scans/p0223.png`；放大 `missing-phrase.png` |
| p.225，`:148` | 显示公式 `sin i = AC/AP and sin r = FD/PD` 末无标点 → 末加句点 | `scans/p0225.png`；`clip-225.png`（末尾句点清楚） |
| p.227，`:243` | `with a small hole in it that you can just see` → `with a small hole in it so that you can just see` | `scans/p0227.png`；`barrier.png` |
| p.228，`:274` | 仅 `_relative_ index` 斜体 → `_relative index_` 整个术语斜体 | `scans/p0228.png` 右栏 |

页界证据定位另有两处确定误置：`:388` 的 `/* p.234 */` 当前放在 `almost all of` 后，原书这些词及 `the light that falls on the plate and the prisms.` 都在 **p.233**；p.234 实际从 `approached as we used more and more plane mirrors…` 开始（`:392` 中）。`:523` 的 `// p.238` 放在题 19 前只标出右栏起点，漏掉 p.238 左栏已由题 11 的 `of incidence of 40°.` 续起；应在题 11 的 `angle` 与 `of incidence` 间标真正页界。只记录，不移动。

### 确定插图语义差异（当前 → 原书所示）

以下源码位置均指 `figures/ch13-figures.typ`；每条原书证据是本节 scans 下相应 `pNNNN.png`，当前成书证据列在括号中。这些不是字体大小、留白等版面问题。

1. **Fig. 13-3，p.223，`:99–108`**：water 手填折线（如 i=80→r=44、90→46）明显低于原书虚线末段（80° 已接近 48°，90° 接近 49°）；glass 在 80° 点处截断，原书实线继续平滑延伸至 90°。应按原图曲线恢复，保留表 1 的实验点，不以粗折线替代平滑关系。原书 water 在 40° 附近约 29°，当前置 27°也明显偏低。（`pdf-319.png`）
2. **Fig. 13-4，p.224，`:142–150`**：当前 glass 在 80°止于 1.90，原图终点约 1.95–1.97；当前 water 90°仅 1.73，原图约 1.85；原图还画了约 1.50 与 1.33 的两条水平小角度参照线（分别伸至约 45°、约 37°），当前全漏。应恢复两条参考线、曲线高度和延伸；按扫描定点，不把本记录中的读图约数当精确数据。（`current-320-323.png` 第 320 页）
3. **Fig. 13-5，p.225，`:162–195`**：A 与 D 没落在各自光线上，AC、FD 因而不是正文所述半弦；B、E 被置于法线伸出圆周之外的位置而非上／下圆周交点；角弧没有正确围住入射／折射角。应恢复 **A=入射线与圆交点、D=折射线与圆交点、B/E=法线与圆交点、C/F=半弦垂足**，箭头沿光线朝 P／离 P。（`pdf-323.png`）
4. **Fig. 13-6，p.225，`:209–210`**：当前在 A 外侧多了一截错误角弧／短竖线；原图 A 无该笔画。A/B/C、a/b/c 与 C 直角本身齐全，应去掉新增笔画而不动其字母。（`pdf-323.png`）
5. **Fig. 13-8，p.226，`:227–244`**：当前入射与出射段斜率并不相等，不能严格平行；四个角弧位置／扇区错误，部分成了界面另一侧的散弧。原图两外侧光线平行，角标各自夹在光线与法线之间；应恢复这组关系。（`current-325-327.png` 第 326 页）
6. **Fig. 13-10，p.228，`:263–280`**：当前 glass/air/water 四个角弧同样没有夹在对应射线与法线间（glass 上方与 air 下方弧都跑到右侧）；应按原图恢复四个角扇区与法线，不只移动文字。光线顺序 glass→air→water 与三层名称无遗漏。（`pdf-329.png`）
7. **Fig. 13-12，p.230，`:301–323`**：树基现在处在水面以下，岸线也下沉；两条树的反向延长虚线不与鱼眼所收的对应水中光线共线；只剩孤立三角形“树像”，漏掉原图向远处延伸、呈明显压缩的树干虚像；游泳者的虚像完全没有，`:323` 反向延长线仍留在水下。应恢复岸在水面以上、树的三条代表性入眼光线及其共线虚延长、空中的压缩树像、游泳者在水面以上的对称虚像及对应反射线。（`current-332-334.png` 第 332 页）
8. **Fig. 13-17，p.233，`:333–358`**：当前 (a)/(b) 棱镜被画成中央板左右的两片侧翼，而原书是板**上下**相接的棱镜／细分棱镜；中央平板区域的非轴光线也被折弯，原书中央平板光束保持水平。原书 (a) 大块共同会聚区、(b) 更小区、(c) 单个焦点的递进被当前多次人为拐点替代，(c) 焦点之后又拐折。应按三子图分别恢复，而不能通用同一九射线公式。（`current-335-337.png` 第 337 页）
9. **Fig. 13-20/21/22，p.234–235，共用 `lens()` `:50–54` 与 `:370–443`**：现有“透镜”实际成断开的尖片而非闭合双曲面边界；13-20 所需左右曲率不等没有体现；13-21 的 `smallLeft` 两支调用完全相同，未实现翻转；13-22 两幅也用同一形状，半径 9/6→6/3 的曲率变化缺失。13-20 的焦后延长线回到与原射线同侧，原图通过焦点后保持直线到另一侧；13-21/22 则缺原图焦后短直线延伸。应分别恢复曲面、曲率／翻转与连续光路。（`current-338-340.png` 第 339 页；`current-341-343.png`）
10. **Fig. 13-23，p.236，`:453–483`**：`bot=19` 与 `ax=19` 相同，使像箭头成为零长，H_i 落在轴上；主射线从 F₁ 又折回轴、另一支出镜后反而上倾；S_o 当前画到透镜中心（并与 f 重叠），原书 **S_o 是物到 F₂**。两侧阴影也不是原图成对的相似三角形。应恢复向下的实像、两条主射线在同一像顶相交、一支出镜后水平、正确四段距离 S_o/f/f/S_i。（`pdf-343.png`）
11. **Fig. 13-24，p.237，`:508–515`**：原图只有一条入射、一条折射及界面／法线；当前额外画了两条射线，且下方箭头朝界面而非离开。标 1/2/3/4 的四扇区随之错位。应按原图恢复：上方入射线与法线夹角为 2，下方折射线与法线夹角为 4，与 Answers 题 1 对应；正确直角小方框不能由射线冒充。（`pdf-344.png`）
12. **Fig. 13-25，p.237，`:527–528`**：原图光线无箭头，折射前后明显有折角；当前加了指向右下的箭头，且两段几乎直线。应去掉新增方向提示，恢复原图的折角（左右介质判断依赖此折角）。（`pdf-344.png`）
13. **Fig. 13-26，p.237，`:547–558`**：右下 air 光线当前箭头**远离**界面，原书应从右下**朝**界面；上方射线几何不是原图与法线／界面各 45°，四个角弧也错位。保留 45°/45°/30°/60° 字样但须恢复实角与方向，不能只留数字。（`pdf-345.png`；原图局部 `clip-237.png`）
14. **Fig. 13-28，p.238，`:597–599`**：60° 本身保留，但角弧使用与 13-8/10/26 同一错误起点模式；应从交点围住法线到入射线的 60°区域，标签落该区域。射线应止于 water/glass 界面，不能提前给出题 22 要求补画的后续光路。
15. **Fig. 13-29，p.239，`:37–47` 与 `:613–637`**：通用 beam 只给上下缘各一个箭头，漏掉题文明定的**单／双箭头对应编码**；(a) 出射应向下平移而不是同高；(b) 上出射与下出射应分别占不同横区，当前两束同横区；(c) 原图两出射束起始范围互相重叠，当前硬切不重叠；(d) 原图上下两束均平行，当前上束自身交叉。应逐面板恢复边缘配对、偏移、分束范围与单／双箭头，不是排开即可。（`pdf-348.png`）
16. **Fig. 13-30，p.239，`:650–660`**：三段都标 5 cm，当前却取高度 9/14/9，棱镜斜面也接近 30°于水平，原书约 60°于水平、三段等高。应按 30°-60°-90°与等高三段恢复几何关系。（`pdf-348.png`；`clip-239.png`）
17. **Fig. 13-31，p.239，`:673`**：当前两斜边与水平约 32°，不符合题设的两块 45° 棱镜；应恢复上下两块等腰直角三角形（中央分隔线保留），四根水平入射光无遗漏。（`current-348-350.png` 第 349 页）
18. **Fig. 13-32，p.240，`:690–712`**：同样漏掉单／双箭头，丢失区分正倒像的条件；(a) 原图在**箱出口处**已收至一点后立即发散，当前先在箱外会聚再发散；(c)/(d) 出射束同为较窄平行光，但 (c) 的单／双对应颠倒、(d) 未颠倒，当前两幅完全相同。应恢复各边身份及箱出口会聚位置。（`pdf-350.png`）

Fig. 13-27 的 A/B、折角朝离法线方向与箭头、Fig. 13-28 的层名／60°数字本身，以及全部 11 张位图内的光束、色名、(a)(b)(c)、φ、角尺刻度与箭头，未发现确定丢失。Fig. 13-13/14/15/16 虽属线图内容，当前保存为扫描裁剪；本轮未擅自更改其既有媒介选择。

### Answers、原书如此与排除项

- p.681 的 Chapter 13 答案题号 **1、2、4、5、7、8、9、12、16、21、24、29、30、32**，与本章 14 个星号题完全对应；各条文字与数字（含 `n = √3/√2 = 1.2`、`63°`、`0.25 cm`）与扫描一致，不改数字。题 12 图的 air/glass、右下入射／左下反射／左上折射关系与 `answers-figures.typ:79–98` 一致；但 `answers.typ:250` 新增的编号 `AN-2` 及图题 `air / glass` 原书没有，原书仅在 `12.` 后直接放无编号图，应按无编号图呈现，勿把新增图题当原文。
- p.229 临界角段引 Fig. 13-11、p.238 题 12 `(Section 5.).`、p.237 题 6 `(a)What`、p.236 两处 S_i S_o / S_o S_i 次序不同，均复核为原书如此。沿用旧记录，不擅自“纠正”。
- 放大确认 p.237 题 6(b) 原书确为 **1.000**（不是 1.0000），p.236 第一条透镜关系式末确为**句点**（不是逗号）：当前照录正确，勿误改。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.220–240；成书 PDF 页 305–338（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：32 个图位（CeTZ 函数 21 个，其中相对复核前改动 21 个）；图类订正见第十五节。带 * 题 14 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：公式 `sin i/sin r` 被解析成 `sin(i/sin) r` 的错误已修（§13-5、§13-8）；Fig. 13-3 玻璃点按 Table 1 取值（原书图上点位略低，已标注）。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
