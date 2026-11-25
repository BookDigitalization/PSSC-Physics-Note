# ch16 录入报告（第一批：p.268–278）

录入员：ch16 前半批次 agent（代号 new-ch16a），2026-11-13。

## ① 完成页范围与看图清单

- 范围：**p.268–278**（Ch.16 "Waves and Light" 共 14 页的前 11 页；p.279–281 留给后续批次，未写）。
- 新建文件：`books/pssc-physics-2e/chapters/ch16.typ`、本报告；临时文件在 `build/agents/new-ch16a/`（pages、clips、main.typ、clip*.py）。未改其它文件，未 git。
- **逐页看图清单（11/11 全看）**：p0268、p0269、p0270、p0271、p0272、p0273、p0274、p0275、p0276、p0277、p0278（均 200 dpi 整页 + 存疑处 clip 放大 300–400 dpi）。
- 放大核对点：p.268 converging/diverging（正体）；p.269 `_normal_` 斜体；p.270 Fig 16-7 图内标注（`a + i = 90°`、`a + i' = 90°`、`∴ i = i'`，小写斜体 a）与 `labelled` 双写；p.272 `_periodic_/_period_/_frequency_` 斜体与 `wavelength λ (lambda)`；p.273 Fig 16-12 标注（A、B 与 A、B′）、`_both_` 斜体；p.274 脚注全文；p.275 Newton(1669)/Huygens(1677)/1862/1883/1.33；p.276 `_dispersion_`、`(i.e., decreased…)`、`_dispersive_ medium`、脚注全文；p.277 "wave lengths"（两词，原书如此）；p.278 习题 1–7 与 Fig 16-21 角度（20°/50°）、Section 11-7。

## ② unclear / todofig 清单

- `#unclear`：**0 处**（所有存疑处均已放大确认，无需黄底标注）。
- `#todofig`：**21 处**（Fig. 16-1 … 16-21，均附 `// FIG 16-N` 注释，含类型、印刷页、图注全文与图中标注）：
  - 线条图（可 CeTZ 重绘）：16-1（波形剖面 crests/troughs）、16-4（扩展圆脉冲）、16-5（圆脉冲小段）、16-7（入射斜挡板几何，含公式 a + i = 90° 等）、16-8（直波反射几何）、16-12（频闪快门两图 A/B 与 A/B′）、16-15（折射几何，含 sin i/sin r = λ₁/λ₂ = constant）、16-18（波纹槽布置）、16-21（For Problem 3，角度 20°/50°）。
  - 照片（裁剪位图）：16-2（波纹槽装置）、16-3（直脉冲两时刻）、16-6（斜挡板反射）、16-9（圆脉冲反射上下两幅）、16-10（周期直波）、16-11（周期圆波）、16-13（深浅水折射）、16-14（边界折射）、16-16（低频折射）、16-17（高频折射）、16-19（开口衍射）、16-20（三幅不同波长，λ/w = 7/10、5/10、3/10）。

## ③ 疑似原书错误 / 表外写法

- 无数字类原书错误发现。两处原书自身的不一致，**照录**：
  1. p.277 "diffraction of water waves of different **wave lengths**"（两词），同段稍后用 "wavelengths"（一词）——原书如此。
  2. p.270–271 "labelled"（英式双写），本批其余处用 "labeled" 类词未出现，无需处理。
- Fig 16-7 图内公式用小写斜体 `a`（不是 α），放大确认；绘图批次照此重绘。

## ④ 单章编译结果

- `build/agents/new-ch16a/main.typ`（`#counter(heading).update(15)` + include ch16.typ）编译：**无错误、无警告**（两轮均通过）。
- 导出 PNG（正文 c-5…c-13，共 9 页）与原书 p.268–278 逐段核对：文字、公式（v = l/t、v = λ/T、v = fλ、sin i = λ₁/AB、(sin i)/(sin r) = λ₁/λ₂ = constant、n₁₂ = λ₁/λ₂ = v₁/v₂）、两处 `*` 脚注（均按原书星号编号）、习题 1–7、图题全部一致。
- 过程中修正两处：`deg` 在 Typst 数学中渲染为字面字母 → 改用 `°` 字符（题 2、题 4）；跨页断段 6 处改为行内 `/* p.N */` 连接（"but in practice / it is rather difficult"、"the wave- / length"（还原 wavelength）、"shorter than λ₁, / the wavelength in the deep part"、"call the / constant"、"we see the re- / fraction"（还原 refraction）、"the amount of bend- / ing"（还原 bending））。

## ⑤ 障碍

- 无实质障碍。Git Bash 偶发 `add_item` 崩溃，改用 PowerShell 执行编译；MuPDF 报 `unknown keyword: 'Qq'` 噪音不影响渲染输出。

## ⑥ 停点

- 停在 **p.278 末 / p.279 首**：FOR HOME, DESK, AND LAB 第 7 题只录到原书 p.278 页末断词 "…the circular pulse originat-"，行内标 `/* p.279 */`，源码尾有注释说明。p.279–281（第 7 题续完、可能的更多习题 / FURTHER READING 等）待后续批次。
- **（已由下方「收尾批次」取代，见下。）**

---

## 收尾批次（p.279–281）

录入员：ch16 收尾批次 agent（代号 `cont-ch16b`），2026-11-13。

> **旧停点已被取代**：第一批 ⑥「停点」所述「第 7 题断在 p.278 页末 `originat-`、p.279–281 由后续批次录入」已完成。源码中「由后续批次录入」的过时注释已删除；断词按 `common/TERMINOLOGY.md`「已定：还原」拼成 `originating`，`/* p.279 */` 页界标记保留在断词拼接处、不断行。sidebar 的 `]` 由断词处移至第 31 题与图 16-27 之后。

### ① 完成页范围与看图清单

- 范围：**p.279–281**（3 页），补完整章 p.268–281（Ch.16 "Waves and Light" 共 14 页的末 3 页）。
- 改动文件：`books/pssc-physics-2e/chapters/ch16.typ`（**仅末尾 sidebar**：接断词、删过时注释、续录第 7 题 (a) 续/(b)/(c) + 题 8–31 + 图 16-22…16-27 + FURTHER READING + `// p.280`／`// p.281` 页界）、本报告。**p.268–278 已有正文未动**。未改其它文件，未 git。
- 临时文件：`build/agents/cont-ch16b/`（`pages/`、`clips/`、`clip.py`、`clip2.py`、`pagecount.py`、`main.typ`、`out.pdf`、`c-5…c-15.png`）。
- **逐页看图清单（4/4 全看，均 200 dpi 整页 + 存疑处 clip 放大）**：
  - `p0278`（只核对断点）+ `p0278-break`（400 dpi）：确认第 7 题页末断词 `…the circular pulse originat-`，图 16-21 图题 `16-21 For Problem 3.`。
  - `p0279` + 4 块 400 dpi（`p0279-L-top`／`-L-bot`／`-R-top`／`-R-bot`）+ 高倍 `A`（650 dpi，图 16-22 图注编号）、`B`（620 dpi，题 13 分数与题 15 措辞）。
  - `p0280` + 4 块 400 dpi（`p0280-L-top`／`-L-bot`／`-R-top`／`-R-bot`）+ 高倍 `C`（700 dpi，题 24 速度）、`D`（700 dpi，题 22 指数与 `feet per min`）。
  - `p0281` + 4 块 400 dpi（`p0281-L-top`／`-L-bot`／`-R-top`／`-R-bot`）+ 高倍 `E`（700 dpi，图 16-26 图注编号）。
  - OCR 文字层只用于定位，未复制；所有文字以放大扫描为准。

### ② unclear / todofig 清单

- `#unclear`：**0 处**（所有存疑处均放大确认，无需黄底标注）。
- `#todofig`：**新增 6 处**（Fig. 16-22 … 16-27，均附 `// FIG 16-N` 注释，含类型、印刷页、图注全文与图中标注）：
  - 16-22（照片，p.279 左栏，椭圆挡板：圆形脉冲由 A 发出、会聚于 B，标注 A、B）：`Reflection from an elliptical barrier. A pulse has been generated at A and is photographed as it converges on B.`
  - 16-23（线条图，p.279 左栏，直角挡板 barrier、45°、入射箭头与虚线法线）：`A straight pulse approaching a right-angled barrier.`
  - 16-24（照片，p.280 左栏，直波在渐浅水中弯曲）：`Curving of a straight wave when the water becomes more and more shallow from one side to the other.`
  - 16-25（线条图，p.280 右栏，(deep)／(shallow)／barrier／straight wave generator／小圆点）：`The ripple-tank arrangement used in making the picture in Fig. 16-26. The oval region between the barriers has shallow water, while water in the rest of the tank is deep.`
  - 16-26（照片，p.281 左栏）：`The wave pattern with periodic waves and an arrangement as in Fig. 16-25.`
  - 16-27（照片，p.281 右栏）：`The same wave pattern as in Fig. 16-26 but with a shorter wavelength.`
  - 连同第一批 21 处，全章 todofig 共 **27 处**（16-1 … 16-27）；已有占位未动。
- **放大定稿的易混点**（均以高倍 clip 为准，纠正 200 dpi 整页初读的误读）：
  1. 题 13 (a) `1/10` sec、(b) `1/2` sec 为两个叠排分数；(b) 初读误作「1 sec」，放大确认为 `1/2`。
  2. 题 15 开头为 `circular periodic waves`、`first and sixth circular crests`（复数）；初读漏 `periodic`、误作单数 `crest`。
  3. 题 24 浅水速度 **24 cm/sec**（非 26）；深水 34 与 32 cm/sec；入射角 60°。
  4. 题 22 (a) 结尾是 `in feet per min?`（非 `minute`）；(b) `6.0 × 10^14`、`3.0 × 10^(-5)`。
  5. 断词 `originat-` + `ing` → `originating`，`/* p.279 */` 置于拼接处、不断行。
- 公式写法（均有项目先例）：`$6.0 times 10^14$`、`$3.0 times 10^(-5)$`（负指数括号形式，同 ch02／ch04）、`$1/10$`／`$1/2$`（Typst 数学渲染为叠排分数，同本章 p.272 `$1/10$`）、角度 `$45°$`／`$60°$`、斜体 `$A$`／`$B$`／`$lambda$`／`$f = 4$`。
- 带 `*` 的 short problems 用 `#short-problem("16-4")`（题 10、11、12）与 `#short-problem("16-5")`（题 17、18、20），参数口径沿用第一批 `"16-1"`／`"16-3"`；普通题用 `+ 题文`。

### ③ 疑似原书错误 / 表外写法（均照录，未改源码数字与结论）

- **图注编号首位「1」缺失**：图 16-22（p.279 左栏）图注印作 `6-22 Reflection from an elliptical barrier. …`，650 dpi clip 确认首位无 `1` 笔画；图 16-26（p.281 左栏）印作 `6-26 …`，左侧仅存一条细竖线（疑为 `1` 残笔）。同批的 16-23、16-24、16-25、16-27 均为完整 `16-N`。`// FIG` 注释如实记为 `6-22`／`6-26` 并注明；`todofig("16-22")`／`("16-26")` 沿用全章图号体系（组件输出 `Fig. 16-22`／`Fig. 16-26`，与正文引用 `Fig. 16-22`、`Fig. 16-26` 一致）。疑为原书印刷／裁切缺陷，未擅自补 `1`。
- **FURTHER READING 作者名小型大写**：原书作者行以小型大写排印（`ANDRADE, E. N. DA C.`、`BENADE, ARTHUR H.` …），连接词 `and` 为小写。沿用 ch15 等章惯例照录全大写作者名、书名 `_斜体_`、句点在斜体内；`DA C.` 按可见大写照录（标准写法为 `da C.`）。引导段文字与 ch15 逐字一致。此为排版呈现，未改内容；不新增 TERMINOLOGY 词条。
- 其余无数字类原书错误。第一批记录的两处不一致（p.277 `wave lengths`、p.270 `labelled`）不在本批范围。
- 新发现的表外写法：无（公式、单位、分数、角度写法均已有先例）。

### ④ 单章编译结果

- `build/agents/cont-ch16b/main.typ`（`#import "/common/series.typ": *` + `#show: series` + `#counter(heading).update(15)` + `#include` ch16.typ）：`typst compile … --root . --font-path fonts --ignore-system-fonts` **无错误、无警告**（exit 0，无任何输出）。
- 产物 15 页；导出 PNG `--ppi 80 --pages 5-15`（`c-5…c-15`，11 张）。逐段核对 `c-12`（sidebar 开头题 1–4、25°／30°、图 16-21）、`c-13`（题 5–15、断词 `originating`、图 16-22／16-23、`1/10`／`1/2`）、`c-14`（题 16–24、图 16-24、`6.0 × 10^14`／`3.0 × 10^-5`、24 cm/sec）、`c-15`（题 25–31、图 16-25／16-26／16-27、FURTHER READING 5 条书目）：文字、公式、数字、题号（**1–31 连续**）、星号题、图题全部与放大扫描一致。
- `// p.280`／`// p.281` 单独一行插在 sidebar 列表中间未打断编号（c-13→c-15 题号连续 1…31，已核对）。

### ⑤ 障碍

- Git Bash 偶发 `add_item` 崩溃（第一批 notes 已记录），改用 PowerShell 执行 `uv run` 与 `typst compile`；原书渲染用 Git Bash 正常。`uv run python …/pagecount.py` 首次 exit 1 且无输出，重跑加 `2>&1 | Out-String` 正常。无实质障碍。
- `fonts/` 目录为空，但编译无缺字体报错（包内自带／已缓存），导出 PNG 正常。

### ⑥ 本段之外未录入的页

- 无。ch16「Waves and Light」全章 **p.268–281** 已录完（第一批 p.268–278 + 本批 p.279–281）。下一章（ch17）不在本任务范围。

## ⑦ 内容终校（2026-11-24，ProofCh15Ch16）

### 核对范围与证据

- 逐页看扫描整页 **p.268–281（14/14）**，200 dpi 证据在 `build/agents/ProofCh15Ch16/scans/p0268.png` … `p0281.png`；核对正文、公式／指数／单位、脚注、节号、图题出处、FOR HOME, DESK, AND LAB 题 1–31、FURTHER READING。
- 章节源为 `books/pssc-physics-2e/chapters/ch16.typ`；CeTZ 源核对 `books/pssc-physics-2e/figures/ch16-figures.typ`，位图及裁剪说明核对 `books/pssc-physics-2e/notes/ch16-figures-notes.md`。数字版定位证据使用 `build/agents/ProofCh15Ch16/built/b393.png` … `b414.png`（数字版页码不等于原书印刷页码），不以成书文字层替代扫描。
- 书末 Answers p.681–682 的对应区块均看扫描（`build/agents/ProofCh15Ch16/scans/p0681.png`、`p0682.png`），Chapter 16 现有答案源 `back-matter/answers.typ:310–330` 的题 1、2、3、10、11、12、17、18、20 与扫描一致；普通题没有答案，不擅补。

### 确定的扫描—源／重绘差异（未改源码）

- **p.268 Fig. 16-1（`ch16.typ` `#fig("16-1", fig-16-1())`，`figures/ch16-figures.typ:45–64`）**：扫描 `scans/p0268.png` 的图为一条水面波形及其下方连续灰色水体填充，只有同一界面波；数字版 `built/b393.png` 的 Fig. 16-1 另画出一条独立的下方波线（并将上方波线填灰），增加了原图没有的第二波形，改变图示语义。需重绘为单一波形＋水体填充；本轮仅登记。
- **p.258 Fig. 15-6 同型问题在本章题图中对应存在**：本章核对图形时确认 CeTZ 的 `figures/ch15-figures.typ:101–147`（数字版证据 `built/b375.png`）使用 `mirror: true` 的脉冲函数会从非零高度突然接入，多个面板出现尖锐／近竖直边；原书扫描 p.258 `scans/p0258.png` 的 Fig. 15-6 六幅分量脉冲均从基线平滑起落。该项归 Chapter 15，已在 ch15 notes 登记。
- **p.273 Fig. 16-12（`ch16.typ` `#fig("16-12", fig-16-12())`，`figures/ch16-figures.typ:248–275`）**：扫描 `scans/p0273.png` 中各虚线从上方竖直波峰向右下方延伸，后一时刻的波峰排在右侧；当前 CeTZ `built/b401.png` 将虚线／后一波峰排向左下方，改变传播相位方向。上、下两组 A/B（下组 B′）数量和 λ 标识虽保留，但几何方向需按扫描修正；本轮仅登记。
- **p.265 Fig. 15-14、p.258 Fig. 15-6 以及 p.265 Fig. 15-15／p.266 Fig. 15-18** 的 CeTZ 脉冲边界／波形差异归 ch15 notes；本 ch16 不重复改源。

### 逐图／位图核对结论

- p.269–275 的现有 Fig. 16-2/3/4/5/6/7/8/10/11/13/14/15/16/17、p.277 Fig. 16-18/19/20、p.278 Fig. 16-21、p.279 Fig. 16-23、p.280 Fig. 16-24/25、p.281 Fig. 16-27：图题、主体语义、方向、A/B/P/λ/角度及照片裁剪主体与扫描一致，未发现除 Fig. 16-1、16-12 外的确定内容差异。CeTZ 对复杂几何的线条位置为重绘近似，不将版式比例差异误报为内容差异。
- **Fig. 16-9 遗漏仍存在**：原书 p.271 `scans/p0271.png` 有完整照片及图题 “Reflection of circular pulse from a straight barrier …”；`ch16.typ` 没有该图的 `// FIG`、`#fig` 或位图调用，既有 `ch16-figures-notes.md:88–91` 已记为未补占位。本轮确认未解决，不伪称全图已入源。
- **p.278–279 跨页断词**：扫描 `scans/p0278.png` 页底为 `…tiny segments of the circular pulse originat-`，高倍证据 `clips/p278-originat.png`；p.279 开头 `ing from A …`，证据 `clips/p279-ing.png`。源 `ch16.typ` 的题 7(a) 在行内 `/* p.279 */` 拼接为 `originating`，未补字、未断开语义，符合既有 TERMINOLOGY 还原规则。
- **p.279 Fig. 16-22 缺首位**：高倍 `clips/p279-number.png` 明确图题印作 `6-22 Reflection from an elliptical barrier`，无可辨首位 1；源 `ch16.typ` 的 `// FIG 16-22` 注释记录原样并以 `#fig("16-22", …)` 保持章节图号，属于既有登记，不是本轮擅补。
- **p.281 Fig. 16-26 缺首位／残笔**：高倍 `clips/p281-number.png` 图题左缘仅见细竖残迹后接 `6-26`，与同页完整 `16-27` 对照；源注释记录原书 `6-26` 并保持 `#fig("16-26", …)`，属于既有登记。

### 未完成／限制

- 本轮只改本 notes 文件；未改 `.typ`、位图、公共表，也未编译、测试或格式化。确定差异 Fig. 16-1、Fig. 16-12 及 Fig. 15-4／15-6 的图形修订留主会话处理；Fig. 16-9 仍是录入遗漏。除所列差异外，文字／公式／题目／答案和已存在位图未发现确定扫描—源差异。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.268–281；成书 PDF 页 381–406（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：27 个图位（CeTZ 函数 12 个，其中相对复核前改动 6 个）；图类订正见第十五节。带 * 题 9 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：补录整幅漏录的 Fig. 16-9；16-1、16-5、16-8、16-12、16-15、16-23 按扫描重画；ch16 第 144 行同类公式解析错误已修。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
