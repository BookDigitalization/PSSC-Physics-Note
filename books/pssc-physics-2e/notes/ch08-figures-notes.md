# ch08 插图批次报告（补写）— Atoms and Molecules，24 张图

> 本报告由主会话复核补写（插图 agent 回报已写但文件未落地），依据 `chapters/ch08.typ` 的 `#fig` 调用、`// FIG` 与 `// 图来源` 注释、`figures/ch08-figures.typ` 与 `figures/fig8-*.png` 产物、`build/agents/fig-ch08/` 产物及 agent 回报，如实标注来源。
>
> **特别说明**：ch08 插图 agent 报 400 超时，无逐图看图回报落地。本次补写已交叉核查根目录 `notes/`（agent 报告实际错放处），其中**无 ch08 报告文件**，与超时回报一致。本笔记对类型／印刷页／内容仅依据章源码注释与已落地产物如实记录，**不虚构 agent 逐图看图过程**。正文侧改动已完整落地（todofig=0、`#fig` 调用 24 处、单章编译 rc=0）。本次补写未改任何 `.typ` 源码，未执行 git add/commit/push；Python 调用一律经 `uv`（本次仅以 `uv run --with pillow` 读取 PNG 元数据）。

- 章标题：Atoms and Molecules
- 插图规模：24 张 = **CeTZ 矢量重绘 8 张** + **灰度位图裁剪 16 张**
- 扫描页范围：印刷页 p.126–p.156（figures 文件头记 p.131、p.135、p.140、p.148、p.149、p.152、p.156）
- CeTZ 导出函数（见 `figures/ch08-figures.typ`）：`fig-8-4/5/7/8/15/16/18/21b`

## ① 逐图清单（图号 / 类型 / 印刷页 / 内容简述）

内容简述取自 `// FIG N-M:` 注释，印刷页取自 `// 图来源：` 行；图题在 `#fig(...)[...]` 中逐字照录，编号前缀由组件自动输出。

| 图号 | 类型 | 印刷页 | 内容简述 |
|---|---|---|---|
| 8-1a | 灰度位图裁剪 | p.126 | 铜酞菁颜料微粒光学显微镜照片，约 10³ 倍（左上），箭头指向 8-1(b) 放大区 |
| 8-1b | 灰度位图裁剪 | p.126 | 同颜料电子显微镜照片，92,500 倍（左中），方框区在 8-1(c) 放大 |
| 8-1c | 灰度位图裁剪 | p.126 | 灯芯绒状条纹电子显微镜照片，1.5 × 10⁶ 倍（左下） |
| 8-2 | 灰度位图裁剪 | p.127 | 坏死病毒蛋白晶体电子显微镜照片（约 8 × 10⁴ 倍，分子如堆叠橘子上部通栏）；(Courtesy: Ralph Wyckoff.) |
| 8-3 | 灰度位图裁剪 | p.129 | 两幅径迹照片：上为照相底片上的镭 α 粒子径迹（标尺 10⁻⁴ m），下为乳胶中的 α 粒子径迹（标尺 5 × 10⁻⁵ m）；(Courtesy: C. F. Powell and G. P. S. Occhialini…) |
| 8-4 | CeTZ 重绘 | p.131 | 闪烁计数装置：真空室中的源、荧光屏、显微镜、接真空泵；图中标注 Source / Screen / Microscope / To Vacuum Pump |
| 8-5 | CeTZ 重绘 | p.131 | 钋的衰变曲线：活性（每分计数）100→0 对时间（天）0–700，半衰期 138 天 |
| 8-6 | 灰度位图裁剪 | p.133 | 场离子显微镜整页拼图：左上简化示意（Screen / Tip）、右上钨针尖与普通别针对比、左中软木小球针尖模型、左下荧光漆暗室照、右下钨针场离子像；(Photos Courtesy: Erwin W. Müller and Paul Weller.) |
| 8-7 | CeTZ 重绘 | p.135 | Dalton 元素符号表：圆形刻纹符号 1–37，组名 Sample / Binary / Ternary / Quaternary / Quinquenary & Senary / Septenary；水分子式作 H₂O |
| 8-8 | CeTZ 重绘 | p.140 | 三只方框内双原子分子团：Hydrochloric acid vapor 经箭头分为 Hydrogen 与 Chlorine 两框（中间加号），黑白圆圈表示原子 |
| 8-9 | 灰度位图裁剪 | p.144 | 氯化钠堆积模型，球上引线标注 Na = Sodium / Cl = Chlorine；(A portion of Fig. 4-10 from H. P. Knauss…) |
| 8-10 | 灰度位图裁剪 | p.145 | 墨西哥铅矿的石膏晶簇（旁立一人），顶部通栏 |
| 8-11 | 灰度位图裁剪 | p.145 | 手中细线吊起的溴酸钠四面体晶体，左栏 |
| 8-12 | 灰度位图裁剪 | p.146 | 三幅铝板：左未处理、中冷轧后蚀刻显晶化线、右加热近熔点后再蚀刻，顶部通栏 |
| 8-13 | 灰度位图裁剪 | p.146 | 锌片上的扇形晶体群，放大 6.5X，左栏 |
| 8-14 | 灰度位图裁剪 | p.147 | 冰洲石菱面体晶体，示解理面；(Courtesy: Ward's Natural Science Establishment.) |
| 8-15 | CeTZ 重绘 | p.148 | Haüy 晶体结构阶梯图：小几何块阶梯堆砌，标注 E、c′、b′、d′、c″ 等；(From F. S. Taylor…) |
| 8-16 | CeTZ 重绘 | p.149 | 二维六角砖"晶体" (a)(b)：向量 A、B，边界 1–5，edge 方向 2A+B 等；顶部通栏 |
| 8-17 | 灰度位图裁剪 | p.150 | 两幅模型照片：上为金刚石密堆积结构、下为石墨层状结构及晶胞示意；(From Linus Pauling…) |
| 8-18 | CeTZ 重绘 | p.152 | 乙醇与二甲醚分子结构式两幅（ethyl alcohol / dimethyl ether），同九原子同比例而性质不同（isomers）；底部通栏 |
| 8-19 | 灰度位图裁剪 | p.154 | 硬脂酸（下）与乙酸（上）分子球棍模型，标注 CH₃(CH₂)₁₆COOH 与 CH₃COOH；顶部通栏 |
| 8-20 | 灰度位图裁剪 | p.155 | 水分子 H₂O（左）与氧分子 O₂（右）模型，顶部 |
| 8-21a | 灰度位图裁剪 | p.156 | 一段长蛋白质分子的球棍模型，约半米高，左栏（`#fig` 用 `height: 400pt`） |
| 8-21b | CeTZ 重绘 | p.156 | 蛋白质分子片段"骨架"螺旋结构，标注 C、N、O、R、H，右栏；(Courtesy: Linus Pauling and R. B. Corey.) |

核对：`#fig` 调用 24 处（8-1a/1b/1c、8-2…8-20、8-21a/21b），与批次报数 24 一致；`todofig` 残留 0。

## ② 位图 rect 与裁剪坐标

16 张位图均位于 `figures/fig8-*.png`。章源码 `// 图来源：扫描裁剪 p.N` 只记录印刷页，**未记录裁剪 rect**；`build/agents/fig-ch08/` 下脚本（`blocks.py` 等）仅做页面分块探测，未存任何 `--rect` 值，PNG 元数据亦无坐标字段。

**具体 rect 未落地，如需重裁请据源图重新核定。** 下表为已落地产物的实际尺寸（来自 PNG 元数据，200 dpi 输出，供重裁时参考，非裁剪坐标）：

| 文件 | 尺寸(px) | 文件 | 尺寸(px) |
|---|---|---|---|
| fig8-1a.png | 639×435 | fig8-12.png | 1335×394 |
| fig8-1b.png | 618×342 | fig8-13.png | 640×764 |
| fig8-1c.png | 635×582 | fig8-14.png | 642×524 |
| fig8-2.png | 1321×890 | fig8-17.png | 1440×1010 |
| fig8-3.png | 640×970 | fig8-19.png | 1235×445 |
| fig8-6.png | 1400×2340 | fig8-20.png | 590×415 |
| fig8-9.png | 390×550 | fig8-21a.png | 632×1337 |
| fig8-10.png | 1395×1081 | fig8-11.png | 635×545 |

## ③ 存疑 / TODO

`grep -n -E '#unclear|TODO' books/pssc-physics-2e/chapters/ch08.typ` 结果照录（仅 1 条）：

```
545:// 原书此图无 8-N 图号，按"不编造图号"原则不插入 todofig；TODO（插图批次）：p.153 stretched formula 结构式待补。
```

说明：p.153 的硬脂酸 "stretched formula" 结构式在 `// FIG （原书无编号）` 注释中有内容描述，但原书未给 8-N 图号，故未以 `#fig` 插入，记为遗留 TODO；当前 todofig=0 是因为该图从一开始就不以占位形式存在。其余 `#unclear` 为 0。

## ④ 编译复核（主会话亲自跑）

- 入口：`build/agents/fig-ch08/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(7)`、`#include "/books/pssc-physics-2e/chapters/ch08.typ"`）。
- 命令：`typst compile build/agents/fig-ch08/main.typ build/agents/fig-ch08/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**rc=0，stdout/stderr 全空——无错误、无警告**。产物 `verify.pdf` 共 **46 页**（模板 front matter 4 页 + 正文）。
- 同目录另有 agent 留下的 `out.pdf`、`recheck.pdf` 及 `export_check.py` 等产物，可交叉印证。

## ⑤ 文本层验证

ch08 agent 报 400 超时，无 citable 的 `pdftotext` 命中结果落地；`build/agents/fig-ch08/export_check.py` 为其留存的导出核对脚本，但无命中记录文件。主会话按要求未重跑 `pdftotext`。CeTZ 图中文字依 `figures.md` 规范为真文字（`figures/ch08-figures.typ` 头部声明"图中数字与字母一律为真文字"），本次复核以源码声明与编译通过为据，不虚构具体命中行号。

## ⑥ 未完成事项

**无**（就 24 处 `#fig` 而言：全部落地、todofig=0、编译通过）。唯一遗留为 ③ 中 p.153 无编号 "stretched formula" 结构式的 TODO，按"不编造图号"原则保留，不属于本次补写范围。
