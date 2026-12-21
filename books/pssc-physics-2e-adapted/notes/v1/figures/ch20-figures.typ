// 第 20 章 CeTZ 矢量重绘。坐标在原书扫描页（150 dpi 像素）上量得后换算；示意图按页面图近似。
// 图中文字为真文字：字母、数值照原书；英文说明译成中文。
// 本文件重绘：20-3、20-5、20-6、20-7、20-8、20-13、20-15、20-16、20-17、20-18、20-19、20-20、20-21、20-23。
#import "@preview/cetz:0.4.2": canvas, draw
#import "../lib.typ": vect

#let fs = 8.5pt
#let fsm = 7.5pt
#let thick = 1.5pt
#let _arr = (end: ">", fill: black, scale: 0.6)
#let bgc = luma(232)

#let pol(c, r, a) = (c.at(0) + r * calc.cos(a * 1deg), c.at(1) + r * calc.sin(a * 1deg))

// ---------- 图 20-3：自由落体的速度—时间图 ----------
#let fig-20-3() = canvas(length: 1cm, {
  import draw: *
  let X(t) = t * 1.7
  let Y(v) = v * 0.17
  for k in range(0, 7) { line((X(k * 0.5), 0), (X(k * 0.5), Y(30)), stroke: 0.5pt + luma(150)) }
  for k in range(0, 7) { line((0, Y(k * 5)), (X(3), Y(k * 5)), stroke: 0.5pt + luma(150)) }
  rect((0, 0), (X(3), Y(30)), stroke: 0.8pt)
  // 三角形：底 t，高 gt（t = 2.25 s，gt ≈ 22 m/s）
  let tt = 2.25
  line((0, 0), (X(tt), Y(9.8 * tt)), (X(tt), 0), close: true, fill: luma(200), stroke: none)
  line((0, 0), (X(3), Y(9.8 * 3)), stroke: 1.6pt)
  line((X(tt), 0), (X(tt), Y(9.8 * tt)), stroke: 1pt)
  for k in range(0, 4) { content((X(k), -0.3), text(size: fsm)[#k], anchor: "north") }
  for k in range(0, 4) { content((-0.15, Y(k * 10)), text(size: fsm)[#(k * 10)], anchor: "east") }
  content((X(1.5), -0.85), text(size: fs, weight: "bold")[时间（秒）], anchor: "north")
  content((-0.9, Y(15)), text(size: fs, weight: "bold")[速度（m/sec）], angle: 90deg)
  // 底边括号 t，右侧括号 gt
  line((0.1, 0.35), (0.1, 0.2), (X(tt) - 0.1, 0.2), (X(tt) - 0.1, 0.35), stroke: 0.7pt)
  content((X(tt / 2), 0.55), text(size: fs, style: "italic")[t])
  line((X(tt) + 0.2, 0), (X(tt) + 0.3, 0), (X(tt) + 0.3, Y(9.8 * tt)), (X(tt) + 0.2, Y(9.8 * tt)), stroke: 0.7pt)
  content((X(tt) + 0.5, Y(9.8 * tt / 2)), text(size: fs, style: "italic")[gt], anchor: "west")
})

// ---------- 图 20-5：水平抛出的第二个球的路径（v0 = 2 m/sec） ----------
#let fig-20-5() = canvas(length: 1cm, {
  import draw: *
  let S = 2.4
  rect((-1.3, -1.4 * S), (1.5 * S, 1.3 * S), fill: bgc, stroke: none)
  line((-0.5 * S, 0), (1.4 * S, 0), stroke: 0.4pt + luma(150))
  line((0, -1.35 * S), (0, 1.2 * S), stroke: 0.4pt + luma(150))
  // 抛物线 y = -g x^2 / (2 v0^2)，v0 = 2：y = -1.225 x^2
  let pts = range(0, 22).map(i => { let x = i * 0.05; (x * S, -1.225 * x * x * S) })
  line(..pts, stroke: 1.8pt)
  line((0.75 * S, 0), (0.75 * S, -0.7 * S), stroke: (thickness: 0.6pt, dash: "dashed"))
  line((0, -0.7 * S), (0.75 * S, -0.7 * S), stroke: (thickness: 0.6pt, dash: "dashed"))
  for (x, l) in ((-0.5, [−0.5]), (0.5, [+0.5]), (1.0, [+1.0])) { content((x * S, 0.28), text(size: fsm)[#l]) }
  for (y, l) in ((1.0, [+1.0]), (0.5, [+0.5]), (-0.5, [−0.5]), (-1.0, [−1.0])) { content((-0.2, y * S), text(size: fsm)[#l], anchor: "east") }
  content((1.4 * S, -0.3), text(size: fsm)[$x$ 轴 →], anchor: "east")
  content((0.2, 1.2 * S), text(size: fsm)[↑ $y$ 轴], anchor: "west")
})

// ---------- 图 20-6：不同 v0 的抛物线 ----------
#let fig-20-6() = canvas(length: 1cm, {
  import draw: *
  let S = 1.75
  rect((-0.6 * S, -2.3 * S), (3.8 * S, 0.8 * S), fill: bgc, stroke: none)
  line((-0.5 * S, 0), (3.6 * S, 0), stroke: 0.4pt + luma(150))
  line((0, -2.2 * S), (0, 0.7 * S), stroke: 0.4pt + luma(150))
  let curve(v0) = {
    let xe = calc.sqrt(2.06 * v0 * v0 / 4.9)
    if v0 == 10 { xe = 3.47 }
    let n = 40
    line(..range(0, n + 1).map(i => { let x = xe * i / n; (x * S, -4.9 * x * x / (v0 * v0) * S) }), stroke: 1.5pt)
  }
  for v in (1, 2, 5, 10) { curve(v) }
  for (x, l) in ((-0.5, [−0.5]), (0.5, [+0.5]), (1.0, [+1.0]), (1.5, [+1.5]), (2.0, [+2.0]), (2.5, [+2.5]), (3.0, [+3.0]), (3.5, [+3.5])) {
    content((x * S, 0.3), text(size: fsm)[#l])
  }
  for (y, l) in ((0.5, [+0.5]), (-0.5, [−0.5]), (-1.0, [−1.0]), (-1.5, [1.5]), (-2.0, [2.0])) {
    content((-0.15, y * S), text(size: fsm)[#l], anchor: "east")
  }
  content((3.55 * S, -0.35), text(size: fsm)[$x$ 轴 →], anchor: "east")
  content((0.15, 0.7 * S), text(size: fsm)[↑ $y$ 轴], anchor: "west")
  content((3.55 * S, -0.8 * S), text(size: fs)[$v_0$ = 10 m/sec], anchor: "east")
  content((2.6 * S, -1.6 * S), text(size: fs)[$v_0$ = 5 m/sec], anchor: "east")
  content((1.2 * S, -2.25 * S), text(size: fs)[$v_0$ = 1 m/sec], anchor: "east")
  content((1.5 * S, -2.2 * S), text(size: fs)[$v_0$ = 2 m/sec], anchor: "west")
})

// ---------- 图 20-7：垂直于路径的力只改变速度的方向 ----------
#let fig-20-7() = canvas(length: 1cm, {
  import draw: *
  rect((-0.4, -1.3), (9.4, 1.0), fill: bgc, stroke: none)
  line((0, 0), (7.8, 0), mark: _arr, stroke: 1.5pt)
  line((0, 0), (7.8, -0.3), mark: _arr, stroke: 1.5pt)
  line((7.8, 0), (7.8, -0.3), mark: _arr, stroke: 1.2pt)
  content((4.0, 0.35), $vect(v)$)
  content((4.0, -0.7), $vect(v)'$)
  content((8.1, -0.15), $Delta vect(v) = frac(vect(F), m) Delta t$, anchor: "west")
})

// ---------- 图 20-8：匀速圆周运动的位置、速度、加速度矢量 ----------
#let fig-20-8() = canvas(length: 1cm, {
  import draw: *
  let th = 1.6pt
  // (a) 路径与位置矢量
  let ca = (0, 0)
  content((-2.6, 2.7), text(size: fs)[(a)])
  circle(ca, radius: 2.2, stroke: 1pt)
  let p1 = pol(ca, 2.2, 28)
  let p2 = pol(ca, 2.2, 52)
  line(ca, p1, mark: _arr, stroke: th)
  line(ca, p2, stroke: (thickness: 0.8pt, dash: "dashed"))
  line(p1, p2, mark: _arr, stroke: th)
  content(pol(ca, 1.05, 22), $vect(R)$, anchor: "north-west", padding: 0.05)
  content(pol(ca, 1.2, 60), $vect(R)'$, anchor: "south-east", padding: 0.05)
  content((2.0, 2.0), $vect(v) Delta t$, anchor: "west")
  line((0.6, 2.62), (-0.4, 2.8), mark: _arr, stroke: 0.9pt)
  // (b) 速度矢量的圆
  let cb = (6.3, 0)
  content((3.9, 2.7), text(size: fs)[(b)])
  circle(cb, radius: 2.0, stroke: 0.7pt)
  let v1 = pol(cb, 1.9, 118)
  let v2 = pol(cb, 1.9, 142)
  line(cb, v1, mark: _arr, stroke: th)
  line(cb, v2, mark: _arr, stroke: th)
  line(v1, v2, mark: _arr, stroke: th)
  content((cb.at(0) + 0.05, cb.at(1) + 0.9), $vect(v)$, anchor: "west", padding: 0.05)
  content(pol(cb, 1.3, 160), $vect(v)'$, anchor: "east", padding: 0.05)
  content(pol(cb, 2.35, 130), $vect(a) Delta t$, anchor: "south")
  line(pol(cb, 2.35, 190), pol(cb, 2.35, 205), mark: _arr, stroke: 0.9pt)
  // (c) 加速度矢量的圆
  let cc = (0, -4.9)
  content((-1.7, -3.7), text(size: fs)[(c)])
  circle(cc, radius: 1.1, stroke: 0.7pt)
  let a1 = pol(cc, 1.0, 208)
  let a2 = pol(cc, 1.0, 232)
  line(cc, a1, mark: _arr, stroke: th)
  line(cc, a2, stroke: (thickness: 0.8pt, dash: "dashed"))
  content((cc.at(0) + 0.2, cc.at(1) + 0.4), $vect(a)$)
  content(pol(cc, 1.3, 236), $vect(a)'$, anchor: "north")
  // (d) 路径与加速度矢量（尾端在物体上）
  let cd = (5.6, -6.9)
  content((3.4, -4.6), text(size: fs)[(d)])
  circle(cd, radius: 2.2, stroke: 1pt)
  circle(cd, radius: 0.04, fill: black, stroke: none)
  let b1 = pol(cd, 2.2, 28)
  circle(b1, radius: 0.08, fill: black, stroke: none)
  line(b1, pol(b1, 1.1, 208), mark: _arr, stroke: th)
  let b2 = pol(cd, 2.2, 50)
  line(b2, pol(b2, 1.1, 230), stroke: (thickness: 0.8pt, dash: "dashed"))
  content(pol(b2, 0.9, 190), $vect(a)$, anchor: "east", padding: 0.05)
  content(pol(b1, 1.35, 190), $vect(a)'$, anchor: "north-east", padding: 0.05)
  line((cd.at(0) + 0.4, cd.at(1) + 2.6), (cd.at(0) - 0.6, cd.at(1) + 2.75), mark: _arr, stroke: 0.9pt)
})

// ---------- 图 20-13：弹簧的力随伸缩的变化 ----------
#let fig-20-13() = canvas(length: 1cm, {
  import draw: *
  let s = 0.016
  let P(x, y) = ((x - 970) * s, (680 - y) * s)
  rect(P(760, 525), P(1240, 832), fill: bgc, stroke: none)
  line(P(760, 680), P(1240, 680), stroke: 0.4pt + luma(150))
  line(P(970, 525), P(970, 832), stroke: 0.4pt + luma(150))
  // 虚线：线性部分向两端的延长
  line(P(790, 618), P(850, 632), stroke: (thickness: 0.9pt, dash: "dashed"))
  line(P(1130, 742), P(1215, 774), stroke: (thickness: 0.9pt, dash: "dashed"))
  // 力曲线：中间近似直线，两端变陡或变平
  let curve = ((812, 570), (822, 600), (836, 622), (850, 634), (970, 678), (1050, 710), (1130, 740), (1170, 745), (1210, 741))
  line(..curve.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  content(P(800, 697), text(size: fs)[压缩], anchor: "west")
  content(P(1185, 697), text(size: fs)[伸长], anchor: "east")
  content(P(950, 600), text(size: fs)[力], angle: 90deg)
})

// ---------- 图 20-15：沿圆周匀速运动的质量 m ----------
#let fig-20-15() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0165
  let P(x, y) = ((x - 910) * s, (800 - y) * s)
  rect(P(660, 530), P(1170, 1010), fill: bgc, stroke: none)
  line(P(660, 800), P(1160, 800), stroke: 0.4pt + luma(150))
  line(P(910, 540), P(910, 1000), stroke: 0.4pt + luma(150))
  circle(P(910, 800), radius: 143 * s, stroke: 1pt)
  let m = P(1030, 722)
  line(P(910, 800), m, mark: _arr, stroke: thick)
  line(P(910, 800), P(1028, 800), mark: _arr, stroke: thick)
  line(m, P(1028, 800), stroke: (thickness: 0.9pt, dash: "dashed"))
  circle(m, radius: 0.1, fill: black, stroke: none)
  line(P(995, 690), P(1030, 722), mark: _arr, stroke: 1pt)
  content((m.at(0) + 0.3, m.at(1) + 0.15), text(size: fs, style: "italic")[m], anchor: "west")
  content(P(945, 760), $vect(R)$)
  content(P(965, 828), $vect(x)$)
  content(P(1100, 820), text(size: fsm)[$x$ 轴], anchor: "west")
  content(P(895, 556), text(size: fsm)[↑ $y$ 轴], anchor: "east")
})

// ---------- 图 20-16：相似直角三角形 ----------
#let fig-20-16() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0165
  let P(x, y) = ((x - 760) * s, (1400 - y) * s)
  rect(P(735, 1215), P(1300, 1405), fill: bgc, stroke: none)
  // 左：R 与 x
  line(P(760, 1320), P(872, 1250), mark: _arr, stroke: thick)
  line(P(760, 1320), P(872, 1320), mark: _arr, stroke: thick)
  line(P(872, 1250), P(872, 1320), stroke: (thickness: 0.6pt, dash: "dashed"))
  content(P(815, 1282), $vect(R)$, anchor: "south-east", padding: 0.04)
  content(P(815, 1340), $vect(x)$, anchor: "north")
  // 右：F 与 F_x
  line(P(1074, 1320), P(985, 1395), mark: _arr, stroke: thick)
  line(P(1074, 1320), P(985, 1320), mark: _arr, stroke: thick)
  line(P(985, 1320), P(985, 1395), stroke: (thickness: 0.6pt, dash: "dashed"))
  content(P(1030, 1300), $vect(F)_x$, anchor: "south")
  content(P(1082, 1375), $vect(F) = - frac(m 4 pi^2, T^2) vect(R)$, anchor: "west")
})

// ---------- 图 20-17：N 沿 x 轴的运动与 P 的匀速圆周运动 ----------
#let fig-20-17() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0165
  let P(x, y) = ((x - 422) * s, (607 - y) * s)
  rect(P(190, 368), P(670, 825), fill: bgc, stroke: none)
  line(P(190, 607), P(660, 607), stroke: 0.4pt + luma(150))
  line(P(422, 380), P(422, 820), stroke: 0.4pt + luma(150))
  circle(P(422, 607), radius: 170 * s, stroke: 1pt)
  let p = P(527, 475)
  let n = P(527, 607)
  line(P(422, 607), p, mark: _arr, stroke: thick)
  line(P(422, 607), n, mark: _arr, stroke: (thickness: thick, dash: "dashed"))
  line(p, n, stroke: 1pt)
  line(P(527, 590), P(542, 590), P(542, 607), stroke: 0.6pt)
  circle(p, radius: 0.08, fill: black, stroke: none)
  circle(n, radius: 0.08, fill: black, stroke: none)
  line(P(497, 453), P(526, 474), mark: _arr, stroke: 1pt)
  content((p.at(0) + 0.25, p.at(1) + 0.1), text(size: fs, style: "italic")[P], anchor: "west")
  content((n.at(0) + 0.05, n.at(1) - 0.35), text(size: fs, style: "italic")[N], anchor: "north-west")
  content(P(458, 530), $vect(R)$, anchor: "east")
  content(P(470, 630), $vect(x)$, anchor: "north")
  content(P(623, 620), text(size: fs, style: "italic")[x], anchor: "north")
  content(P(408, 385), text(size: fs, style: "italic")[y], anchor: "east")
})

// ---------- 图 20-18：单摆 ----------
#let fig-20-18() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0078
  let P(x, y) = ((x - 428) * s, (172 - y) * s)
  rect(P(190, 140), P(670, 1495), fill: bgc, stroke: none)
  line(P(428, 172), P(428, 1390), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(428, 172), P(527, 1378), stroke: 1.4pt)
  // 圆弧（圆心在悬点，半径 l）
  let l = 1218
  let arc = range(0, 31).map(i => { let a = -9 + 18 * i / 30; P(428 + l * calc.sin(a * 1deg), 172 + l * calc.cos(a * 1deg)) })
  line(..arc, stroke: (thickness: 0.6pt, dash: "dashed"))
  circle(P(527, 1378), radius: 0.12, fill: black, stroke: none)
  content(P(553, 1385), text(size: fs, style: "italic")[m], anchor: "west")
  content(P(490, 780), text(size: fs, style: "italic")[l], anchor: "west")
  content(P(405, 1210), text(size: fsm)[竖直], angle: 90deg)
  content(P(330, 1440), text(size: fsm)[平衡位置], anchor: "east")
  line(P(375, 1428), P(422, 1394), mark: _arr, stroke: 0.7pt)
})

// ---------- 图 20-19：偏离平衡位置很小时的位移 ----------
#let fig-20-19() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0165
  let P(x, y) = ((x - 430) * s, (170 - y) * s)
  rect(P(190, 140), P(670, 570), fill: bgc, stroke: none)
  line(P(430, 170), P(430, 475), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(430, 170), P(532, 452), stroke: 1.4pt)
  let arc = range(0, 31).map(i => { let a = -38 + 76 * i / 30; P(430 + 300 * calc.sin(a * 1deg), 170 + 300 * calc.cos(a * 1deg)) })
  line(..arc, stroke: (thickness: 0.6pt, dash: "dashed"))
  circle(P(532, 452), radius: 0.12, fill: black, stroke: none)
  content(P(555, 462), text(size: fs, style: "italic")[m], anchor: "west")
  line(P(430, 452), P(527, 452), mark: _arr, stroke: 1.2pt)
  content(P(480, 436), $vect(d)$, anchor: "south")
  line(P(430, 470), P(527, 455), mark: _arr, stroke: 1.2pt)
  content(P(478, 480), $vect(s)$, anchor: "north")
  content(P(405, 320), text(size: fsm)[竖直], angle: 90deg)
  content(P(498, 300), text(size: fs, style: "italic")[l], anchor: "west")
})

// ---------- 图 20-20：把重力 mg 分解，两个相似三角形 ----------
#let fig-20-20() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0165
  let P(x, y) = ((x - 352) * s, (840 - y) * s)
  rect(P(195, 790), P(670, 1210), fill: bgc, stroke: none)
  // 左三角形
  let o = P(352, 838)
  let a = P(270, 880)
  let b = P(352, 1080)
  line(o, b, mark: _arr, stroke: thick)
  line(o, a, mark: _arr, stroke: thick)
  line(a, b, stroke: (thickness: 1pt, dash: "dashed"))
  line(P(285, 912), P(300, 888), P(283, 881), stroke: 0.6pt)
  content(P(316, 822), $vect(F)_s$, anchor: "south-east")
  content(P(385, 960), $m vect(g)$, anchor: "west")
  // 右三角形
  line(P(478, 838), P(478, 1148), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(478, 838), P(600, 1148), stroke: 1.4pt)
  line(P(478, 1148), P(600, 1148), stroke: 1.2pt)
  line(P(478, 1128), P(498, 1128), P(498, 1148), stroke: 0.6pt)
  content(P(552, 1000), text(size: fs, style: "italic")[l], anchor: "west")
  content(P(540, 1165), text(size: fs, style: "italic")[d], anchor: "north")
  content(P(458, 1000), text(size: fsm)[竖直], angle: 90deg)
})

// ---------- 图 20-21：渐开线（旋转木马上看到的路径） ----------
#let fig-20-21() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0165
  let P(x, y) = ((x - 325) * s, (440 - y) * s)
  rect(P(0, 0), P(650, 400), fill: luma(150), stroke: none)
  let pts = ((250, 85), (240, 68), (215, 54), (180, 54), (145, 72), (115, 108), (98, 150), (97, 195), (110, 240), (140, 285), (180, 318), (225, 340), (280, 352), (350, 353), (420, 342), (480, 316), (525, 275), (550, 220), (558, 160), (558, 100), (558, 50))
  catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt + white, tension: 0.5)
})

// ---------- 图 20-23：习题 33 的四根弹簧 ----------
#let spring(x0, x1, y, n: 6, h: 0.22) = {
  import draw: *
  let pts = ((x0, y),)
  let seg = (x1 - x0) / n
  for i in range(n) {
    pts.push((x0 + seg * (i + 0.25), y + h))
    pts.push((x0 + seg * (i + 0.75), y - h))
  }
  pts.push((x1, y))
  line(..pts, stroke: 0.9pt)
}
#let fig-20-23() = canvas(length: 1cm, {
  import draw: *
  rect((-0.6, -1.4), (13.6, 2.2), stroke: 0.8pt)
  let hatch = tiling(size: (3pt, 3pt), std.line(start: (0%, 100%), end: (100%, 0%), stroke: 0.4pt))
  rect((0, -0.9), (0.35, 0.9), fill: hatch, stroke: none)
  rect((12.65, -0.9), (13.0, 0.9), fill: hatch, stroke: none)
  line((0.35, -0.4), (12.65, -0.4), stroke: 1pt)
  spring(0.35, 3.2, 0, n: 5)
  spring(3.2, 5.6, 0, n: 5)
  rect((5.6, -0.4), (7.4, 0.5), stroke: 1pt)
  spring(7.4, 9.8, 0, n: 5)
  spring(9.8, 12.65, 0, n: 5)
  line((3.2, 0.6), (3.2, -0.9), stroke: 1pt)
  line((9.8, 0.6), (9.8, -0.9), stroke: 1pt)
  line((3.0, 0.62), (3.4, 0.62), stroke: 1pt)
  line((9.6, 0.62), (10.0, 0.62), stroke: 1pt)
  content((3.2, 1.0), text(size: fs, weight: "bold", style: "italic")[A])
  content((9.8, 1.0), text(size: fs, weight: "bold", style: "italic")[B])
})
