// Ch.22 (Momentum and the Conservation of Momentum) CeTZ 线条图 —— 扫描页 p.379–p.401。
// 示意图／力-时间图／矢量图／坐标图一律矢量重绘；照片另存 fig22-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 参数曲线点列：f(a) 返回 (x, y)。
#let curve-pts(f, a0, a1, n) = {
  let pts = ()
  for i in range(n + 1) {
    pts = pts + (f(a0 + (a1 - a0) * i / n),)
  }
  pts
}

// 均布阴影斜线（沿 (x0,y0)->(x1,y1) 线段）。
#let hatch(x0, y0, x1, y1, n: 8, len: 2.2) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// 简笔人形：脚底位于 (x, y0)，面向 dir（+1 向右 / -1 向左），scale 放大倍数。
#let person(x, y0, dir: 1, scale: 1) = {
  let s = scale
  cetz.draw.circle((x, y0 + 16 * s), radius: 2.4 * s, stroke: fig-stroke, fill: white)
  cetz.draw.line((x, y0 + 13.5 * s), (x, y0 + 6 * s), stroke: fig-stroke)
  cetz.draw.line((x, y0 + 6 * s), (x - 2.6 * s, y0), stroke: fig-stroke)
  cetz.draw.line((x, y0 + 6 * s), (x + 2.6 * s, y0), stroke: fig-stroke)
  cetz.draw.line((x, y0 + 11 * s), (x + dir * 5 * s, y0 + 9 * s), stroke: fig-stroke)
}

// ---------------------------------------------------------------------------
// Fig. 22-1 (p.379) 恒力 F 对时间作图：矩形高 F、宽 Δt，阴影面积 FΔt。
// ---------------------------------------------------------------------------
#let fig-22-1() = fig-canvas(100, 107.7, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（取窗口 x90–545、y40–530，y 向下）换算到画布
  let tf(x, y) = ((x - 90) * 100 / 455, (530 - y) * 100 / 455)
  let wl(p, body) = content(tf(..p), box(fill: white, inset: 1pt, text(size: fig-font-size)[#body]))
  let dv = (start: ">", end: ">", fill: fig-ink)

  // 坐标轴（无箭头）
  line(tf(130, 60), tf(130, 407), stroke: fig-thin-stroke)
  line(tf(130, 407), tf(657, 407), stroke: fig-thin-stroke) // 横轴右端按扫描延至 rect 右缘外 126 px（旧稿 545 截于窗口边）

  rect(tf(302, 193), tf(528, 407), fill: shade, stroke: fig-thin-stroke)
  line(tf(302, 193), tf(528, 193), stroke: fig-stroke)
  line(tf(218, 193), tf(302, 193), stroke: dashy)

  line(tf(229, 193), tf(229, 407), stroke: fig-thin-stroke, mark: dv)
  wl((231, 300), [$F$])
  wl((408, 305), [$F Delta t$])

  line(tf(302, 407), tf(302, 450), stroke: fig-thin-stroke)
  line(tf(528, 407), tf(528, 450), stroke: fig-thin-stroke)
  line(tf(302, 435), tf(528, 435), stroke: fig-thin-stroke, mark: dv)
  wl((410, 435), [$Delta t$])
  lab(tf(300, 475), [$t_1$])
  lab(tf(527, 475), [$t_2$])
  lab(tf(358, 513), [Time (seconds)])
  content(tf(110, 245), text(size: fig-font-size)[Force (newtons)], angle: 90deg)
})

// ---------------------------------------------------------------------------
// Fig. 22-2 (p.379) 阶梯状力-时间图：F₁ 历时 Δt₁，F₂ 历时 Δt₂。
// ---------------------------------------------------------------------------
#let fig-22-2() = fig-canvas(100, 81.7, width: 93%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（取窗口 x100–700、y130–620）换算到画布
  let tf(x, y) = ((x - 100) * 100 / 600, (620 - y) * 100 / 600)
  let wl(p, body) = content(tf(..p), box(fill: white, inset: 1pt, text(size: fig-font-size)[#body]))
  let dv = (start: ">", end: ">", fill: fig-ink)

  line(tf(152, 150), tf(152, 430), stroke: fig-thin-stroke)
  line(tf(152, 430), tf(655, 430), stroke: fig-thin-stroke)

  rect(tf(243, 239), tf(463, 430), fill: shade, stroke: none)
  rect(tf(463, 180), tf(572, 430), fill: shade, stroke: none)
  line(tf(243, 239), tf(463, 239), tf(463, 180), tf(572, 180), stroke: fig-stroke)
  for x in (243, 463, 572) {
    line(tf(x, if x == 572 { 180 } else { 239 }), tf(x, 470), stroke: dashy)
  }

  // F_1、F_2 双向箭头及上端横线
  line(tf(203, 239), tf(243, 239), stroke: fig-thin-stroke)
  line(tf(222, 239), tf(222, 430), stroke: fig-thin-stroke, mark: dv)
  lab(tf(203, 335), [$F_1$])
  line(tf(572, 180), tf(640, 180), stroke: fig-thin-stroke)
  line(tf(615, 180), tf(615, 430), stroke: fig-thin-stroke, mark: dv)
  wl((613, 293), [$F_2$])
  lab(tf(352, 335), [$F_1 Delta t_1$])
  lab(tf(517, 318), [$F_2 Delta t_2$])

  line(tf(243, 462), tf(463, 462), stroke: fig-thin-stroke, mark: dv)
  wl((340, 462), [$Delta t_1$])
  line(tf(463, 462), tf(572, 462), stroke: fig-thin-stroke, mark: dv)
  wl((520, 462), [$Delta t_2$])
  lab(tf(245, 505), [$t_1$])
  lab(tf(465, 505), [$t_2$])
  lab(tf(573, 505), [$t_3$])
  lab(tf(365, 550), [Time])
  content(tf(122, 310), text(size: fig-font-size)[Force], angle: 90deg)
})

// ---------------------------------------------------------------------------
// Fig. 22-3 (p.379) 连续变化力的 F-t 曲线：取一窄条 Δt，面积 FΔt。
// ---------------------------------------------------------------------------
#let fig-22-3() = fig-canvas(100, 69, width: 97%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.379 重量（灰底框 636×439 px，1 单位 = 6.36 px，y 向下）。旧稿曲线纵向偏高 ~38%
  // （峰值高出横轴 340 px，实测 253 px；F 虚线 307 → 实测 221 px），窄条 Δt 的位置也偏。
  let tf(x, y) = (x * 100 / 636, (439 - y) * 100 / 636)
  let wl(p, body) = content(tf(..p), box(fill: white, inset: 1pt, text(size: fig-font-size)[#body]))
  let dv = (start: ">", end: ">", fill: fig-ink)

  line(tf(85, 43), tf(85, 331), stroke: fig-thin-stroke)
  line(tf(85, 331), tf(588, 331), stroke: fig-thin-stroke)

  // 窄条 Δt（两侧虚线）与曲线
  rect(tf(271, 120), tf(292, 331), fill: shade, stroke: none)
  line(tf(271, 120), tf(271, 331), stroke: dashy)
  line(tf(292, 100), tf(292, 331), stroke: dashy)
  line(tf(88, 110), tf(285, 110), stroke: dashy)
  catmull(
    ..(
      (107, 330), (150, 283), (200, 222), (250, 143), (292, 100), (330, 84), (365, 78), (400, 83),
      (430, 95), (450, 115), (470, 150), (500, 200), (540, 250), (558, 285), (565, 330),
    ).map(q => tf(q.at(0), q.at(1))),
    tension: 0.5, stroke: fig-stroke,
  )

  line(tf(150, 110), tf(150, 330), stroke: fig-thin-stroke, mark: dv)
  wl((150, 180), [$F$])
  lab(tf(285, 355), [$Delta t$])
  lab(tf(312, 395), [Time])
  content(tf(60, 190), text(size: fig-font-size)[Force], angle: 90deg)
})

// ---------------------------------------------------------------------------
// Fig. 22-5 (p.381) 冰上男孩与男人互推：(a) 互推前，(b) 分开后。
// ---------------------------------------------------------------------------
#let fig-22-5() = fig-canvas(100, 112.3, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描页图像素坐标（100 dpi，取窗口 x478–828、y95–488，y 向下）换算到画布；速度箭头长度按扫描实测（.40 : .25 = 58 : 37.5 px，旧稿 75 : 61）
  let tf(x, y) = ((x - 478) * 100 / 350, (488 - y) * 100 / 350)

  // (a) 互推前：男孩与男人相贴站立
  line(tf(503, 272), tf(820, 272), stroke: fig-stroke)
  person(tf(640, 0).at(0), tf(0, 268).at(1), dir: 1, scale: 1.75)
  person(tf(688, 0).at(0), tf(0, 268).at(1), dir: -1, scale: 2.2)
  lab(tf(498, 128), [(a)])

  // (b) 分开后：各自反向退行
  line(tf(503, 458), tf(820, 458), stroke: fig-stroke)
  person(tf(550, 0).at(0), tf(0, 453).at(1), dir: 1, scale: 1.8)
  person(tf(735, 0).at(0), tf(0, 453).at(1), dir: -1, scale: 1.9)
  lab(tf(510, 322), [(b)])
  lab(tf(524, 358), [.40 m/sec])
  line(tf(553, 378), tf(495, 378), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  lab(tf(806, 358), [.25 m/sec])
  line(tf(791, 378), tf(829, 378), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
})

// ---------------------------------------------------------------------------
// Fig. 22-10 (p.384) 动量矢量：(a) p₁、p₁′、p₂′（带完整数值标注与引导箭头）；
// (b) 矢量相减求 Δp₁（含 −p₁ 竖直向下箭头与 p₁′ − p₁ = Δp₁ 组合标注）。
// 顶部动量标尺 0/0.10/0.20/0.30，注 momentum scale 与 kg-m/sec。
// ---------------------------------------------------------------------------
#let fig-22-10() = fig-canvas(100, 72, width: 91%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描页图像素坐标（100 dpi，取窗口 x110–805、y510–1010，y 向下）换算到画布
  let tf(x, y) = ((x - 110) * 100 / 695, (1010 - y) * 100 / 695)
  let hv = (end: ">", fill: fig-ink)
  let vec(p, q, st: fig-stroke) = line(tf(..p), tf(..q), stroke: st, mark: hv)
  // 弯指示箭头（标注 → 矢量）
  let leader(p, c, q) = bezier(tf(..p), tf(..q), tf(..c), stroke: fig-thin-stroke, mark: hv)
  let P(sub) = $arrow(bold(p))_#sub$
  let Pp(sub) = $arrow(bold(p))'_#sub$

  // 动量标尺
  line(tf(424, 567), tf(552, 567), stroke: fig-thin-stroke)
  for (xx, t) in ((424, [0]), (467, [0.10]), (510, [0.20]), (552, [0.30])) {
    line(tf(xx, 562), tf(xx, 572), stroke: fig-thin-stroke)
    lab(tf(xx, 548), t)
  }
  lab(tf(488, 530), [momentum scale])
  lab(tf(488, 584), [kg-m/sec])

  // (a)
  vec((268, 978), (268, 725))
  vec((268, 730), (360, 535))
  vec((268, 730), (155, 675))
  lab(tf(330, 855), [#P(1)#sym.space\= .559 kg-])
  lab(tf(333, 873), [m/sec])
  leader((300, 868), (285, 878), (270, 862))
  lab(tf(385, 638), [#Pp(2)#sym.space\= .481 kg-])
  lab(tf(375, 655), [m/sec])
  leader((355, 664), (345, 672), (310, 652))
  lab(tf(165, 722), [#Pp(1)#sym.space\= .247 kg-])
  lab(tf(170, 740), [m/sec])
  leader((170, 708), (160, 696), (163, 685))
  lab(tf(268, 1000), [(a)])

  // (b) 求 Δp₁ = p₁′ − p₁
  vec((613, 978), (613, 725))
  vec((613, 725), (705, 540))
  vec((613, 725), (527, 676))
  vec((527, 676), (518, 913))
  line(tf(613, 725), tf(518, 913), stroke: dashy, mark: hv)
  lab(tf(675, 855), [#P(1)#sym.space\= .559 kg-])
  lab(tf(680, 873), [m/sec])
  leader((650, 878), (635, 878), (618, 860))
  lab(tf(585, 650), [#Pp(1)#sym.space\= .247 kg-])
  lab(tf(590, 667), [m/sec])
  leader((575, 675), (570, 690), (560, 685))
  lab(tf(735, 633), [#Pp(2)#sym.space\= .481 kg-])
  lab(tf(735, 652), [m/sec])
  lab(tf(735, 675), [\= $Delta arrow(bold(p))_2$])
  leader((672, 660), (665, 672), (650, 655))
  lab(tf(497, 818), [$-arrow(bold(p))_1$])
  leader((507, 832), (512, 842), (520, 848))
  lab(tf(566, 895), [$arrow(bold(p))'_1 - arrow(bold(p))_1 =$])
  lab(tf(570, 922), [$Delta arrow(bold(p))_1$])
  leader((552, 881), (545, 881), (537, 877))
  lab(tf(613, 1000), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 22-12 (p.386) 三面板：(a) 速度矢量 (b) 动量矢量 (c) 矢量加法。
// 每面板顶部独立标尺：(a) 0—4 逐格刻度；(b)(c) 0/0.25/0.50；(c) 补
// p₁/p₂/p₁′/p₂′ 矢量标注。
// ---------------------------------------------------------------------------
#let fig-22-12() = fig-canvas(100, 50.4, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（1390×700，200 dpi，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 1390, (700 - y) * 100 / 1390)
  let hv = (end: ">", fill: fig-ink)
  let vec(p, q) = line(tf(..p), tf(..q), stroke: fig-stroke, mark: hv)
  let ruler(x0, x1, ticks) = {
    line(tf(x0, 43), tf(x1, 43), stroke: fig-thin-stroke)
    for (xx, t) in ticks {
      line(tf(xx, 43), tf(xx, 58), stroke: fig-thin-stroke)
      lab(tf(xx, 66), t)
    }
  }
  let V(sub) = $arrow(bold(v))_#sub$
  let P(sub) = $arrow(bold(p))_#sub$

  // (a) 速度矢量
  ruler(160, 462, ((160, [0]), (235, [1]), (310, [2]), (385, [3]), (462, [4])))
  lab(tf(330, 102), [$arrow(bold(v))$ (m/sec)])
  vec((248, 220), (283, 392))
  vec((368, 150), (283, 392))
  vec((283, 392), (243, 572))
  vec((283, 392), (355, 595))
  lab(tf(228, 268), [#V(2)])
  lab(tf(362, 268), [#V(1)])
  lab(tf(232, 478), [$arrow(bold(v))'_2$])
  lab(tf(350, 480), [$arrow(bold(v))'_1$])
  lab(tf(140, 205), [(a)])

  // (b) 动量矢量
  ruler(540, 865, ((540, [0]), (702, [0.25]), (865, [0.50])))
  lab(tf(700, 102), [$arrow(bold(p))$ (kg-m/sec)])
  vec((640, 120), (698, 388))
  vec((755, 225), (698, 388))
  vec((698, 388), (750, 535))
  vec((698, 388), (640, 685))
  lab(tf(640, 268), [#P(2)])
  lab(tf(757, 312), [#P(1)])
  lab(tf(762, 448), [$arrow(bold(p))'_1$])
  lab(tf(652, 495), [$arrow(bold(p))'_2$])
  lab(tf(547, 205), [(b)])

  // (c) 动量相加：左为碰前，右为碰后
  ruler(920, 1245, ((920, [0]), (1083, [0.25]), (1245, [0.50])))
  lab(tf(1090, 102), [$arrow(bold(p))$ (kg-m/sec)])
  vec((1015, 155), (962, 320))
  vec((962, 320), (1015, 585))
  vec((1015, 155), (1015, 585))
  lab(tf(970, 215), [#P(1)])
  lab(tf(978, 500), [#P(2)])
  content(tf(1042, 365), text(size: fig-font-size)[$1/2 arrow(bold(P)) = 1/2 arrow(bold(p))_1 + 1/2 arrow(bold(p))_2$], angle: 90deg)
  vec((1190, 160), (1240, 298))
  vec((1240, 298), (1180, 585))
  vec((1190, 160), (1180, 585))
  lab(tf(1257, 215), [$arrow(bold(p))'_1$])
  lab(tf(1232, 500), [$arrow(bold(p))'_2$])
  content(tf(1148, 365), text(size: fig-font-size)[$1/2 arrow(bold(P)) = 1/2 arrow(bold(p))'_1 + 1/2 arrow(bold(p))'_2$], angle: 90deg)
  lab(tf(897, 205), [(c)])
})

// ---------------------------------------------------------------------------
// Fig. 22-16 (p.389) 质心系，竖版上下两组：(a) 速度矢量——initial velocities
// 与 final velocities 两组矢量三角形（v = v_c + V，含 −v_c 分解），顶部标尺
// 0—4 逐格；(b) 动量——initial / final momenta 两组过 cm 点的矢量，标尺
// 0/0.25/0.50。
// ---------------------------------------------------------------------------
#let fig-22-16() = fig-canvas(100, 169.4, width: 38%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（620×1050，200 dpi，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 620, (1050 - y) * 100 / 620)
  let hv = (end: ">", fill: fig-ink)
  let vec(p, q) = line(tf(..p), tf(..q), stroke: fig-stroke, mark: hv)
  // 速度三角形：v 自 A 到 C，−v_c 自 C 到 B，V 自 A 到 B
  let tri(A, B, C) = {
    vec(A, C)
    vec(C, B)
    vec(A, B)
  }
  let V(sub, pr: false) = if pr { $arrow(bold(V))'_#sub$ } else { $arrow(bold(V))_#sub$ }
  let mvc = $-arrow(bold(v))_c$

  // (a) 标尺 0—4 m/sec
  line(tf(43, 38), tf(313, 38), stroke: fig-thin-stroke)
  for (xx, t) in ((43, [0]), (113, [1]), (178, [2]), (248, [3]), (313, [4])) {
    line(tf(xx, 38), tf(xx, 50), stroke: fig-thin-stroke)
    lab(tf(xx, 62), t)
  }
  lab(tf(155, 97), [$arrow(bold(v))$ (m/sec)])

  tri((330, 87), (265, 148), (292, 318))
  tri((140, 248), (172, 232), (198, 428))
  tri((207, 468), (182, 470), (208, 645))
  tri((315, 472), (388, 472), (420, 650))
  lab(tf(283, 97), [#V(1)])
  lab(tf(343, 190), [$arrow(bold(v))_1$])
  lab(tf(240, 213), [#mvc])
  lab(tf(146, 215), [#V(2)])
  lab(tf(137, 305), [$arrow(bold(v))_2$])
  lab(tf(206, 298), [#mvc])
  lab(tf(193, 437), [#V(2, pr: true)])
  lab(tf(160, 538), [#mvc])
  lab(tf(238, 538), [$arrow(bold(v))'_2$])
  lab(tf(352, 440), [#V(1, pr: true)])
  lab(tf(333, 535), [$arrow(bold(v))'_1$])
  lab(tf(437, 560), [#mvc])
  lab(tf(495, 155), [initial \ velocities])
  lab(tf(495, 492), [final \ velocities])
  lab(tf(30, 622), [(a)])

  line(tf(40, 678), tf(545, 678), stroke: fig-stroke)

  // (b) 标尺 0/0.25/0.50 kg-m/sec
  line(tf(43, 707), tf(313, 707), stroke: fig-thin-stroke)
  for (xx, t) in ((43, [0]), (177, [0.25]), (313, [0.50])) {
    line(tf(xx, 707), tf(xx, 720), stroke: fig-thin-stroke)
    lab(tf(xx, 735), t)
  }
  lab(tf(165, 775), [$arrow(bold(P))$ (kg-m/sec)])

  // initial momenta：两矢量自两端指向 cm
  line(tf(150, 955), tf(262, 860), stroke: fig-stroke, mark: hv)
  line(tf(362, 765), tf(262, 860), stroke: fig-stroke, mark: hv)
  circle(tf(262, 860), radius: 0.7, stroke: none, fill: fig-ink)
  lab(tf(283, 872), [cm])
  lab(tf(340, 822), [$arrow(bold(P))_1$])
  lab(tf(200, 880), [$arrow(bold(P))_2$])
  lab(tf(495, 822), [initial \ momenta])

  // final momenta：自 cm 向两端
  line(tf(258, 1042), tf(130, 1042), stroke: fig-stroke, mark: hv)
  line(tf(258, 1042), tf(390, 1042), stroke: fig-stroke, mark: hv)
  circle(tf(258, 1042), radius: 0.7, stroke: none, fill: fig-ink)
  lab(tf(258, 1022), [cm])
  lab(tf(200, 1005), [$arrow(bold(P))'_2$])
  lab(tf(330, 1005), [$arrow(bold(P))'_1$])
  lab(tf(495, 1018), [final \ momenta])
  lab(tf(30, 1030), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 22-18 (p.391) 球1 撞击由 2a、2b（轻弹簧相连）组成的复合体。
// ---------------------------------------------------------------------------
#let fig-22-18() = fig-canvas(100, 45, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（1310×590，200 dpi，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 1310, (590 - y) * 100 / 1310)
  let u = 100 / 1310
  let hv = (end: ">", fill: fig-ink)
  let ball(c, r) = circle(tf(..c), radius: r * u, stroke: fig-stroke, fill: white)

  line(tf(757, 70), tf(757, 435), stroke: fig-stroke)

  // 碰前：球 1 带运动拖尾，动量 p₁ 向右
  for (y, x0) in ((246, 160), (252, 140), (258, 135), (264, 150), (270, 175)) {
    line(tf(x0, y), tf(232, y), stroke: fig-thin-stroke)
  }
  ball((248, 258), 17)
  lab(tf(250, 222), [1])
  line(tf(283, 258), tf(390, 258), stroke: fig-stroke, mark: hv)
  lab(tf(325, 237), [$arrow(bold(p))_1$])

  // 碰前：2a、2b 以弹簧相连
  ball((612, 258), 13)
  ball((612, 300), 13)
  line(tf(612, 271), tf(608, 275), tf(616, 279), tf(608, 283), tf(612, 287), stroke: fig-thin-stroke)
  lab(tf(668, 258), [2a])
  lab(tf(668, 300), [2b])

  // 碰后：球 1 向右上，带拖尾
  for k in range(4) {
    line(tf(1128 - 12 * k, 100 + 4 * k), tf(1070 - 4 * k, 178 + 2 * k), stroke: fig-thin-stroke)
  }
  ball((1150, 85), 17)
  line(tf(1150, 85), tf(1205, 35), stroke: fig-stroke, mark: hv)
  content(tf(1208, 78), text(size: fig-font-size)[$arrow(bold(p))'_1$], angle: -50deg)

  // 碰后：2a、2b 一起向右下运动并转动
  for k in range(3) {
    line(tf(985 + 14 * k, 280 + 4 * k), tf(1025 + 14 * k, 335 + 4 * k), stroke: fig-thin-stroke)
  }
  ball((1050, 368), 14)
  ball((1105, 350), 14)
  line(tf(1064, 366), tf(1091, 354), stroke: fig-thin-stroke)
  for rr in (28, 36, 44) {
    line(
      ..curve-pts(a => tf(1078 + rr * calc.cos(a), 360 + rr * 0.8 * calc.sin(a)), 190deg, 330deg, 12),
      stroke: fig-thin-stroke,
    )
  }
  line(tf(1068, 346), tf(1125, 418), stroke: fig-stroke, mark: hv)
  content(tf(1140, 358), text(size: fig-font-size)[$arrow(bold(p))'_2$], angle: -55deg)
})

// ---------------------------------------------------------------------------
// Fig. 22-19 (p.394) 太空中宇航员抛质量：四幅等时间间隔场景。
// ---------------------------------------------------------------------------
#let fig-22-19() = fig-canvas(100, 65.3, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（1440×940，200 dpi，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 1440, (940 - y) * 100 / 1440)
  let u = 100 / 1440
  let hv = (end: ">", fill: fig-ink)
  let pol(cx, cy, r, deg) = (cx + r * calc.cos(deg * 1deg), cy - r * calc.sin(deg * 1deg))

  // 四个钟面：8 个刻度（0、t…7t，0 在正上方，顺时针），指针依次指向 0、t、2t、3t
  let clock(cx, cy, hand, skip) = {
    circle(tf(cx, cy), radius: 88 * u, stroke: fig-stroke, fill: none)
    for k in range(8) {
      let a = 90 - 45 * k
      line(tf(..pol(cx, cy, 78, a)), tf(..pol(cx, cy, 98, a)), stroke: fig-thin-stroke)
    }
    let names = ([0], [t], [2t], [3t], [4t], [5t], [6t], [7t])
    for k in range(8) {
      if k != skip {
        let a = 90 - 45 * k
        let r = if k == 0 { 66 } else if k == 4 { 62 } else { 58 }
        lab(tf(..pol(cx, cy, r, a)), names.at(k))
      }
    }
    line(
      tf(..pol(cx, cy, 64, hand)), tf(..pol(cx, cy, 6, hand + 90)), tf(..pol(cx, cy, 6, hand - 90)),
      close: true, fill: white, stroke: fig-stroke,
    )
  }
  clock(225, 135, 90, 0)
  clock(225, 358, 45, 1)
  clock(225, 578, -3, 2)
  clock(225, 795, -45, 3)

  // 宇航员（后仰、向右下方运动；左侧为速度线）
  let astro(hx, hy, box: none, dashed: false) = {
    let st = if dashed { dashy } else { fig-stroke }
    for (dy, x0, x1) in ((8, -190, -60), (45, -150, -62), (90, -110, -66), (125, -190, -80), (140, -170, -78)) {
      if not dashed { line(tf(hx + x0, hy + dy), tf(hx + x1, hy + dy), stroke: fig-thin-stroke) }
    }
    circle(tf(hx, hy), radius: 24 * u, stroke: st, fill: if dashed { none } else { white })
    line(tf(hx - 6, hy + 24), tf(hx - 30, hy + 100), stroke: st)
    line(tf(hx - 30, hy + 100), tf(hx - 55, hy + 150), stroke: st)
    line(tf(hx - 30, hy + 100), tf(hx - 18, hy + 150), stroke: st)
    line(tf(hx - 4, hy + 40), tf(hx - 40, hy + 55), stroke: st)
    if box == "open" {
      rect(tf(hx - 85, hy + 20), tf(hx - 40, hy + 68), stroke: st, fill: none)
    } else if box == "solid" {
      rect(tf(hx - 85, hy + 20), tf(hx - 40, hy + 68), stroke: st, fill: fig-ink)
    }
  }
  astro(545, 95, box: "open")
  astro(745, 310, box: "open")
  astro(968, 515, box: "solid")
  astro(1165, 718, box: "open", dashed: true)
  astro(1390, 718)
  line(tf(1385, 735), tf(1305, 715), stroke: fig-stroke)

  // 时间间隔分隔线
  for x in (522, 728, 935, 1140) {
    line(tf(x, 200), tf(x, 268), stroke: fig-stroke)
  }
  lab(tf(1118, 565), [mass $Delta m$ thrown])
  lab(tf(1118, 598), [at this time])

  // 抛出的小质量（落在 ghost 后方 v_e t 处）
  rect(tf(543, 755), tf(581, 792), fill: fig-ink, stroke: none)
  for (y, x1) in ((755, 660), (772, 640), (790, 665)) {
    line(tf(585, y), tf(x1, y), stroke: fig-thin-stroke)
  }

  // 底部距离标注
  line(tf(560, 800), tf(560, 900), stroke: fig-thin-stroke)
  line(tf(1143, 860), tf(1143, 900), stroke: fig-thin-stroke)
  line(tf(1365, 840), tf(1365, 900), stroke: fig-thin-stroke)
  line(tf(560, 882), tf(1143, 882), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  line(tf(1143, 882), tf(1365, 882), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  content(tf(865, 882), box(fill: white, inset: 1pt, text(size: fig-font-size)[$v_"e" t$]))
  content(tf(1250, 882), box(fill: white, inset: 1pt, text(size: fig-font-size)[$(Delta v) t$]))
})

// ---------------------------------------------------------------------------
// Fig. 22-20a (p.394) 火箭质量比 m/m₀ 对速度 v：指数曲线 + 1/10 抛射散点。
// ---------------------------------------------------------------------------
#let fig-22-20a() = fig-canvas(100, 102.6, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（取窗口 x0–760、y0–780，200 dpi，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 760, (780 - y) * 100 / 760)
  let hv = (end: ">", fill: fig-ink)

  // 网格与坐标框：m/m₀ 0—1.0（每 0.2），v 0—5v_e
  for y in (8, 145, 280, 415, 550, 683) {
    line(tf(92, y), tf(698, y), stroke: fig-thin-stroke)
  }
  for x in (92, 213, 335, 457, 578, 698) {
    line(tf(x, 8), tf(x, 683), stroke: fig-thin-stroke)
  }
  for (y, t) in ((8, [1.0]), (145, [0.8]), (280, [0.6]), (415, [0.4]), (550, [0.2]), (683, [0])) {
    lab(tf(62, y), t)
  }
  for (x, t) in ((92, [0]), (213, [$v_"e"$]), (335, [$2v_"e"$]), (457, [$3v_"e"$]), (578, [$4v_"e"$]), (698, [$5v_"e"$])) {
    lab(tf(x, 708), t)
  }
  content(tf(35, 350), text(size: fig-font-size)[$m\/m_0$], angle: 90deg)
  lab(tf(392, 758), [Speed $v$])

  // 连续抛射指数曲线 m/m₀ = exp(−v/v_e)
  line(
    ..curve-pts(vx => tf(92 + 121.2 * vx, 683 - 675 * calc.exp(-vx)), 0, 5, 50),
    stroke: fig-stroke,
  )
  // 1/10 抛射散点（空心小圈）
  for (vx, m) in (
    (0.1, 0.90), (0.2, 0.81), (0.3, 0.73), (0.4, 0.655), (0.5, 0.59), (0.65, 0.53), (0.75, 0.478),
    (0.9, 0.43), (1.0, 0.39), (1.33, 0.285), (1.67, 0.205), (2.0, 0.15), (2.33, 0.11),
    (2.67, 0.08), (3.0, 0.055), (3.33, 0.04), (3.67, 0.03), (4.0, 0.025), (4.33, 0.017),
    (4.67, 0.012), (5.0, 0.01),
  ) {
    circle(tf(92 + 121.2 * vx, 683 - 675 * m), radius: 0.8, stroke: fig-thin-stroke, fill: white)
  }
  lab(tf(370, 468), [$1\/10$ bursts])
  line(tf(345, 480), tf(297, 545), stroke: fig-thin-stroke, mark: hv)
  lab(tf(200, 640), [continuous ejection])
  line(tf(268, 628), tf(318, 585), stroke: fig-thin-stroke, mark: hv)
})

// ---------------------------------------------------------------------------
// Fig. 22-20b (p.395) 初始段放大图：m/m₀ 对 v，三种抛射方式 + Key 图例。
// ---------------------------------------------------------------------------
#let fig-22-20b() = fig-canvas(100, 184.6, width: 36%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描页图像素坐标（100 dpi，取窗口 x180–700、y40–980，y 向下）换算到画布
  let tf(x, y) = ((x - 180) * 100 / 520, (1000 - y) * 100 / 520)
  let u = 100 / 520

  // 坐标框与左右缘刻度（每 0.010 一格）
  line(tf(262, 62), tf(262, 915), stroke: fig-stroke)
  line(tf(262, 915), tf(687, 915), stroke: fig-stroke)
  line(tf(687, 62), tf(687, 915), stroke: fig-stroke)
  for i in range(0, 23) {
    let y = 62 + i * 38.8
    let l = if calc.rem(i, 5) == 0 { 14 } else { 9 }
    line(tf(262, y), tf(262 + l, y), stroke: fig-thin-stroke)
    line(tf(687, y), tf(687 - l, y), stroke: fig-thin-stroke)
  }
  for (y, t) in ((62, [1.000]), (258, [0.950]), (450, [0.900]), (644, [0.850]), (838, [0.800]), (915, [0.780])) {
    lab(tf(235, y), t)
  }
  for (x, t) in ((262, [0]), (474, [$1\/9 v_"e"$]), (687, [$2\/9 v_"e"$])) {
    lab(tf(x, 932), t)
  }
  lab(tf(470, 978), [Speed $v$])
  content(tf(197, 485), text(size: fig-font-size)[Fraction of mass remaining, $m\/m_0$], angle: 90deg)

  // 1/1000 抛射：连续曲线（实线）
  catmull(tf(262, 62), tf(474, 464), tf(686, 846), tension: 0.5, stroke: fig-stroke)
  // 1/100 抛射：实心点
  for q in (
    (281, 101), (300, 141), (320, 178), (339, 215), (358, 252), (378, 288), (397, 325), (416, 363),
    (435, 398), (454, 433), (474, 469), (493, 503), (512, 538), (531, 573), (551, 606), (570, 641),
    (589, 672), (608, 704), (627, 736), (647, 769), (667, 800), (686, 843),
  ) {
    circle(tf(..q), radius: 3 * u, stroke: none, fill: fig-ink)
  }
  // 1/10 抛射：圆中带点 ⊙
  for q in ((262, 62), (474, 451), (687, 799)) {
    circle(tf(..q), radius: 6 * u, stroke: fig-stroke, fill: none)
    circle(tf(..q), radius: 2 * u, stroke: none, fill: fig-ink)
  }

  // Key 图例
  lab(tf(458, 170), [Key])
  circle(tf(453, 193), radius: 6 * u, stroke: fig-stroke, fill: none)
  circle(tf(453, 193), radius: 2 * u, stroke: none, fill: fig-ink)
  content(tf(480, 193), anchor: "west", text(size: fig-font-size * 0.65)[$1\/10$ mass bursts])
  circle(tf(460, 218), radius: 3 * u, stroke: none, fill: fig-ink)
  content(tf(480, 218), anchor: "west", text(size: fig-font-size * 0.65)[$1\/100$ mass bursts])
  line(tf(452, 243), tf(475, 243), stroke: fig-stroke)
  content(tf(490, 243), anchor: "west", text(size: fig-font-size * 0.65)[$1\/1000$ mass bursts])
})

// ---------------------------------------------------------------------------
// Fig. 22-21 (p.397) 两小车由细线相连，冲量施于右车时线断。
// ---------------------------------------------------------------------------
#let fig-22-21() = fig-canvas(100, 40.7, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（p.397，200 dpi，窗口 1350×550，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 1350, (550 - y) * 100 / 1350)
  let hv = (end: ">", fill: fig-ink)
  let u = 100 / 1350

  rect(tf(2, 2), tf(1348, 548), stroke: fig-stroke, fill: none)
  lab(tf(950, 28), [impulse = 10 newton-seconds])
  // (a)
  line(tf(35, 172), tf(1315, 172), stroke: fig-stroke)
  line(tf(35, 181), tf(895, 181), stroke: fig-thin-stroke)
  line(tf(35, 186), tf(460, 186), stroke: fig-thin-stroke)
  rect(tf(243, 72), tf(415, 172), stroke: fig-stroke, fill: none)
  lab(tf(330, 122), [$m_1 = 2$ kg])
  rect(tf(710, 104), tf(795, 172), stroke: fig-stroke, fill: none)
  lab(tf(752, 130), [$m_2 =$ \ $1/2$ kg])
  circle(tf(425, 130), radius: 6 * u, stroke: fig-stroke, fill: none)
  circle(tf(695, 130), radius: 6 * u, stroke: fig-stroke, fill: none)
  line(tf(431, 130), tf(689, 130), stroke: fig-thin-stroke)
  lab(tf(545, 112), [thread])
  line(tf(810, 130), tf(940, 130), stroke: fig-stroke, mark: hv)
  lab(tf(95, 215), [(a)])
  // (b)
  line(tf(35, 465), tf(1315, 465), stroke: fig-stroke)
  line(tf(35, 473), tf(895, 473), stroke: fig-thin-stroke)
  line(tf(35, 478), tf(465, 478), stroke: fig-thin-stroke)
  lab(tf(480, 300), [$v_1 = 20$ cm/sec])
  line(tf(418, 335), tf(552, 335), stroke: fig-stroke, mark: hv)
  rect(tf(393, 365), tf(567, 465), stroke: fig-stroke, fill: none)
  lab(tf(480, 410), [$m_1 = 2$ kg])
  circle(tf(575, 423), radius: 6 * u, stroke: fig-stroke, fill: none)
  catmull(tf(582, 420), tf(615, 410), tf(630, 390), tf(660, 375), tension: 0.5, stroke: fig-thin-stroke)
  lab(tf(1175, 300), [$v_2 = ?$])
  line(tf(1080, 360), tf(1275, 360), stroke: fig-stroke, mark: hv)
  rect(tf(1257, 400), tf(1315, 465), stroke: fig-stroke, fill: none)
  lab(tf(1287, 432), [$m_2$ \ $1/2$ kg])
  circle(tf(1245, 425), radius: 6 * u, stroke: fig-stroke, fill: none)
  catmull(tf(1115, 425), tf(1160, 428), tf(1185, 412), tf(1215, 420), tf(1239, 425), tension: 0.5, stroke: fig-thin-stroke)
  lab(tf(95, 500), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 22-22 (p.398) 两轨道小车：cart A 与 cart B 由销连接，烧断后分开。
// ---------------------------------------------------------------------------
#let fig-22-22() = fig-canvas(100, 36.4, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（p.398，200 dpi，窗口 1350×420，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 1350, (420 - y) * 100 / 1350)
  let u = 100 / 1350
  let hv = (end: ">", fill: fig-ink)
  let hatchp(x0, y0, x1, y1) = {
    rect(tf(x0, y0), tf(x1, y1), stroke: fig-stroke, fill: none)
    let n = int((x1 - x0) / 7)
    for i in range(1, n) {
      let x = x0 + i * 7
      line(tf(x, y1), tf(x + (y1 - y0) * 0.4, y0), stroke: fig-thin-stroke)
    }
  }
  let cart(x0, x1, yb) = {
    rect(tf(x0, yb - 24), tf(x1, yb), stroke: fig-stroke, fill: none)
    for xw in (x0 + 18, x1 - 18) {
      circle(tf(xw, yb), radius: 10 * u, stroke: fig-stroke, fill: white)
      circle(tf(xw, yb), radius: 1.5 * u, stroke: none, fill: fig-ink)
    }
  }
  let track(y, xs, xe) = {
    line(tf(xs, y), tf(xe, y), stroke: fig-stroke)
    line(tf(xs, y + 9), tf(xe, y + 9), stroke: fig-stroke)
    for x in (xs, xe) {
      line(tf(x, y - 22), tf(x, y + 9), stroke: fig-stroke)
    }
  }

  // 外框按扫描实测：高 489 px（旧稿 416），内容上下留白 51/91 px → 框自 y=-42 至 449（x 向不变）
  rect(tf(2, -42), tf(1348, 449), stroke: fig-stroke, fill: none)
  // 上层：连接状态
  track(88, 75, 1228)
  cart(657, 790, 70)
  lab(tf(703, 32), [B])
  cart(810, 940, 70)
  hatchp(848, 15, 912, 45)
  lab(tf(880, 6), [A])
  rect(tf(790, 52), tf(808, 66), stroke: fig-stroke, fill: shade)
  line(tf(775, 38), tf(783, 28), tf(795, 38), tf(805, 38), tf(812, 28), tf(820, 38), stroke: fig-thin-stroke)
  // 中线（双线）
  line(tf(790, 78), tf(790, 358), stroke: fig-stroke)
  line(tf(808, 78), tf(808, 358), stroke: fig-stroke)
  // 下层：分开后
  track(358, 75, 1228)
  cart(85, 218, 347)
  catmull(tf(208, 328), tf(213, 312), tf(206, 304), tf(215, 298), tension: 0.5, stroke: fig-thin-stroke)
  cart(1090, 1215, 347)
  hatchp(1122, 295, 1185, 324)
  line(tf(1048, 342), tf(1090, 326), stroke: (paint: fig-ink, thickness: 2.5pt))
  catmull(tf(1080, 300), tf(1090, 306), tf(1085, 316), tf(1095, 324), tension: 0.5, stroke: fig-thin-stroke)
  // 尺寸线
  line(tf(218, 245), tf(218, 300), stroke: fig-thin-stroke)
  line(tf(1085, 245), tf(1085, 300), stroke: fig-thin-stroke)
  line(tf(218, 255), tf(440, 255), stroke: fig-thin-stroke, mark: (start: ">", fill: fig-ink))
  line(tf(560, 255), tf(780, 255), stroke: fig-thin-stroke, mark: hv)
  lab(tf(500, 255), [0.87 m])
  line(tf(815, 255), tf(880, 255), stroke: fig-thin-stroke, mark: (start: ">", fill: fig-ink))
  line(tf(1000, 255), tf(1085, 255), stroke: fig-thin-stroke, mark: hv)
  lab(tf(940, 255), [0.45 m])
})

// ---------------------------------------------------------------------------
// Fig. 22-23 (p.399) 火箭橇 scoop 向两侧直角喷水（tracks and rockets not shown）。
// ---------------------------------------------------------------------------
#let fig-22-23() = fig-canvas(100, 53, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（p.399，200 dpi，窗口 660×350，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 660, (350 - y) * 100 / 660)
  let u = 100 / 660
  let hv = (end: ">", fill: fig-ink)
  let thin = fig-thin-stroke

  rect(tf(8, 8), tf(652, 342), stroke: fig-stroke, fill: none)
  // 轨道（上粗下细），被 sled 遮住中段
  line(tf(38, 145), tf(232, 145), stroke: fig-stroke)
  line(tf(442, 145), tf(612, 145), stroke: fig-stroke)
  line(tf(38, 221), tf(232, 221), stroke: thin)
  line(tf(442, 221), tf(612, 221), stroke: thin)
  // sled
  rect(tf(232, 118), tf(442, 248), stroke: fig-stroke, fill: white)
  line(tf(232, 145), tf(345, 145), stroke: dashy)
  line(tf(232, 227), tf(345, 227), stroke: dashy)
  // 两路水流（虚线）：自两侧喷口向右汇入 scoop 管
  catmull(tf(342, 120), tf(368, 150), tf(405, 160), tf(440, 160), tension: 0.5, stroke: dashy)
  catmull(tf(310, 120), tf(335, 165), tf(380, 183), tf(440, 183), tension: 0.5, stroke: dashy)
  catmull(tf(338, 252), tf(362, 222), tf(398, 207), tf(440, 205), tension: 0.5, stroke: dashy)
  catmull(tf(308, 252), tf(330, 205), tf(380, 192), tf(440, 190), tension: 0.5, stroke: dashy)
  // scoop 两根管
  for y in (165, 193) {
    line(tf(442, y - 14), tf(468, y - 14), stroke: fig-stroke)
    line(tf(442, y + 14), tf(468, y + 14), stroke: fig-stroke)
    circle(tf(470, y), radius: 14 * u, stroke: fig-stroke, fill: white)
  }
  // 喷口 1（上）与 2（下）
  circle(tf(322, 100), radius: 14 * u, stroke: fig-stroke, fill: white)
  circle(tf(322, 262), radius: 14 * u, stroke: fig-stroke, fill: white)
  for x in (315, 322, 329) {
    line(tf(x, 85), tf(x, 55), stroke: thin, mark: hv)
    line(tf(x, 280), tf(x, 312), stroke: thin, mark: hv)
  }
  lab(tf(322, 40), [water])
  lab(tf(322, 328), [water])
  lab(tf(290, 100), [1])
  lab(tf(293, 262), [2])
  // 标注
  lab(tf(210, 52), [sled])
  catmull(tf(228, 62), tf(250, 80), tf(262, 110), tf(265, 126), tension: 0.5, stroke: thin, mark: hv)
  lab(tf(515, 115), [scoop])
  line(tf(492, 123), tf(470, 150), stroke: thin, mark: hv)
  lab(tf(515, 240), [scoop])
  line(tf(492, 232), tf(465, 207), stroke: thin, mark: hv)
  lab(tf(550, 183), [water])
  circle(tf(541, 210), radius: 2 * u, stroke: none, fill: fig-ink)
  line(tf(415, 70), tf(465, 70), stroke: fig-stroke, mark: hv)
  lab(tf(438, 56), [$arrow(bold(v))$])
  lab(tf(145, 272), [(tracks and rockets not shown)])
})

// ---------------------------------------------------------------------------
// Fig. 22-25 (p.400) 桌面框架：1 kg 与 4 kg 质量、putty 挡块、v = 12 m/sec。
// ---------------------------------------------------------------------------
#let fig-22-25() = fig-canvas(100, 73.8, width: 88%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（p.400，200 dpi，窗口 650×480，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 650, (480 - y) * 100 / 650)
  let u = 100 / 650
  let hv = (end: ">", fill: fig-ink)
  let thin = fig-thin-stroke

  rect(tf(4, 4), tf(646, 476), stroke: fig-stroke, fill: none)
  // 桌子
  line(tf(55, 165), tf(300, 128), stroke: fig-stroke)
  line(tf(335, 122), tf(515, 95), tf(640, 232), stroke: fig-stroke)
  line(tf(55, 165), tf(25, 300), tf(150, 418), tf(640, 332), stroke: fig-stroke)
  line(tf(185, 440), tf(640, 372), stroke: fig-stroke)
  line(tf(140, 418), tf(140, 458), stroke: fig-stroke)
  line(tf(185, 436), tf(185, 458), stroke: fig-stroke)
  // 方框架（双线）
  line(tf(80, 203), tf(435, 138), tf(570, 222), tf(195, 300), close: true, stroke: fig-stroke)
  line(tf(92, 207), tf(430, 148), tf(555, 222), tf(198, 288), close: true, stroke: thin)
  // 两端 putty 挡块
  line(tf(112, 222), tf(190, 212), tf(198, 270), tf(150, 268), close: true, stroke: thin, fill: shade)
  line(tf(450, 155), tf(545, 195), tf(550, 218), tf(470, 190), close: true, stroke: thin, fill: shade)
  // 四角干冰球
  for (px, py) in ((78, 215), (437, 135), (575, 242), (193, 325)) {
    circle(tf(px, py), radius: 13 * u, stroke: fig-stroke, fill: white)
  }
  // 两质量
  circle(tf(308, 210), radius: 9 * u, stroke: fig-stroke, fill: white)
  circle(tf(335, 210), radius: 14 * u, stroke: fig-stroke, fill: white)
  // 爆炸后速度箭头与小圈
  line(tf(300, 240), tf(238, 252), stroke: fig-stroke, mark: hv)
  line(tf(348, 225), tf(413, 215), stroke: fig-stroke, mark: hv)
  circle(tf(383, 240), radius: 5 * u, stroke: thin, fill: none)
  // 标注
  lab(tf(245, 50), [1 kg])
  lab(tf(365, 50), [4 kg])
  catmull(tf(255, 64), tf(262, 120), tf(290, 170), tf(305, 198), tension: 0.5, stroke: thin, mark: hv)
  catmull(tf(342, 64), tf(350, 110), tf(342, 160), tf(337, 194), tension: 0.5, stroke: thin, mark: hv)
  lab(tf(335, 328), [$v = 12$ m/sec])
  catmull(tf(262, 328), tf(258, 300), tf(280, 270), tf(292, 248), tension: 0.5, stroke: thin, mark: hv)
})

// ---------------------------------------------------------------------------
// Fig. 22-26 (p.400) 台车置于装滚轮的长平台上，下方相机三脚架向上拍摄。
// ---------------------------------------------------------------------------
#let fig-22-26() = fig-canvas(100, 67.7, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（p.400，200 dpi，窗口 650×440，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 650, (440 - y) * 100 / 650)
  let u = 100 / 650
  let thin = fig-thin-stroke

  rect(tf(4, 4), tf(646, 436), stroke: fig-stroke, fill: none)
  // 平台：顶面与侧面
  line(tf(50, 140), tf(95, 85), tf(598, 85), tf(598, 140), stroke: fig-stroke)
  rect(tf(50, 140), tf(598, 178), stroke: fig-stroke, fill: none)
  for y in (148, 154, 160, 166, 172) {
    line(tf(52, y), tf(596, y), stroke: thin)
  }
  // 六个滚轮
  for x in (100, 183, 265, 348, 430, 512) {
    circle(tf(x, 190), radius: 11 * u, stroke: fig-stroke, fill: shade)
  }
  // 台车
  line(tf(75, 62), tf(88, 55), tf(245, 55), tf(245, 112), tf(75, 112), close: true, stroke: fig-stroke)
  line(tf(85, 66), tf(240, 66), stroke: thin)
  line(tf(85, 66), tf(85, 100), stroke: thin)
  for x in (103, 205) {
    circle(tf(x, 112), radius: 17 * u, stroke: fig-stroke, fill: white)
    circle(tf(x, 112), radius: 8 * u, stroke: thin, fill: shade)
  }
  // 照相机三脚架
  rect(tf(290, 308), tf(375, 345), stroke: fig-stroke, fill: shade)
  rect(tf(312, 296), tf(352, 308), stroke: fig-stroke, fill: white)
  circle(tf(305, 303), radius: 6 * u, stroke: thin, fill: white)
  circle(tf(360, 303), radius: 6 * u, stroke: thin, fill: white)
  line(tf(322, 348), tf(295, 405), stroke: fig-stroke)
  line(tf(332, 348), tf(332, 405), stroke: fig-stroke)
  line(tf(342, 348), tf(368, 405), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 22-27 (p.401) F-t 图：F₁₋₂ 在轴上方、F₂₋₁ 在轴下方，等宽矩形脉冲。
// ---------------------------------------------------------------------------
#let fig-22-27() = fig-canvas(100, 76.2, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描页图像素坐标（p.401，100 dpi，窗口 x122–437、y92–332，y 向下）换算到画布
  let tf(x, y) = ((x - 122) * 100 / 315, (332 - y) * 100 / 315)

  rect(tf(122, 92), tf(437, 332), stroke: fig-stroke, fill: none)
  // F 轴：上端 + ，下端 −，各带短横；中段两处刻度
  line(tf(160, 108), tf(160, 302), stroke: fig-stroke)
  line(tf(160, 108), tf(168, 108), stroke: fig-stroke)
  line(tf(160, 302), tf(168, 302), stroke: fig-stroke)
  line(tf(160, 158), tf(168, 158), stroke: fig-stroke)
  line(tf(160, 258), tf(168, 258), stroke: fig-stroke)
  lab(tf(143, 112), [$F$ $+$])
  lab(tf(152, 207), [0])
  lab(tf(150, 302), [$-$])
  // t 轴（刻度在脉冲边缘）
  line(tf(160, 207), tf(428, 207), stroke: fig-stroke)
  lab(tf(428, 204), [$t$])
  // 上方脉冲 F₁₋₂
  rect(tf(205, 158), tf(398, 207), stroke: fig-stroke, fill: none)
  lab(tf(298, 150), [$F_(1-2)$])
  // 下方脉冲 F₂₋₁
  rect(tf(253, 207), tf(350, 302), stroke: fig-stroke, fill: none)
  lab(tf(302, 313), [$F_(2-1)$])
})
