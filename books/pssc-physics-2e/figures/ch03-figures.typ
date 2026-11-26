// Ch.3 (Space and Its Measures) 的 CeTZ 线条图。
// 三张图均依扫描页 p.24 / p.25 / p.26 的拓扑、比例与标注位置矢量重绘，
// 图中字母、数字、文字一律为真文字（非位图）。
// 图来源：扫描裁剪/重绘见各章 // FIG 注释。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---- Fig. 3-1  Measuring a distance by triangulation.  (扫描 p.24) ----
// 虚线三角测量：T–A–B 共线（视线）、A–C–D 共线（量得的基线）、
// T–C–E 共线（远视线）、D–E；A、D 各作直角（BAC、CDE）。
// 坐标取自 300 dpi 扫描裁图（墨迹外框 828×403 px，1 单位 = 8.28 px，y 向下量取）。
#let fig-3-1() = fig-canvas(100, 48.67, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let s = 100 / 828
  let P = (x, y) => (x * s, (403 - y) * s)

  // 视线 T–A–B
  line(P(50, 15), P(421, 360), stroke: dash)
  // 基线 A–C–D
  line(P(290, 242), P(640, 175), stroke: dash)
  // 远视线 T–C–E
  line(P(50, 15), P(762, 231), stroke: dash)
  // 直角边 D–E
  line(P(645, 177), P(762, 231), stroke: dash)

  // A 处直角标记（BAC）与 D 处直角标记（CDE）
  line(P(287, 238), P(303, 232), P(320, 244), P(304, 250), close: true, stroke: hair)
  line(P(634, 176), P(655, 170), P(678, 183), P(657, 189), close: true, stroke: hair)

  // 图中字母（真文字）
  content(P(16, 24), text(size: fig-font-size)[T])
  content(P(270, 260), text(size: fig-font-size)[A])
  content(P(393, 383), text(size: fig-font-size)[B])
  content(P(598, 205), text(size: fig-font-size)[C])
  content(P(690, 176), text(size: fig-font-size)[D])
  content(P(796, 258), text(size: fig-font-size)[E])

  // 图中量得的数值（对应正文 AC = 60 m、DC = 2 m、DE = 6 m），沿线段斜写
  content(P(412, 196), trotate(11deg)[#text(size: fig-font-size)[60 m]])
  content(P(618, 160), trotate(-5deg)[#text(size: fig-font-size)[2 m]])
  content(P(740, 190), trotate(-30deg)[#text(size: fig-font-size)[6 m]])
})

// ---- Fig. 3-2  base line / two directions  (扫描 p.25) ----
// 浅灰底板上：竖直虚线 direction 1、斜虚线 direction 2（文字沿斜线斜写）、水平实线 base line，
// 三顶点为 far object 与基线两端。坐标取自 200 dpi 扫描（底板 625×455 px，1 单位 = 6.25 px）。
#let fig-3-2() = fig-canvas(100, 73, width: 90%, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let apex = (35.2, 66.1)
  let bl = (35.5, 10.9)
  let br = (67.2, 10.9)

  rect((0, 0), (100, 73), fill: rgb("#EEEEEE"), stroke: none)
  line(apex, bl, stroke: dash)
  line(apex, br, stroke: dash)
  line(bl, br, stroke: fig-stroke)

  circle(apex, radius: 1.0, fill: fig-ink)
  circle(bl, radius: 1.0, fill: fig-ink)
  circle(br, radius: 1.0, fill: fig-ink)

  content((50.4, 67.2), text(size: fig-font-size)[far object])
  content((30.4, 34.4), trotate(90deg)[#text(size: fig-font-size)[direction 1]])
  content((58.2, 40.2), trotate(-60deg)[#text(size: fig-font-size)[direction 2]])
  content((52, 7.2), text(size: fig-font-size)[base line])
})

// ---- Fig. 3-4  Finding the distance to a near star by geometry.  (扫描 p.26) ----
// 两条「to far star」竖虚线（顶端箭头），near star 在左虚线上；
// 大三角形：竖直边 d、水平基线 b、斜边；相机内相似小三角形：l、s；
// 相机底片两端分别为 image of far star / image of near star。
// 坐标取自 300 dpi 扫描裁图（外框 945×2576 显示像素，1 单位 = 9.45 px，y 向下量取）；
// 近星在左虚线 y=728 处（扫描上近星到基线的竖边占整图约 50%）。
#let fig-3-4() = fig-canvas(100, 272.6, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let s = 100 / 945
  let P = (x, y) => (x * s, (2576 - y) * s)
  let T = (x, y, body) => content(P(x, y), text(size: fig-font-size)[#body])

  // 外围矩形边框
  rect(P(2, 2), P(943, 2574), stroke: hair)

  // 左虚线上段（near star 以上）带向上箭头；右虚线整段带向上箭头
  line(P(268, 728), P(268, 110), stroke: dash)
  line(P(268, 110), P(268, 22), stroke: fig-stroke, mark: (end: ">", fill: fig-ink, scale: 1.6))
  line(P(676, 2012), P(676, 110), stroke: dash)
  line(P(676, 110), P(676, 22), stroke: fig-stroke, mark: (end: ">", fill: fig-ink, scale: 1.6))

  // 大三角形：竖直边 d、斜边、水平基线 b
  line(P(266, 728), P(266, 2024), stroke: fig-stroke)
  line(P(266, 728), P(772, 2310), stroke: fig-stroke)
  line(P(266, 2024), P(668, 2024), stroke: fig-stroke)

  // near star 黑点
  circle(P(264, 728), radius: 1.0, fill: fig-ink)

  // 相机（灰底矩形）
  rect(P(640, 1983), P(820, 2312), fill: fig-ink.lighten(88%), stroke: fig-stroke)

  // 相机内相似小三角形：竖边 l、斜边、底边 s
  line(P(672, 2024), P(672, 2310), stroke: fig-stroke)
  line(P(672, 2024), P(770, 2310), stroke: fig-stroke)
  line(P(672, 2310), P(770, 2310), stroke: fig-stroke)
  circle(P(672, 2022), radius: 1.0, fill: fig-ink)
  circle(P(675, 2310), radius: 1.0, fill: fig-ink)
  circle(P(770, 2310), radius: 1.0, fill: fig-ink)

  // 指示箭头（细线）
  bezier(P(800, 1912), P(773, 1980), P(808, 1948), P(790, 1972), stroke: hair, mark: (end: ">"))   // camera
  line(P(498, 2068), P(532, 2008), stroke: hair, mark: (end: ">"))        // base line
  bezier(P(505, 2355), P(664, 2224), P(580, 2345), P(640, 2290), stroke: hair, mark: (end: ">"))      // length of path
  bezier(P(500, 2368), P(670, 2316), P(580, 2380), P(650, 2360), stroke: hair, mark: (end: ">"))    // image of far star
  bezier(P(712, 2480), P(772, 2318), P(700, 2420), P(762, 2400), stroke: hair, mark: (end: ">"))    // image of near star

  // 图中文字（真文字）
  T(225, 145, "to")
  T(212, 185, "far")
  T(212, 225, "star")
  T(724, 145, "to")
  T(724, 185, "far")
  T(724, 225, "star")

  T(204, 708, "near")
  T(200, 748, "star")

  T(172, 1262, "distance")
  T(172, 1300, "to near")
  T(206, 1340, "star")
  T(298, 1482, "d")
  T(445, 1990, "b")

  T(352, 2132, "base line-diameter")
  T(322, 2170, "of earth's orbit")
  T(822, 1892, "camera")
  T(328, 2327, "length of path of")
  T(310, 2368, "light in camera")
  T(695, 2218, $ell$)
  T(722, 2252, "s")

  T(395, 2508, "image of")
  T(400, 2548, "far star")
  T(790, 2508, "image of")
  T(790, 2548, "near star")
}, width: 46%)

// ---- Fig. 3-10b  micrometer caliper  (扫描 p.30 右栏) ----
// 横尺 10、20；圆盘下/左/上/右依次为 0、25、50、75。
// 两个 l 分别量测砧到螺杆端面、横尺原点到圆盘轴线的水平距离。
#let fig-3-10b() = fig-canvas(100, 70, {
  let trotate = rotate
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dashed = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let ellipse(cx, cy, rx, ry) = {
    let pts = ()
    for i in range(81) {
      let a = i * 360deg / 80
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    pts
  }

  // 透视底座及固定测砧（左）、螺杆支架（右）。
  line((7, 7), (61, 3.5), (72, 8), (72, 10), (52, 11),
       stroke: fig-stroke)
  line((7, 7), (7, 9), (9, 9), stroke: fig-stroke)
  line((7, 9), (61, 5.5), (72, 10), stroke: fig-stroke)
  line((61, 3.5), (61, 5.5), stroke: fig-stroke)
  line((9, 9), (9, 32), (10.8, 32.4), (10.8, 9), (9, 9),
       stroke: fig-stroke)
  line((10.8, 9), (23.5, 13), (23.5, 34.5), (10.8, 32.4),
       stroke: fig-stroke)
  line((9, 32), (21.8, 34.8), (23.5, 34.5), stroke: hair)
  line((23.5, 13), (37, 12.2), stroke: fig-stroke)
  line((37, 7.2), (37, 36.5), (39.3, 37.2), (39.3, 7.2),
       (51, 11.5), (51, 32.5), stroke: fig-stroke)
  line((37, 36.5), (46, 38.3), (48, 38.1), stroke: fig-stroke)

  // 同轴的测微螺杆：端面面对左测砧，右段连接刻度圆盘。
  line(..ellipse(28.2, 23, 0.7, 1.5), stroke: fig-stroke)
  line((28.2, 24.5), (37, 24), stroke: fig-stroke)
  line((28.2, 21.5), (37, 21), stroke: fig-stroke)
  for i in range(12) {
    let x = 28.4 + i * 0.7
    line((x + 0.45, 24.45 - i * 0.04), (x, 23.5 - i * 0.04),
         (x + 0.1, 21.5 - i * 0.04), stroke: hair)
  }
  line(..ellipse(45.4, 22.3, 0.65, 1.5), stroke: fig-stroke)
  line((45.4, 23.8), (52.2, 23.2), stroke: fig-stroke)
  line((45.4, 20.8), (52.2, 20.5), stroke: fig-stroke)
  for i in range(9) {
    let x = 45.6 + i * 0.7
    line((x + 0.4, 23.8 - i * 0.06), (x, 22.8 - i * 0.04),
         (x + 0.1, 20.8 - i * 0.03), stroke: hair)
  }

  // 横尺从支架上缘向右伸出；每十格标 10、20，中间五格加长。
  line((46, 38), (66, 37.5), (66, 32.5), (46, 33), (46, 38),
       stroke: fig-stroke)
  line((66, 37.5), (66.7, 37.8), (66.7, 32.5), (66, 32.5),
       stroke: fig-stroke)
  for i in range(21) {
    let x = 46.6 + i * 0.91
    let y = 33 - (x - 46) * 0.025
    let h = if calc.rem(i, 10) == 0 { 2.5 }
            else if calc.rem(i, 5) == 0 { 2 } else { 1.3 }
    line((x, y), (x, y + h), stroke: hair)
  }
  content((55.7, 36.2), text(size: fig-font-size)[10])
  content((64.3, 35.9), text(size: fig-font-size)[20])

  // 圆盘竖直，轴线水平；上缘紧邻横尺。100 等分，图上每五格一刻。
  line(..ellipse(58.4, 21.6, 5.4, 10.7), stroke: fig-stroke)
  line(..ellipse(57.9, 21.6, 5.7, 10.7), stroke: hair)
  for i in range(20) {
    let a = (-90 - i * 18) * 1deg
    let major = calc.rem(i, 5) == 0
    let r = if major { 0.73 } else { 0.89 }
    line((58.4 + 5.4 * calc.cos(a), 21.6 + 10.7 * calc.sin(a)),
         (58.4 + 5.4 * r * calc.cos(a), 21.6 + 10.7 * r * calc.sin(a)),
         stroke: hair)
  }
  content((58.4, 15.8), text(size: fig-font-size)[0])
  content((58.4, 27.8), text(size: fig-font-size)[50])
  content((55.2, 21.6), trotate(90deg)[#text(size: fig-font-size)[25]])
  content((61.6, 22.6), trotate(-90deg)[#text(size: fig-font-size)[75]])
  line(..ellipse(58.4, 21.6, 0.85, 1.5), stroke: fig-stroke)

  // 左 l：测砧内表面到活动螺杆端面，而非竖直高度。
  line((16.8, 23.3), (28.2, 23), stroke: dashed)
  line((16.8, 23.3), (16.8, 43), stroke: dashed)
  line((28.2, 25), (28.2, 43), stroke: dashed)
  line((16.8, 41), (21.3, 41), stroke: hair, mark: (start: ">"))
  line((23.7, 41), (28.2, 41), stroke: hair, mark: (end: ">"))
  content((22.5, 41), text(size: fig-font-size)[$l$])
  // 右 l：横尺原点到圆盘轴线的水平位移。
  line((47, 38.3), (47, 48.5), stroke: dashed)
  line((58.4, 38), (58.4, 48.5), stroke: dashed)
  line((47, 46.5), (51.5, 46.5), stroke: hair, mark: (start: ">"))
  line((53.9, 46.5), (58.4, 46.5), stroke: hair, mark: (end: ">"))
  content((52.7, 46.5), text(size: fig-font-size)[$l$])

  // 放大的水平螺纹：Pitch 指相邻两牙的轴向间距。
  for i in range(8) {
    let x = 66.5 + i * 2.2
    line((x, 62), (x + 0.6, 63.2), (x + 1.7, 61.5),
         (x + 2.2, 53.8), (x + 1.6, 52.5), (x + 0.5, 54),
         (x, 62), stroke: fig-stroke)
    line((x + 0.6, 63.2), (x + 1.1, 54), (x + 1.6, 52.5), stroke: hair)
  }
  line((76.9, 52.5), (76.9, 45.5), stroke: dashed)
  line((79.1, 52.5), (79.1, 45.5), stroke: dashed)
  line((72.2, 47), (76.9, 47), stroke: hair, mark: (end: ">"))
  line((83.6, 47), (79.1, 47), stroke: hair, mark: (end: ">"))
  content((88, 47), text(size: fig-font-size)[Pitch])
})

// ---- Fig. 3-12  locating a point (a) on a surface, (b) in a volume  (扫描 p.32) ----
// 坐标按扫描 400 dpi（a）/ 300 dpi（b）裁剪图的像素量取后换算，y 取反。
// (a) 扇形环：外弧刻度 0–10（刻度线朝外），内弧中部断开；指针（双线）自外弧约 3.1 处斜落至内缘，
//     指针右侧小尺 0–6；黑点在指针左侧。(b) 剖开的圆筒：顶部竖线 0–8、右壁竖尺 0–9、
//     活塞面上带 0–3 刻度的径向臂与黑点。
#let fig-3-12() = fig-canvas(100, 205.73, width: 36%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dot = (paint: fig-ink, thickness: fig-stroke)
  let tx(body) = text(size: fig-font-size, body)
  // 坐标取自 300 dpi 扫描裁图（墨迹外框 786×1617 px，1 单位 = 7.86 px，y 向下量取）
  let sc = 100 / 786
  let P(x, y) = (x * sc, (1617 - y) * sc)
  let pl(..pts) = pts.pos().map(q => P(q.at(0), q.at(1)))

  // ============ (a) ============
  // 外弧圆心 (390, 527.5)，半径 466，自 137.8° 至 42.2°；内弧半径 203
  let acx = 390; let acy = 527.5
  let apt(r, deg) = P(acx + r * calc.cos(deg * 1deg), acy - r * calc.sin(deg * 1deg))
  let arcA(r, d0, d1) = range(41).map(i => apt(r, d0 + (d1 - d0) * i / 40))
  line(..arcA(466, 137.8, 42.2), stroke: dot)
  line(..arcA(203, 137, 105), stroke: dot)
  line(..arcA(203, 90, 43), stroke: dot)
  line(apt(466, 137.8), apt(203, 137), stroke: dot)
  line(apt(466, 42.2), apt(203, 43), stroke: dot)
  for i in range(11) {
    let d = 137.8 - 9.56 * i
    line(apt(466, d), apt(490, d), stroke: hair)
    content(apt(520, d), tx[#i])
  }
  // 指针（双线）与指针右侧小尺 0–6
  line(P(240, 90), P(333, 334), stroke: hair)
  line(P(247, 92), P(340, 333), stroke: dot)
  for i in range(7) {
    let yy = 318 - i * 36
    let xx = 247 + (yy - 92) * 93 / 241
    line(P(xx + 2, yy), P(xx + 22, yy), stroke: hair)
    content(P(xx + 48, yy - 2), tx[#i])
  }
  circle(P(262, 190), radius: 1.3, fill: fig-ink)
  content(P(65, 403), tx[(a)])

  // ============ (b) ============
  // 筒口后缘（顶部椭圆后半）
  line(..pl((125, 800), (135, 765), (200, 725), (290, 700), (390, 692), (500, 700), (590, 725), (645, 760), (657, 800)), stroke: dot)
  // 左壁、切口卷边、切口边
  line(..pl((125, 790), (125, 1430), (135, 1480), (190, 1520), (245, 1540)), stroke: dot)
  line(..pl((130, 775), (150, 820), (200, 845), (245, 858)), stroke: dot)
  line(P(232, 862), P(232, 1535), stroke: dot)
  line(P(244, 858), P(244, 1540), stroke: dot)
  // 右壁（双线）
  line(P(652, 790), P(652, 1435), stroke: dot)
  line(P(662, 790), P(662, 1432), stroke: dot)
  // 筒底
  line(..pl((245, 1498), (330, 1523), (440, 1518), (555, 1496), (655, 1432)), stroke: dot)
  // 顶部竖线 0–8：（x, 线上端 y, 线下端 y, 标签 y）
  for (i, v) in ((178, 700, 822, 683), (218, 678, 845, 660), (268, 665, 1125, 652),
                 (328, 652, 1105, 645), (392, 650, 1105, 642), (453, 655, 1115, 647),
                 (517, 665, 1130, 652), (572, 675, 1140, 665), (612, 690, 1155, 675)).enumerate() {
    line(P(v.at(0), v.at(1)), P(v.at(0), v.at(2)), stroke: hair)
    content(P(v.at(0), v.at(3)), tx[#i])
  }
  // 活塞面（椭圆，圆心 (445,1202)，a=205，b=88）
  let ell = range(49).map(i => {
    let a = i * 360deg / 48
    P(445 + 205 * calc.cos(a), 1202 - 88 * calc.sin(a))
  })
  line(..ell, close: true, stroke: dot)
  // 径向臂：原点小圆点，刻度 0–3，黑点
  line(P(392, 1196), P(545, 1140), stroke: dot)
  circle(P(392, 1196), radius: 0.5, fill: fig-ink)
  content(P(400, 1220), tx[0])
  content(P(460, 1207), tx[1])
  content(P(500, 1190), tx[2])
  content(P(540, 1172), tx[3])
  circle(P(487, 1143), radius: 1.2, fill: fig-ink)
  // 右侧竖尺 0–9
  for (i, y) in ((9, 890), (8, 942), (7, 993), (6, 1043), (5, 1094), (4, 1146), (3, 1195), (2, 1245), (1, 1297), (0, 1348)) {
    line(P(668, y), P(692, y), stroke: hair)
    content(P(712, y), tx[#i])
  }
  content(P(65, 1597), tx[(b)])
})

// ---- Fig. 3-13  measurement of a surface (hand on a grid)  (扫描 p.33) ----
// 扫描：单位方格只在手形轮廓之内（左缘、四指下方的 4 列×若干行），
// 加密细网格（阴影）只在左缘一小块、右侧（第四指与掌右缘）和拇指内。
// 坐标取自 200 dpi 裁剪图像素（y 向下），细网格按轮廓多边形求交裁剪，均为真线条。
#let fig-3-13() = fig-canvas(100, 114, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dot = (paint: fig-ink, thickness: fig-stroke)
  let s = 100 / 640
  let P(x, y) = (x * s, 114 - y * s)

  let hand = (
    (30, 650), (48, 625), (45, 590), (35, 520), (40, 460), (52, 410), (57, 370),
    (50, 300), (48, 230), (47, 180), (52, 125), (65, 115), (88, 115), (100, 135),
    (108, 180), (112, 250), (120, 310), (130, 328), (145, 320), (148, 250),
    (152, 160), (160, 80), (165, 50), (180, 36), (205, 40), (218, 65), (222, 100),
    (220, 180), (218, 260), (222, 295), (235, 300), (245, 280), (248, 200),
    (255, 120), (262, 70), (275, 25), (300, 12), (325, 20), (342, 50), (340, 100),
    (335, 150), (325, 200), (315, 250), (305, 300), (310, 325), (322, 326),
    (332, 300), (345, 250), (365, 200), (380, 140), (392, 100), (410, 80),
    (435, 78), (452, 95), (450, 130), (440, 170), (425, 230), (410, 300),
    (395, 380), (380, 440), (368, 480), (375, 495), (400, 500), (430, 480),
    (460, 440), (490, 410), (520, 400), (555, 405), (578, 420), (582, 440),
    (560, 480), (520, 520), (480, 560), (450, 600), (420, 625), (380, 640),
    (340, 650), (300, 675), (270, 700), (240, 718),
  )

  // 与轮廓多边形的扫描线交点
  let cross-h(yy) = {
    let xs = ()
    for i in range(hand.len()) {
      let p = hand.at(i)
      let q = hand.at(calc.rem(i + 1, hand.len()))
      if (p.at(1) <= yy and q.at(1) > yy) or (q.at(1) <= yy and p.at(1) > yy) {
        xs.push(p.at(0) + (yy - p.at(1)) * (q.at(0) - p.at(0)) / (q.at(1) - p.at(1)))
      }
    }
    xs.sorted()
  }
  let cross-v(xx) = {
    let ys = ()
    for i in range(hand.len()) {
      let p = hand.at(i)
      let q = hand.at(calc.rem(i + 1, hand.len()))
      if (p.at(0) <= xx and q.at(0) > xx) or (q.at(0) <= xx and p.at(0) > xx) {
        ys.push(p.at(1) + (xx - p.at(0)) * (q.at(1) - p.at(1)) / (q.at(0) - p.at(0)))
      }
    }
    ys.sorted()
  }
  // 区域 1：左缘（x<65, 368<y<548）；区域 2：x>=335（指尖段 x>=345）
  let xmin2(yy) = if yy < 255 { 345 } else { 335 }
  let step = 9
  // 水平细线
  for yy in range(368 + 4, 548, step: step) {
    let xs = cross-h(yy)
    for k in range(0, xs.len() - 1, step: 2) {
      let a = calc.max(xs.at(k), 0)
      let b = calc.min(xs.at(k + 1), 65)
      if a < b { line(P(a, yy), P(b, yy), stroke: hair) }
    }
  }
  for yy in range(80, 640, step: step) {
    let xs = cross-h(yy)
    for k in range(0, xs.len() - 1, step: 2) {
      let a = calc.max(xs.at(k), xmin2(yy))
      let b = xs.at(k + 1)
      if a < b { line(P(a, yy), P(b, yy), stroke: hair) }
    }
  }
  // 竖直细线
  for xx in range(20, 65, step: step) {
    let ys = cross-v(xx)
    for k in range(0, ys.len() - 1, step: 2) {
      let a = calc.max(ys.at(k), 368)
      let b = calc.min(ys.at(k + 1), 548)
      if a < b { line(P(xx, a), P(xx, b), stroke: hair) }
    }
  }
  for xx in range(338, 585, step: step) {
    let ys = cross-v(xx)
    for k in range(0, ys.len() - 1, step: 2) {
      let a = ys.at(k)
      if xx < 345 { a = calc.max(a, 255) }
      let b = ys.at(k + 1)
      if a < b { line(P(xx, a), P(xx, b), stroke: hair) }
    }
  }

  // 单位方格（仅在轮廓内；纵线 x=65,158,248,335；横线 y=95,185,275,368,455,548）
  let vlines = ((65, 115, 662), (158, 80, 692), (248, 175, 706), (335, 260, 642))
  for v in vlines { line(P(v.at(0), v.at(1)), P(v.at(0), v.at(2)), stroke: dot) }
  let hsegs = (
    (185, 48, 106), (185, 155, 216), (185, 250, 330),
    (95, 160, 220), (95, 270, 336),
    (275, 55, 335), (368, 57, 335), (455, 45, 335), (548, 40, 335),
  )
  for h in hsegs { line(P(h.at(1), h.at(0)), P(h.at(2), h.at(0)), stroke: dot) }

  // 手的轮廓（外缘；底边为直线）
  line(..hand.map(p => P(p.at(0), p.at(1))), close: true, stroke: dot)
})

// ---- Fig. 3-15  sight lines from a small boat  (扫描 p.38 左栏, For Problem 12) ----
// 小艇俯视写实线条画（含船尾浪花、观测者与船长）+ 四支箭头：为保留细节，改用扫描裁剪的灰度位图
// figures/fig3-15.png（印刷页 p.38，200 dpi，rect 140,1380,960,1700）。
#let fig-3-15() = image("/books/pssc-physics-2e/figures/fig3-15.png", width: 100%)
