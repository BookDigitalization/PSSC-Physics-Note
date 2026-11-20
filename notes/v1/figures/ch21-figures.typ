// 第 21 章 CeTZ 矢量重绘。坐标均在原书扫描页（150 dpi 像素）上量得后换算成 cm；原图多为示意图，位置与曲线按原图量取，仅供示意。
#import "@preview/cetz:0.4.2": canvas, draw
#import "../lib.typ": vect

#let fs = 8.5pt
#let u = 0.01693   // 150 dpi 下 1 像素 = 0.01693 cm

// 像素 → 画布坐标（y 向上）。ox, oy 为该图左上角的像素坐标。
#let P(ox, oy, x, y) = ((x - ox) * u, -(y - oy) * u)

// ---------- 图 21-2：火星相对恒星的视运动 ----------
#let fig-21-2() = canvas(length: 1cm, {
  import draw: *
  let p(x, y) = P(192, 143, x, y)
  rect(p(192, 143), p(665, 553), fill: luma(236), stroke: none)
  // 恒星
  for (x, y) in ((219, 193), (231, 213), (351, 207), (418, 219), (338, 274), (419, 282), (287, 431), (498, 351), (541, 371), (650, 380), (640, 394), (461, 349), (470, 361), (477, 350)) {
    circle(p(x, y), radius: 0.07, fill: black, stroke: none)
  }
  content(p(651, 259), text(size: 9pt)[★])
  content(p(428, 494), text(size: 9pt)[★])
  // 路径（时间顺序：6 月 1 日 → 次年 2 月 1 日）
  line(p(595, 421), p(490, 419), p(440, 411), p(413, 397), p(380, 389), p(360, 386), p(372, 396), p(396, 405), p(407, 404), p(418, 398), p(416, 390), p(402, 385), p(385, 373), p(353, 356), p(285, 312), p(209, 248), stroke: 0.6pt)
  for (x, y) in ((595, 421), (490, 419), (413, 397), (358, 387), (405, 404), (404, 388), (353, 356), (285, 312), (209, 248)) {
    circle(p(x, y), radius: 0.1, fill: luma(236), stroke: 0.6pt)
  }
  let lab(x, y, t, anchor: "center") = content(p(x, y), text(size: 7.5pt)[#t], anchor: anchor)
  lab(254, 203, [Aries]); lab(366, 246, [Pegasus]); lab(631, 238, [Altair]); lab(503, 380, [Aquarius])
  lab(476, 481, [Fomalhaut])
  lab(240, 249, [Feb. 1], anchor: "west"); lab(310, 308, [Jan. 1], anchor: "west"); lab(366, 351, [Dec. 1], anchor: "west")
  lab(432, 376, [Nov. 1]); lab(442, 391, text(size: 6pt)[Aug 1]); lab(338, 387, [Sept. 1], anchor: "east")
  lab(418, 418, [Oct. 1]); lab(514, 408, [July 1]); lab(614, 408, [June 1])
})

// ---------- 图 21-7a：第谷·布拉赫的地心系统 ----------
#let fig-21-7a() = canvas(length: 1cm, {
  import draw: *
  let ox = 815
  let oy = 188
  let p(x, y) = P(ox, oy, x, y)
  let S = (1005, 380)
  let E = (1010, 460)
  // 行星绕太阳的轨道
  for (r, name, a) in ((190, "土星", 80), (152, "木星", 72), (105, "火星", 66)) {
    circle(p(..S), radius: r * u, stroke: 0.7pt)
    let ang = a * 1deg
    let q = (S.at(0) + r * calc.cos(ang), S.at(1) - r * calc.sin(ang))
    circle(p(..q), radius: 0.07, fill: black, stroke: none)
    content(p(q.at(0) + 8, q.at(1) - 2), text(size: 8pt)[#name], anchor: "west", angle: -(a - 90) * 1deg)
  }
  circle(p(..S), radius: 52 * u, stroke: 0.7pt)
  circle(p(..S), radius: 30 * u, stroke: 0.7pt)
  // 太阳绕地球的圆；月球绕地球的小圆
  circle(p(..E), radius: 80 * u, stroke: 0.7pt)
  circle(p(..E), radius: 24 * u, stroke: 0.7pt)
  // 金星、水星、月球
  circle(p(1022, 331), radius: 0.07, fill: black, stroke: none)
  content(p(1030, 325), text(size: 7pt)[金星], anchor: "west", angle: -50deg)
  circle(p(1019, 352), radius: 0.07, fill: black, stroke: none)
  content(p(1026, 350), text(size: 7pt)[水星], anchor: "west", angle: -60deg)
  circle(p(1024, 438), radius: 0.07, fill: black, stroke: none)
  content(p(1030, 432), text(size: 7pt)[月], anchor: "west", angle: -60deg)
  // 太阳、地球
  circle(p(..S), radius: 0.17, fill: white, stroke: 0.7pt)
  content(p(..S), text(size: 7pt)[S])
  circle(p(..E), radius: 0.1, fill: black, stroke: none)
})

// ---------- 图 21-9：开普勒面积相等定律 ----------
#let fig-21-9() = canvas(length: 1cm, {
  import draw: *
  let ox = 740
  let oy = 130
  let p(x, y) = P(ox, oy, x, y)
  let C = (968, 290)
  let a = 211
  let b = 150
  let pt(th) = (C.at(0) + a * calc.cos(th * 1deg), C.at(1) - b * calc.sin(th * 1deg))
  let S = (868, 282)
  let arc(t0, t1) = range(0, 41).map(i => p(..pt(t0 + (t1 - t0) * i / 40)))
  // 阴影：面积 A、B
  merge-path(fill: luma(205), stroke: none, {
    line(p(..S), p(..pt(140)))
    line(..arc(140, 218))
    line(p(..pt(218)), p(..S))
  })
  merge-path(fill: luma(205), stroke: none, {
    line(p(..S), p(..pt(-11)))
    line(..arc(-11, 19))
    line(p(..pt(19)), p(..S))
  })
  line(..arc(0, 360), stroke: 0.8pt, close: true)
  for th in (-11, 19, 140, 218) {
    line(p(..S), p(..pt(th)), stroke: 0.5pt)
  }
  // 火星与箭头
  circle(p(..pt(60)), radius: 0.12, fill: black, stroke: none)
  content(p(..pt(60)), text(size: 8pt)[ 火星], anchor: "west")
  line(p(..pt(66)), p(..pt(76)), stroke: 0.9pt, mark: (end: ">"))
  circle(p(..S), radius: 0.1, fill: white, stroke: 0.6pt)
  content(p(868, 308), text(size: 8pt)[太阳])
  content(p(805, 282), text(size: 9pt)[$A$])
  content(p(1065, 278), text(size: 9pt)[$B$])
  content(p(..pt(-11)), text(size: 8pt)[ $t_1$], anchor: "west")
  content(p(..pt(19)), text(size: 8pt)[ $t_2$], anchor: "south-west")
  content(p(..pt(140)), text(size: 8pt)[$t_3$ ], anchor: "south-east")
  content(p(..pt(218)), text(size: 8pt)[$t_4$ ], anchor: "north")
})

// ---------- 图 21-14：太阳对行星的引力 ----------
#let fig-21-14() = canvas(length: 1cm, {
  import draw: *
  let ox = 192
  let oy = 143
  let p(x, y) = P(ox, oy, x, y)
  rect(p(192, 143), p(676, 497), fill: luma(236), stroke: none)
  let S = (432, 313)
  // 两条轨道（椭圆，示意）
  let ell(rx, ry) = range(0, 61).map(i => p(S.at(0) + rx * calc.cos(i * 6deg), S.at(1) + ry * calc.sin(i * 6deg)))
  line(..ell(215, 85), stroke: 0.6pt + white, close: true)
  line(..ell(105, 40), stroke: 0.6pt + white, close: true)
  let E = (330, 288)
  let M = (525, 418)
  circle(p(..S), radius: 0.12, fill: white, stroke: 0.7pt)
  content(p(452, 310), text(size: 8pt)[Sun], anchor: "west")
  circle(p(..E), radius: 0.1, fill: black, stroke: none)
  content(p(318, 285), text(size: 8pt)[Earth], anchor: "east")
  circle(p(..M), radius: 0.1, fill: black, stroke: none)
  content(p(535, 428), text(size: 8pt)[Mars], anchor: "west")
  // 力
  line(p(342, 292), p(404, 306), stroke: 1.4pt, mark: (end: ">"))
  content(p(364, 276), text(size: 8pt)[$vect(F)_e$])
  line(p(517, 408), p(490, 380), stroke: 1.4pt, mark: (end: ">"))
  content(p(478, 403), text(size: 8pt)[$vect(F)_M$])
  // 距离
  line(p(335, 337), p(428, 320), stroke: 0.6pt, mark: (start: ">", end: ">"))
  content(p(380, 341), text(size: 8pt)[$R_1$])
  line(p(437, 320), p(520, 410), stroke: 0.6pt, mark: (start: ">", end: ">"))
  content(p(515, 360), text(size: 8pt)[$R_2$])
  content(p(398, 172), text(size: 10.5pt)[$F_e = 4 pi^2 K m_e / R_1^2$])
  content(p(470, 466), text(size: 10.5pt)[$F_M = 4 pi^2 K m_M / R_2^2$])
})

// ---------- 图 21-15：两质量间的引力 ----------
#let fig-21-15() = canvas(length: 1cm, {
  import draw: *
  let ox = 730
  let oy = 143
  let p(x, y) = P(ox, oy, x, y)
  rect(p(730, 143), p(1210, 420), fill: luma(236), stroke: none)
  circle(p(800, 243), radius: 22 * u, fill: white, stroke: 0.7pt)
  circle(p(1130, 242), radius: 40 * u, fill: white, stroke: 0.7pt)
  content(p(800, 243), text(size: 8pt)[$m_1$])
  content(p(1130, 242), text(size: 8pt)[$m_2$])
  line(p(822, 230), p(945, 230), stroke: 1.4pt, mark: (end: ">"))
  content(p(883, 212), text(size: 8pt)[$vect(F)_(2-1)$])
  line(p(1090, 253), p(965, 253), stroke: 1.4pt, mark: (end: ">"))
  content(p(1025, 272), text(size: 8pt)[$vect(F)_(1-2)$])
  line(p(800, 265), p(800, 380), stroke: (thickness: 0.4pt, dash: "dotted"))
  line(p(1130, 282), p(1130, 380), stroke: (thickness: 0.4pt, dash: "dotted"))
  line(p(802, 375), p(1128, 375), stroke: 0.6pt, mark: (start: ">", end: ">"))
  rect(p(945, 366), p(975, 384), fill: luma(236), stroke: none)
  content(p(960, 375), text(size: 8pt)[$R$])
})

// ---------- 图 21-17：卡文迪什扭秤（简化图） ----------
#let fig-21-17() = canvas(length: 1cm, {
  import draw: *
  let ox = 192
  let oy = 143
  let p(x, y) = P(ox, oy, x, y)
  rect(p(192, 143), p(668, 566), fill: luma(236), stroke: none)
  // 天花板与钩
  rect(p(240, 172), p(625, 182), fill: none, stroke: 0.5pt)
  for k in range(0, 40) {
    line(p(244 + k * 9.6, 182), p(252 + k * 9.6, 170), stroke: 0.4pt)
  }
  arc(p(435, 202), start: 180deg, stop: 360deg, radius: 0.18, stroke: 1pt)
  // 悬丝
  line(p(435, 205), p(435, 400), stroke: 0.9pt)
  // 扭转的箭头（椭圆弧）
  arc(p(435, 345), start: 180deg, stop: 450deg, radius: (0.55, 0.12), stroke: 0.5pt, mark: (end: ">"))
  // 三角架与杆
  line(p(435, 400), p(388, 492), stroke: 0.9pt, mark: (end: ">"))
  line(p(435, 400), p(482, 485), stroke: 0.9pt, mark: (end: ">"))
  line(p(305, 508), p(568, 478), stroke: 2pt)
  circle(p(305, 508), radius: 0.1, fill: white, stroke: 0.7pt)
  circle(p(568, 477), radius: 0.1, fill: white, stroke: 0.7pt)
  // 大质量物体与力
  circle(p(240, 468), radius: 22 * u, fill: black, stroke: none)
  circle(p(645, 520), radius: 22 * u, fill: black, stroke: none)
  line(p(290, 502), p(258, 484), stroke: 0.9pt, mark: (end: ">"))
  line(p(582, 478), p(620, 502), stroke: 0.9pt, mark: (end: ">"))
  content(p(262, 505), text(size: 8pt)[$vect(F)$])
  content(p(597, 470), text(size: 8pt)[$vect(F)$])
})
