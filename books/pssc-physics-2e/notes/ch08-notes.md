# ch08 录入报告 — 第一批（p.125–134，前半）

录入员：new-ch08a（并行子 agent）
范围：章 8 *Atoms and Molecules* 全章（p.125–159）前 10 页，p.125–134；p.135–159 未录入，留给后续批次。

## 1. 完成页范围与看图清单

- 新建 `books/pssc-physics-2e/chapters/ch08.typ`（p.125–134）。
- 逐页看图（`build/agents/new-ch08a/pages/p0125.png…p0134.png`，200 dpi）：**p.125、126、127、128、129、130、131、132、133、134 全部 10 页均已看图**。
- 关键小字另做了 400–1500 dpi clip 放大核对（`build/agents/new-ch08a/c*.png`）：
  - p.126：图注 8-1a/b/c 全文、正文 92,500X / 1.5 × 10⁶X / 80,000X / 10⁻⁴ mm / 10⁻⁷ m / 10⁻⁹ m；
  - p.127：图注 8-2 的两个指数，1100 dpi 单字放大确认 **8 × 10⁴**（与正文 80,000X 一致）与 **1.7 × 10⁻⁶ m**；
  - p.128：左栏全部数字（2 × 10⁻⁷ m、1000 cm³、5 × 10⁻⁴ cm³、10⁻⁵ cm³、50 cm²、10⁻¹⁰ m 等）；
  - p.129：左栏数字（5 × 10⁷ / 2 × 10⁷ / 1 × 10⁷ / 10²²）、Fig. 1-6 / Fig. 1-7 引用、图注 8-3 全文；右栏图注下方确认**无正文**；
  - p.130：左栏正文、脚注全文、右栏数字（10⁻⁷ kg、10⁹、3 × 10⁸、10⁻⁹）；
  - p.131：右栏全部文字与两处行间公式；
  - p.132：左栏全文（3 × 10¹⁷、10²²、2 × 10⁹、260 angstroms）、右栏全文放大核对、页底确认；
  - p.133：图注 8-6 全文放大核对；
  - p.134：左栏顶部与中段（39/61/100/11 grams、39 percent/61 percent）、右栏底部停点确认。

## 2. #unclear、todofig、存疑处

- `#unclear`：**0 处**。所有看不清的字均经放大确认后录入。
- `#todofig`：7 处
  - 8-1a / 8-1b / 8-1c：铜酞菁颜料三幅显微照片（p.126 左栏，照片，扫描裁剪）；
  - 8-2：坏死病毒蛋白晶体电子显微照片（p.127 通栏，照片，扫描裁剪）；
  - 8-3：粒子径迹照片两幅（p.129 右栏，照片，扫描裁剪）；
  - 8-4：闪烁计数装置线条图（p.131 左栏，CeTZ 重绘；图中标注 Source / Screen / Microscope / To Vacuum Pump）；
  - 8-5：钋衰变曲线坐标图（p.131 左栏，CeTZ 重绘；纵轴 Activity (per cent) 0–100，横轴 Time (days) 0–700）；
  - 8-6：场离子显微镜四图组（p.133 整页：左上简化示意图 CeTZ 重绘，其余三幅照片扫描裁剪；示意图内标注 Screen / Tip）。
- 存疑（不构成 unclear，依据写明）：
  - p.130 脚注 "can count 10⁵ flashes a second" 的上标 5：1500 dpi 放大后字符平顶无闭合环，与图注 8-1c 中 10⁶ 的闭合环形状不同，判为 5（且与 1960 年代光电管计数率量级相符）。如插图批次另有高分辨率件可复核。

## 3. 疑似原书错误

- 无。原书 p.129 对气泡室的引用写 **Fig. 1-6、Fig. 1-7**（第 1 章的图），跨章引用照录，未改动。

## 4. 新发现的表外写法

- 本章图号带字母分图号：**8-1a / 8-1b / 8-1c**，图注各自独立成条（原书如此）。录入为三个 `#todofig("8-1a")` 等，`fig` 组件原样输出 "Fig. 8-1a"。建议登记 TERMINOLOGY/REVISIONS 说明此写法。
- 图注 8-2 中放大倍数 8 × 10⁴ 与正文 80,000X 并存，照录。
- p.126 图注 8-1b/c 的编号 "8-1b"/"8-1c" 前缀按 ch02 的处理保留在 caption 里由组件输出（`Fig. 8-1a`），与 `REVISIONS.md` 已登记的"去掉编号前缀"做法一致——此处编号即原编号，无需去掉。

## 5. 单章编译结果

- `build/agents/new-ch08a/main.typ`（`#counter(heading).update(7)` + include ch08.typ）：
  `typst compile ... --root . --font-path fonts --ignore-system-fonts` — **无错误、无警告**，共 12 页。
- 导出 `c-5.png…c-12.png`（100 ppi）与原书对应页逐段核对：章名、8-1～8-5 节标题与节号自动编号、全部数字与指数、行间公式（volume of sample = … = 1 × 10⁻¹¹ m³；Volume per disintegration = … = 30 × 10⁻³⁰ m³/disint）、脚注（* 编号）、图题全文均与扫描一致。

## 6. 障碍

- 无实质性障碍。Git Bash 偶发 `add_item … failed` 崩溃（_exit code -1073741819_），重跑同一命令即恢复；MuPDF 打开该 PDF 时的 `unknown keyword: 'Qq'` 告警不影响渲染结果。
- 初版把脚注锚点 `nucleus.*` 的星号写成了字面 `*`，触发 Typst 强调定界符错误；已改为 `nucleus.#footnote[…]` 内联锚点。

## 7. 本段之外未录入的页

- **p.135–159**（§8-5 后半、§8-6 起、FOR HOME, DESK, AND LAB、Problems、FURTHER READING）全部未录入，留给后续批次。
- p.134 末行 "There is an-" 是跨页断词（p.135 起为 "other…"），按任务范围停在此处，源码保留原书断字形式，待下一批衔接时还原为完整词并去掉多余连字符。

---

# ch08 录入报告 — 第二批（p.135–145，中段）

录入员：cont-ch08a（并行子 agent）
范围：p.135–145；p.146–159 未录入，留给下一批次。只在 ch08.typ 末尾续写，并把 p.134 末断词接上（"There is an-" → "There is an/\* p.135 \*/other…"，断字连字符按规则去掉）。

## 1. 完成页范围与看图清单

- 续写 `books/pssc-physics-2e/chapters/ch08.typ`（p.135–145，止于 p.145 末行 "In a sheet of aluminum the"，p.146 起留给下一批）。
- 逐页看图（`build/agents/cont-ch08a/pages/p0135.png…p0145.png`，200 dpi）：**p.135、136、137、138、139、140、141、142、143、144、145 全部 11 页均已看图**。
- 关键小字另做 clip 放大（`build/agents/cont-ch08a/p135-*.png` 等，400–900 dpi）核对：
  - p.135：右栏顶部两个分数 **4/7、8/7**（低分辨率下形似 1/2，放大后确认为 4/7、8/7；与 N₂O、NO 的质量比 16/28、16/14 一致）；图注 8-7 全文（Dalton 符号 1–20 清单、(21) 水分子式 HO、(25)/(28)）；
  - p.136：左栏分数行 1×4/7 … 5×4/7；右栏 10⁻⁷ kg、3 × 10¹⁷；
  - p.137：两个行间公式（0.89 gram 除式与 5 × 10⁻³ m³ 除式）、* 脚注（Å 换算含除号 ÷）、† 脚注（radon，"little under 4 days"）、0°C 无空格；
  - p.138：Table 1 全部 11 行（Hydrochloric acid vapor 0.1 … Ethane 0.6）；
  - p.139：H₂、HCl、Cl₂ 等；
  - p.140：图注 8-8 全文；
  - p.141：节标题放大确认为 **"-10 Molecular and Atomic Masses"（漏印 "8-"）**；3.34 × 10⁻²⁴ gram 除式；Table 2（7 行）与 Table 3（20 行，三位数原子质量带末位句点：105. / 327. / 344. / 333. / 179. / 394. / 109.）逐格核对；
  - p.142：开头句无上标（预览低分辨率把 "(about 10²⁴)" 错并成 "We²⁴⁾"，600 dpi 确认为 "We are always dividing by a large factor (about 10²⁴)"）；* 脚注（1961 年氧尺度废止）；"undoubtedly"（预览误读 undoutedbly）；
  - p.143：三行 amu 换算公式、(5.00 liters) × … = 22.4 公式、1/12 分数、2.016 g / 31.999 g 液体句、Sèvres；
  - p.144：**1/1836**；图注 8-9 全文（含 Knauss 出处）；**10²²**（预览误读 10²³，放大确认为 10²²，且与 1/5 克碳 ≈ 10²² 原子一致）；
  - p.145：图注 8-10、8-11 全文（"days' time"）。

## 2. #unclear、todofig、存疑处

- `#unclear`：**0 处**。所有看不清的字均经放大确认后录入。
- `#todofig`：5 处
  - 8-7：Dalton 元素符号表（p.135 右栏，线条图，符号 1–37 分组 Sample/Binary/Ternary/Quaternary/Quinquenary & Senary/Septenary，组名手写体；符号繁多，建议扫描裁剪）；
  - 8-8：HCl 分解示意图（p.140 底部通栏，线条图，CeTZ 重绘；框标注 Hydrochloric acid vapor / Hydrogen / Chlorine，中间加号）；
  - 8-9：NaCl 堆积模型照片（p.144 右栏上部，扫描裁剪；标注 Na = Sodium / Cl = Chlorine）；
  - 8-10：墨西哥铅矿石膏晶簇照片（p.145 顶部通栏，扫描裁剪）；
  - 8-11：溴酸钠四面体晶体照片（p.145 左栏，扫描裁剪）。
- 存疑（不构成 unclear）：
  - p.137 行间除式分子原书印作 **".89 gram"**（无前导 0；同段正文作 "0.89 gram"）。照录并在源码加注 `// 原书此式分子印作 ".89 gram"…`。疑似排版特征（分数分子丢前导 0），登记 REVISIONS 时请负责人定夺是否属"明显印刷错误"。
  - p.141 表 3 三位数原子质量的末位句点（"105." 等）为原书对齐记法，照录，源码已加注释。

## 3. 疑似原书错误

- **p.141 节标题漏印章号**：印作 "-10 Molecular and Atomic Masses"（800 dpi 放大确认 "-" 前无 "8"），页眉与上下文均为 8-10。数字版节号由模板自动生成，自然呈现为 8-10，无需改文字；已在源码加注释说明。未登记 REVISIONS（本 agent 无权改），请主会话登记。
- p.137 除式分子 ".89 gram"（见上）。

## 4. 新发现的表外写法（建议 TERMINOLOGY 登记）

- **多字母化学式的 Typst 写法**：`$H_2$O$_2$` 这类"文本+独立下标式"会报 `unexpected underscore`（`$_2$` 无底字）；本批统一改写为**整体一个数学式、元素符号加引号保持正体**：`$H_2 "O"_2$`、`$"Cl"_2$`、`$"NH"_3$`、`$"HNO"_3$`、`$"CO"_2$`、`$"Cl"^35$` 等。与既有 `$H_2$O`（H 斜体、O 正体混排）风格不完全一致，建议整章（乃至整书）统一化学式记法后一并替换。
- 行内页界注释在**词边界**处必须留空格（`the helium /* p.137 */ can`），否则前后词粘连；断词处则不留空格（`an/* p.135 */other`、`geo/* p.145 */logical`）。parallel-brief 的示例 `and/* p.9 */ calculation` 只示了断词一侧，建议在 pitfalls 里补明。
- 度数写法：原书为 "0°C"（° 与 C 间无空格，两处放大确认），与 ch09 已录的 "20°C" 一致。

## 5. 单章编译结果

- `build/agents/cont-ch08a/main.typ`（`#counter(heading).update(7)` + include ch08.typ）：
  `typst compile … --root . --font-path fonts --ignore-system-fonts` — **无错误、无警告**。
- 导出 `c-5.png…c-21.png`（80 ppi，共 21 页）与原书 p.135–145 逐段核对：断词衔接（There is another）、8-6～8-14 节号与标题、Table 1/2/3 全部数值、四组行间公式、三个脚注（*、†、*）、全部数字与指数、"geo-logical/geological" 断词还原，均与扫描一致。中途修掉的问题：`$_2$` 无底字报错、`Cl`/`NH`/`CO`/`HNO` 未加引号报 `unknown variable`、词边界页界标记吞空格（heliumcan / exactconversion）、geo- 断词连字符未去。

## 6. 障碍

- 无实质性障碍。Git Bash 偶发 `add_item … failed` 崩溃（exit -1073741819），重跑即恢复；MuPDF `unknown keyword: 'Qq'` 告警不影响渲染。
- clip 放大脚本对 y 超出页高（830 pt）的矩形报 `Invalid bandwriter header dimensions`，改在页界内取坐标即正常（脚本 `build/agents/cont-ch08a/clip.py`）。

## 7. 本段之外未录入的页

- **p.146–159**（8-14 后半、FOR HOME, DESK, AND LAB、Problems、FURTHER READING）未录入，留给下一批次。
- 停点：p.145 末行 "In a sheet of aluminum the"（p.146 起接续，跨页无断词）。

> **【已被取代】** 上面第一批/第二批报告里「p.146–159 未录入，留给下一批次」及其停点说明，已由下面「续录批次（p.146–159）」完成并取代；ch08 全章（p.125–159）现已录入完毕。

---

# ch08 录入报告 — 续录批次（p.146–159，收尾）

录入员：cont-ch08d（并行子 agent）
范围：p.146–159，接第二批停点（p.145 末 "In a sheet of aluminum the"，跨页无断词），补完整章：8-14 后半、§8-15 The Geometry of Crystals、§8-16 Order and Disorder、§8-17 A Brief Summary、An Essay（含 Organic Molecules / The Chemistry of Life 两个小标题）、FOR HOME, DESK, AND LAB 题 1–33、FURTHER READING。

## 1. 完成页范围与看图清单

- 改动文件仅 3 处：`books/pssc-physics-2e/chapters/ch08.typ`（末尾续写，未重写已有内容）、`books/pssc-physics-2e/notes/ch08-notes.md`（本小节）、`build/agents/cont-ch08d/`（临时文件）。
- 断句接合：`In a sheet of aluminum the /* p.146 */ crystal structure can be brought out by treating with acid.`——行内页界标记、不断行、跨页无断词，渲染核对为连续一句。
- 逐页看图（`build/agents/cont-ch08b/pages/p0146.png…p0159.png`，200 dpi，现成图，**未重新渲染**）：**p.146、147、148、149、150、151、152、153、154、155、156、157、158、159 共 14 页全部看图**。
- 现成高倍裁剪图 30 余张**全部直接用 ViewImage 看过**（p146-cap8-12/13、p148-cap8-15、p148-lattice/2/3、p149-cap8-16a/b/c/d、p150-cap8-17a/b、p152-formulas1/2、p154-cap8-19、p155-cap8-20、p156-cap8-21a/a2/b、p157-1/5/7-8/8/9、p158-12/13/14/16/17、p159-31/fr1/fr2/fr3），用于图注全文、小字、公式、题号、书目人名。
- 另有 11 批疑点补裁（**仅在确有缺字/歧义时补**，均在 `build/agents/cont-ch08d/chk*.png`，脚本 `crop_check*.py`，一律 `uv run --with pillow python`）：核对 π、10⁻⁴、4.3×10¹⁶、2×10²、50 grams、30 percent、"featureless"、"plane face."、"of which"、温度负号、两个行间公式标签、题 17 表格下标、FURTHER READING 人名等。

## 2. #unclear、todofig、存疑处

- `#unclear`：**0 处**。所有字均经放大确认后录入，无凭常识补写。
- `#todofig`：**11 处**——8-12、8-13、8-14、8-15、8-16、8-17、8-18、8-19、8-20、8-21a、8-21b。每处均附 `// FIG 8-N:` 注释（类型、印刷页、图题全文）与 `// 图来源：待插图批次（扫描裁剪 p.N）`。
  - 8-16 图注原书**无 "8-16" 编号前缀**；据 p.148 正文 "(See Fig. 8-16.)" 与现成裁剪件命名判为 Fig. 8-16，编号由组件输出，注释已说明。图中 A、B 原带矢量箭头，因全书矢量记号待定，暂用斜体 `$A$`/`$B$`。
- **p.153 一张无编号插图未插入 todofig**：硬脂酸 "stretched formula" 结构式（原书只有图下标签 "stretched formula"，无 8-N 图号）。按"不编造图号"原则，仅以 `// FIG （原书无编号）: …` 注释登记类型、印刷页、图下标签全文，并写 TODO 交插图批次；标签文字照录为居中粗体。此处明确列出，避免插图批次遗漏。
- 存疑（均经放大确认后照录，不构成 unclear）：
  - 图注 8-15 "we never go **π** over and up one"（放大确认是 π，非 √2 或数字 2）。
  - p.152 "as you can see in *too, toot, to, tot*"（四词顺序经 p152-formulas1.png 确认）。
  - 题 3 "What part of your **data** would you expect…"（整页图初读 result，放大确认 data）。
  - 题 7 "square screen $10^(-4)$ meters on an edge"（初读 10⁻¹，放大确认 10⁻⁴，与 §8-3 "one-tenth millimeter" 一致）。
  - 题 8 `$3 times 10^18$`、题 9 `4.3 × 10^16`、题 10 "**50** grams of sodium chloride"（初读 56）、题 14 `9 × 10^17`、题 25 "63.5 amu and 35.5 amu"、题 26 "**30 percent**… **65 amu**"（初读 65 percent）、题 29 `2 × 10^2 amu`（初读 10⁵）均放大确认。
  - p.148 右栏 "the units **of which** may be single atoms…"（初漏 "of"，放大确认后修正）。
  - p.154 右栏首词 "and **featureless**"（初读 fearless）、p.147 左栏末 "some other recognizable **plane face.**"（初读 plane of faces），均放大确认。
  - 题 17 表格四行下标（Cu₁Cl₁/Cu₂Cl₁、Cu₁Cl₁/Cu₁Cl₂、Cu₁Cl₂/Cu₁Cl₁、Cu₁Cl₃/Cu₂Cl₃）放大确认。
  - FURTHER READING 人名/标点：DUBOS RENÉ、SINGER PHYLIS、Lavoisier、Mendeléeff、"Harper, 1959: Torchbooks"（年份后冒号）均按 p159-fr1/2/3.png 照录。

## 3. 疑似原书错误

- 无确凿原书错误。以下句式特殊处放大确认扫描如此，照录未改写、未登记 REVISIONS（本 agent 无权改）：
  - p.148 右栏 "With less complex crystals, the units of which may be single atoms as in diamond, or groups of atoms as in salt, or molecules of modest size as in sugar, the story is the same."（主语后接独立主谓，chk10-148-top.png 放大确认）。
  - 图注 8-15 用 π 与 "irrational combination" 呼应，照录。
  - 题 12 分数行 "to be as 3/4, of hydrogen and oxygen in water as 1/8, and of carbon and hydrogen in the compound methane as 3/1" 照录。
  - 题 23 "(Section 10.)"、题 9 "(Section 3.)" 等括号句点照录。

## 4. 新发现的表外写法（建议 TERMINOLOGY 登记）

- 化学式：本批沿用第二批 notes 方向，全部写成**一个数学式、元素符号加引号保持正体**：`$"C"_18 "H"_36 "O"_2$`、`$"C"_12 "H"_22 "O"_11$`、`$"C"_2 "H"_6 "O"$`、`$"H"_2 "O"$`、`$"CO"_2$`、`$"NH"_3$`、`$"CH"_3$`、`$"Cu"_1 "Cl"_1$`、`$"C"_x "H"_y "O"_z$` 等。与第一批 `$H_2$O`（H 斜体）仍不完全一致，建议整章/整书统一化学式记法。
- 单位上标用 Typst 数学：`$"cm"^3$`、`$"m"^2$`、`$"gm/cm"^3$`（沿用本章 Table 1–3 与 `"kg/m"^3` 写法）。
- 负指数一律括号形式 `$10^(-N)$`（`$10^(-10)$`、`$10^(-4)$`、`$10^(-20)$`、`$1.6 times 10^(-10)$`）；正指数不加括号（`$8 times 10^4$`、`$2 times 10^2$`）。
- 温度用文本 `−117°C`（U+2212 减号 + °），沿用已有 "0°C" 写法。
- 页界：词边界处 `word /* p.N */ word`（两侧留空格）；同页跨栏断词直接还原（obvious、differences、however、cutting、industrial 等），不插页界标记。
- 两处跨页句子为避免被 `#todofig` 块打断，把整段上接到前页段末（p.147→148 "Atoms are /* p.148 */ measured…"、p.149→150 "or even /* p.150 */ of another…"），使 todofig 落在段落边界；源码留 `// （p.N 首段已上接…）` 说明注释。
- 分图号写法延续第一批：8-21a / 8-21b 各自独立 `#todofig`。
- 栏目：原书无独立 Problems 标题，题 1–33 全部并入 `#sidebar`（参照 ch02.typ）；带 * 的 10 题用 `#short-problem("8-节号")`（3→8-2、6→8-3、10→8-5、13→8-7、18→8-9、21/22/23/24→8-10、27→8-11）；`=== FURTHER READING` 用三级标题，书目书名用 `_…_` 斜体。
- 几何级数写 `$ 1 + f + f^2 + f^3 + dots.c = frac(1, 1 - f) $`；`A ± 2B` 写 `$A plus.minus 2 B$`。

## 5. 单章编译结果

- `build/agents/cont-ch08d/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(7)`、`#include "/books/pssc-physics-2e/chapters/ch08.typ"`）：
  `typst compile … --root . --font-path fonts --ignore-system-fonts` — **无错误、无警告**（EXIT=0，无任何输出）。
- 导出 `c-1.png…c-31.png`（`--ppi 80`，共 31 页；模板 front matter 占前 4 页），抽查 c-21～c-31 与原书 p.146–159 逐段核对：断句接合、§8-15/8-16/8-17 自动节号、8-12～8-21b 图题全文、An Essay 与两个小标题、两个行间化学式与标签、stretched formula 标签、题 9 表格与几何级数公式、题 17 化学式表格、题 1–33 编号与 10 个星号题、FURTHER READING 九条书目，均无截断、无重叠、无文字丢失。
- 修正 "of which" 后重新编译 + 重新导出 PNG，仍 EXIT=0、无输出。

## 6. 障碍

- 无实质障碍。14 页整页图与 30 余张现成裁剪图直接复用，未重新渲染；仅对确有歧义的小字做 11 批补裁（均在 `build/agents/cont-ch08d/`）。
- 现成裁剪件多为图注/题目局部，少数（FURTHER READING 人名、题 9/17 表格、p.154 首词、p.148 "of which"、p.150 左栏）需按整页图坐标再放大一次才确认；初读整页图的误读均以放大图为准修正（见第 2 节）。
- 未运行 `git add/commit/push`；未改 `common/`、`main.typ`、其他章文件、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、`original/`。

## 7. 停点

- **ch08 全章（p.125–159）录入完毕，本批无停点**。
- 遗留（非本批范围，交专门批次）：11 处 `#todofig` 待重绘/裁剪；p.153 一张无编号 stretched formula 结构式待补（见第 2 节）；化学式记法、矢量记号、单位上标、强调写法等表外写法待整书统一（由主会话登记 TERMINOLOGY/REVISIONS）。


## 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.125–159，扫描路径 `build/agents/ch08-proof/scan/` 35 页，另查看 p.680 与 600–900 dpi 局部证据；与当前 `chapters/ch08.typ`、`figures/ch08-figures.typ` 及相关位图对照。
- 发现正文/页界/标点差异：p.126–127 漏一段跨页正文；p.128 冒号误为句点；p.129 `luminous` 断字连字符未还原；p.130 `fast-moving` 栏内页界误标；p.131 `microscope` 断字连字符未还原；p.136 `material` 误为 `metal`；p.147 `the characteristic angles` 与 `little facets` 误录；p.148 `pile` 误为 `form`；p.149 `glass` 误为 `glasses`、`off` 误为 `of`；p.155 `less` 误为 `more`。
- 发现数字/符号差异：p.130 脚注 `10^5` 应为 `10^6`；p.137 `3 × 10^23` 应为 `3 × 10^21`；p.137 单数 `angstrom` 多录 `s`；p.149 Fig. 8-16 的 `+` 误为 `±`，并有分号改逗号。
- 发现多处插图内容缺失或失真：p.153 无编号 stretched formula 尚未呈现；Fig. 8-3b 标尺/照片裁切不全；Fig. 8-5 曲线进入负活性且缺 0 刻度；Fig. 8-6 白色断带；Fig. 8-7 Dalton 符号被循环图案替代；Fig. 8-15 标签/晶体结构改变；Fig. 8-16 晶格边界与向量关系改变；Fig. 8-17、8-19 裁切不全；Fig. 8-21b 主链结构被重复片段替代；另有 Fig. 8-1b、8-11 裁切不全。
- 题 30 末标点应照扫描为 `238 amu.)`；其它正文、题 1–33、星号题与 p.680 答案对应未发现问题。本轮只核对内容，版面后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.125–159；成书 PDF 页 177–218（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：24 个图位（CeTZ 函数 8 个，其中相对复核前改动 8 个）；图类订正见第十五节。带 * 题 10 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
