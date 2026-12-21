// 第 9 章 CeTZ 矢量重绘。坐标均在原书扫描页（150 dpi）上量得，px 换算成 cm 后绘制。
// 示意性图：位置、比例按页面图量取；图中文字为真文字（中文标注，字母/符号照原书）。
#import "@preview/cetz:0.4.2": canvas, draw

#let lw = 0.7pt
#let fs = 8.5pt

// ---------- 图 9-2：房间里的一小立方体空间与一个氧分子 ----------
#let fig-9-2() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = ((x - 800) * 0.011, -(y - 900) * 0.011)
  set-style(stroke: lw)
  // 立方体（A,B,C,D 为顶面四点）
  let A = q(805, 980); let B = q(970, 943); let C = q(1093, 993); let D = q(922, 1013)
  let A2 = q(805, 1160); let D2 = q(922, 1235); let C2 = q(1090, 1183); let B2 = q(968, 1112)
  line(A, B, C, D, close: true)
  line(A, A2, D2, C2, C)
  line(D, D2)
  line(B, B2, stroke: (dash: "dotted", paint: black, thickness: lw))
  line(A2, B2, C2, stroke: (dash: "dotted", paint: black, thickness: lw))
  // 立方体里的 3 个氧分子
  for p in ((888, 977), (1012, 1042), (938, 1155)) {
    let c = q(..p)
    circle((c.at(0) - 0.05, c.at(1)), radius: 0.07, stroke: 0.5pt)
    circle((c.at(0) + 0.05, c.at(1)), radius: 0.07, stroke: 0.5pt)
  }
  // 边长标注
  line(q(925, 1275), q(1090, 1215), mark: (start: ">", end: ">", fill: black, scale: 0.5))
  content(q(1010, 1300), text(size: fs)[$5 times 10^(-9)$ m], anchor: "north")
  // 放大的一个分子
  let m = q(1165, 1088)
  circle((m.at(0) - 0.15, m.at(1)), radius: 0.2, stroke: 0.6pt, fill: luma(235))
  circle((m.at(0) + 0.15, m.at(1)), radius: 0.2, stroke: 0.6pt, fill: luma(235))
  line(q(1140, 1130), q(1190, 1130), mark: (start: ">", end: ">", fill: black, scale: 0.4))
  content(q(1158, 1190), text(size: fs)[$2.4 times 10^(-10)$ m], anchor: "north")
})

// ---------- 图 9-3：容器中分子的连续运动 ----------
#let fig-9-3() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = ((x - 733) * 0.0105, -(y - 1003) * 0.0105)
  set-style(stroke: lw)
  rect(q(733, 1003), q(1210, 1405))
  rect(q(745, 1015), q(1198, 1393))
  let dash = (dash: "dashed", paint: black, thickness: 0.6pt)
  let seg(a, b, arrow: false) = {
    if arrow { line(q(..a), q(..b), stroke: dash, mark: (end: ">", fill: black, scale: 0.5)) }
    else { line(q(..a), q(..b), stroke: dash) }
  }
  // 各分子的轨迹（据原图量取，示意）
  seg((750, 1053), (785, 1090), arrow: true)
  seg((750, 1053), (790, 1015))
  seg((790, 1015), (850, 1055), arrow: true)
  seg((830, 1108), (895, 1074), arrow: true)
  seg((968, 1018), (987, 1085), arrow: true)
  seg((968, 1018), (955, 1080))
  seg((1075, 1050), (1198, 1072), arrow: true)
  seg((1198, 1072), (1088, 1104), arrow: true)
  seg((1043, 1110), (1126, 1173), arrow: true)
  seg((985, 1248), (1060, 1166), arrow: true)
  seg((765, 1128), (750, 1180))
  seg((750, 1180), (785, 1212), arrow: true)
  seg((880, 1143), (925, 1200), arrow: true)
  seg((935, 1150), (910, 1195))
  seg((910, 1192), (880, 1247), arrow: true)
  seg((910, 1192), (938, 1247), arrow: true)
  seg((1090, 1283), (1132, 1226), arrow: true)
  seg((1090, 1283), (1148, 1336), arrow: true)
  seg((1075, 1330), (1090, 1283), arrow: true)
  seg((1018, 1303), (1090, 1283), arrow: true)
  seg((968, 1390), (980, 1290), arrow: true)
  seg((797, 1273), (880, 1312), arrow: true)
  seg((758, 1375), (820, 1390))
  seg((820, 1390), (888, 1354), arrow: true)
  for p in ((785, 1092), (895, 1074), (987, 1085), (1088, 1104), (1126, 1173), (1060, 1166),
            (785, 1212), (880, 1247), (938, 1247), (1132, 1226), (980, 1290), (1148, 1336),
            (880, 1312), (888, 1354)) {
    circle(q(..p), radius: 0.075, fill: black, stroke: none)
  }
})

// ---------- 图 9-5、9-6：研究气体压强的装置 ----------
// dy：整幅图在页面上的纵向偏移（9-6 比 9-5 低 575 px）；lvl：左管水银面的页面 y 坐标；
// rl：右侧容器内水银面的页面 y 坐标；open：阀门是否打开
#let _u-tube(dy, lvl, rl, open, labels) = canvas(length: 1cm, {
  import draw: *
  let oy = 150 + dy
  let q(x, y) = ((x - 800) * 0.0105, -(y - oy) * 0.0105)
  let yy(y) = y + dy
  set-style(stroke: lw)
  let wl = 818; let wi = 832; let ri = 988; let ro = 1003   // 左管外/内壁、右管内/外壁
  let cx = 910; let cy = yy(418)
  // 水银（粗黑线）：左管、U 形底、右臂、右侧容器底部
  let hg = 0.14
  line(q(825, lvl), q(825, cy), stroke: (paint: black, thickness: hg * 1cm, cap: "butt"))
  arc(q(910, cy), start: 180deg, stop: 360deg, radius: 0.8925, stroke: (paint: black, thickness: hg * 1cm, cap: "butt"),
    anchor: "origin")
  line(q(995, cy), q(995, yy(378)), stroke: (paint: black, thickness: hg * 1cm, cap: "butt"))
  rect(q(903, rl), q(1078, yy(378)), fill: black, stroke: none)
  // 管壁
  line(q(wl, yy(158)), q(wl, cy))
  line(q(wi, yy(158)), q(wi, cy))
  line(q(wl, yy(158)), q(wi, yy(158)))
  arc(q(910, cy), start: 180deg, stop: 360deg, radius: 0.966, anchor: "origin")
  arc(q(910, cy), start: 180deg, stop: 360deg, radius: 0.819, anchor: "origin")
  line(q(ro, cy), q(ro, yy(378)))
  line(q(ri, cy), q(ri, yy(378)))
  // 右侧气体容器（双线）
  rect(q(895, yy(318)), q(1085, yy(378)))
  rect(q(903, yy(326)), q(1078, yy(370)), stroke: 0.4pt)
  // 阀门
  line(q(1085, yy(335)), q(1115, yy(335)))
  line(q(1085, yy(350)), q(1115, yy(350)))
  rect(q(1115, yy(325)), q(1128, yy(360)), fill: black)
  rect(q(1096, yy(306)), q(1122, yy(318)), fill: black)
  content(q(975, yy(342)), text(size: fs)[$V_0$])
  content(q(1018, yy(418)), text(size: fs)[水银], anchor: "west")
  line(q(1010, yy(418)), q(1000, yy(408)))
  content(q(1135, yy(311)), text(size: fs)[#labels.valve], anchor: "west")
  if not open {
    // 额外高度：箭头 + 引线
    line(q(855, yy(311)), q(855, yy(360)), mark: (start: "|", end: "|", scale: 0.5))
    line(q(865, yy(325)), q(918, yy(272)))
    content(q(930, yy(262)), text(size: fs)[额外高度], anchor: "west")
  }
})

#let fig-9-5() = _u-tube(0, 360, 355, true, (valve: [阀门打开]))
#let fig-9-6() = _u-tube(575, 878, 932, false, (valve: [阀门关闭]))

// ---------- 图 9-7：额外压强对每立方米分子数 ----------
#let fig-9-7() = canvas(length: 1cm, {
  import draw: *
  set-style(stroke: lw)
  let sx = 1.5   // cm per 1.0×10^25
  let sy = 0.05  // cm per cm Hg
  line((0, 0), (3.3 * sx, 0), mark: (end: ">", fill: black, scale: 0.5))
  line((0, 0), (0, 82 * sy), mark: (end: ">", fill: black, scale: 0.5))
  for i in range(0, 4) {
    line((i * sx, 0), (i * sx, -0.08))
    content((i * sx, -0.3), text(size: fs)[#("0", "1.0", "2.0", "3.0").at(i)], anchor: "north")
  }
  content((3.0 * sx + 0.55, -0.3), text(size: fs)[$times 10^(25)$], anchor: "north-west")
  for p in (0, 20, 40, 60, 80) {
    line((0, p * sy), (-0.08, p * sy))
    content((-0.15, p * sy), text(size: fs)[#p], anchor: "east")
  }
  content((-0.95, 40 * sy), angle: 90deg, text(size: fs)[压强（cm 汞柱）])
  content((1.6 * sx, -0.95), text(size: fs)[每立方米的分子数])
  line((0, 0), (2.76 * sx, 77 * sy))
  for (x, y) in ((0.64, 20), (1.34, 39), (2.06, 59), (2.76, 77)) {
    circle((x * sx, y * sy), radius: 0.075, fill: white, stroke: lw)
  }
})

// ---------- 图 9-9：玻意耳定律曲线 ----------
#let fig-9-9() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = ((x - 232) * 0.0105, -(y - 625) * 0.0105)
  // 浅色坐标格
  for i in range(0, 9) {
    line(q(232 + i * 55, 150), q(232 + i * 55, 625), stroke: 0.3pt + luma(200))
  }
  for j in range(0, 9) {
    line(q(232, 625 - j * 55), q(665, 625 - j * 55), stroke: 0.3pt + luma(200))
  }
  set-style(stroke: lw)
  line(q(232, 625), q(665, 625), mark: (end: ">", fill: black, scale: 0.5))
  line(q(232, 625), q(232, 150), mark: (end: ">", fill: black, scale: 0.5))
  for i in range(0, 6) {
    line(q(232 + i * 82.6, 625), q(232 + i * 82.6, 632))
    content(q(232 + i * 82.6, 645), text(size: fs)[#i], anchor: "north")
  }
  content(q(220, 622), text(size: fs)[0], anchor: "east")
  content(q(210, 400), text(size: fs)[$N slash V$], anchor: "east")
  line(q(235, 378), q(645, 258), stroke: 1.6pt)
  content(q(440, 690), text(size: fs)[压在活塞上的质量（书的本数）], anchor: "north")
})

// ---------- 图 9-10：基本温标、开尔文温标与摄氏温标 ----------
#let fig-9-10() = canvas(length: 1cm, {
  import draw: *
  let X(px) = (px - 240) * 0.0125
  let Y(py) = -(py - 178) * 0.0125
  set-style(stroke: lw)
  let ax(y, x1: 1085) = line((X(240), Y(y)), (X(x1), Y(y)))
  // θ 轴（×10^-24 cm 汞柱/(分子/m³)）
  ax(178)
  for i in range(0, 21) {
    let x = 240 + i * 42.2
    line((X(x), Y(178) - 0.05), (X(x), Y(178) + (if calc.rem(i, 2) == 0 { 0.1 } else { 0.05 })))
  }
  for i in range(0, 11) {
    let x = 240 + i * 84.5
    content((X(x), Y(158)), text(size: 7.5pt)[#("0", "0.50", "1.00", "1.50", "2.00", "2.50", "3.00", "3.50", "4.00", "4.50", "5.00").at(i)], anchor: "south")
  }
  // K 轴
  ax(252)
  for k in (0, 50, 100, 150, 200, 250, 300, 350, 400, 450) {
    let x = 240 + k * 1.7355
    line((X(x), Y(252) - 0.05), (X(x), Y(252) + (if calc.rem(k, 100) == 0 or k == 450 { 0.1 } else { 0.05 })))
  }
  for k in (0, 100, 200, 300, 400, 450) {
    content((X(240 + k * 1.7355), Y(237)), text(size: 7.5pt)[#k], anchor: "south")
  }
  // °C 轴
  ax(318)
  for c in (-273, -250, -200, -150, -100, -50, 0, 50, 100, 150, 200) {
    let x = 240 + (c + 273) * 1.7355
    line((X(x), Y(318) - 0.05), (X(x), Y(318) + (if calc.rem(c, 100) == 0 or c == -273 { 0.1 } else { 0.05 })))
  }
  for c in (-273, -200, -100, 0, 100, 200) {
    content((X(240 + (c + 273) * 1.7355), Y(299)), text(size: 7.5pt)[#if c < 0 [#sym.minus#calc.abs(c)] else [#c]], anchor: "south")
  }
  // 物理标度线与物质状态
  ax(367)
  line((X(240), Y(367) - 0.07), (X(240), Y(367) + 0.07))
  // 贯穿的两条竖线：冰熔化、水沸腾
  line((X(712), Y(178)), (X(712), Y(427)))
  line((X(888), Y(178)), (X(888), Y(427)))
  let stations = (
    (245, 213, 278, 427, 477, [氦\ 沸腾]),
    (332, 295, 370, 427, 477, [氧\ 熔化]),
    (395, 378, 452, 427, 477, [氧\ 沸腾]),
    (575, 497, 590, 385, 477, [干冰升华，\ 氨熔化]),
    (655, 600, 680, 427, 477, [氨\ 沸腾]),
    (712, 690, 740, 427, 477, [冰\ 熔化]),
    (822, 760, 845, 427, 477, [钾\ 熔化]),
    (888, 860, 918, 427, 477, [水\ 沸腾]),
    (1038, 1003, 1073, 427, 477, [锂\ 熔化]),
  )
  for (sx, bx0, bx1, by0, by1, txt) in stations {
    circle((X(sx), Y(367)), radius: 0.03, fill: black, stroke: none)
    if sx != 712 and sx != 888 { line((X(sx), Y(367)), (X(sx), Y(by0))) }
    rect((X(bx0), Y(by0)), (X(bx1), Y(by1)), stroke: 0.9pt)
    content(((X(bx0) + X(bx1)) / 2, (Y(by0) + Y(by1)) / 2), text(size: 7pt)[#set par(first-line-indent: 0pt); #txt], anchor: "center")
  }
  // 右侧轴名
  content((X(1100), Y(178)), text(size: 8pt)[$times 10^(-24)$ #h(2pt) $"cm 汞柱" / "分子/m"^3$], anchor: "west")
  content((X(1100), Y(252)), text(size: 8pt)[°K], anchor: "west")
  content((X(1100), Y(318)), text(size: 8pt)[°C], anchor: "west")
  content((X(1100), Y(367)), text(size: 8pt)[物理标度], anchor: "west")
})

// ---------- 图 9-11：测量分子速率 ----------
#let fig-9-11() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = ((x - 738) * 0.0125, -(y - 1145) * 0.0125)
  set-style(stroke: lw)
  // 真空腔轮廓
  line(q(790, 1145), q(1205, 1145), q(1205, 1295), q(790, 1295))
  arc(q(790, 1220), start: 90deg, stop: 270deg, radius: (0.65, 0.94), anchor: "origin")
  // 第 2 缝所在隔板（中间留缝）
  line(q(1000, 1145), q(1000, 1212))
  line(q(1000, 1228), q(1000, 1295))
  // 炉
  rect(q(763, 1200), q(828, 1242), stroke: 1.4pt)
  // 旋转圆筒（第 3 缝处开口）
  circle(q(1115, 1220), radius: 0.875, stroke: 1.6pt)
  rect(q(1040, 1214), q(1048, 1228), fill: white, stroke: none)
  // 分子束
  let d = (dash: "dashed", paint: black, thickness: 0.6pt)
  for y in (1170, 1190, 1221, 1250, 1280) {
    line(q(828, 1221), q(1000, y), stroke: d)
  }
  line(q(1000, 1221), q(1185, 1221), stroke: d, mark: (start: ">", fill: black, scale: 0.4))
  // 标注
  content(q(790, 1115), text(size: fs)[第 1 缝], anchor: "south")
  content(q(960, 1115), text(size: fs)[第 2 缝], anchor: "south")
  content(q(1065, 1115), text(size: fs)[第 3 缝], anchor: "south")
  content(q(1185, 1105), text(size: fs)[旋转圆筒], anchor: "south")
  content(q(790, 1188), text(size: fs)[炉], anchor: "south")
  line(q(835, 1127), q(822, 1210), mark: (end: ">", fill: black, scale: 0.4))
  line(q(955, 1127), q(998, 1215), mark: (end: ">", fill: black, scale: 0.4))
  line(q(1048, 1127), q(1042, 1215), mark: (end: ">", fill: black, scale: 0.4))
  line(q(1170, 1122), q(1160, 1153), mark: (end: ">", fill: black, scale: 0.4))
})

// ---------- 图 9-16：水银气压计（习题 14） ----------
#let fig-9-16() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = ((x - 233) * 0.0105, -(y - 357) * 0.0105)
  set-style(stroke: lw)
  rect(q(233, 357), q(710, 975), stroke: 1.2pt)
  line(q(285, 945), q(680, 945))
  // 水银槽
  rect(q(408, 885), q(550, 945), fill: black)
  rect(q(408, 883), q(440, 893), fill: white, stroke: 0.6pt)
  // 玻璃管（顶端封闭），内部为水银柱
  line(q(468, 915), q(468, 400))
  arc(q(476, 400), start: 0deg, stop: 180deg, radius: 0.084, anchor: "origin")
  line(q(484, 400), q(484, 915))
  rect(q(470, 915), q(482, 462), fill: black, stroke: none)
  // 高度 h
  line(q(515, 462), q(515, 915), mark: (start: ">", end: ">", fill: black, scale: 0.5))
  line(q(488, 462), q(535, 462))
  content(q(500, 685), text(size: fs)[$h = ?$], anchor: "east", padding: 0.1)
  content(q(395, 410), text(size: fs)[#set par(first-line-indent: 0pt); 空 （无空气）], anchor: "east")
  line(q(402, 412), q(470, 420), mark: (end: ">", fill: black, scale: 0.4))
  content(q(560, 845), text(size: fs)[水银], anchor: "west")
  line(q(552, 850), q(520, 900), mark: (end: ">", fill: black, scale: 0.4))
})

// ---------- 图 9-17：习题 29 的钟形曲线 ----------
#let fig-9-17() = canvas(length: 1cm, {
  import draw: *
  let q(x, y) = ((x - 232) * 0.0105, -(y - 830) * 0.0105)
  set-style(stroke: lw)
  line(q(232, 830), q(232, 650), mark: (end: ">", fill: black, scale: 0.4))
  line(q(232, 830), q(655, 830))
  line(q(443, 825), q(443, 838))
  content(q(443, 842), text(size: fs)[起点], anchor: "north")
  content(q(222, 828), text(size: fs)[0], anchor: "east")
  content(q(213, 740), angle: 90deg, text(size: fs)[试验次数])
  content(q(443, 875), text(size: fs)[在给定时间内沿一个方向移动的净距离], anchor: "north")
  // 钟形曲线 y = exp(-(x-443)^2 / (2 s^2))
  let s = 62
  let pts = range(0, 61).map(i => {
    let x = 262 + i * 6
    (x, 830 - 175 * calc.exp(-calc.pow(x - 443, 2) / (2 * s * s)))
  })
  line(..pts.map(p => q(..p)), stroke: 1.4pt)
})
