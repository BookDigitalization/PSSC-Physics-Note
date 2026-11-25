# ch33 录入报告 — 第 33 章 Photons and Matter Waves（前半）

录入员批次：new-ch33a（2026-11-16）

## 1. 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/chapters/ch33.typ`，录入**印刷页 p.612–623**（本章全章 p.612–637 的前 12 页）。p.611 为 ch32 末页、p.624 起未动。
- 渲染命令：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 612-623 --dpi 200 --out build/agents/new-ch33a/pages`（PDF 636–647）。
- **逐页看图清单（全部 12 页均已 ViewImage 看图录入）**：p.612、p.613、p.614、p.615、p.616、p.617、p.618、p.619、p.620、p.621、p.622、p.623。
- 另做局部放大核对：p.620 右栏顶部（公式行与 "another" 后的小符号，300–900 dpi 多次）、p.620/p.621/p.622 页底（找 † 脚注正文）。
- 章标题按扫描章首页 + 目录 Title Case：`Photons and Matter Waves`。章首页右半装饰（chapter 33 大字）未录入。

## 2. 文件改动

- 新建：`books/pssc-physics-2e/chapters/ch33.typ`、本笔记。
- 临时文件：`build/agents/new-ch33a/`（main.typ、out.pdf、c-*.png、pages/、zoom*.py、zoom*.png）。
- 未改其它文件；未 git。

## 3. todofig 清单（9 处，均为占位待插图批次）

| 图号 | 类型 | 印刷页 | 位置 |
|---|---|---|---|
| 33-1 | 线条图（弧灯照平行板间金属微粒） | p.612 | 章首页右栏下部 |
| 33-2 | 坐标图（weak/strong light 两幅直方图，跨栏） | p.613 | 页底跨栏 |
| 33-3 | 照片（两幅散布靶与弹着点） | p.614 | 右栏中部 |
| 33-4 | 线条图＋照片组合（with photons / with cards 三幅直方图） | p.615 | 右栏下部 |
| 33-5 | 线条装置图（Taylor 实验箱：small lamp、smoked glass、slit、needle、photographic plate） | p.616 | 页底跨栏 |
| 33-6 | 照片（云室径迹，跨栏） | p.617 | 页顶跨栏 |
| 33-7 | 线条装置图（光电管电路） | p.618 | 右栏上部 |
| 33-8 | 坐标图（Current I vs Voltage，标 −V_c） | p.619 | 左栏下部 |
| 33-9 | 坐标图（E_el vs ν，虚线截距 B） | p.621 | 页顶跨栏 |

各图图题全文已照录（含出处 `(W. Gentner, H. Maier-Leibnitz and W. Bothe, "Atlas Typischer Nebelkammerbilder," Springer Verlag, Berlin, 1940.)`），并留 `// FIG 33-N` 注释。

## 4. unclear / 存疑

- **无 `#unclear` 标记**。
- p.620 右栏第 3 行 "changes from one material to another" 句点前有一个凸出的小符号（900 dpi 下形似剑号 † 的残迹）。查 p.620、p.621、p.622 页底均**无对应 † 脚注正文**。判断为原书印刷残留（无正文的孤立记号），按正文录入为 "another."，未加脚注。见"疑似原书错误"。

## 5. 疑似原书错误／原书异常

1. p.620 右栏 "from one material to another" 后的孤立剑号状残迹（上述），无脚注正文，疑印刷残留。**照录为 "another."，未加注**，请负责人确认。
2. p.617 脚注（Taylor 计算说明）在原书为页底 * 注，已按 Typst `#footnote` 录入，编号样式随章（ch33 未另设 `#set footnote(numbering: "*")`，默认数字编号；ch29/ch28 用了 `*`——本批未改，如需全书统一由主会话定）。

## 6. 新写法／口径备忘

- 原书正文中的带框栏目（p.622 右栏 THE RELATION OF PHOTON ENERGY AND THE WAVELENGTH OF LIGHT）按 ch05 先例用 `#sidebar` + `#smallcaps` 居中标题呈现，置于正文首次引用（"worked out in the box"）段落之后。
- 固体斜线分数用 `\/`（如 `$h nu \/ c$`、`$E \/ c$`），沿用 ch29 的 `1\/2 q V` 写法。
- 负指数全部用 `$10^(-N)$` 括号形式。
- p.619→620、p.619→618 页界均落在句中，用行内 `/* p.N */`（"…does not depend at | all on…"、"…overcome the retarding | electric…"、"…From the photon | point of view…"、"…which is | even ten times longer…"）。
- 原书斜体（photons、every single time、do not、not、magnetic 等）用 `_…_`。

## 7. 单章编译

- `build/agents/new-ch33a/main.typ`：`#counter(heading).update(32)` + include ch33.typ。
- `typst compile build/agents/new-ch33a/main.typ build/agents/new-ch33a/out.pdf --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**（含补入 Fig 33-9 占位后复编译）。
- 导出 c-5…c-14.png（--ppi 80）逐页目测：章标题、节号 33-1…33-6、公式（E = hν、h = 6.62×10⁻³⁴、λE = 12,397 electron volt-angstroms、p = hν/c = h/λ、E_K = mv²/2 = pv/2）、方框栏目、脚注渲染均正常。

## 8. 障碍

- Git Bash 两次 `add_item` 崩溃（追加文件与 tail 命令时），按预案改用 PowerShell 完成；文件内容不受影响。
- MuPDF `unknown keyword: 'Qq'` 警告照旧出现，可忽略。

## 9. 本段之外未录入的页

- p.624–637（本章其余 14 页）未录入。Fig 33-10（两幅反冲电子照片＋动量矢量图）在 p.624，属下一批。

## 10. 停点（下一批接续）

- 下一批从 **p.624** 接续。ch33.typ 末段停在 p.623 右栏末（句中）：
  "…we can only pause to remark that in the atomic domain the laws of relativity"
  p.624 由 "the laws of relativity" 之后的半句直接续写（建议先渲染 p.624 确认接续词，并在该处用行内 `/* p.624 */` 标页界）。当前文件末行即 p.623 内容结束，无悬挂页界标记。
- p.623 内部的左右栏断句（"…becomes small | in comparison…"）已在本批接完，不涉及下一批。

---

## 续录批次（p.624–637）

续录员批次：cont-ch33（2026-11-16）。接续 new-ch33a 停点，补全本章其余 14 页。

### 1. 完成范围与逐页看图清单

- 在 `chapters/ch33.typ` **末尾追加 p.624–637**（含章末 FOR HOME 栏目与 FURTHER READING），至此 ch33 全章 p.612–637 录完。
- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 623-637 --dpi 200 --out build/agents/cont-ch33/pages`（PDF 647–661）；p.623 仅用于核断点。
- **逐页看图清单（p.0623…p.0637 共 15 张整页图全部 ViewImage 看过）**：p.623（核断点）、p.624、p.625、p.626、p.627、p.628、p.629、p.630、p.631、p.632、p.633、p.634、p.635、p.636、p.637。
- 局部放大（经 `uv run`，脚本在 `build/agents/cont-ch33/zoom*.py`）：p.624 图 33-10 图题（确认 "mica foil"）、p.625 右栏 X 射线措辞、p.626 λ=h/p、p.628 图 33-12 图题与 Dücker 德文出处、p.631 图 33-14c 数值、p.632 "one-millionth"、p.634 "The emptiest of vacuums…"、p.635 左栏三段、p.636 第15(e)与第16题、p.637 第23题与书目。

### 2. 断点衔接

- 跨页未完句按扫描续写：p.623 末 "…in the atomic domain the laws of relativity" + 行内 `/* p.624 */` + p.624 顶 "mechanics have been amply verified. Of course, they must agree with Newton's mechanics…"，**未断行、无重复空格**（编译 PNG c-14 已核对连续）。续文以 p.624 扫描为准，未凭记忆／notes 补写。
- 其余跨页句均行内拼接：`/* p.626 */`（…was the | hard school…）、`/* p.627 */`（…helium atoms | were used…）、`/* p.632 */`（…in fact been | somewhat disturbed…）、`/* p.633 */`（…This wavelength is | large compared…）。段间用 `// p.N`。

### 3. unclear / todofig 清单

- **`#unclear`：无**（本批所有文字均可辨认；个别疑似原书笔误照录，见第 4 节）。
- **新增 `#todofig` 10 处**（33-1…33-9 未动，新号从 33-10 续编），均带 `// FIG 33-N` 注释、图题全文照录：

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 33-10 | 照片＋矢量图（Compton 效应，云室照片／γ 与电子径迹／动量矢量） | p.624 顶部跨栏 |
| 33-11 | 装置图＋曲线＋照片（edge 影子中的电子衍射 vs 可见光） | p.627 整页 |
| 33-12 | 装置图＋照片（双棱镜：可见光／电子干涉条纹） | p.628 整页 |
| 33-13a | 线条装置图（氦原子束晶体光栅干涉，sin θ=λ/d） | p.629 上 |
| 33-13b | 线条装置图（高真空腔、掠入射、沿 AB 测强度） | p.629 下 |
| 33-13c | 坐标图（LiF 晶体氦束衍射强度峰） | p.630 左上 |
| 33-14a | 线条装置图（盐晶体中子反射闪光） | p.631 上 |
| 33-14b | 线条示意图（层间反射路程差 2d sin θ=λ） | p.631 中 |
| 33-14c | 装置图＋坐标图（中子计数 vs 掠射角 10.01°） | p.631 下 |
| 33-15 | 照片（涟漪水槽：小障碍绕射／大障碍反射影区） | p.633 右栏 |

### 4. 疑似原书错误／异常（均照录，未改）

1. p.626 "These probabilities to follow from the associated wave properties of light." — "to follow" 语法略异，疑原书印刷风格，照录。
2. p.630 "The results are good that we now use neutron interference patterns…" — "are good that" 疑原书如此，照录。
3. p.632 "But we do not need to carry matter to extremes" — "carry matter to extremes" 疑原书如此，照录。
4. p.632 "Subsequently we expect that the neutrons and protons in nuclei…" — "Subsequently" 疑原书如此（或为 Consequently），照录。
5. p.634 "…the 'luminiferous' or light-bearing of aether" — "light-bearing of aether" 疑原书如此，照录。
6. p.635 "…waving in and fro." — "in and fro" 疑原书如此（或为 to and fro），照录。
7. p.636 题 12 子项编号跳过 (c)：(a)(b) 后接 (i)(ii)(iii) 再接 (d)，原书如此，照录。
8. p.637 题 23(c) "What energy baseballs?" — 缺谓语，疑原书笔误，照录。
9. **放大后确认、非原书错误（备忘）**：p.624 图题 "mica foil"（整页小字易误读为 "micol fall"）、p.628 图 33-12(b) "de Broglie wavelength of 0.0866 angstrom"、p.636 题 16(d) "10³ joules/m²-sec" — 均以 400–650 dpi 放大图为准录入。

### 5. 单章编译

- `typst compile build/agents/new-ch33a/main.typ build/agents/new-ch33a/out.pdf --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**，输出 25 页。
- 导出 `--pages 5-25 --ppi 90` 的 c-5…c-25.png 逐段核对：跨页衔接（c-14）、Fig 33-10…33-15 占位框、各公式（hν=6.62×10⁻²⁸、λ=h/p、微菌 λ=6×10⁻³ A、(0.91×10⁻³⁰)(5.6×10⁶)=5.0×10⁻²⁴、2d sin θ=λ、10³ joules/m²-sec、θ=10.01°）、FOR HOME 侧栏题 1–25 与星号题、FURTHER READING 六条斜体书目，均渲染正常，无乱码／溢出／截断。

### 6. 障碍

- Git Bash 运行 `zoom3.py` 时再次 `add_item` 崩溃，按预案改用 PowerShell 完成，文件不受影响。
- MuPDF "unknown keyword: 'Qq'" 警告照旧，可忽略。
- 一度因题 20 方括号说明段落 `\[…]` 未转义闭合而报 "unexpected closing bracket"，改为 `\]` 后复编译通过。
- 未改 `common/`、TERMINOLOGY／REVISIONS／CHECKLIST、其它章文件、`original/`；未 git。

### 7. 全章状态

- ch33 p.612–637 已全部录入：前批 p.612–623 + 本批 p.624–637，含全部章末栏目。本段之外本章无未录入页。

---

## 终校记录（Part IV，2026-11-24，待主会话登记）

### 0. 范围与方法

- 范围：印刷页 p.612–637（26 页）。只核对，未修订任何源码。
- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 612-637 --dpi 200 --out build/agents/ProofIV-ch33/scan`；26 页 PNG（p0612.png…p0637.png）齐备。
- **实际逐页 ViewImage 看过**：p.612、p.613、p.614、p.615、p.616、p.617、p.618、p.619、p.620、p.621、p.622、p.623、p.624、p.625、p.626、p.627、p.628、p.629、p.630、p.631、p.632、p.633、p.634、p.635、p.636、p.637（**26/26 页全看过**）。另看答案页 p.685、p.686（build/agents/ProofIV-ch33/answers/）。
- 对照：`chapters/ch33.typ`、`figures/ch33-figures.typ`、`figures/fig33-*.png`（11 张位图全部存在：3a/3b/6/10a/10b/11c/11d/12a/12b/15a/15b）、`back-matter/answers.typ`、书末扫描。
- 放大：疑点用 PyMuPDF 400–900 dpi 局部渲染，脚本与图均在 `build/agents/ProofIV-ch33/`（zoom_check*.py、zoom2-*.png…zoom15-*.png）；全部 `uv run --with pymupdf python`。

### 1. 逐项结论

- **正文逐字**：26 页正文逐段对照，除下表所列图题文字外，未发现新的文字录入差异；notes 所列 8 处疑似原书习题疑点在源码中均照录无误。
- **公式／分数／指数／正负号／小数点／单位**：`E_el=(1 elem. charge)×V_c`、`E_el=−B+hν`、`E=hν`、`h=6.62×10⁻³⁴ joule-sec`、`ν=c/λ≈6×10¹⁴ cycles/sec`、`4×10⁻¹⁹ joule`、`λE=12,397 electron volt-angstroms`、`p=hν/c=h/λ`、`E_K=mv²/2=pv/2`、`6.62×10⁻²⁸ joule`、`4×10⁻⁹ electron volt`、`λ=h/p`、`6×10⁻¹³ m=6×10⁻³ Å`、`10³ joules/m²-sec`、`θ=10.01°`、`2d sinθ=λ` 等逐项与扫描一致，未发现新的录入错误。p.625 " energies as great as $10^4$ electron volts"、p.632 "one-millionth" 等疑点数字均经放大/整页确认与源码一致（原书表述照录）。
- **节标题与小标题**：33-1…33-11 共 11 个节标题全部与扫描一致（`==` 自动编号为 33-N）；章末 FOR HOME, DESK, AND LAB 与 FURTHER READING 标题一致。
- **页界注释**：`/* p.N */` 与 `// p.N` 共 32 处，位置逐一与扫描页界对照；**缺 `// p.634`**（见差异表）。`// p.635` 重复出现两次（line 360、369），仅为冗余注释、不影响内容。
- **跨页断词**：`state-ments`、`Even if`、`1 marked C`、`needed`、`As the beam`、`no cur-rent`、`retarding`、`in/* p.622 */1900`、`From the photon`、`relativity mechanics`、`hard school`、`helium atoms`、`been/* p.632 */somewhat`、`wavelength is/* p.633 */large` 等均行内拼接，未断行、未补字、无重复空格，与扫描一致。
- **题号连续性**：FOR HOME 栏目题 1–25 连续无缺号；题 12 子项 (a)(b)→(i)(ii)(iii)→(d) 跳过 (c) 与扫描一致（原书如此，notes 已登记）。
- **带星 short problems 与答案**：正文 7 道星号题（题 1、3、5、6、17、18、19；源码分别标 `33-1`、`33-4`、`33-5`、`33-5`、`33-8`、`33-8`、`33-8`）；书末 p.686 实际只有 6 条（1、3、5、6、18、19），**缺题 17 的答案**。此条数不符已在 REVISIONS.md 第三节与 `notes/answers-notes.md` 登记（"ch33 正文多 1 条"）；本次按答案文字与题目一一对应，可判定缺答者为**第 17 题**（X 射线晶体衍射光子能量估算），非答案笔记所说的"无法仅凭题号确定"。答案 1/3/5/6/18/19 的文字与 `answers.typ:754–766` 逐字一致；未给普通题编造答案。
- **图号／图题出处／正文引用**：Fig. 33-1…33-15 图号、图题出处与正文引用全部对应一致；新发现 3 处图题文字差异（见差异表）。p.629/p.630/p.631 图题首位印作 `3-13a`/`3-13b`/`3-13c`/`3-14a`/`3-14b`/`3-14c`（600–700 dpi 见左缘有残缺墨迹），属扫描左缘缺首字符／原书印痕，按既有口径由 `#fig` 取正确图号 33-N，照录并注释登记，非新增录入错误。
- **图中标签／刻度／箭头／子图**：11 张位图与 14 幅 CeTZ 重绘图的子图、标签、文字均可对应；发现 4 处柱状图重绘数据/柱数与扫描不一致（见差异表）。Fig. 33-5/7/10/11/12/13/14 的标注（small lamp、smoked glass、slit、needle、photographic plate、UV light、micro-ammeter、S₁/S₂、region of overlap、sinθ=λ/d、A/B、2d sinθ、10.01° 等）与扫描一致。
- **notes 所列 8 处习题疑点复核**：8 处均"源码照录、无录入差异"。但笔记中两处页码标注偏移：`carry matter to extremes` 实际在 **p.635**（非笔记所记 p.632）；`Subsequently we expect` 实际在 **p.633**（非 p.632），其余 6 处页码正确。
- **p.620 剑号残迹**：900 dpi 放大（`zoom7-620-another.png`）见 "another" 的 r 上方有一短横状残迹，与 `REVISIONS.md` 第三节已登记项一致；p.620–622 页底无对应 † 脚注正文。源码录入为 "another." 无脚注，**符合已登记照录决定，不算新发现**。

### 2. 差异明细

| 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|
| p.627 | `chapters/ch33.typ:277`（图题；同处 `// FIG` 注释 line 275 亦需同步） | `(d) The pattern painted by electrons through the use of an electron microscope.` → `(d) The pattern painted by electrons. For the electrons, the straightedge is a small cubical crystal of MgO, much smaller than a micron, and the fringes have been photographed with the aid of an electron microscope.`（漏录一整句，约 22 词，含 MgO 光路关键说明） | 录入订正（文字遗漏） | `build/agents/ProofIV-ch33/zoom2-627-fig33-11-caption.png` |
| p.628 | `chapters/ch33.typ:282`（图题；`// FIG` 注释 line 280 同） | `It has been hugely magnified.` → `It has been hugely magnified by an electron microscope.`（漏录 4 词） | 录入订正（文字遗漏） | `build/agents/ProofIV-ch33/zoom3-628-german-title.png`（同图亦见下条） |
| p.628 | `chapters/ch33.typ:282` 及注释 line 280 | `Lichtstarke Interferenzen mit einem Biprismo für Elektronenwellen` → `Lichtstarke Interferenzen mit einem Biprismus für Elektronenwellen`（德文出处词尾 `o`→`s`） | 录入订正（照录失真） | `build/agents/ProofIV-ch33/zoom3-628-german-title.png`、`zoom2-628-fig33-12-caption-end.png` |
| p.634 | `chapters/ch33.typ:346`（`== Light and Matter` 之前） | 缺页界标记 → 应在 line 346 前补 `// p.634`（p.633 末 "...wave nature of matter." 与 p.634 起 "33-10 Light and Matter" 之间无标记；`// p.635` 在 line 360，跳过 p.634） | 录入订正（页界注释遗漏） | `build/agents/ProofIV-ch33/scan/p0633.png`、`p0634.png` |
| p.613 | `figures/ch33-figures.typ:111`（(a) `steps(..., (26,21,17,14,11,9,7,5))`） | 8 个阶梯柱 → 扫描为 7 个递减柱 | 存疑待裁定（插图重绘柱数，语义仍是弱光延迟分布） | `build/agents/ProofIV-ch33/zoom15-613-fig33-2.png` |
| p.613 | `figures/ch33-figures.typ:116`（(b) `steps(..., (44,13,9,6,4,3,2))`） | 7 个阶梯柱 → 扫描为 4 个（首柱高、后三柱骤降） | 存疑待裁定（插图重绘柱数，语义仍是强光更快） | `build/agents/ProofIV-ch33/zoom15-613-fig33-2.png` |
| p.615 | `figures/ch33-figures.typ:148`（`steps(84, 92, 15, (5, 8, 12))`） | L 柱画成高度 5（非零）→ 扫描 after 10 draws 的 L 柱为 0（仅基线），标注 0/2/8 本身正确 | 存疑待裁定（插图重绘柱高与标注不自洽） | `build/agents/ProofIV-ch33/zoom13-615-fig33-4.png` |
| p.615 | `figures/ch33-figures.typ:151/154`（`steps(..., (22,8,26))`、`(16,7,32)`） | 中间柱相对高度偏高 → 扫描 after 100 draws 为 43:6:51、after 1000 draws 为 275:107:618；柱顶标注数值源码正确 | 存疑待裁定（插图重绘比例） | `build/agents/ProofIV-ch33/zoom13-615-fig33-4.png` |

### 3. 未决项

- 上述 p.627、p.628 三处图题文字与 p.634 页界标记属确定的录入遗漏／失真，按"先登记、再改源码"由主会话裁定合入；本次只登记未改。
- Fig. 33-2 阶梯柱数、Fig. 33-4 柱高比例 4 项属重绘与扫描的视觉差异，柱顶标注与图题文字均正确，是否调整重绘由主会话裁定。
- 题 17 缺答案已由本次据答案文字判定（此前笔记称无法一一确定），是否同步更新 `notes/answers-notes.md:45` 由主会话决定；不补造答案。
- 答案第 18 题 "λ = 0.73 angstrom" 与题 18 的 "speed 1.0×10⁶ m/sec"（按 h/mv 约 7.3 Å）存在约 10 倍数值疑点；源码与扫描均一致，属原书疑点，照录，未列入差异表。
- p.620 剑号残迹、notes 8 处原书疑点、p.629–631 图号缺首字符均为已登记照录项，本次复核无新结论。

### 主会话复核合入（2026-11-24）

- 已按 `REVISIONS.md` 第十节合入 p.627 Fig. 33-11 图题 (d) 漏句、p.628 Fig. 33-12 漏词 `by an electron microscope`、p.634 `// p.634` 页界标记。主会话已看图确认 900 dpi 证据。
- **复核排除**：终校员建议德文 `Biprismo`→`Biprismus`；主会话 900 dpi 复核确认原书印作 `Biprismo`，源码正确，未改。
- 未决：Fig. 33-2/33-4 柱数与比例、答案第 18 题数值疑点维持照录；正文第 17 题缺答案属已登记的原文不一致，不补造。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.612–637；成书 PDF 页 863–890（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：19 个图位（CeTZ 函数 16 个，其中相对复核前改动 16 个）；图类订正见第十五节。带 * 题 6 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 33-2 `occured`→`occurred`（原书印刷错误，已标注）；33-4 整图重画；33-7 的 +/− 订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
