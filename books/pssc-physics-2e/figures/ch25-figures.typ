// Ch.25 (Heat, Molecular Motion, and Conservation of Energy) CeTZ 线条图。
// 照片 25-5 另存 fig25-5.png 灰度位图，由主会话裁剪。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz
#let trotate = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// ---------------------------------------------------------------------------
// Fig. 25-1 (p.446，位图：(a) 左下、(b) 右栏上下两幅，自扫描页裁剪) 分子撞墙：到达面积 A 的分子来自底面积 A、高 vt 的体积。
// ---------------------------------------------------------------------------
#let fig-25-1() = align(center, block(width: 74%, grid(
  columns: (1fr, 1fr),
  column-gutter: 2mm,
  align: top,
  image("/books/pssc-physics-2e/figures/fig25-1a.png", width: 100%),
  image("/books/pssc-physics-2e/figures/fig25-1b.png", width: 100%),
)))

// ---------------------------------------------------------------------------
// Fig. 25-2 (p.448) 三维速度分量：v² = vx² + vy² + vz²。
// ---------------------------------------------------------------------------
#let fig-25-2() = fig-canvas(608, 504, width: 66%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 重测后重绘：坐标取自扫描 p.448 的显示网格坐标（×1.07 即 200 dpi 页像素）；
  // 原点 O、三轴方向、分量端点 P（v_x）、B（v∥）、T（v）、R（v_y 端点）均按扫描。
  let D(xd, yd) = (xd * 1.07 - 996, 830 - yd * 1.07)
  let o = (1055, 618)
  let t = (1303, 402)
  let b = (1297, 722)
  let p = (990, 701)
  let r = (1353, 631)

  // 阴影直角三角形 O-B-T 的竖直细线
  for xd in range(1061, 1297, step: 6) {
    let yb = o.at(1) + (b.at(1) - o.at(1)) * (xd - o.at(0)) / (b.at(0) - o.at(0))
    let yt = o.at(1) + (t.at(1) - o.at(1)) * (xd - o.at(0)) / (t.at(0) - o.at(0))
    line(D(xd, yb), D(xd, yt), stroke: fig-thin-stroke)
  }

  // 坐标轴：z 向上、y 向右（原点前被三角形遮住）、x 斜向观察者（左下）
  line(D(1055, 618), D(1055, 316), mark: (end: ">"), stroke: fig-stroke)
  lab(D(1073, 349), [z])
  line(D(1310, 628), D(1488, 637), mark: (end: ">"), stroke: fig-stroke)
  lab(D(1453, 651), [y])
  line(D(1040, 640), D(942, 765), mark: (end: ">"), stroke: fig-stroke)
  lab(D(962, 768), [x])

  // 虚线平行四边形：v_x + v_y = v∥
  line(D(p.at(0), p.at(1)), D(b.at(0), b.at(1)), stroke: dashy)
  line(D(b.at(0), b.at(1)), D(r.at(0), r.at(1)), stroke: dashy)
  line(D(o.at(0), o.at(1)), D(p.at(0), p.at(1)), mark: (end: ">"), stroke: dashy)

  // 矢量 v（粗）、v∥、v_z
  line(D(o.at(0), o.at(1)), D(t.at(0), t.at(1)), stroke: 1.6pt + fig-ink, mark: (end: ">"))
  line(D(o.at(0), o.at(1)), D(b.at(0), b.at(1)), stroke: 1.6pt + fig-ink, mark: (end: ">"))
  line(D(b.at(0), b.at(1)), D(t.at(0), t.at(1)), stroke: 1.6pt + fig-ink, mark: (end: ">"))

  lab(D(1161, 498), [$v$])
  lab(D(1320, 548), [$v_z$])
  lab(D(1133, 671), [$v_parallel$])
  lab(D(999, 655), [$v_x$])
  lab(D(1125, 731), [$v_y$])
})

// ---------------------------------------------------------------------------
// Fig. 25-3 (p.450，位图裁自扫描) 单原子分子平动 / 双原子分子转动与振动。
// ---------------------------------------------------------------------------
#let fig-25-3() = image("/books/pssc-physics-2e/figures/fig25-3.png", width: 100%)

// ---------------------------------------------------------------------------
// Fig. 25-4 (p.454，位图裁自扫描) Joule 实验装置：滑轮重物带动桨轮搅水。
// ---------------------------------------------------------------------------
#let fig-25-4() = image("/books/pssc-physics-2e/figures/fig25-4.png", width: 100%)
