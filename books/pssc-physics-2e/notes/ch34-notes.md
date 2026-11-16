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
