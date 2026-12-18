# REVISIONS — PSSC Physics, Second Edition（数字重排版）

> **现行状态说明（2026-11-25）**：本文件按批次追加，较早各节里的「待办」「待确认」「待修订」是**当时**的状态，不随后续批次改写。现行状态以第十三至十六节（Part I–IV 复核、数字/图类订正、版面订正）、以及第十六节下「四」至「十」各小节的处理记录为准；插图占位 `#todofig` 已全部清零。


> 相对原书的全部改动。**先登记，再改源码**。页码一律从源码 `/* p.N */` / `// p.N` 标记取，不要估。
> 第一批正文逐章核对明细见 `notes/ch01-notes.md` … `notes/ch06-notes.md`；
> 插图批次明细见 `notes/ch01-figures-notes.md` … `notes/ch06-figures-notes.md`。

## 一、已订正（原书错误，经项目负责人确认）

| 印刷页 | 位置 | 原书 | 数字版 | 依据 |
|---|---|---|---|---|
| — | — | — | — | 第一批与插图批次均未发现需订正之处，疑似原书问题一律照录（见第三节） |

## 二、文字还原与用词处理

批量还原／替换的范围与计数；处理方式见 `common/TERMINOLOGY.md`。

| 印刷页范围 | 处理 | 计数 | 依据 |
|---|---|---|---|
| p.2–87（ch01–ch06 已录段） | 断字连字符还原（含跨页、跨栏）、OCR 伪影按扫描还原、页眉页脚删除 | 6 章 | `common/TERMINOLOGY.md`「已定：还原」 |
| p.2 / p.7 / p.22 / p.40 / p.54 / p.82 | **章标题大小写按原书目录统一**：章首页大字装饰是艺术字大小写（如 `An introduction to physics`），数字版统一采用 Contents（PDF 17–21）的 Title Case。属版式还原，不改措辞 | 6 | 扫描目录、`CHAPTERS.md` |
| p.9–12（图 2-1…2-6） | 原书图注以 `2-N ` 编号开头；数字版由 `#fig` 统一输出 `Fig. 2-N`，故去掉 caption 里的编号前缀，其余文字（含出处）逐字照录 | 6 | 扫描图注、`common/series.typ` |
| 全册插图 | 图号统一由 `#fig` / `#plate` 组件呈现；照片保留灰度层次不做二值化；线条图 CeTZ 矢量重绘 | 46 | `.claude/skills/digitize-book/figures.md` |
| 全册 | 节号分隔符由模板默认 `2.3` 改为原书 `2-3`；行间公式不编号；`===` 小标题不编号、不进目录与书签 | — | `common/series.typ`、`AGENTS.md` |
| 全册 | 负指数源码写法统一为 `$10^(-N)$` 括号形式（`$10^-N$` 在 Typst 0.15.1 渲染成负号单独上标，内容不变） | 94 | `pitfalls.md`、第三批提交 |
| p.201 | Fig. 12-3 图注：原书编号印作 `2-3`（放大两次确认），数字版按图序取 `12-3` | 1 | `notes/ch12-notes.md` |
| p.146 | §8-14 跨页断句：p.145 末 `In a sheet of aluminum the` / p.146 起 `crystal structure…`，用行内 `/* p.146 */` 拼接，不补字 | 1 | 页界标记规则 |
| p.153 | 无编号 "stretched formula" 结构式：不编造图号，仅以 `// FIG` 注释登记，留插图批次处理 | 1 | 忠实原则、`notes/ch08-notes.md` |
| p.278 / p.279 | FOR HOME 第 7 题断词 `originat-`：第五批标 `/* p.279 */` 作停点，第六批按 `TERMINOLOGY.md`「已定：还原」拼为 `originating`，行内标记保留在拼接处、不断行 | 1 | 页界标记规则、`notes/ch16-notes.md` |
| 项目文档（非原书内容） | 彩色图版编号范围由 `18-A…18-G` 订正为 `18-A…18-H`：PDF 326 扫描核实该页除 18-G 外另有 **18-H**（"Formation of a white light diffraction pattern…"）及说明 "How a Colored Diffraction Pattern Is Formed by White Light"；同步订正 `AGENTS.md` / `CHAPTERS.md` / `CHECKLIST.md` / `render-pages.py` | 4 处 | PDF 326 扫描（主会话复核）、`notes/ch18-notes.md` |

## 三、存疑照录

| 印刷页 | 位置 | 原文 | 疑点 | 处理 |
|---|---|---|---|---|
| p.3 | Fig. 1-1 出处 | `by Dr. B. Jones` | 出处写法与常见格式不同 | 照录 |
| p.6 | FURTHER READING, BITTER 条 | `1959:` | 相邻 ANDRADE 条同类位置用句点，标点不一致 | 照录 |
| p.7 | 章首页装饰 | `Time and measurement` | 小写 m，与页眉／目录不一致（章标题已按目录统一，装饰文字不录入） | 装饰不录入 |
| p.8 | §2-1 | `hairsbreadth` | 少见拼法 | 照录 |
| p.10 | §2-4 | `.30-cal`、`one-millionth second` | 旧式写法 | 照录 |
| p.12 | §2-5 | `desirable, to take`；`12/4000 = 3/1000`、`2/4000` 未约分 | 逗号位置与分数未约分 | 照录 |
| p.24 | Fig. 3-1 | 三个数值后的单位字符 | 形似手写 `m` / `3`，依正文 AC=60 m、DC=2 m、DE=6 m 判为 `m` | 照录，待核 |
| p.25 | Fig. 3-2 | `direction 2` | 原书斜写，pdftotext 拆字不可搜；改为水平排布，文字照录 | 版式调整，内容照录 |
| p.41 | Fig. 4-1 图题 | `steeper? or less steep?` | 问号后小写 | 照录 |
| p.43 | Fig. 4-3 图题 | 括号后无逗号 | 标点 | 照录 |
| p.45 | §4-3 | `Combining … 1/A we find that` | 缺逗号（600 dpi 确认） | 照录 |
| p.137 | §8-9 除式 | `.89 gram`（无前导 0，正文作 0.89 gram） | 旧式排印 | 照录并加数字版注 |
| p.141 | §8-10 节标题 | 原书漏印章号印作 `-10`（页眉为 8-10） | 数字版节号自动生成为 8-10，自然呈现正确编号 | 版式还原 |
| p.188 | 图 11-2(a) 等 | 图注子图号 `11-2a` 与正文引用 `Fig. 11-2(a)` 两种形式并存 | 原书自身混用 | 照录，TERMINOLOGY 待定 |
| p.55 | §5-2 | `t = 4.2 sec, and` | 行文略松 | 照录 |
| p.57 / p.58 | Fig. 5-4 / Fig. 5-6 纵轴 | `m/sec` 与 `cm/sec` | 两图单位不同，各自照录，未统一 | 照录 |
| p.58 | Fig. 5-6 | +3 台阶横跨 t=2→4（约 2 s） | 第一批 200 dpi 曾疑"约 1 s"；插图批次经 500–700 dpi 放大复核为 2 s，与正文 `(+3 cm/sec)(2 sec)` 一致 | **疑点撤销，照录原图** |
| p.84 | Fig. 6-3 (a)(b) | A→B 竖直箭头左侧标注 | 放大至 900 dpi 仍形为「数字 1 + 横置小半箭头」，无法确认为 `$arrow(bold(r))$` | 黄底 `#unclear[1 ?]` 标出，登记待人工确认 |
| p.86 | §6-3 | `a⃗ = b⃗ + ?.` | 问号后有句点（放大确认） | 照录 |
| p.279 / p.281 | Fig. 16-22 / 16-26 图注 | 编号印作 `6-22` / `6-26` | 首位 `1` 缺失，仅存细竖线（印痕／扫描），非原书编号 | 照录，`// FIG` 注释登记 |
| p.295 | 章首页装饰 | `Light waves` | 小写 w，与目录 Title Case 不一致（章标题按目录取 `Light Waves`） | 装饰不录入 |
| p.300 | TABLE 1 | 波长单位作普通 `A` 而非 `Å` | 原书排印 | 照录 |
| p.319 / p.327 | 图号 `9-2`、节标题 `9-6` / `-1` | 首位 `1` 疑漏印或扫描左缘裁切 | 页眉作 19-N，数字版节号自动生成 19-N | 照录并注释登记 |
| p.324 | §19-5 | `under influence of` | 缺冠词 the | 照录 |
| p.326 | §19-6 | `m as FΔt/Δv` | 与常见 `FΔt = mΔv` 写法不同 | 照录 |
| p.359 / p.363 / p.367 | 图号 `-3a`、节号 `I-5`、图号 `1-12` | 扫描左缘裁切缺首字符 | 据同页完整编号还原为 21-3a / 21-5 / 21-12 | 照录并注释登记 |
| p.367 | Table 1 | 仅 Mercury 行带 `×10⁻⁶` / `×10¹⁸`，其余行只有数值 | 原书如此 | 逐格照录，未补写指数 |
| p.356 | §20 习题 9(a) | `will stone and ball meet` | 缺冠词 the | 照录 |
| p.357 | §20 习题 36 | 带撇/不带撇点号混用 | 原书体例不一 | 照录，未统一 |
| p.410 / p.412 | §23 | `ΔE_K(tot)` 与 `ΔE_K(total)` | 同一记号两种写法并存 | 照录 |
| p.389 / p.390 | Fig. 22-14 图注、Fig. 22-12(c) | `is located from` 措辞；(c) 面板 ½ 标注 | 放大确认后照录 | 照录，`notes/ch22-notes.md` |
| p.316 / p.317 | Part III 扉页 | 扉页实际跨两页：p.316 为 `part III` 装饰页，p.317 为 `Mechanics` 标题 + 弹跳球频闪照片及说明文字 | 权威表原记扉页单页 p.317；ch18 正文实际止于 p.314，p.315 空白 | 装饰与照片说明按既有 `#part` 口径不录入；经主会话扫描核实并登记 |
| p.394 / p.398 / p.400 附近 | Fig. 22-20b / 22-23 / 22-27 图注 | 子图号印作 `20b`、图号印作 `-23` / `-27`（首位缺字符，同 p.141 / p.319 型） | 数字版按图序取 22-20b / 22-23 / 22-27；22-21 图注无编号、按正文引用还原 | 照录并注释登记 |
| p.415 | §23-9 | `as Fig. 22-8 shows` | 按上下文应为 Fig. 23-8（原书图号疑误印） | 照录并加注，待负责人定夺 |
| p.416 | §23-9 | `W_b = F_(b x) x ....` | 式末 4 点（600 dpi 确认） | 照录 |
| p.433 | §24-4 脚注 | `More accurately. his standard is 746 joules/sec` | 句点疑为逗号误印 | 照录，待负责人定夺 |
| p.429 | Fig. 24-9 / 24-10 | 图序上下颠倒：页面上部为 24-10、下部为 24-9 | 原书版式 | 照录 |
| p.445–446 / p.448 / p.452 | §25 | v̄ 横线与普通 v 混用；v⊥ 与图题 v∥ 记号不呼应；V⃗′ 未定义即与 V⃗_c 画等号 | 原书记号不一致 | 照录 |
| p.491 / p.493 | §27 | 框内 `below you: and`（冒号接 and）；`Fig. 27-16 and 27-17`（无 Figs.）；`under gravitation alone` | 原书排印 | 照录 |
| p.457–458 | §25 习题 13(a)、11 | 题 13(a) 体积印作 `2.4 × 10⁻² m³`（题 12 同为 1 摩尔印 2.24，疑 2.24 之误）；题 11 两处分数均为 1/3（420 dpi 确认非 2/3）；题 11(b) 印 `0.6025 × 10²⁴`（与正文 6.02 × 10²³ 写法不同、数值等价） | 数值／写法存疑 | 照录，待负责人定夺；〔2026-11-25 复核：放大 600/1000 dpi 与主会话复看，扫描为 ⅖ 与 ⅗，本条「确认 1/3」结论错误；已于第十四节更正（源码改为 ⅖、⅗）〕 |
| p.513 | Fig. 28-9b 图注 | 图号印作 `8-9b`（"2" 漏印，400 dpi 确认） | 按图序取 28-9b | 照录并注释登记 |
| p.496 | Fig. 27-20 / 27-21 | 正文引用但第九批续录 agent 未建占位 | 非原书问题，属录入遗漏；主会话依据 notes 登记的图题全文与 p.496 扫描补建两处 `#todofig`（ch27 编译复核通过） | **录入遗漏已补**，源码注释注明 |
| p.530 / p.532 / p.536 | §29 | `l_2` 后缺逗号；"the plates discharging" 独立主格；脚注 measurements 后无逗号 | 原书排印 | 照录；〔2026-11-25：p.532 一项已被第十三节推翻（扫描为 `dis-/charge;`，源码已改）；p.530、p.536 两项不变〕 |
| p.461 / p.462 | Part IV 扉页 | p.461 空白页、p.462 为 `part IV` 装饰扉页，扉页跨 p.462–463 两页 | 与 Part III（p.316–317）模式一致；ch25 正文实际止于 p.460 | 装饰不录入，经主会话扫描核实 |
| p.521 / p.527 | Fig. 28-13 / 28-18 图注 | 图号印作 `8-13` / `8-18`（"2" 漏印，450 dpi 确认；本章与前批 8-9b 共 3 处同型） | 按图序取 28-13 / 28-18 | 照录并注释登记 |
| p.520 / p.523 | §28 | $U_E$（大写）与 $U_e$（小写）前后不一致 | 原书记号不一致 | 照录 |
| p.523 | §28 | "this estimate is about 6 electron volts"——按前文 2.3×10⁻¹⁸ / 1.6×10⁻¹⁹ 应约 14 eV | 疑原书数字瑕疵 | 照录，待负责人定夺 |
| p.541 / p.543 | §29 图注 | p.541 图题无图号前缀（正文引 Fig. 29-17）；p.543 图 29-20 图题印作 `·20`（"29-" 缺失） | 原书排印 | 照录并注释登记 |
| p.548 / p.553 | §30 | "Using neutrons as the compass needles"；palm of your hand 分号重复句 | 原书表述 | 照录 |
| p.620 | §33 | "from one material to another" 后有孤立剑号状残迹，p.620–622 页底均无对应 † 脚注正文 | 判为原书印刷残留 | 照录，待负责人确认 |
| p.561 | §30 Fig. 30-22/23 | 图号扫描字形近 `40-22/40-23` | 按正文与章号取 30-22/30-23 | 照录并注释登记 |
| p.585 / §31 习题 | §31 | K/k 大小写混用；`irasers`；第 16 题 `40 newtons/amp-m`（单位写法） | 原书排印 | 照录 |
| p.606 / p.607 / p.611 | §32 | `See Section 32-2.)` 括号不配对；"hydrogen is made to glow … should emit" 语法别扭；`Louis de Broglie (1892– )` 卒年留空 | 原书排印 | 照录；〔2026-11-25：已被第十三节推翻——括号不配对是漏录 `(They`，`hydrogen is made to glow` 实为 `hydrogen gas made to glow`，均为录入错误，源码已改；`Louis de Broglie (1892– )` 仍照录〕 |
| p.626/630/632×2/634/635/636/637 | §33 习题 | 8 处疑似原书错误（详见 notes/ch33-notes.md 续录小节） | 原书排印 | 照录；〔2026-11-25：多数已被第十三节推翻——扫描并无这些错，系录入错误，源码已按扫描改〕 |
| p.646 | §34 | `physicist and chemist` 原书用单数 | 原书表述 | 照录 |
| p.611 | §32 肖像页 | 五幅科学家肖像无图号，仅以人名作题注 | 避免编造图号，不新建编号占位 | 2026-11-23 主会话改为真实灰度位图（`fig32-portrait-*.png`），保留无编号 `#plainfig` + 人名题注；致谢行照录原书，清除 "illustration pending redraw" 提示框 |
| p.676 | Index | `*Sines of angles*, 225` 后漏一条 `*Single and double slits*, 305`（录入 agent 400 超时中断） | 非原书问题，续录员看图发现并报告 | 主会话补入索引块末尾 `]` 之前，字母序正确 |
| p.679–686 | Answers | 335 条答案与正文 `#short-problem` 编号差异：ch6 答案多 3 条（#23/#27/#28 正文无标记）、ch9 正文多 4 条无答案、ch33 正文多 1 条 | 照录不修改，待负责人定夺 | 详见 notes/answers-notes.md |
| p.679–686 | Answers | 4 处疑似原书排印：`C₂H₈`（疑 C₃H₈）、`4200 A`、ch28/ch31 形似 `&` 的花体 E、ch22 "about a degree" | 原书排印 | 照录 |
| p.652–659 | §34 习题 | 8 处疑似原书错误（拗口句、省略写法、cgs 单位等，详见 notes/ch34-notes.md 续录小节） | 原书排印 | 照录；〔2026-11-25：多数已被第十三节推翻——系录入错误，源码已按扫描改〕 |
| PDF 325–326 | 图版 18-A…18-H | 彩色图版裁剪取舍：图题未裁进位图，由 `#plate` caption 逐字给出（与 fig1-1 先例一致）；18-F 图与图题分处两栏无法同框 | 主会话确认接受此取舍 | 8 幅彩色 PNG 已替换占位，成书逐幅核实 |

## 四、数字版注

| 印刷页 | 锚点 | 注文要点 |
|---|---|---|
| — | — | 第一批未加数字版注；ch06 的 `*` 是原书脚注，用原生 `#footnote` 照录，不是数字版注 |

## 五、插图批次验收（2026-11-12）

- 46 处 `#todofig` 占位**全部替换**：**29 张 CeTZ 矢量重绘**（ch03 3 张、ch04 6 张、ch05 8 张、ch06 12 张）、**17 张灰度裁剪位图**（ch01 7 张、ch02 6 张、ch03 4 张）。照片／写实雕版按项目规则保留位图，未强行矢量描摹。
- 图内文字均为 Typst 真文字，`pdftotext` 可在成书文本层搜到；各章单章编译无错误无警告。
- **超高竖图修正**：Fig. 2-4 / 2-5 是竖长条（胶片条、连拍），`image(width: 100%)` 会超出 A4 页高被裁；改为 `height: 20cm` 等比缩放，已用 `uv run --with pymupdf python` 核验成书**无图片出界**。
- **存疑标注统一**：Fig. 6-3 的黄底改用 `common/series.typ` 的 `#unclear` 组件（颜色不再硬编码），`just todo` 报 1 处源码遗留（渲染到 (a)(b) 两幅），属已登记待确认项。
- 整书 `just check`：63 页、25 条书签、字体全 OFL、无编译警告。

## 六、待处理（非内容改动）

- 剩余：**仅插图批次**——704 处 `#todofig` 占位（各章线条图/照片 + answers 4 幅无编号图）；另 p.611 五幅无编号肖像待确认编号方案。全书文字录入已完结。
- Fig. 6-3 两处黄底存疑待人工确认（p.84）；确认后按"先登记再改源码"处理并让 `just todo` 清零。
- 斜体／矢量记号／单位上标／行内分式 show 规则等写法口径待整书统一（已登记 `common/TERMINOLOGY.md` 待定表，未改源码）。
- 图注子图号 `11-2a` 与正文 `Fig. 11-2(a)` 两种形式并存（p.188），写法口径待 `TERMINOLOGY.md` 定稿。

## 七、终校发现待修订项（2026-11-24，内容阶段）

> 本节记录 Part I 内容终校发现的扫描—源码差异。**先登记，再改源码**；当前仅登记，尚未合入章文件或插图源。版面问题不列入本节。

### Chapter 2（p.7–21）

- p.11 Fig. 2-4：`35-mm.` 多录句点，应为 `35-mm`。
- p.14：跨行断字 `every- / one` 应还原为 `everyone`。
- p.15：三行科学记数法例句末缺句点；p.16 加法例句末缺句点。
- p.16：`10^8` 应按扫描为 `10^9`。
- p.19 第 11 题：漏录 `Why?`。
- p.18 Fig. 2-8：三根柱子实际等高、仅竖向错位；当前重绘逐根递增，改变第 1 题的测量判断语义。按扫描重绘。

### Chapter 3（p.22–39）

- p.30：正文左右栏顺序错误；`§3-3 Small Distances` 及其前提段应先于 `This page-thickness example...`。
- p.34：补 `wish`；补 `which is`。
- p.35：`measured by meter` 还原为 `measured meter by meter`。
- p.36：误差公式末逗号改句点。
- p.39 第 24 题(f)：`36.00` 后句点改分号。
- p.30 Fig. 3-10b：按扫描恢复横尺 10/20、圆盘 0/25/50/75、两处字母 `l` 及其对应关系；当前图内内容不一致。

### Chapter 5（p.54–81）

- p.72：`Δv/Δt` 改为扫描的 `Δx/Δt`。
- p.74：`all times` 改为 `all time`；加速度单位式补回分母 `hr-sec`。
- 插图内容待按 notes/ch05-notes.md 逐项修订：Fig. 5-9–5-12、5-13、5-15–5-19、5-24、5-26、5-30、5-31(b)、5-36、5-38、5-39、5-42、5-43，以及相关平滑曲线、切线、刻度、取样点和向量关系。均属于数据/语义差异，不是版面美化。

### Chapter 6（p.82–104；书末答案）

- 章文件正文未发现确定文字/数字差异；p.84 Fig. 6-3 标注保持 `#unclear[1 ?]`，待负责人裁定。
- 插图内容待按 notes/ch06-notes.md 修订：Fig. 6-8/9、6-13、6-14、6-16、6-19、6-20、6-21、6-22、6-23、6-24、6-25/26、6-27、6-28、6-29、6-31；涉及方向、比例、切向关系、刻度、单位、头端构造和向量数量。
- p.679 第 6 章题 17：`along a curve` 改为扫描的 `along any path`。
- p.680：当前挂在第 6 章的题 23、27、28 三条答案实际属于第 9 章续答，应移回 Chapter 9；不得为 Chapter 6 补造题号或答案。

### Chapter 7（p.105–124）

- p.108、p.111：共 11 个 `≃` 按扫描恢复为 `≈`（具体表格位置见 notes/ch07-notes.md）。
- p.110 Fig. 7-4：`materials:`、`bread;`、`8X;` 三处标点按扫描恢复。
- p.121：`substances: the elements` 冒号恢复。
- p.122 第 3 题：`1/4-kg` 改为扫描的 `1/2-kg`。
- p.122 第 13 题：删除误置的行内 `/* p.123 */` 页界标记；题目实际全在 p.122。

### Chapter 8（p.125–159）

- 正文/页界：恢复 p.126–127 漏文；p.128 句点；p.129 `luminous`、p.130 `fast-moving` 栏内页界、p.131 `microscope` 的断字处理；p.136 `material`；p.147 `the characteristic angles`/`little facets`；p.148 `pile`；p.149 `glass`、`off`；p.155 `less`。
- 数字/符号：p.130 脚注 `10^5`→`10^6`；p.137 `3 × 10^23`→`3 × 10^21`；p.137 `angstroms`→单数 `angstrom`；p.149 Fig. 8-16 `±`→`+` 并恢复分号；p.159 第 30 题 `238 amu).` 的标点按扫描调整。
- 图像内容：补 p.153 无编号 stretched formula；重裁/重绘 Fig. 8-3b、8-5、8-6、8-7、8-15、8-16、8-17、8-19、8-21b，以及 Fig. 8-1b、8-11 的缺失标尺、结构、标签或裁剪内容。具体依据见 notes/ch08-notes.md。

### Chapter 9（p.160–177；答案关联）

- 正文、公式/数字/单位、图题/出处/引用与题 1–29未发现新的录入错误。
- p.680 Answers：补入扫描中的题 22；题 23 删除多录 `poured`；题 27、28 已从错误的 Chapter 6 区块移回 Chapter 9。正文星号题与 Answers 现已完成对应，相关修订经 `just check` 验证。
- 以上答案修订不改变正文题号，不补造普通题答案。

### Chapter 10（p.178–185）

- p.180：`measurements`→`measurement`；`ours`→`yours`；`particles of silver`→`patterns of silver`；补 `to`、`may`。
- p.182：补冠词 `a`。
- p.184：句中冒号改分号。
- p.181 Fig. 10-3 图题：`top left`→`top, left`；`scalar`→`scaler`。
- p.179 Fig. 10-2：按扫描恢复 (d) 的 `1 meter` + `1/4 meter` 两段，以及 (b)/(c) 尺长与桌边的语义关系；当前重绘改变测量判断。
- p.178–185 多处源码页界标记位置待按 notes/ch10-notes.md 统一修正。

## 八、Part I 修订批次验收（2026-11-24）

- CH-02、CH-03、CH-05、CH-06、CH-07、CH-08、CH-10 的文字/数字/标点/页界修订已合入；Chapter 9 Answers 的题 22、题 23 文字及题 27/28 归属已修订。
- Fig. 2-8、3-10b、5-9–5-43、6-8–6-31、8-3/5/6/7/15/16/17/19/21b 及 p.153 无编号结构式的内容修订已合入；Fig. 8-1b/8-11 照片也已重裁。
- `just check`：**967 页、361 条书签**，无编译错误或警告；字体审计无非允许字体报告。
- `just todo`：退出码 1，唯一遗留仍为 p.84 Fig. 6-3 的 `#unclear[1 ?]`，待负责人裁定。
- 本批抽查修改图页已能在成书 PDF 中显示图内文字、刻度和结构；部分复杂图的裁切/题注拥挤属于后续版面阶段，不在本轮处理。

## 九、Part II 内容终校（2026-11-24）

> 本批先核对、登记，不直接修改章源码或插图。确定的扫描—源码差异列为待修订；原书自身疑点另列，不擅改数字或结论。版面问题留待后续阶段。

### 彩色图版 18-A–18-H（PDF 325–326）

- 已查看两张原扫描页、全部 8 张现有彩色 PNG，以及当前成书 PDF 第 447、450、451、452、461、462、463、468 页。图像内容、色彩顺序和裁剪范围与原扫描一致；18-F 的上下两幅、18-H 的红/绿/蓝/白四幅及 A/B 对照线完整。
- **待修订，录入错误**：`chapters/ch18.typ:267`，图版 18-F 图题开头 `Bright interference` 应为扫描的 `Right: interference`。其余图题文字一致。原书此词指图在右侧，不是形容干涉明亮；后续现代版式如何安置图不构成改写原词的依据。证据：`build/agents/part2-plates/caption-F.png`（原扫描 PDF 325，500% 局部渲染）。 〔2026-11-25 已落实，见第十三节 D 组〕
- **待补录，内容遗漏**：PDF 326 左下的 `How a Colored Diffraction Pattern Is Formed by White Light` 标题及两段说明在当前章文件和成书图版附近缺失。旧录入笔记将其作为“插页说明”不录入，未经范围裁定，不符合保留原书内容的要求。应按扫描补齐，不以单行 18-H 图题代替。证据：`build/agents/part2-plates/explanation-H.png`；原文从 `From top to bottom in Fig. 18-H you see` 至 `and see how the white light pattern is formed.`，含 AA、BB 两条对照线的解释。 〔2026-11-25 已落实（新增 `#sidebar`），见第十三节 D 组；全文依 PDF 326 的 300 dpi 放大逐字录入，建议负责人再看一遍〕
- **待处理，真文字要求**：18-H 的顶端/底端 A、B 标签现仍包含在 `figures/plate18-H.png` 位图中；图像没有缺字，但标签尚不可复制/搜索。修订时保留彩色衍射照片并将标签重建为真文字，不改 AA/BB 对照位置。
- 原扫描整页证据：`build/agents/part2-plates/scans/raw-0324.png`、`raw-0325.png`；成书目测证据：同目录上一级的 `book-0447.png`、`book-0450.png`、`book-0451.png`、`book-0452.png`、`book-0461.png`、`book-0462.png`、`book-0463.png`、`book-0468.png`。本项为内容核对，不声明图版修订或全书版面验收完成。

### Chapter 13–14（p.220–253，核对报告已交付；未修订）

- 两章全部 34 个扫描页及 p.681 对应 Answers 已逐页核对。完整逐项差异、源码位置及扫描/成书证据路径见 `notes/ch13-notes.md`、`notes/ch14-notes.md` 的「2026-11-24 Part II 内容终校」；证据目录 `build/agents/ProofCh13Ch14/`。本节登记核对结果，不表示主会话已复核所有候选或修订通过。
- Ch13 文字候选：p.223 补 `that we might use`；p.225 显示公式末补句点；p.227 补 `so`；p.228 斜体应覆盖 `relative index`；p.234、238 两处页界误置。Ch14 正文未报告确定新增录入差异，p.244、246 两处页界待恢复。
- Ch13 图形候选共 18 组：Fig. 13-3、13-4、13-5、13-6、13-8、13-10、13-12、13-17、13-20/21/22、13-23、13-24、13-25、13-26、13-28、13-29、13-30、13-31、13-32。涉及曲线/参考线、半弦点位、角扇区、虚像光路、棱镜结构、透镜曲率与翻转、实像高度、距离定义、箭头配对及题设几何；须按 notes 中原扫描逐项恢复，不把读图约数作为精确数据。
- Ch14 图形候选共 8 幅：Fig. 14-2、14-5、14-6、14-7、14-8、14-9、14-10、14-11。涉及漫反射一入一出、速度/分量方向与长度、曲线和取样点、二倍半径、频闪盘偏心孔、八面镜往返光路、反射盒入口与未给出的预测光路、光源测距起点。
- 两章星号题与答案分别 14 条、8 条逐项对应，报告未发现答案文字/数值差异。Ch13 题 12 的答案图原书无编号，数字版新增 `AN-2` 及 `air / glass` 图题需按原书无编号图处理，不新增原文没有的题注。
- 两章 14 张现有位图未报告确定语义裁缺。原书如此的单位/措辞/数值保留，细目见各章 notes；未作完整成书版面验收、未修改内容源或运行构建。

### Chapter 17–18（p.282–314，核对记录已交付；未修订）

- 两章全部 33 个扫描页及 p.682 对应 Answers 已核对，记录分别保存在 `notes/ch17-notes.md` 第⑧节、`notes/ch18-notes.md` 第⑩节；证据目录 `build/agents/ProofCh17Ch18/`。核对员未修改内容源或构建；不以记录交付代替修订后验收。
- Ch17 确定图形差异候选：p.292 Fig. 17-19 的空心传播箭头，当前重绘向右，扫描向左；涉及 `figures/ch17-figures.typ:312–322`。原书证据 `scans/p0292.png`，成书证据 `book/p0437.png`。修订前由主会话复核方向，不能仅改图题或题文绕过图形差异。
- Ch18 核对报告除上列彩色图版三项外未发现其它确定差异；Table 1 的普通 `A`、薄膜厚度分数、脚注与原书旧单位保持照录。全部题 1–31、图 18-1–18-23、书目已核对；Ch17/18 的星号题与对应答案题号分别 9 条、10 条一致。
- 两章仍未完成修订后复核及完整成书版面验收，本轮不勾选 CH-17、CH-18 全部门槛。

### Chapter 11–12（p.188–219，核对报告已交付；未修订）

- 全部 32 个扫描页、45 幅图及 p.680–681 对应答案已核对；完整逐项依据见 `notes/ch11-notes.md:80` 起、`notes/ch12-notes.md:132` 起，证据目录 `build/agents/ProofCh11Ch12/`。以下登记核对员报告，修订前须复核高风险数值与图形差异。
- Ch11：p.188 `600`→扫描 `800 degrees Celsius`（原书后接 `about 1400 degrees Fahrenheit` 的温标疑点另记，不能擅自改原书）；p.189 补 `the`、取消 transparent 的额外斜体；p.193–194 还原 electric 断字；p.194 恢复 ultraviolet 斜体；p.195 两处引用外括号恢复方括号；p.199 第19题补漏录的整个(c)；p.199页界由题14前移到题17前。
- 既有11-2子图编号混用记录误标p.188：核对报告定位正文引用在p.189、图注在p.190。只订正证据页码，不自行统一原书的两种引用形式。
- Ch12：p.203、208、216 删除多录逗号；p.209 补 `parabolic`；p.219 第29题补 `by suitable constructions.`；p.204、208、209、210 页界按 notes 恢复真实跨页位置，不将双栏栏界误作页界。
- Ch12全部21幅CeTZ报告有内容差异：Fig.12-2、12-5、12-6、12-9、12-10、12-13、12-16–12-20、12-23–12-32。涉及本影/半影、单眼实验动作、光锥、反射等角及共线延长、焦点与曲面相容、像的方向/交点、五颗星点的180°倒转、相似三角形、球面/抛物面相切、题图角区/箭头与潜望镜开口及测距端点。按逐图证据恢复，不以通用简化图替代题设语义。
- 第12章题6须恢复Fig.12-30方向和角区，保留原答案入射角3、反射角2；题14要求量Fig.12-17的毫米焦距，修图必须保持与原答案 `f = 12 mm` 的实际尺寸关系，不任意缩放后倒改答案。
- 第12章题5答案图的虚线延长与实线不共线，且新增 `AN-1` 图号及拼接图题原书没有，应恢复无编号图和正确延长关系。两章星号题与答案分别6条、12条完整对应；不为普通题补造答案。
- Ch11的12幅照片、Ch12的12幅位图未报告确定语义裁缺。p.201图12-3原印 `2-3` 已再次放大确认，保持既有登记。两章均未改内容源或构建，未作修复后及完整版面验收。

### Chapter 15–16（p.254–281，核对报告已交付；未修订）

- 两章全部28个扫描页及p.681–682对应答案已核对；完整记录在 `notes/ch15-notes.md` 第9节、`notes/ch16-notes.md` 第⑦节，证据目录 `build/agents/ProofCh15Ch16/`。本批仅核对登记，未修改章源/图源/位图或运行构建。
- Ch15图形候选：Fig.15-4（p.257）的负向波谷接入近竖直，Fig.15-6（p.258）、15-15（p.265）、15-18（p.266）的脉冲边界接入/脱离近竖直，原扫描为平滑波形；成书证据 `built/b372.png`、`b375.png`、`b388.png`、`b390.png`。修图须保留波形连续性及原传播语义，不仅调整版面。
- Ch16图形候选：Fig.16-1（p.268）原图为单一界面波形加灰色水体，当前另画独立下方波线；Fig.16-12（p.273）虚线/后一波峰当前向左下，原图向右下，传播相位反向。成书证据 `built/b393.png`、`b401.png`，原图见对应 `scans/p0268.png`、`p0273.png`。
- **录入遗漏候选**：p.271 Fig.16-9 照片及图题 `Reflection of circular pulse from a straight barrier …` 在扫描存在，章源没有占位或调用；须按扫描补齐图像及完整图题，不以此前“插图清零”结论排除该遗漏。依据 `scans/p0271.png` 及既有 `notes/ch16-figures-notes.md:88–91`，合入前由主会话复核。
- p.278–279 `originat-`/`ing` 已正确还原为 `originating`；p.279图16-22确印 `6-22`、p.281图16-26为残笔后接 `6-26`，维持既有登记，不另改编号口径。高倍证据 `clips/p278-originat.png`、`p279-ing.png`、`p279-number.png`、`p281-number.png`。
- 核对报告未发现其它确定正文/公式/题目/答案文字差异。两章未作修订后及完整成书版面验收，不勾选CH-15、CH-16全部完成。





## 十、Part IV 内容终校（2026-11-24）

> 第 26–34 章印刷页 p.464–659 逐页对照原扫描（各章 18–26 页均 100% 看图，疑点 400–900 dpi 放大）；证据与逐页清单见 `notes/ch26-notes.md` … `notes/ch34-notes.md` 的「终校记录（Part IV）」及 `build/agents/ProofIV-chNN/`。本节先登记差异，再改源码；主会话已抽查关键放大图。

### 1. 确定录入订正（文字／数字／页界／图题）

| 印刷页 | 章 | 源码位置 | 当前 → 扫描正确 | 依据 |
|---|---|---|---|---|
| p.465 | ch26 | `chapters/ch26.typ` §26-2 段首 | `...think that the/* p.466 */ force...` → 删去此处页界标记（`the` 在 p.465 左栏末、`force` 在同页右栏顶）；真跨页点为下文 `we say the/* p.466 */ object` | `ProofIV-ch26/scan/p0465.png`；主会话已看图确认 |
| p.529 | ch29 | `chapters/ch29.typ` | `Fig. 29-2 (a)` / `(b)` → `Fig. 29-2(a)` / `(b)`（无空格）；p.531 的 `Fig. 29-5 (a)` 原书有空格，照录不改 | `ProofIV-ch29/zoom/figref529-1.png`、同目录 `figref531-1.png` |
| p.550 | ch30 | `chapters/ch30.typ` §30-3 首段后 | 漏录整段 `We begin by investigating a simple case, the addition of two fields of equal magnitude. We shall use a small compass needle, pivoted on a vertical axis, to detect the resultant field. Since the earth's field is always present, let us choose this as one of our two test fields. The other test`；末句与 p.551 首句 `field can be produced…` 跨页拼接 | `ProofIV-ch30/z-p550-rightcol.png`；主会话已看图确认 |
| p.557 | ch30 | `chapters/ch30.typ` | `To see how $l$ is expressed` → `To see how $I$ is expressed`（第一个量为电流 I；同句 `in terms of N, l, and v` 的 `l` 照录） | `ProofIV-ch30/z-p557-nlv.png`；主会话已看图确认 |
| p.551 | ch30 | `chapters/ch30.typ` | `between/* p.552 */ the directions` 为同页跨栏误标，删；真跨页在 `...if magnetic fields` 后、`really do add like vectors.` 前补 `/* p.552 */` | `ProofIV-ch30/z-p551-rightcol-bottom.png`、`z-p552-leftcol-top.png` |
| p.553 / 554 / 556 / 557 | ch30 | `chapters/ch30.typ` | 4 处同页跨栏误标页界：`current/* p.553 */ and`、`distance/* p.555 */ of`、`given/* p.557 */ velocity`、`around/* p.558 */ the`，均删去（跨栏非跨页） | `ch30-notes.md` 终校记录 D5–D8、对应整页图 |
| p.568–569 | ch30 | `chapters/ch30.typ` 习题区 | 题序源码为 24→**28**→25→26→27→29，扫描为 24→25→26→27→**28**→29；将 `A wire carrying a current I threads a square loop…`（题 28）移到题 27 之后；`Fig. 30-34` 图题 `For Problem 29.` 随题 29 归位 | `ProofIV-ch30/z-p569-leftcol-probs.png`、`scan/p0569.png`；主会话已看图确认 |
| p.569 | ch30 | `chapters/ch30.typ` 题 28 | `square loop/* p.569 */ 2 cm on a side` 为同页左右栏衔接，删去该行内页界标记（题 24(c) 的真跨页标记保留） | `ProofIV-ch30/scan/p0569.png` |
| p.573 | ch31 | `chapters/ch31.typ` §31-2 前 | 漏录整段 `It probably will not surprise you that doubling the velocity of the loop doubles the current; that if you move the loop at the same speed to the right instead of to the left, the current is reversed, but not changed in magnitude; or that turning the magnet upside down does the same thing, just reverses the induced current.` | `ProofIV-ch31/z573-righttop.png`、`z573-righttop2.png`；主会话已看图确认 |
| p.587 | ch31 | `chapters/ch31.typ` | 整句按扫描重录：`If we look to see what contributes to the sum of all the $E_l l$'s, we notice that the right end of the loop is far away, and the contributions from the two sides parallel to x would cancel each other as one traverses the whole loop. There must be an $arrow(E)$ somewhere to satisfy the circulation law, and an $arrow(E)$ upward in the y direction along the back segment of the loop will just do it. We can get the magnitude of $arrow(E)$ from`；同段末尾 `E = vB` 的 E 原书无箭头，照录 | `ProofIV-ch31/z587-para-full.png`；主会话已看图确认 |
| p.587 | ch31 | `chapters/ch31.typ` 末句 | `check that $E$ is up along y` → `check that $arrow(E)$ is up along y`（按扫描逐处加矢量记号，不全局替换） | `ProofIV-ch31/z587-e-notation.png` |
| p.605 | ch32 | `chapters/ch32.typ` | `77.4 ± 11%` → `77.4 ± 1½%`（900 dpi 确认为带分数 ½，旧笔记 `11%` 系误读） | `ProofIV-ch32/zoom/p605-tolerance-900b.png`；主会话已看图确认 |
| p.627 | ch33 | `chapters/ch33.typ` Fig. 33-11 图题 (d) | 漏录整句：补 `For the electrons, the straightedge is a small cubical crystal of MgO, much smaller than a micron, and the fringes have been photographed with the aid of an electron microscope.`（原 `through the use of an electron microscope` 缩写删除） | `ProofIV-ch33/zoom2-627-fig33-11-caption.png`；主会话已看图确认 |
| p.628 | ch33 | `chapters/ch33.typ` Fig. 33-12 图题 | `It has been hugely magnified.` → `It has been hugely magnified by an electron microscope.` | `ProofIV-ch33/zoom3-628-german-title.png` |
| p.634 | ch33 | `chapters/ch33.typ` | `== Light and Matter` 前补 `// p.634` 页界标记 | `ProofIV-ch33/scan/p0633.png`、`p0634.png` |
| p.656 | ch34 | `chapters/ch34.typ` | `all three times those for hydrogen` → `all nine times those for hydrogen`（600 dpi 确认；与前句核电荷平方缩放一致） | `ProofIV-ch34/p656-nine-confirm.png`；主会话已看图确认 |

### 2. 确定录入订正（插图内容／标注，按扫描恢复）

| 印刷页 | 章 | 位置 | 当前 → 扫描正确 | 依据 |
|---|---|---|---|---|
| p.472 | ch26 | `figures/ch26-figures.typ` Fig. 26-13 | 中部缺一处 `lens` 标签 → 补第二处 `lens` | `ProofIV-ch26/clips/p472-fig26-13.png` |
| p.480 | ch26 | Fig. 26-25 | `[position when no charge]` → `[position of spot when no charge on deflecting plates]` | `ProofIV-ch26/clips/p480-fig26-25.png` |
| p.480 | ch26 | Fig. 26-26 | 两处板标签恢复为 `horizontal deflectors connected to sweep`、`vertical deflectors connected to source of varying charge we want to measure` | `ProofIV-ch26/clips/p480-fig26-26.png` |
| p.496 | ch27 | `figures/ch27-figures.typ` Fig. 27-20 | 纵轴刻度 `0/5/10/15/20/25/30`（原缺 `0`、`25`）；轴标题 `Terminal Velocity Due to Electrical Driving Force`（原全小写且漏 `Due`） | `ProofIV-ch27/zoom/p496-fig27-20.png`；主会话已看图确认 |
| p.496 | ch27 | Fig. 27-21 | 纵轴刻度同上；轴标题同上 | `ProofIV-ch27/zoom/p496-fig27-21.png` |
| p.533 | ch29 | Fig. 29-7 | 电流计圆圈为空、无指针 → 去掉当前斜指针 | `ProofIV-ch29/zoom/fig29-7c-1.png` |
| p.541 | ch29 | Fig. 29-17 | 三幅回路下方补 `(1)`、`(2)`、`(3)` 子图号 | `ProofIV-ch29/zoom/fig29-17-1.png`；主会话已看图确认 |
| p.547 | ch30 | Fig. 30-2 | (a)(b) 磁铁分段与磁感线布局按扫描重绘（扫描为斜磁感线中的一整根→两段→三段磁铁） | `ProofIV-ch30/z-p547-fig30-2.png` |
| p.561 | ch30 | Fig. 30-22 | 极板极性反：扫描上 `−`、下 `+`；补 `lead box cut vertically in two to show source inside`、`hole to let out alpha particle beam`、`source of alpha particles` 三处标注 | `ProofIV-ch30/z-p561-fig30-22.png`；主会话已看图确认 |
| p.561 | ch30 | Fig. 30-23 | 补第二处 `$I$` 标注；$\\vec B$ 用矢量记号标在两根导线上，不画独立长方向箭头 | `ProofIV-ch30/z-p561-fig30-23.png` |
| p.562 | ch30 | Fig. 30-24 | 补虚线放大框、直角投影符号、圆上顺时针箭头；按扫描修正 $\\Delta l$ 端点线 | `ProofIV-ch30/z-p562-fig30-24.png` |
| p.563 | ch30 | Fig. 30-25 | 三回路位置/形状按扫描重排，使 (3) 不包围电流 | `ProofIV-ch30/z-p563-fig30-25.png` |
| p.563 | ch30 | Fig. 30-26 | 三条同心圆补方向箭头（电流出纸面⇒逆时针） | `ProofIV-ch30/scan/p0563.png` |
| p.565 | ch30 | Fig. 30-30b | 两电流表补极性符号与 `ammeter` 标签 | `ProofIV-ch30/z-p565-fig30-30b.png` |
| p.569 | ch30 | Fig. 30-36 | 导线由 `into-page()` 改为水平导线＋斜向电流箭头；磁场单位 `newtons / amp. meter` | `ProofIV-ch30/z-p569-fig30-36.png` |
| p.570 | ch30 | Fig. 30-37 | 三个电流点改实心黑点，不用 `out-page()` 圈点 | `ProofIV-ch30/z-p570-fig30-37.png` |
| p.589 | ch31 | Fig. 31-21 | 频率轴改 8 格：`10^4…10^18`（步长 10²）；波长轴改 8 格：`10^4…10^-10`（步长 10⁻²），并重排 bands 位置 | `ProofIV-ch31/z589-spectrum2.png`、`z589-wl-ticks.png`；主会话已看图确认 |
| p.591 | ch31 | Fig. 31-22 | 右侧改两条平行向右箭头并标矢量 `$arrow(B)$`，删除误读的 `N` 极标注 | `ProofIV-ch31/z591-fig31-22.png`；主会话已看图确认 |
| p.600 | ch32 | Fig. 32-8 | 两条水平虚线，入射实线沿下虚线进入；`b` 为 nucleus 到下虚线的垂距（当前画法似正对 nucleus 入射） | `ProofIV-ch32/zoom/p600-fig32-8.png`；主会话已看图确认 |
| p.602 | ch32 | Fig. 32-13 | `145°` 散射帽画在球左侧（后向散射），当前误画在右侧 | `ProofIV-ch32/zoom/p602-fig32-13.png` |

### 3. 补登记（原书印刷瑕疵，源码已按既定口径处理，不改）

- p.513 Fig. 28-9c、p.521 Fig. 28-14：图号实印 `8-9c` / `8-14`（首位 `2` 缺失），与此前已登记的 28-9b / 28-13 / 28-18 同型；本章缺首字符图号共 5 处。证据：`ProofIV-ch28/p513-fig9c-cap.png`、`p521-fig14-num.png`。
- p.583 Fig. 31-16a：图题扫描印作 `16a`（缺 `31-`），数字版由组件统一编号，照录处理不变。证据：`ProofIV-ch31/z583-fig16a-cap2.png`。
- p.533 / p.535 节标题与 p.539 图题左缘缺首字符，源码自动编号/按图序取全号，照录不变。证据：`ProofIV-ch29/scan/p0533.png` 等。

### 4. 存疑待裁定（不改源码）

- ch28 p.523 `about 6 electron volts`：按前文数值应约 14 eV，疑原书数字瑕疵，继续照录，已登记项。
- ch29 p.540 Fig. 29-16：图题称 dotted / dashed，当前两条曲线均作 dashed；是否把中间一条改 dotted 属线型呈现，待裁定，不影响数值。
- ch30 p.557 `I`／`l` 字形极近：本次按上下文与 600 dpi 放大判为电流 `I`，已列入第 1 节；若负责人有不同判读请复议。
- ch32 p.603 Fig. 32-15、p.604 Fig. 32-16：数据点数量／位置与扫描略异，但轴刻度、图题与「120° 对齐」结论正确，是否逐点重排待裁定。
- ch33 p.613 Fig. 33-2 (a)(b) 柱数、p.615 Fig. 33-4 柱高比例：柱顶标注数值均正确，是否按扫描逐柱重排待裁定。
- ch33 答案第 18 题 `λ = 0.73 angstrom` 与题设速度按 de Broglie 式约差 10 倍：扫描即如此，照录待裁定；正文第 17 题缺书末答案属已登记的原文不一致，不补造。 〔2026-11-25 已更正：这是录入错误——扫描题 18 速度为 1.0×10⁷ m/sec，按此算正合答案 0.73 Å；题 17 本无星号，源码误加，已去除；见第十四节〕

### 5. 复核排除（子代理报告有误，源码不动）

- ch33 p.628 德文出处：终校代理报 `Biprismo`→`Biprismus`，主会话 900 dpi 复核（`ProofIV-ch33/zoom3-628-german-title.png`、`zoom2-628-fig33-12-caption-end.png`）确认原书印作 `Biprismo`，源码正确，**不改**；英文漏词 `by an electron microscope` 另见第 1 节。 〔2026-11-25 已被推翻：主会话重看 p.628，扫描清楚为 `Düker`、`Biprisma`，源码已改；此前 900 dpi 判 `Biprismo` 有误〕
- ch28 终校记录称“19 处 `#todofig` 待插图批次”系照抄旧笔记的过时状态；插图阶段已于 2026-11-23 完成，本章实际无插图占位遗留。
- ch30 D9 初始表述曾称 `/* p.569 */` 标记正确，主会话按扫描整页确认其为同页跨栏误标，故按第 1 节处理。

### 6. 合入与验收（2026-11-24）

- 第 1、2 节全部确定录入订正已合入：文字/数字/页界 15 条，插图内容 20 条；第 3 节 3 类原书印刷瑕疵只补登记、不改源码；第 4 节存疑项维持照录。
- 主会话对高风险差异逐条看图复核：p.550 漏段、p.557 `$I$`、p.569 题序、p.573 漏段、p.587 措辞与矢量记号、p.589 频谱刻度、p.605 `1½%`、p.627/628 图题、p.656 `nine`、p.561 极性、p.591 磁场箭头、p.628 德文词尾；证据见各 `ProofIV-chNN/` 目录。
- 成书目测：`build/agents/ProofIV-review/book-{26-13,27-20,29-17,30-2,30-22,30-24,30-25,30-36,31-21,31-22,32-8,32-13}.png`；长标签、子图号、刻度与方向标注均在画布内，无出界或与图题重叠。
- `just check`：967 页、361 条书签，编译无错误无警告；`just todo`：唯一遗留仍为 p.84 `#unclear[1 ?]`（待负责人裁定，非本批遗留）。
- 本批只完成「内容」门槛；各章「成书页面」完整通读仍属 PDF-02 后续阶段，CH-26…CH-34 不在本批勾选。

## 十一、Part III 内容终校（2026-11-24）

> 第 19–25 章印刷页 p.318–462 逐页对照原扫描（各章 17–24 页均 100% 看图，疑点 400–900 dpi 放大）；证据与逐页清单见 `notes/ch19-notes.md` … `notes/ch25-notes.md` 的「终校记录（Part III）」及 `build/agents/ProofIII-chNN/`。本节先登记差异，再改源码；主会话已抽查关键放大图（p.318 漏句、p.323 图题、p.336 图题与箭头、p.377 书目、p.397 题 1、p.408 someplace、p.447 漏栏、p.682 矢量 F）。

### 1. 确定录入订正（文字／数字／页界／答案）

| 印刷页 | 章 | 源码位置 | 当前 → 扫描正确 | 依据 |
|---|---|---|---|---|
| p.318 | ch19 | `chapters/ch19.typ:20` | 漏录整句 `What makes each of them go?`（在 "…regular progression." 与 "What makes anything move?" 之间） | `ProofIII-ch19/z318-para1.png`；主会话已看图确认 |
| p.323 | ch19 | Fig. 19-6 图题（含 // FIG 注释） | `Unstretched` → `Unextended` | `ProofIII-ch19/z323-fig6cap.png`；主会话已看图确认 |
| p.682 | answers | `back-matter/answers.typ` ch19 题 27、31 | `$F = 3.7$`、`$F = 200$` → `$arrow(F) = …$`（原书印矢量箭头 F⃗） | `ProofIII-ch19/z682-ans27-31.png`；主会话已看图确认 |
| p.336 | ch20 | Fig. 20-1 图题 | `on the earth's surface` → `at the earth's surface` | `ProofIII-ch20/zoom/p336-rightcol-top5x.png`；主会话已看图确认 |
| p.378 | ch22 | `chapters/ch22.typ` 两处行间公式 | `$F_2 Δt_2 = m(Δv)_2$` 与 `$= m[(Δv)_1 + (Δv)_2]$` 末尾补句点 | `ProofIII-ch22/zoom/p378-eq-period.png` |
| p.379 | ch22 | Fig. 22-3 图注 | `continuously changing` → `continually changing` | `ProofIII-ch22/zoom/p379-cap22-3.png` |
| p.379 | ch22 | `chapters/ch22.typ:36` | `at time $t'$, when` → `at time $t'$ when`（t′ 后无逗号；前半句 `at time $t$, when` 有逗号照录） | `ProofIII-ch22/zoom/p379-tp.png` |
| p.397 | ch22 | `chapters/ch22.typ:387` 题 1 | `for $1/4$ sec` → `for $1/2$ sec`（9 倍放大；与书末答案 1.5 newton-sec 自洽） | `ProofIII-ch22/zoom/p397-prob1.png`；主会话已看图确认 |
| p.377 | ch21 | FURTHER READING | GAMOW `1962;` → `1962:`；HOLTON `G. and` → `G., and`；KOESTLER `1963:` → `1962:` | `ProofIII-ch21/zoom/p377-further-reading-500.png`；主会话已看图确认 |
| p.408 | ch23 | `chapters/ch23.typ:123` | `comes from somewhere` → `comes from someplace`（后半句 goes somewhere 不变） | `ProofIII-ch23/zoom/p408-someplace.png`；主会话已看图确认 |
| p.428/429 | ch24 | `chapters/ch24.typ:117` | `from a/* p.429 */ separation` 为同页跨栏误标，删；真页界在 `joining them and one perpendicularly` 之后补 `/* p.429 */` | `ProofIII-ch24/scan/p0428.png`、`p0429.png` |
| p.430/431 | ch24 | `chapters/ch24.typ:151` | `kinetic/* p.431 */ energy` 同页跨栏误标，删；既有 `// p.431`（`$U = m g h.$` 后）为真页界 | `ProofIII-ch24/scan/p0430.png`、`p0431.png` |
| p.442/443 | ch24 | `chapters/ch24.typ` 题 30 与题 31 之间 | 补 `// p.443` 页界标记 | `ProofIII-ch24/scan/p0442.png`、`p0443.png` |
| p.436 | ch24 | `chapters/ch24.typ:374` | `$1 ("m/sec")^2$ = 1 joule/kg` → `1 joule/kg = $1 ("m/sec")^2$`（900 dpi 证实左右互换） | `ProofIII-ch24/z436-units.png` |
| p.447 | ch25 | `chapters/ch25.typ:78`（`In a` 与 p.448 框注之间） | **漏录右栏整栏**：补 `manner of speaking, only ⅓ of the molecular motions are perpendicular to the wall—the other ⅔ are parallel…` 起至 `…average kinetic energy in this motion.`，含三个行间公式 $P = ⅓(mv²)N/V$、$⅓mv² = ⅔(mv²/2) = ⅔E_K$、$P = ⅔E_K·N/V$ 及三段正文（averaged 斜体；末段 "This is the center-of-mass motion, and the gas pressure therefore depends on the average kinetic energy in this motion."） | `ProofIII-ch25/z447-rightcol.png`、`z447-eqs-600.png`；主会话已看图逐字确认 |

### 2. 确定录入订正（插图内容／标注，按扫描恢复）

| 印刷页 | 章 | 位置 | 当前 → 扫描正确 | 依据 |
|---|---|---|---|---|
| p.320 | ch19 | Fig. 19-3 中幅 | 球应在斜面底端（重绘误置顶端） | `ProofIII-ch19/z320-fig3-mid.png` |
| p.321 | ch19 | Fig. 19-4 | 斜面段补虚线运动箭头；final position 球改虚线圆 | `ProofIII-ch19/z321-fig4-full.png` |
| p.327 | ch19 | Fig. 19-10 | 圆底烧瓶（重绘误作锥形瓶） | `ProofIII-ch19/scan/p0327.png`；〔2026-11-25 复核存疑：E 组认为扫描是锥形瓶，与本条相反；属图形，待图形阶段裁定；2026-11-25 图类批次已按扫描裁定：扫描为锥形瓶，本条"圆底烧瓶"有误，见第十五节 Fig. 19-10〕 |
| p.334 | ch19 | Fig. 19-19 | 船尖端在左、绳系船右端（重绘船尖朝右） | `ProofIII-ch19/scan/p0334.png`；〔2026-11-25 复核存疑：E 组认为扫描船头在右、两绳系船头，与本条相反；属图形，待图形阶段裁定；2026-11-25 图类批次已按扫描裁定：船尖在右、两绳系船尖，本条有误，见第十五节 Fig. 19-19〕 |
| p.336 | ch20 | Fig. 20-1 | 箭头布局按扫描重绘：3×8 支（非 3×12）、内圈贴地表、长度向外递减 | `ProofIII-ch20/zoom/p336-rightcol-top5x.png`；主会话已看图确认 |
| p.342 | ch20 | Fig. 20-8(a) | 标注 `v⃗Δt`（非 `v⃗ = ΔR⃗/Δt`）；补旋转弧箭头 | `ProofIII-ch20/zoom/p342-fig208a.png` |
| p.342 | ch20 | Fig. 20-8(c) | 2 支向心箭头（a⃗、a⃗′）+旋转弧（重绘 4 支） | `ProofIII-ch20/zoom/p342-fig208c.png` |
| p.342 | ch20 | Fig. 20-8(d) | 1 个物体点 + 2 支平行箭头（重绘 5 支） | `ProofIII-ch20/zoom/p342-fig208cd.png` |
| p.347 | ch20 | Fig. 20-14 | 整根弹簧+单球+两虚线参考圈（重绘两段弹簧夹滑块）；删除无扫描依据的黄底 `V=8cm` | `ProofIII-ch20/zoom/p347-fig214-center.png` |
| p.355 | ch20 | Fig. 20-23 | 弹簧为**串联**（销在接点）、无 d 箭头（重绘并联多画；与题 33 "in series" 语义相关） | `ProofIII-ch20/scan/p0355.png` |
| p.375 | ch21 | Fig. 21-18 | 补左上滑轮 `m` 标签与垂绳末端小重锤 | `ProofIII-ch21/zoom/`（fig 21-18 组） |
| p.370 | ch21 | Fig. 21-14 | 公式标注 `$arrow(F)$` → 无矢量箭头（力矢量箭头保留） | `ProofIII-ch21/zoom/`（fig 21-14 组） |
| p.359 | ch21 | Fig. 21-3a | 删多画的第三圆；第二旋转箭头移至 ~305° 外缘、指向 SW | `ProofIII-ch21/zoom/`（fig 21-3 组） |
| p.361 | ch21 | Fig. 21-6 | 中心 ☉ 删 8 根放射线；Terra 内改新月 ☽ | `ProofIII-ch21/zoom/`（fig 21-6 组） |
| p.360 | ch21 | Fig. 21-4 | 布局按扫描重排：Earth 左上带月轨大圆、轨道弧线带方向箭头、本轮含辐状短线 | `ProofIII-ch21/zoom/`（fig 21-4 组） |
| p.384 | ch22 | Fig. 22-10 | 标尺补 0.10/0.20；矢量标注补 `p⃗₁ = .559 kg-m/sec` 完整格式；(b) 补 `p⃗₁′ − p⃗₁ = Δp⃗₁`；删散标 `0.30 kg-m/sec` | `ProofIII-ch22/scan/p0384.png` |
| p.386 | ch22 | Fig. 22-12 | (a) 补逐格刻度、(b) 补 0.25、(c) 补整条标尺与 p⃗₁/p⃗₂/p⃗₁′/p⃗₂′ 标签 | `ProofIII-ch22/scan/p0386.png` |
| p.389 | ch22 | Fig. 22-16 | 改上下两组矢量三角形并补全部 10 个标签与刻度 | `ProofIII-ch22/scan/p0389.png` |
| p.391 | ch22 | Fig. 22-18 | 碰前复合体 2a/2b 移至分隔线左半 | `ProofIII-ch22/scan/p0391.png` |
| p.394 | ch22 | Fig. 22-19 | 钟面指针改 0、t、2t、3t；ghost 改虚线人形；补场景竖线分隔 | `ProofIII-ch22/zoom/p394-clocks.png` |
| p.394 | ch22 | Fig. 22-20a | 纵轴补 0.2–0.8 刻度；m/m₀ 竖排 | `ProofIII-ch22/scan/p0394.png` |
| p.395 | ch22 | Fig. 22-20b | Key 首符号改圆中带点 ⊙；m/m₀ 竖排 | `ProofIII-ch22/scan/p0395.png` |
| p.399 | ch22 | Fig. 22-23 | 补第二处 scoop 标签；水流改框内虚线分流 | `ProofIII-ch22/scan/p0399.png` |
| p.401 | ch22 | Fig. 22-27 | 两脉冲改不等宽：F₂₋₁ 约半宽、两倍高（面积相等=冲量等大反向，题 32 语义基础）；F 轴补中间刻度 | `ProofIII-ch22/zoom/p401-fig22-27.png` |
| p.406 | ch23 | Fig. 23-4 | 末态方块轮廓与第二个 F 箭头改虚线 | `ProofIII-ch23/zoom/p406-fig23-4.png` |
| p.407 | ch23 | Fig. 23-5 | F_A/F_B/F_C 下方箭头改朝下（指向轴） | `ProofIII-ch23/zoom/p407-fig23-5.png` |
| p.409 | ch23 | Fig. 23-8 | m₂ 速度箭头改同刻度（v₂′ 为最长，约 v₁′ 的 3 倍）；位移/d 比例按扫描修正 | `ProofIII-ch23/zoom/p409-fig23-8.png` |
| p.422–443 | ch24 | `ch24-figures.typ` 共 19 幅 | 详见 `notes/ch24-notes.md` 终校记录插图清单：Fig. 24-1 补 3 幅及原书说明文字；24-2/3/4 曲线上凹+原点 0；24-5 阴影反向+补 F、F=kx；24-6 x₁/x₂ 互换+补标注；24-7/8 补 d、笼等；24-9 阴影只在 s 右侧；24-10 补 s、v_A Δt、v_B Δt；24-11 三处 `U₀ = 0?`；24-12 补 E_Kmax、0、横轴 Height；24-14 r/r′ 互换+白带/深灰带；24-16 斜率反向+刻度；24-17 补回线/箭头/阴影/刻度；24-18 删 `pulled`；24-19 补枪托与虚线方块；24-20 3 kg 曲线从 0 起+补 d；24-21 谷底曲线+1 m+45°+P 点；24-22 x 移至右侧 h 下方 | `ProofIII-ch24/`（对应 z*.png 与 scan） |
| p.446 | ch25 | Fig. 25-1(a) | 补 `area A of wall` 标签及指示线 | `ProofIII-ch25/scan/p0446.png` |
| p.448 | ch25 | Fig. 25-2 | 坐标轴改 z 竖直（垂直墙面）、y 右、x 斜向观察者，三轴均有标签；阴影三角形改为 v–v∥–v_z | `ProofIII-ch25/scan/p0448.png` |
| p.450 | ch25 | Fig. 25-3 | 删 (a) 内 `v` 标签与第三幅 `(c)` 编号（原书仅 (a)(b)）；补每幅三脚坐标架 | `ProofIII-ch25/z450-fig25-3a.png` |

### 3. 补登记（原书印刷瑕疵，源码已按既定口径处理，不改）

- 首位字符缺失同型瑕疵新增多处（源码自动编号均正确）：ch19 p.329/p.331 节标题 `9-8`/`9-10`/`9-11`；ch22 p.385 节标题 `2-4`、p.387 `2-5` 与图注 `2-13`、p.389 `2-15`、p.391 `2-18`；ch24 p.437 节标题 `l-6`。与此前已登记的 p.141/p.319/p.327/p.359 型合并。
- ch21 Fig. 21-6 三处黄底铭文经 900 dpi 复核与哥白尼原文一致（`biennis`、`nono mense reducitur`、`diebus reducitur`），建议解除既有存疑；呈现方式待负责人裁定。
- ch20 p.341 Fig. 20-6 纵轴 −1.5/−2.0 原书漏印负号作 1.5/2.0：源码按扫描照录（重绘亦无负号），不改。

### 4. 存疑待裁定（不改源码）

- ch20 p.347 Fig. 20-14 黄底 `V=8cm` 已在第 2 节列删除建议，最终取舍随插图修订执行。
- ch25 p.454 Fig. 25-4：重绘新增的图内标注（m×2、h 尺寸线、insulated container、paddle wheel）原书没有，按 Part IV「按扫描恢复」口径应删，待负责人确认后随插图修订执行。
- ch25 Fig. 25-3 三脚坐标架属呈现细节，繁简取舍可与负责人商定（本批先按扫描补画）。
- ch23 若干原书斜体未标（p.403 "force"、p.406 "in terms" 等）属整书斜体口径，归 TERMINOLOGY 待定。
- ch24 p.425 `altitude`/`base` 原书斜体、源码正体：同上归斜体口径待定。

### 5. 复核排除（子代理报告有误或疑点撤销，源码不动）

- ch25 p.458 题 12(b)：初疑 `1.24 joules`，900 dpi 确认原书印 `12.4`，源码正确。
- ch19 TABLE 1 第 7 行 change 列：500 dpi 确认空白，源码正确（低分辨率错觉）。
- ch19 p.321 Fig. 19-4 编号前细竖痕：500 dpi 下 `19-4` 完整，排除。
- ch22 Newton 引文逗号经 9 倍放大确认源码正确；ch22 "28 张 todofig 待重绘" 系旧笔记过时状态，插图已全部实装。

## 十二、Part I（Ch1–10）独立复核（2026-11-25）

> 5 个子 agent 对照原扫描独立复核 p.2–185，下列为文字订正与裁定，**已合入源码**；图形差异另见"待处理"。子 agent 的结论经主会话对 p.84 做了亲自放大核对，其余为子 agent 报告（把握高）。

### 文字订正（录入错误）

| 页 | 位置 | 改前 → 改后 |
|---|---|---|
| p.2 | ch01 首段 | `radio-locator` → `radio-locater` |
| p.64 | ch05 §5-? Delta 一段 | 补 `change of,`：`"change" or` → `"change of," or` |
| p.64 | ch05 `$sqrt a$` | → `$sqrt(a)$`（原渲染成等宽 "sqrt a"，扫描为 √a） |
| p.66、69 | ch05 两处 `~=` | → `approx`（扫描为 ≈） |
| p.84 | Fig. 6-4 图题与图内 A→C 标注 | `r⃗` → `t⃗`（扫描 "p⃗ + q⃗ = t⃗ also"） |
| p.119 | ch07 §7-8 | `elaborate, the number` → `elaborate the number`（去逗号） |
| p.121 | ch07 | `of paint and of mountains` → `of paint and mountains` |
| p.142 | ch08 §8-9 | `labeling` → `labelling`（英式拼写被美式化） |
| p.151 | ch08 | `in a jeweler's window` → `in the jeweler's window` |
| p.151 | ch08 | `volume: here` → `volume; here` |
| p.152 | ch08 | 补 `even`：`but even exactly the same numbers` |
| p.155 | ch08 | `today: the frontier` → `today; the frontier` |
| 书末 | answers Ch9 #23 | 删多出的 `it is` |

页界与分段：ch08 p.132 跨栏长句被拆成两段，合并并删误置的 `// p.132`；ch08 §8-10 标题处的 `// p.142` 移到 `When we are dealing…` 前；ch09 删误置的 `/* p.173 */`（Brownian 处仍在 p.172）。

### 裁定（项目负责人委托主会话裁定，2026-11-25，可推翻）

1. **p.84 Fig. 6-3(a)(b) 的 `#unclear[1 ?]`**：800 dpi 放大，竖箭头左侧为带钩竖线（转向后的箭头帽），右侧紧贴横置粗体字形；读作**逆时针转 90° 的 r⃗**（把握约 85%，与图题、正文 r⃗ + s⃗ = t⃗ 吻合）。`#unclear` 与 TODO 已清除，改为旋转的 r⃗。
2. **p.128 `suface`、p.130 `Ten-nesssee`（三个 s）**：原书印刷错误，源码已作 `surface`、`Tennessee`，现补源码注释 `// 原书作 …` 并在此登记，保留订正。
3. **p.137 脚注 `A³`**：扫描无圈，与 p.300 同类，照录为 `A`（`"/A"^3`、`40,000 "A"^3`），不改 `Å`。
4. **p.39 题 25(a) `4.24 m`**：小点无法判为句点，照源码。
5. **折线精度（Fig. 5-22/25/26/31/33/34）、Fig. 7-1b 改位图**：不属文字订正，留作插图修订批次。

### 图形重绘（2026-11-25，已合入，主会话对照扫描逐张核验）

| 图 | 页 | 改动 | 依据 |
|---|---|---|---|
| Fig. 3-12(a)(b) | p.32 | (a) 指针由 5 改为外弧 3 与 4 之间，内尺黑点约 3.7；(b) 补径向臂 0–3、顶部长竖线 0–8、右壁竖尺 0–9，重画圆筒 | 400 dpi 放大；刻度读数为几何量取近似值 |
| Fig. 3-13 | p.33 | 单位方格改为只在手形轮廓内，加密网格三块（左缘、第四指至掌右缘、拇指） | 200 dpi 扫描 |
| Fig. 3-15 | p.38 | 改为 4 支箭头（观察者处左上、垂直、右上，船长处水平向右），船体按扫描重画，去掉自编岸线与灌木 | 400 dpi 放大 |
| Fig. 5-26 | p.69 | x 轴刻度 `50` → `50.0` | 扫描 49.5 / 50.0 / 50.5 |
| Fig. 5-27 | p.70 | 标记点改到 (10 s, 15 m)、(30 s, 35 m)，补两条竖直虚线至时间轴，曲线改平滑、终点约 (41 s, 40 m)，Δx/Δt 标签不旋转 | 300 dpi 读数：8.7 px/m、17.25 px/s；上点 34.7 m、终点 40.0 m（子 agent 初读 36.3、42，主会话复量后改） |
| Fig. 6-10b | p.87 | 补 (52,20) 处黑点，共 5 个 | 扫描 ¼A 短箭头两端各一点另有 3 点 |
| Fig. 6-11(b) | p.88 | v_w 长度由约 v_a 的 3/5 改为 1/5，比例尺刻度重排 | 扫描量得 v_a 约 175 px、v_w 约 34 px |
| Fig. 6-12(b) | p.89 | v_c 与 "½ mi/hr" 合并为一个标签，v_w、"1 mi/hr"、v_b 位置调整 | 扫描 |
| Fig. 9-2 | p.162 | 棱长标注 10⁻⁶ → 10⁻⁹（5×10⁻⁹ m），同步更正源码注释；正文 "5×10⁻⁶ meter" 不动 | 扫描 + 分子数密度反算 |
| Fig. 9-10 | p.168 | 单位标注改为真文字分式 cm. mercury / molec./m³，刻度 0.5 → 0.50 等 | 扫描 |

仍留作画法差异、未改：Fig. 9-2 的分子画法与后棱线型；Fig. 9-10 相点框间距；Fig. 3-12 标签未沿弧旋转；Fig. 6-11(a) 标签位置粗糙；Fig. 5-22/25/26/31/33/34 的曲线精度与 Fig. 7-1b 的位图化。

### 待处理：图形与扫描不符（尚未改）

Fig. 5-23、5-25（虚线与曲线终点偏差）；Fig. 8-15、8-21b；Fig. 10-2 (b)(c)(d)。

## 十三、Part II–IV 独立复核与文字订正（2026-11-25）

> 10 个子 agent 按章对照原扫描独立复核 p.178–659（第 10–34 章），并**只应用「文字／标点／页界」类订正**；数字、公式、符号、单位、图内容、强调口径及需裁定项**一律未改**，列在各组「未改清单」，留待数字阶段与图形阶段。
>
> **证据强度（如实说明）**：A、E、F、H、I 的条目多经 250–500 dpi 放大；B 的 7 条只依据 130 dpi 整页（均为页界或漏句，风险低）；G 的 27 条依据上阶段放大确认的清单；**J（ch32–34）199 条为 170 dpi 整页读图加 PDF 文字层独立吻合，仅 `Düker`/`Biprisma` 等少数放大**，主会话抽查 p.625、p.628 与改后源码一致，其余未逐条复看。
>
> 整书编译：971 页、361 条书签，无错误无警告；`just todo` 无遗留。子 agent 完整报告在本机 `build/recheck/A.md…J.md`（不入库）。

### 推翻既有登记（录入错误，非原书错误）

| 原登记 | 结论 | 依据 |
|---|---|---|
| 第 87 行 ch32 p.606/607 | 括号不配对＝漏录 `(They`；`hydrogen gas made to glow` | J 组 300 dpi |
| 第 88 行 ch33 习题等 8 处 | 多数是录入错误，已按扫描改 | J 组 |
| 第 94 行 ch34 习题 8 处 | 多数是录入错误，已按扫描改 | J 组 |
| 第 309 行 ch33 p.628 `Biprismo`/`Dücker` | 扫描为 `Biprisma`/`Düker` | J 组 500 dpi；主会话 110 dpi 复看 p.628 |
| 第 77 行 ch29 p.532 | `the plates discharging` 是行末断字之误，扫描为 `discharge;` | I 组 250 dpi |

### 与既有登记冲突、尚未改动（需后续裁定）

- 第 74 行 ch25 题 11：扫描为 ⅖、⅗（数字，待数字阶段）。
- 第 351/352 行 Fig. 19-10、19-19：E 组认为订正方向与扫描相反（图形，待图形阶段）。
- ch33 习题 17 被误加星号、习题 18 的 `10⁶` 应为 `10⁷`、ch33 `10 mm²`/`10^14`/`34-3`、ch34 p.656 公式漏分子 `m` 等（数字类，已列 J 组未改清单）。

### A 组（ch10–11）变更记录


#### 已改
| 章 | 印刷页 | 源码行 | 类别 | 改前 → 改后 | 依据 |
|---|---|---|---|---|---|
| ch10 | p.182 | 49 | 标点 | `the music: the noise` → `the music; the noise` | 第一阶段 4x 放大（约 800 dpi 等效）确认分号 |
| ch11 | p.189 | 28 | 文字 | `A single piece of glass seems` → `A single piece of the glass seems` | 200 dpi 看图确认，第一阶段高置信度；终校独立同见 |
| ch11 | p.193→194 | 93 | 页界/断词 | `elec-/* p.194 */ tric` → `elec/* p.194 */tric` | 扫描行末 `elec-`、次页 `tric`，TERMINOLOGY 断字还原 |
| ch11 | p.195 | 119 | 标点 | `(Fig. 11-9 (a))` → `\[Fig. 11-9 (a)\]`；`(Fig. 11-9 (b))` → `\[Fig. 11-9 (b)\]` | 扫描外括号为方括号（Typst 中以 `\[` `\]` 转义） |
| ch11 | p.199 | 题 19 | 漏录 | (b) 后补 `(c) Extend (a) to an astronaut traveling close to the next nearest star, from which the light requires 4.3 years to reach us.` | 扫描 p.199 右栏栏顶，第一阶段看图确认 |
| ch11 | p.198/199 | 203 | 页界 | `// p.199` 由题 14 前移到题 17 前 | 扫描 p.198 含题 9–16，p.199 起于题 17 |
| ch11 | p.199 | 237 | 标点 | `A classic describing` → `A classic, describing` | 第一阶段 4x 放大确认逗号 |

#### 推翻既有登记
无。

#### 未改清单（超出本阶段范围，交主会话）
- ch11 :13 p.188 数字：`600 degrees Celsius` → 扫描 `800 degrees Celsius`（高；数字类，未改）。
- ch11 :26 p.189 强调：`_transparent_` 扫描为正体（高；强调类，未改）。
- ch11 :93 p.194 强调：`ultraviolet` 扫描为斜体，源码正体（高；强调类，未改）。
- ch10 Fig. 10-2（figures/ch10-figures.typ）图内容：(d) 多出 1/2 meter 段；(b) 第二把米尺应伸出桌缘；(c) 末端应顶桌缘；文件头注释同步订正（图内容类，未改）。
- 答案区 answers.typ：本人负责章无差异，无需改。


### B 组（ch12–13）变更记录


依据：B.md 中置信度「高」条目，均为页界标记或漏录文字。

#### 已改
| # | 章 | 印刷页 | 源码行（改前） | 类别 | 改动 | 依据 |
|---|---|---|---|---|---|---|
| 1 | ch12 | p.203/204 | 55 | 页界 | 删去 `if the/* p.204 */ two eyes` 中的标记，改为 `if the two eyes` | 130 dpi 整页，p.203 左栏尾 "and if the"、右栏首 "two eyes" 同页 |
| 2 | ch12 | p.204 | 63–65 | 页界 | `// p.204` 由 fig 12-7a 前移到 "There are many clues…" 段前 | 130 dpi，该段在 p.204 右栏顶 |
| 3 | ch12 | p.207/208 | 144 | 页界 | `pencils/* p.208 */ of light` 改为 `pencils of light`；标记移到 `equally/* p.208 */ smoke-filled` | 130 dpi，p.207 右栏尾 "equally"，p.208 首 "smoke-filled" |
| 4 | ch12 | p.209/210 | 179、185 | 页界 | 删 `therefore/* p.210 */ very important` 的标记；在 `mixing/* p.210 */ the two methods` 处加标记 | 130 dpi，p.209 右栏尾 "mixing"，p.210 首 "the two methods" |
| 5 | ch13 | p.233/234 | 388、392 | 页界 | 删 `all of/* p.234 */ the light` 的标记；在 `was the limit/* p.234 */ approached` 处加标记 | 130 dpi，p.233 右栏尾 "was the limit"，p.234 首 "approached" |
| 6 | ch13 | p.237/238 | 501、523 | 页界 | 删行 523 的 `// p.238`；在习题 11 `at an angle/* p.238 */ of incidence` 处加标记 | 130 dpi，p.238 以 "of incidence of 40°" 开头 |
| 7 | ch12 | p.219 | 397 | 漏录 | 习题 29 "demonstrate the following facts" → "demonstrate the following facts by suitable constructions." | 130 dpi，p.219 右栏下段末，文字清晰 |

#### 推翻既有登记
无。

#### 未改清单（交给主会话）
- ch12 Fig. 12-19 补两个 α（图内容，不可改）。
- ch13 Fig. 13-4 短水平参考线（图内容）。
- ch13 Fig. 13-13 图题 "non-parallel" vs "nonparallel"（行末断字，中置信度；未改）。
- ch13 `sin i/sin r = const` 的 const 斜体（强调口径）。
- 答案区 12-25 的 `S_0` 疑为 `S_o`（符号，且答案区禁改）。


### C 组（ch14–16）变更记录


#### 已改（1 条）
| 章 | 印刷页 | 源码行 | 类别 | 改前 -> 改后 | 依据 |
|---|---|---|---|---|---|
| ch16 | p.276-277 | ch16.typ:180-187 | 页界 | "In a wave model of light" 后空行、`// p.277`、Fig.16-18、空行、"there must be at least one great difference…"（句子被拆成两段）-> `In a wave model of light/* p.277 */ there must be at least one great difference between light waves and water waves.` 单段，Fig.16-18 移到该段之后 | 本阶段 p.276-277 看图：该句跨页连续，同一段 |

#### 推翻既有登记
无。

#### 未改清单（给主会话）
- ch15.typ:37、:169：`$1/4$` -> `$1/24$`（数字，不在范围）。
- ch16 Fig.16-9 漏图（不在范围）。
- 重绘图问题：14-2(多余文字)、14-5、14-7、14-10、15-6、15-8B、15-9、15-14、15-15、15-18、16-1、16-4、16-5、16-8、16-12、16-15、16-23（不在范围）。
- 答案区 answers.typ：ch14-16 条目无文字/标点差异，无需改。
- 本阶段无其他文字/标点类差异。


### D 组（ch17–18）变更记录


#### 已改
1. ch18｜图版 18-F（PDF 325）｜ch18.typ:267｜文字｜`Bright interference seen in red light …` → `Right: interference seen in red light …`｜350 dpi 放大确认（阶段一）。
2. ch18｜图版 18-H 说明（PDF 326）｜ch18.typ:331 之后新增｜漏录｜新增 `#sidebar` 录入标题 `How a Colored Diffraction Pattern Is Formed by White Light` 及两段说明全文（`From top to bottom in Fig. 18-H …` 至 `… how the white light pattern is formed.`）｜300 dpi 放大逐字录入。标题用 sidebar 内粗体，不进目录。

#### 推翻既有登记
无（REVISIONS.md:197、198 为"待修订/待补录"，现落实；登记行需主会话改为已完成）。

#### 未改清单
- ch18 Table 1 B 部分：Neon 的 `6402.2` 应与 Mercury／Potassium 表头同一行（ch18.typ:120–130）。属数字／表格，交主会话。
- ch17 Fig. 17-7 位图裁剪残缺；Fig. 17-8、17-10、17-11、17-19、17-22、17-23、17-20、17-17 及 ch18 Fig. 18-2、18-3、18-8、18-9、18-10 等图内容问题（含 bezier 参数顺序）：图类，不在范围。
- 答案区无需改动项。


### E 组（ch19–20）变更记录


依据：均为 300 dpi 以上放大扫描确认（复核阶段 z*.png，p.325 另以 350 dpi 补看）。

| # | 章 | 印刷页 | 源码行 | 类别 | 改前 → 改后 |
|---|---|---|---|---|---|
| 1 | ch19 | 319 | 40 | 标点 | `associate with the cause of motion?` → `associate with the "cause of motion"?`（Typst 直引号，渲染为弯引号） |
| 2 | ch19 | 323 | 93 | 文字 | `with the stretch in the spring` → `with the stretch of the spring` |
| 3 | ch19 | 323 | 93 | 标点 | `(Fig. 19-6 a)` → `[Fig. 19-6(a)]` |
| 4 | ch19 | 325 | 193 | 标点 | `time interval $Delta t$ and it is greater` → `$Delta t$, and it is greater` |
| 5 | ch20 | 336 | 60 | 标点 | `called a field, and in particular` → `called a field; and in particular` |
| 6 | ch20 | 337 | 88 | 文字 | `directed downward.` → `directed down.` |
| 8 | ch20 | 341 | 194 | 文字 | `The direction of motion is the direction` → `The direction of a motion is the direction` |
| 9 | ch20 | 346 | 286、288 | 图题文字 | `showing the paths a body would follow` → `showing the paths that a body would follow`（// FIG 注释与 caption 两处） |

#### 推翻既有登记
无。

#### 未改清单（交主会话）
- ch20 p.337 Table 2 第 11 行多出 `[32], [9.6]`（数字/表格，范围外）。
- Fig 19-10、19-19、20-20 图形；Fig 20-5/20-6 刻度文字；Fig 20-18/19 标签等（图内容）。
- REVISIONS.md 第 351、352 行与扫描相反（涉图，仅列出，不动）。
- 答案区：无需改动。


### F 组（ch21–22）变更记录


#### 已改（文字，均 300 dpi 放大确认）
| 章 | 印刷页 | 源码行 | 类别 | 改前 → 改后 | 依据 |
|---|---|---|---|---|---|
| ch21 | p.364 | ch21.typ:110 | 文字 | `try various forms as possible orbits` → `try various ovals as possible orbits` | 300 dpi clip `F/z1.png` |
| ch21 | p.369 | ch21.typ:263 | 文字 | `the centripetal forces which keep the planets` → `which kept the planets` | 300 dpi clip `F/z5.png` |
| ch21 | p.376 | ch21.typ:395 | 文字 | `frame of the bicycle outside` → `frame of the bike outside` | 300 dpi clip `F/z6.png` |

#### 推翻既有登记
无（这三处在 REVISIONS/TERMINOLOGY/notes 中没有"照录"登记）。

#### 未改清单
- ch22 p.383 图题 `1/24` → 扫描 `1/48`（数字，不在范围）。
- ch22 p.396 `1/100` → 扫描 `1/200`（数字，不在范围）。
- ch22 p.399 习题 20(a) `v` → 扫描 `V`（符号，不在范围）。
- ch22 p.399 习题 20(c) `t_B,` 疑为 `t_B.`（低置信度，350 dpi 仍不能确认，不改）。
- 全部图内容项（报告差异 8–18：图 21-9 t₂/t₃、22-5/22-19/22-25/22-26 多余标签、22-23、22-20a/b、22-10/12 重叠、21-16 裁剪、21-6 黄底）。
- 答案区无需改动。


### G 组（ch23–25）变更记录


行号为改前行号，见 G.md 对应编号。

#### 已改
| # | 章 | 印刷页 | 类别 | 改前 → 改后 | 依据 |
|---|---|---|---|---|---|
| 1 | ch23 | 403 | 文字 | `side by side, but that would` → `and that would` | 看图 |
| 2 | ch23 | 405 | 标点 | `transfer of energy: work is done` → `energy; work is done` | 看图 |
| 3 | ch23 | 406 | 文字 | `This is the energy transferred` → `This work is the energy transferred` | 看图 |
| 4 | ch23 | 407 | 标点 | `half the distance. You will get` → `distance; you will get` | 看图 |
| 5 | ch23 | 411 | 文字 | `still further` → `still farther` | 300 dpi |
| 6 | ch23 | 412 | 标点 | `center of mass. It represents` → `mass; it represents` | 看图 |
| 7 | ch23 | 412 | 文字 | `for the same separation` → `for this same separation` | 300 dpi |
| 8 | ch23 | 413 | 标点 | `interaction: that is,` → `interaction; that is:` | 300 dpi |
| 9 | ch23 | 413 | 标点 | `to another. Just as` → `to another, just as`（`FΔx` 的下标属公式，不改） | 300 dpi |
| 10 | ch23 | 416 | 文字 | `much the same way` → `much this way` | 300 dpi |
| 11 | ch23 | 416 | 文字 | `determine the mass of the invisible and the initial` → `determine the mass and the initial` | 300 dpi |
| 15 | ch24 | 422 | 文字 | `the law of the conservation of momentum` → `the law of conservation of momentum`（仅首段） | 看图 |
| 16 | ch24 | 423 | 标点 | `intermediate compressions the energy` → `compressions, the energy` | 看图 |
| 17 | ch24 | 426 | 标点 | `lose kinetic energy while` → `energy, while` | 看图 |
| 18 | ch24 | 430 | 标点 | `lost: the bills` → `lost; the bills` | 看图 |
| 19 | ch24 | 432 | 文字 | `direction of the motion has changed` → `direction of motion has changed` | 300 dpi |
| 21 | ch24 | 434 | 文字 | `in order to escape entirely` → `in order for it to escape entirely` | 看图 |
| 22 | ch24 | 436 | 标点 | `earth: if the satellite` → `earth; if` | 看图 |
| 23 | ch24 | 438 | 文字 | `acceleration of the block greatest` → `block the greatest` | 400 dpi |
| 28 | ch25 | 446 | 图题 | `The arrows show how far` → `The arrowheads show how far`（caption 与 FIG 注释） | 400 dpi |
| 29 | ch25 | 452 | 文字 | `suddenly, apparent` → `suddenly, its apparent` | 350 dpi |
| 30 | ch25 | 453 | 标点 | `change; a hotter` → `change: a hotter` | 看图 |
| 31 | ch25 | 453 | 标点 | `nail; the motion` → `nail: the motion` | 看图 |
| 32 | ch25 | 453 | 文字 | `gravitational force is the same as before` → `forces` | 350 dpi |
| 33 | ch25 | 456 | 文字 | `we had to find ways` → `we have had to find ways` | 350 dpi |
| 35 | ch25 | 459 | 标点 | 题 15(b) (i)(ii) 行末 `,` → `.` | 500 dpi |
| 36 | ch25 | 459 | 文字 | `one mole of helium at 60°C, the other box` → `one mole of hot helium at 60°C, the other box` | 看图 |

#### 推翻既有登记
无（#28 之外均未与登记冲突）。

#### 未改清单（范围外）
- 数字/公式/记号：#9 的 F_xΔx 下标、#12（题 15 `10.0-kg`）、#20（`1(9.8)10`）、#24（`20.0 meters`）、#27（v⊥）、#34（⅖ ⅗，需更正 REVISIONS 第 74 行）、#37（矢量记号）。
- 斜体：#13。曲线图：#14、#26。
- #25（题 27 `newtons` 后点/逗号，低置信）。
- 答案区：无需改。

补充：#36 实际源码为 `60°C; the other box`（分号），扫描为逗号，故同时改 `; `→`, `（改后 `one mole of hot helium at 60°C, the other box`）。


### H 组（ch26–28）变更记录


均已在第一阶段 300–500 dpi 放大确认（高置信）。

| 章 | 印刷页 | 源码行 | 类别 | 改前 → 改后 | 依据 |
|---|---|---|---|---|---|
| ch26 | p.465 | L39 | 文字 | `when ordinarily "uncharged"` → `when ordinary "uncharged"` | 300 dpi 放大 |
| ch26 | p.470 | L101 | 文字 | `slightly nearer to the positively` → `slightly nearer the positively` | 300 dpi 放大 |
| ch26 | p.481 习题 9 | L305 | 文字 | `two identically charged electroscopes` → `two identical equally charged electroscopes` | 300 dpi 放大 |
| ch28 | p.520 | L260 | 文字 | `Since $V$ is the kinetic energy per elementary charge` → `…the potential energy per elementary charge` | 150 dpi 全页 + 第一阶段确认 |
| ch28 | p.525 习题 12(b) | L390 | 文字 | `calibration of this instrument` → `calibration of the instrument` | 150 dpi 全页清晰 |

#### 推翻既有登记
无。

#### 未改清单（交主会话）
- ch28 L242、L252（p.520）：`U_G`、`U_E` → `U_g`、`U_e`（符号；同时 REVISIONS 中"U_E/U_e 原书不一致"登记前提不成立，p.520、p.523 均小写）。
- ch28 L413（p.526 习题 20）：`6.0 times 10^18` → `10^16`（数字；答案 1.7 W 佐证）。
- ch28 L435（p.527 习题 27）：首句 `on the $x$ axis` → `$y$ axis`（图轴字母，按指示列未改）。
- ch28 L195（p.518）：`cal(E) q` 应为 `q cal(E)`（公式）。
- ch27 L235/237/241/247、ch28 L326：单位 `newton·m²` 扫描为 `newton-m²`（符号，需裁定）。
- 图：fig26-7a/b/c 位图裁剪带入正文；ch27-figures.typ L172 `[+ charges on under surface]` 被解析成列表项；其余 CeTZ 图缺失标注（见 H.md）。
- 答案区（answers.typ L566，p.684 ch26 答案 5a）：`Charge flows through the metal rod only onto your hands and through your body` → `Charge flows through the metal rod onto your hand and through your body`（删 `only`，`hands`→`hand`）。


### I 组（ch29–31）变更记录

依据：build/recheck/I.md 的放大核对（250–600 dpi）。源码行号以改前文件为准，按文本定位。

#### 已改
ch29
- p.531 §29-1：`is transferred from` → `is transferred first from`（漏 first）
- p.532：`the plates discharging, the potential` → `the plates discharge; the potential`（见推翻既有登记）
- p.533：`(1 elem. ch.) V where` → `V, where`
- p.540 Fig.29-16 图题（及其 // FIG 注释）：`across the two circuit elements` → `across the circuit elements`
- p.543 题18：`per second` 后补冒号；(d) `which terminal, A or B,` 补逗号
ch30
- p.548 `Figs. 30-6 and 30-7 show` → `Figures 30-6 and 30-7 show`
- p.552 Fig.30-12 图题（及注释）`[Such coils …]` → `(Such coils …)`
- p.560 `Thomson's measurement that clinched` → `…measurement showing the existence of the isotopes of neon that clinched`；`We already know that` → `how`；`describe the equivalent to` → `describe two experiments equivalent to`；`To obtain the mass` → `Now, to obtain the mass`
- p.561 Fig.30-22 图题（及注释）删 `is`：`their speed v = E/B`
- p.562 `short segment d` → `dashed segment d`；`total circulation of B for the path abcd` → `total circulation of the path abcd`；`will produce` → `will simply produce … I + I′ (Fig. 30-27).`
- p.565 `in this experiment` → `in this expression`
- p.568 题14(a) `magnetic field as shown` → `magnetic field, as shown`
- p.569 题32 `uniform magnetic field B =` → `uniform magnetic field of strength B =`
- p.570 题33(c) `at a distance of 1.00 m distance?` → `at 1.00 m distance?`；(d) `all the electrons` → `all of the electrons`
- p.571 小传：Faraday 加 `the ideas of`；Maxwell `Faraday. He developed` → `Faraday; he developed`；Hertz `electrical oscillators` → `electric sparks`；Thomson `theory; … concept of` → `theory: … idea of`；出处 `Maxwell, and Thomson`
ch31
- p.572 `repel other positives` → `repel further positives`
- p.577 `changes: current is induced` → `changes; current is induced`；`(see Fig. 31-8 (b))` → `[see Fig. 31-8 (b)]`
- p.582 `also come out` → `also came out`；Fig.31-15 图题（及注释）`flux; in (c)` → `flux, in (c)`
- p.584 `change in electric field as a change` → `change in the strength of the electric field as a change`
- p.587 `here our circuit is imaginary` → `here our loop is imaginary`
- p.588 `then in the other.` → `then in the other direction.`；`coming out. The energy` → `coming out. Indeed, the energy`；p.591 题16(a) `force on elementary charges` → `force on the elementary charges`

#### 推翻既有登记
- ch29 p.532 "the plates discharging"：notes/ch29-notes.md 第4节、REVISIONS.md 第77行（p.530/p.532/p.536 排印照录条）称原书为 "the plates discharging,"。放大 250 dpi 清楚见 "As elementary charges pass between them, the plates dis-/charge; the potential V also goes to zero"。已按扫描改。该登记中 p.532 一项应删除（p.530、p.536 两项不变）。

#### 撤回
- I.md 第36条（p.574 "Apparently, it"）：源码已有逗号，无需改。

#### 未改清单（交主会话）
- 公式/符号：ch30 p.557 F₁ 链第二括号多 I（应 lB⊥/N）；p.555 Fig.30-15 图题 BIl/−BIl 应为 IlB/−IlB；p.560 qvB 应为 qBv（两处）；p.562 路径撇号 abcd′、d′（三处）；p.564 "where the field is B⃗"、p.566 题6(b) B⃗、p.552 图题 F⃗/B⃗、p.580 E⃗ 等矢量箭头；ch31 p.576 B⊥ 斜体/粗体、p.579 v⃗。
- 单位写法：ch30 p.569 `kV`→扫描 `kv`；p.567 题11 `amperes`→扫描 `amps`。
- 图内容：29-3 多 E、29-6 q 重叠、29-11 "140" 位置、29-19 v_s/v_x；30-7(b)、30-10、30-19、30-21、30-26、30-33、30-35 标注；31-13 公式待核。
- 答案区：未涉及。


### J 组（ch32–34）变更记录


范围：仅文字/标点/拼写/漏词；方法与依据见 J.md（每条扫描页 170dpi 整页读，且与 PDF 文字层独立吻合；标注放大倍数者为 ≥250dpi 放大确认）。源码行号以改前文件为准，用页码+改前原文定位。

#### 已改（章｜印刷页｜类别｜改前→改后｜依据）

- ch32｜p.594｜文字｜`without untangling` → `without untying`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch32｜p.595｜文字｜`by probing at atoms` → `by probing the atoms`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch32｜p.596｜文字｜`come out at the far side` → `come out of the far side`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch32｜p.605｜标点｜`fixed positions, and we change` → `fixed positions and we change`｜300dpi放大
- ch32｜p.605｜漏词｜`(number of nuclei)` → `(the number of nuclei)`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch32｜p.606｜标点｜`center. They move then on a straight line` → `center. (They move then on a straight line`｜300dpi放大
- ch32｜p.606｜漏词｜`therefore bear out` → `therefore also bear out`｜300dpi放大
- ch32｜p.606｜文字｜`tiny but massively positively charged` → `tiny but massive positively charged`｜260dpi放大
- ch32｜p.606｜文字｜`how to estimate the charge on the nucleus and to set an upper limit` → `how to measure the charge on the nucleus and how to estimate at least an upper limit`｜260dpi放大
- ch32｜p.606｜文字｜`The distance of closest approach then decreases.` → `The distance of closest approach decreases.`｜300dpi放大
- ch32｜p.606｜文字｜`but when they do, even small angles` → `but when they do, often small angles`｜300dpi放大
- ch32｜p.607｜文字｜`blink at them.` → `blink at their light.`｜300dpi放大
- ch32｜p.607｜文字｜`collisions and gases` → `collisions in gases`｜300dpi放大
- ch32｜p.607｜文字｜`hydrogen is made to glow` → `hydrogen gas made to glow`｜300dpi放大
- ch32｜p.607｜文字｜`spread through the very large volume` → `spread through the far larger atomic volume`｜300dpi放大
- ch32｜p.607｜文字｜`as a special case, an approximation` → `as a special case, as an approximation`｜300dpi放大
- ch32｜p.608｜文字｜`perpendicularly onto the gold foil` → `perpendicularly into the gold foil`｜300dpi放大
- ch32｜p.609｜标点｜`vs. $theta$, and compare it with Fig. 32-16` → `vs. $theta$ and compare it with Fig. 32-16`｜300dpi放大
- ch32｜p.609｜文字｜`The time intervals of counting were the same for all three experiments.` → `The time interval of counting was the same for all three experiments.`｜300dpi放大
- ch32｜p.609｜文字｜`per square centimeter of target used.` → `per square centimeter regardless of which target was used.`｜300dpi放大
- ch33｜p.612｜漏词｜`We shall examine the experimental` → `We now shall examine the experimental`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.614｜漏词｜`like Millikan spheres` → `like the Millikan spheres`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.614｜文字｜`might come sooner` → `might come no sooner`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.618｜标点｜`for each electron produced a photon` → `for each electron produced, a photon`｜350dpi放大
- ch33｜p.618｜文字｜`the lag in the photoelectric emission` → `the lag in the photoelectron emission`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.619｜文字｜`Some arbitrary combinations` → `Some artful combinations`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.623｜漏词｜`as we think of the pressure in the kinetic theory` → `as we think of the gas pressure in the kinetic theory`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.624｜漏词｜`makes the check on the conservation` → `makes possible the check on the conservation`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.624｜文字｜`discussed in Part II, for the electromagnetic waves` → `discussed in Part II, nor the evidence for electromagnetic waves`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.624｜文字｜`Yet even at these highest radio frequencies, the tiny atomic constant $h$ gives` → `Yet even these highest radio frequencies, with the tiny atomic constant $h$, give`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`photons/sec. Along so many photons` → `photons/second. Among so many photons`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`which we would expect from the wave theory` → `which we would expect on the wave theory`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`At the other extreme, we can still make out the glow of a faint luminous source which sends to the dark-adapted eye` → `At the other extreme, however, we can still make out the glow of a faint luminous source which sends to our dark-adapted eye`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`the photocell are, like the eye` → `the photoelectric cell are, like the eye`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`fluctuating chance arrival` → `fluctuating and chancy arrival`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`that it was in the study of visible-light, and not` → `that it was with the study of visible light, and not`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`of the electromagnetic spectrum, that the photon idea` → `of the electromagnetic wave spectrum, that the photon idea`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜拼写｜`energetically a sizeable event` → `energetically a sizable event`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`have been found in the high atmosphere. They are produced by cosmic-ray particles reacting with atoms of air.` → `have been found in the high atmosphere. There they are produced by cosmic-ray particles reacting with the atoms of the air.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜标点｜`can be employed; and the procedure` → `can be employed, and the procedure`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`we do so by the theory` → `we can do so by the theory`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`It tells us a photon will transfer` → `It tells only the probability that a photon will transfer`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`subject to the law of chance` → `subject to the laws of chance`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜文字｜`we could know at the energy` → `we could know the energy`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.625｜拼写｜`That was naive, and` → `That was naïve, and`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`These probabilities to follow from` → `These probabilities follow from`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`use only parts of that idea that we formerly associated` → `use only part of the ideas that we formerly associated`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`add new ideas about the wave picture` → `add new ideas from the wave picture`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`it is the wave picture that is sufficient` → `it is the wave picture alone`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`We have been forced to make a new picture of light, one which combines some aspects of wave with some aspects of photon` → `We have therefore been forced to make a new picture of light, one which combines some aspects of wave behavior as we previously understood it with some aspects of photon`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`It is no more than the pure electromagnetic picture` → `It is no more true than the pure electromagnetic picture`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`Since light, which we had thought to be a continuous wave, also has particle properties, might it not be that matter, which we had thought to be a continuous particle, has also a wave nature, and has properties associated with matter?` → `Since light, which we had thought was a continuous wave, has also a photon nature, can it be that the particles of matter have wavelike properties associated with them?`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`which changed and refined Newtonian mechanics, extending it to new facts of the world of atoms` → `which changed Newtonian mechanics, extending and refining it to fit the facts of the world of atoms`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`within a single decade of its birth` → `within a single decade from its birth`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`in the light of the improved Newtonian dynamics` → `in the light of the improvements on Newtonian dynamics`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`With such beams the interference patterns look like the optical patterns of diffraction and interference of light of one wavelength.` → `With such beams the intensity patterns look like the optical patterns of diffraction and interference of light of one wavelength—like the patterns we obtain from any kind of waves of one wavelength.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.626｜文字｜`The de Broglie relation holds good` → `This de Broglie relation holds good`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.627｜文字｜`(c) The pattern painted by electrons. (From: Valasek` → `(c) The pattern painted by light. (From: Valasek`｜350dpi放大
- ch33｜p.627｜拼写｜`Elektroneninterferenzen` → `Elektroninterferenzen`｜300dpi放大
- ch33｜p.628｜文字｜`Both experiments use a single slit as the source and produce the effect of waves from two slits.` → `Both show interference fringes from a biprism—a device that takes waves from a single slit as the source and produces the effect of waves from two slits.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.628｜文字｜`through the upper part of the biprism is deflected down and that through the lower half bent up` → `through the upper half is bent down and the lower half bent up`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.628｜文字｜`is made of a fine silvered quartz thread` → `is made by a fine silvered quartz thread`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.628｜文字｜`with respect to the slits.` → `with respect to the slit.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.628｜文字｜`its field lines. The electric fields deflect the streams` → `its electric field lines. The electric field bends the streams`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.628｜拼写｜`H. Dücker` → `H. Düker`｜500dpi放大
- ch33｜p.628｜拼写｜`Biprismo` → `Biprisma`｜500dpi放大
- ch33｜p.629｜文字｜`grating spectrometer` → `grating spectroscope`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.630｜文字｜`a beam of helium directed at a freshly cut` → `a beam of helium directly at a freshly cut`｜400dpi放大(原书疑笔误，按扫描)
- ch33｜p.630｜文字｜`shows the wave nature and the wavelength can be measured.` → `shows the wave nature and the angle measures the wavelength.`｜300dpi放大
- ch33｜p.630｜拼写｜`L. Estermann` → `I. Estermann`｜300dpi放大
- ch33｜p.630｜文字｜`In this experiment, all sorts of particles have been tried.` → `Since this experiment, all sorts of particles have been tried.`｜300dpi放大
- ch33｜p.630｜文字｜`where the slits of the reflecting regions` → `where the slits or the reflecting regions`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.630｜文字｜`Then the neutron waves will come off the grating in a given direction with a definite wavelength` → `Then the neutron waves coming off the grating in a given direction will have a definite wavelength`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.630｜文字｜`the success of the procedure` → `the success of this procedure`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.630｜文字｜`The results are good that we now use neutron interference patterns as patterns to find out` → `The results are so good that we now use neutron interference patterns to find out`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.630｜文字｜`regular net in a crystal` → `regular repetitive array in a crystal`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.631｜文字｜`rotated about a vertical axis` → `rotated about an axis`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.631｜文字｜`further, the reflection will cease` → `further, reflection will cease`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.631｜文字｜`In this diagram it is also` → `The dotted distance is also`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.632｜文字｜`These do not take clear diffraction patterns.` → `These do not make clear the wavelike behavior.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.632｜文字｜`behaved throughout as simple` → `behaved throughout the process as simple`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.632｜文字｜`directly checked to be so` → `directly checked to verify the point`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.632｜文字｜`the de Broglie wavelength which results,` → `the de Broglie wavelength which results is`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.632｜标点｜`is the mass: we can take smaller masses` → `is the mass; we can take smaller masses`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.632｜文字｜`This example shows how wave behavior is essential` → `These examples show that wave behavior is essential`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.633｜文字｜`Subsequently we expect` → `Consequently, we expect`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.633｜文字｜`Exactly where an electron will be found` → `Exactly where the electrons will be found`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜文字｜`wave-like quantity` → `wavelike quantity`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜标点｜`But just as in the photon picture` → `But, just as in the photon picture`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜文字｜`small compared to the dimensions of atoms or small compared to the dimensions of measuring instruments` → `small compared to the dimensions of atoms or of measuring instruments`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜文字｜`the mechanics of Newton works without any important error` → `the mechanics of Newton is without any important error`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜文字｜`These particles cannot be created or destroyed (not in any complacence way` → `Those particles cannot be created or destroyed (not in any commonplace way`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜文字｜`little grains of matter or bullets of matter` → `little grains or bullets of matter`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜文字｜`light-bearing of aether` → `light-bearing aether`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.634｜文字｜`came to feel that added very little to say that space was filled with it.` → `came to feel that it added very little to say that space was filled with aether.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`which we find make up radio or light` → `which we find to make up radio or light`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`waving in and fro` → `waving to and fro`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`carry matter to extremes` → `carry that to extremes`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜标点｜`ripple tank: there is no point in insisting that every feature of the ripple tank be found in atom or photon.` → `ripple tank; there is no point in insisting that every feature of the ripple tank be found in atom or in photon.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`combining these ideas into a new, consistent picture` → `combining these ideas in a new, consistent picture`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`For a physicist willing to face` → `For a physics willing to face`｜300dpi放大(原书疑笔误，按扫描)
- ch33｜p.635｜文字｜`but none by yellow light` → `but none when hit by yellow light`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜标点｜`by blue light? (Section 4)]` → `by blue light? (Section 4.)]`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`are instantly ruined when white light` → `are spoiled instantly when white light`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜标点｜`violet light? (Section 5)]` → `violet light? (Section 5.)]`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜标点｜`used in Fig. 33-9? (Section 5)]` → `used in Fig. 33-9? (Section 5.)]`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`joule per second. He obtained this value by comparing the average blackening of the plate with that produced in 1 second by a candle 2 meters away, with no absorbing screens of smoked glass. From this estimate` → `joule per second. (He obtained that value by comparing the average blackening of the plate with that produced in 1 second by a candle 2 meters away, without any absorbing screens of smoked glass.) From that estimate`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`\(b) From the given flow of energy calculate the average elapsed time between the arrival of one photon and the next. \` → `\(b) Calculate from the given flow of energy the average time that elapsed between the arrival of one photon and the next. \`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`\(c) From the elapsed time, calculate` → `\(c) From the average time, calculate`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`If you were asked "How many photons were in the box at any one chosen instant?", you would like to answer "None most of the time, but on looking again and again and again, you should expect to see one photon in the box on a few occasions." In so many trials, how many?` → `If you were asked, "How many photons are in the box at any one chosen instant?" you would have to answer "None" most of the time, but on looking again and again and again, you should expect to "see" one photon in the box about once in so many trials. How many?`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.635｜文字｜`different photoelectric surface. For example, a metal` → `different photoelectric surface, for example, a metal`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.636｜文字｜`the energy in electron volts of such photon.` → `the energy in electron volts of one such photon.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.636｜文字｜`\(a) the energy in photons of this radiation, if the broadcast power is 10 kilowatts per second; \⏎    #h(1em)\(b) roughly the number of photons received by a receiving set during one vibration of the letter "s" in the audio pattern. (Make` → `\(a) the energy in one photon of this radiation. \⏎    #h(1em)\(b) the number of photons broadcast per second if the radiated power is 10 kilowatts. \⏎    #h(1em)\(c) roughly the number of photons received by a receiving set during one vibration of the letter "s" in the audio pattern, if the receiver is 100 km from the station. (Make`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.636｜文字｜`an inverse square law holds for energy flow—which is not true for any ordinary antenna,` → `an inverse-square law holds for energy flow—this is not true for any ordinary antenna.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.636｜标点｜`area of $1 "meter"^2$ perpendicular to the line of travel of waves, \` → `area of $1 "meter"^2$ perpendicular to the line of travel of waves. \`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.636｜文字｜`(Note: For such a collision the fractional loss of energy is small. $E$ is merely equal to $p c$, so in drawing the vector diagram you can take the photon momenta before and after collision to have practically the same magnitude as the momentum of the photon before collision when you are finding the direction of the electron's recoil. Taking the electron recoil given by that approximation, use` → `(Note: For such a collision the fractional loss of energy is small: $nu'$ is nearly equal to $nu$, so in drawing a vector diagram for momenta you can take the momentum of the photon after collision to have practically the same magnitude as the momentum of the photon before collision when you are finding the direction of the electron's recoil. Taking the electron recoil given by that assumption, use`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.637｜文字｜`at two narrow slits very close together.` → `at two parallel slits very close together.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.637｜文字｜`since light with a wavelength of thousands of angstroms is far too coarse. Yet the equivalent of this pair of slits can be made—has been made and used. The trick is the "biprism"` → `since light has a wavelength of thousands of angstroms. Yet the equivalent of this pair of slits can be made—has been made and used. It is the "biprism"`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.637｜文字｜`100-ev electrons, or as dark marks on a photographic film, or as large pointer readings on some meter attached to an electron collector. What is` → `100-ev electrons (or as dark marks on a photographic film, or as large pointer readings on some meter attached to an electron collector). What is`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.637｜文字｜`Or better quality?` → `Of better quality?`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.637｜文字｜`each carry energy of 40,000 electron volts?` → `each carry 40,000 electron volts of energy?`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch33｜p.637｜标点｜`_The Neutron Story_. Doubleday Anchor, 1959. Science Study Series. (Chapters 3 and 5)` → `_The Neutron Story_. Doubleday Anchor, 1959: Science Study Series. (Chapters 3 and 5)`｜250dpi放大
- ch33｜p.637｜标点｜`_Knowledge and Wonder_. Doubleday Anchor, 1963. Science Study Series.` → `_Knowledge and Wonder_. Doubleday Anchor, 1963: Science Study Series.`｜250dpi放大
- ch33｜p.637｜标点｜`_Accelerators_. Doubleday Anchor, 1960. Science Study Series. (Chapter 3)` → `_Accelerators_. Doubleday Anchor, 1960: Science Study Series. (Chapter 3)`｜250dpi放大
- ch34｜p.638｜文字｜`could never explain the Rutherford atom. The solar system and a hydrogen atom may both` → `could never explain a Rutherford atom. The solar system and the atom may both`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.639｜文字｜`All hydrogen atoms act alike` → `All hydrogen atoms act the same`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.639｜文字｜`suggested by the repetitive behavior` → `suggested by the repetitious behavior`｜300dpi放大
- ch34｜p.639｜文字｜`are the key to the problems of atomic stability` → `are a key to the problems of atomic stability`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.639｜漏词｜`experiment merely because it is easier` → `experiment because it is easier`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.639｜漏词｜`leave the gun with the kinetic energy of one electronic charge` → `leave the gun with kinetic energy of one electronic charge`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.640｜文字｜`find electron speeds and therefore` → `find electron speed and therefore`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.640｜文字｜`electrons arriving at our detector` → `electrons entering our detector`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.640｜文字｜`collisions with the mercury atoms the electrons` → `collisions with the atoms the electrons`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.641｜文字｜`it still accepts only this amount` → `it still accepts exactly this amount`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.641｜文字｜`at which any greater losses can occur` → `at which greater losses can occur`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.641｜文字｜`increasing the bombarding still further` → `increasing the bombarding energy still further`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.641｜文字｜`Above it lie various excited states` → `Above it lie the various excited states`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.642｜文字｜`4.9 electron volts to the mercury atoms in the gas` → `4.9 electron volts to some of the mercury atoms in the gas`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.642｜文字｜`(Remember, that the ground state is the lowest energy state in which the mercury atom is normally found before the 4.9 electron volts of energy is transferred` → `(Remember that the ground state is the lowest energy state, the state in which the mercury atom is normally found before the 4.9 electron volts of energy are transferred`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.642｜文字｜`the rest of the familiar lines of the mercury spectrum reappear` → `the rest of the familiar lines of the mercury spectrum appear`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.642｜文字｜`between the ground state and a higher excitation state` → `between the ground state and its first excitation state`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.642｜文字｜`falls from the first excitation back to the ground state` → `falls from the first excitation state back to the ground state`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.642｜文字｜`it can radiate photons of greater energy` → `it can radiate a photon of greater energy`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.645｜文字｜`that the mercury atom is normally found in its lowest energy level` → `that the mercury atoms are normally found in the lowest energy level`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.645｜漏词｜`The atoms then emit photons whose` → `The atoms then emit the photons whose`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.645｜文字｜`excites only the first excited state of mercury` → `excites only the first excitation state of mercury`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.645｜文字｜`same frequency wherever it is present` → `same frequency whenever it is present`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.645｜标点｜`energy conservation apply: only the` → `energy conservation apply; only the`｜350dpi放大
- ch34｜p.646｜标点｜`lower internal energy state, the final state is the higher` → `lower internal energy state; the final state is the higher`｜300dpi放大
- ch34｜p.646｜文字｜`The evidence of electrons in this matter` → `The evidence of spectra in this matter`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.646｜文字｜`All light, or electromagnetic radiation` → `All light, all electromagnetic radiation`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.648｜文字｜`For higher values of $n$, the energy states` → `For higher values of $n$, however, the energy states`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.648｜文字｜`we just reach the energy at which the electron can just escape` → `we reach the energy at which the electron can just escape`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.648｜文字｜`between these free energy states` → `between these energy states`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.649｜文字｜`Planck's constant $h$, the mass $m$ of the electron, and the charge of the electron.` → `Planck's constant $h$, and the mass $m$ of the electron.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜文字｜`that you find in vibrating strings` → `that you find on vibrating strings`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜标点｜`Look at Fig. 34-8. For example, at` → `Look at Fig. 34-8, for example, at`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜文字｜`a pattern with one loop, two loops, three loops` → `a pattern with one loop between the end supports, or two loops, three loops`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜文字｜`in the same standing pattern. The standing wave stays in place and continues unchanged.` → `in the same fixed pattern. The standing wave stays in place and continues unchanging.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜文字｜`hand induces some of the tube's` → `hand undoes some of the tube's`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜文字｜`two equal traveling waves moving` → `two equal traveling wave trains moving`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜文字｜`send out a train of waves, say, a dozen` → `send out a train of, say, a dozen`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.650｜文字｜`the reflected wave returning from the wall will combine with your forward waves` → `the reflected waves returning from the wall combine with your forward waves`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.651｜文字｜`look for the standing wave patterns which fit that motion` → `look for the standing wave pattern which fits that motion`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.652｜文字｜`And if the wavelength is suitable` → `And if that wavelength is suitable`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.652｜文字｜`standing waves can exist, and only certain` → `standing waves can exist, so only certain`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.652｜文字｜`The wavelength $lambda$ is twice the distance between the walls` → `There the wavelength is twice the distance between the walls`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.652｜文字｜`bigger momenta.)⏎⏎Let me now see that we can find the energy` → `bigger momenta. Therefore this "one loop" wave gives the slowest motion a particle can have.) We can find the energy`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.652｜文字｜`At lower energies the wavelength` → `At lower energy the wavelength`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.652｜文字｜`would allow it to fall indefinitely lower energies` → `would allow it indefinitely lower energies`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.652｜标点｜`a few shortcuts: we shall try` → `a few shortcuts; we shall try`｜350dpi放大
- ch34｜p.653｜文字｜`associated with the circular motion has` → `associated with electronic motion has`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.653｜漏词｜`on top of a maximum and a minimum on top of a minimum (Fig. 34-10)` → `on top of a maximum in the wave displacement and a minimum on top of a minimum (Fig. 34-10)`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.653｜文字｜`extend over some region sideways as well` → `extend over some region sidewise as well`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.654｜标点｜`can stand, and, for the circular` → `can stand; and, for the circular`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.654｜文字｜`Where the expression came from the experimental work of the spectroscopists, it represents the energy states` → `There the expression came from the experimental work of the spectroscopists. It represents the energy states`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.654｜文字｜`ionize the hydrogen atom: 13.6 electron volts. To take a hydrogen atom from its ground state` → `ionize the hydrogen atom; 13.6 electron volts is just the energy necessary to take a hydrogen atom from its ground state`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.655｜文字｜`a nucleus with two elementary charges` → `a nucleus with two positive elementary charges`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.655｜文字｜`is present when an atom of helium` → `is present where an atom of helium`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.655｜标点｜`like that of hydrogen. But with all the energies` → `like that of hydrogen, but with all the energies`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.655｜标点｜`blue-hot stars and in the laboratory` → `blue-hot stars, and in the laboratory`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.656｜文字｜`To understand, then, we must` → `To understand them, we must`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.656｜文字｜`the mass of the nucleus—the deuteron` → `the mass of the deuterium nucleus—the deuteron`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.656｜漏词｜`Spectroscopy is so refined that` → `Spectroscopy is so refined a tool that`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.656｜文字｜`momentum we meet in Part I.` → `momentum we met in Part III.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.656｜文字｜`shows that these other patterns` → `shows that those other patterns`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.656｜文字｜`The success here is important` → `Our success here is important`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.657｜文字｜`picture of standing waves gives us confidence` → `picture of standing wave states gives us confidence`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.657｜文字｜`beginning of our attempt to understand` → `beginning of our ability to understand`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.657｜标点｜`(and an irreducible ground state) but also` → `(and an irreducible ground state), but also`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.657｜标点｜`4.00-electron volt electrons` → `4.00-electron-volt electrons`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.657｜文字｜`an elastic collision between two helium atoms can easily excite one of them to its first excited state, 19.8` → `an inelastic collision between two helium atoms can easily excite one of them to its first excited state at 19.8`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.658｜文字｜`putty balls are lodged on top` → `putty balls are located on top`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.658｜文字｜`from the first excited level.` → `from the first excited energy level.`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.658｜文字｜`to the first excited state shown in Fig. 34-7?` → `to the first excitation state shown in Fig. 34-7?`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.659｜文字｜`_Magnetism—The Education of a Physicist_` → `_Magnets—The Education of a Physicist_`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.659｜文字｜`HOFSTADTER, ROBERT,` → `HOFFMANN, BANESH,`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.659｜拼写｜`ROEMER, ALFRED` → `ROMER, ALFRED`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md
- ch34｜p.659｜文字｜`_Knowledge and Interest_` → `_Knowledge and Wonder_`｜170dpi整页读+PDF文字层独立一致；放大确认见J.md

#### 推翻既有登记
- REVISIONS L87：`See Section 32-2.)` 括号不配对（实为漏录 `(They`，已补）；`hydrogen is made to glow … should emit`（实为 `hydrogen gas made to glow`，已改）。依据：p.606 300dpi、p.607 300dpi 放大。
- REVISIONS L88（ch33 习题 8 处"疑似原书错误"，p.626/630/632×2/634/635/636/637）：其中 p.626、630、632、634、635、636、637 的词句已按扫描改回（见上表）；保留为原书如此的：p.635 `physics willing`（已改成与扫描相同）、p.630 `directly at`（已改为 directly）。
- REVISIONS L94（ch34 p.652–659 习题 8 处）：`lodged`→`located`、`4.00-electron volt`→`-electron-volt`、`elastic`→`inelastic collision`、`state, 19.8`→`state at 19.8` 等已按扫描改。
- REVISIONS L309：p.628 德文 `Biprismo`→`Biprisma`、`Dücker`→`Düker`（500dpi 放大，末字母为 a）。
- REVISIONS L87 另一项 `Louis de Broglie (1892– )` 经确认与扫描一致，未动。

#### 未改清单（交主会话）
数字/公式/符号/星号/节号：
- ch32 p.608 习题 8(a) `arrow(delta)v`，扫描为大写 Δ。
- ch33 p.625 `(see Section 33-3)`，扫描为 34-3；p.625 `10^4 electron volts`，扫描 10^14；p.632 baseball `10^4 times`，扫描 10^14。
- ch33 p.635 习题 2 `1 "mm"^2`，扫描 10 mm²；习题 7 `5×10⁻¹⁰`、`1 second`、`2 meters` 扫描为 5×10⁻¹³、10 seconds、2 yards（本次仅改了其前后的文字）。
- ch33 p.636 习题 17 不应带星号（`#short-problem("33-8")`）；习题 18 `1.0 times 10^6` 扫描为 10⁷；习题 15(e) 符号顺序 ν/ν′ 扫描为 ν′/ν。
- ch33 p.628 Fig. 33-12 图题 `0.0866`，扫描 0.086。
- ch33 p.637 习题 22(a) 漏 `10⁸ electron volts?` 且应为复数 `wavelengths`（含数字，未动）。
- ch33 p.630 脚注内 `λ = h/p`，扫描为 `λ = h/mv`；Fig. 33-13c 脚注星号应挂在图题末（结构）。
- ch34 p.649、652、653 等显示公式末尾句点（扫描有）；p.656 因子公式漏分子 m；p.656 `1 part in 2000` 扫描 `one part`。
- ch34 p.649 `E_n` 方程后句点；ch32 p.608 习题 10 `θ, related`（扫描为句点，需裁定）。
- ch32 p.611 致谢行 `De Broglie: Wide World Photos`（扫描为点状，逗号/句点未能确定）。
强调（斜体）：ch32 p.597 *nucleus*、p.611 五个人名；ch33 p.624 *Physical Review*、p.627 *Handbuch der Physik*、p.632 *can*；ch34 p.641 *excitation energy*/*energy levels*、p.644/655/656 *Physical Review*、p.646 *is*、p.648 *Annalen der Physik*、p.650 *time*、p.657 *either/or*。
图：Fig. 32-6/32-13/32-15、33-4、33-7(+/−反)、33-9、33-12、33-13a/b/c（含 `Beugung von He an LiF, 295° K`、横轴 −20…20°）、Fig. 33-2 y 轴 `occured`（原书错拼）。
答案区（不得改）：ch32 第 4 题 `deflected; tells us`→`deflected, tells us`；第 9 题 `is; nor do we know`→`is, nor do we know`。


### 答案区订正（主会话，`back-matter/answers.typ`）

| 章 | 印刷页 | 改前 → 改后 | 依据 |
|---|---|---|---|
| ch26 题 5(a) | p.684 | `only onto your hands` → `onto your hand` | H 组 300 dpi 放大（主会话未另看） |
| ch32 题 4 | p.685–686 | `deflected; tells us` → `deflected, tells us` | J 组；主会话 200 dpi 看 p.686 确认逗号 |
| ch32 题 9 | p.686 | `is; nor do we know` → `is, nor do we know` | J 组；主会话 200 dpi 看 p.686 确认逗号 |

## 十四、数字／公式／符号类订正（2026-11-25，主会话逐项对照扫描）

> 第十三节之后的数字阶段。**每一项均由主会话亲自渲染扫描目视确认**（页与放大倍数见各行），判定为「录入错误」（扫描≠源码），故直接订正；未能确认者（如答案 12-25 的 `S₀` 是 `0` 还是 `o`）照录不改。符号粗斜体、矢量箭头、`B` 粗体等口径问题仍待负责人裁定。

| 章 | 页 | 订正 | 说明／依据 |
|---|---|---|---|
| ch11 | p.188 | `above 600 degrees Celsius` → `above 800 degrees Celsius` | `600` → `800 degrees Celsius`（后面 1400°F 与之不协调，原书如此，不改） |
| ch15 | p.256 | `intervals of $1/4$ of a second` → `intervals of $1/24$ of a second` | 脚注 `1/4` → `1/24`（400 dpi 放大，分母 24） |
| ch15 | p.265 | `with $1/4$-sec intervals` → `with $1/24$-sec intervals` | 习题 5 `1/4-sec` → `1/24-sec`（300 dpi 放大；与 p.256 的拍摄间隔一致） |
| ch18 | p.300 | `  [], [6402.2], [],↵  [Mercury], [], [Potassium]…` → `  [Mercury], [6402.2], [Potassium],↵…` | 表 1B：Neon 的 `6402.2` 与 Mercury、Potassium 表头同一行 |
| ch20 | p.337 | `  [11], [18.52], [556], [32], [9.6],↵` → `  [11], [18.52], [556], [], [],↵` | 表 2：Δv、加速度两列扫描只有 10 个值（32,31,32,34,33,32,32,32,35,32），第 11 行多出 `32, 9.6`，改为空格 |
| ch22 | p.383 | `between pictures is 1/24 second` → `between pictures is 1/48 second` | Fig. 22-8 图题注释 `1/24` → `1/48` |
| ch22 | p.383 | `between pictures is $1/24$ second` → `between pictures is $1/48$ second` | Fig. 22-8 图题 `1/24` → `1/48`（450 dpi 放大，分母 48） |
| ch22 | p.396 | `about $1/100$ of the original` → `about $1/200$ of the original` | ROCKETS 末段 `1/100` → `1/200`（400 dpi 放大；其余 1/100 为另一处爆发比例，不动） |
| ch22 | p.399 | `what speed $v$ will he acquire` → `what speed $V$ will he acquire` | 习题 20(a) 小写 `v` → 大写 `V`（扫描为大写斜体） |
| ch23 | p.413 | `is given by the work $F Delta x$.` → `is given by the work $F_x Delta x$.` | `F Δx` → `F_xΔx`（下标 x） |
| ch23 | p.419 | `A 100-kg mass moves` → `A 10.0-kg mass moves` | 习题 15 `100-kg` → `10.0-kg` |
| ch24 | p.433 | `$(9.8)(10) = 98$` → `$1(9.8)10 = 98$` | `(9.8)(10) = 98` → `1(9.8)10 = 98` |
| ch24 | p.442 | `20.60 meters` → `20.0 meters` | 习题 20 `20.60 meters` → `20.0 meters`（230 dpi 放大） |
| ch25 | p.448 | `now use the component $m v_z$; and in place of $…` → `now use the component $m v_perp$; and in place o…` | 框内 `mv_z`、`v_z`、`mv_z²` → `mv⊥`、`v⊥`、`mv⊥²`（200 dpi；Fig. 25-2 图题和后文 `v_z` 为扫描如此，不动） |
| ch25 | p.448 | `particular component $v_z$ to the square` → `particular component $v_perp$ to the square` | `particular component v_z` → `v⊥` |
| ch25 | p.458 | `In a certain gas $frac(1,3)$ of the energy of th…` → `In a certain gas $frac(2,5)$ of the energy of th…` | 习题 11 两处 `1/3` → `2/5`、`3/5`（500 dpi 放大；推翻第 74 行「确认为 1/3」） |
| ch27 | p.499–500 | `"newton" dot "m"^2` → `"newton-m"^2` | 单位 `newton·m²` → `newton-m²`（连字符，p.500 放大；与 ch32 已有写法一致） |
| ch28 | p.522 前后 | `"newton" dot "m"^2` → `"newton-m"^2` | 同上，单位连字符 |
| ch28 | p.518 | `$ cal(E) q = (` → `$ q cal(E) = (` | `ℰq` → `qℰ` |
| ch28 | p.520 | `$ U_G = ` → `$ U_g = ` | `U_G` → `U_g`（扫描下标小写） |
| ch28 | p.520 | `$ U_E = ` → `$ U_e = ` | `U_E` → `U_e`（扫描下标小写；推翻「U_E 与 U_e 原书不一致」的前提） |
| ch28 | p.526 | `$6.0 times 10^18$ elementary charges/second` → `$6.0 times 10^16$ elementary charges/second` | 习题 20 `10^18` → `10^16`（扫描 + 书末答案 1.7 W 佐证：2.9×10⁻¹⁷ × 6.0×10¹⁶ ≈ 1.7） |
| ch28 | p.527 | `nailed in place on the $x$ axis, equal distances` → `nailed in place on the $y$ axis, equal distances` | 习题 27 首句 `x axis` → `y axis`（(a) 中的 x axis 不动） |
| ch30 | p.557 | `[(N v (1 "elem. ch."))/l][(I l B_perp)/N]` → `[(N v (1 "elem. ch."))/l][(l B_perp)/N]` | F₁ 推导第二个括号 `IlB⊥/N` → `lB⊥/N`（420 dpi 放大） |
| ch30 | p.560 | `the magnetic force $q v B$; and when these force…` → `the magnetic force $q B v$; and when these force…` | `qvB` → `qBv`（两处；B 的粗体归粗斜体口径，待定） |
| ch30 | p.555 | `the magnetic force $B I l$ and $- B I l$ tend to…` → `the magnetic force $I l B$ and $- I l B$ tend to…` | Fig. 30-15 图题 `BIl` → `IlB`（正文 p.554 `B I l` 未核，不动） |
| ch30 | p.555 | `magnetic force BIl and −BIl tend` → `magnetic force IlB and −IlB tend` | 同上，源码注释同步 |
| ch30 | p.562 | `along the path $a b c d$. The component` → `along the path $a b c d'$. The component` | 路径加撇号 `abcd′`（300 dpi） |
| ch30 | p.562 | `dashed segment $d$ and the contribution from $d$…` → `dashed segment $d'$ and the contribution from $d…` | `d′`、`d′`、`abcd′` |
| ch30 | p.567 | `3.0 amperes, which is placed within` → `3.0 amps, which is placed within` | 习题 11 `amperes` → `amps`（扫描；单位照原书） |
| ch30 | p.569 | `is 20 kV. A small Dry Ice` → `is 20 kv. A small Dry Ice` | `kV` → `kv`（扫描；单位照原书） |
| ch32 | p.608 | `$arrow(delta)v$ must be added` → `$Delta arrow(bold(v))$ must be added` | 习题 8(a) 小写 `δ` → 大写 `Δ`，v 带箭头 |
| ch33 | p.625 | `(see Section 33-3)` → `(see Section 34-3)` | 节号 `33-3` → `34-3`（扫描） |
| ch33 | p.625 | `energies as great as $10^4$ electron volts` → `energies as great as $10^14$ electron volts` | `10^4` → `10^14` |
| ch33 | p.632 | `has a mass about $10^4$ times as much` → `has a mass about $10^14$ times as much` | `10^4` → `10^14`（300 dpi） |
| ch33 | p.628 | `0.0866 angstrom` → `0.086 angstrom` | Fig. 33-12 说明 `0.0866` → `0.086`（含源码注释，400 dpi） |
| ch33 | p.630 | `The de Broglie relation $lambda = h / p$ for hel…` → `The de Broglie wavelength calculated from $lambd…` | 脚注：`relation … h/p` → `wavelength calculated from … h/mv`（150 dpi） |
| ch33 | p.635 | `lands in $1 "mm"^2$ of the film` → `lands in $10 "mm"^2$ of the film` | 习题 2 `1 mm²` → `10 mm²`（330 dpi） |
| ch33 | p.635 | `$5 times 10^(-10)$ joule per second` → `$5 times 10^(-13)$ joule per second` | 习题 7 `10⁻¹⁰` → `10⁻¹³`（330 dpi） |
| ch33 | p.635 | `produced in 1 second by a candle 2 meters away` → `produced in 10 seconds by a candle 2 yards away` | 习题 7 `1 second`→`10 seconds`、`2 meters`→`2 yards`（330 dpi；习题 13(c) 的 2 meters 为扫描如此） |
| ch33 | p.636 | `Is $nu$ very different from $nu'$?` → `Is $nu'$ very different from $nu$?` | 习题 15(e) 次序 `ν/ν′` → `ν′/ν` |
| ch33 | p.636 | `speed is $1.0 times 10^6$ m/sec? (Section 8.)` → `speed is $1.0 times 10^7$ m/sec? (Section 8.)` | 习题 18 `10⁶` → `10⁷`（扫描；按 10⁷ 正合书末答案 0.73 Å，推翻第 305 行「差 10 倍」） |
| ch34 | p.656 | `about 1 part in 2000` → `about one part in 2000` | `1 part` → `one part` |
| ch34 | p.656 | `$ frac(1, (1 + frac(1, M))) $` → `$ frac(1, (1 + frac(m, M))) $` | 因子公式漏分子 `m`：`1/(1+1/M)` → `1/(1+m/M)`（130 dpi） |
| ch33 | p.636 | 习题 17 `#short-problem` 去掉（无星号） | 扫描习题 17 无 `*`、习题 18 有 `*`；同时解释「ch33 正文比答案多 1 条」的差异 |
| ch33 | p.637 | 习题 22(a) 补 `10⁸ electron volts?` 一问，`wavelength` → `wavelengths` | 扫描 |

**核对但不改**：答案 12-25 `S₀`（扫描下标 0/o 无法分辨，照录）；ch30 p.554 正文 `B I l`（未核）；ch23/24 的矢量记号与粗斜体口径；p.649/652/653 显示公式末尾句点（待定）。
**第 74 行（ch25 题 11）、第 305 行（ch33 习题 18）已更正，旧登记已标注。**

## 十五、图类订正（2026-11-25）

> 第十四节之后的图类批次。逐项记录，按处理顺序追加。

| 图 | 页 | 订正 | 依据 |
|---|---|---|---|
| Fig. 16-9 | p.271 | **补录整幅**：此前源码里既无 `#fig` 也无 `#todofig`，整幅连图题漏录。现以上下两张照片合为一张灰度位图 `figures/fig16-9.png`（`crop-figure.py`，p.271，rect 1020,955,1636,1912 @200 dpi），插在第 78 行段落（跨 p.271/272）之后；`#fig` 宽度限 55%（竖长图，100% 会撑满整页）。图题逐字：`Reflection of circular pulse from a straight barrier. In the upper photograph the pulse is approaching the barrier, while in the lower one a part of it has been reflected.`（原书 `circular pulse` 无冠词，照录） | 主会话渲染 p.271：200 dpi 网格定位，300 dpi 放大核图题；成书单章渲染目视核对；ch16 习题「In Fig. 16-9, where is the object source?」的所指现可对应 |
| 技术性（多图） | — | **`bezier` 参数顺序**：CeTZ 0.4.2 签名为 `bezier(start, end, ..ctrl)`，下列调用按 `(起点, 控制点1, 控制点2, 终点)` 书写，曲线被画歪。统一改为 `(起点, 终点, 控制点1, 控制点2)`，坐标值不变：ch13-figures L52–53（Fig. 13 箭头形体）；ch14 L320–321；ch17 L100–105、128、154–155、317–319（Figs. 17-8、17-10、17-11、17-19 等）；ch21 L1039–1040；ch23 L474、544、545、556、566；ch28 L91–92、116、329–330、339、350、355–356；ch29 L338。ch07、ch12、ch27 的 `bezier` 原本即为正确顺序，未动。 | `cetz/0.4.2/src/draw/shapes.typ` 源码；改后渲染对照扫描 |
| Fig. 27（上下板电荷图） | — | `ch27-figures.typ` L172 `[+ charges on under surface]` 被 Typst 当作列表项（渲染成 `1. charges…`），改写为 `[\+ charges on under surface]`，文字照原图。 | 渲染结果 |
| Fig. 17-7 | p.285 | 位图重裁：旧裁剪偏下，缺黑色粗箭头、白色双波峰线被截断。重裁 rect 258,846,892,1304 @200 dpi，箭头、白实线、虚线与两个黑点俱全；右侧浅色竖条为原图自带。 | 扫描 |
| Fig. 21-16 | p.372 | 位图重裁：旧裁剪右缘、下缘不全。重裁 rect 700,715,1685,2060 @200 dpi，含表头 "Satellitum tempora periodica" 至页底签名 "Aaaa2 diffe-"。 | 扫描 |
| Fig. 26-7(a)(b)(c) | p.470 | 位图重裁：旧裁剪带进半栏正文、丢失子图标 (a)(b)(c)。重裁 rect 146,186,920,556 / 146,664,920,1024 / 146,1112,920,1540 @200 dpi，只含照片，三个子图标随照片保留。 | 扫描 |
| Fig. 14-5 | p.245 | CeTZ 重画：旧图 v_u、v_l 共线（θ_u=θ_l，等于没有折射），箭头方向与水平分量方向均与扫描相反。按扫描网格坐标重画：v_u 自右上指向原点（箭头在原点端），v_l 自原点指向左下，更陡（θ_l≈14°）、更长；v_u sin θ_u 水平箭头指向原点，v_l sin θ_l 指向左，两条竖直边箭头向下；θ_u 在原点与顶点各一，θ_l 在原点。标注文字不变。 | 扫描 p.245 @200 dpi 网格 |
| Fig. 14-2 | p.242 | 删去 CeTZ 重绘时自加的两处文字 `incident particles`、`reflected particles`（扫描图内没有任何文字，图题在图外）。其余几何不变。 | 扫描 p.242 |
| Fig. 14-10 | p.251 | CeTZ 重画：扫描为外框内一个右侧开口、内壁不规则（波浪带环）的盒子，右侧开口在光轴处；双凸透镜在右，点光源在光轴最右；光源发出的两条光线经透镜上下缘会聚于盒口，再散向盒内左壁上下角。旧图盒子右侧封闭、透镜画成三条弯线、光线终点不对。按扫描网格坐标重画；图内仅 `light source` 一处文字，不变。 | 扫描 p.251 @100 dpi 网格 |
| Fig. 14-9 | p.250 | CeTZ 重排：元素不变（light source / octagonal mirror / distant mirror / 22 miles），位置与光路按扫描重画——光源在左上，八面转镜（立体八棱柱，下带转轴）在左中，远镜在右上，去程、回程两条长光线自转镜通向远镜（箭头分别朝向远镜、朝向转镜），再由转镜射向左下的观察者；`22 miles` 标注为细实线、沿光路方向、箭头在远镜一端，文字沿线倾斜。旧图 `octagonal mirror` 与 22 miles 箭头重叠。 | 扫描 p.250 @100 dpi 网格 |
| Fig. 15-6 | p.258 | CeTZ 调整（6 格）：①各格两脉冲的位置按扫描量出的起止点重定——第 2 格两脉冲小量重叠（旧图仅相切，无重叠区），第 3 格对齐，第 4 格重叠区右移，**第 5 格为交叉后仍小量重叠**（扫描有一个带 X 形交叉的窄阴影框，且**无箭头**），第 6 格才完全分开；旧图第 5 格已分开并带箭头、第 6 格箭头仍指向相向。②箭头：第 1 格 ⇨（左）⇦（右）相向；第 6 格 ⇦（左）⇨（右）相离，位置按扫描。③脉冲高度改为大脉冲 7.8、小脉冲 5.0（扫描比例）。 | 扫描 p.258 @200 dpi 裁图 |
| 技术性（ch15-figures 脉冲函数） | — | **`pv(..., mirror: true)` 起点跳变**：旧公式在 `x0` 处取值为 `amp`（不是 0），脉冲起点出现竖直边；影响 Figs. 15-6、15-9、15-14、15-15、15-18 中用到 `mirror: true` 的曲线（即此前报告的"凹部出现竖直边"）。改为与非镜像分支同一个连续公式（两端为 0，陡升缓降由 `x0,xp,x1` 的长短决定）。受影响各图随后逐图对照扫描复核（见本节后续行）。 | 渲染 + 扫描 |
| Fig. 15-8 | p.259 | CeTZ 重画（A、B 两图）：A——基线两端粗实线、中间细虚线；四条竖线（x=97/245/387/535 对应的位置）；正脉冲、负脉冲各一条虚线弧（峰、谷分别在第 2、3 条竖线上）；合成粗实线自左基线缓升至第 2 竖线处峰值，中段陡降过零，到第 3 竖线处谷值后回到基线；⇨ 在左上、⇦ 在右下，均为实线空心箭头。B——基线整幅粗实线；**两条虚线弧围成梭形（两端尖端落在基线上，不是整圆）**；中间一条竖实线；两个虚线框空心箭头：⇨ 在左上、⇦ 在右下。旧图 B 为整圆、箭头为实线。`A`、`B` 标注保留。 | 扫描 p.259 @200 dpi 裁图 |
| Fig. 15-9 | p.260 | CeTZ 重画（5 格）：①右侧负脉冲取为左侧正脉冲关于中线 P 的点对称像（扫描如此），各格脉冲位置按扫描量出（峰位 36/50/54/62/80，P=50）；脉冲宽度、高度按扫描比例（缓升段≈24、陡降段≈9.5、高≈14，单位同画布）。②重叠区的细竖线改为画在**正、负两条虚线分量之间**（旧图以合成值为半高，位置与长度都不对）。③箭头位置按扫描：第 1 格 ⇨ 在左上、⇦ 在右侧基线下；第 5 格 ⇨ 在 P 右侧基线上、⇦ 在 P 左侧基线下；④中线 P 为贯穿五格的虚线，`P` 标在顶部右侧。画布宽度限为 60%（竖长图）。 | 扫描 p.260 @200 dpi 裁图 |
| Fig. 15-14 | p.265 | CeTZ 重画：旧图下凹部分出现竖直边、箭头为线箭头。改为连续的正弦形曲线（先上凸、过基线、再下凹），峰位、谷位、高度按扫描；⇨ 为空心大箭头，位于曲线左上方。 | 扫描 p.265 @100 dpi 网格 |
| Fig. 15-15 | p.265 | CeTZ 重画：旧图下幅因 `pv` 镜像分支的 bug 成了带竖直边的倒置"U"形。改为上下两个等大的钟形脉冲（上图峰在左、下图峰在右，右移约 20 单位），⇨ 在上图左上、⇦ 在下图右侧；比例按扫描（高 ≈ 20，两基线相距 ≈ 27）。 | 扫描 p.265 @100 dpi 网格 |
| Fig. 15-16 | p.265 | CeTZ 微调：脉冲位置与比例按扫描（缓升、陡降），⇨ 在脉冲右侧。 | 扫描 p.265 |
| Fig. 15-18 | p.266 | CeTZ 重画（(a)(b)(c) 三幅）：各幅脉冲位置、高度、箭头位置按扫描重量；(b) 左小脉冲带 ⇦、右大脉冲带 ⇨；(c) 左侧小凸起带 ⇦、中间宽而浅的下凹、其下方一个 ⇦、右侧小凸起带 ⇨。旧图 (c) 的凹部因 `pv` bug 有竖直边。 | 扫描 p.266 @200 dpi 裁图 |
| Fig. 16-8 | p.271 | CeTZ 重画：旧图挡板倾斜方向与扫描相反（扫描为自左下向右上约 22°），缺法线与入射/反射脉冲的实体，标签漂浮。按扫描重画：粗黑斜挡板；入射脉冲虚线（自下方近竖直射向挡板，带向上箭头），反射脉冲虚线（向右下，带箭头，约 35° 下倾），细实线法线（向右下约 64°）；角 i（入射与法线）、角 r（法线与反射）各一段弧，i≈r≈30°；入射、反射脉冲上各有一短横线表波峰（原图为白色短条，白底上改用细线示意）；标注 barrier（带引线）/ incident pulse / reflected pulse (later) / normal to the barrier / i / r 位置按扫描。 | 扫描 p.271 @200 dpi 裁图 |
| Fig. 16-12 | p.273 | CeTZ 重画：旧图 B、B′ 行偏移方向相反（向左，虚线向左下）。扫描为 7 条波峰、间距相等；上图 A 行波峰竖线自上而下，虚线自 A 行下端**向右下**斜（短），B 行波峰竖线相对 A 行**向右**移约 1/3 波长；下图虚线同向但更长，B′ 行相对 A 行**向右移一个波长**（即 B′ 第 k 条与 A 第 k+1 条同位置）。`A`、`B`、`B′`、`λ`（带双向箭头，跨相邻两波峰）位置按扫描。 | 扫描 p.273 @200 dpi 裁图（放大确认） |
| Fig. 16-15 | p.274 | CeTZ 重画：旧图缺角 r、`λ₁` 旁的竖直虚线与向上箭头，`wave crests` 无标记，`λ₁` 压在挡板上，A、B 点位置不对。按扫描重画：粗斜挡板（自左下向右上约 42°），A 在挡板下方偏左、B 在上方；B 处一条竖直虚线向下（`λ₁` 标在其右），A 左侧一条近竖直虚线（`λ₂` 标在其左）；角 i 在 A 右侧、挡板与水平之间，角 r 在 B 左下、挡板与竖直虚线之间，各一小段弧；右侧一个向上粗箭头；左侧 `wave crests`（斜置）带一个 Y 形记号和上、下两个小箭头；底部公式 sin i / sin r = λ₁/λ₂ = constant 不变。 | 扫描 p.274 @200 dpi 裁图 |
| Fig. 16-1 | p.268 | CeTZ 重画：扫描为带矩形边框的水面剖面，波面粗线下方整片灰色水体（填满到边框底），两个曲线箭头自 `crests` 指向两个波峰、两个曲线箭头自 `troughs` 指向两个波谷。旧图无边框，且多出一条细波线。按扫描重画。 | 扫描 p.268 @100 dpi 网格 |
| Fig. 16-5 | p.270 | CeTZ 重画：扫描为一个大圆（细线），小段（粗线）位于圆的**最右侧**，半径线**水平向右**、切线**竖直**（旧图小段离开圆弧、半径箭头与切线斜置）。标注 `tangent`（带引线指向切线）、`segment`（带箭头指向小段）、`direction of propagation of segment`（带向上箭头）位置按扫描。 | 扫描 p.270 @100 dpi 网格 |
| Fig. 16-23 | p.279 | CeTZ 重画：旧图缺底部的短横线（入射脉冲，粗线）与 45° 弧，入射箭头起点不对。按扫描：外框内一个直角 V 形粗挡板（尖端在上），竖直虚线自尖端向下，底部一条短粗横线（脉冲），自其中点向上一个箭头；45° 弧在尖端下方、虚线与右臂之间，`45°` 斜置；`barrier` 在左下。 | 扫描 p.279 @200 dpi 裁图 |
| Fig. 17-8 | p.285 | CeTZ 重画：旧图用 `bezier()` 画节线（参数顺序错，成了互相交叉的窄叶状线，不到图顶），并自加了扫描没有的 `S₁`、`S₂` 文字。改为以两波源为焦点的双曲线族（每侧 5 条，顶点间距 λ/2，由扫描量得：焦距 c=70 px、顶点 7.3/22/36.7/51.3/66 px），粗线，延伸至图顶与图框两侧；背景为以两源为心、半径间距 λ 的淡同心圆（裁到图框内）；中央竖虚线、水平虚线贯穿；两源仅以黑点表示，**无文字标注**。 | 扫描 p.285 @200 dpi 裁图 |
| Fig. 17-10 | p.286 | CeTZ 重画：旧图只画了一条畸形节线，另加了扫描没有的 `d` 标注与双向箭头。改为：以 S₁、S₂ 为焦点的双曲线节线（每侧 3 条，由扫描量得 λ/2≈29.5 px、焦距 88.5 px；**右侧第一条加粗并过 P**），中央竖虚线、水平虚线，背景淡同心圆（裁在框内），P 点及线段 PS₁、PS₂，标注 `S₁`、`S₂`、`P`；**无 d**。绘制逻辑与 Fig. 17-8 共用同一个函数 `nodal-field`。 | 扫描 p.286 @200 dpi 裁图 |
| Fig. 17-11 | p.287 | CeTZ 重画：旧图弧线只画一侧、节线成两段短直线、十字零散。改为按扫描：两条粗曲线 n=1、n=2（平滑通过量得的 9 个点），沿线 8 个、7 个十字（弧线交点），S₁、S₂ 在底线上；自 S₁、S₂ 各一条细直线连到 n=1 上的大交点，标注 `n = 1`、`n = 2`、`r + ½λ`、`r`、`S₁`、`S₂` 按扫描位置。 | 扫描 p.287 @200 dpi 裁图 |
| Fig. 17-19 | p.292 | CeTZ 重画：旧图脉冲断成三段（`bezier` 参数顺序错）、箭头只是线箭头。改为带边框的图框内一条连续粗线：左侧平直，缓缓**下凹**，再陡升成一个略冲出基线的**上凸**，右侧平直；框内上方一枚**空心粗箭头**指向右。 | 扫描 p.292 @200 dpi 裁图 |
| Fig. 17-20 | p.292 | CeTZ 重画：旧图圆溢出图框、框在圆内。改为圆被图框裁切（框内可见部分）；S₁、S₂ 各有内圆及外圈同心圆（间距按扫描），点 A、B、C 位置按扫描（A、B 靠近两圆族交点的节线，C 在右上）；标注 S₁、S₂、A、B、C 位置按扫描。 | 扫描 p.292 @200 dpi 裁图 |
| Fig. 17-22 | p.293 | CeTZ 重画：旧图为横长框，`L` 标在竖虚线上，另多出扫描没有的小写 `l`，30° 位置、γ/α/β 夹角关系、直角记号均不对。改为按扫描：竖长图框；顶点（P）在右上，竖虚线自顶点垂直向下至右下，底线（粗实线 d + 向右的虚线）；三条斜线自底线上三点（间隔 d）射向顶点，中间一条粗线并沿线标 `L`（无 `l`）；30° 弧在顶点处、夹在竖虚线与粗线 L 之间；γ、α、β 分别为三条斜线与各自竖直短线的夹角；三底点各有向上短竖线与直角小方块；`d` 为底点间的双向尺寸线。 | 扫描 p.293 @200 dpi 裁图；`build/recheck/D/z17-22*.png` |
| Fig. 17-23 | p.294 | CeTZ 重画：旧图天线斜线向下穿过图框，θ 位置不对。改为按扫描：水平粗线上 A、B 两点；自 A、B 各向**上**一条斜线（均向左倾，B 处与 A 处平行），A 处另有一条竖直细线，θ 为两线间的夹角（弧）；相位调节器（带 `phase adjuster` 两行字，位于框右）在 A 下方的竖线上；A 下方竖线经调节器后向下折向右接放大器左端 C，放大器右端 D 经线向右再向上接 B；`amplifier` 在其下方；标注 A、B、C、D、θ 位置按扫描。 | 扫描 p.294 @200 dpi 裁图 |
| Fig. 18-2 | p.297 | CeTZ 重画：旧图射线成了大半径、伸出图框并互相缠绕的巨大弧线。按扫描画透视示意：三块板（`barrier`、`barrier`、`screen`），第一块板左、下边为虚线，板上一点 `S`；左侧一束近平行的斜细线表示 `white light`；自第一块板右缘一束射线收拢到第二块板上相邻两点 `S₁`、`S₂`；自第二块板右缘一束射线发散到屏，屏上一簇竖直细条纹。原图为白色线条（灰底），在白底上改用细黑线。标注 white light / barrier / S / barrier / S₁ / S₂ / screen 位置按扫描。 | 扫描 p.297 @200 dpi 裁图 |
| Fig. 18-3 | p.298 | CeTZ 重画：旧图右侧只有 7 个 light/dark，波前成放射状大圆弧。改为按扫描：左半以 `source` 为心的同心圆（被图框裁切），右半为以 `S₁`、`S₂` 为心的半圆波前（均限在 barrier 与屏之间）叠成交织图样；`barrier` 竖线中间留两缝；屏侧 **9 个**依次的 `light`/`dark`（light、dark、light、dark、light、dark、light、dark、light），`central maximum` 带引线指向中央那个 light；`source` 带引线指向点源。 | 扫描 p.298 @100 dpi 网格 |
| Fig. 18-8 | p.303 | CeTZ 重画：旧图为横长图，波前线穿过基线向右下延伸，θ 位置不对，`center line` 横排压在射线上。改为按扫描的竖长图：粗基线上一排点源，A、B、C 三个较大点；中心竖虚线，`center line` 竖排旋转；三条近平行射线自 A、B、C 向右上射向 `to P`；波前直线自 A 上方的直角记号连到 C；θ 在中心线与 B 的射线之间，另一 θ 在波前与基线之间；`w` 为 A–C 间双向尺寸线。 | 扫描 p.303 @100/200 dpi |
| Fig. 18-9 | p.303 | CeTZ 重画：旧图有 `outer`（扫描没有），缺 `sources`，θ 只一处。改为：基线与点源（A、B、C 大点），竖虚线 `center line`（旋转），三条射线与 `to P`，波前直线（带直角记号）连到 C；`λ` 与 `½λ` 为沿波前的双向尺寸线；θ 两处（中心线与波前交点处右上、C 处）；`sources` 标在点源下方、`first pair` 带两端箭头的弧自 B 到 C；`w` 尺寸线。 | 扫描 p.303 @200 dpi 裁图 |
| Fig. 18-10 | p.304 | CeTZ 重画：缺 `3/2 λ`。改为：基线上 4 组点源及分隔竖线，区间 `1`–`4`，`w` 尺寸线；5 条近平行射线向右上；波前直线（带直角记号）连到右端点；标注 `2λ`、`3/2 λ`、`λ`、`1/2 λ` 沿射线排列，位置按扫描。 | 扫描 p.304 @200 dpi 裁图 |
| Fig. 18-20 | p.310 | CeTZ 重画：光线几何按扫描——入射粗线射至膜上表面，一部分反射向上（标 `1`），一部分折射入膜，在下表面分为透射（出射线 `a`）与向上反射，再在上表面射出（标 `2`），同时一条虚线（`b`，带箭头）自该点向下穿出；膜为带斜线（阴影）的矩形框；标注 1、2、a、b 位置按扫描。旧图光线倾角与折线形状不符。 | 扫描 p.310 @200 dpi 裁图 |
| Fig. 18-21 | p.310 | CeTZ 重画：膜厚 `½λ` 的尺寸线（上下带横标线与箭头）在左；入射线贯穿膜至下表面，在下表面向上反射至上表面，再由虚线（`b`）向下穿出，透射线 `a`；位置、倾角按扫描。 | 扫描 p.310 @200 dpi 裁图 |
| Fig. 18-22 | p.312 | CeTZ 调整（示意）：补上透镜（`single slit` 后的双凸透镜示意）、虚线两条、60 cm 尺寸线与端线、玻璃板与斜线阴影的位置，元素位置按扫描；眼睛仍为示意（原图为手绘眼），不属内容改动。 | 扫描 p.312 @100 dpi 网格 |
| Fig. 18-23 | p.313 | CeTZ 调整（示意）：`less than 90°` 标注移到狭缝板上方并以斜线指示；平行光线群、灯丝光源 `S`、`straight filament source`、狭缝板与人头侧面（示意）位置按扫描；原图灯泡、手、头为手绘，仍用示意线条。 | 扫描 p.313 @100 dpi 网格 |
| Fig. 19-3 | p.320 | CeTZ 重画：三幅斜面示意按扫描改为——左：A 形支架撑起球所在高端、双线斜板、球后三道运动线、实线箭头沿斜面向下；中：上坡板由右侧 A 形支架撑起、球在低端；右：粗水平线、球及箭头；文字位置与左对齐照扫描（旧图：无支架、单线斜面、虚线箭头、坡度与文字位置不符；新图：含支架与双线斜板，箭头改实线，无灰底） | 扫描 p.320 @200 dpi 裁图 |
| Fig. 19-4 | p.321 | CeTZ 重画：三条轨道按扫描坐标重画——小球虚线路径为一条连续折线（含三处箭头）、顶/中两幅有等高参考虚线且仅从初位置延至末位置圆、末位置虚线圆画在斜面上；第三幅无参考线、路径与地面线长度照扫描；地面双线（旧图：参考线横贯全图、箭头分段、第三幅斜面形状不符） | 扫描 p.321 @200 dpi 裁图 |
| Fig. 19-15 | p.331 | CeTZ 重画：扫描为立起的平板门框与两人拉绳（旧图为立方体盒子）；新图改为平板框（外/内框、四角撑、横档、底座）、两人各两根绳连到框、F⃗₂ 箭头指向左略偏下、F⃗₁ 指向右略偏下（旧图 F₂ 指向左上；人物为火柴人，仅取大致姿态） | 扫描 p.331 @200 dpi 裁图 |
| Fig. 19-16 | p.332 | CeTZ 重画：按扫描改为带外框的高图（0–75 纵轴、0–8 横轴，限宽 55%），直线粗线、过 (≈1.2, 0) 并延伸至约 78，数据点 (2,8)(4,30.5)(6,53)(8,75.5)；坐标轴文字改粗体，纵轴标 “Acceleration (cm/sec²)”（旧图：无外框、直线起点 x=1、点位偏差） | 扫描 p.332 @200 dpi 裁图 |
| Fig. 19-18 | p.333 | CeTZ 调整：m₁、m₂ 方框右移至扫描位置（框内左缘约在外框 44% 处），v⃗₀ 箭头与 m₂ 框中线同高、其标注置于箭头上方（旧图：方框居中偏左、箭头偏低） | 扫描 p.333 @200 dpi 裁图 |
| Fig. 20-1 | p.336 | CeTZ 重画：扫描中内圈 8 支粗箭头画在地球圆盘内（尾在地表、指向圆心）、中圈 8 支短箭头相对内圈错开 22.5° 、外圈 7 支（正下方被图框截去）；“the earth” 粗体；左侧一小黑点（旧图：三圈箭头全部画在圆盘外且角度对齐，外圈 8 支） | 扫描 p.336 @200 dpi 裁图 |
| Fig. 20-3 | p.338 | CeTZ 重画：外框网格图——竖线每 0.5 sec、横线每 5 m/sec，无轴箭头，斜线与阴影三角形右边为粗线，t 与 gt 改为大括号标注，轴标 “Velocity (m/sec)”（纵轴旋转）、“Time (seconds)”（旧图：网格仅整数位、箭头轴、双向尺寸线） | 扫描 p.338 @200 dpi 裁图 |
| Fig. 20-5 | p.340 | CeTZ 重画：刻度文字改为扫描所印 “+1.0 / +0.5 / −0.5 / −1.0”（y）与 “−0.5 / +0.5 / +1.0”（x）（旧图：由数值生成，显示成 1、0.5、−0.5、−1，无 + 号），轴标 “y—axis →”（竖排）、“x—axis →”，轴无箭头，抛物线在 (0.75, −0.7) 处与虚线相交 | 扫描 p.340 @200 dpi 裁图 |
| Fig. 20-6 | p.341 | CeTZ 重画：刻度文字照扫描 y: “+0.5, −0.5, −1.0, 1.5, 2.0”（1.5、2.0 扫描无负号）、x: “−0.5, +0.5 … +3.5”；四条轨迹起点各不同（取自扫描），终点依次约 y=−2.0 / −2.0 / −2.0 / −0.58，标注 v₀ = 1/2/5/10 m/sec 位置照扫描（旧图：y 刻度写成 −1.5/−2.0，轨迹为同点出发的理想抛物线） | 扫描 p.341 @200 dpi 裁图 |
| Fig. 20-7 | p.341 | CeTZ 调整：Δv⃗ = (F⃗/m)Δt 标注由图上方移到箭头右侧，v⃗ 在上、v⃗′ 在下，两箭头起点相同、Δv⃗ 小箭头位于箭头尖端 | 扫描 p.341 @200 dpi 裁图 |
| Fig. 20-8 | p.342 | CeTZ 重画：四幅圆图按扫描坐标重画——(a) R⃗、R⃗′（虚线）、沿圆周的 v⃗Δt 小箭头与顶部旋转弧箭头；(b) v⃗ 实线、v⃗′ 虚线、尖端 a⃗Δt 箭头、左侧向下旋转弧箭头；(c) 小圆内 a⃗ 实线、a⃗′ 虚线、下方向右弧箭头；(d) 大圆、圆心小点、盘缘质点、a⃗（实）a⃗′（虚）、顶部向左弧箭头（旧图：(b) 的 v⃗/v⃗′ 方向与标注位置不符、(a) 的 vΔt 方向错、(d) 无圆心点） | 扫描 p.342 @200 dpi 裁图 |
| Fig. 20-13 | p.347 | CeTZ 重画：无箭头的十字轴；曲线左端急剧上翘并过渡到直线、右端趋平，两端虚线为直线延长（旧图：轴带箭头，曲线两端折线状偏离方向不符） | 扫描 p.347 @200 dpi 裁图 |
| Fig. 20-14 | p.347 | CeTZ 重画：转盘（外圈、纹路圈、中心标签圈与小孔）、盘缘实心质点与向下实线弧箭头、左侧粗虚线弧箭头与两处虚线圆位置、弹簧左疏右密并在右端加墙、弹簧上三处虚线圆位置与两条投影虚线、左侧回钩箭头与右侧向左箭头照扫描（旧图：同心圆数量、虚线圆位置、弹簧疏密、箭头方位不符） | 扫描 p.347 @200 dpi 裁图 |
| Fig. 20-15 | p.348 | CeTZ 重画：轴无箭头，加 P 处沿圆周的切向小箭头，“y—axis”竖排，“x—axis”，m 位置约 35°（旧图：轴带箭头、无切向箭头、m 在 28° ） | 扫描 p.348 @200 dpi 裁图 |
| Fig. 20-16 | p.348 | CeTZ 重画：左右两个相似直角三角形按扫描比例（右三角形 F⃗ₓ 向左水平、F⃗ 斜向左下），两三角形各加夹角小弧，F⃗ = −(m4π²/T²)R⃗ 置于 F⃗ 右下方 | 扫描 p.348 @200 dpi 裁图 |
| Fig. 20-17 | p.349 | CeTZ 重画：轴无箭头，x⃗ 改粗虚线箭头，N 处加直角标记，P 处加沿圆周切向小箭头，标注 y、x、P、N 位置照扫描（旧图：轴带箭头、x⃗ 实线、无直角标记与切向箭头） | 扫描 p.349 @200 dpi 裁图 |
| Fig. 20-18 | p.349 | CeTZ 重画：摆线加粗，equilibrium position 弧改为以悬点为圆心的长弧并穿过摆球，“equilibrium position” 标注加指向平衡点的弯箭头，“vertical” 竖排（旧图：弧太短、无箭头、标注位置偏移） | 扫描 p.349 @200 dpi 裁图 |
| Fig. 20-19 | p.350 | CeTZ 重画：d⃗ 为从竖直线到摆球的水平箭头、s⃗ 为从平衡点到摆球的箭头（旧图：d 为虚线、s 与其重叠），长弧、平衡位置弯箭头 | 扫描 p.350 @200 dpi 裁图 |
| Fig. 20-20 | p.350 | CeTZ 重画：左三角形——mg⃗ 竖直粗箭头、F⃗ₛ 垂直于绳的粗箭头、沿绳的虚线、直角标记与小角度标记；右三角形——vertical 虚线、粗斜边 l、粗水平边 d、直角标记与角度标记（旧图：左三角形几何完全不符） | 扫描 p.350 @200 dpi 裁图 |
| Fig. 20-22 | p.353 | 改为灰度位图：扫描为带陆地轮廓的雕版地球仪插画与悬挂摆、自转弯箭头，原 CeTZ 为极地俯视同心圆，几何完全不符；改为 scripts/crop-figure.py 裁图 fig20-22.png（图内无文字），fig-20-22() 直接返回 image（旧图：极地俯视同心圆；新图：位图） | 扫描 p.353 @200 dpi 裁图 |
| Fig. 20-23 | p.355 | CeTZ 重画：四根等长弹簧（销 A、B 位于每侧两根之间，销为带 T 顶的竖杆并穿过滑轨）、中间小方块 puck、粗水平滑轨、两侧斜线影线墙、外框（旧图：弹簧长度不等、puck 过大、滑轨为细线、无 T 形销顶） | 扫描 p.355 @200 dpi 裁图 |
| Fig. 20-24 | p.356 | 改为灰度位图：扫描为带人物（J、H′、I′）、桌椅、旋转平台的透视线条插画，原 CeTZ 为极简示意；改为 crop-figure.py 裁图 fig20-24.png（含图中 J、H′、I′、A′、B′、C′、D′、C、A、D、ROTATING PLATFORM 等标注），fig-20-24() 直接返回 image（旧图：简化 CeTZ 示意；新图：位图） | 扫描 p.356 @200 dpi 裁图 |
| Fig. 10-2 | p.179 | CeTZ 重画：(d) 原作 1 meter + ½ meter + ¼ meter 三段，扫描只有 1 meter + ¼ meter 两段，已删多出的 ½ meter 线段与标注；(b) 第二把 1 meter 伸出桌沿（扫描中尺悬出桌外），(c) ½ meter 尺末端齐桌面右端，桌面透视、桌腿位置与四幅 (a)–(d) 布局按扫描坐标重画（旧图四幅桌子比例与尺段长度、(b)(c) 位置不符；新图按扫描像素比例） | 扫描 p.179 @200 dpi 裁图 |
| Fig. 12-2 | p.201 | CeTZ 重画：光源与障碍物之间改为扫描所示的两条外切线+两条交叉线（交叉线分别延伸到 a、b），障碍物右侧加黑色月牙，屏改为斜置四边形，本影/半影改为中心致密、向外渐稀的点画，补 Light source / screen / obstacle 引线箭头和 c、d 指向箭头（旧图：光线不过切点、障碍物为灰圆盘、点画为两块规则点阵、无引线箭头） | 扫描 p.201 @200 dpi 裁图 |
| Fig. 12-5 | p.202 | 由 CeTZ 火柴人改为扫描裁剪灰度位图 `figures/fig12-5.png`（原图为两人手持细丝的钢笔写实插画，旧 CeTZ 为火柴人草图，与扫描差异过大；`fig-12-5()` 函数保留，章文件不动） | 扫描 p.202 @200 dpi 裁图 |
| Fig. 12-6 | p.203 | 由 CeTZ 草图改为扫描裁剪灰度位图 `figures/fig12-6.png`（原图为人持铅笔、两眼视线会聚的钢笔写实插画；`fig-12-6()` 函数保留） | 扫描 p.203 @200 dpi 裁图 |
| Fig. 12-9 | p.205 | CeTZ 重画：按扫描坐标重画——镜为带斜线的粗条、标注 Mirror 带引线箭头；H、T 两条光线各自入射与反射到眼；虚线延长交于 H'；T 的细（白）光线及其虚线延长；箭 HT 箭头在 H 端、虚箭 H'T' 箭头在 H' 端；标注 H、T、H'、T' 改为扫描的无斜体大写（旧图：光线只有对称两点反射、位置比例不符） | 扫描 p.205 @200 dpi 裁图 |
| Fig. 12-10 | p.205 | CeTZ 重画：按扫描重画——三角形 H'LH 加阴影线，入射线箭头指向 L、反射线箭头向外，法线、i/r 双箭头弧、虚线 LH'、底线 H'MH 及垂线 M，标注 L、M、H、H'、1、2、i、r 位置照扫描（旧图：无阴影三角形、弧无箭头、镜与垂线位置不符） | 扫描 p.205 @200 dpi 裁图 |
| Fig. 12-13 | p.207 | CeTZ 重画：两镜成直角、顶点朝左，镜条带横向阴影线；两条镜面延长虚线；光束改为扫描所示三段阴影色带（烛→镜1→镜2→眼）；虚线自像点（左，黑点）射向第二镜面两点；candle 标注、烛点、眼（旧图：镜位置/朝向、光束均为单线，不符） | 扫描 p.207 @200 dpi 裁图 |
| Fig. 12-16 | p.208 | CeTZ 重画：9 条水平入射线（线中带箭头）、粗黑抛物面镜（焦点 F 在 x≈415、顶点在右），反射线过 F 后继续延伸至左侧并在端点带箭头（旧图：镜曲率与 F 位置不符，反射线止于 F、箭头方向不符） | 扫描 p.208 @200 dpi 裁图 |
| Fig. 12-17 | p.209 | CeTZ 重画：按扫描坐标重画——抛物面镜粗线、锥 AFB 的两条粗边线（A、B 在端点外）、6 条水平黑射线带箭头、6 条自 F 射向镜面带箭头的黑射线、4 条锥内白射线（细线）、F 左侧的深灰小球面镜弧（旧图：5 条黑射线、镜与锥位置不符） | 扫描 p.209 @200 dpi 裁图 |
| Fig. 12-18 | p.210 | CeTZ 重画：4 条入射线（带箭头，与轴成 α）、4 条反射线过 I 并延伸到左端（带箭头）、"to star" 粗箭头、axis 带断口、F、I、α 标注位置按扫描（旧图：3 条入射线、反射线汇于 72,20 而不过共同像点 I，缺 4 条中的 1 条） | 扫描 p.210 @200 dpi 裁图 |
| Fig. 12-19 | p.210 | CeTZ 重画并补两个 α：扫描中 α 共 3 个（入射线与轴之角 α 在 F 左，镜顶点处入射线与轴 α、反射线与轴 α 上下各一）；入射线 2 条带箭头，反射线 2 条（过 F 者平行于轴、射向镜顶者对称折回）；旧图只有 1 个 α、光线几何不符 | 扫描 p.210 @200 dpi 裁图 |
| Fig. 12-23 | p.213 | CeTZ 重画：按扫描——灯泡 H_o 带底座、倒立小灯泡 H_i、4 条光线（水平线、过 F 线、两条反射线延伸至左侧并带箭头）、轴带断口、F 竖线、S_o/S_i/f 三条双箭头尺寸线及竖直界线、粗抛物面镜（旧图：尺寸线位置与箭头、光线终点、F 位置不符，缺界线） | 扫描 p.213 @200 dpi 裁图 |
| Fig. 12-24 | p.213 | CeTZ 重画：物 H_o、像 H_i 改为粗箭头，阴影相似三角形（H_oF 与 F 到镜面），光线过 F 到镜后水平折回带箭头，轴带断口，S_o、f 双箭头尺寸线与界线按扫描（旧图 F 与镜、箭头比例不符） | 扫描 p.213 @200 dpi 裁图 |
| Fig. 12-25 | p.214 | CeTZ 重画：物 H_o/像 H_i 粗箭头，水平入射线与过 F 反射线（延伸至左下并带箭头），两块阴影三角形，small distance 引线箭头，S_i、f 双箭头尺寸线和界线，轴带断口，镜按扫描位置（旧图：缺反射线延伸、small distance 引线、F 位置/像的位置不符） | 扫描 p.214 @200 dpi 裁图 |
| Fig. 12-26 | p.215 | CeTZ 重画：球面（圆心 C）与抛物面（焦点 F）两条曲线同过顶点、上端相切、下端分开；C、F 为黑点、轴为粗线；两个 f 双箭头尺寸线（C–F、F–顶点）；sphere / paraboloid 引线箭头。旧图：曲线 C 为端点、两曲线相离、f 标注与引线位置不符 | 扫描 p.215 @200 dpi 裁图 |
| Fig. 12-27 | p.215 | CeTZ 重画：物为短竖条、像为斜条、镜为双线弧，眼画在左下，自眼的细光线射向像；"Small section of mirror reflecting light from top / bottom of object to eye" 两条标注与引线箭头、object / image 引线按扫描（旧图：物像为带箭头线段、光线折线出射到镜面，与扫描不符） | 扫描 p.215 @200 dpi 裁图 |
| Fig. 12-28 | p.216 | CeTZ 重画：物 H_o（粗箭头）与像 H_i（粗箭头，在右）、F 为黑点；两条主光线（物顶平行于轴入射→过 F 反射并延伸至左；自 F 过物顶→镜面→平行于轴向左，均带箭头）；右侧两条虚线延长交于 H_i 顶；S_o、f、S_i 三条双箭头尺寸线与虚线界线，轴带断口，镜位置按扫描（旧图：缺反射线向左延伸、箭头与虚线延长位置不符、S_o/f/S_i 标注位置不符） | 扫描 p.216 @200 dpi 裁图 |
| Fig. 12-29 | p.217 | CeTZ 重画：带边框；两测量员为黑点，tower 为黑点；粗线 tower→first surveyor（箭头指向测量员）、tower→镜→second surveyor（箭头指向测量员）；镜为细长白矩形；标注位置按扫描（旧图：测量员/塔圆点过大、无箭头、镜画成斜线） | 扫描 p.217 @200 dpi 裁图 |
| Fig. 12-30 | p.217 | CeTZ 重画：带边框；镜为一条粗斜线（右下标 mirror）；入射线（右侧，箭头指向镜）、反射线（左上，箭头向外）、法线均为粗线，直角符号；区域标号 1、2、3、4 位置按扫描（旧图：入射反射位置左右颠倒、无法线粗线、标号位置不符、无直角符号） | 扫描 p.217 @200 dpi 裁图 |
| Fig. 12-31 | p.218 | CeTZ 重画：带边框；轴线、8′–0″ 双箭头尺寸线与竖线、3′–0″ 上下箭头与端线、窗（两端粗线）、粗镜线与向下延伸线、30° 弧、2′–0″ 沿斜向的尺寸标注与外侧箭头、mirror / window 引线（旧图：镜与光线位置错误，缺窗端线、2′–0″ 尺寸线、光源黑点为扫描没有的元素） | 扫描 p.218 @200 dpi 裁图 |
| Fig. 12-32 | p.218 | CeTZ 重画：带边框；潜望镜管（粗线，中间两处 ≈ 断开）、点划线管轴、上下两块带圆点斜条镜面（45°）、45° 弧与延伸线、水平辅助线、4′–0″ 竖向双箭头尺寸线、mirror 两条引线、眼的简图（旧图：入射/出射光线与镜位置不符，缺断开符号和下镜引线） | 扫描 p.218 @200 dpi 裁图 |
| Fig. 13-3 | p.223 | CeTZ 重画：去掉扫描没有的坐标轴箭头与刻度线，网格改为灰底白线；water 虚线改按折射率 1.33 的正弦定律曲线（旧图：折线、终点 46° 偏低，扫描为 90° 处约 48.4°）；glass 实线与实验点位置按扫描量取（旧图取自 Table 1 数值，扫描点位略低），点 10°–80°、线延伸到 90°；标注 air / water / glass 位置按扫描 | 扫描 p.223 @200 dpi 裁图 |
| Fig. 13-4 | p.224 | CeTZ 重画：补上扫描所示两条短参考横线（glass 的 i/r=1.5 实线自 0° 至约 45°；water 的 i/r=1.33 自约 14° 起实线、之前为虚线）；曲线改为 air to glass 实曲线（至 80°，约 1.95）、air to water 虚曲线（至 90°，约 1.85）；去掉坐标轴箭头，白色网格；air to glass / air to water 引线箭头位置按扫描（旧图：无两条短横线，曲线为折线，引线箭头为短小的错位记号） | 扫描 p.224 @200 dpi 裁图 |
| Fig. 13-5 | p.225 | CeTZ 重画：圆（圆心在 P）、法线 BE、粗入射/折射线（箭头：入射端与折射端）、半弦 AC、FD、i 与 r 小箭头记号、A B C P F D E 位置、air/glass 标注，玻璃区白斜线，灰底（旧图：入射线无箭头、光线粗细、i/r 记号和圆位置/大小不符，圆心未在 P、界面位置不符） | 扫描 p.225 @200 dpi 裁图 |
| Fig. 13-6 | p.225 | 删去扫描没有的角 A 弧线标记（其余已与扫描一致） | 扫描 p.225 @200 dpi 裁图 |
| Fig. 13-8 | p.226 | CeTZ 重画：灰底白色玻璃砖轮廓与斜纹；入射/出射光线改为粗线，箭头位于入射段与出射段；两条法线（上段在入口之上、下段在出口之下，扫描中不穿过玻璃全程）；四处角弧 θair、θglass、θglass、θair 位置与标注按扫描（旧图：法线为贯穿虚线，弧线与标注位置、箭头不符，角标注为斜体小字） | 扫描 p.226 @200 dpi 裁图 |
| Fig. 13-10 | p.228 | CeTZ 重画：灰底三层（glass 斜纹、air、water 横短线）与白色界面；粗折线光线（入射段、空气段、水中段，箭头在入射段与末端）；两条短法线（仅在各折点附近，而非贯穿全图）；四个角弧与 θglass、θair、θair、θwater 标注、glass/air/water 层名位置按扫描（旧图：法线为贯穿虚线，空气段折射角度与扫描不符——旧图为一条直线穿过三层，扫描在两个界面各折一次） | 扫描 p.228 @200 dpi 裁图 |
| Fig. 13-12 | p.230 | CeTZ 重画：按扫描——框、水面粗线与水纹、鱼（左下）、岸与松树（水面以上，缩短的树，岸为曲线）、游泳者（水中）及其虚像（水面上虚线）；5 条实线射线（鱼眼→水面→树顶/树腰/树基/游泳者），三条虚线延长到天空中的树虚像（含 3 个箭头）及虚地面曲线（旧图：树画成大三角形、光线终点和虚像位置、游泳者位置均不符，无水面粗线） | 扫描 p.230 @200 dpi 裁图 |
| Fig. 21-5 | p.360 | CeTZ 重画：Earth 原置于大圆内右下偏离圆心，改为大圆（均轮）圆心；均轮弧右端补箭头；本轮 9 个改 8 个、圆心在均轮上；行星粗线轨迹按扫描重画（中段折返成垂直小圈，补三处运动箭头与 9 个位置点） | 扫描 p.360 @200 dpi 裁图 |
| Fig. 21-9 | p.364 | CeTZ 重画：t_2/t_3 标注标反（扫描 t_3 在左上、t_2 在右上、t_1 右下、t_4 左下）；B 扇形原过宽、位置错，改为窄扇形夹 t_2、t_1 于椭圆右端，A 扇形夹 t_3、t_4 于左端；Mars 移至右上并按扫描调整箭头（旧图 B 宽、标注 t_2 左上 t_3 右上；新图与扫描一致） | 扫描 p.364 @200 dpi 裁图 |
| Fig. 21-10 | p.366 | CeTZ 重画：各轨道原为同心圆，扫描为偏心圆、在右侧近乎相切；删去扫描没有的行星黑点；Jupiter/Mars/Earth 三条指示箭头改为扫描的弯指箭头；补各轨道顶部运动方向小箭头；Pluto 虚线段改为纸面以下的上/左半段；宽度限 75% | 扫描 p.366 @200 dpi 裁图 |
| Fig. 21-11 | p.366 | CeTZ 重画：原图公共平面画成菱形且各轨道、Pluto 轨道与扫描不符；改按扫描重画——平面四边（左上、下、右缘，上边在 A 处被 Pluto 轨道断开）、7 条平行平面的扁椭圆（Neptune…Venus，同心）、Pluto 大倾斜椭圆（上方实线、下方虚线）、Jupiter/Mars/Earth/Venus 四条弯指箭头及标注位置 | 扫描 p.366 @200 dpi 裁图 |
| Fig. 21-12 | p.367 | CeTZ 重画：外框原为横向宽矩形且行星标签与球体重叠；改为扫描的竖向窄框（宽高约 2:3），太阳边缘弧、Mercury…Pluto 行星列与右侧标签位置、Jupiter/Saturn 条纹、Uranus/Neptune 新月形阴影按扫描；宽度限 50% | 扫描 p.367 @200 dpi 裁图 |
| Fig. 21-14 | p.370 | CeTZ 重画：原图 Earth/Mars 位置与扫描不符、F_e、F_M 箭头方向/位置错误（F_M 应自 Mars 指向 Sun）、R_1 单向箭头、公式带多余括号；改按扫描——两同心椭圆（外椭圆右端截断）、Earth 在内轨道、F_e 自 Earth 指向 Sun、F_M 自 Mars 指向 Sun、R_1/R_2 双向箭头、公式 F_e=4π²K m_e/R_1² 为分式无括号；宽度限 75% | 扫描 p.370 @200 dpi 裁图 |
| Fig. 22-1 | p.379 | CeTZ 重画：坐标轴原带箭头、"Force"与"(newtons)"分置，改按扫描——轴为无箭头细线、竖排 "Force (newtons)"、"Time (seconds)" 在底部；F 双向箭头与 FΔt、Δt 尺寸线、t₁/t₂ 位置按扫描；宽度限 60% | 扫描 p.379 @200 dpi 裁图 |
| Fig. 22-2 | p.379 | CeTZ 重画：同上去掉轴端箭头、竖排 Force；F₁/F₂ 尺寸线与上端横线、三条虚线竖边（t₁、t₂、t₃）、F₁ 标注原与箭头重叠改按扫描 | 扫描 p.379 @200 dpi 裁图 |
| Fig. 22-3 | p.379 | CeTZ 重画：原为两个并排矩形条与对称正弦曲线，扫描为单个窄条 Δt（右缘虚线）、F 虚线引到曲线、F 双向箭头在窄条左侧，曲线不对称（左缓升、峰偏右、右侧陡落）；轴无箭头、竖排 Force；Δt 无尺寸线（旧图有） | 扫描 p.379 @200 dpi 裁图 |
| Fig. 22-5 | p.381 | CeTZ 重画：删去扫描没有的 "50-kg boy"、"80-kg man" 标注；(a) 男孩与男人原相距甚远、地线与 (b) 人物相撞，改为 (a) 二人相贴站立于同一地线、(b) 另一地线上分开退行；".40 m/sec"、".25 m/sec" 与其下方箭头位置按扫描；宽度限 70% | 扫描 p.381 @100 dpi 页图 |
| Fig. 22-10 | p.384 | CeTZ 重画：原图画布过扁（100×62）、各标注与矢量挤叠重合；改按扫描布局放大——(a)(b) 两图并排、动量标尺 0/0.10/0.20/0.30 在顶部居中、各矢量与带弯指引箭头的标注（p₁ = .559 kg-m/sec、p₁′ = .247、p₂′ = .481、−p₁、p₁′ − p₁ = Δp₁、= Δp₂）位置按扫描，消除重叠 | 扫描 p.384 @100 dpi 页图 |
| Fig. 22-12 | p.386 | CeTZ 重画：原图 (a)(b)(c) 各标尺与矢量图几何失真、(c) 标注为横排且顺序错；改按扫描——三把标尺（0–4 m/sec；0/0.25/0.50 kg-m/sec ×2）、(a) 四条速度矢量交叉、(b) 动量矢量交叉（p₂ 长、p₂′ 更长）、(c) 左右两个动量三角形（p₁、p₂、½P）及竖排 ½P = ½p₁ + ½p₂（碰后同形加撇） | 扫描 p.386 @200 dpi 裁图 |
| Fig. 22-16 | p.389 | CeTZ 重画：原图 (a) 四个速度三角形位置/形状与扫描不符（缺 V₂′ 与 −v_c 方向、V₁/V₂ 位置错），(b) initial momenta 两矢量方向反（扫描二者自两端指向 cm，final 自 cm 指向两端）；改按扫描重画四个三角形（v、−v_c、V）、标尺、分隔线、标注；宽度限 58% | 扫描 p.389 @200 dpi 裁图 |
| Fig. 22-18 | p.391 | CeTZ 重画：删去扫描没有的标注 "1′"、"2a′"、"2b′"；2a/2b 原紧贴分隔线，改按扫描位于左半图中部；碰后 1 球（右上、带拖尾、p₁′ 向右上）与 2a-2b 复合体（右下、带转动弧线、p₂′ 向右下）位置与方向按扫描（旧图 p₂′ 误指向左下）；补球 1 拖尾线 | 扫描 p.391 @200 dpi 裁图 |
| 技术 | — | ch22-figures.typ 新增本地辅助函数 curve-pts（参数曲线点列，同 ch21-figures.typ 内定义） | — |
| Fig. 22-19 | p.394 | CeTZ 重画：删去扫描没有的标注 "t、2t、3t、4t"（钟面左侧）和 "ghost"；"mass Δm thrown at this time" 原在第 2 宇航员附近，改置第 3 宇航员右侧；抛出的黑色小方块原紧贴第 3 宇航员，改为落在 ghost 左方 v_e t 处（带拖尾线）；第 3 宇航员手持黑方块、1/2 宇航员持方块轮廓；钟面指针 0、t、2t、3t 且被指针遮住的刻度字按扫描省略（钟面 1 无 "0"，钟面 2 无 "t"，钟面 3 无 "2t"，钟面 4 无 "3t"）；四条竖分隔线；两段距离标注 v_e t、(Δv)t 按扫描（宇航员仍为简笔人形） | 扫描 p.394 @200 dpi 裁图 |
| Fig. 23-3 | p.405 | CeTZ 重画/调整：立柱左移到画面约 51% 处、变细，椭圆轨迹中心随之移动，石块移到椭圆左前方，F 矢量缩短并紧贴绳旁、$\vec F$ 标注贴近箭头（旧图…立柱偏右 62%、F 箭头偏低偏长、标注远离箭头；新图…与扫描位置一致） | 扫描 p.405 @200 dpi 裁图 |
| Fig. 23-4 | p.406 | CeTZ 重画：方块改为扁平（宽约 2 倍高）、下半部深灰；x 尺寸线改为自左方块中心至右方块中心；右侧 F 箭杆为虚线；$E_K$ 标注加弯曲引线（旧图…方块偏高、x 取方块边缘、F 全为实线；新图…与扫描一致） | 扫描 p.406 @200 dpi 裁图 |
| Fig. 23-5 | p.407 | CeTZ 调整：力曲线关键点按扫描像素重取（起点略出 $x_1$ 左、峰在第 1–2 列之间、谷偏右、末端抬升），七列阴影改为 1–3 深（A、B、C）、4 浅、5 深、6 浅、7 深的交替（旧图…曲线谷过低、4–7 列全浅；新图…与扫描一致） | 扫描 p.407 @200 dpi 裁图 |
| Fig. 23-7 | p.408 | CeTZ 重画：坐标轴改为白色细线（仅 $F$ 阶跃线为黑粗线）、纵轴 Force 标注旋转 90°、阶跃线落到 $d$ 后沿基线向右延伸、$F$ 双箭头靠左、$d$ 尺寸线移到基线下方并带端点竖线；宽度限为 75%（旧图…黑色轴带箭头、$F$ 箭头居中、$d$ 在基线下方两侧短箭头；新图…与扫描一致） | 扫描 p.408 @200 dpi 裁图 |
| Fig. 23-8 | p.409 | CeTZ 重画：按扫描像素逐行重取 $m_1$、$m_2$ 圆点位置与速度箭头末端（旧图…按理想匀变速公式生成，$m_1$ 圆点过早偏右、$m_2$ 起步位置/箭头长度不符；新图…15 行位置与箭头长度均与扫描一致），$m_1$ 圆点大于 $m_2$；$d$ 尺寸线、interaction starts/stops 标注位置按扫描；图内文字与箭头略缩小以免互相遮挡 | 扫描 p.409 @200 dpi 裁图 |
| Fig. 23-9 | p.409 | CeTZ 重画：四段线（$d$、distance 两处）均为双箭头，$m_1$ 圆点大于 $m_2$，下线 $m_1$ 位于 $d$ 左端、distance 标注分居线上下，interaction starts/stops 置右（旧图…单箭头、圆点同大、标注位置不符；新图…与扫描一致） | 扫描 p.409 @200 dpi 裁图 |
| Fig. 23-10 | p.410 | CeTZ 重画：$s$、$\Delta x_2$、$\Delta x_1$、$s+\Delta s$ 均为双箭头并在标注处断开；白色竖线移到 $m_1$（上）与 $m_2$（上下）位置；右侧 “at the beginning of interval / at the end of interval” 左对齐（旧图…单箭头、白竖线位置错、$m_1$ 下线位置偏；新图…与扫描一致） | 扫描 p.410 @200 dpi 裁图 |
| Fig. 23-11 | p.411 | CeTZ 重画：坐标轴改为白色细线、阶跃线为黑粗线并在 $d$ 处落到基线后向右延伸；顶部 $\Delta s$ 改为两侧向内箭头加虚线端线；阴影条上方不超过曲线；基线处加两个黑色三角标记；宽度限 75%（旧图…黑色轴、双箭头尺寸线、无三角；新图…与扫描一致） | 扫描 p.411 @200 dpi 裁图 |
| Fig. 23-12a | p.412 | CeTZ 重画：共用 `force-curve` 改为按扫描取点的 Catmull-Rom 曲线（旧图…smoothstep 形 S 曲线，起止都水平；新图…起点处陡降、约 28% 处折为长而近直的缓坡、末端急降至基线，与扫描一致）；坐标轴改白色细线、Force 旋转、Range of interaction 为双箭头线加虚线端线；宽度限 75% | 扫描 p.412 @200 dpi 裁图 |
| Fig. 23-12b | p.412 | CeTZ 重画：同上共用曲线；Δs 窄条两侧加黑竖线、F 双箭头配水平引线，白色坐标轴；宽度限 75%（旧图…S 曲线、窄条无边线；新图…与扫描一致） | 扫描 p.412 @200 dpi 裁图 |
| Fig. 23-13 | p.413 | CeTZ 重画：同上共用曲线；s 右侧阴影区至曲线末端、s 处黑竖线，白色坐标轴；宽度限 75%（旧图…S 曲线；新图…与扫描一致） | 扫描 p.413 @200 dpi 裁图 |
| 技术 | — | `figures/ch23-figures.typ` 内 `force-curve` 签名改为 `(x0, ybase, w, h)`（像素行坐标，仅 23-12a/b、23-13 使用） | — |
| Fig. 23-14 | p.415 | CeTZ 重画：Po 加指向它的标注箭头与放射状白色箭头，Be 加标注箭头，invisible particles 改为自 Be 向右扩散的白色虚线束且标注倾斜，α particles 弧线箭头改为自标注指向 Po，H 靶标注 H 置右并配白箭头，“hydrogen or other atoms at rest”“protons or other nuclei” 各配弯曲指引箭头（旧图…黑色单条虚线束、无放射线；新图…与扫描一致） | 扫描 p.415 @200 dpi 裁图 |
| Fig. 23-15 | p.416 | CeTZ 调整：滑块改圆角并按扫描比例（更扁），$\vec v$、$\vec F_m$、$\vec F_t$ 箭头位置改按扫描，$\vec F_t$ 标注移到桌带下方并加指向 $\vec F_t$ 的指引箭头，圈 ①② 位置与指引线按扫描（旧图…无 $F_t$ 指引箭头、圈注位置偏；新图…与扫描一致） | 扫描 p.416 @200 dpi 裁图 |
| Fig. 23-17 | p.419 | 改用扫描裁剪位图（`figures/fig23-17.png`，灰度，200 dpi）：原图为带阴影线的钢笔插画（米尺架在木块上；(a) 弧箭头在尺上方、(b)(c) 虚线轮廓），旧 CeTZ 示意图构图不符且弧箭头位置错误；`fig-23-17()` 现返回该图片，宽度 60% | 扫描 p.419 @200 dpi 裁图 |
| Fig. 23-18 | p.419 | CeTZ 重画：坐标轴改为无箭头细线、带刻度（0–4、0–3）、直线加粗、标注字样位置按扫描，宽度限 70%（旧图…带箭头坐标轴；新图…与扫描一致） | 扫描 p.419 @200 dpi 裁图 |
| Fig. 23-19 | p.421 | CeTZ 重画：$\vec F_1$、$\vec F_2$ 改为自圆（干冰盘）圆心出发的粗箭头，90° 弧以圆心为中心（旧图…箭头自圆周出发、圆弧中心错位（`arc` 缺 `anchor: "origin"`）；新图…与扫描一致），宽度限 65% | 扫描 p.421 @200 dpi 裁图 |
| Fig. 23-20 | p.421 | CeTZ 重画：滑块改为上小下大的两块叠放（扫描比例）、$\vec F$ 粗箭头自上块右上角出发，60° 弧以该点为中心且两端带小箭头（旧图…块形与比例不符、弧中心错位；新图…与扫描一致），宽度限 65% | 扫描 p.421 @200 dpi 裁图 |
| Fig. 24-1 | p.423 | CeTZ 重画：七幅小图按扫描像素逐幅重取——斜线填充的大方块、弹簧改为高幅竖直折线（峰数 7/7/9/11/8/7/7，随压缩变密）、地面灰带与右侧凸起的灰色墙块、实心粗箭头、$x = 0$ 竖标、第 3 幅 $x$、$s$ 尺寸线（旧图…小方块无斜线、弹簧低幅、墙为小方块、无灰带；新图…与扫描一致）；图中左侧说明文字照原 | 扫描 p.423 @200 dpi 裁图 |
| Fig. 24-2 | p.424 | CeTZ 重画：力–压缩曲线改为自原点的近直线、约 82% 处急弯向上近乎竖直（旧图…下凹的平缓指数形曲线；新图…与扫描一致）；坐标轴改白色细线无箭头，Force 标注旋转，灰底；宽度限 60% | 扫描 p.424 @200 dpi 裁图 |
| Fig. 24-3 | p.424 | CeTZ 重画：曲线为直线段（至 $x$ 处）后平滑上弯，阴影三角形与 $x$ 竖线按扫描；白色轴、灰底；宽度限 60%（旧图…下凹曲线；新图…与扫描一致） | 扫描 p.424 @200 dpi 裁图 |
| Fig. 24-4 | p.425 | CeTZ 重画：势能曲线自原点水平出发、向右上越来越陡，末端近竖直，不再是对称抛物线；白色轴、灰底；宽度限 60%（旧图…开口向上的完整抛物线；新图…与扫描一致） | 扫描 p.425 @200 dpi 裁图 |
| Fig. 24-5 | p.425 | CeTZ 重画：F = kx 直线上端越过 $F$ 水平线、阴影三角形与竖线按扫描、右侧 $F = kx$ 双箭头靠近竖线并带水平引线、$x$ 尺寸线在基线下方并带端点竖线；白色轴、灰底；宽度限 60% | 扫描 p.425 @200 dpi 裁图 |
| Fig. 24-6 | p.426 | CeTZ 重画：U 实线向两侧延伸到 E 线以上（旧图…止于 E 线）；去掉扫描没有的 $x_2$、$x_1$ 竖虚线；动能抛物线为短虚线、E 为长虚线；坐标轴改白色细线无箭头，$\tfrac12 m v^2$ 改为上下叠式分数；宽度限 70% | 扫描 p.426 @200 dpi 裁图 |
| Fig. 24-7 | p.427 | CeTZ 重画：七个阶段按扫描像素重排位置；“笼”改为开口的顶线（带小凸起）加两侧短竖线，顶线右端延伸为粗速度箭头（旧图…画成闭合矩形笼，箭头另置、位置排布不符；新图…与扫描一致）；斜纹圆为 $m_A$、实心小点为 $m_B$，$d$ 尺寸线带端线 | 扫描 p.427 @200 dpi 裁图 |
| Fig. 24-8 | p.428 | 改用扫描裁剪位图（`figures/fig24-8.png`，灰度，200 dpi）：原图为手绘货车与原子–弹簧/点阵插画，旧 CeTZ 示意图（方框车厢、圆点阵列）与扫描形象差异大；`fig-24-8()` 现返回该图片，宽度 100% | 扫描 p.428 @200 dpi 裁图 |
| Fig. 24-9 | p.429 | CeTZ 重画：力–分离曲线改为按扫描取点的 Catmull-Rom 曲线（旧图…幂函数形缓降曲线；新图…起点陡降、中段长缓坡、末端急降，与 Fig. 23-12/13 同形）；$s$ 右侧阴影与竖线按扫描；白色轴、灰底；宽度限 70% | 扫描 p.429 @200 dpi 裁图 |
| Fig. 24-10 | p.429 | CeTZ 重画：A、B 及虚线末位置圆缩小为圈字母；$\vec F_{B-A}$、$\vec v_A\Delta t$、$\vec F_{A-B}$、$\vec v_B\Delta t$ 均为粗实箭头；$\Delta\vec s_A$ 为白色虚线直角三角形；$s$ 与 $s+\Delta s_A+\Delta s_B$ 为两条带端线的双箭头线并在标注处断开（二者位置、斜率按扫描）；加背景白箭头；宽度限 80%（旧图…圆过大、$s$ 线位置与方向错、$\Delta s_A$ 为黑虚线；新图…与扫描一致） | 扫描 p.429 @200 dpi 裁图 |
| 技术 | — | `figures/ch24-figures.typ` 内 `force-curve` 改为与 ch23 同形的 Catmull-Rom 曲线函数，签名 `(x0, ybase, w, h)`（仅 24-9 使用；原函数已无调用） | — |
| Fig. 24-11 | p.431 | 改用扫描裁剪位图（`figures/fig24-11.png`，灰度，200 dpi）：原图为带透视的手绘楼房斜视图（窗、街道、树、基坑、三处 $U_0=0$?、三处 $h$），旧 CeTZ 示意图构图与扫描明显不符；`fig-24-11()` 现返回该图片，宽度 55% | 扫描 p.431 @200 dpi 裁图 |
| Fig. 24-12 | p.432 | CeTZ 重画：U 实线加粗、E 长虚线、$E_K$ 短虚线按扫描端点（U 自 $U_0$ 至 E 线右端，$E_K$ 自 $E_{K\max}$ 至基线 $h_\max$）；坐标轴改白色细线无箭头；“potential energy / U = U_0 + mgh”与 “kinetic energy $E_K$” 配弯曲指引箭头，Energy 旋转；宽度限 75% | 扫描 p.432 @200 dpi 裁图 |
| Fig. 26-4 | p.468 | CeTZ 重画：验电器由方盒改为锥形烧瓶（塞子、瓶口环、顶球、金属杆、金箔 Y 形），(a) 空心大球旁置、(b) 大球内 + 号接触旋钮，符号位置照扫描（旧图为方框验电器，无大球手柄） | 扫描 p.468 @200 dpi 裁图 |
| Fig. 26-5 | p.468 | CeTZ 重画：烧瓶验电器 + 手持石墨棒接触旋钮，叶片下箭头；删去扫描中没有的 "graphite"、"hand" 文字 | 扫描 p.468 @200 dpi 裁图 |
| Fig. 26-6 | p.469 | CeTZ 重画：三组倾斜圆柱棒（(a) 左棒 + 号、接触点 +、右半 − 号，另有右侧白色带 + 号的棒；(b) 分开；(c) 移走）；旧图为水平矩形与圆球 | 扫描 p.469 @200 dpi 裁图 |
| Fig. 26-8 | p.471 | CeTZ 重画：(a) 两只烧瓶验电器（正电荷棒靠近后顶球变 −、叶片张得更大）；(b) 四只验电器 + 带 − 号的棒逐渐靠近（叶片先合拢后反向张开） | 扫描 p.471 @200 dpi 裁图 |
| Fig. 26-9 | p.471 | CeTZ 重画：长导体 A 带 +++/+++ 在右端、右侧中性小球（− 在左、+ 在右）及悬线；旧图错置箭头与符号 | 扫描 p.471 @200 dpi 裁图 |
| Fig. 26-10 | p.471 | CeTZ 重画：斜置绝缘体表面 + 九行"（−+）（−+）（−+）"三联椭圆分子 + 左下带 + 号的物体；旧图为方框与点圈 | 扫描 p.471 @200 dpi 裁图 |
| Fig. 26-11 | p.472 | CeTZ 重画：圆筒形金属壳、绝缘套、杆与叶片、底板、右侧带 + 号的 A；标注 insulating sleeve／no change here when A is removed 及箭头；壳外 + − 与壳内 + 号照扫描 | 扫描 p.472 @200 dpi 裁图 |
| Fig. 26-13 | p.472 | CeTZ 重画：长管剖面（绝缘体斜线、柄、导电丝、透镜、玻璃刻度、右端透镜、眼睛）；标注 insulator、conducting thread、lens、glass scale、stem、case、lens 及箭头，位置照扫描 | 扫描 p.472 @200 dpi 裁图 |
| Fig. 26-16 | p.474 | CeTZ 重画：圆形壳内带顶球的杆与叶片，⊕／⊖ 离子各带运动方向箭头，壳内、壳上 + − 号位置照扫描 | 扫描 p.474 @200 dpi 裁图 |
| Fig. 26-21 | p.477 | CeTZ 重画：烧杯（含 ⊕／⊖ 离子 12 个）、两极板（左 −、右 +）、电表、电池（+ 左、− 右）及导线连接；删去扫描中没有的 battery／meter／G 文字 | 扫描 p.477 @200 dpi 裁图 |
| Fig. 26-24 | p.479 | CeTZ 重画：二极管改电子枪——管子、开孔圆柱、电子束、亮点、两只干电池与电池组接线；标注 hole、bright spot（旧图为方块，无接线） | 扫描 p.479 @200 dpi 裁图 |
| Fig. 26-25 | p.480 | CeTZ 重画：在 26-24 基础上加偏转板（上 +++、下 ---）、束偏向上的亮点与虚线原位置；标注 deflecting plates、bright spot、position of spot when no charge on deflecting plates | 扫描 p.480 @200 dpi 裁图 |
| Fig. 26-26 | p.480 | CeTZ 重画：示波管含垂直偏转板与第二对（水平）偏转板，各板出线；标注 horizontal deflectors connected to sweep、vertical deflectors connected to source of varying charge we want to measure；删去扫描中没有的 screen | 扫描 p.480 @200 dpi 裁图 |
| 技术性 | — | ch26-figures.typ 新增共用函数 mkP／pl／ell／rod／rodsigns／signs／electroscope／arcpl（像素坐标换算与锥形烧瓶验电器），替换旧 electroscope | — |
| Fig. 27-2 | p.485 | CeTZ 重画：(a) 左球 8 个 +、右球空；(b) 两球相切各 4 个 +；(c) 分开各 4 个 +（旧图符号个数与位置不符，球径与排布不同） | 扫描 p.485 @200 dpi 裁图 |
| Fig. 28-1 | p.507 | CeTZ 重画：旧图把离子源画成封闭方盒、两板只有一块带缺口且 +/- 位置错；新图按扫描画出两块竖板（左板在出口处有缺口，板间一列 + 一列 −）、右侧开口的离子源盒、火花线圈导线与电极、H₂ 管及箭头、4 个负离子与 5 个正离子、"ion source" 指引线、电池引线 | 扫描 p.507 @200 dpi 裁图 |
| Fig. 28-2 | p.507 | CeTZ 重画：旧图有多余的箭头与稀疏 + 号、无离子源盒（应无盒）；新图按扫描画密集的 + 离子链（约 43 个）、两块带缺口竖板、长空腔、左侧导线与电极、右端弯钩 | 扫描 p.507 @200 dpi 裁图 |
| Fig. 28-3 | p.508 | CeTZ 重画：旧图离子束画成带箭头单曲线、偏转板在虚线框内、错放"detector"标注与多余的 50 cm 双箭头；新图按扫描画两块带缺口竖板、长空腔、上下偏转板（上板接拱形导线，经虚线到 −；下板导线到 +）、向上偏斜的 + 离子链、左侧导线与电极、电池引线（+/−）、50 cm 单箭头尺寸线与虚线、detector 指引箭头与右端弯钩 | 扫描 p.508 @200 dpi 裁图 |
| Fig. 28-4 | p.508 | CeTZ 重画：旧图缺少偏转板导线与弯钩、盒 A 与示波器连接错误；新图按扫描画偏转板（上板拱形导线、虚线，下板导线）、盒 A（两根引线）、示波器方框内圆屏与尖峰、"pulse from A" 指引箭头、离子三段分组（偏转后的离子、短脉冲三个、未偏转离子）、左侧导线/电池引线 | 扫描 p.508 @200 dpi 裁图 |
| Fig. 28-6 | p.510 | CeTZ 重画：旧图斜槽为直带、导线折线、示波器画成方框里嵌尖峰、"pulse from" 引线错；新图按扫描画斜槽（带弯折）与球及运动箭头、两触点各一弯曲导线（A 侧、B 侧）、A/B 两盒、两条平行连线（含黑点与跨越小拱）、示波器方框内空圆屏、"pulse from A/B" 指向圆屏的弯箭头（扫描示波器屏内无尖峰） | 扫描 p.510 @200 dpi 裁图 |
| Fig. 28-9a | p.513 | CeTZ 重画：旧图为正圆柱+水平直箭头；新图按扫描画斜置导线段（左端面椭圆、右端半圈）、左侧三条弯曲入射箭头（+）与右侧三条出射箭头（+）；扫描点画阴影不重现 | 扫描 p.513 @200 dpi 裁图 |
| Fig. 28-9b | p.513 | CeTZ 重画：同上；新图左侧三条入射箭头、右侧仅一条出射箭头（旧图出射一条但几何为水平正圆柱） | 扫描 p.513 @200 dpi 裁图 |
| Fig. 28-9c | p.513 | CeTZ 重画：旧图烧杯为正圆柱、离子位置/箭头杂乱；新图按扫描画带剖面的烧杯（剖面斜线、内部电极柱）、盒 A 与弯管、左上三条短箭头、剖面内 + 与两个 ⊖ 的指向箭头（⊖ 向左、+ 向右） | 扫描 p.513 @200 dpi 裁图 |
| Fig. 28-10 | p.513 | CeTZ 重画：旧图为方框，且离子/箭头布局与扫描不符；新图按扫描画烧杯、液面、左右电极（− 左、+ 右）及引线、两条竖虚线，四个离子（+ 向左、− 向右，含 +/− 圆圈）与左下角一组 −− / + | 扫描 p.513 @200 dpi 裁图 |
| Fig. 28-8 | p.512 | CeTZ 重画：旧图为方盒电池+直线连线、烧杯为矩形；新图按扫描画扁盒电池（含螺钉）、两根弯曲导线接到电极 A、C（C 的导线末端打圈）、带口缘椭圆的烧杯与液面、A/C 电极板与全部 +/− 离子（31 个，扫描无箭头） | 扫描 p.512 @200 dpi 裁图 |
| Fig. 28-11 | p.514 | CeTZ 重画：旧图四个烧杯为同样的圆柱+稀疏标注、无电池立体形、导线路径错；新图按扫描画斜置电池（+/− 接线柱）、电池导线从 + 与 − 分别引到最左池与最右池电极、池间连线（−→+ 三段）、池 1 厚壁容器（含 aluminum deposits 沉积层）、池 2–4 薄壁烧杯、各电极的 +/− 标注、全部 24 个离子标签（O⁻⁻、Al⁺⁺⁺、Cl⁻、H⁺、SO₄⁻⁻、Cu⁺⁺、NO₃⁻、Ag⁺ 等）、四条标注及指引弧线 | 扫描 p.514 @200 dpi 裁图 |
| Fig. 28-12 | p.518 | CeTZ 重画：旧图多了扫描没有的 "battery" 字样，电池画成平面方框，量热器为椭圆套方块；新图按扫描画电流表、量热器圆筒（带缺口的水、电阻丝折线、温度计）、带右端圆盖的隔热块、两条引到立体电池（双接线柱）的导线；仅保留 "water"、"heat insulation" 两处标注及指引箭头（删去旧图的 "battery"） | 扫描 p.518 @200 dpi 裁图 |
| Fig. 28-13 | p.521 | CeTZ 重画：旧图缺少方格网曲面、平面为梯形且 q₁ 位置错、多出扫描没有的 "rotate" 字样；新图按扫描画灰色平面、竖轴（顶端旋转小箭头）、V–r 曲线与轴及 r 轴围成的方格网片（每 4 格一条粗线）、"V"、"r"、"q₁" 与指向原点的箭头、右下旋转弯箭头（删去 "rotate"） | 扫描 p.521 @200 dpi 裁图 |
| Fig. 28-14 | p.521 | CeTZ 重画：旧图为圆锥状放射线+同心椭圆，缺少漏斗曲面、基座和下层板，并多出 "V" 字样（扫描无）；新图按扫描画竖直虚轴、漏斗颈（顶端椭圆）及向外张开的轮廓、方形基座（弯曲下边）与下层灰板、三圈同心环、若干子午线、水平虚线、q₁ 与黑点（删去 "V"） | 扫描 p.521 @200 dpi 裁图 |
| Fig. 28-16 | p.525 | CeTZ 重画：旧图只有细线、三只电流表连线错、缺少粗线并联与箭头标注、电池为平面方框、"uniform coil of resistance wire" 无指引；新图按扫描画外框、三只电流表（一只在左串联，两只并联于粗线框内，两黑点）、粗导线与电流箭头指向线圈滑动触点、带接点的电阻线圈（锯齿）、立体电池（双接线柱）、"identical wires"（两处，各两条弯箭头）、"current meters"（三条弯箭头指向三只表）、"uniform coil of resistance wire" 指引弧线 | 扫描 p.525 @200 dpi 裁图 |
| Fig. 28-17 | p.526 | CeTZ 重画：旧图 A/B 板没有缺口、F 灯丝位置错且多出扫描没有的电子箭头；新图按扫描画三块粗板（A、B 在中部有缺口，C 为通长）、F 灯丝（五边形接线端、两条引线）、1.0 cm 与 0.5 cm 尺寸线（0.5 cm 右侧箭头线照扫描）、三只电池盒（含 100 volts、200 volts 文字）的 +/− 标注及连接弯线（删去旧图的电子箭头） | 扫描 p.526 @200 dpi 裁图 |
| Fig. 28-18 | p.527 | CeTZ 重画：旧图垫板/弹簧/冰块位置错、弹簧画成上拱的半圆；新图按扫描画外框与地面线、A/B 两块粗竖板（立于两块带支脚的垫板边缘）、两板间 4 圈弹簧、右垫板上方块 | 扫描 p.527 @200 dpi 裁图 |
| Fig. 29-3 | p.530 | CeTZ 重画：旧图为单线闭合环、电池画成矩形、多出扫描没有的 "E" 字样；新图按扫描画管状导线（双线）从 + 极向上绕大圈、再绕小圈回到 − 极，沿线 5 个电场方向小箭头，立体电池盒（顶面、前面、侧面、两接线柱）与 +/− 标注（删去 "E"） | 扫描 p.530 @200 dpi 裁图 |
| Fig. 29-4 | p.531 | CeTZ 重画：旧图坐标轴带箭头、y 轴标题横排放在轴顶、l₁ l₂ 无尺寸箭头；新图按扫描画无箭头的 E–l 坐标轴（x 轴向右伸出）、旋转 90° 的纵轴标题 "Magnitude of electric field in wire"、横轴标题 "Distance along wire"（位于轴下）、阴影（E₁ 下方矩形与 E₂ 下方矩形）、虚线、l₁/l₂ 双向尺寸箭头 | 扫描 p.531 @200 dpi 裁图 |
| Fig. 29-6 | p.533 | CeTZ 重画：旧图阴影为整个矩形（应为斜线下方三角形）、坐标轴带箭头、轴标题位置错；新图按扫描画无箭头坐标轴、斜线（粗）与右侧竖线 q、仅斜线下方三角形阴影、V 处虚线、旋转 90° 的纵轴标题 "Energy trans/elem ch" 与轴下的 "Charge on plates"（扫描半色调阴影在右段呈矩形，系印刷网点，按图注"曲线下阴影面积"取三角形） | 扫描 p.533 @200 dpi 裁图 |
| Fig. 29-7 | p.533 | CeTZ 重画：旧图电阻与电流表居中偏、箭头方向与扫描不符、标注位置错；新图按扫描画左侧向下箭头线、锯齿电阻、右侧电流表圆、右侧向下箭头线，标注 "high resistance"、"current meter"（两行）、"potential difference"（在两箭头之间） | 扫描 p.533 @200 dpi 裁图 |
| Fig. 29-10a | p.535 | CeTZ 重画：旧图曲线为折线、坐标轴带箭头、"300" 与横轴标题挤在一起；新图按扫描画无箭头细坐标轴、粗平滑曲线（陡升后趋平）、100/200/300 刻度与数字、旋转 90° 的 "Current"、"Potential difference in volts" | 扫描 p.535 @200 dpi 裁图 |
| Fig. 29-10b | p.536 | CeTZ 重画：旧图曲线形状（缓升）与扫描不符；新图按扫描画几乎垂直的陡升、长平台、近 10,000 处陡升并以虚线收尾；无箭头坐标轴与 5 个刻度、"10,000"、旋转 90° 的 "current"、"Potential difference in volts" | 扫描 p.536 @200 dpi 裁图 |
| Fig. 30-6 | p.550 | CeTZ 重画（b）：原书为环形（开口环）永磁铁，N 在上、S 在下，磁感线在两极间；旧图画成直立 U 形且 N/S 左右放置。（旧图…；新图开口圆环，N 上 S 下）| 扫描 p.550 @200 dpi 裁图 |
| (G8 起始) | | 开工，行随进度追加 | |
| Fig. 32-6 | p.599 | CeTZ 重画：旧图为对称圆锥加平面的示意；新图按扫描画成切开的势能山——右半山带放射线与等高线、左侧阴影剖面（h = k/r 曲线、竖壁）、h 与 r 箭头、nucleus 标注与指向小点 | 扫描 p.599 @200 dpi 裁图 |
| Fig. 32-8 | p.600 | CeTZ 重画：b 改为带双箭头的竖向标注（旧图为两端竖线），入射路径与粒子偏折路径改为带折点的直线，下虚线只画在折点右侧，θ 改为原方向虚线与出射线之间的双箭头圆弧，nucleus 标注位置照扫描（旧图：上下两条全长虚线、平滑曲线路径） | 扫描 p.600 @200 dpi 裁图 |
| Fig. 32-9 | p.600 | CeTZ 重画：三个圆锥（ellipse/parabola/hyperbola）各自画出带阴影的真实截面（椭圆斜切、抛物线截面、双曲线上下两支），下方三幅沙漏小示意加虚线截面（旧图：用平行四边形代表截平面，无截面曲线） | 扫描 p.600 @200 dpi 裁图 |
| Fig. 32-11 | p.601 | CeTZ 重画：去掉旧图的带箭头坐标轴，改为扫描的浅色方格背景；曲线按扫描量点重画（旧图 150°、180° 标签错放在轴上方，曲线形状偏平）；θ 标签与竖向 aiming error b 标签位置照扫描；限宽 55% | 扫描 p.601 @200 dpi 裁图 |
| Fig. 32-12 | p.602 | CeTZ 重画：八条入射径迹（上四下四）分别向不同方向偏折（含向后折回者），原方向与 θ 方向虚线、b 小箭头与短虚线、θ 双箭头弧、nucleus 带弯箭头标注照扫描（旧图：四条径迹，b 为竖线） | 扫描 p.602 @200 dpi 裁图 |
| Fig. 32-13 | p.602 | CeTZ 重画：三幅示意（145° 薄帽侧视、75° 半球切开、5° 近整球）按扫描重画：入射箭头、虚线/实线路径、小方块探测窗、角度标注与弯箭头；限宽 48%（旧图：三个带灰色帽的圆） | 扫描 p.602 @200 dpi 裁图 |
| Fig. 32-14 | p.603 | CeTZ 调整：去掉旧图外框，四个圆盘改为浅灰无边圆盘（直径约为原图一半版面），圆心小点加指向右上的 b 箭头（旧图为箭头指向圆心、带线框与内圈）；散点改为随机感分布 | 扫描 p.603 @200 dpi 裁图 |
| Fig. 32-15 | p.603 | CeTZ 重画：去掉旧图带箭头坐标轴，改为扫描的浅色方格背景；主曲线起于约 27°，Geiger-Marsden 数据点小方框位置按扫描重量；插图曲线与刻度标签 0° 15° 30° 45° 60° 位置照扫描；N_θ 标签两处照扫描；限宽 62% | 扫描 p.603 @200 dpi 裁图 |
| Fig. 32-16 | p.604 | CeTZ 重画：去掉旧图带箭头坐标轴，改为扫描的浅色方格背景；实线为从 0° 竖直上升后弯下的曲线，虚线连接 6 个实验点小方框（60°–150°，旧图为 5 点且形状不符）；θ、N_θ 标签位置照扫描；限宽 55% | 扫描 p.604 @200 dpi 裁图 |
| Fig. 32-19 | p.609 | CeTZ 重画：扫描为桌面上圆孔中立一圆锥（带阴影线与桌面纹理横线、外框），并无钢球路径箭头；删去旧图自加的四对箭头路径，改画圆孔、圆锥+圆柱、孔壁与锥面阴影线、桌面纹理横线（旧图：带箭头的路径与细线） | 扫描 p.609 @200 dpi 裁图 |
| Fig. 32-20 | p.609 | CeTZ 重画：同 32-19，圆孔中立一截顶圆锥（顶面带斜阴影线）+圆柱；删去旧图自加的路径箭头 | 扫描 p.609 @200 dpi 裁图 |
| (共用) | — | ch32-figures.typ 新增内部函数 hole-cone（32-19/32-20 共用）；32-6/8/9/11/12/13/14/15/16 改用扫描裁图 px 坐标 + 局部 P() 换算 | — |
| Fig. 33-1 | p.612 | CeTZ 重画：去掉旧图自加的 4 支弧灯射线箭头与楔形平行板；按扫描画弧灯（立杆、上下夹具、两根灯管及中间光芒）、两块透视平行板、金属微粒小圆点与两个向上箭头、电池盒与接线（负极线连上板，带箭头；正极线连下板）；限宽 62% | 扫描 p.612 @200 dpi 裁图 |
| Fig. 33-2 | p.613 | CeTZ 重画：去掉旧图带箭头坐标轴，改为无箭头细线轴；(a)(b) 阶梯按扫描量点（(a) 7 级缓降、(b) 首级高并陡降）；(a)(b) 标签与 weak light／strong light 位置照扫描；纵轴说明改为四行（Number of trials in / which a first jump / occured within each / time interval，其中 occured 为原书拼写）；两图共用一个横轴说明 | 扫描 p.613 @200 dpi 裁图 |
| Fig. 33-4 | p.615 | CeTZ 重画（整图画错）：旧图把 (a) 画成 7 条黑竖线、(b) 画成圆滑多峰曲线、(c) 三幅直方图位置和图例错乱；新图按扫描——(a) 为灰/白/深灰三条明暗带（带波形左右边）、(b) 为 L/C/R 三区阶梯（中间最低、右最高）并带虚线与双箭头区间标注、(c) 三幅阶梯图（10/100/1000 draws，数值 0 2 8／43 6 51／275 107 618）、外框、L C R 斜体；限宽 60% | 扫描 p.615 @200 dpi 裁图 |
| Fig. 33-5 | p.616 | CeTZ 重画：旧图为带四条竖线的简单长盒；新图按扫描画切开的长条箱体（波浪上沿、顶面、右端面），内有端板、smoked glass 板、slit 屏、photographic plate 板，灯泡、狭缝、针，五处标注（small lamp／smoked glass／slit／needle／photographic plate，小灯与 smoked glass 等为两行）带指引线 | 扫描 p.616 @200 dpi 裁图 |
| Fig. 33-7 | p.618 | CeTZ 重画：电阻两端引线下方的 +／− 改为 + 在左、− 在右（旧图画反）；删去扫描没有的极板上 +／− 标注与椭圆灯泡；新图画玻璃罩与底座、两块极板及引线、旋塞手柄、微安计盒（micro-ammeter 标注）、可调电阻锯齿带滑动触点（导线自旋塞经竖线连触点）、碟形紫外光源与虚线光线、UV light 标注；限宽 65% | 扫描 p.618 @200 dpi 裁图 |
| Fig. 33-8 | p.619 | CeTZ 重画：去掉旧图带箭头坐标轴，改为扫描的浅色方格背景；曲线按扫描为一条平段后近直线上升至平台（旧图为圆滑 S 形，−V_c 刻度位置错放在轴上方）；−3、−V_c、−2、−1、0 刻度标签位置与两行横轴说明、竖向 Current I 照扫描；限宽 60% | 扫描 p.619 @200 dpi 裁图 |
| Fig. 33-9 | p.621 | CeTZ 重画：去掉旧图带箭头坐标轴与错位刻度，改为扫描的浅色方格背景；实线自 ν≈3.3 起至 9，4 个数据点（约 5.2、5.4、6.9、7.3），虚线外推至 −2.2；B 为带双箭头与两端短虚线的纵向线段；纵轴两行说明与 −1、−2 标签位置照扫描（旧图 3 个数据点、实线起点 3.0、虚线至 −2.0） | 扫描 p.621 @200 dpi 裁图 |
| Fig. 33-10 | p.624 | CeTZ 重画（线图部分，云室照片位图不动）：旧图矢量图只画三条同起点的箭头、径迹图 γ 与 e 的位置/方向错误；新图按扫描——(a)(b) 各一幅径迹图（双线箔、虚线 γ1 入射、γ2 虚线出射、e1 e2 弯箭头、gamma ray (γ1) 文字仅 (a)）和一幅动量三角形（p⃗γ1 虚线、p⃗e1 实线、p⃗γ2 虚线，首尾相接）；两组之间加分隔横线；整图画布改为 61x32，照片按扫描位置 | 扫描 p.624 @200 dpi 裁图 |
| Fig. 33-11 | p.627 | CeTZ 重画（线图部分，(c)(d) 条纹照片位图不动）：旧图把 (a) 画成平行四边形加竖线与椭圆灯；新图按扫描画透视装置——障碍物薄板、屏（左半暗区＋右半带竖直明暗条纹的亮区，暗区内白色点划线）、灯筒与底座、点划光线与障碍物后阴影线，标注 screen／region of shadows／obstacle／region of light／light source 带指引箭头；(b) 为带竖线与横轴的衍射强度曲线，标题两行 light-intensity pattern／expected on the screen；(c)(d) 照片按扫描尺寸与位置（旧图缩得过小）；画布改为 200x247、宽 400pt | 扫描 p.627 @200 dpi 裁图 |
| Fig. 33-12 | p.628 | CeTZ 重画（线图部分，干涉条纹照片位图不动）：旧图为概念性箭头示意；新图按扫描——(a) 上下两组 S1/S/(S2) 与双棱镜、竖直屏的光线示意，region of overlap 带箭头，灯、玻璃片、屏及屏上虚线/点划线重叠区；(b) 电子枪（electron gun、filament −20,000 V 标注）、狭缝屏、静电双棱镜丝线与电场虚线、电池 −/+ 接线、屏与重叠区；条纹照片按扫描位置；画布 200x236、宽 420pt | 扫描 p.628 @200 dpi 裁图 |
| Fig. 33-13a | p.629 | CeTZ 重画：旧图为简化方块示意；新图按扫描画透视装置——源盒、带孔竖屏（三个小孔与中央方孔）、点划氦束、从三个孔发出的双线衍射束汇聚到晶体光栅（竖条栅板带支杆）、量测线 d 与标注 sin θ = λ/d（带引线）；背景浅灰圆角板 | 扫描 p.629 @200 dpi 裁图 |
| Fig. 33-13b | p.629 | CeTZ 重画：新图按扫描画——源盒与狭缝板、入射氦束射向低掠角晶体、晶体到右侧竖屏的多束反射束（点划线）、屏上的点与标注 A、B、sin θ = λ/d（带引线与量测线）；背景浅灰圆角板 | 扫描 p.629 @200 dpi 裁图 |
| Fig. 33-13c | p.630 | CeTZ 重画：旧图为带箭头坐标轴的示意（文字 Beugung von Atomen am LiF, 290° K 与扫描不符）；新图按扫描——左框线、右侧 cm 刻度轴（35…5）、底部 −20°…20° 刻度、中央高峰曲线、两侧圆点（约 ±12° 处各有向上箭头）、XVI／Direkter Strahl 370 cm.／Ausschlag／Intensity／Angle θ／Beugung von He an LiF, 295° K, 文字（德文为扫描所有）；限宽 55% | 扫描 p.630 @200 dpi 裁图 |
| Fig. 13-17 | p.233 | CeTZ 重画：三幅 (a)(b)(c) 的入射平行光根数（(a) 9 根、(b) 11 根、(c) 5 根）与偏折按扫描——(a)(b) 中线 3 根直线，其余在 x≈175 处各按偏折角折向轴并交叉；(c) 5 根光线会聚于一点后继续散开；原画的平板+棱镜梯形改为扫描所示的浅色薄透镜轮廓；入射端每根带箭头。 | 扫描 p.233 @200 dpi 裁图 |
| Fig. 24-12、24-14 | p.432、p.435 | CeTZ 重画/调整：24-12 势能、动能、总能量对高度的图按扫描；24-14 曲线与阴影重画。（子 agent 写入后因 I/O 中断未渲染复核，主会话已重新渲染核对。） | 扫描 @200 dpi |
| ch27 图汇总 | p.495–520 | CeTZ 整体重写并对照扫描：27-2、27-3、27-5、27-6、27-7、27-10、27-12（上下两幅，各带 `shaded patch…` 说明）、27-14、27-15（`F_E`→`F_e`）、27-18、27-19（柱高按纵轴 0.028/0.0056/0.0168/0.0112/0.0224 kg 重算）、27-20（26 条白柱，竖排纵轴标题；柱值由像素分析读出）、27-21（27-20 升序排列加 4 条黑线 27.3/20.4/13.5/6.8）、27-22（四幅立体极板加电池）、27-24、27-25（A、B、C 间距比 2:1）、27-26 至 27-33。原图为灰底白线/白柱，白页上不可见，改用浅灰底加白柱，27-19 的白色断线改黑色细虚线。其余位图图不动。 | 扫描 @200 dpi 裁图 |
| ch30 图汇总 | p.547–570 | CeTZ 重画并对照扫描：30-2、30-6(b)、30-7(a)(b)(c)、30-9、30-10（合成矢量 2:1）、30-11、30-14、30-15（删扫描没有的 `BIl`、`−BIl`）、30-19（删自加的 `Before`、`After t = l/v…`）、30-20、30-21（删 `ions`）、30-22（删板旁 +/−）、30-23、30-24、30-25、30-26（删 `b′`、`c′`）、30-27、30-29、30-30b、30-31、30-32、30-33（删 `scale`、`battery`）、30-34、30-35（P、R 间 5 cm）、30-36、30-37。30-11、30-21、30-22、30-33 为立体线描的简化重画，不复刻阴影线。图框等纯装饰线未画。 | 扫描 @200 dpi 裁图 |
| 技术性（图宽限定） | — | 重画后偏高的图在图函数里加 `width:` 限宽，使单图实际高度不超过约 10–12 cm，避免整书页数增加：ch12（12-10、12-16、12-17、12-26、12-32、12-6）、ch22（22-2、22-3、22-5、22-10、22-16、22-20a/b）、ch24（24-1、24-10、24-11、24-14、24-22）、ch26（26-10、26-16、26-24、26-25）、ch27（27-2、27-3、27-5、27-6、27-10、27-12、27-14、27-18、27-19、27-20、27-21、27-22、27-24、27-27 至 27-29、27-31 至 27-33）、ch30（30-2、30-7）、ch32（32-9、32-12 至 32-15）。限宽后整书 969 页（此前基线 971）。 | 整书编译 |
| Fig. 13-20 | p.234 | CeTZ 重画：按扫描改为 13 条平行光线（原图仅 9 条且含主轴线），光线先平行、在透镜处折向焦点，焦点后画发散短束；加入透镜轮廓与竖线、f 括弧位置与扫描一致 | 扫描 p.234 @200 dpi 裁图 |
| Fig. 13-21 | p.235 | CeTZ 重画：(a)(b) 各 5 条光线（折点位置、中途箭头与扫描一致），去掉原图错误的主轴箭头线，加焦点后交叉短束、axis 弯箭头、透镜平面线与焦面竖虚线；(a)(b) 竖线连成一体 | 扫描 p.235 @400 dpi 裁图 |
| Fig. 13-22 | p.235 | CeTZ 重画：(a)(b) 各只有 3 条光线（原图 8 条），(a) f 更长；R = 9、R = 6 / R = 6、R = 3 标注改为带箭头的指示线加短横标记，(a)(b) 标签位置改正 | 扫描 p.235 @400 dpi 裁图 |
| Fig. 13-23 | p.236 | CeTZ 重画：两条主光线改为扫描所示（平行线过透镜后经 F1 到像端；经 F2 的线过透镜后水平），物与像为粗箭头，斜线填充改在物-F2、F2-透镜、透镜-F1、透镜-像四块三角区，点划线主轴与透镜平面，距离括弧 So、f、f、Si 与扫描一致 | 扫描 p.236 @200 dpi 裁图 |
| Fig. 13-24 | p.237 | CeTZ 重画：界面（surface）与另一直线的方向、交点位置按扫描；两条粗线光线（入射 2 朝交点带箭头、出射 4 带箭头），直角记号移到界面与另一直线之间，标号 1、2、3、4 与 surface 弯箭头位置照扫描 | 扫描 p.237 @200 dpi 裁图 |
| Fig. 13-25 | p.237 | CeTZ 重画：光线改为粗线、无箭头，折点在竖直界面上，折前折后斜率与扫描一致（旧图折点与方向偏差、带多余箭头）；surface 箭头指向竖线 | 扫描 p.237 @200 dpi 裁图 |
| Fig. 13-26 | p.237 | CeTZ 重画：水平界面、竖直法线、法线右上直角记号；粗线光线上端带箭头、下段中部带箭头；45°（两处）、30°、60° 角弧改为同心大半径弧（上弧半径较小），标签位置与 substance X、air 位置照扫描 | 扫描 p.237 @200 dpi 裁图 |
| Fig. 13-27 | p.238 | CeTZ 重画：竖直界面上端标 A、B（旧图标在界面中部），粗线光线折点在界面上，折前缓、折后陡，末端带箭头 | 扫描 p.238 @200 dpi 裁图 |
| Fig. 13-28 | p.238 | CeTZ 重画：水面改为起伏粗线并加水纹短线，玻璃层改为不规则斜线簇（无灰底），入射光线为粗线并带箭头，60° 弧带箭头，法线从水面附近垂至玻璃界面；水纹与玻璃斜线的具体位置为近似 | 扫描 p.238 @200 dpi 裁图 |
| Fig. 13-29 | p.239 | CeTZ 重画：四个方框与光束按扫描位置、大小；入射束与出射束的单箭头缘、双箭头缘照扫描（(b) 上出射束左缘双箭头向上、下出射束左缘单箭头向下；(c) 水平束上缘双箭头、斜束上缘单箭头；(d) 上束单箭头、下束下缘双箭头）；(a)(c) 出射束位置、宽度改正，整图加外框 | 扫描 p.239 @200 dpi 裁图 |
| Fig. 13-30 | p.239 | CeTZ 重画：玻璃块与棱镜轮廓改为左侧竖直粗线、上下斜边、右侧短竖边（与扫描一致，旧图右边偏长），尺寸线延长线水平伸出，三段 5 cm 的箭头与标签位置照扫描 | 扫描 p.239 @200 dpi 裁图 |
| Fig. 13-31 | p.239 | CeTZ 重画：四条射线改为粗线，起止位置与间距照扫描；棱镜为等腰直角三角形（竖直边在左、顶点朝右），中线为细线，去掉灰底 | 扫描 p.239 @200 dpi 裁图 |
| Fig. 13-32 | p.240 | CeTZ 重画：(a) 光束在方框右缘汇于一点后扇形发散（上缘双箭头、下缘单箭头）；(b) 出射束为大角度扇形发散（上缘单箭头、下缘双箭头）；(c)(d) 平行出射束位置、宽度与单/双箭头缘照扫描；方框大小与整图外框照扫描 | 扫描 p.240 @200 dpi 裁图 |
| 技术 | ch13-figures.typ | 新增本章共用函数 blobp（透镜轮廓）、arcp（像素坐标圆弧折线）、beamp（带单/双箭头缘的光束）、箭头样式 farrow/narrow/barrow、hatchfill（斜线填充）；旧共用函数 lens/flabel/beam 仍保留供 13-3…13-17 使用 | — |
| Fig. 22-20b | p.395 | CeTZ 调整：1/1000 曲线改为经 (262,62)、(474,464)、(686,846) 的平滑曲线（旧为直线）；末两实心点改为 (667,800)、(686,843)；图中分数 1/10、1/100、1/1000、1/9 v_e、2/9 v_e 改为斜线式（扫描印斜线）；Key 文字与 y 轴标题位置按扫描对齐 | 扫描 p.395 @100 dpi 网格图 |
| Fig. 22-21 | p.397 | CeTZ 重画：按扫描重排两小车，(a) 线两端小圈、m₂ 方框与右向箭头、"impulse = 10 newton-seconds" 位于框顶右；(b) 车 m₁ 带 v₁ 箭头、断线为两段波纹线、v₂ = ? 箭头在右、m₂ 小车靠右框；补地面双线 | 扫描 p.397 @200 dpi 裁图 |
| Fig. 22-22 | p.398 | CeTZ 重画：上层 B、A 两车（A 载斜线阴影块）经小弹簧连接并跨中线（双线），下层分开后 B 在左、A 带斜置弹簧在右；0.87 m、0.45 m 尺寸线与端线按扫描；轨道改为双线并带端挡 | 扫描 p.398 @200 dpi 裁图 |
| Fig. 22-23 | p.399 | CeTZ 重画：删去多出的上方来水 water 箭头、右下 water 引线与 1、2 处虚线箭头；改为 sled 居中、两路虚线水流自上下喷口 1、2（各带三箭头与 water 字样）汇向右端两根 scoop 管；两处 scoop 引线、右侧 water 与圆点、v 矢量与 "(tracks and rockets not shown)" 按扫描 | 扫描 p.399 @200 dpi 裁图 |
| Fig. 22-25 | p.400 | CeTZ 重画：改为桌面透视图，方框架四角各一干冰球，左右端内侧 putty 带，中央 1 kg、4 kg 两质量与引线，双向速度箭头，v = 12 m/sec 以引线指向左箭头（旧图为简单平面框架，多出尺寸线） | 扫描 p.400 @200 dpi 裁图 |
| Fig. 22-26 | p.400 | CeTZ 重画：删去多出的 platform、car 文字标注；台车、平台（带侧面横纹）、下方六个滚轮、下方照相机三脚架按扫描 | 扫描 p.400 @200 dpi 裁图 |
| Fig. 22-27 | p.401 | CeTZ 重画：F 轴为带上下端短横的括线（上端 + 、下端 −），t 轴无箭头，脉冲 F₁₋₂ 在上、F₂₋₁ 在下，位置与比例按扫描（旧图 t 轴有箭头与多余刻度） | 扫描 p.401 @100 dpi 网格图 |
| Fig. 24-23 | p.442 | CeTZ 重画：轨道大圆居中，sun 为小空心圆（旧图为灰填充大圆），earth 为圆周左端实心点、标签在圆内右侧，satellite 为圆周右端小实心点、标签在圆内左侧（旧图标签在圆外、卫星为空心圈） | 扫描 p.442 @200 dpi 裁图 |
| Fig. 25-1 | p.446 | 改为位图：原图为带灰底与点画的半色调立体示意（墙板、分子箭头、虚线体积），CeTZ 平面草图无法还原；(a)(b) 自扫描分别裁出为灰度 PNG（fig25-1a.png、fig25-1b.png，(b) 含上下两幅）并排呈现（旧图为 CeTZ 简化平面示意，缺立体墙板、点群与上下两幅） | 扫描 p.446 @200 dpi 裁图 |
| Fig. 25-3 | p.450 | 改为位图：原图为带灰底的立体三轴示意与运动轨迹拖尾，自扫描裁出为灰度 PNG（fig25-3.png；旧图为 CeTZ 三脚架简化草图，(a)(b) 内容与分栏不符） | 扫描 p.450 @200 dpi 裁图 |
| Fig. 25-4 | p.454 | 改为位图：原图为 Joule 实验装置的写实线描（滑轮、重物、支架、带桨轮绝缘桶），自扫描裁出为灰度 PNG（fig25-4.png；旧图为 CeTZ 简化草图，多出 insulated container、paddle wheel、m、h 等扫描上没有的标注） | 扫描 p.454 @200 dpi 裁图 |
| Fig. 29-6 | p.533 | CeTZ 调整：灰色网点阴影由"线下三角形"改为"线下且不高于约 0.70V 的区域"（折线 原点→(0.70q,0.70V)→(q,0.70V)→(q,0)），即右段为到该高度的矩形，与扫描一致 | 扫描 p.533 @200 dpi 裁图 |
| Fig. 29-11 | p.537 | CeTZ 重画：去掉原有 x/y 箭头坐标轴与 x 轴，仅留纵轴（扫描无箭头、无横轴线）；三条曲线改为自原点陡升后趋于水平的平滑粗线（2100°K 约 1.35、2035°K 约 0.65、1925°K 约 0.15 单位）；纵轴标注改为扫描的两行竖排"Current in units of／10^-3 amperes"，刻度 0/.4/.8/1.2/1.6 与 20/60/100/140 按扫描位置，曲线标注 2100°K/2035°K/1925°K 位于曲线右端外侧 | 扫描 p.537 @200 dpi 裁图 |
| Fig. 29-12 | p.538 | CeTZ 重画：扫描为玻璃泡二极管——圆泡内左侧发夹形灯丝（引线伸出泡外、下引线端带黑点）、中间一束虚线电子、右侧粗弧形板极；灯丝与板极各经一根带圈螺旋导线接到下方电池两个接线柱（左 −、右 +，两柱间有短线），电池为立体长方盒。旧图为圆内一条横线加方形线圈与箭头、平面电池，现全部按扫描重画；图中无箭头 | 扫描 p.538 @200 dpi 裁图 |
| Fig. 29-13 | p.539 | CeTZ 重画：上下两幅 I-V 图改为扫描样式——细坐标轴无箭头但带刻度（横轴每隔等距 8 格、纵轴 3–4 格），I 与 V 轴标；上图为自原点平缓起步、过拐点后趋于平缓的 S 形粗线，其拐点处虚线水平引到纵轴、竖直落到横轴；下图为近直线粗线（略向下弯），中途亦有水平＋竖直两段虚线；"circuit element no. 1/2"位置按扫描（旧图虚线位置、曲线形状、标注位置均与扫描不符） | 扫描 p.539 @200 dpi 裁图 |
| Fig. 29-14 | p.539 | CeTZ 重画：按扫描——左端导线入 A 点后分上下两支，经折角导线接两个矩形框的左侧触点（黑点），框右侧触点接回右侧竖线，B 点引出右端导线；框内文字为两行（circuit／element no. 1，circuit／element no. 2）左对齐；A、B 为粗体斜体标注（旧图框内文字单行、导线与触点位置不符） | 扫描 p.539 @200 dpi 裁图 |
| Fig. 29-15 | p.539 | CeTZ 重画：坐标轴改为细线无箭头但带刻度（纵轴 6 个、横轴 8 个）；三条曲线改为扫描样式——上方实线（近直线略呈 S 形，最陡）、中间长虚线（近直线）、下方点线（自原点平缓起步后趋于水平）；原图中第二、三条线型与走势不符 | 扫描 p.539 @200 dpi 裁图 |
| Fig. 29-16 | p.540 | CeTZ 重画：坐标轴改为细线无箭头带刻度；三条曲线按扫描——最陡的长虚线（近直线）、中间点线（自原点起步后趋平）、最下方实线（平缓上升）；旧图线型对应与走势不符（原有两条虚线都画在实线上方偏陡） | 扫描 p.540 @200 dpi 裁图 |
| Fig. 29-17 | p.541 | CeTZ 重画：三幅回路按扫描——(1) 矩形导线回路 A–B 接电池；(2) 回路上边 A–C 段为并排双线管形粗导线、C–B 为单线；(3) 上边断开，C 处为两块粗竖直平行板；电池为带两个小端钮的方盒，"+"在左、"−"在右，(1)(2)(3) 标于电池下方；外框与 A、B、C 标注按扫描位置（旧图回路形状、电池画法、C 位置均不符） | 扫描 p.541 @200 dpi 裁图 |
| Fig. 29-18 | p.541 | CeTZ 重画：两块粗水平平行板，上板经导线、锯齿电阻、断开的闸刀开关接右侧导线并下行到电池 "−" 端钮；下板经另一断开闸刀开关接电池 "+" 端钮；开关为两黑点加斜杆；电池为方盒带两个小端钮；外框按扫描（旧图板为短线、开关与电阻位置及接法与扫描不符） | 扫描 p.541 @200 dpi 裁图 |
| Fig. 29-19 | p.542 | CeTZ 重画：左侧电子枪改为"带钩的左引线（−）＋右侧带孔的粗弧板（+）"，引线下标 V 2500 volts；偏转板为两条粗水平线，板间画 8 支向上细箭头，板上方标 l = 6 cm；两条虚线轨迹：E=0 的水平束（自枪孔起，标 beam when E = 0）与自板右端下斜的 beam deflected（标注沿虚线斜放）；板端用带端线的短竖线标位移，以弯引线连到 distance beam／pushed sideways；E = 1000 newtons/coulomb 标注带弯箭头引线指向板间；右下角矢量图为 v⃗ 水平粗箭头与其末端向下的短粗箭头及下斜虚线（旧图板上箭头为直线、虚线起点与终点、标注位置、电子枪形状均不符） | 扫描 p.542 @200 dpi 裁图 |
| Fig. 29-20 | p.543 | CeTZ 重画（立体插图以轮廓线简化）：外框内为带隔热层（浅灰块，标 heat insulation 并带箭头）的玻璃圆管，管内剖开处露出线圈；上方烧杯向进水管倒水并有温度计 T₁，下方水龙头与温度计 T₂、接水烧杯；管轴线为虚线，两端为点 α、β，β 端接方盒安培计 A；α、β 各引一根导线，分别带箭头接到下方方盒仪器的底部和顶部接线球；旧图（长方管、静电计式矩形盒及一条箭头线）与扫描元件不符 | 扫描 p.543 @200 dpi 裁图 |
| Fig. 29-21 | p.543 | CeTZ 重画（立体插图以轮廓线简化）：顶部立体方盒电池，− 接线柱经左侧长导线接烧杯电极 A，+ 接线柱经电阻 R₁ 接右侧垂直的发热元件（标 heating current）；烧杯另一电极 B 经电阻 R₂ 接风扇马达 M，马达另一端接回右侧导线；右下标 R₁ and R₂ are metal resistors；旧图将电解池画成梯形容器并按平面方框布线，布线与元件均与扫描不符 | 扫描 p.543 @200 dpi 裁图 |
| Fig. 29-22a | p.544 | CeTZ 重画：去掉旧图的箭头轴与多余的方框内布局，改为扫描样式——外框内细黑轴无箭头，纵轴刻度 5/10/15、横轴刻度 200/400/600（每 100 V 一刻度），纵轴标注两行竖排"Current in units of／10^-3 amperes"，横轴标注"Potential difference／in volts"左对齐在轴下；直线自原点至约 (420 V, 15)，旧图直线终点到 600 V 附近 | 扫描 p.544 @200 dpi 裁图 |
| Fig. 29-22b | p.544 | CeTZ 重画：坐标轴与标注同 29-22a；曲线为自原点上升后在约 400 V 趋于水平的饱和曲线，水平段约在 7（×10^-3 安）并延伸到 600 V 右侧（旧图水平段偏低、起升形状不符） | 扫描 p.544 @200 dpi 裁图 |
| Fig. 29-22c | p.544 | CeTZ 重画：电池为立体方盒，− 极经左侧长导线接左侧粗竖线，+ 极经右侧导线经标 A 的黑点下行；左侧粗竖线分别接上方电阻支路（标 resistor，锯齿状）与下方二极管支路（圆泡内带弧形板极与 U 形灯丝，标 diode 带箭头引线）；电阻支路与二极管板极在右侧汇合后接回 A 导线；旧图（电池平放在上方、二极管为带两竖线的小圆）与扫描接法与元件不符 | 扫描 p.544 @200 dpi 裁图 |
| (技术) | — | Fig. 29-11–29-22c 的 CeTZ 重画均限宽（29-11 80%、29-12 42%、29-13 45%、29-20 48% 等）使每幅图在 16 cm 栏宽下不超过 11 cm；无新增共用函数 | — |
| Fig. 31-8a | p.576 | CeTZ 重画：按扫描重建 N/S 磁极块（斜侧面排线）、S 极顶面虚线、平行四边形线框 PQRS 内标 area A、5 条穿过线框的磁场线箭头；标签 R、Q、S、P 位置照扫描（原图线框过小、无磁场线） | 扫描 p.576 @200 dpi 裁图 |
| Fig. 31-8b | p.576 | CeTZ 重画：竖直倾斜线框 PQRS（双线）斜立于 S 极顶面，S 极顶面上深色阴影四边形 PQR'S' 为有效面积；标签 area A、R、R'、S、S'、P、Q 位置照扫描；补 N 到 S 的磁场线箭头（原图线框与阴影面位置不符） | 扫描 p.576 @200 dpi 裁图 |
| Fig. 31-9 | p.576 | CeTZ 重画：大扁平线框（双线边）穿过 N、S 两极块之间，表面画斜网格，极间区域浅阴影，右下角画一个小回路 ΔA 示意（虚线与箭头）；原图大线框与极块位置、网格方向均不符，且多出一个无来源的阴影方块 | 扫描 p.576 @200 dpi 裁图 |
| Fig. 31-12 | p.580 | CeTZ 重画：导线环为绕带阴影圆柱的椭圆，环上 E 箭头由 5 个改为扫描的 4 个（逆时针，E 标签在四角），半径 r 为从圆柱中心到环的单端箭头线并在中部断开写 r；圆柱顶 Δφ_B 向下箭头位置与比例照扫描 | 扫描 p.580 @200 dpi 裁图 |
| Fig. 31-13 | p.580 | CeTZ 重画：三层同心圆形电场线（逐层箭头），r 标在从圆柱到外圈的径向线中部，另有小 E↙ 标注；公式照扫描改为沿透视斜写的 E = 1/(2πr) · Δφ_B/Δt（旧图作 E = Δφ_B/2πr，缺 Δt 与分数形式）；r 位置与公式文字均按扫描 | 扫描 p.580 @200 dpi 裁图 |
| Fig. 31-14 | p.581 | CeTZ 重画：按扫描画透视示意——C 形铁轭（上横梁、右立柱缠线圈并引线、下横梁）、贯穿中央的立柱、环形真空室（斜纹）、环周 12 个带线圈和引线的 C 形磁铁；删除旧图中扫描所没有的 "changing flux in center"、"outer ring of magnets deflects electrons" 两行文字（扫描图内无任何文字） | 扫描 p.581 @210 dpi 裁图 |
| Fig. 31-15 | p.582 | CeTZ 重画：四幅按扫描——(a) 含两幅（带 Δφ_B 圆柱的透视路径 8 个箭头；俯视圆路径 8 个等长 E⃗ 箭头及标有 E⃗ 的 4 个标签、中央小圆）、(b) 偏心路径 10 个长短不一的箭头、(c) 非圆路径 7 个箭头、(d) 带 Δφ_B 圆柱的非共面路径 9 个箭头；箭头长短、方向、起点照扫描坐标（旧图为统一的椭圆与等长箭头，元素数量与排布均不符） | 扫描 p.582 @200 dpi 裁图 |
| Fig. 31-16a | p.583 | CeTZ 重画：针状电流（锥形箭头向上、细长渐尖针身）标 I，周围三层同心椭圆磁场线带小箭头，斜写 1/r；删除旧图中扫描所没有的 "magnetic field of a current" 文字 | 扫描 p.583 @220 dpi 裁图 |
| Fig. 31-16b | p.583 | CeTZ 重画：带阴影圆柱，顶标 Δφ_B/Δt 与向下箭头（旧图仅有 Δφ_B/Δt 形式相近，位置不同），周围三层同心椭圆电场线，斜写 1/r；删除旧图中扫描所没有的 "electric field around changing flux" 文字 | 扫描 p.583 @220 dpi 裁图 |
| Fig. 31-17 | p.583 | CeTZ 重画：(a)(b) 两幅各为竖直长导线，中间断开接入两块平行圆板（斜纹阴影），导线顶部与下方各有向上箭头，标 I 与 (a)(b)；(b) 另在导线上方两处、板下方一处画三圈圆形磁场线并标三个 B（旧图为两圈加三圈 B，位置不符） | 扫描 p.583 @220 dpi 裁图 |
| Fig. 31-18 | p.584 | CeTZ 重画：旧图画布宽 124 但 (d) 超出画布 x=148 致右侧截断；按扫描重画四幅，(c)(d) 导线在两极板间中断（上板接上段、下板接下段），(a)(b)(c)(d) 导线下部各加一箭头，(d) 杯形曲面内含虚线上板，I 标注在导线顶端 | 扫描 p.584 @200 dpi 裁图 |
| Fig. 31-19 | p.586 | CeTZ 重画：按扫描重排两幅——(a) 磁场区淡底在左、边界虚线与两个 v 粗箭头、x-y 平面矩形回路（l、L 标注）、左腿粗箭头 E；(b) y 轴、x 轴、虚线 z 轴、斜向虚线边界与两个 v 箭头、x-z 平面回路（左腿粗箭头 B′、l、L）；旧图回路位置与 E/B 虚线排布和扫描不符 | 扫描 p.586 @200 dpi 裁图 |
| Fig. 31-20 | p.588 | CeTZ 重画：旧图多出扫描没有的文字（E、only Coulomb field、Coulomb + magnetic field）和箭头式场线；按扫描改为放射状直线（16 条无箭头）、(a) 行走的人与 v 箭头、(b) 站立的人，电荷 v 箭头外绕 B 环形箭头，去掉 (b) 的 v 标注 | 扫描 p.588 @200 dpi 裁图 |
| Fig. 31-21 | p.589 | CeTZ 重画：旧图频率轴只有单线与括号框，各频段位置错层；按扫描改为双轨刻度尺（f 标 10^4…10^18、λ 标 10^4…10^-10，右端 f in cycles/sec、λ in meters）与各频段横线加花括号（radio waves 向左虚线箭头、micro-waves、infrared、visible 双虚线与弯箭头、ultraviolet、x-rays 与 γ-rays 向右虚线箭头） | 扫描 p.589 @200 dpi 裁图 |
| Fig. 31-22 | p.591 | CeTZ 重画：旧图外框与回路均为细线、两条 B 箭头只画在回路右侧、旋转箭头位置偏；按扫描改为粗线外框与回路，两条 B 箭头横贯整个外框（穿过回路）并在右端标 B 矢量，P1、P2 虚线轴顶端各加旋转箭头 | 扫描 p.591 @200 dpi 裁图 |
| Fig. 31-23 | p.591 | CeTZ 重画：旧图缺外框、U 形导线右端闭合（A、B 处连成封闭矩形）且 15 cm 尺寸线位置不对；按扫描改为粗线外框与向右开口的 U 形导线、右端可动导线 AB（两端带方块滑块、导线伸出）、15 cm 尺寸线（两端竖线、中间标注）与 2 cm 双箭头 | 扫描 p.591 @200 dpi 裁图 |
| Fig. 31-24 | p.592 | CeTZ 重画：旧图缺外框、磁极块与线圈比例不符、线圈只是折线且 (b) 标 J′；按扫描重画——加外框，S/N 极块（侧面排线）、B⃗ 箭头、扁长线圈 KJL 与向下弯曲的两根导线接电流表 P、Q（电流表为斜放盒子带表盘与指针），(a) 中 L 在上 J 在下，(b) 中线圈末端卷成小圈、J 在上 L 在下，标 J 而非 J′ | 扫描 p.592 @200 dpi 裁图 |
| Fig. 31-25 | p.592 | CeTZ 重画：旧图缺外框，磁铁为分块矩形且极性块填灰、线圈椭圆过大偏左、箭头位置不对；按扫描改为带外框，圆柱磁铁（S 在上 N 在下，顶部椭圆口）、其上三条下落标记短线、右侧向下箭头，宽椭圆 wire loop 位于磁铁正下方，标签 wire loop 配弯曲箭头指向椭圆；去掉扫描没有的 v 标注 | 扫描 p.592 @200 dpi 裁图 |
| Fig. 31-26 | p.593 | CeTZ 重画：旧图缺外框，磁极块画成一块菱形平台、线圈为窄矩形，N/S 位置与尺寸标注（2 cm、10 cm、3 cm、4 cm）布置和扫描不符；按扫描改为带外框，上方粗线圆角矩形线圈（10 cm × 2 cm，尺寸线与引出线）及其下垂两条虚线，下方左 N 块、右 S 块（立体透视，3 cm 与 4 cm 尺寸线）；宽度限为 42% 以控制高度 | 扫描 p.593 @200 dpi 裁图 |
| Fig. 24-16 | p.438 | CeTZ 重画：去掉整幅格线与外加的 0.3/0.4 满格网格，仅保留扫描上的引线（纵轴到折线的 1-4 横引线、横轴到折线的 0.1/0.2/0.3 竖线、0.4 处整高竖线）；折线过 (0.1,1)、(0.2,2)、(0.3,4) 并继续上升至约 (0.33,4.6)，原终点 (0.32,4.5) 已改 | 扫描 p.438 @200 dpi 裁图 |
| Fig. 24-17 | p.439 | CeTZ 调整：(a) 补上曲线下方（下支与横轴之间）灰色阴影，与 (b)(c) 一致；(a) 两支箭头方向改为上支指向尖端、下支指向原点，与扫描一致 | 扫描 p.439 @200 dpi 裁图 |
| Fig. 24-18 | p.439 | 由简化侧视 CeTZ 改为扫描裁剪的灰度位图 fig24-18.png（原图为带阴影、轮子与底座的立体写实溜冰鞋，四根锯条与上方质量块），宽度 55% | 扫描 p.439 @200 dpi 裁图 |
| Fig. 24-22 | p.442 | CeTZ 重画：弹簧由锯齿线改为约 6.5 圈紧密螺旋线圈，平台为斜置四边形，h/x 标距箭头与刻度线按扫描像素坐标重画 | 扫描 p.442 @200 dpi 裁图 |
| Fig. 33-14a | p.631 | CeTZ 重画：三幅晶体薄片（带转轴、倾斜不同）各配一条点划线中子束，左、右两幅束穿过晶片，中间一幅束在晶片上表面反射；原图把三块晶片画成同样的平板且只有中间有反射，现按扫描的立体薄片、转轴与束线走向重绘 | 扫描 p.631 @200 dpi 裁图 |
| Fig. 33-14b | p.631 | CeTZ 重画：两幅层状晶体剖面（灰底、两条界面线、间距 d），各有两条入射箭头束、其反射束、虚线垂直波前，右幅标 $d sin theta$ 并有引线；原图缺灰底、波前与箭头走向不符，且误加了原子点 | 扫描 p.631 @200 dpi 裁图 |
| Fig. 33-14c | p.631 | CeTZ 重画：中子源、晶体（带指针刻度弧）、中子探测器（弯曲块）、计数器与灰色弯箭头；右侧计数曲线纵轴 Neutrons / 20 Seconds（1000–5000），横轴 9° 10° 11°，标题 Glancing Angle $theta$；删去扫描没有的 "10.01°" 曲线标注 | 扫描 p.631 @200 dpi 裁图 |
| Fig. 34-1 | p.640 | CeTZ 重画：按扫描重绘实验装置——电子枪粗壳与 V 形阴极、两根抽气管、带斜线阴影壁的气体室（左壁喷口、右壁小孔）、气体分子点与小箭头、虚线电子束点列、右侧测量管道及向下箭头、引线 $V_A$ 标距；标注文字位置与引线按扫描（原图枪壳为矩形、气体室无阴影壁、无分子箭头、标注错位） | 扫描 p.640 @200 dpi 裁图 |
| Fig. 34-2 | p.641 | CeTZ 重画：汞、铯能级图——能级线为实线接点线（汞 10.4/8.84/6.67/4.86，铯 3.87/2.3/1.38），电离区为细点画，基态线为带 0 与 "ground state" 的断续粗线；原图能级线短、电离点过大、标注位置不符 | 扫描 p.641 @200 dpi 裁图 |
| 技术性 | ch34 | 共用函数 stipple-band 改为小点伪随机点画（可调 r、n），供 Fig. 34-2、34-3、34-6、34-7a 的电离连续区使用；原版点径过大 | — |
| Fig. 34-3 | p.643 | CeTZ 重画：三幅灰底面板各含"原子板"（细能级线、核点、粗线表示原子当前能级）与带条纹的 load、电子点加箭头、白色虚线连接；(a) 标 before/after、energy levels of atom，(b) 激发后粗线升至第二能级并垂下 load，(c) 光子为波线加 load；原图（简化 billboard）缺灰底、虚线、标注 "energy of atom" 的引线与光子形态 | 扫描 p.643 @200 dpi 裁图 |
| Fig. 34-6 | p.647 | CeTZ 重画：四幅灰底面板 (a)–(d)，原子板顶部为点画电离区，光子为波线加带条纹 load，白色虚线连接；(b) 粗线升至第一激发态并垂下 load 且标 "photon absorbed"，(d) 原子板被白色椭圆圈出电离区并用白色弯箭头指向 "same as" 的电子；原图缺灰底、波线光子与引线，(d) 缺椭圆与弯箭头 | 扫描 p.647 @200 dpi 裁图 |
| Fig. 34-7a | p.648 | CeTZ 重画：去掉原图外框；左轴 0–13.6（刻度 0,2,…,12,13.6）与右轴 0 至 −13.6（−2…−12）刻度位置按扫描，能级线向上收敛至 13.6，电离区点画，Lyman 三条长箭头（α β γ etc.）与 Balmer 四条短箭头（$H_alpha$…$H_delta$ etc.）端点按扫描，标 Lyman series、Balmer series、ionization；原图能级线与箭头位置不符、多余外框 | 扫描 p.648 @200 dpi 裁图 |
| Fig. 34-10 | p.654 | CeTZ 重画：(a)(b) 两幅改为带内外缘与立壁的环形水槽透视图（灰底），槽壁上画白色水波——(a) 前壁实线波、后壁虚线波，波峰谷整齐衔接；(b) 两列波错开相交；原图为两个平面同心椭圆加折线，不是槽壁透视 | 扫描 p.654 @200 dpi 裁图 |
| Fig. 34-13 | p.657 | CeTZ 重画：外框；阴极 S 为开口方括折线并带 V 形灯丝，左下出线接可变电源 $V_1$，$V_2$ 带斜箭头，$V_3$ 为固定电池，虚线栅极 $G_1$、$G_2$ 自上而下与底线相接，板极 P 为粗竖线并经圆圈电流表 I 回到 $V_3$；标注字母改为粗体无衬线，位置按扫描（原图 S 为竖线、电源符号与连线走向不符） | 扫描 p.657 @200 dpi 裁图 |
| Fig. 34-14 | p.658 | CeTZ 重画：按扫描的立体台阶模型重绘——A 顶面带油灰球、C 台阶、B 与 D 平台，B/D/A 右侧竖纹阴影面，地面 G 平行四边形置于模型下方，外框，A/B/C/D/G 粗体字母及弯箭头；原图为简化的平台示意，台阶层次、阴影面与地面位置与扫描不符 | 扫描 p.658 @200 dpi 裁图 |
| Fig. AN-1 | p.680 | CeTZ 重画：外框比例、视线粗箭头（first surveyor 与 second surveyor 方向）、两条虚线连到 apparent、镜面斜矩形、apparent 处短箭头及五处标注位置按扫描像素坐标重排；原图外框偏高、点过大、标注位置偏离 | 扫描 p.680 @200 dpi 裁图 |
| Fig. AN-3 | p.681 | CeTZ 重画：原图在脉冲下方多画了一条贯穿的水平基线（脉冲与基线重叠），改为基线与脉冲为同一条粗曲线（左平、缓降成谷、陡升、右平），空心箭头位置按扫描 | 扫描 p.681 @200 dpi 裁图 |
| Fig. AN-4 | p.682 | CeTZ 重画：基线与脉冲合为同一条粗曲线（先小谷后大峰），线宽加粗，空心箭头位置与大小按扫描 | 扫描 p.682 @200 dpi 裁图 |
| Fig. 33-2 | p.613 | **原书错误（项目负责人授权按正确内容订正）**：纵轴说明扫描印作 `occured`，订正为 `occurred`；源码注释记原书作 `occured`。 | 扫描 p.613；英文正字法 |
| Fig. 13-3 | p.223 | **读数订正（以数据表为准）**：玻璃实验点此前按扫描目测取 (10°,5.6°)、(20°,11.7°)、(30°,18.3°)…，比 Table 1 低约 1°，且与 Table 1 自身的比值（i/r=1.50、1.50、1.53…；sin i/sin r≈1.5）不符。现改为 Table 1 的数值 (10,6.7)、(20,13.3)、(30,19.6)、(40,25.2)、(50,30.7)、(60,35.1)、(70,38.6)、(80,40.6)，末端 (90, 41.8)（= arcsin(1/1.5)）；曲线仍为光滑线。**原书图上的点位目测略低于表值（约 1° 以内），属绘图精度，不照录。** | Table 1 数据；sin i / sin r 一致性检验 |
| Fig. 12-20 | p.210 | **星数订正（提高对比度后读定）**：旧稿 (a)(b) 各画 6 颗星，扫描实为各 **5 颗**；(b) 是 (a) 绕中心转 180° 的像（图题 "Try looking at the page upside down"）。按扫描像素位置重画：(a) 五星为 (354,176)、(354,214)、(82,244)、(208,244)、(145,306)（@300 dpi 裁图坐标），(b) 为 x′=925−x、y′=485−y 的旋转像；灰底为一整块，标注 `stars as seen`、`stars as photographed`、`(a)`、`(b)` 位置按扫描。 | 扫描 p.210 @300 dpi，提高对比度后检出亮点 |
| Fig. 29-19 | p.542 | **下标订正（据题意）**：右下角矢量图中短竖箭头的标注，扫描下标无法辨认（400 dpi 下像 s/B/8），此前按 `v_x` 录入。据题 12(d)——"it picks up a sidewise velocity … How big is this sidewise velocity"——该箭头是电子穿出偏转板时的**侧向速度（sidewise）**，水平方向的 `v` 是束速度，故订正为 `v_s`（`s` = sidewise）；`x` 与该量不符。源码注释记旧作 `v_x`。 | 扫描 p.542 @400 dpi；题 12(d) 文义 |
| Fig. 19-10 | p.327 | **图形订正（以扫描为准，推翻第 351 行旧登记）**：扫描为**锥形瓶（Erlenmeyer）**——细颈、带瓶塞与瓶颈金属丝圈，瓶内一支斜放的试管（带细线），瓶放在 `disc on Dry Ice bearing` 圆盘上，桌面右侧一圈弹簧／绳，背景为灰色墙面；旧稿画成圆底烧瓶，且无背景与试管细线。第 351 行"圆底烧瓶"的结论有误，已更正。按扫描重画，标注 `disc on Dry Ice bearing`（三行，带曲线指引）。 | 扫描 p.327 @200 dpi 裁图 |
| Fig. 19-19 | p.334 | **图形订正（以扫描为准，推翻第 352 行旧登记）**：扫描中船**尖头在右**（左端为带竖线阴影的方头），**两根绳 F₁、F₂ 都系在船尖**：F₁ 向右上（与运河上沿成 60°，60° 弧夹在 F₁ 与运河上沿线之间），F₂ 向右下（与过船尖的水平参考线成 30°）；运河两条直线，标注 `canal`、`F₁ = 400 Newtons`、`F₂ = 320 Newtons`。旧稿船头朝左、绳系船右端、60° 弧位置不对；第 352 行"船尖端在左"的结论有误，已更正。 | 扫描 p.334 @200 dpi 裁图；题 30 要求两绳合力沿运河，几何亦合 |
| Fig. 21-6 | p.361 | **铭文订正并去掉黄色高亮**：此图是哥白尼《天体运行论》（1543）的行星轨道图，圈上拉丁铭文印得很小。@400/900 dpi 放大后可读出：IIII 圈为 `Martis bima revolutio.`（旧稿猜读 `biennis`，字形只有 4 个字母，不符）；VI 圈为 `Venus nono mense reducitur.`（旧稿作 `Veneris … reducitur`，扫描清楚是 `Venus`）；VII 圈为 `Mercurius LXXX dierum spacio circuit.`（旧稿作 `Mercurii … diebus reducitur`，扫描清楚是 `Mercurius`、`dierum`）。**证据级别**：IIII 的 `bima`、VI 的 `Venus`、VII 的 `Mercurius`、`LXXX`、`dierum` 为扫描字形直接读出；VI 的 `nono mense reducitur`、VII 的 `spacio circuit` 字形漫漶，据哥白尼原图该两圈的标准铭文补全。其余圈（I–III、V、Sol、Terra）与扫描一致。旧稿中的 TODO 与黄色高亮因此移除。 | 扫描 p.361 @400/900 dpi；哥白尼原图标注 |
| Fig. 29-20、29-21 | p.543 | 改为灰度位图（`figures/fig29-20.png`、`figures/fig29-21.png`，`crop-figure.py`，p.543 @200 dpi）：两幅都是带点彩阴影与写实形体的立体插图（量热器与烧杯、电风扇、电解池等），CeTZ 简化轮廓无法保真，按项目规则（半色调／写实插图用裁图位图）改用扫描裁剪；`fig-29-20()`、`fig-29-21()` 现直接返回 `image`，章文件的 `#fig` 调用不变。 | 扫描 p.543 @200 dpi 裁图 |
| Fig. 17-17 | p.291 | **版式订正（改回原书的单列）**：四幅照片 (a)–(d) 在扫描中是**自上而下单列**排列，图题 "In the top picture … passing through p = 1/2 in the third photograph" 的"最上一幅""第三幅"依赖这一顺序；此前改成 2×2 网格后指称不明。改回单列自上而下 (a)(b)(c)(d)，每幅宽 44%（总高约 18 cm），位图内容不变。 | 扫描 p.291；图题文义 |

## 十六、Part I（ch01–09）独立复核（2026-11-25，主会话组织，T1–T9 文字组与 P1–P4 图组）

> 范围：p.2–177（ch01–09）及书末答案中 ch02–09 条目（p.679–680）。方法同第十三节：子 agent 逐页对照 200 dpi 扫描，OCR 文字层只作定位；录入错误先登记再改，疑似原书错误只报告，强调口径差异只报告。

### 一、文字／标点／页界订正（共 4 处）

| 页 | 章 | 位置 | 源码原作 | 订正为（扫描） | 类别 |
|---|---|---|---|---|---|
| p.7 | ch02 | ch02.typ 第 12 行 | `Run them by fast enough and the eye` | `Run them by fast enough, and the eye` | 标点漏录（400 dpi 确认） |
| p.93 | ch06 | ch06.typ L246 | `straight-line path (See Chapter 5, especially Sections 5-8 and 5-9). There` | `straight-line path. (See Chapter 5, especially Sections 5-8 and 5-9.) There` | 标点 |
| p.99 | ch06 | ch06.typ L359 | `(Fig. 6-31 (b))` | `[Fig. 6-31 (b)]` | 括号 |
| p.680 | 答案 ch6 | answers.typ 页界 | `// p.680` 在 #22 之后 | 前移到 #21 之前（p.680 左栏顶部即 #21、#22） | 页界 |

**核对无差异**：ch01（p.2–6）、ch03（p.22–39）、ch04（p.40–53）、ch05（p.54–81）、ch07（p.105–124）、ch08（p.125–159）、ch09（p.160–177）正文、公式、表格、脚注、习题与星号 short problems 及节号、Further Reading、图号与图题全文、页界位置均与扫描一致（逐页看图）。ch08 的已登记原书印刷错误（p.128 `suface`、p.130 `Ten-nesssee`、p.141 节号漏 `8-`）照既有登记，无新增。

### 二、需项目负责人裁定（本批未改）

- **ch06 p.103 题 15**：扫描 "…respectively 4.00 m. 2.50 m, and 8.50 m?"，450 dpi 下第一处 `m.` 是句点、第二处是逗号；按上下文第一处应为逗号。**疑似原书印刷错误，源码照扫描录入**。
- **ch03 p.39 题 25(a)**：扫描印作 `4.24.m`（m 前多一个小点），源码 `4.24 m`；第 431 行已登记为照源码。
- **强调（斜体/粗体）口径仍未定**：ch02 `time`、`space`、`motion`、`distance`、`matter`、`persistence of vision` 源码为粗体、扫描为斜体；p.7 `senses` 扫描斜体、源码无强调；ch05 Fig. 5-28 图题 `mi/hr-sec` 源码斜体、扫描无衬线体看不出；ch01、ch04 Further Reading 作者名扫描为小型大写、源码为全大写。
- **引号**：ch01 弯引号、ch02 直引号，扫描为弯引号；口径未定，未改。
- 图 9-14b、9-14c 分图标签扫描只印 `14b`、`14c`（无 `9-` 前缀），源码 `fig("9-14b")` 输出 `Fig. 9-14b`（组件呈现）。
- ch08 Fig. 8-16 图题 A、B 在原书带矢量箭头，源码用斜体（矢量记号口径待定）。

### 三、图类订正（P1–P4，逐图对照扫描）

| 图 | 页 | 订正 | 依据 |
|---|---|---|---|
| Fig. 2-8 | p.18 | CeTZ 重画：框改为 100×56（原 100×47，扫描宽高比约 1.8）；斜线改为自左边 5 条加自顶边 2 条、地面线 4 条（原 7 条等距斜线），三柱改为圆端等高长柱（原为尖顶短柱），数字 1、2、3 位置依扫描 | 扫描 p.18 @200 dpi 裁图 |
| Fig. 2-9 | p.19 | CeTZ 重画：原图为窄长竖构图（60×104）且布局与扫描不符；改为近方形（100×105）的透视图——环架立柱在左、上盘（带槽）、带虚线顶的中央立柱、底盘（三层椭圆、四处胶带、立柱旁径向切口）置于木箱上；全部标注文字（tube clamp / ring stand / slot / disc of carbon paper … / masonite discs … / cut to get disc around post / tape / phonograph turntable）位置与引线依扫描 | 扫描 p.19 @200 dpi 裁图 |
| Fig. 2-7 | p.13 | 宽度调整：图函数宽度由 55% 收窄为 38%（16 cm 栏宽下高度 15.4 cm → 约 10.6 cm），图形内容与扫描一致未改 | 扫描 p.13 @200 dpi 裁图 |
| Fig. 2-10 | p.20 | CeTZ 重画：加边框；圆盘改为倾斜椭圆（原为正圆），光束改为自狭缝穿过圆盘射向屏的一束平行线（原为分三段短线），狭缝改为椭圆板上的竖直细椭圆，加两段顺时针转动弧箭头，屏改为被圆盘遮挡的平行四边形；标注 light source / slot / plastic disc / screen 去掉扫描没有的引线箭头，位置依扫描 | 扫描 p.20 @200 dpi 裁图 |
| Fig. 3-2 | p.25 | CeTZ 调整：加浅灰底板；direction 2 改为沿斜线斜写并移到斜线右侧（原为水平居中压在线上，为检索而改，现文本层经核查仍可检索）；构图比例按扫描（100×73，原 100×80）；顶点、标签位置依扫描 | 扫描 p.25 @200 dpi 裁图 |
| Fig. 3-4 | p.26 | CeTZ 调整：引线由直线改为曲线箭头（camera、base line、length of path、image of far/near star，依扫描）；小三角形的边 l 改为扫描所示手写体 ℓ；为压缩高度，顶部「to far star」虚线段缩短 30 单位（画布 100×250 → 100×220，纯示意长度，几何比例 d、b、l、s 不变），宽度 60% → 46%。原图在书中为通栏整幅高图，16 cm 栏宽下仍超过 11 cm 上限，见报告 | 扫描 p.26 @200 dpi 裁图 |
| Fig. 3-12 | p.32 | 宽度调整：图函数加 `width: 42%`（16 cm 栏宽下高度 24.4 cm → 约 10.8 cm）；图形内容（扇形刻度 0–10、指针与 0–6 小尺、剖开圆筒及 0–8、0–9、0–3 刻度）与扫描一致未改 | 扫描 p.32 @200 dpi 裁图 |
| Fig. 3-13 | p.33 | 宽度调整：图函数加 `width: 60%`（16 cm 栏宽下高度 17.7 cm → 约 10.8 cm）；手形轮廓、单位方格与细网格阴影区与扫描一致未改 | 扫描 p.33 @200 dpi 裁图 |
| Fig. 3-15 | p.38 | 由 CeTZ 简化小艇图改为扫描裁剪的灰度位图 figures/fig3-15.png（印刷页 p.38，200 dpi，rect 140,1380,960,1700）：原图为带船尾浪花、人物细节的写实线条画并有四支箭头，CeTZ 版缺船尾浪花、船体细节与人物 | 扫描 p.38 @200 dpi 裁图 |
| Fig. 4-1 | p.41 | CeTZ 重画：去掉扫描没有的带箭头坐标轴，改为浅灰底板 + 刻度短线（仅 4 处横轴短刻度与纵轴 300–1500 小刻度）；直线改为从原点伸至 W≈1500 以上的粗线，三个数据点改为白边实心点，竖线垂到横轴；轴标 Weight (lb.)、Volume (ft³) 改粗体，刻度数字位置依扫描（画布 110×70 → 100×76） | 扫描 p.41 @200 dpi 裁图 |
| Fig. 4-2 | p.42 | CeTZ 重画：外形与扫描不符，旧图两个轮廓均为竖置圆肾形、凹口朝右下且方格满布；改为斜置肾形（长轴自左下至右上、右侧凹口，小图在左上、线性尺寸 1:3），轮廓粗线，方格按轮廓求交裁剪（大图 7 竖×9 横线，小图 6×9）；宽度限为 70%（原无限定，高度 11.2 cm → 约 10.5 cm） | 扫描 p.42 @200 dpi 裁图 |
| Fig. 4-3 | p.43 | CeTZ 重画：旧图两个轮廓形状与扫描不符（过于不规则、凹口位置与深度不同）；改为按扫描读取的两个肾形（凹口朝左，大图线性尺寸为小图 2 倍），粗轮廓，两条互相垂直的对角线与 L、M、L'、M' 标注位置依扫描；宽度限为 80% | 扫描 p.43 @200 dpi 裁图 |
| Fig. 4-4 | p.43 | CeTZ 重画：旧图为黑色细网格 + 带箭头黑色坐标轴；扫描为浅灰底板、白色网格线、无坐标轴、深色粗曲线与四个空心圆，轴标为粗体；按扫描改（画布 110×78 → 100×87.4，宽度 78%） | 扫描 p.43 @200 dpi 裁图 |
| Fig. 4-5 | p.44 | CeTZ 重画：旧图为黑色细网格 + 带箭头黑色坐标轴；扫描为浅灰底板、白色网格线、无坐标轴、深色粗曲线与空心圆 (0,0)、(2,8)、(3,27)、(4,64)，轴标粗体；按扫描改（画布 100×86 → 100×100.8，宽度限为 68%，高度 11.9 cm → 约 11 cm） | 扫描 p.44 @200 dpi 裁图 |
| Fig. 4-6 | p.45 | CeTZ 重画：射线、短线改为粗线；水平距离线改为粗箭头、6m/12m 嵌在线中（原在线上方）；4 m²、16 m² 与弯引线箭头位置依扫描；文字改粗体；去掉扫描没有的箭头/多余短斜线位置偏差（短线改为 x≈518–797 一条与自 P 出发的短射线各一）；画布 170×62 → 100×38 | 扫描 p.45 @200 dpi 裁图 |
| Fig. 4-7 | p.46 | CeTZ 重画：旧图为黑色细网格 + 带箭头黑色坐标轴；扫描为浅灰底板、白色方格线（每 5 m、每 0.1 强度）、无坐标轴、深色粗曲线、五个实心点，纵轴只标 1 与 0，轴标粗体；标注 1/4 I1 等改为斜线分数写法（原 $1/4 I_1$ 排成叠分数）；画布 180×96 → 100×80，宽度 85% | 扫描 p.46 @200 dpi 裁图 |
| Fig. 4-1 | p.41 | 宽度调整：图函数加 `width: 88%`（16 cm 栏宽下高度 12.2 cm → 约 10.7 cm） | 扫描 p.41 @200 dpi 裁图 |
| Fig. 5-12 | p.61 | CeTZ 调整：直线终点由 (50 sec, 30 m) 延长到约 (56 sec, 33 m)，纵轴相应加长（旧图线止于 t=50；新图与扫描一致，线端越过 30 m 刻度） | 扫描 p.61 @200 dpi 裁图 |
| Fig. 5-16 | p.63 | CeTZ 重画：横纵比按扫描（4.0 sec 对 20 m 约 1:0.9）；“2.5 m/sec”“5.0 m/sec”改为沿线旋转；10 m 箭头移到 t = 4.0 处（双箭头，文字竖排于右侧）；“20 meters”双箭头中间断开、文字竖排；“4.0 sec elapsed”箭头两端带箭头、中间断开放文字；横轴刻度写作 0、1.0 … 5.0；10 m 与 30 m 虚线自 t = 4.0 向右（旧图：标注水平放置、10 m 箭头在 t≈4.3、20 m 箭头在 t≈5.1 且文字在上方，刻度写作整数，图偏扁） | 扫描 p.63 @200 dpi 裁图 |
| Fig. 5-19 | p.65 | CeTZ 调整：右图横向压缩到约左图的 1/3（旧图约 0.56），右图纵轴标题与左图分开不再重叠，横轴刻度仅标 0 与 3.0，左图刻度写作 0、1.0、2.0、3.0（旧图写作整数 1、2、3） | 扫描 p.65 @100 dpi |
| Fig. 5-21 | p.66 | CeTZ 调整：“Time (hours)” 标签由压在横轴与 0.60 刻度字上移到横轴上方（与扫描相同位置）（旧图：标签与刻度数字重叠） | 扫描 p.66 @100 dpi |
| Fig. 5-22 | p.67 | CeTZ 重画曲线：按扫描读点改为平滑曲线（t=0 时 x≈7 m，约 t=25–45 s 陡升，45 s 后趋缓至 40 m，约 t=80 s 后再升至约 50 m），圆点移到 (50 s, 38.4 m) 的曲线上（旧图：折线、拐点明显，端点形状不同） | 扫描 p.67 @100 dpi |
| Fig. 5-23 | p.67 | CeTZ 重画曲线：改为平滑上凸曲线，起点 (45 s, 33.0 m)、终点 (55 s, 39.85 m)，圆点 (50 s, 38.5 m) 落在曲线上（旧图：折线，终点约 40.5 m，圆点偏离曲线） | 扫描 p.67 @100 dpi |
| Fig. 5-24 | p.68 | CeTZ 调整：“Point 1”“Point 2” 标签移到曲线上方并加指向圆点的引线箭头（旧图：标签无引线、置于点下方/左侧） | 扫描 p.68 @100 dpi |
| Fig. 5-25 | p.69 | CeTZ 调整：位置-时间曲线改为与 Fig. 5-22 一致的平滑曲线；“Point 1”“Point 2” 标签加引线箭头（Point 2 在圆点右侧）；补 t = 50 sec 处自横轴到曲线的竖直虚线（旧图：折线，标签无引线，无 t=50 竖虚线） | 扫描 p.69 @100 dpi |
| Fig. 5-26 | p.70 | CeTZ 调整：切线改为与曲线同粗；“Tangent” 标签移到曲线右上方、引线指向切线；“Point of tangency” 标签移到圆点右下方、引线指向圆点（旧图：“Tangent” 在左侧长引线，“Point of tangency” 引线方向不同） | 扫描 p.70 @100 dpi |
| Fig. 5-31 | p.72 | CeTZ 重画（a）（b）两幅：(a) 切线 1.5 m/sec² 过点 1 (10, 20) 与点 2 (30, 50)，曲线按扫描为起点约 (12, 13)、经 (20, 35) 平台后升至约 (32.5, 47)，点 1、2 为空心圆；Δt = 20 sec 箭头在 61 m/sec 高度、Δv = 30 m/sec 箭头在 t≈35 处，文字压在箭头线上；(b) 切线过 (20, 50)、(40, 20)，曲线 (17, 48) 下降至 (38, 12)，Δv = −30 m/sec 箭头在 t≈12 处向下，Δt = 20 sec 箭头在 t = 20–40，(b) 中无点 1、2 标记；整图限宽 72%（旧图：两幅曲线形状、切线位置、箭头位置均与扫描不符，(b) 多出“1”“2”标记，高 17.8 cm） | 扫描 p.72 @200 dpi 裁图 |
| Fig. 5-33 | p.74 | CeTZ 重画：速度-时间曲线改为扫描形状（起点偏低、经 t1 处过切点后升至 t 处，小峰后下凹至 t_i 处极小，再上升），切线自 (t1, v1) 过曲线上 t 点到 (t2, v2)；阴影只在 t_i 到 t_f 之间曲线下方；竖虚线在 t1、t、t2；补纵轴 “0” 标注（旧图：折线，t_i 处阴影为错位多边形，t_f 与竖虚线位置不符） | 扫描 p.74 @200 dpi 裁图 |
| Fig. 5-34 | p.75 | CeTZ 重画：位置-时间曲线改为扫描的平滑形状（起点偏低，上升后微凹，经 t1 附近谷底，再升至 x2 之上并趋平），割线自 (t1, x1) 到 (t2, x2)，曲线不经过 (t1, x1) 点（与扫描一致）（旧图：折线，曲线过 (t1, x1) 点） | 扫描 p.75 @200 dpi 裁图 |
| Fig. 5-35 | p.76 | CeTZ 重画：三幅图各自带有纵轴标题 “Velocity”（旋转，位于各自纵轴左侧）、“Time” 标在各自横轴右端上方、t_f 刻度小竖线、“+”“−”“0” 标记；(a) 自正速度线性降至负值，(b) 三角形 0→峰值→0，(c) V 形，终点均在 t_f（旧图：(b)(c) 的 “Velocity” 标题错位落在相邻图的横轴上，“Time” 位于图下方，(a) 折线终点不在 t_f，坐标轴带箭头） | 扫描 p.76 @100 dpi |
| Fig. 5-39 | p.78 | CeTZ 重画：四幅图按扫描 2×2 排布，(a)(b)(c)(d) 图序在各图左上、各自带纵轴标题 / 横轴标题（(b) 无标题，纵轴刻度 1–6，横轴 0–6），线条加粗，虚线框出终点，(d) 纵轴自 190 到 200 磅（含 1 磅小刻度）、横轴 0–4 周；整图限宽 90%（旧图：四幅图上下错叠、“Time (hours)”“Weight (pounds)” 与刻度文字重叠，整图高 16.9 cm；(b)(c)(d) 纵轴比例与扫描不符） | 扫描 p.78 @100 dpi |
| Fig. 5-40 | p.78 | CeTZ 调整：横轴刻度标签补全为 0.00、0.10 … 1.00 共 11 个，并加刻度线（旧图仅标偶数位 0.00、0.20 …，无刻度线） | 扫描 p.78 @100 dpi |
| Fig. 5-41 | p.79 | CeTZ 调整：折线拐点改按扫描——峰值平台自 t≈0.53 到 0.80 hr（旧 0.53–0.77），下降拐点在 (1.28, 3)（旧 1.25），回到 0 的终点在约 1.5 hr（旧 1.44），线加粗 | 扫描 p.79 @200 dpi 裁图 |
| Fig. 5-42 | p.79 | CeTZ 调整：曲线由折线改为平滑曲线并加粗（数据点不变，形状与扫描一致） | 扫描 p.79 @200 dpi 裁图 |
| Fig. 5-44 | p.80 | 位图重裁（crop-figure.py，rect 235,1725,1585,2000 @200 dpi）：原裁剪右端缺失（刻度尺末端与照片右边缘被截掉，末个小球贴边），现补全刻度尺右端及照片整体边缘，保留 0.10–1.50 标注与十个小球 | 扫描 p.80 @200 dpi |
| Fig. 5-4 | p.57 | 限宽：图 (a)(b) 上下叠放原高 14.2 cm，加 width: 72% 后约 10.2 cm（仅版面，图内容不变） | 版面高度上限 |
| Fig. 6-1a / 6-1b / 6-2 | p.83 | 仅限宽（width: 92%/92%/90%）以满足高度上限；几何与标注经核对与扫描一致 | 扫描 p.83 @200 dpi 裁图 |
| Fig. 6-3 | p.84 | CeTZ 重画：按扫描坐标重画；(a)(b) 由上下排列改为左右并排以降低高度；位置矢量 d₁、d₂ 补箭头、坐标轴改为无箭头细线；A、B、C、s、t 及 A→B 旁转向的 r 标注位置对齐扫描（旧图 150×100 竖排，版面高 23.5 cm） | 扫描 p.84 @200 dpi 裁图 |
| Fig. 6-4 | p.84 | CeTZ 调整：位置矢量 d₁、d₂ 补箭头（扫描为带箭头的白线）；限宽 88%；其余几何不变 | 扫描 p.84 @200 dpi 裁图 |
| Fig. 6-5 | p.85 | CeTZ 调整：位置矢量 d₁、d₂ 补箭头；限宽 90%；其余几何不变 | 扫描 p.85 @200 dpi 裁图 |
| Fig. 6-6 | p.85 | CeTZ 重画：按扫描坐标；x′ 虚线向 O 轴方向左延、y′ 虚线向 O′ 下方延伸；d₁、d₂、d′₁、d′₂ 均补箭头；各标注位置对齐扫描；限宽 80% | 扫描 p.85 @200 dpi 裁图 |
| Fig. 6-7 | p.85 | CeTZ 重画：(a) A 为向左长箭头、B 为右下短箭头；(b) A、B、A+B 三角形的方向与比例按扫描（旧图 B 与 A+B 的斜率偏差较大）；限宽 90% | 扫描 p.85 @200 dpi 裁图 |
| Fig. 6-8 | p.86 | 仅限宽（width: 45%）以满足高度上限（旧高 21.5 cm）；几何与标注经核对与扫描一致 | 扫描 p.86 @200 dpi 裁图 |
| Fig. 6-9 | p.86 | 仅限宽（width: 50%）以满足高度上限（旧高 18.5 cm）；几何与标注经核对与扫描一致 | 扫描 p.86 @200 dpi 裁图 |
| Fig. 6-11 | p.88 | CeTZ 重画：(a) AB 为竖直长箭头、BC 为其端点处短水平箭头、AC 带箭头；补两条指向 AB、BC 标注的弯箭头引线；(b) v_a 竖直、v_w 水平、v_g 斜向，标注 v_w = 50 km/hr / east、v_a = 250 km/hr / north 位置与断行对齐扫描，比例尺 0–100–200 km/hr 改为带端点与中点刻度的“匚”形（旧图 AB 为倾斜线，无引线）；原图 A、C 处白色飞机剪影不重绘 | 扫描 p.88 @200 dpi 裁图 |
| Fig. 6-12 | p.89 | CeTZ 重画：(a) 两岸改为粗线加点描、水中补细线、Current 箭头位置；(b) 速度直角三角形比例改为 v_w:v_c = 2:1（扫描竖边 408 px、横边 203 px；旧图约 4:3），v_c、v_w、v_b 标注位置对齐；限宽 52% | 扫描 p.89 @200 dpi 裁图 |
| Fig. 6-13 | p.89 | CeTZ 调整：v_c 与 ½ mi/hr 同行置于上边之上，v_b 竖线自 v_w 起点下方延伸，各标注位置按扫描；限宽 85% | 扫描 p.89 @200 dpi 裁图 |
| Fig. 6-14 | p.90 | CeTZ 调整：补原点与两条白虚线处共 3 个直角标记，引线改为弯曲箭头、“Component of …”标注居中位置按扫描，A 标注沿矢量方向旋转；限宽 85% | 扫描 p.90 @200 dpi 裁图 |
| Fig. 6-15 | p.90 | CeTZ 重画：(a) A 的尾端离开 EF，补 A 头、尾两条虚线垂线与两处直角标记，B 为 EF 上粗箭头；(b) A、C 同起点于 PQ 线上，补自 A 头至 PQ 的虚线垂线与直角标记；(c) 保持。为降低高度，(c) 移到 (a)(b) 右侧 | 扫描 p.90 @200 dpi 裁图 |
| Fig. 6-16 | p.91 | CeTZ 重画：补 north component 竖线上端细线延长、x 轴长基线、两条白虚线（此处黑虚线）及直角标记，velocity 标注沿矢量旋转，各标注位置按扫描；限宽 80% | 扫描 p.91 @200 dpi 裁图 |
| Fig. 6-17 | p.91 | CeTZ 重画：补地面（浅灰四边形）与两处直角标记；R_e 略向上倾斜、R_n、R_v、虚线投影位置按扫描坐标；标注 R_n、R_e 沿矢量旋转；限宽 70% | 扫描 p.91 @200 dpi 裁图 |
| Fig. 6-19 | p.92 | CeTZ 重画：八个箭头长度按扫描（逐个增长约等量，旧图比例偏差大），补连各箭头尖端的虚线、v 与 v+Δv 的弯箭头引线、Δv 的两条弯箭头引线，速度比例尺 0/100/300/500 标注与刻度按扫描；限宽 85% | 扫描 p.92 @200 dpi 裁图 |
| Fig. 6-20 | p.93 | CeTZ 重画：路径改为向下弯曲的曲线并与切线相切，补 instantaneous velocity 的弯箭头引线与矢量端点虚线，“horizontal / component / 2 m/sec”三行排列；限宽 75% | 扫描 p.93 @200 dpi 裁图 |
| Fig. 6-21 | p.93 | CeTZ 调整：距离比例尺端点标注由“0”改为“0.0”（扫描作 0.0）；限宽 80% 以满足高度上限 | 扫描 p.93 @200 dpi 裁图 |
| Fig. 6-23 | p.95 | CeTZ 重画：六面板按扫描——坐标轴去掉箭头、t 轴刻度标注改为 0/0.5/1.0/1.5（旧图 1.0 误显示为 1）、纵轴标签旋转 90°、曲线标注沿曲线旋转并置于曲线一侧、标题加下划线、各行纵向比例按扫描；限宽 72% | 扫描 p.95 @200 dpi 裁图 |
| Fig. 6-24 | p.96 | CeTZ 重画：(a) 路径曲线、t₁、t₂ 圆点、v₁、v₂ 与速度比例尺 0–20 m/sec 按扫描；(b) v₁、v₂、Δv = aΔt 三角形与加速度矢量、加速度比例尺 0/2.5/5.0 按扫描坐标；限宽 52% | 扫描 p.96 @200 dpi 裁图 |
| Fig. 6-25 | p.97 | CeTZ 重画：五个速度矢量 v₀–v₄ 的位置、长度、方向按扫描坐标（旧图方向与长度偏差）；仅取含图窄条，限宽 20% | 扫描 p.97 @200 dpi 裁图 |
| Fig. 6-26 | p.97 | CeTZ 重画：(a) 五矢量共起点；(b) 为 (a) 的平移，虚线扇形连至五个矢量头、相邻头之间的 Δv 折线，标注位置按扫描（旧图 (b) 折线与箭头错位）；限宽 75% | 扫描 p.97 @200 dpi 裁图 |
| Fig. 6-27 | p.97 | CeTZ 重画：(a) 11 个共起点矢量（v₂ … v₄）的弧形分布按扫描；(b) 为 (a) 右移，淡虚线扇形与 10 段 Δv 折线（弧形）；限宽 75% | 扫描 p.97 @200 dpi 裁图 |
| Fig. 6-28 | p.98 | CeTZ 重画：六个速度矢量自同一顶点发出，形状改为扫描的细长扇形（旧图过宽），相邻矢量头之间 5 段 Δv 折线；原尺寸窄条，限宽 17% | 扫描 p.98 @200 dpi 裁图 |
| Fig. 6-29 | p.98 | CeTZ 重画：(a) 圆（半径与扫描一致）及 v₁–v₅ 五条切向速度矢量位置；(b) v₁–v₅ 共起点扇形与 4 段 Δv、两条带引线的 Δv 标注；(c) 8 个矢量角度范围改为 0°–72°（旧图 0°–84°），Δv = aΔt 两条标注带引线箭头；(b)(c) 移到 (a) 右侧以降低高度 | 扫描 p.98 @200 dpi 裁图 |
| Fig. 6-30 | p.99 | CeTZ 重画：路径改为先波状再向下弯的曲线，v₁、aΔt 起点位于曲线转折处，标注位置按扫描；限宽 80% | 扫描 p.99 @200 dpi 裁图 |
| Fig. 6-31 | p.99 | CeTZ 重画：(a)(b) 坐标按扫描，(a) 补 aΔt 沿 v₁ 与垂直 v₁ 分量的虚线矩形，标注位置按扫描；限宽 75% | 扫描 p.99 @200 dpi 裁图 |
| Fig. 6-32 | p.100 | CeTZ 重画：P 点居下，R₁、R₂、R₃ 三条位置矢量方向与长度按扫描，补飞机航迹弧线；present / future position 各分两行；原图白色飞机剪影不重绘；限宽 70% | 扫描 p.100 @200 dpi 裁图 |
| Fig. 7-1b | p.106 | 原 CeTZ 为粗略示意（秤盘高度、砝码形状数量均与扫描不符），原图实为半色调照片式图像，改为从扫描页裁剪的灰度位图（fig-7-1b() 函数改为返回 image） | 扫描 p.106 @200 dpi 裁图 |
| Fig. 7-8 | p.118 | CeTZ 重画：卡片/灯箱/转盘布局与扫描一致（竖直透视屏置于灯箱前、唱片位于转盘顶面中部），反射光由 6 条箭头改为扫描的 4 条点划线箭头，人头侧影朝左 | 扫描 p.118 @200 dpi 裁图 |
| Fig. 8-4 | p.131 | CeTZ 重画：真空室内 Source 经支杆自左壁伸入，向各方向射出虚线／点划线／实线粒子线（原图为 7 条箭头射向屏），Screen 与显微镜（镜筒、透镜）及眼睛按扫描绘出，各标签带指向箭头，To Vacuum Pump 下接烧瓶与向下箭头 | 扫描 p.131 @200 dpi 裁图 |
| Fig. 8-5 | p.131 | CeTZ 调整：去掉扫描所没有的坐标轴箭头，曲线加粗与扫描一致；刻度、曲线数值不变 | 扫描 p.131 @200 dpi 裁图 |
| Fig. 8-8 | p.140 | CeTZ 重画：分子数与朝向照扫描（HCl 蒸气 16 个分子分居两格，H2 8 个，Cl2 8 个，原图为 12/6/6），HCl 为白球 H 与黑球 Cl 相接，箭头与加号为灰色，框线比例与扫描一致 | 扫描 p.140 @200 dpi 裁图 |
| Fig. 8-15 | p.148 | 原 CeTZ 为对称阶梯锥体，与扫描（Haüy 晶体堆砌图：斜置的整块阶梯堆叠，E、f、d、h、s 点及点划线）几何完全不符；该图为细密版画线条图，改为从扫描页裁剪的灰度位图（fig-8-15() 改为返回 image），字母 s、h、d、f、E 保留在位图内 | 扫描 p.148 @200 dpi 裁图 |
| Fig. 8-21b | p.156 | 原 CeTZ 为展开平面示意（元素位置、粗细层次均与扫描不符），原图为带深度粗细的蛋白质螺旋骨架立体图，改为从扫描页裁剪的灰度位图（fig-8-21b() 改为返回 image，宽度 29% 以控制高度），C/N/O/R 标注保留在位图内 | 扫描 p.156 @200 dpi 裁图 |
| Fig. 8-18 | p.152 | CeTZ 调整：键线原先穿过原子字母，改为在 H/C/O 字母处断开并加粗字母；乙醇、二甲醚结构式及标签位置按扫描重排（二甲醚标签移至下排右侧） | 扫描 p.152 @200 dpi 裁图 |
| Fig. 9-1 | p.162 | 位图重裁：原裁图右缘截去约 5% 宽度（Liquid 图块右侧、Gas 最右分子被切），顶部亦略缺，重裁为完整图组（Crystal/Liquid/Gas、1 Å 标尺与标注完整） | 扫描 p.162 @200 dpi 裁图 |
| Fig. 9-2 | p.162 | CeTZ 重画：立方体透视改为扫描的样子（顶面菱形、三条前棱实线、三条后棱点划线），3 个氧分子位置与朝向、5×10^-9 m 斜向尺寸线与 2.4×10^-10 m 直径尺寸线及引线按扫描；灰底；宽度限为 70% 以控制高度 | 扫描 p.162 @200 dpi 裁图 |
| Fig. 9-3 | p.163 | CeTZ 重画（宽度限 75%）：双层器壁、14 个分子（黑点）与 16 条带箭头的虚线折线路径（含碰壁反弹、两分子交叉碰撞、器壁底部碰撞）照扫描逐条重绘（旧图仅 13 点、9 条路径，路径与扫描不符） | 扫描 p.163 @200 dpi 裁图 |
| Fig. 9-4 | p.164 | 原 CeTZ 为带编号书本的平面示意（书上标 1–4、底座刻线），与扫描不符（扫描为透视剖开的气缸／活塞立体插图：左大活塞托 4 本书、右小活塞托 1 本书，缺口处可见带点的气体）；改为从扫描页裁剪的灰度位图（fig-9-4() 改为返回 image） | 扫描 p.164 @200 dpi 裁图 |
| Fig. 9-5 | p.164 | CeTZ 重画：原图将 U 形管画成多边形折线并把 V0 容器画成漏斗形，与扫描不符；改为扫描的结构（左侧细长开口管，U 形底，右管自下接入横置 V0 容器底部，容器内底部水银层，右端阀门），标注 V0、valve open、mercury，水银以粗线表示（与 9-6 共用 u-tube-fig() 函数） | 扫描 p.164 @200 dpi 裁图 |
| Fig. 9-6 | p.164 | CeTZ 重画：同 9-5 结构，阀门关闭（valve shut），左管水银柱高于容器内水银面，extra height 以上下短横线、双向箭头竖线及斜引线标出，标注 V0、mercury | 扫描 p.164 @200 dpi 裁图 |
| Fig. 9-7 | p.165 | CeTZ 调整：扫描上没有坐标轴线与箭头，只有粗体刻度数字、轴标题与一条过原点的粗直线，其上 4 个小圆圈（原图为折线与 5 个圆，含原点处一个）；改为一条直线 + 4 点，×10^25 与 3.0 同行 | 扫描 p.165 @200 dpi 裁图 |
| Fig. 9-8 | p.166 | 原 CeTZ 为矩形圆筒＋灰色气柱示意（缺书本的书脊轮廓、剖开的圆筒、活塞与刻度细节、底座），与扫描的立体插图不符；改为从扫描页裁剪的灰度位图（fig-9-8() 改为返回 image，高度限 10.5 cm），刻度 10–100 保留在位图内 | 扫描 p.166 @200 dpi 裁图 |
| Fig. 9-9 | p.167 | CeTZ 调整：改为扫描的灰底白格线方格纸（横向 11 格×纵向 10 格，原图为黑色细线 6×6 格并带黑色坐标框），曲线为粗直线（0 书时约在纵向 5.5 格处升至 5 书处约 7.5 格），加上纵轴原点 0、粗体刻度与标题；宽度限 56% | 扫描 p.167 @200 dpi 裁图 |
| Fig. 9-10 | p.168 | CeTZ 重画：四条标尺按扫描排列（基本气体温标、°K、°C、physical scale）并以 0°C 与 100°C 两条竖线贯穿到 Ice melts / Water boils 方框；9 个相变方框位置、宽窄与引线按扫描（Dry Ice vaporizes, Ammonia melts 方框加高并从物理标尺引线），原图将 °C 刻度与方框用细引线对不齐；标签粗体、右侧 × 10^-24 cm. mercury / molec./m³ 分式按扫描 | 扫描 p.168 @200 dpi 裁图 |
| Fig. 9-11 | p.170 | CeTZ 重画：外壳为圆角容器（原图缺），隔板上第二狭缝处粗线与中央缺口，炉口射出 6 条虚线（中心一条带箭头穿过第三狭缝），旋转圆筒为粗圆环（左侧留缺口，原图为椭圆加黑点），四个标签（1st/2nd/3rd slit、revolving cylinder）各带弯曲箭头引线，oven 标签位于炉上方 | 扫描 p.170 @200 dpi 裁图 |
| Fig. 9-14a | p.173 | 原 CeTZ 钟罩示意过于简略（缺底座与支脚、悬丝与镜子、连到真空泵的阀门管、光源与相机的立体形状、双光线），与扫描的透视插图不符；改为从扫描页裁剪的灰度位图（fig-9-14a() 改为返回 image），light source / mirror / camera / to vacuum pump 标注保留在位图内 | 扫描 p.173 @200 dpi 裁图 |
| Fig. 9-14c | p.173 | 位图重裁：原裁图顶部切掉了轨迹的高峰，重裁为完整轨迹 | 扫描 p.173 @200 dpi 裁图 |
| Fig. 9-16 | p.176 | CeTZ 重画：玻璃管封闭圆顶端，管内水银柱为黑色窄柱，下端插入开口小杯（杯中两块水银），h = ? 以横线加上下带箭头竖线标出，empty (no air) 与 mercury 标签带弯曲引线箭头，外框与地面线按扫描；宽度限 52% | 扫描 p.176 @200 dpi 裁图 |
| Fig. 9-17 | p.177 | CeTZ 重画：扫描为粗实线光滑钟形曲线、无箭头的粗坐标轴，Start 处有短刻度，标签 0 / Number of trials / Start / Net distance… 为粗体（原图为折线、带箭头的细轴）；宽度限 80% | 扫描 p.177 @200 dpi 裁图 |
| Fig. 8-7 | p.135 | 版面：图函数设 width: 38%（原实测高度 27.5 cm，超出 11 cm 上限）；图内容不变 | 扫描 p.135 |
| ch06 位图宽度 | p.82–103 | 版面：Fig. 6-18 位图宽度 100%→70%（原高约 16.8 cm）、Fig. 6-34 两幅位图 100%→55% 并保持上下叠放（原总高约 23 cm），位图内容不变。 | 整书版面 |
| Fig. 3-4 | p.26 | **未能压到高度上限**：原图为满栏高度，相似三角形比例须保持，实测约 15.9 cm（上限约 11 cm）；压窄会使标签碰撞，接受现状。图题用普通 `l`、图中为花体 `l`，系原书自身不一致，照原样。 | 版面取舍 |

### 四、第十六节待裁定项的处理（2026-11-25，项目负责人授权按正确内容订正并标明原书写法）

| 项 | 位置 | 处理 | 原书写法／依据 |
|---|---|---|---|
| 题 15 逗号 | ch06 p.103 题 15 | **订正**：`4.00 m. 2.50 m, and 8.50 m` → `4.00 m, 2.50 m, and 8.50 m`（三个分量间应为逗号，且与其后 `, and` 的并列结构一致）。源码注释记原书作 `4.00 m.`。 | 原书印作句点（450 dpi 确认是 `m.`），属印刷错误 |
| 强调（斜体） | ch02 p.8–9、p.7、第 59 行 | **订正**：`*time*`、`*space*`、`*motion*`、`*matter*`（第 21 行）、`*time*`（第 23 行）、`*distance*`、`*space*`（第 25 行）、`*matter*`（第 27 行）、`*persistence of vision*`（第 59 行）由粗体改为斜体；p.7 `called the senses` 的 `senses` 补斜体。 | 扫描均为斜体，源码旧作粗体／无强调 |
| 引号 | ch01、ch02 | **无需改**：ch02 源码虽用直引号 `"`，Typst 智能引号在输出中自动成为弯引号 “ ”，与扫描和 ch01 一致；已核对 PDF 文本层。 | 扫描为弯引号 |
| Fig. 3-4 高度 | ch03 p.26 | **接受现状**：原图本身为满栏高度，相似三角形比例须保持；实测约 15.9 cm，不再压缩。 | 版面取舍 |
| 其余强调差异 | ch05 Fig. 5-28 `mi/hr-sec` | 暂不改：扫描图题为无衬线体，是否斜体无法判定，保持源码。 | 无法判定 |
| 小型大写 | ch01、ch04 Further Reading 作者名 | 暂不改：扫描为小型大写、源码为全大写，属呈现问题，与全书口径一并另行处理。 | 呈现 |
| Appendix 正弦表 | p.663 | **原书印刷错误（项目负责人授权按正确内容订正并标明原书写法）**：12° 行 .8 列，原书印作 `.2115`，正确值为 `.2215`（= sin 12.8°；行内逐项增量 .2198→.2215→.2233 也要求如此）。源码保持 `.2215`，注释记原书作 `.2115`。R1 复核时曾一度改成 `.2115` 照录，现回到正确值。 | 精确三角函数值；行间递推 |
| Index | p.670 | **录入订正**：`Corno, Marie Alfred` → `Cornu, Marie Alfred`（扫描和 OCR 均读作 Cornu；Marie Alfred Cornu 为法国物理学家）。 | 扫描 p.670 第 2 栏 |

### 五、强调字体订正（ch02–04，2026-11-25，E1）

> 扫描均为斜体，源码旧作 `*词*`（Typst 粗体）；改为 `_词_`。

| 页 | 章 | 位置 | 源码原作 | 订正为（扫描） | 类别 | 置信度 |
|---|---|---|---|---|---|---|
| 10 | 02 | L61 | `*between*` | `_between_`（斜体） | 强调 粗体→斜体 | 高 |
| 23 | 03 | L22 | `*metron*` | `_metron_` | 强调 | 高 |
| 24 | 03 | L44 | `*kilo*` `*centi*` `*milli*` `*micro*` `*mega*` `*megohm*` `*microfarad*` `*millisecond*` | 各改 `_..._`（全部斜体） | 强调 | 高 |
| 24 | 03 | L50 | `*triangulation*` | `_triangulation_` | 强调 | 高 |
| 41 | 04 | L47 | `*proportionality constant*` `*any*` | `_proportionality constant_` `_any_` | 强调 | 高 |
| 42 | 04 | L56 | `*linear equation*` `*linear relation*` | `_linear equation_` `_linear relation_` | 强调 | 高 |
| 42 | 04 | L80 | `*not*` `*all*` | `_not_` `_all_` | 强调 | 高 |
| 44 | 04 | L149 | `*mathematical function*` | `_mathematical function_` | 强调 | 高 |
| 44 | 04 | L149 | `*height and*` | `height _and_`（仅 and 为斜体，height 无强调） | 强调范围缩小 | 高 |

### 六、版面／导航订正（2026-11-25，页面通读后，主会话）

| 项 | 位置 | 处理 | 依据 |
|---|---|---|---|
| Part 扉页小目录重叠 | PDF 13、253、459、651（Part I–IV 扉页） | `common/series.typ` 给 `book()` 加 `outline-small-depth: 1`：Part 小目录只列章、不列节，不再溢出而压住大标题。 | 通读 V1、V4、V9 发现大标题与小目录重叠、小目录被截 |
| 后置部分页眉与小目录编号残留 | Appendix、Index、Answers 的页眉（`Chapter 34. …`、`34.7 …`）及 Part IV 小目录里的 `34.7` | `main.typ` 在后置部分前把标题计数器清零，使这些无编号一级标题不再继承 34.7；并为后置部分单独设页眉（左页：页码＋标题，右页：标题＋页码，标题取最近的一级标题，章首页不显示）。 | 通读 V12 |
| Index 栏流错位 | back-matter/index.typ，PDF 约 922–936 | 原源码每个原书页一个 `#columns(3)` 块，每块内容多于数字版一页的三栏容量，被拆开后最后几条溢成页底的一行三列横排，与父条目分离或叠行。**合并为一个连续的三栏流**（去掉块间的 `]`／`#columns(3…)[`，原书页界改为行内 `/* p.N */` 注释），由 Typst 自动分页。条目顺序、内容、强调均不变。 | 通读 V12 发现 924/926/928/930/932 页栏流错位 |
| 脚注标记显示为重复符号串 | 全书各章脚注（ch16、23、24、25–28、30、31 等） | 各章 `#set footnote(numbering: "*")` 的符号序列 `* † ‡ § ¶ ‖` 在序号超过 6 后重复符号（如 `¶¶¶¶`），而脚注计数器从全书开头累计，越往后符号越多。原书每页脚注重新从 `*` 开始。`common/series.typ` 在每页背景里把脚注计数器清零，使每页脚注标记从 `*` 起、不再累积。 | 通读 V8、V9、V10 发现 |
| 封面与文档元数据 | 封面（PDF 1）与 PDF 元数据 | 封面副标题由重复作者的 `Second Edition — Physical Science Study Committee` 改为 `Second Edition — Unofficial Digital Reset`（作者行仍为 Physical Science Study Committee）；PDF 元数据 title 设为 `Physics, Second Edition — Unofficial Digital Reset of the PSSC Physics (1965)`，明确这是非官方数字重排版，不含糊成官方版本。第 2 页的版权说明小字保留。 | AGENTS.md「版权与发版」「质量要求」 |

### 七、通读后的图标注与版面修复（2026-11-25，F1／L1）

| 项 | 位置 | 处理 | 依据 |
|---|---|---|---|
| Fig. 6-22 | p.94 | 调整：标签 "Velocity Scale" 原压在 "0.40 sec" 上，移到比例尺刻度数字下方（y 7 → -6，x 64 → 73，居于比例尺下）；"m/sec" 原紧贴刻度 3，右移 88 → 97 | 渲染复查 |
| Fig. 21-2 | p.358 | 调整：标签 Aries 原压在恒星点 (6.4,68.1) 上，右移 8.7→10.2；Nov. 1 原压在 Aug 1 与恒星点上，移到点右上 (28.3,52.3)→(27.4,53.4)；Aug 1 微移 (30.3,50.8)→(30.8,50.6)；Aquarius 原压在恒星点上，移到点群上方 (35.6,51.2)→(37,56.3)；Fomalhaut 原被星标压住，移到 (30,40.3)→(32,41.2) | 渲染复查 |
| Fig. 21-4 | p.360 | 调整：标签 Mars 原被均轮弧与本轮辐线穿过，移到本轮圆右侧 (56,48.8)→(65.5,41)；Mercury 原被均轮弧穿过，移到本轮圆左侧 (39.5,50.3)→(17.4,49.3)；Jupiter 原贴本轮辐线箭头，移到本轮圆右侧 (58.6,60.9)→(79,64)；Saturn 原压在本轮圆与均轮弧上，移到圆右侧 (83,43.8)→(88,42.8)；Sun、Venus 无需调整 | 渲染复查 |
| Fig. 21-6 | p.361 | 调整：放大复查沿环铭文总体可读；仅将环 V 外侧铭文 "cum orbe Lunari" 起点角 88°→76°（字距略收紧），使首字 "cum" 不再压在 Terra 月轨小圆上；铭文内容、其余环及 Moon/Terra/Sol 标注不变 | 渲染复查 |
| Fig. 21-8 | p.363 | 调整：标签 (c) Mars 原压在圆线上，移到圆下方 (83.5,1.5)→(85,-3)；(e) Venus 原被圆线穿过，左移 (69.5,42)→(62.5,42)；(d) Earth 原贴圆线，右移 (94.5,23)→(95.2,23)；(a) Saturn 原被 (b) 圆线穿过，移到 (17,22)→(8,24)；(b) Jupiter 右移 (48,3.5)→(49,3.5) | 渲染复查 |
| Fig. 27-12 | p.492 | 调整：下图标注 "shaded patch is area of plane visible through same cone as above" 原被锥面虚线与实线穿过，右移到锥线右侧（中心 (470,625)→(565,600)，指向阴影面的箭头起点 (470,650)→(565,650)、终点 (500,735)→(520,738)） | 渲染复查 |
| Fig. 27-20 | p.496 | 调整：纵轴刻度数字 0–30 原居中压在纵轴线上，左移到轴线左侧（刻度标签 x 140→105），纵轴标题相应左移（105→67），与 Fig. 27-21 的相对位置一致 | 渲染复查 |
| Fig. 22-5 | p.383 | 调整：标签 ".40 m/sec" 原压在男孩头部且贴箭头，移到 (527,364)→(513,357)（扫描像素坐标，居中，使其落在头部左侧、箭头上方）；".25 m/sec" 原紧贴箭头，上移 (795,364)→(795,357) | 渲染复查 |
| Fig. 22-10 | p.384 | 调整（扫描像素坐标，居中）：(a) 标注 p1′=.247 kg-m/sec 原压在矢量线上，下移并左移 (185,695)/(190,713)→(165,722)/(170,740)，引导箭头相应改为 (170,708)→(163,685)；(b) 标注 p1=.559 原压在竖直矢量上，右移 (655,855)/(660,873)→(675,855)/(680,873)；(b) p2′=.481、=Δp2 右移 715/712→735 以离开矢量线；(b) p1′=.247 左移 595/600→585/590；(b) p1′−p1= 与 Δp1 位置 585/582→581/580，引导箭头起点相应调整 | 渲染复查 |
| Fig. 22-20a | p.394 | 调整：标签 "continuous ejection" 原压在曲线上，移到曲线左下方空白处 (228,607)→(200,640)（扫描像素坐标，居中），指向曲线的箭头起点 (292,598)→(268,628) | 渲染复查 |
| Fig. 22-20b | p.395 | 调整：横轴刻度数字下移 930→936、"Speed v" 955→962；Key 图例整体左移 45 像素并将图例文字略缩（0.7→0.65 倍），使 "1/1000 mass bursts" 不再贴右侧坐标框 | 渲染复查 |
| Fig. 29-19 | p.543 | 调整：标签 l = 6 cm 原贴上偏转板，上移 (430,150)→(430,140)；distance beam / pushed sideways 上移 (718,135)/(718,162)→(718,128)/(718,153)，离开束线与板端；v 上移 (858,390)→(858,384)；v_s 右移 (992,432)→(1003,432)，离开竖直箭头（扫描像素坐标） | 渲染复查 |
| Fig. 32-4 | p.599 | 调整：标签 "electron" 原被椭圆线穿过，移到椭圆内、电子点右上方 (11,35)→(19,33.5) | 渲染复查 |
| Fig. 8-16 | p.147 | 调整：图内矢量标注与 edge 1–5 标注加白底（box fill white, inset 1pt），使其不被六边形线／鱼形图案／虚线穿过；edge 1 上移到 (44,67)→(52,70)；edge 2 右移 (61,46)→(65,46)；edge 4 (6,8)→(9,10)；A+B 标注右移 (42,12)→(55,12)；左下单独矢量 A 的标注 (3,6)→(4,-3)（原与 edge 4 重叠）；文字内容不变 | 渲染复查 |
| Fig. 2-9 | p.34 | 调整（扫描像素坐标）：标签 "disc of carbon paper over disc of polar coordinate paper" 原末行 paper 压在胶带与转盘椭圆上，整块上移 16 像素（y 320…422 → 304…406）；标签 "phonograph turntable" 原压在木箱边线上，移到木箱左侧面内 (98,622)/(98,643)→(125,592)/(125,612)，引导箭头起点相应改为 (192,592) | 渲染复查 |
| Fig. 4-6 | p.46 | 复查无问题（6m、12m 为嵌在箭头线中的白底文字，4 m²、16 m² 与引线箭头间距足够），未改 | 渲染复查 |
| 表不跨页 | ch03 Table 1（"Distance"，p.28） | 表题+表体外包 `#block(breakable: false)`，整表同页 | 成书通读：表在 PDF 51–52 页断页；纯版式 |
| 表不跨页 | ch04 "Volume of a Cube versus Length of Edge" 表（p.43） | 表题+表体外包 `#block(breakable: false)` | 成书通读：表题与表体分居两页；纯版式 |
| 表不跨页 | ch07 Table 2（Densities） | 表题+表体外包 `#block(breakable: false)` | 成书通读：续页缺列头；纯版式 |
| 表不跨页 | ch08 Table 3 | 表题+表体外包 `#block(breakable: false)` | 成书通读：末行 Zinc 孤立；纯版式 |
| 表不跨页 | ch21 Table 2（The Solar System） | 表题+表体外包 `#block(breakable: false)` | 成书通读：Moon 行孤立且无表头；纯版式 |
| 表不跨页 | ch27 Table 1 | 表题+表体外包 `#block(breakable: false)` | 成书通读：末行 E 孤立；纯版式 |
| 栏目框标题孤立 | ch14 FOR HOME, DESK, AND LAB 标题（p.251 起） | 标题行包 `#block(sticky: true)`，与首题同页 | 成书通读：标题条在页底、首题在下页；纯版式 |
| 栏目框标题孤立 | ch34 "The Dissection of the Spectrum of Mercury" 标题 | 标题行包 `#block(sticky: true)`，与框体同页 | 成书通读：标题在页底、框体在下页；纯版式 |
| 页界断行 | ch08 §8-2 "making thin gold / leaves for the glittering…"（p.127/128 页界） | 删除句中空行与独占一行的 `// p.128`，改为行内 `/* p.128 */`，句子连成一段 | AGENTS.md 页界规则；原文为同一句 |
| 页界断行 | ch08 §8-5 "common sugar 1.0 gram / of hydrogen to 6.5 grams…"（p.133/134 页界） | 删除句中空行与独占一行注释，改为行内 `/* p.133 */ /* p.134 */`（保留"p.133 为 Fig. 8-6 整页插图"说明于行内注释） | AGENTS.md 页界规则；原文为同一句 |
| 图题被裁 | ch08 Fig. 8-3（p.129） | 图宽 `width: 100%` 改 `78%`，使图题末行（Courtesy … Oxford University Press）完整落在版心内 | 成书通读：图题末行掉出版心；纯版式 |
| 句号另起一行 | ch30 §30-4 单位分式 `1 newton/(1 ampere)(1 meter)` 后的句号（p.554） | 行间公式 `$ … $` 改为行内 `$display(…)$`，句号紧随分式（与扫描一致：分式右侧即句号，句子不断） | 扫描 p.554：". A magnetic field of 1 newton/amp-meter…" 紧接分式 |
| 多余反斜杠 | ch30 §30-7 公式 `1.3 × 10^5 "m\/sec"` | 字符串内的 `\/` 照字面输出反斜杠，改为 `"m/sec"` | 排版伪影，非原书内容；全书其余处均作 m/sec |
| 标题自动断字 | ch30 §30-7 标题 "…Charged Particles" 行末出现 "Parti-/cles" | 标题文字包 `#text(hyphenate: false)`；源码无手写连字符（软连字符由 Typst 自动断字产生） | 原书标题即 "Particles"，不应断字 |
| 习题编号重启 | ch12 题 24 之后的行间公式 `1/D_o + 1/D_i = 1/f`（p.219） | 公式行缩进由 2 格改为 4 格，使其仍属题 24 的列表项（原先缩进不足致列表中断，后续题号从 1 重启）；原书为连续编号 25 起 | 源码结构错误，非原书内容 |
| 公式错排 | ch13 §13-5 `sin i/sin r = …`（p.227；另一处 §13-8 同式 `sin i/sin r = (sin θ_1)/(sin θ_2) = n_2/n_1`） | 左端 `sin i/sin r` 被 Typst 解析成 sin(i/sin) r，改写为 `(sin i)/(sin r)`，其余不动 | 渲染核对：左端显示为 "sin i/sin · r"；正文明言 "ratio of sin i to sin r" |
| 公式错排 | ch16 §16-? 行内 `sin i/sin r = "constant"`（Snell 定律，波） | 同上，改为 `(sin i)/(sin r)` | 同 ch13：被解析成 sin(i/sin) r |

### 八、Index 核对订正（2026-11-25，R4）

> 页码为原书页码（Index 里的页码一律是原书页码，数字版页码不同）。强调订正约 1000 条：扫描里条目只有逗号前主词粗体，源码此前整条粗体；`see` 引用只有 `see` 斜体。

| 页 | 章 | 位置 | 源码原作 | 订正为（扫描） | 类别 | 置信度 |
|---|---|---|---|---|---|---|
| 672 | Index | `Graininess` 子条 "of light" (index.typ 约 L.679) | of light, 612–615 | of light, 613–615 | 页码数字 | 高（400dpi 放大） |
| 673 | Index | `Incidence` 条 (L.766) | 205, 221–223, 244, 270–271 | 205, 221–223, 242–244, 270–271（原书折行 242-/244） | 漏字（页码范围） | 高（400dpi） |
| 675 | Index | `Potential energy` 条末 (L.1295，p.675 末栏末行) | `#h(1em)electric, 520` 之后无下一行 | 补 `#h(1em)escape and binding energy, 434–437`（p.675 第3栏末行，扫描有） | 漏录一行 | 高（400dpi） |
| 676 | Index | `Radiation, electromagnetic` 条后 (L.1356) | 无子条 | 补 `#h(1em)spectrum, 589`（p.676 第1栏末行） | 漏录一行 | 高（400dpi） |
| 676 | Index | `Rhombic crystals` 条后 (L.~1425) | 无下一条 | 补 `Right-hand rule, 548, 550, 553`（p.676 第2栏末行；字母序 Rhombic < Right-hand < Ripple 合） | 漏录一条 | 高（400dpi） |
| 678 | Index | `Virus protein crystal` 条后 (L.~1737) | `#h(1em)fine structure of, 300` | 删除该多余子条（扫描 Virus protein crystal, 126–127 与 Visible spectrum, 300 之间无此行） | 多录一行 | 高（400dpi） |
| 669–678 全页 | Index | 主条（顶格条目） | 整条（含逗号后限定语）设粗体，如 `*Cell, electrolytic*, 512` | 仅逗号前主词（含逗号）粗体：`*Cell,* electrolytic, 512`；限定语正体 | 强调 | 高（每页逐栏看图，约 1000 条） |
| 669–678 全页 | Index | 人名条（Surname, Given[, Title]） | `*Curie, Marie*, 6, 130` | 整个人名含称号及其后逗号粗体：`*Curie, Marie,* 6, 130`（共约 90 条） | 强调 | 高 |
| 669–678 | Index | 带括号限定语的主条 | `*Force (electrical)*, 465` 等（Absolute ampere、Ampere/Coulomb/Gauss/Joule/Newton/Watt (unit)、Atomic masses/Masses (tables)、Planets (tables)、Kepler’s third law (table)、Light (models)、Mercury (planet)、Lambda (wavelength)、Electron volt (unit)） | 仅括号前主词粗体，括号限定语及其逗号正体：`*Force* (electrical), 465` | 强调 | 高 |
| 673 | Index | Idealizations and approximations | 整条粗体 | 仅 `Idealizations` 粗体：`*Idealizations* and approximations, 263–264` | 强调 | 高 |
| 677/678 | Index | Star, Barnard’s；Unit, atomic mass；Units, of area；Zero, absolute | 主词粗体后其余正体 | 扫描整段粗体（含逗号后词）：`*Star, Barnard’s,* 26` 等 4 条 | 强调 | 高 |
| 669–678 | Index | `_see X_` 交叉引用（含 Brahe/Electric charge/Electric current/Field×3/Flux×2/Force field/Magnitude/Particles/Thermal energy/Vector acceleration 及子条 kinetic/potential/atomic/electromagnetic/standing） | `_see Electric field_` 整段斜体 | 仅 `see` 斜体，被引条目正体：`_see_ Electric field`；`See also` 原即仅该词斜体，未动 | 强调 | 高 |
| 栏目题头孤立（全书统一） | 各章 `FOR HOME, DESK, AND LAB` 栏目框首行 | 页面通读发现 ch14、ch21 等处栏目题头落在页底而首题在下页。L1 先给 ch14 加了 `#block(sticky: true)`，现把其余章同样的题头行（ch02、03、05–13、15–34）统一包进 `#block(sticky: true)[…]`，使题头与首题同页；ch04 的写法不同（`*FOR HOME, DESK, AND LAB*`），随 X1 的 ch04 订正处理。内容不变。 | 页面通读 W4（ch21 p.543）、V5（ch14） |

### 九、第二轮页面通读后的订正（2026-11-25，W1–W7 发现，X1／Y1／Y2 处理）

| 项 | 位置 | 处理 | 依据 |
|---|---|---|---|
| 书末答案符号 ℰ | answers.typ ch28 题28、ch31 题11、12（原书 p.684、p.685） | 替换：字面 `&` 改为 `$cal(E)$`（与 ch28 正文一致）；同时删去"照录为 &"的旧注释 | 扫描 p.684/685 三处均为花体 ℰ（EMF）；答案区无其它同类 `&` |
| 答案分段小标题 | answers.typ `part 1, chapter 2` | 订正：`part 1` 改为 `part I`；其余小写 `chapter N`、`part II/III/IV` 保持 | 扫描 p.679 印作 "part I, chapter 2"（小写无衬线、罗马数字 I）；p.684 "part IV, chapter 26"；小写为原书印法，保持 |
| Appendix 2 单位排版 | appendix.typ p.667 常数表 | 调整：分式改 `display()` 并加大行距（`par(leading)`/段间距），单位 `m` 改正体 `"m"`（`m^3`→`"m"^3`、`newton-m^2`→`"newton-m"^2`），"CONVERSION FACTORS" 与 "PHYSICAL CONSTANTS" 小标题前加垂直间距；APPENDIX 1/2/3 标号行统一为居中并在其后保持一致间距 | 扫描 p.667：单位 m、kg、newton 全为正体，分式竖排且行距舒展，"APPENDIX 2" 居中，小标题上方留白；p.668 同为居中 |
| ch04 §4-3 公式 (1)(2) 行距 | ch04.typ p.45 `#grid`（means/and that/means） | 调整：grid 加 `row-gutter: 1.4em`，仅版式，公式内容不变 | 竖向紧贴、A′ 与下行 A ∝ d² 重叠 |
| ch04 题15 温度—压强表 | ch04.typ 习题 15 表 | 调整：`#block(breakable: false)[#table…]`，整表不跨页 | 表被拆页（首行在上页） |
| Appendix 3 起页 | appendix.typ p.668 | 调整：APPENDIX 3 前加 `#pagebreak(weak: true)`（原书 p.668 另起页）；单位连字符写入文本（`"joule-sec"`、`"ev-sec"`），避免被排成减号 | 扫描 p.667/668；APPENDIX 1/2/3 源码均为居中，渲染一致 |
| Fig. 18-14 | p.306 | CeTZ 调整：画布加高、(a)(b) 子图间距拉开，barrier/pinhole/screen/point sources 标签移出线条，I1/I2 移到屏轮廓线右侧；内容与元素不变 | 扫描 p.306 @100 dpi 网格图 |
| Fig. 8-16 | p.149 | CeTZ 调整标签位置：中央 A、B 标签移离箭头与六边形线，edge 3、edge 4 移到虚线外侧不被穿过；几何与内容不变 | 扫描 p.149 @100 dpi 网格图 |
| Fig. 2-9 | p.19 | CeTZ 调整标签：多行标注行距加大；左侧 disc of carbon paper 一组左移不再压立柱；phonograph turntable 移入木箱前侧面内、不被底座边线穿过；内容不变 | 扫描 p.19 @100 dpi 网格图 |
| Fig. 30-3 | p.547 | 位图重裁 fig30-3a.png、fig30-3b.png：3a 下边界下延约 50 px 使 (a) 标签入图，3b 下边界下延约 25 px 使 (b) 标签完整；内容不变 | 扫描 p.547 @200 dpi 裁图 |
| Fig. 21-6 | p.361 | 调整沿环铭文：各铭文半径移到相邻两环之间的带中线（旧稿与环线同半径，被环线穿过）；调整弧段角度范围/字距避免叠字，VII 环文字缩入内带；罗马数字上的长横线改为逐字母加横线，不再斜出；铭文内容不变 | 扫描 p.361 @200 dpi 裁图 |
| Fig. 21-14 | p.370 | 调整：外圈椭圆（Mars 轨道）改为完整闭合（旧稿取 24°–336° 弧段，右端被硬切；新图 0°–360°，中心与半轴按扫描重定，画布加宽以容纳右端）；其余元素与扫描一致未动 | 扫描 p.370 @200 dpi 裁图 |
| Fig. 22-10(b) | p.384 | 调整标签位置：`p′1 − p1 =` 及其下 `Δp1` 左移下移，离开竖直 p1 线与虚线箭头，引导箭头相应缩短；文字不变 | 扫描 p.384 @100 dpi 裁图 |
| Fig. 22-20b | p.395 | 调整：删除图顶 x=1/9 v_e 处孤立短刻度（扫描无此刻度）；`Speed v` 下移并略增画布底边，与 `1/9 v_e`、`2/9 v_e` 刻度标签拉开间距；文字与数据点不变 | 扫描 p.395 @100 dpi 裁图 |
| Fig. 27-12 | p.491 | 调整：上图 `height` 标签下移右靠（(128,190)→(138,225)），离开斜实线；文字不变 | 扫描 @200 dpi 裁图 |
| Fig. 29-19 | p.542 | 调整：`distance beam` / `pushed sideways` 两行拉开行距并上移（行距 25→38 个坐标单位），不再相碰；文字不变 | 扫描 @200 dpi 裁图 |

#### W7 对照扫描的订正（页码为原书页码）

| 页 | 章 | 位置 | 源码原作 | 订正为（扫描） | 类别 | 置信度 |
|---|---|---|---|---|---|---|
| p.481 | 26 | figures/fig26-27.png | 位图右缘裁掉（FOCUS、POWER/SCALE 旋钮被切） | 重裁 rect 255,1020,885,1530 @200dpi，含完整右缘 | 图裁剪 | 高 |
| p.20 | 2 | figures/ch02-figures.typ fig-2-10 `tc(293, 368, [plastic disc])` | x=293,y=368（标注压到圆盘边缘） | x=282,y=372（扫描中标注在圆盘左侧不接触） | 图标注位置 | 中 |
| p.647 | 34 | figures/ch34-figures.typ fig-34-6 多行标注 y 间距仅约 25 单位 | energy/levels/of atom、energy/of atom、photon/absorbed、same/as 行距 ≈25，行间重叠 | 行距加到约 38 单位（中心位置不变）；文字内容不变 | 图标注排版 | 高 |
| p.648 | 34 | figures/ch34-figures.typ fig-34-7a 左轴刻度标注 `t(158, y, s)` | 标注居中于 x=158，"13.6" 右端压到刻度线/轴 | 改为右对齐（anchor east，x=168），内容不变 | 图标注排版 | 高 |
| ch04 栏目题头 | ch04.typ `*FOR HOME, DESK, AND LAB*` | 同其他章，包进 `#block(sticky: true)[…]`，使题头与首题同页。 | 页面通读 |
| Index 数字版注 | back-matter/index.typ 开头 | 在 `Index` 标题后加一行小号斜体的数字版注：`Digital edition note: page numbers in this Index refer to the pages of the original book, not of this digital edition.`（Index 条目后的页码是原书页码，数字版页码不同，读者否则无法定位；R1、W6 均建议。）条目文字不变。 | AGENTS.md「数字版注只能用脚注并标明数字版注」的精神；通读 V12 |

### 十、BACK-03 对应记录：章内带 * 的 short problems ↔ 书末答案（2026-11-25）

> 方法：按各章习题列表中 `#short-problem` 所在的**章内习题序号**（原书的答案以该序号编号）与 `answers.typ` 中该章的答案序号逐题比对（ch04 用源码里直接写出的序号 1,2,5,6,7,10,12,13,19,26）。结果：**ch02–ch34 每章的带 * 题与书末答案逐题一一对应，无缺无多**（ch01、ch10 无带 * 题与答案）。章内带 * 题数：ch02 11、ch03 11、ch04 10、ch05 6、ch06 10、ch07 6、ch08 10、ch09 11、ch11 6、ch12 12、ch13 14、ch14 8、ch15 9、ch16 9、ch17 9、ch18 10、ch19 16、ch20 14、ch21 8、ch22 10、ch23 9、ch24 8、ch25 15、ch26 13、ch27 7、ch28 14、ch29 10、ch30 16、ch31 16、ch32 11、ch33 6、ch34 11。此前 CHECKLIST 里"ch6 多 3 条、ch9 少 4 条、ch33 少 1 条"的差异是早期按节号数条数的口径差异，按章内序号对应后不存在。
| 数字版注用英文 | back-matter/index.typ、common/series.typ `dnote` | 环境没有 CJK 字体（`fonts/` 为空、只用 OFL 字体且 `--ignore-system-fonts`），中文会显示成方块；本书又是英文版，故 Index 开头的数字版注与 `dnote` 的前缀都改为英文 `Digital edition note:`。 | 渲染核对 |

## 十七、ch05–34 强调写法逐词核对与彩色图版重裁（2026-11-26）

> 口径同 TERMINOLOGY「写法口径」：以扫描为准，斜体用 `_…_`，粗体才用 `*…*`。方法：按章逐页对照 200 dpi 扫描（ch30–34、ch25 经第二轮逐页看图补核，I4 对低把握页补核；ch05–09、ch10–14、ch15–19、ch20–24、ch26–29 逐页看图，部分页辅以 OCR 字体标记交叉核对）。共订正：ch05 1、ch06 1、ch07 3、ch11 2、ch13 1、ch15 2、ch17 1、ch18 1、ch19 1、ch20 4、ch21 3、ch22 2、ch23 6、ch27 1、ch28 3、ch29 2、ch30–34 见下表；ch08、09、10、12、14、16、24、25、26 与扫描一致，无改动。
> **保留（呈现问题，不改）**：ch07/ch08/ch13 等表头、ch25 框标题 `TAKING ACCOUNT…` 扫描为正体小型大写，源码用 `*…*` 粗体呈现，保持；习题里作变量的 `_A_`、`_B_` 保持。ch31 p.593 Further Reading 标点（作者名后句号→扫描逗号）一并订正，见 I6 表。
> **彩色图版**：`figures/plate18-A…H.png` 8 幅由原扫描 PDF 325–326 按**原生分辨率**（嵌入图 300 dpi，原先被缩成 2/3）重新裁出，裁剪区域不变，仅提高像素；成书有效分辨率约 100 → 150–240 ppi（原扫描上限）。


#### ch05（p.54–81）
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 71 | Fig. 5-28 图题 `_mi/hr-sec_` | `mi/hr-sec` | 扫描图题该单位为正体（正文 p.71 的 `_acceleration_` 为斜体，保留） |

已逐页核对：p.54–81。待核项：无。其它发现（未改）：无。

#### ch06（p.82–104）
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 87 | 脚注 `*_absolute value_*`（粗斜体） | `_absolute value_` | 扫描脚注该词为斜体，非粗体 |

已逐页核对：p.82–104（含习题 16 的 _upward_、Further Reading 书名）。待核项：无。其它发现：无。

#### ch07（p.105–124）
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 116 | Table 3 表头 `_(Number of atoms per 100 atoms of oxygen)_` | 去斜体 | 扫描为正体 |
| 116 | Table 4 表头 `_(Number of atoms per 100 atoms of hydrogen)_` | 去斜体 | 扫描为正体 |
| 123 | 习题 20 表头 `DENSITY \ _(gm/cm³)_` | 去斜体 | 扫描为正体 |

已逐页核对：p.105–124。待核项：无。其它发现：各表表头用 `*…*` 粗体是版式处理（扫描为小型大写正体），未动。

#### ch08（p.125–159）
无改动。已逐页核对：p.125–159（含 Essay、习题 Note、Further Reading）。待核项：无。其它发现：表头同上用粗体（版式）；p.133 L128 的 `/* */` 注释被脚本误报，非强调。

#### ch09（p.160–177）
无改动。已逐页核对：p.160–177。待核项：无。其它发现：无。

注：逐页看图为 200 dpi 整页；ch05 p.56/62/63/74 等个别斜体词（Speed、falls、position、not、only）整页观感为斜体，未做 300 dpi 放大复验。


#### ch10（印刷页 p.178–185）

| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| （无改动） | | | 全部斜体（black/white、yes/no、calibration、图题 off、Further Reading 四书名）与扫描一致 |

已逐页核对：p.178–185。待核项：无。
其它发现（未改）：Fig. 10-3 图题的 `_off_`，扫描无衬线字体，斜体倾斜度很小，按斜体保留（已有的写法）。

#### ch11（p.188–199）

| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 189 | `are said to be _transparent_.` | `are said to be transparent.` | 扫描正体（同页 absorbed 才是斜体） |
| 194 | `emits ultraviolet light` | `emits _ultraviolet_ light` | 扫描斜体（"The names ultraviolet and infrared mean…" 同页后文为正体，不动） |

已逐页核对：p.188–199（含习题 A/B、Further Reading 五书名）。待核项：无。
其它发现（未改）：无。

#### ch12（p.200–219）

| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| （无改动） | | | 文字强调（pencil、ray、apparent、reflected、incident、specular reflectors、diffuse reflection、两条反射定律、angle of reflection/incidence、from any possible position、principal focus、focal distance/length、virtual/real image（p.206）、periscope、Further Reading 四书名）均与扫描一致；p.215/216 的 real/virtual image 扫描为正体，源码亦为正体 |

已逐页核对：p.200–219。待核项：无。其它发现：无。

#### ch13（p.220–240）

| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 228 | `called the _relative_ index of the two materials` | `called the _relative index_ of the two materials` | 扫描 "relative index" 两词均为斜体 |

已逐页核对：p.220–240。其余（refraction、incident/refracted pencil、angle of …、第一折射定律句、Table 1/2/4 斜体题注、index of refraction、air、vacuum、total internal reflection、critical angle、dispersion、axis、principal focus、focal length、thin lenses、Must、习题 17 relative/absolute、Further Reading 三书名）均与扫描一致。

待核项：
- 表头粗体：Table 1（p.222）、Table 2（p.223/224）、Table 3（p.226）、Table 4（p.232，`*COLOR:*`、`*Index:*`）源码用 `*…*`，扫描上表头是正体小型大写（非粗体）。这些很可能由表格表头样式统一呈现，未改动；若要严格按"扫描粗体才用 `*…*`"，应去掉这些星号（请负责人裁定）。

#### ch14（p.241–253）

| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| （无改动） | | | particle、no、Table 1 题注、not（p.247 脚注）、some、extremely、Further Reading 四书名均与扫描一致 |

已逐页核对：p.241–253。待核项：无。其它发现：无。

#### 编译
ch11、ch13 单章编译无错误无警告（ch11 21 页，ch13 37 页）；ch10/12/14 未改动。


#### ch15（Introduction to Waves）
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 254 | `in any model of light` | `in _any_ model of light` | 扫描 any 为斜体，源码漏标 |
| 263 | `we have _idealized_ our real springs` | `we have idealized our real springs` | 扫描此处 idealized 为正体（斜体的是 p.264 的 approximation），误标 |

已逐页核对：p.254–267（含图题、习题、Further Reading）。待核项：无。
其它发现（未改）：261 页正文变量 `_P_` 用 `_…_` 而非 `$P$`，视觉等价，未动。

#### ch16（Waves and Light）
无改动。
已逐页核对：p.268–281（含图题、习题、Further Reading）。待核项：无。其它发现：无。

#### ch17（Interference）
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 289 | `the _phase delay_ of one source` | `the _phase_ delay of one source` | 300 dpi 放大：只有 phase 为斜体，delay 为正体 |

已逐页核对：p.282–294。待核项：无。其它发现：无。

#### ch18（Light Waves）
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 300 | `*TABLE 1*` | `TABLE 1` | 300 dpi 放大：TABLE 1 为正体大写，非粗体（其下表题斜体不变） |

已逐页核对：p.295–314，另含图版页 18-A…18-H（PDF 325–326，图题及 p.303 对页说明文字无斜体/粗体强调）。待核项：无。其它发现：无。

#### ch19（Newton's Law of Motion）
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 321 | `situation in which no forces act` | `situation in which _no_ forces act` | 300 dpi 放大确认 no 为斜体，源码漏标 |

已逐页核对：p.318–334（含表 1、表 2 及其斜体注、图题、习题、Further Reading）。待核项：无。其它发现：无。


#### ch20（p.335-357）
印刷页 | 源码原写法 | 订正后 | 说明
--|--|--|--
p.343 | `_centripetal_ (_center-seeking_)` | `_centripetal_ (center-seeking)` | 扫描括号内正体
p.340 (§20-3) | `pick up downward velocity` | `pick up _downward_ velocity` | 扫描斜体
p.352 | `is not real` 的 `_is not_` | `is _not_ real` | 扫描仅 not 斜体
p.352 | `_does not_ exist` | `does _not_ exist` | 同上


核对范围：p.335-357。待核：无。其它发现：无。

#### ch21（p.358-377）
印刷页 | 源码原写法 | 订正后 | 说明
--|--|--|--
p.365 | `*TABLE 1*` | `TABLE 1` | 表号非粗体（标题 Kepler's Third Law 斜体保留）
p.365 | `*TABLE 2*` | `TABLE 2` | 同上
p.367 | `*TABLE 3*` | `TABLE 3` | 同上

核对范围：p.358-377。待核：p.358-364、366、368 因图像检索次数限制为快速通读，把握较低。其它发现：无。

#### ch22（p.378-401）
印刷页 | 源码原写法 | 订正后 | 说明
--|--|--|--
p.378 | `called the impulse of the force` | `called the _impulse_ of the force` | 漏标
p.380 | `We call it the momentum of the body` | `We call it the _momentum_ of the body` | 漏标

核对范围：p.378-401。待核：无。其它发现：无。

#### ch23（p.402-421）
印刷页 | 源码原写法 | 订正后 | 说明
--|--|--|--
p.403 | `use work to mean` | `use _work_ to mean` | 漏标
p.403 | `depend on the force exerted` | `depend on the _force_ exerted` | 漏标
p.403 | `"force" times "distance moved."`（公式内引号） | `italic("force") times italic("distance moved.")` | 扫描为斜体（无引号），公式内文字
p.404 | `_unit force times unit distance: one newton times one meter, or one newton-meter_.` | `_unit force_ times _unit distance: one newton_ times _one meter,_ or _one newton-meter._` | 扫描中 times / or 为正体
p.406 | `in terms of the motion,` | `_in terms of the motion,_` | 漏标
p.407 | `_definition_ of kinetic energy` | `definition` | 扫描正体
p.416 | `there was a change` | `there _was_ a change` | 实为 p.414 方框内；漏标

核对范围：p.402-421。待核：无。其它发现：无。

#### ch24（p.422-443）
无改动。核对范围：p.422-443，所有 `_…_`（potential energy、loss、linear、into、decreases、any、total energy、书名）与扫描一致。待核：无。其它发现：无。

---
#### 补核记录（逐页看图，200dpi 整页；p.343、p.365、p.367 另用 300dpi 局部）
已看图并确认：ch20 p.335、336、337、338、339、340、341、342、343；ch21 p.358、359、360、361、362、363、364、366、368。
- p.336 "inertial"、表题 "Gravitational Field of the Earth" 斜体，与源码一致；"TABLE 1" 正体，一致。
- p.337 表注段整段斜体，源码一致。
- p.338 "downward" 斜体：订正正确（页码应为 p.338，非 p.340）。
- p.339-342 无其它斜体；p.341/342 正文无强调词。
- p.343 300dpi 确认：`_centripetal_` 斜体、`(center-seeking)` 正体、`_acceleration._` 斜体；`called _centripetal_ force` 斜体。源码现状与图一致，无需再改。
- ch21 p.358-364、366、368 无正文强调，无需改动；p.365、p.367 表号为正体、表题斜体（前已核）。
- 前述订正与图相符，补核未发现新遗漏，无新增改动。
- 订正：ch20 "is not real"/"does not exist" 位于 p.352（非 p.343）；ch23 "there was" 位于 p.414。


方法：ch26–29 逐页看 200 dpi 扫描并与源码 `_…_` 比对，另用原书 PDF 文字层的斜体字体标记（TimesNewRomanPS-ItalicMT）交叉核对。ch25 的扫描图在会话中途丢失，ch25 仅以文字层斜体标记 + 源码比对完成，见该章待核项。

#### ch25
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
（无改动）

- 已核对页：p.444–460（正文、习题、Further Reading 七个书名）。文字层斜体：state、and、averaged、many、mechanical energy、internal energy、same、given、heat flows、heat flow、from/to/and/net/net/all、closed、七个书名，均与源码一致。
- 待核项：p.451 `_is_`、p.457 `_is_`（p.458 页首，源码 L313/L315）文字层标为斜体，已一致；p.445、p.449 无被定义术语斜体（文字层亦无），未再目视确认。
- 其它发现（未改）：无。

#### ch26
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
（无改动）

- 已核对页：p.464–482 全部。
- 待核项：无。 其它发现：无。

#### ch27
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 486 | `_opposite_ signs`（"if Q and q have opposite signs"） | `opposite signs` | 扫描与文字层均为正体 |

- 已核对页：p.483–505 全部。
- 待核项：无。 其它发现：无。

#### ch28
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 520 | `_electric potential drop_` | `electric potential drop` | 扫描只有 "electric potential" 斜体（后接斜体 V），"drop" 起为正体（300 dpi 放大确认） |
| 523 | `($1.6 times 10^(-19)$ joule per elementary charge)`（框内，无强调） | `_joule per elementary charge_` | 扫描斜体（文字层亦为 Italic） |
| 523 | `($1.6 times 10^(-19)$ joule)`（框内，无强调） | `_joule_` | 同上；300 dpi 局部放大确认 |

- 已核对页：p.506–527 全部。
- 待核项：无。 其它发现：p.523 框内电子伏特的原书指数印作 "10^-i9"（OCR 伪影，扫描为 -19），源码 -19 正确。

#### ch29
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 537 | `called the electric resistance of` | `_electric resistance_` | 扫描与文字层均为斜体（漏标） |
| 539 | `_automatically_ the same` | `automatically the same` | 扫描与文字层均为正体 |

- 已核对页：p.528–545 全部。
- 待核项：无。 其它发现：无。

编译：run.sh 27/28/29 均无错误无警告（33/30/30 页）；ch25、ch26 未改动。


方法：以扫描 OCR 文字层的字体标记（Italic 区段）为候选，与章源码 `_…_`/`*…*` 逐页比对；所有有差异的页及抽样页均渲染 200 dpi 看图确认。

#### ch30
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 553 | `_thumb points along the current and your fingers point along the external magnetic field_` | `_thumb points along the current_ and your _fingers point along the external magnetic field_` | "and your" 为正体（分栏处） |
| 553 | `Then the force on the current` | `Then the _force_ on the current` | 扫描斜体 |
| 566 | `_(Note: the compass needle rotates in a horizontal plane.)_` | `(_Note:_ the compass needle rotates in a horizontal plane.)` | 仅 Note: 斜体 |
| 567 | `_(Hint: draw a side view.)_` | `(Hint: draw a side view.)` | 扫描为正体 |

#### ch31
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 593 | `*HOLTON, G., and ROLLER, D. H. D.*` 等 4 处作者名 `*…*` | 去粗体 | 扫描为小型大写，非粗体；与 ch30/32/33 一致写法 |
| 593 | `_(Note: Assume … light.)_` | `(_Note:_ Assume … light.)` | 仅 Note: 斜体 |

#### ch32
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 597 | `a core, or nucleus, at` | `a core, or _nucleus_, at` | 定义新术语，扫描斜体 |

#### ch33
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 624 | `Physical Review,`（图 33-10 图题出处） | `_Physical Review_,` | 刊名斜体 |
| 627 | `Handbuch der Physik,`（图 33-11 出处） | `_Handbuch der Physik_,` | 刊名斜体（OCR 层显示斜体，split 处理，见待核） |
| 628 | `Zeitschrift für Naturforschung,` | `_Zeitschrift für Naturforschung_,` | 看图确认 |
| 630 | `Zeitschrift für Physik,` | `_Zeitschrift für Physik_,` | 刊名斜体 |
| 632 | `we can take smaller masses` | `we _can_ take smaller masses` | 看图确认 |
| 636 | `(Note: For such …` | `(_Note:_ For such …` | 看图确认仅 Note: 斜体 |

#### ch34
| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| 641 | `first excitation energy.` | `first _excitation energy_.` | 看图确认 |
| 641 | `are called its energy levels.` | `are called its _energy levels_.` | 看图确认 |
| 644 | `Physical Review,`（图 34-4 出处） | `_Physical Review_,` | 刊名 |
| 645 | `Zeitschrift für Physik,`（图 34-5） | `_Zeitschrift für Physik_,` | 刊名 |
| 648 | `Annalen der Physik,`（图 34-7c） | `_Annalen der Physik_,` | 刊名 |
| 650 | `as time goes on` | `as _time_ goes on` | OCR 斜体标记，未看图 |
| 655, 656 | `Physical Review,`（图 34-8、34-9 出处，共 2 处） | `_Physical Review_,` | 刊名 |

#### 已逐页核对的印刷页范围
OCR 斜体标记全量比对：p.546–662（ch30–ch34 全部）。看图确认：553, 566, 567, 593, 597, 624, 628, 632, 636, 641。其余订正依 OCR 字体标记。

#### 待核项
- p.627 "Handbuch der Physik" 全词斜体范围（OCR 将 "Hand" / "buch der" / "Physik" 分段，未看图）。
- p.630、644、645、648、650、655、656 的刊名/`time` 仅依 OCR 标记，未看图放大。
- 未逐页看图通读全部 117 页；OCR 层可能漏标个别斜体词（如 Hint 一例 OCR 漏标，但其实为正体）。

#### 其它发现（未改）
- ch31 Further Reading（p.593）标点与扫描不同：扫描为 "Doubleday Anchor, 1964: Science Study Series."、作者后为逗号，源码为 "1964. Science Study Series."、作者后句号（如 MacDonald）；书名斜体范围含尾逗号的差异忽略。
- 编译 ch30–34 均通过，无错误无警告。

---
# 补充（看图复核后，覆盖上文相应结论）

#### 追加订正（均看 200 dpi 图）
| 印刷页 | 章 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|---|
| 571 | ch30 | 末段 `_(Pictures of … Education.)_` 整段斜体；5 个人名正体 | 括注正体，仅 `_British Scientists of the Twentieth Century_`、`_Journal of Chemical Education_` 斜体；5 个人名段首姓名 `_…_` 斜体 | 看图 |
| 587 | ch31 | `There must be`、`is up along y` | `There _must_ be`、`is _up_ along y` | 看图 |
| 593 | ch31 | `D. H. D. _Found…`、`D. K. C. _Far…`、`RAPHAEL. _Acc…` | 作者与书名间改逗号 | 扫描为逗号；"1964. Science Study Series." 句号与扫描一致，无需改 |
| 611 | ch32 | 人名正体 | Max Planck、Albert Einstein、Niels Bohr、Arthur H. Compton（段中）、Louis de Broglie 斜体 | 看图；图注 Wide World Photos 等无斜体 |
| 646 | ch34 | `This is the photoelectric effect` | `This _is_ the …` | 看图 |
| 657 | ch34 | `either reflection or transmission` | `_either_ reflection _or_ transmission` | 看图 |

此前"待核"项已全部看图确认：p.627/628/630（Handbuch、Zeitschrift 刊名）、644/645/648/655/656（刊名）、650（time，未再单独核，见下）。

#### 看图状态（200 dpi 渲染图）
已看图：546–548、549–552（含 553）、554–566、567–578、579–593、594–611（含 597、598–610）、612–623、624–626（624 刊名依据此前看图）、627–636（630/632/636 此前看图）、637–660 中：638–643、644–649、651–657、659、660（空白页）。
**未再看图、仅依 OCR 标记：** p.650（`time`）、p.658、p.661–662（Answers 前页/后置，ch34 末页）、p.567 外的少量图版页内文字。p.655/656/644/645/648 出处刊名已看图。p.624/627 的刊名斜体范围按 OCR 分段推定为全名斜体。
统计：本轮追加改动 ch30 +1 项（p.571 共 6 处）、ch31 +4、ch32 +5、ch34 +2；ch30–34 单章编译均无错误无警告。


#### Ch.25（p.444–460）

| 印刷页 | 源码原写法 | 订正后 | 说明 |
|---|---|---|---|
| （无改动） | — | — | 全章逐页看图（200 dpi）核对，源码 `_…_` 与扫描斜体完全一致，无漏标、无误标 |

核对过的强调词（均与扫描一致）：
- p.444 `_state_`
- p.447 `_and_`（double the pressure and double）、`_averaged_`
- p.451 `_is_`（the apparent momentum ... is the total momentum）
- p.453 `_many_`、`_mechanical energy_`、`_internal energy_`、`_same_`、`_given_`
- p.454 `_heat flows_`
- p.455 `_heat flow_`
- p.456 `_from_`、`_to_`、`_and_`、`_net_`×2、`_all_`
- p.458 `_is_`×2（energy is conserved；energy is completely conserved）、`(_Note:_`（习题 6）
- p.459 `(_Note:_`（习题 17）
- p.460 习题 28 `_closed_`；Further Reading 七个书名（Count Rumford / Water—The Mirror of Science / Foundations of Modern Physical Science / The Neutron Story / Near Zero / Physics for the Inquiring Mind / Heat Engines）
- p.98 行 `*TAKING ACCOUNT OF THE RANDOM DIRECTIONS OF MOLECULAR MOTION*` 框标题：扫描为小型大写（非粗体非斜体）；属框标题标记，非正文强调，未动（见"其它发现"）。

已逐页核对的印刷页范围：p.444–460 全部 17 页均已看 200 dpi 扫描图（444, 445, 446, 447, 448, 449, 450, 451, 452, 453, 454, 455, 456, 457, 458, 459, 460）。p.461–463（空白页、Part IV 分隔页）不属本章，渲染但未逐字核。

待核项：无。

其它发现（未改）：
1. p.459 习题 25 的 `Box _A_`、`box, B`（`_B_`）：扫描上 A、B 为斜体变量字母，源码用 `_A_`/`_B_` 呈现，渲染效果为斜体，一致；按简报"变量用 `$…$`"，严格应写成 `$A$`、`$B$`，仅为写法建议，未改。
2. 框标题 `*TAKING ACCOUNT…*`（源码第 98 行）用 `*…*`，扫描为小型大写字体，不是粗体；若口径要求 `*…*` 只表粗体，需项目负责人裁定该框标题写法，未改。


## 十八、CeTZ 关键图逐点测量与订正（2026-11-26）

> 范围与方法：对 ch02–ch34 所有"位置／数值携带信息"的 CeTZ 图（坐标图、数据点、光路与几何作图、矢量图、能级图、带刻度的标尺、示波图等）逐幅测量重绘与扫描的位置偏差；纯示意装置素描、人／手／烧瓶等写实素描、照片位图不测（各章清单见明细）。工具 `scripts/measure-fig.py`（叠合并给出偏差，占外框宽度 %）加上人工按 200 dpi 网格读点：坐标图用刻度标定后比数据单位，几何图量角度与长度比。阈值：数据偏差 >轴跨度 3%、角度差 >2°、长度比差 >5%、构件缺失／多余／比例失真则修；线宽、字体、素描笔触、标签小幅位移不修。修后重测，并另派 9 名独立复核员只读复核全部已修图，复核指出的问题已再修。
> 原则同「写法口径」：以扫描为准；图中文字仍为真文字；图号、标注内容不变；只改 `figures/chNN-figures.typ`（含各图 `fig-canvas` 的 `width`，章文件未动）。
> 明细（逐图偏差前后数值、测量读数、未测原因）：`notes/figure-measurement/M1…M9-rows.md`（测量与修改）、`V1…V9-verify.md`（独立复核），简报 `BRIEF.md`。

**已修图（约 140 幅）**
- **ch02–05**：2-8；3-1、3-4（近星位置与 d 比例、to far star 箭头）、3-12；ch05 坐标图普遍按扫描重绘（原图纵向压扁，5-9～5-11 偏差 +64%～+73%，修后 ±3% 内）；5-8 阶梯 6 级→8 级；5-4 速度线按扫描为 ±2.65（扫描不在 ±3 刻度上，照扫描）；5-35（竖轴半长、(a) 斜线）、5-37（刻度补到 0.018）、5-31(b) Δv 竖线改实线。
- **ch06–10**：6-2、6-4、6-5（封闭路径改平滑曲线）、6-15(c)、6-23（含单位前空格）；7-7；8-8（H₂／Cl₂ 框宽比 2.31→2.05，扫描 2.06）；9-9（方格 5×6→10×11 近正方格）。
- **ch12–14**：12-16、12-18、12-19（抛物面镜曲率）；13-6、13-25；14-6（曲线 k=1.45、去掉扫描没有的 r=0.35 计算点、右图直线端点、图例与标签；宽高比差 +37%→+0.1%）、14-7（内外圆半径比 1.76→2.0，射线 26 条）、14-8、14-10、14-11。
- **ch15–18**（26 幅＋复核后再修 6 处）：15-4、15-6、15-14（峰谷比 1.24→0.98）、15-15、15-16；16-1、16-4、16-5、16-7（角 a 弧）、16-8、16-21；17-1、17-2、17-3、17-12（光线夹角 38.8°→56°）、17-13、17-14、17-18；18-1、18-4、18-11（波前 9°→37°）、18-16～18-19。
- **ch19–22**：19-12、19-14、19-17；20-15（读数存在 ±1.5° 不确定，保留）、20-23；21-3a、21-3b（整图重画：三层粗壳、切口、断面线）、21-4、21-5（本轮 8→9 个）、21-7a、21-8（(d) 二十面体重画为圆内六边形、(a) 排线）、21-15；22-1、22-3、22-5、22-22。
- **ch23–26**：23-5、23-18；24-17、24-19、24-20（方格 12→24）、24-21、24-22；25-2；26-24、26-26（整图按扫描重取点）。凡手填抽象单位的图（24-17/20/21/22、25-2）偏差大，凡按扫描像素坐标画的图均合格。
- **ch27–29**：27-7（删多画的一对 +）、28-14、29-4、29-16。
- **ch30–33**：30-21、30-29、30-31（赤道椭圆 ry/rx 0.35→0.41）、30-32；31-24、31-26；32-8（偏折斜率 27.2°→29.5°）；33-10、33-11(b)（3 谷→5 峰 5 谷）、33-13c、33-14c。ch34 无需改动。

**未修（均有记录）**：素描风格差异（14-2 表面轮廓、28-14 漏斗直线 vs 弧线、30-6 条形磁铁场线、26-26 屏面左弧断线、5-36 背景细格线）；31-8a/b 磁极块竖边偏短（延长会使图高 +60% 并推页）；17-1～17-3 竖向压缩未还原（还原多占约 17 cm）；23-5 纵轴 "Force" 为横排（扫描竖排）、24-20 标签无白底、24-21 顶端折角、30-29 轴线左端多一个箭头、30-32 螺线管右端偏短 6%、31-26 线圈略细、33-13c 标签与刻度轻微重叠、22-5 标签与人物重叠：均属小差异，不影响内容。
**页数**：整书 951→949 页（ch05 图高修正 38→35 页；其余章页数不变），`just check` 无错误无警告。

## 十九、Appendix 1 三角函数表 p.663–666 逐格核对（2026-11-26）

> 范围：sin 表（p.663 0°–44°、p.664 45°–89°，页底 cos read up 提示）与 tan 表（p.665 0°–44°、p.666 45°–89°，页底 cot read up 提示）共 180 行、1980 个数值格，以及表头 `.0–.9`、页底 `.9–.0`、表题、页码。
> 方法一（数学）：脚本 `notes/trig-check/trigcheck.py` 按四舍五入规则算出每格应有的 sin／tan 值，与源码逐格比对：**1980 格全部一致**（只有脚本自身对 tan 45° = 1.000 的两处格式误报）。12° 行 .8 列源码为正确值 .2215。
> 方法二（视读）：4 页各派 1 名转录员，**不看源码、不用 PDF 文字层**，把扫描按 400 dpi 切成每片 5 行的条带（每页 9 片）逐片读图，逐格抄成 `T663–T666.txt`，再用 `notes/trig-check/diff.py` 与源码比对；差异格放大到 600–700 dpi 判定。87°–89° 行另放大 600 dpi。报告 `T66?-report.md`。第一次转录读的是整页 200 dpi 图，经追问后全部按条带重读，结论不变。
> 结果：**四页共 1980 格，扫描与源码只有 1 处差异**：p.663 12° 行 .8 列，扫描印作 `.2115`（400 dpi 放大图清楚），源码为正确值 `.2215`——即此前已登记的原书印刷错误（本文件第十五节 Appendix 正弦表，源码注释 "原书印作 .2115"），无新增。p.664、p.665、p.666 与扫描逐格一致。
> 其它：p.665 右侧 69°、68° 的度数符号印刷残缺（像上标 c 的开口弧，700 dpi 放大确认），数值仍是 69°、68°，源码不需改。表头、页底提示行、表题与页码均与源码一致。

## 二十、项目文档变更：CLAUDE.md 改名 AGENTS.md + 新增简体中文分册（2026-12-18，负责人指令）

> 本节记录**项目文档与结构变更**，不涉及英文分册 `books/pssc-physics-2e/` 的原书内容，英文成书源码未改动。

- **改名**：`CLAUDE.md` → `AGENTS.md`（`git mv`），全库 34 处引用同步（skill 文档、CHECKLIST、REVISIONS、各章 notes、`common/series.typ` 注释、AGENTS.md 自身），无 `CLAUDE.md` 残留；本机不入库的 `CLAUDE.local.md` 保持原名。
- **新增分册**：`books/pssc-physics-2e-zh-hans/`（简体中文翻译版）。首轮为骨架：main.typ + 34 章占位 + 书末 3 占位 + README.md + CHECKLIST.md；中文样式 `common/series-zh.typ`（复用英文版组件，`lang: "zh", region: "CN"`），中文术语表 `common/TERMINOLOGY-zh.md`；justfile 新增 `check-zh`。
- **翻译约定（负责人 2026-12-18 确认）**：底本为英文数字版源码；图内英文标注保留、正文/图题/栏目框译中文；风格为通顺汉化意译；术语先登记 `TERMINOLOGY-zh.md` 再改源码。
- **验证**：`just check-zh` 编译 85 页、无错误无警告，Noto CJK 字体嵌入、中文文本层可检索、目录与书签正常；`just todo` 仍零遗留（骨架 TODO 写在 `//` 注释中不计数）。
- **状态**：中文分册处于骨架阶段，正文翻译未开始；发布须负责人另行审批，与英文版发版规则一致。
