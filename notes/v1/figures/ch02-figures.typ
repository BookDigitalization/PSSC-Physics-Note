// 第 2 章矢量重绘图：图 2-8、2-9、2-10（原书为线条图，坐标取自 150 dpi 页面图上的像素位置）
// 注意：本文件内路径相对于本文件；本文件不依赖 lib.typ。
#import "@preview/cetz:0.4.2": canvas, draw

// ---------- 图 2-8：判断三根柱子的视高（For Problem 1）----------
// 取景框像素 (6,6)-(641,412)；比例 0.02 cm/px
#let fig-2-8() = canvas({
  import draw: *
  let k = 0.02
  let p(x, y) = (x * k, -y * k)
  let w = 1pt
  rect(p(6, 6), p(641, 412), stroke: 1.4pt)
  // 透视线（自左边缘或上边缘出发，向右收拢）
  let ls = (
    ((110, 6), (641, 132)),
    ((300, 6), (641, 132)),
    ((6, 52), (641, 150)),
    ((6, 128), (641, 196)),
    ((6, 200), (641, 222)),
    ((6, 258), (641, 272)),
    ((6, 325), (641, 297)),
    ((6, 380), (641, 318)),
    ((6, 386), (641, 324)),
    ((250, 412), (641, 346)),
    ((330, 412), (641, 355)),
  )
  for l in ls { line(p(..l.at(0)), p(..l.at(1)), stroke: w) }
  // 三根柱子
  let col(x0, y0, x1, y1) = {
    rect(p(x0, y0), p(x1, y1), radius: 0.12, fill: white, stroke: 1.3pt)
  }
  col(170, 170, 198, 392)
  col(346, 145, 370, 372)
  col(514, 128, 538, 350)
  content(p(152, 345), text(size: 10pt, weight: "bold")[1])
  content(p(331, 328), text(size: 10pt, weight: "bold")[2])
  content(p(503, 318), text(size: 10pt, weight: "bold")[3])
})

// ---------- 图 2-9：测量小球下落 6 英寸所需时间的装置（For Problem 14）----------
// 页面截图像素 673×746；比例 0.0205 cm/px
#let fig-2-9() = canvas({
  import draw: *
  let k = 0.0205
  let p(x, y) = (x * k, -y * k)
  let tx(s) = text(size: 7.5pt)[#s]
  rect(p(8, 8), p(630, 740), stroke: 0.8pt)
  // 底座木箱
  line(p(72, 505), p(300, 630), p(305, 715), p(80, 590), close: true, fill: white, stroke: 1pt)
  line(p(300, 630), p(563, 518), p(555, 605), p(305, 715), close: true, fill: white, stroke: 1pt)
  line(p(72, 505), p(180, 462), p(563, 518), p(300, 630), close: true, fill: white, stroke: 1pt)
  // 唱机转盘（两层）与上面的圆片
  circle(p(320, 505), radius: (148 * k, 58 * k), stroke: 1pt, fill: white)
  circle(p(320, 495), radius: (148 * k, 58 * k), stroke: 1pt, fill: white)
  circle(p(320, 488), radius: (146 * k, 56 * k), stroke: 0.6pt)
  // 铁架台立杆
  rect(p(138, 72), p(158, 470), stroke: 1pt, fill: white)
  // 木块立柱（两端各接一块硬质纤维板圆盘）
  rect(p(297, 285), p(340, 490), stroke: 1pt, fill: white)
  line(p(318, 285), p(318, 490), stroke: 0.8pt)
  rect(p(293, 230), p(343, 260), stroke: (dash: "dashed", thickness: 0.7pt))
  rect(p(290, 483), p(345, 497), stroke: 1pt, fill: white)
  // 上圆盘与槽
  circle(p(325, 235), radius: (160 * k, 55 * k), stroke: 1pt, fill: white.transparentize(100%))
  line(p(197, 250), p(262, 264), stroke: 2.6pt, cap: "round")
  rect(p(293, 230), p(343, 260), stroke: (dash: "dashed", thickness: 0.7pt))
  // 管夹
  line(p(140, 155), p(238, 190), stroke: 5pt + white)
  line(p(140, 155), p(238, 190), stroke: 1pt, cap: "round")
  line(p(150, 168), p(244, 196), stroke: 1pt, cap: "round")
  circle(p(232, 194), radius: (14 * k, 9 * k), stroke: 1pt, fill: white)
  circle(p(118, 149), radius: (9 * k, 6 * k), stroke: 1pt)
  // 胶带
  for (x, y, w, h) in ((225, 436, 28, 12), (222, 543, 28, 12), (432, 470, 28, 12), (436, 500, 28, 12)) {
    rect(p(x, y), p(x + w, y + h), fill: black, stroke: none)
  }
  // 切口线
  line(p(345, 487), p(420, 492), p(458, 498), stroke: 1pt)
  // 文字与引线
  let lab(x, y, body) = content(p(x, y), anchor: "north-west", align(left, tx(body)))
  lab(212, 100, [管夹，\ 让球从槽中 \ 落下])
  line(p(208, 158), p(178, 168), stroke: 0.6pt, mark: (end: ">", size: 0.12))
  lab(92, 270, [铁架台])
  lab(235, 237, [槽])
  lab(186, 318, [碳纸圆片叠在 \ 极坐标纸 \ 圆片上])
  line(p(255, 405), p(293, 480), stroke: 0.6pt, mark: (end: ">", size: 0.12))
  lab(405, 298, [硬质纤维板圆盘 \ 固定在木块两端， \ 两盘顶面相距 \ 6 英寸])
  line(p(400, 303), p(375, 270), stroke: 0.6pt, mark: (end: ">", size: 0.12))
  line(p(398, 425), p(385, 428), stroke: 0.6pt, mark: (end: ">", size: 0.12))
  lab(276, 510, [切口，使圆片 \ 能套过立柱])
  line(p(412, 497), p(395, 513), stroke: 0.6pt, mark: (end: ">", size: 0.12))
  lab(487, 508, [胶带])
  line(p(487, 512), p(466, 492), stroke: 0.6pt, mark: (end: ">", size: 0.12))
  lab(80, 648, [唱机转盘])
  line(p(180, 655), p(250, 566), stroke: 0.6pt, mark: (end: ">", size: 0.12))
})

// ---------- 图 2-10：用旋转塑料圆盘“切割”光束（For Problem 18）----------
// 页面截图像素 646×433；比例 0.021 cm/px
#let fig-2-10() = canvas({
  import draw: *
  let k = 0.021
  let p(x, y) = (x * k, -y * k)
  rect(p(8, 8), p(641, 425), stroke: 0.8pt)
  // 光束
  line(p(200, 192), p(510, 143), p(510, 195), p(205, 252), close: true, fill: luma(225), stroke: none)
  for i in range(0, 8) {
    let t = i / 7
    line(p(205, 195 + 55 * t), p(510, 145 + 48 * t), stroke: 0.4pt)
  }
  // 光源
  line(p(45, 215), p(125, 202), stroke: 1pt)
  line(p(45, 275), p(150, 262), stroke: 1pt)
  circle(p(45, 245), radius: (17 * k, 31 * k), stroke: 1pt, fill: white)
  line(p(118, 205), p(150, 262), stroke: 1pt)
  line(p(135, 208), p(160, 258), stroke: 1pt)
  // 狭缝板
  circle(p(198, 220), radius: (63 * k, 82 * k), stroke: 1pt, fill: white.transparentize(100%))
  circle(p(195, 222), radius: (4 * k, 28 * k), stroke: 1pt, fill: black)
  // 屏
  line(p(412, 32), p(614, 57), p(614, 322), p(495, 297), stroke: 1.6pt)
  line(p(412, 32), p(412, 120), stroke: 1.6pt)
  // 塑料圆盘：四个扇形（左上、右下为黑色）
  let cx = 391
  let cy = 257
  let rx = 99
  let ry = 138
  let arc(t0, t1) = range(0, 21).map(i => {
    let t = (t0 + (t1 - t0) * i / 20) * 1deg
    p(cx + rx * calc.cos(t), cy - ry * calc.sin(t))
  })
  line(p(cx, cy), ..arc(90, 180), close: true, fill: black, stroke: none)
  line(p(cx, cy), ..arc(270, 360), close: true, fill: black, stroke: none)
  line(p(cx, cy), ..arc(0, 90), close: true, fill: white, stroke: none)
  line(p(cx, cy), ..arc(180, 270), close: true, fill: white, stroke: none)
  circle(p(cx, cy), radius: (rx * k, ry * k), stroke: 1.3pt)
  line(p(cx, cy - ry), p(cx, cy + ry), stroke: 0.8pt)
  line(p(cx - rx, cy), p(cx + rx, cy), stroke: 0.8pt)
  circle(p(386, 262), radius: 0.13, fill: white, stroke: 0.8pt)
  // 旋转方向箭头
  line(p(312, 150), p(368, 117), stroke: 0.9pt, mark: (end: ">", size: 0.14))
  line(p(445, 398), p(415, 402), stroke: 0.9pt, mark: (end: ">", size: 0.14))
  // 文字
  let tx(s) = text(size: 8pt)[#s]
  content(p(22, 196), anchor: "west", tx[光源])
  content(p(173, 322), anchor: "west", tx[狭缝])
  content(p(248, 376), anchor: "west", tx[塑料圆盘])
  content(p(540, 331), anchor: "west", tx[屏])
})
