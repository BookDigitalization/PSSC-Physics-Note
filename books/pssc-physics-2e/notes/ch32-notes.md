# ch32 录入笔记 —— 第一批（前半）

录入员：ch32 录入员（前半）
日期：2026-11-16
状态：p.594–603 已录入并编译通过；p.604–611 未录入，留给后续批次。

## 1. 完成页范围与逐页看图清单

- 范围：第 32 章 Exploring the Atom，印刷页 **p.594–603**（Part IV；p.593 是 ch31 末页，p.604 起未录入）。
- 改动文件：新建 `books/pssc-physics-2e/chapters/ch32.typ`、本笔记；临时文件在 `build/agents/new-ch32a/`（main.typ、渲染页、放大图、编译 PNG）。未 git。
- 逐页看图清单（全部真实看过）：
  - p.594 章首页（左半装饰大章号/章名，右半引言两段 + 第三段首行）
  - p.595（Fig. 32-1、§32-1 起始）
  - p.596（三个分式公式、Fig. 32-2 底部跨栏）
  - p.597（Fig. 32-3）
  - p.598（Fig. 32-4、Fig. 32-5）
  - p.599（Fig. 32-6、Fig. 32-7 底部跨栏）
  - p.600（Fig. 32-8、栏目框 CONIC SECTIONS AND INVERSE-SQUARE FORCE FIELDS 全框含 Fig. 32-9）
  - p.601（Fig. 32-11、Fig. 32-10 底部跨栏、§32-3 起始）
  - p.602（Fig. 32-12、Fig. 32-13）
  - p.603（Fig. 32-14、Fig. 32-15）
- 另做局部放大核对：p.596 三个公式区（指数正负号、16 × 10⁻³⁰、2.5 × 10⁻¹⁰）；p.595 "Section 30-8" 与 "1.6 × 10⁷ meters per second"；p.597 左栏末句 "In 1911 Rutherford invented an atomic model which incorporated …"（放大 450 dpi 确认是 which，不是 in which）。

## 2. #unclear / 不确定处

- 无 `#unclear`。全部文字均能看清确认。

## 3. #todofig 清单（15 处，全部待插图批次）

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 32-1 | 线条图（干草捆与子弹路径） | p.595 左栏上部 |
| 32-2 | 照片（散射实验装置） | p.596 底部跨栏 |
| 32-3 | 照片（云室径迹，142° 折返） | p.597 右栏上部 |
| 32-4 | 线条图（卢瑟福氢原子模型） | p.598 左栏上部 |
| 32-5 | 半色调印刷图（计算轨迹） | p.598 左栏中部 |
| 32-6 | 立体线描图（势能山，标 h = k/r） | p.599 右栏上部 |
| 32-7 | 照片（山模型球路径） | p.599 底部跨栏 |
| 32-8 | 线条图（b、θ 示意） | p.600 右栏上部 |
| 32-9 | 线条图（圆锥截线，栏目框内） | p.600 栏目框内右栏 |
| 32-10 | 照片（山模型多路径） | p.601 底部跨栏 |
| 32-11 | 坐标图（b vs θ，0°–180°） | p.601 右栏上部 |
| 32-12 | 线条图（b 减小 θ 增大） | p.602 左栏下部 |
| 32-13 | 线条图（球面帽 145°/75°/5°） | p.602 右栏 |
| 32-14 | 线条图（均匀喷洒靶区） | p.603 右栏上部 |
| 32-15 | 坐标图（N_θ vs θ，含小角度放大插图） | p.603 右栏 |

Fig. 32-16 在 p.604 起，不在本批。

## 4. 疑似原书错误

- 未发现。p.597 "an atomic model which incorporated" 语法正常（首次整页看图误读为 "in which"，450 dpi 放大确认为 which，照录）。

## 5. 新发现的表外写法

- 无新词条。沿用既有惯例：章首 small caps 首词全大写（同 ch17）；原书斜体用 `_…_`（increase、decreases、期刊名 Proceedings of the Royal Society）；图注编号前缀已去掉（`fig`/`todofig` 自动加 Fig. N-M）；公式中指数后接单位串用 `thin` 空格（同 ch05：`10^(-3) thin "kg/m"^2`）。
- 版式说明：p.600 的栏目框在原书占该页下部并跨双栏，框内文字流里含 Fig. 32-9；录入为 `#sidebar` 内嵌 `#todofig("32-9")`，编译正常（框跨了数字版两页，属正常重排）。
- p.600→601 页界落在 "The angle θ be-/tween" 一词中间，断字还原后在词界放行内注释 `The angle $theta$/* p.601 */ between…`。

## 6. 单章编译结果

- `typst compile build/agents/new-ch32a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（两次全空输出）。
- 输出 11 页（模板 front matter 4 页 + 正文 7 页）；导出 c-5…c-11 PNG 逐页核对：章标题、三个分式公式、单位空格、栏目框、15 个 todofig、正文结束句均与原书一致。

## 7. 障碍

- 无。渲染、放大、编译一次通过（本轮未遇 Git Bash add_item 崩溃）。

## 8. 停点（下一批接续）

- 本批正文止于 p.603 左栏末：`…This curve shown in Fig. 32-16 is different from the curve that results from a Coulomb force, so different that we`
- **下一批从 p.604 顶部接续，句子后半**（p.604 首行应接 "we" 之后的内容，接续时先看 p.604 图确认开头几个词，再把 `so different that we` 后续写进 §32-3 末段；Fig. 32-16 占位也属下一批）。

---

# ch32 续录批次（p.604–611）—— 收尾

录入员：ch32 续录员（收尾）
日期：2026-11-16
状态：p.604–611 已录入；第 32 章 p.594–611 全章完成，单章编译无错误无警告。

## 1. 完成页范围与逐页看图清单

- 范围：印刷页 **p.604–611**（含 §32-3 末段、§32-4 More Information from Scattering、§32-5 Troubles、章末 FOR HOME DESK AND LAB 第 1–28 题、FURTHER READING、p.611 肖像页）。
- 改动文件：`books/pssc-physics-2e/chapters/ch32.typ`（仅在末尾追加，153 行 → 386 行）、本笔记（追加本节）；临时文件在 `build/agents/cont-ch32/`（crop.py、渲染页、放大图）与 `build/agents/new-ch32a/`（main.typ、out.pdf、check-*.png、fix-16.png）。未 git，未改其它文件。
- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" 603-611 --dpi 200 --out build/agents/cont-ch32/pages`（Git Bash 报 `add_item` 崩溃，按 `pitfalls.md` 改用 PowerShell 执行，正常）。
- 逐页看图清单（p0603…p0611 全部实际 ViewImage 看过）：
  - p0603（只核断点：左栏末确为 `…so different that we`）
  - p0604（Fig. 32-16 图与图题、左栏续文、右栏"能量依赖性"两段）
  - p0605（Fig. 32-17、§32-4 起始、右栏 Chadwick 数据、Fig. 32-18）
  - p0606（§32-4 公式组、§32-5 Troubles 起始）
  - p0607（§32-5 续文至章正文结束）
  - p0608（FOR HOME, DESK, AND LAB 第 1–15 题）
  - p0609（第 15(b)(c)–28 题、第 20 题数据表、Fig. 32-19/32-20）
  - p0610（第 25(a)–28 题、FURTHER READING 全部 8 条）
  - p0611（五幅肖像及人名题注、五段传记文字、照片致谢行）
- 局部放大（经 `uv run` + PyMuPDF clip，脚本 `build/agents/cont-ch32/crop.py`）：p.604 右栏两处长句、p.604 左栏 Fig. 32-16 图题、p.605 双栏数字与图题、p.606 公式组（500 dpi）、p.607 左栏时间数值、p.608 第 1/13/14/15 题、p.609 表格与第 21 题、p.610 书目作者名、p.611 传记与致谢行。

## 2. 页界与断点衔接

- **p.603→604**（段中）：`…so different that we/* p.604 */ clearly cannot get it to agree with the experimental results of Geiger and Marsden.` 行内拼接，不断行；续文以 p.604 扫描为准。
- p.604 首段之后补建 Fig. 32-16 占位（见 §4）。
- **p.605→606**（段中）：`…it can be measured by other/* p.606 */ methods as well as by alpha-particle scattering.`
- **p.606→607**（段中）：`…the electromagnetic waves drain away energy. So,/* p.607 */ like an earth satellite…`
- p.607→608：正文完整句结束，`// p.608` 起 sidebar。
- **p.608→609**（题 15 的 (a)/(b) 之间）：`(Assume … Why?)/* p.609 */` 行内标注，随后 (b) 另起段。
- **p.609→610**（题 25 题干与 (a) 之间）：`…same as it was before./* p.610 */`
- p.610→611：`// p.611` 起肖像页。
- 源码末尾旧停点注释已随续写删除（原末行即断点句，无残留注释）。

## 3. #unclear 清单

- 无 `#unclear`。全部文字经整页图 + 高分辨率放大确认。
- 易误读处已放大复核并照录：p.605 数字 `29.3, 46.3, and 77.4 ± 11%`；p.606 `joule-m`、`(elem. ch.)²`、`½mv² = 8.5 × 10⁻¹³ joule`、`r₀ = 4.2 × 10⁻¹⁴ meter`；p.607 `only stretched the time`、`10⁻¹⁷ sec`、`2 × 10⁻¹¹ sec`；p.608 第 1 题 (c)/(d) 归属、第 13 题圆孔 `5 cm in radius`（非 diameter）、第 15 题 `curve of b vs. θ`；p.609 第 21(b) 题 `10⁻¹⁴ m?`（问号，非上标 ²）、表格数据；p.610 作者 `ANDRADE, E. N. DA C.`、`ROMER, ALFRED`；p.611 `was predicted in 1923`（非 discovered）、`to understanding the structure of atoms`、`Louis de Broglie (1892– )`（括号中留空）。

## 4. #todofig 清单（本批新增 5 处）

| 图号 | 类型 | 印刷页 | 位置 |
|---|---|---|---|
| 32-16 | 坐标图（N_θ vs θ，实线/虚线两曲线，θ=120° 对齐） | p.604 左栏顶部 | §32-3 末段断点句之后 |
| 32-17 | 照片（金箔/银箔散射装置对照） | p.605 左栏顶部 | `// p.605` 之后、§32-4 标题之前 |
| 32-18 | 半色调印刷图（Z₁/Z₂ 核偏折对照） | p.605 右栏底部 | §32-4 正文之后 |
| 32-19 | 线条图（圆孔与圆锥，For Problem 13） | p.609 左栏 | 缩进并入第 13 题列表项 |
| 32-20 | 线条图（截顶圆锥，For Problem 14） | p.609 左栏 | 缩进并入第 14 题列表项 |

均按 `#todofig("32-N")[图题全文照录]` + 紧邻 `// FIG 32-N: 类型、印刷页、图题全文` 注释；已有 32-1…32-15 未动。**说明**：按 `pitfalls.md`，32-19/32-20 缩进并入所属列表项，避免 sidebar 有序列表编号重启（已编译确认 1–28 连续）。

**p.611 肖像处理（需负责人知悉）**：该页五幅肖像（Arthur H. Compton、Max Planck、Albert Einstein、Louis de Broglie、Niels Bohr）在原书**没有 Fig. 编号**，仅以人名作题注，底部另有致谢行。为避免编造图号，未用 `#todofig("32-N")`，改用无编号 `#plainfig` 占位，并在源码写 `// TODO FIG (unnumbered): …` 注释供 `just todo` 追踪（5 条）。图题（人名与致谢全文）已照录。若负责人希望统一纳入 `todofig` 编号体系，请明示起始图号。

## 5. 疑似原书错误（均照录，未改）

- p.606：`…and then retrace their path backward. See Section 32-2.)` —— 括号不配对（疑应为 `(See Section 32-2.)`），照原书。
- p.607：`Thus, hydrogen is made to glow, for example, by an electric discharge should emit a continuous spectrum of light.` —— 语法别扭（疑漏字），照原书。
- p.605：Chadwick 数据 `77.4 ± 11%` 的公差写法照原书，未作换算。
- p.611：`Louis de Broglie (1892– )` 卒年留空，照原书（1967 版时仍在世）。

## 6. 新发现的表外写法

- 无新词条。沿用既有惯例：原书斜体用 `_…_`（§32-4 的 _atomic number_、p.604 的 _inside_、FURTHER READING 书名）；负指数一律 `$10^(-N)$`；数字与单位串间 `thin` 空格（`$10^(-26) thin "joule-m"$`）；`#table` 表头用 `#emph[...]`。
- 表格：第 20 题 `#table`（`rowspan`/`colspan` 双行表头 + 5 行数据），编译校验数据对齐无误。
- 章末无独立 "Problems" 标题，全部题目在 FOR HOME 栏目内，故统一并入 `#sidebar`，未用 `#exercise("32")`；带 * 的共 11 题（4、5、6、9、10、11、12、17、18、19、28）用 `#short-problem("32-N")`（节号按题末 `(Section N.)`）。

## 7. 单章编译结果

- `typst compile build/agents/new-ch32a/main.typ build/agents/new-ch32a/out.pdf --root . --font-path fonts --ignore-system-fonts`：**退出码 0，标准输出/错误均为空**（无错误、无警告）。
- 输出 18 页（模板 front matter 4 页 + 正文 14 页）。导出 `check-5…check-18.png` 逐页核对。
- 核对中发现并修正两处排版问题：① 第 20 题表格双行表头多写一个 `[]` 占位单元格导致列错位——删除后 30°/60°/90°/120°/150° 三组数据对齐正确；② 第 15 题 (a)/(b) 因行内页界注释吞掉换行而粘连——加空行分段后正常。重编译并复核 `fix-16.png` 确认。
- 复核要点：跨页句 `so different that we clearly cannot get it to agree…` 连贯无多余空格；Fig. 32-16 图题含 `θ = 120°` 与 `No adjustment will make them fit together.` 完整；§32-4 五个公式渲染正确；sidebar 题号 1–28 连续；书目 8 条齐全；p.611 五幅肖像占位与致谢行齐全。

## 8. 障碍

- Git Bash 首条 `wc -l` 命令报 `add_item` 崩溃（与 `pitfalls.md` 记载一致），改用 PowerShell 后所有渲染、编译、文件操作正常；文件内容未受影响。
- 第 32 章印刷页 p.594–611 已全部录入，本批之外无未录入页。
