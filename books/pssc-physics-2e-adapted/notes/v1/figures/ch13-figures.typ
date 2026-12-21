// 第 13 章 CeTZ 矢量重绘。坐标均在原书扫描页上量得（像素 → cm），示意性图按页面图量取。
// 图中文字为真文字：字母/符号照原书，英文说明译为中文。
#import "@preview/cetz:0.4.2": canvas, draw

#let fs = 8.5pt
#let lw = 0.7pt
#let thick = 1.6pt

// 圆弧折线点：圆心 c，半径 r，角度 a0→a1（度，数学方向，y 向上）
#let arcpts(c, r, a0, a1, n: 24) = range(n + 1).map(i => {
  let a = (a0 + (a1 - a0) * i / n) * 1deg
  (c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a))
})

// ---------- 图 13-3：r 对 i 的曲线 ----------
#let fig-13-3() = canvas(length: 1cm, {
  import draw: *
  let X(i) = i * 0.15
  let Y(r) = r * 0.16
  rect((-0.3, -0.5), (X(92), Y(52)), fill: luma(238), stroke: none)
  for k in range(0, 10) { line((X(k * 10), 0), (X(k * 10), Y(50)), stroke: 0.3pt + luma(205)) }
  for k in range(0, 6) { line((0, Y(k * 10)), (X(90), Y(k * 10)), stroke: 0.3pt + luma(205)) }
  for k in range(0, 10) { content((X(k * 10), -0.3), text(size: 7.5pt)[#(k * 10)°], anchor: "north") }
  for k in range(0, 6) { content((-0.15, Y(k * 10)), text(size: 7.5pt)[#(k * 10)°], anchor: "east") }
  content((X(45), -0.95), text(size: fs)[入射角 $i$], anchor: "north")
  content((-1.5, Y(25)), text(size: fs)[折射角 $r$], angle: 90deg)
  let curve(n, imax) = range(0, imax + 1, step: 2).map(i => (X(i), Y(calc.asin(calc.sin(i * 1deg) / n).deg())))
  // 空气（r = i）
  line((0, 0), (X(50), Y(50)), stroke: thick)
  // 水（虚线）
  line(..curve(1.33, 90), stroke: (thickness: thick, dash: "dashed"))
  // 玻璃
  line(..curve(1.50, 90), stroke: thick)
  for (i, r) in ((10, 6.7), (20, 13.3), (30, 19.6), (40, 25.2), (50, 30.7), (60, 35.1), (70, 38.6), (80, 40.6)) {
    circle((X(i), Y(r)), radius: 0.09, fill: black, stroke: none)
  }
  content((X(43), Y(48)), text(size: fs)[空气], anchor: "east")
  content((X(76), Y(48.5)), text(size: fs)[水], anchor: "south-west")
  content((X(76), Y(33)), text(size: fs)[玻璃], anchor: "north-west")
})

// ---------- 图 13-4：i/r 对 i 的曲线 ----------
#let fig-13-4() = canvas(length: 1cm, {
  import draw: *
  let X(i) = i * 0.15
  let Y(v) = v * 3.2
  rect((-0.3, -0.5), (X(92), Y(2.05)), fill: luma(238), stroke: none)
  for k in range(0, 10) { line((X(k * 10), 0), (X(k * 10), Y(2.0)), stroke: 0.3pt + luma(205)) }
  for k in range(0, 11) { line((0, Y(k * 0.2)), (X(90), Y(k * 0.2)), stroke: 0.3pt + luma(205)) }
  for k in range(0, 10) { content((X(k * 10), -0.3), text(size: 7.5pt)[#(k * 10)°], anchor: "north") }
  for k in range(0, 11) { content((-0.15, Y(k * 0.2)), text(size: 7.5pt)[#calc.round(k * 0.2, digits: 1)], anchor: "east") }
  content((X(45), -0.95), text(size: fs)[入射角 $i$], anchor: "north")
  content((-1.5, Y(1.0)), text(size: fs)[$i slash r$], angle: 90deg)
  let ratio(n, imax) = range(1, imax + 1, step: 2).map(i => (X(i), Y(i / calc.asin(calc.sin(i * 1deg) / n).deg())))
  // 水：虚线曲线 + 1.33 处的实线段
  line(..ratio(1.33, 89), stroke: (thickness: thick, dash: "dashed"))
  line((X(0), Y(1.33)), (X(38), Y(1.33)), stroke: thick)
  // 玻璃：实线曲线 + 1.5 处的实线段
  line(..ratio(1.50, 81), stroke: thick)
  line((X(0), Y(1.5)), (X(46), Y(1.5)), stroke: thick)
  content((X(36), Y(1.95)), text(size: fs)[空气 → 玻璃], anchor: "east")
  line((X(37), Y(1.95)), (X(60), Y(1.83)), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
  content((X(73), Y(1.2)), text(size: fs)[空气 → 水], anchor: "west")
  line((X(72), Y(1.25)), (X(64), Y(1.5)), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
})

// ---------- 图 13-5：折射的几何（斯涅尔定律的来源） ----------
// 坐标取自 200 dpi 放大图（像素 × 0.0127 cm，y 向下）
#let fig-13-5() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0127, -y * 0.0127)
  let P = (340, 232)
  rect(q(10, 10), q(650, 232), fill: luma(243), stroke: none)
  rect(q(10, 232), q(650, 510), fill: luma(226), stroke: none)
  content(q(580, 185), text(size: fs)[空气])
  content(q(578, 258), text(size: fs)[玻璃])
  circle(q(..P), radius: 175 * 0.0127, stroke: lw)
  line(q(340, 35), q(340, 440), stroke: lw)          // 法线 B–P–E
  line(q(190, 130), q(340, 130), stroke: lw)         // AC
  line(q(340, 390), q(415, 390), stroke: lw)         // FD
  // 入射光线
  line(q(105, 68), q(145, 100), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(145, 100), q(..P), stroke: thick)
  // 折射光线
  line(q(..P), q(455, 485), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  // 角度小箭头
  line(q(307, 150), q(334, 146), stroke: lw, mark: (end: ">", fill: black, scale: 0.45))
  line(q(285, 163), q(263, 179), stroke: lw, mark: (end: ">", fill: black, scale: 0.45))
  line(q(292, 325), q(334, 330), stroke: lw, mark: (end: ">", fill: black, scale: 0.45))
  line(q(405, 298), q(380, 318), stroke: lw, mark: (end: ">", fill: black, scale: 0.45))
  for (t, x, y) in (([$A$], 168, 132), ([$B$], 352, 38), ([$C$], 354, 132), ([$P$], 354, 214),
      ([$F$], 322, 390), ([$D$], 435, 398), ([$E$], 323, 430), ([$i$], 300, 160), ([$r$], 356, 332)) {
    content(q(x, y), text(size: fs)[#t])
  }
})

// ---------- 图 13-6：直角三角形中 sin A = a/c ----------
#let fig-13-6() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(487, 405), q(805, 635), fill: luma(238), stroke: none)
  let A = q(522, 604); let C = q(775, 604); let B = q(775, 428)
  line(A, C, B, close: true, stroke: 1.2pt)
  line(q(753, 604), q(753, 582), q(775, 582), stroke: lw)
  content(q(509, 604), text(size: fs)[$A$])
  content(q(786, 618), text(size: fs)[$C$])
  content(q(786, 425), text(size: fs)[$B$])
  content(q(644, 506), text(size: fs)[$c$])
  content(q(787, 516), text(size: fs)[$a$])
  content(q(654, 618), text(size: fs)[$b$])
})

// ---------- 图 13-8：通过平行面玻璃块的角度 ----------
#let fig-13-8() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(513, 668), q(826, 922), fill: luma(238), stroke: none)
  rect(q(513, 735), q(826, 850), fill: luma(250), stroke: 0.4pt + luma(190))
  let S = (592, 683); let P1 = (640, 735); let P2 = (697, 850); let E = (750, 905)
  line(q(..S), q(..P1), q(..P2), q(..E), stroke: thick)
  line(q(..S), q(603, 695), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(..P2), q(..E), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(640, 680), q(640, 790), stroke: lw)
  line(q(697, 808), q(697, 905), stroke: lw)
  // 角度弧（数学方向，y 向上）
  let arc(c, r, a0, a1) = line(..arcpts(q(..c), r * 0.0254, a0, a1), stroke: lw)
  arc(P1, 40, 90, 132.7)
  arc(P1, 45, 270, 296.8)
  arc(P2, 45, 90, 116.8)
  arc(P2, 45, 270, 314)
  content(q(672, 700), text(size: fs)[$theta_"air"$])
  content(q(612, 790), text(size: fs)[$theta_"glass"$])
  content(q(731, 806), text(size: fs)[$theta_"glass"$])
  content(q(672, 890), text(size: fs)[$theta_"air"$])
})

// ---------- 图 13-10：经空气层从玻璃到水 ----------
#let fig-13-10() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(511, 735), q(820, 995), fill: luma(238), stroke: none)
  rect(q(511, 845), q(820, 897), fill: luma(252), stroke: none)
  line(q(511, 845), q(820, 845), stroke: 0.4pt + luma(150))
  line(q(511, 897), q(820, 897), stroke: 0.4pt + luma(150))
  let S = (555, 745); let P1 = (597, 845); let P2 = (672, 897); let E = (735, 982)
  line(q(..S), q(..P1), q(..P2), q(..E), stroke: thick)
  line(q(..S), q(565, 770), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(..P2), q(..E), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(597, 790), q(597, 890), stroke: lw)
  line(q(672, 850), q(672, 945), stroke: lw)
  let arc(c, r, a0, a1) = line(..arcpts(q(..c), r * 0.0254, a0, a1), stroke: lw)
  arc(P1, 40, 90, 112.8)
  arc(P1, 40, 270, 325.3)
  arc(P2, 40, 90, 145.3)
  arc(P2, 40, 270, 306.6)
  content(q(628, 772), text(size: fs)[$theta_"glass"$])
  content(q(622, 886), text(size: fs)[$theta_"air"$])
  content(q(705, 876), text(size: fs)[$theta_"air"$])
  content(q(700, 956), text(size: fs)[$theta_"water"$])
  content(q(770, 795), text(size: fs)[玻璃])
  content(q(770, 858), text(size: fs)[空气])
  content(q(770, 924), text(size: fs)[水])
})

// ---------- 图 13-23：会聚透镜形成实像 ----------
#let fig-13-23() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(127, 97), q(826, 357), fill: luma(243), stroke: none)
  let ax = 221; let lx = 563
  // 阴影相似三角形
  let tri(a, b, c) = line(q(..a), q(..b), q(..c), close: true, fill: luma(205), stroke: none)
  tri((172, 170), (172, ax), (452, ax))
  tri((452, ax), (lx, ax), (lx, 241))
  tri((lx, 170), (lx, ax), (680, ax))
  tri((680, ax), (733, ax), (733, 241))
  // 轴与垂线
  line(q(145, ax), q(790, ax), stroke: (thickness: 0.6pt, dash: "dash-dotted"))
  for x in (172, 452, 680, 733) { line(q(x, ax), q(x, 316), stroke: (thickness: 0.6pt, dash: "dashed")) }
  line(q(lx, 125), q(lx, 316), stroke: lw)
  // 透镜
  let lens = range(0, 25).map(k => 160 + 123 * k / 24)
  let w(y, wd) = wd * (1 - calc.pow((y - 221.5) / 61.5, 2))
  line(..lens.map(y => q(lx - w(y, 17), y)), ..lens.rev().map(y => q(lx + w(y, 10), y)), close: true, stroke: lw)
  // 物与像
  line(q(172, ax), q(172, 172), stroke: 2.2pt, mark: (end: ">", fill: black, scale: 0.6))
  line(q(733, ax), q(733, 240), stroke: 2.2pt, mark: (end: ">", fill: black, scale: 0.6))
  // 两条主光线
  line(q(172, 170), q(lx, 170), q(733, 241), stroke: thick)
  line(q(172, 170), q(lx, 241), q(790, 241), stroke: thick)
  // 尺寸线
  let dim(x0, x1, y: 313) = line(q(x0, y), q(x1, y), stroke: lw, mark: (start: ">", end: ">", fill: black, scale: 0.4))
  dim(172, 452); dim(452, lx); dim(lx, 680); dim(680, 733)
  content(q(302, 313), text(size: fs, fill: black)[$S_"o"$], frame: "rect", fill: luma(243), stroke: none, padding: 1pt)
  content(q(507, 311), text(size: fs)[$f$], frame: "rect", fill: luma(243), stroke: none, padding: 1pt)
  content(q(626, 311), text(size: fs)[$f$], frame: "rect", fill: luma(243), stroke: none, padding: 1pt)
  content(q(707, 311), text(size: 7pt)[$S_"i"$], frame: "rect", fill: luma(243), stroke: none, padding: 1pt)
  content(q(158, 197), text(size: fs)[$H_"o"$])
  content(q(756, 236), text(size: fs)[$H_"i"$])
  content(q(441, 236), text(size: fs)[$F_2$])
  content(q(681, 204), text(size: fs)[$F_1$])
})

// ---------- 习题图 ----------
// 图 13-24（习题 1）
#let fig-13-24() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(131, 205), q(444, 456), stroke: lw)
  let P = (288, 329)
  line(q(210, 218), q(375, 445), stroke: lw)       // 界面
  line(q(145, 435), q(427, 233), stroke: lw)       // 与界面垂直的直线
  // 直角记号（P 点处两直线之间）
  line(q(297.8, 322), q(304.8, 331.7), q(295, 338.7), stroke: lw)
  line(q(322, 230), q(..P), stroke: thick)
  line(q(322, 230), q(310, 266), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(..P), q(200, 437), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(243, 267), q(231, 270), stroke: lw)
  line(q(215, 275), q(239, 267), stroke: lw, mark: (end: ">", fill: black, scale: 0.45))
  content(q(190, 276), text(size: fs)[界面])
  for (t, x, y) in (([1], 283, 300), ([2], 306, 300), ([3], 285, 364), ([4], 210, 404)) {
    content(q(x, y), text(size: fs, weight: "bold")[#t])
  }
})

// 图 13-25（习题 4）
#let fig-13-25() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(131, 718), q(445, 899), stroke: lw)
  line(q(288, 738), q(288, 872), stroke: 1pt)
  line(q(149, 737), q(288, 793), q(428, 885), stroke: thick)
  line(q(318, 763), q(292, 763), stroke: lw, mark: (end: ">", fill: black, scale: 0.45))
  content(q(322, 763), text(size: fs)[界面], anchor: "west")
})

// 图 13-26（习题 7）：200 dpi 放大图坐标（像素 × 0.0127）
#let fig-13-26() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0127, -y * 0.0127)
  rect(q(20, 10), q(640, 452), stroke: lw)
  line(q(55, 242), q(625, 242), stroke: lw)
  line(q(335, 45), q(335, 430), stroke: lw)
  line(q(335, 222), q(355, 222), q(355, 242), stroke: lw)
  line(q(335, 242), q(152, 60), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(q(335, 242), q(598, 392), stroke: thick)
  line(q(545, 372), q(520, 358), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  let c = q(335, 242)
  let arc(r, a0, a1) = line(..arcpts(c, r * 0.0127, a0, a1), stroke: lw)
  arc(125, 90, 135); arc(125, 135, 180); arc(110, -30, 0); arc(95, -90, -30)
  content(q(290, 135), text(size: fs, weight: "bold")[45°])
  content(q(200, 190), text(size: fs, weight: "bold")[45°])
  content(q(428, 266), text(size: fs, weight: "bold")[30°])
  content(q(400, 338), text(size: fs, weight: "bold")[60°])
  content(q(535, 218), text(size: fs, weight: "bold")[物质 $X$])
  content(q(535, 270), text(size: fs, weight: "bold")[空气])
})

// 图 13-27（习题 16）
#let fig-13-27() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(131, 679), q(444, 866), stroke: lw)
  line(q(288, 695), q(288, 850), stroke: 1pt)
  line(q(150, 849), q(288, 814), q(415, 694), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  content(q(268, 718), text(size: fs, weight: "bold")[$A$])
  content(q(306, 718), text(size: fs, weight: "bold")[$B$])
})

// 图 13-28（习题 22）
#let fig-13-28() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0254, -y * 0.0254)
  rect(q(511, 495), q(824, 720), stroke: lw)
  line(q(511, 640), q(824, 640), stroke: lw)
  line(q(511, 678), q(824, 678), stroke: lw)
  // 水面（波纹）与水中的波纹线
  let wavy(x0, x1, y, amp: 2.5, wl: 28) = line(..range(0, 41).map(k => {
    let x = x0 + (x1 - x0) * k / 40
    q(x, y + amp * calc.sin(x / wl * 360deg))
  }), stroke: 0.8pt)
  wavy(513, 822, 525); wavy(513, 822, 530, amp: 1.5)
  for (x0, x1, y) in ((540, 600, 545), (620, 700, 556), (720, 790, 548), (560, 640, 566), (670, 730, 570)) {
    line(q(x0, y), q(x1, y), stroke: 0.5pt)
  }
  // 玻璃中的斜线
  for x in (520, 560, 600, 650, 700, 745, 790) {
    line(q(x, 672), q(x + 10, 646), stroke: 0.4pt)
  }
  line(q(668, 555), q(668, 640), stroke: lw)
  line(q(565, 581), q(668, 640), stroke: thick, mark: (end: ">", fill: black, scale: 0.6))
  line(..arcpts(q(668, 640), 60 * 0.0254, 90, 150), stroke: lw)
  line(q(660, 578), q(668, 580), stroke: lw)
  content(q(640, 598), text(size: fs, weight: "bold")[60°])
  content(q(768, 617), text(size: fs, weight: "bold")[水])
  content(q(768, 659), text(size: fs, weight: "bold")[玻璃])
  content(q(768, 700), text(size: fs, weight: "bold")[空气])
})

// 图 13-30（习题 27）：200 dpi 放大图坐标（像素 × 0.0127）
#let fig-13-30() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0127, -y * 0.0127)
  rect(q(12, 30), q(638, 330), stroke: lw)
  line(q(348, 72), q(390, 152), q(390, 228), q(348, 302), close: true, stroke: lw)
  line(q(348, 152), q(390, 152), stroke: lw)
  line(q(348, 228), q(390, 228), stroke: lw)
  for y in (72, 152, 228, 302) { line(q(243, y), q(348, y), stroke: 0.5pt) }
  line(q(273, 108), q(273, 74), stroke: lw, mark: (end: ">", fill: black, scale: 0.4))
  line(q(273, 118), q(273, 150), stroke: lw, mark: (end: ">", fill: black, scale: 0.4))
  line(q(273, 190), q(273, 154), stroke: lw, mark: (end: ">", fill: black, scale: 0.4))
  line(q(273, 194), q(273, 226), stroke: lw, mark: (end: ">", fill: black, scale: 0.4))
  line(q(273, 266), q(273, 230), stroke: lw, mark: (end: ">", fill: black, scale: 0.4))
  line(q(273, 270), q(273, 300), stroke: lw, mark: (end: ">", fill: black, scale: 0.4))
  for y in (118, 190, 265) { content(q(268, y), text(size: fs, weight: "bold")[5 cm], frame: "rect", fill: white, stroke: none, padding: 1pt, anchor: "east") }
})

// 图 13-31（习题 28）：200 dpi 放大图坐标（像素 × 0.0127）
#let fig-13-31() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = (x * 0.0127, -y * 0.0127)
  rect(q(15, 425), q(638, 735), stroke: lw)
  line(q(328, 468), q(450, 590), q(328, 712), close: true, stroke: lw)
  line(q(328, 590), q(450, 590), stroke: lw)
  for y in (520, 568, 616, 662) {
    line(q(118, y), q(328, y), stroke: 2pt, mark: (end: ">", fill: black, scale: 0.6))
  }
})
