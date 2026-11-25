// Ch.12 (Reflection and Images) CeTZ 线条图 —— 扫描页 p.200–p.218。
// 线条图／光路／反射示意图一律矢量重绘；照片另存 fig12-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz
#let rot = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 抛物线镜：顶点 (xv,yc)，开口向左，高度 h，焦距 f（k=1/(4f)）。
#let parabola(xv, yc, h, f, n: 24) = {
  let pts = ()
  for i in range(0, n + 1) {
    let yy = yc - h / 2 + i * h / n
    let xx = xv - (yy - yc) * (yy - yc) / (4 * f)
    pts = pts + ((xx, yy),)
  }
  pts
}

// 镜背短斜线（阴影线）：沿直线 (x0,y0)->(x1,y1) 均布。
#let hatch(x0, y0, x1, y1, n: 9, len: 2.2) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// ---------------------------------------------------------------------------
// Fig. 12-2 (p.201) 扩展光源成影截面图：光源、障碍物、屏、a b c d。
// ---------------------------------------------------------------------------
#let fig-12-2() = fig-canvas(64, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.201 @200dpi 裁图（rect 1000,200,1640,640），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 44 - y * k)
  // 屏（斜置的四边形）
  line(P(437, 28), P(590, 55), P(590, 368), P(437, 305), close: true, stroke: fig-stroke, fill: white)
  // 屏上的点画：本影致密，半影渐稀
  for ix in range(0, 17) {
    for iy in range(0, 34) {
      let x = 462 + ix * 5
      let y = 100 + iy * 5
      let dx = (x - 520) / 28
      let dy = (y - 188) / 82
      let d = dx * dx + dy * dy
      let h = calc.rem(ix * 7 + iy * 13 + ix * iy, 11)
      if d < 1 and h < 11 * (1 - d) + 1 and (d < 0.4 or h < 6) {
        circle(P(x + calc.rem(h, 3), y + calc.rem(h * 2, 3)), radius: 0.12, stroke: none, fill: fig-ink)
      }
    }
  }
  // 光源与障碍物
  circle(P(112, 185), radius: 6.2, stroke: fig-stroke, fill: white)
  circle(P(358, 195), radius: 3.8, stroke: fig-stroke, fill: white)
  // 障碍物右侧的黑色月牙
  let cres = ()
  for i in range(0, 13) {
    let a = -80deg + 160deg / 12 * i
    cres.push(P(358 + 37 * calc.cos(a), 195 + 37 * calc.sin(a)))
  }
  for i in range(0, 13) {
    let a = 80deg - 160deg / 12 * i
    cres.push(P(321 + 40 * calc.cos(a), 195 + 40 * calc.sin(a)))
  }
  line(..cres, close: true, fill: fig-ink, stroke: none)
  // 光线：外切线与交叉线
  line(P(118, 126), P(358, 158), P(520, 175), stroke: fig-stroke)
  line(P(118, 245), P(358, 232), P(520, 215), stroke: fig-stroke)
  line(P(118, 245), P(350, 158), P(512, 85), stroke: fig-stroke)
  line(P(118, 126), P(350, 232), P(512, 298), stroke: fig-stroke)
  // 标注
  lab(P(90, 95), [Light source])
  line(P(52, 108), P(58, 148), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(385, 33), [screen])
  line(P(420, 40), P(462, 60), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(310, 285), [obstacle])
  line(P(350, 270), P(352, 238), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(512, 78), [$a$])
  lab(P(512, 322), [$b$])
  lab(P(578, 135), [$c$])
  lab(P(572, 250), [$d$])
  line(P(568, 150), P(528, 172), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(560, 240), P(525, 215), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 12-5 (p.202) 单眼判断距离实验（两人以铁丝相触的素描线条图）。
// ---------------------------------------------------------------------------
#let fig-12-5() = image("/books/pssc-physics-2e/figures/fig12-5.png", width: 70%)

// ---------------------------------------------------------------------------
// Fig. 12-6 (p.203) 双目视觉：两眼视线会聚于铁丝端点（素描线条图）。
// ---------------------------------------------------------------------------
#let fig-12-6() = image("/books/pssc-physics-2e/figures/fig12-6.png", width: 54%)

// ---------------------------------------------------------------------------
// Fig. 12-9 (p.205) 平面镜成像：箭 HT 与虚像 H'T'，实线光线＋虚线延长线。
// ---------------------------------------------------------------------------
#let fig-12-9() = fig-canvas(64, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.205 @200dpi 裁图（rect 1010,890,1650,1350），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 46 - y * k)
  // 镜（斜线阴影的细长条）
  rect(P(308, 60), P(325, 395), stroke: fig-stroke, fill: white)
  hatch(31.6, 46 - 39.2, 31.6, 46 - 6.4, n: 20, len: 1.4)
  lab(P(375, 42), [Mirror])
  line(P(350, 55), P(326, 90), stroke: fig-thin-stroke, mark: (end: ">"))
  // 眼
  circle(P(540, 78), radius: 1.9, stroke: fig-stroke, fill: white)
  circle(P(540, 78), radius: 0.8, stroke: none, fill: fig-ink)
  // 来自 T 的细光线（图中为白线）与其虚线延长
  line(P(565, 382), P(323, 232), P(528, 98), stroke: fig-thin-stroke)
  line(P(565, 382), P(323, 247), P(545, 100), stroke: fig-thin-stroke)
  line(P(95, 382), P(323, 232), stroke: (paint: fig-ink, thickness: 0.4pt, dash: "dashed"))
  line(P(95, 382), P(323, 247), stroke: (paint: fig-ink, thickness: 0.4pt, dash: "dashed"))
  // 来自 H 的两条光线
  line(P(535, 278), P(323, 172), P(528, 65), stroke: fig-stroke)
  line(P(535, 278), P(323, 188), P(548, 96), stroke: fig-stroke)
  line(P(323, 172), P(122, 272), stroke: dashy)
  line(P(323, 188), P(122, 272), stroke: dashy)
  // 物箭 HT 与虚像 H'T'
  line(P(565, 382), P(535, 278), stroke: fig-stroke, mark: (end: ">"))
  line(P(95, 382), P(122, 272), stroke: dashy, mark: (end: ">"))
  lab(P(563, 278), [H])
  lab(P(585, 385), [T])
  lab(P(95, 278), [H'])
  lab(P(70, 385), [T'])
})

// ---------------------------------------------------------------------------
// Fig. 12-10 (p.205) 平面镜单条光线几何：H、H'、L、M，角 i、r、1、2。
// ---------------------------------------------------------------------------
#let fig-12-10() = fig-canvas(64, 53, width: 92%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.205 @200dpi 裁图（rect 1010,1470,1650,2000），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 53 - y * k)
  let L0 = (322, 228)
  // 带阴影线的两个三角形
  line(P(..L0), P(580, 435), P(70, 435), close: true, stroke: none, fill: white)
  for i in range(1, 25) {
    // 斜线 "\" ：从左上到右下，覆盖 H'LH 三角形
    let t = i / 25
    let xa = 70 + (580 - 70) * t
    let yb = 435
    // 线与 LH' 或 LH 边的交点：水平方向 45° 阴影线
    let y0 = 228 + (435 - 228) * t
    let xl = 322 - (322 - 70) * t
    let xr = 322 + (580 - 322) * t
    line(P(xl, y0), P(xr, y0), stroke: (paint: fig-ink, thickness: 0.25pt))
  }
  // 镜（斜线细长条）与垂线 M
  rect(P(300, 40), P(322, 410), stroke: fig-stroke, fill: white)
  hatch(31.1, 53 - 40.8, 31.1, 53 - 4.4, n: 22, len: 1.4)
  line(P(318, 410), P(318, 450), stroke: fig-thin-stroke)
  // 法线
  line(P(..L0), P(580, 228), stroke: fig-thin-stroke)
  // 底线 H'—H
  line(P(70, 435), P(580, 435), stroke: fig-stroke)
  // 入射线、反射线、H'L 虚线
  line(P(580, 435), P(..L0), stroke: fig-stroke)
  line(P(..L0), P(570, 28), stroke: fig-stroke)
  line(P(70, 435), P(..L0), stroke: dashy)
  // 箭头
  line(P(497, 370), P(480, 354), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink))
  line(P(488, 94), P(506, 79.5), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink))
  // 角 r、i
  arc(P(..L0), radius: 13, start: 0deg, stop: 39deg, anchor: "origin", stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  arc(P(..L0), radius: 13, start: -39deg, stop: 0deg, anchor: "origin", stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(P(453, 175), [$r$])
  lab(P(453, 285), [$i$])
  lab(P(308, 222), [L])
  lab(P(500, 410), [1])
  lab(P(150, 400), [2])
  lab(P(30, 455), [H'])
  lab(P(300, 460), [M])
  lab(P(595, 455), [H])
})

// ---------------------------------------------------------------------------
// Fig. 12-13 (p.207) 两面直角镜的两次反射成像。
// ---------------------------------------------------------------------------
#let fig-12-13() = fig-canvas(65, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.207 @200dpi 裁图（rect 940,560,1590,1120），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 56 - y * k)
  // 带横向阴影线的镜条：a->b，厚度 w px
  let strip(a, b, w) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let L = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / L * w
    let ny = dx / L * w
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(b.at(0) + nx, b.at(1) + ny), P(a.at(0) + nx, a.at(1) + ny), close: true, stroke: fig-stroke, fill: white)
    for i in range(1, 16) {
      let t = i / 16
      let cx = a.at(0) + dx * t
      let cy = a.at(1) + dy * t
      line(P(cx, cy), P(cx + nx, cy + ny), stroke: fig-thin-stroke)
    }
  }
  // 两镜面：夹角 90°，顶点在 (245,258)
  strip((245, 258), (445, 60), 14)
  strip((245, 258), (460, 465), -14)
  // 镜面延长虚线
  line(P(135, 135), P(245, 258), stroke: dashy)
  line(P(110, 390), P(245, 258), stroke: dashy)
  // 光束（带阴影的色带）：烛 -> 镜1 -> 镜2 -> 眼
  line(P(342, 172), P(470, 168), P(342, 184), close: true, stroke: fig-stroke, fill: shade)
  rect(P(328, 178), P(345, 342), stroke: fig-stroke, fill: shade)
  line(P(330, 318), P(505, 318), P(505, 345), P(335, 345), close: true, stroke: fig-stroke, fill: shade)
  // 烛、像点、眼
  circle(P(472, 170), radius: 0.7, stroke: none, fill: fig-ink)
  lab(P(540, 168), [candle])
  circle(P(45, 332), radius: 0.7, stroke: none, fill: fig-ink)
  line(P(45, 332), P(330, 322), stroke: dashy)
  line(P(45, 332), P(332, 342), stroke: dashy)
  circle(P(520, 332), radius: (0.9, 2.2), stroke: fig-stroke, fill: white)
  line(P(500, 300), P(550, 322), P(560, 335), stroke: fig-thin-stroke)
  line(P(498, 360), P(550, 345), P(560, 335), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 12-16 (p.208) 曲面镜把平行光会聚于焦点 F。
// ---------------------------------------------------------------------------
#let fig-12-16() = fig-canvas(68, 46, width: 96%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.208 @200dpi 裁图（rect 970,1530,1650,1990），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 46 - y * k)
  let fx = 415
  let fy = 205
  let mx(y) = 628 - (y - 205) * (y - 205) / 852
  // 抛物面镜（粗线）
  let pts = ()
  for i in range(0, 25) {
    let y = -5 + i * 440 / 24
    pts.push(P(mx(y), y))
  }
  line(..pts, stroke: 1.2pt + fig-ink)
  // 入射平行光，经镜面反射过 F，并延伸至 F 左侧
  let ends = ((10, 300), (60, 272), (110, 250), (155, 237), (205, 245), (252, 237), (298, 255), (347, 285), (397, 305))
  for (y, ex) in ends {
    let x1 = mx(y)
    line(P(55, y), P(x1, y), stroke: fig-thin-stroke)
    line(P(125, y), P(135, y), stroke: fig-thin-stroke, mark: (end: ">"))
    // 反射线：镜面点 -> F -> 延长到 x = ex
    let t = (ex - x1) / (fx - x1)
    line(P(x1, y), P(ex, y + (fy - y) * t), stroke: fig-thin-stroke)
    let t2 = (ex + 16 - x1) / (fx - x1)
    let t3 = (ex + 5 - x1) / (fx - x1)
    line(P(ex + 16, y + (fy - y) * t2), P(ex + 5, y + (fy - y) * t3), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab(P(fx, fy), [*F*])
})

// ---------------------------------------------------------------------------
// Fig. 12-17 (p.209) 探照灯：黑射线平行反射，白射线散开，灰色小球面镜折回。
// ---------------------------------------------------------------------------
#let fig-12-17() = fig-canvas(64, 74, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.209 @200dpi 裁图（rect 1010,210,1650,950），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 74 - y * k)
  let fx = 497
  let fy = 362
  let mx(y) = 608 - (y - 360) * (y - 360) / 444
  let pts = ()
  for i in range(0, 25) {
    let y = 85 + i * 555 / 24
    pts.push(P(mx(y), y))
  }
  line(..pts, stroke: 1.4pt + fig-ink)
  // 锥 AFB 的边界（粗线）
  line(P(432, 35), P(fx, fy), P(432, 690), stroke: 1.4pt + fig-ink)
  // 黑射线：平行射出（带箭头）与自 F 射向镜面
  for y in (167, 245, 323, 400, 480, 555) {
    let x1 = mx(y)
    line(P(68, y), P(x1, y), stroke: fig-stroke)
    line(P(215, y), P(195, y), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink))
    line(P(fx, fy), P(x1, y), stroke: fig-thin-stroke)
    let mxp = fx + (x1 - fx) * 0.8
    let myp = fy + (y - fy) * 0.8
    line(P(fx + (x1 - fx) * 0.7, fy + (y - fy) * 0.7), P(mxp, myp), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink))
  }
  // 白射线（锥内散开）
  for (ex, ey) in ((150, 222), (300, 38), (185, 485), (310, 680)) {
    line(P(fx, fy), P(ex, ey), stroke: fig-thin-stroke)
    line(P(fx + (ex - fx) * 0.6, fy + (ey - fy) * 0.6), P(fx + (ex - fx) * 0.7, fy + (ey - fy) * 0.7), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 小球面镜（深灰），球心在 F，位于 F 左侧
  arc(P(fx, fy), radius: 3.6, start: 145deg, stop: 215deg, anchor: "origin", stroke: 2.2pt + rgb("#777777"))
  lab(P(410, 35), [$A$])
  lab(P(408, 690), [$B$])
  lab(P(535, 375), [$F$])
})

// ---------------------------------------------------------------------------
// Fig. 12-18 (p.210) 星光与镜轴成 α 角入射，反射线聚于 I 附近。
// ---------------------------------------------------------------------------
#let fig-12-18() = fig-canvas(67, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.210 @200dpi 裁图（rect 960,185,1630,545），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 36 - y * k)
  // 镜（粗弧，顶点在 (606,212)）
  let pts = ()
  for i in range(0, 21) {
    let y = 75 + i * 270 / 20
    pts.push(P(606 - (y - 212) * (y - 212) / 1900, y))
  }
  line(..pts, stroke: 1.4pt + fig-ink)
  // 轴（带断口）
  line(P(50, 213), P(190, 213), stroke: fig-stroke)
  line(P(210, 213), P(320, 213), stroke: fig-stroke)
  line(P(345, 213), P(455, 213), stroke: fig-stroke)
  line(P(470, 213), P(606, 213), stroke: fig-stroke)
  line(P(218, 180), P(218, 213), stroke: fig-thin-stroke)
  // 入射线（与轴成 α）
  let ins = (((270, 25), (585, 100)), ((180, 57), (598, 157)), ((125, 95), (606, 212)), ((75, 145), (600, 268)))
  for (a, b) in ins {
    line(P(..a), P(..b), stroke: fig-thin-stroke)
    let mx = a.at(0) + (b.at(0) - a.at(0)) * 0.12
    let my = a.at(1) + (b.at(1) - a.at(1)) * 0.12
    let nx = a.at(0) + (b.at(0) - a.at(0)) * 0.2
    let ny = a.at(1) + (b.at(1) - a.at(1)) * 0.2
    line(P(mx, my), P(nx, ny), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 反射线：镜面点 -> I(375,270) -> 延伸到左端并带箭头
  let refl = (((585, 100), 325), ((598, 157), 283), ((606, 212), 265), ((600, 268), 265))
  for (a, ex) in refl {
    let t = (ex - a.at(0)) / (375 - a.at(0))
    let ey = a.at(1) + (270 - a.at(1)) * t
    let t2 = (ex + 14 - a.at(0)) / (375 - a.at(0))
    let ey2 = a.at(1) + (270 - a.at(1)) * t2
    line(P(..a), P(ex, ey), stroke: fig-thin-stroke)
    line(P(ex + 14, ey2), P(ex, ey), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 指向星的粗箭头
  line(P(172, 80), P(112, 66), stroke: 2.2pt + fig-ink, mark: (end: "stealth", fill: fig-ink))
  lab(P(85, 50), [to star])
  lab(P(75, 232), [axis])
  lab(P(367, 235), [$F$])
  lab(P(200, 195), [$alpha$])
  lab(P(380, 290), [$I$])
})

// ---------------------------------------------------------------------------
// Fig. 12-19 (p.210) 简化版：两条特殊光线定像点 I。
// ---------------------------------------------------------------------------
#let fig-12-19() = fig-canvas(67, 35, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.210 @200dpi 裁图（rect 960,675,1630,1025），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 35 - y * k)
  let pts = ()
  for i in range(0, 21) {
    let y = 70 + i * 280 / 20
    pts.push(P(606 - (y - 207) * (y - 207) / 1900, y))
  }
  line(..pts, stroke: 1.4pt + fig-ink)
  // 轴（带断口）
  line(P(35, 207), P(150, 207), stroke: fig-stroke)
  line(P(175, 207), P(280, 207), stroke: fig-stroke)
  line(P(320, 207), P(420, 207), stroke: fig-stroke)
  line(P(455, 207), P(606, 207), stroke: fig-stroke)
  line(P(228, 180), P(228, 207), stroke: fig-thin-stroke)
  line(P(492, 180), P(492, 205), stroke: fig-thin-stroke)
  line(P(498, 208), P(498, 235), stroke: fig-thin-stroke)
  // 入射线
  line(P(108, 82), P(606, 207), stroke: fig-thin-stroke)
  line(P(98, 138), P(600, 262), stroke: fig-thin-stroke)
  line(P(170, 99), P(190, 104), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(168, 157), P(188, 162), stroke: fig-thin-stroke, mark: (end: ">"))
  // 反射线：过 F 的光线平行于轴；射向镜顶点的光线对称折回
  line(P(600, 262), P(150, 265), stroke: fig-thin-stroke)
  line(P(170, 265), P(150, 265), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(606, 207), P(230, 305), stroke: fig-thin-stroke)
  line(P(248, 300), P(230, 305), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(75, 230), [axis])
  lab(P(370, 230), [$F$])
  lab(P(385, 290), [$I$])
  lab(P(213, 192), [$alpha$])
  lab(P(473, 190), [$alpha$])
  lab(P(486, 222), [$alpha$])
})

// ---------------------------------------------------------------------------
// Fig. 12-20 (p.210) 星象排列：肉眼所见与底片所摄（两幅示意图）。
// ---------------------------------------------------------------------------
#let fig-12-20() = fig-canvas(96, 45, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.210 的 300 dpi 裁图坐标换算（0.1 单位/px，y 向下）；整块灰底
  let px(x) = x * 0.1
  let py(y) = (450 - y) * 0.1
  rect((px(0), py(450)), (px(960), py(15)), fill: shade, stroke: none)
  // (a) 的五颗星；(b) 是 (a) 绕中心转 180° 的像：x′ = 925 − x，y′ = 485 − y
  let pat = ((354, 176), (354, 214), (82, 244), (208, 244), (145, 306))
  for p in pat {
    circle((px(p.at(0)), py(p.at(1))), radius: 0.95, fill: white, stroke: none)
  }
  for p in pat {
    circle((px(925 - p.at(0)), py(485 - p.at(1))), radius: 0.95, fill: white, stroke: none)
  }
  lab((px(215), py(72)), [stars as seen])
  lab((px(720), py(68)), [stars as photographed])
  lab((px(210), py(413)), [(a)])
  lab((px(720), py(410)), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 12-23 (p.213) 双光线定像的位置与大小：H_o、H_i、S_i、f、S_o。
// ---------------------------------------------------------------------------
#let fig-12-23() = fig-canvas(140, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.213 @200dpi 裁图（rect 250,180,1650,750），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 52 - y * k)
  let arr = (end: "stealth", fill: fig-ink)
  // 镜
  let pts = ()
  for i in range(0, 21) {
    let y = 62 + i * 280 / 20
    pts.push(P(1295 - (y - 215) * (y - 215) / 870, y))
  }
  line(..pts, stroke: 1.4pt + fig-ink)
  // 轴（带断口）
  line(P(100, 215), P(215, 215), stroke: fig-stroke)
  line(P(345, 215), P(600, 215), stroke: fig-stroke)
  line(P(625, 215), P(780, 215), stroke: fig-stroke)
  line(P(800, 215), P(1280, 215), stroke: fig-stroke)
  // 物（灯泡）H_o
  circle(P(95, 125), radius: 3.4, stroke: fig-stroke, fill: white)
  line(P(80, 160), P(75, 195), P(115, 195), P(110, 160), stroke: fig-stroke)
  line(P(58, 212), P(75, 195), P(115, 195), P(132, 212), close: true, stroke: fig-stroke, fill: white)
  lab(P(150, 142), [$H_o$])
  // 像（倒立灯泡）H_i
  circle(P(660, 262), radius: 2.2, stroke: fig-stroke, fill: white)
  line(P(640, 218), P(648, 240), P(672, 240), P(680, 218), stroke: fig-stroke)
  lab(P(615, 258), [$H_i$])
  // 光线
  line(P(95, 97), P(1275, 97), stroke: fig-stroke)
  line(P(485, 97), P(500, 97), stroke: fig-stroke, mark: arr)
  line(P(990, 97), P(1005, 97), stroke: fig-stroke, mark: arr)
  line(P(95, 97), P(877, 215), P(1275, 283), stroke: fig-stroke)
  line(P(465, 153), P(485, 156), stroke: fig-stroke, mark: arr)
  line(P(1275, 100), P(877, 215), P(360, 368), stroke: fig-stroke, mark: arr)
  line(P(1275, 283), P(360, 283), stroke: fig-stroke, mark: arr)
  // F、轴、尺寸线
  line(P(877, 198), P(877, 490), stroke: fig-thin-stroke)
  line(P(95, 218), P(95, 490), stroke: fig-thin-stroke)
  line(P(662, 275), P(662, 420), stroke: fig-thin-stroke)
  line(P(1290, 290), P(1290, 430), stroke: fig-thin-stroke)
  line(P(662, 408), P(877, 408), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(P(877, 410), P(1290, 410), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(P(95, 480), P(877, 480), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(P(310, 232), [axis])
  lab(P(877, 192), [$F$])
  lab(P(765, 405), [$S_i$])
  lab(P(1085, 408), [$f$])
  lab(P(490, 483), [$S_o$])
})

// ---------------------------------------------------------------------------
// Fig. 12-24 (p.213) 相似三角形求 H_i/H_o = f/S_o。
// ---------------------------------------------------------------------------
#let fig-12-24() = fig-canvas(64, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.213 @200dpi 裁图（rect 1010,1530,1650,1960），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 36 - (y - 20) * k)
  let thick = 2.4pt + fig-ink
  let pts = ()
  for i in range(0, 21) {
    let y = 70 + i * 145 / 20
    pts.push(P(612 - (y - 135) * (y - 135) / 700, y))
  }
  line(..pts, stroke: 1.4pt + fig-ink)
  // 阴影相似三角形
  line(P(48, 78), P(48, 135), P(420, 135), close: true, fill: shade, stroke: none)
  line(P(420, 135), P(610, 168), P(610, 135), close: true, fill: shade, stroke: none)
  // 轴（带断口）
  line(P(50, 135), P(100, 135), stroke: fig-stroke)
  line(P(180, 135), P(380, 135), stroke: fig-stroke)
  line(P(460, 135), P(500, 135), stroke: fig-stroke)
  line(P(520, 135), P(610, 135), stroke: fig-stroke)
  // 光线：自物顶经 F 到镜面，再平行折回
  line(P(48, 78), P(420, 135), P(610, 168), stroke: fig-stroke)
  line(P(610, 168), P(218, 168), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink))
  // 物、像（粗箭头）
  line(P(48, 135), P(48, 78), stroke: thick, mark: (end: "stealth", fill: fig-ink))
  line(P(312, 135), P(312, 168), stroke: thick, mark: (end: "stealth", fill: fig-ink))
  // 尺寸线
  line(P(48, 135), P(48, 265), stroke: fig-thin-stroke)
  line(P(420, 135), P(420, 265), stroke: fig-thin-stroke)
  line(P(612, 215), P(612, 265), stroke: fig-thin-stroke)
  line(P(48, 250), P(420, 250), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(P(420, 250), P(612, 250), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab(P(30, 115), [$H_o$])
  lab(P(290, 152), [$H_i$])
  lab(P(150, 155), [axis])
  lab(P(422, 112), [$F$])
  lab(P(232, 250), [$S_o$])
  lab(P(518, 250), [$f$])
})

// ---------------------------------------------------------------------------
// Fig. 12-25 (p.214) 相似三角形求 H_i/H_o = S_i/f。
// ---------------------------------------------------------------------------
#let fig-12-25() = fig-canvas(65, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.214 @200dpi 裁图（rect 230,1560,880,1920），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 36 - y * k)
  let thick = 2.4pt + fig-ink
  let pts = ()
  for i in range(0, 21) {
    let y = 62 + i * 165 / 20
    pts.push(P(608 - (y - 135) * (y - 135) / 900, y))
  }
  line(..pts, stroke: 1.4pt + fig-ink)
  // 阴影相似三角形
  line(P(300, 135), P(405, 135), P(300, 163), close: true, fill: shade, stroke: none)
  line(P(405, 135), P(595, 82), P(595, 135), close: true, fill: shade, stroke: none)
  // 轴（带断口）
  line(P(40, 135), P(150, 135), stroke: fig-stroke)
  line(P(180, 135), P(210, 135), stroke: fig-stroke)
  line(P(240, 135), P(330, 135), stroke: fig-stroke)
  line(P(340, 135), P(470, 135), stroke: fig-stroke)
  line(P(500, 135), P(530, 135), stroke: fig-stroke)
  // 光线
  line(P(40, 82), P(595, 82), stroke: fig-stroke)
  line(P(230, 82), P(250, 82), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink))
  line(P(595, 82), P(405, 135), P(200, 195), stroke: fig-stroke, mark: (end: "stealth", fill: fig-ink))
  // 物、像（粗箭头）
  line(P(40, 135), P(40, 85), stroke: thick, mark: (end: "stealth", fill: fig-ink))
  line(P(300, 135), P(300, 162), stroke: thick, mark: (end: "stealth", fill: fig-ink))
  // 尺寸线
  line(P(300, 165), P(300, 290), stroke: fig-thin-stroke)
  line(P(405, 135), P(405, 290), stroke: fig-thin-stroke)
  line(P(607, 225), P(607, 290), stroke: fig-thin-stroke)
  line(P(300, 272), P(405, 272), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(P(405, 272), P(607, 272), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line(P(570, 168), P(597, 138), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(67, 108), [$H_o$])
  lab(P(272, 152), [$H_i$])
  lab(P(400, 110), [$F$])
  lab(P(500, 180), [small distance])
  lab(P(350, 275), [$S_i$])
  lab(P(500, 272), [$f$])
})

// ---------------------------------------------------------------------------
// Fig. 12-26 (p.215) 球面镜与抛物面镜的关系：C、F、两段 f。
// ---------------------------------------------------------------------------
#let fig-12-26() = fig-canvas(64, 88, width: 48%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.215 @200dpi 裁图（rect 240,180,880,1060），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 88 - y * k)
  let th = 1.2pt + fig-ink
  line(P(62, 387), P(610, 387), stroke: 1.6pt + fig-ink)
  // 球面（圆心 C(95,385)，半径 473）
  let sp = ()
  for i in range(0, 31) {
    let y = 12 + i * (828 - 12) / 30
    sp.push(P(95 + calc.sqrt(473 * 473 - (y - 385) * (y - 385)), y))
  }
  line(..sp, stroke: th)
  // 抛物面（焦点 F(335,385)，顶点 x=568）
  let pp = ()
  for i in range(0, 31) {
    let y = 18 + i * (850 - 18) / 30
    pp.push(P(568 - (y - 385) * (y - 385) / 932, y))
  }
  line(..pp, stroke: th)
  circle(P(95, 385), radius: 0.75, stroke: none, fill: fig-ink)
  circle(P(335, 385), radius: 0.75, stroke: none, fill: fig-ink)
  lab(P(95, 355), [C])
  lab(P(335, 355), [F])
  // 距离标注 f、f
  line(P(98, 405), P(98, 438), stroke: fig-thin-stroke)
  line(P(335, 400), P(335, 438), stroke: fig-thin-stroke)
  line(P(568, 400), P(568, 438), stroke: fig-thin-stroke)
  line(P(98, 422), P(198, 422), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(240, 422), P(335, 422), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(335, 422), P(425, 422), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(470, 422), P(568, 422), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(218, 422), [$f$])
  lab(P(447, 422), [$f$])
  // 标注
  lab(P(315, 680), [sphere])
  bezier(P(350, 683), P(413, 737), P(385, 680), P(405, 710), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(540, 800), [paraboloid])
  line(P(470, 800), P(402, 795), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 12-27 (p.215) 凹面镜成放大虚像：两小段镜面、物、像与眼。
// ---------------------------------------------------------------------------
#let fig-12-27() = fig-canvas(141, 71, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.215 @200dpi 裁图（rect 240,1190,1650,1900），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 71 - y * k)
  let th = 1.4pt + fig-ink
  // 镜（双线弧）及其顶部小片
  let m1 = ()
  let m2 = ()
  for i in range(0, 21) {
    let y = 55 + i * 290 / 20
    let d = y - 200
    let xx = 1024 + 0.1034 * d - 0.00095 * d * d
    m1.push(P(xx, y))
    m2.push(P(xx + 9, y))
  }
  line(..m1, stroke: fig-stroke)
  line(..m2, stroke: fig-stroke)
  // 物与像
  line(P(870, 148), P(870, 212), stroke: th)
  line(P(1168, 98), P(1182, 192), stroke: th)
  // 眼
  line(P(95, 690), P(150, 590), P(172, 545), P(200, 570), P(210, 660), P(150, 682), close: true, stroke: fig-stroke, fill: white)
  circle(P(160, 625), radius: (1.1, 2.2), stroke: fig-stroke, fill: shade)
  // 自眼射出的细光线
  line(P(190, 575), P(1175, 100), stroke: fig-thin-stroke)
  line(P(190, 590), P(1180, 190), stroke: fig-thin-stroke)
  // 标注
  let T(p, body) = content(P(..p), anchor: "west", text(size: fig-font-size)[#body])
  T((572, 40), [Small section of mirror])
  T((572, 75), [reflecting light from])
  T((572, 110), [top of object to eye])
  bezier(P(815, 80), P(1018, 165), P(900, 85), P(980, 120), stroke: fig-thin-stroke, mark: (end: ">"))
  T((715, 210), [object])
  line(P(790, 208), P(866, 185), stroke: fig-thin-stroke, mark: (end: ">"))
  T((1245, 118), [image])
  bezier(P(1240, 120), P(1186, 135), P(1215, 118), P(1198, 125), stroke: fig-thin-stroke, mark: (end: ">"))
  T((925, 412), [Small section of mirror])
  T((925, 448), [reflecting light from])
  T((925, 484), [bottom of object to eye])
  bezier(P(985, 395), P(1030, 272), P(1000, 340), P(1020, 300), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 12-28 (p.216) 凹面镜虚像双光线光路：H_o、F、S_o、f、H_i、S_i。
// ---------------------------------------------------------------------------
#let fig-12-28() = fig-canvas(141, 51, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.216 @200dpi 裁图（rect 240,930,1650,1440），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 51 - y * k)
  let thick = 2.6pt + fig-ink
  let arr = (end: "stealth", fill: fig-ink)
  let dsh = (paint: fig-ink, thickness: 0.4pt, dash: "dashed")
  // 镜
  let pts = ()
  for i in range(0, 21) {
    let y = 57 + i * 411 / 20
    pts.push(P(775 - (y - 262) * (y - 262) / 1050, y))
  }
  line(..pts, stroke: 1.4pt + fig-ink)
  // 轴（带断口）
  line(P(55, 262), P(215, 262), stroke: fig-stroke)
  line(P(240, 262), P(430, 262), stroke: fig-stroke)
  line(P(455, 262), P(985, 262), stroke: fig-stroke)
  line(P(1010, 262), P(1260, 262), stroke: fig-stroke)
  line(P(1285, 262), P(1360, 262), stroke: fig-stroke)
  lab(P(1105, 290), [axis of revolution])
  // 物、像
  circle(P(325, 262), radius: 0.6, stroke: none, fill: fig-ink)
  lab(P(325, 238), [$F$])
  line(P(503, 262), P(503, 212), stroke: thick, mark: arr)
  line(P(1322, 262), P(1322, 138), stroke: thick, mark: arr)
  lab(P(452, 185), [$H_o$])
  line(P(470, 195), P(494, 222), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(1285, 232), [$H_i$])
  // 主光线：物顶平行于轴入射、反射线过 F 并延伸
  line(P(503, 210), P(748, 208), stroke: fig-stroke)
  line(P(625, 208), P(645, 208), stroke: fig-stroke, mark: arr)
  line(P(748, 208), P(325, 262), P(110, 292), stroke: fig-stroke, mark: arr)
  line(P(570, 229), P(540, 233), stroke: fig-stroke, mark: arr)
  // 自 F 经物顶射向镜面，反射后平行于轴
  line(P(325, 262), P(503, 210), P(748, 135), stroke: fig-stroke)
  line(P(600, 168), P(620, 162), stroke: fig-stroke, mark: arr)
  line(P(748, 135), P(105, 133), stroke: fig-stroke, mark: arr)
  // 虚线延长（像的位置）
  line(P(748, 135), P(1322, 135), stroke: dsh)
  line(P(748, 208), P(1322, 138), stroke: dsh)
  // 尺寸线
  line(P(325, 262), P(325, 440), stroke: dsh)
  line(P(503, 262), P(503, 385), stroke: dsh)
  line(P(1322, 262), P(1322, 440), stroke: dsh)
  line(P(325, 370), P(398, 370), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(445, 370), P(503, 370), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(418, 370), [$S_o$])
  line(P(325, 386), P(540, 386), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(590, 386), P(775, 386), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(775, 350), P(775, 395), stroke: fig-thin-stroke)
  lab(P(565, 386), [$f$])
  line(P(325, 437), P(850, 437), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(915, 437), P(1322, 437), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(880, 437), [$S_i$])
})

// ---------------------------------------------------------------------------
// Fig. 12-29 (p.217, For Problem 5) 测量员、塔与平面镜光路。
// ---------------------------------------------------------------------------
#let fig-12-29() = fig-canvas(68, 45, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.217 @200dpi 裁图（rect 960,190,1640,640），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 45 - y * k)
  let th = 1.6pt + fig-ink
  rect(P(22, 5), P(660, 432), stroke: fig-stroke)
  circle(P(165, 87), radius: 0.9, stroke: none, fill: fig-ink)
  circle(P(520, 152), radius: 0.9, stroke: none, fill: fig-ink)
  circle(P(57, 396), radius: 0.9, stroke: none, fill: fig-ink)
  // 光线（粗线）：塔 -> 第一测量员；塔 -> 镜 -> 第二测量员
  line(P(520, 152), P(190, 92), stroke: th, mark: (end: "stealth", fill: fig-ink))
  line(P(520, 152), P(365, 358), stroke: th)
  line(P(365, 352), P(78, 393), stroke: th, mark: (end: "stealth", fill: fig-ink))
  // 镜：细长矩形
  line(P(325, 366), P(399, 322), P(406, 333), P(332, 377), close: true, stroke: fig-stroke, fill: white)
  lab(P(163, 55), [first surveyor])
  lab(P(555, 178), [tower])
  lab(P(125, 350), [second surveyor])
  lab(P(412, 390), [mirror])
})

// ---------------------------------------------------------------------------
// Fig. 12-30 (p.217, For Problem 6) 入射角与反射角四角标记 1、2、3、4。
// ---------------------------------------------------------------------------
#let fig-12-30() = fig-canvas(68, 47, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.217 @200dpi 裁图（rect 960,740,1640,1210），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 47 - y * k)
  let th = 1.6pt + fig-ink
  rect(P(22, 5), P(660, 455), stroke: fig-stroke)
  // 镜
  line(P(75, 262), P(550, 432), stroke: th)
  lab(P(597, 430), [mirror])
  // 入射线（箭头向左指向镜）、反射线（箭头向外）、法线
  line(P(615, 295), P(330, 345), stroke: th)
  line(P(580, 301), P(545, 307), stroke: th, mark: (end: "stealth", fill: fig-ink))
  line(P(316, 348), P(120, 115), stroke: th)
  line(P(150, 150), P(135, 132), stroke: th, mark: (end: "stealth", fill: fig-ink))
  line(P(316, 348), P(428, 40), stroke: th)
  // 直角符号
  line(P(321, 336), P(334, 340), P(332, 352), stroke: fig-stroke)
  lab(P(210, 278), [1])
  lab(P(297, 235), [2])
  lab(P(405, 272), [3])
  lab(P(432, 360), [4])
})

// ---------------------------------------------------------------------------
// Fig. 12-31 (p.218, For Problem 12) 汽车后视镜：8'-0"、3'-0"、2'-0"、30°。
// ---------------------------------------------------------------------------
#let fig-12-31() = fig-canvas(65, 41, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.218 @200dpi 裁图（rect 970,180,1620,590），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 41 - y * k)
  let th = 1.8pt + fig-ink
  rect(P(18, 8), P(640, 400), stroke: fig-stroke)
  line(P(70, 240), P(600, 240), stroke: fig-stroke)
  // 8'-0"
  line(P(185, 70), P(185, 238), stroke: fig-thin-stroke)
  line(P(568, 65), P(568, 365), stroke: fig-thin-stroke)
  line(P(185, 82), P(330, 82), stroke: fig-thin-stroke, mark: (start: "stealth", fill: fig-ink))
  line(P(425, 82), P(568, 82), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink))
  lab(P(378, 82), [8′–0″])
  // 窗（两端粗线）与 3'-0"
  line(P(566, 125), P(571, 168), stroke: th)
  line(P(566, 300), P(570, 362), stroke: th)
  line(P(500, 168), P(565, 168), stroke: fig-thin-stroke)
  line(P(500, 312), P(565, 312), stroke: fig-thin-stroke)
  line(P(520, 192), P(520, 170), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink))
  line(P(520, 240), P(520, 310), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink))
  lab(P(545, 215), [3′–0″])
  bezier(P(470, 335), P(545, 308), P(500, 360), P(540, 335), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(480, 350), [window])
  // 镜与 30° 线
  line(P(205, 207), P(178, 278), stroke: th)
  line(P(178, 278), P(140, 318), stroke: fig-thin-stroke)
  line(P(185, 240), P(272, 293), stroke: fig-thin-stroke)
  line(P(272, 293), P(243, 350), stroke: fig-thin-stroke)
  line(P(118, 268), P(152, 292), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink))
  line(P(275, 375), P(245, 355), stroke: fig-thin-stroke, mark: (end: "stealth", fill: fig-ink))
  content(P(205, 333), angle: -30deg, text(size: fig-font-size)[2′–0″])
  arc(P(185, 240), radius: 6.2, start: 0deg, stop: -30deg, anchor: "origin", stroke: fig-thin-stroke)
  lab(P(272, 262), [30°])
  lab(P(275, 183), [mirror])
  bezier(P(237, 182), P(213, 214), P(215, 178), P(245, 208), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 12-32 (p.218, For Problem 13) 潜望镜：两块 45° 镜、4'-0"、眼。
// ---------------------------------------------------------------------------
#let fig-12-32() = fig-canvas(65, 69, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.218 @200dpi 裁图（rect 970,680,1620,1370），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 69 - y * k)
  let th = 1.8pt + fig-ink
  let arr = (end: "stealth", fill: fig-ink)
  rect(P(18, 8), P(640, 680), stroke: fig-stroke)
  // 管壁（带省略符号处断开）
  line(P(425, 135), P(425, 80), P(330, 80), P(330, 332), stroke: th)
  line(P(330, 368), P(330, 630), P(425, 630), P(425, 485), stroke: th)
  line(P(425, 205), P(425, 332), stroke: th)
  line(P(425, 368), P(425, 440), stroke: th)
  // 管轴（点划线）
  line(P(377, 40), P(377, 155), stroke: fig-thin-stroke)
  line(P(377, 195), P(377, 630), stroke: (paint: fig-ink, thickness: 0.4pt, dash: "dash-dotted"))
  // 镜（带圆点斜条）
  let mirror(x0, y0, x1, y1) = {
    line(P(x0, y0), P(x1, y1), P(x1, y1 + 16), P(x0, y0 + 16), close: true, stroke: fig-stroke, fill: shade)
    for i in range(1, 10) {
      let t = i / 10
      circle(P(x0 + (x1 - x0) * t, y0 + 8 + (y1 - y0) * t), radius: 0.2, stroke: none, fill: fig-ink)
    }
  }
  mirror(333, 205, 425, 125)
  mirror(330, 605, 425, 485)
  // 45° 标注
  line(P(425, 125), P(470, 88), stroke: fig-thin-stroke)
  arc(P(377, 172), radius: 8, start: 90deg, stop: 45deg, anchor: "origin", stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(430, 50), [45°])
  line(P(425, 485), P(472, 450), stroke: fig-thin-stroke)
  arc(P(377, 552), radius: 9.5, start: 90deg, stop: 45deg, anchor: "origin", stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(445, 450), [45°])
  // 水平辅助线
  line(P(377, 172), P(580, 172), stroke: fig-thin-stroke)
  line(P(377, 550), P(520, 550), stroke: fig-thin-stroke)
  line(P(225, 548), P(335, 548), stroke: fig-thin-stroke)
  // 4'-0"
  line(P(492, 172), P(492, 395), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(492, 435), P(492, 550), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(500, 413), [4′–0″])
  // 省略号（≈）
  lab(P(325, 350), [≈])
  lab(P(420, 350), [≈])
  lab(P(493, 350), [≈])
  // 眼（简图）
  line(P(130, 568), P(180, 530), P(235, 520), P(235, 600), P(180, 590), close: true, stroke: fig-stroke, fill: white)
  circle(P(208, 552), radius: (0.8, 2.3), stroke: fig-stroke, fill: shade)
  // 标注
  lab(P(190, 243), [mirror])
  bezier(P(252, 243), P(350, 222), P(280, 275), P(330, 225), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier(P(262, 628), P(342, 580), P(280, 590), P(320, 565), stroke: fig-thin-stroke, mark: (end: ">"))
})
