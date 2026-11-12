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
- 已知模板限制（按 CLAUDE.md 不为统一它改章文件或 `common/`）：目录与部分页眉把节号硬编码成 `2.1` / `2.3` 点号形式；章标题前缀显示为 `2.`。正文节号仍是 `2-1` 形式。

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
