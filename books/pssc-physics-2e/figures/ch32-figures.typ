// Ch.32 (Exploring the Atom) CeTZ 线条图 —— p.595–p.609。
// 照片／半色调插图另存 fig32-*.png 灰度位图
// （32-2/32-3/32-5/32-7/32-10/32-17/32-18）。
// 图的结构与标注依据 chapters/ch32.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E2E2E2")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let pnt(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
#let ell(cx, cy, rx, ry, st: fig-stroke, fill: none) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st, fill: fill)
}
#let arcpts(cx, cy, r, a0, a1, n: 16) = {
  let pts = ()
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts
}
#let smooth-path(pts, samples: 8) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(if i > 0 { i - 1 } else { 0 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < n { i + 2 } else { n - 1 })
    for j in range(samples) {
      let t = j / samples
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (p2.at(0) - p0.at(0)) * t
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (p2.at(1) - p0.at(1)) * t
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(n - 1))
  out
}
// 坐标图通用坐标轴；xticks 为位置数组，最右刻度标签由各图自行上移避让横轴标签。
#let axes(ox, oy, ex, ey, xlabel, ylabel, xt: (), yt: ()) = {
  arw((ox, oy), (ex, oy))
  arw((ox, oy), (ox, ey))
  for t in xt { cetz.draw.line((t, oy), (t, oy + 1.1), stroke: fig-thin-stroke) }
  for t in yt { cetz.draw.line((ox, t), (ox + 1.1, t), stroke: fig-thin-stroke) }
  lab((ex - 5, oy - 4), xlabel)
  lab((ox - 3, ey + 1), ylabel)
}

// 32-1：干草捆剖面与子弹束路径（p.595 左栏）。
#let fig-32-1() = fig-canvas(112, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 干草捆：浅灰矩形 + 竖直草料划痕
  cetz.draw.rect((36, 8), (74, 64), stroke: fig-stroke, fill: shade)
  for i in range(22) {
    let x = 38 + i * 1.6
    let y0 = 10 + calc.rem(i * 7, 9)
    let y1 = 62 - calc.rem(i * 5, 11)
    cetz.draw.line((x, y0), (x + calc.rem(i, 3) - 1, y1), stroke: fig-thin-stroke)
  }
  // 铂块（暗色不规则小块）
  ell(52, 46, 3.2, 2.4, st: fig-stroke, fill: fig-ink)
  ell(63, 24, 2.8, 2.0, st: fig-stroke, fill: fig-ink)
  ell(44, 17, 2.4, 1.8, st: fig-stroke, fill: fig-ink)
  // 水平穿过的子弹路径
  for yy in (15, 22, 30, 38, 48, 56) {
    cetz.draw.line((8, yy), (104, yy), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 撞击铂块后反弹弹出的子弹
  cetz.draw.line(..smooth-path(((8, 46), (34, 46), (50, 46), (58, 54), (72, 64), (100, 69))), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(..smooth-path(((8, 24), (36, 24), (62, 24), (70, 16), (84, 9), (104, 5))), stroke: fig-stroke, mark: (end: ">"))
  pnt((13, 42)); pnt((101, 35))
})

// 32-4：卢瑟福氢原子模型（p.598 左栏）。
#let fig-32-4() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  ell(50, 29, 43, 17)
  cetz.draw.circle((70, 29), radius: 3.2, stroke: fig-stroke, fill: none)
  lab((70, 29), [$+$])
  pnt((10, 29))
  lab((19, 33.5), [electron])
})

// 32-6：势能山机械模型切开示意（p.599 右栏）。坐标取自扫描裁图 650x520 px（y 向下），经 P() 换算。
#let fig-32-6() = fig-canvas(62, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 46 - y / 10)
  let cur(..pts) = cetz.draw.line(..smooth-path(pts.pos().map(p => P(..p))), stroke: fig-thin-stroke)
  // 右半山：外缘、切口边、放射线与等高线
  cetz.draw.line(..smooth-path(((296, 50), (400, 62), (490, 100), (530, 165), (520, 235), (470, 305), (425, 360), (335, 393)).map(p => P(..p))), stroke: fig-stroke)
  cetz.draw.line(P(283, 52), P(335, 393), stroke: fig-stroke)
  cetz.draw.line(P(289, 55), P(338, 390), stroke: fig-thin-stroke)
  cur((300, 52), (385, 150), (475, 290), (435, 355))
  cur((300, 52), (350, 200), (400, 320), (385, 385))
  cur((300, 52), (420, 120), (505, 190), (525, 220))
  cur((300, 52), (440, 85), (500, 120))
  cur((290, 110), (350, 100), (440, 112), (525, 170))
  cur((286, 170), (350, 165), (430, 190), (510, 240))
  cur((286, 235), (340, 230), (400, 255), (470, 300))
  // 山顶火山口
  cetz.draw.line(..smooth-path(((250, 50), (262, 36), (280, 30), (300, 34), (318, 40), (310, 52)).map(p => P(..p))), stroke: fig-thin-stroke)
  // 左半山外缘与等高线
  cetz.draw.line(..smooth-path(((33, 243), (33, 200), (60, 165), (130, 118), (205, 80), (245, 54)).map(p => P(..p))), stroke: fig-stroke)
  cur((60, 160), (140, 135), (215, 115), (255, 100))
  cur((150, 175), (200, 150), (232, 125))
  cur((36, 215), (60, 195), (110, 185))
  // 剖面（阴影）：h = k/r 曲线、底边与竖壁
  let prof = smooth-path(((35, 242), (110, 215), (170, 180), (215, 130), (240, 85), (250, 52)).map(p => P(..p)))
  cetz.draw.line(..prof, P(283, 52), P(280, 203), P(35, 268), close: true, fill: shade, stroke: none)
  cetz.draw.line(..prof, stroke: (paint: fig-ink, thickness: 1.4pt))
  cetz.draw.line(P(250, 52), P(283, 52), P(280, 203), P(35, 268), P(35, 242), stroke: fig-stroke)
  // 高度 h 与距离 r 的箭头
  cetz.draw.line(P(190, 226), P(190, 150), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(277, 226), P(190, 226), stroke: fig-stroke, mark: (end: ">"))
  lab(P(225, 172), [$h = k / r$])
  lab(P(238, 245), [$r$])
  cetz.draw.circle(P(280, 203), radius: 0.45, fill: fig-ink, stroke: none)
  // nucleus 标注及指向
  lab(P(155, 290), text(size: fig-font-size)[nucleus])
  cetz.draw.line(P(215, 296), P(272, 208), stroke: fig-thin-stroke, mark: (end: ">"))
})

// 32-8：瞄准误差 b 与散射角 θ（p.600 右栏）。坐标取自扫描裁图 660x310 px（y 向下），经 P() 换算。
#let fig-32-8() = fig-canvas(66, 31, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 31 - y / 10)
  cetz.draw.line(P(110, 48), P(305, 48), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(P(275, 95), P(550, 95), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.circle(P(320, 48), radius: 0.8, fill: fig-ink, stroke: none)
  lab(P(372, 35), [nucleus])
  cetz.draw.line(P(178, 48), P(178, 96), stroke: fig-stroke, mark: (start: ">", end: ">"))
  lab(P(205, 74), [$b$])
  // 粒子路径：沿未偏折方向入射，在原子核下方折向
  cetz.draw.line(..smooth-path(((35, 97), (240, 97), (293, 100), (335, 116.5), (376, 138.5), (635, 285)).map(p => P(..p)), samples: 6), stroke: fig-stroke)
  // θ：原方向（虚线）与偏折后方向间的角，两端带箭头
  let r = 2 * 10.3
  let tharc = arcpts(27.5, 31 - 9.7, 20.5, 0deg, -30deg, n: 14)
  cetz.draw.line(..tharc, stroke: fig-stroke, mark: (start: ">", end: ">"))
  lab(P(490, 138), [$theta$])
})

// 32-9：圆锥曲线（p.600 栏目框内）。坐标取自扫描裁图 620x800 px（y 向下），经 P() 换算。
#let fig-32-9() = fig-canvas(62, 76, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 76 - y / 10)
  let thick = (paint: fig-ink, thickness: 1.5pt)
  let cone(cx) = {
    cetz.draw.line(P(cx - 78, 135), P(cx, 322), P(cx + 78, 505), stroke: fig-stroke)
    cetz.draw.line(P(cx + 78, 135), P(cx, 322), P(cx - 78, 505), stroke: fig-stroke)
    ell(cx / 10, 76 - 13.5, 7.8, 3.0, st: fig-stroke)
    ell(cx / 10, 76 - 50.5, 7.8, 3.5, st: fig-stroke)
  }
  let sec(pts, fill: none) = {
    cetz.draw.line(..smooth-path(pts.map(p => P(..p))), fill: fill, stroke: thick)
  }
  cone(112)
  cone(300)
  cone(480)
  lab(P(95, 50), [*ellipse*])
  lab(P(295, 50), [*parabola*])
  lab(P(480, 50), [*hyperbola*])
  // 椭圆截面（斜切上锥）
  let epts = ()
  for i in range(41) {
    let a = i * 360deg / 40
    let x = 66 * calc.cos(a)
    let y = 24 * calc.sin(a)
    let rot = 18deg
    epts.push(((102 + x * calc.cos(rot) + y * calc.sin(rot)) / 10, 76 - (162 + x * calc.sin(rot) - y * calc.cos(rot)) / 10))
  }
  cetz.draw.line(..epts, fill: shade, stroke: thick)
  // 抛物线截面
  let ppts = ((240, 153), (250, 188), (278, 222), (310, 232), (342, 208), (368, 168), (376, 150)).map(p => P(..p))
  cetz.draw.line(..smooth-path(ppts), P(240, 153), fill: shade, stroke: none)
  cetz.draw.line(..smooth-path(ppts), stroke: thick)
  cetz.draw.line(P(240, 153), P(376, 150), stroke: fig-stroke)
  // 双曲线截面：上下两支
  let hp1 = ((420, 158), (432, 215), (468, 262), (498, 274), (526, 245), (543, 195), (548, 152)).map(p => P(..p))
  cetz.draw.line(..smooth-path(hp1), P(420, 158), fill: shade, stroke: none)
  cetz.draw.line(..smooth-path(hp1), stroke: thick)
  cetz.draw.line(P(420, 158), P(548, 152), stroke: fig-stroke)
  let hp2 = ((437, 512), (452, 475), (480, 448), (505, 470), (521, 518)).map(p => P(..p))
  cetz.draw.line(..smooth-path(hp2), P(437, 535), P(521, 520), fill: shade, stroke: none)
  cetz.draw.line(..smooth-path(hp2), stroke: thick)
  cetz.draw.line(P(437, 535), P(521, 520), stroke: fig-stroke)
  // 下方小示意：沙漏形双锥与截面（虚线）
  for cx in (100, 290, 483) {
    cetz.draw.line(P(cx - 25, 622), P(cx + 25, 722), P(cx - 25, 722), P(cx + 25, 622), close: true, stroke: fig-stroke)
  }
  cetz.draw.line(P(68, 608), P(138, 640), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(P(278, 598), P(318, 668), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(P(483, 598), P(498, 740), stroke: (paint: fig-ink, dash: "dashed"))
})

// 32-11：b 对 θ 的关系曲线（p.601 右栏）。坐标取自扫描裁图 680x800 px（y 向下），经 P() 换算；原图无坐标轴线，只有浅色方格背景。
#let fig-32-11() = fig-canvas(68, 80, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 80 - y / 10)
  let grid = (paint: rgb("#E2E2E2"), thickness: 0.6pt)
  for x in (122, 195, 267, 340, 412, 485, 555) {
    cetz.draw.line(P(x, 40), P(x, 690), stroke: grid)
  }
  for y in (40, 112, 184, 256, 328, 400, 472, 545, 617, 690) {
    cetz.draw.line(P(122, y), P(555, y), stroke: grid)
  }
  let pts = ((135, 45), (141, 110), (150, 200), (175, 330), (195, 400), (230, 490), (267, 545), (340, 620), (412, 655), (485, 675), (550, 684))
  cetz.draw.line(..smooth-path(pts.map(p => P(..p))), stroke: (paint: fig-ink, thickness: 1.5pt))
  for (x, a) in ((122, 0), (195, 30), (267, 60), (340, 90), (412, 120), (485, 150), (555, 180)) {
    lab(P(x, 718), [$#a degree$])
  }
  lab(P(330, 752), [scattering angle $theta$])
  cetz.draw.content(P(62, 380), angle: 90deg, text(size: fig-font-size)[aiming error $b$])
})

// 32-12：瞄准误差越小散射角越大（p.602 左栏）。坐标取自扫描裁图 650x740 px（y 向下），经 P() 换算。
#let fig-32-12() = fig-canvas(65, 74, width: 56%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 74 - y / 10)
  let trk(..pts) = cetz.draw.line(..smooth-path(pts.pos().map(p => P(..p)), samples: 8), stroke: fig-thin-stroke)
  // 八条入射径迹：上四条向上偏折，下四条向下偏折（越靠近核，偏折越大）
  trk((35, 363), (255, 363), (300, 352), (400, 255), (645, 25))
  trk((35, 373), (255, 373), (292, 362), (305, 320), (440, 25))
  trk((35, 383), (255, 383), (288, 372), (298, 300), (310, 10))
  trk((35, 393), (255, 393), (285, 385), (270, 330), (40, 135))
  trk((35, 410), (255, 410), (285, 420), (270, 470), (60, 668))
  trk((35, 423), (255, 423), (290, 435), (298, 500), (300, 740))
  trk((35, 436), (255, 436), (292, 448), (330, 520), (430, 740))
  trk((35, 449), (255, 449), (295, 458), (360, 530), (570, 740))
  // 原方向与 θ 方向（虚线）
  cetz.draw.line(P(322, 402), P(620, 402), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(P(322, 402), P(615, 100), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(P(248, 360), P(322, 360), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.circle(P(322, 402), radius: 0.9, fill: fig-ink, stroke: none)
  // b 小箭头
  cetz.draw.line(P(322, 396), P(322, 362), stroke: fig-stroke, mark: (end: ">"))
  lab(P(306, 380), [$b$])
  // θ 弧
  cetz.draw.line(..arcpts(32.2, 74 - 40.2, 11.5, 0deg, 45deg, n: 14), stroke: fig-stroke, mark: (start: ">", end: ">"))
  lab(P(447, 350), [$theta$])
  // nucleus 标注
  lab(P(415, 442), [nucleus])
  cetz.draw.line(P(372, 438), P(337, 413), stroke: fig-thin-stroke, mark: (end: ">"))
})

// 32-13：球面上的散射帽（p.602 右栏）。坐标取自扫描裁图 650x1210 px（y 向下），经 P() 换算。
#let fig-32-13() = fig-canvas(65, 121, width: 37%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 121 - y / 10)
  let dsh2(a, b) = cetz.draw.line(P(..a), P(..b), stroke: (paint: fig-ink, dash: "dashed"))
  let thick = (paint: fig-ink, thickness: 1.5pt)
  // 椭圆（帽边缘）
  let elp(cx, cy, rx, ry, a0, a1, st) = {
    let pts = ()
    for i in range(25) {
      let a = a0 + (a1 - a0) * i / 24
      pts.push(P(cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
    }
    cetz.draw.line(..pts, stroke: st)
  }
  // 入射箭头
  cetz.draw.line(P(35, 130), P(150, 130), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(35, 495), P(130, 495), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(35, 945), P(130, 945), stroke: fig-stroke, mark: (end: ">"))
  // 145°：薄帽（侧视）
  cetz.draw.line(..smooth-path(((165, 25), (135, 80), (130, 135), (140, 200), (165, 238)).map(p => P(..p))), stroke: thick)
  elp(165, 130, 30, 105, 0deg, 360deg, fig-stroke)
  cetz.draw.line(P(150, 130), P(310, 130), stroke: fig-stroke)
  cetz.draw.line(P(310, 125), P(135, 10), stroke: (paint: fig-ink, dash: "dashed"), mark: (end: ">"))
  cetz.draw.rect(P(303, 118), P(317, 130), stroke: fig-thin-stroke)
  cetz.draw.line(P(317, 128), P(590, 130), stroke: fig-stroke, mark: (end: ">"))
  lab(P(340, 42), [$145 degree$])
  cetz.draw.line(P(300, 45), P(268, 95), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.line(P(385, 55), P(373, 125), stroke: fig-thin-stroke, mark: (end: ">"))
  // 75°：半球
  elp(305, 495, 170, 170, 90deg, 270deg, fig-stroke)
  cetz.draw.line(..arcpts(30.5, 121 - 49.5, 17, 90deg, 270deg, n: 24), P(305, 325), close: true, fill: shade, stroke: none)
  elp(305, 495, 170, 170, 90deg, 270deg, fig-stroke)
  elp(352, 495, 47, 180, 0deg, 360deg, fig-stroke)
  elp(352, 495, 47, 180, 90deg, 270deg, thick)
  dsh2((135, 495), (305, 495))
  cetz.draw.line(P(317, 495), P(590, 495), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(312, 498), P(370, 290), stroke: (paint: fig-ink, dash: "dashed"), mark: (end: ">"))
  cetz.draw.rect(P(305, 485), P(320, 498), stroke: fig-thin-stroke)
  lab(P(358, 462), [$75 degree$])
  // 5°：几乎整个球面
  cetz.draw.circle(P(320, 940), radius: 18, fill: shade, stroke: fig-stroke)
  dsh2((130, 945), (320, 940))
  cetz.draw.line(P(320, 940), P(490, 935), stroke: fig-stroke)
  cetz.draw.rect(P(487, 930), P(502, 948), stroke: fig-thin-stroke)
  cetz.draw.line(P(502, 940), P(600, 945), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(502, 935), P(570, 905), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(588, 897), [$5 degree$])
})

// 32-14：α 粒子均匀喷洒在靶区（p.603 右栏）。坐标取自扫描裁图 680x500 px（y 向下），经 P() 换算；无外框。
#let fig-32-14() = fig-canvas(68, 50, width: 87%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 50 - y / 10)
  for i in range(24) {
    for j in range(17) {
      let x = 8 + i * 28 + calc.rem(i * 7 + j * 3, 7) * 3.6
      let y = 8 + j * 29 + calc.rem(i * 5 + j * 11, 7) * 3.4
      cetz.draw.circle(P(x, y), radius: 0.22, fill: fig-ink, stroke: none)
    }
  }
  for c in ((215, 90), (455, 90), (217, 280), (457, 280)) {
    cetz.draw.circle(P(..c), radius: 8.2, fill: rgb("#EDEDED"), stroke: none)
    cetz.draw.circle(P(..c), radius: 0.7, fill: fig-ink, stroke: none)
    cetz.draw.line(P(c.at(0) + 6, c.at(1) - 4), P(c.at(0) + 56, c.at(1) - 55), stroke: fig-stroke, mark: (end: ">"))
    cetz.draw.rect(P(c.at(0) + 22, c.at(1) - 28), P(c.at(0) + 38, c.at(1) - 14), fill: rgb("#EDEDED"), stroke: none)
    lab(P(c.at(0) + 26, c.at(1) - 21), [$b$])
  }
})

// 32-15：N_θ 对 θ：库仑曲线 + Geiger-Marsden 数据 + 小角度插图（p.603 右栏）。坐标取自扫描裁图 680x820 px（y 向下），经 P() 换算；原图无坐标轴线，仅浅色方格背景。
#let fig-32-15() = fig-canvas(68, 82, width: 58%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 82 - y / 10)
  let grid = (paint: rgb("#E6E6E6"), thickness: 0.6pt)
  for x in (122, 193, 264, 335, 406, 477, 548) { cetz.draw.line(P(x, 70), P(x, 725), stroke: grid) }
  for y in (70, 152, 234, 316, 398, 480, 562, 644, 725) { cetz.draw.line(P(122, y), P(548, y), stroke: grid) }
  for x in (370, 405, 440, 475, 510) { cetz.draw.line(P(x, 95), P(x, 530), stroke: grid) }
  for y in (95, 130, 165, 200, 235, 270, 305, 340, 375, 410, 445, 480, 530) { cetz.draw.line(P(370, y), P(510, y), stroke: grid) }
  let thick = (paint: fig-ink, thickness: 1.5pt)
  let sq(c) = cetz.draw.rect(P(c.at(0) - 6, c.at(1) - 6), P(c.at(0) + 6, c.at(1) + 6), fill: rgb("#FFFFFF"), stroke: fig-stroke)
  // 主曲线
  let main = ((182, 395), (186, 440), (195, 490), (210, 560), (225, 617), (262, 673), (297, 698), (365, 715), (405, 718), (440, 720), (548, 724))
  cetz.draw.line(..smooth-path(main.map(p => P(..p))), stroke: thick)
  for c in ((186, 442), (210, 560), (225, 617), (262, 673), (297, 698), (365, 716), (405, 718), (440, 720)) { sq(c) }
  // 小角度插图
  let ins = ((370, 108), (372, 168), (373, 365), (378, 435), (396, 483), (413, 508), (430, 521), (467, 525), (505, 527))
  cetz.draw.line(..smooth-path(ins.map(p => P(..p))), stroke: thick)
  for c in ((372, 168), (375, 365), (380, 435), (396, 483), (413, 508), (430, 521), (467, 525)) { sq(c) }
  for (x, t) in ((368, [$0 degree$]), (402, [$15 degree$]), (438, [$30 degree$]), (473, [$45 degree$]), (512, [$60 degree$])) { lab(P(x, 549), t) }
  lab(P(332, 268), [$N_theta$])
  lab(P(92, 420), [$N_theta$])
  for (x, a) in ((122, 0), (198, 30), (265, 60), (332, 90), (408, 120), (475, 150), (550, 180)) { lab(P(x, 752), [$#a degree$]) }
  lab(P(325, 795), [$theta$])
})

// 32-16：骤然上升短程力与实验曲线的比较（p.604 左栏）。坐标取自扫描裁图 680x830 px（y 向下），经 P() 换算；无坐标轴箭头，浅色方格背景。
#let fig-32-16() = fig-canvas(68, 83, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 83 - y / 10)
  let grid = (paint: rgb("#E2E2E2"), thickness: 0.6pt)
  for x in (122, 195, 267, 340, 412, 485, 555) { cetz.draw.line(P(x, 52), P(x, 705), stroke: grid) }
  for y in (52, 125, 197, 270, 345, 415, 490, 562, 633, 705) { cetz.draw.line(P(122, y), P(555, y), stroke: grid) }
  let thick = (paint: fig-ink, thickness: 1.5pt)
  cetz.draw.line(P(122, 230), P(122, 525), ..smooth-path(((122, 525), (190, 535), (260, 570), (340, 625), (412, 672), (480, 697), (555, 704)).map(p => P(..p))), stroke: thick)
  cetz.draw.line(..smooth-path(((267, 262), (290, 360), (305, 458), (340, 545), (376, 620), (412, 658), (450, 683), (484, 698)).map(p => P(..p))), stroke: (paint: fig-ink, dash: "dashed"))
  for c in ((267, 262), (305, 458), (376, 620), (412, 658), (450, 683), (484, 698)) {
    cetz.draw.rect(P(c.at(0) - 6, c.at(1) - 6), P(c.at(0) + 6, c.at(1) + 6), fill: rgb("#FFFFFF"), stroke: fig-stroke)
  }
  for (x, a) in ((122, 0), (195, 30), (267, 60), (340, 90), (412, 120), (485, 150), (555, 180)) { lab(P(x, 735), [$#a degree$]) }
  lab(P(345, 775), [$theta$])
  lab(P(80, 418), [$N_theta$])
})

// 32-19／32-20 共用：桌面上圆孔中的圆锥／截顶圆锥线描（p.609 左栏）。
// 坐标取自扫描裁图（650 px 宽，y 向下），P() 换算；frame 为外框，cy 为孔椭圆中心 y，
// apex/rim/bot 分别为锥顶（或截顶面中心）、锥底圆周前缘、圆柱底前缘的 y；top-rx > 0 时为截顶圆锥。
#let hole-cone(H, frame-top, frame-bot, cy, apex, rim, bot, top-rx: 0) = {
  import "@preview/cetz:0.4.2" as cetz
  let P(x, y) = (x / 10, H - y / 10)
  let thick = (paint: fig-ink, thickness: 1.4pt)
  cetz.draw.rect(P(12, frame-top), P(640, frame-bot), stroke: fig-stroke)
  // 桌面纹理短横线
  let tex = ((110, -88, 270), (140, -70, 230), (50, -50, 140), (440, -50, 580), (30, -30, 130), (455, -28, 610), (40, -10, 90), (570, -8, 625), (20, 8, 80), (580, 20, 635), (50, 30, 90), (150, 78, 520), (210, 100, 460), (230, 115, 400))
  for (a, dy, b) in tex {
    cetz.draw.line(P(a, cy + dy), P(b, cy + dy), stroke: fig-thin-stroke)
  }
  // 孔（椭圆）
  let epts = ()
  for i in range(61) {
    let a = i * 360deg / 60
    epts.push(P(330 + 245 * calc.cos(a), cy - 62 * calc.sin(a)))
  }
  cetz.draw.line(..epts, fill: rgb("#FFFFFF"), stroke: thick)
  // 孔内壁左右两侧竖向阴影线
  for k in range(7) {
    cetz.draw.line(P(97 + k * 5, cy - 18 + k), P(97 + k * 5, cy + 22 - k), stroke: fig-thin-stroke)
    cetz.draw.line(P(528 + k * 5, cy - 22 + k * 2), P(528 + k * 5, cy + 20 - k * 2), stroke: fig-thin-stroke)
  }
  // 圆柱：两侧、底前缘弧
  cetz.draw.line(P(232, rim), P(232, bot), stroke: thick)
  cetz.draw.line(P(425, rim), P(425, bot), stroke: thick)
  // 圆柱底前缘（下半椭圆）
  let bp = ()
  for i in range(21) {
    let a = i * 180deg / 20
    bp.push(P(328 + 96.5 * calc.cos(a), bot + 18 * calc.sin(a)))
  }
  cetz.draw.line(..bp, stroke: thick)
  // 圆锥与圆柱交界前缘弧
  let rp = ()
  for i in range(21) {
    let a = i * 180deg / 20
    rp.push(P(328 + 96.5 * calc.cos(a), rim + 18 * calc.sin(a)))
  }
  cetz.draw.line(..rp, stroke: thick)
  if top-rx == 0 {
    cetz.draw.line(P(232, rim), P(328, apex), P(425, rim), stroke: thick)
  } else {
    let tp = ()
    for i in range(41) {
      let a = i * 360deg / 40
      tp.push(P(322 + top-rx * calc.cos(a), apex - 17 * calc.sin(a)))
    }
    cetz.draw.line(P(232, rim), P(322 - top-rx, apex), stroke: thick)
    cetz.draw.line(P(425, rim), P(322 + top-rx, apex), stroke: thick)
    cetz.draw.line(..tp, fill: rgb("#E2E2E2"), stroke: thick)
  }
  // 锥面与圆柱右侧斜阴影线
  for k in range(6) {
    let y0 = apex + 25 + k * ((rim - apex - 25) / 6)
    cetz.draw.line(P(360 + k * 7, y0), P(380 + k * 7, y0 + 12), stroke: fig-thin-stroke)
  }
  for k in range(5) {
    cetz.draw.line(P(386, rim + 25 + k * 9), P(418, rim + 33 + k * 9), stroke: fig-thin-stroke)
  }
}

// 32-19：圆孔中的圆锥（Problem 13，p.609 左栏）。
#let fig-32-19() = fig-canvas(65, 27, hole-cone(27, 5, 262, 128, 22, 118, 168))

// 32-20：圆孔中的截顶圆锥（Problem 14，p.609 左栏）。
#let fig-32-20() = fig-canvas(65, 32, hole-cone(32, 33, 305, 178, 155, 190, 235, top-rx: 52))
