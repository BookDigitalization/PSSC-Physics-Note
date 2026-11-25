// Ch.4 插图（figures/ch04-figures.typ）
// 线条图／坐标图一律 CeTZ 矢量重绘；图中文字均为真文字。照片另存 fig4-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），样式常量统一取自 common/series.typ。
// 图来源：原书扫描 p.41–p.46（逐页看图核对，见章文件 // FIG 注释）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// Fig. 4-1（p.41）：重量对体积的正比例直线，过 (1,440)、(2,880)、(3,1320)。
// 扫描：浅灰底板、无带箭头的坐标轴（仅刻度小短线）、粗直线自原点伸至约 W=1500 以上、
// 三个数据点（白边实心点）各有细竖线垂到横轴；横轴刻度数字 1–4，纵轴 300–1500，轴标为粗体。
// 坐标取自 200 dpi 扫描裁图（宽 670 px，1 单位 = 6.7 px）。
#let fig-4-1() = fig-canvas(100, 76, width: 88%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let s = 100 / 670
  let X = v => (v - 10) * s
  let Y = v => (520 - v) * s
  let P = (x, y) => (X(x), Y(y))
  rect(P(10, 10), P(680, 520), fill: rgb("#EDEDED"), stroke: none)
  // 细竖线（数据点垂到横轴）
  line(P(308, 330), P(308, 420), stroke: fig-thin-stroke)
  line(P(407, 215), P(407, 420), stroke: fig-thin-stroke)
  line(P(502, 110), P(502, 420), stroke: fig-thin-stroke)
  // 刻度短线
  line(P(598, 400), P(598, 420), stroke: fig-thin-stroke)
  for wy in (58, 130, 203, 276, 348) {
    line(P(232, wy), P(240, wy), stroke: fig-thin-stroke)
  }
  // 粗直线 W = 440 V
  line(P(213, 420), P(532, 70), stroke: (paint: fig-ink, thickness: 2.4pt))
  for p in ((308, 320), (407, 210), (502, 102)) {
    circle(P(p.at(0), p.at(1)), radius: 8 * s, fill: fig-ink, stroke: (paint: white, thickness: 0.8pt))
  }
  // 刻度数字
  for pr in ((58, "1500"), (130, "1200"), (203, "900"), (276, "600"), (348, "300")) {
    content(P(190, pr.at(0)), text(size: fig-font-size)[#pr.at(1)])
  }
  for pr in ((308, "1"), (407, "2"), (502, "3"), (598, "4")) {
    content(P(pr.at(0), 440), text(size: fig-font-size)[#pr.at(1)])
  }
  // 轴标（粗体）
  content(P(92, 235), angle: 90deg, text(size: fig-font-size, weight: "bold")[Weight (lb.)])
  content(P(445, 487), text(size: fig-font-size, weight: "bold")[Volume (ft³)])
})

// Fig. 4-2（p.42：带方格的两个相似图形，大图线性尺寸 3 倍）
// 坐标取自 200 dpi 扫描裁图（裁剪原点 1040,190；像素 y 向下）：大图为斜置的肾形（长轴自左下向右上，
// 右侧有一凹口），小图在左上角，两者外形相似、线性尺寸 1:3；方格只画在轮廓内。
// 轮廓由控制点经 Catmull-Rom 加密成多边形，网格线按该多边形求交裁剪，均为真线条。
#let fig-4-2() = fig-canvas(100, 94, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let s = 100 / 570
  let X = v => (v - 10) * s
  let Y = v => (570 - v) * s
  let P = (x, y) => (X(x), Y(y))
  let heavy = (paint: fig-ink, thickness: 1.7pt, join: "round")

  // 闭合 Catmull-Rom 加密
  let dense(pts) = {
    let n = pts.len()
    let out = ()
    for i in range(n) {
      let p0 = pts.at(calc.rem(i + n - 1, n))
      let p1 = pts.at(i)
      let p2 = pts.at(calc.rem(i + 1, n))
      let p3 = pts.at(calc.rem(i + 2, n))
      for k in range(8) {
        let t = k / 8
        let t2 = t * t
        let t3 = t2 * t
        let f = c => 0.5 * ((2 * p1.at(c)) + (-p0.at(c) + p2.at(c)) * t
          + (2 * p0.at(c) - 5 * p1.at(c) + 4 * p2.at(c) - p3.at(c)) * t2
          + (-p0.at(c) + 3 * p1.at(c) - 3 * p2.at(c) + p3.at(c)) * t3)
        out.push((f(0), f(1)))
      }
    }
    out
  }
  let cross-h(poly, yy) = {
    let xs = ()
    for i in range(poly.len()) {
      let p = poly.at(i)
      let q = poly.at(calc.rem(i + 1, poly.len()))
      if (p.at(1) <= yy and q.at(1) > yy) or (q.at(1) <= yy and p.at(1) > yy) {
        xs.push(p.at(0) + (yy - p.at(1)) * (q.at(0) - p.at(0)) / (q.at(1) - p.at(1)))
      }
    }
    xs.sorted()
  }
  let cross-v(poly, xx) = {
    let ys = ()
    for i in range(poly.len()) {
      let p = poly.at(i)
      let q = poly.at(calc.rem(i + 1, poly.len()))
      if (p.at(0) <= xx and q.at(0) > xx) or (q.at(0) <= xx and p.at(0) > xx) {
        ys.push(p.at(1) + (xx - p.at(0)) * (q.at(1) - p.at(1)) / (q.at(0) - p.at(0)))
      }
    }
    ys.sorted()
  }
  let draw-fig(ctrl, xs-lines, ys-lines) = {
    let poly = dense(ctrl)
    for yy in ys-lines {
      let xs = cross-h(poly, yy)
      for k in range(0, xs.len() - 1, step: 2) {
        line(P(xs.at(k), yy), P(xs.at(k + 1), yy), stroke: fig-stroke)
      }
    }
    for xx in xs-lines {
      let ys = cross-v(poly, xx)
      for k in range(0, ys.len() - 1, step: 2) {
        line(P(xx, ys.at(k)), P(xx, ys.at(k + 1)), stroke: fig-stroke)
      }
    }
    line(..poly.map(p => P(p.at(0), p.at(1))), close: true, stroke: heavy)
  }

  // 大图
  draw-fig(
    ((407, 61), (460, 67), (507, 87), (540, 117), (560, 153), (565, 200), (557, 240), (540, 277),
     (517, 297), (480, 308), (467, 327), (462, 347), (467, 373), (480, 393), (503, 407), (515, 427),
     (512, 443), (493, 457), (467, 461), (440, 460), (410, 467), (380, 487), (353, 510), (327, 537),
     (293, 557), (260, 563), (227, 560), (193, 547), (170, 520), (160, 480), (155, 433), (155, 393),
     (160, 347), (170, 300), (187, 253), (207, 213), (233, 167), (260, 133), (293, 103), (333, 80),
     (373, 67)),
    (205, 253, 307, 359, 408, 458, 510),
    (113, 161, 212, 263, 313, 363, 413, 465, 515),
  )
  // 小图（线性尺寸为大图的 1/3）
  draw-fig(
    ((100, 30), (127, 35), (143, 53), (152, 73), (148, 97), (137, 110), (120, 119), (123, 133),
     (135, 150), (130, 163), (113, 165), (93, 170), (80, 183), (67, 193), (50, 199), (30, 193),
     (17, 177), (10, 153), (12, 123), (20, 93), (32, 67), (48, 45), (70, 32)),
    (48, 65, 82, 98, 115, 132),
    (50, 67, 83, 100, 117, 133, 150, 167, 183),
  )
})

// Fig. 4-3（p.43：两个相似不规则图形，标 L、M、L'、M'）
// 坐标取自 200 dpi 扫描裁图（裁剪原点 250,150，按 1.4 倍放大网格读取的图像坐标，y 向下）：
// 两个肾形（凹口朝左），各有两条互相垂直的对角线；轮廓由控制点经 Catmull-Rom 加密。
#let fig-4-3() = fig-canvas(100, 74, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let X = v => (v - 65) * 0.1315
  let Y = v => (590 - v) * 0.1315
  let P = (x, y) => (X(x), Y(y))
  let heavy = (paint: fig-ink, thickness: 1.7pt, join: "round")
  let dense(pts) = {
    let n = pts.len()
    let out = ()
    for i in range(n) {
      let p0 = pts.at(calc.rem(i + n - 1, n))
      let p1 = pts.at(i)
      let p2 = pts.at(calc.rem(i + 1, n))
      let p3 = pts.at(calc.rem(i + 2, n))
      for k in range(8) {
        let t = k / 8
        let t2 = t * t
        let t3 = t2 * t
        let f = c => 0.5 * ((2 * p1.at(c)) + (-p0.at(c) + p2.at(c)) * t
          + (2 * p0.at(c) - 5 * p1.at(c) + 4 * p2.at(c) - p3.at(c)) * t2
          + (-p0.at(c) + 3 * p1.at(c) - 3 * p2.at(c) + p3.at(c)) * t3)
        out.push((f(0), f(1)))
      }
    }
    out
  }
  let outline(ctrl) = {
    let poly = dense(ctrl)
    line(..poly.map(p => P(p.at(0), p.at(1))), close: true, stroke: heavy)
  }
  // 小图
  outline(((180, 312), (225, 318), (262, 350), (280, 400), (288, 460), (282, 510), (262, 545),
    (225, 570), (180, 583), (140, 585), (105, 575), (85, 555), (88, 520), (105, 495), (112, 470),
    (100, 445), (80, 415), (75, 385), (85, 360), (110, 335), (145, 318)))
  line(P(105, 345), P(255, 540), stroke: fig-stroke)
  line(P(278, 415), P(88, 555), stroke: fig-stroke)
  content(P(168, 372), text(size: fig-font-size)[$L$])
  content(P(250, 468), text(size: fig-font-size)[$M$])
  // 大图
  outline(((500, 70), (560, 45), (630, 38), (700, 55), (760, 100), (800, 165), (820, 250),
    (815, 340), (795, 430), (750, 500), (690, 545), (620, 573), (545, 583), (480, 568), (437, 545),
    (423, 515), (430, 470), (445, 440), (465, 415), (477, 385), (480, 345), (465, 308), (435, 278),
    (415, 245), (408, 210), (415, 165), (435, 125), (465, 95)))
  line(P(463, 105), P(768, 490), stroke: fig-stroke)
  line(P(803, 238), P(427, 522), stroke: fig-stroke)
  content(P(603, 210), text(size: fig-font-size)[$L'$])
  content(P(743, 345), text(size: fig-font-size)[$M'$])
})

// Fig. 4-4（p.43）：正方形面积对边长的抛物线 A = L²。
// 扫描：浅灰底板、白色网格线（无黑色坐标轴与箭头）、深色粗曲线、四个空心圆 (2,4)、(4,16)、(6,36)、(8,64)，
// 轴标为粗体。坐标取自 200 dpi 扫描裁图（宽 635 px，1 单位 = 6.35 px）。
#let fig-4-4() = fig-canvas(100, 87.4, width: 78%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let s = 100 / 635
  let X = v => (v - 30) * s
  let Y = v => (560 - v) * s
  let P = (x, y) => (X(x), Y(y))
  let wl = (paint: white, thickness: 0.8pt)
  rect(P(30, 5), P(665, 560), fill: rgb("#EDEDED"), stroke: none)
  // 白色网格线
  for gx in (115, 218, 320, 424, 528, 625) {
    line(P(gx, 25), P(gx, 466), stroke: wl)
  }
  for gy in (25, 112, 202, 290, 375, 466) {
    line(P(115, gy), P(625, gy), stroke: wl)
  }
  // 抛物线 A = L²
  let curve = ()
  for i in range(0, 101) {
    let L = i / 10
    curve.push(P(115 + 51 * L, 466 - 4.41 * L * L))
  }
  line(..curve, stroke: (paint: fig-ink, thickness: 1.8pt))
  // 数据点（空心圆）：(2,4)、(4,16)、(6,36)、(8,64)
  for p in ((218, 451), (320, 396), (424, 308), (528, 181)) {
    circle(P(p.at(0), p.at(1)), radius: 8 * s, fill: white, stroke: (paint: fig-ink, thickness: 1.2pt))
  }
  // 刻度数字
  for pr in ((466, "0"), (375, "20"), (290, "40"), (202, "60"), (112, "80"), (25, "100")) {
    content(P(88, pr.at(0)), text(size: fig-font-size)[#pr.at(1)])
  }
  for pr in ((115, "0"), (218, "2"), (320, "4"), (424, "6"), (528, "8"), (622, "10")) {
    content(P(pr.at(0), 488), text(size: fig-font-size)[#pr.at(1)])
  }
  // 轴标（粗体）
  content(P(42, 240), angle: 90deg, text(size: fig-font-size, weight: "bold")[Area in (m²)])
  content(P(370, 522), text(size: fig-font-size, weight: "bold")[Length of Edge in Meters])
})

// Fig. 4-5（p.44）：立方体体积对边长的三次曲线 V = L³。
// 扫描：浅灰底板、白色网格线（无黑色坐标轴与箭头）、深色粗曲线、空心圆 (0,0)、(2,8)、(3,27)、(4,64)
// （x=1 处无圈），轴标粗体。坐标取自 200 dpi 扫描裁图（宽 650 px，1 单位 = 6.5 px）。
#let fig-4-5() = fig-canvas(100, 100.8, width: 68%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let s = 100 / 650
  let X = v => v * s
  let Y = v => (670 - v) * s
  let P = (x, y) => (X(x), Y(y))
  let wl = (paint: white, thickness: 0.8pt)
  rect(P(0, 15), P(650, 670), fill: rgb("#EDEDED"), stroke: none)
  // 白色网格线（横每 10、纵每 1）
  for gx in (175, 277, 381, 482, 582) {
    line(P(gx, 41), P(gx, 575), stroke: wl)
  }
  for gv in range(0, 8) {
    line(P(175, 575 - 7.62 * 10 * gv), P(582, 575 - 7.62 * 10 * gv), stroke: wl)
  }
  // 三次曲线 V = L³
  let curve = ()
  for i in range(0, 41) {
    let L = i / 10
    curve.push(P(175 + 101.75 * L, 575 - 7.62 * L * L * L))
  }
  line(..curve, stroke: (paint: fig-ink, thickness: 1.8pt))
  // 数据点（空心圆）：(0,0)、(2,8)、(3,27)、(4,64)；x=1 处原书无圈
  for p in ((175, 575), (381, 517), (482, 373), (582, 81)) {
    circle(P(p.at(0), p.at(1)), radius: 8 * s, fill: white, stroke: (paint: fig-ink, thickness: 1.2pt))
  }
  // 刻度数字
  for pr in ((501, "10"), (421, "20"), (347, "30"), (272, "40"), (196, "50"), (117, "60"), (38, "70")) {
    content(P(150, pr.at(0)), text(size: fig-font-size)[#pr.at(1)])
  }
  for pr in ((175, "0"), (277, "1"), (381, "2"), (482, "3"), (582, "4")) {
    content(P(pr.at(0), 603), text(size: fig-font-size)[#pr.at(1)])
  }
  // 轴标（粗体）
  content(P(88, 300), angle: 90deg, text(size: fig-font-size, weight: "bold")[Volume (m³)])
  content(P(375, 645), text(size: fig-font-size, weight: "bold")[Length (m)])
})

// Fig. 4-6（p.45）：点光源反平方定律的锥形光束示意图。
// 坐标取自 200 dpi 扫描裁图（裁剪原点 600,1520；像素 y 向下，1 单位 = 10 px）：
// 自 P 射出的 4 条粗射线（上两条长，下一条长、一条短至 x≈428）、一条独立短线（x 518–797）、
// 两条带粗箭头的水平线（线中嵌 6m、12m），两条弯箭头引线分别指向 4 m²、16 m²。
#let fig-4-6() = fig-canvas(100, 38, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let X = v => (v - 35) * 0.1
  let Y = v => (460 - v) * 0.1
  let P = (x, y) => (X(x), Y(y))
  let heavy = (paint: fig-ink, thickness: 1.5pt)
  let tb(body) = text(size: fig-font-size, weight: "bold", body)
  let o = P(55, 245)
  // 射线
  line(o, P(863, 85), stroke: heavy)
  line(o, P(1020, 148), stroke: heavy)
  line(o, P(428, 288), stroke: heavy)
  line(o, P(1017, 443), stroke: heavy)
  line(P(518, 298), P(797, 328), stroke: heavy)
  // 点光源 P
  circle(o, radius: 0.55, fill: fig-ink)
  content(P(37, 240), tb[P])
  // 距离：带粗箭头的水平线，文字嵌在线中
  line(o, P(465, 248), stroke: heavy, mark: (end: ">", fill: fig-ink))
  line(P(518, 248), P(875, 250), stroke: heavy, mark: (end: ">", fill: fig-ink))
  content(P(310, 247), box(fill: white, inset: (x: 1pt), tb[6m]))
  content(P(655, 247), box(fill: white, inset: (x: 1pt), tb[12m]))
  // 面积标注：文字 + 弯箭头引线
  content(P(365, 130), tb[4 m²])
  bezier(P(372, 148), P(445, 190), P(375, 180), P(410, 190), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  content(P(735, 82), tb[16 m²])
  bezier(P(745, 95), P(822, 154), P(755, 140), P(790, 155), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
})

// Fig. 4-7（p.46）：反平方关系的坐标曲线图，强度 I 对距离 d。
// 扫描：浅灰底板、白色方格线（每 5 m、每 0.1 强度）、无黑色坐标轴与箭头、深色粗曲线、
// 五个实心数据点 (10 m, I₁)、(20 m, 1/4 I₁)、(30 m, 1/9 I₁)、(40 m, 1/16 I₁)、(50 m, 1/25 I₁)，
// 纵轴刻度 1 与 0，横轴 0/10/20/30/40/50，轴标粗体。坐标取自 200 dpi 扫描裁图（宽 645 px，1 单位 = 6.45 px）。
#let fig-4-7() = fig-canvas(100, 80, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let s = 100 / 645
  let X = v => v * s
  let Y = v => (540 - v) * s
  let P = (x, y) => (X(x), Y(y))
  let wl = (paint: white, thickness: 0.8pt)
  rect(P(0, 25), P(645, 540), fill: rgb("#EDEDED"), stroke: none)
  // 白色方格线
  for k in range(0, 12) {
    line(P(150 + 40.25 * k, 60), P(150 + 40.25 * k, 463), stroke: wl)
  }
  for k in range(0, 11) {
    line(P(150, 463 - 40.3 * k), P(600, 463 - 40.3 * k), stroke: wl)
  }
  // 反平方曲线 I/I₁ = (10/d)²
  let curve = ()
  for i in range(0, 81) {
    let d = 10 + i * 0.5
    curve.push(P(150 + 8.05 * d, 463 - 403 * (100 / (d * d))))
  }
  line(..curve, stroke: (paint: fig-ink, thickness: 1.8pt))
  // 数据点（实心）
  for dd in (10, 20, 30, 40, 50) {
    circle(P(150 + 8.05 * dd, 463 - 403 * (100 / (dd * dd))), radius: 8 * s, fill: fig-ink, stroke: none)
  }
  // 数据点标注
  content(P(254, 77), text(size: fig-font-size)[I#sub[1]])
  content(P(340, 362), text(size: fig-font-size)[1/4 I#sub[1]])
  content(P(427, 410), text(size: fig-font-size)[1/9 I#sub[1]])
  content(P(504, 412), text(size: fig-font-size)[1/16 I#sub[1]])
  content(P(600, 444), text(size: fig-font-size)[1/25 I#sub[1]])
  // 刻度数字
  for pr in ((150, "0"), (227, "10"), (308, "20"), (390, "30"), (471, "40"), (552, "50")) {
    content(P(pr.at(0), 486), text(size: fig-font-size)[#pr.at(1)])
  }
  content(P(131, 463), text(size: fig-font-size)[0])
  content(P(133, 60), text(size: fig-font-size)[1])
  // 轴标（粗体）
  content(P(104, 227), angle: 90deg, text(size: fig-font-size, weight: "bold")[Intensity])
  content(P(335, 521), text(size: fig-font-size, weight: "bold")[Distance (m)])
})
