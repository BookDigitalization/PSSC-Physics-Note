# ch09 录入报告（前半）— The Nature of a Gas（p.160–170）

录入员：第 9 章录入员（前半）｜范围：印刷页 p.160–p.170（共 11 页，Part I — The Universe）
章文件：`books/pssc-physics-2e/chapters/ch09.typ`（新建）

---

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.160–p.170 全 11 页；未跳页，也未写入 p.171–177。**

逐页用 `ViewImage` 看过 200 dpi 整页图，并对正文、公式、图注逐块做了 450–800 dpi 局部放大（裁剪脚本 `build/agents/new-ch09a/clip.py`，rect 用 0–1 归一化坐标）。页码均取自源码 `// p.N` / `/* p.N */` 标记：

| 印刷页 | 源码页界标记 | 整页图 | 放大核对部位 |
|---|---|---|---|
| p.160 | `// p.160`（L4） | `pages/p0160.png` | `p0160-a`（右栏上：章首段）、`p0160-b`（右栏下：第二章段 + `9-1 Physical Models` 标题） |
| p.161 | `// p.161`（L13） | `pages/p0161.png` | `p0161-L1`/`L2`（左栏两段）、`p0161-R1`/`R2`（右栏末段 + `9-2` 标题 + 正文） |
| p.162 | `/* p.162 */`（L31，段中） | `pages/p0162.png` | `p0162-L1`、`R1`、`R2`（正文）；`p0162-cap1c`/`cap1b`/`cap1`（图 9-1 图题逐段）、`cap2`（图 9-2 图题）、`fig2b`（图 9-2 内 5×10⁻⁶m、2.4×10⁻¹⁰m） |
| p.163 | `/* p.163 */`（L38，段中） | `pages/p0163.png` | `p0163-L1`/`L2`、`R1`/`R2`（正文 + `9-3 Boyle's Law` 标题）、`cap`（图 9-3 图题） |
| p.164 | `/* p.164 */`（L59，段中） | `pages/p0164.png` | `p0164-L1`/`L2`、`R1`（正文）、`cap4b`/`cap4`（图 9-4 图题）、`cap5`（图 9-5 图题）、`cap6`（图 9-6 图题） |
| p.165 | `/* p.165 */`（L71，段中） | `pages/p0165.png` | `p0165-L1`/`L2`、`R1`–`R5`（正文、两处行间公式）、`fig7`（图 9-7 坐标刻度与数据点）、`cap7b`（图 9-7 图题） |
| p.166 | `/* p.166 */`（L95，段中） | `pages/p0166.png` | `p0166-L1`/`L2`/`L3`、`R1`（正文、`P = θ(N/V)` 式）、`cap8b`/`cap8`（图 9-8 图题） |
| p.167 | `/* p.167 */`（L111，段中） | `pages/p0167.png` | `p0167-L1`/`L2`、`R1`–`R4`（正文、`9-4` 标题、三处 P 式）、`fig9`（图 9-9 方格与直线）、`cap9`（图 9-9 图题） |
| p.168 | `/* p.168 */`（L121，段中） | `pages/p0168.png` | `p0168-L1`/`L2`/`L3`、`R1`/`R2`/`R3`（正文、θ 两行行间式、`9-5` 标题）、`fig10a`/`fig10b`/`fig10c`（图 9-10 三条温标刻度与全部方框标注） |
| p.169 | `/* p.169 */`（L141，段中） | `pages/p0169.png` | `p0169-L1`/`L2`/`L3`、`R1`/`R2`/`R3`（全页正文）、`deg5c`（`At 5°K` 逐字确认） |
| p.170 | `// p.170`（L157） | `pages/p0170.png` | `p0170-L1`–`L4`、`R1`–`R3`（全页正文、`mv²`）、`fig11c`（图 9-11 内 oven / 1st slit / 2nd slit / 3rd slit / revolving cylinder）、`fig11`（图注全文） |

页眉（`162 Chapter 9 · THE NATURE OF A GAS`、`9-3 · BOYLE'S LAW 163` 等）按 TERMINOLOGY「页眉混入正文删除」不录入；章首页左半 `chapter 9 / The nature of a gas` 为大字装饰，不是正文，不录入（章名按目录 Title Case 取 `= The Nature of a Gas`）。

**改动/新建文件（仅限允许范围）**：
- 新建 `books/pssc-physics-2e/chapters/ch09.typ`
- 新建 `books/pssc-physics-2e/notes/ch09-notes.md`（本文件）
- `build/agents/new-ch09a/` 下临时文件：`pages/`、`clips/`、`clip.py`、`pdfclip.py`、`zoom.py`、`findtext.py`、`main.typ`、`out.pdf`、`c-5..13.png`、`z-*.png`、`compile.log`

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git。

---

## ② `#unclear` 与 `todofig` 清单

**`#unclear`：0 处。** 11 页正文、数字、单位、公式、图注在整页 + 局部放大下均可辨认，未凭 OCR 或常识补写。

**`todofig`：11 处（图 9-1 … 9-11），本批次按任务要求只占位、不重绘。** 每处紧邻上方有 `// FIG 9-N: 类型、印刷页、图题全文 + 图中标注` 注释；图注已去掉 `9-N` 编号前缀（组件自动输出 `Fig. 9-N`），其余逐字照录。

| 图号 | 页码 | 源码行 | 类型 | 依据（放大图） |
|---|---|---|---|---|
| 9-1 | p.162 | L28–29 | 半色调示意图（碘的晶体／液体／气体） | `p0162-cap1*`；方框内标注 Crystal / Liquid / Gas |
| 9-2 | p.162 | L33–34 | 线条图＋半色调分子（氧气小立方体） | `p0162-fig2b`、`cap2`；标注 5 × 10⁻⁶m、2.4 × 10⁻¹⁰m、3 个分子 |
| 9-3 | p.163 | L56–57 | 线条图（分子碰撞路径） | `p0163-cap`、整页图 |
| 9-4 | p.164 | L63–64 | 线条图（两个活塞与叠放书） | `p0164-cap4b`/`cap4` |
| 9-5 | p.164 | L68–69 | 线条图（U 形水银管装置） | `p0164-cap5`；标注 V₀ / mercury / valve open |
| 9-6 | p.164 | L73–74 | 线条图（同上，阀门关闭、水银升高） | `p0164-cap6`；标注 V₀ / mercury / valve shut / extra height |
| 9-7 | p.165 | L78–79 | 坐标图（直线） | `p0165-fig7`/`cap7b`；纵轴 Pressure (cm of mercury) 0–80，横轴 Number of molecules per m³ 0–3.0 ×10²⁵ |
| 9-8 | p.166 | L105–106 | 线条图（活塞圆筒上叠书） | `p0166-cap8b`/`cap8` |
| 9-9 | p.167 | L108–109 | 坐标图（方格纸，N/V 对压载书数） | `p0167-fig9`/`cap9`；横轴 Mass pressing down (number of books) 0–5 |
| 9-10 | p.168 | L130–131 | 线条图（三条并排温标 + 物质沸点／熔点方框） | `p0168-fig10a/b/c`；全部刻度与方框文字已写入注释 |
| 9-11 | p.170 | L168–169 | 线条图（分子速度测量装置） | `p0170-fig11c`/`fig11` |

**仍不确定处**：无。图 9-10 的方框标注（Helium boils / Oxygen melts / Oxygen boils / Dry Ice vaporizes, Ammonia melts / Ammonia boils / Ice melts / Potassium melts / Water boils / Lithium melts）与三条温标刻度均已逐个放大确认，细节写进 `// FIG 9-10` 注释，供插图批次重绘时使用。

---

## ③ 疑似原书错误／存疑处（一律照录，未改）

| 页码 | 原文 | 疑点与依据 |
|---|---|---|
| p.162 | `How many times less dense is such a gas than the ordinary air?` | `the ordinary air` 冠词用法反常（通常作 ordinary air）。放大确认原书如此，照录。 |
| p.167 | `gases show marked departures from the Boyle's law straight-line plot` | `the Boyle's law` 多一个 the。放大确认，照录。 |
| p.168 | `Notice that there are 100°C (or 100° K) between the temperatures of melting ice and boiling water.` | 温度**间隔** 100°C 合 100 K，原文写作 `100° K`（带度符号）。原书如此，照录，未改。 |
| p.169 | `At 5° K and ordinary atmospheric pressure, there are no gases, and only helium does not solidify; it becomes an extraordinary new sort of stuff… It is called a superfluid.` | 物理上可议：常压下氦在 4.2 K 才液化，5 K 时仍是气体；超流（He II）出现在约 2.17 K 以下。`deg5c.png` 800 dpi 确认数字是 **5**（非 2）。原书如此，照录，未按常识改写。 |
| p.170 | `the range of temperatures from about 200° K to 400° K` | 200 K（约 −73°C）作为生命下限偏低，属原书概括说法，非排印错误。照录。 |
| p.170 | `the experiments indicate that mv², the average value of the molecular mass times the square of the molecular speed, is proportional to the temperature` | 原书 `mv²` 未加平均值横线，而同位语又说 average value；数学上应为平均的 mv²。原书字形如此（`p0170-R3` 600 dpi 确认无横线），照录。 |

另：`p.165` 数值自洽核对（2.81 × 10⁻²⁴ × 2.70 × 10²⁵ ≈ 75.9 ≈ 76.0 cm），无需订正。

本段无 chapter-end Problems、无 `FOR HOME, DESK, AND LAB` 栏目、无带 `*` 的 short problem，因此未使用 `#exercise` / `#sidebar` / `#short-problem` / `#answers`。

---

## ④ 表外写法（TERMINOLOGY 未登记，均未改 common/）

1. **章名大小写**：章首页装饰字为 `The nature of a gas`，目录为 `The Nature of a Gas`；按 TERMINOLOGY「章标题按目录 Title Case」，取 `= The Nature of a Gas`。
2. **`Dry Ice` 大写**：p.161、p.162 原书均作 `Dry Ice`（专有商品名写法），照录，未改小写。
3. **`Boyle's-law` 定语连字符**：p.166「Boyle's-law gases」、p.170「the Boyle's-law region」保留连字符；作名词时仍写 `Boyle's law`。
4. **单位上标**：正文单位 `molecules/m³`、`m³` 用 Unicode 上标（与 ch04 表格口径一致）；数量级一律用 Typst 数学 `$10^3$`、`$5 times 10^-6$`。
5. **温度写法**：原书 `°K`（无空格）、`273° K`/`100° K`/`5° K`/`200° K`/`400° K`（有空格）并存，逐处照录；带空格处在源码用不换行空格 `°~K`，避免分页把 `°` 与 `K` 拆到两行（渲染仍是普通空格）。
6. **行内分式**：`V_b/V_0`、`N/V`、`P = 2.81 times 10^-24 N/V` 等按原书排成堆叠分数（Typst `/`）。受模板已知限制，行内分式行框偏紧，个别行距略挤（见 ⑥）。
7. **图 9-10** 为通栏三温标图，单栏数字版无法原位复现，按「内容优先」作为整幅 `#todofig` 占位，图内全部刻度与方框文字写入注释，供插图批次重绘。
8. **插图的落位**：原书图在双栏中的位置（如 9-9 在 p.167 左栏顶、9-11 在 p.170 右栏底）无法在单栏中逐页复现，统一放在「引用该图的段落之后」，页界标记仍按原书页序标注。

---

## ⑤ 单章编译结果

- `build/agents/new-ch09a/main.typ`：
  ```
  #import "/common/series.typ": *
  #show: series
  #counter(heading).update(8)
  #include "/books/pssc-physics-2e/chapters/ch09.typ"
  ```
- 命令：`typst compile build/agents/new-ch09a/main.typ build/agents/new-ch09a/out.pdf --root . --font-path fonts --ignore-system-fonts`
- **退出码 0，stdout/stderr 均为空（compile.log 0 字节）——无错误、无警告。**
- 成书 9 页：模板前置页 1–4，正文 PDF 页 5–13。节标题渲染为 `9-1` … `9-5`（连字符，符合原书）。
- 导出 `c-{p}.png --ppi 110 --pages 5-20`，逐页用 `ViewImage` 看过 `c-5.png`…`c-13.png`，与原书 p.160–170 逐段核对文字、数字、公式、图注；另用 PyMuPDF 文本层复核关键串：`Every solid or liquid can be made into a gas`、`Section 8-7`、`5 × 10−6 meter`、`2.70 × 1025`、`2.81 × 10−24`、`3.84 × 10−24`、`proportionality factor`、`Boyle's law straight-line plot`、`100°C (or 100° K)`、`At 5° K`、`200° K to 400° K`、`mv2`、`superfluid`、结尾 `It is easy to see approximately how these` 等，全部命中。**不核对版面。**
- 页眉中的 `9.2` / `9.3` 是 AGENTS.md 已登记的模板硬编码 `1.1` 形式，与正文 `9-2` / `9-3` 不一致；未为此改章文件或 `common/`。

---

## ⑥ 障碍

1. **Git Bash 偶发 `fatal error - add_item … errno 1` 崩溃**：改用 PowerShell 执行渲染与编译，文件内容未受影响。
2. **行内分式行框偏紧**：`$N/V$`、`$V_"b" / V_0$`、`$P = 2.81 times 10^-24 N/V$` 等行内堆叠分数使个别行行距偏挤。按 TERMINOLOGY 待定项，修法应统一放进 `common/series.typ`（ch02/ch05/ch06 自带 show 规则），本批次未改 common/，也未在章文件自带 show 规则。若整书统一时加上 `#show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")` 即可缓解。
3. 无组件缺口；`#todofig`、`#unclear` 等均已在 `common/series.typ` 提供，章文件首行 `#import` 已带，未出现 `unknown variable`。
4. 图 9-10 单栏复现困难（见 ④.7），已把全部图内文字写入注释。

---

## ⑦ 本段之外未录入的页

- **本章剩余：p.171–p.177（共 7 页）**，属后续批次。p.170 末句 `It is easy to see approximately how these` 为未完句（原书在 p.171 续），按「只录已确认内容」停在此处，未补写 p.171 及以后。
- 章末 Problems（若在 p.171–177 内）、chapter-end 栏目、书末 Answers to Short Problems 均不在本批范围，未编造。

---

# ch09 录入报告（后半/收尾）— The Nature of a Gas（p.171–177）

录入员：第 9 章续录员（收尾）｜范围：印刷页 p.171–p.177（共 7 页），接续前半批次 p.160–170 的断句。

---

## ① 完成页范围、逐页看图情况、改动文件

**完成页范围：p.171–p.177 全 7 页，全章（p.160–177）至此录完。** 断句已接上：`It is easy to see approximately how these/* p.171 */ differences in speed come about.`

逐页用 `ViewImage` 看过 200 dpi 整页图（`build/agents/cont-ch09/pages/p0171.png…p0177.png`），并做了多块 400–800 dpi 局部放大（脚本 `build/agents/cont-ch09/clip.py…clip14.py`，rect 用归一化坐标）。页码均取自源码 `// p.N` / `/* p.N */` 标记：

| 印刷页 | 源码页界标记 | 整页图 | 放大核对部位 |
|---|---|---|---|
| p.171 | `/* p.171 */`（段中，接前半断句） | `pages/p0171.png` | `p171-mv2`（mv² 两处）、`p171-left2`（9-6 标题＋两段）、`p171-right1`（Brown 段前半）、`p171-frac`（1827、1/32 分式）、`p171-boiled`（boiled particles / stands still）、`p171-cap12`（图 9-12 图注全文） |
| p.172 | `/* p.172 */`（段中） | `pages/p0172.png` | `p172-L1`、`p172-L2`（含 9-13 图注全文）、`p172-R1`、`p172-R2`（Johnson noise 斜体、snow） |
| p.173 | `/* p.173 */`（段中） | `pages/p0173.png` | `p173-L1`、`p173-L2`（N₀ 两段＋9-14a 图注）、`p173-R1`（14b）、`p173-R2`（14c，1×10⁻⁵、4×10⁻³ mm）、右栏两段见整页图＋clip |
| p.174 | `// p.174`（9-7 节标题前） | `pages/p0174.png` | `p174-R2`（右栏两段）、`p174-cap15b/c/d/f/g`（图 9-15 图注逐字，800 dpi 确认指数为 10⁵） |
| p.175 | `/* p.175 */`（段中） | `pages/p0175.png` | `p175-L1`、`p175-L2`（题 1–6）、`p175-R1`（题 6b–11）、`p175-R2`（题 12–13） |
| p.176 | `// p.176`（题 13 与 14 之间） | `pages/p0176.png` | `p176-L1`（题 14＋图 9-16 上半）、`p176-L2`（图注 For Problem 14、题 15–19）、`p176-R1`（题 19a–21）、`p176-R2`（题 21c–25） |
| p.177 | `/* p.177 */`（题 25 段中） | `pages/p0177.png` | `p177-L1`（题 25 尾–28＋图 9-17）、`p177-L2`（题 29）、`p177-R1`（题 29b–e＋FURTHER READING 开头）、`p177-R2`（书目全文） |

页眉（`9-6 · BROWNIAN MOTION AND NOISE 171`、`FOR HOME, DESK, AND LAB 176` 等）按 TERMINOLOGY 不录入。

**改动文件（仅限允许范围）**：
- `books/pssc-physics-2e/chapters/ch09.typ`：仅末尾续写（p.170 断句起至章末），前半内容一字未动
- `books/pssc-physics-2e/notes/ch09-notes.md`：追加本节
- `build/agents/cont-ch09/` 下临时文件：`pages/`、`clip*.py`、`main.typ`、`out.pdf`、`c-5..19.png`、`z-enum3.png`、`p17*-*.png`、`compile.log`

未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`；未执行 git。

---

## ② `#unclear` 与 `todofig` 清单

**`#unclear`：0 处。** 7 页正文、图注、习题、数字在整页 + 局部放大下均可辨认，未凭 OCR 或常识补写。

**`todofig`：6 处（本批新增）**，连同前半共 17 处（9-1…9-17）：

| 图号 | 印刷页 | 类型 | 依据 |
|---|---|---|---|
| 9-12 | p.171 | 半色调照片（布朗运动径迹，20 秒/次曝光） | `p171-cap12`；图注全文逐字确认 |
| 9-13 | p.172 | 点分布半色调图（Perrin 悬浮颗粒分布） | `p172-L2` |
| 9-14a/b/c | p.173 | 三联图：a 线条装置图（light source / mirror / camera / to vacuum pump）＋b、c 光斑径迹照片 | `p173-L1`/`R1`/`R2`；原书分图标签为 9-14a / 14b / 14c，源码统一用 "9-14a/b/c" 编号（见 ④.2） |
| 9-15 | p.174 | 半色调照片（大麦哲伦云，通栏） | `p174-cap15g` 800 dpi 确认 `1.75 × 10⁵ light-years` 的指数是 5 |
| 9-16 | p.176 | 线条图（气压计；标注 empty (no air) / h = ? / mercury） | `p176-L1`/`L2` |
| 9-17 | p.177 | 坐标示意图（钟形曲线；纵轴 Number of trials，横轴 Start / Net distance in one direction moved in a given time） | `p177-L1`/`L2`；图注 For Problem 29. |

---

## ③ 疑似原书错误／存疑处（一律照录，未改）

| 页码 | 原文 | 疑点与依据 |
|---|---|---|
| p.171 | `even boiled particles continued to move` | Brown 实验对象是煮沸过的花粉／颗粒，原书表述含混但字面如此；`p171-boiled` 500 dpi 确认，照录。 |
| p.173 | `Perrin and others in the first decades of this century` | 「this century」以 1965 年为准指 20 世纪，属原书时代表述，照录。 |
| p.176 题 19 | `When filled with hydrogen at 300°K, it has a mass of 500.20 grams. What is its mass when (a)…(b)…` | `when` 悬在 p.176 末、(a)(b) 在次页，原书跨页如此，照录。 |

另核对：题 3 数值自洽（间距 10⁻⁹→3×10⁻⁹ 即体积 ×27，1 m³→27 m³）；题 10 答案方向合理；无算术矛盾。

---

## ④ 表外写法（TERMINOLOGY 未登记，均未改 common/）

1. **章末结构**：本章 Problems 即 `FOR HOME, DESK, AND LAB` 栏目（题 1–29，无独立 Problems 标题），按 ch02/ch06 做法整体并入 `#sidebar[...]`（居中栏目题 + `+` 枚举 1–29）；带 `*` 的题（3、4、9、10、15、16、17、22、23、27、28）用 `#short-problem("9-N")`，节号取题尾括号 `(Section N.)`。`FURTHER READING` 用 `===`（不编号小标题），书目作者大写、书名 `_斜体_`，与 ch02–ch06 一致。
2. **图 9-14 分图编号**：原书分图标签作 `9-14a`、`14b`、`14c`（b/c 无章前缀）；源码统一写 `#todofig("9-14a"/"9-14b"/"9-14c")`，编号呈现为 `Fig. 9-14b` 等。若需严格复刻原书 `14b` 前缀，插图批次再定。
3. **图 9-15 指数**：`1.75 × 10⁵` 经 800 dpi 放大确认为 5（非 3），物理上亦与麦哲伦云距离一致。
4. **温度写法**：本批习题中 `300°K`、`100°K` 均无空格（与前半 `5° K` 带空格并存），逐处照录；`20°C`、`27°C`、`30°C`、`0°C` 无空格。
5. **`He` 正体**：题 20 中氦的元素符号 He 原书正体，照录。
6. **斜体**：`Brownian motion`（p.171 首次定义）、`Johnson noise`（p.172 首次定义）斜体，其后各处正体；`N₀`、`V₀`、`h`、`θ`、`mv²` 用 Typst 数学。
7. **分式**：`1/32`（p.171）、`1/3`（题 10）按原书堆叠分式用 `$1/32$`、`$1/3$`。
8. **单位上标**：`m³`、`22.4 liters`、`gm`、`kg`、`amu` 等照原书写法；`1 m³ sample`（题 3）、`1.00 × 10⁻³ m³`（题 24）数字部分用数学、单位用 Unicode 上标，与前半批次口径一致。

---

## ⑤ 单章编译结果

- `build/agents/cont-ch09/main.typ`：`#import "/common/series.typ": *` + `#show: series` + `#counter(heading).update(8)` + `#include ch09.typ`
- 命令：`typst compile build/agents/cont-ch09/main.typ build/agents/cont-ch09/out.pdf --root . --font-path fonts --ignore-system-fonts`
- **退出码 0，stdout/stderr 均空（compile.log 0 字节）——无错误、无警告。**
- 成书 19 页：模板前置页 1–4，正文 PDF 页 5–19；节标题渲染 `9-1`…`9-7`（连字符）。页眉中 `9.5`/`9.6`/`9.7` 为模板硬编码 `1.1` 形式（已知限制），未改。
- 导出 `c-{p}.png --ppi 110 --pages 5-24`，逐页看过 `c-13.png`…`c-19.png`（新内容页），与前半页 `c-13` 衔接处（9.5 节末段＋9-11 图占位）无异常；与原书 p.171–177 逐段核对文字、数字、公式、图注、题号。文本层复核命中：`differences in speed come about`、`boiled particles`、`Johnson noise`、`matter-of-fact`、`Gases Without Walls`、`Large Cloud of Magellan`、`FOR HOME, DESK, AND LAB`、`Hero of Alexandria`、`scuba-diving`、`2.68`、`molecular mass 28 amu`、`27 units high`、`SANDFORT` 等。**不核对版面。**
- 文本层两处检索 MISS 均非缺字：`Net distance…` 仅存在于 `// FIG 9-17` 注释（图内标注，不渲染）；`paperback` 被 Typst 断词为 `paper-­back`（正常排版连字符）。

---

## ⑥ 障碍

1. **Git Bash 持续 `fatal error - add_item … errno 1` 崩溃**（与 ch09 前半批次相同），全部命令改用 PowerShell 执行，文件内容未受影响。
2. PyMuPDF 渲染该 PDF 时反复输出 `MuPDF error: syntax error: unknown keyword: 'Qq'`（OCR 层内容流问题），不影响输出的页面位图，忽略。
3. 行内分式行框偏紧问题沿用前半批次记录（待整书统一进 `common/series.typ`），本批未在章文件自带 show 规则。
4. 无组件缺口；`#todofig`、`#short-problem`、`#sidebar`、`===` 均按已有组件使用，编译无 `unknown variable`。

---

## ⑦ 本段之外未录入的页

**无——本章 p.160–177 已全部录入完毕。** 书末 `ANSWERS TO SHORT PROBLEMS` 中 §9-2…9-6 的答案属 back matter，不在章文件范围。

## 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.160–177，扫描路径 `build/agents/ch09-proof/scan/` 的 18 页；与当前 `chapters/ch09.typ` 逐页对照。
- 正文、公式/数字/单位、图号图题/出处/正文引用、FOR HOME, DESK, AND LAB 题 1–29、FURTHER READING 及跨页衔接均与扫描一致，未发现新的正文录入错误。
- 当前扫描和源码实际仅覆盖 Fig. 9-1–9-17，未发现 Fig. 9-18–9-22 的遗漏。
- Answers 已按 p.680 扫描补入题 22，题 23 的多录 `poured` 已删除，题 27、28 已从错误的 Chapter 6 区块移回 Chapter 9；正文星号题与 Answers 现已完成对应。相关修订已经 `just check` 验证。
- 本轮只核对内容，版面后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.160–177；成书 PDF 页 219–244（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：19 个图位（CeTZ 函数 13 个，其中相对复核前改动 12 个）；图类订正见第十五节。带 * 题 11 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
