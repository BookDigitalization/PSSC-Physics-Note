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

---

# ch07 录入报告（后半续录）— Mass and the Elements（p.115–124）

录入员：第 7 章续录员（后半批次）｜范围：印刷页 p.115–p.124（共 10 页，§7-6 后半、§7-7 The Elements、§7-8 Spectrum Analysis、FOR HOME, DESK, AND LAB、FURTHER READING）

---

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.115–p.124 全 10 页，未跳页、未超出范围。** 起点与断点均经核对：p.114 末行 "…are kinds of mixtures."（与源码 `/* p.114 */` 段一致），p.124 末行为 FURTHER READING 最后一条 WEISSKOPF 条目（本章到此结束）。

逐页确实用 `ViewImage` 看过图（200 dpi 整页 + 300–400 dpi 局部放大），页码取自源码 `// p.N` / `/* p.N */` 标记：

| 印刷页 | 源码页界标记 | 整页图 | 放大核对部位 |
|---|---|---|---|
| p.114（断点核对） | — | `pages/p0114.png` | 全页通读，确认断句 |
| p.115 | `// p.115` | `pages/p0115.png` | `p115_L.png`（mercuric oxide 段）、`p115_boyle.png` / `p115_boyle2.png`（Boyle 引文逐字：`1627-1691`、_The Sceptical Chymist_ 斜体、`. . .` 省略号、`mixt bodies`）、`p115_R.png`（muriatic acid） |
| p.116 | `// p.116` | `pages/p0116.png` | `p116_L.png`（twenty-five or thirty／ninety／ten）、`p116_t3.png` / `p116_t4.png`（表 3、表 4 全部数字逐行）、`p116_R1.png`（tungsten、`the list mounts to about a hundred`） |
| p.117 | —（p.116→117 行内界） | `pages/p0117.png` | `p117_cap77.png`（图 7-7 图题全文） |
| p.118 | `/* p.118 */`（"a red flare is" 与 "made with" 之间） | `pages/p0118.png` | `p118_cap78.png`（图 7-8 图题） |
| p.119 | `// p.119` | `pages/p0119.png` | `p119_cap79.png`（图 7-9 图题全文、D lines 斜体）、`p119_cap710.png` / `p119_cap710b.png`（图 7-10 图题全文：$CaF_2$、$CaCO_3$、$Ca(OH)_2$） |
| p.120 | —（p.119→120 段间界） | `pages/p0120.png` | `p120_R.png`（a quarter of a million／hundred thousand）、`p120_R2.png`（near-hundred）、`p120_cap711.png`（图 7-11 图题全文，_The Astrophysical Journal_ 斜体） |
| p.121 | `// p.121` | `pages/p0121.png` | 全页通读（1860's、helium、"sun."） |
| p.122 | `// p.122` | `pages/p0122.png` | `p122_p12.png`（题 1、2，含题 2 的 mass ratio）、`p122_p3b.png`（题 3 的 ¼-kg 分数）、`p122_p3.png`（题 4）、`p122_gravL.png` / `p122_gravR.png`（题 7 引力表 5 个数值与地名）、`p122_p8.png`（题 8 结尾与题 9、10） |
| p.123 | `/* p.123 */`（题 13 "Could" 与 "you lift" 之间）；`// p.123` | `pages/p0123.png` | `p123_t20.png`（Table for Problem 20 全部数值）、`p123_L.png`（题 15、16 及 16 题数据表）、`p123_R.png`（题 19 及 Note: 斜体） |
| p.124 | `// p.124`（题 22 (b) 与 (c) 之间） | `pages/p0124.png` | `p124_fr.png`（FURTHER READING 八条逐字：PHYLIS、Pages 108-112、Chapters 21-25 等） |

**改动/新建文件（仅限允许范围）**：
- 追加 `books/pssc-physics-2e/chapters/ch07.typ`（p.115–124；删掉了前半批次留下的"本批次止于 p.114"注释行；正文破折号统一写成字符 `—`，与前半批次一致）
- 追加本报告 `books/pssc-physics-2e/notes/ch07-notes.md`
- `build/agents/cont-ch07/` 下临时文件：`pages/`（p0114–p0124.png）、`clips/`（放大图）、`clip.py`、`main.typ`、`out.pdf`、`c-5..20.png`、`hi-12..20.png`

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git 任何命令。

---

## ② #unclear 与 todofig 清单

**`#unclear`：0 处。** 10 页正文、数字、图题、题号、表值在放大下均可辨认，未凭 OCR 或常识补写。

**`#todofig`：5 处**（图题全文照录 + 紧邻 `// FIG 7-N:` 注释）：

| 图号 | 类型 | 印刷页 | 图题要点 |
|---|---|---|---|
| 7-7 | 线条图（RYB 三色滤片狭缝屏看钠焰与 NEON 霓虹灯，下方 Red/Yellow/Blue 亮度柱状图） | p.117 底部通栏 | 图内标注 NEON、RYB、Red/Yellow/Blue |
| 7-8 | 线条图（LP 唱片当分光镜） | p.118 右栏底 | Using an LP record as a crude spectroscope. |
| 7-9 | 光谱照片（(a) 钠光谱、(b) 放大的 D 双线） | p.119 顶部通栏 | potassium impurity、sodium _D_ lines（D 斜体照录） |
| 7-10 | 光谱照片（四条钙光谱：金属／CaF₂／CaCO₃／Ca(OH)₂） | p.119 底部通栏 | 化学式为真文字数学 |
| 7-11 | 光谱照片（铁四条光谱 a–d，自下而上升温） | p.120 底部通栏 | `(Courtesy: Arthur S. King, in _The Astrophysical Journal_, November 1922.)` |

**版式说明**：图 7-7 在原书 p.117 底部通栏，但同页正文最后一句 "In fireworks a red flare is/* p.118 */ made with strontium…" 跨页延续；数字版把 todofig 7-7 放在该句所在段之后（正文内容顺序未变，仅图位按单栏流排后移），源码注释已记录原位。图 7-8（p.118 右栏底）与图 7-9（p.119 顶）同理，置于跨页段 "…the only/* p.119 */ light reaching…dyed filters." 之后。

**跨页/跨栏位置与处理**（页界用行内注释）：
- p.116→117：`…one task of the sciences of/* p.117 */ the earth—geochemistry…`
- p.117→118：`…In fireworks a red flare is/* p.118 */ made with strontium…`
- p.118→119：`…so that the only/* p.119 */ light reaching…`（行内注释；初稿曾用换行 + `// p.119`，后按规范改回行内并重新编译核对）
- p.119→120：`…the spectra of three/* p.120 */ different compounds…`（行内注释）
- p.120→121：`…hundred thousand of them. Besides/* p.121 */ this careful…`（原书跨页断字 Be- / sides 已拼回整词，行内注释紧随其后；todofig 7-11 置于该段之后，见 ② 版式说明）
- p.122→123（题 13）：`…Could/* p.123 */ you lift a sphere of cork…`
- p.123→124（题 22）：`// p.124` 置于 (b) 与 (c) 两个子段之间

---

## ③ 疑似原书错误 / 存疑照录

1. **p.116**：`and the list mounts to about a hundred.` — "mounts"（升高）此处用法略旧，经放大确认确为 mounts，照录。
2. **p.124 FURTHER READING**：`HOLDEN, ALAN, and SINGER, PHYLIS` — PHYLIS 少一个 l（通常拼 Phyllis），放大确认为 PHYLIS，照录。
3. **p.116 表 4**：Sodium 行 "0.10 / 0.04"，与 Potassium 行 "0.11 / 0.03" 及 Sulfur 行 "0.14 / 0.04" 的相对原子数关系不甚自洽（钠原子更重，原子数比应更低），但放大核对数字无误，原书如此，照录。
4. **p.122 题 2**：`Which is larger, the mass ratio of the sun to the earth, or of an oxygen molecule to an electron?` — 后半句省略 "the mass ratio of"，原书原样，照录。

---

## ④ 表外写法（建议登记 TERMINOLOGY）

1. **化学式**：`CaF₂`、`CaCO₃`、`Ca(OH)₂`（图 7-10 图题）首次出现；用 `$"CaF"_2$` 等真文字数学录入（裸 `$CaF_2$` 会报 unknown variable，已实测）。
2. **省略号带空格**：Boyle 引文与 Gamow 书名用 `. . .`（三点分写），照录；Typst 文本层输出正确。
3. **`¼` 分数**：题 3 `$1/4$-kg masses`，与前半批次 `$1/2$` 风格一致。
4. **乘号**：题 15/16 尺寸用 `$times$`（16 cm × 8.0 cm × 5.0 cm）。
5. **FURTHER READING 条目**：作者全大写、书名斜体、出版年后接冒号加丛书名，照录；与 ch02 相同结构（ch02 用 `=== FURTHER READING` 三级标题）。
6. **习题编号**：FOR HOME, DESK, AND LAB 内 26 题用 `+` 自动编号（1–26），与原书题号一致；题 8 的人名 _A_、_B_、_C_ 与题 19 的 _Note_: 斜体照录；带 `*` 题用 `#short-problem("7-2"/"7-3"/"7-4"/"7-8")`（共 6 处：题 1、2、6、9、10、25）。

---

## ⑤ 单章编译结果

- 命令：`typst compile build/agents/cont-ch07/main.typ build/agents/cont-ch07/out.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**无错误、无警告**（COMPILE_OK；stderr 为空，退出码 0）。
- 版式：20 页（模板 front matter 4 页 + 正文 16 页）；节号自动为 `7-7`、`7-8`，与原件一致；FOR HOME, DESK, AND LAB 用 `#sidebar`（26 题编号 1–26 完整）；FURTHER READING 三级标题不编号。
- 已导出 `--ppi 80`（c-5..c-20）与 `--ppi 150`（hi-12..hi-20）PNG，与扫描 p.115–124 逐段核对：文字、表值（表 3/4、题 7 引力表、题 16 数据表、Table for Problem 20）、题号、图题、FURTHER READING 条目均一致；`pdftotext` 文本层抽查（`Sceptical Chymist`、`near-hundred`、`muriatic`、`mixt bodies`、`1.001906`、`Table for Problem 20`、`PHYLIS`、`Ca(OH)2`、`mean by elements . . . certain`）全部命中。

---

## ⑥ 障碍与注意事项

1. **Git Bash 间歇性崩溃**依旧（`add_item … errno 1`，退出码 -1073741819），原样重试即成功，未影响结果。
2. **clip.py 首版坐标越界**：p.117 图题初裁时 y 超过页高 830 pt 报 `Invalid bandwriter header`，改小 y 后正常；复核时注意页面为 659×830 pt。
3. **跨图句的图位与页界**：图 7-7、7-11 所在页的正文末句在原书里跨页延续（p.117→118、p.120→121），数字版已把断词拼回、合为一段并用行内页界注释；todofig 相应置于该段之后（初稿曾把 todofig 7-11 插在断句中间，已改为段后并加注释说明原位）。
4. 没有缺组件：`todofig`、`sidebar`、`short-problem`、`table` 均够用；本段无脚注、无 FOR HOME 之外的栏目、无带 `#answers` 的内容（short problems 答案在书末，非本批次范围）。

---

## ⑦ 本段之外未录入的页

- **无**：ch07 全章 p.105–p.124 已录完（前半批次 p.105–114 + 本批次 p.115–124）。
- 后续遗留仅为插图批次：本章 `#todofig` 共 13 处（前半 8 处 + 本批 5 处），待插图批次替换为 CeTZ 图或灰度裁剪位图。

## ⑦ 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.105–124，扫描路径 `build/agents/ch07-proof/scan/` 全部 20 页，另查看 p.680 答案及 `clips/` 中 600–900 dpi 证据；与当前 `chapters/ch07.typ` 对照。
- 发现待修订内容：p.122 题 3 的 `$1/4$` 应为 `$1/2$`；p.110 Fig. 7-4 图题三处标点；p.121 `substances; the elements` 的分号应为冒号；Table 1/2 共 11 个 `≃` 应为扫描中的 `≈`。
- p.122 题 13 的行内 `/* p.123 */` 页界标记错误，题目实际全部在 p.122；这是源码页界注释问题，不是正文漏录。
- 其余正文、数字/单位、表格、图号图题/出处/引用、习题 1–26、p.680 六条答案对应及跨页衔接未发现问题。本轮只核对内容，版面后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.105–124；成书 PDF 页 153–176（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：13 个图位（CeTZ 函数 3 个，其中相对复核前改动 2 个）；图类订正见第十五节。带 * 题 6 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
