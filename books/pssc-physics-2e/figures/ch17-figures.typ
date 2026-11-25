// Ch.17 (Interference) CeTZ 线条图 —— 扫描页 p.283–p.294。
// 线条图／示意图／坐标图一律矢量重绘；照片另存 fig17-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；本文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// ---------------------------------------------------------------------------
// Fig. 17-1 (p.283) 弹簧上两脉冲 b、a 朝反射端传播，间距 λ；脉冲处虚线。
// ---------------------------------------------------------------------------
#let fig-17-1() = fig-canvas(100, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((8, 16), (90, 16), stroke: fig-stroke)
  for cx in (28, 62) {
    arc((cx, 16), radius: 5.5, start: 0deg, stop: 180deg, stroke: fig-stroke)
    line((cx, 8), (cx, 27), stroke: dashy)
  }
  line((38, 20), (48, 20), stroke: fig-stroke, mark: (end: ">"))
  line((72, 20), (82, 20), stroke: fig-stroke, mark: (end: ">"))
  line((28, 29), (62, 29), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((45, 31), [$lambda$])
  lab((25, 26), [$b$])
  lab((59, 26), [$a$])
  rect((88, 7), (91, 30), fill: fig-ink, stroke: none)
  lab((78, 3), [reflecting end \ (tied down)])
})

// ---------------------------------------------------------------------------
// Fig. 17-2 (p.283) 反射脉冲 a 倒置向左，入射脉冲 b、第三脉冲 c 向右，间距 λ，中点 P。
// ---------------------------------------------------------------------------
#let fig-17-2() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((8, 20), (92, 20), stroke: fig-stroke)
  for cx in (20, 58) {
    arc((cx, 20), radius: 5.5, start: 0deg, stop: 180deg, stroke: fig-stroke)
    line((cx, 12), (cx, 31), stroke: dashy)
  }
  arc((80, 20), radius: 5.5, start: 180deg, stop: 360deg, stroke: dashy)
  line((80, 12), (80, 31), stroke: dashy)
  lab((17, 28), [$c$])
  lab((55, 28), [$b$])
  lab((78, 11), [$a$])
  line((20, 32), (58, 32), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((39, 34), [$lambda$])
  line((28, 23), (38, 23), stroke: fig-stroke, mark: (end: ">"))
  line((66, 23), (74, 23), stroke: fig-stroke, mark: (end: ">"))
  line((80, 14), (72, 14), stroke: fig-stroke, mark: (end: ">"))
  lab((70, 25), [$P$])
  rect((90, 11), (93, 34), fill: fig-ink, stroke: none)
})

// ---------------------------------------------------------------------------
// Fig. 17-3 (p.283) 脉冲 a、b 在 P 点相遇叠加；标 c、λ、b、λ/2、P、a。
// ---------------------------------------------------------------------------
#let fig-17-3() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((8, 20), (92, 20), stroke: fig-stroke)
  arc((22, 20), radius: 5.5, start: 0deg, stop: 180deg, stroke: fig-stroke)
  line((22, 12), (22, 31), stroke: dashy)
  lab((19, 28), [$c$])
  arc((68, 20), radius: 5.5, start: 0deg, stop: 180deg, stroke: fig-stroke)
  arc((68, 20), radius: 5.5, start: 180deg, stop: 360deg, stroke: dashy)
  line((68, 12), (68, 31), stroke: dashy)
  lab((65, 28), [$b$])
  lab((65, 11), [$a$])
  lab((76, 22), [$P$])
  line((22, 32), (68, 32), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((45, 34), [$lambda$])
  line((68, 35), (90, 35), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((79, 37), [$lambda / 2$])
  line((60, 16), (52, 16), stroke: fig-stroke, mark: (end: ">"))
  rect((90, 11), (93, 34), fill: fig-ink, stroke: none)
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
#let fig-17-12() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let s1 = (10, 8)
  let s2 = (28, 8)
  let aa = (13, 20)
  let pp = (56, 45)
  line((7, 8), (33, 8), stroke: dashy)
  line(s1, pp, stroke: fig-thin-stroke)
  line(s2, pp, stroke: fig-thin-stroke)
  line(aa, pp, stroke: fig-thin-stroke)
  line(s1, aa, stroke: fig-stroke)
  arc(aa, radius: 4, start: 0deg, stop: 62deg, stroke: fig-thin-stroke)
  arc(aa, radius: 5.5, start: -62deg, stop: 0deg, stroke: fig-thin-stroke)
  circle((54, 43), radius: 1.3, stroke: none, fill: fig-ink)
  lab((53, 47), [$P$])
  lab((7, 10), [$S_1$])
  lab((26, 10), [$S_2$])
  lab((9, 22), [$A$])
  lab((17, 18), [1])
  lab((21, 12), [2])
  line((10, 5), (28, 5), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((17, 2), [$d$])
  lab((17, 30), [(a)])

  let t1 = (60, 8)
  let t2 = (78, 8)
  let bb = (63, 20)
  line((57, 8), (81, 8), stroke: dashy)
  line(t1, bb, stroke: fig-stroke)
  line(bb, (94, 40), stroke: fig-thin-stroke)
  line(t2, (97, 30), stroke: fig-thin-stroke)
  arc(bb, radius: 4, start: 0deg, stop: 62deg, stroke: fig-thin-stroke)
  arc(bb, radius: 5.5, start: -62deg, stop: 0deg, stroke: fig-thin-stroke)
  lab((58, 10), [$S_1$])
  lab((76, 10), [$S_2$])
  lab((60, 22), [$A$])
  lab((67, 18), [1])
  lab((71, 12), [2])
  lab((64, 10), [$theta$])
  lab((70, 30), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 17-13 (p.288) 远处几何：θₙ + a = 90°，sin θₙ = xₙ/L。
// ---------------------------------------------------------------------------
#let fig-17-13() = fig-canvas(62, 98, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let s1 = (10, 8)
  let cc = (26, 8)
  let s2 = (42, 8)
  let pp = (52, 90)
  let aa = (14, 21)
  line((6, 8), (46, 8), stroke: dashy)
  line(cc, (26, 94), stroke: dashy)
  line(s1, pp, stroke: fig-stroke)
  line(cc, pp, stroke: fig-stroke)
  line(s2, pp, stroke: fig-thin-stroke)
  line(aa, cc, stroke: fig-stroke)
  line((13, 19), (16, 20), (15, 23), stroke: fig-thin-stroke)
  lab((7, 23), [$A$])
  lab((21, 60), [center \ line])
  line((26, 94), (52, 94), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((37, 96), [$x_n$])
  lab((40, 50), [$L$])
  arc(cc, radius: 9, start: 62deg, stop: 79deg, stroke: fig-thin-stroke)
  lab((27, 21), [$theta_n$])
  arc(s2, radius: 8, start: 0deg, stop: 72deg, stroke: fig-thin-stroke)
  lab((35, 12), [$theta_n'$])
  lab((30, 11), [$a$])
  line((10, 4), (42, 4), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((24, 1), [$d$])
  lab((6, 6), [$S_1$])
  lab((24, 6), [$C$])
  lab((42, 6), [$S_2$])
  lab((54, 92), [$P$])
})

// ---------------------------------------------------------------------------
// Fig. 17-14 (p.289) 两源不同相：S₂ 延迟，对应波峰半径差 l = r₁ − r₂ = pλ。
// ---------------------------------------------------------------------------
#let fig-17-14() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let s1 = (36, 14)
  let s2 = (66, 14)
  for r in (6, 12, 18, 24, 30) {
    circle(s1, radius: r, stroke: fig-stroke)
    circle(s2, radius: r - 3, stroke: dashy)
  }
  line(s1, (36, 38), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((32, 30), [$r_1$])
  line(s2, (66, 35), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((69, 27), [$r_2$])
  line((78, 30), (92, 30), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((85, 33), [$l = p lambda$])
  circle(s1, radius: 1.3, stroke: none, fill: fig-ink)
  circle(s2, radius: 1.3, stroke: none, fill: fig-ink)
  lab((31, 9), [$S_1$])
  lab((63, 9), [$S_2$])
})

// ---------------------------------------------------------------------------
// Fig. 17-18 (p.291) 白点行（同相双波峰）、黑点行（延迟后）、S₂ 虚线圆。
// ---------------------------------------------------------------------------
#let fig-17-18() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let s1 = (42, 12)
  let s2 = (62, 12)
  for r in (5, 10, 15, 20, 25, 30, 35) {
    circle(s1, radius: r, stroke: fig-thin-stroke)
    circle(s2, radius: r, stroke: fig-thin-stroke)
  }
  circle(s2, radius: 16, stroke: dashy)
  circle(s2, radius: 24, stroke: dashy)
  for yy in (18, 23, 28, 33, 38, 43, 48) {
    let xx = 50 - (yy - 18) * 0.18
    circle((xx, yy), radius: 1.3, stroke: fig-stroke, fill: white)
  }
  for yy in (20, 26, 32, 38, 44, 50) {
    let xx = 60 + (yy - 20) * 0.22
    circle((xx, yy), radius: 1.3, stroke: none, fill: fig-ink)
  }
  circle(s1, radius: 1.3, stroke: none, fill: fig-ink)
  circle(s2, radius: 1.3, stroke: none, fill: fig-ink)
  lab((37, 8), [$S_1$])
  lab((64, 8), [$S_2$])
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
