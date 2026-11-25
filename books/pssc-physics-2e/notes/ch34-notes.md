# ch34 录入报告 — 第 34 章 Quantum Systems and the Structure of Atoms（前半）

录入员批次：new-ch34a（2026-11-16）

## 1. 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/chapters/ch34.typ`，录入**印刷页 p.638–650**（本章全章 p.638–662 的前 13 页）。**p.651–662 明确未录入，留给后续批次**。
- 渲染命令：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 638-650 --dpi 200 --out build/agents/new-ch34a/pages`（映射 PDF 662–674）。
- **逐页看图清单（13 张整页图全部 ViewImage 看过）**：p0638、p0639、p0640、p0641、p0642、p0643、p0644、p0645、p0646、p0647、p0648、p0649、p0650。
- 章标题按扫描章首页 p.638 + 目录 Title Case：`Quantum Systems and the Structure of Atoms`。章首页右半大字装饰未录入。Part IV。
- 大量模糊处用高 dpi 局部裁剪复核（脚本 `build/agents/new-ch34a/clip.py`，300–450 dpi），并用 `locate.py` 仅定位 OCR 短语坐标再回看扫描图，**未复制任何 OCR 文字**。

## 2. 文件改动

- 新建：`books/pssc-physics-2e/chapters/ch34.typ`、本笔记。
- 临时文件：`build/agents/new-ch34a/`（main.typ、out.pdf、clip.py、locate.py、info.py、pages/、check/、大量裁剪 PNG、peek/p0651.png）。
- 未改其它文件；未执行 git。

## 3. todofig 清单（9 处，均为占位待插图批次，各带 `// FIG 34-N` 注释、图题全文照录）

| 图号 | 类型 | 印刷页 | 位置 |
|---|---|---|---|
| 34-1 | 线条装置图（电子枪经小孔向 gas 室发射电子，two vacuum pumps、V_A、右侧能量测量口） | p.640 | 右栏上部 |
| 34-2 | 坐标/能级图 (a) mercury (b) cesium，ground state 为零、顶部 ionization 阴影 | p.641 | 右栏上部 |
| 34-3 | 线条示意图（before/after 三幅：弹性碰撞／非弹性激发／发光返回基态，"load" 示动能） | p.643 | 上半跨栏 |
| 34-4 | 照片＋能级图组合（水银蒸气受电子轰击光谱 a–d，含 Fig 34-4 出处） | p.644 | 整页 `#sidebar` 框内 |
| 34-5 | 照片（钠吸收光谱短波长区，底片负片亮线，含 H. Kuhn 德文出处） | p.645 | 右栏下部 |
| 34-6 | 线条示意图（光子轰击原子四幅 a–d：能量不足／恰好激发／再发射／电离，"load" 示光子能量） | p.647 | 整页 |
| 34-7a | 坐标/能级图（氢原子能级，Lyman / Balmer 系 Hα Hβ Hγ Hδ 跃迁箭头） | p.648 | 左栏上部 |
| 34-7b | 照片（辉光氢气巴尔末系前十几条谱线） | p.648 | 左栏中部 |
| 34-7c | 照片（巴尔末系 n=6 到 n=20+，含 G. Herzberg 德文出处） | p.648 | 左栏下部 |

- **Fig 34-8 不在本批**：正文 p.649–650 多次引用 "Fig. 34-8"，但经渲染 p.651（仅看图、未录入）确认，该图（驻波橡胶管四幅照片 + 图题）实际位于 **p.651**，属下一批，本批未为其建占位。
- 图 34-7a/b/c 的 `// FIG` 与 `#todofig` 置于 p.648 左栏正文 "$E_I$" 段之前，保持原书双栏阅读顺序。
- 图 34-5 置于 p.645 右栏 "…only the" 与 p.646 续文之间，跨页句仍连贯（编译 PNG 已核对）。

## 4. unclear / 存疑

- **无 `#unclear` 标记**。本批所有录入文字均经扫描图（多为局部放大）确认。

## 5. 疑似原书错误／原书异常（照录，未改）

1. p.642 "The experiments we described in the last section tell us…" — 已按扫描录为复数 `tell`（录入过程中曾误写 `tells`，经 450 dpi 裁剪核对后修正）。
2. p.646 "…a modern and powerful tool for physicist and chemist." — 原书用单数 `physicist and chemist`（450 dpi 裁剪确认），照录。
3. p.641 "…for mercury the ionization energy turns out to be 10.4 electron volts" 与图 34-2 刻度一致，无矛盾。
4. p.639 脚注（excited state 说明）与正文数字均照录，无异常。

## 6. 新写法／口径备忘

- 首行章标题 `= Quantum Systems and the Structure of Atoms`，第二行 `#import "/common/series.typ": *`。节标题 `== 节名`（不手写节号，模板自动 34-1…34-5）。
- 页界：段间用 `// p.N`；句中用行内 `/* p.N */`（共 p.640/641/642/643/645/646/648/649/650 九处），均未断行。整页图/栏目框用 `// p.N — …` 说明（p.644/647/648）。
- 跨页断词按 TERMINOLOGY 还原为完整词：p.642→643 "in-/* p.643 */ternal" 起初误留连字符渲染成 "in-ternal"，据扫描（p.643 顶为 "ternal energy states"）改为 `in/* p.643 */ternal`（完整词 internal）。
- 公式全部 Typst 原生数学；负指数用括号形式如 `$4.14 times 10^(-5)$`、`$9.19263177 times 10^9$`；温度/数值照录（如 `$E_2 = (-13.6 "ev")/(2)^2 = -3.4 "ev"$`）。共 9 个独立公式行。
- p.644 水银光谱分解栏目用 `#sidebar` + `#align(center)[#smallcaps[...]]` 标题；原书 * 脚注 3 处用 `#footnote[...]`（含 p.649 Bohr Correspondence Principle 长脚注，跨两段）。
- 原书斜体（_any_、_time_ 等）用 `_…_`；图题出处按 TERMINOLOGY 照录（含德文变音 ü、下标 K₂/Na₂/Cs₂）。

## 7. 单章编译

- `build/agents/new-ch34a/main.typ`：`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(33)`、include ch34.typ。
- `typst compile build/agents/new-ch34a/main.typ build/agents/new-ch34a/out.pdf --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**，输出 14 页。
- 导出 `check/page-01.png`…`page-14.png`（pdftoppm -r 110）逐页目测：模板封面/版权/目录页（page-01…03）、章标题（page-05）、节号 34-1…34-5、9 处 todofig 占位框、全部公式（λ=12,400 ev-A/E=2530 A、E_photon=hν、ν=(E_i−E_f)/h、E_n=E_I−E_I/n²、E_n=−13.6ev/n²、10⁻⁵ 与 10⁹ 等）、Fig 34-4 sidebar 框、脚注渲染均正常，无乱码／溢出／重叠。

## 8. 障碍

- Git Bash 多次出现 `add_item` 崩溃隐患，全部 Python/编译命令改用 PowerShell 完成，未影响文件内容。
- MuPDF `unknown keyword: 'Qq'` 警告照旧出现（扫描 PDF 内容流杂物），图像正常，可忽略。
- `pdfinfo` 报 "Suspects object is wrong type (boolean)" 为 poppler 对 Typst PDF 的无害提示，编译本身干净。

## 9. 本段之外未录入的页

- **p.651–662（本章其余 12 页，含 Fig 34-8 及章末栏目）未录入**，明确留给后续批次。p.651 仅渲染用于判断 Fig 34-8 归属，未录入其文字。

## 10. 停点（下一批接续）

- 下一批从 **p.651** 接续。ch34.typ 末段停在 p.650 右栏末（句中未完）：
  "…In any such section we would see the standing"
- p.651 顶接 "wave as a pattern of oscillation instead of a moving wave pattern."（已看图确认，但未录入）。建议在该处用行内 `/* p.651 */` 标页界，接续词为 "wave as a pattern…"，与 "…we would see the standing" 拼成完整句 "…we would see the standing wave as a pattern of oscillation instead of a moving wave pattern."
- 当前文件末行即 p.650 该未完句，无悬挂页界标记。Fig 34-8 占位应在下一批 p.651 图位置建立。

---

## 续录批次（p.651–662）

录入员批次：cont-ch34（2026-11-16）。任务：续录 p.651–662 补全本章，并补建 Fig. 34-8 占位。

### 1. 完成页范围与逐页看图清单

- 续录**印刷页 p.651–659**。经扫描确认：**p.660 空白、p.661 为 "Appendix / Index / Answers to short problems" 分隔页（无正文）、p.662 空白**，故本章正文实际止于 **p.659**，p.660–662 无内容可录。Index（p.669 起）、Answers（p.679 起）及 Appendix（p.663–668，另批已接入 main.typ）均未录入。
- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 650-662 --dpi 200 --out build/agents/cont-ch34/pages`（PDF 674–686）。
- **逐页看图清单（13 张整页图全部 ViewImage 看过）**：p0650（仅核断点）、p0651、p0652、p0653、p0654、p0655、p0656、p0657、p0658、p0659、p0660、p0661、p0662。
- 另做 **3 轮** 300–340 dpi 局部裁剪（`build/agents/cont-ch34/crop{,2,3}.py`）确认 Fig 34-8/34-9a/b/c/34-10/34-11/34-12 图题、p.654–655 公式、第 4/5–13/16 题原文。OCR 仅用于定位，未复制任何文字。
- **断点衔接**：p.650 右栏末 `…In any such section we would see the standing` 以行内 `/* p.651 */` 拼接 `wave as a pattern of oscillation instead of a moving wave pattern.`，不断行；编译 PDF page-14 已确认整句连贯。其它行内页界：`mag/* p.652 */nitude`、`dis/* p.653 */tance`、`stand/* p.654 */ing`、`agrees/* p.655 */`、`The/* p.656 */ observed`、`13.6/* p.657 */ electron volts`、`in what/* p.658 */ region`、`flame/* p.659 */ is`、`ground state. /* p.659 */\(b)`；p.655 顶部整页推导框用 `// p.655 …` 段间标记。
- 改动文件：仅 `chapters/ch34.typ`（末尾追加，含补建 34-8 占位）与本 notes；临时文件在 `build/agents/cont-ch34/`。未改其它文件，未 git。

### 2. 新增 todofig 清单（9 处，均带 `// FIG 34-N` 注释、图题全文照录）

| 图号 | 类型 | 印刷页 | 位置 |
|---|---|---|---|
| 34-8 | 照片（四幅竖直橡胶管驻波，学生顶端摆动，1–4 波腹） | p.651 | 顶部全宽 |
| 34-9a | 照片（波纹槽圆环内驻波长曝光，环外行波模糊） | p.653 | 左栏上部 |
| 34-9b | 照片（中心固定金属板驻波/Chladni 图形，细沙节线） | p.653 | 右栏上部 |
| 34-9c | 照片（电话听筒振动膜驻波砂纹，含 F. A. Saunders 出处） | p.653 | 右栏下部 |
| 34-10 | 线条示意图（环形窄水槽水波 a 整数倍/b 非整数倍波长） | p.654 | 左栏下部 |
| 34-11 | 照片（单次电离氦光谱，含 P. G. Kruger 出处） | p.655 | 左栏下部 |
| 34-12 | 照片（氢谱线细节与氘伴线，含 Urey/Brickwedde/Murphy 出处） | p.656 | 左栏上部 |
| 34-13 | 线条示意图（真空管电路，第 4 题用） | p.657 | 右栏，并入第 4 列表项 |
| 34-14 | 线条示意图（四级台阶能级机械模型，第 7 题用） | p.658 | 下半，并入第 7 列表项 |

- 全章 todofig 现共 **18 处**（前批 9 + 本批 9）。

### 3. unclear

- **无 `#unclear` 标记**（全章 0 处）。本批录入文字均经扫描图（多数高 dpi 裁剪）确认。

### 4. 疑似原书错误／原书异常（照录，未改）

1. p.652 "…although Newtonian mechanics would allow it to fall indefinitely lower energies" — 语句略拗口（疑缺介词），照录。
2. p.656 "…the mass of the nucleus—the deuteron—is about double that of the proton." — 表述照录。
3. p.656 题注 "Physical Review, Vol. 36, Series 2, July–December, 1930." 与 p.658 题注 "Vol. 40 … April–June, 1932." 均照录。
4. p.657 题 4(b) "In what region 6.7 ev?" 为原书省略写法，照录。
5. p.658 题 7 "Figure 34-14 shows a mechanical model …"（单数 Figure 配 shows），照录。
6. p.654 常数 $k = 2.3 times 10^(-28)$ newton (meters)²/(elem. ch.)²、$h = 6.62 times 10^(-34)$ joule-sec、$m = 0.911 times 10^(-30)$ kg，照录（未按 SI 改写）。
7. p.658 题 20 "Assuming the nucleus is a box of length R will be good enough." 原句式，照录。
8. p.655 推导框公式 (4) 分母印作 $(2 pi)^2 m k q_1 q_2$（即 $4 pi^2$），照录。

### 5. 结构与写法备忘

- 新增节 `== The Wave Theory of Hydrogen Energy Levels`（模板自动编号 34-6）、`== Conclusion`（34-7）。
- p.655 顶部整页推导框用 `#sidebar` + `#align(center)[#smallcaps[Computation of the Standing Wave Energies]]`，框内 5 个编号公式 (1)–(5) 全部 Typst 原生数学；负指数一律括号形式如 $10^(-34)$、$10^(-18)$、$10^(-15)$。
- 章末**无独立 Problems 标题**：习题全在 `#sidebar` 的 FOR HOME, DESK, AND LAB 内，题 1–24 用有序列表 `+`；带 `*` 的 11 题用 `#short-problem("34-N")`；Fig 34-13/34-14 占位按 ch23 坑缩进并入所属列表项（编译确认编号 1–24 连续、未重启）。
- 末尾 `=== FURTHER READING` 五行属书目书名用 `_…_`；习题子问沿用 `\(a)` 转义 + `#h(1em)` 缩进（ch33 范式）。

### 6. 单章编译

- `typst compile build/agents/new-ch34a/main.typ build/agents/cont-ch34/out.pdf --root . --font-path fonts --ignore-system-fonts` → **无错误、无警告**，输出 22 页（模板前置 4 页 + 正文 18 页）。
- 导出 `check/page-01…22.png`，逐页目测 page-14/15/17/18/19/20/21/22：断点句连贯、9 个新占位框与图题、推导框 5 公式、$E=-2.17 times 10^(-18)/n^2$ 与 $E_n=-13.6/n^2$、$1/(1+1/M)$、题号 1–24 连续、星号题标记、FURTHER READING 五条书目均正常，无乱码／溢出／重叠。
- 修正记录：初稿 `$lambda = h/mv$` 被 Typst 当作未知变量 `mv`，改 `$lambda = h/(m v)$`；推导框用 `\\qquad` 被渲染成多余字母 `q`，改内嵌 `#h(2em)` 后重编译干净。

### 7. 障碍

- Git Bash 多次 `add_item` 崩溃，全部 Python/编译/核对命令改由 PowerShell 完成，未影响文件。
- MuPDF `unknown keyword: 'Qq'` 警告（扫描 PDF 内容流杂物）照旧，图像与编译正常，可忽略。
- 未编译整书；仅单章编译与逐页导出核对。

### 8. 本段之外未录入的页

- **p.660 空白、p.661 Appendix/Index/Answers 分隔页、p.662 空白**：本章正文无内容，未录。p.663–668 Appendix 已另批录入并接入 main.typ；Index（p.669 起）、Answers（p.679 起）由其他录入员负责。全章 p.638–659 至此录完。

---

## 终校记录（Part IV，2026-11-24，待主会话登记）

> 只核对，未修订任何源码。逐页用 ViewImage 看整页扫描图（200 dpi），数字/符号/图中标注疑点用 PyMuPDF 局部放大到 400–600 dpi；OCR 文字层仅用于定位，未作录入依据。临时脚本与证据图在 `build/agents/ProofIV-ch34/`，一律 `uv run --with pymupdf python ...` 执行。插图阶段已完成，全章 18 处 `#fig`、`todofig` 计数为 0，本记录按现状核对，未照抄旧笔记过时状态。

### 1. 实际逐页看过的页

- 正文 22 页：**p.638、639、640、641、642、643、644、645、646、647、648、649、650、651、652、653、654、655、656、657、658、659**（`build/agents/ProofIV-ch34/scan/p0638.png` … `p0659.png`），全部 ViewImage 整页看过。
- 另看 **p.660（完全空白）、p.661（"Appendix / Index / Answers to short problems" 装饰分隔页）、p.662（完全空白）**（`scan/p0660.png`、`p0661.png`、`p0662.png`）。三页均无正文，与既有取舍一致：本章正文止于 p.659，分隔页按 `#part`/书末分隔口径不录入，不算新发现、不作为正文内容。
- 另看答案页 **p.686**（`answers/p0686.png`）核对 chapter 34 星号题答案。
- 高清局部放大证据：`p656-nine-confirm.png`、`p656-threetimes.png`、`p656-lithium.png`、`p655-eq4.png`、`p654-formulas.png`、`p646-cesium.png`、`p642-2530.png`、`p641-first.png`、`fig34-11-caption.png`、`fig34-12-caption.png`（均在 `build/agents/ProofIV-ch34/`）。

### 2. 逐项结论

- **正文逐字**：p.638–659 正文、节标题、小标题、页边注释大体与源码一致；发现 1 处确定录入订正（见下表 D1）。节号 34-1…34-7 由模板自动生成，与扫描页眉 `34-1 … 34-7` 对应；小标题无编号。
- **公式/分数/指数/正负号/小数点/单位**：逐条放大核对，全部与扫描一致。包括 p.642 `λ = 12,400 ev-A / E = 12,400 ev-A / 4.9 ev = 2530 A`；p.646 `4.14×10⁻⁵ ev`、`ν = 9.19263177×10⁹ cycles per second`；p.648 `E₂ = 13.6 ev − 13.6 ev/2² = 10.2 ev`；p.649 `Eₙ = −13.6 ev/n²`、`E₂ = −3.4 ev`；p.650 `E = ½mv² = p²/2m`、`E = h²/8md²`；p.652 `λ = 2d`；p.653 `mv²/r = kq₁q₂/r²`、`λ = h/mv`；p.654 `nλ = 2πr`、`h = 6.62×10⁻³⁴`、`k = 2.3×10⁻²⁸`、`m = 0.911×10⁻³⁰`、`E = −2.17×10⁻¹⁸/n²`、`Eₙ = −13.6/n² ev`；p.655 推导框公式 (1)–(5)，其中 (4) 分母放大确认为 `(2π)²mkq₁q₂`；p.656 `1/(1+1/M)`。无指数/负号/小数点差异。
- **页界注释 `/* p.N */`**：逐页核对 p.640/641/642/643/645/646/648/649/650/651/652/653/654/655/656/657/658/659 各页界位置，断点词均落在正确页（如 `enter/* p.640 */ this`、`in/* p.643 */ternal`、`mag/* p.652 */nitude`、`dis/* p.653 */tance`、`stand/* p.654 */ing`、`flame/* p.659 */ is`），无错位、无多余标记。
- **跨页断词**：`internal`(p.642→643)、`otherwise`(p.644→645)、`order`(p.645→646)、`matter wave`(p.649→650)、`standing wave`(p.650→651)、`magnitude`(p.651→652)、`distance`(p.652→653)、`standing`(p.653→654)、`agrees`(p.654→655)、`The observed`(p.655→656)、`13.6 electron volts`(p.656→657)、`in what region`(p.657→658)、`flame is`(p.658→659) 均正确还原，未见残留连字符或漏词。
- **习题/栏目题号连续性**：章末 `FOR HOME, DESK, AND LAB` 题 1–24 连续无断号、无重启；题 4(a)–(d)、题 13(a)–(b) 等子问编号与扫描一致。章末无独立 Problems 标题，与扫描一致。
- **Fig. 34-N 图号/图题/出处/正文引用**：全章 18 处 `#fig`（34-1…34-14，含 34-7a/b/c、34-9a/b/c）图号、图题文字、出处逐字与扫描一致；正文对 Fig. 34-1…34-12 的引用均能在对应页找到图。图 34-13/34-14 为习题配图并入所属列表项，图题 `For Problem 4.` / `For Problem 7.` 与扫描一致。放大复核两处长德文出处 p.655 `Physical Review, Vol. 36, Series 2, July–December, 1930.`、p.656 `Physical Review, Vol. 40, Series 2, April–June, 1932.`，与源码完全一致。
- **图中标签/刻度/箭头/子图**：
  - Fig. 34-2 CeTZ 能级图刻度（汞 10.4/8.84/6.67/4.86、铯 3.87/2.3/1.38、ionization、ground state）与扫描一致。
  - Fig. 34-3 (a)(b)(c) before/after、energy of atom、load 示意与扫描一致。
  - Fig. 34-6 (a)–(d) 四幅、photon absorbed、same as 标注与扫描一致。
  - Fig. 34-7a 氢原子能级图：左右两条能量轴（0→13.6 / 0→−13.6）、Lyman 系 α/β/γ、Balmer 系 Hα/Hβ/Hγ/Hδ、ionization 区，与扫描一致。
  - Fig. 34-4 位图：`(a) 7.0 ev / (b) 8.4 ev / (c) 8.9 ev / (d) 9.9+10.4 ev`、右侧能级 6.67/4.86/7.8±0.1/8.8/2537Å 标注完整清晰，与扫描一致。
  - Fig. 34-8 位图：四幅竖直橡胶管驻波、波腹 1/2/3/4、下端固定，与扫描一致。
  - Fig. 34-9a/b/c、34-11、34-12 照片位图与扫描对应页一致。
  - Fig. 34-13 真空管电路（S、G₁、G₂、V₁/V₂/V₃、P、I）、Fig. 34-14 四级台阶机械模型（A/B/C/D/G、油灰球）与扫描一致。
  - 未见需订正的图中标签/刻度/箭头/子图差异。
- **带星 short problems ↔ p.679–686 Answers**：正文星号题 11 道（题 1/5/6/9/10/11/12/13/18/19/23），`#short-problem` 节号标签 34-1×1、34-2×2、34-3×1、34-4×4、34-5×2、34-6×1 与扫描 `(Section N.)` 一致；p.686 答案恰为这 11 题，题号与数值逐条一致（1→4.2 ev；5→6.67/4.86/1.81 ev；6→1.81 ev；9→4.86 ev 光子/0；10→−10.4 ev；11→Lyman γ；12→13.5 ev/−0.136 ev；13→10.2–12.1 ev、12.1/10.2 ev；18→No…；19→10⁻¹⁷ joule；23→No…）。普通题无答案，未编造。
- **notes 所列 8 处习题疑点**（续录小节第 4 节）：逐条按扫描复核，均为原书如此、源码照录正确——p.652 `fall indefinitely lower energies`（拗口）、p.656 `deuteron…double that of the proton`、p.655/656 两处 `Physical Review` 卷期题注、p.657 题 4(b) `In what region 6.7 ev?`（省略）、p.658 题 7 `Figure 34-14 shows`（单数 Figure）、p.654 三个常数（cgs/mks 混用）、p.658 题 20 `Assuming the nucleus is a box of length R will be good enough.`、p.655 推导框公式 (4) 分母 `(2π)²mkq₁q₂`。无一处属录入错误。
- **已登记存疑照录项复核**：REVISIONS 第三节 p.646 `physicist and chemist` 单数，扫描确为单数，照录正确，非新发现。

### 3. 差异清单

| # | 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|---|
| D1 | p.656 | `chapters/ch34.typ:320`（`The/* p.656 */ observed spectrum of doubly ionized lithium…` 段末） | `Consequently, the energies are all three times those for hydrogen.` → `Consequently, the energies are all nine times those for hydrogen.` | **录入订正**（待主会话登记后改） | `build/agents/ProofIV-ch34/p656-nine-confirm.png`（600 dpi）、`p656-threetimes.png`（550 dpi） |

D1 说明：扫描在 550 dpi 与 600 dpi 两次局部放大均清晰印作 `nine times`；且同段前句 "a factor of 4 for the square of the nuclear charge"（氦 Z=2，4=2²）已给出按核电荷平方缩放的口径，锂 Z=3 应为 3²=9 倍，`nine` 与原书物理一致、`three` 为录入误写。不属于原书排印问题。

### 4. 未决项

- 除 D1 外未发现其它扫描—源码差异；D1 按约定只登记、不改源码，待主会话确认后按"先登记 REVISIONS、再改 ch34.typ"处理。
- p.660/661/662 的空白页与分隔页取舍维持现状（无正文，不录入）；如需在数字版显式呈现书末分隔页，属版面决策，不在本次内容终校范围。
- 8 处习题疑点与 REVISIONS 已登记照录项保持"原书如此"，不提请改数或改结论。

### 主会话复核合入（2026-11-24）

- 已按 `REVISIONS.md` 第十节合入唯一差异：p.656 `three times` → `nine times those for hydrogen`。主会话已看图确认 600 dpi 证据，且与原书核电荷平方缩放口径一致。
- `just check` 967 页 / 361 书签、无警告；本章无其它扫描—源码差异。
- p.660/661/662 的空白页与分隔页取舍维持现状，属后续版面决策。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.638–660；成书 PDF 页 891–951（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：18 个图位（CeTZ 函数 8 个，其中相对复核前改动 8 个）；图类订正见第十五节。带 * 题 11 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 34-1–34-14 重画；34-6、34-7a 标注调整；栏目标题与框体同页。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
