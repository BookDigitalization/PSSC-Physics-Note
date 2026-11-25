# ch17 录入报告（全章 p.282–294）

录入员：ch17 agent（代号 new-ch17），2026-11-13。Part II，章名以扫描章首页为准：**Interference**。

## ① 完成页范围与逐页看图清单

- 范围：**p.282–294 全 13 页（整章）**，含章末栏目 FOR HOME, DESK, AND LAB（习题 1–29）与 FURTHER READING。
- 新建/改动文件：`books/pssc-physics-2e/chapters/ch17.typ`、本报告；临时文件在 `build/agents/new-ch17/`（pages 13 张 200 dpi 整页图、clip.py、clip-*.png / final-*.png、main.typ、out.pdf、c-5…c-15.png）。未改其它文件，未 git。
- 章文件结构：第一行 `= Interference`，第二行 `#import "/common/series.typ": *`；6 节 `== Interference on a Spring` / `Interference from Two Point Sources` / `The Shape of Nodal Lines` / `Wavelengths, Source Separation, and Angles` / `Phase` / `Summary and Conclusion`（节号自动 17-1…17-6，未手写）；章末栏目用 `#sidebar`，9 个带 `*` 题用 `#short-problem`，FURTHER READING 用 `=== FURTHER READING`。章末 Problems 无独立标题，即 FOR HOME 栏目，故并入 sidebar（未用 `#exercise`）。
- **逐页看图清单（13/13 全看，200 dpi 整页 p0282…p0294）**：
  - p0282 章首页：左半装饰（chapter 17 / Interference），右半为章引言 2 段 + 节 17-1 开头（与任务概述"右半是装饰"相反，按扫描判定）；引言 "IN CHAPTER 16 we studied…" 是本章开篇回顾，归 ch17；无 ch16 跨章遗留文字。
  - p0283 左栏 17-1 续与末段、节 17-2 开头；右栏 Fig 17-1/17-2/17-3。
  - p0284 右栏 17-2 正文；左栏 Fig 17-4/17-5。
  - p0285 右栏 17-2 续；左栏 Fig 17-6/17-7/17-8。
  - p0286 左栏 17-2 收尾与 Fig 17-9/17-10；右栏节 17-3。
  - p0287 左栏 17-3 续、节 17-4；右栏 Fig 17-11/17-12。
  - p0288 左栏 17-4 公式与正文；右栏 Fig 17-13。
  - p0289 左栏 17-4 例题、节 17-5；右栏 17-5 续与 Fig 17-14。
  - p0290 左栏 17-5 续（两个一般公式）；右栏续与 Fig 17-15/17-16。
  - p0291 左栏 Fig 17-17；右栏 Fig 17-18、17-5 收尾、节 17-6 开头。
  - p0292 左栏 17-6 续、FOR HOME 标题、题 1–4、Fig 17-19；右栏 17-6 收尾、题 5–6、Fig 17-20。
  - p0293 左栏题 6 续、7、8、Fig 17-21/17-22；右栏题 8 续、9–20。
  - p0294 左栏题 20 续–27；右栏题 27 续–29、Fig 17-23、FURTHER READING。
- 200 dpi 整页对分数、星号、断字不可靠处，另经 300–360 dpi clip 放大（共 6 轮，脚本 `build/agents/new-ch17/clip.py`）确认，见 ③。

## ② unclear / todofig 清单

- `#unclear`：**0 处**。所有存疑处均放大确认，无凭猜测内容。
- `#todofig`：**23 处**（Fig. 17-1 … 17-23），每处均附 `// FIG 17-N: 类型、印刷页、图注全文` 注释；图题去掉原书 `17-N ` 编号前缀（组件自动输出 Fig. 17-N）。按印刷页：
  - p.283：17-1/17-2/17-3（弹簧脉冲线条图）。
  - p.284：17-4（同心圆波峰示意/照片，标 S₁、S₂、d、λ、黑箭头）、17-5（叠加图样 (a)(b)）。
  - p.285：17-6（干涉照片）、17-7（双波峰示意/照片）、17-8（节线线条图）。
  - p.286：17-9（照片）、17-10（第一节线几何）。
  - p.287：17-11（弧线交点构造节线，n=1/n=2）、17-12（(a)(b) 三角形）。
  - p.288：17-13（大三角几何，标 xₙ、L、θₙ、θ'ₙ、a）。
  - p.289：17-14（实线/虚线同心圆，r₁、r₂、l = pλ）。
  - p.290：17-15（节线图样）、17-16（照片）。
  - p.291：17-17（四幅不同相位延迟照片）、17-18（白点/黑点行）。
  - p.292：17-19（For Problem 1）、17-20（For Problem 4）。
  - p.293：17-21（For Problem 8 照片）、17-22（For Problem 19）。
  - p.294：17-23（For Problem 26）。
- 本章扫描中**无独立数据表**，故未用 Typst table（任务概述"数据表多"与本章扫描不符，按扫描实录）；无负指数（未出现 `$10^(-N)$` 形式）。

## ③ 疑似原书错误 / 放大确认后照录处

均**照录**，仅列疑点与依据：

1. p.286 `"PS₁ = 3λ and PS₂ = 2½λ"`：带分数 2½λ（clip 确认），差 ½λ 自洽；整页初看易误读为 2λ。Typst 用 `$2 frac(1,2) lambda$`。
2. p.289 `"if each source dips every 1/6 second and S₂ always dips 1/18 second after S₁, then the fraction p is one third"`：1/18 ÷ 1/6 = 1/3 自洽（clip 确认），非 1/2 与 1/8。
3. p.290 `"In each of these figures λ = ⅓d"`（clip 确认 1/3，非 1/4）。
4. p.286 两公式：`PS₁ − PS₂ = ½λ.`（句点在公式内）、`PS₁ − PS₂ = 3/2 λ,`（逗号）。
5. p.289 `λ = d(x/L)/(n − ½),` 末尾逗号；例题 `= 10(0.6)/(5/2) = 2.4 cm.` 句点在公式内。
6. p.290 `PS₁ − PS₂ = (p + n − ½)λ,` 末尾逗号，与右栏 "and therefore…" 连成一句。
7. p.293 题 12 `λ/d = ¼`（clip 确认 1/4）；题 14 开头 `For two point sources separated by a distance d is there a range of wavelengths λ which will produce an interference pattern with no nodal lines?`（原书语序/无逗号如此，照录）。
8. p.294 题 24 有**两问**：先 `If x = .008L and λ = .01d …? (See Fig. 17-13.)` 再 `If λ = .016d, what is the phase delay?`（整页初看漏第一问的 .01d，clip 确认）。
9. p.294 题 26 `adjustable-phase two point source rippler in reverse`（断字 "rip-pler" 还原，clip 确认为原书用词 rippler）；`100 m`、`20 megacycles/second`、`5°`。
10. p.294 题 27(b) `how would the station be able to provide better signal strength…`（clip 确认，非 "you still be able to"）。
11. p.292 题 4 带 `*` 与 `(Section 2.)`（clip 确认，整页初看漏星号）→ 已用 `#short-problem("17-2")`。带 * 题共 9 个：1、2、4、7、10、11、14、21、22。
12. p.285 `Although we considered water waves in our`（clip 确认无 "that"）；`In Fig. 17-5(a) pick one of the dotted gray regions`（clip 确认 17-5(a)，非 17-7(a)）；`exposed 1/50 of a second`（clip 确认 1/50）。
13. Fig. 17-13 图注用小写斜体 `a`（拉丁 a，非希腊 α）：`θₙ + a = 90° …`，与 ch16 Fig 16-7 用 a 一致（ch16-notes 已记）。
14. p.289 正文 `sin θ'ₙ = xₙ/L` 有下标 n，紧随公式 `(n − ½)λ/d = sin θ = sin θ' = x/L` 省略下标（原书下段明说 "we have omitted the subscript n on θ, θ', and x"）——两种写法均照录。

## ④ 新发现的表外写法（TERMINOLOGY 未登记，未改源码）

- 带分数 `$2 frac(1,2) lambda$`（p.286）。
- 图注中 `p = 1/2` 用斜杠分数、正文 `p = ½` 用竖式分数（原书排版差异，均以 Typst 数学呈现）。
- 角度用 Unicode `°`（沿用 ch16 处理：`deg` 会渲染成字面字母）。
- 旧词 `rippler`（照录）。
- 模板已知限制：正文节号 `17-1`，页眉硬编码 `17.1`；未为此改章文件。

## ⑤ 单章编译结果

- `build/agents/new-ch17/main.typ`：`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(16)`、`#include "/books/pssc-physics-2e/chapters/ch17.typ"`。
- `typst compile build/agents/new-ch17/main.typ build/agents/new-ch17/out.pdf --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（多轮均 exit 0、无输出）。
- 导出 `c-5.png … c-15.png`（正文 11 页，80 ppi）逐段核对：文字、公式（½λ、3/2λ、(n−½)λ、λ = d(x/L)/(n−½)、(p+n−½)λ、sin θₙ = (p+n−½)λ/d、2½λ、1/50、1/6、1/18、2.4 cm、(AS₁)/d = sin θ 等）、todofig 占位、习题编号 1–29 连续、9 个 short-problem 星号、FURTHER READING 四条书目，全部一致。两处修正（题 4 星号、题 27(b) 文字）已在最终 PNG 复核。

## ⑥ 障碍

- 无缺组件。Git Bash 首次渲染崩溃（`add_item … failed`，ch16-notes 亦记载），改用 PowerShell 执行 `uv run` 与 `typst` 后正常。
- MuPDF 报 `unknown keyword: 'Qq'` 噪音，不影响渲染输出。
- 200 dpi 整页图对分数/星号/断字不可靠，须 clip 放大；已控制在 6 轮内。

## ⑦ 停点

- 停在 **p.294 末**（FURTHER READING 末条 MICHELS … (Pages 215–223)），章 17 全章完整，含章末栏目与 Problems。
- 遗留：23 处 `#todofig` 待插图批次重绘；`#unclear` 0 处。
- 本段之外：ch16 p.279–281、ch18 及以后由其它批次处理，本报告不涉及。
## ⑧ 内容终校记录（2026-11-24，Part II；只核不改源码）

### 实际看图范围

- 已逐页查看本章全部 **p.282–294（13/13 页）** 的 200 dpi 扫描：`build/agents/ProofCh17Ch18/scans/p0282.png` … `p0294.png`；并以当前成书 PDF 相关页的渲染图 `build/agents/ProofCh17Ch18/book/p0419.png` … `p0441.png` 对照正文、公式、图注、图内语义、习题与版面重排后的文本连续性。
- p.682 答案扫描 `build/agents/ProofCh17Ch18/scans/p0682.png` 已查看；Chapter 17 答案 1、2、4、7、10、11、14、21、22 与章末带 `*` 题号对应，答案文字与扫描一致。题 17–20、23–29 为普通 Problems，无答案条目，未擅自补答案。
- 本轮不把版面差异（单栏、图大小、模板页眉）列为内容问题；不改 `ch17.typ`、图源或位图。

### 确定差异（需后续登记/修订；本轮未修复）

1. **p.292，Fig. 17-19，源码 `ch17.typ` 234–236 / `figures/ch17-figures.typ` 312–322**：原书扫描 `build/agents/ProofCh17Ch18/scans/p0292.png` 中脉冲上方空心传播箭头箭头头朝**左**；当前成书 `build/agents/ProofCh17Ch18/book/p0437.png` 中重绘箭头头朝**右**（图源第 320–321 行从 `(56,25)` 向 `(76,25)`，并在 `(78,25)` 收尖）。这改变了图示传播方向，属确定的图内语义差异。原书图题仍为 `17-19 For Problem 1.`，题目正文无方向数字可替代图示，不能视为纯版式差异。

### 与扫描一致、未发现差异

- p.282–294 正文英文、数学式、分数/指数、单位、标点、页界断句、节标题及图注逐页核对，未发现除上述 Fig. 17-19 箭头方向外的确定文字/数字差异。
- Fig. 17-1–17-18、17-20–17-23 的图号、题注、字母/希腊字母、波长/路径差、源编号、节线/波峰语义均与扫描相符；CeTZ 示意图的几何比例和版面位置不同属于项目允许的现代重绘，不作为差异。照片 Fig. 17-4/5/6/7/9/15/16/17/21 已逐幅查看，未发现裁切混入或内容倒置。
- Fig. 17-19 是本轮唯一确定图形差异；其余图中可能存在的线条精确位置差没有证据表明改变语义，未列为问题。

### 原书疑点/照录项复核

- p.286 `PS₁ = 3λ`、`PS₂ = 2½λ` 及 `PS₁ − PS₂ = ½λ`；p.289 `1/6`、`1/18` 得 `one third`；p.290 `λ = ⅓d`；p.293 题 12 `λ/d = ¼`；p.294 题 24 的两问、题 26 的 `rippler`/`20 megacycles/second`，均经扫描放大核实，照录，不是新增修订。
- p.294 普通题 24–29、FURTHER READING 四条已逐项核对；无缺题、重复题或错误星号。

### 未核范围

- 本轮未重做彩色图版 PDF 325–326（由主会话负责）；未修改共享登记表、章源、图源或位图；未编译、未跑测试/格式化。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.282–294；成书 PDF 页 407–430（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：23 个图位（CeTZ 函数 14 个，其中相对复核前改动 8 个）；图类订正见第十五节。带 * 题 9 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：Fig. 17-8、17-10、17-11（双曲线节线场）、17-19、17-20、17-22、17-23 重画；17-17 改回单列。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
