# ch06 插图批次报告（fig-ch06）

处理范围：`books/pssc-physics-2e/chapters/ch06.typ` 全部 **24 处 `#todofig`**（图 6-11 ~ 6-34）。
章文件顶部已有 `#import "/books/pssc-physics-2e/figures/ch06-figures.typ": *`，直接复用；
新函数 `fig-6-N()` **追加**到该 typ 末尾（原有 6-1a…6-10b 共 12 个 CeTZ 函数未改动）。
所有 `// FIG` 注释保留，每条 fig 调用上方补一行 `// 图来源：…`；图题逐字保留。

## 一、逐图处理清单

### CeTZ 矢量重绘（21 张，文字/数字/字母均为 Typst 真文字）

| 图号 | 印刷页 | 类型 | 图号 | 印刷页 | 类型 |
|---|---|---|---|---|---|
| 6-11 | p.88 | (a) 位移三角形+(b) 速度三角形、比例尺 | 6-22 | p.94 | 共起点速度扇形+速度比例尺 |
| 6-12 | p.89 | (a) 河流示意+(b) 速度直角三角形 | 6-23 | p.95 | 六面板 a/v/x 对 t 坐标图 |
| 6-13 | p.89 | 矢量三角形（v_b 竖直向下 .86 mi/hr） | 6-24 | p.96 | (a) 路径+速度 (b) Δv=aΔt 构造 |
| 6-14 | p.90 | x-y 直角分量构造（引线+投影虚线） | 6-25 | p.97 | 快艇 10 秒间隔速度矢量链 |
| 6-15 | p.90 | 沿 EF/PQ/MN 的三幅分量图，(c) A⊥MN | 6-26 | p.97 | (a) 共起点扇形 (b) Δv 折线 |
| 6-16 | p.91 | 分量合成速度 22 mi/hr, 27° east of north | 6-27 | p.97 | 2 秒间隔共起点扇形 (a)(b) |
| 6-17 | p.91 | 三维分解 R=R_e+R_n+R_v | 6-28 | p.98 | 短间隔速度扇形（放大 5 倍） |
| 6-19 | p.92 | 平均速度矢量序列+比例尺 | 6-29 | p.98 | (a) 圆周切向 (b)(c) 速度扇形+Δv |
| 6-20 | p.93 | 水平分量+切线构造瞬时速度 | 6-30 | p.99 | 弯曲路径 v 与 a 成角 |
| 6-21 | p.93 | 抛体轨迹+速度、距离双比例尺 | 6-31 | p.99 | (a) aΔt 两分量 (b) v₂=v₁+aΔt |
| 6-32 | p.100 | 飞机三条位置矢量 | | | |

### 灰度位图裁剪（3 张照片，`scripts/crop-figure.py`，--dpi 200，未二值化）

| 图号 | 印刷页 (PDF) | --rect (x0,y0,x1,y1) | 输出 PNG | 尺寸 | 核对 |
|---|---|---|---|---|---|
| 6-18 频闪摄影（两列高尔夫球） | p.92 (PDF 114) | `684,179,1648,1191` | `figures/fig6-18.png` | 964×1012 | ViewImage：仅照片，无正文/图注，四边干净 |
| 6-33 摆线长曝光（滚动车轮光迹） | p.100 (PDF 122) | `250,1692,1637,1916` | `figures/fig6-33.png` | 1387×224 | ViewImage：光迹完整，无图注混入 |
| 6-34a 上：旋转球带走气流 | p.101 (PDF 123) | `933,293,1699,800` | `figures/fig6-34a.png` | 766×507 | ViewImage：无正文/图注 |
| 6-34b 下：4080 rpm 螺旋桨涡流 | p.101 (PDF 123) | `933,823,1699,1451` | `figures/fig6-34b.png` | 766×628 | ViewImage：无正文/图注 |

- 6-33 为宽幅（不是竖长），按 `width: 100%` 等比缩放；6-34 上下两幅在章文件中以
  `#fig("6-34", [ #image(…a) ⏎ #image(…b) ])[图题]` 顺序堆叠，各自 `width: 100%`。
- 裁剪坐标先用 `render-pages.py --dpi 200 --grid 100` 叠网格，再用 Pillow 阈值
  程序检测深色矩形四边（避免显示缩放造成的目测误差），裁后逐张 ViewImage 复核。

## 二、存疑与核对结论

1. **p.84 图 6-3 的 `#unclear[1 ?]`**：与插图相关（在 `ch06-figures.typ` 的
   `fig-6-3()` 中，A→B 竖直箭头左侧标注）。放大复核后**仍无法辨认**——笔画似数字
   “1” 加一横置小符号，无法确认是否为 `$arrow(bold(r))$`。按底线保留黄底
   `#unclear[1 ?]` 与源码 `// TODO`，`// FIG 6-3` 注释已如实记录，未凭常识补写。
2. **图 6-11 的 `v_g` 下标**：`// FIG 6-11` 原注记“图中下标似作大写 G，留待重绘批次核对”。
   本批次把 p.88 图 (b) 局部放大到 4× 核对：下标清晰为**小写 g**（斜体，带下伸），
   与正文 `$arrow(v)_g$` 一致，CeTZ 图按小写 g 绘制；该 FIG 注释保留作为核对记录。
3. 其余刻度/数字均按扫描原图与 `// FIG` 注释录入，未发现需要新增黄底标记的数值。

## 三、编译与逐图核对

- 单章构建文件：`build/agents/fig-ch06/main.typ`（`#counter(heading).update(5)`）。
- 命令：`typst compile build/agents/fig-ch06/main.typ build/agents/fig-ch06/out.pdf --root . --font-path fonts --ignore-system-fonts`
  → **退出码 0，无错误、无警告**（stdout/stderr 均为空）。
- 导出全部 42 页 PNG（`pdftoppm -r 100`）做总览：图 6-11~6-34 全部出现在正文中，
  无占位框、无溢出裁切、无空白图位；6-24 首版比例尺与路径重叠，已调整画布高度与
  元素位置后重编译修正。
- 文本层验证（`pdftotext`）：`250 km/hr`×6、`velocity scale cm/sec`、`Horizontal Components`、
  `future position`、`north component`、`instantaneous velocity`×11 均可搜到，图中文字为真文字；
  `illustration pending redraw` 命中 0（无遗留 todofig）。

## 四、改动文件（仅限允许范围）

- `books/pssc-physics-2e/chapters/ch06.typ`（24 处 todofig → fig，补 24 行图来源）
- `books/pssc-physics-2e/figures/ch06-figures.typ`（末尾追加 21 个 `fig-6-N()`）
- `books/pssc-physics-2e/figures/fig6-18.png`、`fig6-33.png`、`fig6-34a.png`、`fig6-34b.png`（新建）
- `build/agents/fig-ch06/`（pages/、clips/、gallery、contact、replace.py、out.pdf 等临时产物）
- `notes/ch06-figures-notes.md`（本文件，新建）

未改 `common/`、其它章文件、`main.typ`、`REVISIONS.md` 等；未执行任何 git 操作。
