// Ch.2 (Time and Measurement) 的 CeTZ 线条图重绘。
// ch02 的 4 处 #todofig 全为线条示意图／装置图，一律矢量重绘；图中文字均为真文字。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），样式常量统一取自 common/series.typ。
// 图来源：原书扫描 p.13 / p.18 / p.19 / p.20（见章文件各 // FIG 注释）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---- Fig. 2-7  The principle of the stroboscope.  (扫描 p.13) ----
// 三幅小图：观察者（侧面人头）手持带狭缝圆盘，透过狭缝看唱机转盘上的箭头。
// 第 1、3 幅有虚线视线（狭缝转到眼前的一瞥），第 2 幅无视线；圆盘狭缝方位互换。
// 图中无文字标注。
#let fig-2-7() = fig-canvas(60, 108, width: 38%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")

  let scene = (dy, sight, upper) => {
    // 人头侧面轮廓（面向右）
    let head = (
      (6, 3 + dy), (6, 15 + dy), (5.6, 22 + dy), (7, 28 + dy),
      (11, 32 + dy), (16, 33 + dy), (19, 31 + dy), (20, 28 + dy),
      (21.2, 26 + dy), (19.6, 24.8 + dy), (19.4, 22 + dy),
      (20.6, 21 + dy), (18.6, 20 + dy), (18, 17 + dy),
      (15, 15.5 + dy), (12, 13 + dy), (9, 10 + dy), (7.5, 6 + dy),
    )
    line(..head, stroke: fig-stroke)
    circle((11.5, 24 + dy), radius: (1.4, 2.1), stroke: fig-thin-stroke)  // 耳
    circle((18, 26.5 + dy), radius: 0.45, fill: fig-ink)                   // 眼
    // 握盘的手
    line((18, 12 + dy), (21.5, 10.5 + dy), (24.5, 11.5 + dy), (26.5, 14 + dy), stroke: fig-stroke)
    line((21.5, 10.5 + dy), (22.5, 8.5 + dy), (24.5, 8 + dy), stroke: fig-thin-stroke)
    line((24.5, 11.5 + dy), (26.5, 9.5 + dy), stroke: fig-thin-stroke)
    // 手持频闪圆盘（椭圆盘 + 狭缝 + 转动箭头）
    circle((30, 20 + dy), radius: (7.5, 10), stroke: fig-stroke)
    if upper {
      line((31.5, 27 + dy), (33.5, 25 + dy), stroke: 1.8pt)
      line((27.5, 11 + dy), (27.5, 13.5 + dy), stroke: fig-thin-stroke)
    } else {
      line((31.5, 27 + dy), (33, 26 + dy), stroke: fig-thin-stroke)
      line((27.5, 10.5 + dy), (27.5, 13.5 + dy), stroke: 1.8pt)
    }
    line((24.5, 26 + dy), (22, 22 + dy), (23, 17 + dy), stroke: fig-thin-stroke, mark: (end: ">"))
    // 视线（仅第 1、3 幅）
    if sight {
      line((37.5, 22 + dy), (45, 16 + dy), stroke: dash)
    }
    // 唱机转盘：长方盒透视 + 椭圆唱片 + 中心轴 + 转动箭头
    line((45, 12 + dy), (55, 16 + dy), (59, 10 + dy), (49, 6 + dy), (45, 12 + dy), stroke: fig-stroke)
    line((49, 6 + dy), (59, 10 + dy), (59, 5 + dy), (49, 1 + dy), (49, 6 + dy), stroke: fig-stroke)
    line((45, 12 + dy), (49, 6 + dy), (49, 1 + dy), (45, 7 + dy), stroke: fig-thin-stroke)
    circle((52, 11 + dy), radius: (5.6, 2.4), stroke: fig-thin-stroke)
    circle((52, 11 + dy), radius: (4.6, 1.9), stroke: fig-thin-stroke)
    circle((52, 11 + dy), radius: 0.4, fill: fig-ink)
    if upper {
      line((48.5, 12 + dy), (50, 13 + dy), (52, 13.2 + dy), stroke: fig-thin-stroke, mark: (end: ">"))
    } else {
      line((50, 9 + dy), (52, 8.4 + dy), (54, 9 + dy), stroke: fig-thin-stroke, mark: (end: ">"))
    }
    line((54.5, 11 + dy), (56, 10.2 + dy), stroke: fig-thin-stroke)
    line((54, 12.2 + dy), (55.5, 11.5 + dy), stroke: fig-thin-stroke)
  }

  scene(73, true, true)
  scene(37, false, false)
  scene(0, true, true)
})

// ---- Fig. 2-8  For Problem 1（三柱视错觉图）(扫描 p.18) ----
// 外框内向右收敛的透视斜线（含上方两条自顶边出发的斜线、底部地面线）；三根圆端柱实际等高，
// 由左至右竖向上移；数字 1、2、3 为真文字。坐标取自 200 dpi 扫描：1 单位 = 6.56 px。
#let fig-2-8() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((0, 0), (100, 56), stroke: fig-stroke)
  let py = v => (365 - v) * 0.1524
  let px = v => (v - 12) * 0.1524
  // 自左边出发的斜线 (左端 py, 右端 py)
  for (l, r) in ((8, 150), (85, 175), (150, 200), (212, 222), (277, 250)) {
    line((0, py(l)), (100, py(r)), stroke: fig-thin-stroke)
  }
  // 自顶边出发的两条斜线
  line((px(240), 56), (100, py(100)), stroke: fig-thin-stroke)
  line((px(420), 56), (100, py(70)), stroke: fig-thin-stroke)
  // 底部地面线
  line((0, py(335)), (100, py(278)), stroke: fig-stroke)
  line((0, py(327)), (100, py(272)), stroke: fig-thin-stroke)
  line((px(255), 0.5), (100, py(298)), stroke: fig-thin-stroke)
  line((px(350), 0.5), (100, py(310)), stroke: fig-thin-stroke)
  // 三根等高圆端柱
  let pillar = (cx, top, bot) => {
    rect((cx - 2, bot), (cx + 2, top), radius: 0.9, fill: white, stroke: fig-stroke)
  }
  pillar(px(190), py(122), py(348))
  pillar(px(365), py(98), py(325))
  pillar(px(532), py(80), py(303))
  content((px(158), py(297)), text(size: fig-font-size)[1])
  content((px(338), py(282)), text(size: fig-font-size)[2])
  content((px(510), py(270)), text(size: fig-font-size)[3])
})

// ---- Fig. 2-9  For Problem 14（落球计时装置）(扫描 p.19) ----
// 铁架台（环架）+ 试管夹、上盘（带槽）、中央立柱（顶端虚线小方块）、底盘（复写纸／极坐标纸
// 盘，四处胶带，立柱旁有切口）、唱机转盘木箱；图中英文标注均为真文字。
// 坐标取自 200 dpi 扫描裁图（宽 700 px，高 735 px，1 单位 = 7 px）。
#let fig-2-9() = fig-canvas(100, 105, width: 66%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let X = v => v * 0.1429
  let Y = v => (735 - v) * 0.1429
  let P = (x, y) => (X(x), Y(y))
  let t = (x, y, body) => content(P(x, y), anchor: "west", text(size: fig-font-size)[#body])
  let tc = (x, y, body) => content(P(x, y), text(size: fig-font-size)[#body])
  rect((0.4, 0.4), (99.6, 104.6), stroke: fig-thin-stroke)

  // 木箱（平行六面体）
  line(P(75, 497), P(480, 440), P(695, 570), P(330, 668), close: true, fill: white, stroke: fig-stroke)
  line(P(75, 497), P(75, 605), P(330, 735), P(330, 668), stroke: fig-stroke)
  line(P(330, 735), P(695, 595), P(695, 570), stroke: fig-stroke)

  // 环架立柱
  line(P(143, 70), P(143, 462), stroke: fig-stroke)
  line(P(162, 70), P(162, 462), stroke: fig-stroke)
  circle(P(152.5, 68), radius: (X(9.5), Y(0) - Y(5)), stroke: fig-stroke)

  // 底盘与唱机转盘（多层椭圆）
  circle(P(330, 490), radius: (X(152), Y(0) - Y(78)), fill: white, stroke: fig-stroke)
  circle(P(330, 490), radius: (X(145), Y(0) - Y(72)), stroke: fig-thin-stroke)
  circle(P(330, 490), radius: (X(135), Y(0) - Y(66)), stroke: fig-thin-stroke)
  // 切口径线
  line(P(345, 473), P(450, 482), stroke: fig-stroke)
  line(P(345, 480), P(450, 489), stroke: fig-thin-stroke)
  // 胶带
  for (x, y) in ((242, 432), (452, 468), (460, 497), (238, 530)) {
    line(P(x - 14, y + 4), P(x + 12, y - 5), P(x + 14, y + 4), P(x - 12, y + 13), close: true, fill: fig-ink, stroke: none)
  }

  // 中央立柱
  rect(P(298, 478), P(345, 245), fill: white, stroke: fig-stroke)
  line(P(298, 230), P(298, 270), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  line(P(345, 230), P(345, 270), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  line(P(298, 230), P(345, 230), P(345, 245), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  // 上盘
  circle(P(322, 237), radius: (X(152), Y(0) - Y(44)), fill: white, stroke: fig-stroke)
  // 柱穿过上盘处遮挡补线
  line(P(298, 258), P(298, 478), stroke: fig-stroke)
  line(P(345, 258), P(345, 478), stroke: fig-stroke)
  // 槽
  rect(P(196, 266), P(272, 246), radius: X(10), fill: white, stroke: fig-stroke)

  // 试管夹：夹头 + 蝶形螺丝 + 斜管
  circle(P(155, 150), radius: X(11), fill: white, stroke: fig-stroke)
  line(P(130, 140), P(147, 150), stroke: fig-stroke)
  line(P(130, 160), P(147, 152), stroke: fig-stroke)
  line(P(180, 150), P(248, 170), P(240, 188), P(172, 166), close: true, fill: white, stroke: fig-stroke)
  circle(P(244, 180), radius: (X(11), Y(0) - Y(8)), fill: white, stroke: fig-stroke)

  // 标注
  tc(268, 107, [tube clamp])
  tc(268, 126, [to drop ball])
  tc(268, 145, [through slot])
  line(P(205, 150), P(190, 156), stroke: fig-thin-stroke, mark: (end: ">"))
  tc(252, 224, [slot])
  tc(113, 273, [ring])
  tc(113, 293, [stand])
  t(198, 304, [disc of])
  t(198, 325, [carbon])
  t(198, 345, [paper over])
  t(198, 366, [disc of polar])
  t(198, 386, [coordinate])
  t(198, 406, [paper])
  line(P(256, 440), P(288, 478), stroke: fig-thin-stroke, mark: (end: ">"))
  t(414, 300, [masonite discs])
  t(414, 320, [fastened to two])
  t(414, 340, [ends of wood block])
  t(414, 358, [6 inches between])
  t(414, 376, [top of discs])
  line(P(414, 288), P(382, 256), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(414, 408), P(394, 420), stroke: fig-thin-stroke, mark: (end: ">"))
  t(282, 497, [cut to get disc])
  t(282, 517, [around post])
  line(P(412, 500), P(452, 484), stroke: fig-thin-stroke, mark: (end: ">"))
  t(494, 508, [tape])
  line(P(492, 502), P(474, 492), stroke: fig-thin-stroke, mark: (end: ">"))
  t(98, 622, [phonograph])
  t(98, 643, [turntable])
  line(P(185, 620), P(215, 600), P(250, 563), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---- Fig. 2-10  For Problem 18（光源／狭缝／转盘／屏）(扫描 p.20) ----
// 筒状光源 → 带竖直狭缝的椭圆板 → 一束平行光穿过四象限（两黑两斜线）倾斜椭圆圆盘 → 屏；
// 外加边框与顺时针转动弧箭头；标注（light source / slot / plastic disc / screen）为真文字，无引线。
// 坐标取自 200 dpi 扫描裁图（框 635×420 px，1 单位 = 6.35 px）。
#let fig-2-10() = fig-canvas(100, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let X = v => (v - 5) * 0.1575
  let Y = v => (425 - v) * 0.1575
  let P = (x, y) => (X(x), Y(y))
  let rad = v => v * 0.1575
  let tc = (x, y, body) => content(P(x, y), text(size: fig-font-size)[#body])
  rect(P(5, 5), P(640, 425), stroke: fig-stroke)

  // 屏
  line(P(410, 28), P(615, 55), P(612, 303), P(410, 272), close: true, fill: white, stroke: fig-stroke)

  // 光束（平行细线，自狭缝穿过圆盘射向屏）
  for i in range(0, 10) {
    line(P(195, 192 + i * 5.5), P(510, 148 + i * 3.4), stroke: fig-thin-stroke)
  }

  // 带狭缝的椭圆板
  circle(P(190, 218), radius: (rad(60), rad(78)), fill: white, stroke: fig-stroke)
  for i in range(0, 9) {
    line(P(190, 192 + i * 7), P(197, 192 + i * 7), stroke: fig-thin-stroke)
  }
  circle(P(193, 220), radius: (rad(5.5), rad(30)), stroke: fig-stroke)

  // 筒状光源
  line(P(50, 202), P(135, 205), stroke: fig-stroke)
  line(P(50, 268), P(135, 266), stroke: fig-stroke)
  circle(P(50, 235), radius: (rad(17), rad(33)), fill: white, stroke: fig-stroke)
  circle(P(135, 235), radius: (rad(13), rad(33)), stroke: fig-stroke)
  circle(P(122, 233), radius: (rad(14), rad(37)), stroke: fig-stroke)

  // 圆盘：椭圆，四象限（左上、右下黑；右上、左下斜线）
  let C = (385, 262)
  let rx = 98
  let ry = 138
  let rot = 6deg
  let pt = (a, k: 1) => {
    let ex = k * rx * calc.cos(a)
    let ey = k * ry * calc.sin(a)
    P(C.at(0) + ex * calc.cos(rot) - ey * calc.sin(rot), C.at(1) - (ex * calc.sin(rot) + ey * calc.cos(rot)))
  }
  let wedge = (a0, a1, fillc) => {
    let pts = (P(C.at(0), C.at(1)),)
    for a in range(a0, a1 + 1, step: 5) { pts.push(pt(a * 1deg)) }
    line(..pts, close: true, fill: fillc, stroke: none)
  }
  wedge(90, 180, fig-ink)
  wedge(270, 360, fig-ink)
  wedge(0, 90, fig-ink.lighten(90%))
  wedge(180, 270, fig-ink.lighten(90%))
  // 斜线纹理（仅两个浅色扇区）
  for k in (0.25, 0.4, 0.55, 0.7, 0.85) {
    line(pt(25deg, k: k), pt(65deg, k: k), stroke: fig-thin-stroke)
    line(pt(205deg, k: k), pt(245deg, k: k), stroke: fig-thin-stroke)
  }
  line(pt(90deg), pt(270deg), stroke: fig-thin-stroke)
  line(pt(0deg), pt(180deg), stroke: fig-thin-stroke)
  let pts = ()
  for a in range(0, 361, step: 5) { pts.push(pt(a * 1deg)) }
  line(..pts, close: true, stroke: fig-stroke)
  circle(P(380, 263), radius: rad(5), fill: white, stroke: fig-stroke)

  // 顺时针转动弧箭头
  bezier(P(310, 150), P(345, 112), P(318, 128), P(330, 118), stroke: fig-stroke, mark: (end: ">"))
  bezier(P(480, 392), P(425, 408), P(465, 402), P(445, 408), stroke: fig-stroke, mark: (end: ">"))

  tc(78, 188, [light source])
  tc(188, 318, [slot])
  tc(293, 368, [plastic disc])
  tc(558, 330, [screen])
})

