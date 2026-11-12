# ch07 录入报告（前半）— Mass and the Elements（p.105–114）

录入员：第 7 章录入员（前半批次）｜范围：印刷页 p.105–p.114（共 10 页，Part I — The Universe，章 7 开头，§§7-1～7-6 前半）
章文件：`books/pssc-physics-2e/chapters/ch07.typ`（新建，后续批次在文件末尾续写 p.115–124）

---

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.105–p.114 全 10 页，未跳页、未扩大到 p.115+。** 章内实际录入到 §7-6 `Chemical Analysis and Synthesis` 第三个自然段止（p.114 右栏末行 `…as there are kinds of mixtures.`），与扫描页末位置一致。

逐页确实用 `ViewImage` 看过图（200 dpi 整页 + 400–600 dpi 局部放大），页码取自源码 `// p.N` / `/* p.N */` 标记：

| 印刷页 | 源码页界标记 | 整页图 | 放大核对部位 |
|---|---|---|---|
| p.105 | `// p.105` | `pages/p0105.png` | `p105_top.png`（§7-1 标题与首段）、`p105_p2.png`（首段措辞） |
| p.106 | `/* p.106 */`（"number of" 与 "pieces" 之间） | `pages/p0106.png` | `p106_fig71a.png`（图 7-1a 图内标注：10 Beqa / 6 Beqa / ½ Beqa / 20 Beqa、PREHISTORIC EGYPTIAN BALANCE、circa 5000 B.C.、RED LIMESTONE BEAM, LENGTH: 3.35 in. = 8.5 cm；图题）、`p106_fig71b.png`（图 7-1b 图题）、`p106_R1.png`（右栏正文、引号） |
| p.107 | `/* p.107 */`（"equilibrium" 与 "even though" 之间） | `pages/p0107.png` | `p107_top.png`（左栏首段）、`p107_mid.png`（gravitational masses 段）、`p107_sevres2.png`（Sèvres 拼写与重音）、`p107_foot.png`（脚注 0°/100°）、`p107_R2.png`（右栏 brass sets 段） |
| p.108 | `/* p.108 */`（"common" 与 "objects" 之间） | `pages/p0108.png` | `p108_tableL.png` / `p108_tableR.png`（表 1 两个面板逐行）、`p108_txtL1.png`（$10^-7$ / $10^-11$）、`p108_txtR1.png`（"heft" 引号） |
| p.109 | `/* p.109 */`（"Unlike" 与 "the pull" 之间） | `pages/p0109.png` | `p109_cap73a.png`（图 7-3a 图题：5 × 10⁻¹¹ kg / 2 × 10⁻⁴ kg）、`p109_cap73b.png`（图 7-3b 图题）、`p109_dens1..4.png`（density / average 斜体、visible 之前段落） |
| p.110 | `/* p.110 */`（"considering" 与 "only" 之间） | `pages/p0110.png` | `p110_topL.png`（ρ_local = Δm/ΔV 公式）、`p110_topR.png`（*visible* 斜体）、`p110_cap74L2.png`（图 7-4 图题放大数 20X / 8X / 100X） |
| p.111 | `/* p.111 */`（"do not" 与 "give" 之间） | `pages/p0111.png` | `p111_tabL.png` / `p111_tabR.png`（表 2 两个面板逐行、kg/m³ 与 gm/cm³ 表头斜体） |
| p.112 | `/* p.112 */`（"about" 与 "3 × 10²⁴ kg" 之间） | `pages/p0112.png` | `p112_cap75.png`（图 7-5 图题：1.89 × 10⁵ meters、Luzon、NASA） |
| p.113 | `/* p.113 */`（"Our" 与 "knowledge" 之间） | `pages/p0113.png` | `p113_topL.png`（heft / span / pulse 段）、`p113_cap76.png`（图 7-6 图题：1.6 × 10³ meters、Empire State Building 400 meters） |
| p.114 | `/* p.114 */`（"balance" 与 "pan" 之间） | `pages/p0114.png` | `p114_L2.png`（a part in a billion / one microgram）、`p114_L4.png`（nuclear laboratory 段）、`p114_R1.png` / `p114_R2.png`（§7-6 首两段，foodstuff / charry 拼写） |

章名另核对了**只读的目录页**（不录入）：`contents/raw-0016.png`（Contents xiii）作 `chapter 7 Mass and the Elements`，与章首页 p.105 右半艺术字 `Mass and the elements` 大小写不同——按 `common/TERMINOLOGY.md`「章标题按目录 Title Case」取 **Mass and the Elements**。目录中本章八个节名为：Matter and Its Measure／Mass in the Balance／The Meaning of Mass／Indirect Mass Measurement: Density／Conservation of Mass and Conservation of Matter／Chemical Analysis and Synthesis／The Elements／Spectrum Analysis（后两个在 p.115+，本批次未录）。

页眉（`106 Chapter 7 · MASS AND THE ELEMENTS`、`7-4 • INDIRECT MASS MEASUREMENT: DENSITY 111` 等）按 TERMINOLOGY「页眉混入正文删除」不录入；p.105 右半 `chapter 7 / Mass and the elements` 大字装饰不是正文，不录入。双栏一律按"先左栏到底、再右栏"重排；同一页内的跨栏词（`tempera-ture`、`consider-ing`）按断字还原为整词，跨**页**的处理见 ② 说明。

**改动/新建文件（仅限允许范围）**：
- 新建 `books/pssc-physics-2e/chapters/ch07.typ`
- 新建 `books/pssc-physics-2e/notes/ch07-notes.md`（本文件）
- `build/agents/new-ch07a/` 下临时文件：`pages/`（p0105–p0114.png）、`contents/`（目录核对页）、`clips/`（全部放大图）、`clip.py`、`crop.py`、`dump.py`、`fixexp.py`、`count.py`、`mathtest.typ/.png`、`main.typ`、`out.pdf`、`c-5..11.png`、`hi-*.png`

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`、`build/pssc-physics-2e.pdf`；未执行 git 任何命令。

---

## ② #unclear 与 todofig 清单

**`#unclear`：0 处。** 10 页正文、数字、指数、表值、图题在 200 dpi 整页 + 400–600 dpi 放大下均可辨认，未凭 OCR 或常识补写。

**`#todofig`：8 处**（本批次不重绘，均按"图题全文照录 + 紧邻 `// FIG 7-N:` 注释"写入）：

| 图号 | 源码位置 | 类型 | 印刷页 | 图题要点 |
|---|---|---|---|---|
| 7-1a | ch07.typ `// p.106` 后 | 照片（史前石灰岩天平与石砝码） | p.106 | Naqada 史前墓、7000 年、beqa 单位；`(Photo Courtesy: Science Museum, London.)` |
| 7-1b | 同上 | 线条图（埃及木制天平与青铜砝码线描） | p.106 | 3500 年前、`(From Singer, Holmyard, and Hall, "A History of Technology," Oxford University Press.)` |
| 7-2 | `// p.107` | 照片（现代分析天平） | p.107 右栏 | "a part in a million" |
| 7-3a | `// p.109` | 照片（石英丝超微量天平） | p.109 右栏 | 5 × 10⁻¹¹ kg，载重上限 2 × 10⁻⁴ kg |
| 7-3b | 同上 | 照片（秤盘与一角硬币对比） | p.109 右栏 | `(Photos Courtesy: Microtech Services Co.)` |
| 7-4 | `// p.110` | 照片（四幅拼图：葡萄干面包／海滩砂 20X／花岗岩 8X／铁金相 100X） | p.110 通栏 | `(Photograph of iron: Courtesy British Cast Iron Research Association.)` |
| 7-5 | `// p.112` | 照片（Faith 7 飞船拍摄地球） | p.112 通栏 | 1.89 × 10⁵ m、Luzon、`(Courtesy: NASA.)` |
| 7-6 | `// p.113` | 照片（亚利桑那大峡谷） | p.113 通栏 | 平均深 1.6 × 10³ m、`(Courtesy: Ewing Galloway.)` |

图 7-1 在正文中只以 `(Fig. 7-1)` 引用，原件分 a/b 两幅、图题分别以 `7-1a`、`7-1b` 开头。按 ch02 的既定处理（`#fig`/`#todofig` 自动输出 `Fig. 7-N`），caption 去掉了开头的 `7-1a `/`7-1b ` 编号前缀，其余逐字照录；图号本身仍保留 a/b 后缀。**此条与 ch02 同类处理一致，但未在 `REVISIONS.md` 登记过 a/b 变体，建议主会话补登记。**

**跨页/跨栏位置与处理**（页界均落在段落中间，用行内 `/* p.N */`）：
- p.105→106：`…the number of/* p.106 */ pieces…`
- p.106→107：`…remain in equilibrium/* p.107 */ even though…`
- p.107→108：`…a few common/* p.108 */ objects…`
- p.108→109：`…a new location. Unlike/* p.109 */ the pull toward the ground…`
- p.109→110：`…by considering/* p.110 */ only a small increment…`（原件为 `consider-` / `ing` 跨页断字，已拼回整词）
- p.110→111：`…nonuniformities do not/* p.111 */ give…`
- p.111→112：`…is about/* p.112 */ 3 × 10²⁴ kg.`
- p.112→113：`…from the simple balance. Our/* p.113 */ knowledge…`
- p.113→114：`…on either balance/* p.114 */ pan.`

---

## ③ 疑似原书错误 / 存疑照录

未发现必须订正的印刷错误；以下三点按"存疑照录"处理，供主会话判断：

1. **p.107 §7-2**：`by 500-gram masses we mean identical masses, any two of which will balance the standard kilogram.` 措辞绕（500 g 砝码两个正好 1 kg，数值自洽），照录。
2. **p.111 §7-4**：`the whole range of density of the solid or liquid substances we normally encounter does not span much more than a single order of magnitude.` 与同页表 2 的软木 0.24 至 24-carat gold 19.3（约 80 倍，接近两个数量级）略有出入；属原书表述宽泛，照录。
3. **表 1（p.108）**：同一列中 g / mg / μg / ton 混用，`A pound  453.5924277 grams (legal definition)` 位数异常多；均为原书原样，照录。

---

## ④ 表外写法（建议登记 TERMINOLOGY）

1. **约等于号 `≃`（U+2243）**：表 1、表 2 共 8 处（`≃ a microgram`、`≃200 tons`、`≃1.2 × 10⁴` 等），全书此前各章未出现。现按原样录入为 Unicode `≃`，未用 `$approx$`（`≈` 双波浪线与原字形不符）。
2. **单位 `gm/cm³`**（表 2 表头，非常见的 `g/cm³`），且表头整列为斜体；照录并保留斜体。
3. **`S.S. Queen Elizabeth`**（表 1B）原名斜体，用 `_…_` 录入。
4. **图号带字母后缀**（7-1a、7-1b、7-3a、7-3b）首次出现；处理见 ②。
5. **原书脚注星号**：p.107 Celsius 脚注与表 1 的 `A pint of water*` 表注都用 `*`。前者用 `#set footnote(numbering: "*")` + `#footnote[...]` 照录（与 ch02 一致）；后者是**表注**不是页脚注，改为单元格内转义星号 `\*` + 表下一行 `* "A pint's…"`，避免 `#footnote` 在同一页连出 `†`（已实测：第二个 footnote 会渲染成 `†`，与原书不符）。
6. **⚠ 指数写法**：本章一律写 `$10^(N)$`。实测 `$10^-11$` 在 Typst 0.15.1 下只把**负号**排成上标、数字留在基线（渲染成 `10⁻ 11`），`$10^(-11)$` 才正确。**ch02.typ 及可能的其他已录章沿用了 `$10^-11$` 写法（如 ch02 的 `$10^-11$`、`$10^-7$`），很可能有同样问题，建议主会话统一核查。**

---

## ⑤ 单章编译结果

- 命令：`typst compile build/agents/new-ch07a/main.typ build/agents/new-ch07a/out.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**无错误、无警告**（stdout/stderr 均为空，退出码 0）。
- 版式：11 页（模板 front matter 4 页 + 正文 7 页）；章号 `7.`、节号自动为 `7-1`…`7-6`，与原件一致。
- 已导出 `--ppi 80` 正文页 `c-5..c-11.png` 与 `--ppi 200` 的 `hi-*.png`，与扫描逐段核对：文字、段落划分、脚注、表值（含全部指数与 ≃）、8 个图题均一致；`pdftotext` 文本层可检索到表中文字（`QUEEN ELIZABETH`、`≃200 tons` 等）。

---

## ⑥ 障碍与注意事项

1. **Git Bash 间歇性崩溃**：本会话多次出现 `bash.exe: *** fatal error - add_item … errno 1`（退出码 -1073741819），同一命令原样重试即成功；未影响结果，但批量脚本建议拆成小步。
2. **表格排版取舍**：表 1 原件是 A/B 两个并列面板（各 OBJECT｜MASS），本章按"上下两个表 + 共同表题"排（4 列并排会挤压长条目）；表 2 原件左右两半共享 `DENSITY` 大表头，本章合并为一张 3 列表（SUBSTANCE｜kg/m³｜gm/cm³），行序保持"先左半、后右半"。**内容未改，仅版式重排**，若与主会话统一口径不符需再调。
3. **`clips/` 里 `clip.py` 的页参数是 PDF 页序**（p.106 → 128），与 `render-pages.py` 的印刷页码不同，复核时勿混用。
4. 没有缺组件：`todofig`、`sidebar`、`short-problem`、`footnote` 均够用；本段无 `FOR HOME, DESK, AND LAB` 栏目、无带 `*` 的 short problem。

---

## ⑦ 本段之外未录入的页

- **ch07 p.115–p.124**：§7-6 后半（含 p.115 起的混合物分离与化合物讨论）、§7-7 The Elements、§7-8 Spectrum Analysis、章末 Problems（含 short problems，答案在书末 p.679+），以及本章可能出现的 `FOR HOME, DESK, AND LAB` 栏目与剩余插图——留给下一批次。
- 章文件末尾已加注释：`// 本批次止于 p.114（§7-6 未完）；p.115–124 由下一批次录入。`
