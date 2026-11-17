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
