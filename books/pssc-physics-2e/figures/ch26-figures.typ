// Ch.26 (Electric Charge and Electric Force) CeTZ 线条图 —— p.468–p.480。
// 照片类另存 fig26-*.png 灰度位图（26 - 1/2a-d/3/7a-c/12/14/15/17/18/19/20/22/23/27）。
// 重画依据：扫描 200 dpi 裁图的像素坐标（x 向右、y 向下），经 P 换算为画布坐标（1 单位 = 10 px，y 向上）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz
#let trotate = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let thick = 1.5 * fig-stroke

// 像素坐标 → 画布坐标：H 为裁图高度（px）。
#let mkP(H, ox: 0) = (x, y) => ((x + ox) / 10, (H - y) / 10)

// 带符号的小字：s 为 "+" 或 "-"。
#let pm(s) = if s == "+" { [$+$] } else { [$−$] }

// 多段折线（像素点）。
#let pl(P, ..pts, stroke: fig-stroke, close: false, fill: none) = {
  cetz.draw.line(..pts.pos().map(p => P(p.at(0), p.at(1))), stroke: stroke, close: close, fill: fill)
}

// 椭圆（像素半径；rot 为画布内逆时针角）。
#let ell(P, c, rx, ry, rot: 0deg, fill: none, stroke: fig-stroke) = {
  let (fl, sk) = (fill, stroke)
  import cetz.draw: *
  group({
    translate(P(c.at(0), c.at(1)))
    rotate(rot)
    circle((0, 0), radius: (rx / 10, ry / 10), fill: fl, stroke: sk)
  })
}

// 椭圆弧折线（角度为数学方向，y 向上）。
#let arcpl(P, c, rx, ry, a0, a1, stroke: fig-stroke) = {
  let n = 24
  let pts = range(0, n + 1).map(i => {
    let a = a0 + (a1 - a0) * i / n
    (c.at(0) + rx * calc.cos(a * 1deg), c.at(1) - ry * calc.sin(a * 1deg))
  })
  pl(P, ..pts, stroke: stroke)
}

// 放符号：pts 为 ((x, y, "+"), …)
#let small(body, sz) = if sz == none { body } else { text(size: sz, body) }
#let signs(P, pts, sz: none) = {
  for s in pts { lab(P(s.at(0), s.at(1)), small(pm(s.at(2)), sz)) }
}

// 圆柱棒：a、b 为两端中心（像素），r 为半宽（像素）；cap 指有椭圆端面的一端。
#let rod(P, a, b, r, cap: "b", fill: shade) = {
  let fl = fill
  import cetz.draw: *
  let (ax, ay) = P(a.at(0), a.at(1))
  let (bx, by) = P(b.at(0), b.at(1))
  let dx = bx - ax
  let dy = by - ay
  let L = calc.sqrt(dx * dx + dy * dy)
  let ang = calc.atan2(dx, dy)
  group({
    translate((ax, ay))
    rotate(ang)
    rect((0, -r / 10), (L, r / 10), fill: fl, stroke: fig-stroke)
    let cx = if cap == "b" { L } else { 0 }
    circle((cx, 0), radius: (r / 25, r / 10), fill: fl, stroke: fig-stroke)
  })
}

// 沿棒的 a→b 方向，按比例 t 与垂直偏移 off（像素）取点；返回 (x, y) 像素。
#let along(a, b, t, off) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let L = calc.sqrt(dx * dx + dy * dy)
  (a.at(0) + t * dx - off * dy / L, a.at(1) + t * dy + off * dx / L)
}
#let rodsigns(P, a, b, items, sz: none) = {
  for it in items {
    let p = along(a, b, it.at(0), it.at(1))
    lab(P(p.at(0), p.at(1)), small(pm(it.at(2)), sz))
  }
}

// 验电器（锥形烧瓶）：cx 轴线；yc 瓶口环；yb 瓶底；wn 瓶颈宽；wb 瓶底宽；ys 肩部；
// yr 金属杆下端；lx、ly 金箔张开的水平与竖直量；rb 顶部小球半径；bsign 球内符号。
#let electroscope(P, cx, yc, yb, wn, wb, ys, yr, lx, ly, rb: 11, bsign: (), bsz: none) = {
  import cetz.draw: *
  let hn = wn / 2
  let hb = wb / 2
  // 瓶口环、塞子
  rect(P(cx - hn - 5, yc - 3), P(cx + hn + 5, yc + 6), stroke: fig-stroke)
  rect(P(cx - hn + 4, yc - 20), P(cx + hn - 4, yc - 3), stroke: fig-stroke)
  // 瓶身
  pl(P, (cx - hn, yc + 6), (cx - hn, ys), (cx - hb + 3, yb - 22))
  pl(P, (cx + hn, yc + 6), (cx + hn, ys), (cx + hb - 3, yb - 22))
  bezier(P(cx - hb + 3, yb - 22), P(cx - hb + 28, yb), P(cx - hb - 2, yb - 4), stroke: fig-stroke)
  bezier(P(cx + hb - 3, yb - 22), P(cx + hb - 28, yb), P(cx + hb + 2, yb - 4), stroke: fig-stroke)
  pl(P, (cx - hb + 28, yb), (cx + hb - 28, yb))
  // 顶球与细杆、金属杆、金箔
  circle(P(cx, yc - 20 - rb - 4), radius: rb / 10, stroke: fig-stroke)
  pl(P, (cx, yc - 20 - 4), (cx, yc - 20))
  pl(P, (cx, yc - 3), (cx, yr), stroke: thick)
  pl(P, (cx, yr), (cx - lx, yr + ly))
  pl(P, (cx, yr), (cx + lx, yr + ly))
  for s in bsign { lab(P(cx + s.at(0), yc - 24 - rb + s.at(1)), small(pm(s.at(2)), bsz)) }
}

// ---------------------------------------------------------------------------
// Fig. 26-4 (p.468) 验电器：(a) 带电，叶片张开；(b) 金属球接触旋钮，叶片垂落。
// 裁图 620×390 px。
// ---------------------------------------------------------------------------
#let fig-26-4() = fig-canvas(62, 39, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(390)
  // (a)
  electroscope(P, 115, 147, 375, 30, 150, 178, 312, 27, 33, bsign: ((0, 0, "+"),))
  signs(P, ((103, 212, "+"), (130, 265, "+"), (95, 318, "+"), (78, 330, "+"), (133, 325, "+"), (146, 331, "+")))
  lab(P(40, 95), [(a)])
  circle(P(180, 75), radius: 3.5, stroke: fig-stroke)
  pl(P, (212, 62), (328, 36), (210, 84))
  pl(P, (35, 378), (210, 378))
  // (b)
  electroscope(P, 405, 147, 375, 30, 150, 178, 315, 14, 33, rb: 10)
  signs(P, ((395, 188, "+"), (385, 330, "+"), (432, 330, "+")))
  lab(P(325, 95), [(b)])
  circle(P(445, 75), radius: 3.5, stroke: fig-stroke)
  pl(P, (476, 60), (592, 34), (474, 82))
  signs(P, ((433, 68, "+"), (449, 68, "+"), (437, 85, "+"), (453, 85, "+")))
  pl(P, (330, 378), (500, 378))
})

// ---------------------------------------------------------------------------
// Fig. 26-5 (p.468) 手持石墨棒接触带电验电器旋钮，叶片垂落（扫描图中无文字）。
// 裁图 620×340 px。
// ---------------------------------------------------------------------------
#let fig-26-5() = fig-canvas(62, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(340)
  electroscope(P, 140, 130, 335, 30, 120, 160, 268, 22, 30, rb: 9)
  // 石墨棒
  pl(P, (122, 64), (468, 116), (472, 136), (126, 88), close: true, fill: shade)
  // 手
  pl(P, (340, 88), (372, 66), (415, 50), (470, 42), (516, 36), (505, 100), (478, 112))
  pl(P, (356, 120), (380, 135), (410, 152), (438, 152), (462, 135), (478, 112))
  // 叶片垂落的箭头
  pl(P, (112, 298), (128, 308))
  line(P(104, 296), P(126, 309), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  line(P(178, 296), P(155, 309), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  pl(P, (65, 336), (495, 336))
})

// ---------------------------------------------------------------------------
// Fig. 26-6 (p.469) 静电感应：(a) 两金属棒接触；(b) 分开；(c) 移走带电体。
// 裁图 1300×770 px，x 向右平移 30 px 以容纳 (c) 标注。
// ---------------------------------------------------------------------------
#let fig-26-6() = fig-canvas(133, 77, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(770, ox: 30)
  // (a) 接触的两根金属棒
  rod(P, (385, 62), (625, 170), 19)
  rod(P, (625, 170), (870, 278), 19)
  rodsigns(P, (385, 62), (625, 170), ((0.04, 0, "+"), (0.14, 0, "+"), (0.28, 0, "+"), (0.38, 0, "+"), (0.54, 0, "+"), (0.66, 0, "+"), (0.82, 0, "+")))
  lab(P(630, 182), [$+$])
  rodsigns(P, (625, 170), (870, 278), ((0.55, -5, "-"), (0.65, -5, "-"), (0.75, -5, "-"), (0.85, -5, "-"), (0.62, 8, "-"), (0.72, 8, "-"), (0.82, 8, "-"), (0.92, 8, "-")))
  rod(P, (1225, 195), (930, 300), 17, cap: "b", fill: white)
  rodsigns(P, (930, 300), (1225, 195), ((0.04, -6, "+"), (0.09, -6, "+"), (0.14, -6, "+"), (0.19, -6, "+"), (0.04, 6, "+"), (0.09, 6, "+"), (0.14, 6, "+"), (0.19, 6, "+")))
  lab(P(287, 98), [(a)])
  // (b) 分开
  rod(P, (205, 238), (455, 350), 19)
  rodsigns(P, (205, 238), (455, 350), ((0.03, 0, "+"), (0.12, 0, "+"), (0.23, -3, "+"), (0.42, 0, "+"), (0.62, 3, "+"), (0.7, 0, "+"), (0.82, 3, "+"), (0.9, 0, "+")))
  rod(P, (490, 375), (740, 485), 19)
  rodsigns(P, (490, 375), (740, 485), ((0.06, -5, "-"), (0.14, 6, "-"), (0.22, -5, "-"), (0.38, 5, "-"), (0.58, -4, "-"), (0.68, 5, "-"), (0.82, -4, "-"), (0.92, 4, "-")))
  rod(P, (1090, 385), (795, 500), 17, cap: "b", fill: white)
  rodsigns(P, (795, 500), (1090, 385), ((0.04, -6, "+"), (0.09, -6, "+"), (0.14, -6, "+"), (0.19, -6, "+"), (0.04, 6, "+"), (0.09, 6, "+"), (0.14, 6, "+"), (0.19, 6, "+")))
  lab(P(115, 283), [(b)])
  // (c) 移走带电体
  rod(P, (50, 430), (300, 540), 19)
  rodsigns(P, (50, 430), (300, 540), ((0.04, 0, "+"), (0.14, 0, "+"), (0.24, 3, "+"), (0.4, 0, "+"), (0.52, 3, "+"), (0.64, 0, "+"), (0.78, 3, "+"), (0.9, 0, "+")))
  rod(P, (340, 555), (590, 665), 19)
  rodsigns(P, (340, 555), (590, 665), ((0.06, -5, "-"), (0.16, 6, "-"), (0.28, -5, "-"), (0.45, 5, "-"), (0.6, -4, "-"), (0.72, 5, "-"), (0.85, -4, "-"), (0.94, 4, "-")))
  lab(P(-20, 470), [(c)])
})

// ---------------------------------------------------------------------------
// Fig. 26-8 (p.471) 验电器检验电荷符号：(a) 正电荷靠近带正电验电器；
// (b) 负电荷逐渐靠近。裁图 1230×490 px。
// ---------------------------------------------------------------------------
#let fig-26-8() = fig-canvas(123, 49, {
  import "@preview/cetz:0.4.2" as cetz
  let sz = 0.6 * fig-font-size
  import cetz.draw: *
  let P = mkP(490)
  // (a) 左
  electroscope(P, 100, 130, 285, 22, 92, 152, 232, 22, 28, rb: 14, bsign: ((-4, 0, "+"), (5, -3, "+"), (4, 6, "+")), bsz: sz)
  signs(P, ((78, 242, "+"), (122, 240, "+"), (76, 258, "+"), (126, 258, "+")), sz: sz)
  // (a) 右
  electroscope(P, 310, 130, 285, 22, 92, 152, 200, 28, 45, rb: 14, bsign: ((-5, 0, "-"), (6, 2, "-")), bsz: sz)
  signs(P, ((292, 208, "+"), (318, 198, "+"), (280, 243, "+"), (292, 240, "+"), (300, 247, "+"), (332, 240, "+"), (322, 248, "+"), (340, 262, "+")), sz: sz)
  rod(P, (432, 22), (320, 72), 8, cap: "b")
  rodsigns(P, (320, 72), (432, 22), ((0.1, 0, "+"), (0.25, 0, "+"), (0.4, 0, "+"), (0.55, 0, "+"), (0.7, 0, "+"), (0.85, 0, "+")), sz: sz)
  pl(P, (40, 290), (395, 290))
  lab(P(12, 175), [(a)])
  // (b) 四幅
  let ys = (475, 675, 880, 1085)
  for i in range(0, 4) {
    let cx = ys.at(i)
    electroscope(P, cx, 283, 430, 28, 100, 305, 385, (22, 12, 5, 5).at(i), (30, 22, 33, 33).at(i), rb: 14)
  }
  // 球内符号
  signs(P, ((463, 250, "+"), (475, 245, "+"), (480, 256, "+")), sz: sz)
  signs(P, ((662, 244, "+"), (676, 244, "+"), (688, 244, "+"), (664, 258, "+"), (678, 258, "+"), (690, 258, "+")), sz: sz)
  signs(P, ((866, 242, "+"), (880, 242, "+"), (893, 242, "+"), (866, 255, "+"), (880, 255, "+"), (893, 255, "+")), sz: sz)
  signs(P, ((1076, 244, "+"), (1090, 248, "+"), (1082, 258, "+"), (1096, 258, "+"), (1076, 262, "+")), sz: sz)
  // 叶片上的符号
  signs(P, ((458, 402, "+"), (447, 412, "+"), (492, 402, "+"), (498, 414, "+")), sz: sz)
  signs(P, ((663, 415, "+"), (692, 415, "+")), sz: sz)
  signs(P, ((1064, 408, "-"), (1100, 408, "-")), sz: sz)
  // 带负电的棒
  rod(P, (722, 212), (865, 205), 7, cap: "a")
  rodsigns(P, (722, 212), (865, 205), ((0.15, 0, "-"), (0.3, 0, "-"), (0.45, 0, "-"), (0.6, 0, "-")), sz: sz)
  rod(P, (905, 232), (1005, 215), 6, cap: "a")
  rodsigns(P, (905, 232), (1005, 215), ((0.2, 0, "-"), (0.4, 0, "-"), (0.6, 0, "-"), (0.8, 0, "-")), sz: sz)
  rod(P, (1093, 242), (1205, 197), 7, cap: "a")
  rodsigns(P, (1093, 242), (1205, 197), ((0.2, 0, "-"), (0.4, 0, "-"), (0.6, 0, "-"), (0.8, 0, "-")), sz: sz)
  pl(P, (400, 446), (1180, 446))
  lab(P(330, 345), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 26-9 (p.471) 带正电物体吸引中性导体（扫描图仅有 A、+、− 标注）。
// 裁图（左半）约 480×280 px。
// ---------------------------------------------------------------------------
#let fig-26-9() = fig-canvas(50, 29, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(290, ox: -10)
  pl(P, (20, 203), (320, 203), (338, 210), (342, 228), (335, 245), (310, 248), (20, 248))
  lab(P(185, 226), [$A$])
  signs(P, ((272, 215, "+"), (296, 215, "+"), (320, 215, "+"), (272, 238, "+"), (296, 238, "+"), (320, 238, "+")))
  // 中性导体小球及悬线
  circle(P(372, 230), radius: 2.3, stroke: fig-stroke)
  pl(P, (375, 207), (482, 80))
  signs(P, ((352, 218, "-"), (351, 228, "-"), (352, 240, "-"), (376, 222, "+"), (380, 235, "+"), (368, 246, "+")))
})

// ---------------------------------------------------------------------------
// Fig. 26-10 (p.471) 带正电物体吸引中性绝缘体：每个分子的正负电荷略微分开。
// 裁图（右半）约 650×520 px，x 自 700 起。
// ---------------------------------------------------------------------------
#let fig-26-10() = fig-canvas(65, 52, width: 78%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(525, ox: -700)
  rect(P(715, 5), P(1350, 525), fill: rgb("#F2F2F2"), stroke: none)
  // 绝缘体表面
  pl(P, (1035, 55), (1225, 465))
  // 三个一串的分子（每个椭圆内 − +）
  for i in range(0, 9) {
    let s = 0.1 + 0.095 * i
    let bx = 1035 + 190 * s
    let by = 55 + 410 * s
    for k in range(0, 3) {
      let cx = bx + 14 + 30 * k
      let cy = by - 4 - 18 * k
      ell(P, (cx, cy), 15, 9, rot: 30deg)
      lab(P(cx - 6, cy - 2), [$−$])
      lab(P(cx + 6, cy - 2), [$+$])
    }
  }
  // 带正电的物体
  pl(P, (775, 365), (1015, 250), (1037, 248), (1055, 262), (1072, 335), (1066, 346), (790, 470))
  signs(P, ((968, 278, "+"), (1022, 297, "+"), (942, 300, "+"), (972, 300, "+"), (1002, 304, "+"), (1030, 324, "+"), (946, 326, "+"), (976, 326, "+"), (1006, 330, "+"), (966, 350, "+"), (992, 352, "+")))
})

// ---------------------------------------------------------------------------
// Fig. 26-11 (p.472) 金属壳静电计：外电荷在壳上感应，壳内叶片不受影响。
// 裁图 660×380 px。
// ---------------------------------------------------------------------------
#let fig-26-11() = fig-canvas(66, 38, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(380)
  rect(P(0, 0), P(660, 380), fill: rgb("#F2F2F2"), stroke: none)
  // 底板
  pl(P, (170, 300), (300, 288), (498, 310), (430, 334), close: true, fill: white)
  pl(P, (170, 300), (430, 334), (430, 360), (170, 325), close: true, fill: white)
  pl(P, (430, 334), (498, 310), (498, 338), (430, 360), close: true, fill: white)
  // 圆筒壳
  pl(P, (300, 72), (335, 72))
  pl(P, (300, 308), (335, 308))
  arcpl(P, (335, 190), 88, 118, -90, 90)
  ell(P, (300, 190), 88, 118)
  ell(P, (300, 190), 78, 108)
  // 绝缘套与杆
  rect(P(314, 62), P(332, 74), fill: white, stroke: fig-stroke)
  pl(P, (323, 62), (323, 5), stroke: thick)
  pl(P, (323, 74), (323, 165), stroke: thick)
  // 叶片
  pl(P, (320, 165), (298, 228), (292, 232), (312, 165), close: true, fill: shade)
  pl(P, (326, 165), (358, 238), (348, 244), (322, 175), close: true, fill: shade)
  // 符号
  signs(P, ((268, 70, "+"), (190, 152, "+"), (188, 185, "+"), (187, 222, "+"), (200, 248, "+"), (270, 326, "+")))
  signs(P, ((432, 95, "-"), (462, 155, "-"), (465, 185, "-"), (468, 205, "-"), (462, 230, "-"), (420, 283, "-")))
  signs(P, ((297, 183, "+"), (347, 183, "+"), (286, 206, "+"), (360, 210, "+")))
  // 带正电的物体 A
  pl(P, (480, 170), (625, 110))
  pl(P, (495, 205), (620, 150))
  ell(P, (488, 188), 12, 22, rot: 15deg, fill: white)
  lab(P(515, 140), [$A$])
  signs(P, ((500, 172, "+"), (522, 164, "+"), (508, 182, "+"), (498, 197, "+"), (524, 190, "+")))
  // 文字
  lab(P(125, 45), [insulating sleeve])
  line(P(210, 52), P(312, 68), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(95, 175), [no change \ here when \ A is removed])
  line(P(172, 228), P(298, 222), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
})

// ---------------------------------------------------------------------------
// Fig. 26-13 (p.472) 辐射剂量计示意：绝缘体、导电丝、透镜、玻璃刻度。
// 裁图 670×260 px。
// ---------------------------------------------------------------------------
#let fig-26-13() = fig-canvas(67, 26, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(260)
  // 管壳（双线）
  pl(P, (22, 112), (540, 112))
  pl(P, (22, 118), (540, 118))
  pl(P, (22, 180), (540, 180))
  pl(P, (22, 187), (540, 187))
  pl(P, (22, 112), (22, 187))
  // 绝缘体（斜线）与柄
  rect(P(27, 120), P(150, 178), stroke: fig-stroke)
  for i in range(0, 11) {
    let x = 32 + i * 11
    pl(P, (x, 124), (x + 8, 134), stroke: fig-thin-stroke)
    pl(P, (x, 160), (x + 8, 170), stroke: fig-thin-stroke)
  }
  rect(P(26, 142), P(40, 156), fill: white, stroke: fig-stroke)
  pl(P, (40, 149), (105, 149), (130, 160), (150, 165), stroke: thick)
  // 导电丝
  bezier(P(152, 134), P(190, 158), P(170, 128), P(190, 140), stroke: fig-stroke)
  bezier(P(152, 165), P(188, 148), P(168, 160), P(172, 148), stroke: fig-stroke)
  // 透镜与支架
  rect(P(238, 118), P(282, 128), fill: fig-ink, stroke: fig-stroke)
  rect(P(238, 170), P(282, 180), fill: fig-ink, stroke: fig-stroke)
  ell(P, (262, 149), 6, 22)
  // 玻璃刻度
  pl(P, (458, 120), (458, 180))
  ell(P, (525, 150), 8, 32)
  // 眼睛
  pl(P, (548, 120), (565, 130), (592, 148), (615, 155))
  pl(P, (550, 178), (580, 170), (610, 160))
  ell(P, (578, 150), 7, 16, fill: fig-ink)
  // 标注
  lab(P(75, 48), [insulator])
  line(P(66, 56), P(68, 110), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(270, 42), [conducting])
  lab(P(250, 68), [thread])
  line(P(216, 78), P(188, 138), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(352, 85), [lens])
  line(P(335, 95), P(272, 125), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(545, 75), [glass scale])
  line(P(492, 85), P(462, 118), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(155, 226), [stem])
  line(P(172, 218), P(192, 186), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(275, 226), [case])
  line(P(250, 222), P(215, 190), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(540, 226), [lens])
  line(P(525, 214), P(525, 186), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
})

// ---------------------------------------------------------------------------
// Fig. 26-16 (p.474) 圆形验电器内充满空气：正、负离子分别向相反电极移动。
// 裁图 320×380 px。
// ---------------------------------------------------------------------------
#let fig-26-16() = fig-canvas(32, 38, width: 58%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(380)
  ell(P, (161, 226), 140, 140)
  ell(P, (161, 226), 133, 133)
  // 顶球、套筒
  circle(P(160, 38), radius: 1.5, stroke: fig-stroke)
  lab(P(160, 38), text(size: 6pt)[$+ +$])
  pl(P, (160, 53), (160, 62))
  rect(P(146, 62), P(176, 84), stroke: fig-stroke)
  rect(P(148, 91), P(173, 98), fill: shade, stroke: fig-stroke)
  pl(P, (160, 98), (160, 230), stroke: thick)
  pl(P, (160, 230), (135, 278))
  pl(P, (160, 230), (187, 278))
  // 杆与叶片上的 +
  signs(P, ((142, 128, "+"), (176, 160, "+"), (176, 196, "+"), (135, 238, "+"), (184, 238, "+"), (125, 256, "+")))
  // 正离子（⊕ 带箭头）
  for it in ((183, 127, 197, 108), (240, 166, 254, 148), (78, 152, 62, 138), (85, 232, 62, 220), (208, 283, 237, 283)) {
    circle(P(it.at(0), it.at(1)), radius: 0.85, stroke: fig-stroke)
    lab(P(it.at(0), it.at(1)), text(size: 6pt)[$+$])
    line(P(it.at(0), it.at(1)), P(it.at(2), it.at(3)), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  }
  // 负离子（⊖ 带箭头）
  for it in ((130, 183, 145, 205), (258, 236, 236, 232), (162, 296, 161, 276), (88, 308, 98, 290)) {
    circle(P(it.at(0), it.at(1)), radius: 0.85, stroke: fig-stroke)
    lab(P(it.at(0), it.at(1)), text(size: 6pt)[$−$])
    line(P(it.at(0), it.at(1)), P(it.at(2), it.at(3)), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  }
  // 外壳上的 −
  signs(P, ((75, 120, "-"), (243, 130, "-"), (272, 175, "-"), (38, 172, "-"), (33, 248, "-"), (285, 240, "-"), (75, 325, "-"), (237, 328, "-"), (160, 355, "-")))
})

// ---------------------------------------------------------------------------
// Fig. 26-21 (p.477) 液体导电装置：烧杯（含离子）、两电极、电流表、电池。
// 裁图 1470×770 px。
// ---------------------------------------------------------------------------
#let fig-26-21() = fig-canvas(147, 77, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(770)
  // 导线
  pl(P, (210, 295), (210, 200), (880, 145), (1265, 195), (1265, 422))
  pl(P, (505, 300), (650, 290), (650, 440))
  pl(P, (895, 405), (895, 262), (1160, 283), (1160, 405))
  // 烧杯
  ell(P, (375, 350), 135, 25)
  ell(P, (375, 356), 130, 21)
  pl(P, (240, 350), (245, 585))
  pl(P, (510, 350), (505, 585))
  bezier(P(245, 585), P(505, 585), P(300, 625), P(450, 625), stroke: fig-stroke)
  bezier(P(245, 585), P(505, 585), P(300, 548), P(450, 548), stroke: fig-thin-stroke)
  bezier(P(250, 398), P(500, 398), P(300, 420), P(450, 420), stroke: fig-thin-stroke)
  pl(P, (250, 398), (500, 398), stroke: fig-thin-stroke)
  // 电极
  pl(P, (252, 300), (248, 295), (265, 290), (285, 295), (298, 578), (278, 578), close: true, fill: shade)
  pl(P, (505, 300), (498, 296), (476, 296), (468, 310), (425, 575), (448, 580), close: true, fill: shade)
  signs(P, ((228, 283, "-"), (537, 328, "+")))
  // 离子
  let ions = ((320, 452, "+"), (378, 448, "-"), (420, 447, "-"), (330, 475, "-"), (380, 470, "+"), (422, 470, "+"), (330, 507, "+"), (378, 500, "-"), (420, 500, "-"), (330, 536, "+"), (378, 528, "+"), (420, 530, "-"))
  for it in ions {
    ell(P, (it.at(0), it.at(1)), 15, 9)
    lab(P(it.at(0), it.at(1)), text(size: 6pt)[#pm(it.at(2))])
  }
  // 电流表
  pl(P, (675, 420), (815, 396), (890, 402), (745, 433), close: true, fill: white)
  pl(P, (675, 420), (745, 433), (745, 548), (675, 538), close: true, fill: white)
  pl(P, (745, 433), (890, 402), (890, 520), (745, 548), close: true, fill: white)
  arcpl(P, (805, 475), 50, 50, 25, 150)
  arcpl(P, (805, 475), 38, 38, 25, 150, stroke: fig-thin-stroke)
  line(P(805, 475), P(792, 455), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  pl(P, (640, 447), (675, 447), stroke: thick)
  // 电池
  pl(P, (1098, 420), (1160, 410), (1330, 440), (1265, 458), close: true, fill: white)
  pl(P, (1098, 420), (1265, 458), (1265, 605), (1098, 572), close: true, fill: white)
  pl(P, (1265, 458), (1330, 440), (1330, 585), (1265, 605), close: true, fill: white)
  for i in range(1, 7) {
    let x = 1265 + 65 * i / 7
    pl(P, (x, 458 - 18 * i / 7), (x, 605 - 20 * i / 7), stroke: fig-thin-stroke)
  }
  circle(P(1160, 410), radius: 0.9, fill: fig-ink, stroke: fig-stroke)
  circle(P(1265, 430), radius: 0.9, fill: fig-ink, stroke: fig-stroke)
  pl(P, (1160, 414), (1265, 432))
  signs(P, ((1133, 383, "+"), (1287, 402, "-")))
})

// ---------------------------------------------------------------------------
// 电子射线管共用：窄颈 + 渐扩 + 屏幕。参数为像素。
// ---------------------------------------------------------------------------
#let crt(P, gx, gy, sx, sy, tw0, tw1) = {
  import cetz.draw: *
  // gx,gy 为枪端中心；sx,sy 为屏幕中心；tw0/tw1 为枪端/屏幕端半高
  pl(P, (gx, gy - tw0), (gx + (sx - gx) * 0.45, gy - tw0 + 3), (sx - 10, sy - tw1))
  pl(P, (gx, gy + tw0), (gx + (sx - gx) * 0.45, gy + tw0 + 6), (sx - 10, sy + tw1))
  ell(P, (sx, sy), 38, tw1)
  ell(P, (gx, gy), 14, tw0)
}

// ---------------------------------------------------------------------------
// Fig. 26-24 (p.479) 二极管改成电子枪：圆柱上开孔，管端涂荧光物质。
// 裁图 650×550 px。
// ---------------------------------------------------------------------------
#let fig-26-24() = fig-canvas(628, 508, width: 83%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 位置修正：坐标取自扫描 p.479 的 200 dpi 页像素（面板 1015..1643 × 1124..1632，y 向下）。
  let T(x, y) = (x - 1015, 1632 - y)
  let TT(pts) = pts.map(q => T(q.at(0), q.at(1)))
  let wire(..pts) = line(..TT(pts.pos()), stroke: fig-stroke)
  let sm(..pts) = catmull(..TT(pts.pos()), stroke: fig-stroke, tension: 0.5)
  let dot(x, y) = circle(T(x, y), radius: 5, fill: fig-ink, stroke: none)
  let term(x, y) = rect(T(x - 4, y - 4), T(x + 4, y + 4), fill: white, stroke: fig-thin-stroke)

  // 管壳：上沿、下沿、左端、右端外缘
  sm((1180, 1184), (1250, 1190), (1307, 1194), (1380, 1184), (1475, 1169), (1492, 1170), (1505, 1180), (1517, 1215), (1514, 1260), (1502, 1295), (1482, 1315), (1462, 1320))
  sm((1180, 1184), (1161, 1210), (1157, 1230), (1165, 1257), (1180, 1264))
  sm((1180, 1264), (1250, 1266), (1310, 1272), (1380, 1290), (1430, 1305), (1462, 1320))
  line(T(1176, 1255), T(1265, 1262), stroke: fig-thin-stroke)
  // 屏面内椭圆（虚线）
  circle(T(1477, 1242), radius: (33, 75), stroke: (paint: fig-ink, thickness: fig-stroke, dash: (6pt, 3pt)))

  // 圆柱（电极）与小孔
  line(T(1204, 1212), T(1204, 1246), stroke: fig-stroke)
  line(T(1238, 1212), T(1238, 1246), stroke: fig-stroke)
  sm((1204, 1246), (1221, 1252), (1238, 1246))
  circle(T(1221, 1212), radius: (17, 9), fill: white, stroke: fig-stroke)
  line(T(1221, 1222), T(1221, 1246), stroke: dashy)
  rect(T(1232, 1225), T(1238, 1235), fill: white, stroke: none)
  // 电子束与亮点
  line(T(1237, 1227), T(1425, 1235), stroke: fig-thin-stroke)
  line(T(1237, 1230), T(1445, 1245), stroke: fig-thin-stroke)
  circle(T(1482, 1241), radius: (4, 6), fill: white, stroke: none)

  // 导线
  wire((1220, 1185), (1220, 1152), (1146, 1155), (1144, 1160), (1144, 1450), (1145, 1456))
  wire((1224, 1266), (1224, 1472))
  sm((1244, 1269), (1245, 1280), (1252, 1297), (1310, 1322), (1380, 1350), (1455, 1380), (1490, 1390), (1492, 1400))
  wire((1492, 1400), (1492, 1457))
  wire((1225, 1321), (1280, 1345), (1380, 1380), (1385, 1390), (1385, 1437))
  sm((1162, 1457), (1162, 1437), (1170, 1430), (1200, 1430), (1207, 1440), (1205, 1467))
  dot(1224, 1266)
  dot(1244, 1269)
  dot(1225, 1321)

  // 两个电池（圆筒）
  line(T(1112, 1460), T(1112, 1597), stroke: fig-stroke)
  line(T(1172, 1460), T(1172, 1597), stroke: fig-stroke)
  sm((1112, 1597), (1142, 1605), (1172, 1597))
  circle(T(1142, 1460), radius: (30, 10), fill: white, stroke: fig-stroke)
  line(T(1175, 1472), T(1175, 1616), stroke: fig-stroke)
  line(T(1240, 1472), T(1240, 1616), stroke: fig-stroke)
  sm((1175, 1616), (1207, 1625), (1240, 1616))
  circle(T(1207, 1472), radius: (33, 10), fill: white, stroke: fig-stroke)
  term(1146, 1460)
  term(1162, 1460)
  term(1206, 1471)
  term(1225, 1472)

  // 电池箱：顶面、前面、右侧面（带条纹）
  line(T(1322, 1451), T(1495, 1469), T(1557, 1466), T(1385, 1444), close: true, fill: white, stroke: fig-stroke)
  line(T(1322, 1451), T(1495, 1469), T(1495, 1632), T(1325, 1600), close: true, fill: white, stroke: fig-stroke)
  line(T(1495, 1469), T(1557, 1466), T(1557, 1622), T(1495, 1632), close: true, fill: white, stroke: fig-stroke)
  for x in (1505, 1515, 1525, 1535, 1545) {
    line(T(x, 1477), T(x, 1617), stroke: fig-thin-stroke)
  }
  circle(T(1385, 1442), radius: 9, fill: fig-ink, stroke: fig-stroke)
  circle(T(1492, 1460), radius: 9, fill: fig-ink, stroke: fig-stroke)
  lab(T(1369, 1420), [$-$])
  lab(T(1509, 1429), [$+$])

  // 文字与指示箭头
  lab(T(1290, 1137), text(weight: "bold")[hole])
  catmull(..TT(((1290, 1155), (1280, 1200), (1238, 1226))), stroke: fig-stroke, tension: 0.5, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(T(1567, 1136), text(weight: "bold")[bright spot])
  line(T(1545, 1160), T(1492, 1237), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
})

// ---------------------------------------------------------------------------
// Fig. 26-25 (p.480) 电子枪 + 一对水平偏转板作静电计。
// 裁图 730×660 px。
// ---------------------------------------------------------------------------
#let fig-26-25() = fig-canvas(73, 66, width: 91%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = mkP(660)
  // 管子
  pl(P, (225, 143), (370, 150), (525, 118))
  pl(P, (218, 220), (370, 235), (510, 268))
  ell(P, (215, 180), 18, 40)
  ell(P, (540, 192), 40, 78)
  // 圆柱
  ell(P, (260, 158), 17, 8, fill: white)
  pl(P, (243, 158), (243, 195))
  pl(P, (277, 158), (277, 195))
  bezier(P(243, 195), P(277, 195), P(248, 205), P(272, 205), stroke: fig-stroke)
  // 偏转板（上、下）
  pl(P, (296, 172), (316, 166), (338, 168), (320, 175), close: true, fill: white)
  pl(P, (292, 195), (310, 190), (335, 192), (315, 200), close: true, fill: white)
  signs(P, ((305, 155, "+"), (320, 152, "+"), (333, 155, "+")))
  signs(P, ((290, 212, "-"), (303, 216, "-"), (318, 218, "-")))
  pl(P, (318, 148), (318, 168))
  pl(P, (318, 205), (318, 232))
  // 束与亮点；虚线为无电荷时位置
  pl(P, (283, 178), (528, 158))
  pl(P, (283, 184), (528, 160))
  ell(P, (532, 158), 6, 9, fill: white)
  line(P(283, 190), P(527, 190), stroke: dashy)
  ell(P, (530, 190), 5, 8, fill: fig-ink)
  // 导线与导线点
  pl(P, (190, 380), (190, 110), (268, 108), (268, 150))
  pl(P, (270, 392), (270, 212))
  pl(P, (290, 212), (290, 230), (300, 232))
  circle(P(268, 270), radius: 0.7, fill: fig-ink, stroke: fig-stroke)
  pl(P, (268, 270), (430, 340), (430, 375))
  pl(P, (290, 232), (310, 255), (545, 335), (545, 375))
  // 电池（圆筒两个）
  rect(P(160, 395), P(215, 540), stroke: fig-stroke)
  rect(P(220, 413), P(285, 555), stroke: fig-stroke)
  ell(P, (188, 395), 28, 7)
  ell(P, (252, 413), 32, 7)
  pl(P, (190, 395), (190, 380), (232, 380), (232, 408))
  // 电池
  pl(P, (365, 405), (425, 380), (600, 405), (540, 430), close: true, fill: white)
  pl(P, (365, 405), (540, 430), (540, 570), (365, 545), close: true, fill: white)
  pl(P, (540, 430), (600, 405), (600, 545), (540, 570), close: true, fill: white)
  for i in range(1, 6) {
    let x = 540 + 60 * i / 6
    pl(P, (x, 430 - 25 * i / 6), (x, 570 - 25 * i / 6), stroke: fig-thin-stroke)
  }
  circle(P(430, 385), radius: 0.9, fill: fig-ink, stroke: fig-stroke)
  circle(P(535, 400), radius: 0.9, fill: fig-ink, stroke: fig-stroke)
  pl(P, (437, 387), (528, 400))
  signs(P, ((412, 355, "-"), (553, 358, "+")))
  // 文字
  lab(P(405, 75), text(weight: "bold")[deflecting plates])
  line(P(400, 90), P(340, 165), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(625, 100), text(weight: "bold")[bright spot])
  line(P(590, 112), P(535, 152), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  line(P(582, 190), P(540, 190), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  lab(P(655, 235), text(weight: "bold", align(left)[position \ of spot when \ no charge \ on deflecting \ plates]))
})

// ---------------------------------------------------------------------------
// Fig. 26-26 (p.480) 示波管有第二对（水平）偏转板；使光点横扫屏面。
// 裁图 730×520 px。
// ---------------------------------------------------------------------------
#let fig-26-26() = fig-canvas(633, 492, width: 92%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 位置修正：坐标取自扫描 p.480 的 200 dpi 页像素（面板 258..891 × 1111..1603，y 向下）。
  let T(x, y) = (x - 258, 1603 - y)
  let TT(pts) = pts.map(q => T(q.at(0), q.at(1)))
  let wire(..pts) = catmull(..TT(pts.pos()), stroke: fig-stroke, tension: 0.5)
  let dot(x, y) = circle(T(x, y), radius: 3, fill: fig-ink, stroke: none)

  // 管壳：上沿、下沿、左端帽、右端外缘
  catmull(..TT(((377, 1277), (420, 1281), (480, 1287), (520, 1289), (565, 1292), (610, 1285), (680, 1275), (745, 1272), (770, 1300), (775, 1340), (765, 1385), (752, 1415), (730, 1422))), stroke: fig-stroke, tension: 0.5)
  catmull(..TT(((730, 1422), (715, 1420), (650, 1397), (600, 1380), (565, 1371), (550, 1367), (455, 1359), (372, 1349), (355, 1338), (350, 1315), (362, 1288), (377, 1277))), stroke: fig-stroke, tension: 0.5)
  // 屏面内椭圆
  circle(T(737, 1342), radius: (37, 60), stroke: fig-thin-stroke)

  // 电子枪圆柱（带虚线中轴）
  line(T(400, 1304), T(400, 1337), stroke: fig-stroke)
  line(T(434, 1304), T(434, 1337), stroke: fig-stroke)
  catmull(..TT(((400, 1337), (417, 1344), (434, 1337))), stroke: fig-stroke, tension: 0.5)
  circle(T(417, 1304), radius: (17, 7), fill: white, stroke: fig-stroke)
  line(T(417, 1312), T(417, 1336), stroke: dashy)

  // 垂直偏转板（上、下）
  line(T(447, 1310), T(480, 1304), T(482, 1309), T(450, 1316), close: true, fill: white, stroke: fig-stroke)
  line(T(446, 1336), T(479, 1331), T(481, 1336), T(449, 1342), close: true, fill: white, stroke: fig-stroke)
  // 水平偏转板（右侧两块方板：后板、前板）
  line(T(510, 1312), T(532, 1312), T(532, 1337), T(522, 1337), stroke: fig-stroke)
  line(T(497, 1320), T(522, 1320), T(522, 1345), T(497, 1345), close: true, fill: white, stroke: fig-stroke)

  // 电子束
  line(T(432, 1322), T(497, 1326), stroke: fig-thin-stroke)
  line(T(522, 1329), T(735, 1328), stroke: fig-thin-stroke)
  line(T(524, 1334), T(700, 1331), stroke: fig-thin-stroke)
  line(T(705, 1330), T(738, 1329), stroke: dashy)

  // 引线
  wire((410, 1245), (414, 1257), (420, 1277), (420, 1297))
  wire((462, 1240), (461, 1255), (466, 1270), (467, 1284), (469, 1305))
  wire((522, 1237), (514, 1250), (515, 1270), (516, 1287), (520, 1300), (522, 1310))
  wire((407, 1412), (415, 1405), (420, 1380), (419, 1362))
  wire((430, 1412), (437, 1407), (439, 1385), (436, 1365))
  wire((455, 1415), (462, 1405), (466, 1385), (464, 1367))
  wire((522, 1432), (517, 1425), (516, 1390), (517, 1370), (510, 1355), (506, 1342))
  dot(420, 1278)
  dot(467, 1284)
  dot(516, 1289)
  dot(419, 1362)
  dot(464, 1367)
  dot(517, 1370)

  // 文字与指示箭头
  content(T(587, 1203), anchor: "west", text(size: fig-font-size, weight: "bold")[horizontal deflectors \ connected to sweep])
  line(T(577, 1210), T(517, 1262), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
  content(T(326, 1501), anchor: "west", text(size: fig-font-size, weight: "bold")[vertical deflectors connected \ to source of varying charge \ we want to measure])
  catmull(..TT(((497, 1455), (487, 1420), (470, 1394))), stroke: fig-stroke, tension: 0.5, mark: (end: "stealth", fill: fig-ink, scale: 0.5))
})
