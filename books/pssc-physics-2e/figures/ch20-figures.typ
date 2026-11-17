// Ch.20 (Motion at the Earth's Surface) CeTZ 线条图 —— 扫描页 p.336–p.356。
// 装置／坐标／示意／矢量图一律 CeTZ 矢量重绘；照片、频闪、版画另存 fig20-*.png（灰度）。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号（中性灰 shade、标黄 box 除外）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let vlab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let tick(x, y, body) = cetz.draw.content((x, y), text(size: fig-font-size)[#body])
// 看不清的标注：黄底 + 源码 // TODO，不凭常识补。
#let ybox(body) = box(fill: rgb("#ffe58f"), inset: 2pt)[#text(size: fig-font-size)[#body]]
// cetz.draw.arc 首参是弧上一点；此封装按圆心 + 起止角画弧（radius 可为数或 (rx,ry)）。
#let arc-c(center, radius, start, stop, stroke: fig-thin-stroke, mark: none) = {
  let (rx, ry) = if type(radius) == array { radius } else { (radius, radius) }
  let x = center.at(0) + rx * calc.cos(start)
  let y = center.at(1) + ry * calc.sin(start)
  if mark == none {
    cetz.draw.arc((x, y), radius: radius, start: start, stop: stop, stroke: stroke)
  } else {
    cetz.draw.arc((x, y), radius: radius, start: start, stop: stop, stroke: stroke, mark: mark)
  }
}

// 均匀分布在以 (cx,cy) 为心、半径 r 的圆上、指向圆心的箭头。
#let inward(cx, cy, r, len, n: 12, start: 90deg) = {
  for i in range(0, n) {
    let a = start + i * 360deg / n
    let dx = calc.cos(a); let dy = calc.sin(a)
    cetz.draw.line((cx + r * dx, cy + r * dy), (cx + (r - len) * dx, cy + (r - len) * dy),
      stroke: fig-stroke, mark: (end: ">"))
  }
}

// ---------------------------------------------------------------------------
// Fig. 20-1 (p.336) 地球引力场：地表内圈、3×10^6 m 中圈、6×10^6 m 外圈向心箭头。
// ---------------------------------------------------------------------------
#let fig-20-1() = fig-canvas(100, 100, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let cx = 50; let cy = 50
  circle((cx, cy), radius: 17, stroke: fig-stroke, fill: shade)
  //  stipple 点，示意地球阴影
  for i in range(0, 9) {
    for j in range(0, 9) {
      let px = cx - 16 + i * 4; let py = cy - 16 + j * 4
      if (px - cx) * (px - cx) + (py - cy) * (py - cy) < 16 * 16 {
        circle((px, py), radius: 0.35, stroke: none, fill: fig-ink)
      }
    }
  }
  // 内圈（地表）：短箭头贴着地表指向圆心
  inward(cx, cy, 24, 6, n: 12, start: 90deg)
  // 中圈（3×10^6 m）
  inward(cx, cy, 36, 8, n: 12, start: 90deg)
  // 外圈（6×10^6 m）
  inward(cx, cy, 48, 10, n: 12, start: 90deg)
  lab((cx, cy + 1), [the])
  lab((cx, cy - 4), [earth])
})

// ---------------------------------------------------------------------------
// Fig. 20-3 (p.338) 速度-时间图：0–30 m/sec、0–3 sec，斜直线，阴影三角形底 t 高 gt。
// ---------------------------------------------------------------------------
#let fig-20-3() = fig-canvas(104, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let ox = 16; let oy = 9; let xw = 80; let yh = 52
  // 网格
  for k in (1, 2, 3) {
    let gx = ox + k * xw / 3
    line((gx, oy), (gx, oy + yh), stroke: fig-thin-stroke)
    tick(gx, oy - 3.5)[#k]
  }
  for v in (10, 20, 30) {
    let gy = oy + v * yh / 30
    line((ox, gy), (ox + xw, gy), stroke: fig-thin-stroke)
    tick(ox - 2.5, gy)[#v]
  }
  tick(ox - 1.5, oy - 3.5)[0]
  // 轴
  line((ox, oy), (ox, oy + yh), stroke: fig-stroke, mark: (end: ">"))
  line((ox, oy), (ox + xw + 4, oy), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.content((ox + 1, oy + yh + 3), text(size: fig-font-size)[Velocity (m/sec)])
  cetz.draw.content((ox + xw + 6, oy - 5), text(size: fig-font-size)[Time (seconds)])
  // 斜线 v = gt
  line((ox, oy), (ox + xw, oy + yh), stroke: fig-stroke)
  // 阴影三角形：底 t≈2.3 s，高 gt≈23 m/sec
  let tx = ox + 2.3 * xw / 3
  let ty = oy + 23 * yh / 30
  line((ox, oy), (tx, oy), (tx, ty), close: true, fill: shade, stroke: none)
  // 底边 t 的尺寸线
  line((ox, oy - 5.5), (tx, oy - 5.5), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(((ox + tx) / 2, oy - 8.5), [$t$])
  // 高 gt 的尺寸线
  line((tx + 3, oy), (tx + 3, ty), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((tx + 5, (oy + ty) / 2), [$g t$])
})

// ---------------------------------------------------------------------------
// Fig. 20-5 (p.340) 抛物线轨迹：x/y 轴刻度 +1.0/+0.5/−0.5/−1.0，t=0.38 s 虚线投影。
// ---------------------------------------------------------------------------
#let fig-20-5() = fig-canvas(100, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let ox = 40; let oy = 50; let u = 22
  // 轴
  line((ox, 8), (ox, 73), stroke: fig-stroke, mark: (end: ">"))
  line((14, oy), (94, oy), stroke: fig-stroke, mark: (end: ">"))
  for s in (+1.0, +0.5, -0.5, -1.0) {
    line((ox - 1.2, oy + s * u), (ox + 1.2, oy + s * u), stroke: fig-thin-stroke)
    tick(ox - 4, oy + s * u - 1)[#s]
  }
  for s in (-0.5, +0.5, +1.0) {
    line((ox + s * u, oy - 1.2), (ox + s * u, oy + 1.2), stroke: fig-thin-stroke)
    tick(ox + s * u - 3, oy - 5)[#s]
  }
  lab((ox + 2, 71), [y-axis])
  lab((87, oy - 5), [x-axis])
  // 抛物线 y = -g/(2 v0²) x²，v0=2 ⇒ -1.225 x²
  let pts = ()
  for i in range(0, 17) {
    let xx = i * 0.08
    pts = pts + ((ox + xx * u, oy - 1.225 * xx * xx * u),)
  }
  line(..pts, stroke: fig-stroke)
  // t=0.38：x=0.75、y=-0.7
  line((ox + 0.75 * u, oy), (ox + 0.75 * u, oy - 0.7 * u), stroke: dashy)
  line((ox, oy - 0.7 * u), (ox + 0.75 * u, oy - 0.7 * u), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 20-6 (p.341) 不同 v0 的多条抛物线：v0 = 10/5/2/1 m/sec。
// ---------------------------------------------------------------------------
#let fig-20-6() = fig-canvas(100, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let ox = 26; let oy = 56; let ux = 18; let uy = 22
  line((ox, 8), (ox, 68), stroke: fig-stroke, mark: (end: ">"))
  line((16, oy), (95, oy), stroke: fig-stroke, mark: (end: ">"))
  lab((ox + 2, 66), [y-axis])
  lab((86, oy + 4), [x-axis])
  for s in (+0.5, -0.5, -1.0, -1.5, -2.0) {
    line((ox - 1.2, oy + s * uy), (ox + 1.2, oy + s * uy), stroke: fig-thin-stroke)
    tick(ox - 5, oy + s * uy - 1)[#s]
  }
  for s in (-0.5, +0.5, +1.0, +1.5, +2.0, +2.5, +3.0, +3.5) {
    line((ox + s * ux, oy - 1.2), (ox + s * ux, oy + 1.2), stroke: fig-thin-stroke)
    tick(ox + s * ux - 3, oy - 5)[#s]
  }
  let parabola(v0) = {
    let pts = (); let coef = 9.8 / (2 * v0 * v0)
    for i in range(0, 61) {
      let xx = i * 0.07
      let yy = -coef * xx * xx
      if yy < -2.15 { break }
      pts = pts + ((ox + xx * ux, oy + yy * uy),)
    }
    line(..pts, stroke: fig-stroke)
  }
  parabola(10); parabola(5); parabola(2); parabola(1)
  lab((60, 49), [$v_0 = 10 "m/sec"$])
  lab((54, 34), [$v_0 = 5 "m/sec"$])
  lab((46, 14), [$v_0 = 2 "m/sec"$])
  lab((33, 10), [$v_0 = 1 "m/sec"$])
})

// ---------------------------------------------------------------------------
// Fig. 20-7 (p.341) 速度矢量变化：v、v′、Δv = (F/m)Δt（力垂直于路径）。
// ---------------------------------------------------------------------------
#let fig-20-7() = fig-canvas(100, 30, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 两个几乎水平的矢量，尖端附近 Δv 向下
  line((8, 19), (86, 21), stroke: fig-stroke, mark: (end: ">"))
  line((8, 19), (86, 15), stroke: fig-stroke, mark: (end: ">"))
  line((86, 21), (86, 15), stroke: fig-stroke, mark: (end: ">"))
  lab((40, 24), [$arrow(bold(v))$])
  lab((40, 10), [$arrow(bold(v))'$])
  lab((55, 28), [$Delta arrow(bold(v)) = (arrow(bold(F)) / m) Delta t$])
})

// ---------------------------------------------------------------------------
// Fig. 20-8 (p.342) 圆周运动四幅 (a)(b)(c)(d)。
// ---------------------------------------------------------------------------
#let fig-20-8() = fig-canvas(100, 126, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a) 路径与位置矢量 R→R′，速度 v=ΔR/Δt 切向
  let a = (34, 94); let ra = 20
  circle(a, radius: ra, stroke: fig-stroke)
  let pa = (a.at(0) + ra * calc.cos(28deg), a.at(1) + ra * calc.sin(28deg))
  line(a, pa, stroke: fig-stroke, mark: (end: ">"))
  let pa2 = (a.at(0) + ra * calc.cos(46deg), a.at(1) + ra * calc.sin(46deg))
  line(a, pa2, stroke: dashy, mark: (end: ">"))
  line(pa, (pa.at(0) - 10, pa.at(1) + 6), stroke: fig-stroke, mark: (end: ">"))
  lab((a.at(0) + 6, a.at(1) + 5), [$arrow(bold(R))$])
  lab((a.at(0) - 7, a.at(1) + 9), [$arrow(bold(R))'$])
  lab((pa.at(0) - 4, pa.at(1) + 11), [$arrow(bold(v)) = Delta arrow(bold(R)) / Delta t$])
  lab((8, 116), [(a)])
  // (b) 速度矢量 v→v′，相差 aΔt
  let b = (70, 68); let rb = 17
  circle(b, radius: rb, stroke: fig-stroke)
  let pb = (b.at(0) + rb * calc.cos(60deg), b.at(1) + rb * calc.sin(60deg))
  line(b, pb, stroke: fig-stroke, mark: (end: ">"))
  let pb2 = (b.at(0) + rb * calc.cos(78deg), b.at(1) + rb * calc.sin(78deg))
  line(b, pb2, stroke: fig-stroke, mark: (end: ">"))
  line(pb, pb2, stroke: fig-stroke, mark: (end: ">"))
  lab((b.at(0) - 4, b.at(1) - 8), [$arrow(bold(v))$])
  lab((b.at(0) + 4, b.at(1) - 4), [$arrow(bold(v))'$])
  lab((pb.at(0) + 1, pb.at(1) + 3), [$a Delta t$])
  lab((60, 90), [(b)])
  // (c) 加速度矢量 a 始终垂直于 v，随 R 同步转动
  let c = (24, 40); let rc = 12
  circle(c, radius: rc, stroke: fig-stroke)
  for ang in (20deg, 110deg, 200deg, 290deg) {
    let p = (c.at(0) + rc * calc.cos(ang), c.at(1) + rc * calc.sin(ang))
    let tip = (p.at(0) - 7 * calc.cos(ang), p.at(1) - 7 * calc.sin(ang))
    line(p, tip, stroke: fig-stroke, mark: (end: ">"))
  }
  lab((c.at(0) - 2, c.at(1) + 3), [$arrow(bold(a))$])
  lab((c.at(0) - 4, c.at(1) - 6), [$arrow(bold(a))'$])
  lab((8, 55), [(c)])
  // (d) 加速度矢量尾部在物体上、指向圆心
  let d = (55, 18); let rd = 17
  circle(d, radius: rd, stroke: fig-stroke)
  for ang in (0deg, 72deg, 144deg, 216deg, 288deg) {
    let p = (d.at(0) + rd * calc.cos(ang), d.at(1) + rd * calc.sin(ang))
    line(p, d, stroke: fig-stroke, mark: (end: ">"))
  }
  lab((d.at(0) - 7, d.at(1) + 7), [$arrow(bold(a))$])
  lab((44, 2), [(d)])
})

// ---------------------------------------------------------------------------
// Fig. 20-13 (p.347) 弹簧力-形变曲线：compression / stretch，两端虚线切线。
// ---------------------------------------------------------------------------
#let fig-20-13() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let ox = 50; let oy = 30
  line((ox, 6), (ox, 54), stroke: fig-stroke, mark: (end: ">"))
  line((8, oy), (94, oy), stroke: fig-stroke, mark: (end: ">"))
  lab((ox + 2, 52), [force])
  lab((9, oy + 4), [compression])
  lab((74, oy + 4), [stretch])
  // 中段线性实线
  line((28, 42), (72, 18), stroke: fig-stroke)
  // 两端虚线切线
  line((16, 52), (28, 42), stroke: dashy)
  line((72, 18), (88, 12), stroke: dashy)
  // 两端实际曲线偏离线性：压缩端更陡、拉伸端趋平
  line((20, 50), (23, 43), (28, 42), stroke: fig-stroke)
  line((72, 18), (78, 15.5), (84, 14.5), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 20-14 (p.347) 弹簧振子 ↔ 转盘投影对照图。
// ---------------------------------------------------------------------------
#let fig-20-14() = fig-canvas(100, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 上方同心圆转盘
  let c = (54, 46)
  for r in (8, 14, 20, 26) { circle(c, radius: r, stroke: fig-stroke) }
  circle(c, radius: 8, stroke: fig-stroke, fill: white)
  circle(c, radius: 1, stroke: none, fill: fig-ink)
  // TODO: 转盘中心标注原文过小不可辨（依 // FIG 约 "V=8cm"）；标黄待核。
  vlab((c.at(0) - 7, c.at(1) + 10), ybox[V=8cm])
  // 转盘边缘质点（投影到弹簧）
  let rp = (c.at(0) + 26, c.at(1))
  circle(rp, radius: 2, stroke: fig-stroke, fill: shade)
  let lp = (c.at(0) - 20, c.at(1) - 4)
  circle(lp, radius: 2, stroke: fig-stroke, fill: shade)
  line((rp.at(0), rp.at(1) - 2), (rp.at(0), 18), stroke: dashy)
  line((lp.at(0), lp.at(1) - 2), (lp.at(0), 18), stroke: dashy)
  // 下方水平弹簧与滑块
  let y = 14
  line((6, y), (12, y), stroke: fig-stroke)
  line((84, y), (94, y), stroke: fig-stroke)
  line((12, 8), (12, 20), stroke: fig-stroke)
  line((94, 8), (94, 20), stroke: fig-stroke)
  // 锯齿弹簧 (左段、右段)
  let zig(x0, x1, n) = {
    let pts = (); for i in range(0, n + 1) {
      let xx = x0 + (x1 - x0) * i / n
      pts = pts + ((xx, y + if calc.odd(i) { 2.4 } else { -2.4 }),)
    }
    line((x0, y), ..pts, (x1, y), stroke: fig-stroke)
  }
  zig(12, 40, 14); zig(64, 94, 14)
  rect((40, 10), (64, 18), stroke: fig-stroke, fill: white)
  line((38, 6), (48, 6), stroke: fig-stroke, mark: (end: ">"))
  line((64, 6), (76, 6), stroke: fig-stroke, mark: (start: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 20-15 (p.348) 圆周运动水平分量：圆、x/y 轴、位置矢量 R、水平分量 x、质点 m。
// ---------------------------------------------------------------------------
#let fig-20-15() = fig-canvas(100, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (50, 43); let r = 28
  line((c.at(0), 6), (c.at(0), 73), stroke: fig-stroke, mark: (end: ">"))
  line((12, c.at(1)), (94, c.at(1)), stroke: fig-stroke, mark: (end: ">"))
  lab((c.at(0) + 2, 70), [y-axis])
  lab((86, c.at(1) - 5), [x-axis])
  circle(c, radius: r, stroke: fig-stroke)
  let m = (c.at(0) + r * calc.cos(28deg), c.at(1) + r * calc.sin(28deg))
  circle(m, radius: 1.4, stroke: none, fill: fig-ink)
  line(c, m, stroke: fig-stroke, mark: (end: ">"))
  line(c, (m.at(0), c.at(1)), stroke: fig-stroke, mark: (end: ">"))
  line((m.at(0), c.at(1)), m, stroke: dashy)
  lab((c.at(0) + 5, c.at(1) + 6), [$arrow(bold(R))$])
  lab((c.at(0) + 8, c.at(1) - 6), [$arrow(bold(x))$])
  lab((m.at(0) + 2, m.at(1) + 2), [$m$])
})

// ---------------------------------------------------------------------------
// Fig. 20-16 (p.348) 两个相似直角三角形：R⃗ 与 x⃗；F⃗ 与 F⃗_x。
// ---------------------------------------------------------------------------
#let fig-20-16() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 左三角形（R 与 x）
  let o = (14, 10); let a = (46, 40); let bpt = (46, 10)
  line(o, a, stroke: fig-stroke, mark: (end: ">"))
  line(o, bpt, stroke: fig-stroke, mark: (end: ">"))
  line(bpt, a, stroke: dashy)
  lab((o.at(0) + 13, o.at(1) + 12), [$arrow(bold(R))$])
  lab((o.at(0) + 12, o.at(1) - 5), [$arrow(bold(x))$])
  // 右三角形（F 与 F_x，方向相反）
  let o2 = (88, 42); let a2 = (56, 12); let b2 = (56, 42)
  line(o2, a2, stroke: fig-stroke, mark: (end: ">"))
  line(o2, b2, stroke: fig-stroke, mark: (end: ">"))
  line(b2, a2, stroke: dashy)
  lab((o2.at(0) - 16, o2.at(1) - 12), [$arrow(bold(F))$])
  lab((o2.at(0) - 15, o2.at(1) + 4), [$arrow(bold(F))_x$])
  lab((54, 4), [$arrow(bold(F)) = -(m 4 pi^2 / T^2) arrow(bold(R))$])
})

// ---------------------------------------------------------------------------
// Fig. 20-17 (p.349) 圆、x/y 轴、圆周点 P、x 轴点 N、R⃗ 与 x⃗。
// ---------------------------------------------------------------------------
#let fig-20-17() = fig-canvas(100, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (50, 44); let r = 28
  line((c.at(0), 8), (c.at(0), 74), stroke: fig-stroke, mark: (end: ">"))
  line((12, c.at(1)), (94, c.at(1)), stroke: fig-stroke, mark: (end: ">"))
  lab((c.at(0) - 3, 72), [y])
  lab((91, c.at(1) - 4), [x])
  circle(c, radius: r, stroke: fig-stroke)
  let p = (c.at(0) + 18, c.at(1) + 22)
  let n = (p.at(0), c.at(1))
  circle(p, radius: 1.4, stroke: none, fill: fig-ink)
  circle(n, radius: 1.4, stroke: none, fill: fig-ink)
  line(c, p, stroke: fig-stroke, mark: (end: ">"))
  line(c, n, stroke: fig-stroke, mark: (end: ">"))
  line(n, p, stroke: fig-stroke)
  lab((p.at(0) + 2, p.at(1) + 1), [P])
  lab((n.at(0) + 2, n.at(1) - 5), [N])
  lab((c.at(0) + 4, c.at(1) + 10), [$arrow(bold(R))$])
  lab((c.at(0) + 7, c.at(1) - 6), [$arrow(bold(x))$])
})

// ---------------------------------------------------------------------------
// Fig. 20-18 (p.349) 单摆：vertical 虚线、绳长 l、摆球 m、equilibrium position 弧。
// ---------------------------------------------------------------------------
#let fig-20-18() = fig-canvas(100, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let piv = (55, 70)
  line(piv, (55, 14), stroke: dashy)
  lab((50, 40), [vertical])
  let b = (72, 20)
  line(piv, b, stroke: fig-stroke)
  circle(b, radius: 2.2, stroke: fig-stroke, fill: fig-ink)
  lab((b.at(0) + 2, b.at(1) - 2), [$m$])
  lab((63, 44), [$l$])
  // equilibrium position：以悬点为圆心、摆长为半径的底部虚线弧
  arc-c(piv, 51, 258deg, 282deg, stroke: dashy)
  lab((18, 14), [equilibrium])
  lab((26, 9), [position])
})

// ---------------------------------------------------------------------------
// Fig. 20-19 (p.350) 单摆小位移：s⃗ 实际位移、d⃗ 水平分量、vertical、equilibrium。
// ---------------------------------------------------------------------------
#let fig-20-19() = fig-canvas(100, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let piv = (55, 70)
  line(piv, (55, 14), stroke: dashy)
  lab((50, 40), [vertical])
  let eq = (55, 20); let b = (74, 22)
  line(piv, b, stroke: fig-stroke)
  circle(b, radius: 2, stroke: fig-stroke, fill: fig-ink)
  lab((b.at(0) + 2, b.at(1) - 1), [$m$])
  lab((64, 45), [$l$])
  arc-c(piv, 50, 258deg, 282deg, stroke: dashy)
  lab((14, 12), [equilibrium position])
  // 水平分量 d（虚线）与实际位移 s（沿弦）
  line(eq, b, stroke: dashy)
  line(eq, b, stroke: fig-stroke, mark: (end: ">"))
  lab((62, 16), [$arrow(bold(d))$])
  lab((60, 24), [$arrow(bold(s))$])
})

// ---------------------------------------------------------------------------
// Fig. 20-20 (p.350) 两相似直角三角形：重力分解与绳长—水平位移三角形。
// ---------------------------------------------------------------------------
#let fig-20-20() = fig-canvas(100, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 左三角形：mg 分解
  let t = (34, 66); let b = (34, 20); let bob = (46, 24)
  line(t, bob, stroke: dashy)
  line(bob, b, stroke: dashy)
  line(bob, (bob.at(0), bob.at(1) - 22), stroke: fig-stroke, mark: (end: ">"))
  lab((bob.at(0) + 2, 30), [$m arrow(bold(g))$])
  line(bob, (bob.at(0) - 12, bob.at(1) - 3), stroke: fig-stroke, mark: (end: ">"))
  lab((bob.at(0) - 20, 30), [$arrow(bold(F))_s$])
  // 右三角形：绳长 l、水平 d、vertical
  let p = (78, 66); let foot = (78, 20); let mb = (92, 24)
  line(p, foot, stroke: dashy)
  line(p, mb, stroke: fig-stroke)
  line(foot, mb, stroke: fig-stroke)
  line((foot.at(0), foot.at(1)), (foot.at(0) + 3, foot.at(1)), (foot.at(0) + 3, foot.at(1) + 3), stroke: fig-thin-stroke)
  lab((83, 46), [$l$])
  lab((82, 16), [$d$])
  lab((72, 44), [vertical])
})

// ---------------------------------------------------------------------------
// Fig. 20-22 (p.353) 北极傅科摆：地球、摆动平面虚线、自转箭头。
// ---------------------------------------------------------------------------
#let fig-20-22() = fig-canvas(100, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (50, 44); let r = 28
  circle(c, radius: r, stroke: fig-stroke)
  // 经纬线示意
  for f in (0.45, 0.78) {
    circle(c, radius: r * f, stroke: fig-thin-stroke)
  }
  line((c.at(0) - r, c.at(1)), (c.at(0) + r, c.at(1)), stroke: fig-thin-stroke)
  line((c.at(0), c.at(1) - r), (c.at(0), c.at(1) + r), stroke: fig-thin-stroke)
  // 摆：悬点在上方，绳实线 + 虚线两位置
  let piv = (50, 90)
  line(piv, (44, 70), stroke: fig-stroke)
  line(piv, (56, 70), stroke: dashy)
  circle((44, 70), radius: 1.4, stroke: none, fill: fig-ink)
  // 摆动平面虚线穿过球体
  line((40, 62), (60, 24), stroke: dashy)
  // 自转箭头
  arc-c(c, r + 6, 200deg, 330deg, stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 20-23 (p.355, For Problem 33) 冰块 puck 与四根弹簧、销 A/B、位移 d。
// ---------------------------------------------------------------------------
#let fig-20-23() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((6, 6), (94, 40), stroke: fig-stroke, fill: none)
  let wl = 14; let wr = 86
  line((wl, 10), (wl, 36), stroke: fig-stroke)
  line((wr, 10), (wr, 36), stroke: fig-stroke)
  for yy in range(11, 37, step: 4) {
    line((wl, yy), (wl - 2.5, yy - 2), stroke: fig-thin-stroke)
    line((wr, yy), (wr + 2.5, yy - 2), stroke: fig-thin-stroke)
  }
  let zig(x0, x1, y) = {
    let pts = (); for i in range(0, 13) {
      let xx = x0 + (x1 - x0) * i / 12
      pts = pts + ((xx, y + if calc.odd(i) { 2 } else { -2 }),)
    }
    line((x0, y), ..pts, (x1, y), stroke: fig-stroke)
  }
  zig(wl, 42, 30); zig(wl, 42, 18)
  zig(60, wr, 30); zig(60, wr, 18)
  rect((42, 14), (60, 34), stroke: fig-stroke, fill: white)
  // 销 A、B
  line((36, 14), (36, 20), stroke: fig-stroke)
  line((66, 14), (66, 20), stroke: fig-stroke)
  lab((34, 8), [A])
  lab((64, 8), [B])
  line((44, 5), (54, 5), stroke: fig-stroke, mark: (end: ">"))
  lab((47, 1), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 20-24 (p.356, For Problem 36) 旋转平台、观察者 J、桌旁 H′/I′、参考线。
// ---------------------------------------------------------------------------
#let fig-20-24() = fig-canvas(100, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 外框
  rect((4, 4), (96, 92), stroke: fig-stroke, fill: none)
  // 旋转平台（椭圆）
  circle((50, 22), radius: (42, 9), stroke: fig-stroke)
  circle((50, 22), radius: (34, 6), stroke: fig-thin-stroke)
  lab((34, 14), [ROTATING PLATFORM])
  arc-c((50, 22), (42, 9), 200deg, 230deg, stroke: fig-thin-stroke, mark: (end: ">"))
  arc-c((50, 22), (42, 9), 310deg, 340deg, stroke: fig-thin-stroke, mark: (end: ">"))
  // 地面参考线 A-C、B-D（虚线）
  line((6, 40), (94, 40), stroke: dashy)
  lab((6, 43), [C]); lab((90, 43), [A])
  line((50, 16), (50, 88), stroke: dashy)
  lab((48, 6), [D])
  // 桌面（椭圆）与圆周点 A′B′C′D′
  circle((50, 46), radius: (30, 6), stroke: fig-stroke)
  circle((50, 46), radius: (22, 4), stroke: dashy)
  for (p, t) in (((72, 46), [A′]), ((28, 46), [C′]), ((50, 50), [B′]), ((50, 42), [D′])) {
    circle(p, radius: 1.2, stroke: none, fill: fig-ink)
    lab((p.at(0) + 1, p.at(1) + 2), t)
  }
  // 两人 H′（右）、I′（左）简笔
  circle((80, 58), radius: 3, stroke: fig-stroke, fill: white)
  line((80, 55), (80, 46), stroke: fig-stroke)
  line((80, 53), (70, 49), stroke: fig-stroke)
  lab((84, 60), [H′])
  circle((20, 58), radius: 3, stroke: fig-stroke, fill: white)
  line((20, 55), (20, 46), stroke: fig-stroke)
  line((20, 53), (30, 49), stroke: fig-stroke)
  lab((12, 60), [I′])
  // 上方观察者 J（在子板上）
  line((34, 74), (66, 74), stroke: fig-stroke)
  circle((50, 84), radius: 4, stroke: fig-stroke, fill: white)
  line((50, 80), (50, 74), stroke: fig-stroke)
  line((50, 68), (50, 74), stroke: fig-stroke)
  lab((56, 86), [J])
})
