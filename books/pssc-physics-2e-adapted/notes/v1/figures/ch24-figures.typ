// 第 24 章 CeTZ 矢量重绘。图 24-1…24-7、24-9、24-10、24-12、24-14、24-16、24-17、24-20…24-23。
// 坐标均在原书扫描页（150 dpi 渲染图）上量取像素坐标，再乘比例尺换算为 cm；曲线按图上读点用 Catmull-Rom 样条光滑连接。
// 这些是示意图/坐标图的重绘，文字用真文字（部分英文标注译成中文），符号照原书。
#import "@preview/cetz:0.4.2": canvas, draw
#import "../lib.typ": vect

#let lw = 0.8pt
#let fs = 8pt
#let ax-stroke = 0.6pt + rgb("#555555")
#let _ah = (end: ">", fill: black, scale: 0.5)
#let _ah2 = (start: ">", end: ">", fill: black, scale: 0.5)
#let _fill-g = rgb("#d4d4d4")
#let _fill-g2 = rgb("#a9a9a9")

// Catmull-Rom 样条采样：pts 为 (x, y) 数组，返回加密后的点
#let cr(pts, n: 8) = {
  let p = (pts.first(),) + pts + (pts.last(),)
  let out = ()
  for i in range(1, p.len() - 2) {
    let (p0, p1, p2, p3) = (p.at(i - 1), p.at(i), p.at(i + 1), p.at(i + 2))
    for k in range(n) {
      let t = k / n
      let c(j) = 0.5 * (2 * p1.at(j) + (-p0.at(j) + p2.at(j)) * t
        + (2 * p0.at(j) - 5 * p1.at(j) + 4 * p2.at(j) - p3.at(j)) * t * t
        + (-p0.at(j) + 3 * p1.at(j) - 3 * p2.at(j) + p3.at(j)) * t * t * t)
      out.push((c(0), c(1)))
    }
  }
  out.push(pts.last())
  out
}

// 阴影块块（灰色矩形的简便写法）
#let _blk(a, b, col: _fill-g) = {
  import draw: *
  rect(a, b, fill: col, stroke: none)
}

// ---------- 图 24-1：物块与弹簧缓冲器（七个阶段） ----------
#let fig-24-1() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0105
  let q(x, y) = (x * s, -y * s)
  // (地面 y, 物块左 x, 物块右 x, 弹簧右端 x(=墙) , 速度标注)
  let panels = (
    (235, 553, 638),
    (375, 688, 768),
    (523, 822, 905),
    (670, 870, 950),
    (825, 762, 842),
    (970, 688, 768),
    (1110, 553, 637),
  )
  for (i, pn) in panels.enumerate() {
    let (fy, bx0, bx1) = pn
    let top = fy - 78
    // 墙与地面
    _blk(q(1040, top - 2), q(1143, fy + 10))
    _blk(q(500, fy), q(1040, fy + 10))
    line(q(500, fy), q(1143, fy), stroke: lw)
    line(q(1040, top), q(1143, top), stroke: lw)
    // 物块
    rect(q(bx0, fy - 78), q(bx1, fy), fill: white, stroke: lw)
    line(q(bx0, fy), q(bx0 + 78, fy - 78), stroke: 0.4pt)
    line(q(bx0 + 34, fy), q(bx1, fy - (bx1 - bx0 - 34)), stroke: 0.4pt)
    line(q(bx0, fy - 36), q(bx0 + 36, fy - 72), stroke: 0.4pt)
    content(q((bx0 + bx1) / 2, fy - 36), box(fill: white, inset: 1pt, text(size: fs, style: "italic")[m]))
    // 弹簧：折线
    let n = 12
    let yc = fy - 39
    let amp = 24
    let pts = ()
    for k in range(2 * n + 1) {
      let x = bx1 + (1040 - bx1) * k / (2 * n)
      let y = if k == 0 or k == 2 * n { yc } else if calc.rem(k, 2) == 1 { yc - amp } else { yc + amp }
      pts.push(q(x, y))
    }
    line(..pts, stroke: lw)
  }
  // x = 0 标记（第 1、2、6、7 阶段）
  for fy in (235, 375, 970, 1110) {
    line(q(765, fy), q(765, fy + 22), stroke: lw)
    content(q(765, fy + 32), text(size: fs)[$x = 0$])
  }
  // 速度箭头与标注
  line(q(583, 148), q(650, 148), mark: _ah, stroke: lw)
  content(q(668, 148), text(size: fs)[$v_0$])
  line(q(715, 286), q(795, 286), mark: _ah, stroke: lw)
  content(q(812, 288), text(size: fs)[$v_0$])
  line(q(897, 433), q(940, 433), mark: _ah, stroke: lw)
  content(q(955, 433), text(size: fs)[$v$])
  content(q(910, 577), text(size: fs)[$v = 0$])
  line(q(800, 726), q(737, 726), mark: _ah, stroke: lw)
  content(q(722, 726), text(size: fs)[$v$])
  line(q(765, 876), q(690, 876), mark: _ah, stroke: lw)
  content(q(675, 876), text(size: fs)[$v_0$])
  line(q(650, 1021), q(562, 1021), mark: _ah, stroke: lw)
  content(q(548, 1021), text(size: fs)[$v_0$])
  // 第 3 阶段的 x、s 标注
  line(q(765, 540), q(765, 558), stroke: lw)
  line(q(905, 530), q(905, 558), stroke: lw)
  line(q(1040, 530), q(1040, 558), stroke: lw)
  line(q(767, 547), q(840, 547), mark: (start: ">", fill: black, scale: 0.5), stroke: lw)
  line(q(868, 547), q(903, 547), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
  content(q(854, 547), text(size: fs, style: "italic")[x])
  line(q(907, 547), q(960, 547), mark: (start: ">", fill: black, scale: 0.5), stroke: lw)
  line(q(985, 547), q(1038, 547), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
  content(q(972, 547), text(size: fs, style: "italic")[s])
  // 左侧中文说明
  let cap(y, body) = content(q(150, y), box(width: 3.55cm, align(left, text(size: 7.5pt, body))), anchor: "north-west")
  cap(145, [质量为 $m$ 的物体以速率 $v_0$ 趋近弹簧缓冲器。])
  cap(250, [它撞上弹簧，开始压缩它。])
  cap(352, [当弹簧被压缩了距离 $x$、间隔成为 $s$ 时，物体的速率已降为 $v$。物体失去了动能，这些动能已作为势能储存在被压缩的弹簧里。])
  cap(608, [在最大压缩处，物体已停下来。它的全部动能都消失了。])
  cap(732, [弹簧仍在推，物体获得速率和动能。])
  cap(868, [物体回到它最初碰上弹簧的地方。它现在具有最初的速率 $v_0$ 和最初的动能。相互作用已经完成。])
  cap(1040, [物体继续以速率 $v_0$ 和它最初的动能离去。])
})

// ---------- 坐标轴辅助：像素坐标原点 (ox, oy)，比例 s ----------
#let _axes(q, ox, oy, xend, ytop) = {
  import draw: *
  line(q(ox, oy), q(xend, oy), stroke: ax-stroke)
  line(q(ox, oy), q(ox, ytop), stroke: ax-stroke)
}

// ---------- 图 24-2：好弹簧的恢复力—压缩量曲线 ----------
#let fig-24-2() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  _axes(q, 272, 505, 625, 172)
  let pts = ((272, 505), (455, 255), (470, 228), (480, 200), (485, 175))
  line(..cr(pts).map(p => q(..p)), stroke: lw + black)
  content(q(266, 515), text(size: fs)[0], anchor: "north-east")
  content(q(450, 545), text(size: fs)[压缩量])
  content(q(245, 340), std.rotate(90deg, text(size: fs)[力]))
})

// ---------- 图 24-3：压缩弹簧所做的功 = F—x 曲线下的面积 ----------
#let fig-24-3() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  _axes(q, 265, 1095, 610, 768)
  line(q(265, 1095), q(403, 905), q(403, 1095), fill: _fill-g2, stroke: none, close: true)
  let pts = ((265, 1095), (403, 905), (440, 850), (463, 805), (470, 770))
  line(..cr(pts).map(p => q(..p)), stroke: lw + black)
  line(q(403, 905), q(403, 1095), stroke: lw)
  content(q(259, 1105), text(size: fs)[0], anchor: "north-east")
  content(q(403, 1110), text(size: fs, style: "italic")[x], anchor: "north")
  content(q(450, 1158), text(size: fs)[压缩量])
  content(q(238, 940), std.rotate(90deg, text(size: fs)[力]))
})

// ---------- 图 24-4：势能—压缩量曲线 ----------
#let fig-24-4() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  _axes(q, 810, 545, 1170, 172)
  let pts = ((810, 545), (840, 538), (900, 518), (950, 470), (1000, 400), (1040, 300), (1065, 230), (1072, 175))
  line(..cr(pts).map(p => q(..p)), stroke: lw + black)
  content(q(804, 555), text(size: fs)[0], anchor: "north-east")
  content(q(1000, 565), text(size: fs)[压缩量])
  content(q(785, 400), std.rotate(90deg, text(size: fs)[势能]))
})

// ---------- 图 24-5：F = kx 的线性弹簧 ----------
#let fig-24-5() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  _axes(q, 820, 1060, 1160, 765)
  line(q(820, 1060), q(948, 1060), q(948, 857), fill: _fill-g2, stroke: none, close: true)
  line(q(820, 1060), q(1005, 765), stroke: lw + black)
  line(q(820, 857), q(1000, 857), stroke: 0.6pt)
  line(q(948, 857), q(948, 1060), stroke: lw)
  // F = kx 的标注
  line(q(980, 862), q(980, 900), mark: (start: ">", fill: black, scale: 0.5), stroke: lw)
  line(q(980, 1000), q(980, 1056), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
  content(q(980, 950), std.rotate(90deg, text(size: fs)[$F = k x$]))
  line(q(958, 1060), q(1002, 1060), stroke: 0.6pt)
  // x 标注
  line(q(822, 1070), q(822, 1085), stroke: 0.6pt)
  line(q(948, 1070), q(948, 1085), stroke: 0.6pt)
  line(q(824, 1077), q(868, 1077), mark: (start: ">", fill: black, scale: 0.5), stroke: lw)
  line(q(900, 1077), q(946, 1077), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
  content(q(884, 1077), text(size: fs, style: "italic")[x])
  content(q(806, 857), text(size: fs, style: "italic")[F], anchor: "east")
  content(q(1075, 1077), text(size: fs)[压缩量])
  content(q(795, 950), std.rotate(90deg, text(size: fs)[力]))
})

// ---------- 图 24-6：势能曲线 U、动能曲线 ½mv²、总能量 E ----------
#let fig-24-6() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0115
  let q(x, y) = (x * s, y * s)
  let a = 0.0049
  let E = 160
  line(q(-235, 0), q(215, 0), stroke: ax-stroke)
  // E 水平虚线
  line(q(-205, E), q(170, E), stroke: (dash: "dashed", paint: black, thickness: 0.6pt))
  // U 曲线
  let up = range(-209, 210, step: 11).map(x => q(x, a * x * x))
  line(..up, stroke: lw + black)
  // 动能曲线（虚线）
  let kp = range(-180, 181, step: 10).map(x => q(x, E - a * x * x))
  line(..kp, stroke: (dash: "dashed", paint: black, thickness: 0.6pt))
  // 文字
  content(q(-111, E + 22), text(size: fs)[$E = 1/2 m v^2 + U$])
  content(q(60, E + 22), text(size: fs)[$m v_0^2 slash 2$])
  content(q(-62, 104), text(size: fs)[$1/2 m v^2$])
  content(q(90, 55), text(size: fs, style: "italic")[U])
  content(q(0, -14), text(size: fs)[0])
  content(q(-105, -26), text(size: fs)[膨胀])
  content(q(105, -26), text(size: fs)[压缩])
  content(q(-190, -12), text(size: fs)[$x_2$])
  content(q(185, -12), text(size: fs)[$x_1$])
  content(q(-20, 255), std.rotate(90deg, text(size: fs)[能量]))
  line(q(8, 232), q(8, 275), stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.4))
})

// ---------- 图 24-7：两个质点的相互作用（带罩笼） ----------
#let fig-24-7() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0128
  let q(x, y) = (x * s, -y * s)
  let A(x, y) = {
    circle(q(x, y), radius: 0.13, fill: white, stroke: lw)
    line(q(x - 7, y + 7), q(x + 7, y - 7), stroke: 0.6pt)
  }
  let B(x, y) = circle(q(x, y), radius: 0.06, fill: black, stroke: none)
  let arr(x0, x1, y) = line(q(x0, y), q(x1, y), mark: _ah, stroke: lw)
  // 第一行
  A(287, 933); arr(305, 352, 933); B(478, 933)
  content(q(285, 905), text(size: fs)[$m_A$])
  content(q(478, 905), text(size: fs)[$m_B$])
  line(q(340, 948), q(340, 968), stroke: 0.6pt)
  line(q(480, 948), q(480, 968), stroke: 0.6pt)
  line(q(342, 958), q(415, 958), mark: (start: ">", fill: black, scale: 0.5), stroke: lw)
  line(q(440, 958), q(478, 958), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
  content(q(428, 958), text(size: fs, style: "italic")[d])
  // 第二行
  A(337, 980); arr(352, 400, 980); B(480, 980)
  content(q(530, 980), text(size: fs)[相互作用开始], anchor: "west")
  // 第三行
  A(430, 1040); arr(444, 488, 1040); B(512, 1038); arr(518, 534, 1038)
  // 罩笼套上，最小间隔
  A(492, 1092); B(553, 1096)
  line(q(484, 1105), q(484, 1080), q(500, 1080), q(508, 1074), q(518, 1080), q(560, 1080), q(560, 1108), stroke: 0.6pt)
  arr(545, 598, 1082)
  content(q(647, 1074), text(size: fs)[最小间隔——速度相同], anchor: "west")
  content(q(647, 1100), text(size: fs)[套上罩笼], anchor: "west")
  // 罩笼取去
  A(770, 1266); B(835, 1270)
  line(q(762, 1278), q(762, 1254), q(778, 1254), q(786, 1248), q(796, 1254), q(840, 1254), q(840, 1282), stroke: 0.6pt)
  arr(842, 870, 1250)
  content(q(940, 1262), text(size: fs)[取去罩笼], anchor: "west")
  // 罩笼取去之后
  A(845, 1325); arr(858, 892, 1325); B(918, 1325); arr(926, 952, 1325)
  A(900, 1380); arr(912, 950, 1380); B(1020, 1380); arr(1030, 1072, 1380)
})

// ---------- 图 24-9：力—间隔曲线与阴影面积 ----------
#let fig-24-9() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  _axes(q, 255, 1328, 640, 1040)
  let pts = ((285, 1060), (300, 1075), (330, 1105), (370, 1150), (410, 1175), (460, 1209), (520, 1236), (580, 1258), (615, 1282), (628, 1305), (626, 1325))
  let cv = cr(pts).map(p => q(..p))
  // 阴影：x >= 458 的部分
  let sel = cr(pts).filter(p => p.at(0) >= 458).map(p => q(..p))
  line(q(458, 1328), ..sel, q(626, 1328), fill: _fill-g2, stroke: none, close: true)
  line(..cv, stroke: lw + black)
  line(q(458, 1209), q(458, 1328), stroke: lw)
  content(q(458, 1342), text(size: fs, style: "italic")[s], anchor: "north")
  content(q(440, 1372), text(size: fs)[间隔])
  content(q(232, 1190), std.rotate(90deg, text(size: fs)[力]))
})

// ---------- 图 24-10：物体 A、B 的弹性相互作用 ----------
#let fig-24-10() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0105
  let q(x, y) = (x * s, -y * s)
  let gray = rgb("#999999")
  // A 的径迹（浅灰）
  line(..cr(((175, 308), (350, 275), (535, 240), (745, 185), (895, 100))).map(p => q(..p)), stroke: 0.6pt + gray, mark: (end: ">", fill: gray, scale: 0.5))
  // A、B 及其后来的位置
  circle(q(535, 240), radius: 25 * s, fill: white, stroke: lw)
  content(q(535, 242), text(size: fs)[A])
  circle(q(745, 183), radius: 25 * s, fill: white, stroke: (dash: "dashed", thickness: 0.6pt))
  content(q(745, 185), text(size: fs)[A])
  circle(q(243, 830), radius: 25 * s, fill: white, stroke: lw)
  content(q(243, 832), text(size: fs)[B])
  circle(q(360, 965), radius: 25 * s, fill: white, stroke: (dash: "dashed", thickness: 0.6pt))
  content(q(360, 967), text(size: fs)[B])
  // 力
  line(q(558, 195), q(612, 75), stroke: 1.8pt, mark: (end: ">", fill: black, scale: 0.7))
  content(q(520, 105), text(size: fs)[$vect(F)_(B-A)$])
  line(q(228, 880), q(170, 1005), stroke: 1.8pt, mark: (end: ">", fill: black, scale: 0.7))
  content(q(125, 925), text(size: fs)[$vect(F)_(A-B)$])
  // 位移 v Δt
  line(q(550, 288), q(758, 225), stroke: 1.1pt, mark: (end: ">", fill: black, scale: 0.6))
  content(q(640, 205), text(size: fs)[$vect(v)_A Delta t$])
  line(q(758, 225), q(690, 355), stroke: (dash: "dashed", thickness: 0.6pt, paint: gray))
  line(q(550, 288), q(690, 355), stroke: (dash: "dashed", thickness: 0.6pt, paint: gray))
  content(q(770, 310), text(size: fs)[$Delta vect(s)_A$])
  line(q(285, 805), q(395, 930), stroke: 1.1pt, mark: (end: ">", fill: black, scale: 0.6))
  content(q(268, 905), text(size: fs)[$vect(v)_B Delta t$])
  content(q(500, 905), text(size: fs)[$Delta vect(s)_B$])
  // 间隔 s
  line(q(453, 213), q(182, 822), mark: _ah2, stroke: 0.7pt)
  line(q(440, 200), q(487, 218), stroke: 0.7pt)
  line(q(160, 790), q(207, 802), stroke: 0.7pt)
  content(q(330, 478), box(fill: white, inset: 1pt, text(size: fs, style: "italic")[s]))
  line(q(862, 243), q(478, 1048), mark: _ah2, stroke: 0.7pt)
  line(q(785, 198), q(882, 248), stroke: 0.7pt)
  line(q(400, 1010), q(470, 1045), stroke: 0.7pt)
  content(q(730, 625), box(fill: white, inset: 1pt, text(size: fs)[$s + Delta s_A + Delta s_B$]))
})

// ---------- 图 24-12：地面附近的势能、动能与总能量 ----------
#let fig-24-12() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0150
  let q(x, y) = (x * s, -y * s)
  let dash = (dash: "dashed", paint: black, thickness: 0.6pt)
  _axes(q, 793, 1253, 1190, 1008)
  line(q(793, 1045), q(1190, 1045), stroke: dash)
  line(q(793, 1212), q(1185, 1045), stroke: lw + black)
  line(q(793, 1090), q(1185, 1253), stroke: dash)
  content(q(900, 1021), text(size: fs)[总能量 $E = U + E_K$], anchor: "west")
  content(q(850, 1066), text(size: fs)[势能], anchor: "west")
  content(q(850, 1090), text(size: fs)[$U = U_0 + m g h$], anchor: "west")
  line(q(960, 1072), q(1050, 1092), mark: _ah, stroke: 0.6pt)
  content(q(1090, 1160), text(size: fs)[动能 $E_K$], anchor: "west")
  line(q(1085, 1160), q(1020, 1135), mark: _ah, stroke: 0.6pt)
  content(q(788, 1090), text(size: fs)[$E_"Kmax"$], anchor: "east")
  content(q(786, 1214), text(size: fs)[$U_0$], anchor: "east")
  content(q(793, 1268), text(size: fs)[0])
  content(q(1175, 1270), text(size: fs)[$h_"max"$])
  content(q(985, 1293), text(size: fs)[高度])
  content(q(738, 1150), std.rotate(90deg, text(size: fs)[能量]))
})

// ---------- 图 24-14：引力—距离曲线 ----------
#let fig-24-14() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  _axes(q, 810, 545, 1175, 185)
  let pts = ((900, 185), (910, 240), (925, 310), (945, 385), (970, 435), (1000, 468), (1040, 492), (1100, 515), (1170, 530))
  let cvp = cr(pts)
  let sel = cvp.filter(p => p.at(0) >= 990).map(p => q(..p))
  line(q(990, 545), ..sel, q(1170, 545), fill: _fill-g2, stroke: none, close: true)
  line(..cvp.map(p => q(..p)), stroke: lw + black)
  line(q(955, 410), q(955, 545), stroke: (dash: "dashed", thickness: 0.6pt))
  line(q(990, 462), q(990, 545), stroke: (dash: "dashed", thickness: 0.6pt))
  content(q(950, 560), text(size: fs)[$r'$])
  content(q(990, 560), text(size: fs, style: "italic")[r])
  content(q(1000, 588), text(size: fs)[间隔])
  content(q(787, 365), std.rotate(90deg, text(size: fs)[引力（吸引力）]))
})

// ---------- 图 24-16：习题 5 的力—压缩量曲线 ----------
#let fig-24-16() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  let X(c) = 845 + c * 810            // 压缩量（m）-> 像素 x
  let Y(f) = 1393 - f * 80.5          // 力（N）-> 像素 y
  line(q(845, 1393), q(1182, 1393), stroke: lw)
  line(q(845, 1393), q(845, 1020), stroke: lw)
  line(q(X(0.4), 1393), q(X(0.4), 1020), stroke: lw)
  let pts = ((0, 0), (0.1, 1), (0.2, 2), (0.3, 4), (0.33, 4.8)).map(p => (X(p.at(0)), Y(p.at(1))))
  line(q(..pts.at(0)), q(..pts.at(1)), q(..pts.at(2)), q(..pts.at(3)), q(..pts.at(4)), stroke: 1.6pt + black)
  for (f, cx) in ((1, 0.1), (2, 0.2), (3, 0.25), (4, 0.3)) {
    line(q(845, Y(f)), q(X(cx), Y(f)), stroke: lw)
    content(q(835, Y(f)), text(size: fs)[#f], anchor: "east")
  }
  for c in (0.1, 0.2, 0.3) {
    line(q(X(c), 1393), q(X(c), Y(if c == 0.1 { 1 } else if c == 0.2 { 2 } else { 4 })), stroke: lw)
  }
  content(q(835, 1393), text(size: fs)[0], anchor: "east")
  for c in (0, 0.1, 0.2, 0.3, 0.4) {
    content(q(X(c), 1410), text(size: fs)[#c], anchor: "north")
  }
  content(q(1010, 1450), text(size: fs)[压缩量（米）])
  content(q(800, 1210), std.rotate(90deg, text(size: fs)[力（牛顿）]))
})

// ---------- 图 24-17：习题 7 的三条力—压缩量曲线 ----------
#let _loop-axes(q, ox, oy, xs, ymax-px) = {
  import draw: *
  line(q(ox, oy), q(ox + 3 * xs - 8, oy), stroke: lw)       // 横轴（到 0.3 m 处）
  line(q(ox, oy), q(ox, ymax-px), stroke: lw)
  for c in (1, 2, 3) {
    line(q(ox + c * xs, oy), q(ox + c * xs, oy - 36), stroke: lw)
    content(q(ox + c * xs, oy + 18), text(size: fs)[0.#c], anchor: "north")
  }
  content(q(ox, oy + 18), text(size: fs)[0], anchor: "north")
  for (f, py) in ((200, oy - 108), (400, oy - 216), (600, oy - 324)) {
    line(q(ox, py), q(ox + 28, py), stroke: lw)
    content(q(ox - 8, py), text(size: fs)[#f], anchor: "east")
  }
  content(q(ox + 1.5 * xs, oy + 80), text(size: fs)[米])
  content(q(ox - 80, oy - 160), std.rotate(90deg, text(size: fs)[牛顿]))
  line(q(ox - 62, oy - 215), q(ox - 62, oy - 250), stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.4))
}
#let _mid-arrow(q, a, b) = {
  import draw: *
  line(q(..a), q(..b), mark: (end: ">", fill: black, scale: 0.55), stroke: lw)
}

#let fig-24-17() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0105
  // 为简便，三个面板各自用自己的 q 函数
  let panel(ox, oy, xs, shift) = {
    let q = (x, y) => ((x - ox) * s + shift, -(y - oy) * s)
    q
  }
  // ---- (a) ----
  {
    let q = panel(210, 378, 201, 0)
    let up = ((210, 378), (230, 345), (260, 305), (300, 266), (345, 237), (395, 211), (450, 188), (510, 166), (560, 152), (595, 153), (612, 172), (615, 185))
    let dn = ((615, 185), (612, 205), (595, 235), (560, 267), (520, 290), (475, 310), (420, 328), (350, 350), (280, 368), (210, 378))
    let dnc = cr(dn)
    line(..dnc.map(p => q(..p)), q(612, 378), fill: _fill-g, stroke: none, close: true)
    line(q(612, 185), q(612, 378), stroke: lw)
    line(..cr(up).map(p => q(..p)), stroke: 1.4pt + black)
    line(..dnc.map(p => q(..p)), stroke: 1.4pt + black)
    _mid-arrow(q, (380, 219), (400, 209))
    _mid-arrow(q, (495, 301), (465, 312))
    // 坐标轴
    line(q(210, 378), q(812, 378), stroke: lw)
    line(q(210, 378), q(210, 54), stroke: lw)
    for (cx, lab) in ((410, "0.1"), (612, "0.2"), (812, "0.3")) {
      line(q(cx, 378), q(cx, 345), stroke: lw)
      content(q(cx, 395), text(size: fs)[#lab], anchor: "north")
    }
    content(q(210, 395), text(size: fs)[0], anchor: "north")
    for (lab, py) in (("200", 270), ("400", 162), ("600", 54)) {
      line(q(210, py), q(240, py), stroke: lw)
      content(q(200, py), text(size: fs)[#lab], anchor: "east")
    }
    content(q(410, 450), text(size: fs)[米])
    content(q(95, 215), std.rotate(90deg, text(size: fs)[牛顿]))
    content(q(440, 35), text(size: fs)[(a)])
  }
  // ---- (b) ----（右移 7.5 cm）
  {
    let q = panel(203, 378, 201, 7.6)
    let cvp = cr(((203, 378), (230, 335), (270, 290), (330, 250), (380, 225), (440, 208), (500, 192), (560, 175), (640, 150)))
    // 阴影：曲线下方、高度不超过 300 N（像素 215）
    let capped = cvp.filter(p => p.at(0) <= 612).map(p => (p.at(0), calc.max(p.at(1), 215)))
    line(..capped.map(p => q(..p)), q(612, 378), fill: _fill-g, stroke: none, close: true)
    line(q(612, 215), q(612, 378), stroke: lw)
    line(..cvp.map(p => q(..p)), stroke: 1.4pt + black)
    _mid-arrow(q, (428, 211), (452, 205))
    _mid-arrow(q, (330, 262), (305, 280))
    line(q(203, 378), q(805, 378), stroke: lw)
    line(q(203, 378), q(203, 54), stroke: lw)
    for (cx, lab) in ((405, "0.1"), (612, "0.2"), (805, "0.3")) {
      line(q(cx, 378), q(cx, 345), stroke: lw)
      content(q(cx, 395), text(size: fs)[#lab], anchor: "north")
    }
    content(q(203, 395), text(size: fs)[0], anchor: "north")
    for (lab, py) in (("200", 270), ("400", 162), ("600", 54)) {
      line(q(203, py), q(233, py), stroke: lw)
      content(q(193, py), text(size: fs)[#lab], anchor: "east")
    }
    content(q(405, 450), text(size: fs)[米])
    content(q(90, 215), std.rotate(90deg, text(size: fs)[牛顿]))
    content(q(440, 35), text(size: fs)[(b)])
  }
  // ---- (c) ----（放在下方居中）
  {
    let q = panel(180, 378, 201, 3.8)
    let dy = 5.2
    let q2 = (x, y) => { let r = q(x, y); (r.at(0), r.at(1) - dy) }
    let out = ((180, 378), (280, 330), (470, 232), (520, 200), (555, 155), (582, 110), (585, 85))
    let top = ((585, 85), (560, 50), (530, 45), (490, 60), (440, 95), (385, 135))
    let outc = cr(out)
    line(..outc.map(p => q2(..p)), q2(585, 378), fill: _fill-g, stroke: none, close: true)
    line(q2(585, 85), q2(585, 378), stroke: lw)
    line(..outc.map(p => q2(..p)), stroke: 1.4pt + black)
    line(..cr(top).map(p => q2(..p)), stroke: 1.4pt + black)
    line(q2(385, 135), q2(180, 378), stroke: 1.4pt + black)
    _mid-arrow(q2, (448, 242), (480, 226))
    _mid-arrow(q2, (400, 118), (378, 138))
    line(q2(180, 378), q2(788, 378), stroke: lw)
    line(q2(180, 378), q2(180, 54), stroke: lw)
    for (cx, lab) in ((382, "0.1"), (585, "0.2"), (788, "0.3")) {
      line(q2(cx, 378), q2(cx, 345), stroke: lw)
      content(q2(cx, 395), text(size: fs)[#lab], anchor: "north")
    }
    content(q2(180, 395), text(size: fs)[0], anchor: "north")
    for (lab, py) in (("200", 270), ("400", 162), ("600", 54)) {
      line(q2(180, py), q2(210, py), stroke: lw)
      content(q2(170, py), text(size: fs)[#lab], anchor: "east")
    }
    content(q2(382, 450), text(size: fs)[米])
    content(q2(70, 215), std.rotate(90deg, text(size: fs)[牛顿]))
    content(q2(380, 20), text(size: fs)[(c)])
  }
})

// ---------- 图 24-20：习题 16 的位移—时间曲线 ----------
#let fig-24-20() = canvas(length: 1cm, {
  import draw: *
  let X(t) = t * 55.0              // 0.24 s -> 13.2 cm
  let Y(d) = d * 38.0              // 0.30 m -> 11.4 cm
  let thin = 0.25pt + rgb("#777777")
  let mid = 0.55pt + rgb("#444444")
  // 网格：竖线每 0.01 s，横线每 0.01 m
  for i in range(0, 25) {
    let t = i * 0.01
    line((X(t), 0), (X(t), Y(0.30)), stroke: if calc.rem(i, 4) == 0 { mid } else { thin })
  }
  for j in range(0, 31) {
    let d = j * 0.01
    line((0, Y(d)), (X(0.24), Y(d)), stroke: if calc.rem(j, 5) == 0 { mid } else { thin })
  }
  rect((0, 0), (X(0.24), Y(0.30)), stroke: 0.8pt)
  // 曲线（1 kg、3 kg）：读数点见各点坐标
  let k1 = ((0, 0.100), (0.02, 0.1007), (0.04, 0.1061), (0.06, 0.1149), (0.08, 0.1279), (0.10, 0.1445), (0.12, 0.1649), (0.14, 0.1886), (0.16, 0.2156), (0.18, 0.2443), (0.20, 0.2739), (0.218, 0.300))
  let k3 = ((0, 0), (0.01, 0.0093), (0.02, 0.019), (0.04, 0.0374), (0.06, 0.054), (0.08, 0.0696), (0.10, 0.0841), (0.12, 0.0978), (0.14, 0.1095), (0.16, 0.1215), (0.18, 0.1322), (0.20, 0.1431), (0.22, 0.154), (0.24, 0.1644))
  line(..cr(k1).map(p => (X(p.at(0)), Y(p.at(1)))), stroke: 1.8pt + black)
  line(..cr(k3).map(p => (X(p.at(0)), Y(p.at(1)))), stroke: 1.8pt + black)
  // 标注
  content((X(0.19), Y(0.255)), box(fill: white, inset: 2pt, text(size: fs)[1 kg 的物体]), anchor: "west")
  line((X(0.19), Y(0.255)), (X(0.1835), Y(0.2435)), stroke: 0.6pt, mark: _ah)
  content((X(0.178), Y(0.117)), box(fill: white, inset: 2pt, text(size: fs)[3 kg 的物体]), anchor: "west")
  line((X(0.178), Y(0.117)), (X(0.171), Y(0.1275)), stroke: 0.6pt, mark: _ah)
  // d 的标注
  line((X(0.168), Y(0.222)), (X(0.168), Y(0.126)), mark: _ah2, stroke: 0.8pt)
  content((X(0.168), Y(0.175)), box(fill: white, inset: 1pt, text(size: fs, style: "italic")[d]))
  line((X(0.003), Y(0.005)), (X(0.003), Y(0.096)), mark: _ah2, stroke: 0.8pt)
  content((X(0.003), Y(0.05)), box(fill: white, inset: 1pt, text(size: fs, style: "italic")[d]))
  // 坐标刻度
  for i in range(0, 7) {
    content((X(i * 0.04), -0.15), text(size: fs)[#calc.round(i * 0.04, digits: 2)], anchor: "north")
  }
  for (d, lab) in ((0, "0"), (0.10, "0.10"), (0.20, "0.20"), (0.30, "0.30")) {
    content((-0.15, Y(d)), text(size: fs)[#lab], anchor: "east")
  }
  content((X(0.12), -0.85), text(size: fs)[时间（秒）])
  content((-1.5, Y(0.15)), std.rotate(90deg, text(size: fs)[位移（米）]))
})

// ---------- 图 24-21：习题 18 的“势阱” ----------
#let fig-24-21() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  let pts = ((415, 270), (440, 285), (470, 328), (520, 380), (580, 440), (630, 480), (672, 495), (710, 490), (770, 455))
  line(q(240, 270), q(415, 270), stroke: 1.3pt)
  line(..cr(pts).map(p => q(..p)), stroke: 1.3pt)
  line(q(770, 455), q(1085, 145), stroke: 1.3pt)
  // 水平参考线
  line(q(415, 270), q(700, 270), stroke: 0.6pt)
  line(q(520, 380), q(612, 380), stroke: 0.6pt)
  line(q(960, 270), q(1092, 270), stroke: 0.6pt)
  // 小球 P
  circle(q(518, 375), radius: 0.17, fill: white, stroke: lw)
  content(q(488, 376), text(size: fs, style: "italic")[P])
  // 0.5 m
  line(q(575, 272), q(575, 378), mark: _ah2, stroke: 0.7pt)
  content(q(610, 335), text(size: fs)[0.5 m], anchor: "west")
  // 1 m
  line(q(675, 272), q(675, 493), mark: _ah2, stroke: 0.7pt)
  content(q(690, 395), text(size: fs)[1 m], anchor: "west")
  // 45 度
  content(q(1030, 238), text(size: fs)[$45°$])
  line(q(1040, 262), q(1040, 272), stroke: 0.5pt)
})

// ---------- 图 24-22：习题 21 的小球与弹簧 ----------
#let fig-24-22() = canvas(length: 1cm, {
  import draw: *
  let s = 0.02
  let q(x, y) = (x * s, -y * s)
  circle(q(968, 225), radius: 33 * s, fill: white, stroke: lw)
  content(q(968, 225), text(size: fs, style: "italic")[m])
  // 底板
  line(q(880, 485), q(1040, 485), q(1040, 410), q(1000, 410), stroke: lw)
  line(q(880, 485), q(915, 440), stroke: lw)
  // 弹簧：椭圆线圈
  for k in range(0, 8) {
    let y = 350 + k * 17
    arc(q(970, y), start: 0deg, stop: 360deg, radius: (28 * s, 9 * s), stroke: lw)
  }
  // h
  line(q(1000, 252), q(1048, 252), stroke: 0.6pt)
  line(q(1028, 256), q(1028, 340), mark: _ah, stroke: lw)
  content(q(1028, 296), box(fill: white, inset: 1pt, text(size: fs, style: "italic")[h]))
  // x
  line(q(1005, 380), q(1050, 380), stroke: 0.6pt)
  line(q(1028, 345), q(1028, 378), mark: (start: ">", end: ">", fill: black, scale: 0.4), stroke: lw)
  content(q(1045, 362), text(size: fs, style: "italic")[x], anchor: "west")
})

// ---------- 图 24-23：习题 30 的地球与卫星 ----------
#let fig-24-23() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let q(x, y) = (x * s, -y * s)
  circle(q(983, 1300), radius: 175 * s, stroke: lw)
  circle(q(983, 1297), radius: 9 * s, fill: white, stroke: lw)
  content(q(983, 1268), text(size: fs)[太阳])
  circle(q(808, 1300), radius: 0.11, fill: black, stroke: none)
  content(q(822, 1306), text(size: fs)[地球], anchor: "west")
  circle(q(1158, 1300), radius: 0.11, fill: black, stroke: none)
  content(q(1148, 1306), text(size: fs)[卫星], anchor: "east")
})
