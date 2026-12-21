// 第 17 章插图（CeTZ 重绘）：图 17-1、17-2、17-3、17-12、17-13、17-19、17-22、17-23
// 坐标均取自扫描页上量得的像素位置（页面图的 y 向下），经 P(x, y) 换算后绘制；比例见各图的 s。
#import "@preview/cetz:0.4.2": canvas, draw

#let _arr = (end: ">", fill: black, scale: 0.55)
#let _arr2 = (start: ">", end: ">", fill: black, scale: 0.55)
#let _fs = 8pt

// 隆起的脉冲：以 c 为中心、底宽 w、高 h 的余弦形隆起（h>0 向上；y 向下的像素坐标中减去它）
#let _bump(x, c, h, w) = if calc.abs(x - c) < w / 2 { h * 0.5 * (1 + calc.cos(2 * calc.pi * (x - c) / w)) } else { 0 }

// 画弹簧：在 y 向下的像素坐标 base 上叠加若干脉冲 (c, h, w)
#let _spring(P, x0, x1, base, bumps, th: 1pt, dash: none) = {
  import draw: *
  let pts = ()
  let x = x0
  while x <= x1 {
    let dy = 0
    for b in bumps { dy += _bump(x, b.at(0), b.at(1), b.at(2)) }
    pts.push(P(x, base - dy))
    x += 2
  }
  line(..pts, stroke: (thickness: th, dash: dash))
}

// 图 17-1：两个脉冲向弹簧的反射端行进
#let fig-17-1() = canvas(length: 1cm, {
  import draw: *
  let s = 0.016
  let P(x, y) = (x * s, -y * s)
  _spring(P, 780, 1181, 325, ((820, 28, 64), (1020, 28, 64)))
  rect(P(1181, 212), P(1200, 420), fill: black, stroke: none)
  for x in (820, 1020) { line(P(x, 212), P(x, 395), stroke: (thickness: 0.6pt, dash: "dashed")) }
  line(P(820, 222), P(1020, 222), mark: _arr2, stroke: 0.6pt)
  content(P(920, 222), text(size: _fs, style: "italic")[λ], frame: "rect", fill: white, stroke: none, padding: 1pt)
  line(P(826, 272), P(866, 272), mark: _arr, stroke: 1.6pt)
  line(P(1026, 272), P(1066, 272), mark: _arr, stroke: 1.6pt)
  content(P(820, 172), text(size: _fs, style: "italic")[b])
  content(P(1020, 172), text(size: _fs, style: "italic")[a])
  content(P(1160, 440), text(size: _fs)[反射端（固定）], anchor: "east")
})

// 图 17-2：脉冲 a 被反射后上下颠倒，与入射脉冲 b 迎面行进；第三个脉冲 c 在 b 之后相距 λ
#let fig-17-2() = canvas(length: 1cm, {
  import draw: *
  let s = 0.016
  let P(x, y) = (x * s, -y * s)
  _spring(P, 800, 1181, 755, ((845, 30, 64), (1035, 30, 64), (1125, -28, 64)))
  rect(P(1181, 662), P(1200, 840), fill: black, stroke: none)
  for x in (845, 1035, 1127) { line(P(x, 662), P(x, 840), stroke: (thickness: 0.6pt, dash: "dashed")) }
  line(P(845, 652), P(1035, 652), mark: _arr2, stroke: 0.6pt)
  content(P(940, 652), text(size: _fs, style: "italic")[λ], frame: "rect", fill: white, stroke: none, padding: 1pt)
  line(P(852, 705), P(892, 705), mark: _arr, stroke: 1.6pt)
  line(P(1042, 705), P(1082, 705), mark: _arr, stroke: 1.6pt)
  line(P(1118, 800), P(1078, 800), mark: _arr, stroke: 1.6pt)
  circle(P(1081, 756), radius: 0.07, fill: black, stroke: none)
  content(P(1092, 738), text(size: _fs, style: "italic")[P])
  content(P(843, 625), text(size: _fs, style: "italic")[c])
  content(P(1035, 625), text(size: _fs, style: "italic")[b])
  content(P(1127, 858), text(size: _fs, style: "italic")[a])
})

// 图 17-3：a 与 b 在 P 点相遇（近似：原图中两个脉冲在 P 附近交叠，此处取同一位置略错开画出，
// 实线为 b，虚线为反射后的 a）
#let fig-17-3() = canvas(length: 1cm, {
  import draw: *
  let s = 0.016
  let P(x, y) = (x * s, -y * s)
  _spring(P, 805, 1185, 1225, ((895, 30, 64),))
  // 与 c 无关的其余弹簧为水平线，已包含在上面的折线中；这里单独画 b（实线）与 a（虚线）的叠加区
  _spring(P, 1058, 1122, 1225, ((1086, 30, 64),), th: 1.2pt)
  _spring(P, 1074, 1138, 1225, ((1106, -30, 64),), th: 1.2pt, dash: "dashed")
  rect(P(1185, 1112), P(1204, 1308), fill: black, stroke: none)
  line(P(893, 1110), P(893, 1300), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(1090, 1148), P(1090, 1300), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(895, 1143), P(1088, 1143), mark: _arr2, stroke: 0.6pt)
  content(P(990, 1143), text(size: _fs, style: "italic")[λ], frame: "rect", fill: white, stroke: none, padding: 1pt)
  line(P(1092, 1120), P(1186, 1120), mark: _arr2, stroke: 0.6pt)
  content(P(1139, 1103), text(size: _fs)[$lambda slash 2$])
  line(P(1128, 1175), P(1160, 1175), mark: _arr, stroke: 1.6pt)
  line(P(1060, 1262), P(1030, 1262), mark: _arr, stroke: 1.6pt)
  circle(P(1096, 1226), radius: 0.07, fill: black, stroke: none)
  content(P(1116, 1196), text(size: _fs, style: "italic")[P])
  content(P(893, 1090), text(size: _fs, style: "italic")[c])
  content(P(1080, 1318), text(size: _fs, style: "italic")[a、b])
})

// 图 17-12：(a) 路程差 AS₁ 用源间距 d 与一个角表示；(b) P 很远时 AS₁ = d sin θ
#let fig-17-12() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0254
  let P(x, y) = (x * s, -y * s)
  let dot(p) = circle(P(..p), radius: 0.06, fill: black, stroke: none)
  let sq(a, v1, v2, k: 8) = line(
    P(a.at(0) + k * v1.at(0), a.at(1) + k * v1.at(1)),
    P(a.at(0) + k * (v1.at(0) + v2.at(0)), a.at(1) + k * (v1.at(1) + v2.at(1))),
    P(a.at(0) + k * v2.at(0), a.at(1) + k * v2.at(1)), stroke: 0.6pt)
  let norm(v) = { let n = calc.sqrt(v.at(0) * v.at(0) + v.at(1) * v.at(1)); (v.at(0) / n, v.at(1) / n) }
  // (a)
  let S1 = (531, 861)
  let S2 = (597, 861)
  let Pp = (702, 603)
  let rr = calc.sqrt(calc.pow(Pp.at(0) - S2.at(0), 2) + calc.pow(Pp.at(1) - S2.at(1), 2)) / calc.sqrt(calc.pow(Pp.at(0) - S1.at(0), 2) + calc.pow(Pp.at(1) - S1.at(1), 2))
  let A = (Pp.at(0) + (S1.at(0) - Pp.at(0)) * rr, Pp.at(1) + (S1.at(1) - Pp.at(1)) * rr)
  line(P(..S1), P(..Pp), stroke: 0.8pt)
  line(P(..S2), P(..Pp), stroke: 0.8pt)
  line(P(..S1), P(..S2), stroke: 1.2pt)
  line(P(..A), P(..S2), stroke: 0.8pt)
  sq(A, norm((S1.at(0) - A.at(0), S1.at(1) - A.at(1))), norm((S2.at(0) - A.at(0), S2.at(1) - A.at(1))))
  dot(Pp)
  content(P(716, 592), text(size: _fs, style: "italic")[P])
  content(P(537, 820), text(size: _fs, style: "italic")[A])
  content(P(560, 842), text(size: _fs)[1])
  content(P(591, 850), text(size: _fs)[2])
  content(P(519, 872), text(size: _fs)[$S_1$])
  content(P(609, 872), text(size: _fs)[$S_2$])
  content(P(564, 872), text(size: _fs, style: "italic")[d])
  content(P(520, 760), text(size: _fs)[(a)], anchor: "east")
  // (b)
  let T1 = (678, 861)
  let T2 = (746, 861)
  let u = (0.5525, -0.8336)
  let dd = (T2.at(0) - T1.at(0)) * u.at(0)
  let A2 = (T1.at(0) + dd * u.at(0), T1.at(1) + dd * u.at(1))
  line(P(..T1), P(T1.at(0) + 245 * u.at(0), T1.at(1) + 245 * u.at(1)), stroke: 0.8pt)
  line(P(..T2), P(T2.at(0) + 127 * u.at(0), T2.at(1) + 127 * u.at(1)), stroke: 0.8pt)
  line(P(..T1), P(..T2), stroke: 1.2pt)
  line(P(..A2), P(..T2), stroke: 0.8pt)
  sq(A2, norm((T1.at(0) - A2.at(0), T1.at(1) - A2.at(1))), norm((T2.at(0) - A2.at(0), T2.at(1) - A2.at(1))))
  arc(P(..T2), radius: 14 * s, start: 146.5deg, stop: 180deg, anchor: "origin", stroke: 0.6pt)
  content(P(727, 850), text(size: _fs)[$theta$])
  content(P(689, 826), text(size: _fs, style: "italic")[A])
  content(P(705, 840), text(size: _fs)[1])
  content(P(743, 852), text(size: _fs)[2])
  content(P(666, 872), text(size: _fs)[$S_1$])
  content(P(758, 872), text(size: _fs)[$S_2$])
  content(P(712, 872), text(size: _fs, style: "italic")[d])
  content(P(663, 760), text(size: _fs)[(b)], anchor: "east")
})

// 图 17-13：P 离波源很远时，θₙ + α = 90°，θₙ′ = θₙ，sin θₙ′ = xₙ/L
// 近似：按原图上量得的点绘制（原图中 S₁P 与 CP 并非严格平行，属示意）
#let fig-17-13() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0105
  let P(x, y) = (x * s, -y * s)
  let S1 = (816, 1356)
  let C = (901, 1356)
  let S2 = (988, 1356)
  let A = (829, 1311)
  let Pp = (1127, 185)
  let dot(p) = circle(P(..p), radius: 0.07, fill: black, stroke: none)
  line(P(901, 160), P(901, 1356), stroke: (thickness: 0.6pt, dash: "dashed"))
  line(P(901, 185), P(..Pp), stroke: 0.8pt)
  line(P(..S1), P(..Pp), stroke: 1pt)
  line(P(..C), P(..Pp), stroke: 1pt)
  line(P(..S1), P(..S2), stroke: 1.4pt)
  line(P(..A), P(..S2), stroke: 0.8pt)
  // A 处直角
  line(P(829 + 9, 1311 - 33 * 0.0), P(829 + 9 + 3, 1311 + 14), P(829 - 3, 1311 + 17), stroke: 0.6pt)
  dot(S1); dot(S2); dot(Pp)
  // 标注
  content(P(1030, 165), text(size: _fs)[$x_n$])
  content(P(1142, 168), text(size: _fs, style: "italic")[P])
  content(P(1030, 1090), text(size: _fs, style: "italic")[L])
  content(P(795, 1356), text(size: _fs)[$S_1$])
  content(P(1008, 1356), text(size: _fs)[$S_2$])
  content(P(901, 1385), text(size: _fs, style: "italic")[C])
  content(P(808, 1310), text(size: _fs, style: "italic")[A])
  content(P(930, 1383), text(size: _fs)[$alpha$])
  content(P(947, 1322), text(size: _fs)[$theta_n$])
  content(P(913, 1260), text(size: _fs)[$theta_n'$], anchor: "west")
  line(P(816, 1415), P(988, 1415), mark: _arr2, stroke: 0.6pt)
  line(P(816, 1360), P(816, 1420), stroke: 0.5pt)
  line(P(988, 1360), P(988, 1420), stroke: 0.5pt)
  content(P(902, 1415), text(size: _fs, style: "italic")[d], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(870, 700), text(size: _fs, fill: rgb("#555"))[中心线], angle: 90deg)
  // 角度弧
  arc(P(..S2), radius: 34 * s, start: 180deg, stop: 180deg - 10deg, anchor: "origin", stroke: 0.6pt)
  arc(P(..C), radius: 40 * s, start: 0deg, stop: 79deg, anchor: "origin", stroke: 0.6pt)
  arc(P(..C), radius: 120 * s, start: 90deg, stop: 79deg, anchor: "origin", stroke: 0.6pt)
})

// 图 17-19：习题 1 的脉冲（先下后上的一个脉冲向右行进）
#let fig-17-19() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0254
  let P(x, y) = (x * s, -y * s)
  rect(P(135, 645), P(443, 742), stroke: 0.8pt)
  // 脉冲：x = 215…375 一个整周期的正弦，先凹后凸
  let pts = ()
  let x = 145
  while x <= 432 {
    let dy = if x > 215 and x < 375 { -18 * calc.sin(2 * calc.pi * (x - 215) / 160) } else { 0 }
    pts.push(P(x, 692 - dy))
    x += 2
  }
  line(..pts, stroke: 1.6pt)
  // 空心箭头（向右）
  line(P(275, 660), P(305, 660), P(305, 654), P(327, 666), P(305, 678), P(305, 672), P(275, 672), close: true, stroke: 0.9pt, fill: white)
})

// 图 17-22：习题 19 的几何（L、d、α、β、γ）
#let fig-17-22() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0254
  let P(x, y) = (x * s, -y * s)
  rect(P(130, 546), P(443, 990), stroke: 0.8pt)
  let S1 = (153, 957)
  let C = (198, 957)
  let S2 = (243, 957)
  let Pp = (418, 567)
  line(P(..S1), P(..Pp), stroke: 0.8pt)
  line(P(..S2), P(..Pp), stroke: 0.8pt)
  line(P(..C), P(..Pp), stroke: 1.8pt)
  line(P(..S1), P(..S2), stroke: 1.6pt)
  line(P(243, 957), P(412, 957), stroke: (thickness: 0.7pt, dash: "dashed"))
  line(P(418, 567), P(418, 957), stroke: (thickness: 0.7pt, dash: "dashed"))
  line(P(412, 957), P(412, 951), P(418, 951), stroke: 0.6pt)
  for p in (S1, C, S2) {
    line(P(p.at(0), p.at(1) + 4), P(p.at(0), 890), stroke: (thickness: 0.6pt, dash: "dashed"))
    line(P(p.at(0) - 6, p.at(1)), P(p.at(0) - 6, p.at(1) - 6), P(p.at(0), p.at(1) - 6), stroke: 0.6pt)
  }
  // 标注
  content(P(153 + 19, 900), text(size: _fs)[$gamma$])
  content(P(198 + 18, 900), text(size: _fs)[$alpha$])
  content(P(243 + 14, 902), text(size: _fs)[$beta$])
  content(P(265, 883), text(size: _fs, style: "italic")[L])
  content(P(402, 640), text(size: _fs)[$30 degree$])
  arc(P(..Pp), radius: 50 * s, start: 270deg, stop: 270deg - 29.4deg, anchor: "origin", stroke: 0.6pt)
  line(P(153, 976), P(243, 976), mark: _arr2, stroke: 0.6pt)
  content(P(198, 976), text(size: _fs, style: "italic")[d], frame: "rect", fill: white, stroke: none, padding: 1pt)
})

// 图 17-23：习题 26 的两天线、移相器与放大器
#let fig-17-23() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  rect(P(745, 608), P(1205, 1072), stroke: 0.8pt)
  let A = (838, 788)
  let B = (1122, 788)
  line(P(757, 788), P(1190, 788), stroke: 1.4pt)
  // 来波方向（斜线）与竖直参考线
  line(P(..A), P(800, 650), stroke: 1.2pt)
  line(P(..B), P(1082, 650), stroke: 1.2pt)
  line(P(845, 650), P(845, 700), stroke: 0.7pt)
  line(P(836, 664), P(826, 664), mark: _arr, stroke: 0.6pt)
  content(P(824, 656), text(size: _fs)[$theta$], anchor: "east")
  // 电缆：A 向下经移相器到 C，放大器，D 向上到 B
  line(P(..A), P(838, 880), stroke: 1.4pt)
  rect(P(820, 880), P(850, 932), stroke: 1pt, fill: white)
  line(P(838, 932), P(838, 1002), P(937, 1002), stroke: 1.4pt)
  line(P(1018, 1002), P(1122, 1002), P(..B), stroke: 1.4pt)
  rect(P(937, 1002), P(1018, 1032), stroke: 1pt, fill: white)
  content(P(861, 906), text(size: _fs)[移相器], anchor: "west")
  content(P(978, 1052), text(size: _fs)[放大器])
  content(P(921, 984), text(size: _fs, style: "italic")[C])
  content(P(1025, 984), text(size: _fs, style: "italic")[D])
  content(P(850, 770), text(size: _fs, style: "italic")[A], anchor: "west")
  content(P(1134, 770), text(size: _fs, style: "italic")[B], anchor: "west")
})
