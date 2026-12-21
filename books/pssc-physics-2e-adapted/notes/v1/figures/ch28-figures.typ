// 第 28 章 CeTZ 重绘：图 28-1…28-5、28-9a/b、28-10、28-11、28-12、28-13、28-15、28-16、28-17、28-18。
// 位置按原书扫描页量取（像素坐标 → 厘米），仅供示意；原图的灰底已去掉。
// 保留裁图：28-6（透视线描）、28-7（示波器照片）、28-8（线描透视电解槽）、28-9c、28-14（带阴影的立体曲面）。
#import "@preview/cetz:0.4.2": canvas, draw

#let _lw = 1.3pt
#let _tk = 2.2pt   // 粗线（极板、腔壁）

// 带圈的正负号（离子）
#let _ion(p, sg, r: 0.115, ring: true) = {
  import draw: *
  circle(p, radius: r, fill: white, stroke: if ring { 0.6pt } else { none })
  let (x, y) = p
  let a = r * 0.55
  line((x - a, y), (x + a, y), stroke: 0.9pt)
  if sg == "+" { line((x, y - a), (x, y + a), stroke: 0.9pt) }
}
// 不带圈的小 + 号
#let _plus(p, a: 0.09) = {
  import draw: *
  let (x, y) = p
  line((x - a, y), (x + a, y), stroke: 0.9pt)
  line((x, y - a), (x, y + a), stroke: 0.9pt)
}

// ===================== 图 28-1 =====================
#let fig-28-1() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  // 极板
  line(P(365, 55), P(365, 620), stroke: _tk + black)
  line(P(447, 55), P(447, 620), stroke: _tk + black)
  rect(P(358, 312), P(373, 352), fill: white, stroke: none)
  // 板上的符号
  for k in range(0, 20) {
    let y = 75 + k * 28.6
    if y < 300 or y > 350 {
      content(P(383, y), text(size: 8pt)[+])
      content(P(425, y), text(size: 8pt)[−])
    }
  }
  // 离子源盒
  line(P(365, 232), P(225, 232), stroke: _lw)
  line(P(225, 232), P(225, 440), stroke: _lw)
  line(P(225, 440), P(365, 440), stroke: _lw)
  rect(P(218, 298), P(236, 322), fill: black, stroke: none)
  rect(P(218, 348), P(236, 372), fill: black, stroke: none)
  // 火花线圈导线
  line(P(152, 190), P(152, 310), P(218, 310), stroke: _lw)
  line(P(236, 310), P(296, 310), P(322, 322), stroke: _lw)
  line(P(118, 190), P(118, 362), P(218, 362), stroke: _lw)
  line(P(236, 362), P(296, 362), P(322, 348), stroke: _lw)
  content(P(112, 176), text(size: 8pt)[接火花\ 线圈], anchor: "south-west")
  // H2 管
  merge-path(fill: white, stroke: _lw, {
    bezier(P(300, 170), P(335, 300), P(295, 220), P(310, 270))
    line(P(335, 300), P(320, 300))
    bezier(P(320, 300), P(288, 175), P(300, 262), P(283, 215))
    line(P(288, 175), P(300, 170))
  })
  content(P(297, 120), text(size: 8pt)[$"H"_2$])
  line(P(305, 140), P(305, 170), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  // 离子
  for p in ((290, 252), (287, 280), (258, 408), (333, 400)) { _ion(P(..p), "-") }
  for p in ((343, 322), (358, 332), (385, 332), (412, 332), (330, 348)) { _ion(P(..p), "+") }
  // 离子源标注
  content(P(190, 515), text(size: 8pt)[离子源], anchor: "east")
  bezier(P(198, 515), P(323, 358), P(300, 520), P(310, 440), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  // 电池导线
  line(P(358, 620), P(358, 560), P(335, 560), P(335, 680), stroke: _lw)
  line(P(455, 620), P(455, 560), P(483, 560), P(483, 685), stroke: _lw)
  content(P(318, 670), text(size: 8pt)[+])
  content(P(502, 672), text(size: 8pt)[−])
  content(P(358, 720), text(size: 8pt)[接 90 伏\ 电池], anchor: "west")
})

// ===================== 图 28-2 … 28-5 共用的装置 =====================
// 坐标系：像素（原图 28-3 约 1400×430），y 向下。
#let _tof(defl: false, lx: 380, rx: 487, boxes: none, ions: (), scope: false, label-detector: false, dim: false, bat2: false) = canvas(length: 1cm, {
  import draw: *
  let s = 0.0105
  let P(x, y) = (x * s, -y * s)
  let yi = 182
  // 加速板（各有一个孔）
  line(P(287, 45), P(287, 168), stroke: _tk + black)
  line(P(287, 196), P(287, 320), stroke: _tk + black)
  line(P(325, 45), P(325, 168), stroke: _tk + black)
  line(P(325, 196), P(325, 320), stroke: _tk + black)
  // 90 伏电池接线
  if bat2 {
    line(P(287, 310), P(250, 310), P(250, 382), stroke: _lw)
    line(P(325, 310), P(369, 310), P(369, 382), stroke: _lw)
    content(P(229, 376), text(size: 8pt)[+])
    content(P(388, 376), text(size: 8pt)[−])
    content(P(252, 418), text(size: 8pt)[接 90 伏\ 电池], anchor: "west")
  } else {
    line(P(287, 312), P(250, 312), stroke: _lw)
    content(P(250, 296), text(size: 8pt)[+])
    line(P(325, 316), P(345, 316), P(345, 345), P(250, 345), stroke: _lw)
    content(P(255, 362), text(size: 8pt)[−])
    content(P(120, 330), text(size: 8pt)[接 90 伏\ 电池], anchor: "west")
  }
  // 腔室
  line(P(325, 108), P(1190, 108), stroke: _tk + black)
  line(P(325, 258), P(1190, 258), stroke: _tk + black)
  line(P(1190, 108), P(1190, 168), stroke: _tk + black)
  line(P(1190, 196), P(1190, 258), stroke: _tk + black)
  // 探测器
  bezier(P(1205, 168), P(1215, 192), P(1250, 170), P(1245, 190), stroke: _lw)
  bezier(P(1225, 202), P(1268, 238), P(1255, 205), P(1275, 220), stroke: _lw)
  // 离子源接线
  line(P(184, 107), P(184, 190), P(247, 190), P(256, 182), stroke: _lw)
  line(P(200, 107), P(200, 167), P(248, 167), P(256, 176), stroke: _lw)
  line(P(217, 130), P(283, 130), stroke: _lw)
  line(P(217, 130), P(217, 231), P(283, 231), stroke: _lw)
  bezier(P(256, 112), P(263, 166), P(258, 130), P(264, 150), stroke: 0.8pt)
  bezier(P(267, 108), P(272, 163), P(275, 125), P(270, 150), stroke: 0.8pt)
  if defl {
    // 偏转板
    line(P(358, 158), P(405, 158), stroke: 2.4pt + black)
    line(P(358, 208), P(405, 208), stroke: 2.4pt + black)
    content(P(381, 168), text(size: 7pt)[− −])
    content(P(381, 197), text(size: 7pt)[+ +])
    // 上板导线：向上绕出
    line(P(lx, 158), P(lx, 85), stroke: _lw)
    bezier(P(lx, 85), P(rx, 85), P(lx, 60), P(rx, 60), stroke: _lw)
    line(P(rx, 85), P(rx, 108), stroke: _lw)
    line(P(rx, 108), P(rx, 252), stroke: (dash: "dashed", thickness: 0.7pt))
    // 下板导线：穿过腔壁
    line(P(lx - 2, 208), P(lx - 2, 258), stroke: _lw)
    rect(P(lx - 8, 250), P(lx + 4, 264), fill: black, stroke: none)
  }
  if boxes == none and defl {
    line(P(rx, 258), P(rx, 400), stroke: _lw)
    line(P(lx - 2, 264), P(lx - 2, 400), stroke: _lw)
    content(P(rx + 8, 398), text(size: 8pt)[−], anchor: "west")
    content(P(lx - 14, 398), text(size: 8pt)[+], anchor: "east")
  }
  if defl and dim {
    // 50 厘米
    line(P(403, 205), P(403, 335), stroke: (dash: "dashed", thickness: 0.6pt))
    line(P(1225, 235), P(1225, 335), stroke: (dash: "dashed", thickness: 0.6pt))
    line(P(403, 328), P(1225, 328), mark: (start: ">", end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
    content(P(814, 328), text(size: 8pt)[50 厘米], fill: white, frame: "rect", stroke: none, padding: 0.06)
  }
  if label-detector {
    content(P(1255, 88), text(size: 8pt)[探测器], anchor: "south")
    line(P(1240, 105), P(1222, 168), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  }
  // 离子
  for p in ions { _ion(P(..p), "+", r: 0.13, ring: false) }
  // 示波器与脉冲盒
  if boxes != none {
    let rx2 = 425
    line(P(rx2, 258), P(rx2, 345), P(550, 345), stroke: _lw)
    line(P(lx - 2, 264), P(lx - 2, 375), P(550, 375), stroke: _lw)
    rect(P(550, 318), P(640, 408), stroke: _lw)
    content(P(595, 363), text(size: 9pt, weight: "bold")[A])
    line(P(640, 345), P(855, 345), P(855, 428), stroke: _lw)
    line(P(640, 375), P(805, 375), P(805, 428), stroke: _lw)
    if boxes == "AB" {
      line(P(855, 345), P(1015, 345), stroke: _lw)
      line(P(805, 375), P(842, 375), stroke: _lw)
      bezier(P(842, 375), P(868, 375), P(845, 358), P(865, 358), stroke: _lw)
      line(P(868, 375), P(1015, 375), stroke: _lw)
      rect(P(1015, 318), P(1100, 408), stroke: _lw)
      content(P(1057, 363), text(size: 9pt, weight: "bold")[B])
      line(P(1100, 345), P(1197, 345), P(1197, 258), stroke: _lw)
      line(P(1100, 375), P(1270, 375), P(1270, 235), P(1262, 232), stroke: _lw)
      circle(P(855, 345), radius: 0.05, fill: black, stroke: none)
      circle(P(805, 375), radius: 0.05, fill: black, stroke: none)
    }
    // 示波器
    rect(P(735, 428), P(930, 620), stroke: _lw)
    circle(P(832, 525), radius: 72 * s, stroke: _lw)
    if boxes == "A" {
      // 一个尖峰
      line(P(772, 525), P(786, 525), P(790, 500), P(796, 525), P(812, 525), stroke: 0.8pt)
      content(P(555, 558), text(size: 8pt)[来自 A 的脉冲], anchor: "west")
      line(P(752, 548), P(780, 522), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
    } else {
      line(P(770, 525), P(782, 525), P(782, 507), P(790, 507), P(790, 525), P(852, 525), P(852, 507), P(860, 507), P(860, 525), P(895, 525), stroke: 0.8pt)
      content(P(545, 558), text(size: 8pt)[来自 A 的脉冲], anchor: "west")
      line(P(742, 548), P(765, 522), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
      content(P(965, 558), text(size: 8pt)[来自 B 的脉冲], anchor: "west")
      line(P(960, 548), P(885, 522), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
    }
  }
})

#let _row(x0, x1, y, n) = range(n).map(k => (x0 + (x1 - x0) * k / (n - 1), y))

#let fig-28-2() = _tof(bat2: true, ions: _row(280, 1217, 182, 39), label-detector: false)

#let fig-28-3() = _tof(defl: true, dim: true, label-detector: true,
  ions: _row(285, 405, 182, 6) + _row(432, 787, 168, 15).enumerate().map(((k, p)) => (p.at(0), 178 - (p.at(0) - 432) * 0.178)))

#let fig-28-4() = _tof(defl: true, lx: 392, rx: 425, boxes: "A",
  ions: _row(285, 410, 184, 6) + _row(437, 590, 180, 7).enumerate().map(((k, p)) => (p.at(0), 180 - (p.at(0) - 437) * 0.16))
    + ((615, 187), (640, 187), (665, 187))
    + _row(685, 790, 140, 5).enumerate().map(((k, p)) => (p.at(0), 140 - (p.at(0) - 685) * 0.14)))

#let fig-28-5() = _tof(defl: true, lx: 392, rx: 425, boxes: "AB",
  ions: _row(285, 410, 184, 6) + _row(437, 775, 180, 14).enumerate().map(((k, p)) => (p.at(0), 180 - (p.at(0) - 437) * 0.162)))

// ===================== 图 28-9a / 28-9b =====================
#let _fig-28-9(n-out) = canvas(length: 1cm, {
  import draw: *
  let s = 0.0112
  let P(x, y) = (x * s, -y * s)
  let arr(a, b) = line(P(..a), P(..b), mark: (end: ">", fill: black, scale: 0.6), stroke: 1pt)
  // 圆柱（一段导线）
  merge-path(fill: luma(238), stroke: _lw, {
    bezier(P(272, 150), P(528, 107), P(380, 138), P(450, 118))
    bezier(P(528, 107), P(545, 200), P(556, 125), P(556, 170))
    bezier(P(545, 200), P(280, 266), P(450, 232), P(380, 262))
    line(P(280, 266), P(272, 150))
  })
  circle(P(272, 208), radius: (30 * s, 58 * s), fill: white, stroke: _lw)
  for (x, y) in ((262, 175), (282, 190), (268, 215), (285, 230), (272, 245), (258, 200), (292, 205), (280, 168)) {
    circle(P(x, y), radius: 0.012, fill: black, stroke: none)
  }
  // 进入的正电荷
  for (a, b) in (((175, 172), (262, 182)), ((168, 218), (258, 222)), ((170, 242), (260, 242))) {
    arr(a, b)
    content(P(a.at(0) - 14, a.at(1) - 4), text(size: 9pt, weight: "bold")[+])
  }
  // 离开的正电荷
  if n-out == 3 {
    for (a, b, t) in (((537, 120), (608, 90), (620, 78)), ((540, 148), (612, 112), (625, 100)), ((545, 190), (615, 155), (628, 143))) {
      arr(a, b)
      content(P(..t), text(size: 9pt, weight: "bold")[+])
    }
  } else {
    arr((537, 120), (608, 90))
    content(P(620, 78), text(size: 9pt, weight: "bold")[+])
  }
})
#let fig-28-9a() = _fig-28-9(3)
#let fig-28-9b() = _fig-28-9(1)

// ===================== 图 28-10 =====================
#let fig-28-10() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0112
  let P(x, y) = (x * s, -y * s)
  // 烧杯与溶液
  rect(P(180, 125), P(540, 458), fill: luma(238), stroke: none)
  line(P(166, 80), P(181, 96), P(181, 450), P(192, 462), P(528, 462), P(540, 450), P(540, 96), P(552, 80), stroke: 2.2pt + black)
  // 电极
  rect(P(211, 98), P(226, 390), fill: white, stroke: _lw)
  rect(P(489, 98), P(505, 390), fill: white, stroke: _lw)
  line(P(218, 20), P(218, 98), stroke: _lw)
  line(P(497, 20), P(497, 98), stroke: _lw)
  content(P(200, 26), text(size: 9pt)[−])
  content(P(516, 30), text(size: 9pt)[+])
  // 虚线边界
  line(P(262, 125), P(262, 455), stroke: (dash: "dashed", thickness: 0.7pt))
  line(P(397, 125), P(397, 455), stroke: (dash: "dashed", thickness: 0.7pt))
  let arr(a, b) = line(P(..a), P(..b), mark: (end: ">", fill: black, scale: 0.6), stroke: 1pt)
  arr((303, 177), (226, 177)); _ion(P(303, 177), "+", r: 0.13, ring: false)
  arr((312, 200), (489, 200)); _ion(P(312, 200), "-", r: 0.13, ring: false)
  arr((432, 256), (489, 256)); _ion(P(432, 256), "-", r: 0.13, ring: false)
  arr((420, 278), (226, 278)); _ion(P(420, 278), "+", r: 0.13, ring: false)
  _ion(P(278, 322), "-", r: 0.13, ring: false); _ion(P(287, 347), "+", r: 0.13, ring: false)
})

// ===================== 图 28-11 =====================
#let fig-28-11() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  let ionbox(p, t) = content(P(..p), t, frame: "rect", fill: white, stroke: none, padding: (x: 0.09, y: 0.04), radius: 0.2, name: none)
  // 电池
  merge-path(fill: white, stroke: _lw, { line(P(520, 62), P(645, 88), P(645, 190), P(520, 150)); line(P(520, 150), P(520, 62)) })
  merge-path(fill: luma(235), stroke: _lw, { line(P(645, 88), P(662, 72), P(662, 172), P(645, 190)); line(P(645, 190), P(645, 88)) })
  merge-path(fill: white, stroke: _lw, { line(P(520, 62), P(537, 46), P(662, 72), P(645, 88)); line(P(645, 88), P(520, 62)) })
  content(P(575, 38), text(size: 8pt)[+]); content(P(668, 62), text(size: 8pt)[−])
  line(P(560, 48), P(560, 25), P(148, 25), P(148, 282), stroke: _lw)
  line(P(652, 72), P(652, 22), P(1118, 22), P(1118, 268), stroke: _lw)
  // 各槽（x0, x1, 铝槽用粗壁）
  let cell(x0, x1, thick: false) = {
    let top = 313; let bot = 565
    rect(P(x0 + 4, 335), P(x1 - 4, bot - 4), fill: luma(236), stroke: none)
    if thick {
      rect(P(x0 + 7, top), P(x1 - 8, bot - 7), fill: none, stroke: 5.5pt + black, radius: 0.1)
      rect(P(x0 + 17, bot - 37), P(x1 - 17, bot - 17), fill: white, stroke: none)
    } else {
      line(P(x0 - 12, 318), P(x0, 330), P(x0, bot - 12), P(x0 + 12, bot), P(x1 - 12, bot), P(x1, bot - 12), P(x1, 330), P(x1 + 12, 318), stroke: 1.6pt + black)
    }
  }
  cell(30, 270, thick: true); cell(320, 565); cell(615, 862); cell(915, 1152)
  // 电极
  let el(x, y0, y1) = rect(P(x - 8, y0), P(x + 8, y1), fill: white, stroke: _lw)
  el(148, 283, 482); el(353, 275, 485); el(532, 275, 485); el(652, 275, 485); el(827, 275, 485); el(951, 275, 485); el(1119, 268, 480)
  // 极间连线
  line(P(262, 313), P(262, 235), P(353, 235), P(353, 275), stroke: _lw)
  line(P(532, 275), P(532, 230), P(652, 230), P(652, 275), stroke: _lw)
  line(P(827, 275), P(827, 228), P(951, 228), P(951, 275), stroke: _lw)
  // 极性符号
  for (x, y, t) in ((165, 262, "+"), (240, 262, "−"), (372, 258, "+"), (514, 258, "−"), (670, 262, "+"), (808, 252, "−"), (968, 252, "+"), (1100, 252, "−")) {
    content(P(x, y), text(size: 8pt)[#t])
  }
  // 离子
  let t(x) = text(size: 9pt)[#x]
  ionbox((70, 382), t($"O"^(--)$)); ionbox((77, 432), t($"O"^(--)$)); ionbox((187, 464), t($"O"^(--)$))
  ionbox((205, 378), t($"Al"^(+++)$)); ionbox((70, 488), t($"Al"^(+++)$))
  ionbox((405, 378), t($"Cl"^-$)); ionbox((437, 455), t($"Cl"^-$)); ionbox((402, 497), t($"Cl"^-$))
  ionbox((472, 395), t($"H"^+$)); ionbox((385, 432), t($"H"^+$)); ionbox((488, 512), t($"H"^+$))
  ionbox((790, 372), t($"SO"_4^(--)$)); ionbox((685, 405), t($"SO"_4^(--)$))
  ionbox((765, 422), t($"Cu"^(++)$)); ionbox((713, 462), t($"Cu"^(++)$)); ionbox((795, 525), t($"Cu"^(++)$))
  ionbox((770, 478), t($"SO"^(--)$)); ionbox((695, 513), t($"SO"^(--)$))
  ionbox((1010, 383), t($"NO"_3^-$)); ionbox((1010, 457), t($"NO"_3^-$)); ionbox((1090, 485), t($"NO"_3^-$))
  ionbox((1065, 390), t($"Ag"^+$)); ionbox((985, 420), t($"Ag"^+$)); ionbox((1030, 517), t($"Ag"^+$))
  // 标注
  let lab(txt, tp, a, b, ctrl) = {
    content(P(..tp), text(size: 8pt)[#txt])
    bezier(P(..a), P(..b), P(..ctrl), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  }
  lab([铝沉积], (150, 625), (163, 598), (163, 528), (168, 570))
  lab([氢气冒出气泡], (525, 625), (600, 596), (545, 428), (597, 500))
  lab([铜沉积], (835, 628), (877, 612), (836, 425), (872, 510))
  lab([银沉积], (1125, 618), (1170, 604), (1138, 428), (1168, 510))
})

// ===================== 图 28-12 =====================
#let fig-28-12() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  // 隔热层
  rect(P(265, 135), P(555, 310), fill: luma(236), stroke: _lw)
  // 圆筒（水容器）
  merge-path(fill: white, stroke: _lw, {
    line(P(300, 168), P(470, 168))
    line(P(470, 168), P(470, 285))
    line(P(470, 285), P(300, 285))
    bezier(P(300, 285), P(300, 168), P(285, 270), P(285, 183))
  })
  circle(P(470, 226), radius: (12 * s, 59 * s), fill: luma(250), stroke: _lw)
  // 电阻丝（锯齿）
  let pts = ((318, 232),)
  for k in range(0, 9) { pts.push((330 + k * 15, if calc.rem(k, 2) == 0 { 215 } else { 245 })) }
  pts.push((465, 232))
  line(..pts.map(p => P(..p)), stroke: _lw)
  // 水面
  line(P(335, 188), P(458, 188), stroke: (dash: "dashed", thickness: 0.6pt))
  // 温度计
  rect(P(378, 40), P(392, 205), fill: white, stroke: _lw, radius: 0.08)
  // 导线
  line(P(194, 228), P(300, 228), stroke: _lw)
  line(P(470, 226), P(585, 226), P(585, 415), P(375, 415), P(375, 478), stroke: _lw)
  line(P(108, 228), P(65, 228), P(65, 415), P(280, 415), P(280, 478), stroke: _lw)
  // 电流计
  circle(P(151, 224), radius: 43 * s, fill: white, stroke: _lw)
  circle(P(151, 224), radius: 35 * s, fill: white, stroke: 0.6pt)
  line(P(148, 250), P(160, 222), stroke: 0.9pt)
  arc(P(129, 212), radius: 24 * s, start: 150deg, stop: 30deg, stroke: 0.6pt)
  // 电池
  merge-path(fill: white, stroke: _lw, { line(P(245, 490), P(400, 490), P(415, 478), P(415, 585), P(400, 595), P(245, 595)); line(P(245, 595), P(245, 490)) })
  line(P(400, 490), P(400, 595), stroke: _lw)
  line(P(282, 484), P(377, 484), stroke: _lw)
  // 标注
  content(P(333, 85), text(size: 8pt)[水], anchor: "east")
  bezier(P(338, 100), P(358, 190), P(335, 125), P(350, 160), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  content(P(430, 85), text(size: 8pt)[隔热材料], anchor: "west")
  bezier(P(497, 108), P(487, 152), P(492, 125), P(480, 140), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
})

// ===================== 图 28-13 =====================
#let fig-28-13() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  // 斜轴坐标：r ∈ [0,1] → x = 275 + 215 r，y = 578 − 83 r − V
  let X(r) = 275 + 215 * r
  let Y(r, v) = 578 - 83 * r - v
  let P(x, y) = (x * s, -y * s)
  // 曲线读点（原图像素 → (r, V)，由原图曲线右缘逐行读取）
  let tab = ((0.0558, 509.4), (0.0605, 497.0), (0.0651, 472.6), (0.0698, 460.2), (0.0744, 447.8), (0.0791, 435.4), (0.0837, 423.1), (0.0884, 410.7), (0.093, 398.3), (0.1023, 385.5), (0.107, 373.1), (0.1163, 360.3), (0.1209, 348.0), (0.1302, 335.2), (0.1395, 322.4), (0.1488, 309.6), (0.1581, 296.9), (0.1721, 283.7), (0.186, 270.6), (0.2, 257.4), (0.2186, 243.9), (0.2326, 230.7), (0.2512, 217.2), (0.2698, 203.6), (0.2884, 190.1), (0.3116, 176.1), (0.3349, 162.2), (0.3628, 147.9), (0.3907, 133.6), (0.4233, 118.9), (0.4651, 103.4), (0.493, 93.1), (0.5256, 82.4), (0.5628, 71.3), (0.6047, 59.8), (0.6605, 47.2), (0.7256, 33.8), (0.8372, 16.5), (0.93, 8.0), (1.03, 0.0))
  let Vf(r) = {
    if r <= tab.first().at(0) { tab.first().at(1) } else if r >= tab.last().at(0) { tab.last().at(1) } else {
      let out = 0
      for i in range(0, tab.len() - 1) {
        let (r0, v0) = tab.at(i); let (r1, v1) = tab.at(i + 1)
        if r >= r0 and r <= r1 { out = v0 + (v1 - v0) * (r - r0) / (r1 - r0) }
      }
      out
    }
  }
  // 平面
  merge-path(fill: luma(238), stroke: _lw, { line(P(145, 520), P(435, 520), P(545, 655), P(28, 655)); line(P(28, 655), P(145, 520)) })
  // 网格
  let rmax(v) = {
    let lo = 0.0558; let hi = 1.03
    for _ in range(40) { let m = (lo + hi) / 2; if Vf(m) > v { lo = m } else { hi = m } }
    lo
  }
  let rs = range(0, 11).map(k => k * 0.093)
  for (k, r) in rs.enumerate() {
    if k == 0 { continue }
    let v1 = Vf(r)
    line(P(X(r), Y(r, 0)), P(X(r), Y(r, v1)), stroke: if calc.rem(k, 4) == 0 { 1.4pt + black } else { 0.4pt + black })
  }
  for j in range(1, 24) {
    let v = j * 22
    let r1 = rmax(v)
    // 水平线平行于 r 轴
    let ra = if v > 505 { 0.1 } else { 0 }
    line(P(X(0), Y(0, v)), P(X(r1), Y(r1, v)), stroke: if calc.rem(j, 4) == 0 { 1.4pt + black } else { 0.4pt + black })
  }
  // 曲线
  let curve = tab.map(((r, v)) => P(X(r), Y(r, v)))
  line(..curve, stroke: 1.8pt + black)
  // 坐标轴
  line(P(275, 578), P(275, 65), stroke: 2pt + black)
  line(P(275, 578), P(498, 493), stroke: 2pt + black)
  circle(P(275, 578), radius: 0.06, fill: black, stroke: none)
  content(P(255, 118), text(size: 10pt, style: "italic")[V])
  content(P(485, 522), text(size: 10pt, style: "italic")[r])
  content(P(150, 580), text(size: 10pt)[$q_1$])
  line(P(172, 580), P(268, 580), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  // 旋转箭头
  arc(P(275, 40), radius: (20 * s, 6 * s), start: 20deg, stop: 330deg, stroke: 0.8pt, mark: (end: ">", fill: black, scale: 0.4))
  bezier(P(393, 548), P(410, 598), P(410, 562), P(416, 580), mark: (end: ">", fill: black, scale: 0.6), stroke: 2.4pt)
})

// ===================== 图 28-15 =====================
#let fig-28-15() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  let arr(a, b) = line(P(..a), P(..b), mark: (end: ">", fill: black, scale: 0.6), stroke: 1.3pt)
  // 路径一：带圈的路线
  catmull(P(140, 360), P(190, 292), P(208, 225), P(212, 160), P(195, 110), P(165, 108), P(150, 140), P(152, 195), P(190, 230), P(250, 213), stroke: 1.3pt, tension: 0.5)
  line(P(250, 213), P(500, 85), stroke: 1.3pt)
  arr((186, 296), (192, 280)); arr((210, 200), (210, 165)); arr((152, 170), (152, 190)); arr((235, 218), (262, 208)); arr((360, 152), (385, 139))
  // 路径二
  catmull(P(140, 360), P(240, 298), P(330, 295), P(410, 285), P(480, 250), P(500, 205), P(482, 175), P(496, 140), P(500, 85), stroke: 1.3pt, tension: 0.5)
  arr((230, 300), (252, 298)); arr((380, 290), (415, 285)); arr((492, 160), (496, 135))
  rect(P(133, 353), P(147, 367), fill: black, stroke: none)
  rect(P(493, 75), P(507, 89), fill: black, stroke: none)
  content(P(140, 395), text(size: 10pt, weight: "bold")[A])
  content(P(500, 52), text(size: 10pt, weight: "bold")[B])
})

// ===================== 图 28-16 =====================
#let fig-28-16() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  let lab(t, p, anchor) = content(P(..p), text(size: 8pt)[#t], anchor: anchor)
  let ar(a, b, c) = bezier(P(..a), P(..b), P(..c), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  rect(P(0, 0), P(620, 640), stroke: 0.6pt)
  // 三个电流计
  circle(P(135, 135), radius: 36 * s, stroke: _lw)
  circle(P(282, 80), radius: 33 * s, stroke: _lw)
  circle(P(282, 188), radius: 33 * s, stroke: _lw)
  // 并联部分（粗线）
  line(P(213, 88), P(213, 200), stroke: 2.4pt + black)
  line(P(213, 88), P(249, 88), stroke: _lw)
  line(P(213, 200), P(249, 200), stroke: _lw)
  line(P(315, 88), P(350, 88), stroke: 2.4pt + black)
  line(P(350, 88), P(350, 185), stroke: 2.4pt + black)
  line(P(315, 200), P(350, 185), stroke: _lw)
  line(P(171, 135), P(213, 135), stroke: _lw)
  line(P(350, 135), P(500, 135), P(500, 290), P(312, 290), P(312, 346), mark: (end: ">", fill: black, scale: 0.6), stroke: _lw)
  line(P(100, 135), P(30, 135), P(30, 375), P(168, 375), stroke: _lw)
  circle(P(168, 375), radius: 0.05, fill: black, stroke: none)
  // 电阻线圈（锯齿）与滑动触点
  let pts = ((168, 375), (168, 343), (187, 343))
  for k in range(0, 22) { pts.push((190 + k * 8, if calc.rem(k, 2) == 0 { 357 } else { 343 })) }
  pts += ((372, 343), (388, 343), (388, 388), (325, 388), (325, 424))
  line(..pts.map(p => P(..p)), stroke: _lw)
  line(P(168, 375), P(168, 388), P(230, 388), P(230, 424), stroke: _lw)
  // 电池
  merge-path(fill: white, stroke: _lw, { line(P(192, 438), P(335, 438), P(352, 425), P(352, 540), P(335, 552), P(192, 552)); line(P(192, 552), P(192, 438)) })
  line(P(335, 438), P(335, 552), stroke: _lw)
  line(P(232, 432), P(322, 432), stroke: _lw)
  // 标注
  lab([相同的\ 导线], (105, 57), "west"); ar((172, 66), (208, 135), (190, 100)); ar((176, 66), (210, 165), (198, 125))
  lab([相同的\ 导线], (400, 57), "west"); ar((385, 66), (356, 135), (375, 100)); ar((388, 66), (366, 157), (385, 120))
  lab([电流计], (45, 240), "west")
  ar((134, 238), (258, 88), (160, 190)); ar((134, 238), (250, 196), (190, 232))
  ar((134, 238), (133, 176), (130, 210))
  lab([均匀的\ 电阻丝\ 线圈], (445, 372), "west"); ar((425, 323), (344, 326), (390, 310))
})

// ===================== 图 28-17 =====================
#let fig-28-17() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  rect(P(22, 8), P(640, 648), stroke: 0.6pt)
  // 极板
  line(P(165, 82), P(165, 270), stroke: 3pt + black)
  line(P(165, 312), P(165, 458), stroke: 3pt + black)
  line(P(395, 82), P(395, 270), stroke: 3pt + black)
  line(P(395, 312), P(395, 458), stroke: 3pt + black)
  line(P(510, 82), P(510, 458), stroke: 3pt + black)
  content(P(192, 112), text(size: 10pt, weight: "bold")[A])
  content(P(373, 112), text(size: 10pt, weight: "bold")[B])
  content(P(536, 112), text(size: 10pt, weight: "bold")[C])
  // 尺寸线（原图 0.5 厘米一段只有文字与右端带箭头的线，照原图画）
  for x in (165, 395, 510) { line(P(x, 45), P(x, 70), stroke: 0.7pt) }
  line(P(165, 55), P(232, 55), mark: (start: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  content(P(280, 55), text(size: 8pt)[1.0 厘米])
  line(P(325, 55), P(395, 55), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  content(P(452, 55), text(size: 8pt)[0.5 厘米])
  line(P(610, 55), P(520, 55), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.7pt)
  // 灯丝 F
  line(P(85, 505), P(85, 275), P(130, 275), stroke: _lw)
  merge-path(fill: white, stroke: _lw, { line(P(130, 275), P(150, 275), P(165, 292), P(150, 312), P(125, 312)); line(P(125, 312), P(125, 505)) })
  content(P(138, 293), text(size: 9pt, weight: "bold")[F])
  line(P(125, 452), P(165, 452), stroke: _lw)
  // 电池
  rect(P(68, 505), P(145, 598), stroke: _lw)
  rect(P(218, 505), P(355, 598), stroke: _lw)
  rect(P(415, 505), P(632, 598), stroke: _lw)
  content(P(286, 560), text(size: 9pt)[100 伏]); content(P(522, 560), text(size: 9pt)[200 伏])
  content(P(60, 488), text(size: 9pt)[+]); content(P(138, 488), text(size: 9pt)[−])
  content(P(258, 488), text(size: 9pt)[−]); content(P(318, 488), text(size: 9pt)[+])
  content(P(458, 488), text(size: 9pt)[+]); content(P(578, 488), text(size: 9pt)[−])
  catmull(P(165, 452), P(195, 445), P(218, 458), P(232, 478), P(238, 492), stroke: _lw, tension: 0.5)
  catmull(P(337, 492), P(350, 462), P(372, 443), P(395, 442), P(418, 452), P(432, 490), stroke: _lw, tension: 0.5)
  catmull(P(510, 452), P(545, 444), P(578, 452), P(598, 475), P(607, 490), stroke: _lw, tension: 0.5)
})

// ===================== 图 28-18 =====================
#let fig-28-18() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0125
  let P(x, y) = (x * s, -y * s)
  rect(P(12, 8), P(640, 395), stroke: 0.6pt)
  rect(P(12, 337), P(640, 395), stroke: _lw)
  // 极板 A 及台面
  line(P(285, 45), P(285, 290), stroke: 3pt + black)
  rect(P(80, 285), P(290, 297), fill: white, stroke: _lw)
  line(P(130, 297), P(130, 337), stroke: _lw); line(P(230, 297), P(230, 337), stroke: _lw)
  // 极板 B 及台面
  line(P(373, 45), P(373, 293), stroke: 3pt + black)
  rect(P(370, 283), P(585, 297), fill: white, stroke: _lw)
  line(P(417, 297), P(417, 337), stroke: _lw); line(P(573, 297), P(573, 337), stroke: _lw)
  rect(P(465, 202), P(525, 283), fill: white, stroke: _lw)
  // 弹簧
  line(P(285, 148), P(373, 148), stroke: 1.6pt + black)
  for k in range(0, 3) { circle(P(312 + k * 23, 157), radius: (10 * s, 9 * s), stroke: 1.4pt + black) }
  content(P(258, 68), text(size: 10pt, weight: "bold")[A])
  content(P(397, 68), text(size: 10pt, weight: "bold")[B])
})
