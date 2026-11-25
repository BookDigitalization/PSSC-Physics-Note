// Ch.34 (Quantum Systems and the Structure of Atoms) CeTZ 线条图 —— p.638–p.658。
// 照片／半色调插图另存 fig34-*.png 灰度位图（34-4/5/7b/7c/8/9a/9b/9c/11/12）。
// 图的结构与标注依据 chapters/ch34.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#EEEEEE")
#let ion-shade = rgb("#BFBFBF")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
// 椭圆用 49 点参数折线，不要用 bezier 手凑控制点（见 ch03-figures.typ）。
#let ell(cx, cy, rx, ry, st: fig-stroke, fill: none) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st, fill: fill)
}
// 参数正弦折线：波状线（x0,y0)->(x1,y1)。
#let wavy(x0, y0, x1, y1, amp: 1.2, cycles: 4, st: fig-thin-stroke) = {
  let pts = ()
  let n = int(cycles * 12)
  for i in range(n + 1) {
    let t = i / n
    pts.push((x0 + (x1 - x0) * t, y0 + (y1 - y0) * t + amp * calc.sin(t * cycles * 360deg)))
  }
  cetz.draw.line(..pts, stroke: st)
}
// 带横条纹的“load”矩形（表示电子动能／光子能量）。
#let load-bar(x, y, h, w: 2.8) = {
  cetz.draw.rect((x, y), (x + w, y + h), stroke: fig-stroke, fill: none)
  let yy = y + 1
  while yy < y + h {
    cetz.draw.line((x, yy), (x + w, yy), stroke: fig-thin-stroke)
    yy = yy + 1.8
  }
}
// 点画的电离连续区（小点伪随机撒布；r 为点半径，n 为点数）。
#let stipple-band(p0, p1, r: 0.3, n: 60) = {
  let x0 = p0.at(0)
  let y0 = p0.at(1)
  let x1 = p1.at(0)
  let y1 = p1.at(1)
  cetz.draw.rect((x0, y0), (x1, y1), stroke: none, fill: ion-shade)
  let s = 7
  for i in range(n) {
    s = calc.rem(s * 75 + 74, 65537)
    let u = s / 65537
    s = calc.rem(s * 75 + 74, 65537)
    let v = s / 65537
    cetz.draw.circle((x0 + u * (x1 - x0), y0 + v * (y1 - y0)), radius: r, fill: fig-ink, stroke: none)
  }
}

// 原子“bill-board”：矩形能级板 + 能级线 + 核点 + 底部能量条。
#let billboard(x, y, level: 0, ion: false) = {
  cetz.draw.rect((x, y), (x + 16, y + 20), stroke: fig-stroke, fill: none)
  if ion { stipple-band((x + 1, y + 15.5), (x + 15, y + 19.2)) }
  for i in range(1, 5) {
    cetz.draw.line((x + 2, y + 3.5 + i * 2.4), (x + 14, y + 3.5 + i * 2.4), stroke: fig-thin-stroke)
  }
  dot((x + 8, y + 9))
  cetz.draw.line((x + 2, y + 1.5), (x + 14, y + 1.5), stroke: fig-stroke)
  if level > 0 {
    cetz.draw.rect((x + 2, y + 2), (x + 14, y + 2 + 1.4 * level), stroke: none, fill: fig-ink)
  }
}

// ---------------- 34-1 电子碰撞实验装置（p.640）----------------
#let fig-34-1() = fig-canvas(640, 560, width: 72%, {
  import cetz.draw: *
  let P(x, y) = (x - 15, 640 - y)
  let t(x, y, s) = content(P(x, y), text(size: fig-font-size)[#s])
  let ln(..pts, st: fig-stroke) = line(..pts.pos().map(p => P(..p)), stroke: st)
  let heavy = fig-stroke * 2.2
  // 抽气管
  for (x0, x1, y0, y1) in ((143, 178, 235, 345), (437, 470, 170, 300)) {
    rect(P(x0, y0), P(x1, y1), stroke: fig-stroke, fill: white)
    ln((x0 + 8, y0), (x0 + 8, y1), st: fig-thin-stroke)
    ln((x1 - 8, y0), (x1 - 8, y1), st: fig-thin-stroke)
  }
  // 枪壳（粗线）与连接管
  ln((60, 508), (60, 368), (143, 368), st: heavy)
  ln((178, 368), (245, 368), st: heavy)
  ln((143, 345), (143, 368), st: fig-stroke); ln((178, 345), (178, 368), st: fig-stroke)
  ln((60, 508), (245, 508), st: heavy)
  ln((245, 358), (245, 380), st: heavy); ln((245, 497), (245, 520), st: heavy)
  // 阴极 V 形
  ln((62, 424), (115, 438), (62, 452), st: heavy)
  // 左侧引线与加速电压
  ln((32, 413), (48, 413), (48, 462), (32, 462), st: fig-stroke)
  ln((48, 413), (48, 632), st: fig-stroke)
  ln((235, 560), (235, 632), st: fig-stroke)
  ln((48, 610), (120, 610), st: fig-stroke); ln((165, 610), (235, 610), st: fig-stroke)
  ln((48, 598), (48, 622)); ln((235, 598), (235, 622))
  t(142, 608, [$V_A$])
  // 气体室（阴影壁）
  rect(P(248, 308), P(422, 562), stroke: fig-stroke, fill: none)
  rect(P(260, 320), P(410, 550), stroke: fig-stroke, fill: none)
  for i in range(0, 14) {
    let x = 250 + i * 12
    ln((x, 320), (x + 8, 308), st: fig-thin-stroke); ln((x, 562), (x + 8, 550), st: fig-thin-stroke)
  }
  for i in range(0, 20) {
    let y = 322 + i * 12
    ln((248, y + 8), (260, y), st: fig-thin-stroke); ln((410, y + 8), (422, y), st: fig-thin-stroke)
  }
  // 左壁小孔（喷口）
  rect(P(248, 427), P(262, 449), stroke: none, fill: white)
  ln((212, 428), (262, 428)); ln((212, 447), (262, 447)); ln((212, 428), (212, 447))
  // 右壁小孔
  rect(P(408, 381), P(424, 399), stroke: none, fill: white)
  // 气体分子点
  for p in ((280,345),(310,340),(345,350),(385,340),(290,380),(330,372),(400,365),(300,420),(365,410),(395,430),(285,470),(320,455),(355,480),(385,495),(300,510),(340,520),(375,530),(275,520),(400,475),(330,420),(260,400),(350,335),(310,490),(395,395)) {
    circle(P(..p), radius: 1.6, fill: fig-ink, stroke: none)
  }
  for (a, b) in (((330, 388), (305, 364)), ((385, 400), (362, 415)), ((365, 398), (358, 372)), ((350, 465), (338, 450)), ((325, 523), (318, 540)), ((395, 440), (380, 440))) {
    line(P(..a), P(..b), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.7))
  }
  // 电子束点线
  for x in range(125, 215, step: 14) { circle(P(x, 437), radius: 1.2, fill: fig-ink, stroke: none) }
  for x in range(268, 400, step: 14) { circle(P(x, 437), radius: 1.2, fill: fig-ink, stroke: none) }
  line(P(432, 388), P(480, 380), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.7))
  // 右侧管道
  ln((425, 330), (462, 330), (462, 320), (600, 320), st: fig-stroke)
  ln((462, 336), (600, 336), st: fig-thin-stroke)
  ln((432, 541), (600, 541), st: fig-stroke)
  ln((432, 551), (600, 551), st: fig-thin-stroke)
  line(P(540, 292), P(536, 352), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  // 文字
  t(140, 160, [to high speed]); t(140, 185, [vacuum pump])
  t(465, 100, [to high speed]); t(465, 125, [vacuum pump])
  t(550, 190, [electron]); t(550, 218, [energy]); t(550, 244, [measurement]); t(550, 271, [made here])
  t(326, 272, [gas])
  line(P(350, 272), P(362, 300), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  t(545, 420, [electron after]); t(545, 448, [collisions in gas])
  line(P(458, 410), P(444, 394), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  t(163, 528, [insulator])
  line(P(120, 515), P(104, 514), P(104, 505), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  t(382, 588, [conductor])
  line(P(335, 592), P(312, 580), P(310, 568), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
})

// ---------------- 34-2 汞/铯能级图（p.641）----------------
#let fig-34-2() = fig-canvas(640, 700, width: 62%, {
  import cetz.draw: *
  let P(x, y) = (x - 15, 710 - y)
  let t(x, y, s) = content(P(x, y), text(size: fig-font-size)[#s])
  let ln(..pts, st: fig-stroke) = line(..pts.pos().map(p => P(..p)), stroke: st)
  let hv = fig-stroke * 1.4
  rect(P(15, 8), P(655, 708), stroke: fig-stroke, fill: none)
  content(P(70, 380), angle: 90deg, text(size: fig-font-size, weight: "bold")[Energy above ground state in ev])
  t(193, 66, [(a)]); t(193, 105, [mercury])
  t(483, 66, [(b)]); t(483, 105, [cesium])
  // mercury
  ln((162, 145), (162, 667), st: hv)
  stipple-band(P(162, 218), P(215, 148), r: 1.3, n: 260)
  t(278, 178, [ionization])
  ln((162, 218), (215, 218), st: hv); ln((226, 218), (236, 218), (246, 218), st: fig-stroke)
  for (y, s) in ((218, [10.4]), (284, [8.84]), (380, [6.67]), (458, [4.86])) {
    if y > 218 { ln((162, y), (215, y), st: hv) }
    ln((226, y), (232, y), st: fig-stroke); ln((240, y), (246, y), st: fig-stroke)
    t(287, y, s)
  }
  // cesium
  ln((425, 427), (425, 667), st: hv)
  stipple-band(P(425, 503), P(478, 430), r: 1.3, n: 260)
  t(527, 466, [ionization])
  ln((425, 503), (478, 503), st: hv); ln((482, 503), (488, 503), st: fig-stroke); ln((496, 503), (502, 503), st: fig-stroke)
  t(553, 503, [3.87])
  for (y, s) in ((573, [2.3]), (612, [1.38])) {
    ln((425, y), (478, y), st: fig-stroke)
    t(553, y, s)
  }
  // ground state 基线
  ln((120, 667), (155, 667), st: hv); ln((165, 667), (260, 667), st: hv)
  t(272, 667, [0])
  ln((280, 667), (298, 667), st: hv)
  t(352, 654, [ground]); t(345, 684, [state])
  ln((390, 667), (418, 667), st: hv); ln((428, 667), (470, 667), st: hv)
  t(533, 667, [0]); ln((543, 667), (570, 667), st: hv)
})

// ---------------- 34-3 电子碰撞能量变化三幅（p.643）----------------
#let fig-34-3() = fig-canvas(1410, 1120, width: 85%, {
  import cetz.draw: *
  let P(x, y) = (x, 1120 - y)
  let t(x, y, s, ..a) = content(P(x, y), text(size: fig-font-size, ..a)[#s])
  let ln(..pts, st: fig-stroke) = line(..pts.pos().map(p => P(..p)), stroke: st)
  let hv = fig-stroke * 3
  let wd = (paint: white, thickness: 1.2pt, dash: "dashed")
  let arrow(..pts) = line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  let panel(y0, y1) = rect(P(12, y0), P(1405, y1), stroke: none, fill: rgb("#E8E8E8"))
  // 原子板：x0,y0 左上；rows 为细线 y；bar 为粗线 y；dotat 为核点 y
  let board(x0, y0, y1, rows, bar, dotat: none) = {
    rect(P(x0, y0), P(x0 + 118, y1), stroke: fig-stroke, fill: white)
    for y in rows { ln((x0 + 10, y), (x0 + 100, y), st: fig-stroke) }
    ln((x0 + 12, bar), (x0 + 100, bar), st: hv)
    if dotat != none { circle(P(x0 + 57, dotat), radius: 4.5, fill: fig-ink, stroke: none) }
  }
  // 条纹“load”
  let load(x0, y0, x1, y1) = {
    rect(P(x0, y0), P(x1, y1), stroke: fig-stroke, fill: white)
    let y = y0 + 4
    while y < y1 { ln((x0, y), (x1, y), st: fig-thin-stroke); y = y + 5 }
    rect(P(x0, y0), P(x0 + (x1 - x0) / 2, y1), stroke: none, fill: fig-ink.transparentize(70%))
  }
  let electron(x, y, ax0, ay0, ax1, ay1) = {
    ln((ax0, ay0), (ax1, ay1), st: fig-stroke)
    line(P(ax1 - 10, ay1 + 3), P(ax1, ay1), stroke: fig-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
    circle(P(x, y), radius: 6, fill: fig-ink, stroke: none)
  }
  // (a)
  panel(2, 350)
  t(117, 28, [(a)]); t(434, 33, [before], weight: "bold"); t(960, 35, [after], weight: "bold")
  board(450, 82, 250, (100, 118, 135, 172), 234, dotat: 188)
  circle(P(507, 234), radius: 5, fill: fig-ink, stroke: none)
  board(865, 82, 252, (100, 118, 135, 172), 236, dotat: 188)
  circle(P(917, 236), radius: 5, fill: fig-ink, stroke: none)
  load(262, 243, 285, 302)
  electron(273, 316, 222, 327, 325, 303)
  line(P(285, 247), P(500, 190), stroke: wd); line(P(285, 302), P(500, 236), stroke: wd)
  load(1138, 158, 1160, 215)
  electron(1148, 226, 1097, 233, 1198, 218)
  line(P(985, 180), P(1138, 165), stroke: wd); line(P(965, 236), P(1138, 215), stroke: wd)
  t(265, 150, [energy levels of atom])
  line(P(390, 152), P(430, 150), P(475, 138), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  t(706, 243, [energy of atom])
  arrow((620, 243), (555, 238)); arrow((796, 245), (868, 236))
  // (b)
  panel(390, 725)
  t(125, 425, [(b)])
  board(452, 455, 625, (470, 488, 507, 543), 604, dotat: 526)
  circle(P(507, 604), radius: 5, fill: fig-ink, stroke: none)
  load(270, 572, 298, 665)
  electron(287, 677, 235, 689, 340, 665)
  line(P(298, 574), P(505, 528), stroke: wd); line(P(298, 662), P(505, 610), stroke: wd)
  board(865, 455, 628, (470, 490, 510, 603), 543)
  load(905, 545, 930, 608)
  ln((915, 505), (929, 515), st: fig-thin-stroke)
  load(1140, 580, 1156, 595)
  electron(1152, 603, 1100, 605, 1198, 603)
  line(P(1030, 605), P(1140, 600), stroke: wd)
  t(716, 601, [energy of atom])
  arrow((632, 604), (556, 608)); line(P(806, 590), P(830, 560), P(866, 538), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  // (c)
  panel(767, 1105)
  t(118, 800, [(c)])
  board(452, 850, 1025, (868, 885, 905, 1000), 937)
  board(865, 850, 1025, (868, 885, 905, 937), 1000)
  load(1135, 902, 1157, 960)
  let pts = range(0, 41).map(i => P(1095 + i * 2.75, 983 - 8 * calc.sin(i * 45deg) - (i * 0.2)))
  line(..pts, stroke: fig-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  t(703, 975, [energy of atom])
  arrow((620, 968), (560, 940)); arrow((790, 975), (866, 995))
})

// ---------------- 34-6 光子碰撞能量变化四幅（p.647）----------------
#let fig-34-6() = fig-canvas(1420, 1470, width: 66%, {
  import cetz.draw: *
  let P(x, y) = (x - 140, 1470 - y)
  let t(x, y, s, ..a) = content(P(x, y), text(size: fig-font-size, ..a)[#s])
  let ln(..pts, st: fig-stroke) = line(..pts.pos().map(p => P(..p)), stroke: st)
  let hv = fig-stroke * 3
  let wd = (paint: white, thickness: 1.2pt, dash: "dashed")
  let mk = (end: ">", fill: fig-ink, scale: 0.8)
  let arrow(..pts) = line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke, mark: mk)
  let panel(y0, y1) = rect(P(148, y0), P(1548, y1), stroke: none, fill: rgb("#E8E8E8"))
  // 原子板：左上 (x0,y0)，宽 110，高 h；rows 细线，bar 粗线（可为 none）；带点画电离区
  let board(x0, y0, h, rows, bar, dotat: none, ion: 28) = {
    rect(P(x0, y0), P(x0 + 110, y0 + h), stroke: fig-stroke, fill: white)
    stipple-band(P(x0 + 6, y0 + 7 + ion), P(x0 + 104, y0 + 7), r: 1.3, n: 180)
    for y in rows { ln((x0 + 8, y), (x0 + 100, y), st: fig-stroke) }
    if bar != none { ln((x0 + 10, bar), (x0 + 98, bar), st: hv) }
    if dotat != none { circle(P(x0 + 50, dotat), radius: 4.5, fill: fig-ink, stroke: none) }
  }
  let load(x0, y0, x1, y1) = {
    rect(P(x0, y0), P(x1, y1), stroke: fig-stroke, fill: white)
    let y = y0 + 4
    while y < y1 { ln((x0, y), (x1, y), st: fig-thin-stroke); y = y + 5 }
    rect(P(x0, y0), P(x0 + (x1 - x0) / 2, y1), stroke: none, fill: fig-ink.transparentize(70%))
  }
  let photon(x0, y0, x1, y1) = {
    let n = 48
    let pts = range(0, n + 1).map(i => {
      let u = i / n
      P(x0 + (x1 - x0) * u, y0 + (y1 - y0) * u + 9 * calc.sin(u * 8 * 360deg))
    })
    line(..pts, stroke: fig-stroke, mark: mk)
  }
  // (a)
  panel(38, 380)
  t(280, 68, [(a)]); t(580, 70, [before], weight: "bold"); t(1103, 70, [after], weight: "bold")
  board(600, 123, 162, (183, 205), 265, dotat: 229)
  board(1017, 125, 163, (186, 212), 270, dotat: 230)
  load(417, 282, 442, 330); photon(352, 360, 505, 318)
  line(P(443, 285), P(640, 232), stroke: wd); line(P(442, 330), P(640, 272), stroke: wd)
  load(1285, 205, 1307, 255); photon(1215, 278, 1365, 258)
  line(P(1130, 225), P(1285, 210), stroke: wd); line(P(1130, 270), P(1285, 255), stroke: wd)
  t(462, 133, [energy]); t(450, 171, [levels]); t(462, 209, [of atom])
  line(P(512, 184), P(560, 185), P(605, 182), stroke: fig-thin-stroke, mark: mk)
  t(848, 172, [energy]); t(852, 210, [of atom])
  line(P(800, 205), P(750, 245), P(698, 270), stroke: fig-thin-stroke, mark: mk)
  line(P(905, 203), P(960, 245), P(1018, 268), stroke: fig-thin-stroke, mark: mk)
  // (b)
  panel(397, 742)
  t(281, 428, [(b)])
  board(590, 468, 160, (525, 551), 614, dotat: 550)
  board(1003, 463, 165, (508, 525), 543, ion: 30)
  load(1045, 548, 1068, 613); ln((1015, 608), (1040, 608), st: fig-stroke)
  load(405, 597, 430, 680); photon(342, 712, 500, 672)
  line(P(430, 600), P(630, 553), stroke: wd); line(P(430, 678), P(630, 620), stroke: wd)
  t(1207, 535, [photon]); t(1207, 573, [absorbed])
  t(835, 548, [energy]); t(840, 586, [of atom])
  line(P(790, 582), P(740, 612), P(690, 616), stroke: fig-thin-stroke, mark: mk)
  line(P(890, 570), P(950, 556), P(1007, 538), stroke: fig-thin-stroke, mark: mk)
  // (c)
  panel(758, 1100)
  t(282, 790, [(c)])
  board(592, 828, 160, (868, 912), 969, dotat: 897)
  board(1023, 823, 163, (870, 910), 966, dotat: 893)
  load(410, 943, 435, 1030); photon(352, 1062, 500, 1025)
  line(P(435, 945), P(640, 898), stroke: wd); line(P(435, 1025), P(645, 970), stroke: wd)
  load(1288, 875, 1310, 948); photon(1220, 970, 1372, 950)
  line(P(1135, 893), P(1288, 880), stroke: wd); line(P(1135, 963), P(1288, 953), stroke: wd)
  t(845, 895, [energy]); t(847, 933, [of atom])
  line(P(800, 935), P(750, 965), P(698, 970), stroke: fig-thin-stroke, mark: mk)
  line(P(895, 915), P(960, 950), P(1022, 963), stroke: fig-thin-stroke, mark: mk)
  // (d)
  panel(1118, 1462)
  t(278, 1153, [(d)])
  board(598, 1183, 157, (1228, 1243, 1268), 1330, dotat: 1330, ion: 30)
  load(410, 1270, 437, 1380); photon(362, 1455, 510, 1415)
  line(P(437, 1275), P(603, 1215), stroke: wd); line(P(437, 1365), P(610, 1335), stroke: wd)
  rect(P(1020, 1190), P(1130, 1350), stroke: fig-stroke, fill: white)
  stipple-band(P(1028, 1219), P(1122, 1203), r: 1.3, n: 120)
  ln((1030, 1252), (1058, 1252)); ln((1092, 1252), (1116, 1252))
  ln((1030, 1277), (1058, 1277)); ln((1030, 1340), (1056, 1340)); ln((1092, 1340), (1116, 1340))
  ln((1030, 1225), (1115, 1225), st: hv)
  load(1065, 1222, 1085, 1345)
  // 圈出电离区的白色椭圆与白色弯箭头
  let ep = range(0, 49).map(i => P(1075 + 92 * calc.cos(i * 7.5deg), 1212 + 30 * calc.sin(i * 7.5deg)))
  line(..ep, stroke: (paint: white, thickness: 2.5pt))
  line(P(1170, 1220), P(1260, 1235), P(1270, 1275), stroke: (paint: white, thickness: 2.5pt), mark: (end: ">", fill: white))
  t(1250, 1188, [same]); t(1262, 1226, [as])
  load(1283, 1292, 1297, 1308)
  circle(P(1295, 1316), radius: 4, fill: fig-ink, stroke: none)
  line(P(1238, 1323), P(1345, 1308), stroke: fig-stroke, mark: mk)
  t(860, 1272, [energy]); t(860, 1323, [of atom])
  line(P(808, 1300), P(750, 1328), P(705, 1332), stroke: fig-thin-stroke, mark: mk)
  line(P(915, 1292), P(980, 1250), P(1030, 1215), stroke: fig-thin-stroke, mark: mk)
})

// ---------------- 34-7a 氢原子能级图（p.648）----------------
#let fig-34-7a() = fig-canvas(800, 740, width: 70%, {
  import cetz.draw: *
  let P(x, y) = (x, 740 - y)
  let t(x, y, s, ..a) = content(P(x, y), text(size: fig-font-size, ..a)[#s])
  let ln(..pts, st: fig-stroke) = line(..pts.pos().map(p => P(..p)), stroke: st)
  let mk = (end: ">", fill: fig-ink, scale: 0.9)
  let down(x, y0, y1) = line(P(x, y0), P(x, y1), stroke: fig-stroke * 1.4, mark: mk)
  // 电离连续区
  stipple-band(P(177, 165), P(600, 62), r: 1.5, n: 700)
  // 左轴（以基态为零）
  ln((177, 165), (177, 686), st: fig-stroke * 1.4)
  for (y, s) in ((686, [0]), (609, [2]), (531, [4]), (455, [6]), (378, [8]), (300, [10]), (222, [12]), (165, [13.6])) {
    ln((177, y), (192, y), st: fig-stroke)
    content(P(168, y), anchor: "east", text(size: fig-font-size)[#s])
  }
  // 能级线
  ln((177, 686), (605, 686))
  for y in (297, 222, 200, 187, 180, 175, 170, 165) { ln((177, y), (600, y), st: fig-thin-stroke) }
  ln((610, 160), (618, 160), st: fig-thin-stroke); ln((622, 160), (630, 160), st: fig-thin-stroke)
  // 右轴（以电离态为零）
  ln((637, 160), (637, 686), st: fig-stroke * 1.4)
  for (y, s) in ((162, [0]), (238, [$-2$]), (315, [$-4$]), (392, [$-6$]), (470, [$-8$]), (548, [$-10$]), (625, [$-12$]), (686, [$-13.6$])) {
    ln((620, y), (637, y), st: fig-stroke)
    content(P(651, y), anchor: "west", text(size: fig-font-size)[#s])
  }
  t(665, 108, [ionization])
  content(P(125, 400), angle: 90deg, text(size: fig-font-size)[Energy above ground state in ev])
  content(P(722, 400), angle: 90deg, text(size: fig-font-size)[Energy below ionized state in ev])
  // Lyman 系
  down(233, 297, 686); down(290, 222, 686); down(348, 200, 686)
  t(218, 565, [$alpha$]); t(277, 565, [$beta$]); t(337, 565, [$gamma$]); t(385, 565, [etc.])
  t(292, 715, [Lyman series])
  // Balmer 系
  down(407, 222, 297); down(465, 200, 297); down(520, 183, 297); down(578, 177, 297)
  t(378, 252, [$H_alpha$]); t(436, 252, [$H_beta$]); t(492, 252, [$H_gamma$]); t(549, 252, [$H_delta$])
  t(603, 254, [etc.])
  t(488, 328, [Balmer series])
})

// ---------------- 34-10 环形窄水槽水波（p.654）----------------
#let fig-34-10() = fig-canvas(510, 740, width: 46%, {
  import cetz.draw: *
  let P(x, y) = (x - 60, 780 - y)
  let t(x, y, s) = content(P(x, y), text(size: fig-font-size)[#s])
  let wf = (paint: white, thickness: 1.6pt)
  let wfd = (paint: white, thickness: 0.8pt, dash: "dashed")
  let ring(dy) = {
    let top = range(0, 49).map(i => P(315 + 240 * calc.cos(i * 7.5deg), 189 + dy - 81 * calc.sin(i * 7.5deg)))
    let inner = range(0, 49).map(i => P(317 + 206 * calc.cos(i * 7.5deg), 233 + dy - 39 * calc.sin(i * 7.5deg)))
    let bot = range(0, 25).map(i => P(315 + 240 * calc.cos(i * 7.5deg), 281 + dy + 81 * calc.sin(i * 7.5deg)))
    rect(P(60, 120 + dy), P(570, 380 + dy), stroke: none, fill: rgb("#E8E8E8"))
    line(..top, stroke: fig-stroke * 1.4)
    line(..inner, stroke: fig-stroke * 1.4)
    line(..bot.map(p => (p.at(0), p.at(1))), stroke: fig-stroke * 1.4)
    line(P(75, 189 + dy), P(75, 281 + dy), stroke: fig-stroke * 1.4)
    line(P(555, 189 + dy), P(555, 281 + dy), stroke: fig-stroke * 1.4)
  }
  let curve(dy, pts, st) = catmull(..pts.map(p => P(p.at(0), p.at(1) + dy)), tension: 0.5, stroke: st)
  // (a)
  ring(0)
  t(85, 62, [(a)])
  curve(0, ((82, 215), (100, 265), (130, 322), (165, 340), (215, 305), (265, 278), (320, 310), (380, 350), (440, 330), (490, 260), (510, 252), (545, 285)).map(p => p), wf)
  curve(0, ((115, 160), (150, 135), (215, 190), (270, 182), (345, 118), (400, 140), (430, 195), (500, 180), (520, 150)), wfd)
  // (b)
  ring(404)
  t(85, 472, [(b)])
  curve(0, ((85, 640), (105, 695), (150, 735), (205, 672), (240, 700), (262, 722)), wf)
  curve(0, ((240, 738), (265, 715), (290, 682), (340, 710), (390, 750), (450, 715), (520, 650), (555, 700)), wf)
  curve(0, ((125, 600), (165, 545), (230, 595), (290, 610), (350, 530), (410, 540), (455, 600), (520, 610)), wfd)
})

// ---------------- 34-13 真空管电路（p.657）----------------
#let fig-34-13() = fig-canvas(670, 520, width: 62%, {
  import cetz.draw: *
  let P(x, y) = (x, 520 - y)
  let t(x, y, s) = content(P(x, y), text(size: fig-font-size, weight: "bold")[#s])
  let ln(..pts, st: fig-stroke * 1.5) = line(..pts.pos().map(p => P(..p)), stroke: st)
  rect(P(8, 8), P(655, 510), stroke: fig-stroke, fill: none)
  // 阴极 S 及灯丝 V
  ln((112, 143), (142, 143), (142, 293), (55, 293))
  ln((35, 208), (130, 222), (35, 243), st: fig-stroke)
  ln((85, 293), (85, 410), (122, 410))
  // 栅极
  ln((180, 62), (180, 410), st: (paint: fig-ink, dash: "dashed", thickness: 0.8pt))
  ln((482, 62), (482, 410), st: (paint: fig-ink, dash: "dashed", thickness: 0.8pt))
  // 可变电源 V1, V2
  for x in (123, 321) {
    ln((x, 385), (x, 435)); ln((x + 19, 392), (x + 19, 428))
    line(P(x - 18, 432), P(x + 49, 396), stroke: fig-stroke, mark: (end: ">", fill: fig-ink, scale: 0.8))
  }
  ln((142, 410), (321, 410)); ln((340, 410), (528, 410))
  // 电源 V3、电流表 I、板极 P
  ln((527, 385), (527, 435)); ln((546, 392), (546, 428))
  ln((546, 410), (595, 410), (595, 348))
  circle(P(595, 315), radius: 33, stroke: fig-stroke * 1.5)
  ln((595, 282), (595, 222), (513, 222))
  ln((513, 148), (513, 293), st: fig-stroke * 2.5)
  t(595, 316, [I])
  t(183, 50, [G$""_1$]); t(482, 50, [G$""_2$]); t(128, 127, [S]); t(515, 130, [P])
  t(143, 470, [V$""_1$]); t(335, 470, [V$""_2$]); t(538, 470, [V$""_3$])
})

// ---------------- 34-14 能级机械模型（p.658）----------------
#let fig-34-14() = fig-canvas(1120, 640, width: 80%, {
  import cetz.draw: *
  let P(x, y) = (x, 640 - y)
  let t(x, y, s) = content(P(x, y), text(size: fig-font-size, weight: "bold")[#s])
  let poly(..pts, st: fig-stroke * 1.5, fill: none) = line(..pts.pos().map(p => P(..p)), close: true, stroke: st, fill: fill)
  let ln(..pts, st: fig-stroke * 1.5) = line(..pts.pos().map(p => P(..p)), stroke: st)
  let hatch(xl, ytl, ybl, xr, ytr, ybr) = {
    let x = xl + 6
    while x < xr - 2 {
      let u = (x - xl) / (xr - xl)
      ln((x, ytl + (ytr - ytl) * u + 3), (x, ybl + (ybr - ybl) * u - 3), st: fig-thin-stroke * 0.8)
      x = x + 7
    }
  }
  let arc-arrow(..pts) = line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.9))
  rect(P(8, 15), P(1110, 625), stroke: fig-stroke, fill: none)
  // 地面 G
  ln((130, 517), (718, 572), (992, 385), (872, 378))
  ln((130, 517), (298, 447))
  // A：顶面、前面、右侧面
  poly((414, 103), (505, 82), (865, 90), (790, 118), fill: white)
  poly((414, 103), (790, 118), (790, 455), (695, 515), (695, 320), (652, 272), (648, 142), (525, 137), (414, 165), fill: white)
  poly((790, 118), (865, 90), (868, 415), (790, 455), fill: white)
  hatch(790, 118, 455, 865, 90, 415)
  // B：顶面与右侧阴影面
  poly((430, 165), (555, 168), (648, 143), (523, 138), fill: white)
  poly((558, 168), (648, 143), (652, 272), (558, 305), fill: white)
  hatch(558, 168, 305, 648, 143, 272)
  // D：顶面与右侧面
  poly((565, 315), (652, 272), (782, 278), (695, 320), fill: white)
  poly((695, 320), (782, 278), (790, 455), (695, 515), fill: white)
  hatch(695, 320, 515, 782, 278, 455)
  // 前大面（含 C 台阶）
  poly((302, 203), (400, 203), (430, 205), (430, 165), (555, 168), (558, 305), (565, 315), (695, 320), (695, 515), (302, 482), fill: white)
  ln((302, 482), (695, 515), st: fig-stroke * 2.5)
  // A 顶面上的油灰球
  for (x, y) in ((495, 97), (525, 93), (548, 88), (560, 98), (585, 92), (598, 100), (618, 95), (672, 98), (705, 96), (728, 106), (758, 100), (775, 104), (808, 102)) {
    circle(P(x, y), radius: 6, stroke: fig-stroke, fill: white)
  }
  // 标注
  t(680, 37, [A]); t(477, 213, [B]); t(337, 132, [C]); t(722, 222, [D]); t(250, 583, [G])
  arc-arrow((672, 50), (655, 80), (648, 103))
  arc-arrow((345, 145), (385, 170), (398, 200))
  arc-arrow((478, 198), (468, 168), (522, 152))
  arc-arrow((722, 235), (700, 270), (680, 298))
  arc-arrow((258, 570), (300, 535), (355, 520))
})

