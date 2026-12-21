// 第 16 章插图（CeTZ 重绘）：16-1、16-2、16-3、16-4、16-5、16-7、16-8、16-12、16-15、16-18、16-21、16-23、16-25
// 坐标均取自扫描页上量得的像素位置（再按比例换算），形状为近似重绘，文字标注译为中文。
#import "@preview/cetz:0.4.2": canvas, draw

#let _bg = luma(218)
#let _ar = (end: ">", fill: black, scale: 0.55)
#let _t(s, body) = text(size: s, body)

// 图 16-1：水波示意
#let fig-16-1() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 757) * s, -(y - 1365) * s)
  let wy(x) = 1516 - 19 * calc.cos((x - 965) / 220 * 2 * calc.pi)
  let xs = range(757, 1227, step: 6) + (1226,)
  let pts = xs.map(x => p(x, wy(x)))
  line(p(757, 1365), p(1226, 1365), p(1226, 1607), p(757, 1607), close: true, fill: white, stroke: none)
  line(..pts, p(1226, 1607), p(757, 1607), close: true, fill: luma(215), stroke: none)
  line(..pts, stroke: 1pt)
  rect(p(757, 1365), p(1226, 1607), stroke: 0.8pt)
  content(p(1080, 1445), _t(8pt, [波峰]))
  line(p(1048, 1447), p(988, 1492), mark: _ar, stroke: 0.5pt)
  line(p(1112, 1447), p(1182, 1492), mark: _ar, stroke: 0.5pt)
  content(p(978, 1565), _t(8pt, [波谷]))
  line(p(940, 1565), p(858, 1540), mark: _ar, stroke: 0.5pt)
  line(p(1018, 1565), p(1075, 1540), mark: _ar, stroke: 0.5pt)
})

// 图 16-2：波纹槽
#let fig-16-2() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 196) * s, -(y - 138) * s)
  rect(p(196, 138), p(668, 908), fill: _bg, stroke: none)
  // 点光源盒
  line(p(405, 295), p(365, 295), p(365, 215), p(520, 215), stroke: 0.8pt)
  line(p(460, 295), p(520, 295), stroke: 0.8pt)
  circle(p(425, 255), radius: 25 * s, fill: white, stroke: 0.8pt)
  rect(p(450, 240), p(515, 270), fill: white, stroke: 0.8pt)
  rect(p(510, 215), p(524, 295), fill: luma(150), stroke: 0.8pt)
  content(p(295, 250), _t(7.5pt, [屏蔽的点\ 光源]))
  // 槽
  rect(p(228, 525), p(258, 585), fill: luma(150), stroke: 0.8pt)
  rect(p(612, 525), p(645, 585), fill: luma(150), stroke: 0.8pt)
  line(p(258, 575), p(612, 575), stroke: 1.4pt)
  line(p(258, 566), p(612, 566), stroke: 0.6pt)
  let wpts = range(258, 613, step: 4).map(x => p(x, 545 + 7 * calc.sin((x - 258) / 36 * 2 * calc.pi)))
  line(..wpts, stroke: 0.8pt)
  content(p(362, 495), _t(7.5pt, [水]))
  line(p(385, 498), p(450, 535), mark: _ar, stroke: 0.5pt)
  content(p(513, 607), _t(7.5pt, [玻璃底]))
  line(p(465, 603), p(420, 568), mark: _ar, stroke: 0.5pt)
  // 屏
  line(p(235, 833), p(633, 833), stroke: 1.4pt)
  content(p(350, 793), _t(7.5pt, [白纸屏]))
  line(p(430, 797), p(485, 830), mark: _ar, stroke: 0.5pt)
})

// 图 16-3：直脉冲
#let fig-16-3() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 760) * s, -(y - 614) * s)
  rect(p(760, 614), p(1233, 813), fill: _bg, stroke: none)
  content(p(873, 662), _t(7.5pt, text(fill: black)[后来的同一脉冲]))
  line(p(795, 680), p(1197, 680), stroke: (paint: white, thickness: 1pt, dash: "dashed"))
  line(p(795, 765), p(1197, 765), stroke: (paint: white, thickness: 2pt))
  line(p(1000, 765), p(1000, 695), mark: (end: ">", fill: black, scale: 0.8), stroke: 1.2pt)
  content(p(858, 779), _t(7.5pt, [直脉冲]))
})

// 图 16-4：扩展的圆脉冲
#let fig-16-4() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 765) * s, -(y - 942) * s)
  rect(p(765, 942), p(1232, 1477), fill: _bg, stroke: none)
  circle(p(1000, 1205), radius: 112 * s, stroke: (paint: white, thickness: 1.6pt))
  circle(p(1000, 1205), radius: 187 * s, stroke: (paint: white, thickness: 0.6pt, dash: "dashed"))
  for k in range(8) {
    let a = k * 45deg
    let c = calc.cos(a)
    let sn = calc.sin(a)
    line(p(1000 + 112 * c, 1205 - 112 * sn), p(1000 + 187 * c, 1205 - 187 * sn), mark: _ar, stroke: 0.8pt)
  }
  content(p(1008, 1250), _t(7.5pt, [圆脉冲]))
  line(p(1060, 1243), p(1100, 1237), mark: _ar, stroke: 0.5pt)
  content(p(1100, 1407), _t(7.5pt, [后来的同一脉冲]))
  line(p(1085, 1390), p(1090, 1362), mark: _ar, stroke: 0.5pt)
})

// 图 16-5：圆脉冲上的一小段
#let fig-16-5() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 195) * s, -(y - 140) * s)
  rect(p(195, 140), p(668, 515), fill: _bg, stroke: none)
  circle(p(375, 330), radius: 173 * s, stroke: (paint: white, thickness: 0.7pt))
  // 小段（加粗）
  arc(anchor: "origin", p(375, 330), start: -10deg, stop: 10deg, radius: 173 * s, stroke: (paint: white, thickness: 3pt))
  line(p(550, 162), p(550, 440), stroke: 1pt)
  line(p(375, 336), p(662, 336), mark: _ar, stroke: 1.2pt)
  content(p(597, 172), _t(7.5pt, [切线]))
  line(p(570, 190), p(555, 215), mark: _ar, stroke: 0.5pt)
  content(p(500, 303), _t(7.5pt, [小段]))
  line(p(520, 315), p(545, 327), mark: _ar, stroke: 0.5pt)
  content(p(612, 405), _t(7.5pt, align(left)[小段的\ 传播方向]))
  line(p(610, 372), p(600, 345), mark: _ar, stroke: 0.5pt)
})

// 图 16-7：直脉冲入射于障板（证明 i = i'）
#let fig-16-7() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 80
  let p(x, y) = (x * s, -y * s)
  rect(p(0, 0), p(640, 480), fill: _bg, stroke: none)
  // 障板（粗黑线）
  line(p(15, 318), p(550, 60), stroke: (thickness: 14pt, cap: "butt"))
  // 入射脉冲
  line(p(240, 220), p(525, 220), stroke: (paint: white, thickness: 2pt))
  line(p(432, 216), p(432, 165), mark: (end: ">", fill: black, scale: 0.8), stroke: 1.2pt)
  content(p(517, 163), _t(8pt, [入射脉冲]))
  // 反射脉冲
  line(p(240, 228), p(125, 390), stroke: (paint: white, thickness: 2pt))
  line(p(175, 322), p(215, 352), mark: (end: ">", fill: black, scale: 0.8), stroke: 1.2pt)
  // 竖线与斜线
  line(p(245, 230), p(245, 445), stroke: 0.8pt)
  line(p(245, 232), p(322, 383), stroke: 0.8pt)
  arc(anchor: "origin", p(245, 232), start: -90deg, stop: -63deg, radius: 96 * s, stroke: 0.5pt, mark: (symbol: ">", fill: black, scale: 0.4))
  content(p(272, 349), _t(8pt, $i$))
  arc(anchor: "origin", p(245, 232), start: -63deg, stop: 0deg, radius: 113 * s, stroke: 0.5pt)
  content(p(338, 284), _t(8pt, $a$))
  // i' 与 r'
  line(p(345, 172), p(357, 215), mark: _ar, stroke: 0.5pt)
  content(p(376, 184), _t(8pt, $i'$))
  line(p(160, 262), p(190, 292), mark: _ar, stroke: 0.5pt)
  content(p(150, 296), _t(8pt, $r'$))
  content(p(78, 163), _t(8pt, [障板]))
  line(p(88, 175), p(100, 262), mark: _ar, stroke: 0.5pt)
  content(p(115, 437), _t(8pt, [反射脉冲]))
  line(p(170, 420), p(172, 340), mark: _ar, stroke: 0.5pt)
  content(p(520, 355), _t(8pt, $a + i = 90°$))
  content(p(520, 382), _t(8pt, $a + i' = 90°$))
  content(p(520, 410), _t(8pt, $therefore i = i'$))
})

// 图 16-8：直波在直障板上的反射
#let fig-16-8() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 80
  let p(x, y) = (x * s, -y * s)
  rect(p(0, 0), p(640, 540), fill: _bg, stroke: none)
  line(p(45, 275), p(525, 40), stroke: (thickness: 20pt, cap: "butt"))
  // 入射（虚线）与反射（虚线）
  line(p(265, 510), p(290, 175), stroke: (thickness: 1.4pt, dash: "dashed"))
  line(p(272, 450), p(274, 395), mark: (end: ">", fill: black, scale: 0.8), stroke: 1.4pt)
  line(p(290, 175), p(425, 455), stroke: 0.7pt)
  line(p(290, 175), p(475, 300), stroke: (thickness: 1.4pt, dash: "dashed"), mark: (end: ">", fill: black, scale: 0.8))
  // 脉冲（白条）
  line(p(200, 413), p(330, 427), stroke: (paint: white, thickness: 3pt))
  line(p(412, 320), p(480, 235), stroke: (paint: white, thickness: 3pt))
  // 角度弧
  arc(anchor: "origin", p(290, 175), start: -94deg, stop: -64deg, radius: 100 * s, stroke: 0.5pt, mark: (symbol: ">", fill: black, scale: 0.4))
  arc(anchor: "origin", p(290, 175), start: -64deg, stop: -35deg, radius: 100 * s, stroke: 0.5pt, mark: (symbol: ">", fill: black, scale: 0.4))
  content(p(315, 295), _t(8pt, $i$))
  content(p(368, 270), _t(8pt, $r$))
  content(p(522, 130), _t(8pt, [障板]))
  line(p(490, 128), p(430, 108), mark: _ar, stroke: 0.5pt)
  content(p(525, 343), _t(8pt, [反射脉冲]))
  content(p(525, 373), _t(8pt, [（后来）]))
  content(p(180, 450), _t(8pt, [入射脉冲]))
  content(p(455, 465), _t(8pt, [障板的法线]))
})

// 图 16-12：频闪观测所见的波峰
#let fig-16-12() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 80
  let p(x, y) = (x * s, -y * s)
  rect(p(0, 0), p(640, 640), fill: _bg, stroke: none)
  rect(p(430, 0), p(640, 640), fill: luma(232), stroke: none)
  let w = (stroke: (paint: white, thickness: 1.6pt))
  let d = (stroke: (thickness: 0.9pt, dash: "dashed"))
  for k in range(7) {
    let x = 95 + 72.5 * k
    line(p(x, 30), p(x, 115), ..w)
    line(p(x + 2, 122), p(x + 20, 168), ..d)
    line(p(x + 23, 178), p(x + 23, 260), ..w)
    line(p(x, 350), p(x, 435), ..w)
    line(p(x + 3, 440), p(x + 68, 495), ..d)
    line(p(x + 72, 497), p(x + 72, 585), ..w)
  }
  content(p(70, 72), _t(8pt, [*A*]))
  content(p(80, 212), _t(8pt, [*B*]))
  content(p(68, 395), _t(8pt, [*A*]))
  content(p(82, 535), _t(8pt, [*B'*]))
  line(p(262, 76), p(240, 76), mark: _ar, stroke: 0.6pt)
  line(p(285, 76), p(309, 76), mark: _ar, stroke: 0.6pt)
  content(p(274, 76), _t(9pt, $lambda$))
})

// 图 16-15：折射时相邻两个波前的几何关系
#let fig-16-15() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 70
  let p(x, y) = (x * s, -y * s)
  line(p(85, 355), p(440, 35), stroke: 1.4pt)
  content(p(172, 308), _t(8pt, [*A*]))
  content(p(268, 160), _t(8pt, [*B*]))
  line(p(148, 220), p(148, 290), stroke: (thickness: 0.8pt, dash: "dashed"))
  content(p(128, 258), _t(8pt, $lambda_2$))
  line(p(282, 182), p(282, 285), stroke: (thickness: 0.8pt, dash: "dashed"))
  content(p(322, 238), _t(8pt, $lambda_1$))
  arc(anchor: "origin", p(172, 286), start: 0deg, stop: 42deg, radius: 40 * s, stroke: 0.5pt)
  content(p(220, 258), _t(8pt, $i$))
  arc(anchor: "origin", p(278, 178), start: 180deg, stop: 222deg, radius: 40 * s, stroke: 0.5pt)
  content(p(230, 205), _t(8pt, $r$))
  content(p(95, 200), angle: 20deg, _t(8pt, [波峰]))
  bezier(p(66, 238), p(74, 262), p(64, 250), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.6pt)
  line(p(48, 300), p(50, 270), mark: _ar, stroke: 0.6pt)
  line(p(70, 268), p(70, 305), mark: _ar, stroke: 0.6pt)
  line(p(470, 285), p(470, 245), mark: (end: ">", fill: black, scale: 0.8), stroke: 1.2pt)
  content(p(327, 357), _t(8.5pt, $ (sin i) / (sin r) = lambda_1 / lambda_2 = #[常数] $))
})

// 图 16-18：波纹槽装置（用于图 16-19 的实验）
#let fig-16-18() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 190) * s, -(y - 140) * s)
  rect(p(190, 140), p(665, 617), fill: _bg, stroke: 0.9pt)
  line(p(190, 373), p(405, 373), stroke: 1.6pt)
  line(p(450, 373), p(665, 373), stroke: 1.6pt)
  content(p(298, 390), _t(8pt, [障板]))
  content(p(550, 390), _t(8pt, [障板]))
  line(p(252, 554), p(600, 554), stroke: 2.4pt)
  content(p(425, 538), _t(8pt, [直波发生器]))
})

// 图 16-21：习题 3 用图
#let fig-16-21() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 735) * s, -(y - 957) * s)
  let o = (972, 1225)
  let q(r, a) = p(972 + r * calc.cos(a), 1225 - r * calc.sin(a))
  rect(p(735, 957), p(1210, 1243), fill: white, stroke: 0.8pt)
  rect(p(735, 1225), p(1210, 1243), fill: black, stroke: none)
  line(p(972, 980), p(972, 1225), stroke: 0.6pt)
  line(p(888, 987), p(972, 1225), stroke: 2.2pt)
  line(p(1058, 987), p(972, 1225), stroke: 2.2pt)
  line(p(735, 1138), p(972, 1225), stroke: 0.6pt)
  line(p(1210, 1138), p(972, 1225), stroke: 0.6pt)
  line(p(905, 1022), p(942, 1010), mark: _ar, stroke: 0.9pt)
  line(p(1075, 1028), p(1117, 1043), mark: _ar, stroke: 0.9pt)
  content(p(912, 993), _t(8pt, [(1)]))
  content(p(1090, 993), _t(8pt, [(2)]))
  arc(anchor: "origin", p(972, 1225), start: 90deg, stop: 110deg, radius: 165 * s, stroke: 0.5pt)
  arc(anchor: "origin", p(972, 1225), start: 70deg, stop: 90deg, radius: 165 * s, stroke: 0.5pt)
  arc(anchor: "origin", p(972, 1225), start: 110deg, stop: 160deg, radius: 108 * s, stroke: 0.5pt)
  arc(anchor: "origin", p(972, 1225), start: 20deg, stop: 70deg, radius: 108 * s, stroke: 0.5pt)
  arc(anchor: "origin", p(972, 1225), start: 160deg, stop: 180deg, radius: 125 * s, stroke: 0.5pt)
  arc(anchor: "origin", p(972, 1225), start: 0deg, stop: 20deg, radius: 125 * s, stroke: 0.5pt)
  content(p(947, 1072), _t(7.5pt, [20°]))
  content(p(998, 1072), _t(7.5pt, [20°]))
  content(p(880, 1130), _t(7.5pt, [50°]))
  content(p(1062, 1130), _t(7.5pt, [50°]))
  content(p(858, 1208), _t(7.5pt, [20°]))
  content(p(1078, 1208), _t(7.5pt, [20°]))
  content(p(1168, 1234), text(size: 7.5pt, fill: white)[障板])
})

// 图 16-23：直脉冲趋近直角障板（习题 9）
#let fig-16-23() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 200) * s, -(y - 1168) * s)
  rect(p(200, 1168), p(665, 1465), fill: white, stroke: 0.8pt)
  line(p(232, 1410), p(432, 1205), p(635, 1412), stroke: (thickness: 9pt, cap: "round", join: "miter"))
  line(p(432, 1222), p(432, 1372), stroke: (thickness: 0.8pt, dash: "dashed"))
  arc(anchor: "origin", p(432, 1205), start: -90deg, stop: -45deg, radius: 70 * s, stroke: 0.5pt)
  content(p(463, 1290), _t(7.5pt, [45°]))
  line(p(372, 1405), p(495, 1405), stroke: 1.6pt)
  line(p(432, 1405), p(432, 1368), mark: (end: ">", fill: black, scale: 0.8), stroke: 1.2pt)
  content(p(237, 1442), _t(8pt, [障板]))
})

// 图 16-25：波纹槽装置（习题 25）
#let fig-16-25() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 60
  let p(x, y) = ((x - 792) * s, -(y - 957) * s)
  rect(p(792, 957), p(1258, 1418), fill: white, stroke: 0.8pt)
  line(p(792, 1150), p(942, 1150), stroke: 1.6pt)
  line(p(1102, 1150), p(1258, 1150), stroke: 1.6pt)
  circle(p(1022, 1152), radius: (80 * s, 38 * s), stroke: 0.8pt, fill: white)
  circle(p(1028, 1236), radius: 2.5 * s, fill: black, stroke: none)
  content(p(1015, 1037), _t(8pt, [（深）]))
  content(p(1022, 1157), _t(8pt, [（浅）]))
  content(p(1015, 1282), _t(8pt, [（深）]))
  content(p(858, 1172), _t(8pt, [障板]))
  content(p(1195, 1172), _t(8pt, [障板]))
  line(p(848, 1381), p(1185, 1381), stroke: 2.4pt)
  content(p(1017, 1362), _t(8pt, [直波发生器]))
})
