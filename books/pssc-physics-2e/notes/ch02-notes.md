# ch02 录入报告 — 第 2 章 Time and measurement（p.7–12）

录入员：第 2 章录入员（并行第一批）。范围：印刷页 **p.7–p.12**，共 6 页，Part I — The Universe，章 2 开头。
只录这一段，未扩大、未跳页。页码全部取自源码 `// p.N` 标记。

改动文件（仅允许范围内）：
- `books/pssc-physics-2e/chapters/ch02.typ`（新建）
- `books/pssc-physics-2e/notes/ch02-notes.md`（本报告）
- `build/agents/ch02/` 下临时文件：`pages/`、`grid/`、`zoom/`（`zoom*.py`、`main.typ`、`out.pdf`、`c-*.png`）

---

## ① 完成页范围、逐页看图情况

完成 **p.7–p.12**（源码页界：`// p.7`、`// p.8`、`// p.9`、`// p.10`、`// p.11`、`// p.12`）。
6 页**全部**先看了 200 dpi 整页图，再各自做了 400–600 dpi 局部 clip 放大逐字复核（脚本 `zoom.py`…`zoom5.py`，均经 `uv run python`）。

| 页 | 确实看过的图 |
|---|---|
| p.7 | 整页 `p0007.png` + `p0007-grid.png`；`p7-chapter`、`p7-title`、`p7-last`、`z2-p7-left-top`、`z2-p7-left-bottom`、`z3-p7-form`（600dpi） |
| p.8 | 整页 + grid；`z2-p8-left-top`、`z2-p8-right-bottom`、`z2-p8-hairs`（600dpi）、`p8-left-bottom`、`p8-right-top`、`z3-p8-left-mid` |
| p.9 | 整页 + grid；`p9-left`、`p9-right`、`p9-caption` |
| p.10 | 整页 + grid；`p10-cap2`、`p10-cap3`、`p10-right-top`、`p10-right-bottom`、`z2-p10-right-mid`、`z2-p10-cap3-tail`、`z4-p10-cap3-last` |
| p.11 | 整页 + grid；`p11-cap4`、`p11-cap5`、`z2-p11-cap4-tail`、`z2-p11-cap5-tail`、`z4-p11-cap4-last`、`z4-p11-cap5-last`、`z5-p11-cap4-end`、`z5-p11-cap5-end`、`z5-p11-cap4-final` |
| p.12 | 整页 + grid；`p12-left-top`、`p12-left-mid`、`p12-cap6`、`p12-right-top`、`z2-p12-frac`（600dpi）、`z2-p12-right-bottom`、`z3-p12-right-lower`、`z4-p12-s25-open`（600dpi） |

OCR 文字层未用于录入，仅 `render-pages.py` 的页码映射用于定位。

## ② `#unclear` 与 `todofig` 清单

**`#unclear`：无。** 全部文字、数字、公式、图注均经整页 + 放大图确认，无凭猜测补写之处。

**`todofig`：6 个**（本批次不重绘；每个都紧邻写了 `// FIG 图号: 类型、印刷页、图题全文` 注释，图题含出处一律照录）：

| 图号 | 源码页界 | 位置／类型 | 图题出处 | 依据 |
|---|---|---|---|---|
| 2-1 | `// p.9` | 通栏照片：尼亚加拉瀑布 | `(United Press Photo.)` | 整页 p.9 + `p9-caption`；15,000 tons / 1954 / 10,000 / Lake Erie 均放大确认 |
| 2-2 | `// p.10` | 左栏照片：子弹击穿灯泡高速摄影 | `(Courtesy: Harold E. Edgerton.)` | `p10-cap2`；`.30-cal`、`one-millionth`、`rifling` 放大确认 |
| 2-3 | `// p.10` | 左栏照片：蜂鸟高速摄影 | `(From Crawford H. Greenewalt, "Hummingbirds," American Museum of Natural History.)` | `p10-cap3` + `z4-p10-cap3-last`；`1/300,000`、`1/1000`、`60 per second` |
| 2-4 | `// p.11` | 左栏照片：35-mm 电影胶片条（跳水） | 无出处括注 | `z5-p11-cap4-final`；`1/6 second`、结尾 `motion.` |
| 2-5 | `// p.11` | 右栏照片：子弹击穿玩具气球多闪频序列 | `(Courtesy: Harold E. Edgerton.)` | `z5-p11-cap5-end`；`4000 a second`、`3/1000`、`1/1000` |
| 2-6 | `// p.12` | 左栏照片：手持频闪观测盘 | 无出处括注 | `p12-cap6`；`one twelfth of the time of one rotation of the disc.` |

注：`todofig` 的 caption 照录了原书图注**全文（含开头的图号 "2-N"）**，因此模板的 "Fig. 2-N" 框与图题开头 "2-N" 会同时出现；这是为不删节而保留，未擅自删除图号。

## ③ 疑似原书错误（均照录，未改动）

| 页（源码标记） | 原文 | 疑点／依据 |
|---|---|---|
| `// p.7` | 章首页大字 `Time and measurement`（第三词小写 m） | 与页眉 `Chapter 2 · TIME AND MEASUREMENT`、CHAPTERS.md 书签 `Time and Measurement` 大小写不一致；`p7-title` 放大确认为小写 m。按任务"章名以扫描章首页为准"照录，未改成 Title Case |
| `// p.8` | `a hairsbreadth of space between them` | `hairsbreadth` 带 s（通常作 `hairbreadth`）；`z2-p8-hairs` 600dpi 逐字母确认。疑为旧式拼法，照录 |
| `// p.12` | `Frequently, it is not necessary or even desirable, to take each successive flash picture on a separate frame.` | `desirable,` 后逗号在不定式前，略异常；`z2-p12-left-mid` 放大确认原书如此，照录 |
| `// p.12` | `Many motions with which you are familiar …` | 上下文多用 `we`，此处 `you`；`z4-p12-s25-open` 600dpi 确认是 `you`。照录 |
| `// p.12` | `12/4000 = 3/1000 second`、`less than 2/4000 of a second` | 分数未约分（保留分母 4000）；`z2-p12-frac` 600dpi 确认分子 12 / 2、分母 4000。未换算、未"纠正"为 1/2000 |
| `// p.10` | 图注 2-2 `a .30-cal bullet`、`less than one-millionth second` | 无前导零、无 `of a`；`p10-cap2` 确认，属旧式写法，照录 |

以上均**照录、未改动**；多为旧式拼法／排版惯例或人称选择，并非确证的错误，未自行"纠正"。

## ④ 表外写法（TERMINOLOGY.md 未登记，一律照录，未改源码）

- 章首页装饰：右半 `chapter` + 大 `2` + 大字 `Time / and / measurement`（sentence case）。装饰文字（含 `chapter 2`）按任务**未录入正文**；章名仅用大字标题。
- `hairsbreadth`、`.30-cal`、`35-mm.`、`motion-picture`、`4000 a second`（`a` 表 `per`）、`one-millionth`、`one twelfth`。
- 分数两种排版：正文用小字斜分数（`1/50`、`1/250`、`1/1000`、`1/24`、`1/4000`、`12/4000 = 3/1000`、`2/4000`），录入为 Typst 行内数学 `$1 / 50$` 等；图注用普通斜线文本（`1/300,000`、`1/1000`、`1/6`、`3/1000`），照录为文本。均未按 SI 改写、未换算。
- 图注编号以 `2-N` 开头（无 `Fig.`）；正文引用作 `Fig. 2-1`、`Fig. 2-2 and 2-3`、`Fig. 6-18`。编号分隔符一律 `-`，未改成 `·` 或 `.`。
- 出处括注：`(United Press Photo.)`、`(Courtesy: Harold E. Edgerton.)`、`(From Crawford H. Greenewalt, "Hummingbirds," American Museum of Natural History.)`（弯引号录入为直引号 `"`）。
- 原书弯引号 `“ ”`、撇号、em dash `—` 均按英文标点录入。
- 换行断字连字符按 TERMINOLOGY 还原：`impres-sions`→impressions、`tex-ture`→texture、`pull-ing`→pulling、`continu-ally`→continually、`pas-sively`→passively、`en-tirely`→entirely、`remem-ber`→remember、`recog-nize`→recognize、`bal-ances`→balances、`any-thing`→anything、`some-times`→sometimes、`dis-tance`→distance、`can-not`→cannot、`meas-ure`→measure、`tech-nique`→technique 等。
- 斜体强调词用 `*…*` 表达（Typst 渲染为粗体）：`*time*`、`*space*`、`*motion*`、`*matter*`、`*distance*`、`*persistence of vision*`、`*between*`；未逐一强求全部斜体，只标注放大图能确认者。
- 章文件第二行补了 `#import "/common/series.typ": *`（见⑥），属编译所需，不涉及内容改动。

## ⑤ 单章编译结果

- `build/agents/ch02/main.typ` 按任务给定内容建立（`#counter(heading).update(1)`）。
- 命令：`typst compile build/agents/ch02/main.typ build/agents/ch02/out.pdf --root . --font-path fonts --ignore-system-fonts`
  → **EXIT=0，stdout / stderr 均为空，无错误、无警告**。
- 首次编译报 `unknown variable: todofig`（原因见⑥），只改自己的章文件后通过；未改 `common/`、整书 `main.typ` 或其它文件。
- 导出 PNG：`--ppi 80 --pages 1-4` → `c-1…c-4`（为模板生成的封面／版权／目录／空白前置页，非正文）；另补导 `--pages 5-14` → `c-5…c-8`（正文共 4 页），逐页核对。
- 核对结论：逐段比对文字、数字、公式、图占位框编号与图题、出处，与扫描一致。节标题自动编号为 `2-1`…`2-5`（连字符形式，正确）；分数渲染为斜分数；无乱码、缺失、重复、公式错位或重叠。
- 已知模板限制（按 AGENTS.md 不为统一它改章文件或 `common/`）：目录与部分页眉把节号硬编码成 `2.1` / `2.3` 点号形式；章标题前缀显示为 `2.`。正文节号仍是 `2-1` 形式。

## ⑥ 障碍

1. **Typst `#include` 作用域**：`main.typ` 里 `#import "/common/series.typ": *` 的绑定不继承到被 `#include` 的章文件，`#todofig` 报 `unknown variable`。在 `ch02.typ` 第一行 `= 章名` 之后补一行 `#import "/common/series.typ": *` 解决（仅改自己的章文件；未调用 `#show: series`，不会重复应用模板）。这与文档"章文件直接用组件"的描述略有出入，请主会话在整书阶段统一处理。
2. **Git Bash 偶发 `add_item ... failed, errno 1` 挂载错误**（多次出现在命令启动瞬间）：重跑同一命令即恢复，未影响产物。
3. `fonts/` 为空：按 `CLAUDE.local.md` 用 Typst 内置字体，带 `--font-path fonts --ignore-system-fonts` 编译无警告。
4. `--pages 1-4` 导出的是模板前置页，正文从第 5 页起；已补导 `5-8` 完成内容核对。
5. **跨页／跨栏断句（原书版式所致，按物理阅读顺序处理，内容未改）**：
   - `// p.10` 右栏末句 `…the total time elapsed between the` 与 `// p.12` 左栏 `first and last pictures is 12/4000 = 3/1000 second.` 之间隔着 `// p.11` 的整页图版（2-4、2-5），故分成两块，页界用单独行 `// p.11`、`// p.12`。
   - `// p.12` 左栏 `Taking photographs at regular time intervals` 与右栏 `not only allows us …` 原书跨栏成一句，已连成完整一段；`todofig 2-6` 置于该段之前（图的位置微调，属"重现内容不重现版面"，文字未动）。
   - `// p.10` 左栏整栏是两幅照片（2-2、2-3），右栏才是 §2-4 标题与正文；按左栏→右栏顺序，两幅 `todofig` 排在 `== Short Time Intervals; Multiple Flash` 之前。
6. 本批次 6 幅插图一律 `todofig` 占位，未调用 `px-canvas`／cetz／裁剪位图。
7. 本段 `p.7–12` 内**无** `FOR HOME, DESK, AND LAB` 栏目、无带 `*` 的 short problem、无章末 Problems，故未写 `#sidebar` / `#short-problem` / `#exercise`，未编造。

## ⑦ 本段之外还有哪些页未录入

- 章 2 全章为 **p.7–p.21**；本批次只录 **p.7–p.12**。**p.13–p.21 共 9 页未录入**，留给后续批次，未跳页补写、未凭记忆补写。
- 章末 Problems、书末 Answers to Short Problems、Appendix、Index、彩色图版插页（18-A…18-G）等均不在本批次范围，未录。
- 其它章（ch01、ch03–ch34）由并行批次负责，未触碰。

---

# 续录批次（p.13–p.21，第 2 章补齐）

录入员：第 2 章续录员。范围：印刷页 **p.13–p.21**（共 9 页），接续 p.12 末尾断句 "Then, each"，补齐全章（含 §2-6–§2-8、FOR HOME, DESK, AND LAB 与章末问题、FURTHER READING）。
只改 `books/pssc-physics-2e/chapters/ch02.typ`（+283 行、−1 行，唯一"删除"是断句行 `Then, each` 的接续重写，原文未改）与本文件；临时文件在 `build/agents/cont-ch02/`。未改其它文件、未 git。

## ① 完成页范围与逐页看图清单

完成 **p.13–p.21**，源码页界 `/* p.13 */`、`// p.14`、`/* p.15 */`、`/* p.16 */`、`/* p.17 */`、`/* p.18 */`、`// p.19`、`// p.20`、`/* p.21 */`（p.19 页界标在 FOR HOME 第 3 题前；p.17 页界落在 AD 段内，表题前另起一页）。

| 页 | 确实看过的图 |
|---|---|
| p.12（仅核对断句） | 整页 `p0012.png`；右栏末句放大确认 "…turntable. Then, each" |
| p.13 | 整页 `p0013.png`；`p13-l-top`（450/500dpi）、`p13-r-top`、`p13-r-mid`（450dpi）、`p13-cap7`（500dpi，图 2-7 图注） |
| p.14 | 整页 `p0014.png`；`p14-foot`、`p14-foot2`（550dpi，脚注）、`p14-r2`（400dpi） |
| p.15 | 整页 `p0015.png`；`p15-l-top`、`p15-l-bottom`（500dpi，大数与分数）、`p15-r-top`、`p15-r-mid`、`p15-eq`（500dpi，10^(-11+4) 公式） |
| p.16 | 整页 `p0016.png`；`p16-l1`、`p16-l2`、`p16-l3`、`p16-r1`、`p16-r2`（400dpi） |
| p.17 | 整页 `p0017.png`；`p17-tab-l`、`p17-tab-r`（400dpi，TABLE 1 左右两半逐行） |
| p.18 | 整页 `p0018.png`；`p18-head`（500dpi，栏目标题与第 1 题）、`p18-side`、`p18-r-top`、`p18-l-3`、`p18-l-4`（420dpi） |
| p.19 | 整页 `p0019.png`；`p19-l-11`（450dpi）、`p19-r-13`（450dpi）、`p19-r-15b`（500dpi）、`p19-r-15` |
| p.20 | 整页 `p0020.png`；`p20-rc1`、`p20-rc2`、`p20-rc3`、`p20-lc3`（380dpi）、`p20-l-17`（450dpi） |
| p.21 | 整页 `p0021.png`；`p21-top`（500dpi）、`p21-read`（450dpi，FURTHER READING 全部条目） |

OCR 文字层未用于录入；页码映射由 `render-pages.py` 处理。所有数字（1/25、1/40、1/100、1.89、5.59、652,000、86,400、12,000,…,10⁻²² 等）均经 380–550dpi 放大确认。

## ② `#unclear` 与 `todofig` 清单

**`#unclear`：无。** 未凭常识补写。

**`todofig`：4 个**（本批次不重绘；每个紧邻 `// FIG` 注释记录类型、印刷页、图题全文）：

| 图号 | 源码页界 | 类型／位置 | 图题（照录，已去掉图注自带编号前缀） |
|---|---|---|---|
| 2-7 | `/* p.13 */` | 线条图（三幅小图，观察者透过转盘看箭头），p.13 左栏 | The principle of the stroboscope. … What are the limitations of this device? |
| 2-8 | `/* p.18 */` | 线条图（三根立柱＋斜线背景视错觉），p.18 右栏 | For Problem 1. |
| 2-9 | `/* p.19 */` | 线条图（落球计时装置），p.19 右栏 | For Problem 14. |
| 2-10 | `/* p.20 */` | 线条图（光源—狭缝—塑料盘—屏），p.20 左栏 | For Problem 18. |

图 2-9 的装置标注（tube clamp…／phonograph turntable 等）已写入 `// FIG 2-9` 注释，供插图批次使用。

## ③ 疑似原书错误（均照录、未改）

| 页（源码标记） | 原文 | 疑点／依据 |
|---|---|---|
| p.17 TABLE 1 | `10^-3  Time for fly to beat its wings once` | 与 p.10 图 2-3 图注 "rapid motions (60 per second) of a hummingbird's wings" 不属同一对象；表把"fly"振翅一次记为 10⁻³ s（≈1000 次/秒），与常识及本书他处不符，疑为原表数值或对象有误。照录，未改 |
| p.14 脚注 | `A "minute" is a tiny part of an hour: 1/60 of a minute is a kind of minute of a minute.` | 字面略拗口（"1/60 of a minute" 才是 second minute 的来源）；550dpi 确认原书如此，非 OCR。照录 |
| p.20 第 28 题 | `(b) 6000/.012`、`(c) (.703 × .014)/280,000` | 小数无前导零（`.012`、`.703`、`.014`），旧式排版；照录 |
| p.19 第 2 题 | `an interval of 1/2, 1, or 3 minutes` | 间隔序列（½、1、3）非等差，但放大确认原书如此；照录 |

## ④ 表外写法（一律照录）

- `stop watch`（两词）、`every one`（两词）、`record-player`、`multiple-exposure`、`one-slit`、`12-slot`、`back-and-forth`、`power-of-ten`、`mi/hr`、`rpm`、`.30 caliber`、`A.D. 1`、`. . .`（空格点列）。
- 分数：正文/题目用斜分数录入为 `$1 / 3$`、`$1 / 25$`、`$1 / 40$`、`$1 / 100$`、`$1 / 2$`；10 的负指数用 `$10^-3$` 等；`1/10,000`、`1/100,000,000,000` 因含千分位逗号，按文本照录（避免 Typst 数学在逗号后加空格）。
- 原书斜体用 `_…_`（本批次新写部分）；第一批本文件用 `*…*`，TERMINOLOGY 待定表已记录，未批量改动旧行。
- 引号统一用直引号 `"`，em dash 用 `—`。

## ⑤ 单章编译与核对

- `build/agents/cont-ch02/main.typ`（给定四行）→ `typst compile ... --root . --font-path fonts --ignore-system-fonts`
  → **EXIT=0，stdout/stderr 均为空，无错误、无警告**。总 22 页（模板前置 4 页 + 正文 18 页）。
- 导出 `--ppi 80 --pages 5-22` → `c-5…c-22`，逐页与原书 p.13–21 核对文字、数字、公式、图题与出处，未发现录入差异。
- 版式处理（"重现内容不重现版面"）：
  1. **图 2-7** 在原书插在段落中间；为不拆散 "Then, each … time that …" 一句，置于该整段之后。
  2. **TABLE 1** 原书插在 AD 段（"To go back … still further …"）中间；为避免拆句，先把 AD 段完整连起来（`To go back/* p.17 */ still further`），表放在该段之后、AE 段之前；表前加 `#pagebreak(weak: true)`，使 42 行表从页顶开始（此前只余 1 行在页底）。表按单栏 2 列（10¹⁸→10⁻²³ 降序）排，保留原表全部行、空档行与三行表题。
  3. **FOR HOME, DESK, AND LAB**：整段（题 1–32）放入一个 `#sidebar`，跨 4 个数字页；带 `*` 的题（5–9、15、16、22、25、26、32）用 `#short-problem("2-4"/"2-5"/"2-7"/"2-8")`，节号按题后 `(Section N.)` 换算成 `2-N`。**本批未用 `#exercise("2")`**：原书没有独立的 "Problems" 标题，章末问题就是该栏目的编号 1–32（正文 p.16 亦称 "Problems 25-31 at the end of this chapter"），另起 `Problems — Chapter 2` 会增添原书没有的标题。
  4. **FURTHER READING** 按 ch01 先例用 `=== FURTHER READING` + 独立书目段（作者全大写、书名斜体照录）。
  5. p.14 原书脚注（"minute"／"second minute"）用 `#set footnote(numbering: "*")` + `#footnote[…]`（与 ch06 处理一致）。
- 页眉仍显示模板硬编码的 `2.3`／`2.8` 与 `Chapter 2.`（已知模板限制，未改章文件或 `common/`）。

## ⑥ 障碍／说明

1. 原书 p.19 是 FOR HOME 栏目的续页（页眉仍为 "FOR HOME, DESK, AND LAB"），p.20 起页眉恢复正常但编号继续 17–32，中间无分隔标题；按连续题号 1–32 录入，未虚构 "Problems" 分界。
2. 本文件 p.9–p.12 原有大图（2-4、2-5 高 20cm）导致数字版对应页出现较多空白（图独占页），属既有的图高设置，未改。
3. `typst` 编译时偶发 Git Bash 挂载错误（`add_item … errno 1`），重跑即恢复；不影响产物。
4. 本批次未新绘任何图；2-7、2-8、2-9、2-10 留给插图批次。

## ⑦ 页范围完成情况

- 章 2 全章 **p.7–p.21 已全部录入**（本批 p.13–21 补齐）。
- 未录：书末 Answers to Short Problems 中本章 §2-4/2-5/2-7/2-8 的对应答案（属 back matter 批次），未编造答案。

## 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.7–21，扫描路径 `build/agents/ch02-proof/scan/p0007.png`–`p0021.png`，另查看 600 dpi 局部证据；与当前 `chapters/ch02.typ` 对照。
- 发现 6 处录入差异：p.16 `10^8` 应为 `10^9`；p.19 第 11 题漏 `Why?`；p.11 Fig. 2-4 的 `35-mm.` 多录句点；p.14 `every one` 应按断字还原为 `everyone`；p.15 三行科学记数法例句末漏句点；p.16 加法例句末漏句点。
- 发现 Fig. 2-8 内容性重绘错误：扫描三根柱子实际等高、仅竖向错位；当前 CeTZ 三柱高度递增，改变第 1 题的测量判断语义，待按扫描修订。
- 其余正文、表格、数字/单位、图号图题/出处/正文引用、题 1–32、星号题与答案编号对应、跨页衔接未发现问题。本轮只核对内容，版面后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.7–21；成书 PDF 页 23–42（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：10 个图位（CeTZ 函数 4 个，其中相对复核前改动 4 个）；图类订正见第十五节。带 * 题 11 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：p.7 漏逗号；强调：time/space/motion/matter/distance/persistence of vision 粗体改斜体。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
