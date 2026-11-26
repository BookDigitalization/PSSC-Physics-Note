// Ch.23 (Work and Kinetic Energy) CeTZ 线条图 —— 扫描页 p.405–p.421。
// 线条图／坐标图／示意图一律矢量重绘，图中文字、数字、字母一律真文字。
// 照片／写实插画（23-1、23-2、23-6、23-16、23-21）另存 fig23-*.png 位图。
// 共用样式常量来自 common/series.typ；图文件不另定线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz
#let shade = rgb("#E8E8E8")
#let shade-dk = rgb("#c9c9c9")
#let dashy = (paint: fig-ink, dash: "dashed")
#let whitish = (paint: white, thickness: 0.5pt)
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
// 捕获 Typst 原生 rotate：函数体内 `import cetz.draw: *` 会遮蔽同名 CeTZ 变换。
#let trotate = rotate

// 力—分离曲线（23-12a/b、23-13 共用）：参数 (x0, ybase, w, h) 为扫描像素坐标（y 取像素行），
// 返回从左上起点 (x0, ybase-h) 到右下终点 (x0+w, ybase) 的点列（y 仍为像素行）。
// 控制点（u, v）取自扫描：先陡降、中段缓、长而近直的斜坡、末端急降；Catmull-Rom 平滑。
#let force-curve(x0, ybase, w, h, per: 8) = {
  let ctl = ((0, 1), (0.07, 0.957), (0.135, 0.826), (0.207, 0.696), (0.28, 0.594), (0.404, 0.522), (0.61, 0.397), (0.838, 0.261), (0.92, 0.217), (0.973, 0.145), (1, 0.01))
  let n = ctl.len()
  let at(i) = ctl.at(calc.min(calc.max(i, 0), n - 1))
  let pts = ()
  for i in range(0, n - 1) {
    let p0 = at(i - 1)
    let p1 = at(i)
    let p2 = at(i + 1)
    let p3 = at(i + 2)
    for k in range(0, per) {
      let t = k / per
      let t2 = t * t
      let t3 = t2 * t
      let f(a, b, c, d) = 0.5 * ((2 * b) + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      pts = pts + ((x0 + w * f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), ybase - h * f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))),)
    }
  }
  pts + ((x0 + w * ctl.last().at(0), ybase - h * ctl.last().at(1)),)
}

// 折线插值取 y（23-5 的力—位移曲线按关键点插值）。
#let fy(pts, x) = {
  let y = pts.first().at(1)
  for i in range(0, pts.len() - 1) {
    let (xa, ya) = pts.at(i)
    let (xb, yb) = pts.at(i + 1)
    if x >= xa and x <= xb { y = ya + (yb - ya) * (x - xa) / (xb - xa) }
  }
  y
}

// force-curve 上取 x 处的 y（23-12b/23-13 阴影条边界）。
#let fy-23-12(pts, x) = {
  let y = pts.first().at(1)
  for i in range(0, pts.len() - 1) {
    let (xa, ya) = pts.at(i)
    let (xb, yb) = pts.at(i + 1)
    if x >= xa and x <= xb { y = ya + (yb - ya) * (x - xa) / (xb - xa) }
  }
  y
}

// ---------------------------------------------------------------------------
// Fig. 23-3 (p.405) 石块系于绳端绕刚性立柱旋转：灰底、立柱、绳、石块、F 矢量。
// ---------------------------------------------------------------------------
#let fig-23-3() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 58), fill: shade, stroke: none)

  // 石块的圆形轨迹（白色细线椭圆，穿出灰底部分照原书画法保留）
  let ell = ()
  for i in range(0, 37) {
    let th = i * 10deg
    ell = ell + ((49 + 38 * calc.cos(th), 29 + 9 * calc.sin(th)),)
  }
  line(..ell, stroke: whitish)

  // 立柱（双线圆柱 + 内侧影线）与顶部轴承
  line((48.2, 11), (48.2, 49.5), stroke: fig-stroke)
  line((51.4, 11), (51.4, 49.5), stroke: fig-stroke)
  line((49.8, 11), (49.8, 49.5), stroke: fig-thin-stroke)
  circle((50, 51), radius: 1.2, stroke: fig-stroke, fill: shade)
  circle((50, 51), radius: 0.4, stroke: none, fill: fig-ink)

  // 绳与石块
  line((50, 50), (23.2, 24.2), stroke: fig-thin-stroke)
  line((20.5, 21), (24.2, 21.4), (23.8, 24.6), (20.1, 24.2), close: true, stroke: fig-stroke, fill: white)

  // 力矢量 F（沿绳方向，紧贴绳旁）
  line((37, 40), (43.5, 46.5), stroke: fig-stroke, mark: (end: ">"))
  lab((37, 45), [$arrow(F)$])
})

// ---------------------------------------------------------------------------
// Fig. 23-4 (p.406) 质量 m 由静止受力 F 移动距离 x：左 v=0、E_K=0，
// 右 E_K = mv²/2 = Fx；顶部 x 尺寸线，地面影线。
// ---------------------------------------------------------------------------
#let fig-23-4() = fig-canvas(1190, 250, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 250 - 像素行）
  let P(x, py) = (x, 250 - py)

  // 地面与影线
  line(P(0, 143), P(1170, 143), stroke: fig-stroke)
  let xx = 6
  while xx < 1170 {
    line(P(xx + 12, 143), P(xx, 160), stroke: fig-thin-stroke)
    xx = xx + 14
  }

  // 左：初态（静止）—— 方块下半部深灰
  rect(P(187, 80), P(320, 143), fill: white, stroke: fig-stroke)
  rect(P(187, 108), P(320, 143), fill: shade-dk, stroke: fig-stroke)
  lab(P(250, 118), [$m$])
  line(P(75, 112), P(187, 112), stroke: fig-stroke, mark: (end: ">"))
  lab(P(92, 90), [$arrow(F)$])
  lab(P(390, 112), [$v = 0$])
  lab(P(250, 232), [$E_K = 0$])
  bezier(P(250, 215), P(250, 148), P(262, 195), P(250, 170), stroke: fig-thin-stroke)

  // 顶部距离 x 尺寸线（自左方块中心到右方块中心）
  line(P(250, 5), P(250, 80), stroke: fig-thin-stroke)
  line(P(835, 5), P(835, 78), stroke: fig-thin-stroke)
  line(P(250, 20), P(835, 20), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  rect(P(530, 12), P(560, 28), fill: white, stroke: none)
  lab(P(545, 20), [$x$])

  // 右：末态（上部与轮廓虚线）
  line(P(660, 112), P(735, 112), stroke: (paint: fig-ink, thickness: fig-stroke, dash: "dashed"))
  line(P(735, 112), P(768, 112), stroke: fig-stroke, mark: (end: ">"))
  lab(P(688, 90), [$arrow(F)$])
  rect(P(768, 78), P(900, 143), fill: shade, stroke: dashy)
  rect(P(768, 108), P(900, 143), fill: shade-dk, stroke: fig-stroke)
  lab(P(835, 118), [$m$])
  line(P(885, 48), P(985, 48), stroke: fig-stroke, mark: (end: ">"))
  lab(P(925, 28), [$arrow(v)$])
  lab(P(860, 232), [$E_K = frac(m v^2, 2) = F x$])
  bezier(P(825, 205), P(825, 148), P(832, 185), P(822, 170), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 23-5 (p.407) 力—位移曲线下的矩形分割：A、B、C 三列深灰并标 F_A F_B F_C，
// 其余浅灰；底部 x₁、x₂ 与 Δx_A Δx_B Δx_C 尺寸线。
// ---------------------------------------------------------------------------
#let fig-23-5() = fig-canvas(110, 77, width: 84%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // M6 重测：曲线、x1、x2 位置按扫描（p.407）相对坐标轴的比例读取；
  // 轴原点 (8,12)，X = 8 + (px-50)*0.1233，Y = 12 + (518-py)*0.1233（px、py 为叠合图 840px 宽裁剪坐标）
  let crv = ((22.2, 47.3), (32.7, 49.0), (42.5, 47.5), (56.1, 43.2), (68.4, 39.7), (78.3, 38.4), (88.1, 40.1), (97.0, 43.2))
  let x1 = 29
  let x2 = 91.6
  let n = 7
  let w = (x2 - x1) / n
  let b = 12

  // 七列矩形：前三列深灰（A、B、C），第 5、7 列深灰、第 4、6 列浅灰（照扫描）
  for k in range(0, n) {
    let xl = x1 + k * w
    let xr = xl + w
    let ytop = fy(crv, xl + w / 2)
    rect((xl, b), (xr, ytop), fill: if k < 3 or k == 4 or k == 6 { shade-dk } else { shade }, stroke: none)
    line((xl, b), (xl, fy(crv, xl)), stroke: fig-thin-stroke)
  }
  line((x2, b), (x2, fy(crv, x2)), stroke: fig-thin-stroke)

  // 曲线（粗）
  line(..crv, stroke: 1.3pt + fig-ink)

  // A、B、C 三列：白色标注框 + 上下箭头
  for (k, s) in ((0, [A]), (1, [B]), (2, [C])) {
    let c = x1 + (k + 0.5) * w
    let ytop = fy(crv, c)
    rect((c - 4.2, 21), (c + 4.2, 27.5), fill: white, stroke: none)
    line((c, 20.5), (c, b + 1.5), stroke: fig-thin-stroke, mark: (end: ">"))
    line((c, 28), (c, ytop - 1.5), stroke: fig-thin-stroke, mark: (end: ">"))
    lab((c, 24.2), [$F_#s$])
  }

  // 坐标轴
  line((8, b), (8, 75), stroke: fig-stroke)
  line((8, b), (106, b), stroke: fig-stroke)
  lab((4, 44), [Force])
  lab((80, 1.6), [Position $x$])

  // 底部标注：x₁、x₂ 与前三列的 Δx 尺寸线
  lab((26, 9.6), [$x_1$])
  lab((93.5, 9.2), [$x_2$])
  for k in range(0, 4) {
    let xt = x1 + k * w
    line((xt, 8.9), (xt, 6.6), stroke: fig-thin-stroke)
  }
  for (k, s) in ((0, [A]), (1, [B]), (2, [C])) {
    let xl = x1 + k * w
    let xr = xl + w
    line((xl, 7.8), (xr, 7.8), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
    lab((xl + w / 2, 3.6), [$Delta x_#s$])
  }
})

// ---------------------------------------------------------------------------
// Fig. 23-7 (p.408) 相互作用力—分离距离：s > d 时为零，s < d 时恒为 F。
// ---------------------------------------------------------------------------
#let fig-23-7() = fig-canvas(740, 520, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 520 - 像素行）
  let P(x, py) = (x, 520 - py)
  let thick = 1.6pt + fig-ink

  rect(P(50, 20), P(680, 500), fill: shade, stroke: none)

  // 白色细坐标轴
  line(P(100, 415), P(100, 40), stroke: (paint: white, thickness: 0.8pt))
  line(P(100, 415), P(462, 415), stroke: (paint: white, thickness: 0.8pt))
  lab(P(82, 75), trotate(-90deg)[Force])
  lab(P(580, 437), [Separation])

  // 力曲线：s < d 时为 F，s > d 时为零
  line(P(100, 127), P(462, 127), P(462, 412), P(640, 412), stroke: thick)

  // F 双箭头
  line(P(175, 127), P(175, 255), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(175, 295), P(175, 415), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(175, 275), [$F$])

  // 距离 d
  line(P(100, 432), P(100, 462), stroke: fig-thin-stroke)
  line(P(462, 432), P(462, 462), stroke: fig-thin-stroke)
  line(P(100, 447), P(250, 447), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(300, 447), P(462, 447), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(275, 447), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 23-8 (p.409) 两质量相互作用的多重闪光位置图（m₁ = 3 m₂）：
// 纵轴 Time −2…12，横轴 Position；0 与 10 行标 d 及 interaction starts/stops。
// ---------------------------------------------------------------------------
#let fig-23-8() = fig-canvas(1420, 660, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 660 - 像素行）
  let P(x, py) = (x, 660 - py)
  // 原图为全页宽小字，缩小字号以免相互遮挡
  let lab(p, body) = cetz.draw.content(p, text(size: 0.7 * fig-font-size)[#body])
  let mk = (end: ">", scale: 0.55)

  rect(P(0, 0), P(1420, 660), fill: shade, stroke: none)

  // 行（Time -2 … 12）的像素行号、m₁ 圆点与箭头末端、m₂ 圆点与箭头末端（像素 x）
  let rows = (70, 105, 140, 175, 210, 245, 280, 316, 350, 386, 421, 456, 492, 526, 562)
  let m1 = (214, 259, 304, 348, 388, 423, 461, 499, 531, 561, 591, 616, 639, 662, 684)
  let a1 = (303, 348, 392, 431, 468, 497, 533, 566, 594, 619, 644, 664, 684, 706, 729)
  let m2 = (749, 749, 749, 753, 762, 779, 802, 833, 868, 912, 963, 1019, 1083, 1152, 1218)
  let a2 = (none, none, none, 765, 788, 819, 855, 898, 949, 992, 1069, 1141, 1218, 1286, 1352)

  // 每行的白色横线
  for py in rows {
    line(P(130, py), P(1370, py), stroke: whitish)
  }

  // 圆点与速度箭头
  for i in range(0, 15) {
    let py = rows.at(i)
    circle(P(m1.at(i), py), radius: 8, stroke: none, fill: fig-ink)
    line(P(m1.at(i) + 8, py), P(a1.at(i), py), stroke: fig-stroke, mark: mk)
    circle(P(m2.at(i), py), radius: 5.5, stroke: none, fill: fig-ink)
    if a2.at(i) != none {
      line(P(m2.at(i) + 5.5, py), P(a2.at(i), py), stroke: fig-stroke, mark: mk)
    }
  }

  // 左侧 Time 刻度
  for i in range(0, 15) {
    lab(P(90, rows.at(i)), [#(i - 2)])
  }
  lab(P(65, 330), trotate(90deg)[Time])
  line(P(68, 365), P(68, 402), stroke: fig-stroke, mark: mk)

  // 顶部标注
  lab(P(225, 47), [$m_1$])
  lab(P(260, 50), [$arrow(v)_1$])
  lab(P(748, 48), [$m_2$])

  // time 0：d 尺寸线 + interaction starts
  line(P(304, 112), P(304, 132), stroke: fig-thin-stroke)
  line(P(304, 122), P(500, 122), stroke: fig-thin-stroke, mark: (start: ">", scale: 0.55))
  line(P(550, 122), P(749, 122), stroke: fig-thin-stroke, mark: mk)
  lab(P(525, 122), [$d$])
  lab(P(835, 127), [interaction starts])

  // time 10：d 尺寸线 + interaction stops
  line(P(638, 463), P(638, 483), stroke: fig-thin-stroke)
  line(P(1083, 463), P(1083, 483), stroke: fig-thin-stroke)
  line(P(638, 473), P(840, 473), stroke: fig-thin-stroke, mark: (start: ">", scale: 0.55))
  line(P(885, 473), P(1083, 473), stroke: fig-thin-stroke, mark: mk)
  lab(P(862, 473), [$d$])
  lab(P(1215, 470), [interaction stops])

  // 末态速度标注
  lab(P(704, 545), [$arrow(v)_1'$])
  lab(P(1282, 543), [$arrow(v)_2'$])

  lab(P(733, 608), [Position])
})

// ---------------------------------------------------------------------------
// Fig. 23-9 (p.409) 相互作用起点（上线）与终点（下线）两质量位置对比。
// ---------------------------------------------------------------------------
#let fig-23-9() = fig-canvas(690, 330, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 330 - 像素行）
  let P(x, py) = (x, 330 - py)
  let dbl = (start: ">", end: ">")

  rect(P(0, 5), P(690, 325), fill: shade, stroke: none)

  // 上线：起点。m₁ ←d→ m₂ ←distance m₂ moves→
  line(P(66, 68), P(284, 68), stroke: fig-stroke, mark: dbl)
  line(P(298, 68), P(465, 68), stroke: fig-stroke, mark: dbl)
  circle(P(58, 68), radius: 10, stroke: none, fill: fig-ink)
  circle(P(290, 68), radius: 7, stroke: none, fill: fig-ink)
  lab(P(57, 38), [$m_1$])
  lab(P(290, 38), [$m_2$])
  lab(P(175, 88), [$d$])
  lab(P(388, 48), [distance])
  lab(P(388, 88), [$m_2$ moves])
  lab(P(545, 48), [interaction])
  lab(P(545, 70), [starts])

  // 下线：终点。←distance m₁ moves→ m₁ ←d→ m₂
  line(P(62, 267), P(220, 267), stroke: fig-stroke, mark: dbl)
  line(P(246, 267), P(455, 267), stroke: fig-stroke, mark: dbl)
  circle(P(232, 266), radius: 10, stroke: none, fill: fig-ink)
  circle(P(462, 266), radius: 7, stroke: none, fill: fig-ink)
  lab(P(140, 245), [distance])
  lab(P(140, 282), [$m_1$ moves])
  lab(P(355, 243), [$d$])
  lab(P(237, 292), [$m_1$])
  lab(P(466, 292), [$m_2$])
  lab(P(545, 250), [interaction])
  lab(P(545, 272), [stops])
})

// ---------------------------------------------------------------------------
// Fig. 23-10 (p.410) 短时间间隔起止位置：s、Δx₁、Δx₂、Δs = Δx₂ − Δx₁。
// ---------------------------------------------------------------------------
#let fig-23-10() = fig-canvas(640, 340, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 340 - 像素行）
  let P(x, py) = (x, 340 - py)
  let dbl = (start: ">", end: ">")
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(0, 0), P(630, 335), fill: shade, stroke: none)

  // 起点位置线（上）：m₁ ←s→ m₂ ←Δx₂→
  line(P(48, 85), P(48, 270), stroke: wl)
  line(P(443, 82), P(443, 270), stroke: wl)
  line(P(58, 75), P(168, 75), stroke: fig-stroke, mark: (start: ">"))
  line(P(210, 75), P(322, 75), stroke: fig-stroke, mark: (end: ">"))
  lab(P(190, 75), [$s$])
  line(P(345, 75), P(372, 75), stroke: fig-stroke, mark: (start: ">"))
  line(P(416, 75), P(441, 75), stroke: fig-stroke, mark: (end: ">"))
  lab(P(392, 75), [$Delta x_2$])
  circle(P(48, 75), radius: 8, stroke: none, fill: fig-ink)
  circle(P(335, 73), radius: 8, stroke: none, fill: fig-ink)
  lab(P(50, 50), [$m_1$])
  lab(P(330, 50), [$m_2$])
  content(P(480, 45), anchor: "west", text(size: fig-font-size)[at the])
  content(P(480, 71), anchor: "west", text(size: fig-font-size)[beginning])
  content(P(480, 98), anchor: "west", text(size: fig-font-size)[of interval])

  // 终点位置线（下）：←Δx₁→ m₁ ←s+Δs→ m₂
  line(P(48, 272), P(100, 272), stroke: fig-stroke, mark: (start: ">"))
  line(P(160, 272), P(208, 272), stroke: fig-stroke, mark: (end: ">"))
  lab(P(130, 272), [$Delta x_1$])
  circle(P(222, 272), radius: 8, stroke: none, fill: fig-ink)
  lab(P(222, 292), [$m_1$])
  line(P(236, 272), P(278, 272), stroke: fig-stroke, mark: (start: ">"))
  line(P(358, 272), P(430, 272), stroke: fig-stroke, mark: (end: ">"))
  lab(P(318, 272), [$s + Delta s$])
  circle(P(443, 272), radius: 8, stroke: none, fill: fig-ink)
  lab(P(443, 292), [$m_2$])
  content(P(480, 250), anchor: "west", text(size: fig-font-size)[at the end])
  content(P(480, 276), anchor: "west", text(size: fig-font-size)[of interval])
})

// ---------------------------------------------------------------------------
// Fig. 23-11 (p.411) 力—分离图上 s → s + Δs 的窄阴影条：ΔE_K = F Δs。
// ---------------------------------------------------------------------------
#let fig-23-11() = fig-canvas(660, 320, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 320 - 像素行）
  let P(x, py) = (x, 320 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(18, 8), P(650, 312), fill: shade, stroke: none)

  // 白色坐标轴
  line(P(130, 15), P(130, 285), stroke: wl)
  line(P(95, 252), P(515, 252), stroke: wl)
  lab(P(88, 150), trotate(-90deg)[Force])
  lab(P(340, 297), [Separation])

  // 阴影条（s 到 s + Δs）
  rect(P(330, 60), P(407, 250), fill: shade-dk, stroke: none)

  // 力曲线
  line(P(135, 60), P(515, 60), P(515, 247), P(600, 247), stroke: 1.6pt + fig-ink)

  // F 双箭头
  line(P(292, 62), P(292, 140), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(292, 180), P(292, 250), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(292, 160), [$F$])

  // 顶部 Δs：两侧向内的箭头，虚线端线
  line(P(330, 15), P(330, 50), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  line(P(407, 15), P(407, 50), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  line(P(283, 25), P(328, 25), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(455, 25), P(409, 25), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(368, 28), [$Delta s$])

  // 底部三角标记与标注
  line(P(324, 249), P(336, 249), P(330, 237), close: true, stroke: none, fill: fig-ink)
  line(P(399, 249), P(411, 249), P(405, 237), close: true, stroke: none, fill: fig-ink)
  lab(P(330, 268), [$s$])
  lab(P(405, 268), [$s + Delta s$])
  lab(P(515, 268), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 23-12a (p.412) 随分离变化的力：超出相互作用范围为零。
// ---------------------------------------------------------------------------
#let fig-23-12a() = fig-canvas(680, 460, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 460 - 像素行）
  let P(x, py) = (x, 460 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(35, 5), P(675, 455), fill: shade, stroke: none)
  line(P(110, 20), P(110, 395), stroke: wl)
  line(P(110, 395), P(630, 395), stroke: wl)
  lab(P(88, 225), trotate(-90deg)[Force])
  lab(P(337, 418), [Separation])

  // 力曲线（起点 135,50，终点 618,392）
  let crv = force-curve(135, 395, 483, 345).map(q => P(q.at(0), q.at(1)))
  line(..crv, stroke: 1.6pt + fig-ink)
  line(P(618, 45), P(618, 395), stroke: dashy)

  // Range of interaction
  line(P(108, 103), P(618, 103), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  rect(P(255, 94), P(495, 112), fill: shade, stroke: none)
  lab(P(375, 82), [Range of interaction])
})

// ---------------------------------------------------------------------------
// Fig. 23-12b (p.412) 分离变化 Δs 时 E_K 变化 FΔs（曲线下窄阴影条）。
// ---------------------------------------------------------------------------
#let fig-23-12b() = fig-canvas(680, 440, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 440 - 像素行）
  let P(x, py) = (x, 440 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(30, 5), P(670, 430), fill: shade, stroke: none)
  line(P(130, 20), P(130, 388), stroke: wl)
  line(P(130, 388), P(655, 388), stroke: wl)
  lab(P(110, 235), trotate(-90deg)[Force])
  lab(P(540, 412), [Separation])

  let crv = force-curve(160, 388, 480, 340)
  let ya = fy-23-12(crv, 305)
  let yb = fy-23-12(crv, 335)
  rect(P(305, 388), P(335, yb), fill: shade-dk, stroke: none)
  line(..crv.map(q => P(q.at(0), q.at(1))), stroke: 1.6pt + fig-ink)
  line(P(305, ya), P(305, 388), stroke: fig-stroke)
  line(P(335, yb), P(335, 388), stroke: fig-stroke)

  // F 双箭头与水平引线
  line(P(250, ya), P(305, ya), stroke: fig-thin-stroke)
  line(P(268, ya), P(268, 262), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(268, 318), P(268, 388), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(268, 290), [$F$])
  lab(P(320, 412), [$Delta s$])
})

// ---------------------------------------------------------------------------
// Fig. 23-13 (p.413) 从远处逼近到分离 s 时损失的动能 = 曲线下 s 右侧的面积。
// ---------------------------------------------------------------------------
#let fig-23-13() = fig-canvas(660, 460, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 460 - 像素行）
  let P(x, py) = (x, 460 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(18, 15), P(650, 450), fill: shade, stroke: none)
  line(P(95, 30), P(95, 393), stroke: wl)
  line(P(95, 393), P(625, 393), stroke: wl)
  lab(P(75, 228), trotate(-90deg)[Force])
  lab(P(330, 438), [Separation])

  let crv = force-curve(128, 393, 469, 340)
  let xs = 370
  let under = ()
  for p in crv {
    if p.at(0) >= xs { under = under + (p,) }
  }
  under = (P(xs, fy-23-12(crv, xs)),) + under.map(q => P(q.at(0), q.at(1)))
  line(..under, P(597, 393), P(xs, 393), close: true, fill: shade-dk, stroke: none)
  line(..crv.map(q => P(q.at(0), q.at(1))), stroke: 1.6pt + fig-ink)
  line(P(xs, fy-23-12(crv, xs)), P(xs, 393), stroke: fig-stroke)

  lab(P(xs, 410), [$s$])
})

// ---------------------------------------------------------------------------
// Fig. 23-14 (p.415) 查德威克实验装置示意：Po 源、Be 靶、α 粒子、
// invisible particles 虚线束、H 靶与产物。
// ---------------------------------------------------------------------------
#let fig-23-14() = fig-canvas(600, 320, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 320 - 像素行）
  let P(x, py) = (x, 320 - py)
  let wl = (paint: white, thickness: 0.8pt)
  let wd = (paint: white, thickness: 0.8pt, dash: "dashed")
  let mk = (end: ">", scale: 0.6)

  rect(P(0, 5), P(568, 308), fill: shade, stroke: none)

  // Po 源及其放射白箭头
  for (dx, dy) in ((0, -42), (-38, -30), (-52, 0), (-40, 32), (0, 40), (36, 30), (50, 0), (38, -30)) {
    line(P(57 + dx * 0.35, 185 + dy * 0.35), P(57 + dx, 185 + dy), stroke: wl, mark: (end: ">", scale: 0.5))
  }
  circle(P(57, 185), radius: 6, stroke: none, fill: fig-ink)
  lab(P(62, 118), [Po])
  line(P(62, 135), P(59, 174), stroke: fig-thin-stroke, mark: mk)

  // Be 靶（斜线填充小矩形）
  rect(P(141, 175), P(155, 207), fill: white, stroke: fig-stroke)
  for yy in (183, 190, 197, 204) {
    line(P(141, yy + 3), P(155, yy - 4), stroke: fig-thin-stroke)
  }
  lab(P(168, 115), [Be])
  line(P(158, 135), P(150, 172), stroke: fig-thin-stroke, mark: mk)

  // α particles：自标注弯向 Po 的弧线箭头
  bezier(P(110, 245), P(92, 207), P(92, 240), P(88, 222), stroke: fig-thin-stroke, mark: mk)
  lab(P(185, 250), [$alpha$ particles])

  // invisible particles：自 Be 向右扩散的白色虚线束
  for (tx, ty) in ((400, 128), (430, 158), (500, 190), (430, 218), (410, 240)) {
    line(P(165, 190), P(tx, ty), stroke: wd, mark: (end: ">", scale: 0.5))
  }
  lab(P(300, 138), trotate(8deg)[invisible particles])

  // H 靶
  rect(P(443, 175), P(458, 207), fill: white, stroke: fig-stroke)
  lab(P(550, 185), [H])
  line(P(475, 190), P(520, 190), stroke: wl, mark: (end: ">", scale: 0.5))

  lab(P(432, 32), [hydrogen or other])
  lab(P(425, 55), [atoms at rest])
  bezier(P(440, 72), P(450, 172), P(436, 110), P(452, 140), stroke: fig-thin-stroke, mark: mk)

  lab(P(475, 268), [protons or])
  lab(P(475, 295), [other nuclei])
  bezier(P(487, 252), P(503, 208), P(492, 235), P(496, 222), stroke: fig-thin-stroke, mark: mk)
})

// ---------------------------------------------------------------------------
// Fig. 23-15 (p.416) 滑块沿桌面滑动：F_m 取走动能（①），F_t 作用于桌面（②）。
// ---------------------------------------------------------------------------
#let fig-23-15() = fig-canvas(540, 250, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 250 - 像素行）
  let P(x, py) = (x, 250 - py)

  // 桌面（两条水平线间灰带）
  rect(P(8, 130), P(530, 175), fill: shade, stroke: none)
  line(P(8, 130), P(530, 130), stroke: fig-stroke)
  line(P(8, 175), P(530, 175), stroke: fig-stroke)

  // 滑块（圆角）
  rect(P(163, 8), P(378, 125), stroke: fig-stroke, fill: white, radius: 12)

  // v 与 F_m
  line(P(390, 70), P(450, 70), stroke: fig-stroke, mark: (end: ">"))
  lab(P(420, 45), [$arrow(v)$])
  line(P(205, 114), P(85, 114), stroke: fig-stroke, mark: (end: ">"))
  lab(P(128, 90), [$arrow(F)_m$])

  // 桌面上的 F_t（右向）及其指引箭头
  line(P(330, 140), P(450, 140), stroke: fig-stroke, mark: (end: ">"))
  lab(P(410, 207), [$arrow(F)_t$])
  line(P(398, 190), P(378, 148), stroke: fig-thin-stroke, mark: (end: ">"))

  // 接触区圈注 ①②
  circle(P(325, 70), radius: 17, stroke: fig-stroke, fill: white)
  lab(P(325, 70), [1])
  line(P(315, 86), P(290, 125), stroke: fig-thin-stroke, mark: (end: ">"))
  circle(P(197, 222), radius: 17, stroke: fig-stroke, fill: white)
  lab(P(197, 222), [2])
  line(P(210, 206), P(240, 130), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 23-17 (p.419, For Problem 5) 米尺架到两木块上的三种方式 (a)(b)(c)。
// ---------------------------------------------------------------------------
// 原图为带阴影线的钢笔插画（米尺架在木块上），按规则改用扫描裁剪的灰度位图：p.419 左栏下部。
#let fig-23-17() = image("/books/pssc-physics-2e/figures/fig23-17.png", width: 60%)

// ---------------------------------------------------------------------------
// Fig. 23-18 (p.419, For Problem 15) 过原点直线：F = (4/3) s。
// ---------------------------------------------------------------------------
#let fig-23-18() = fig-canvas(635, 427, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 460 - 像素行，x 减 45）
  // M6：外框按扫描尺寸（左 88、右 537、上 61、下 98 px，相对 y 轴/x 轴）
  let P(x, py) = (x - 45, 448 - py)

  rect(P(50, 21), P(675, 448), stroke: fig-stroke, fill: none)

  line(P(138, 78), P(138, 350), stroke: fig-thin-stroke)
  line(P(138, 350), P(648, 350), stroke: fig-thin-stroke)
  lab(P(92, 215), trotate(-90deg)[Force in Newtons])
  lab(P(400, 413), [Distance $s$ in meters])

  for (k, yy) in ((0, 350), (1, 286), (2, 218), (3, 150), (4, 82)) {
    line(P(138, yy), P(147, yy), stroke: fig-thin-stroke)
    lab(P(120, yy), [#k])
  }
  for (k, xx) in ((0, 138), (1, 308), (2, 478), (3, 648)) {
    line(P(xx, 350), P(xx, 340), stroke: fig-thin-stroke)
    lab(P(xx, 380), [#k])
  }

  line(P(138, 350), P(648, 84), stroke: 1.6pt + fig-ink)
})

// ---------------------------------------------------------------------------
// Fig. 23-19 (p.421, For Problem 29) 干冰盘受 F₁、F₂ 两力，夹角 90°。
// ---------------------------------------------------------------------------
#let fig-23-19() = fig-canvas(660, 500, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 500 - 像素行）
  let P(x, py) = (x, 500 - py)

  rect(P(10, 15), P(650, 470), stroke: fig-stroke, fill: none)

  // 干冰盘（圆）与自圆心出发的 F₁、F₂（互成 90°）
  circle(P(255, 243), radius: 67, stroke: fig-stroke, fill: white)
  line(P(255, 243), P(430, 70), stroke: 1.6pt + fig-ink, mark: (end: ">", fill: fig-ink))
  line(P(255, 243), P(430, 418), stroke: 1.6pt + fig-ink, mark: (end: ">", fill: fig-ink))
  lab(P(448, 100), [$arrow(F)_1$])
  lab(P(448, 388), [$arrow(F)_2$])

  // 90° 圆弧（在标注处断开，两端带小箭头）
  arc(P(255, 243), anchor: "origin", radius: 157, start: 12deg, stop: 45deg, stroke: fig-thin-stroke, mark: (end: ">", scale: 0.5))
  arc(P(255, 243), anchor: "origin", radius: 157, start: -12deg, stop: -45deg, stroke: fig-thin-stroke, mark: (end: ">", scale: 0.5))
  lab(P(412, 243), [$90 degree$])
})

// ---------------------------------------------------------------------------
// Fig. 23-20 (p.421, For Problem 30) 桌上滑块受与水平成 60° 的力 F。
// ---------------------------------------------------------------------------
#let fig-23-20() = fig-canvas(660, 490, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 490 - 像素行）
  let P(x, py) = (x, 490 - py)

  rect(P(10, 20), P(650, 465), stroke: fig-stroke, fill: none)

  // 桌面、底块与上方滑块
  line(P(40, 425), P(615, 425), stroke: 1.6pt + fig-ink)
  rect(P(165, 380), P(300, 425), stroke: fig-stroke, fill: white)
  rect(P(190, 293), P(275, 380), stroke: fig-stroke, fill: white)

  // F 与水平虚线
  line(P(275, 293), P(530, 293), stroke: dashy)
  line(P(275, 293), P(410, 65), stroke: 1.6pt + fig-ink, mark: (end: ">", fill: fig-ink))
  lab(P(432, 102), [$arrow(F)$])

  // 60° 弧（两端箭头）
  arc(P(275, 293), anchor: "origin", radius: 123, start: 0deg, stop: 60deg, stroke: fig-thin-stroke, mark: (start: ">", end: ">", scale: 0.5))
  lab(P(385, 238), [$60 degree$])
})
