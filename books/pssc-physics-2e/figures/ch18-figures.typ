// Ch.18 (Light Waves) CeTZ 线条图/光路图/薄膜干涉图/坐标图 —— 扫描页 p.296–p.313。
// 文字、字母、数字一律真文字；样式常量来自 common/series.typ，图文件不另定颜色／线宽／字号。
// 照片（18-5、18-7、18-13、18-15）另存 fig18-*.png，不在本文件。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 角度弧：折线绘制（角度单位：度）。
#let arcpts-18(cx, cy, r, a0, a1, n: 16) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts = pts + ((cx + r * calc.cos(a), cy + r * calc.sin(a)),)
  }
  pts
}

// ---------------------------------------------------------------------------
// Fig. 18-1 (p.296) 两个普通点光源 S1、S2 相距 d，屏幕在距离 L 处。
// 图来源：CeTZ 重绘（扫描 p.296）
// ---------------------------------------------------------------------------
#let fig-18-1() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.296 实测（0.168 单位／显示像素，Y 下移 6）：两源相距仅 d ≈ 5，远小于 L ≈ 71
  lab((18.8, 30.5), [$S_1$])
  lab((18.8, 19.5), [$S_2$])
  line((8.4, 27.9), (16.0, 27.9), stroke: (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
  line((8.4, 22.9), (16.0, 22.9), stroke: (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
  line((12.6, 31.0), (12.6, 28.0), stroke: fig-thin-stroke, mark: (end: ">"))
  line((12.6, 18.8), (12.6, 22.5), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((5.4, 25.6), [$d$])

  line((19.3, 25.1), (50.5, 25.1), stroke: fig-stroke, mark: (start: ">"))
  line((56.0, 25.1), (90.7, 25.1), stroke: fig-stroke, mark: (end: ">"))
  lab((53.3, 25.1), [$L$])

  line((90.7, 2.4), (90.7, 48.6), stroke: 1.6pt + fig-ink)
  lab((83.3, 7.8), [screen])
})

// ---------------------------------------------------------------------------
// Fig. 18-2 (p.297) Young 实验装置：white light → barrier(S) → barrier(S1,S2) → screen。
// 图来源：CeTZ 重绘（扫描 p.297；原为半色调示意图，标注照录为真文字）
// ---------------------------------------------------------------------------
#let fig-18-2() = fig-canvas(98, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.297 的 200 dpi 裁图坐标换算（0.07 单位/px）
  let px(x) = x * 0.07
  let py(y) = (680 - y) * 0.07
  let q(x, y) = (px(x), py(y))
  let thick = 1.8pt + fig-ink

  // 左侧近平行的斜细线（white light）
  for i in range(0, 15) {
    let y0 = 330 + i * 25
    line(q(90 + (i - 7) * 4, y0 + 40), q(340 + (i - 7) * 4, y0 - 12 - i * 1.2), stroke: fig-thin-stroke)
  }
  // 第一块板：左、下边虚线，上、右边粗线
  line(q(322, 185), q(322, 510), q(552, 603), stroke: dashy)
  line(q(322, 185), q(550, 248), q(550, 605), stroke: thick)
  circle(q(428, 382), radius: 0.5, stroke: none, fill: fig-ink)
  lab(q(447, 412), [$S$])
  lab(q(360, 157), [barrier])
  lab(q(60, 357), [white light])
  // 第二块板
  line(q(727, 127), q(727, 432), q(962, 510), stroke: fig-stroke)
  line(q(727, 127), q(962, 183), q(962, 510), stroke: thick)
  lab(q(770, 100), [barrier])
  circle(q(826, 311), radius: 0.5, stroke: none, fill: fig-ink)
  circle(q(843, 316), radius: 0.5, stroke: none, fill: fig-ink)
  lab(q(852, 293), [$S_2$])
  lab(q(814, 337), [$S_1$])
  // 屏
  line(q(1103, 72), q(1103, 362), q(1330, 420), stroke: fig-stroke)
  line(q(1103, 72), q(1330, 118), q(1330, 420), stroke: thick)
  lab(q(1150, 48), [screen])
  // 第一块板右缘到 S1、S2 的收拢光束；第二块板右缘到屏的发散光束
  for y in (270, 285, 302, 322, 345, 365) {
    line(q(560, 340 + (y - 300) * 0.1), q(905, y), stroke: fig-thin-stroke)
  }
  for y in (205, 225, 248, 268, 285, 296) {
    line(q(980, 262), q(1170, y), stroke: fig-thin-stroke)
  }
  // 屏上条纹
  for i in range(0, 8) {
    let x = 1165 + i * 15
    line(q(x, 207 + i * 1.2), q(x + 2, 285 - i * 0.8), stroke: fig-stroke)
  }
})

// ---------------------------------------------------------------------------
// Fig. 18-3 (p.298) 波纹干涉示意图：source / barrier / S1,S2 / screen，右侧 light、dark、central maximum。
// 图来源：CeTZ 重绘（扫描 p.298）
// ---------------------------------------------------------------------------
#let fig-18-3() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.298 的 100 dpi 网格坐标换算（0.16 单位/px）；图框 x∈[210,722]、y∈[113,448]（y 向下）
  let px(x) = (x - 205) * 0.16
  let py(y) = (455 - y) * 0.16
  let sp = 11.5
  let xb = 475
  // 在 [xmin,xmax]×[113,448] 内画以 (cx,cy) 为心、半径 r 的圆（折线，跨出则断开）
  let ring(cx, cy, r, xmin, xmax) = {
    let seg = ()
    for i in range(0, 361) {
      let ang = calc.pi * i / 180
      let x = cx + r * calc.cos(ang)
      let y = cy - r * calc.sin(ang)
      if x >= xmin and x <= xmax and y >= 113 and y <= 448 { seg = seg + ((px(x), py(y)),) }
      else {
        if seg.len() > 1 { line(..seg, stroke: 0.7pt + fig-ink) }
        seg = ()
      }
    }
    if seg.len() > 1 { line(..seg, stroke: 0.7pt + fig-ink) }
  }
  // 左半：以 source 为心的同心圆；右半：以 S1、S2 为心的圆（仅 barrier 右侧）
  for k in range(1, 27) { ring(235, 282, k * sp, 210, xb) }
  for k in range(1, 24) {
    ring(xb, 258, k * sp, xb, 722)
    ring(xb, 308, k * sp, xb, 722)
  }
  rect((px(210), py(448)), (px(722), py(113)), stroke: fig-stroke, fill: none)
  // barrier（竖线，中间留两缝）与屏（右侧粗线）
  line((px(xb), py(113)), (px(xb), py(250)), stroke: 1.8pt + fig-ink)
  line((px(xb), py(266)), (px(xb), py(300)), stroke: 1.8pt + fig-ink)
  line((px(xb), py(316)), (px(xb), py(448)), stroke: 1.8pt + fig-ink)
  line((px(722), py(113)), (px(722), py(448)), stroke: 1.8pt + fig-ink)
  circle((px(235), py(282)), radius: 0.7, stroke: none, fill: fig-ink)
  lab((px(268), py(270)), box(fill: white, inset: 1pt)[source])
  lab((px(464), py(260)), box(fill: white, inset: 0.5pt)[$S_1$])
  lab((px(464), py(308)), box(fill: white, inset: 0.5pt)[$S_2$])
  lab((px(494), py(105)), [barrier])
  lab((px(702), py(105)), [screen])
  // 屏侧 9 个 light / dark（自上而下依次交替），中央 light 带 central maximum 引线
  let ys = (142, 180, 216, 250, 283, 314, 344, 380, 416)
  for (i, y) in ys.enumerate() {
    lab((px(745), py(y)), if calc.rem(i, 2) == 0 [light] else [dark])
  }
  line((px(762), py(263)), (px(708), py(280)), stroke: fig-thin-stroke)
  lab((px(790), py(262)), [central \ maximum])
})

// ---------------------------------------------------------------------------
// Fig. 18-4 (p.299) 源远离狭缝：到两狭缝的光线近平行、距离近等。
// 图来源：CeTZ 重绘（扫描 p.299；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-4() = fig-canvas(100, 25, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.299 实测（0.0766 单位／显示像素）：source 在左，slits 在右（X≈92.3），
  // 两条几乎平行的路径（扫描上为白细线）分别通向两条缝。
  for (dx, dy) in ((-1.0, -0.5), (0, 0), (1.0, 0.5), (-0.5, 1.0), (0.5, -1.0), (1.5, -0.5), (-1.5, 0)) {
    circle((5.7 + dx, 11.6 + dy), radius: 0.35, stroke: none, fill: fig-ink)
  }
  lab((9.1, 14.3), [source])

  line((7.6, 11.8), (92.3, 12.0), stroke: fig-thin-stroke)
  line((7.6, 11.4), (92.3, 10.9), stroke: fig-thin-stroke)
  line((92.3, 16.1), (92.3, 12.3), stroke: 2.2pt + fig-ink)
  line((92.3, 11.7), (92.3, 11.2), stroke: 2.2pt + fig-ink)
  line((92.3, 10.5), (92.3, 7.3), stroke: 2.2pt + fig-ink)
  lab((88.3, 14.7), [slits])
})

// ---------------------------------------------------------------------------
// Fig. 18-6 (p.301) 用人眼观察双缝干涉：直灯丝源 S、光线、双缝卡片、眼。
// 图来源：CeTZ 重绘（扫描 p.301；原为半色调示意图／线条混合）
// ---------------------------------------------------------------------------
#let fig-18-6() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  circle((18, 30), radius: 3.5, stroke: fig-stroke, fill: none)
  circle((18, 18), radius: 3.5, stroke: fig-stroke, fill: none)
  line((14.5, 18), (14.5, 30), stroke: fig-stroke)
  line((21.5, 18), (21.5, 30), stroke: fig-stroke)
  lab((18, 38), [$S$])
  lab((18, 6), [straight filament source])

  for y0 in (12, 18, 24, 30, 36) {
    line((22, 24), (66, y0), stroke: fig-thin-stroke, mark: (end: ">"))
  }

  line((66, 8), (66, 16), stroke: fig-stroke)
  line((66, 22), (66, 42), stroke: fig-stroke)

  circle((84, 28), radius: 8, stroke: fig-stroke, fill: none)
  circle((80, 28), radius: 1, stroke: none, fill: fig-ink)
  line((76, 26), (73, 24), (76, 22), stroke: fig-thin-stroke)
  line((68, 14), (76, 16), (78, 20), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 18-8 (p.303) 一排点源 A、B、C（宽 w）到远处点 P 的近平行光线，中心线与 θ。
// 图来源：CeTZ 重绘（扫描 p.303）
// ---------------------------------------------------------------------------
#let fig-18-8() = fig-canvas(32, 85, width: 45%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.303 的 100 dpi 页面坐标换算（0.1 单位/px）
  let px(x) = (x - 120) * 0.1
  let py(y) = (945 - y) * 0.1
  let q(x, y) = (px(x), py(y))
  let yb = 886
  line(q(140, 888), q(418, 884), stroke: 2pt + fig-ink)
  for i in range(0, 29) {
    circle(q(178 + i * 6.0, yb + 1 - i * 0.1), radius: 0.35, stroke: none, fill: fig-ink)
  }
  for x in (178, 262, 347) { circle(q(x, yb), radius: 0.55, stroke: none, fill: fig-ink) }
  lab(q(172, 903), [$A$])
  lab(q(262, 903), [$B$])
  lab(q(348, 903), [$C$])
  // 中心线（竖虚线）与三条近平行射线
  line(q(262, yb), q(262, 205), stroke: dashy)
  content(q(250, 310), angle: 90deg, text(size: fig-font-size)[center line])
  for (x0, x1) in ((178, 315), (262, 365), (347, 410)) {
    line(q(x0, yb), q(x1, 130), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab(q(363, 112), [to P])
  // 波前直线与直角记号
  line(q(182, 857), q(347, 884), stroke: fig-stroke)
  line(q(183, 857), q(188, 868), q(194, 860), stroke: fig-thin-stroke)
  // θ（中心线与 B 的射线之间）及波前与基线夹角
  line(q(262, 762), q(279, 762), stroke: fig-thin-stroke)
  lab(q(273, 745), [$theta$])
  line(q(220, 858), q(220, 886), stroke: fig-thin-stroke)
  lab(q(207, 872), [$theta$])
  // w 尺寸线
  line(q(178, 925), q(350, 925), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(q(178, 915), q(178, 936), stroke: fig-thin-stroke)
  line(q(350, 915), q(350, 936), stroke: fig-thin-stroke)
  lab(q(262, 925), box(fill: white, inset: 1pt)[$w$])
})

// ---------------------------------------------------------------------------
// Fig. 18-9 (p.303) sinθ=λ/w： outermost 与 first pair 相差 λ 与 1/2 λ，波相消。
// 图来源：CeTZ 重绘（扫描 p.303）
// ---------------------------------------------------------------------------
#let fig-18-9() = fig-canvas(92, 94, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.303 的 200 dpi 裁图坐标换算（0.15 单位/px）
  let px(x) = (x - 30) * 0.15
  let py(y) = (625 - y) * 0.15
  let q(x, y) = (px(x), py(y))
  line(q(40, 500), q(545, 500), stroke: 2pt + fig-ink)
  for i in range(0, 21) {
    circle(q(100 + i * 17.25, 500), radius: 0.45, stroke: none, fill: fig-ink)
  }
  for x in (100, 270, 445) { circle(q(x, 500), radius: 0.7, stroke: none, fill: fig-ink) }
  lab(q(100, 527), [$A$])
  lab(q(278, 542), [$B$])
  lab(q(445, 522), [$C$])
  lab(q(195, 521), [sources])
  // 中心线、射线、to P
  line(q(272, 495), q(272, 45), stroke: dashy)
  content(q(258, 300), angle: 90deg, text(size: fig-font-size)[center line])
  for (x0, x1, y1) in ((100, 320, 48), (270, 462, 110), (445, 600, 185)) {
    line(q(x0, 500), q(x1, y1), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab(q(475, 65), [to P])
  // 波前直线、直角记号
  line(q(118, 342), q(445, 497), stroke: fig-stroke)
  line(q(165, 364), q(190, 358), q(184, 385), stroke: fig-thin-stroke)
  // λ、1/2 λ 尺寸线与 θ
  line(q(55, 488), q(140, 362), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(108, 425), [$lambda$])
  line(q(213, 485), q(262, 418), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(212, 432), [$1/2 lambda$])
  line(..arcpts-18(px(272), py(415), 9, 63, 90), stroke: fig-thin-stroke)
  lab(q(303, 380), [$theta$])
  lab(q(347, 484), [$theta$])
  // first pair 弧（自 B 到 C，两端箭头）与 w 尺寸线
  bezier(q(262, 507), q(435, 508), q(300, 548), q(400, 548), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(365, 548), box(fill: white, inset: 1pt)[first pair])
  line(q(105, 588), q(445, 588), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(q(105, 570), q(105, 610), stroke: fig-thin-stroke)
  line(q(445, 570), q(445, 610), stroke: fig-thin-stroke)
  lab(q(272, 588), box(fill: white, inset: 1pt)[$w$])
})

// ---------------------------------------------------------------------------
// Fig. 18-10 (p.304) sinθ=2λ/w：点源分 4 区间 1/2/3/4，成对相消。
// 图来源：CeTZ 重绘（扫描 p.304）
// ---------------------------------------------------------------------------
#let fig-18-10() = fig-canvas(83, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.304 的 200 dpi 裁图坐标换算（0.17 单位/px）
  let px(x) = (x - 60) * 0.17
  let py(y) = (415 - y) * 0.17
  let q(x, y) = (px(x), py(y))
  line(q(65, 295), q(520, 295), stroke: 2pt + fig-ink)
  for g in (125, 210, 295, 380) {
    for i in range(0, 6) { circle(q(g + i * 14, 295), radius: 0.4, stroke: none, fill: fig-ink) }
  }
  circle(q(462, 295), radius: 0.7, stroke: none, fill: fig-ink)
  // 区间分隔线、编号、w 尺寸线
  for x in (120, 205, 290, 375) { line(q(x, 298), q(x, 360), stroke: fig-stroke) }
  line(q(462, 298), q(462, 410), stroke: fig-stroke)
  line(q(120, 393), q(462, 393), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(q(120, 362), q(120, 410), stroke: fig-stroke)
  lab(q(290, 393), box(fill: white, inset: 1pt)[$w$])
  for (x, n) in ((165, "1"), (248, "2"), (330, "3"), (415, "4")) { lab(q(x, 337), [#n]) }
  // 近平行射线与波前
  for x0 in (125, 205, 290, 375, 462) {
    line(q(x0, 295), q(540, 295 - 0.53 * (540 - x0)), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  line(q(385, 160), q(462, 293), stroke: fig-stroke)
  line(q(378, 175), q(395, 172), q(390, 158), stroke: fig-thin-stroke)
  lab(q(250, 205), [$2 lambda$])
  lab(q(295, 232), [$3/2 lambda$])
  lab(q(348, 245), [$lambda$])
  lab(q(402, 265), [$1/2 lambda$])
})

// ---------------------------------------------------------------------------
// Fig. 18-11 (p.304) sinθ=3λ/2w：三区间，部分加强。
// 图来源：CeTZ 重绘（扫描 p.304）
// ---------------------------------------------------------------------------
#let fig-18-11() = fig-canvas(100, 74, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.304 实测（0.1678 单位／显示像素）：光线仰角 52°，波前与基线成 θ ≈ 37°
  let base = 22.0
  line((7.6, base), (92.3, base), stroke: 2pt + fig-ink)
  for (x0, n) in ((18.1, 6), (37.2, 7), (56.6, 7)) {
    for i in range(0, n) { circle((x0 + i * 2.7, base), radius: 0.6, stroke: none, fill: fig-ink) }
  }
  line((17.8, 21.5), (17.8, 5.9), stroke: fig-stroke)
  line((72.2, 21.5), (72.2, 5.9), stroke: fig-stroke)
  line((17.8, 11.7), (72.2, 11.7), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((43.8, 11.7), box(fill: white, inset: 1pt)[$w$])

  // 近平行射线（仰角 52°）
  let t52 = calc.tan(52deg)
  for (xo, ye) in ((18.1, 70.5), (29.9, 66.6), (42.5, 58.0), (55.9, 47.8), (71.8, 44.0)) {
    line((xo, base), (xo + (ye - base) / t52, ye), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 波前（自第一条光线垂直落到 C）与直角记号
  let c = (71.8, 22.3)
  let p1 = (38.6, 47.2)
  line(p1, c, stroke: fig-stroke)
  let uw = (0.8, -0.6)
  let ur = (-0.616, -0.788)
  line((p1.at(0) + 1.8 * uw.at(0), p1.at(1) + 1.8 * uw.at(1)),
       (p1.at(0) + 1.8 * (uw.at(0) + ur.at(0)), p1.at(1) + 1.8 * (uw.at(1) + ur.at(1))),
       (p1.at(0) + 1.8 * ur.at(0), p1.at(1) + 1.8 * ur.at(1)), stroke: fig-thin-stroke)
  line(..arcpts-18(c.at(0), c.at(1), 8.4, 143.2, 180), stroke: fig-thin-stroke)

  lab((22.8, 38.8), [$3/2 lambda$])
  lab((38.9, 33.7), [$lambda$])
  lab((53.4, 28.5), [$1/2 lambda$])
  lab((60.7, 25.7), [$theta$])
})

// ---------------------------------------------------------------------------
// Fig. 18-12 (p.304) 单缝衍射强度分布曲线（中央主极大 + 递减旁极大）。
// 图来源：CeTZ 重绘（扫描 p.304）
// ---------------------------------------------------------------------------
#let fig-18-12() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((8, 8), (96, 8), stroke: fig-thin-stroke, mark: (end: ">"))
  line((50, 8), (50, 44), stroke: fig-thin-stroke, mark: (end: ">"))

  let pts = ()
  for i in range(0, 181) {
    let x = 8 + i * 88 / 180
    let u = (x - 50) * 0.28
    let s = if calc.abs(u) < 0.0001 { 1 } else { calc.sin(u) / u }
    let y = 8 + 34 * s * s
    pts = pts + ((x, y),)
  }
  line(..pts, stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 18-14 (p.306) 分辨率：(a) 小孔成模糊但可分辨的像；(b) 孔更小，像重叠不可分辨。
// 图来源：CeTZ 重绘（扫描 p.306；原为半色调示意图／线条混合）
// ---------------------------------------------------------------------------
#let res-panel(cy, small) = {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let ph = if small { 1.2 } else { 2.6 }
  let r = if small { 7 } else { 3.2 }
  circle((10, cy + 5), radius: 1.2, stroke: none, fill: fig-ink)
  circle((10, cy - 5), radius: 1.2, stroke: none, fill: fig-ink)
  lab((6, cy + 8), [$S_1$])
  lab((6, cy - 8), [$S_2$])
  lab((14, cy - 18), [point sources])

  line((38, cy - 14), (44, cy - 10), (44, cy + 10), (38, cy + 14), close: true, stroke: fig-stroke, fill: none)
  circle((41, cy), radius: ph, stroke: none, fill: fig-ink)
  lab((41, cy + 18), [barrier])
  lab((54, cy + 7), [pinhole])

  line((80, cy - 14), (86, cy - 10), (86, cy + 10), (80, cy + 14), close: true, stroke: fig-stroke, fill: none)
  lab((83, cy - 18), [screen])
  line((11, cy + 5), (41, cy), (83, cy + 4), stroke: fig-thin-stroke)
  line((11, cy - 5), (41, cy), (83, cy - 4), stroke: fig-thin-stroke)
  for rr in (r, r * 0.72, r * 0.44) {
    circle((83, cy + 4), radius: rr, stroke: fig-thin-stroke, fill: none)
    circle((83, cy - 4), radius: rr, stroke: fig-thin-stroke, fill: none)
  }
  lab((96, cy + 6), [$I_2$])
  lab((96, cy - 6), [$I_1$])
}

#let fig-18-14() = fig-canvas(100, 80, width: 88%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  res-panel(59, false)
  res-panel(20, true)
  lab((24, 74), [(a)])
  lab((24, 35), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 18-16 (p.308) 薄膜两条最重要的反射光线 1、2。
// 图来源：CeTZ 重绘（扫描 p.308；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-16() = fig-canvas(100, 69, width: 56%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.308 实测（0.1695 单位／显示像素；入射线与竖直成 35°）
  rect((11.9, 28.8), (89.5, 39.0), fill: shade, stroke: fig-thin-stroke)
  for x in range(14, 89, step: 7) {
    line((x, 28.8), (x + 3, 39.0), stroke: fig-thin-stroke)
  }
  let t0 = (39.1, 39.0)
  let b0 = (42.3, 28.8)
  let t1 = (45.4, 39.0)
  // 入射线（粗）、膜内折射线、出射线
  line((20.8, 65.8), (30.0, 52.0), stroke: fig-stroke, mark: (end: ">"))
  line((30.0, 52.0), t0, stroke: fig-stroke)
  line(t0, b0, stroke: fig-stroke)
  line(b0, (50.0, 17.0), stroke: fig-stroke)
  line((50.0, 17.0), (57.6, 5.9), stroke: fig-stroke, mark: (end: ">"))
  // 反射线 1：由 T0 向右上
  line(t0, (51.0, 55.9), stroke: fig-stroke, mark: (end: ">"))
  line((51.0, 55.9), (56.9, 65.6), stroke: fig-stroke)
  // 反射线 2：由 B0 上行至 T1，再向右上
  line(b0, t1, stroke: fig-stroke, mark: (end: ">"))
  line(t1, (56.4, 55.4), stroke: fig-stroke, mark: (end: ">"))
  line((56.4, 55.4), (63.6, 65.3), stroke: fig-stroke)
  // 虚线小箭头（部分向内反射）
  line((45.4, 38.5), (47.1, 33.9), stroke: (paint: fig-ink, dash: "dashed", thickness: 0.7pt), mark: (end: ">"))
  lab((57.6, 63.4), [1])
  lab((65.4, 63.2), [2])
})

// ---------------------------------------------------------------------------
// Fig. 18-17 / 18-18 / 18-19 (p.308–p.309) 三种膜厚下反射光线 1、2。
// 图来源：CeTZ 重绘（扫描 p.308–p.309；原为半色调示意图）
// ---------------------------------------------------------------------------

// 18-17：λ 厚（扫描 p.308，0.1695 单位／显示像素）
#let fig-18-17() = fig-canvas(100, 70, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((23.1, 26.3), (87.0, 28.7), fill: shade, stroke: fig-thin-stroke)
  // λ 尺寸线（竖直，长 47，高于膜）
  line((19.3, 52.5), (19.3, 5.4), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((17.0, 52.5), (21.6, 52.5), stroke: fig-thin-stroke)
  line((17.0, 5.4), (21.6, 5.4), stroke: fig-thin-stroke)
  lab((19.3, 28.8), box(fill: white, inset: 1pt)[$lambda$])
  let h = (45.1, 28.3)
  line((38.6, 60.5), (41.9, 44.0), stroke: fig-stroke, mark: (end: ">"))
  line((41.9, 44.0), h, stroke: fig-stroke)
  line(h, (47.3, 17.0), stroke: fig-stroke)
  line((47.3, 17.0), (49.2, 6.3), stroke: fig-stroke, mark: (end: ">"))
  line(h, (50.5, 59.2), stroke: fig-stroke, mark: (end: ">"))
  line((45.1, 27.0), (52.4, 59.6), stroke: fig-stroke, mark: (end: ">"))
  lab((47.5, 59.3), [1])
  lab((54.2, 59.3), [2])
})

// 18-18：λ/4 厚（扫描 p.309）
#let fig-18-18() = fig-canvas(100, 67, width: 53%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((16.3, 24.2), (93.2, 35.1), fill: shade, stroke: fig-thin-stroke)
  line((11.5, 35.6), (11.5, 24.9), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((8.9, 35.6), (14.1, 35.6), stroke: fig-thin-stroke)
  line((8.9, 24.9), (14.1, 24.9), stroke: fig-thin-stroke)
  lab((6.4, 30.9), [$1/4 lambda$])
  let t0 = (40.7, 34.2)
  let b0 = (42.9, 24.6)
  line((35.6, 63.6), (38.0, 48.0), stroke: fig-stroke, mark: (end: ">"))
  line((38.0, 48.0), t0, stroke: fig-stroke)
  line(t0, b0, stroke: fig-stroke)
  line(b0, (45.5, 12.0), stroke: fig-stroke)
  line((45.5, 12.0), (47.1, 2.5), stroke: fig-stroke, mark: (end: ">"))
  line(t0, (43.5, 48.0), stroke: fig-stroke, mark: (end: ">"))
  line((43.5, 48.0), (45.4, 63.6), stroke: fig-stroke)
  line(b0, (46.8, 40.0), stroke: fig-stroke, mark: (end: ">"))
  line((46.8, 40.0), (50.5, 63.0), stroke: fig-stroke)
  lab((43.7, 62.7), [1])
  lab((53.1, 62.7), [2])
})

// 18-19：λ/2 厚（扫描 p.309）
#let fig-18-19() = fig-canvas(100, 81, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((16.6, 24.6), (88.3, 47.5), fill: shade, stroke: fig-thin-stroke)
  line((10.7, 48.0), (10.7, 24.9), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((8.1, 48.0), (13.3, 48.0), stroke: fig-thin-stroke)
  line((8.1, 24.9), (13.3, 24.9), stroke: fig-thin-stroke)
  lab((11.5, 36.4), [$1/2 lambda$])
  let t0 = (41.7, 47.5)
  let b0 = (46.3, 24.6)
  line((36.1, 76.3), (38.8, 62.0), stroke: fig-stroke, mark: (end: ">"))
  line((38.8, 62.0), t0, stroke: fig-stroke)
  line(t0, b0, stroke: fig-stroke)
  line(b0, (48.0, 14.0), stroke: fig-stroke)
  line((48.0, 14.0), (49.7, 3.7), stroke: fig-stroke, mark: (end: ">"))
  line(t0, (44.5, 62.0), stroke: fig-stroke, mark: (end: ">"))
  line((44.5, 62.0), (47.1, 75.4), stroke: fig-stroke)
  line(b0, (50.5, 47.5), stroke: fig-stroke, mark: (end: ">"))
  line((50.5, 47.5), (55.6, 75.4), stroke: fig-stroke)
  lab((44.6, 74.1), [1])
  lab((58.5, 73.7), [2])
})

// ---------------------------------------------------------------------------
// Fig. 18-20 (p.310) 透射光：未反射光线 a 与两次反射光线 b 叠加。
// 图来源：CeTZ 重绘（扫描 p.310；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-20() = fig-canvas(90, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.310 的 200 dpi 裁图坐标换算（0.15 单位/px）
  let px(x) = (x - 30) * 0.15
  let py(y) = (470 - y) * 0.15
  let q(x, y) = (px(x), py(y))
  rect(q(88, 302), q(568, 230), fill: shade, stroke: fig-thin-stroke)
  for x in range(100, 560, step: 55) {
    line(q(x, 300), q(x + 25, 232), stroke: fig-thin-stroke)
  }
  line(q(255, 50), q(291, 232), stroke: 2.2pt + fig-ink, mark: (end: ">"))
  line(q(291, 232), q(303, 300), stroke: fig-stroke, mark: (end: ">"))
  line(q(303, 300), q(314, 410), stroke: fig-stroke, mark: (end: ">"))
  line(q(291, 232), q(306, 135), stroke: fig-stroke, mark: (end: ">"))
  line(q(303, 300), q(317, 232), stroke: fig-stroke, mark: (end: ">"))
  line(q(317, 232), q(333, 132), stroke: fig-stroke, mark: (end: ">"))
  line(q(317, 232), q(355, 425), stroke: dashy)
  line(q(342, 345), q(346, 365), stroke: fig-stroke, mark: (end: ">"))
  lab(q(287, 148), [1])
  lab(q(350, 150), [2])
  lab(q(308, 420), [$a$])
  lab(q(372, 418), [$b$])
})

// ---------------------------------------------------------------------------
// Fig. 18-21 (p.310) 膜厚 λ/2：透射光线 a 与两次反射光线 b 相互加强。
// 图来源：CeTZ 重绘（扫描 p.310；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-21() = fig-canvas(90, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.310 的 200 dpi 裁图坐标换算（0.15 单位/px）
  let px(x) = (x - 30) * 0.15
  let py(y) = (470 - y) * 0.15
  let q(x, y) = (px(x), py(y))
  rect(q(138, 333), q(580, 193), fill: shade, stroke: fig-thin-stroke)
  for x in range(150, 570, step: 55) {
    line(q(x, 330), q(x + 25, 196), stroke: fig-thin-stroke)
  }
  // ½λ 尺寸线
  line(q(55, 195), q(120, 195), stroke: fig-thin-stroke)
  line(q(55, 335), q(120, 335), stroke: fig-thin-stroke)
  line(q(88, 197), q(88, 333), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(q(78, 265), box(fill: white, inset: 1pt)[$1/2 lambda$])
  // 入射线贯穿膜至下表面；下表面向上反射；虚线 b 向下穿出
  line(q(252, 60), q(305, 333), stroke: 2.2pt + fig-ink, mark: (mark: ">", pos: 0.5))
  line(q(305, 333), q(326, 440), stroke: fig-stroke, mark: (end: ">"))
  line(q(305, 333), q(335, 193), stroke: fig-stroke, mark: (end: ">"))
  line(q(335, 193), q(388, 445), stroke: dashy)
  line(q(350, 255), q(354, 275), stroke: fig-stroke, mark: (end: ">"))
  lab(q(312, 452), [$a$])
  lab(q(405, 447), [$b$])
})

// ---------------------------------------------------------------------------
// Fig. 18-22 (p.312, For Problem 6) 单缝直射光 + 玻璃板反射光构成双缝源，60 cm，放大镜与眼。
// 图来源：CeTZ 重绘（扫描 p.312）
// ---------------------------------------------------------------------------
#let fig-18-22() = fig-canvas(98, 33, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.312 的 100 dpi 页面坐标换算（0.14 单位/px）
  let px(x) = (x - 115) * 0.14
  let py(y) = (990 - y) * 0.14
  let q(x, y) = (px(x), py(y))
  rect(q(115, 985), q(815, 752), stroke: fig-thin-stroke, fill: none)
  // 光源、单缝（竖粗线）
  circle(q(172, 862), radius: 0.7, stroke: fig-stroke, fill: white)
  line(q(188, 905), q(188, 815), stroke: 2pt + fig-ink)
  content(q(150, 838), text(size: fig-font-size)[light \ source])
  lab(q(225, 853), [single slit])
  // 60 cm 尺寸线
  line(q(190, 830), q(688, 830), stroke: fig-thin-stroke)
  lab(q(440, 830), box(fill: white, inset: 1pt)[60 cm])
  line(q(190, 813), q(190, 847), stroke: fig-stroke)
  line(q(688, 815), q(688, 850), stroke: fig-stroke)
  // 光线与虚线（虚像）
  line(q(175, 862), q(712, 893), stroke: 1.4pt + fig-ink)
  line(q(190, 868), q(712, 893), stroke: fig-stroke)
  line(q(188, 900), q(455, 900), stroke: dashy)
  line(q(185, 935), q(455, 908), stroke: dashy)
  lab(q(250, 945), [virtual image of slit])
  circle(q(188, 935), radius: 0.35, stroke: none, fill: fig-ink)
  // 玻璃板（带斜线阴影）
  rect(q(455, 930), q(690, 903), stroke: fig-stroke, fill: none)
  for x in range(480, 690, step: 45) { line(q(x, 928), q(x + 12, 905), stroke: fig-thin-stroke) }
  lab(q(560, 942), [glass plate])
  // 透镜与眼（示意）
  bezier(q(718, 862), q(718, 905), q(738, 875), q(738, 892), stroke: fig-stroke, fill: none)
  bezier(q(718, 862), q(718, 905), q(700, 875), q(700, 892), stroke: fig-stroke, fill: none)
  circle(q(755, 885), radius: 1.6, stroke: fig-stroke, fill: none)
  circle(q(752, 885), radius: 0.5, stroke: none, fill: fig-ink)
})

// ---------------------------------------------------------------------------
// Fig. 18-23 (p.313, For Problem 12) 光线斜穿单缝（小于 90°），人眼观察。
// 图来源：CeTZ 重绘（扫描 p.313）
// ---------------------------------------------------------------------------
#let fig-18-23() = fig-canvas(98, 25, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.313 的 100 dpi 页面坐标换算（0.14 单位/px）
  let px(x) = (x - 130) * 0.14
  let py(y) = (255 - y) * 0.14
  let q(x, y) = (px(x), py(y))
  rect(q(130, 250), q(815, 92), stroke: fig-thin-stroke, fill: none)
  // 灯丝光源：灯泡、竖直灯丝、底座，周围放射短线，`S`
  circle(q(225, 160), radius: 2.0, stroke: fig-stroke, fill: none)
  line(q(215, 130), q(215, 185), stroke: fig-stroke)
  line(q(235, 130), q(235, 185), stroke: fig-stroke)
  line(q(205, 200), q(245, 200), stroke: fig-stroke)
  lab(q(225, 110), [$S$])
  line(q(200, 105), q(215, 125), stroke: fig-thin-stroke)
  line(q(270, 105), q(245, 125), stroke: fig-thin-stroke)
  lab(q(225, 230), [straight filament source])
  // 向右的平行光线
  for y in (132, 140, 150, 158, 170, 178, 188, 196) {
    line(q(150, y), q(490, y - 3), stroke: fig-thin-stroke)
  }
  // 狭缝板（斜置）、斜入射光线、less than 90°
  line(q(655, 100), q(670, 195), stroke: 1.6pt + fig-ink)
  line(q(570, 152), q(662, 148), stroke: fig-stroke, mark: (end: ">"))
  line(q(600, 128), q(615, 142), stroke: fig-thin-stroke)
  lab(q(560, 112), [less than $90 degree$])
  // 观察者头（示意）
  circle(q(740, 160), radius: 3.8, stroke: fig-stroke, fill: none)
  circle(q(716, 152), radius: 0.4, stroke: none, fill: fig-ink)
  line(q(720, 168), q(716, 200), q(745, 205), stroke: fig-thin-stroke)
})
