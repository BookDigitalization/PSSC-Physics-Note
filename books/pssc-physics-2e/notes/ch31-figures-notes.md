# ch31 插图批次报告（Electromagnetic Induction and Electromagnetic Waves）

## 一、处理范围

章文件 `chapters/ch31.typ` 原有 30 处 `#todofig`，全部替换为 `#fig`，占位 30 → 0。
图题逐字照录原 `// FIG` 注释，不自带 `N-M ` 编号前缀；每条注释下补 `// 图来源：…`。
章文件顶部加 `#import "/books/pssc-physics-2e/figures/ch31-figures.typ": *`。

## 二、图号与类型

| 类型 | 图号 | 数量 |
|---|---|---|
| 灰度位图（扫描裁剪） | 31-1, 31-2, 31-3, 31-4, 31-5, 31-6, 31-7, 31-10, 31-11a, 31-11b, 31-11c | 11 |
| CeTZ 矢量重绘 | 31-8a, 31-8b, 31-9, 31-12, 31-13, 31-14, 31-15, 31-16a, 31-16b, 31-17, 31-18, 31-19, 31-20, 31-21, 31-22, 31-23, 31-24, 31-25, 31-26 | 19 |

CeTZ 图全部写入 `figures/ch31-figures.typ`（每个函数为 `fig-N-M()`），图中文字均为真文字。

## 三、照片裁剪：页码与 rect

坐标单位：原书 PDF 200 dpi 整页像素 (x0,y0,x1,y1)。先用 `render-pages.py --dpi 200 --grid 100` 读网格定位 ROI，再用 numpy 非白像素(<252)占比精化四边界（灰底半色调照片在边界处占比由 ~1.00 骤降为 0），逐张 ViewImage 确认。

| 图号 | 印刷页 | rect (x0,y0,x1,y1) | 输出 |
|---|---|---|---|
| 31-1 | p.573 | 250,581,885,1151 | fig31-1.png |
| 31-2 | p.573 | 251,1288,887,1875 | fig31-2.png |
| 31-3 | p.573 | 1005,1342,1637,1937 | fig31-3.png |
| 31-4 | p.574 | 251,187,893,778 | fig31-4.png |
| 31-5 | p.574 | 1012,1358,1646,1941 | fig31-5.png |
| 31-6 | p.575 | 263,658,901,1203 | fig31-6.png |
| 31-7 | p.575 | 266,1369,906,1912 | fig31-7.png |
| 31-10 | p.577 | 254,999,1646,1965 | fig31-10.png（两幅并置，整幅一格） |
| 31-11a | p.578 | 265,186,899,781 | fig31-11a.png |
| 31-11b | p.578 | 263,972,899,1577 | fig31-11b.png |
| 31-11c | p.578 | 1025,186,1659,781 | fig31-11c.png |

每张均确认：只剩目标照片，主体完整，无正文／图号／图题／相邻图混入。31-10 是同一图号下两幅并置照片，按整幅裁为单张 PNG（未拆 a/b）。

## 四、CeTZ 重绘要点

按共享简报规避全部已知坑：椭圆用 49 点参数折线；闭合/回环曲线（31-15(c)(d)、31-18(b)(d)）用 Catmull-Rom `smooth-path`；任意四边形用 `line(..., close: true, fill: …)` 而非 `polygon()`；`range(a,b,step:n)` 步长命名；`arc(center, radius:…, start:…, stop:…)`；一个 `line` 只一个 `mark`；数学负指数加括号、单位加引号；31-21 最右刻度标签移到轴端上方并与轴标签分离。图中文字用 `Delta`、`gamma`、`lambda`、`arrow(B)` 等 Typst 数学写法（不加反斜杠，避免被内容块当转义）。

## 五、单章编译结果

- `build/agents/fig31self/main.typ`（`#counter(heading).update(30)` + include ch31）。
- 命令：`typst compile build/agents/fig31self/main.typ build/agents/fig31self/out.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**退出码 0，无任何错误、无任何警告**；输出 PDF 39 页（front matter 4 页 + 正文 35 页），A4。
- 修订过程曾修正：`\\Delta` 等反斜杠转义、3 参数 `range` 步长、`rect` 两点参数写法、`arc` 的 `radius:`/`start:`/`stop:` 命名参数；最终零警告。

## 六、逐图核对结果

导出全部 39 页 PNG（110 dpi 总览，含图页 130–150 dpi 高分辨率），逐图 ViewImage 核对。发现并修正两处：

1. **31-19**：原稿把 y 轴画成水平线、E 标签压在 B 区排线上 → 重画两幅坐标系（y 轴竖直），E 标签移到排线间隙。复查通过。
2. **31-21**：`visible` 与 `ultraviolet` 两个波段名粘连成 “visibleultraviolet” → 标签字号缩为 `0.72 × fig-font-size` 并相邻错层排布，`micro-`/`waves` 改为完整 `microwaves`。复查通过。
3. **31-8b**：`area A` 被倾斜回路下边穿过 → 标签上移到投影面内空白处。复查通过。

其余各图核对通过：坐标轴方向、箭头方向、字母标注、阴影区、曲线走向正常；无出界、打结、空白框、文字粘连。11 张照片在成书中均完整、无遮挡、图题匹配。

## 七、文本层验证（pdftotext）

`pdftotext out.pdf out.txt` 后：

- 30 个图号图题全部可检索（文本层出现 `Fig. 31-1` … `Fig. 31-26` 含全部 a/b/c 子图；另有正文交叉引用 `Fig. 31-8`、`Fig. 31-11`、`Fig. 31-16` 属正常）。
- 图中真文字可检索：`area A`(2)、`radio waves`、`microwaves`、`infrared`、`visible`、`ultraviolet`、`x-rays`、`gamma`、`cycles/sec`、`meters`、`wire loop`、`changing flux in center`、`magnetic field of a current`、`outer ring of magnets` 均命中。
- 照片内原有标注（N、S、A、P、Q、R、v、I 等）随扫描位图保留，不在文本层，符合位图性质。

## 八、存疑处

1. **31-3 照片**顶部有极淡的背面页眉透印（“31-3 · RELATIVE MOTION 573”），属原扫描固有透印伪影，非本页正文；因紧邻灰底主体未裁除，以免切掉照片上边缘。
2. **立体喷修示意图（31-8a/b、31-9、31-12、31-13、31-16a/b、31-17）与装置图（31-14、31-18、31-19）**为三维喷修/写实线稿，CeTZ 按结构作示意化简：保留磁极 N/S、回路/圆柱、阴影有效面积、全部图中字母（P/Q/R/S、E、B、r、I、Δφ 等）与透视关系，但省略原图大量装饰性排线与次要小箭头；不属逐像素复刻。
3. **31-21 刻度**：原扫描强刻度为 f = 10⁴、10⁸、10¹²、10¹⁶（末次标至 10¹⁸，虚线箭头续向右），λ = 10⁴、10⁰、10⁻⁴、10⁻⁸、10⁻¹²。本图按 `// FIG 31-21` 注释取 f 至 10²⁰、λ 至 10⁻¹² 的可见强刻度；注释所述 λ “10⁴…10⁻²⁰” 与扫描可见强标签（至 10⁻¹²）略有出入，以扫描可见标签为准。
4. **31-10** 为同一图号下两幅并置照片，按整幅裁为一张 PNG（未拆成 a/b 两张）；图题按原书只有一条，与章节正文引用一致。
5. 原书图中个别细小手写体标注（如 31-10 电流表 A、31-11 的 P/Q/R/S）保留在照片位图内，未重绘为文字，符合照片不改画的原则。

## 九、边界

只写了：`chapters/ch31.typ`、`figures/ch31-figures.typ`、`figures/fig31-*.png`（11 张）、`notes/ch31-figures-notes.md`、`build/agents/fig31self/` 下临时文件。
未改 `common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、别的章文件、`original/`；未执行 `git add/commit/push`；未写 `build/pssc-physics-2e.pdf`。
