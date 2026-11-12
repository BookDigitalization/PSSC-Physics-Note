// Ch.3 (Space and Its Measures) 的 CeTZ 线条图。
// 三张图均依扫描页 p.24 / p.25 / p.26 的拓扑、比例与标注位置矢量重绘，
// 图中字母、数字、文字一律为真文字（非位图）。
// 图来源：扫描裁剪/重绘见各章 // FIG 注释。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---- Fig. 3-1  Measuring a distance by triangulation.  (扫描 p.24) ----
// 虚线三角测量：T–A–B 共线（视线）、A–C–D 共线（量得的基线）、
// T–C–E 共线（远视线）、D–E；A、D 各作直角（BAC、CDE）。
#let fig-3-1() = fig-canvas(100, 52, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)

  // 视线 T–A–B
  line((7.4, 42.8), (48.8, 11.6), stroke: dash)
  // 基线 A–C–D
  line((36.2, 21.1), (78.2, 27.1), stroke: dash)
  // 远视线 T–C–E
  line((7.4, 42.8), (87.6, 21.6), stroke: dash)
  // 直角边 D–E
  line((78.2, 27.1), (87.6, 21.6), stroke: dash)

  // A 处直角标记（BAC）
  line((37.0, 23.2), (39.1, 23.5), stroke: hair)
  line((39.1, 23.5), (39.4, 21.4), stroke: hair)
  // D 处直角标记（CDE）
  line((78.4, 29.2), (80.3, 28.9), stroke: hair)
  line((80.3, 28.9), (80.0, 27.0), stroke: hair)

  // 图中字母（真文字）
  content((6.0, 45.0), text(size: fig-font-size)[T])
  content((33.0, 18.5), text(size: fig-font-size)[A])
  content((49.5, 8.5), text(size: fig-font-size)[B])
  content((69.5, 22.0), text(size: fig-font-size)[C])
  content((76.5, 31.0), text(size: fig-font-size)[D])
  content((91.0, 18.5), text(size: fig-font-size)[E])

  // 图中量得的数值（对应正文 AC = 60 m、DC = 2 m、DE = 6 m），沿线段斜写
  content((52.0, 26.0), trotate(8deg)[#text(size: fig-font-size)[60 m]])
  content((74.0, 30.0), trotate(-10deg)[#text(size: fig-font-size)[2 m]])
  content((84.0, 27.0), trotate(-32deg)[#text(size: fig-font-size)[6 m]])
})

// ---- Fig. 3-2  base line / two directions  (扫描 p.25) ----
// 竖直虚线 direction 1、斜虚线 direction 2、水平实线 base line，
// 三顶点为 far object 与基线两端。
#let fig-3-2() = fig-canvas(100, 80, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let apex = (30, 66)
  let bl = (30, 16)
  let br = (74, 16)

  line(apex, bl, stroke: dash)
  line(apex, br, stroke: dash)
  line(bl, br, stroke: fig-stroke)

  circle(apex, radius: 1.0, fill: fig-ink)
  circle(bl, radius: 1.0, fill: fig-ink)
  circle(br, radius: 1.0, fill: fig-ink)

  content((52, 66), text(size: fig-font-size)[far object])
  content((23, 41), trotate(90deg)[#text(size: fig-font-size)[direction 1]])
  // direction 2 原书沿斜线斜写；为让 pdftotext 文本层可检索，改为水平排布（内容照录）
  content((56, 44), text(size: fig-font-size)[direction 2])
  content((52, 11), text(size: fig-font-size)[base line])
})

// ---- Fig. 3-4  Finding the distance to a near star by geometry.  (扫描 p.26) ----
// 两条「to far star」竖虚线（顶端箭头），near star 在左虚线上；
// 大三角形：竖直边 d、水平基线 b、斜边；相机内相似小三角形：l、s；
// 相机底片两端分别为 image of far star / image of near star。
#let fig-3-4() = fig-canvas(100, 250, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)

  // 外围矩形边框
  rect((2, 248), (98, 2), stroke: hair)

  // 左虚线上段（near star 以上）带向上箭头；右虚线整段带向上箭头
  line((30, 180), (30, 246), stroke: dash, mark: (end: ">"))
  line((72, 73), (72, 246), stroke: dash, mark: (end: ">"))

  // 大三角形：竖直边 d、斜边、水平基线 b
  line((30, 180), (30, 70), stroke: fig-stroke)
  line((30, 180), (70, 73), stroke: fig-stroke)
  line((30, 70), (68, 70), stroke: fig-stroke)

  // near star 黑点
  circle((30, 180), radius: 1.0, fill: fig-ink)

  // 相机（灰底矩形）
  rect((68, 73), (86, 28), fill: fig-ink.lighten(88%), stroke: fig-stroke)

  // 相机内相似小三角形：竖边 l、斜边、底边 s
  line((70, 73), (70, 29), stroke: fig-stroke)
  line((70, 73), (81, 29), stroke: fig-stroke)
  line((70, 29), (81, 29), stroke: fig-stroke)
  circle((70, 29), radius: 1.0, fill: fig-ink)
  circle((81, 29), radius: 1.0, fill: fig-ink)

  // 指示箭头（细线）
  line((88, 82), (78.5, 73.5), stroke: hair, mark: (end: ">"))   // camera
  line((42, 59), (52, 69), stroke: hair, mark: (end: ">"))        // base line
  line((36, 40), (69.5, 48), stroke: hair, mark: (end: ">"))      // length of path
  line((50, 16), (69.5, 28.5), stroke: hair, mark: (end: ">"))    // image of far star
  line((86, 16), (81.5, 28.5), stroke: hair, mark: (end: ">"))    // image of near star

  // 图中文字（真文字）
  content((22, 234), text(size: fig-font-size)[to])
  content((22, 230), text(size: fig-font-size)[far])
  content((22, 226), text(size: fig-font-size)[star])
  content((78, 234), text(size: fig-font-size)[to])
  content((78, 230), text(size: fig-font-size)[far])
  content((78, 226), text(size: fig-font-size)[star])

  content((22, 181), text(size: fig-font-size)[near])
  content((22, 177), text(size: fig-font-size)[star])

  content((18, 140), text(size: fig-font-size)[distance])
  content((18, 136), text(size: fig-font-size)[to near])
  content((18, 132), text(size: fig-font-size)[star])
  content((25, 110), text(size: fig-font-size)[d])
  content((49, 74), text(size: fig-font-size)[b])

  content((28, 58), text(size: fig-font-size)[base line-diameter])
  content((28, 54), text(size: fig-font-size)[of earth's orbit])
  content((90, 84), text(size: fig-font-size)[camera])
  content((26, 42), text(size: fig-font-size)[length of path of])
  content((26, 38), text(size: fig-font-size)[light in camera])
  content((74, 50), text(size: fig-font-size)[l])
  content((75, 32), text(size: fig-font-size)[s])

  content((44, 14), text(size: fig-font-size)[image of])
  content((44, 10), text(size: fig-font-size)[far star])
  content((84, 14), text(size: fig-font-size)[image of])
  content((84, 10), text(size: fig-font-size)[near star])
}, width: 60%)
