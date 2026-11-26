// Ch.19 (Newton's Law of Motion) CeTZ 线条图 —— 扫描页 p.318–p.334。
// 实验装置／运动示意图／坐标图／矢量图一律矢量重绘；照片与雕版/写实插图另存 fig19-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

// 文字标注（真文字）
#let lab(p, body, angle: 0deg) = cetz.draw.content(p, text(size: fig-font-size)[#body], angle: angle)
// 虚线样式
#let dashy = (paint: fig-ink, dash: "dashed")
// 示意小球
#let ball(p, r: 2.2) = cetz.draw.circle(p, radius: r, stroke: fig-stroke, fill: white)

// ---------------------------------------------------------------------------
// Fig. 19-3 (p.320) 三幅斜面运动示意：下坡加速 / 上坡减速 / 水平面是否变速。
// ---------------------------------------------------------------------------
#let fig-19-3() = fig-canvas(150, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（1500×420 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (420 - y) / 10)
  let ball19(x, y) = {
    circle(P(x, y), radius: 2.8, stroke: fig-stroke, fill: white)
    for dy in (-12, 0, 12) {
      line(P(x - 55, y + dy), P(x - 32, y + dy * 0.6 - 2), stroke: fig-thin-stroke)
    }
  }
  let aframe(top, base-l, base-r, bar) = {
    line(P(..top), P(..base-l), stroke: fig-stroke)
    line(P(..top), P(..base-r), stroke: fig-stroke)
    let f(y) = {
      let t = (y - top.at(1)) / (base-l.at(1) - top.at(1))
      (top.at(0) + (base-l.at(0) - top.at(0)) * t, top.at(0) + (base-r.at(0) - top.at(0)) * t)
    }
    for y in (bar, bar + 14) {
      let (a, b) = f(y)
      line(P(a, y), P(b, y), stroke: fig-stroke)
    }
  }
  let ramp(a, b) = {
    line(P(..a), P(..b), stroke: fig-stroke)
    line(P(a.at(0), a.at(1) + 7), P(b.at(0), b.at(1) + 7), stroke: fig-stroke)
  }

  // 左：下坡
  line(P(90, 380), P(580, 380), stroke: fig-stroke)
  line(P(170, 372), P(355, 372), stroke: fig-thin-stroke)
  aframe((125, 240), (108, 375), (165, 375), 318)
  ramp((110, 232), (450, 345))
  ball19(155, 207)
  line(P(150, 198), P(320, 275), stroke: fig-stroke, mark: (end: ">"))
  content(P(150, 90), anchor: "west", text(size: fig-font-size)[slope downward \ motion downward \ speed increases])

  // 中：上坡
  line(P(540, 240), P(1000, 240), stroke: fig-stroke)
  line(P(905, 235), P(995, 235), stroke: fig-thin-stroke)
  aframe((942, 135), (912, 238), (985, 238), 190)
  ramp((622, 238), (985, 108))
  ball19(630, 215)
  line(P(665, 200), P(800, 150), stroke: fig-stroke, mark: (end: ">"))
  content(P(600, 320), anchor: "west", text(size: fig-font-size)[slope upward \ motion upward \ speed decreases])

  // 右：水平面
  line(P(1045, 241), P(1400, 241), stroke: 1.6pt)
  ball19(1065, 215)
  line(P(1090, 218), P(1255, 218), stroke: fig-stroke, mark: (end: ">"))
  content(P(1040, 300), anchor: "west", text(size: fig-font-size)[no slope \ does speed change ?])
})

// ---------------------------------------------------------------------------
// Fig. 19-4 (p.321) 三幅 U 形轨道：有限斜面 / 较缓斜面 / 零斜面。
// ---------------------------------------------------------------------------
#let fig-19-4() = fig-canvas(140, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（1400×720 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (720 - y) / 10)
  let ball19(x, y, dashed: false) = circle(P(x, y), radius: 2.0,
    stroke: if dashed { dashy } else { fig-stroke }, fill: if dashed { none } else { white })
  let arr(x, y, dx, dy) = line(P(x - dx, y - dy), P(x + dx, y + dy), stroke: fig-stroke, mark: (end: ">"))

  // 上：两斜面等高
  line(P(185, 85), P(292, 192), P(658, 192), P(768, 87), stroke: fig-stroke)
  line(P(222, 200), P(825, 200), stroke: fig-thin-stroke)
  line(P(235, 85), P(890, 85), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  ball19(214, 83)
  ball19(738, 85, dashed: true)
  line(P(222, 98), P(300, 170), P(650, 170), P(722, 102), stroke: dashy)
  arr(262, 138, 3, 4)
  arr(470, 170, 8, 0)
  arr(688, 138, 3, -4)
  content(P(220, 40), text(size: fig-font-size)[initial position])
  content(P(750, 42), text(size: fig-font-size)[final position])

  // 中：上升斜面较缓
  line(P(185, 322), P(292, 430), P(670, 430), P(957, 318), stroke: fig-stroke)
  line(P(222, 436), P(865, 438), stroke: fig-thin-stroke)
  line(P(235, 322), P(1050, 322), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  ball19(214, 322)
  ball19(886, 323, dashed: true)
  line(P(222, 336), P(300, 410), P(665, 410), P(868, 335), stroke: dashy)
  arr(260, 368, 3, 4)
  arr(460, 410, 8, 0)
  arr(780, 369, 8, -3)
  content(P(897, 277), text(size: fig-font-size)[final position])

  // 下：斜面为零
  line(P(185, 558), P(292, 665), P(1225, 667), stroke: fig-stroke)
  line(P(230, 672), P(660, 672), stroke: fig-thin-stroke)
  ball19(214, 553)
  line(P(222, 568), P(300, 643), P(1195, 643), stroke: dashy)
  arr(262, 606, 3, 4)
  arr(470, 643, 8, 0)
  arr(725, 643, 8, 0)
  arr(1015, 643, 8, 0)
  content(P(1080, 601), text(size: fig-font-size)[where is final position?])
})

// ---------------------------------------------------------------------------
// Fig. 19-10 (p.327) 装置示意：烧瓶 + 盛化学品的斜置小试管，置于 Dry Ice bearing 的 disc 上。
// ---------------------------------------------------------------------------
#let fig-19-10() = fig-canvas(98, 80, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.327 的 200 dpi 裁图坐标换算（0.15 单位/px，y 向下）
  let px(x) = x * 0.15
  let py(y) = (530 - y) * 0.15
  let q(x, y) = (px(x), py(y))
  // 灰色墙面与桌沿
  line(q(15, 8), q(640, 8), q(640, 350), q(15, 298), close: true, fill: rgb("#E8E8E8"), stroke: none)
  line(q(15, 298), q(640, 350), stroke: 1.6pt + fig-ink)
  // 圆盘（Dry Ice bearing）：叠层圆柱
  circle(q(292, 438), radius: (px(95), py(0) - py(14)), stroke: fig-stroke, fill: white)
  for y in (430, 438, 446) {
    line(q(200, y), q(385, y), stroke: fig-thin-stroke)
  }
  // 锥形瓶：瓶口、瓶身、瓶底弧
  line(q(268, 112), q(182, 376), stroke: fig-stroke)
  line(q(313, 112), q(398, 376), stroke: fig-stroke)
  catmull(q(182, 376), q(215, 402), q(290, 415), q(365, 402), q(398, 376), tension: 0.5, stroke: fig-stroke)
  // 瓶塞与瓶颈金属丝圈
  rect(q(263, 92), q(313, 57), fill: white, stroke: fig-stroke)
  line(q(258, 84), q(318, 84), q(320, 118), q(258, 118), close: true, stroke: fig-stroke)
  catmull(q(318, 100), q(335, 120), q(348, 140), q(352, 158), tension: 0.5, stroke: fig-thin-stroke)
  // 水面（椭圆示意）
  circle(q(290, 372), radius: (px(100), py(0) - py(18)), stroke: fig-thin-stroke, fill: none)
  // 瓶内斜置试管与悬线
  line(q(318, 238), q(350, 252), q(262, 408), q(225, 396), close: true, stroke: fig-stroke, fill: white)
  line(q(300, 240), q(315, 130), stroke: fig-thin-stroke)
  // 桌面右侧弹簧环与引线
  circle(q(425, 432), radius: (px(52), py(0) - py(14)), stroke: fig-stroke, fill: none)
  circle(q(425, 432), radius: (px(44), py(0) - py(10)), stroke: fig-thin-stroke, fill: none)
  line(q(475, 440), q(610, 452), stroke: fig-thin-stroke)
  // 标注
  content(q(95, 408), text(size: fig-font-size)[disc on \ Dry Ice \ bearing])
  catmull(q(150, 438), q(168, 428), q(182, 420), q(195, 424), tension: 0.5, stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 19-12 (p.330) 三力矢量示意：向左 1 N、向右 3 N、合力向右 2 N。
// ---------------------------------------------------------------------------
#let fig-19-12() = fig-canvas(100, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.330 实测：三竖线 x 比例 0 : 0.33 : 1，箭头高度比 0.25/0.49/0.74。

  line((12, 3), (12, 40), stroke: fig-stroke)
  line((37.8, 3), (37.8, 40), stroke: fig-stroke)
  line((90, 3), (90, 40), stroke: fig-stroke)

  line((37.8, 30.9), (12.5, 30.9), stroke: fig-stroke, mark: (end: ">"))
  line((12.5, 22.1), (89.5, 22.1), stroke: fig-stroke, mark: (end: ">"))
  line((37.8, 12.8), (89.5, 12.8), stroke: fig-stroke, mark: (end: ">"))

  lab((25, 35), [$arrow(bold(F))_1$])
  lab((54, 26), [$arrow(bold(F))_2$])
  lab((64, 8), [$arrow(bold(F))$])
})

// ---------------------------------------------------------------------------
// Fig. 19-14 (p.330) 两力矢量平行四边形加法，F2 平移虚线。
// ---------------------------------------------------------------------------
#let fig-19-14() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let o = (12, 23)
  let a = (46.8, 36.7) // 扫描实测：F1 水平分量 0.51 F、仰角 21.4°（此前 (46,38)，23.8°）
  let b = (46.8, 8.5) // F2 俯角 22.7°（此前 (44,9)）
  let c = (80, 23)

  line((5, 23), (95, 23), stroke: dashy)
  line(o, a, stroke: fig-stroke, mark: (end: ">"))
  line(o, b, stroke: fig-stroke, mark: (end: ">"))
  line(o, c, stroke: fig-stroke, mark: (end: ">"))
  line(a, c, stroke: dashy)

  lab((27, 34), [$arrow(bold(F))_1$])
  lab((27, 11), [$arrow(bold(F))_2$])
  lab((47, 27), [$arrow(bold(F))$])
  lab((67, 36), [$(arrow(bold(F))_2)$])
})

// ---------------------------------------------------------------------------
// Fig. 19-15 (p.331) 线条画：两人隔门框对拉，示所施力未必是唯一的力。
// ---------------------------------------------------------------------------
#let fig-19-15() = fig-canvas(70, 46, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（700×460 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (460 - y) / 10)
  let pl(..pts, st: fig-stroke) = line(..pts.pos().map(q => P(..q)), stroke: st)

  // 竖立的平板门框（透视）：外框、内框、四角三角撑、中横档、底座
  pl((258, 30), (405, 10), (412, 335), (262, 392), (258, 30))
  pl((285, 48), (388, 30), (394, 322), (285, 372), (285, 48))
  pl((285, 205), (392, 172))
  pl((285, 218), (392, 188), st: fig-thin-stroke)
  pl((290, 48), (330, 42), (290, 80), (290, 48), st: fig-thin-stroke)
  pl((388, 30), (375, 30), (388, 52), st: fig-thin-stroke)
  pl((290, 372), (290, 340), (320, 358), st: fig-thin-stroke)
  pl((390, 322), (390, 290), (365, 318), st: fig-thin-stroke)
  pl((240, 388), (412, 332))
  pl((240, 388), (245, 405), (270, 398), (262, 392))

  // 左人
  circle(P(132, 115), radius: 1.6, stroke: fig-stroke, fill: white)
  pl((135, 132), (140, 200))
  pl((125, 138), (110, 190), (118, 205), (125, 310))
  pl((148, 200), (150, 250), (185, 310))
  pl((130, 140), (160, 160), (192, 168))
  pl((138, 142), (170, 170), (195, 168), st: fig-thin-stroke)
  // 左人的两根绳（到门框）
  pl((192, 166), (258, 197), st: fig-thin-stroke)
  pl((192, 166), (258, 172), st: fig-thin-stroke)

  // 右人
  circle(P(527, 222), radius: 1.6, stroke: fig-stroke, fill: white)
  pl((520, 240), (505, 300))
  pl((470, 270), (498, 262), (515, 285))
  pl((505, 300), (470, 360), (465, 415))
  pl((505, 300), (505, 380), (520, 440))
  pl((470, 270), (485, 250), (502, 227))
  // 右人的两根绳
  pl((500, 228), (378, 188), st: fig-thin-stroke)
  pl((500, 228), (298, 210), st: fig-thin-stroke)

  // 力矢量
  line(P(95, 142), P(40, 130), stroke: fig-stroke, mark: (end: ">"))
  content(P(72, 108), text(size: fig-font-size)[$arrow(bold(F))_2$])
  line(P(565, 243), P(640, 260), stroke: fig-stroke, mark: (end: ">"))
  content(P(603, 222), text(size: fig-font-size)[$arrow(bold(F))_1$])
})

// ---------------------------------------------------------------------------
// Fig. 19-16 (p.332, For Problem 11) 加速度—橡皮筋条数坐标图（直线不通过原点）。
// ---------------------------------------------------------------------------
#let fig-19-16() = fig-canvas(66, 78, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（660×800 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (780 - y) / 10)

  rect(P(5, 8), P(655, 772), stroke: fig-stroke, fill: none)
  line(P(135, 80), P(135, 660), stroke: fig-stroke)
  line(P(135, 660), P(565, 660), stroke: fig-stroke)

  // 纵轴刻度 0 / 25 / 50 / 75
  for (v, py) in ((0, 660), (25, 468), (50, 275), (75, 80)) {
    line(P(125, py), P(150, py), stroke: fig-stroke)
    content(P(105, py), text(size: fig-font-size)[#v])
  }
  // 横轴刻度 0 / 2 / 4 / 6 / 8
  for (n, px) in ((2, 230), (4, 327), (6, 424), (8, 521)) {
    line(P(px, 660), P(px, 640), stroke: fig-stroke)
    content(P(px, 687), text(size: fig-font-size)[#n])
  }
  content(P(135, 687), text(size: fig-font-size)[0])

  // 直线与数据点
  line(P(190, 660), P(535, 60), stroke: 1.4pt)
  for (px, py) in ((230, 598), (327, 426), (424, 254), (521, 80 + 2)) {
    circle(P(px, py), radius: 0.7, stroke: none, fill: fig-ink)
  }

  content(P(70, 370), angle: 90deg, text(size: fig-font-size, weight: "bold")[Acceleration (cm/sec²)])
  content(P(330, 722), text(size: fig-font-size, weight: "bold")[Number of Bands])
})

// ---------------------------------------------------------------------------
// Fig. 19-17 (p.333, For Problem 21) 速度—时间折线图。
// ---------------------------------------------------------------------------
#let fig-19-17() = fig-canvas(105, 66.4, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.333 实测（画框 587×371 显示像素，1 单位 = 5.59 像素）：
  // 轴原点 (373,1437)，横轴 1 秒 = 17.7 px，纵轴 1 m/sec = 3.54 px。
  let s = 105 / 587
  let P(x, y) = ((x - 210) * s, (1563 - y) * s)
  let V(t, v) = P(373 + 17.7 * t, 1437 - 3.54 * v)

  rect(P(210, 1563), P(797, 1192), stroke: fig-stroke, fill: none)

  line(P(373, 1437), P(373, 1225), stroke: fig-stroke)
  line(P(373, 1437), P(748, 1437), stroke: fig-stroke)

  // 纵轴刻度 0/10/20/30/40/50
  for v in (10, 20, 30, 40, 50) {
    line(V(0, v), P(393, 1437 - 3.54 * v), stroke: fig-stroke)
    lab(P(350, 1437 - 3.54 * v), [#v])
  }
  lab(P(350, 1437), [0])

  // 横轴刻度（每 2 秒一个）与数字 0/4/8/12/16/20
  for t in (2, 4, 6, 8, 10, 12, 14, 16, 18, 20) {
    line(V(t, 0), V(t, 6), stroke: fig-stroke)
  }
  for t in (0, 4, 8, 12, 16, 20) {
    lab(P(373 + 17.7 * t, 1460), [#t])
  }

  // 折线：(0,10)-(2,10)-(6,30)-(8,50)-(12,50)-(14,20)-(20,0)
  line(V(0, 10), V(2, 10), V(6, 30), V(8, 50), V(12, 50), V(14, 20), V(20, 0), stroke: 1.4pt)

  lab(P(293, 1342), [Velocity (m/sec)], angle: 90deg)
  lab(P(556, 1511), [Time (seconds)])
})

// ---------------------------------------------------------------------------
// Fig. 19-18 (p.333, For Problem 23) 上下两方块 m1、m2，v0 指向 m2。
// ---------------------------------------------------------------------------
#let fig-19-18() = fig-canvas(67, 43, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（670×430 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (430 - y) / 10)
  rect(P(25, 15), P(655, 418), stroke: fig-stroke, fill: none)
  rect(P(305, 95), P(498, 190), stroke: fig-stroke, fill: none)
  rect(P(305, 238), P(498, 338), stroke: fig-stroke, fill: none)
  content(P(400, 142), text(size: fig-font-size)[$m_1$])
  content(P(400, 288), text(size: fig-font-size)[$m_2$])
  line(P(150, 290), P(288, 290), stroke: fig-stroke, mark: (end: ">"))
  content(P(162, 262), text(size: fig-font-size)[$arrow(bold(v))_0$])
})

// ---------------------------------------------------------------------------
// Fig. 19-19 (p.334, For Problem 30) 运河与船：两绳拉力 F1/F2 与 60°/30° 夹角。
// ---------------------------------------------------------------------------
#let fig-19-19() = fig-canvas(96, 70, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.334 的 200 dpi 裁图坐标换算（0.15 单位/px，y 向下）
  let px(x) = x * 0.15
  let py(y) = (470 - y) * 0.15
  let q(x, y) = (px(x), py(y))
  let tip = (202, 282)
  rect(q(5, 455), q(640, 5), stroke: fig-stroke, fill: none)
  // 运河两岸
  line(q(20, 235), q(605, 235), stroke: 1.4pt + fig-ink)
  line(q(20, 328), q(605, 328), stroke: 1.4pt + fig-ink)
  lab(q(470, 280), [canal])
  // 船：尖头在右（竖线阴影的方头在左），两绳都系船尖
  catmull(q(165, 262), q(185, 266), q(202, 282), tension: 0.5, stroke: fig-stroke)
  catmull(q(165, 300), q(185, 296), q(202, 282), tension: 0.5, stroke: fig-stroke)
  line(q(100, 262), q(165, 262), stroke: fig-stroke)
  line(q(100, 300), q(165, 300), stroke: fig-stroke)
  line(q(100, 262), q(100, 300), stroke: fig-stroke)
  for x in range(104, 165, step: 5) { line(q(x, 263), q(x, 299), stroke: fig-thin-stroke) }
  // 两条绳与拉力
  line(q(tip.at(0), tip.at(1)), q(318, 82), stroke: 1.2pt + fig-ink, mark: (end: ">"))
  line(q(tip.at(0), tip.at(1)), q(360, 375), stroke: 1.2pt + fig-ink, mark: (end: ">"))
  lab(q(450, 70), [$F_1 = 400 "Newtons"$])
  lab(q(490, 388), [$F_2 = 320 "Newtons"$])
  // 60° 弧：F1 与运河上沿线之间（弧心在 F1 与上沿线交点），两端带箭头
  let c60 = (230, 235)
  let pts = ()
  for i in range(0, 13) {
    let a = (59.5 * i / 12) * 1deg
    pts = pts + ((px(c60.at(0)) + 14.2 * calc.cos(a), py(c60.at(1)) + 14.2 * calc.sin(a)),)
  }
  line(..pts, stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(310, 190), [$60 degree$])
  // 30° 弧：过船尖的水平参考线与 F2 之间
  line(q(240, 282), q(370, 282), stroke: fig-thin-stroke)
  let pts2 = ()
  for i in range(0, 13) {
    let a = (-28 * i / 12) * 1deg
    pts2 = pts2 + ((px(tip.at(0)) + 10.2 * calc.cos(a), py(tip.at(1)) + 10.2 * calc.sin(a)),)
  }
  line(..pts2, stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(300, 303), [$30 degree$])
})
