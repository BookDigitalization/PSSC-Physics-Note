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
#let fig-25-2() = fig-canvas(100, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标系：z 竖直（垂直墙面）、y 向右、x 斜向观察者（左下）
  let o = (28, 30)
  line(o, (28, 64), mark: (end: ">"), stroke: fig-stroke)
  lab((26, 66), [z])
  line(o, (90, 34), mark: (end: ">"), stroke: fig-stroke)
  lab((92, 34), [y])
  line(o, (12, 18), mark: (end: ">"), stroke: fig-stroke)
  lab((9, 15), [x])
  // 分量端点：P = O + v_x（沿 x），R = O + v_y（沿 y），B = v∥ 端点
  let p = (15.5, 21.7)
  let r = (77.9, 33.2)
  let b = (65.4, 24.9)
  let t = (65.4, 58)
  // 阴影直角三角形（v、v∥、v_z）
  line(o, b, t, close: true, fill: shade, stroke: none)
  for xx in range(30, 65, step: 5) {
    let yb = 30 + (b.at(1) - 30) * (xx - 28) / (b.at(0) - 28)
    let yt = 30 + (t.at(1) - 30) * (xx - 28) / (t.at(0) - 28)
    line((xx, yb), (xx, yt), stroke: fig-thin-stroke)
  }
  // 虚线平行四边形：v_x + v_y = v∥
  line(p, b, stroke: dashy)
  line(b, r, stroke: dashy)
  // 矢量
  line(o, t, stroke: fig-stroke, mark: (end: ">"))
  lab((42, 47), [v])
  line(b, t, mark: (end: ">"), stroke: fig-stroke)
  lab((68, 48), [$v_z$])
  lab((46, 26), [$v_parallel$])
  lab((14, 19), [$v_x$])
  lab((40, 20), [$v_y$])
})

// ---------------------------------------------------------------------------
// Fig. 25-3 (p.450，位图裁自扫描) 单原子分子平动 / 双原子分子转动与振动。
// ---------------------------------------------------------------------------
#let fig-25-3() = image("/books/pssc-physics-2e/figures/fig25-3.png", width: 100%)

// ---------------------------------------------------------------------------
// Fig. 25-4 (p.454，位图裁自扫描) Joule 实验装置：滑轮重物带动桨轮搅水。
// ---------------------------------------------------------------------------
#let fig-25-4() = image("/books/pssc-physics-2e/figures/fig25-4.png", width: 100%)
