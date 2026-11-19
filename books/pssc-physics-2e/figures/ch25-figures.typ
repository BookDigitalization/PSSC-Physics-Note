// Ch.25 (Heat, Molecular Motion, and Conservation of Energy) CeTZ 线条图。
// 照片 25-5 另存 fig25-5.png 灰度位图，由主会话裁剪。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz
#let trotate = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// ---------------------------------------------------------------------------
// Fig. 25-1 (p.446) 分子撞墙：到达面积 A 的分子来自底面积 A、高 vt 的体积。
// ---------------------------------------------------------------------------
#let fig-25-1() = fig-canvas(140, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a) 分子射向墙面 A
  rect((8, 12), (10, 38), fill: shade, stroke: fig-stroke)
  lab((5, 40), [A])
  for i in range(0, 5) {
    let y = 15 + i * 5
    line((34, y), (14, y), mark: (end: ">"), stroke: fig-thin-stroke)
    circle((34, y), radius: 0.8, fill: fig-ink, stroke: none)
    line((34, y), (44, y + 3), stroke: dashy)
  }
  lab((26, 43), [v])
  lab((28, 5), [(a)])
  // (b) 墙前 vt 体积内的点群与箭头
  rect((78, 12), (80, 38), fill: shade, stroke: fig-stroke)
  rect((80, 12), (132, 38), stroke: dashy)
  for i in range(0, 6) {
    for j in range(0, 3) {
      let x = 88 + i * 8
      let y = 16 + j * 9
      circle((x, y), radius: 0.8, fill: fig-ink, stroke: none)
      line((x, y), (80, y), mark: (end: ">"), stroke: fig-thin-stroke)
    }
  }
  line((80, 8), (132, 8), mark: (start: ">", end: ">"), stroke: fig-stroke)
  lab((106, 4), [$v t$])
  lab((104, 43), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 25-2 (p.448) 三维速度分量：v² = vx² + vy² + vz²。
// ---------------------------------------------------------------------------
#let fig-25-2() = fig-canvas(100, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let o = (16, 14)
  line(o, (82, 14), mark: (end: ">"), stroke: fig-stroke)
  line(o, (16, 52), mark: (end: ">"), stroke: fig-stroke)
  line(o, (52, 30), stroke: dashy)
  lab((85, 12), [x])
  lab((13, 56), [y])
  // vx / vy / v∥ / vz
  line(o, (60, 14), mark: (end: ">"), stroke: fig-thin-stroke)
  lab((42, 10), [$v_x$])
  line((60, 14), (60, 36), stroke: fig-thin-stroke)
  lab((62, 24), [$v_y$])
  line(o, (60, 36), stroke: fig-stroke, mark: (end: ">"))
  lab((32, 32), [$v_parallel$])
  line((60, 36), (60, 62), mark: (end: ">"), stroke: fig-stroke)
  lab((62, 52), [$v_z$])
  line(o, (60, 62), stroke: dashy)
  lab((28, 46), [$v$])
  // 阴影直角三角形
  line((16, 14), (60, 14), (60, 36), close: true, fill: shade, stroke: none)
  line((16, 14), (60, 36), (60, 62), close: true, fill: none, stroke: none)
})

// ---------------------------------------------------------------------------
// Fig. 25-3 (p.450) 单原子分子平动 / 双原子分子转动与振动。
// ---------------------------------------------------------------------------
#let fig-25-3() = fig-canvas(140, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a) 单原子
  circle((20, 24), radius: 4, stroke: fig-stroke)
  line((26, 24), (44, 24), mark: (end: ">"), stroke: fig-stroke)
  lab((34, 30), [v])
  lab((28, 5), [(a)])
  // (b) 双原子旋转
  circle((66, 20), radius: 3.5, stroke: fig-stroke)
  circle((78, 28), radius: 3.5, stroke: fig-stroke)
  line((66, 20), (78, 28), stroke: fig-stroke)
  line((72, 24), (72, 34), stroke: dashy)
  line((72, 24), (84, 24), stroke: dashy)
  lab((74, 5), [(b)])
  // (c) 双原子振动
  circle((112, 24), radius: 3.5, stroke: fig-stroke)
  circle((128, 24), radius: 3.5, stroke: fig-stroke)
  line((115, 24), (125, 24), stroke: fig-stroke)
  line((110, 32), (130, 32), mark: (start: ">", end: ">"), stroke: fig-thin-stroke)
  lab((120, 5), [(c)])
})

// ---------------------------------------------------------------------------
// Fig. 25-4 (p.454) Joule 实验装置：滑轮重物带动桨轮搅水。
// ---------------------------------------------------------------------------
#let fig-25-4() = fig-canvas(110, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 两个滑轮与重物
  line((18, 54), (92, 54), stroke: fig-stroke)
  circle((24, 50), radius: 4, stroke: fig-stroke)
  circle((86, 50), radius: 4, stroke: fig-stroke)
  line((24, 46), (24, 32), stroke: fig-stroke)
  line((86, 46), (86, 32), stroke: fig-stroke)
  rect((19, 24), (29, 32), fill: shade, stroke: fig-stroke)
  rect((81, 24), (91, 32), fill: shade, stroke: fig-stroke)
  lab((24, 20), [$m$])
  lab((86, 20), [$m$])
  // 绝缘容器
  rect((32, 6), (78, 40), stroke: fig-stroke)
  line((34, 8), (76, 8), stroke: fig-thin-stroke)
  lab((55, 4), [insulated container])
  // 桨轮
  line((55, 40), (55, 12), stroke: fig-stroke)
  for i in range(0, 4) {
    let a = i * 90deg
    let dx = 12 * calc.cos(a)
    let dy = 12 * calc.sin(a)
    line((55, 20), (55 + dx, 20 + dy), stroke: fig-stroke)
  }
  circle((55, 20), radius: 1.5, fill: fig-ink, stroke: none)
  lab((55, 44), [paddle wheel])
  line((14, 32), (14, 24), mark: (start: ">", end: ">"), stroke: fig-thin-stroke)
  lab((8, 28), [$h$])
})
