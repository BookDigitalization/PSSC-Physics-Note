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
