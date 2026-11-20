// 第 22 章插图（CeTZ 重绘）：图 22-1、22-2、22-3、22-10、22-12、22-16、22-20a、22-20b、习题 11 的 22-21、习题 32 的 22-27
// 坐标取自扫描页上量得的像素位置（页面图的 y 向下），经 P(x, y) 换算后绘制。
// 图 22-10、22-12、22-16 的矢量端点是在页面图上读出的近似位置，矢量的长短、方向与原图一致，不是精确测量值。
#import "@preview/cetz:0.4.2": canvas, draw

#let _arr = (end: ">", fill: black, scale: 0.55)
#let _arr2 = (start: ">", end: ">", fill: black, scale: 0.55)
#let _fs = 8pt
#let _it(x) = text(size: _fs, style: "italic")[#x]

// 带箭头的力-时间坐标轴（共用）：竖轴 x=ax 从 y=ay1（上）到 ay0（下，即 F=0 的水平轴所在行）
#let _axes(P, ax, ay1, ay0, ax1) = {
  import draw: *
  line(P(ax, ay0), P(ax, ay1), stroke: 0.6pt)
  line(P(ax, ay0), P(ax1, ay0), stroke: 0.6pt)
}

// 尺寸标注：左右双箭头
#let _dim(P, x0, x1, y) = draw.line(P(x0, y), P(x1, y), mark: _arr2, stroke: 0.6pt)

// 图 22-1：恒力 F 对时间的曲线，矩形面积 FΔt
#let fig-22-1() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0155
  let P(x, y) = (x * s, -y * s)
  _axes(P, 248, 175, 438, 640)
  rect(P(375, 280), P(548, 438), fill: luma(225), stroke: 0.8pt)
  line(P(312, 280), P(375, 280), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(322, 280), P(322, 438), mark: _arr2, stroke: 0.6pt)
  content(P(340, 360), _it[F], anchor: "west")
  content(P(462, 367), _it[FΔt])
  _dim(P, 375, 548, 462)
  content(P(462, 462), text(size: _fs)[Δ#_it[t]], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(375, 490), text(size: _fs)[#_it[t]#sub[1]])
  content(P(548, 490), text(size: _fs)[#_it[t]#sub[2]])
  content(P(440, 520), text(size: _fs)[时间（秒）])
  content(P(222, 310), angle: 90deg, text(size: _fs)[力（牛顿）])
})

// 图 22-2：力由 F1 变为 F2
#let fig-22-2() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0155
  let P(x, y) = (x * s, -y * s)
  _axes(P, 818, 365, 578, 1135)
  rect(P(890, 432), P(1052, 578), fill: luma(225), stroke: 0.8pt)
  rect(P(1052, 390), P(1135, 578), fill: luma(225), stroke: 0.8pt)
  line(P(858, 432), P(890, 432), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(1135, 390), P(1185, 390), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(875, 432), P(875, 578), mark: _arr2, stroke: 0.6pt)
  line(P(1167, 390), P(1167, 578), mark: _arr2, stroke: 0.6pt)
  content(P(850, 505), text(size: _fs)[#_it[F]#sub[1]])
  content(P(1185, 480), text(size: _fs)[#_it[F]#sub[2]])
  content(P(970, 525), text(size: _fs)[#_it[F]#sub[1]Δ#_it[t]#sub[1]])
  content(P(1093, 495), text(size: _fs)[#_it[F]#sub[2]Δ#_it[t]#sub[2]])
  _dim(P, 890, 1052, 600)
  _dim(P, 1052, 1135, 600)
  content(P(970, 600), text(size: _fs)[Δ#_it[t]#sub[1]], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(1093, 600), text(size: _fs)[Δ#_it[t]#sub[2]], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(890, 630), text(size: _fs)[#_it[t]#sub[1]])
  content(P(1052, 630), text(size: _fs)[#_it[t]#sub[2]])
  content(P(1135, 630), text(size: _fs)[#_it[t]#sub[3]])
  content(P(985, 665), text(size: _fs)[时间])
  content(P(795, 470), angle: 90deg, text(size: _fs)[力])
})

// 图 22-3：连续变化的力，F–t 曲线下的面积被分成许多近似矩形的小条
#let fig-22-3() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0155
  let P(x, y) = (x * s, -y * s)
  _axes(P, 818, 925, 1143, 1190)
  // 曲线（取自页面图读出的点）
  let pts = ((835, 1138), (868, 1105), (905, 1055), (945, 998), (975, 972), (1020, 957), (1055, 962), (1088, 995), (1118, 1050), (1155, 1105), (1181, 1142))
  // 阴影小条：x 948–978，上缘取曲线
  rect(P(951, 975), P(976, 1143), fill: luma(215), stroke: none)
  catmull(..pts.map(p => P(..p)), stroke: 1.2pt, tension: 0.5)
  line(P(822, 978), P(965, 978), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(951, 975), P(951, 1143), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(976, 972), P(976, 1143), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(868, 978), P(868, 1143), mark: _arr2, stroke: 0.6pt)
  content(P(890, 1060), _it[F], anchor: "west")
  content(P(964, 1163), text(size: _fs)[Δ#_it[t]])
  content(P(990, 1192), text(size: _fs)[时间])
  content(P(795, 1030), angle: 90deg, text(size: _fs)[力])
})

// 图 22-10：两球碰撞的动量矢量（(a) 各动量；(b) 作图求 Δp1）。比例：0.10 kg·m/s ≈ 63 px（页面图 150 dpi）
#let fig-22-10() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0115
  let P(x, y) = (x * s, -y * s)
  // 动量标尺
  line(P(632, 855), P(822, 855), stroke: 0.7pt)
  for (x, t) in ((632, "0"), (695, "0.10"), (758, "0.20"), (822, "0.30")) {
    line(P(x, 855), P(x, 875), stroke: 0.7pt)
    content(P(x, 830), text(size: _fs)[#t])
  }
  content(P(727, 905), text(size: _fs)[kg·m/s])
  content(P(727, 790), text(size: _fs)[动量标尺])
  let V(a, b, w: 1.4pt) = line(P(..a), P(..b), mark: (end: ">", fill: black, scale: 0.6), stroke: w)
  // (a)
  V((400, 1470), (400, 1095))
  V((400, 1095), (542, 803))
  V((400, 1095), (262, 1010))
  content(P(480, 1318), text(size: _fs)[#math.bold(math.arrow(_it[p]))#sub[1] = 0.559 kg·m/s])
  content(P(460, 930), anchor: "east", text(size: _fs)[#math.bold(math.arrow(_it[p]))#sub[2]′ = 0.481 kg·m/s])
  content(P(205, 1095), text(size: _fs)[#math.bold(math.arrow(_it[p]))#sub[1]′ = 0.247 kg·m/s])
  content(P(330, 1520), text(size: 9pt)[(a)])
  // (b)
  V((921, 1470), (921, 1095))
  V((921, 1095), (1060, 807))
  V((921, 1095), (785, 1010))
  V((785, 1010), (785, 1368))
  line(P(921, 1095), P(785, 1368), mark: (end: ">", fill: black, scale: 0.6), stroke: (thickness: 1pt, dash: "dashed"))
  content(P(1060, 1318), text(size: _fs)[#math.bold(math.arrow(_it[p]))#sub[1] = 0.559 kg·m/s])
  content(P(1118, 960), text(size: _fs)[#math.bold(math.arrow(_it[p]))#sub[2]′ = 0.481 kg·m/s = Δ#math.bold(math.arrow(_it[p]))#sub[2]])
  content(P(870, 975), text(size: _fs)[#math.bold(math.arrow(_it[p]))#sub[1]′ = 0.247 kg·m/s])
  content(P(745, 1190), text(size: _fs)[−#math.bold(math.arrow(_it[p]))#sub[1]])
  content(P(905, 1420), text(size: _fs)[#math.bold(math.arrow(_it[p]))#sub[1]′ − #math.bold(math.arrow(_it[p]))#sub[1] = Δ#math.bold(math.arrow(_it[p]))#sub[1]], anchor: "east")
  content(P(920, 1520), text(size: 9pt)[(b)])
})

// 图 22-12：图 22-11 中两球的速度矢量与动量矢量
#let fig-22-12() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  let V(a, b) = line(P(..a), P(..b), mark: (end: ">", fill: black, scale: 0.55), stroke: 1pt)
  let B(x, y, t) = content(P(x, y), text(size: _fs)[#t])
  let vv(x) = math.bold(math.arrow(x))
  let sc(x0, x1, ticks, unit) = {
    line(P(x0, 1032), P(x1, 1032), stroke: 0.7pt)
    for (x, t) in ticks {
      line(P(x, 1032), P(x, 1050), stroke: 0.7pt)
      content(P(x, 1010), text(size: _fs)[#t])
    }
    content(P((x0 + x1) / 2, 1082), unit)
  }
  sc(320, 551, ((320, "0"), (378, "1"), (435, "2"), (493, "3"), (551, "4")), text(size: _fs)[#vv(_it[v])（m/s）])
  sc(608, 825, ((608, "0"), (716, "0.25"), (825, "0.50")), text(size: _fs)[#vv(_it[p])（kg·m/s）])
  sc(893, 1127, ((893, "0"), (1008, "0.25"), (1125, "0.50")), text(size: _fs)[#vv(_it[p])（kg·m/s）])
  B(297, 1160, [(a)]); B(612, 1160, [(b)]); B(872, 1160, [(c)])
  // (a)
  V((482, 1120), (416, 1296)); V((416, 1296), (465, 1448))
  V((390, 1170), (414, 1296)); V((414, 1296), (390, 1432))
  B(372, 1205, [#vv(_it[v])#sub[2]]); B(472, 1205, [#vv(_it[v])#sub[1]])
  B(372, 1368, [#vv(_it[v])#sub[2]′]); B(466, 1368, [#vv(_it[v])#sub[1]′])
  // (b)
  V((683, 1068), (727, 1300)); V((768, 1175), (729, 1298))
  V((727, 1300), (765, 1405)); V((727, 1300), (684, 1515))
  B(687, 1212, [#vv(_it[p])#sub[2]]); B(768, 1240, [#vv(_it[p])#sub[1]])
  B(768, 1345, [#vv(_it[p])#sub[1]′]); B(690, 1390, [#vv(_it[p])#sub[2]′])
  // (c) 左：碰前
  V((962, 1122), (924, 1243)); V((924, 1243), (964, 1445)); V((962, 1122), (964, 1445))
  B(932, 1165, [#vv(_it[p])#sub[1]]); B(938, 1390, [#vv(_it[p])#sub[2]])
  content(P(985, 1290), angle: 90deg, text(size: _fs)[#vv(_it[P]) = #vv(_it[p])#sub[1] + #vv(_it[p])#sub[2]])
  // (c) 右：碰后
  V((1097, 1122), (1133, 1233)); V((1133, 1233), (1092, 1445)); V((1097, 1122), (1092, 1445))
  B(1145, 1165, [#vv(_it[p])#sub[1]′]); B(1128, 1380, [#vv(_it[p])#sub[2]′])
  content(P(1065, 1290), angle: 90deg, text(size: _fs)[#vv(_it[P])′ = #vv(_it[p])#sub[1]′ + #vv(_it[p])#sub[2]′])
})

// 图 22-16：质心参考系中的速度与动量（(a) 速度矢量；(b) 相对质心的动量）
// 坐标取自局部放大图（x、y 为放大图像素），箭头端点为读图近似
#let fig-22-16() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0150
  let P(x, y) = (x * s, -y * s)
  let V(a, b) = line(P(..a), P(..b), mark: (end: ">", fill: black, scale: 0.55), stroke: 1pt)
  let B(x, y, t, ..a) = content(P(x, y), text(size: _fs)[#t], ..a)
  let vv(x) = math.bold(math.arrow(x))
  // (a) 速度标尺
  line(P(70, 40), P(343, 40), stroke: 0.7pt)
  for (x, t) in ((70, "0"), (137, "1"), (206, "2"), (275, "3"), (343, "4")) {
    line(P(x, 40), P(x, 55), stroke: 0.7pt)
    content(P(x, 70), text(size: _fs)[#t])
  }
  B(190, 100, [#vv(_it[v])（m/s）])
  // 初速度
  V((357, 90), (320, 322)); V((320, 322), (292, 150)); V((357, 90), (294, 148))
  B(318, 92, [#vv(_it[V])#sub[1]]); B(372, 195, [#vv(_it[v])#sub[1]]); B(268, 215, [#sym.minus#vv(_it[v])#sub[c]])
  V((168, 257), (225, 402)); V((225, 402), (197, 235)); V((168, 257), (195, 236))
  B(172, 218, [#vv(_it[V])#sub[2]]); B(163, 305, [#vv(_it[v])#sub[2]]); B(240, 293, [#sym.minus#vv(_it[v])#sub[c]])
  B(540, 145, [初速度（initial velocities）])
  // 末速度
  V((243, 470), (236, 645)); V((236, 645), (210, 475)); V((243, 470), (212, 470))
  B(235, 440, [#vv(_it[V])#sub[2]′]); B(268, 540, [#vv(_it[v])#sub[2]′]); B(188, 540, [#sym.minus#vv(_it[v])#sub[c]])
  V((342, 475), (447, 652)); V((447, 652), (420, 478)); V((342, 475), (418, 475))
  B(385, 440, [#vv(_it[V])#sub[1]′]); B(364, 538, [#vv(_it[v])#sub[1]′]); B(470, 560, [#sym.minus#vv(_it[v])#sub[c]])
  B(540, 495, [末速度（final velocities）])
  B(55, 625, [(a)])
  line(P(50, 690), P(440, 690), stroke: 0.8pt)
  // (b) 动量标尺，纵向整体下移 y0
  let y0 = 760
  line(P(67, y0), P(337, y0), stroke: 0.7pt)
  for (x, t) in ((67, "0"), (203, "0.25"), (337, "0.50")) {
    line(P(x, y0), P(x, y0 + 14), stroke: 0.7pt)
    content(P(x, y0 + 38), text(size: _fs)[#t])
  }
  B(213, y0 + 68, [#vv(_it[P])（kg·m/s）])
  // 质心系初动量：同一直线上两个箭头相对
  V((390, y0 + 103), (292, y0 + 193)); V((178, y0 + 293), (280, y0 + 200))
  circle(P(286, y0 + 198), radius: 0.06, fill: black, stroke: none)
  B(362, y0 + 158, [#vv(_it[P])#sub[1]]); B(222, y0 + 215, [#vv(_it[P])#sub[2]]); B(318, y0 + 208, [cm])
  B(540, y0 + 160, [初动量（initial momenta）])
  // 末动量
  line(P(285, y0 + 346), P(158, y0 + 346), mark: (end: ">", fill: black, scale: 0.55), stroke: 1pt)
  line(P(285, y0 + 346), P(415, y0 + 346), mark: (end: ">", fill: black, scale: 0.55), stroke: 1pt)
  circle(P(285, y0 + 346), radius: 0.06, fill: black, stroke: none)
  B(237, y0 + 308, [#vv(_it[P])#sub[2]′]); B(352, y0 + 318, [#vv(_it[P])#sub[1]′]); B(285, y0 + 328, [cm])
  B(540, y0 + 336, [末动量（final momenta）])
  B(55, y0 + 372, [(b)])
})

// 图 22-20(a)：m/m0 对 v/v_e。圆点：每次抛出当时质量的 1/10；曲线：连续抛射 exp(−v/v_e)
#let fig-22-20a() = canvas(length: 1cm, {
  import draw: *
  let sx = 0.0155 * 91 / 91   // 每个 v_e 的页面像素约 91，下面直接用页面像素
  let s = 0.0155
  let P(x, y) = (x * s, -y * s)
  let X(v) = 775 + 91.2 * v
  let Y(m) = 1525 - 507 * m
  rect(P(775, 1525), P(1232, 1018), stroke: 0.8pt)
  for k in range(1, 5) { line(P(X(k), 1018), P(X(k), 1525), stroke: 0.4pt + luma(120)) }
  for k in range(1, 5) { line(P(775, Y(k * 0.2)), P(1232, Y(k * 0.2)), stroke: 0.4pt + luma(120)) }
  for (m, t) in ((1.0, "1.0"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0")) {
    content(P(758, Y(m)), text(size: _fs)[#t], anchor: "east")
  }
  for k in range(0, 6) {
    content(P(X(k), 1550), text(size: _fs)[#if k == 0 [0] else if k == 1 [#_it[v]#sub[e]] else [#k#_it[v]#sub[e]]])
  }
  content(P(722, 1270), angle: 90deg, text(size: _fs)[#_it[m] / #_it[m]#sub[0]])
  content(P(1000, 1590), text(size: _fs)[速度 #_it[v]])
  // 连续抛射曲线
  let pts = range(0, 51).map(i => (i / 10, calc.exp(-i / 10)))
  line(..pts.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 1.2pt)
  // 1/10 脉冲：n 次后 m/m0 = 0.9^n，v = n/9 v_e
  for n in range(1, 46) {
    circle(P(X(n / 9), Y(calc.pow(0.9, n))), radius: 0.05, fill: white, stroke: 0.6pt)
  }
  line(P(985, 1362), P(930, 1420), stroke: 0.5pt, mark: (end: ">", fill: black, scale: 0.4))
  content(P(985, 1340), text(size: _fs)[1/10 次抛射], anchor: "south-west")
  line(P(920, 1480), P(960, 1450), stroke: 0.5pt, mark: (end: ">", fill: black, scale: 0.4))
  content(P(915, 1490), text(size: _fs)[连续抛射], anchor: "east")
})

// 图 22-20(b)：图 22-20(a) 起始部分放大
#let fig-22-20b() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0098
  let P(x, y) = (x * s, -y * s)
  let X(v) = 393 + 318 * v * 9      // v 以 v_e 为单位；1/9 v_e 对应 318 px
  let Y(m) = 97 + (1 - m) * 5810
  rect(P(393, 97), P(1030, 1372), stroke: 0.8pt)
  // 刻度
  for i in range(0, 23) {
    let m = 1.0 - i * 0.01
    if m > 0.78 {
      line(P(393, Y(m)), P(410, Y(m)), stroke: 0.6pt)
      line(P(1030, Y(m)), P(1013, Y(m)), stroke: 0.6pt)
    }
  }
  for (m, t) in ((1.0, "1.000"), (0.95, "0.950"), (0.9, "0.900"), (0.85, "0.850"), (0.8, "0.800"), (0.78, "0.780")) {
    content(P(383, Y(m)), text(size: _fs)[#t], anchor: "east")
  }
  for (v, t) in ((0, "0"), (1 / 9, "1/9 #_it[v]#sub[e]"), (2 / 9, "2/9 #_it[v]#sub[e]")) {
    content(P(X(v), 1400), text(size: _fs)[#eval(t, mode: "markup", scope: (_it: _it))])
  }
  line(P(X(1 / 9), 1372), P(X(1 / 9), 1350), stroke: 0.6pt)
  line(P(X(1 / 9), 97), P(X(1 / 9), 115), stroke: 0.6pt)
  content(P(715, 1440), text(size: _fs)[速度 #_it[v]])
  content(P(290, 735), angle: 90deg, text(size: _fs)[剩余质量的比例 #_it[m] / #_it[m]#sub[0]])
  // 1/1000 抛射（实线）
  let pts = range(0, 223).map(n => (n / 999, calc.pow(0.999, n)))
  line(..pts.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 1pt)
  // 1/100 抛射（实心点）
  for n in range(1, 23) { circle(P(X(n / 99), Y(calc.pow(0.99, n))), radius: 0.06, fill: black, stroke: none) }
  // 1/10 抛射（圆圈加点）
  for n in range(0, 3) {
    circle(P(X(n / 9), Y(calc.pow(0.9, n))), radius: 0.11, stroke: 0.8pt)
    circle(P(X(n / 9), Y(calc.pow(0.9, n))), radius: 0.04, fill: black, stroke: none)
  }
  // 图例
  content(P(745, 253), text(size: _fs)[图例], anchor: "west")
  circle(P(758, 293), radius: 0.11, stroke: 0.8pt); circle(P(758, 293), radius: 0.04, fill: black, stroke: none)
  circle(P(758, 331), radius: 0.06, fill: black, stroke: none)
  line(P(742, 369), P(776, 369), stroke: 1pt)
  content(P(795, 293), text(size: _fs)[1/10 质量抛射], anchor: "west")
  content(P(795, 331), text(size: _fs)[1/100 质量抛射], anchor: "west")
  content(P(795, 369), text(size: _fs)[1/1000 质量抛射], anchor: "west")
})

// 习题 11 用图（图 22-21）
#let fig-22-21() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  let B(x, y, t, ..a) = content(P(x, y), text(size: _fs)[#t], ..a)
  rect(P(175, 1112), P(1168, 1505), stroke: 0.8pt)
  B(872, 1130, [冲量 = 10 牛顿·秒])
  // (a)
  line(P(195, 1240), P(1155, 1240), stroke: 0.8pt)
  rect(P(347, 1165), P(477, 1240), stroke: 0.8pt)
  B(412, 1200, [#_it[m]#sub[1] = 2 kg])
  line(P(477, 1210), P(698, 1210), stroke: 0.8pt)
  B(575, 1190, [细线])
  rect(P(698, 1188), P(765, 1240), stroke: 0.8pt)
  B(731, 1165, [#_it[m]#sub[2] = ½ kg])
  line(P(775, 1210), P(872, 1210), mark: _arr, stroke: 1pt)
  B(230, 1275, [(a)])
  // (b)
  line(P(195, 1458), P(1155, 1458), stroke: 0.8pt)
  rect(P(460, 1383), P(590, 1458), stroke: 0.8pt)
  B(525, 1420, [#_it[m]#sub[1] = 2 kg])
  bezier(P(598, 1420), P(640, 1385), P(620, 1440), P(655, 1395), stroke: 0.7pt)
  line(P(480, 1362), P(580, 1362), mark: _arr, stroke: 1pt)
  B(530, 1334, [#_it[v]#sub[1] = 20 cm/s])
  rect(P(1110, 1413), P(1155, 1458), stroke: 0.8pt)
  B(1100, 1395, [#_it[m]#sub[2] = ½ kg])
  bezier(P(1000, 1430), P(1105, 1430), P(1040, 1405), P(1070, 1455), stroke: 0.7pt)
  line(P(978, 1380), P(1125, 1380), mark: _arr, stroke: 1pt)
  B(1050, 1352, [#_it[v]#sub[2] = ?])
  B(222, 1487, [(b)])
})

// 习题 32 用图（图 22-27）：假想的力–时间图
#let fig-22-27() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0155
  let P(x, y) = (x * s, -y * s)
  rect(P(183, 137), P(655, 497), stroke: 0.8pt)
  line(P(240, 165), P(240, 453), stroke: 0.8pt)
  line(P(240, 165), P(252, 165), stroke: 0.8pt)
  line(P(240, 453), P(252, 453), stroke: 0.8pt)
  line(P(228, 310), P(645, 310), stroke: 0.8pt)
  for y in (237, 380) { line(P(240, y), P(252, y), stroke: 0.8pt) }
  for x in (308, 380, 453, 525, 597) { line(P(x, 304), P(x, 316), stroke: 0.8pt) }
  rect(P(308, 237), P(597, 310), stroke: 1.4pt)
  rect(P(380, 310), P(525, 453), stroke: 1.4pt)
  content(P(214, 170), text(size: _fs)[#_it[F] +], anchor: "east")
  content(P(222, 455), text(size: _fs)[−], anchor: "east")
  content(P(222, 310), text(size: _fs)[0], anchor: "east")
  content(P(655, 310), text(size: _fs)[#_it[t]], anchor: "west", padding: 2pt)
  content(P(452, 222), text(size: _fs)[#_it[F]#sub[1–2]])
  content(P(452, 470), text(size: _fs)[#_it[F]#sub[2–1]])
})
