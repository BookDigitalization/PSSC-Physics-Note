// Ch.9 插图（Fig. 9-2 … Fig. 9-17）——线条图／坐标图／示意图，CeTZ 矢量重绘。
// 全部按 200 dpi 整页图 + 局部放大图逐字读取（扫描页 p.162–p.177）。
// 图中文字、数字、字母一律为真文字；阴影灰度、虚线样式在本文件内用 fig-* 常量派生。
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；画布按 width/w 自动缩放。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// cetz.draw 的 rotate 是坐标变换，会把 Typst 内置 rotate 遮蔽；存成 rot 专用于竖排轴标。
#let rot = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")

// ---------------------------------------------------------------------------
// Fig. 9-2 (p.162) 房间中氧气分子的小立方体；右侧放大一对氧分子。
// 图中标注：立方体棱长 5 × 10⁻⁹ m、分子直径 2.4 × 10⁻¹⁰ m；立方体内 3 个分子。
// 原图为「线条＋半色调分子」混合图；线条与两处尺寸数字均须为真文字，故 CeTZ 重绘。
// ---------------------------------------------------------------------------
#let fig-9-2() = fig-canvas(64, 59, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = (x / 10, 59 - y / 10)
  let dd = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dash-dotted")
  let tx(t) = text(size: fig-font-size)[#t]

  rect((0, 0), (64, 59), fill: fig-ink.lighten(90%), stroke: none)

  // 立方体：顶面、三条前棱（实线）、被遮挡的后棱（点划线）
  line(P(70, 138), P(290, 88), P(455, 152), P(230, 213), close: true, stroke: fig-stroke)
  line(P(70, 138), P(75, 365), P(230, 478), P(452, 395), P(455, 152), stroke: fig-stroke)
  line(P(230, 213), P(230, 478), stroke: fig-stroke)
  line(P(290, 88), P(290, 320), stroke: dd)
  line(P(75, 365), P(290, 320), P(452, 395), stroke: dd)

  // 立方体内的 3 个氧分子（很小的双球）
  for (x, y, a) in ((185, 132, 15deg), (350, 220, -30deg), (252, 372, 80deg)) {
    let dx = 5 * calc.cos(a)
    let dy = 5 * calc.sin(a)
    circle(P(x - dx, y + dy), radius: 0.5, stroke: fig-thin-stroke, fill: white)
    circle(P(x + dx, y - dy), radius: 0.5, stroke: fig-thin-stroke, fill: white)
  }

  // 棱长尺寸线 5 × 10^-9 m
  line(P(230, 478), P(230, 535), stroke: dd)
  line(P(452, 395), P(452, 455), stroke: dd)
  line(P(235, 527), P(300, 503), stroke: fig-thin-stroke, mark: (start: ">", fill: fig-ink))
  line(P(392, 470), P(447, 448), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  content(P(345, 482), tx[$5 times 10^(-9) thin "m"$])

  // 右侧放大的氧分子与直径 2.4 × 10^-10 m
  circle(P(540, 280), radius: (2.6, 2.1), fill: white, stroke: fig-stroke)
  circle(P(565, 280), radius: (2.6, 2.1), fill: white, stroke: fig-stroke)
  line(P(518, 322), P(587, 322), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  line(P(545, 326), P(532, 347), stroke: fig-thin-stroke)
  content(P(550, 370), tx[$2.4 times 10^(-10) thin "m"$])
})

// ---------------------------------------------------------------------------
// Fig. 9-3 (p.163) 容器内气体分子沿虚线折线路径运动、彼此及与器壁碰撞。
// 原图无文字标注；黑点为分子，虚线为运动路径，折点在器壁处反弹。
// ---------------------------------------------------------------------------
#let fig-9-3() = fig-canvas(65, 56, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = (x / 10, 56 - y / 10)
  let ds = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  // 在线段 p→q 的 t 处画一个沿 p→q 方向的实心小箭头
  let arr(p, q, t) = {
    let dx = q.at(0) - p.at(0)
    let dy = q.at(1) - p.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / l
    let uy = dy / l
    let cx = p.at(0) + dx * t
    let cy = p.at(1) + dy * t
    line(P(cx + ux * 9, cy + uy * 9), P(cx - ux * 7 - uy * 5, cy - uy * 7 + ux * 5),
         P(cx - ux * 7 + uy * 5, cy - uy * 7 - ux * 5), close: true, fill: fig-ink, stroke: none)
  }
  // 画一条折线路径，ts 为各段箭头位置（none 表示该段无箭头）
  let path(pts, ts) = {
    line(..pts.map(p => P(..p)), stroke: ds)
    for i in range(ts.len()) {
      let t = ts.at(i)
      if t != none {
        for tt in (if type(t) == array { t } else { (t,) }) { arr(pts.at(i), pts.at(i + 1), tt) }
      }
    }
  }

  // 双层器壁
  rect(P(8, 15), P(640, 552), stroke: fig-stroke, fill: none)
  rect(P(22, 32), P(626, 538), stroke: fig-stroke, fill: none)

  path(((162, 88), (80, 35), (25, 88), (77, 135)), (0.6, 0.5, 0.45))
  path(((137, 157), (224, 112)), (0.55,))
  path(((302, 120), (320, 35), (345, 127)), (0.55, 0.5))
  path(((462, 80), (626, 108), (478, 152)), (0.45, 0.55))
  path(((418, 160), (530, 245)), (0.6,))
  path(((338, 345), (440, 233)), (0.4,))
  path(((52, 182), (25, 235), (77, 295)), (none, 0.5))
  path(((203, 205), (280, 343)), ((0.2, 0.8),))
  path(((275, 212), (203, 342)), ((0.35, 0.8),))
  path(((90, 378), (203, 430)), (0.5,))
  path(((38, 512), (120, 533), (213, 485)), (0.45, 0.55))
  path(((313, 398), (325, 537)), (0.5,))
  path(((325, 537), (336, 400)), (0.5,))
  path(((385, 418), (478, 392), (538, 315)), (0.45, 0.5))
  path(((478, 392), (560, 460)), (0.5,))
  path(((458, 487), (478, 392)), (0.5,))

  // 分子
  for (x, y) in ((77, 135), (224, 112), (345, 127), (478, 152), (530, 245), (440, 233), (77, 295), (203, 342),
                 (280, 343), (538, 315), (560, 460), (336, 400), (203, 430), (213, 485)) {
    circle(P(x, y), radius: 1.15, fill: fig-ink, stroke: none)
  }
})

// ---------------------------------------------------------------------------
// Fig. 9-4 (p.164) 两个面积不同的活塞：左活塞面积为右侧四倍，承载四倍书本。
// 原图只画书脊数字（1–5 与 1），无其它文字；书本与气体区域为图示。
// ---------------------------------------------------------------------------
#let fig-9-4() = image("/books/pssc-physics-2e/figures/fig9-4.png", width: 62%)

// ---------------------------------------------------------------------------
// Fig. 9-5 (p.164) U 形水银管：右侧球形容器 V₀，阀门开启，两侧水银面等高。
// 图中标注：V₀、mercury、valve open。
// ---------------------------------------------------------------------------
// Fig. 9-5 / 9-6 共用：U 形管（左侧细长开口管）接 V0 容器与阀门；管内水银以粗线表示。
// 坐标取自扫描裁图像素（x, y 向下），P() 转为画布坐标。
#let u-tube-fig(shut: false, left-top: 290, dy: 0, extra: false) = fig-canvas(70, 51, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, 51 - y / 10)
  let bold(t) = text(size: fig-font-size, weight: "bold")[#t]
  let cx = 210
  let cy = 380
  let arc-pts(r, a0, a1) = range(0, 41).map(i => {
    let a = a0 + (a1 - a0) * i / 40
    P(cx + r * calc.cos(a * 1deg), cy + r * calc.sin(a * 1deg))
  })
  // 管壁：外、内两层
  for (r, xl, xr) in ((123, 87, 333), (104, 106, 314)) {
    line(P(xl, 28), P(xl, cy), ..arc-pts(r, 180, 0).slice(1, -1), P(xr, cy), P(xr, 315), stroke: fig-stroke)
  }
  // 左管口小凸缘
  rect(P(83, 20), P(110, 28), stroke: fig-stroke, fill: none)
  // 水银（粗线）：左柱 → U 形底 → 右柱 → 容器底部
  line(P(97, left-top), P(97, cy), ..arc-pts(113, 180, 0).slice(1, -1), P(323, cy), P(323, 305),
       stroke: (paint: fig-ink, thickness: 2.4pt))
  // V0 容器（双层壁）与底部水银层
  rect(P(192, 235), P(440, 315), radius: 1.2, stroke: fig-stroke, fill: none)
  rect(P(199, 242), P(433, 308), radius: 0.8, stroke: fig-thin-stroke, fill: none)
  rect(P(203, 285), P(432, 305), fill: fig-ink, stroke: none)
  rect(P(314, 311), P(333, 318), fill: white, stroke: none)
  content(P(300, 262), bold[V#sub[0]])
  // 阀门
  line(P(440, 255), P(450, 257 + dy), stroke: fig-stroke)
  rect(P(450, 248 + dy), P(518, 266 + dy), stroke: fig-stroke, fill: white)
  if shut {
    rect(P(480, 222 + dy), P(492, 248 + dy), stroke: fig-stroke, fill: fig-ink)
  } else {
    line(P(472, 248 + dy), P(472, 236 + dy), stroke: fig-stroke)
    rect(P(458, 224 + dy), P(486, 236 + dy), radius: 0.6, stroke: fig-stroke, fill: white)
  }
  if extra {
    // 额外高度：上下短横线、带箭头的竖线与引线
    line(P(128, 221), P(152, 221), stroke: fig-thin-stroke)
    line(P(128, 295), P(152, 295), stroke: fig-thin-stroke)
    line(P(140, 221), P(140, 295), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
    line(P(148, 262), P(250, 188), stroke: fig-thin-stroke)
    content(P(305, 178), bold[extra height])
  }
  line(P(338, 368), P(356, 368), stroke: fig-thin-stroke)
  content(P(405, 368), bold[mercury])
  if shut {
    content(P(560, 232), bold[valve shut])
  } else {
    content(P(560, 218), bold[valve open])
  }
})

#let fig-9-5() = u-tube-fig(shut: false, left-top: 290)

#let fig-9-6() = u-tube-fig(shut: true, left-top: 221, dy: -10, extra: true)

// ---------------------------------------------------------------------------
// Fig. 9-7 (p.165) 附加压强 vs 单位体积分子数：直线过原点，
// 数据点 (0,0)、(0.6,20)、(1.4,40)、(2.2,60)、(2.9,80)（空心圆）。
// 纵轴 Pressure (cm of mercury)：0/20/40/60/80；横轴 0–3.0 ×10²⁵。
// ---------------------------------------------------------------------------
#let fig-9-7() = fig-canvas(106, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let bold(t) = text(size: fig-font-size, weight: "bold")[#t]
  // 扫描上无坐标轴线，只有刻度数字、轴标题与一条粗直线（过原点）
  for v in (0, 20, 40, 60, 80) {
    content((13, 8 + v * 0.55), bold[#v])
  }
  for (t, lbl) in ((0, [0]), (1, [1.0]), (2, [2.0]), (3, [3.0])) {
    content((16 + t * 24, 4.5), bold[#lbl])
  }
  content((98, 4.5), text(size: fig-font-size, weight: "bold")[$times 10^25$])
  content((5, 31), rot(90deg, bold[Pressure (cm of mercury)]))
  content((53, 0.2), bold[Number of molecules per m#super[3]])

  line((16, 8), (16 + 2.72 * 24, 8 + 80 * 0.55), stroke: 2.2pt + fig-ink)
  for (x, v) in ((0.66, 19.5), (1.36, 40), (2.05, 60), (2.72, 80)) {
    circle((16 + x * 24, 8 + v * 0.55), radius: 0.9, fill: white, stroke: fig-stroke)
  }
})

// ---------------------------------------------------------------------------
// Fig. 9-8 (p.166) 活塞圆筒上叠书：筒壁刻度 0–100，气体柱高随载荷变化。
// 原图刻度数字 0/10/…/100 为真文字；书本仅画轮廓与书脊。
// ---------------------------------------------------------------------------
#let fig-9-8() = image("/books/pssc-physics-2e/figures/fig9-8.png", height: 10.5cm)

// ---------------------------------------------------------------------------
// Fig. 9-9 (p.167) Boyle 定律曲线：方格纸上 N/V 随压载书本数 0–5 略升的直线。
// 纵轴 N/V（无刻度数字），横轴 Mass pressing down (number of books)：0–5。
// ---------------------------------------------------------------------------
#let fig-9-9() = fig-canvas(100, 90, width: 66%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // V2 复核：扫描方格纸为 10 列 × 11 行近正方格（每 0.5 本一格），止于第 5 本。
  for i in range(0, 11) {
    let x = 16 + i * 6
    line((x, 10), (x, 76), stroke: fig-thin-stroke)
  }
  for j in range(0, 12) {
    let y = 10 + j * 6
    line((16, y), (76, y), stroke: fig-thin-stroke)
  }

  for t in range(0, 6) {
    let xx = 16 + t * 12
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((46, 1.5), text(size: fig-font-size)[Mass pressing down \ (number of books)])
  content((10, 43), rot(90deg, text(size: fig-font-size)[N/V]))

  // 直线：书本数 0 时 N/V 不为零（大气压），随载荷近似线性上升；扫描起点高 0.55、5 本处 0.82（占方格高）。
  line((16, 46.3), (76, 64.1), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 9-10 (p.168，顶部通栏) 三条温标：基本气体温标、开氏温标、摄氏温标，
// 下方 physical scale 与十个物质相变点方框。刻度数字、方框文字均为真文字。
// ---------------------------------------------------------------------------
#let fig-9-10() = fig-canvas(142, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = (x / 10, (460 - y) / 10)
  let bold(sz, t) = text(size: sz, weight: "bold")[#t]
  let lab(x, y, t) = content(P(x, y), bold(6pt, t))
  let tick(x, y, h) = line(P(x, y - h), P(x, y + h), stroke: fig-thin-stroke)

  // 贯穿各温标的两条竖线：冰点 (0°C) 与水沸点 (100°C)
  line(P(720, 60), P(720, 378), stroke: fig-stroke)
  line(P(953, 60), P(953, 378), stroke: fig-stroke)

  // 基本气体温标 0–5.00 ×10^-24（每 1.00 = 225 px）
  line(P(90, 48), P(1215, 48), stroke: fig-stroke)
  for i in range(0, 21) {
    let x = 90 + i * 56.25
    tick(x, 48, if calc.rem(i, 4) == 0 { 9 } else if calc.rem(i, 2) == 0 { 7 } else { 4 })
  }
  for (v, t) in ((0, [0]), (0.5, [0.50]), (1, [1.00]), (1.5, [1.50]), (2, [2.00]), (2.5, [2.50]), (3, [3.00]),
                 (3.5, [3.50]), (4, [4.00]), (4.5, [4.50]), (5, [5.00])) {
    lab(90 + v * 225 - (if v == 5 { 25 } else { 0 }), 20, t)
  }
  lab(1310, 28, [$times 10^(-24)$])
  lab(1310, 62, [cm. mercury])
  line(P(1245, 78), P(1375, 78), stroke: fig-thin-stroke)
  lab(1310, 97, [molec./m#super[3]])

  // 开氏温标（每 100 K = 233 px）
  line(P(90, 150), P(1215, 150), stroke: fig-stroke)
  for i in range(0, 10) {
    tick(90 + i * 116.5, 150, if calc.rem(i, 2) == 0 { 8 } else { 5 })
  }
  for (v, t) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400]), (450, [450])) {
    lab(90 + v * 2.33, 127, t)
  }
  lab(1255, 150, [°K])

  // 摄氏温标
  line(P(90, 235), P(1215, 235), stroke: fig-stroke)
  for i in range(0, 10) {
    tick(90 + i * 116.5 - (if i == 0 { 0 } else { 0 }), 235, if calc.rem(i, 2) == 0 { 8 } else { 5 })
  }
  for (v, t) in ((-273, [−273]), (-200, [−200]), (-100, [−100]), (0, [0]), (100, [100]), (200, [200])) {
    lab(726 + v * 2.33, 210, t)
  }
  lab(1262, 233, [°C])

  // 物理量变化点（physical scale）与各方框
  line(P(90, 298), P(1215, 298), stroke: fig-stroke)
  lab(1285, 280, [physical])
  lab(1285, 308, [scale])
  let boxes = (
    (95, 55, 135, 378, [Helium \ boils]), (213, 165, 262, 378, [Oxygen \ melts]),
    (295, 263, 375, 378, [Oxygen \ boils]), (538, 433, 553, 320, [Dry Ice \ vaporizes, \ Ammonia \ melts]),
    (642, 572, 670, 378, [Ammonia \ boils]), (720, 688, 752, 378, [Ice \ melts]),
    (865, 783, 897, 378, [Potassium \ melts]), (953, 912, 992, 378, [Water \ boils]),
    (1152, 1108, 1198, 378, [Lithium \ melts]),
  )
  for (x, x0, x1, y0, t) in boxes {
    line(P(x, 298), P(x, y0), stroke: fig-stroke)
    circle(P(x, 298), radius: 0.22, fill: fig-ink, stroke: none)
    rect(P(x0, y0), P(x1, 447), fill: white, stroke: fig-stroke)
    content(P((x0 + x1) / 2, (y0 + 447) / 2), bold(5.2pt, t))
  }
})

// ---------------------------------------------------------------------------
// Fig. 9-11 (p.170) 分子速度测量装置：oven、三道狭缝、revolving cylinder。
// 虚线为分子束路径；图中英文标注为真文字。来源：O. Oldenberg。
// ---------------------------------------------------------------------------
#let fig-9-11() = fig-canvas(66, 30, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = (x / 10, (300 - y) / 10)
  let bold(t) = text(size: fig-font-size, weight: "bold")[#t]
  let thick = 1.8pt + fig-ink
  let ds = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let ah = (end: ">", fill: fig-ink)

  // 外壳（真空容器）与第二狭缝所在的隔板
  rect(P(33, 88), P(648, 285), radius: 3.2, stroke: fig-stroke, fill: none)
  line(P(383, 88), P(383, 285), stroke: fig-stroke)
  line(P(383, 105), P(383, 178), stroke: thick)
  line(P(383, 192), P(383, 278), stroke: thick)

  // 炉 (oven)
  rect(P(68, 163), P(152, 212), stroke: thick, fill: none)
  content(P(110, 145), bold[oven])

  // 自炉口射出的虚线束（中心一条带箭头并穿过第三狭缝）
  for y in (108, 160, 200, 255, 280) {
    line(P(156, 188), P(381, y), stroke: ds)
  }
  line(P(156, 188), P(361, 188), stroke: ds, mark: ah)
  line(P(381, 188), P(628, 188), stroke: ds)

  // 旋转圆筒（左侧留出第三狭缝缺口）
  let cx = 535
  let cy = 188
  let r = 98
  let arc-pts(a0, a1) = range(0, 61).map(i => {
    let a = a0 + (a1 - a0) * i / 60
    P(cx + r * calc.cos(a * 1deg), cy - r * calc.sin(a * 1deg))
  })
  line(..arc-pts(188, 532), stroke: thick)

  // 标注与带箭头的弯引线
  content(P(165, 52), bold[1st slit])
  bezier(P(165, 68), P(154, 184), P(135, 125), stroke: fig-stroke, mark: ah)
  content(P(337, 52), bold[2nd slit])
  bezier(P(325, 68), P(380, 184), P(335, 150), stroke: fig-stroke, mark: ah)
  content(P(477, 52), bold[3rd slit])
  bezier(P(468, 68), P(437, 184), P(420, 120), stroke: fig-stroke, mark: ah)
  content(P(613, 40), bold[revolving \ cylinder])
  line(P(583, 62), P(556, 94), stroke: fig-stroke, mark: ah)
})

// ---------------------------------------------------------------------------
// Fig. 9-14a (p.173) 布朗运动演示装置：钟罩内悬镜、光源、相机、真空泵。
// 三联图中 (a) 为线条装置图（(b)(c) 为光斑径迹照片，见位图版）。
// 图中标注：light source、mirror、camera、to vacuum pump（真文字）。
// ---------------------------------------------------------------------------
#let fig-9-14a() = image("/books/pssc-physics-2e/figures/fig9-14a.png", width: 85%)

// ---------------------------------------------------------------------------
// Fig. 9-16 (p.176, For Problem 14) 水银气压计：封闭竖管内水银柱与下方水银皿。
// 图中标注：empty (no air)、h = ?、mercury（真文字）。原图有外框。
// ---------------------------------------------------------------------------
#let fig-9-16() = fig-canvas(63, 82, width: 52%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = ((x - 70) / 10, (840 - y) / 10)
  let bold(t) = text(size: fig-font-size, weight: "bold")[#t]
  let ah = (end: ">", fill: fig-ink)

  // 外框（图框）与地面线
  rect(P(82, 35), P(675, 832), stroke: fig-stroke, fill: none)
  line(P(153, 823), P(630, 823), stroke: fig-stroke)

  // 玻璃管（顶端封闭、圆顶）与管内水银柱
  line(P(391, 760), P(391, 95), stroke: fig-stroke)
  line(P(418, 760), P(418, 95), stroke: fig-stroke)
  bezier(P(391, 95), P(418, 95), P(391, 70), P(418, 70), stroke: fig-stroke)
  rect(P(398, 180), P(412, 790), fill: fig-ink, stroke: none)

  // 水银槽（开口小杯）及槽内水银
  line(P(335, 742), P(315, 742), P(315, 825), P(508, 825), P(508, 742), P(485, 742), stroke: fig-stroke)
  rect(P(322, 765), P(392, 815), radius: 1.2, fill: fig-ink, stroke: none)
  rect(P(418, 765), P(500, 815), radius: 1.2, fill: fig-ink, stroke: none)

  // 高度 h：上端横线、向上与向下箭头、中间文字
  line(P(425, 178), P(478, 178), stroke: fig-thin-stroke)
  line(P(452, 430), P(452, 182), stroke: fig-thin-stroke, mark: ah)
  line(P(452, 460), P(452, 762), stroke: fig-thin-stroke, mark: ah)
  content(P(465, 445), bold[h = ?])

  // 标注
  content(P(298, 105), bold[empty])
  content(P(298, 135), bold[(no air)])
  bezier(P(345, 108), P(404, 140), P(385, 112), stroke: fig-thin-stroke, mark: ah)
  content(P(562, 687), bold[mercury])
  bezier(P(522, 688), P(478, 755), P(490, 690), stroke: fig-thin-stroke, mark: ah)
})

// ---------------------------------------------------------------------------
// Fig. 9-17 (p.177, For Problem 29) 钟形曲线：纵轴 Number of trials，
// 横轴 Start 与 Net distance in one direction moved in a given time；原点 0。
// ---------------------------------------------------------------------------
#let fig-9-17() = fig-canvas(62, 40, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = ((x - 40) / 10, (395 - y) / 10)
  let bold(t) = text(size: fig-font-size, weight: "bold")[#t]

  // 坐标轴（无箭头）：纵轴粗线、横轴
  line(P(73, 20), P(73, 292), stroke: 1.6pt + fig-ink)
  line(P(73, 292), P(640, 292), stroke: 1.6pt + fig-ink)
  // 钟形曲线（高斯）
  line(..range(125, 611, step: 5).map(x => {
    let z = (x - 360) / 72
    P(x, 292 - 267 * calc.exp(-z * z / 2))
  }), stroke: 2.2pt + fig-ink)
  line(P(362, 270), P(362, 292), stroke: 1.2pt + fig-ink)

  content(P(62, 292), bold[0])
  content(P(52, 150), rot(90deg, bold[Number of trials]))
  content(P(362, 308), bold[Start])
  content(P(365, 348), bold[Net distance in one direction])
  content(P(365, 380), bold[moved in a given time])
})

