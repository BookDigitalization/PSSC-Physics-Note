// 第 23 章插图（CeTZ 重绘）：图 23-4、23-5、23-7、23-8、23-9、23-10、23-11、23-12a/b、23-13、23-14、23-15、23-16、23-18、23-19、23-20
// 坐标取自扫描页（150 dpi）上量得的像素位置（y 向下），经 P(x, y) 换算；曲线按图上读出的点画。
// 图 23-8 的位置与速度由等力模型（m1 = 3 m2）数值算出，与原图逐行对照。
#import "@preview/cetz:0.4.2": canvas, draw

#let _arr = (end: ">", fill: black, scale: 0.6)
#let _arr2 = (start: ">", end: ">", fill: black, scale: 0.6)
#let _fs = 8.5pt
#let _s = 0.0125
#let _P(x, y) = (x * _s, -y * _s)
#let _it(b) = text(size: _fs, style: "italic")[#b]
#let _vec(b) = text(size: _fs)[$bold(arrow(#b))$]

// ---------- 图 23-4 ----------
#let fig-23-4() = canvas(length: 1cm, {
  import draw: *
  let P = _P
  line(P(265, 243), P(1165, 243), stroke: 1pt)
  for x in range(270, 1165, step: 14) { line(P(x, 243), P(x - 8, 252), stroke: 0.4pt) }
  rect(P(427, 195), P(523, 243), fill: luma(225), stroke: 0.8pt)
  content(P(475, 219), text(size: _fs, style: "italic")[m])
  line(P(345, 213), P(427, 213), mark: _arr, stroke: 1.4pt)
  content(P(358, 196), _vec($F$))
  content(P(574, 218), text(size: _fs)[$v = 0$])
  rect(P(862, 195), P(962, 243), fill: luma(200), stroke: 0.8pt)
  content(P(912, 219), text(size: _fs, style: "italic")[m])
  line(P(782, 213), P(862, 213), mark: _arr, stroke: 1.4pt)
  content(P(796, 196), _vec($F$))
  line(P(950, 172), P(1010, 172), mark: _arr, stroke: 1.4pt)
  content(P(975, 155), _vec($v$))
  line(P(470, 135), P(470, 195), stroke: 0.6pt)
  line(P(915, 135), P(915, 195), stroke: 0.6pt)
  line(P(472, 150), P(912, 150), mark: _arr2, stroke: 0.6pt)
  content(P(690, 150), _it[x], frame: "rect", fill: white, stroke: none, padding: 2pt)
  line(P(470, 243), P(470, 285), stroke: 0.5pt)
  line(P(915, 243), P(915, 285), stroke: 0.5pt)
  content(P(470, 308), text(size: _fs)[$E_K = 0$])
  content(P(915, 308), text(size: _fs)[$E_K = (m v^2) / 2 = F x$])
})

// ---------- 图 23-5 ----------
#let fig-23-5() = canvas(length: 1cm, {
  import draw: *
  // 坐标取自扫描页 110 dpi 裁剪图（y 向下，基线 y = 372）
  let s = 0.02
  let P(x, y) = (x * s, (372 - y) * s)
  line(P(28, 372), P(28, 30), stroke: 0.9pt)
  line(P(28, 372), P(555, 372), stroke: 0.9pt)
  content(P(12, 200), text(size: _fs, weight: "bold")[力], angle: 90deg)
  content(P(420, 432), text(size: _fs, weight: "bold")[位置 $x$])
  let xs = (143, 190, 238, 288, 335, 383, 432, 483)
  let tops = (200, 200, 200, 205, 224, 230, 222)
  let fills = (luma(185), luma(225), luma(195), luma(230), luma(185), luma(225), luma(190))
  for i in range(0, 7) {
    rect(P(xs.at(i), 372), P(xs.at(i + 1), tops.at(i)), fill: fills.at(i), stroke: 0.4pt + luma(120))
  }
  // 曲线：左端略高，向右缓降到谷底，末端回升
  let cp = ((105, 180), (143, 175), (190, 182), (240, 196), (290, 208), (335, 223), (385, 231), (435, 232), (480, 224), (512, 205))
  line(..cp.map(p => P(..p)), stroke: 1.8pt)
  // 标出 A、B、C 三个窄矩形：上段线、白底标签、下段箭头
  let ab = (("A", 0), ("B", 1), ("C", 2))
  for (n, i) in ab {
    let c = (xs.at(i) + xs.at(i + 1)) / 2
    line(P(c, 200), P(c, 266), stroke: 0.8pt, mark: (start: ">", fill: black, scale: 0.6))
    rect(P(xs.at(i) + 1, 318), P(xs.at(i + 1) - 1, 266), fill: white, stroke: none)
    content(P(c, 292), text(size: 7pt)[$F_#n$])
    line(P(c, 318), P(c, 372), stroke: 0.8pt, mark: _arr)
  }
  for x in (143, 190, 238, 288) { line(P(x, 372), P(x, 405), stroke: 0.6pt) }
  line(P(145, 392), P(286, 392), mark: _arr2, stroke: 0.5pt)
  content(P(166, 420), text(size: 7pt)[$Delta x_A$])
  content(P(214, 420), text(size: 7pt)[$Delta x_B$])
  content(P(263, 420), text(size: 7pt)[$Delta x_C$])
  content(P(137, 388), text(size: 7pt)[$x_1$], anchor: "east")
  content(P(483, 388), text(size: 7pt)[$x_2$], anchor: "north-west")
})

// ---------- 图 23-7 与 23-11：阶跃力随间距的曲线 ----------
#let fig-23-7() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(758, 1052), P(1240, 1412), fill: luma(238), stroke: none)
  line(P(797, 1100), P(797, 1345), stroke: 0.6pt + luma(160))
  line(P(797, 1130), P(1068, 1130), stroke: 1.6pt)
  line(P(1068, 1130), P(1068, 1345), stroke: 1.6pt)
  line(P(1068, 1345), P(1200, 1345), stroke: 1.6pt)
  line(P(797, 1345), P(1068, 1345), stroke: 0.6pt + luma(160))
  line(P(850, 1343), P(850, 1132), mark: _arr2, stroke: 0.6pt)
  content(P(850, 1240), _it[F], frame: "rect", fill: luma(238), stroke: none, padding: 2pt)
  line(P(797, 1362), P(1066, 1362), mark: _arr2, stroke: 0.6pt)
  content(P(930, 1362), _it[d], frame: "rect", fill: luma(238), stroke: none, padding: 2pt)
  line(P(797, 1350), P(797, 1372), stroke: 0.6pt)
  line(P(1068, 1350), P(1068, 1372), stroke: 0.6pt)
  content(P(780, 1090), text(size: _fs, weight: "bold")[力], angle: 90deg)
  content(P(1150, 1360), text(size: _fs, weight: "bold")[间距])
})

#let fig-23-11() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(192, 143), P(666, 400), fill: luma(238), stroke: none)
  rect(P(428, 177), P(486, 325), fill: luma(200), stroke: none)
  line(P(280, 325), P(280, 150), stroke: 0.8pt)
  line(P(280, 325), P(630, 325), stroke: 0.8pt)
  line(P(283, 178), P(570, 178), stroke: 1.6pt)
  line(P(570, 178), P(570, 325), stroke: 1.6pt)
  line(P(570, 325), P(630, 325), stroke: 1.6pt)
  line(P(400, 325), P(400, 180), mark: _arr2, stroke: 0.6pt)
  content(P(400, 255), _it[F], frame: "rect", fill: luma(238), stroke: none, padding: 2pt)
  line(P(402, 155), P(428, 155), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.6pt)
  line(P(512, 155), P(486, 155), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.6pt)
  content(P(457, 155), text(size: _fs)[$Delta s$])
  content(P(428, 335), text(size: _fs)[$s$], anchor: "north")
  content(P(500, 335), text(size: _fs)[$s + Delta s$], anchor: "north-west")
  content(P(580, 335), text(size: _fs)[$d$], anchor: "north-west")
  content(P(240, 245), text(size: _fs, weight: "bold")[力], angle: 90deg)
  content(P(430, 368), text(size: _fs, weight: "bold")[间距], anchor: "north")
})

// ---------- 图 23-8：m1 = 3 m2 的阶跃力碰撞，各时刻的位置与速度 ----------
#let fig-23-8() = canvas(length: 1cm, {
  import draw: *
  let u = 0.5          // 每个位置单位（= m1 一个时间间隔内的位移）对应 cm
  let dy = 0.46        // 行距
  let d0 = 9.8         // 作用距离 d（位置单位）
  let T = 9.5          // 作用持续时间（时间间隔）
  let a1 = -0.0526     // m1 的加速度
  let a2 = 0.158       // m2 的加速度
  let pos1(t) = if t <= 0 { t } else if t <= T { t + a1 * t * t / 2 } else { T + a1 * T * T / 2 + (1 + a1 * T) * (t - T) }
  let vel1(t) = if t <= 0 { 1.0 } else if t <= T { 1 + a1 * t } else { 1 + a1 * T }
  let pos2(t) = if t <= 0 { d0 } else if t <= T { d0 + a2 * t * t / 2 } else { d0 + a2 * T * T / 2 + a2 * T * (t - T) }
  let vel2(t) = if t <= 0 { 0.0 } else if t <= T { a2 * t } else { a2 * T }
  let L = 1.9          // 速度箭头：每个速度单位对应的位置单位长
  rect((-3.6, 1.0), (d0 * u + 7.0, -14 * dy - 1.1), fill: luma(238), stroke: none)
  for k in range(0, 15) {
    let t = k - 2
    let y = -k * dy
    line((-3.0, y), (d0 * u + 6.8, y), stroke: 0.25pt + luma(215))
    content((-3.2, y), text(size: 7pt)[#t], anchor: "east")
    let x1 = pos1(t) * u
    let x2 = pos2(t) * u
    circle((x1, y), radius: 0.07, fill: black, stroke: none)
    line((x1, y), (x1 + vel1(t) * L * u, y), mark: (end: ">", fill: black, scale: 0.4), stroke: 0.9pt)
    circle((x2, y), radius: 0.07, fill: black, stroke: none)
    if vel2(t) > 0.01 {
      line((x2, y), (x2 + vel2(t) * L * u, y), mark: (end: ">", fill: black, scale: 0.4), stroke: 0.9pt)
    }
  }
  // 标注
  content((pos1(-2) * u - 0.1, 0.38), text(size: 7pt)[$m_1$], anchor: "south-east")
  content((pos1(-2) * u + 0.45, 0.38), text(size: 7pt)[$bold(arrow(v))_1$], anchor: "south")
  content((pos2(-2) * u, 0.38), text(size: 7pt)[$m_2$], anchor: "south")
  // 开始时的 d
  let y0 = -2 * dy
  line((pos1(0) * u, y0 - 0.2), (pos2(0) * u, y0 - 0.2), mark: _arr2, stroke: 0.5pt)
  content((pos1(0) * u + 1.8, y0 - 0.2), text(size: 7pt)[$d$], frame: "rect", fill: luma(238), stroke: none, padding: 1pt)
  content((pos2(0) * u + 0.25, y0 - 0.05), text(size: 7pt)[作用开始], anchor: "west")
  // 结束时的 d
  let ye = -(T + 2) * dy - 0.2
  line((pos1(T) * u, ye), (pos2(T) * u, ye), mark: _arr2, stroke: 0.5pt)
  content(((pos1(T) * 0.6 + pos2(T) * 0.4) * u, ye), text(size: 7pt)[$d$], frame: "rect", fill: luma(238), stroke: none, padding: 1pt)
  content(((pos1(T) * 0.25 + pos2(T) * 0.75) * u, ye), text(size: 7pt)[作用结束], frame: "rect", fill: luma(238), stroke: none, padding: 1pt)
  content((pos1(12) * u + 0.15, -14 * dy - 0.25), text(size: 7pt)[$bold(arrow(v))'_1$], anchor: "west")
  content((pos2(12) * u + 0.7, -14 * dy - 0.25), text(size: 7pt)[$bold(arrow(v))'_2$], anchor: "north")
  content((d0 * u / 2 + 0.3, -14 * dy - 0.85), text(size: _fs, weight: "bold")[位置])
  content((-3.5, -7 * dy), text(size: _fs, weight: "bold")[时间 $arrow.b$], angle: 90deg)
})

// ---------- 图 23-9 ----------
#let fig-23-9() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  rect(P(760, 1128), P(1245, 1370), fill: luma(238), stroke: none)
  line(P(795, 1128 + 5), P(795, 1360), stroke: (thickness: 0.4pt, dash: "dotted"))
  line(P(1100, 1155), P(1100, 1340), stroke: (thickness: 0.4pt, dash: "dotted"))
  // 上行：作用开始
  circle(P(795, 1177), radius: 0.12, fill: black, stroke: none)
  circle(P(965, 1177), radius: 0.12, fill: black, stroke: none)
  content(P(795, 1152), text(size: 7.5pt)[$m_1$])
  content(P(965, 1152), text(size: 7.5pt)[$m_2$])
  line(P(797, 1177), P(963, 1177), mark: _arr2, stroke: 0.6pt)
  line(P(967, 1177), P(1098, 1177), mark: _arr2, stroke: 0.6pt)
  content(P(880, 1192), text(size: 7.5pt)[$d$])
  content(P(1034, 1205), text(size: 7.5pt)[$m_2$ 移动的距离])
  content(P(1127, 1167), text(size: 7.5pt)[作用开始], anchor: "west")
  // 下行：作用结束
  circle(P(925, 1320), radius: 0.12, fill: black, stroke: none)
  circle(P(1100, 1320), radius: 0.12, fill: black, stroke: none)
  content(P(925, 1344), text(size: 7.5pt)[$m_1$])
  content(P(1100, 1344), text(size: 7.5pt)[$m_2$], anchor: "north-west")
  line(P(797, 1320), P(923, 1320), mark: _arr2, stroke: 0.6pt)
  line(P(927, 1320), P(1098, 1320), mark: _arr2, stroke: 0.6pt)
  content(P(870, 1304), text(size: 7.5pt)[$m_1$ 移动的距离])
  content(P(1018, 1306), text(size: 7.5pt)[$d$])
  content(P(1127, 1314), text(size: 7.5pt)[作用结束], anchor: "west")
})

// ---------- 图 23-10 ----------
#let fig-23-10() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(762, 1056), P(1240, 1318), fill: luma(238), stroke: none)
  line(P(797, 1100), P(797, 1285), stroke: (thickness: 0.4pt, dash: "dotted"))
  line(P(1095, 1130), P(1095, 1285), stroke: (thickness: 0.4pt, dash: "dotted"))
  // 上行
  circle(P(797, 1128), radius: 0.12, fill: black, stroke: none)
  circle(P(1010, 1128), radius: 0.12, fill: black, stroke: none)
  content(P(797, 1103), text(size: 7.5pt)[$m_1$])
  content(P(1010, 1103), text(size: 7.5pt)[$m_2$])
  line(P(799, 1128), P(1008, 1128), mark: _arr2, stroke: 0.6pt)
  content(P(905, 1128), text(size: 7.5pt)[$s$], frame: "rect", fill: luma(238), stroke: none, padding: 2pt)
  line(P(1012, 1135), P(1093, 1135), mark: _arr2, stroke: 0.6pt)
  content(P(1052, 1150), text(size: 7.5pt)[$Delta x_2$])
  content(P(1127, 1128), text(size: 7.5pt, align(left)[在时间间隔\ 开始时]), anchor: "west")
  // 下行
  circle(P(923, 1272), radius: 0.12, fill: black, stroke: none)
  circle(P(1095, 1272), radius: 0.12, fill: black, stroke: none)
  content(P(923, 1298), text(size: 7.5pt)[$m_1$])
  content(P(1095, 1298), text(size: 7.5pt)[$m_2$], anchor: "north-west")
  line(P(925, 1272), P(1093, 1272), mark: _arr2, stroke: 0.6pt)
  content(P(1010, 1272), text(size: 7.5pt)[$s + Delta s$], frame: "rect", fill: luma(238), stroke: none, padding: 2pt)
  line(P(921, 1272), P(799, 1272), mark: _arr, stroke: 0.6pt)
  content(P(858, 1262), text(size: 7.5pt)[$Delta x_1$])
  content(P(1127, 1272), text(size: 7.5pt, align(left)[在时间间隔\ 结束时]), anchor: "west")
})

// ---------- 图 23-12a、23-12b、23-13：随间距变化的力的曲线 ----------
// 曲线点 (x, 高度)，像素单位；x 从 0 到 378，高度 0 到 255
#let _cv = ((15, 255), (35, 232), (60, 205), (90, 178), (120, 152), (150, 132), (205, 105), (260, 78), (310, 54), (345, 38), (362, 22), (372, 10), (378, 0))

#let fig-23-12a() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, y * 0.0125)
  rect(P(-60, -50), P(420, 290), fill: luma(238), stroke: none)
  line(P(0, 0), P(0, 280), stroke: 0.8pt)
  line(P(0, 0), P(400, 0), stroke: 0.6pt + luma(160))
  line(..(_cv.map(p => P(..p))), stroke: 1.6pt)
  line(P(378, 0), P(378, 262), stroke: (thickness: 0.8pt, dash: "dashed"))
  line(P(2, 230), P(376, 230), mark: _arr2, stroke: 0.6pt)
  content(P(215, 230), text(size: _fs)[相互作用的范围], frame: "rect", fill: luma(238), stroke: none, padding: 2pt)
  content(P(-35, 140), text(size: _fs, weight: "bold")[力], angle: 90deg)
  content(P(165, -30), text(size: _fs, weight: "bold")[间距])
})

#let fig-23-12b() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, y * 0.0125)
  rect(P(-60, -50), P(420, 290), fill: luma(238), stroke: none)
  // 阴影窄条：x = 125..160 之间曲线以下
  line(P(125, 0), P(125, 149), P(160, 127), P(160, 0), close: true, fill: luma(195), stroke: none)
  line(P(0, 0), P(0, 280), stroke: 0.8pt)
  line(P(0, 0), P(400, 0), stroke: 0.6pt + luma(160))
  line(..(_cv.map(p => P(..p))), stroke: 1.6pt)
  line(P(125, 0), P(125, 149), stroke: 0.8pt)
  line(P(160, 0), P(160, 127), stroke: 0.8pt)
  line(P(60, 0), P(60, 149), mark: _arr2, stroke: 0.6pt)
  content(P(60, 60), _it[F], frame: "rect", fill: luma(238), stroke: none, padding: 2pt)
  line(P(60, 149), P(125, 149), stroke: 0.4pt)
  content(P(142, -22), text(size: _fs)[$Delta s$])
  content(P(-35, 140), text(size: _fs, weight: "bold")[力], angle: 90deg)
  content(P(300, -22), text(size: _fs, weight: "bold")[间距])
})

#let fig-23-13() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, y * 0.0125)
  rect(P(-60, -50), P(420, 290), fill: luma(238), stroke: none)
  // 曲线下、从 s 到终点的阴影
  let sx = 205
  let tail = _cv.filter(p => p.at(0) >= sx)
  line(P(sx, 0), ..(tail.map(p => P(..p))), close: true, fill: luma(190), stroke: none)
  line(P(0, 0), P(0, 280), stroke: 0.8pt)
  line(P(0, 0), P(400, 0), stroke: 0.6pt + luma(160))
  line(..(_cv.map(p => P(..p))), stroke: 1.6pt)
  line(P(sx, 0), P(sx, 105), stroke: 1pt)
  content(P(sx, -22), text(size: _fs, style: "italic")[s])
  content(P(-35, 140), text(size: _fs, weight: "bold")[力], angle: 90deg)
  content(P(300, -22), text(size: _fs, weight: "bold")[间距])
})

// ---------- 图 23-14：查德威克实验装置示意 ----------
#let fig-23-14() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(735, 608), P(1178, 832), fill: luma(238), stroke: none)
  // Po 源与 α 粒子
  circle(P(795, 740), radius: 0.1, fill: black, stroke: none)
  for (dx, dy) in ((-30, -30), (-35, 5), (-25, 35), (30, -35), (40, 0)) {
    line(P(795, 740), P(795 + dx, 740 + dy), stroke: 0.4pt + luma(120))
  }
  content(P(797, 693), text(size: _fs)[Po])
  content(P(860, 691), text(size: _fs)[Be])
  line(P(797, 725), P(797, 745), stroke: 0.8pt)
  rect(P(857, 710), P(870, 752), fill: luma(140), stroke: 0.6pt)
  line(P(826, 818), P(850, 768), mark: _arr, stroke: 0.6pt)
  content(P(842, 790), text(size: _fs, style: "italic")[α], anchor: "west")
  content(P(868, 790), text(size: _fs)[粒子], anchor: "west")
  // 看不见的粒子（虚线）
  for dy in (-26, -12, 0, 12, 26) {
    line(P(880, 741 + dy * 0.4), P(1075, 741 + dy), stroke: (thickness: 0.5pt, dash: "dashed"))
  }
  content(P(985, 700), text(size: _fs)[看不见的粒子])
  // 靶
  rect(P(1082, 728), P(1096, 765), fill: white, stroke: 0.7pt)
  content(P(1150, 741), text(size: _fs)[H])
  line(P(1090, 640), P(1090, 728), stroke: 0.6pt)
  content(P(1085, 622), text(size: _fs, align(center)[静止的氢或其他原子]))
  line(P(1090, 765), P(1118, 795), mark: _arr, stroke: 0.6pt)
  content(P(1125, 812), text(size: _fs, align(center)[质子或其他原子核]))
})

// ---------- 图 23-15：滑块与桌面的摩擦 ----------
#let fig-23-15() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(918, 1088), P(1082, 1170), fill: white, stroke: 0.8pt)
  rect(P(805, 1175), P(1198, 1213), fill: luma(215), stroke: none)
  line(P(805, 1175), P(1198, 1175), stroke: 0.8pt)
  line(P(805, 1213), P(1198, 1213), stroke: 0.8pt)
  line(P(918, 1167), P(855, 1167), mark: _arr, stroke: 1.8pt)
  content(P(890, 1151), text(size: 8pt)[$bold(arrow(F))_m$])
  line(P(1045, 1186), P(1135, 1186), mark: _arr, stroke: 1.8pt)
  content(P(1115, 1232), text(size: 8pt)[$bold(arrow(F))_t$])
  line(P(1090, 1108), P(1130, 1108), mark: _arr, stroke: 1.8pt)
  content(P(1110, 1092), text(size: 8pt)[$bold(arrow(v))$])
  circle(P(1038, 1131), radius: 0.2, fill: white, stroke: 0.7pt)
  content(P(1038, 1131), text(size: 7.5pt)[1])
  line(P(1034, 1148), P(1015, 1180), stroke: 0.6pt)
  circle(P(938, 1248), radius: 0.2, fill: white, stroke: 0.7pt)
  content(P(938, 1248), text(size: 7.5pt)[2])
  line(P(950, 1232), P(975, 1182), stroke: 0.6pt)
})

// ---------- 图 23-16：非弹性碰撞（油灰球） ----------
#let fig-23-16() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(760, 140), P(1240, 380), fill: luma(238), stroke: none)
  // 地面
  for cx in (865, 1010, 1155) {
    line(P(cx - 75, 311), P(cx + 75, 311), stroke: 1pt)
    for k in range(-5, 6) { line(P(cx + k * 13, 311), P(cx + k * 13 - 8, 330), stroke: 0.5pt) }
  }
  // 球 1：圆球，刚触地
  circle(P(865, 262), radius: 0.61, fill: white, stroke: 1pt)
  let half(cx, rx, ry, bump) = range(0, 41).map(i => {
    let a = calc.pi * i / 40
    (cx + rx * calc.cos(a), 311 - ry * calc.sin(a) * (1 + bump * calc.sin(a)))
  })
  line(..half(1010, 49, 71, 0).map(p => P(..p)), close: true, fill: white, stroke: 1pt)
  line(..half(1155, 52, 75, 0.0).map(p => P(..p)), close: true, fill: white, stroke: 1pt)
  // 箭头
  line(P(791, 176), P(791, 278), mark: _arr, stroke: 1.2pt)
  line(P(1092, 206), P(1092, 169), mark: _arr, stroke: 1.2pt)
})

// ---------- 图 23-18：习题 15 的力-距离图 ----------
#let fig-23-18() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(760, 728), P(1228, 1052), stroke: 0.8pt, fill: none)
  line(P(826, 978), P(826, 765), stroke: 0.8pt)
  line(P(826, 978), P(1210, 978), stroke: 0.8pt)
  for k in range(0, 5) {
    let y = 978 - k * 51.5
    line(P(826, y), P(838, y), stroke: 0.8pt)
    content(P(816, y), text(size: 8pt)[#k], anchor: "east")
  }
  for k in range(0, 4) {
    let x = 826 + k * 126.5
    line(P(x, 978), P(x, 970), stroke: 0.8pt)
    content(P(x, 998), text(size: 8pt)[#k], anchor: "north")
  }
  line(P(826, 978), P(1208, 780), stroke: 1.8pt)
  content(P(782, 870), text(size: 8pt, weight: "bold")[力（牛顿）], angle: 90deg)
  content(P(1000, 1036), text(size: 8pt, weight: "bold")[距离 $s$（米）])
})

// ---------- 图 23-19：习题 29 ----------
#let fig-23-19() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(188, 735), P(666, 1072), stroke: 0.8pt, fill: none)
  circle(P(373, 903), radius: 0.0125 * 50, stroke: 1pt)
  let o = (373, 903)
  line(P(..o), P(502, 780), mark: _arr, stroke: 1.8pt)
  line(P(..o), P(502, 1030), mark: _arr, stroke: 1.8pt)
  content(P(525, 800), text(size: 8pt)[$bold(arrow(F))_1$])
  content(P(525, 1020), text(size: 8pt)[$bold(arrow(F))_2$])
  // 90° 弧（带双箭头）
  let pts = range(-45, 46, step: 5).map(a => (o.at(0) + 115 * calc.cos(a * 1deg), o.at(1) - 115 * calc.sin(a * 1deg)))
  line(..pts.map(p => P(..p)), mark: _arr2, stroke: 0.6pt)
  content(P(470, 903), text(size: 8pt)[$90°$], frame: "rect", fill: white, stroke: none, padding: 2pt)
})

// ---------- 图 23-20：习题 30 ----------
#let fig-23-20() = canvas(length: 1cm, {
  import draw: *
  let P(x, y) = (x * 0.0125, -y * 0.0125)
  rect(P(188, 1158), P(666, 1488), stroke: 0.8pt, fill: none)
  line(P(212, 1457), P(640, 1457), stroke: 1.2pt)
  rect(P(305, 1423), P(402, 1457), stroke: 0.9pt, fill: white)
  rect(P(323, 1358), P(386, 1423), stroke: 0.9pt, fill: white)
  line(P(386, 1358), P(487, 1190), mark: _arr, stroke: 1.8pt)
  content(P(505, 1213), text(size: 8pt)[$bold(arrow(F))$])
  line(P(386, 1358), P(580, 1358), stroke: (thickness: 0.6pt, dash: "dashed"))
  let pts = range(0, 61, step: 5).map(a => (386 + 85 * calc.cos(a * 1deg), 1358 - 85 * calc.sin(a * 1deg)))
  line(..pts.map(p => P(..p)), stroke: 0.6pt)
  content(P(478, 1312), text(size: 8pt)[$60°$], frame: "rect", fill: white, stroke: none, padding: 1pt)
})
