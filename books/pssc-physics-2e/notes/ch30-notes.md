# ch30 录入笔记 — 第 30 批次前半（录入员）

批次：ch30 p.546–558（全章 p.546–571 的前 13 页）；p.559–571 留给下一批。
代号：new-ch30a

## 1. 完成页范围与逐页看图记录

新建 `books/pssc-physics-2e/chapters/ch30.typ`（章 `The Magnetic Field`，§30-1 至 §30-7 前半）。逐页以 ViewImage 查看 200 dpi 整页图（`build/agents/new-ch30a/pages/p0546.png…p0558.png`），全部 13 页均确实看过：

| 印刷页 | 内容 | 备注 |
|---|---|---|
| p.546 | 章首导入段 + §30-1 The Magnetic Needle | 脚注 1（north pole "approximately"，450 dpi 放大核对） |
| p.547 | Fig 30-1/30-2/30-3，§30-2 Magnetic Fields of Magnets and Currents | |
| p.548 | Oersted、Rowland 实验，磁感线描述 | "Using neutrons as the compass needles" 经 500 dpi 放大确认系原书原文，照录 |
| p.549 | 整页 Fig 30-5（铁屑照片 a–e） | 图题出处 `[(e) From "Textbook of Physics," …]` 400 dpi 放大核对 |
| p.550 | Fig 30-6/30-7/30-8，§30-3 The Vector Addition of Magnetic Fields | 脚注 2（转动书本反例，450 dpi 放大核对） |
| p.551 | Fig 30-9（通栏）、Fig 30-10 | 角度列表 "30°, 45°, 60°;" 经 450 dpi 放大核对为逗号 |
| p.552 | Fig 30-11（通栏）、Fig 30-12，§30-4 Forces on Currents…（章内长标题带 — 破折号） | |
| p.553 | Fig 30-13（通栏），定则 (i)(ii)，B⊥ 首次出现 | "straight out from the palm of your hand" 斜体与分号经 500 dpi 放大核对 |
| p.554 | Fig 30-14，F = (const.)IlB⊥、F = IlB⊥、单位定义、gauss | 脚注 3（Gauss，2π cm / 10 amperes，450 dpi 放大核对）；单位分式 (1 newton)/((1 ampere)(1 meter)) 放大核对 |
| p.555 | §30-5 Meters and Motors，(a) Moving-Coil Ammeters，Fig 30-15/30-16/30-17 | BIl、−BIl、B⊥Iw 经 450 dpi 放大核对 |
| p.556 | (b) D.C. Motors，§30-6 Forces on Moving Charged Particles in a Magnetic Field，Fig 30-18 | |
| p.557 | F1 推导：I、F1 多行公式，F = nF1 = qvB⊥，Fig 30-19/30-20 | 公式逐字 450 dpi 放大核对 |
| p.558 | 质子动量与半径算例，§30-7 Using Magnetic Fields to Measure the Masses of Charged Particles，Fig 30-21 | mv = 2.2×10⁻²² kg-m/sec（堆叠分式、句号）经 500 dpi 放大核对 |

改动文件：仅 `chapters/ch30.typ`（新建）、本笔记、`build/agents/new-ch30a/`（main.typ、out.pdf、c-5…c-13.png、pages/、zoom/）。

## 2. #unclear / 不确定处

- 无 `#unclear`。13 页正文与公式均能看清并已放大核对关键处。

## 3. todofig 清单（21 处，全部在图出现页就近放置）

30-1（p.547 照片）、30-2（p.547 线条图）、30-3（p.547 照片 a,b）、30-4（p.548 照片）、30-5（p.549 整页照片×5）、30-6（p.550 线条图 a,b）、30-7（p.550 线条图 a,b,c）、30-8（p.550 照片）、30-9（p.551 线条图 a,b 通栏）、30-10（p.551 线条图）、30-11（p.552 线条图 a,b 通栏）、30-12（p.552 照片）、30-13（p.553 照片通栏）、30-14（p.554 线条图）、30-15（p.555 线条图）、30-16（p.555 照片 a,b）、30-17（p.555 照片）、30-18（p.556 照片 a,b）、30-19（p.557 线条图）、30-20（p.557 线条图）、30-21（p.558 线条图通栏）。每处均带 `// FIG 30-N: 类型、印刷页、图题全文` 注释；图题中的斜体量（F、B、B⊥、v、l、t、BIl 等）在 caption 里用 Typst 数学还原。

特别说明：
- Fig 30-12 图题原书为两段（Helmholtz coils 括注 + "Because the current runs…" 一段），todofig caption 内合并为连续文字，`// FIG` 注释里以 `/` 标出原分段位置，插图批次替换时注意保留两段结构。
- Fig 30-5 出处括号原书作 `[(e) From "Textbook of Physics," R. Kronig, Ed., Pergamon Press, Inc., 1959.]`，照录。

## 4. 疑似原书错误 / 存疑表述

- p.548 "Using neutrons as the compass needles, we can explore the inside of a permanent magnet."：以中子作"罗盘针"探测磁铁内部的表述，500 dpi 放大确认为原书原文，照录，不算错误（应指中子散射类手段）。
- p.553 "Then the force on the current is in the direction pointing straight out from the palm of your hand; the force is in the direction in which you would push with your hand (Fig. 30-13)."：同一意思用两个分句重复表述且以分号相连，放大核对为原书原文，照录。
- 其余未见数字、公式、单位异常。

## 5. 表外写法（TERMINOLOGY 未登记的新情况）

- 半角分数 ½°：原书作 63½°（图题与正文各一次），按数学 `$63 1/2 degree$` 录入。
- 负指数全用 `$10^(-N)$` 括号形式（`10^(-4)`、`10^(-21)`、`10^(-22)`、`10^(-27)`、`10^(-2)`）。
- 行内斜杠分式用 `\/` 转义（`t = l\/v`、`N(1 "elem. ch.")\/t`、`r = m v \/ q B_perp`、`1\/2 m v^2`、`"m\/sec"`）；行间堆叠分式用 `/` 与 `frac`。
- 矢量记号沿用 ch29 口径 `$arrow(bold(B))$`，垂直分量下标 `$B_perp$`（原书 B⊥）。
- 单位分式 `("1 newton")/(("1 ampere")("1 meter"))` 中数字带引号写成文本。

## 6. 单章编译结果

`build/agents/new-ch30a/main.typ`（counter 更新 29）+ ch30.typ：
`typst compile … --root . --font-path fonts --ignore-system-fonts` — **无错误、无警告**（exit 0，无输出）。
导出 `--pages 5-13 --ppi 100` PNG 逐页目测：正文、公式、脚注、图占位均正常；`63½°`、`10^(-4)`、堆叠分式、B⊥ 下标渲染正确。已知模板限制（页眉 `30.2` 点号）与本章无关，不处理。

## 7. 障碍

- Git Bash 偶发 `add_item` 崩溃一次，按预案改用 PowerShell 执行 `uv run` / `typst compile`，无影响。
- MuPDF `unknown keyword: 'Qq'` 警告照旧出现，图像正常，忽略。
- p.549 整页图 + p.550/p.552 左栏纯图页在数字版中图占位与正文顺序会有版面重排（内容顺序不变）。

## 8. 停点（下一批接续）

下一批从 **p.559** 接续。p.558 末句止于 §30-7 第三段中部：
"The measurement of momentum by deflecting a beam of particles in a magnetic field is basically the same measurement that we made at the end of the last section. There we used the"
→ p.559 应从该句的后续文字（"…There we used the" 之后的宾语）接起。

---

# 续录批次（p.559–571）

代号：cont-ch30。本批次接前半停点，续录 p.559–571，补全整章 p.546–571。断点衔接、逐页看图、清单与编译结果如下。

## 1. 完成页范围与断点衔接

- 完成页范围：**p.559–571**（p.558 仅用于核断点，未改其正文）。
- 断点衔接：从 ch30.typ 末尾跨页未完句续起，用行内 `/* p.559 */` 拼接、不断行：
  ```typst
  The measurement of momentum by deflecting a beam of particles in a magnetic field is basically the same measurement that we made at the end of the last section. There we used the/* p.559 */ deflection of protons as an experimental check on the expression $F = q v B_perp$ for the magnetic force. Here we shall use the known magnetic force to find unknown masses.
  ```
  续文以 p.559 扫描为准，未凭记忆/notes/OCR 补写。源码末尾过时的「下一批接续」停点注释已由上节保留为历史记录，本批次正文从其后续写。

## 2. 逐页看图清单（p.0558–0571 全部 ViewImage 查看）

| 印刷页 | 内容 | 备注 |
|---|---|---|
| p.558 | 仅核断点 | 确认末句止于 "There we used the" |
| p.559 | §30-7 续文、钠离子质谱算例、TABLE I | 表格 500 dpi 放大核对；图号 30-22 见 p.561 |
| p.560 | §30-8 What Alpha Particles Are、§30-9 Magnetic Field Near a Long Straight Wire 起始 | "doubly charged helium ions" 经 500 dpi 确认 |
| p.561 | Fig 30-22/30-23、§30-10 Circulation 起始 | 图号扫描字形近 "40-22/40-23"，按正文录作 30-22/30-23（见第 5 节） |
| p.562 | Circulation 段落、Fig 30-24 | 环流($2 pi r B$)推导放大核对 |
| p.563 | Fig 30-25…30-28、§30-11 起始、脚注 | |
| p.564 | Fig 30-29、30-30a、螺线管推导 | |
| p.565 | Fig 30-30b/c、磁常数 $K$ 推导与公式 | |
| p.566 | $K$ 公式、章末 FOR HOME 栏目、习题 1–6 | |
| p.567 | 习题 7–13、Fig 30-31/30-32 | Problem 7 末尾 "at the center, $O$?" 放大确认 |
| p.568 | Fig 30-33、习题 14–24 | Problem 14/21 多处措辞与数值放大订正 |
| p.569 | Fig 30-34/30-35/30-36、习题 24 续、25–32 | Problem 24(c) 跨页，行内 `/* p.569 */` |
| p.570 | 习题 33–34、Fig 30-37、FURTHER READING | Problem 34(b) 电流方向放大订正 |
| p.571 | 五幅科学家肖像与传记、出处说明 | 肖像无编号，按出现顺序编 30-38…30-42 |

## 3. #unclear 清单

- 无 `#unclear`。所有录入内容均经整页 + 局部 300–500 dpi 放大确认；看不清处不录、不凭常识补写。

## 4. todofig 清单（新增 22 处，从 30-22 续编）

30-22、30-23、30-24、30-25、30-26、30-27、30-28、30-29、30-30a、30-30b、30-30c、30-31、30-32、30-33、30-34、30-35、30-36、30-37、30-38、30-39、30-40、30-41、30-42。

- 每处均带 `// FIG 30-N: 类型、印刷页、图题全文` 注释；图题中的斜体量（$v$、$E$、$B$、$I$、$K$、电流下标等）在 caption 里用 Typst 数学还原。
- 30-38…30-42 为 p.571 五幅无编号科学家肖像（Faraday、Hertz、J. J. Thomson、Maxwell、Rutherford），原书仅以人名作图注，按出现顺序编号，caption 照录人名。
- 30-30a/b/c 为同一图号的三个分图，原书 30-30c 图题无图号前缀，正文作 Fig. 30-30(c)。
- TABLE I（p.559 同位素表）用 `#table` 重建：3 列、带表头、表注用 `#emph[...]` 斜体。

## 5. 疑似原书错误 / 存疑表述

- 无已确认的原书错误。
- p.561 Fig 30-22/30-23 图号扫描字形近似 "40-22"/"40-23"，结合页眉 chapter 30、正文 "Fig. 30-22"/"Fig. 30-23" 与上下文，录作 30-22/30-23；已在 `// FIG 30-22` 注释中写明该字形差异，未改其它文件，不作为已确认错误。

## 6. 关键转录订正（均经局部放大核对）

- p.560：`doubly changed` → `doubly charged` helium ions。
- p.566 Problem 1：`iron rings` → `iron filings`；Problem 4：`(Section 3).` → `(Section 3.)`；Problem 6：水平分量 `$arrow(bold(B))_e$`、比值 `$B/B_e = sqrt(3)$`、`in which direction`。
- p.567 Problem 7：`at the center? (I)` → `at the center, $O$?`；Problem 12(c)：`to keep it tilting` → `to keep it from tilting`。
- p.568 Problem 14：`using a small spring balance`、`the conductors can be kept`、`magnetic field in the air gap of the magnet`；Problem 21：`Find expressions for the radius and the period of the resulting circular motion`、`four times as great`、`$4.60 times 10^5$ electron volts`。
- p.568–569 Problem 24：`These two ions form two spots`、`The face of the magnet is 3.0 cm by 1.5 cm and the center of the face is 10 cm from the screen`、`radius of the circular part of the path`、(c)(d) 均为 `"He"^(++)`；(c) 跨页加行内 `/* p.569 */`。
- p.570 Problem 34(b)：`$I_2$ is into the paper while $I_1$ and $I_3$ are out`。
- 删除 p.569 处重复的独立 `// p.569`，保留 short-problem 中的行内 `/* p.569 */`。

## 7. 结构处理

- p.566–570 为 `FOR HOME, DESK, AND LAB` 栏目（习题 1–34 跨 p.566–570，各页页眉均为该标题，章末无独立 Problems 标题），全部并入 `#sidebar`，未用 `#exercise("30")`。
- 带 `*` 的题用 `#short-problem("节号")`。
- p.570 有独立 `FURTHER READING` 小节（`=== FURTHER READING`），置于 sidebar 之后。

## 8. 单章编译结果

`build/agents/new-ch30a/main.typ`（counter 更新 29）+ 已补全的 ch30.typ：
```
typst compile build/agents/new-ch30a/main.typ build/agents/cont-ch30/out.pdf --root . --font-path fonts --ignore-system-fonts
```
**无错误、无警告**（exit 0）。导出 `c-{p}.png` 逐段核对：公式、TABLE I、sidebar 习题、todofig 占位、肖像占位均正常。

## 9. 障碍

- Git Bash `add_item` 崩溃：按预案改用 PowerShell 执行 `uv run` / `typst compile`，成功。
- MuPDF `unknown keyword: 'Qq'` 警告：图像正常，按已知情况忽略。
- Typst PNG 导出需给输出路径加引号并显式 `--format png`（否则分别报"无法推断格式"/"多页需页码模板"错误）；用单引号包裹 `c-{p}.png` 后正常。
- 章末习题措辞/数值多处经 500 dpi 局部放大逐条订正（见第 6 节），控制裁剪轮次、优先把正文先行写入文件。

---

## 终校记录（Part IV，2026-11-24，待主会话登记）

代号：ProofIV-ch30。范围：印刷页 p.546–571（26 页）。对照对象：`chapters/ch30.typ`、`figures/ch30-figures.typ` 及 ch30 相关位图；答案核对到 `back-matter/answers.typ` chapter 30 段。只核对，未改任何源码。

### 0. 方法与实际看图页

先在工作区根运行 `uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 546-571 --dpi 200 --out build/agents/ProofIV-ch30/scan`（26 页全部输出）。**逐页 ViewImage 实际看过**：p0546、p0547、p0548、p0549、p0550、p0551、p0552、p0553、p0554、p0555、p0556、p0557、p0558、p0559、p0560、p0561、p0562、p0563、p0564、p0565、p0566、p0567、p0568、p0569、p0570、p0571（共 26 页，全部看过）。OCR 文字层未作为依据，仅用于定位。疑点处用 `uv run --with pymupdf python build/agents/ProofIV-ch30/zoom.py <印刷页> --rect x0,y0,x1,y1 --dpi 500/600 --out ...` 局部放大（脚本 `build/agents/ProofIV-ch30/zoom.py`；放大图均在该目录，文件名 `z-*`）。MuPDF `unknown keyword: 'Qq'` 警告照旧，图像正常。

页码均取源码最近的 `/* p.N */` / `// p.N` 标记，未估算。

### 1. 逐项结论（按核对项）

- **正文逐字**：正文段落整体与扫描一致；发现 1 处整段漏录（p.550，见 D1）、1 处字母录入错（p.557，见 D2）。其余 §30-1…§30-11、章首段、FURTHER READING、肖像传记与出处说明逐字与扫描相符。
- **公式／分数／指数／正负号／小数点／单位**：p.554 $F = ("const.") I l B_perp$、$F = I l B_perp$、单位分式、gauss 脚注（$2 pi$ cm / 10 A）；p.557–558 $F_1$ 多行推导、$F = n F_1 = q v B_perp$、$m v = 2.2 times 10^(-22)$、`1.6 times 10^(-21)`、$r = 0.14$ m；p.559 钠离子算例 $1.44 times 10^(-17)$、$1.05 times 10^(-21)$、$2.74 times 10^4$、$3.84 times 10^(-26)$、TABLE I 全部 30 行数值；p.560 $1.06 times 10^(-19)$、$6.6 times 10^(-27)$；p.561 $B_"st. wire" = K I/r$；p.562 $2 pi r B = 2 pi K I$；p.564–566 $B l = 2 pi K n I$、$B = 2 pi N K I$、$K = m g/(2 pi N I I' l')$、$2.00 times 10^(-7)$ nt/amp²、$6.25 times 10^18$ 等，均与扫描一致。63½° 用 `$63 1/2 degree$` 正确。
- **节标题与小标题**：`30-1 The Magnetic Needle` … `30-11 Uniform Magnetic Fields`、章内长标题 `Forces on Currents in Magnetic Fields—A Unit of Magnetic Field Strength`、(a) Moving-Coil Ammeters、(b) D.C. Motors、FURTHER READING，均与扫描一致；节号由模板生成 `30-N`，正确。
- **页界注释 `/* p.N */`**：发现 6 处页界标记位置有误（同页跨栏被误标成跨页），另有 1 处跨页未标记（见 D3–D9）。这些均属"页界标记错位"，不改正文文字。
- **跨页断词**：p.563→564 `elec-/tric`、p.558→559 `There we used the/deflection`、p.568→569 题 24(c) 跨页、p.569 题 28 跨页（`square loop/2 cm on a side`）——断词还原与标记位置见 D3–D9、D10。
- **题号连续性**：p.566–570 的 FOR HOME, DESK, AND LAB 题 1–34 中 **题 25–28 顺序错乱**（见 D10）；题 1–24、29–34 连续且与扫描一致。star 题位置按扫描核对，见下条。
- **图号图题与正文引用**：Fig. 30-1…30-42 图号、图题文字与出处逐条与扫描相符（含 30-5 出处、30-12 两段合并、30-30b/c 无图号前缀），正文引用一致。30-22/30-23 图号扫描字形近 `40-22/40-23` 且极板/电流标注有重绘错误，见 D11–D13。
- **图中标签／刻度／箭头／子图**：Fig. 30-2、30-9、30-14、30-22、30-23、30-24、30-25、30-26、30-28、30-36、30-37 的 CeTZ 重绘与扫描存在差异（见 D11–D18）；照片类位图（30-1/3/4/5/8/12/13/16–18/28/30a/30c/38–42）内容、裁剪与图题一致。
- **带星 short problems 与书末 Answers**：正文 16 个 star 题，Answers chapter 30 共 16 条，逐题内容对应无误（见第 2 节）。

### 2. 差异清单

分类：录入订正＝扫描与源码不一致且非原书问题，待主会话改源码；存疑待裁定＝扫描本身可疑／需负责人定夺；原书如此＝扫描即如此，照录。

| # | 印刷页 | 源码位置 | 当前内容 → 扫描正确内容 | 分类 | 证据文件 |
|---|---|---|---|---|---|
| D1 | p.550 | `chapters/ch30.typ:86` 与 `:93` 之间（§30-3 首段末与 `// p.551` 后首段之间） | 漏一整段：`We begin by investigating a simple case, the addition of two fields of equal magnitude. We shall use a small compass needle, pivoted on a vertical axis, to detect the resultant field. Since the earth's field is always present, let us choose this as one of our two test fields. The other test` → 应补入，且末句 `The other test` 与 p.551 首句 `field can be produced…` 跨页拼接 | 录入订正 | `z-p550-rightcol.png` |
| D2 | p.557 | `chapters/ch30.typ:198` | `To see how $l$ is expressed in terms of $N$, $l$, and $v$` → 扫描作 `To see how I is expressed in terms of N, l, and v`（第一个量是电流 $I$ 不是长度 $l$；原书排印为 `I` 与小写 `l` 形近，放大 600 dpi 确认）。属字母误读 | 录入订正 | `z-p557-nlv.png` |
| D3 | p.551 | `chapters/ch30.typ:95` | `30°, 45°, 60°;` 后 `We can try other angles between/* p.552 */ the directions…` → 扫描中 `between` 与 `the directions` 同处 p.551 右栏（跨栏非跨页），`/* p.552 */` 为误标，应删除 | 录入订正 | `z-p551-rightcol-bottom.png`、`z-p552-leftcol-top.png` |
| D4 | p.551 | `chapters/ch30.typ:101` 末 | `…if magnetic fields really do add like vectors.` → p.551 右栏末实为 `…should give twice the earth's field if magnetic fields`，与 p.552 左栏首 `really do add like vectors.` 跨页；此处应加 `/* p.552 */`（现标记误置于 D3 处） | 录入订正 | `z-p551-rightcol-bottom.png`、`z-p552-leftcol-top.png` |
| D5 | p.553 | `chapters/ch30.typ:119` | `thumb points along the current/* p.553 */ and your fingers point…` → 扫描中该句前后同在 p.553（左栏末→右栏首，跨栏非跨页），`/* p.553 */` 为误标，应删除 | 录入订正 | `p0553.png` |
| D6 | p.554 | `chapters/ch30.typ:150` | `running perpendicularly across it for a distance/* p.555 */ of 1 meter.` → 扫描中 `for a distance` 与 `of 1 meter` 同在 p.554（左栏末→右栏首，跨栏），`/* p.555 */` 为误标，应删除 | 录入订正 | `p0554.png` |
| D7 | p.556 | `chapters/ch30.typ:194` | `moving with a given/* p.557 */ velocity in a known magnetic field.` → 扫描中 `with a given` 与 `velocity` 同在 p.556（左栏末→右栏首，跨栏），`/* p.557 */` 为误标，应删除 | 录入订正 | `p0556.png` |
| D8 | p.557 | `chapters/ch30.typ:212` | `…moving at speed $v$ go around/* p.558 */ the arc of a circle…` → 扫描中 `go around` 与 `the arc` 同在 p.557（左栏末→右栏首，跨栏），`/* p.558 */` 为误标，应删除 | 录入订正 | `p0557.png` |
| D9 | p.569 | `chapters/ch30.typ:509` | `A wire carrying a current I threads a square loop/* p.569 */ 2 cm on a side.` → 扫描中 `square loop` 在 p.569 左栏底、`2 cm on a side` 在 p.569 右栏顶（**同页跨栏**），`/* p.569 */` 为误标，应删除；真正跨页在题 24(c)（`:506`，已正确标记） | 录入订正 | `z-p569-leftcol-prob28.png`、`z-p569-rightcol-top.png` |
| D10 | p.568–569 | `chapters/ch30.typ:509`（题 28）与 `:514`–`:521`（题 25–27） | 题序为 24 → **28** → 25 → 26 → 27 → 29；扫描为 24 → 25 → 26 → 27 → **28** → 29。题 28（`#short-problem("30-10")`，"A wire carrying a current I threads a square loop…"）被提前到题 24 之后，致数字版题号 25–28 整体错位一位；Answers 中 28=`2πKI`、29=`Zero`、30=`B=2π×10⁻³…` 与扫描题号对应，错位会使 star 题与答案错配 | 录入订正 | `z-p569-leftcol-probs.png`、`z-p569-leftcol-prob28.png`、`z-p569-rightcol-top.png`、`z-p568-rightcol-bottom.png` |
| D11 | p.547 | `figures/ch30-figures.typ:75–99`（`fig-30-2()`） | Fig. 30-2 (a)：扫描为「一整根磁铁 S—N → 断开为两段各 S/N → 断开为三段各 S/N」共三行且均在倾斜磁感线背景中；当前重绘为单根磁铁 + 两条椭圆磁感线 + 箭头，(b) 另画 8 段小磁铁两行。子图内容与扫描不符（尤其 (b) 扫描是「斜磁感线中悬挂两段折断磁铁」，非四行小段） | 录入订正 | `z-p547-fig30-2.png` |
| D12 | p.561 | `figures/ch30-figures.typ:307–323`（`fig-30-22()`） | Fig. 30-22：扫描上极板标 **−**、下极板标 **+**（源码 `:317` 作上 `+` 下 `−`，极性反）；扫描另有标注 `lead box cut vertically in two to show source inside`、`hole to let out alpha particle beam`、`source of alpha particles`、`S`，源码除 `S` 与 `+`/`−` 外均缺。两条虚线 beam／beam if B is only field 走向一致 | 录入订正 | `z-p561-fig30-22.png` |
| D13 | p.561 | `figures/ch30-figures.typ:326–336`（`fig-30-23()`） | Fig. 30-23：扫描导线两处标 $I$（上支箭头向右下、左下支箭头向右上），源码只在 `:332–333` 画一处 $I$ 箭头；扫描磁场标注为矢量记号 $\vec B$（带右向箭头的 B，无独立长箭头），源码 `:334–335` 画成一条独立方向箭头 + `arrow(bold(B))` 标签。**磁场方向标注形式与扫描不同** | 录入订正 | `z-p561-fig30-23.png` |
| D14 | p.562 | `figures/ch30-figures.typ:339–355`（`fig-30-24()`） | Fig. 30-24：扫描含虚线放大框（左下小框 + 右侧大框）、大框内 $B_parallel$ 与 $B$ 的直角投影关系、$\Delta l$ 双向端点线；源码无虚线框、无直角符号、$\Delta l$ 方向/位置不同。三条同心圆磁感线上扫描有 3 处箭头（顺时针），源码圆上无箭头 | 录入订正 | `z-p562-fig30-24.png` |
| D15 | p.563 | `figures/ch30-figures.typ:358–371`（`fig-30-25()`） | Fig. 30-25：扫描 (2) 为左上大圆、(1) 为右上横椭圆、(3) 为下方横椭圆且**不包围电流**；源码 (3) 画在右上且位置/形状与扫描不符（`:369` 的 (3) 回路在 (1) 上方，未体现「不穿过电流」）。三回路相对位置需按扫描重排 | 录入订正 | `z-p563-fig30-25.png` |
| D16 | p.563 | `figures/ch30-figures.typ:374–397`（`fig-30-26()`） | Fig. 30-26：扫描三条同心圆磁感线上有箭头（题题注称 current out of page ⇒ field counterclockwise），源码圆上无箭头；两条路径 a b c d / a b′ c′ d′ 的相对位置与扫描一致 | 录入订正 | `p0563.png` |
| D17 | p.565 | `figures/ch30-figures.typ:428–459`（`fig-30-30b()`） | Fig. 30-30b：扫描上方电流表标 `−` 在左、`+` 在右，下方电流表标 `+` 在上、`−` 在下，且两表均标 `ammeter`；源码 `:55–57` 的 `meter()` 无极性符号、第二表无 `ammeter` 标签。扫描上方支路电流 $I$ 箭头向左、下方 `loop` 支路 $I'$ 箭头向左，均保留 | 录入订正 | `z-p565-fig30-30b.png` |
| D18 | p.569 | `figures/ch30-figures.typ:553–567`（`fig-30-36()`） | Fig. 30-36：扫描中直导线为**水平横跨图面**（两端下垂引线），电流 $I=100$ amps 以右下斜箭头表示沿导线方向；源码 `:558` 用 `into-page()` 把导线画成垂直纸面的圆点，方向语义改变。扫描磁场标注为矢量 $\vec B = 10^-3$ 分式 `newtons / amp. meter`（复数、句点），源码 `:557` 作 `newton/amp-meter` | 录入订正 | `z-p569-fig30-36.png` |
| D19 | p.570 | `figures/ch30-figures.typ:570–583`（`fig-30-37()`） | Fig. 30-37：扫描三个电流 $I_1/I_2/I_3$ 为**实心黑点**（无圆圈、无点/叉），源码用 `out-page()` 画成圈中带点符号；中心 A 与 2 cm 标注一致 | 录入订正 | `z-p570-fig30-37.png` |

### 3. 已登记存疑项复核（不算新发现）

- p.548 `Using neutrons as the compass needles…`（`REVISIONS.md` 第三节已登记）：200 dpi 整页复核，与扫描一致，照录。
- p.553 `…straight out from the palm of your hand; the force is…` 分号重复句（已登记）：一致，照录。
- p.561 Fig. 30-22/30-23 图号扫描字形近 `40-22/40-23`（已登记）：600 dpi 放大确认字形；源码按正文取 `30-22/30-23` 的照录处理维持不变。本轮新增的是 D12/D13 的图中内容差异，非图号问题。

### 4. 原书如此（非录入错误，照录）

- p.550 §30-3 段首 `We begin by investigating…`（D1 所补文字）本身无排印疑点。
- p.557 `in terms of N, l, and v` 中 $l$ 自指（用 $l$ 解释 $l$）为原书表述；源码 D2 仅第一个 `I` 误读为 `l`，其余照录。
- p.566 题 1 "iron filings"、题 4 `(Section 3.)`、p.567 题 7 `at the center, O?`、p.568 题 14/21、p.569 题 24、p.570 题 34(b) 等措辞与数值均与续录笔记第 6 节订正后一致，本轮复核无新增差异。
- p.571 五幅无编号肖像按出现顺序编 30-38…30-42，题注、传记、出处均与扫描一致；按既有口径处理，未改编号方案。

### 5. 带星 short problems 与书末 p.679–686 Answers 对应

正文 star 题 16 个，Answers chapter 30 共 16 条，逐题内容对应：

`1` iron filings 站立 — `2` 磁感线闭合无始终 — `3` 两情形均顺时针 — `4` 合场为单场 √2 倍 — `5` 场强正比电流 — `9` 平行场（同向或反向）— `10` 向下 — `11` F=2.1 newtons — `15` 力正比转角 — `16` 换电池接线或反向磁场（不可同时）— `17` 半径随加速电位平方根增 — `18` 速度、电荷符号与量值、B 垂直分量 — `22` 360 eV = 5.76×10⁻¹⁷ joule — `28` 2πKI — `29` Zero — `30` B=2π×10⁻³ = 6×10⁻³ newton/amp-m。

**结论**：star 题与答案题号、内容一一对应，无漏无多；普通 Problems（题 6–8、12–14、19–21、23–27、31–34）无答案，未编造。但 D10 的题序错位会使数字版题号 25–28 与答案 28/29/30 错配，属待修订项，非答案录入问题。

### 6. 未决项

- D1 补段后需确认跨页断句 `The other test/* p.551 */field can be produced…` 的行内标记落点，保持不断行。
- D2 的 `I`／`l` 字形原书极近（600 dpi 已按上下文判为 $I$），若主会话有不同判读请复议。
- D3–D9 共 6 处页界误标 + 1 处漏标，建议按「同页跨栏不标页界、真跨页才标」统一清理；D4 的 `/* p.552 */` 移到 `:101` 末尾。
- D10 题序错位的修复需主会话决定：把题 28 整块移到题 27 之后，并同步删去 D9 的误标标记。
- D11–D19 插图内容差异待插图批次按扫描重绘／重裁；其中 D12 极板极性、D13 磁场方向标注、D18 导线方向语义属方向性差异，优先处理。
- 本轮未编译整书、未改任何源码；以上均为待主会话登记与修订项。

### 主会话复核合入（2026-11-24）

- 已按 `REVISIONS.md` 第十节合入全部确定项：p.550 漏段、p.557 `$I$`、p.551–p.557 共 6 处误置/漏置页界标记、p.569 误置页界；题 28 整块移至题 27 之后，`Fig. 30-34` 随题 29 归位；Fig. 30-2/22/23/24/25/26/30b/36/37 共 9 幅插图按扫描恢复。
- 主会话复核证据：`z-p550-rightcol.png`（漏段）、`z-p557-nlv.png`（I/l）、`scan/p0569.png`（题序与跨栏）、`z-p561-fig30-22.png`（极性），均确认终校结论。
- 成书复核：`just check` 967 页 / 361 书签、无警告；`build/agents/ProofIV-review/book-30-2.png`、`book-30-22.png`、`book-30-24.png`、`book-30-25.png`、`book-30-36.png` 目测无出界，方向性标注已按扫描摆放。
- 未决：题 25–28 题序已按扫描重排；`I`/`l` 判读如负责人有异议可复议；其余方向性插图属已合入内容，不再列为待办。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.546–571；成书 PDF 页 767–806（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：44 个图位（CeTZ 函数 26 个，其中相对复核前改动 26 个）；图类订正见第十五节。带 * 题 16 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 30-3 位图重裁（(a)(b) 进图）；句号紧随分式、`m\/sec` 反斜杠已去；Table I 无需 continued。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
