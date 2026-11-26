// Ch.17 (Interference) CeTZ 线条图 —— 扫描页 p.283–p.294。
// 线条图／示意图／坐标图一律矢量重绘；照片另存 fig17-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；本文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

#let arcpts(cx, cy, r, a0, a1, n: 16) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts = pts + ((cx + r * calc.cos(a), cy + r * calc.sin(a)),)
  }
  pts
}

// 弹簧上的脉冲：左四分之一椭圆（半宽 L）+ 右四分之一椭圆（半宽 R），高 h（h<0 为倒置）；
// 右侧以竖直台阶落回基线（扫描 p.283 实测的不对称形状）。返回点列（含两端基线点）。
#let bump(cx, y0, L, R, h, n: 14) = {
  let pts = ()
  for i in range(0, n + 1) {
    let t = i / n
    let x = -L * (1 - t)
    pts = pts + ((cx + x, y0 + h * calc.sqrt(calc.max(0, 1 - calc.pow(x / L, 2)))),)
  }
  for i in range(1, n + 1) {
    let t = i / n
    let x = R * t
    pts = pts + ((cx + x, y0 + h * calc.sqrt(calc.max(0, 1 - calc.pow(x / R, 2)))),)
  }
  pts
}

// ---------------------------------------------------------------------------
// Fig. 17-1 (p.283) 弹簧上两脉冲 b、a 朝反射端传播，间距 λ；脉冲处虚线。
// ---------------------------------------------------------------------------
#let fig-17-1() = fig-canvas(100, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.283 实测的 x 位置（图框宽 100）：b 虚线 11.9，a 虚线 54.2，反射端 88.1–92.4
  line((1.4, 16), (88.1, 16), stroke: fig-stroke)
  line(..bump(11.9, 16, 7.6, 5.4, 5.9), stroke: fig-stroke)
  line(..bump(54.2, 16, 6.8, 5.9, 5.9), stroke: fig-stroke)
  for cx in (11.9, 54.2) { line((cx, 8), (cx, 27), stroke: dashy) }
  line((16.1, 20), (22.0, 20), stroke: fig-stroke, mark: (end: ">"))
  line((59.7, 20), (65.8, 20), stroke: fig-stroke, mark: (end: ">"))
  line((11.9, 29), (54.2, 29), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((32.7, 31), [$lambda$])
  lab((12.2, 30.5), [$b$])
  lab((54.2, 30.5), [$a$])
  rect((88.1, 7), (92.4, 30), fill: fig-ink, stroke: none)
  lab((87.3, 3), [reflecting end \ (tied down)])
})

// ---------------------------------------------------------------------------
// Fig. 17-2 (p.283) 反射脉冲 a 倒置向左，入射脉冲 b、第三脉冲 c 向右，间距 λ，中点 P。
// ---------------------------------------------------------------------------
#let fig-17-2() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.283 实测：c 虚线 16.3，b 虚线 57.1，a 虚线 75.4，反射端 88.1–92.4
  line((7.1, 20), (88.1, 20), stroke: fig-stroke)
  line(..bump(16.3, 20, 9.2, 4.6, 6.3), stroke: fig-stroke)
  line(..bump(57.1, 20, 8.0, 5.3, 6.3), stroke: fig-stroke)
  line(..bump(75.4, 20, 9.7, 7.6, -5.4), stroke: fig-stroke)
  for cx in (16.3, 57.1, 75.4) { line((cx, 12), (cx, 31), stroke: dashy) }
  lab((15.6, 33), [$c$])
  lab((56.8, 33), [$b$])
  lab((76.0, 10), [$a$])
  line((16.3, 32), (57.1, 32), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((33.9, 34), [$lambda$])
  line((18.6, 24), (25.4, 24), stroke: fig-stroke, mark: (end: ">"))
  line((61.0, 24), (67.0, 24), stroke: fig-stroke, mark: (end: ">"))
  line((74.9, 14), (68.1, 14), stroke: fig-stroke, mark: (end: ">"))
  lab((67.0, 26), [$P$])
  circle((66.6, 20), radius: 0.7, stroke: none, fill: fig-ink)
  rect((88.1, 11), (92.4, 34), fill: fig-ink, stroke: none)
})

// ---------------------------------------------------------------------------
// Fig. 17-3 (p.283) 脉冲 a、b 在 P 点相遇叠加；标 c、λ、b、λ/2、P、a。
// ---------------------------------------------------------------------------
#let fig-17-3() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.283 实测：c 虚线 26.8，b/a 在同一虚线 x=68.1 处叠加（S 形实线 + 两段虚线圆弧），反射端 89.7–93.8
  line((9.3, 20), (59.6, 20), stroke: fig-stroke)
  line(..bump(26.8, 20, 7.1, 4.4, 6.6), stroke: fig-stroke)
  line((26.8, 12), (26.8, 31), stroke: dashy)
  lab((26.8, 33), [$c$])
  // b、a 叠加：上凸分量与倒置分量（虚线圆弧）分居虚线两侧，其和为过 P 的 S 形实线
  line((60.02, 20.0), (61.21, 21.58), (62.79, 23.8), (64.38, 24.75), (65.57, 24.44), (67.15, 21.82), (68.1, 20.24), (69.53, 17.86), (71.11, 15.88), (73.09, 14.93), (75.07, 16.28), (76.65, 20.0), stroke: fig-stroke)
  line((76.6, 20), (89.7, 20), stroke: fig-stroke)
  line(..arcpts(68.1, 20, 6.8, 28, 152), stroke: dashy)
  line(..arcpts(68.1, 20, 6.1, 200, 335), stroke: dashy)
  line((68.1, 12), (68.1, 31), stroke: dashy)
  lab((68.1, 33), [$b$])
  lab((68.1, 9), [$a$])
  lab((76.6, 24.9), [$P$])
  line((74.8, 24.0), (68.7, 20.6), stroke: fig-thin-stroke, mark: (end: ">"))
  line((26.8, 32), (68.1, 32), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((46.8, 34), [$lambda$])
  line((68.1, 35), (89.7, 35), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((79.3, 37), [$lambda / 2$])
  line((60.7, 12.5), (55.2, 12.5), stroke: fig-stroke, mark: (end: ">"))
  line((71.8, 30.3), (77.0, 30.3), stroke: fig-stroke, mark: (end: ">"))
  rect((89.7, 11), (93.8, 34), fill: fig-ink, stroke: none)
})

// ---------------------------------------------------------------------------
// Fig. 17-8 (p.285) 同心圆背景上的粗黑节线，中心虚线，两源 S₁、S₂。
// ---------------------------------------------------------------------------
// 双曲线节线场（Figs. 17-8、17-10 共用）：以两源为焦点，半焦距 cc，波长 lam（均为扫描像素），
// 画面框 [fx0,fx1]×[fy0,fy1]（y 向下），px/py 把像素换算到画布。n 条节线/侧；bold: (侧, n) 加粗。
#let nodal-field(px, py, fx0, fx1, fy0, fy1, xc, yb, cc, lam, nmax, bold: none) = {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let inside(x, y) = x >= fx0 and x <= fx1 and y >= fy0 and y <= fy1
  let clipped(pts, stroke) = {
    let seg = ()
    for q in pts {
      if inside(q.at(0), q.at(1)) { seg = seg + ((px(q.at(0)), py(q.at(1))),) }
      else {
        if seg.len() > 1 { line(..seg, stroke: stroke) }
        seg = ()
      }
    }
    if seg.len() > 1 { line(..seg, stroke: stroke) }
  }
  rect((px(fx0), py(fy1)), (px(fx1), py(fy0)), stroke: fig-thin-stroke, fill: none)
  for sx in (xc - cc, xc + cc) {
    for k in range(1, 30) {
      let rr = k * lam
      let pts = ()
      for i in range(0, 181) {
        let ang = 2 * calc.pi * i / 180
        pts = pts + ((sx + rr * calc.cos(ang), yb - rr * calc.sin(ang)),)
      }
      clipped(pts, 0.25pt + fig-ink)
    }
  }
  line((px(xc), py(fy1 - 15)), (px(xc), py(fy0 + 10)), stroke: dashy)
  line((px(fx0), py(yb)), (px(fx1), py(yb)), stroke: dashy)
  for n in range(1, nmax + 1) {
    let aa = (n - 0.5) * lam / 2
    let bb = calc.sqrt(cc * cc - aa * aa)
    for sgn in (-1, 1) {
      let pts = ()
      for i in range(-40, 261) {
        let tt = i / 40
        pts = pts + ((xc + sgn * aa * calc.cosh(tt), yb - bb * calc.sinh(tt)),)
      }
      let w = if bold != none and bold.at(0) == sgn and bold.at(1) == n { 3pt } else { 1.6pt }
      clipped(pts, w + fig-ink)
    }
  }
  circle((px(xc - cc), py(yb)), radius: 0.8, stroke: none, fill: fig-ink)
  circle((px(xc + cc), py(yb)), radius: 0.8, stroke: none, fill: fig-ink)
}

#let fig-17-8() = fig-canvas(100, 67, {
  // 按扫描 p.285 的 200 dpi 裁图坐标换算（0.16 单位/px），画面框 x∈[15,640]、y∈[15,435]（y 向下）
  nodal-field(x => (x - 15) * 0.16, y => (435 - y) * 0.16, 15, 640, 15, 435, 327, 395, 70, 29.3, 5)
})

// ---------------------------------------------------------------------------
// Fig. 17-10 (p.286) 第一条节线：S₁、S₂、P、背景同心圆、中心虚线，标 d。
// ---------------------------------------------------------------------------
#let fig-17-10() = fig-canvas(100, 77.5, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.286 的 200 dpi 裁图坐标换算（0.16 单位/px），画面框 x∈[5,625]、y∈[45,525]
  let px(x) = (x - 5) * 0.16
  let py(y) = (525 - y) * 0.16
  nodal-field(px, py, 5, 625, 45, 525, 313.5, 485, 88.5, 59, 3, bold: (1, 1))
  // P 及线段 PS1、PS2
  let P = (px(338), py(347))
  line((px(225), py(485)), P, stroke: fig-stroke)
  line((px(402), py(485)), P, stroke: fig-stroke)
  circle(P, radius: 1.0, stroke: none, fill: fig-ink)
  lab((px(362), py(335)), [$P$])
  lab((px(203), py(502)), [$S_1$])
  lab((px(433), py(503)), [$S_2$])
})

// ---------------------------------------------------------------------------
// Fig. 17-11 (p.287) 绕两源作弧、交点连成节线，标 n=1、n=2、r、r+½λ、S₁、S₂。
// ---------------------------------------------------------------------------
#let fig-17-11() = fig-canvas(80, 96, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.287 的 200 dpi 裁图坐标换算（0.15 单位/px）
  let px(x) = (x - 70) * 0.15
  let py(y) = (660 - y) * 0.15
  let q(x, y) = (px(x), py(y))
  let n1 = ((252, 630), (262, 570), (268, 480), (287, 398), (300, 320), (315, 250), (335, 175), (360, 100), (390, 20))
  let n2 = ((280, 630), (318, 535), (345, 465), (390, 392), (437, 333), (478, 275), (520, 220), (578, 152))
  // 底线与两源
  line(q(80, 630), q(395, 630), stroke: fig-stroke)
  circle(q(122, 630), radius: 0.9, stroke: none, fill: fig-ink)
  circle(q(342, 630), radius: 0.9, stroke: none, fill: fig-ink)
  lab(q(133, 651), [$S_1$])
  lab(q(352, 651), [$S_2$])
  // 自两源到 n=1 上大交点的两条细直线
  line(q(122, 630), q(287, 398), stroke: fig-stroke)
  line(q(342, 630), q(287, 398), stroke: fig-stroke)
  // 两条粗节线
  catmull(..n1.map(p => q(p.at(0), p.at(1))), tension: 0.5, stroke: 2.6pt + fig-ink)
  catmull(..n2.map(p => q(p.at(0), p.at(1))), tension: 0.5, stroke: 2.6pt + fig-ink)
  // 弧线交点处的十字
  let xs = ((262, 575), (268, 480), (287, 398), (300, 325), (318, 255), (335, 180), (362, 105), (390, 38),
            (318, 533), (348, 463), (392, 390), (438, 335), (480, 272), (520, 218), (570, 155))
  for p in xs {
    line(q(p.at(0) - 22, p.at(1) + 7), q(p.at(0) + 22, p.at(1) - 7), stroke: fig-thin-stroke)
    line(q(p.at(0) - 22, p.at(1) - 9), q(p.at(0) + 22, p.at(1) + 9), stroke: fig-thin-stroke)
  }
  circle(q(287, 398), radius: 0.7, stroke: none, fill: fig-ink)
  lab(q(300, 148), [$n = 1$])
  lab(q(565, 270), [$n = 2$])
  lab(q(160, 500), [$r + 1/2 lambda$])
  lab(q(335, 598), [$r$])
})

// ---------------------------------------------------------------------------
// Fig. 17-12 (p.287) (a) 路程差 AS₁；(b) 远处 P 时 AS₁ = d sin θ。
// ---------------------------------------------------------------------------
#let fig-17-12() = fig-canvas(100, 102, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.287 实测（0.17 单位／显示像素；光线与 d 成 56°）
  // (a)
  let s1 = (5.4, 13.8)
  let s2 = (26.0, 13.8)
  let aa = (10.5, 21.3)
  let pp = (60.5, 95.9)
  line(aa, pp, stroke: fig-thin-stroke)
  line(s2, pp, stroke: fig-thin-stroke)
  line(s1, aa, stroke: fig-stroke)
  line(aa, s2, stroke: fig-stroke)
  line(s1, s2, stroke: fig-stroke)
  circle(pp, radius: 1.2, stroke: none, fill: fig-ink)
  lab((64.1, 98.6), [$P$])
  lab((5.4, 10.5), [$S_1$])
  lab((26.4, 10.2), [$S_2$])
  lab((7.6, 25.0), [$A$])
  lab((13.6, 22.8), [1])
  lab((25.2, 17.3), [2])
  lab((14.8, 10.9), [$d$])
  lab((7.6, 48.8), [(a)])

  // (b)：P 在很远处，两光线平行
  let t1 = (52.2, 13.8)
  let t2 = (72.6, 13.8)
  let bb = (58.1, 21.3)
  line(t1, bb, stroke: fig-stroke)
  line(bb, t2, stroke: fig-stroke)
  line(t1, t2, stroke: fig-stroke)
  line(bb, (95.2, 76.0), stroke: fig-thin-stroke)
  line(t2, (95.4, 46.2), stroke: fig-thin-stroke)
  line(..arcpts(t2.at(0), t2.at(1), 8, 147.5, 180), stroke: fig-thin-stroke)
  lab((52.5, 9.9), [$S_1$])
  lab((74.1, 9.9), [$S_2$])
  lab((55.4, 24.1), [$A$])
  lab((61.5, 23.3), [1])
  lab((72.6, 17.3), [2])
  lab((63.1, 9.9), [$d$])
  lab((63.2, 15.6), [$theta$])
  lab((54.7, 48.4), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 17-13 (p.288) 远处几何：θₙ + a = 90°，sin θₙ = xₙ/L。
// ---------------------------------------------------------------------------
#let fig-17-13() = fig-canvas(62, 168, width: 57%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.288 实测（0.0977 单位／200dpi 像素；原图细长，等比绘制）
  let s1 = (10.55, 8.9)
  let cc = (21.6, 8.9)
  let s2 = (32.9, 8.9)
  let pp = (50.9, 161.7)
  let aa = (12.2, 14.5)
  line(s1, s2, stroke: fig-stroke)
  line(cc, (21.6, 164.3), stroke: dashy)
  line(s1, pp, stroke: fig-stroke)
  line(cc, pp, stroke: fig-stroke)
  line(aa, s2, stroke: fig-stroke)
  // A 处直角记号
  let u1 = (-0.255, -0.967)
  let u2 = (0.967, -0.262)
  let q1 = (aa.at(0) + 1.6 * u1.at(0), aa.at(1) + 1.6 * u1.at(1))
  let q2 = (q1.at(0) + 1.6 * u2.at(0), q1.at(1) + 1.6 * u2.at(1))
  let q3 = (aa.at(0) + 1.6 * u2.at(0), aa.at(1) + 1.6 * u2.at(1))
  line(q1, q2, q3, stroke: fig-thin-stroke)
  lab((9.8, 14.5), [$A$])
  // x_n：由中心线至 P 的水平线
  line((21.4, 161.7), pp, stroke: fig-stroke)
  lab((36.3, 163.5), [$x_n$])
  circle(pp, radius: 0.9, stroke: none, fill: fig-ink)
  lab((52.8, 161.7), [$P$])
  lab((37.8, 86.8), [$L$])
  content((19.3, 98.3), angle: 90deg, text(size: fig-font-size)[center line])
  // θn'：两线之间的短弧（y = 26.4）
  line((21.6, 26.4), (24.96, 26.4), stroke: fig-thin-stroke)
  lab((23.4, 28.5), [$theta_n'$])
  // a：C 处弧；θn：S2 处弧
  line(..arcpts(cc.at(0), cc.at(1), 3.8, 0, 79, n: 12), stroke: fig-thin-stroke)
  lab((25.5, 7.1), [$a$])
  line(..arcpts(s2.at(0), s2.at(1), 3.9, 165, 180, n: 8), stroke: fig-thin-stroke)
  line((29.0, 12.0), (26.7, 10.0), stroke: fig-thin-stroke)
  lab((29.6, 13.7), [$theta_n$])
  // d 标注
  line((10.55, 3.6), (32.9, 3.6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((10.55, 8.0), (10.55, 3.0), stroke: fig-thin-stroke)
  line((32.9, 8.0), (32.9, 3.0), stroke: fig-thin-stroke)
  lab((21.6, 3.6), box(fill: white, inset: 1pt)[$d$])
  lab((8.8, 8.1), [$S_1$])
  lab((35.5, 8.1), [$S_2$])
  lab((21.6, 6.6), [$C$])
})

// ---------------------------------------------------------------------------
// Fig. 17-14 (p.289) 两源不同相：S₂ 延迟，对应波峰半径差 l = r₁ − r₂ = pλ。
// ---------------------------------------------------------------------------
#let fig-17-14() = fig-canvas(100, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.289 实测（0.1597 单位／200dpi 像素）：S1 (35.5, 9.3)，S2 (63.9, 9.3)；
  // 原图为灰底白圈（背景波峰）+ 粗黑圈 r1（S1）、实线 r2 与虚线（S2），底边 y=0 处裁切。
  let H = 36
  let s1 = (35.5, 9.3)
  let s2 = (63.9, 9.3)
  let ring(c, r, stroke) = {
    let seg = ()
    for i in range(0, 361) {
      let ang = i * 1deg
      let x = c.at(0) + r * calc.cos(ang)
      let y = c.at(1) + r * calc.sin(ang)
      if x >= 0 and x <= 100 and y >= 0 and y <= H { seg = seg + ((x, y),) }
      else {
        if seg.len() > 1 { line(..seg, stroke: stroke) }
        seg = ()
      }
    }
    if seg.len() > 1 { line(..seg, stroke: stroke) }
  }
  // 背景波峰圈（细线）
  for k in (1, 3, 4) { ring(s1, 10.25 * k, fig-thin-stroke) }
  for k in (1, 3, 4) { ring(s2, 10.25 * k - 4.5, fig-thin-stroke) }
  // 粗圈：S1 半径 r1 = 20.2；S2 实线半径 r2 = 15.7，虚线半径 18.3
  ring(s1, 20.2, 1.6pt + fig-ink)
  ring(s2, 15.7, 1.6pt + fig-ink)
  ring(s2, 18.3, (paint: fig-ink, dash: "dashed", thickness: 1.6pt))

  line(s1, (35.5, 29.2), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((34.7, 16.1), [$r_1$])
  line((64.8, 14.2), (67.1, 27.4), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((65.8, 19.3), [$r_1$])
  line(s2, (66.4, 13.0), stroke: fig-thin-stroke)
  line((72.8, 15.8), (77.6, 18.4), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((70.5, 13.3), [$r_2$])
  // λ 标记
  line((23.0, 23.2), (29.1, 17.1), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((25.6, 19.3), [$lambda$])
  line((55.6, 21.2), (60.7, 14.9), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((57.5, 17.4), [$lambda$])
  // l = pλ
  line((73.7, 7.7), (79.2, 7.3), stroke: fig-thin-stroke, mark: (end: ">"))
  line((86.5, 6.2), (82.0, 6.5), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((88.8, 9.3), [$l = p lambda$])
  circle(s1, radius: 0.9, stroke: none, fill: fig-ink)
  circle(s2, radius: 0.9, stroke: none, fill: fig-ink)
  lab((31.4, 5.3), [$S_1$])
  lab((64.9, 5.3), [$S_2$])
})

// ---------------------------------------------------------------------------
// Fig. 17-18 (p.291) 白点行（同相双波峰）、黑点行（延迟后）、S₂ 虚线圆。
// ---------------------------------------------------------------------------
#let fig-17-18() = fig-canvas(100, 78, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.291 实测（0.1704 单位／显示像素，灰底框 100 × 77）：
  // S1 (35.8, 6.0)、S2 (65.1, 6.0)，两源相距 3λ，λ ≈ 9.8；S2 的延迟波圈半径小 pλ（p = 1/3）。
  let H = 77
  let s1 = (35.8, 6.0)
  let s2 = (65.1, 6.0)
  let lam = 9.77
  let ring(c, r, stroke) = {
    let seg = ()
    for i in range(0, 361) {
      let ang = i * 1deg
      let x = c.at(0) + r * calc.cos(ang)
      let y = c.at(1) + r * calc.sin(ang)
      if x >= 0 and x <= 100 and y >= 0 and y <= H { seg = seg + ((x, y),) }
      else {
        if seg.len() > 1 { line(..seg, stroke: stroke) }
        seg = ()
      }
    }
    if seg.len() > 1 { line(..seg, stroke: stroke) }
  }
  for k in range(1, 8) {
    ring(s1, lam * k, fig-thin-stroke)
    ring(s2, lam * k, fig-thin-stroke)
    ring(s2, lam * k - lam / 3, (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
  }
  // 白点（同相的双峰线）与黑点（S2 延迟后的双峰线）
  for yy in (72.8, 62.9, 52.8, 42.4, 31.5, 19.1) {
    circle((50.6, yy), radius: 1.0, stroke: fig-stroke, fill: white)
  }
  for pt in ((59.5, 70.2), (58.7, 60.3), (57.3, 50.3), (55.9, 39.9), (54.5, 28.8), (53.0, 15.3)) {
    circle(pt, radius: 1.0, stroke: none, fill: fig-ink)
  }
  circle(s1, radius: 1.0, stroke: none, fill: fig-ink)
  circle(s2, radius: 1.0, stroke: none, fill: fig-ink)
  lab((32.4, 2.8), [$S_1$])
  lab((68.5, 2.8), [$S_2$])
})

// ---------------------------------------------------------------------------
// Fig. 17-19 (p.292, For Problem 1) 弹簧上单个脉冲波形，空心箭头示传播方向。
// ---------------------------------------------------------------------------
#let fig-17-19() = fig-canvas(100, 33, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.292 的 200 dpi 裁图坐标换算（0.1618 单位/px）
  let px(x) = (x - 22) * 0.1618
  let py(y) = (210 - y) * 0.1618
  let q(x, y) = (px(x), py(y))
  rect(q(22, 205), q(640, 8), stroke: fig-stroke, fill: none)
  // 脉冲：左平、缓缓下凹、陡升成略冲出基线的上凸、右平
  catmull(q(40, 105), q(170, 105), q(215, 125), q(260, 145), q(310, 150), q(355, 135), q(385, 108), q(420, 92), q(445, 100), q(470, 106), q(615, 105), tension: 0.5, stroke: 2.2pt + fig-ink)
  // 空心粗箭头（向右）
  line(q(300, 42), q(375, 42), q(375, 28), q(415, 50), q(375, 75), q(375, 60), q(300, 60), close: true, stroke: fig-stroke, fill: white)
})

// ---------------------------------------------------------------------------
// Fig. 17-20 (p.292, For Problem 4) 两组同心圆，标 S₁、S₂、A、B、C。
// ---------------------------------------------------------------------------
#let fig-17-20() = fig-canvas(91, 63, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.292 的 200 dpi 裁图坐标换算（0.15 单位/px），图框 x∈[22,625]、y∈[8,425]（y 向下）
  let px(x) = (x - 22) * 0.15
  let py(y) = (425 - y) * 0.15
  let inside(x, y) = x >= 22 and x <= 625 and y >= 8 and y <= 425
  rect((px(22), py(425)), (px(625), py(8)), stroke: fig-stroke, fill: none)
  let s1 = (253, 215)
  let s2 = (400, 215)
  for s in (s1, s2) {
    for r in (62, 128, 194, 260, 326) {
      let seg = ()
      for i in range(0, 361) {
        let ang = calc.pi * i / 180
        let x = s.at(0) + r * calc.cos(ang)
        let y = s.at(1) - r * calc.sin(ang)
        if inside(x, y) { seg = seg + ((px(x), py(y)),) }
        else {
          if seg.len() > 1 { line(..seg, stroke: fig-stroke) }
          seg = ()
        }
      }
      if seg.len() > 1 { line(..seg, stroke: fig-stroke) }
    }
  }
  for pt in ((253, 215), (400, 215), (328, 104), (298, 127), (393, 113)) {
    circle((px(pt.at(0)), py(pt.at(1))), radius: 1.0, stroke: none, fill: fig-ink)
  }
  lab((px(237), py(203)), [$S_1$])
  lab((px(414), py(205)), [$S_2$])
  lab((px(328), py(80)), [$A$])
  lab((px(278), py(125)), [$B$])
  lab((px(414), py(123)), [$C$])
})

// ---------------------------------------------------------------------------
// Fig. 17-22 (p.293, For Problem 19) 两直角三角形，标 γ、α、β、30°、l、d、L。
// ---------------------------------------------------------------------------
#let fig-17-22() = fig-canvas(88, 124, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.293 的 200 dpi 页面坐标换算（0.14 单位/px）；图框 x∈[260,884]、y∈[1090,1975]
  let px(x) = (x - 260) * 0.14
  let py(y) = (1975 - y) * 0.14
  let q(x, y) = (px(x), py(y))
  let yb = 1912
  let apex = (840, 1136)
  let xs = (305, 395, 487)
  rect(q(260, 1975), q(884, 1090), stroke: fig-stroke, fill: none)
  // 顶点竖虚线（到底线）与底线：d 段粗实线，向右为虚线
  line(q(840, 1100), q(840, yb), stroke: dashy)
  line(q(305, yb), q(487, yb), stroke: 2.4pt + fig-ink)
  line(q(487, yb), q(840, yb), stroke: dashy)
  line(q(828, yb - 12), q(840, yb - 12), q(840, yb), stroke: fig-thin-stroke)
  // 三条斜线（中间为粗线 L）
  line(q(305, yb), q(apex.at(0), apex.at(1)), stroke: fig-stroke)
  line(q(395, yb), q(apex.at(0), apex.at(1)), stroke: 2.4pt + fig-ink)
  line(q(487, yb), q(apex.at(0), apex.at(1)), stroke: fig-stroke)
  // 三底点：向上短竖线与直角小方块
  for x in xs {
    line(q(x, yb - 52), q(x, yb), stroke: fig-thin-stroke)
    line(q(x - 16, yb), q(x - 16, yb - 12), q(x, yb - 12), stroke: fig-thin-stroke)
  }
  // γ、α、β 夹角弧（竖直线与各斜线）
  let ang = x => calc.atan2(apex.at(1) - yb, apex.at(0) - x)  // 以 y 向下取负值，仅用于弧起点
  let lean(x) = calc.atan((apex.at(0) - x) / (yb - apex.at(1)))
  for (x, lb, dx) in ((305, $gamma$, 25), (395, $alpha$, 22), (487, $beta$, 20)) {
    let a = 90 - lean(x) / 1deg
    let rr = 35
    let pts = ()
    for i in range(0, 13) {
      let aa = (a + (90 - a) * i / 12) * 1deg
      pts = pts + ((px(x + rr * calc.cos(aa)), py(yb - rr * calc.sin(aa))),)
    }
    line(..pts, stroke: fig-thin-stroke)
    lab(q(x + dx, yb - 52), lb)
  }
  // 30° 弧（顶点处，竖虚线与粗线 L 之间）与标注
  let a30 = 90 + lean(395) / 1deg
  let pts = ()
  for i in range(0, 13) {
    let aa = (-90 - (lean(395) / 1deg) * i / 12) * 1deg
    pts = pts + ((px(apex.at(0) + 130 * calc.cos(aa)), py(apex.at(1) - 130 * calc.sin(aa))),)
  }
  line(..pts, stroke: fig-thin-stroke)
  content(q(800, 1280), text(size: fig-font-size)[$30 degree$])
  // L 沿粗线标注，d 双向尺寸线
  content(q(536, 1676), angle: 60deg, text(size: fig-font-size)[$L$])
  line(q(305, yb + 33), q(487, yb + 33), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(396, yb + 33), box(fill: white, inset: 1pt)[$d$])
})

// ---------------------------------------------------------------------------
// Fig. 17-23 (p.294, For Problem 26) 射电天文两天线、相位调节器、放大器。
// ---------------------------------------------------------------------------
#let fig-17-23() = fig-canvas(93, 93, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.294 的 200 dpi 裁图坐标换算（0.15 单位/px）
  let px(x) = (x - 10) * 0.15
  let py(y) = (630 - y) * 0.15
  let q(x, y) = (px(x), py(y))
  let thick = 2.2pt + fig-ink
  rect(q(10, 628), q(628, 12), stroke: fig-stroke, fill: none)
  // 水平线与 A、B
  line(q(28, 248), q(610, 248), stroke: thick)
  circle(q(135, 248), radius: 0.8, stroke: none, fill: fig-ink)
  circle(q(515, 248), radius: 0.8, stroke: none, fill: fig-ink)
  lab(q(157, 232), [$A$])
  lab(q(535, 232), [$B$])
  // 向上的斜线（A、B 各一条，平行）与 A 处竖直线，θ 弧
  line(q(135, 248), q(80, 60), stroke: fig-stroke)
  line(q(515, 248), q(460, 58), stroke: fig-stroke)
  line(q(135, 248), q(140, 58), stroke: fig-stroke)
  let pts = ()
  for i in range(0, 13) {
    let aa = (90 + 16.1 * i / 12) * 1deg
    pts = pts + ((px(135 + 153 * calc.cos(aa)), py(248 - 153 * calc.sin(aa))),)
  }
  line(..pts, stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(113, 72), [$theta$])
  // A 下方：线 -> 相位调节器 -> 折向右 -> C | 放大器 | D -> 向上接 B
  line(q(135, 248), q(135, 378), stroke: thick)
  rect(q(113, 440), q(158, 378), stroke: fig-stroke, fill: white)
  line(q(135, 440), q(135, 538), q(268, 538), stroke: thick)
  rect(q(268, 570), q(375, 508), stroke: fig-stroke, fill: white)
  line(q(375, 538), q(515, 538), q(515, 248), stroke: thick)
  content(q(215, 405), text(size: fig-font-size, weight: "bold")[phase \ adjuster])
  lab(q(250, 497), [$C$])
  lab(q(392, 497), [$D$])
  content(q(320, 592), text(size: fig-font-size, weight: "bold")[amplifier])
})
