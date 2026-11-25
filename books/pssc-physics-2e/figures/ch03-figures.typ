// Ch.3 (Space and Its Measures) 的 CeTZ 线条图。
// 三张图均依扫描页 p.24 / p.25 / p.26 的拓扑、比例与标注位置矢量重绘，
// 图中字母、数字、文字一律为真文字（非位图）。
// 图来源：扫描裁剪/重绘见各章 // FIG 注释。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---- Fig. 3-1  Measuring a distance by triangulation.  (扫描 p.24) ----
// 虚线三角测量：T–A–B 共线（视线）、A–C–D 共线（量得的基线）、
// T–C–E 共线（远视线）、D–E；A、D 各作直角（BAC、CDE）。
#let fig-3-1() = fig-canvas(100, 52, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)

  // 视线 T–A–B
  line((7.4, 42.8), (48.8, 11.6), stroke: dash)
  // 基线 A–C–D
  line((36.2, 21.1), (78.2, 27.1), stroke: dash)
  // 远视线 T–C–E
  line((7.4, 42.8), (87.6, 21.6), stroke: dash)
  // 直角边 D–E
  line((78.2, 27.1), (87.6, 21.6), stroke: dash)

  // A 处直角标记（BAC）
  line((37.0, 23.2), (39.1, 23.5), stroke: hair)
  line((39.1, 23.5), (39.4, 21.4), stroke: hair)
  // D 处直角标记（CDE）
  line((78.4, 29.2), (80.3, 28.9), stroke: hair)
  line((80.3, 28.9), (80.0, 27.0), stroke: hair)

  // 图中字母（真文字）
  content((6.0, 45.0), text(size: fig-font-size)[T])
  content((33.0, 18.5), text(size: fig-font-size)[A])
  content((49.5, 8.5), text(size: fig-font-size)[B])
  content((69.5, 22.0), text(size: fig-font-size)[C])
  content((76.5, 31.0), text(size: fig-font-size)[D])
  content((91.0, 18.5), text(size: fig-font-size)[E])

  // 图中量得的数值（对应正文 AC = 60 m、DC = 2 m、DE = 6 m），沿线段斜写
  content((52.0, 26.0), trotate(8deg)[#text(size: fig-font-size)[60 m]])
  content((74.0, 30.0), trotate(-10deg)[#text(size: fig-font-size)[2 m]])
  content((84.0, 27.0), trotate(-32deg)[#text(size: fig-font-size)[6 m]])
})

// ---- Fig. 3-2  base line / two directions  (扫描 p.25) ----
// 竖直虚线 direction 1、斜虚线 direction 2、水平实线 base line，
// 三顶点为 far object 与基线两端。
#let fig-3-2() = fig-canvas(100, 80, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let apex = (30, 66)
  let bl = (30, 16)
  let br = (74, 16)

  line(apex, bl, stroke: dash)
  line(apex, br, stroke: dash)
  line(bl, br, stroke: fig-stroke)

  circle(apex, radius: 1.0, fill: fig-ink)
  circle(bl, radius: 1.0, fill: fig-ink)
  circle(br, radius: 1.0, fill: fig-ink)

  content((52, 66), text(size: fig-font-size)[far object])
  content((23, 41), trotate(90deg)[#text(size: fig-font-size)[direction 1]])
  // direction 2 原书沿斜线斜写；为让 pdftotext 文本层可检索，改为水平排布（内容照录）
  content((56, 44), text(size: fig-font-size)[direction 2])
  content((52, 11), text(size: fig-font-size)[base line])
})

// ---- Fig. 3-4  Finding the distance to a near star by geometry.  (扫描 p.26) ----
// 两条「to far star」竖虚线（顶端箭头），near star 在左虚线上；
// 大三角形：竖直边 d、水平基线 b、斜边；相机内相似小三角形：l、s；
// 相机底片两端分别为 image of far star / image of near star。
#let fig-3-4() = fig-canvas(100, 250, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)

  // 外围矩形边框
  rect((2, 248), (98, 2), stroke: hair)

  // 左虚线上段（near star 以上）带向上箭头；右虚线整段带向上箭头
  line((30, 180), (30, 246), stroke: dash, mark: (end: ">"))
  line((72, 73), (72, 246), stroke: dash, mark: (end: ">"))

  // 大三角形：竖直边 d、斜边、水平基线 b
  line((30, 180), (30, 70), stroke: fig-stroke)
  line((30, 180), (70, 73), stroke: fig-stroke)
  line((30, 70), (68, 70), stroke: fig-stroke)

  // near star 黑点
  circle((30, 180), radius: 1.0, fill: fig-ink)

  // 相机（灰底矩形）
  rect((68, 73), (86, 28), fill: fig-ink.lighten(88%), stroke: fig-stroke)

  // 相机内相似小三角形：竖边 l、斜边、底边 s
  line((70, 73), (70, 29), stroke: fig-stroke)
  line((70, 73), (81, 29), stroke: fig-stroke)
  line((70, 29), (81, 29), stroke: fig-stroke)
  circle((70, 29), radius: 1.0, fill: fig-ink)
  circle((81, 29), radius: 1.0, fill: fig-ink)

  // 指示箭头（细线）
  line((88, 82), (78.5, 73.5), stroke: hair, mark: (end: ">"))   // camera
  line((42, 59), (52, 69), stroke: hair, mark: (end: ">"))        // base line
  line((36, 40), (69.5, 48), stroke: hair, mark: (end: ">"))      // length of path
  line((50, 16), (69.5, 28.5), stroke: hair, mark: (end: ">"))    // image of far star
  line((86, 16), (81.5, 28.5), stroke: hair, mark: (end: ">"))    // image of near star

  // 图中文字（真文字）
  content((22, 234), text(size: fig-font-size)[to])
  content((22, 230), text(size: fig-font-size)[far])
  content((22, 226), text(size: fig-font-size)[star])
  content((78, 234), text(size: fig-font-size)[to])
  content((78, 230), text(size: fig-font-size)[far])
  content((78, 226), text(size: fig-font-size)[star])

  content((22, 181), text(size: fig-font-size)[near])
  content((22, 177), text(size: fig-font-size)[star])

  content((18, 140), text(size: fig-font-size)[distance])
  content((18, 136), text(size: fig-font-size)[to near])
  content((18, 132), text(size: fig-font-size)[star])
  content((25, 110), text(size: fig-font-size)[d])
  content((49, 74), text(size: fig-font-size)[b])

  content((28, 58), text(size: fig-font-size)[base line-diameter])
  content((28, 54), text(size: fig-font-size)[of earth's orbit])
  content((90, 84), text(size: fig-font-size)[camera])
  content((26, 42), text(size: fig-font-size)[length of path of])
  content((26, 38), text(size: fig-font-size)[light in camera])
  content((74, 50), text(size: fig-font-size)[l])
  content((75, 32), text(size: fig-font-size)[s])

  content((44, 14), text(size: fig-font-size)[image of])
  content((44, 10), text(size: fig-font-size)[far star])
  content((84, 14), text(size: fig-font-size)[image of])
  content((84, 10), text(size: fig-font-size)[near star])
}, width: 60%)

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
#let fig-3-12() = fig-canvas(100, 160, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dot = (paint: fig-ink, thickness: fig-stroke)
  let tx(body) = text(size: fig-font-size, body)

  // ============ (a) ============
  let sa = 0.082
  let A(x, y) = (3 + x * sa, 160 - y * sa)
  let acx = 570; let acy = 705   // 外弧圆心（裁剪图像素）
  let ro = 600; let ri = 245
  let apt(r, deg) = A(acx + r * calc.cos(deg * 1deg), acy - r * calc.sin(deg * 1deg))
  let arcA(r, d0, d1) = range(41).map(i => apt(r, d0 + (d1 - d0) * i / 40))
  line(..arcA(ro, 140, 40), stroke: dot)
  line(..arcA(ri, 140, 107), stroke: dot)
  line(..arcA(ri, 88, 40), stroke: dot)
  line(apt(ro, 140), apt(ri, 140), stroke: dot)
  line(apt(ro, 40), apt(ri, 40), stroke: dot)
  for i in range(11) {
    let d = 140 - 10 * i
    line(apt(ro, d), apt(ro + 25, d), stroke: hair)
    content(apt(ro + 58, d), tx[#i])
  }
  // 指针（双线）：扫描上自外弧 3 与 4 之间（约 3.1）斜落至内缘
  line(A(362, 143), A(490, 472), stroke: hair)
  line(A(372, 142), A(500, 470), stroke: dot)
  // 指针右侧小尺 0–6
  for i in range(7) {
    let yy = 462 - i * 47.3
    let xx = 372 + (yy - 142) * 128 / 328
    line(A(xx + 2, yy), A(xx + 20, yy), stroke: hair)
    content(A(xx + 38, yy - 2), tx[#i])
  }
  circle(A(400, 282), radius: 1.3, fill: fig-ink)
  content(A(130, 568), tx[(a)])

  // ============ (b) ============
  let sb = 0.105
  let B(x, y) = (13 + x * sb, 106 - y * sb)
  let bl(..pts) = pts.pos().map(p => B(p.at(0), p.at(1)))
  // 左侧壁（外面）与切口
  line(..bl((40, 180), (40, 850), (60, 895), (150, 930)), stroke: dot)
  line(..bl((150, 250), (162, 930)), stroke: dot)
  line(..bl((155, 245), (170, 265)), stroke: hair)
  // 筒口后缘（顶部椭圆后半）
  line(..bl((40, 175), (70, 130), (150, 95), (310, 82), (450, 95), (540, 125), (585, 160)), stroke: dot)
  line(..bl((40, 185), (95, 215), (150, 245)), stroke: dot)
  // 右壁（双线）
  line(..bl((575, 160), (575, 820)), stroke: dot)
  line(..bl((587, 165), (584, 820)), stroke: hair)
  line(..bl((575, 820), (584, 820)), stroke: hair)
  // 顶部竖线 0–8：（x, 线下端 y, 标签 y）
  for p in ((95, 215, 70), (135, 235, 50), (185, 510, 42), (245, 497, 35), (310, 495, 30),
            (370, 497, 35), (435, 505, 42), (490, 520, 55), (528, 540, 62)).enumerate() {
    let i = p.at(0)
    let v = p.at(1)
    line(B(v.at(0), 92 - (v.at(2) - 70) * 0.2 + 0), B(v.at(0), v.at(1)), stroke: hair)
    content(B(v.at(0), v.at(2)), tx[#i])
  }
  // 活塞面（椭圆）及其下的实体
  let ell = range(49).map(i => {
    let a = i * 360deg / 48
    B(368 + 205 * calc.cos(a), 590 - 90 * calc.sin(a))
  })
  line(..ell, close: true, stroke: dot)
  line(..bl((163, 590), (166, 885), (300, 915), (420, 900), (470, 880), (555, 830), (572, 590)), stroke: dot)
  // 径向臂：原点小圆点，刻度 0–3，黑点
  line(B(310, 585), B(465, 525), stroke: dot)
  circle(B(310, 585), radius: 0.5, fill: fig-ink)
  for p in ((1, 375, 568, 375, 595), (2, 418, 552, 418, 580), (3, 460, 535, 458, 560)) {
    line(B(p.at(1), p.at(2)), B(p.at(1) - 3, p.at(2) + 14), stroke: hair)
    content(B(p.at(3), p.at(4)), tx[#p.at(0)])
  }
  content(B(317, 607), tx[0])
  circle(B(403, 533), radius: 1.2, fill: fig-ink)
  // 右侧竖尺 0–9
  for p in ((9, 283), (8, 333), (7, 384), (6, 435), (5, 486), (4, 537), (3, 587), (2, 635), (1, 685), (0, 737)) {
    line(B(585, p.at(1)), B(610, p.at(1)), stroke: hair)
    content(B(632, p.at(1)), tx[#p.at(0)])
  }
  content(B(30, 960), tx[(b)])
})

// ---- Fig. 3-13  measurement of a surface (hand on a grid)  (扫描 p.33) ----
// 扫描：单位方格只在手形轮廓之内（左缘、四指下方的 4 列×若干行），
// 加密细网格（阴影）只在左缘一小块、右侧（第四指与掌右缘）和拇指内。
// 坐标取自 200 dpi 裁剪图像素（y 向下），细网格按轮廓多边形求交裁剪，均为真线条。
#let fig-3-13() = fig-canvas(100, 114, {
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
// 小艇俯视（船头朝右、船尾在左带舷外马达），观测者坐在船中偏上，船长在下方；
// 四支箭头：观测者处左上 45°、垂直向上、右上 45° 三支视线，
// 另有自船长位置沿船头方向（水平向右）一支。坐标按扫描裁剪图像素换算（y 取反）。
#let fig-3-15() = fig-canvas(118, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dot = (paint: fig-ink, thickness: fig-stroke)
  let s = 118 / 891
  let P(x, y) = (x * s, 49.5 - y * s)
  let poly(..pts) = pts.pos().map(p => P(p.at(0), p.at(1)))

  // 船体外形（船头在右端）
  let hull = poly((168, 148), (300, 132), (450, 122), (540, 125), (610, 150),
    (670, 185), (712, 225), (712, 235), (670, 285), (610, 325), (540, 345),
    (450, 350), (300, 340), (172, 322))
  line(..hull, close: true, stroke: dot)
  // 内舷线
  line(..poly((190, 160), (300, 148), (450, 138), (520, 140)), stroke: hair)
  line(..poly((190, 312), (300, 328), (450, 336), (520, 332)), stroke: hair)
  // 风挡
  line(..poly((520, 145), (545, 175), (552, 240), (548, 300), (520, 335)), stroke: hair)
  // 舷外马达（船尾）
  rect(P(115, 222), P(215, 266), radius: 3, stroke: dot)
  line(..poly((130, 244), (205, 244)), stroke: hair)
  // 观测者（上方）：座椅与身体
  line(..poly((420, 190), (445, 150), (475, 165), (460, 210)), close: true, stroke: hair)
  circle(P(480, 170), radius: 15 * s, stroke: dot)
  // 船长（下方）：座椅与身体
  rect(P(420, 258), P(445, 308), stroke: hair)
  circle(P(458, 284), radius: 14 * s, stroke: dot)
  rect(P(492, 262), P(520, 300), stroke: hair)

  // 四支箭头
  let ar = fig-stroke
  line(P(412, 145), P(345, 85), stroke: ar, mark: (end: ">"))   // 左上 45°
  line(P(452, 135), P(452, 40), stroke: ar, mark: (end: ">"))   // 垂直向上
  line(P(490, 160), P(570, 70), stroke: ar, mark: (end: ">"))   // 右上 45°
  line(P(520, 280), P(860, 272), stroke: ar, mark: (end: ">"))  // 船长处沿船头方向
})
