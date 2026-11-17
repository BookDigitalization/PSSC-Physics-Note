# 书末 Index 续录与复核报告（p.669–678）

本笔记由主会话复核补写（原录入 agent 报 400 超时，p.669–676 正文已写入、p.677–678 由续录补完），依据 index.typ、扫描页与 build 产物。

> 说明：p.669–676 的正文由上批 agent 落地（未逐页重看全部切片，本次仅核对 p.676 末条衔接）；p.677–678 由本次续录，并已按放大图逐条录入。以下逐页看图清单如实区分两批产物。

## 1. 完成页范围

- 印刷页 **p.669–678**，共 10 页，A–Z 全部 26 个字母标题齐备。
- 本次续录 **p.677–678**（S 段后半至 Z 段末尾）：插在 index.typ 末尾 `]` 之后，分别新建 `// p.677` / `// p.678` + `#columns(3, gutter: 2em)[ … ]` 块。
- **未改动 p.669–676 已录条目**（append-only）。文件由 1506 行增至 1832 行；页界标记行号：p.669→12、p.670→187、p.671→377、p.672→565、p.673→754、p.674→935、p.675→1127、p.676→1316、p.677→1508、p.678→1703。
- 只写 allowed 文件：`back-matter/index.typ`（末尾追加）、本报告（新建）、`build/agents/cont-index/` 临时文件。未 git，未改其它文件。

## 2. 条目层级与三栏写法

- 实际结构与任务描述“一个大 content block”不同：**每印刷页一个独立的 `#columns(3, gutter: 2em)[ … ]` 块**，`// p.N` 行注释置于该块之前（`// p.N` 不与前一条目的 `\` 续行冲突，因页界恰在 `]` 之后）。续录严格沿用此既有模式，而非塞进末尾 `]` 之前。
- 主条目：`*条目*, 页码 \`（Typst 粗体 headword + 英文逗号 + 页码 + 硬换行），如 `*Single-slit diffraction*, 302–305 \`。
- 子条目：`#h(1em)子条目, 页码 \`（一级缩进 1em）。
- 缩进层级：全文件只用单级 `#h(1em)`（Grep 计数 583 处旧 + 本次新增，无 `#h(2em)`）。600 dpi 精裁确认 p.677 “Standing waves, 311” 下的 “and atomic energy levels, 649–652” / “energies of, 655” / “and orbits, 652–655” 三条在扫描中左端对齐、同为一级，故未引入更深缩进。
- 三栏阅读顺序：左栏→中栏→右栏连续录入；Typst 自动分栏，故出现跨栏条目（如 `*Speed*, definition of, 56` 的子条目 “of molecules in a gas, 170” 等续在中栏开头），按源码顺序自然承接。
- 折行合并：原书条目跨行的页码并回同一行（如 `249–` + `251` → `249–251`；`of, 456` 并入 `*Thermodynamics*, … law of, 456`）。
- 交叉引用沿用上批写法：斜体 `_see …_`（如 `*Vector acceleration*, _see Acceleration, vector_ \`）与 `_See also_ …`（如 `#h(1em)_See also_ Speed and Acceleration. \`）。
- 引号/撇号照录原书弯引号与弯撇号：`*“Stopped” motion*, 13 \`、`*Snell’s law*, …`、`*Young’s experiment*, …`。

## 3. 页码格式

- 页码为纯文本阿拉伯数字，逗号分隔；范围用 en-dash `–`（U+2013），如 `302–305`、`119–121, 300, 655–656`，与上批一致；未见 em-dash 或连字符范围。
- 页码取自扫描条目本身，非 PDF 页序；印刷页→PDF 映射由 `scripts/render-pages.py` 处理（p.677→PDF 701、p.678→PDF 702）。

## 4. 逐页看图清单

本次渲染（220 dpi，整页）：`build/agents/cont-index/pages/p0676.png`、`p0677.png`、`p0678.png`。
上批渲染（220 dpi，整页）：`build/agents/backmatter-index/pages/p0669.png`–`p0678.png`（本次仅调阅 p0676/p0677/p0678 相关图核对衔接）。
本次放大（480 dpi，三栏 × 上下半，脚本 `build/agents/cont-index/clip.py`）：
- `build/agents/cont-index/zoom/p677-La-480.png`、`p677-Lb-480.png`、`p677-Ma-480.png`、`p677-Mb-480.png`、`p677-Ra-480.png`、`p677-Rb-480.png`
- `build/agents/cont-index/zoom/p678-La-480.png`、`p678-Lb-480.png`、`p678-Ma-480.png`、`p678-Mb-480.png`、`p678-Ra-480.png`、`p678-Rb-480.png`
- `build/agents/cont-index/zoom/p676-Rb-480.png`（仅核对 p.676 末条衔接，非重录）
精细放大（600 dpi，脚本 `zoom2.py`）：`build/agents/cont-index/zoom/p677-stand-600.png`、`p677-speed-600.png`（确认缩进层级与跨栏接续）。
编译产物 PNG（150 dpi）：`build/agents/cont-index/check-677-p21.png`、`check-677-p22.png`、`check-678-p23.png`（定位脚本 `check.py`）。
OCR 文字层全程只用于定位，未复制录入。

## 5. unclear / todofig 统计

Grep `books/pssc-physics-2e/back-matter/index.typ`：
- `#unclear`：0；`#todofig`：0；`TODO`：0；`TBD`：0。
- Index 为纯文字条目，无插图、无待标练习，无需占位或黄底标注。

## 6. 与正文术语表的一致性观察

- 索引 headword 用 `*…*`（Typst 粗体）、交叉引用 `see/See also` 用 `_…_`（斜体），**沿用上批 p.669–676 的既有口径**，未自行改动。此口径与 `common/TERMINOLOGY.md` “待定”表首行（ch01–ch06 强调写法不一致，建议全书统一 `_…_` 表原书斜体）相关：索引的 `*…*` 表原书粗体 headword、与正文“按字面写成强调”的情形不同，但全书统一时应一并复核，本次不代改、不登记。
- 断字还原：扫描中的换行断字已拼回完整词（如 `diffrac-/tion` → `diffraction`、`accele-/ration` → `acceleration`、`electromag-/netic` → `electromagnetic`），符合 TERMINOLOGY“已定：还原”；原书固有复合连字符（`Single-slit`、`phase-locked`、`Time-lapse`、`Strength-to-weight`、`Wave-particle`、`Velocity-time`、`X rays`）照录，未现代化。
- 人名与专名照录（TERMINOLOGY“已定：照录”）：`Snell, Willebrord`、`Steno, Nicolaus`、`Taylor, Geoffrey I.`、`Thomson, J. J.`、`Tycho Brahe`、`Wallis, John`、`Young, Thomas`、`Wren, Christopher` 等按原书拼写与标点。
- 未发现索引条目与术语表“已定”项冲突；索引不含单位换算或符号写法问题。

## 7. 编译复核结果

- Harness：`build/agents/backmatter-index/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(34)`、include `index.typ`），已存在，直接复用。
- 命令：`typst compile build/agents/backmatter-index/main.typ build/agents/cont-index/out.pdf --root . --font-path fonts --ignore-system-fonts` → **exit 0，stdout/stderr 均为空（无错误、无警告）**，typst 0.15.1。
- 产物共 23 页。Index 内容在 PDF p5–p23；**p.677 内容跨 PDF p21–p22**（p21 首条 `Single-slit diffraction, 302–305`，p22 末条 `Tycho Brahe, 362–363`）；**p.678 在 PDF p23**（首条字母 `U` + `Ultraviolet radiation, 120, 194, 589`，末条 `Zero potential energy, 431`）。Typst 三栏自动续页导致 p.677 跨两页，属“重现内容不重现版面”的预期差异，非缺漏。
- 导出 PNG 逐页核对（150 dpi，`check-677-p21.png` / `check-677-p22.png` / `check-678-p23.png`）：首末条目与页码列正确；字母标题 T（p.677）、U/V/W/X/Y/Z（p.678）均显示；斜体交叉引用（见 §2）渲染正常；页码数字列完整、无截断。

## 8. 疑点（未代改）

1. **p.676 末条漏录（上批遗留）**：本次为核对衔接放大 `p676-Rb-480.png`，扫描中 `*Sines of angles*, 225` 之后尚有一条 **`*Single and double slits*, 305`**，但已录 index.typ 的 p.676 块止于 `*Sines of angles*, 225 \`（原 1505 行），该条未录入。按“不改写已录部分、只在笔记列疑点”的要求**未代改**，建议主会话确认后补录（应置于 `*Sines of angles*, 225` 与 p.677 首条 `*Single-slit diffraction*, 302–305` 之间）。
2. **p.677 三栏跨页**：见 §7，为 Typst 自动分栏所致，内容无缺漏；若要求与原书逐页对应才需处理，本项目不作此要求。
3. **个别条目粗体范围**：按既有 headword 惯例仅粗首位词，如 `*Tracks*, particle, in bubble chamber, 5, 129`、`*Watt* (unit), 433, 518`；扫描 480 dpi 图中这些条目整行视觉上偏粗，若全书统一粗体规范时可复核。
4. **p.678 右栏下半**：`p678-Rb-480.png` 确认为空白，Y/Z 段在右栏上半已结束，Index 至此完结；非空白页或出版信息页，已按实际录入。
