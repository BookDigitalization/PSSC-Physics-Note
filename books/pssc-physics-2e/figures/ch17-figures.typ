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
#let fig-17-8() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let s1 = (42, 12)
  let s2 = (58, 12)
  for r in (5, 10, 15, 20, 25, 30, 35, 40) {
    circle(s1, radius: r, stroke: fig-thin-stroke)
    circle(s2, radius: r, stroke: fig-thin-stroke)
  }
  line((6, 12), (94, 12), stroke: dashy)
  line((50, 12), (50, 53), stroke: dashy)

  bezier((43, 14), (40, 26), (20, 38), (12, 52), stroke: fig-stroke)
  bezier((44, 14), (42, 26), (30, 38), (26, 52), stroke: fig-stroke)
  bezier((46, 14), (45, 26), (40, 38), (38, 52), stroke: fig-stroke)
  bezier((57, 14), (60, 26), (80, 38), (88, 52), stroke: fig-stroke)
  bezier((56, 14), (58, 26), (70, 38), (74, 52), stroke: fig-stroke)
  bezier((54, 14), (55, 26), (60, 38), (62, 52), stroke: fig-stroke)

  circle(s1, radius: 1.3, stroke: none, fill: fig-ink)
  circle(s2, radius: 1.3, stroke: none, fill: fig-ink)
  lab((35, 8), [$S_1$])
  lab((61, 8), [$S_2$])
})

// ---------------------------------------------------------------------------
// Fig. 17-10 (p.286) 第一条节线：S₁、S₂、P、背景同心圆、中心虚线，标 d。
// ---------------------------------------------------------------------------
#let fig-17-10() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let s1 = (38, 12)
  let s2 = (62, 12)
  for r in (4, 8, 12, 16, 20, 24, 28, 32) {
    circle(s1, radius: r, stroke: fig-thin-stroke)
    circle(s2, radius: r, stroke: fig-thin-stroke)
  }
  line((6, 12), (94, 12), stroke: dashy)
  line((50, 12), (50, 53), stroke: dashy)
  bezier((60, 13), (62, 22), (70, 32), (74, 52), stroke: fig-stroke)

  circle((69, 34), radius: 1.5, stroke: none, fill: fig-ink)
  lab((72, 36), [$P$])
  circle(s1, radius: 1.3, stroke: none, fill: fig-ink)
  circle(s2, radius: 1.3, stroke: none, fill: fig-ink)
  lab((33, 10), [$S_1$])
  lab((65, 10), [$S_2$])
  line((38, 6), (62, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((48, 3), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 17-11 (p.287) 绕两源作弧、交点连成节线，标 n=1、n=2、r、r+½λ、S₁、S₂。
// ---------------------------------------------------------------------------
#let fig-17-11() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let s1 = (38, 9)
  let s2 = (62, 9)
  line((8, 9), (92, 9), stroke: dashy)
  for r in (8, 14, 20, 26, 32, 38) {
    arc(s1, radius: r, start: 20deg, stop: 88deg, stroke: fig-thin-stroke)
    arc(s2, radius: r, start: 92deg, stop: 160deg, stroke: fig-thin-stroke)
  }
  bezier((44, 11), (46, 20), (48, 34), (47, 56), stroke: fig-stroke)
  bezier((56, 11), (60, 20), (66, 34), (72, 56), stroke: fig-stroke)

  for p in ((46, 20), (47, 30), (48, 40), (60, 22), (65, 33), (70, 45)) {
    line((p.at(0) - 2, p.at(1)), (p.at(0) + 2, p.at(1)), stroke: fig-stroke)
    line((p.at(0), p.at(1) - 2), (p.at(0), p.at(1) + 2), stroke: fig-stroke)
  }
  lab((31, 50), [$n = 1$])
  lab((76, 38), [$n = 2$])
  lab((26, 19), [$r + 1/2 lambda$])
  lab((70, 15), [$r$])
  circle(s1, radius: 1.3, stroke: none, fill: fig-ink)
  circle(s2, radius: 1.3, stroke: none, fill: fig-ink)
  lab((33, 5), [$S_1$])
  lab((65, 5), [$S_2$])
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
#let fig-17-19() = fig-canvas(100, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 5), (94, 29), stroke: fig-stroke, fill: none)
  bezier((10, 16), (30, 16), (34, 10), (46, 10), stroke: fig-stroke)
  bezier((46, 10), (56, 10), (58, 18), (66, 18), stroke: fig-stroke)
  bezier((66, 18), (72, 18), (76, 16), (90, 16), stroke: fig-stroke)
  line((56, 25), (76, 25), stroke: fig-stroke)
  line((72, 28), (78, 25), (72, 22), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 17-20 (p.292, For Problem 4) 两组同心圆，标 S₁、S₂、A、B、C。
// ---------------------------------------------------------------------------
#let fig-17-20() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 5), (94, 45), stroke: fig-stroke, fill: none)
  let s1 = (40, 22)
  let s2 = (62, 22)
  for r in (7, 14, 21, 28, 35) {
    circle(s1, radius: r, stroke: fig-thin-stroke)
    circle(s2, radius: r, stroke: fig-thin-stroke)
  }
  circle((52, 38), radius: 1.4, stroke: none, fill: fig-ink)
  circle((45, 32), radius: 1.4, stroke: none, fill: fig-ink)
  circle((72, 34), radius: 1.4, stroke: none, fill: fig-ink)
  lab((51, 42), [$A$])
  lab((41, 34), [$B$])
  lab((74, 37), [$C$])
  circle(s1, radius: 1.3, stroke: none, fill: fig-ink)
  circle(s2, radius: 1.3, stroke: none, fill: fig-ink)
  lab((35, 18), [$S_1$])
  lab((65, 18), [$S_2$])
})

// ---------------------------------------------------------------------------
// Fig. 17-22 (p.293, For Problem 19) 两直角三角形，标 γ、α、β、30°、l、d、L。
// ---------------------------------------------------------------------------
#let fig-17-22() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 54), stroke: fig-stroke, fill: none)
  let top = (86, 48)
  line((86, 10), (86, 50), stroke: dashy)
  line((10, 10), (90, 10), stroke: dashy)
  line((16, 10), top, stroke: fig-stroke)
  line((30, 10), top, stroke: fig-stroke)
  line((46, 10), top, stroke: fig-stroke)
  line((12, 10), (12, 13), (15, 13), stroke: fig-thin-stroke)
  line((86, 10), (83, 10), (83, 13), stroke: fig-thin-stroke)
  arc((16, 10), radius: 9, start: 0deg, stop: 52deg, stroke: fig-thin-stroke)
  lab((24, 14), [$gamma$])
  arc((30, 10), radius: 8, start: 0deg, stop: 42deg, stroke: fig-thin-stroke)
  lab((37, 13), [$alpha$])
  arc((46, 10), radius: 8, start: 0deg, stop: 30deg, stroke: fig-thin-stroke)
  lab((53, 12), [$beta$])
  arc(top, radius: 10, start: 230deg, stop: 260deg, stroke: fig-thin-stroke)
  lab((74, 40), [$30 degree$])
  line((16, 6), (46, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((28, 2), [$d$])
  lab((40, 28), [$l$])
  lab((88, 32), [$L$])
})

// ---------------------------------------------------------------------------
// Fig. 17-23 (p.294, For Problem 26) 射电天文两天线、相位调节器、放大器。
// ---------------------------------------------------------------------------
#let fig-17-23() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 58), stroke: fig-stroke, fill: none)
  let a = (30, 40)
  let b = (72, 40)
  line((14, 40), (86, 40), stroke: fig-stroke)
  circle(a, radius: 1.4, stroke: none, fill: fig-ink)
  circle(b, radius: 1.4, stroke: none, fill: fig-ink)
  lab((27, 43), [$A$])
  lab((71, 43), [$B$])
  line(a, (20, 14), stroke: fig-stroke)
  line(b, (62, 14), stroke: fig-stroke)
  line((24, 14), (24, 50), stroke: dashy)
  arc(a, radius: 9, start: 230deg, stop: 270deg, stroke: fig-thin-stroke)
  lab((18, 48), [$theta$])

  line(a, (30, 30), stroke: fig-stroke)
  rect((24, 22), (36, 30), stroke: fig-stroke, fill: none)
  lab((30, 26), [phase \ adjuster])
  line((30, 22), (30, 16), stroke: fig-stroke)
  line((30, 16), (44, 16), stroke: fig-stroke)
  line(b, (72, 16), stroke: fig-stroke)
  line((72, 16), (58, 16), stroke: fig-stroke)
  rect((42, 11), (58, 16), stroke: fig-stroke, fill: none)
  lab((50, 13.5), [amplifier])
  lab((40, 18), [$C$])
  lab((60, 18), [$D$])
})
