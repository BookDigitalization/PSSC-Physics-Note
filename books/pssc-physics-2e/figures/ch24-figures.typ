// Ch.24 (Potential Energy) CeTZ 线条图 —— 扫描页 p.423–p.442。
// 势能/力曲线、坐标图、装置示意图矢量重绘；图中文字数字一律真文字。
// 照片 24-13 / 24-15 另存 fig24-*.png 灰度位图，由主会话裁剪。
// 共用样式常量来自 common/series.typ。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz
#let trotate = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 坐标轴（原点 x0,y0；顶端 x1,y1）
#let axes(x0, y0, x1, y1) = {
  cetz.draw.line((x0, y0), (x0, y1), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.line((x0, y0), (x1, y0), stroke: fig-thin-stroke, mark: (end: ">"))
}

// 平滑递增曲线（弹簧力-压缩）
#let force-curve(x0, y0, w, h, n: 24) = {
  let pts = ()
  for i in range(0, n + 1) {
    let u = i / n
    pts = pts + ((x0 + u * w, y0 + h * (1 - (1 - u) * (1 - u))),)
  }
  pts
}

// ---------------------------------------------------------------------------
// Fig. 24-1 (p.423) 质量块 m 逼近弹簧 bumper 的四阶段序列。
// ---------------------------------------------------------------------------
#let fig-24-1() = fig-canvas(150, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for i in range(0, 4) {
    let bx = 8 + i * 37
    rect((bx, 9), (bx + 8, 21), fill: shade, stroke: fig-stroke)
    line((bx + 8, 15), (bx + 14, 15), (bx + 16, 19), (bx + 18, 11),
         (bx + 20, 19), (bx + 22, 15), (bx + 28, 15), stroke: fig-stroke)
    line((bx + 28, 9), (bx + 28, 21), stroke: fig-stroke)
    lab((bx + 4, 24), [$m$])
  }
  lab((75, 3), [A mass collides with a spring bumper])
})

// ---------------------------------------------------------------------------
// Fig. 24-2 (p.424) 弹簧恢复力 F 对压缩量的曲线。
// ---------------------------------------------------------------------------
#let fig-24-2() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 48)
  line(..force-curve(12, 8, 70, 34), stroke: fig-stroke)
  lab((52, 3), [Compression])
  lab((3, 30), trotate(90deg)[Force])
})

// ---------------------------------------------------------------------------
// Fig. 24-3 (p.424) 曲线下的面积 = 压缩弹簧所做的功。
// ---------------------------------------------------------------------------
#let fig-24-3() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 48)
  let crv = force-curve(12, 8, 50, 30)
  line(..crv, (62, 8), close: true, fill: shade, stroke: none)
  line(..crv, stroke: fig-stroke)
  line((62, 8), (62, 38), stroke: dashy)
  lab((58, 3), [$x$])
  lab((52, 3), [Compression])
  lab((3, 30), trotate(90deg)[Force])
})

// ---------------------------------------------------------------------------
// Fig. 24-4 (p.425) 势能 U 对压缩量的曲线（开口向上抛物线）。
// ---------------------------------------------------------------------------
#let fig-24-4() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 48)
  let pts = ()
  for i in range(0, 25) {
    let u = i / 24
    let x = 12 + u * 70
    let z = (u - 0.5) * 2
    pts = pts + ((x, 8 + 34 * z * z),)
  }
  line(..pts, stroke: fig-stroke)
  lab((52, 3), [Compression])
  lab((3, 30), trotate(90deg)[Potential energy])
})

// ---------------------------------------------------------------------------
// Fig. 24-5 (p.425) F = kx 直线与三角形面积 1/2 k x^2。
// ---------------------------------------------------------------------------
#let fig-24-5() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 48)
  line((12, 8), (12, 44), (62, 8), close: true, fill: shade, stroke: none)
  line((12, 8), (62, 44), stroke: fig-stroke)
  lab((62, 4), [$x$])
  lab((8, 44), [$k x$])
  lab((38, 13), [$\u{00BD} k x^2$])
  lab((3, 30), trotate(90deg)[Force])
})

// ---------------------------------------------------------------------------
// Fig. 24-6 (p.426) 弹簧势能 U 与动能 1/2mv² 之和恒为 E。
// ---------------------------------------------------------------------------
#let fig-24-6() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 52)
  let upts = ()
  let kpts = ()
  for i in range(0, 25) {
    let u = i / 24
    let z = (u - 0.5) * 2
    let x = 12 + u * 72
    upts = upts + ((x, 10 + 30 * z * z),)
    kpts = kpts + ((x, 40 - 30 * z * z),)
  }
  line(..upts, stroke: fig-stroke)
  line(..kpts, stroke: dashy)
  line((12, 40), (84, 40), stroke: dashy)
  lab((48, 44), [$E$])
  lab((76, 13), [$U$])
  lab((48, 28), [$\u{00BD} m v^2$])
  lab((22, 4), [$x_1$])
  lab((72, 4), [$x_2$])
  lab((52, 3), [Expansion — Compression])
  lab((3, 30), trotate(90deg)[Energy])
})

// ---------------------------------------------------------------------------
// Fig. 24-7 (p.427) 两质量相互作用 + 轻笼序列。
// ---------------------------------------------------------------------------
#let fig-24-7() = fig-canvas(140, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for i in range(0, 3) {
    let ox = i * 46
    rect((ox + 6, 12), (ox + 13, 20), fill: shade, stroke: fig-stroke)
    rect((ox + 30, 12), (ox + 37, 20), fill: shade, stroke: fig-stroke)
    lab((ox + 9, 23), [$m_A$])
    lab((ox + 33, 23), [$m_B$])
    line((ox + 14, 16), (ox + 18, 16), mark: (end: ">"), stroke: fig-stroke)
    line((ox + 36, 16), (ox + 32, 16), mark: (end: ">"), stroke: fig-stroke)
  }
  lab((23, 4), [interaction starts])
  lab((69, 4), [minimum separation])
  lab((112, 4), [cage removed])
})

// ---------------------------------------------------------------------------
// Fig. 24-8 (p.428) 货车相撞 / 原子间小弹簧 / 力场三种模型。
// ---------------------------------------------------------------------------
#let fig-24-8() = fig-canvas(120, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a) 两节货车
  rect((6, 24), (24, 34), stroke: fig-stroke)
  rect((26, 24), (44, 34), stroke: fig-stroke)
  line((10, 24), (10, 21), stroke: fig-stroke)
  line((40, 24), (40, 21), stroke: fig-stroke)
  lab((15, 38), [(a)])
  // (b) 原子间弹簧
  for i in range(0, 4) {
    let x = 58 + i * 9
    circle((x, 29), radius: 2, stroke: fig-stroke)
    if i < 3 {
      line((x + 2, 29), (x + 4, 32), (x + 6, 26), (x + 8, 29), stroke: fig-stroke)
    }
  }
  lab((68, 38), [(b)])
  // (c) 力场
  for i in range(0, 4) {
    circle((96 + i * 6, 29), radius: 2, stroke: none, fill: shade)
  }
  lab((104, 38), [(c)])
  lab((60, 4), [Interatomic springs vs. force fields])
})

// ---------------------------------------------------------------------------
// Fig. 24-9 (p.429) 力-分离曲线下的阴影 = 相距 s 时的势能。
// ---------------------------------------------------------------------------
#let fig-24-9() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 48)
  let pts = ()
  for i in range(0, 25) {
    let u = i / 24
    pts = pts + ((12 + u * 70, 44 - 34 * u * u),)
  }
  line(..pts, (82, 8), close: true, fill: shade, stroke: none)
  line(..pts, stroke: fig-stroke)
  line((58, 8), (58, 27), stroke: dashy)
  lab((58, 4), [$s$])
  lab((52, 3), [Separation])
  lab((3, 30), trotate(90deg)[Force])
})

// ---------------------------------------------------------------------------
// Fig. 24-10 (p.429) 两体 A、B 的弹性相互作用矢量图。
// ---------------------------------------------------------------------------
#let fig-24-10() = fig-canvas(110, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((14, 20), (24, 30), fill: shade, stroke: fig-stroke)
  rect((76, 20), (86, 30), fill: shade, stroke: fig-stroke)
  lab((19, 33), [$A$])
  lab((81, 33), [$B$])
  line((26, 25), (40, 25), mark: (end: ">"), stroke: fig-stroke)
  line((74, 25), (60, 25), mark: (end: ">"), stroke: fig-stroke)
  lab((31, 28), [$arrow(bold(F))_(B -> A)$])
  lab((58, 28), [$arrow(bold(F))_(A -> B)$])
  line((36, 12), (36, 20), mark: (end: ">"), stroke: dashy)
  line((64, 12), (64, 20), mark: (end: ">"), stroke: dashy)
  lab((33, 8), [$Delta s_A$])
  lab((61, 8), [$Delta s_B$])
  line((14, 38), (86, 38), stroke: fig-thin-stroke)
  lab((50, 41), [$s + Delta s_A + Delta s_B$])
})

// ---------------------------------------------------------------------------
// Fig. 24-11 (p.431) 楼房斜视图：零势能面可任意选择。
// ---------------------------------------------------------------------------
#let fig-24-11() = fig-canvas(100, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((22, 8), (22, 60), (74, 60), (74, 8), stroke: fig-stroke)
  for h in (18, 30, 42, 54) {
    line((22, h), (74, h), stroke: fig-thin-stroke)
  }
  circle((48, 64), radius: 3, stroke: fig-stroke)
  for i in range(0, 3) {
    let yy = 22 + i * 14
    line((76, yy), (84, yy), stroke: dashy)
    lab((86, yy), [$h$])
  }
  lab((48, 4), [$U_0 = 0 ?$])
})

// ---------------------------------------------------------------------------
// Fig. 24-12 (p.432) 重力场中势能、动能与总能量对高度的图。
// ---------------------------------------------------------------------------
#let fig-24-12() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 52)
  line((12, 16), (84, 48), stroke: fig-stroke)
  line((12, 44), (84, 12), stroke: dashy)
  line((12, 44), (84, 44), stroke: dashy)
  lab((48, 47), [$E = U + E_K$])
  lab((66, 39), [$U$])
  lab((60, 18), [$E_K$])
  lab((8, 16), [$U_0$])
  lab((84, 4), [$h$])
  lab((88, 48), [$h_"max"$])
  lab((3, 30), trotate(90deg)[Energy])
})

// ---------------------------------------------------------------------------
// Fig. 24-14 (p.434) 引力对距离的曲线：两块阴影面积。
// ---------------------------------------------------------------------------
#let fig-24-14() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(12, 8, 92, 50)
  let pts = ()
  for i in range(0, 25) {
    let u = i / 24
    pts = pts + ((12 + u * 72, 44 - 34 * u * u),)
  }
  line(..pts, stroke: fig-stroke)
  line((40, 8), (40, 39), stroke: dashy)
  line((66, 8), (66, 20), stroke: dashy)
  lab((38, 4), [$r$])
  lab((64, 4), [$r prime$])
  lab((52, 3), [Separation])
  lab((3, 30), trotate(90deg)[Gravitational force (attractive)])
})

// ---------------------------------------------------------------------------
// Fig. 24-16 (p.438) 力-压缩坐标图（习题 5）。
// ---------------------------------------------------------------------------
#let fig-24-16() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(16, 10, 92, 48)
  for y in (19, 28, 37, 46) { line((14, y), (17, y), stroke: fig-stroke) }
  for x in (33, 50, 67, 84) { line((x, 8), (x, 11), stroke: fig-stroke) }
  line((16, 10), (55, 33), (67, 40), (75, 47), stroke: fig-stroke)
  lab((1, 47), [4])
  lab((12, 6), [0])
  lab((50, 3), [Compression (meters)])
  lab((1, 30), trotate(90deg)[Force (newtons)])
})

// ---------------------------------------------------------------------------
// Fig. 24-17 (p.439) 三幅力-压缩回线 (a)(b)(c)（习题 7）。
// ---------------------------------------------------------------------------
#let fig-24-17() = fig-canvas(140, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for i in range(0, 3) {
    let ox = i * 46
    line((ox + 12, 8), (ox + 12, 38), (ox + 42, 8), stroke: fig-thin-stroke)
    let pts = ()
    for j in range(0, 17) {
      let u = j / 16
      let z = if i == 1 { u } else { u + 0.06 * calc.sin(u * 6.28) }
      pts = pts + ((ox + 12 + u * 28, 8 + 26 * z),)
    }
    line(..pts, stroke: fig-stroke)
    let sub = if i == 0 { [(a)] } else if i == 1 { [(b)] } else { [(c)] }
    lab((ox + 20, 4), sub)
    lab((ox + 14, 42), ["Force—Compression"])
  }
})

// ---------------------------------------------------------------------------
// Fig. 24-18 (p.439) 四轮溜冰鞋 + 钢锯条架起质量 M（习题 10）。
// ---------------------------------------------------------------------------
#let fig-24-18() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((14, 10), (78, 10), stroke: fig-stroke)
  for x in (20, 34, 60, 74) { circle((x, 8), radius: 3, stroke: fig-stroke) }
  line((30, 12), (68, 12), stroke: fig-stroke)
  for x in (36, 44, 52, 60) {
    line((x, 13), (x, 22), (x + 3, 26), stroke: fig-stroke)
  }
  rect((38, 26), (58, 36), fill: shade, stroke: fig-stroke)
  lab((48, 39), [$M$])
  line((22, 20), (30, 26), mark: (end: ">"), stroke: dashy)
  lab((16, 24), [pulled])
})

// ---------------------------------------------------------------------------
// Fig. 24-19 (p.440) 弹簧枪剖面（习题 13）。
// ---------------------------------------------------------------------------
#let fig-24-19() = fig-canvas(110, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((12, 10), (90, 10), (90, 26), (12, 26), stroke: fig-stroke)
  line((30, 10), (30, 26), stroke: fig-stroke)
  for i in range(0, 6) {
    let x = 32 + i * 5
    line((x, 13), (x + 3, 23), (x + 6, 13), stroke: fig-stroke)
  }
  circle((74, 18), radius: 5, stroke: fig-stroke)
  lab((74, 26), [$M$])
  line((64, 30), (84, 30), mark: (start: ">", end: ">"), stroke: fig-thin-stroke)
  lab((74, 33), [$d$])
  lab((20, 18), [$m$])
})

// ---------------------------------------------------------------------------
// Fig. 24-20 (p.440) 位移-时间网格：1 kg 与 3 kg 两条曲线（习题 16）。
// ---------------------------------------------------------------------------
#let fig-24-20() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for i in range(0, 8) { let x = 14 + i * 10; line((x, 10), (x, 50), stroke: fig-thin-stroke) }
  for i in range(0, 6) { let y = 10 + i * 8; line((14, y), (92, y), stroke: fig-thin-stroke) }
  let p1 = ()
  let p3 = ()
  for i in range(0, 21) {
    let u = i / 20
    p1 = p1 + ((14 + u * 76, 10 + 34 * u * u),)
    p3 = p3 + ((14 + u * 76, 10 + 20 * u * u),)
  }
  line(..p1, stroke: fig-stroke)
  line(..p3, stroke: dashy)
  lab((58, 39), [1 kg mass])
  lab((62, 24), [3 kg mass])
  lab((14, 6), [0])
  lab((8, 18), [0.10])
  lab((54, 3), [Time (seconds)])
  lab((2, 44), trotate(90deg)[Displacement (meters)])
})

// ---------------------------------------------------------------------------
// Fig. 24-21 (p.441) 摩擦轨道：平台—谷底—45° 上坡（习题 18）。
// ---------------------------------------------------------------------------
#let fig-24-21() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((10, 34), (42, 34), (56, 10), (88, 42), stroke: fig-stroke)
  circle((50, 24), radius: 3, stroke: fig-stroke)
  lab((50, 30), [$P$])
  line((8, 34), (8, 10), stroke: fig-thin-stroke)
  lab((4, 22), [0.5 m])
  line((92, 10), (92, 42), stroke: fig-thin-stroke)
  lab((94, 26), [1 m])
  lab((78, 38), [$45 degree$])
})

// ---------------------------------------------------------------------------
// Fig. 24-22 (p.442) 小球自高度 h 落到弹簧上压缩 x（习题 21）。
// ---------------------------------------------------------------------------
#let fig-24-22() = fig-canvas(80, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  circle((30, 50), radius: 4, stroke: fig-stroke)
  line((30, 46), (30, 20), stroke: dashy)
  line((22, 14), (38, 14), stroke: fig-stroke)
  for i in range(0, 5) {
    let y = 14 - i * 2
    line((24, y), (32, y - 1), (24, y - 2), stroke: fig-stroke)
  }
  line((46, 14), (46, 50), stroke: fig-thin-stroke)
  line((43, 14), (49, 14), stroke: fig-thin-stroke)
  line((43, 50), (49, 50), stroke: fig-thin-stroke)
  lab((50, 32), [$h$])
  line((12, 14), (12, 6), stroke: fig-thin-stroke)
  lab((8, 10), [$x$])
})

// ---------------------------------------------------------------------------
// Fig. 24-23 (p.442) 地球轨道与卫星（习题 30）。
// ---------------------------------------------------------------------------
#let fig-24-23() = fig-canvas(80, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  circle((40, 30), radius: 26, stroke: fig-stroke)
  circle((40, 30), radius: 5, fill: shade, stroke: fig-stroke)
  lab((40, 37), [sun])
  circle((14, 30), radius: 3, fill: fig-ink, stroke: none)
  lab((9, 36), [earth])
  circle((66, 30), radius: 2.5, stroke: fig-stroke)
  lab((69, 36), [satellite])
})
