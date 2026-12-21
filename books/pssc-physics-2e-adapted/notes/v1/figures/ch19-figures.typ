// 第 19 章插图：CeTZ 矢量重绘。坐标取自原书页面图（150 dpi 像素坐标，y 向下；
// 图 19-12/19-14/19-18/19-19 的坐标取自放大 1.5 倍的裁剪图），作图时统一换算 1 像素 = U。
// 照片与半色调插画（19-1、19-2、19-3、19-5…19-11、19-13、19-15）见 fig-19-*.png。
#import "@preview/cetz:0.4.2": canvas, draw

#let ink = rgb("#222222")
#let faint = luma(150)
#let fs = 8.5pt
#let vect(x) = math.bold(math.arrow(x))

#let P(p) = (p.at(0), -p.at(1))
#let arr(a, b, w: 1.2pt, col: ink, dash: none, sc: 1.1) = draw.line(P(a), P(b),
  stroke: (paint: col, thickness: w, dash: dash), mark: (end: "stealth", fill: col, scale: sc))
#let seg(a, b, w: 0.8pt, col: ink, dash: none) = draw.line(P(a), P(b),
  stroke: (paint: col, thickness: w, dash: dash))
#let lab(p, body, anchor: "center", size: fs) = draw.content(P(p), text(size: size, body), anchor: anchor)
#let ball(p, r: 14, dashed: false) = draw.circle(P(p), radius: r, fill: if dashed { none } else { white },
  stroke: (paint: ink, thickness: 0.8pt, dash: if dashed { "dashed" } else { none }))

// ---------------------------------------------------------------- 图 19-4
#let fig-19-4() = canvas(length: 0.0145cm, {
  // 第一幅
  lab((172, 38), [initial position], size: 8pt)
  lab((567, 40), [final position], size: 8pt)
  seg((170, 155), (590, 155), w: 1pt)
  seg((150, 75), (222, 153), w: 1.4pt)
  seg((500, 153), (580, 78), w: 1.4pt)
  seg((180, 72), (670, 72), col: faint, w: 0.5pt, dash: "dashed")
  ball((165, 72))
  ball((560, 75), dashed: true)
  arr((175, 82), (228, 137), w: 0.8pt, sc: 0.8, dash: "dashed")
  seg((228, 137), (505, 137), w: 0.8pt, dash: "dashed")
  arr((300, 137), (360, 137), w: 0.8pt, sc: 0.8)
  arr((505, 137), (555, 88), w: 0.8pt, sc: 0.8, dash: "dashed")
  // 第二幅
  lab((678, 217), [final position], size: 8pt)
  seg((175, 332), (660, 332), w: 1pt)
  seg((150, 255), (222, 332), w: 1.4pt)
  seg((510, 332), (722, 250), w: 1.4pt)
  seg((180, 247), (670, 247), col: faint, w: 0.5pt, dash: "dashed")
  ball((165, 247))
  ball((668, 248), dashed: true)
  arr((175, 258), (228, 315), w: 0.8pt, sc: 0.8, dash: "dashed")
  seg((228, 315), (510, 315), w: 0.8pt, dash: "dashed")
  arr((300, 315), (360, 315), w: 0.8pt, sc: 0.8)
  arr((510, 315), (655, 262), w: 0.8pt, sc: 0.8, dash: "dashed")
  // 第三幅
  lab((812, 460), [where is final position?], size: 8pt)
  seg((175, 508), (925, 508), w: 1pt)
  seg((150, 432), (222, 508), w: 1.4pt)
  ball((165, 425))
  arr((175, 433), (228, 492), w: 0.8pt, sc: 0.8, dash: "dashed")
  seg((228, 492), (905, 492), w: 0.8pt, dash: "dashed")
  for x in (365, 550, 765) { arr((x - 55, 492), (x, 492), w: 0.8pt, sc: 0.8) }
})

// ---------------------------------------------------------------- 图 19-12
#let fig-19-12() = canvas(length: 0.0105cm, {
  draw.rect(P((10, 5)), P((715, 312)), fill: luma(222), stroke: none)
  seg((118, 30), (118, 265), w: 1.2pt)
  seg((278, 30), (278, 265), w: 1.2pt)
  seg((605, 30), (605, 265), w: 1.2pt)
  arr((278, 87), (118, 87), w: 2pt, sc: 1.2)
  arr((118, 145), (605, 145), w: 2pt, sc: 1.2)
  arr((278, 202), (605, 202), w: 2pt, sc: 1.2)
  lab((187, 55), text(size: 9pt)[$vect(F)_1$])
  lab((352, 112), text(size: 9pt)[$vect(F)_2$])
  lab((445, 232), text(size: 9pt)[$vect(F)$])
})

// ---------------------------------------------------------------- 图 19-14
#let fig-19-14() = canvas(length: 0.0105cm, {
  draw.rect(P((10, 5)), P((465, 385)), fill: luma(212), stroke: none)
  draw.rect(P((465, 5)), P((720, 385)), fill: luma(238), stroke: none)
  seg((15, 190), (78, 190), w: 0.9pt, dash: "dashed")
  seg((610, 195), (705, 195), w: 0.9pt, dash: "dashed")
  arr((78, 190), (348, 83), w: 1.6pt, sc: 1.1)
  arr((78, 190), (348, 305), w: 1.6pt, sc: 1.1)
  seg((348, 83), (610, 195), w: 1pt, dash: "dashed")
  arr((78, 190), (610, 195), w: 3pt, sc: 1.2)
  lab((178, 108), text(size: 9pt)[$vect(F)_1$])
  lab((178, 280), text(size: 9pt)[$vect(F)_2$])
  lab((352, 170), text(size: 9pt)[$vect(F)$])
  lab((490, 100), text(size: 9pt)[$(vect(F)_2)$])
})

// ---------------------------------------------------------------- 图 19-16（题 11）
// 数据坐标：横轴 条数 0–8，纵轴 加速度 cm/sec² 0–75；点与直线按原图读出（约值）
#let fig-19-16() = canvas(length: 1cm, {
  let X(x) = x * 0.5
  let Y(y) = y * 0.0625
  draw.rect((-1.1, -1.0), (4.6, 5.45), stroke: 1pt)
  draw.line((X(0), Y(0)), (X(0), Y(80)), stroke: 1pt)
  draw.line((X(0), Y(0)), (X(8.8), Y(0)), stroke: 1pt)
  for (v, l) in ((25, "25"), (50, "50"), (75, "75")) {
    draw.line((X(0), Y(v)), (X(0.2), Y(v)), stroke: 1pt)
    draw.content((X(-0.25), Y(v)), text(size: 8.5pt, weight: "bold", l), anchor: "east")
  }
  draw.content((X(-0.25), Y(0)), text(size: 8.5pt, weight: "bold", [0]), anchor: "east")
  draw.content((X(0), Y(-5)), text(size: 8.5pt, weight: "bold", [0]), anchor: "north")
  for x in (2, 4, 6, 8) {
    draw.line((X(x), Y(0)), (X(x), Y(5)), stroke: 1pt)
    draw.content((X(x), Y(-5)), text(size: 8.5pt, weight: "bold", [#x]), anchor: "north")
  }
  draw.line((X(1.27), Y(0)), (X(8.3), Y(79)), stroke: 1.6pt)
  for (x, y) in ((2, 8.5), (4, 31), (6, 53), (8, 75)) {
    draw.circle((X(x), Y(y)), radius: 0.07, fill: black, stroke: none)
  }
  draw.content((X(4), Y(-17)), text(size: 8.5pt, weight: "bold", [Number of Bands]), anchor: "north")
  draw.content((-0.75, Y(38)), angle: 90deg,
    text(size: 8pt, weight: "bold", [Acceleration (cm/sec#super[2])]))
})

// ---------------------------------------------------------------- 图 19-17（题 21）
#let fig-19-17() = canvas(length: 1cm, {
  let X(t) = t * 0.3
  let Y(v) = v * 0.056
  draw.rect((-1.15, -1.0), (7.0, 3.55), stroke: 1pt)
  draw.line((X(0), Y(0)), (X(0), Y(57)), stroke: 1pt)
  draw.line((X(0), Y(0)), (X(21), Y(0)), stroke: 1pt)
  for v in (0, 10, 20, 30, 40, 50) {
    draw.line((X(0), Y(v)), (X(0.4), Y(v)), stroke: 1pt)
    draw.content((X(-0.5), Y(v)), text(size: 8.5pt, weight: "bold", [#v]), anchor: "east")
  }
  for t in range(2, 21, step: 2) {
    draw.line((X(t), Y(0)), (X(t), Y(3.5)), stroke: 1pt)
    if calc.rem(t, 4) == 0 {
      draw.content((X(t), Y(-3.5)), text(size: 8.5pt, weight: "bold", [#t]), anchor: "north")
    }
  }
  draw.content((X(0), Y(-3.5)), text(size: 8.5pt, weight: "bold", [0]), anchor: "north")
  draw.line((X(0), Y(10)), (X(2), Y(10)), (X(6), Y(30)), (X(8.3), Y(50)), (X(12.1), Y(50)),
    (X(14), Y(20)), (X(20), Y(0)), stroke: 1.8pt)
  draw.content((X(10), Y(-13)), text(size: 8.5pt, weight: "bold", [Time #h(0.2em) (seconds)]), anchor: "north")
  draw.content((-0.85, Y(26)), angle: 90deg,
    text(size: 8.5pt, weight: "bold", [Velocity #h(0.2em) (m/sec)]))
})

// ---------------------------------------------------------------- 图 19-18（题 23）
#let fig-19-18() = canvas(length: 0.0105cm, {
  draw.rect(P((5, 15)), P((710, 465)), stroke: 1pt)
  draw.rect(P((325, 100)), P((543, 210)), stroke: 1pt)
  draw.rect(P((325, 263)), P((543, 375)), stroke: 1pt)
  lab((434, 155), text(size: 9pt)[$m_1$])
  lab((434, 318), text(size: 9pt)[$m_2$])
  arr((152, 318), (303, 318), w: 1.6pt, sc: 1.2)
  lab((178, 292), text(size: 9pt)[$vect(v)_0$])
})

// ---------------------------------------------------------------- 图 19-19（题 30）
#let fig-19-19() = canvas(length: 0.0105cm, {
  draw.rect(P((5, 10)), P((695, 490)), stroke: 1pt)
  seg((20, 252), (670, 252), w: 1.4pt)
  seg((20, 355), (670, 355), w: 1.4pt)
  seg((265, 302), (408, 302), w: 0.8pt)
  // 船（竖线填充表示）
  draw.merge-path(close: true, fill: white, stroke: 0.9pt, {
    draw.line(P((110, 280)), P((190, 280)))
    draw.bezier(P((190, 280)), P((215, 302)), P((205, 282)), P((212, 292)))
    draw.bezier(P((215, 302)), P((190, 325)), P((212, 312)), P((205, 322)))
    draw.line(P((190, 325)), P((110, 325)))
  })
  for x in range(114, 190, step: 6) { seg((x, 281), (x, 324), w: 0.5pt) }
  arr((215, 302), (348, 78), w: 1.3pt, sc: 1.1)
  arr((215, 302), (395, 405), w: 1.3pt, sc: 1.1)
  // 角标：30° 以船为圆心；60° 以 F1 与河岸线的交点为圆心
  draw.arc(P((215 + 88, 302)), start: 0deg, stop: -30deg, radius: 88, stroke: 0.7pt)
  draw.arc(P((245 + 108, 252)), start: 0deg, stop: 60deg, radius: 108, stroke: 0.7pt)
  arr((353, 236), (353, 251), w: 0.7pt, sc: 0.6)
  lab((374, 200), [60°])
  lab((330, 325), [30°])
  lab((435, 68), [$F_1 =$ 400 Newtons])
  lab((541, 422), [$F_2 =$ 320 Newtons])
  lab((525, 302), [canal])
})
