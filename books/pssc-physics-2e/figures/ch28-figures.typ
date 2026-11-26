// Ch.28 (Energy and Motion of Charges in Electric Fields) CeTZ 线条图 —— p.507–p.527。
// 照片／半色调插图另存 fig28-*.png 灰度位图。
// 图的结构与标注依据 chapters/ch28.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#EEEEEE")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
#let ball(p, r, sign: none) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  if sign != none { lab((p.at(0) - r * 0.5, p.at(1) + r * 0.35), sign) }
}
#let battery(x, y, n: 1, label: none) = {
  for i in range(n) {
    let bx = x + i * 9
    cetz.draw.rect((bx, y), (bx + 7, y + 6), stroke: fig-stroke, fill: none)
  }
  if label != none { lab((x + 3.5, y - 3), label) }
}
#let zigzag(x1, x2, y, amp: 2.2, teeth: 9) = {
  let pts = ((x1, y),)
  let step = (x2 - x1) / (2 * teeth)
  for i in range(2 * teeth) {
    pts += ((x1 + (i + 1) * step, y + if calc.even(i) { amp } else { -amp }),)
  }
  pts += ((x2, y),)
  cetz.draw.line(..pts, stroke: fig-stroke)
}
#let meter(p, r, needle: true) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  if needle { cetz.draw.line((p.at(0), p.at(1)), (p.at(0) + r * 0.5, p.at(1) + r * 0.45), stroke: fig-stroke) }
}
#let ell(cx, cy, rx, ry, st: fig-stroke) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st)
}
#let cyl(cx, cy, len, rx, ry) = {
  ell(cx, cy, rx, ry)
  ell(cx + len, cy, rx, ry)
  cetz.draw.line((cx, cy + ry), (cx + len, cy + ry), stroke: fig-stroke)
  cetz.draw.line((cx, cy - ry), (cx + len, cy - ry), stroke: fig-stroke)
}

// 28-1：离子源盒 + 平行板加速区（p.507 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-1() = fig-canvas(100, 128, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (770 - y) / 6)
  let thick = (paint: fig-ink, thickness: 2.6pt)
  // 两块竖板（左板在离子出口处有缺口）
  cetz.draw.line(P(320, 50), P(320, 310), stroke: thick)
  cetz.draw.line(P(320, 345), P(320, 615), stroke: thick)
  cetz.draw.line(P(403, 50), P(403, 612), stroke: thick)
  for k in range(19) {
    let yy = 70 + k * 29.4
    lab(P(338, yy), [$+$]); lab(P(378, yy), [$minus$])
  }
  // 离子源盒（右侧开口）
  cetz.draw.line(P(320, 230), P(183, 230), P(183, 435), P(320, 435), stroke: fig-stroke)
  // 火花线圈导线与电极
  cetz.draw.line(P(108, 175), P(108, 303), P(183, 303), stroke: fig-stroke)
  cetz.draw.line(P(75, 175), P(75, 355), P(183, 355), stroke: fig-stroke)
  cetz.draw.circle(P(183, 303), radius: 0.9, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(183, 355), radius: 0.9, fill: fig-ink, stroke: none)
  cetz.draw.line(P(183, 303), P(262, 308), P(292, 318), stroke: fig-stroke)
  cetz.draw.line(P(183, 355), P(262, 352), P(285, 338), stroke: fig-stroke)
  // H2 管
  cetz.draw.line(P(258, 162), P(285, 270), stroke: fig-stroke)
  cetz.draw.line(P(272, 156), P(298, 262), stroke: fig-stroke)
  cetz.draw.line(P(258, 162), P(272, 156), stroke: fig-stroke)
  cetz.draw.line(P(285, 270), P(298, 262), stroke: fig-stroke)
  lab(P(262, 112), [H#sub[2]])
  arw(P(243, 122), P(262, 155))
  // 离子
  for (x, y, s) in ((258, 243, $minus$), (243, 272, $minus$), (213, 407, $minus$), (287, 395, $minus$)) {
    ball(P(x, y), 2.3)
    lab(P(x, y), s)
  }
  for (x, y) in ((298, 312), (316, 330), (342, 330), (372, 330), (287, 345)) {
    ball(P(x, y), 2.3)
    lab(P(x, y), [$+$])
  }
  // 标注
  lab(P(88, 100), [to])
  lab(P(95, 130), [spark])
  lab(P(88, 160), [coil])
  lab(P(160, 507), [ion source])
  cetz.draw.bezier(P(215, 495), P(285, 365), P(255, 490), P(275, 430), stroke: fig-thin-stroke, mark: (end: ">"))
  // 电池引线
  cetz.draw.line(P(318, 550), P(290, 550), P(290, 660), stroke: fig-stroke)
  cetz.draw.line(P(405, 550), P(440, 550), P(440, 660), stroke: fig-stroke)
  lab(P(275, 665), [$+$]); lab(P(455, 665), [$minus$])
  lab(P(365, 700), [to 90-volt])
  lab(P(365, 730), [battery])
})

// 28-2：离子进入 0.50 m 长空腔，直线前进（p.507 底部跨全宽）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-2() = fig-canvas(136, 51, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 9, (460 - y) / 9)
  let thick = (paint: fig-ink, thickness: 2.6pt)
  cetz.draw.line(P(140, 50), P(140, 165), stroke: thick)
  cetz.draw.line(P(140, 195), P(140, 325), stroke: thick)
  cetz.draw.line(P(178, 50), P(178, 165), stroke: thick)
  cetz.draw.line(P(178, 195), P(178, 325), stroke: thick)
  // 长空腔
  cetz.draw.line(P(178, 108), P(1040, 108), stroke: thick)
  cetz.draw.line(P(178, 255), P(1040, 255), stroke: thick)
  cetz.draw.line(P(1040, 108), P(1040, 168), stroke: thick)
  cetz.draw.line(P(1040, 195), P(1040, 255), stroke: thick)
  // 轴线上的 + 离子
  for k in range(43) {
    let xx = 135 + k * 22.4
    lab(P(xx, 183), [$+$])
  }
  // 左侧导线与电极
  cetz.draw.line(P(40, 110), P(40, 190), P(70, 195), P(105, 178), stroke: fig-stroke)
  cetz.draw.line(P(57, 110), P(57, 168), P(100, 168), P(115, 182), stroke: fig-stroke)
  cetz.draw.line(P(75, 160), P(75, 232), P(135, 232), stroke: fig-stroke)
  cetz.draw.bezier(P(116, 96), P(124, 122), P(124, 100), P(128, 115), stroke: fig-stroke)
  // 右端弯钩
  cetz.draw.bezier(P(1058, 172), P(1078, 192), P(1085, 172), P(1088, 190), stroke: fig-stroke)
  cetz.draw.bezier(P(1070, 200), P(1096, 242), P(1060, 215), P(1085, 232), stroke: fig-stroke)
  // 电池引线
  cetz.draw.line(P(138, 318), P(105, 318), P(102, 400), stroke: fig-stroke)
  cetz.draw.line(P(180, 318), P(218, 318), P(218, 400), stroke: fig-stroke)
  lab(P(88, 380), [$+$]); lab(P(240, 380), [$minus$])
  lab(P(155, 412), [to 90-volt]); lab(P(140, 440), [battery])
})

// 28-3：带电偏转板使离子束侧弯，末端为 detector（p.508 顶部）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-3() = fig-canvas(134, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 9, (410 - y) / 9)
  let thick = (paint: fig-ink, thickness: 2.6pt)
  cetz.draw.line(P(207, 20), P(207, 135), stroke: thick)
  cetz.draw.line(P(207, 180), P(207, 290), stroke: thick)
  cetz.draw.line(P(243, 20), P(243, 135), stroke: thick)
  cetz.draw.line(P(243, 180), P(243, 295), stroke: thick)
  cetz.draw.line(P(243, 82), P(1110, 82), stroke: thick)
  cetz.draw.line(P(243, 232), P(1110, 232), stroke: thick)
  cetz.draw.line(P(1110, 82), P(1110, 140), stroke: thick)
  cetz.draw.line(P(1110, 175), P(1110, 232), stroke: thick)
  // 偏转板与连线
  cetz.draw.line(P(275, 130), P(322, 130), stroke: thick)
  cetz.draw.line(P(275, 183), P(322, 183), stroke: thick)
  cetz.draw.line(P(300, 130), P(300, 60), stroke: fig-stroke)
  cetz.draw.bezier(P(300, 60), P(325, 45), P(300, 45), P(315, 45), stroke: fig-stroke)
  cetz.draw.line(P(325, 45), P(385, 45), stroke: fig-stroke)
  cetz.draw.bezier(P(385, 45), P(408, 60), P(402, 45), P(408, 50), stroke: fig-stroke)
  dsh(P(408, 60), P(408, 360))
  cetz.draw.line(P(408, 360), P(408, 390), stroke: fig-stroke)
  cetz.draw.line(P(300, 183), P(300, 390), stroke: fig-stroke)
  cetz.draw.circle(P(300, 232), radius: 0.9, fill: fig-ink, stroke: none)
  lab(P(290, 143), [$minus$]); lab(P(300, 143), [$minus$])
  lab(P(290, 172), [$+$]); lab(P(313, 172), [$+$])
  lab(P(283, 347), [$+$]); lab(P(420, 347), [$minus$])
  dsh(P(325, 190), P(325, 300))
  // 离子束
  for (x, y) in ((190, 157), (215, 157), (243, 157), (270, 157), (298, 152), (322, 152), (350, 150), (378, 145), (403, 140), (428, 133), (453, 130), (478, 128), (503, 123), (527, 120), (552, 117), (578, 113), (603, 108), (628, 103), (653, 100), (680, 96), (707, 93)) {
    lab(P(x, y), [$+$])
  }
  // 左侧导线与电极
  cetz.draw.line(P(105, 90), P(105, 165), P(130, 168), P(160, 152), stroke: fig-stroke)
  cetz.draw.line(P(120, 90), P(120, 140), P(150, 140), P(165, 155), stroke: fig-stroke)
  cetz.draw.line(P(135, 105), P(135, 205), P(205, 205), stroke: fig-stroke)
  cetz.draw.bezier(P(183, 90), P(190, 135), P(190, 95), P(195, 125), stroke: fig-stroke)
  // 电池引线
  cetz.draw.line(P(205, 285), P(165, 285), stroke: fig-stroke)
  cetz.draw.line(P(245, 290), P(262, 290), P(262, 328), P(165, 328), stroke: fig-stroke)
  cetz.draw.circle(P(205, 285), radius: 0.9, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(243, 290), radius: 0.9, fill: fig-ink, stroke: none)
  lab(P(173, 268), [$+$]); lab(P(173, 340), [$minus$])
  lab(P(85, 293), [to 90 volt]); lab(P(72, 322), [battery])
  // 50 cm 尺寸线
  cetz.draw.line(P(325, 301), P(655, 301), stroke: fig-thin-stroke)
  cetz.draw.line(P(715, 303), P(1145, 303), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(685, 303), [$50  "cm"$])
  dsh(P(1145, 250), P(1145, 300))
  // detector
  lab(P(1178, 62), [detector])
  cetz.draw.bezier(P(1175, 75), P(1155, 140), P(1170, 100), P(1160, 125), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(1135, 140), P(1150, 172), P(1160, 140), P(1160, 165), stroke: fig-stroke)
  cetz.draw.bezier(P(1130, 175), P(1172, 215), P(1115, 195), P(1175, 190), stroke: fig-stroke)
})

// 28-4：放电产生短脉冲，盒 A 触发示波器尖峰（p.508 中部）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-4() = fig-canvas(135, 63, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 9, (570 - y) / 9)
  let thick = (paint: fig-ink, thickness: 2.6pt)
  cetz.draw.line(P(215, 0), P(215, 120), stroke: thick)
  cetz.draw.line(P(215, 165), P(215, 270), stroke: thick)
  cetz.draw.line(P(250, 0), P(250, 120), stroke: thick)
  cetz.draw.line(P(250, 165), P(250, 270), stroke: thick)
  cetz.draw.line(P(250, 62), P(1120, 62), stroke: thick)
  cetz.draw.line(P(250, 208), P(1120, 208), stroke: thick)
  cetz.draw.line(P(1120, 62), P(1120, 120), stroke: thick)
  cetz.draw.line(P(1120, 160), P(1120, 208), stroke: thick)
  // 偏转板与连线
  cetz.draw.line(P(285, 103), P(325, 103), stroke: thick)
  cetz.draw.line(P(285, 162), P(325, 162), stroke: thick)
  cetz.draw.line(P(305, 103), P(305, 60), stroke: fig-stroke)
  cetz.draw.bezier(P(305, 60), P(325, 25), P(305, 25), P(315, 25), stroke: fig-stroke)
  cetz.draw.bezier(P(325, 25), P(345, 60), P(335, 25), P(345, 40), stroke: fig-stroke)
  dsh(P(345, 60), P(345, 205))
  cetz.draw.line(P(345, 205), P(345, 295), P(470, 295), stroke: fig-stroke)
  cetz.draw.line(P(308, 162), P(308, 322), P(470, 322), stroke: fig-stroke)
  cetz.draw.rect(P(300, 202), P(318, 214), fill: fig-ink, stroke: none)
  lab(P(293, 115), [$minus$]); lab(P(305, 115), [$minus$])
  lab(P(293, 148), [$+$]); lab(P(318, 148), [$+$])
  // 盒 A 与示波器
  cetz.draw.rect(P(470, 268), P(560, 355), stroke: fig-stroke, fill: none)
  lab(P(515, 312), [$A$])
  cetz.draw.line(P(560, 295), P(775, 295), P(775, 378), stroke: fig-stroke)
  cetz.draw.line(P(560, 328), P(725, 328), P(725, 378), stroke: fig-stroke)
  cetz.draw.rect(P(655, 378), P(848, 565), stroke: fig-stroke, fill: none)
  cetz.draw.circle(P(752, 470), radius: 8, stroke: fig-stroke)
  cetz.draw.line(P(706, 478), P(712, 478), P(714, 446), P(718, 478), P(724, 478), stroke: fig-thin-stroke)
  lab(P(545, 510), [pulse from A])
  cetz.draw.bezier(P(622, 522), P(705, 462), P(660, 515), P(690, 480), stroke: fig-thin-stroke, mark: (end: ">"))
  // 离子
  for (x, y) in ((207, 133), (230, 133), (255, 133), (283, 133), (305, 133), (330, 133), (355, 127), (380, 125), (406, 122), (431, 118), (457, 112), (483, 107), (508, 103), (528, 135), (555, 135), (580, 135), (607, 90), (635, 86), (660, 81), (685, 78), (710, 74)) {
    lab(P(x, y), [$+$])
  }
  // 左侧导线与电极
  cetz.draw.line(P(113, 66), P(113, 141), P(138, 144), P(168, 128), stroke: fig-stroke)
  cetz.draw.line(P(128, 66), P(128, 116), P(158, 116), P(173, 131), stroke: fig-stroke)
  cetz.draw.line(P(143, 81), P(143, 181), P(213, 181), stroke: fig-stroke)
  cetz.draw.bezier(P(191, 66), P(198, 111), P(198, 71), P(203, 101), stroke: fig-stroke)
  // 电池引线
  cetz.draw.line(P(215, 262), P(160, 262), stroke: fig-stroke)
  cetz.draw.line(P(252, 265), P(275, 265), P(275, 300), P(170, 300), stroke: fig-stroke)
  cetz.draw.circle(P(215, 265), radius: 0.9, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(252, 265), radius: 0.9, fill: fig-ink, stroke: none)
  lab(P(185, 243), [$+$]); lab(P(185, 317), [$minus$])
  lab(P(95, 268), [to 90 volt]); lab(P(82, 296), [battery])
  // detector 钩
  cetz.draw.bezier(P(1135, 120), P(1150, 152), P(1160, 120), P(1160, 145), stroke: fig-stroke)
  cetz.draw.bezier(P(1130, 155), P(1172, 192), P(1115, 178), P(1175, 172), stroke: fig-stroke)
})

// 28-6：斜槽中金属球触发 A、B 两盒，示波器显示两尖峰（p.510 加框栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-6() = fig-canvas(72, 91, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 8, (720 - y) / 8)
  let thick = (paint: fig-ink, thickness: 1.8pt)
  // 斜槽
  cetz.draw.line(P(80, 38), P(205, 118), P(490, 215), stroke: thick)
  cetz.draw.line(P(60, 55), P(200, 135), P(465, 230), stroke: fig-stroke)
  cetz.draw.line(P(45, 62), P(65, 98), P(230, 180), P(470, 262), stroke: thick)
  cetz.draw.line(P(45, 62), P(80, 38), stroke: thick)
  cetz.draw.line(P(490, 215), P(505, 232), P(500, 258), P(470, 262), stroke: thick)
  cetz.draw.circle(P(467, 238), radius: 1.5, stroke: fig-stroke, fill: none)
  arw(P(300, 175), P(440, 230))
  // 触点导线
  cetz.draw.bezier(P(215, 172), P(113, 400), P(165, 205), P(113, 270), stroke: fig-stroke)
  cetz.draw.bezier(P(245, 152), P(275, 125), P(255, 145), P(262, 125), stroke: fig-stroke)
  cetz.draw.bezier(P(275, 125), P(250, 155), P(300, 120), P(290, 150), stroke: fig-stroke)
  cetz.draw.bezier(P(385, 232), P(450, 400), P(330, 270), P(330, 340), stroke: fig-stroke)
  cetz.draw.bezier(P(405, 210), P(478, 400), P(470, 190), P(478, 330), stroke: fig-stroke)
  // A、B 盒
  cetz.draw.rect(P(88, 400), P(178, 492), stroke: fig-stroke, fill: none)
  lab(P(125, 445), [*A*])
  cetz.draw.rect(P(418, 400), P(510, 492), stroke: fig-stroke, fill: none)
  lab(P(465, 445), [*B*])
  // 连线与示波器
  cetz.draw.line(P(178, 430), P(418, 430), stroke: fig-stroke)
  cetz.draw.line(P(178, 462), P(418, 462), stroke: fig-stroke)
  cetz.draw.circle(P(322, 430), radius: 0.5, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(273, 462), radius: 0.5, fill: fig-ink, stroke: none)
  cetz.draw.line(P(273, 462), P(273, 512), stroke: fig-stroke)
  cetz.draw.line(P(322, 430), P(322, 452), stroke: fig-stroke)
  cetz.draw.bezier(P(322, 452), P(322, 475), P(345, 455), P(345, 472), stroke: fig-stroke)
  cetz.draw.line(P(322, 475), P(322, 512), stroke: fig-stroke)
  cetz.draw.rect(P(203, 512), P(398, 710), stroke: fig-stroke, fill: none)
  cetz.draw.circle(P(303, 614), radius: 9.3, stroke: fig-stroke)
  lab(P(92, 615), [pulse from A])
  cetz.draw.bezier(P(168, 620), P(250, 598), P(205, 622), P(228, 605), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(498, 615), [pulse from B])
  cetz.draw.bezier(P(418, 618), P(358, 598), P(395, 620), P(375, 605), stroke: fig-thin-stroke, mark: (end: ">"))
})

// 28-8：电解池与电池串联，正负离子反向运动（p.512 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-8() = fig-canvas(98, 103, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (620 - y) / 6)
  let wh = rgb("#FFFFFF")
  // 电池（扁盒）
  cetz.draw.line(P(45, 108), P(80, 90), P(250, 0), stroke: fig-stroke)
  cetz.draw.line(P(45, 108), P(45, 300), P(95, 322), P(210, 250), stroke: fig-stroke)
  cetz.draw.line(P(280, 0), P(280, 190), stroke: fig-stroke)
  cetz.draw.line(P(75, 105), P(75, 285), stroke: fig-thin-stroke)
  cetz.draw.circle(P(75, 92), radius: 0.8, stroke: fig-stroke, fill: wh)
  // 导线
  cetz.draw.line(P(50, 122), P(8, 190), P(22, 238), P(110, 282), P(150, 225), P(190, 188), P(235, 200), P(250, 262), stroke: fig-stroke)
  cetz.draw.bezier(P(300, 0), P(418, 188), P(380, 20), P(420, 100), stroke: fig-stroke)
  cetz.draw.line(P(470, 250), P(478, 205), P(505, 168), P(545, 150), P(575, 158), P(555, 172), P(535, 160), stroke: fig-stroke)
  // 烧杯：口缘、液面、杯壁
  ell(360 / 6, (620 - 268) / 6, 190 / 6, 72 / 6)
  ell(360 / 6, (620 - 272) / 6, 172 / 6, 56 / 6, st: fig-thin-stroke)
  cetz.draw.line(P(190, 268), P(222, 590), stroke: fig-stroke)
  cetz.draw.line(P(540, 268), P(520, 590), stroke: fig-stroke)
  cetz.draw.bezier(P(222, 590), P(520, 590), P(300, 625), P(440, 625), stroke: fig-stroke)
  cetz.draw.bezier(P(205, 312), P(525, 312), P(280, 395), P(450, 395), stroke: fig-stroke)
  // 电极 A、C
  cetz.draw.rect(P(235, 290), P(285, 540), stroke: fig-thin-stroke, fill: none)
  cetz.draw.rect(P(450, 288), P(495, 540), stroke: fig-thin-stroke, fill: none)
  cetz.draw.rect(P(232, 262), P(275, 290), stroke: fig-stroke, fill: wh)
  cetz.draw.rect(P(448, 250), P(490, 288), stroke: fig-stroke, fill: wh)
  lab(P(262, 275), [$A$]); lab(P(472, 270), [$C$])
  // 离子
  for (x, y, s) in ((290, 402, [$+$]), (355, 402, [$+$]), (432, 385, [$+$]), (508, 375, [$+$]), (310, 420, [$+$]),
                    (390, 418, [$minus$]), (425, 422, [$+$]), (278, 435, [$minus$]), (375, 440, [$minus$]), (442, 435, [$minus$]),
                    (508, 422, [$+$]), (240, 385, [$minus$]), (240, 455, [$minus$]), (308, 458, [$+$]), (352, 462, [$+$]),
                    (425, 468, [$+$]), (497, 448, [$minus$]), (250, 497, [$+$]), (285, 505, [$minus$]), (348, 505, [$minus$]),
                    (388, 488, [$+$]), (442, 497, [$+$]), (250, 537, [$minus$]), (290, 540, [$+$]), (318, 555, [$minus$]),
                    (360, 540, [$+$]), (392, 552, [$minus$]), (425, 525, [$minus$]), (460, 555, [$minus$]), (488, 540, [$+$]), (500, 505, [$minus$])) {
    lab(P(x, y), s)
  }
})

// 28-9a：同一段电路进出电荷数相等（p.513 左上）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-9a() = fig-canvas(95, 53, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (320 - y) / 6)
  // 导线段：左端面椭圆、右端面（仅可见半圈）、上下母线
  ell(140 / 6, (320 - 198) / 6, 30 / 6, 52 / 6)
  cetz.draw.line(P(140, 148), P(380, 95), stroke: fig-stroke)
  cetz.draw.line(P(150, 248), P(405, 190), stroke: fig-stroke)
  let rpts = ()
  for i in range(0, 25) {
    let a = -90deg + i * 180deg / 24
    rpts.push(P(392 + 20 * calc.cos(a), 142 - 48 * calc.sin(a)))
  }
  cetz.draw.line(..rpts, stroke: fig-stroke)
  cetz.draw.bezier(P(32, 162), P(132, 172), P(70, 155), P(100, 160), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(18, 212), P(132, 218), P(60, 208), P(100, 216), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(28, 240), P(132, 240), P(70, 236), P(100, 240), stroke: fig-stroke, mark: (end: ">"))
  lab(P(25, 156), [$+$]); lab(P(15, 208), [$+$]); lab(P(22, 235), [$+$])
  arw(P(395, 105), P(468, 78)); arw(P(410, 125), P(476, 100)); arw(P(412, 175), P(470, 150))
  lab(P(472, 66), [$+$]); lab(P(482, 90), [$+$]); lab(P(482, 140), [$+$])
})

// 28-9b：进入多于离开，电荷积累（p.513 左中）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-9b() = fig-canvas(95, 48, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (285 - y) / 6)
  ell(130 / 6, (285 - 175) / 6, 30 / 6, 52 / 6)
  cetz.draw.line(P(130, 122), P(370, 72), stroke: fig-stroke)
  cetz.draw.line(P(140, 225), P(400, 165), stroke: fig-stroke)
  let rpts = ()
  for i in range(0, 25) {
    let a = -90deg + i * 180deg / 24
    rpts.push(P(385 + 20 * calc.cos(a), 100 - 48 * calc.sin(a)))
  }
  cetz.draw.line(..rpts, stroke: fig-stroke)
  cetz.draw.bezier(P(32, 143), P(125, 150), P(70, 140), P(100, 145), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(22, 192), P(125, 192), P(60, 188), P(100, 192), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(32, 213), P(125, 213), P(70, 210), P(100, 213), stroke: fig-stroke, mark: (end: ">"))
  lab(P(22, 132), [$+$]); lab(P(15, 185), [$+$]); lab(P(25, 207), [$+$])
  arw(P(395, 98), P(466, 64)); lab(P(470, 50), [$+$])
})

// 28-9c：导线中电子流与电解池中离子运动（p.513 左下）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-9c() = fig-canvas(90, 90, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (535 - y) / 6)
  let wh = rgb("#FFFFFF")
  // 烧杯：左壁、底、后缘、右壁
  cetz.draw.line(P(100, 160), P(110, 470), stroke: fig-stroke)
  cetz.draw.bezier(P(110, 470), P(285, 535), P(150, 520), P(220, 535), stroke: fig-stroke)
  cetz.draw.bezier(P(95, 115), P(420, 42), P(100, 40), P(300, 25), stroke: fig-stroke)
  cetz.draw.bezier(P(95, 115), P(275, 205), P(95, 160), P(200, 190), stroke: fig-stroke)
  cetz.draw.line(P(420, 42), P(410, 125), stroke: fig-stroke)
  // 剖面（斜线表示）
  cetz.draw.line(P(275, 205), P(410, 125), P(412, 320), P(285, 535), P(275, 205), stroke: fig-stroke, fill: shade)
  for k in range(7) {
    let yy = 215 + k * 45
    dsh(P(285, yy + 20), P(330, yy - 20))
  }
  // 电极与盒 A、管
  cetz.draw.rect(P(180, 205), P(250, 470), stroke: fig-thin-stroke, fill: shade)
  cetz.draw.rect(P(190, 115), P(245, 172), stroke: fig-stroke, fill: wh)
  lab(P(218, 150), [*A*])
  cetz.draw.bezier(P(205, 118), P(135, 38), P(200, 70), P(170, 38), stroke: fig-stroke)
  cetz.draw.bezier(P(230, 118), P(150, 30), P(225, 60), P(190, 28), stroke: fig-stroke)
  for yy in (15, 27, 38) { cetz.draw.line(P(38, yy), P(100, yy), stroke: fig-stroke, mark: (end: ">")) }
  // 离子运动
  let neg(p) = {
    cetz.draw.circle(p, radius: 1.8, stroke: fig-stroke, fill: wh)
    lab(p, [$minus$])
  }
  neg(P(520, 255)); arw(P(505, 268), P(390, 268))
  lab(P(345, 282), [$+$]); arw(P(352, 297), P(495, 297))
  neg(P(465, 460)); arw(P(450, 468), P(330, 468))
})

// 28-10：离子对向两极运动，穿过多条边界的总数相同（p.513 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-10() = fig-canvas(77, 79, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (475 - y) / 6)
  let wh = rgb("#FFFFFF")
  // 容器与液体
  cetz.draw.rect(P(68, 110), P(430, 440), stroke: none, fill: shade)
  cetz.draw.line(P(55, 62), P(65, 80), P(65, 425), stroke: fig-stroke)
  cetz.draw.bezier(P(65, 425), P(85, 445), P(65, 440), P(72, 445), stroke: fig-stroke)
  cetz.draw.line(P(85, 445), P(415, 445), stroke: fig-stroke)
  cetz.draw.bezier(P(415, 445), P(435, 425), P(428, 445), P(435, 440), stroke: fig-stroke)
  cetz.draw.line(P(435, 425), P(435, 80), P(445, 62), stroke: fig-stroke)
  // 电极与引线
  cetz.draw.rect(P(100, 85), P(115, 375), stroke: fig-stroke, fill: wh)
  cetz.draw.rect(P(380, 85), P(395, 375), stroke: fig-stroke, fill: wh)
  cetz.draw.line(P(108, 85), P(108, 5), stroke: fig-stroke)
  cetz.draw.line(P(388, 85), P(388, 5), stroke: fig-stroke)
  lab(P(90, 12), [$minus$]); lab(P(405, 15), [$+$])
  dsh(P(150, 118), P(150, 440)); dsh(P(287, 118), P(287, 440))
  let ion(p, s) = {
    cetz.draw.circle(p, radius: 1.7, stroke: none, fill: wh)
    lab(p, s)
  }
  arw(P(185, 160), P(115, 160)); ion(P(195, 160), [$+$])
  arw(P(210, 185), P(380, 185)); ion(P(200, 185), [$minus$])
  arw(P(335, 242), P(380, 242)); ion(P(322, 240), [$minus$])
  arw(P(300, 262), P(115, 262)); ion(P(310, 262), [$+$])
  lab(P(167, 308), [$minus$]); lab(P(175, 312), [$minus$]); lab(P(172, 328), [$+$])
})

// 28-11：四只电解池串联，各池沉积质量成比例（p.514 底部）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-11() = fig-canvas(161, 88, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 8, (700 - y) / 8)
  let wh = rgb("#FFFFFF")
  let thick = (paint: fig-ink, thickness: 2.2pt)
  let ion(x, y, s) = cetz.draw.content(P(x, y), text(size: fig-font-size)[#s], frame: "rect", fill: wh, stroke: none, padding: 0.08)
  let elec(x, y0, y1) = cetz.draw.rect(P(x, y0), P(x + 13, y1), stroke: fig-stroke, fill: wh)
  // 电池
  cetz.draw.line(P(590, 88), P(740, 125), P(745, 222), P(595, 185), P(590, 88), stroke: fig-stroke)
  cetz.draw.line(P(740, 125), P(758, 118), P(762, 215), P(745, 222), stroke: fig-stroke)
  cetz.draw.circle(P(628, 78), radius: 0.6, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(718, 103), radius: 0.6, fill: fig-ink, stroke: none)
  lab(P(650, 64), [$+$]); lab(P(742, 90), [$minus$])
  // 电池导线
  cetz.draw.line(P(628, 78), P(628, 58), P(225, 58), P(215, 80), P(215, 312), stroke: fig-stroke)
  cetz.draw.line(P(718, 103), P(718, 50), P(1180, 50), P(1190, 70), P(1190, 312), stroke: fig-stroke)
  // 池 1（厚壁容器）
  cetz.draw.rect(P(118, 365), P(322, 570), stroke: none, fill: shade)
  cetz.draw.rect(P(100, 340), P(118, 585), stroke: none, fill: fig-ink)
  cetz.draw.rect(P(322, 340), P(338, 585), stroke: none, fill: fig-ink)
  cetz.draw.rect(P(100, 570), P(338, 585), stroke: none, fill: fig-ink)
  cetz.draw.rect(P(120, 555), P(322, 570), stroke: fig-thin-stroke, fill: wh)
  elec(208, 312, 565)
  // 池 2、3、4（薄壁容器）
  for (xl, xr) in ((385, 635), (685, 930), (985, 1235)) {
    cetz.draw.rect(P(xl + 12, 368), P(xr - 12, 585), stroke: none, fill: shade)
    cetz.draw.line(P(xl, 343), P(xl + 10, 360), P(xl + 12, 580), P(xl + 22, 588), P(xr - 22, 588), P(xr - 12, 580), P(xr - 10, 360), P(xr, 343), stroke: thick)
    cetz.draw.line(P(xl + 12, 368), P(xr - 12, 368), stroke: fig-thin-stroke)
  }
  elec(420, 305, 515); elec(598, 305, 510)
  elec(715, 300, 510); elec(888, 300, 510)
  elec(1012, 300, 510); elec(1185, 300, 510)
  // 池间连线
  cetz.draw.line(P(330, 345), P(330, 265), P(425, 265), P(425, 305), stroke: fig-stroke)
  cetz.draw.line(P(604, 305), P(604, 258), P(720, 258), P(720, 300), stroke: fig-stroke)
  cetz.draw.line(P(894, 300), P(894, 258), P(1018, 258), P(1018, 300), stroke: fig-stroke)
  for (x, y, s) in ((233, 293, [$+$]), (308, 293, [$minus$]), (440, 293, [$+$]), (585, 290, [$minus$]), (738, 290, [$+$]), (880, 285, [$minus$]), (1035, 285, [$+$]), (1172, 282, [$minus$])) { lab(P(x, y), s) }
  // 离子
  for (x, y, s) in ((153, 415, [$"O"^(- -)$]), (270, 408, [$"Al"^(+ + +)$]), (160, 458, [$"O"^(- -)$]), (258, 497, [$"O"^(- -)$]), (150, 518, [$"Al"^(+ + +)$]),
                    (470, 407, [$"Cl"^-$]), (547, 425, [$"H"^+$]), (458, 460, [$"H"^+$]), (513, 488, [$"Cl"^-$]), (467, 530, [$"Cl"^-$]), (558, 540, [$"H"^+$]),
                    (845, 402, [$"SO"_4^-$]), (758, 435, [$"SO"_4^(- -)$]), (835, 450, [$"Cu"^(+ +)$]), (775, 490, [$"Cu"^(+ +)$]), (843, 507, [$"SO"^(- -)$]), (757, 540, [$"SO"^(- -)$]), (857, 552, [$"Cu"^(+ +)$]),
                    (1075, 390, [$"NO"_3^-$]), (1135, 418, [$"Ag"^+$]), (1052, 447, [$"Ag"^+$]), (1085, 487, [$"NO"_3^-$]), (1148, 515, [$"NO"_3^-$]), (1088, 545, [$"Ag"^+$])) { ion(x, y, s) }
  // 标注
  lab(P(215, 640), [aluminum]); lab(P(215, 668), [deposits])
  cetz.draw.bezier(P(215, 628), P(232, 565), P(215, 600), P(228, 580), stroke: fig-thin-stroke)
  lab(P(600, 640), [hydrogen gas]); lab(P(600, 668), [bubbles up])
  cetz.draw.bezier(P(612, 455), P(680, 625), P(660, 470), P(690, 560), stroke: fig-thin-stroke)
  lab(P(905, 637), [copper]); lab(P(905, 665), [deposits])
  cetz.draw.bezier(P(915, 452), P(950, 630), P(950, 480), P(960, 570), stroke: fig-thin-stroke)
  lab(P(1195, 637), [silver]); lab(P(1195, 662), [deposits])
  cetz.draw.bezier(P(1205, 452), P(1245, 620), P(1260, 480), P(1265, 560), stroke: fig-thin-stroke)
})

// 28-12：量热器测电阻丝耗散能量（p.518 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-12() = fig-canvas(78, 72, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 8, (570 - y) / 8)
  let wh = rgb("#FFFFFF")
  // 电流表
  cetz.draw.circle(P(108, 200), radius: 4.7, stroke: fig-stroke, fill: wh)
  cetz.draw.line(P(100, 190), P(112, 208), stroke: fig-thin-stroke)
  // 外电路导线
  cetz.draw.line(P(70, 205), P(28, 205), P(28, 390), P(240, 390), P(240, 455), stroke: fig-stroke)
  cetz.draw.line(P(146, 200), P(260, 200), stroke: fig-stroke)
  cetz.draw.line(P(500, 198), P(548, 198), P(548, 390), P(335, 390), P(335, 455), stroke: fig-stroke)
  // 隔热块与右端盖
  cetz.draw.rect(P(220, 110), P(455, 290), stroke: fig-stroke, fill: shade)
  cetz.draw.bezier(P(455, 110), P(455, 290), P(515, 120), P(515, 280), stroke: fig-stroke, fill: shade)
  for k in range(5) { cetz.draw.bezier(P(462 + k * 9, 120 + k * 3), P(462 + k * 9, 280 - k * 3), P(462 + k * 9, 160), P(462 + k * 9, 240), stroke: fig-thin-stroke) }
  cetz.draw.line(P(455, 198), P(500, 198), stroke: fig-stroke)
  // 量热器圆筒
  cetz.draw.line(P(265, 145), P(425, 145), stroke: fig-stroke)
  cetz.draw.line(P(265, 252), P(425, 252), stroke: fig-stroke)
  ell(265 / 8, (570 - 198) / 8, 12 / 8, 53 / 8)
  ell(425 / 8, (570 - 198) / 8, 12 / 8, 53 / 8)
  // 水（带缺口）与电阻丝
  cetz.draw.line(P(310, 150), P(312, 215), P(330, 235), P(375, 228), P(388, 205), P(385, 150), stroke: fig-stroke, fill: wh)
  cetz.draw.line(P(225, 200), P(300, 200), stroke: fig-thin-stroke)
  cetz.draw.line(P(300, 205), P(312, 205), P(322, 222), P(334, 195), P(346, 222), P(358, 195), P(370, 222), P(382, 195), P(394, 205), P(412, 205), stroke: fig-stroke)
  cetz.draw.line(P(412, 205), P(490, 200), stroke: fig-thin-stroke)
  // 温度计
  cetz.draw.rect(P(338, 15), P(352, 165), stroke: fig-stroke, fill: wh, radius: 0.5)
  lab(P(265, 60), [water]); lab(P(470, 60), [heat insulation])
  cetz.draw.bezier(P(300, 70), P(320, 165), P(305, 100), P(312, 140), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(440, 78), P(430, 115), P(450, 90), P(438, 105), stroke: fig-thin-stroke, mark: (end: ">"))
  // 电池（立体盒）
  cetz.draw.rect(P(205, 475), P(335, 565), stroke: fig-stroke, fill: wh)
  cetz.draw.line(P(205, 475), P(240, 458), P(372, 458), P(335, 475), stroke: fig-stroke)
  cetz.draw.line(P(335, 475), P(335, 565), P(372, 545), P(372, 458), stroke: fig-stroke, fill: shade)
  cetz.draw.circle(P(240, 458), radius: 0.9, stroke: fig-stroke, fill: wh)
  cetz.draw.circle(P(335, 458), radius: 0.9, stroke: fig-stroke, fill: wh)
  cetz.draw.line(P(255, 455), P(322, 455), stroke: fig-thin-stroke)
})

// 28-13：V–r 曲线绕竖直轴旋转成势能"山"（p.521 左栏顶部）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-13() = fig-canvas(100, 112, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (670 - y) / 6)
  // 曲线 xc(y)：由 V–r 曲线上的点线性插值
  let cpts = ((60, 305), (150, 320), (260, 340), (370, 380), (450, 430), (485, 480), (497, 515))
  let xc(y) = {
    let r = 515
    for i in range(cpts.len() - 1) {
      let (y0, x0) = cpts.at(i)
      let (y1, x1) = cpts.at(i + 1)
      if y >= y0 and y <= y1 { r = x0 + (x1 - x0) * (y - y0) / (y1 - y0) }
    }
    r
  }
  let yc(x) = {
    let r = 497
    for i in range(cpts.len() - 1) {
      let (y0, x0) = cpts.at(i)
      let (y1, x1) = cpts.at(i + 1)
      if x >= x0 and x <= x1 { r = y0 + (y1 - y0) * (x - x0) / (x1 - x0) }
    }
    r
  }
  let yb(x) = 580 - (x - 295) * 0.377
  // 平面
  cetz.draw.line(P(160, 520), P(460, 520), P(595, 655), P(25, 655), stroke: fig-stroke, fill: shade, close: true)
  cetz.draw.line(P(25, 662), P(595, 662), stroke: (paint: fig-ink, thickness: 2pt))
  // 网格片
  let sh = fig-thin-stroke
  for k in range(1, 16) {
    let x = 295 + k * 14
    if x < 515 {
      let top = if x < 305 { 60 } else { yc(x) }
      cetz.draw.line(P(x, yb(x)), P(x, top), stroke: if calc.rem(k, 4) == 0 { fig-stroke } else { sh })
    }
  }
  for j in range(0, 32) {
    let y = 60 + j * 14
    if y <= 497 {
      cetz.draw.line(P(295, y), P(xc(y), y), stroke: if calc.rem(j, 4) == 3 { fig-stroke } else { sh })
    } else if y < 580 {
      cetz.draw.line(P(295, y), P(295 + (580 - y) / 0.377, y), stroke: sh)
    }
  }
  cetz.draw.line(P(295, 45), P(295, 580), stroke: (paint: fig-ink, thickness: 1.8pt))
  cetz.draw.line(P(295, 580), P(515, 497), stroke: (paint: fig-ink, thickness: 1.8pt))
  cetz.draw.hobby(..cpts.map(((y, x)) => P(x, y)), stroke: (paint: fig-ink, thickness: 1.8pt))
  // 标注
  lab(P(270, 118), [$V$]); lab(P(508, 522), [$r$]); lab(P(180, 583), [$q_1$])
  cetz.draw.bezier(P(205, 590), P(290, 580), P(235, 590), P(265, 585), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(285, 38), P(325, 40), P(285, 20), P(325, 20), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(388, 548), P(432, 598), P(425, 552), P(440, 575), stroke: fig-stroke, mark: (end: ">"))
})

// 28-14：三维势能"山"，峰高代表电势（p.521 左栏中部）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-14() = fig-canvas(100, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (490 - y) / 6)
  let wh = rgb("#FFFFFF")
  // 底面板（下层灰板）
  cetz.draw.line(P(25, 455), P(580, 455), P(575, 478), P(30, 478), stroke: fig-stroke, fill: shade, close: true)
  // 曲面基座
  cetz.draw.line(P(130, 285), P(190, 280), P(410, 280), P(470, 285), P(588, 438), P(300, 468), P(10, 445), P(130, 285), stroke: fig-stroke, fill: wh, close: true)
  // 同心环（前半）
  // 三环（中心 y、半轴）按扫描图重量：环 1 在漏斗颈下，环 2 在底部拐点，环 3 在外圈
  for (cy, rx, ry) in ((267, 84, 21), (320, 142, 47), (347, 207, 76)) {
    let pts = ()
    for i in range(0, 41) {
      let a = 180deg + i * 180deg / 40
      pts.push(P(296 + rx * calc.cos(a), cy - ry * calc.sin(a)))
    }
    cetz.draw.line(..pts, stroke: fig-stroke)
  }
  // 子午线
  for (x0, y0, x1, y1) in ((265, 150, 170, 440), (255, 200, 60, 395), (240, 230, 20, 415), (298, 370, 300, 466), (335, 150, 420, 440), (345, 200, 540, 400), (365, 230, 580, 420)) {
    cetz.draw.line(P(x0, y0), P(x1, y1), stroke: fig-thin-stroke)
  }
  // 漏斗轮廓
  cetz.draw.line(P(272, 75), P(264, 130), P(250, 190), P(225, 240), P(190, 276), P(150, 300), stroke: fig-stroke)
  cetz.draw.line(P(325, 75), P(334, 130), P(347, 190), P(372, 240), P(405, 276), P(447, 300), stroke: fig-stroke)
  ell(298 / 6, (490 - 75) / 6, 27 / 6, 9 / 6)
  // 竖轴与顶端短划
  dsh(P(298, 0), P(298, 75))
  for xx in (272, 283, 313, 325) { cetz.draw.line(P(xx, 45), P(xx, 70), stroke: fig-thin-stroke) }
  // 水平虚线与 q1
  dsh(P(135, 305), P(470, 305))
  cetz.draw.circle(P(278, 366), radius: 0.35, fill: fig-ink, stroke: none)
  lab(P(222, 385), [$q_1$])
  cetz.draw.bezier(P(240, 375), P(272, 366), P(250, 372), P(262, 366), stroke: fig-thin-stroke)
})

// 28-16：用相同电流表与电阻线圈标定 2 安培（p.525 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-16() = fig-canvas(107, 92, width: 76%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (570 - y) / 6)
  let wh = rgb("#FFFFFF")
  let thick = (paint: fig-ink, thickness: 2.2pt)
  cetz.draw.rect(P(15, 2), P(640, 548), stroke: fig-stroke, fill: none)
  // 三只电流表
  for (cx, cy, r) in ((172, 130, 32), (322, 88, 33), (322, 185, 33)) {
    cetz.draw.circle(P(cx, cy), radius: r / 6, stroke: fig-stroke, fill: wh)
  }
  // 并联部分（粗线）
  cetz.draw.line(P(289, 88), P(255, 88), P(255, 185), P(289, 185), stroke: thick)
  cetz.draw.line(P(355, 88), P(392, 88), P(392, 185), P(355, 185), stroke: thick)
  cetz.draw.circle(P(255, 130), radius: 0.5, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(392, 130), radius: 0.5, fill: fig-ink, stroke: none)
  // 外导线
  cetz.draw.line(P(140, 130), P(70, 130), P(70, 385), P(210, 385), stroke: thick)
  cetz.draw.line(P(204, 130), P(255, 130), stroke: thick)
  cetz.draw.line(P(392, 130), P(548, 130), P(548, 270), P(350, 270), P(350, 335), stroke: thick, mark: (end: ">"))
  // 电阻线圈
  cetz.draw.line(P(210, 345), P(210, 400), stroke: fig-stroke)
  cetz.draw.line(P(430, 345), P(430, 400), stroke: fig-stroke)
  zigzag(215 / 6, 428 / 6, (570 - 352) / 6, amp: 0.9, teeth: 15)
  cetz.draw.circle(P(210, 385), radius: 0.5, fill: fig-ink, stroke: none)
  cetz.draw.line(P(210, 400), P(210, 410), P(275, 410), P(275, 428), stroke: fig-stroke)
  cetz.draw.line(P(430, 400), P(430, 410), P(365, 410), P(365, 428), stroke: fig-stroke)
  // 电池
  cetz.draw.rect(P(235, 435), P(385, 527), stroke: fig-stroke, fill: wh)
  cetz.draw.line(P(385, 435), P(398, 428), P(398, 520), P(385, 527), stroke: fig-stroke)
  cetz.draw.line(P(235, 435), P(250, 428), P(398, 428), stroke: fig-stroke)
  cetz.draw.circle(P(270, 421), radius: 0.7, fill: wh, stroke: fig-stroke)
  cetz.draw.circle(P(362, 421), radius: 0.7, fill: wh, stroke: fig-stroke)
  // 标注
  lab(P(190, 42), [*identical*]); lab(P(190, 70), [*wires*])
  lab(P(485, 42), [*identical*]); lab(P(470, 70), [*wires*])
  cetz.draw.bezier(P(212, 75), P(247, 108), P(222, 90), P(232, 100), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(212, 75), P(247, 155), P(240, 100), P(244, 135), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(435, 75), P(407, 108), P(425, 90), P(415, 100), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(435, 75), P(407, 155), P(400, 100), P(405, 135), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(125, 225), [*current*]); lab(P(125, 250), [*meters*])
  cetz.draw.bezier(P(172, 232), P(172, 165), P(182, 215), P(176, 190), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(172, 232), P(300, 110), P(215, 245), P(300, 200), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.bezier(P(172, 232), P(292, 210), P(210, 245), P(265, 235), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(527, 325), [*uniform*]); lab(P(527, 353), [*coil of*]); lab(P(527, 381), [*resistance*]); lab(P(527, 407), [*wire*])
  cetz.draw.bezier(P(475, 322), P(390, 345), P(450, 312), P(410, 325), stroke: fig-thin-stroke, mark: (end: ">"))
})

// 28-17：三块金属板与两只电池，电子加速（p.526 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-17() = fig-canvas(98, 94, width: 76%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 55) / 6.5, (610 - y) / 6.5)
  let thick = (paint: fig-ink, thickness: 2.4pt)
  let wh = rgb("#FFFFFF")
  cetz.draw.rect(P(60, 2), P(695, 605), stroke: fig-stroke, fill: none)
  // 三块板
  cetz.draw.line(P(206, 65), P(206, 255), stroke: thick)
  cetz.draw.line(P(206, 300), P(206, 455), stroke: thick)
  cetz.draw.line(P(435, 65), P(435, 255), stroke: thick)
  cetz.draw.line(P(435, 298), P(435, 430), stroke: thick)
  cetz.draw.line(P(552, 65), P(552, 445), stroke: thick)
  lab(P(232, 100), [*A*]); lab(P(415, 100), [*B*]); lab(P(575, 100), [*C*])
  // 尺寸线
  cetz.draw.line(P(206, 35), P(206, 55), stroke: fig-thin-stroke)
  cetz.draw.line(P(435, 35), P(435, 55), stroke: fig-thin-stroke)
  cetz.draw.line(P(552, 35), P(552, 55), stroke: fig-thin-stroke)
  cetz.draw.line(P(208, 45), P(272, 45), stroke: fig-thin-stroke, mark: (start: ">"))
  cetz.draw.line(P(372, 45), P(433, 45), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(322, 43), [*1.0 cm*])
  lab(P(493, 43), [*0.5 cm*])
  cetz.draw.line(P(554, 42), P(648, 42), stroke: fig-thin-stroke, mark: (start: ">"))
  // 灯丝 F
  cetz.draw.line(P(125, 490), P(125, 258), P(195, 258), P(206, 275), P(195, 293), P(165, 293), P(165, 490), stroke: fig-stroke)
  lab(P(180, 277), [*F*])
  // 电池盒
  cetz.draw.rect(P(110, 492), P(190, 590), stroke: fig-stroke, fill: none)
  cetz.draw.rect(P(255, 490), P(395, 590), stroke: fig-stroke, fill: none)
  cetz.draw.rect(P(470, 490), P(670, 590), stroke: fig-stroke, fill: none)
  lab(P(325, 540), [*100 volts*]); lab(P(570, 540), [*200 volts*])
  lab(P(100, 475), [$+$]); lab(P(180, 475), [$minus$])
  lab(P(290, 475), [$minus$]); lab(P(358, 475), [$+$])
  lab(P(495, 473), [$+$]); lab(P(620, 473), [$minus$])
  // 连线
  cetz.draw.line(P(165, 433), P(240, 433), stroke: fig-stroke)
  cetz.draw.bezier(P(206, 433), P(280, 478), P(250, 433), P(265, 440), stroke: fig-stroke)
  cetz.draw.bezier(P(375, 478), P(435, 430), P(385, 445), P(410, 430), stroke: fig-stroke)
  cetz.draw.bezier(P(435, 430), P(475, 478), P(465, 432), P(472, 450), stroke: fig-stroke)
  cetz.draw.bezier(P(552, 433), P(648, 478), P(610, 433), P(645, 445), stroke: fig-stroke)
  for (x, y) in ((280, 478), (375, 478), (475, 478), (648, 478)) {
    cetz.draw.circle(P(x, y), radius: 0.35, fill: fig-ink, stroke: none)
  }
})

// 28-18：绝缘底座上两平行板，弹簧连接，B 板可自由移动（p.527 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-28-18() = fig-canvas(93, 55, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 92) / 7, (412 - y) / 7)
  let thick = (paint: fig-ink, thickness: 2.4pt)
  cetz.draw.rect(P(92, 28), P(745, 412), stroke: fig-stroke, fill: none)
  cetz.draw.line(P(92, 358), P(745, 358), stroke: thick)
  // 板与两块垫板（带支脚）
  cetz.draw.line(P(368, 68), P(368, 315), stroke: thick)
  cetz.draw.line(P(452, 68), P(452, 315), stroke: thick)
  cetz.draw.rect(P(158, 300), P(368, 318), stroke: fig-stroke, fill: none)
  cetz.draw.rect(P(455, 300), P(668, 318), stroke: fig-stroke, fill: none)
  cetz.draw.line(P(210, 318), P(210, 358), stroke: fig-stroke)
  cetz.draw.line(P(308, 318), P(308, 358), stroke: fig-stroke)
  cetz.draw.line(P(498, 318), P(498, 358), stroke: fig-stroke)
  cetz.draw.line(P(655, 318), P(655, 358), stroke: fig-stroke)
  // 冰块（右垫板上）
  cetz.draw.rect(P(545, 222), P(604, 300), stroke: fig-stroke, fill: none)
  lab(P(338, 90), [*A*]); lab(P(475, 90), [*B*])
  // 弹簧（四圈）
  for k in range(4) {
    let cx = 382 + k * 20
    cetz.draw.arc(P(cx, 178), radius: 1.5, start: 0deg, stop: 360deg, stroke: fig-stroke)
  }
  cetz.draw.line(P(368, 178), P(372, 178), stroke: fig-stroke)
  cetz.draw.line(P(448, 178), P(452, 178), stroke: fig-stroke)
})
