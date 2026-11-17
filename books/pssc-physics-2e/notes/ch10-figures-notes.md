# ch10 插图批次报告（补写）— Measurement，7 张图

> 本报告由主会话复核补写（插图 agent 回报已写但文件未落地），依据 `chapters/ch10.typ` 的 `#fig` 调用、`// FIG` 与 `// 图来源` 注释、`figures/ch10-figures.typ` 与 `figures/fig10-*.png` 产物、`build/agents/fig-ch10/` 产物及 agent 回报，如实标注来源。
>
> 正文侧改动已完整落地（todofig=0、`#fig` 调用 7 处、单章编译 rc=0）。本次补写未改任何 `.typ` 源码，未执行 git add/commit/push；Python 调用一律经 `uv`（本次仅以 `uv run --with pillow` 读取 PNG 元数据）。
>
> **来源补记**：补写中发现 agent 报告实际落在根目录 `notes/ch10-figures-notes.md`（错放目录，故主会话按 `books/pssc-physics-2e/notes/` 验收时未见）。本报告 §③／§⑤ 的存疑与文本层结论引自该文件；rect 同时见于章源码 `// 图来源：` 行与 agent 报告，两处一致。

- 章标题：Measurement
- 插图规模：7 张 = **CeTZ 矢量重绘 1 张** + **灰度位图裁剪 6 张**
- 扫描页范围：印刷页 p.179–p.185
- CeTZ 导出函数（见 `figures/ch10-figures.typ`）：`fig-10-2`

## ① 逐图清单（图号 / 类型 / 印刷页 / 内容简述）

内容简述取自 `// FIG N-M:` 注释，rect 取自 `// 图来源：` 行。

| 图号 | 类型 | 印刷页 | 内容简述 |
|---|---|---|---|
| 10-1 | 灰度位图裁剪 | p.179 | 照片：自行车轮辐条半调网点 + 右上局部放大网点图，说明印刷图由黑点构成（放大约 10 倍） |
| 10-2 | CeTZ 重绘 | p.179 | 四幅 (a)–(d)：用米尺逐段量桌面的决策过程示意；"决策越长测得越准" |
| 10-3 | 灰度位图裁剪 | p.181 | 五幅以上照片拼版：压力表、微米卡尺、耳机、雷达屏、穿孔卡机 + 右下 Decimal/Binary/Scaler 灯泡表（含 o = on/● = off 图例） |
| 10-4 | 灰度位图裁剪（三幅拼版） | p.183 | 三幅："Black Boxes" —— 上=仪表盘机箱、右=电子管机箱内部、下=移动机架（带示波器与记录仪） |
| 10-5 | 灰度位图裁剪 | p.184 | 石英丝微量天平整机外形，盖板上好；内部见 Fig. 7-3 |
| 10-6 | 灰度位图裁剪 | p.185 | 电子显微镜下的衍射光栅刻线放大照（每英寸 15,000 线），用于校准 |
| 10-7 | 灰度位图裁剪 | p.185 | 手拿气压表测自行车胎气压；每次测量放掉一点气，说明测量的相互作用 |

核对：`#fig` 调用 7 处（10-1…10-7；10-4 为三幅照片合成一个 `#fig`，内含三个 `image`），与批次报数 7 一致；`todofig` 残留 0。

## ② 位图 rect 与裁剪坐标

6 张位图（10-1、10-3、10-4×3、10-5、10-6、10-7）的裁剪 rect **明确记录在章文件 `// 图来源：` 行中**（200 dpi 整页网格像素坐标，`scripts/crop-figure.py --dpi 200`），照录如下：

| 图号 | 印刷页 | `--rect`（@200 dpi） | 输出 | 落地产物尺寸(px) |
|---|---|---|---|---|
| 10-1 | p.179 | `680,176,1630,890` | fig10-1.png | 950×714 |
| 10-3 | p.181 | `280,174,1630,1715` | fig10-3.png | 1350×1541 |
| 10-4（上：仪表盘机箱） | p.183 | `430,180,1390,600` | fig10-4a.png | 960×420 |
| 10-4（右：电子管机箱） | p.183 | `960,630,1610,1320` | fig10-4b.png | 650×690 |
| 10-4（下：移动机架） | p.183 | `280,960,870,2020` | fig10-4c.png | 590×1060 |
| 10-5 | p.184 | `240,1290,870,1810` | fig10-5.png | 630×520 |
| 10-6 | p.185 | `880,170,1630,820` | fig10-6.png | 750×650 |
| 10-7 | p.185 | `880,1130,1630,1690` | fig10-7.png | 750×560 |

10-4 是三幅照片拼在同一 `#fig` 里（章源码第 61 行 `#fig("10-4", [...])`），三个 `fig10-4a/b/c.png` 分别对应上／右／下三个 rect。落地产物尺寸由 PNG 元数据读出，与 rect 宽高一致，可交叉印证。

## ③ 存疑 / TODO

`grep -n -E '#unclear|TODO' books/pssc-physics-2e/chapters/ch10.typ` 结果照录：

```
(none)
```

即章文件内无 `#unclear`、无 TODO 标记。agent 报告（`notes/ch10-figures-notes.md`）另记下列踩坑／处理，均属实现层、非内容改动，如实照录：

1. **`ch10-figures.typ` 通配导入陷阱（已规避）**：顶层若写 `#import cetz.draw: *`，章文件用 `: *` 通配导入本模块时会把 `grid`/`line` 一并 re-export 并遮蔽内置函数，导致 10-4 网格出现乱码并吞掉图片。已把 cetz.draw 导入与 helper 全部移入 `fig-10-2()` 的 body 内，顶层只从 series.typ 导入样式常量。
2. **10-4 布局**：三幅纯竖排总高约 1400pt 会被页面裁切、图题被挤走；改为"顶部 4a 通栏 + 下方 4c（左）/4b（右）并排"的 grid 布局后三幅完整落一页，更接近原书 p.183 版面。
3. 10-3 初裁把底部 `o = on ● = off` 图例切掉一半，已将 y1 由 1670 下扩至 1715 修正并复核（上表为最终值）。
4. 10-2 图中仅 `1 meter`、`1/2 meter`、`1/4 meter` 三类标注，均由 300 dpi clip 放大图逐字确认，未使用黄底 `#unclear`/`box` 猜测，未写 TODO。

## ④ 编译复核（主会话亲自跑）

- 入口：`build/agents/fig-ch10/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(9)`、`#include "/books/pssc-physics-2e/chapters/ch10.typ"`）。
- 命令：`typst compile build/agents/fig-ch10/main.typ build/agents/fig-ch10/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**rc=0，stdout/stderr 全空——无错误、无警告**。产物 `verify.pdf` 共 **15 页**。
- 同目录另有 agent 留下的 `out.pdf`、`recheck.pdf`、`textcheck.pdf`、`c-*.png`、`final-*.png`、`fig10-2-*.png` 等产物，可交叉印证。

## ⑤ 文本层验证

**来源：agent 报告 `notes/ch10-figures-notes.md` 第五节**（主会话按要求未重跑 `pdftotext`）。agent 以 `pdftotext` 检查：7 处图题按 `Fig. 10-1 … Fig. 10-7` 正确呈现；唯一 CeTZ 图 `fig-10-2` 内的 `1 meter`、`2 meter`、`4 meter`（即 `1/2`、`1/4` 堆叠分式的文本提取）可检索，图中文字为真文字。agent 报告未逐条给出命中行号，此处不虚构行号；build 目录另留有 `textcheck.pdf`（15 页，与正文等页）为其核对导出件。

## ⑥ 未完成事项

**无**。7 张图全部落地，todofig=0，编译 rc=0 无警告；6 张位图的 rect 在源码注释中完整可查。
