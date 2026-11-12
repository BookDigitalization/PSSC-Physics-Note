# ch12 录入报告（前半：p.200–210）

录入员批次：new-ch12a（2026-11-12）。范围：章 12 Reflection and Images 的 p.200–210（p.211–219 留给后续批次）。

## ① 完成页范围与看图清单

- 录入范围：p.200–210，含节 12-1 Shadows → 12-8 Astronomical Telescopes（至 p.210 末句 "The heart of the Hale telescope at Mt. Palomar is a parabolic mirror 5 meters in diameter."）。
- 渲染：`build/agents/new-ch12a/pages/p0200.png…p0210.png`（200 dpi），**11 页全部逐页 ViewImage 看图录入**：p.200、201、202、203、204、205、206、207、208、209、210。
- 另做了 6 张局部放大 clip（300–500 dpi，`build/agents/new-ch12a/z-*.png`）：p.200 §12-1 全段、p.201 图 12-3 图注编号（两次，第二次从页左缘起）、p.205 节标题 12-5、p.209 "Section 12-9" 括注、p.210 α 句。
- 修改文件：新建 `chapters/ch12.typ`、本报告；临时文件仅在 `build/agents/new-ch12a/`。未动其它文件，未 git。

## ② #unclear / todofig 清单

- **无 `#unclear`**（全部文字已确认；无凭猜测补写的内容）。
- **todofig 20 个**（全部为占位，图号＋图题照录，`// FIG` 注释含类型／页码／图中标注）：
  - p.200：12-1（照片×2）
  - p.201：12-2（线条图：影的形成截面图，标注 light source/screen/obstacle/a/b/c/d）、12-3（照片×2）
  - p.202：12-4（照片×2）、12-5（素描）
  - p.203：12-6（素描）
  - p.204：12-7a（照片）、12-7b（照片）、12-8（照片＋光路叠加，标注 I/R/50°/50°/P）
  - p.205：12-9（线条图）、12-10（线条图，标注 Mirror/L/M/H/H'/i/r/1/2）
  - p.206：12-11（照片）、12-12（照片）
  - p.207：12-13（线条图）、12-14（照片）
  - p.208：12-15（照片 a/b）、12-16（线条图，F）
  - p.209：12-17（线条图，A/B/F）
  - p.210：12-18、12-19（线条图）、12-20（素描 a/b）
  - 插图批次注意：12-2、12-9、12-10、12-13、12-16、12-17、12-18、12-19 是光路／几何线条图，应 CeTZ 重绘；12-7a/7b、12-15、12-16（原图是照片或照片性质）需按扫描判断。

## ③ 疑似原书错误

1. **p.201 图 12-3 的图注编号印作 "2-3"**（同页 12-1、12-2 编号正常；500 dpi 从页左缘放大确认不是裁切丢字）。应为 12-3。todofig 取 "12-3"（正文引用均为 Fig. 12-3），图注文字逐字照录，源码有注释登记。**未自行改 REVISIONS.md，请主会话登记。**
2. p.209 "…reflected back along the same path to the parabolic mirror **(see also the end of Section 12-9)**"——指向后文 12-9 节，看似可疑但扫描确凿，照录。

## ④ 新发现的表外写法

- 无新术语／单位问题。本段公式仅斜体点名与角记号（$H$、$H'$、$i$、$r$、$alpha$、$f$ 等），已用 Typst 数学。
- 两条反射定律原书为缩排斜体引文，用 `#block(inset: …)`＋斜体呈现（未用色框组件，见 series.typ 无对应组件；如需统一可后议）。

## ⑤ 编译结果

- 单章编译 `build/agents/new-ch12a/main.typ`（counter update(11)）：**无错误、无警告**（EXIT=0，stderr 空）。
- 导出 c-5…c-12.png（8 页正文）逐页目测：节号 12-1…12-8 自动编号正确，todofig 占位与图题正常，斜体/数学正常；曾发现末段被 fig 12-19/12-20 占位框从句中打断，已把两图移到段后，重新编译通过。

## ⑥ 障碍

- 无。PyMuPDF clip 渲染时的 `MuPDF error: syntax error: unknown keyword: 'Qq'` 为原 PDF 内容流噪音，不影响输出图。

## ⑦ 本段之外未录入的页

- **p.211–219**（12-9 节起，含 FOR HOME, DESK, AND LAB、Problems、带 * short problems、FURTHER READING）未录入，留给后续批次。
- 注意：p.210 末句 "The heart of the Hale telescope at Mt. Palomar is a parabolic mirror 5 meters in diameter." 之后 p.211 很可能还有同段后续文字（本批未看 p.211，未录入），后续批次衔接时请从 p.211 开头核对。
