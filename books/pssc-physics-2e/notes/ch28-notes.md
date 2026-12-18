# ch28 录入报告（前半批次，new-ch28a）

录入员批次：ch28 p.506–517（章 28 全章 p.506–527 的前 12 页）。

## 1. 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/chapters/ch28.typ`（p.506–517，止于 §28-5 右栏末句 "The energy supplied per elementary"，句子未完）。
- **逐页 ViewImage 看图确认**：p0506、p0507、p0508、p0509、p0510、p0511、p0512、p0513、p0514、p0515、p0516、p0517（12 页全部看图录入，未跳页）。
- 局部放大（PyMuPDF clip 400 dpi）另核 5 处存疑：p.506 粗体 F／斜体 d 与 "drag of the air" 句、p.507 "record the time..." 句、p.509 1/9 分数、p.513 图注编号 9b/9c、p.506 右栏下部。
- 改动文件：仅 `chapters/ch28.typ`、本笔记、`build/agents/new-ch28a/` 临时文件（渲染页、裁剪图、zoom 脚本、solo main.typ、out.pdf、c-*.png）。

## 2. #unclear 清单

- 无（本次没有需要黄底标注的字；存疑处均已放大核清）。

## 3. #todofig 清单（12 幅，均未重绘，待插图批次）

| 图号 | 原书印刷页 | 位置 | 类型 |
|---|---|---|---|
| 28-1 | p.507 | 右栏上部 | 线条图（加速氢离子的装置示意） |
| 28-2 | p.507 | 底部跨全宽 | 线条图（长腔测质量装置） |
| 28-3 | p.508 | 顶部跨全宽 | 线条图（偏转板装置，标 50 cm） |
| 28-4 | p.508 | 中部跨全宽 | 线条图（脉冲＋示波器，盒 A） |
| 28-5 | p.509 | 底部跨全宽 | 线条图（双尖峰示波器，盒 A、B） |
| 28-6 | p.510 | 框内右栏上部 | 线条图（球＋槽＋A/B 盒＋示波器）；**原书无图题文字，只有图号** |
| 28-7 | p.510 | 框内右栏下部 | 照片（示波器屏两个尖峰）；**原书无图题文字，只有图号** |
| 28-8 | p.512 | 右栏下部 | 线条画（电解池＋电池） |
| 28-9a | p.513 | 左栏上部 | 线条图（圆柱段，进出电荷相等） |
| 28-9b | p.513 | 左栏中部 | 线条图（进入多于离开） |
| 28-9c | p.513 | 左栏下部 | 线条画（烧杯电解池＋导线） |
| 28-10 | p.513 | 右栏下部 | 线条图（离子对与计数边界） |
| 28-11 | p.514 | 底部跨全宽 | 线条图（四个串联电解池） |

图 28-12 在 p.518（下一批），本批只在正文引用 "(Fig. 28-12)"，未写占位。

## 4. 疑似原书错误／原书印刷现象（均照录，未改）

1. **p.513 图 28-9b 图注编号印作 "8-9b"**（放大 400 dpi 确认，"2" 缺失；同页 28-9a、28-9c 编号完整，图 28-10 亦完整）。按图号惯例作 28-9b 处理（todofig 组件自动补 "Fig. 28-9b" 前缀），已在源码 `// FIG 28-9b` 注释登记。属印刷瑕疵，不是内容错误。
2. **p.506 "the drag of the air which we used in the micro-microbalance in the last chapter is eliminated"**：措辞别扭（"which we used" 的先行词按语法是 air 而实指微天平实验），放大核验确为原文，照录。
3. p.509 数据自洽性复核：1/9 × 1.4×10⁻¹⁴ N × 9.3×10⁻³ m = 1.45×10⁻¹⁷ ≈ 1.4×10⁻¹⁷ J；½m(1.3×10⁵)² = 1.66×10⁻²⁷ → m = 1.7×10⁻²⁷ kg；0.50/0.090 µs = 5.6×10⁶ m/s——均与原书一致，无数字错误。
4. p.510 框内图 28-6、28-7 原书只有图号、无图题文字（已按空图题录入）。

## 5. 表外写法（TERMINOLOGY 未登记，本批处理方式）

- 粗体矢量（无箭头）：原书 p.506 的力 **F** 为纯粗体字母（非半箭头矢量），本批沿用全书已录章节的统一写法 `$arrow(bold(F))$`（TERMINOLOGY「矢量记号」待定项维持现状）。
- 单位在行间公式内时用 `"newton"` 等文本串，数字与单位之间加 `thin` 空格（沿用 pitfalls 登记的做法）；`Al₂O₃` 写作 `$"Al"_2 "O"_3$`。
- 行内 "mv²/2" 照原书斜线式写 `$m v^2 \/ 2$`（不用分式）。
- 图注出处无 Courtesy 类内容；本章图题无 "N-M " 编号前缀问题。

## 6. 单章编译结果

- `typst compile build/agents/new-ch28a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（中途修一处 `$Al_2 O_3$` → `$"Al"_2 "O"_3$` 的 `unknown variable: Al`）。
- 导出 PNG（`--pages 5-13 --ppi 100`，共 9 页正文）与原书 p.506–517 **逐段核对**：文字、公式、数字、图题、脚注均一致；不核对版面。页界 `/* p.N */` 标记齐备（506–517）。

## 7. 障碍

- Git Bash 首次跑 `uv run` 即触发已知 `add_item` 崩溃，按预案全程改用 PowerShell，无影响。
- MuPDF `unknown keyword: 'Qq'` 警告照旧出现，可忽略。

## 8. 停点（下一批接续）

- 本批止于 **p.517 右栏末段**："…The energy supplied per elementary"
- 下一批从 **p.518** 接续，接续句应为 "charge…" 开头（补完 "The energy supplied per elementary charge …" 一句）。p.518 起含图 28-12，直至 p.527 章末 Problems。

---

# ch28 录入报告（续录批次，cont-ch28）

录入员批次：ch28 p.518–527（章 28 全章 p.506–527 的收尾 10 页）。全章至此录完。

## 1. 完成范围与逐页看图清单

- 在 `books/pssc-physics-2e/chapters/ch28.typ` 末尾追加 p.518–527：以行内 `/* p.518 */` 把 p.517 末句拼完为 "The energy supplied per elementary charge is known as the EMF of the battery."（续文以 p.518 扫描为准），并删除原过时停点注释。
- **逐页 ViewImage 看图确认**：p0517（只核断点）、p0518、p0519、p0520、p0521、p0522、p0523、p0524、p0525、p0526、p0527（11 页全部看图，未跳页）。
- 局部放大（PyMuPDF clip 450–700 dpi）另核 8 处存疑：p.518 图 28-12 类型与图题、p.519 右栏顶部接句、p.521 三条图题（编号完整性）、p.523 栏目公式（含 U 下标）与 coulomb 定义式、p.524 第 2(a) 题 "½mv²"、p.525 第 10(c) 题分数与 Ag⁺NO₃⁻、p.527 图 28-18 编号与 Further Reading 年份。
- 改动文件：仅 `chapters/ch28.typ`（追加）、本笔记、`build/agents/cont-ch28/` 临时文件。未 git。

## 2. 断点衔接

- p.517→518：行内 `/* p.518 */`，句子 "The energy supplied per elementary/* p.518 */ charge is known as the EMF of the battery." 拼接自然，输出 PDF 中该句连贯。
- 其余页界：p.519、p.520、p.521 三处段落中途换页均用行内 `/* p.N */`（"...is the pattern/* p.519 */ of electric force..."、"...discussing the energy/* p.520 */ of an elementary charge..."、"Now, the Coulomb force/* p.521 */ between each pair..."）；p.522–523（"con/* p.523 */tinue"）、p.523–524（"ap/* p.524 */pliances"）同样行内拼接；p.525→526 页界在习题 13/14 之间（栏内单独 `// p.526` 注释）；p.526→527 在题 26(a) 句中行内拼接。
- p.521 内左栏→右栏的换栏断句（"...but the electric field of the micro-microbalance is still 3.0 × 10⁻¹⁴ newton/elem. ch."）经 450 dpi 放大核清后直接连写（换栏不加注释）。

## 3. #unclear 清单

- 无（存疑处均已放大核清，无黄底标注）。

## 4. #todofig 清单（新增 7 幅，编号自 28-12 续编，均待插图批次）

| 图号 | 原书印刷页 | 位置 | 类型 |
|---|---|---|---|
| 28-12 | p.518 | 左栏上部 | 线条画（量热器：电流表＋水＋电阻丝＋温度计＋隔热层＋电池） |
| 28-13 | p.521 | 左栏顶部 | 线条图（V–r 曲线绕轴旋转示意）；**原书图注编号印作 "8-13"（"2" 缺印）** |
| 28-14 | p.521 | 左栏中部 | 线条画（三维"势能山"曲面） |
| 28-15 | p.521 | 右栏下部 | 照片（灰底白色轨迹线，A→B 多路径） |
| 28-16 | p.525 | 右栏中部 | 线条图（三只电流表＋导线＋电阻线圈＋电池）；图题 "For Problem 10." |
| 28-17 | p.526 | 左栏中部 | 线条图（三板 A/B/C，1.0 cm、0.5 cm，灯丝 F，100/200 volts 电池）；图题 "For Problem 15." |
| 28-18 | p.527 | 左栏下部 | 线条图（两板 A/B 顶连弹簧，底座＋干冰盘）；图题 "For Problem 26."；**原书图注编号印作 "8-18"（"2" 缺印）** |

28-16、28-17、28-18 按 pitfalls 登记的做法缩进并入所属列表项（10、15、26）内，列表编号未重启（输出 PDF 已验证 1–30 连续）。

## 5. 疑似原书错误／原书印刷现象（均照录，未改）

1. **p.521 图 28-13 图注编号印作 "8-13"**（450 dpi 确认，"2" 缺印；同页 28-14、28-15 完整）。按 28-13 处理，源码 `// FIG 28-13` 注释登记。
2. **p.527 图 28-18 图注编号印作 "8-18"**（450 dpi 确认，"2" 缺印）。按 28-18 处理，源码注释登记。
   —— 与前批 p.513 "8-9b" 合计，本章图注缺 "2" 的印刷瑕疵共 3 处（28-9b、28-13、28-18）。
3. **p.523 栏目公式下标记法不一致**：框内为 $U_e$（小写 e，700 dpi 确认），而 p.520 正文为 $U_G$、$U_E$（大写）。两者均照录。
4. p.523 栏目估算数字复核：k(1)(−1)/10⁻¹⁰ = −2.3×10⁻²⁸/10⁻¹⁰ = −2.3×10⁻¹⁸ J ✓；"about 6 electron volts"（2.3/0.16 ≈ 14？）—— 原书作 "this estimate is about 6 electron volts"，数字上 2.3×10⁻¹⁸/1.6×10⁻¹⁹ ≈ 14 而非 6，**疑为原书自身数字瑕疵，照录未改**（"it runs from about 2 to about 20 electron volts" 与 14 相容）。待负责人定夺是否登记 REVISIONS。
5. p.527 Further Reading "Faraday's paper of 1834"（450 dpi 确认；正文 p.515 作 Faraday 1833 发现，两者所指不同——1833 为发现年份、1834 为论文发表年份，非矛盾）。
6. p.524 第 2(a) 题首次误读为 "(in joules?)"，放大 500 dpi 实为数学式 ½mv²，已按扫描录入。

## 6. 表外写法（本批处理方式）

- EMF 符号 ℰ 用 `$cal(E)$`；Iℰt 写 `$I cal(E) t$`。
- 单位串 "joule/elem. ch."、"elem. ch./sec" 作为整体带引号文本写入数学（斜杠在引号串内为字面）；数字与单位间 `thin`。
- k 的单位沿用 ch27 写法：`"newton" dot "m"^2`、`("elem. ch.")^2`。
- 银离子硝酸盐 `$"Ag"^(+) "NO"_3^(-)$`；分数 ½、⅓ 用 `$frac(1,2)$`、`$frac(1,3)$`。
- "(3)(1.4 × 10⁻¹⁷ …)" 与 "1 ampere = 6.25 × 10¹⁸" 照录（后者为普通等号，非 ≡）。
- 加框栏目 ELECTRON VOLTS AND ATOMS 用 `#sidebar`＋居中标题（同 p.510 栏目做法）；FOR HOME, DESK, AND LAB 用 `#sidebar`＋`#short-problem("28-N")`（节号取题末 "(Section N.)"），FURTHER READING 用 `===` 三级标题置于 sidebar 之外（均沿 ch27 模式）。

## 7. 单章编译结果

- `typst compile build/agents/new-ch28a/main.typ build/agents/cont-ch28/out.pdf --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（退出码 0，无任何输出）。
- 输出 22 页（正文 18 页 = p.506–527）。导出第 12–22 页 PNG 与原书 p.517–527 **逐段核对**：文字、公式、数字、图题、脚注、题号、列表编号均一致；不核对版面。重点核了 p.518 拼接句、三电池 EMF 公式、ℰq/Iℰ 公式、coulomb 定义分式、栏目三行公式、FOR HOME 题 1–30 编号连续性与三个习题图占位位置。

## 8. 障碍

- 无。MuPDF `unknown keyword: 'Qq'` 警告照旧出现，可忽略；本批全程 PowerShell，未触发 Git Bash 崩溃。

## 9. 停点

- **第 28 章已全部录完（p.506–527）**，无剩余页。待办：插图批次（本章共 19 个 todofig：28-1…28-18 含 28-9a/b/c）；p.523 栏目 "about 6 electron volts" 数字疑点待负责人确认是否登记 REVISIONS.md。

---

## 终校记录（Part IV，2026-11-24，待主会话登记）

> 终校员批次：只核对、不修订源码。范围印刷页 p.506–527（22 页）。先读 `AGENTS.md`、`common/TERMINOLOGY.md`、`REVISIONS.md`（第三节已登记存疑不算新发现）、`.claude/skills/digitize-book/verify-scans.md`、本笔记、`CHAPTERS.md`。
> 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 506-527 --dpi 200 --out build/agents/ProofIV-ch28/scan`（首次因并行 uv 会话竞争环境锁而挂起，改用 `--offline --no-sync` 完成，输出 22 页）；另渲染 p.684 核 Answers。放大用 `uv run --with pymupdf python build/agents/ProofIV-ch28/*.py`。未改任何源码，未编译整书，未 git。

### 1. 实际逐页看图清单（22/22 全看，未跳页）

p0506、p0507、p0508、p0509、p0510、p0511、p0512、p0513、p0514、p0515、p0516、p0517、p0518、p0519、p0520、p0521、p0522、p0523、p0524、p0525、p0526、p0527（均 ViewImage 看扫描图，不以 OCR 文字层为依据）；另看 p0684（Answers 页）。

局部放大（PyMuPDF clip 550–700 dpi，脚本／图在 `build/agents/ProofIV-ch28/`）：p.513 图 28-9a/b/c 图号、图 28-10 图号；p.521 图 28-13/14/15 图号；p.523 框内电势能公式两行。

### 2. 逐项结论（与源码一致，无录入错误）

- **正文逐字**：p.506–527 通读，与前半／续录笔记所述一致；跨页断词拼接均与源码行内 `/* p.N */` 相符（p.507 drift、p.508 dur/ing、p.509 through/the chamber、p.510 Chapter/8、p.511 mv²/2/would、p.513 battery/uses、p.515 one third of/a mole、p.516 but/we must、p.517 Fd/gives、p.518 elementary/charge、p.519 pattern/of electric force、p.520 energy/of an elementary charge、p.521 Coulomb force/between each pair、p.522 con/tinue、p.523 con/tinue、p.524 ap/pliances、p.526 that/* p.527 */there）——衔接自然，不补字、不断行。
- **节标题与小标题**：28-1 Determining the Mass of the Electron and of the Proton（p.506）、28-2 Electric Current（p.512）、28-3 Electrolytic Measurement of Electric Currents（p.514）、28-4 Experimental Checks on Energy Transfer, Electric Forces, and Elementary Charges（p.516）、28-5 EMF and the Energy Supplied by a Battery（p.517）、28-6 Electric Field and Electric Potential（p.518 起）、28-7 Batteries, Volts, and Amperes（p.522）、28-8 Status Report（p.524）——与源码逐字一致。
- **公式／分数／指数／正负号／小数点／单位**：逐式核对，全部一致。`Fd=½mv²`；p.509 `v=0.50/3.82×10⁻⁶=1.3×10⁵ m/sec`、`⅑(1.4×10⁻¹⁴ N)(9.3×10⁻³ m)=1.4×10⁻¹⁷ J`、`m=1.7×10⁻²⁷ kg`；p.510 框内 1 s→0.38 s、24 cm→0.63 m/s；p.511 `mv²/2=1.4×10⁻¹⁷ J`、电子 0.9×10⁻³⁰／0.911×10⁻³⁰ kg、脚注 10⁻⁹ sec；p.516 Fd=½mv²、10⁷ m/sec；p.518 (3)(1.4×10⁻¹⁷)=4.2×10⁻¹⁷、ℰq、Iℰ；p.519 F=qℰ、F=kq₁q₂/r²=E q₂、E=kq₁/r²、3.0×10⁻¹⁴／6.0×10⁻¹⁴ N；p.520 F=G m₁m₂/r²、U_G=−G m₁m₂/r、F=kq₁q₂/r²、U_E=kq₁q₂/r、V=kq₁/r；p.521 ΔU=q(V_B−V_A)、5.0×10⁻¹⁷ J；p.522 1.60×10⁻¹⁹ J/elem. ch.、1.5 V→2.4×10⁻¹⁹、90×1.6×10⁻¹⁹=1.4×10⁻¹⁷ J；p.523 (1 coul)(1 volt)=1 J、6.25×10¹⁸ elem. ch.、框内 U_e 公式（见下）；p.524 60 W/110 V=0.545 A、microcoulomb 10⁻⁶；p.526 1.24×10⁻²¹、题24 Z₁=42/Z₂=50、10⁻¹⁴ m。
- **Fig. 图号／图题出处／正文引用**：28-1（p.507）、28-2（p.507）、28-3、28-4（p.508）、28-5（p.509）、28-6/28-7（p.510 框内、原书只有图号无图题，与源码空 caption 相符）、28-8（p.512）、28-9a/b/c、28-10（p.513）、28-11（p.514）、28-12（p.518）、28-13/14/15（p.521）、28-16（p.525 "For Problem 10."）、28-17（p.526 "For Problem 15."）、28-18（p.527 "For Problem 26."）——图题文字与正文引用逐一比对一致；图中标注（detector／50 cm／pulse from A、B／to 90-volt battery／A、C 电极／A、B、C 板与 1.0 cm、0.5 cm、100/200 volts／干冰盘等）与 `ch28-figures.typ` 重绘描述相符，位图 fig28-7、fig28-15 内容相符。
- **FOR HOME 题号连续性**：1–30 连续无缺无重；带星 short problems 为 1、3、6、7、11、13、14、19、20、21、22、28、29、30（共 14 条），与 `answers.typ` 的 `28-N` 节号标注及正文 `(Section N.)` 一致。普通题（2、4、5、8、9、10、12、15、16、17、18、23、24、25、26、27）无答案，未编造。
- **Answers 对应（扫描 p.684，源码 p.684）**：ch28 区块答案题号逐字核对为 1、3、6、7、11、13、14、19、20、21、22、28、29、30，与正文带星题一一对应，无缺失、无多录。答案数值与正文题设自洽（如题1→5.6×10⁻¹⁷ J、题6→2×10¹⁶、题7→3.6×10¹⁶、题11→4.50×10²² Cu、题13→2.9×10⁻¹⁷ J、题14→2.7×10⁻²⁶ kg、题19→4.2×10⁻¹⁴ N、题20→1.7 W、题28→1.9×10⁻¹⁸ J=12 eV、题29→5.00 amp、题30→14 ev）。

### 3. 差异逐条

| 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|
| p.513 | `chapters/ch28.typ:110` 的 `// FIG 28-9b` 注释（及 `ch28-figures.typ` 图号处理） | 源码/前批笔记称本页仅 28-9b 图号缺首字符、28-9c 完整；扫描 550/700 dpi 实见 **图 28-9c 图号亦印作 "8-9c"**（首位 "2" 缺失，图号前留一道细竖线残迹，与 28-9b 同型）。源码 `#fig("28-9c", …)` 按图序取 28-9c 正确，无需改码；需由主会话把 28-9c 补登进 `REVISIONS.md` 第三节，并更正笔记"28-9c 编号完整"的表述 | 存疑待裁定（原书印刷瑕疵，缺首字符图号；登记补漏，非录入错误） | `build/agents/ProofIV-ch28/p513-fig9c-cap.png`、`p513-fig9c-left.png`；对照完整号 `p513-fig9a-cap.png`（28-9a） |
| p.521 | `chapters/ch28.typ:267` 的 `// FIG 28-14` 注释（及 `ch28-figures.typ` 图号处理） | 源码/前批笔记称本页仅 28-13 图号缺首字符、28-14 完整；扫描 600 dpi 实见 **图 28-14 图号印作 "8-14"**（首位 "2" 缺失，图号前留细竖线残迹，与 28-13 同型）。源码 `#fig("28-14", …)` 按图序取 28-14 正确，无需改码；需主会话把 28-14 补登 `REVISIONS.md` 第三节并更正笔记表述 | 存疑待裁定（原书印刷瑕疵，缺首字符图号；登记补漏，非录入错误） | `build/agents/ProofIV-ch28/p521-fig14-num.png`；对照完整号 `p521-fig13-cap.png`（印 8-13）、`p521-fig15-caption.png`（28-15 完整） |

> 说明：以上两条**不是录入错误**——源码已按图序取正确图号（28-9c、28-14），符合项目"首位缺字符按图序还原并注释登记"的既定做法；差异仅在于前批笔记／`REVISIONS.md` 第三节未把这两处登记在案（记为"编号完整"）。本终校只登记，不改源码、不改 REVISIONS（由主会话统一登记）。

### 4. 已登记存疑项复核（不算新发现，均照录无误）

- p.513 图 28-9b 印 "8-9b"：550 dpi 复核确认缺首字符，源码按图序取 28-9b 正确（`p513-fig9b-cap.png`）。
- p.521 图 28-13 印 "8-13"：600 dpi 复核确认（`p521-fig13-cap.png`）。
- p.527 图 28-18 印 "8-18"：整页图清晰可见，缺首字符；源码按图序取 28-18 正确。
- p.520/p.523 `U_E`／`U_e` 大小写不一致：650 dpi 复核 p.523 框内确为 `U_e`（小写），p.520 正文 `U_E`（大写），均照录（`p523-formula.png`）。
- p.523 "this estimate is about 6 electron volts"：复核框内数字 k=2.3×10⁻²⁸、结果 −2.3×10⁻¹⁸ J、"from about 2 to about 20 electron volts" 均与源码一致；按前文 2.3×10⁻¹⁸/1.6×10⁻¹⁹≈14 eV，"6 eV" 疑原书数字瑕疵，照录待负责人定夺（`p523-formula2.png`）。
- p.679–686 Answers 第 22/28 题花体 ℰ（形似 &）：扫描 p.684 复核确认，照录（`p0684.png`）。
- p.506 "the drag of the air which we used…"、p.527 Faraday 1834 vs 正文 1833：措辞／年份按原书，无变化。

### 5. 未决项（交主会话／负责人）

1. 上表两条补登 `REVISIONS.md` 第三节（p.513 图 28-9c、p.521 图 28-14 缺首字符图号），并据此更正本笔记第三节"28-9c／28-14 编号完整"表述。本章缺首字符图号由登记的 3 处增至 5 处（28-9b、28-9c、28-13、28-14、28-18）。
2. p.523 "about 6 electron volts" 数字疑点（≈14 eV）仍待负责人定夺是否登记订正（此前已挂起）。
3. Answers 花体 ℰ 记作 `&` 的写法（p.684 第 28 题）待整书 Answers 批次统一口径。
4. 本章 19 处 `#todofig` 仍待插图批次；本次只核内容，未处理插图占位。

### 主会话复核合入（2026-11-24）

- 已按 `REVISIONS.md` 第十节补登记 p.513 Fig. 28-9c、p.521 Fig. 28-14 两处缺首字符图号（本章共 5 处）；源码按图序取全号的处理不变，未改章节源码。
- 更正上列第 4 条：插图阶段已于 2026-11-23 完成，本章无 `#todofig` 遗留；该表述系终校员照抄旧笔记的过时状态。
- 未决：p.523 `about 6 electron volts` 数值疑点、Answers 花体 ℰ 写法均维持照录，待负责人裁定。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.506–527；成书 PDF 页 715–740（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：19 个图位（CeTZ 函数 17 个，其中相对复核前改动 17 个）；图类订正见第十五节。带 * 题 14 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：ch28 图大部分对照扫描重画。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
