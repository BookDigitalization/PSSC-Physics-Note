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

// 力—分离曲线（23-12a/b、23-13 共用）：从 (x0, y0+h) 平滑降到 (x0+w, y0)，
// 两端斜率趋零（smoothstep 形），对应扫描中先缓降、中段变陡、末端趋零的形状。
#let force-curve(x0, y0, w, h, n: 36) = {
  let pts = ()
  for i in range(0, n + 1) {
    let u = i / n
    let f = 1 - 3 * u * u + 2 * u * u * u
    pts = pts + ((x0 + u * w, y0 + h * f),)
  }
  pts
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
    ell = ell + ((62 + 34 * calc.cos(th), 22 + 9 * calc.sin(th)),)
  }
  line(..ell, stroke: whitish)

  // 立柱（双线圆柱 + 内侧影线）与顶部轴承
  line((60, 6), (60, 50), stroke: fig-stroke)
  line((65, 6), (65, 50), stroke: fig-stroke)
  line((62.5, 6), (62.5, 50), stroke: fig-thin-stroke)
  circle((62.5, 51), radius: 1.6, stroke: fig-stroke, fill: shade)
  circle((62.5, 51), radius: 0.5, stroke: none, fill: fig-ink)

  // 绳与石块
  line((62.5, 49.5), (32, 23), stroke: fig-thin-stroke)
  line((29, 20), (34.2, 20.6), (33.6, 25.2), (28.4, 24.6), close: true, stroke: fig-stroke, fill: white)

  // 力矢量 F（沿绳方向）
  line((38, 31), (50, 42.5), stroke: fig-stroke, mark: (end: ">"))
  lab((35, 47), [$arrow(F)$])
})

// ---------------------------------------------------------------------------
// Fig. 23-4 (p.406) 质量 m 由静止受力 F 移动距离 x：左 v=0、E_K=0，
// 右 E_K = mv²/2 = Fx；顶部 x 尺寸线，地面影线。
// ---------------------------------------------------------------------------
#let fig-23-4() = fig-canvas(140, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 地面与影线
  line((6, 12.5), (134, 12.5), stroke: fig-stroke)
  let xx = 8
  while xx < 134 {
    line((xx, 12.5), (xx - 2, 10.5), stroke: fig-thin-stroke)
    xx = xx + 4
  }

  // 左：初态（静止）
  rect((26, 12.5), (40, 24.5), fill: shade, stroke: fig-stroke)
  lab((33, 18.5), [$m$])
  line((14, 19), (24, 19), stroke: fig-stroke, mark: (end: ">"))
  lab((18, 21.5), [$arrow(F)$])
  lab((47, 19), [$v = 0$])
  lab((33, 4), [$E_K = 0$])
  line((33, 6.5), (33, 12), stroke: fig-thin-stroke)

  // 顶部距离 x 尺寸线
  line((40, 26), (40, 31), stroke: fig-thin-stroke)
  line((76, 26), (76, 31), stroke: fig-thin-stroke)
  line((40, 30), (76, 30), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((58, 31.8), [$x$])

  // 右：末态
  line((66, 19), (75, 19), stroke: fig-stroke, mark: (end: ">"))
  lab((69, 21.5), [$arrow(F)$])
  rect((76, 12.5), (90, 24.5), fill: shade, stroke: fig-stroke)
  lab((83, 18.5), [$m$])
  line((93, 28), (103, 28), stroke: fig-stroke, mark: (end: ">"))
  lab((98, 30.2), [$arrow(v)$])
  lab((86, 4), [$E_K = frac(m v^2, 2) = F x$])
})

// ---------------------------------------------------------------------------
// Fig. 23-5 (p.407) 力—位移曲线下的矩形分割：A、B、C 三列深灰并标 F_A F_B F_C，
// 其余浅灰；底部 x₁、x₂ 与 Δx_A Δx_B Δx_C 尺寸线。
// ---------------------------------------------------------------------------
#let fig-23-5() = fig-canvas(110, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let crv = ((14, 44.5), (20, 46), (26, 47), (32, 47), (38, 46), (44, 44), (50, 41.5), (56, 38.5), (62, 35.5), (68, 33), (74, 31.8), (80, 32), (86, 33.5), (92, 36.5), (100, 40.5))
  let x1 = 24
  let x2 = 88
  let n = 7
  let w = (x2 - x1) / n

  // 七列矩形：前三列深灰（A、B、C），其余浅灰
  for k in range(0, n) {
    let xl = x1 + k * w
    let xr = xl + w
    let ytop = fy(crv, xl + w / 2)
    rect((xl, 8), (xr, ytop), fill: if k < 3 { shade-dk } else { shade }, stroke: none)
    line((xl, 8), (xl, fy(crv, xl)), stroke: fig-thin-stroke)
  }
  line((x2, 8), (x2, fy(crv, x2)), stroke: fig-thin-stroke)

  // 曲线（粗）
  line(..crv, stroke: 1.3pt + fig-ink)

  // A、B、C 三列：白色标注框 + 上下箭头
  for (k, s) in ((0, [A]), (1, [B]), (2, [C])) {
    let c = x1 + (k + 0.5) * w
    let ytop = fy(crv, c)
    rect((c - 4.2, 24), (c + 4.2, 31), fill: white, stroke: none)
    line((c, 9.5), (c, 23.5), stroke: fig-thin-stroke, mark: (end: ">"))
    line((c, 31.5), (c, ytop - 1.5), stroke: fig-thin-stroke, mark: (end: ">"))
    lab((c, 27.5), [$F_#s$])
  }

  // 坐标轴
  line((8, 8), (8, 62), stroke: fig-stroke)
  line((8, 8), (106, 8), stroke: fig-stroke)
  lab((4, 40), [Force])
  lab((82, 2.5), [Position $x$])

  // 底部标注：x₁、x₂ 与前三列的 Δx 尺寸线
  lab((21.5, 5.2), [$x_1$])
  lab((91, 5.2), [$x_2$])
  for k in range(0, 4) {
    let xt = x1 + k * w
    line((xt, 6.8), (xt, 4.6), stroke: fig-thin-stroke)
  }
  for (k, s) in ((0, [A]), (1, [B]), (2, [C])) {
    let xl = x1 + k * w
    let xr = xl + w
    line((xl, 5.7), (xr, 5.7), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
    lab((xl + w / 2, 1.5), [$Delta x_#s$])
  }
})

// ---------------------------------------------------------------------------
// Fig. 23-7 (p.408) 相互作用力—分离距离：s > d 时为零，s < d 时恒为 F。
// ---------------------------------------------------------------------------
#let fig-23-7() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 50), fill: shade, stroke: none)

  line((14, 10), (14, 46), stroke: fig-stroke, mark: (end: ">"))
  line((14, 10), (92, 10), stroke: fig-stroke, mark: (end: ">"))
  lab((9, 30), [Force])
  lab((84, 4.5), [Separation])

  line((14, 38), (62, 38), stroke: fig-stroke)
  line((62, 38), (62, 10), stroke: fig-stroke)

  line((30, 10), (30, 38), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((33, 24), [$F$])

  line((14, 6.8), (14, 3.8), stroke: fig-thin-stroke)
  line((62, 6.8), (62, 3.8), stroke: fig-thin-stroke)
  line((14, 5.6), (26, 5.6), stroke: fig-thin-stroke, mark: (start: ">"))
  line((50, 5.6), (62, 5.6), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((38, 5.6), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 23-8 (p.409) 两质量相互作用的多重闪光位置图（m₁ = 3 m₂）：
// 纵轴 Time −2…12，横轴 Position；0 与 10 行标 d 及 interaction starts/stops。
// ---------------------------------------------------------------------------
#let fig-23-8() = fig-canvas(150, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((0, 3), (150, 53), fill: shade, stroke: none)

  // 物理布局：v₁·间隔 = 4.8；a₁ = 0.24，a₂ = 0.72（m₁ = 3 m₂）；
  // 相互作用 0…10 内两质量位移相等（各 36）。
  let x1(t) = if t < 0 { 30 + 4.8 * t } else { 30 + 4.8 * t - 0.12 * t * t }
  let x2(t) = if t < 0 { 55.6 } else { if t <= 10 { 55.6 + 0.36 * t * t } else { 91.6 + 7.2 * (t - 10) } }
  let v1(t) = if t < 0 { 4.8 } else { if t <= 10 { 4.8 - 0.24 * t } else { 2.4 } }
  let v2(t) = if t < 0 { 0 } else { if t <= 10 { 0.72 * t } else { 7.2 } }
  let row(t) = 48.5 - 2.6 * (t + 2)

  // 每行的白色横线
  for t in range(-2, 13) {
    line((10, row(t)), (148, row(t)), stroke: whitish)
  }

  // 圆点与速度箭头
  for t in range(-2, 13) {
    circle((x1(t), row(t)), radius: 0.8, stroke: none, fill: fig-ink)
    if v1(t) > 0.05 {
      line((x1(t) + 1.2, row(t)), (x1(t) + 1.2 + v1(t) * 1.1, row(t)), stroke: fig-stroke, mark: (end: ">"))
    }
    circle((x2(t), row(t)), radius: 0.8, stroke: none, fill: fig-ink)
    if v2(t) > 0.05 {
      line((x2(t) + 1.2, row(t)), (x2(t) + 1.2 + v2(t) * 0.55, row(t)), stroke: fig-stroke, mark: (end: ">"))
    }
  }

  // 左侧 Time 刻度
  for t in range(-2, 13) {
    lab((7.5, row(t)), [#t])
  }
  lab((3.2, 30), trotate(90deg)[Time])
  line((4.2, 34.5), (4.2, 25.5), stroke: fig-thin-stroke, mark: (end: ">"))

  // 顶部标注
  lab((19, 51), [$m_1$])
  lab((26.5, 51), [$arrow(v)_1$])
  lab((55, 51), [$m_2$])

  // time 0：d 尺寸线 + interaction starts
  let y0 = row(0) + 1.4
  line((x1(0), row(0) + 0.9), (x1(0), y0 + 1.4), stroke: fig-thin-stroke)
  line((x2(0), row(0) + 0.9), (x2(0), y0 + 1.4), stroke: fig-thin-stroke)
  line((x1(0) + 1, y0), (x1(0) + 10, y0), stroke: fig-thin-stroke, mark: (start: ">"))
  line((x1(0) + 14, y0), (x2(0) - 1, y0), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((x1(0) + 12, y0), [$d$])
  lab((x2(0) + 3, y0), [interaction starts])

  // time 10：d 尺寸线 + interaction stops
  let y10 = row(10) + 1.4
  line((x1(10), row(10) + 0.9), (x1(10), y10 + 1.4), stroke: fig-thin-stroke)
  line((x2(10), row(10) + 0.9), (x2(10), y10 + 1.4), stroke: fig-thin-stroke)
  line((x1(10) + 1, y10), (x1(10) + 8, y10), stroke: fig-thin-stroke, mark: (start: ">"))
  line((x1(10) + 12, y10), (x2(10) - 1, y10), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((x1(10) + 10, y10), [$d$])
  lab((x2(10) + 3, y10), [interaction stops])

  // 末态速度标注
  lab((x1(12) + 5, row(12) + 1.6), [$arrow(v)_1'$])
  lab((x2(12) + 7, row(12) + 1.6), [$arrow(v)_2'$])

  lab((55, 5), [Position])
})

// ---------------------------------------------------------------------------
// Fig. 23-9 (p.409) 相互作用起点（上线）与终点（下线）两质量位置对比。
// ---------------------------------------------------------------------------
#let fig-23-9() = fig-canvas(110, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((0, 2), (110, 32), fill: shade, stroke: none)

  // 上线：起点，m₁ ——d——→ m₂ ——distance m₂ moves——→
  circle((12, 24), radius: 1.3, stroke: none, fill: fig-ink)
  lab((10, 26.8), [$m_1$])
  line((14, 24), (50, 24), stroke: fig-stroke, mark: (end: ">"))
  lab((31, 26.2), [$d$])
  circle((52, 24), radius: 1.3, stroke: none, fill: fig-ink)
  lab((51, 26.8), [$m_2$])
  line((54, 24), (76, 24), stroke: fig-stroke, mark: (end: ">"))
  lab((66, 27.5), [distance \ $m_2$ moves])
  lab((89, 25.5), [interaction \ starts])

  // 下线：终点，←—distance m₁ moves— m₁ ——d——→ m₂
  line((12, 22), (12, 12), stroke: whitish)
  line((37, 10), (14, 10), stroke: fig-stroke, mark: (end: ">"))
  lab((25, 13), [distance \ $m_1$ moves])
  circle((39, 10), radius: 1.3, stroke: none, fill: fig-ink)
  lab((38, 7.2), [$m_1$])
  line((41, 10), (76, 10), stroke: fig-stroke, mark: (end: ">"))
  lab((58, 12.2), [$d$])
  circle((78, 10), radius: 1.3, stroke: none, fill: fig-ink)
  lab((78, 7.2), [$m_2$])
  lab((94, 11.5), [interaction \ stops])
})

// ---------------------------------------------------------------------------
// Fig. 23-10 (p.410) 短时间间隔起止位置：s、Δx₁、Δx₂、Δs = Δx₂ − Δx₁。
// ---------------------------------------------------------------------------
#let fig-23-10() = fig-canvas(110, 30, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((0, 2), (110, 28), fill: shade, stroke: none)

  // 起点位置线（上）
  line((10, 20), (10, 6), stroke: whitish)
  circle((13, 20), radius: 1.1, stroke: none, fill: fig-ink)
  lab((12, 22.8), [$m_1$])
  line((15, 20), (47, 20), stroke: fig-stroke, mark: (end: ">"))
  lab((31, 22.4), [$s$])
  circle((49, 20), radius: 1.1, stroke: none, fill: fig-ink)
  lab((48.5, 22.8), [$m_2$])
  line((51, 20), (70, 20), stroke: fig-stroke, mark: (end: ">"))
  lab((61, 22.4), [$Delta x_2$])
  lab((84, 21.5), [at the \ beginning \ of interval])

  // 终点位置线（下）
  line((72, 20), (72, 6), stroke: whitish)
  line((27, 6), (13, 6), stroke: fig-stroke, mark: (end: ">"))
  lab((19, 8.6), [$Delta x_1$])
  circle((29, 6), radius: 1.1, stroke: none, fill: fig-ink)
  lab((28, 3.4), [$m_1$])
  line((31, 6), (69, 6), stroke: fig-stroke, mark: (end: ">"))
  lab((50, 8.6), [$s + Delta s$])
  circle((71, 6), radius: 1.1, stroke: none, fill: fig-ink)
  lab((71, 3.4), [$m_2$])
  lab((84, 7.5), [at the \ end \ of interval])
})

// ---------------------------------------------------------------------------
// Fig. 23-11 (p.411) 力—分离图上 s → s + Δs 的窄阴影条：ΔE_K = F Δs。
// ---------------------------------------------------------------------------
#let fig-23-11() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 52), fill: shade, stroke: none)

  line((14, 8), (14, 46), stroke: fig-stroke)
  line((14, 8), (94, 8), stroke: fig-stroke)
  lab((9.5, 30), [Force])
  lab((86, 3), [Separation])

  rect((44, 8), (54, 46), fill: shade-dk, stroke: none)
  line((14, 40), (64, 40), stroke: fig-stroke)
  line((64, 40), (64, 8), stroke: fig-stroke)

  // 顶部 Δs 尺寸线
  line((44, 46), (44, 50.5), stroke: fig-thin-stroke)
  line((54, 46), (54, 50.5), stroke: fig-thin-stroke)
  line((44, 49.2), (54, 49.2), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((49, 51), [$Delta s$])

  line((30, 8), (30, 40), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((33, 24), [$F$])

  lab((42.5, 4.5), [$s$])
  lab((56.5, 4.5), [$s + Delta s$])
  lab((68, 4.5), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 23-12a (p.412) 随分离变化的力：超出相互作用范围为零。
// ---------------------------------------------------------------------------
#let fig-23-12a() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 54), fill: shade, stroke: none)

  line((12, 6), (12, 44), stroke: fig-stroke)
  line((12, 6), (94, 6), stroke: fig-stroke)
  lab((8, 26), [Force])
  lab((86, 2), [Separation])

  line(..force-curve(16, 6, 70, 38), stroke: fig-stroke)
  line((86, 6), (86, 42), stroke: dashy)

  line((16, 46), (86, 46), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((51, 48.5), [Range of interaction])
})

// ---------------------------------------------------------------------------
// Fig. 23-12b (p.412) 分离变化 Δs 时 E_K 变化 FΔs（曲线下窄阴影条）。
// ---------------------------------------------------------------------------
#let fig-23-12b() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 46), fill: shade, stroke: none)

  line((12, 6), (12, 40), stroke: fig-stroke)
  line((12, 6), (94, 6), stroke: fig-stroke)
  lab((8, 24), [Force])
  lab((86, 2), [Separation])

  let crv = force-curve(16, 6, 70, 34)
  line(..crv, stroke: fig-stroke)

  // Δs 窄条（从轴到曲线）与 F 双向箭头
  rect((46, 6), (50, fy-23-12(crv, 48)), fill: shade-dk, stroke: none)
  line((48, 6), (48, fy-23-12(crv, 48) - 1), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((43, 17), [$F$])
  lab((48, 3), [$Delta s$])
})

// ---------------------------------------------------------------------------
// Fig. 23-13 (p.413) 从远处逼近到分离 s 时损失的动能 = 曲线下 s 右侧的面积。
// ---------------------------------------------------------------------------
#let fig-23-13() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 54), fill: shade, stroke: none)

  line((12, 6), (12, 44), stroke: fig-stroke)
  line((12, 6), (94, 6), stroke: fig-stroke)
  lab((8, 26), [Force])
  lab((86, 2), [Separation])

  let crv = force-curve(16, 6, 70, 38)
  let xs = 50
  let under = ()
  for p in crv {
    if p.at(0) >= xs { under = under + (p,) }
  }
  line(..under, (86, 6), (xs, 6), close: true, fill: shade-dk, stroke: none)
  line(..crv, stroke: fig-stroke)
  line((xs, 6), (xs, fy-23-12(crv, xs)), stroke: fig-stroke)

  lab((xs, 2.8), [$s$])
})

// ---------------------------------------------------------------------------
// Fig. 23-14 (p.415) 查德威克实验装置示意：Po 源、Be 靶、α 粒子、
// invisible particles 虚线束、H 靶与产物。
// ---------------------------------------------------------------------------
#let fig-23-14() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 48), fill: shade, stroke: none)

  // Po 源
  circle((22, 33), radius: 1, stroke: none, fill: fig-ink)
  lab((22, 36.5), [Po])

  // Be 靶（斜线填充小矩形）
  rect((37, 27), (40, 35), fill: white, stroke: fig-stroke)
  for yy in (29, 31, 33) {
    line((37, yy), (40, yy + 1.6), stroke: fig-thin-stroke)
  }
  lab((39.5, 38.5), [Be])

  // α particles 弧线箭头
  bezier((23, 31.5), (26, 25.5), (33, 24.5), (36.5, 28.5), stroke: fig-stroke, mark: (end: ">"))
  lab((29, 21.5), [$alpha$ particles])

  // invisible particles 虚线束
  line((42, 30.5), (76, 30.5), stroke: dashy, mark: (end: ">"))
  lab((59, 33.5), [invisible particles])

  // H 靶
  rect((79, 26), (82.5, 33.5), fill: white, stroke: fig-stroke)
  lab((88, 29.5), [H])

  lab((79, 43.5), [hydrogen or other \ atoms at rest])
  line((80, 39.5), (80.8, 35), stroke: fig-thin-stroke, mark: (end: ">"))

  lab((81, 15.5), [protons or \ other nuclei])
  line((81, 19.5), (81, 24.5), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 23-15 (p.416) 滑块沿桌面滑动：F_m 取走动能（①），F_t 作用于桌面（②）。
// ---------------------------------------------------------------------------
#let fig-23-15() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 桌面（两条水平线间灰带）
  rect((4, 6), (96, 13), fill: shade, stroke: none)
  line((4, 13), (96, 13), stroke: fig-stroke)
  line((4, 6), (96, 6), stroke: fig-stroke)

  // 滑块
  rect((30, 13.5), (62, 33), stroke: fig-stroke, fill: white)

  // v 与 F_m
  line((64, 31), (74, 31), stroke: fig-stroke, mark: (end: ">"))
  lab((69, 33.5), [$arrow(v)$])
  line((36, 15.5), (18, 15.5), stroke: fig-stroke, mark: (end: ">"))
  lab((13, 17.8), [$arrow(F)_m$])

  // 桌面上的 F_t（右向）
  line((58, 9.5), (78, 9.5), stroke: fig-stroke, mark: (end: ">"))
  lab((76, 3.5), [$arrow(F)_t$])

  // 接触区圈注 ①②
  circle((57, 25), radius: 2.6, stroke: fig-stroke, fill: white)
  lab((57, 25), [1])
  line((55.5, 23), (49, 15), stroke: fig-thin-stroke, mark: (end: ">"))
  circle((33, 2.8), radius: 2.6, stroke: fig-stroke, fill: white)
  lab((33, 2.8), [2])
  line((35.5, 4.5), (43, 11.5), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 23-17 (p.419, For Problem 5) 米尺架到两木块上的三种方式 (a)(b)(c)。
// ---------------------------------------------------------------------------
#let fig-23-17() = fig-canvas(100, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // (a) 整体水平抬到两块上（虚线为原来平放桌上的位置，双弧箭头向上）
  lab((6, 91), [(a)])
  line((8, 64), (94, 64), stroke: dashy)
  rect((20, 64), (34, 72), stroke: fig-stroke, fill: white)
  rect((66, 64), (80, 72), stroke: fig-stroke, fill: white)
  line((14, 65), (90, 65), stroke: dashy)
  line((14, 65.8), (90, 65.8), stroke: dashy)
  line((14, 78), (90, 78), stroke: fig-stroke)
  line((14, 79.4), (90, 79.4), stroke: fig-stroke)
  line((34, 72), (34, 78), stroke: fig-stroke)
  line((66, 72), (66, 78), stroke: fig-stroke)
  bezier((41, 64.5), (38.5, 69), (44.5, 73.5), (42, 77), stroke: fig-stroke, mark: (end: ">"))
  bezier((61, 64.5), (58.5, 69), (64.5, 73.5), (62, 77), stroke: fig-stroke, mark: (end: ">"))

  // (b) 一端先抬上左块（另一端仍在桌面）
  lab((6, 57), [(b)])
  line((8, 40), (94, 40), stroke: dashy)
  rect((16, 40), (30, 48), stroke: fig-stroke, fill: white)
  rect((72, 40), (86, 48), stroke: fig-stroke, fill: white)
  line((17, 48.6), (87, 41.2), stroke: fig-stroke)
  line((18.2, 47.4), (88.2, 40), stroke: fig-stroke)
  line((16, 41), (87, 41.6), stroke: dashy)
  line((16, 42), (87, 42.6), stroke: dashy)
  bezier((13, 40.5), (10.5, 44), (11.5, 48.5), (15.5, 50), stroke: fig-stroke, mark: (end: ">"))

  // (c) 另一端再放到右块上（虚线为上一位置）
  lab((6, 33), [(c)])
  rect((16, 18), (30, 26), stroke: fig-stroke, fill: white)
  rect((70, 18), (84, 26), stroke: fig-stroke, fill: white)
  line((17, 25.6), (87, 21.2), stroke: dashy)
  line((18.2, 24.4), (88.2, 20), stroke: dashy)
  line((16, 26.6), (86, 24.6), stroke: fig-stroke)
  line((17.2, 25.4), (87.2, 23.4), stroke: fig-stroke)
  bezier((84, 18), (88, 21), (88.5, 24.5), (85, 26.8), stroke: fig-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 23-18 (p.419, For Problem 15) 过原点直线：F = (4/3) s。
// ---------------------------------------------------------------------------
#let fig-23-18() = fig-canvas(80, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (78, 66), stroke: fig-stroke, fill: none)

  line((12, 10), (12, 58), stroke: fig-stroke, mark: (end: ">"))
  line((12, 10), (72, 10), stroke: fig-stroke, mark: (end: ">"))
  lab((7.5, 34), trotate(-90deg)[Force in Newtons])
  lab((44, 4.5), [Distance $s$ in meters])

  for (k, yy) in ((1, 19.6), (2, 29.2), (3, 38.8), (4, 48.4)) {
    line((11, yy), (13, yy), stroke: fig-stroke)
    lab((9, yy), [#k])
  }
  for (k, xx) in ((0, 12), (1, 29.3), (2, 46.6), (3, 64)) {
    line((xx, 9), (xx, 11), stroke: fig-stroke)
    lab((xx, 6.5), [#k])
  }

  line((12, 10), (64, 48.4), stroke: 1.2pt + fig-ink)
})

// ---------------------------------------------------------------------------
// Fig. 23-19 (p.421, For Problem 29) 干冰盘受 F₁、F₂ 两力，夹角 90°。
// ---------------------------------------------------------------------------
#let fig-23-19() = fig-canvas(80, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (78, 58), stroke: fig-stroke, fill: none)

  circle((28, 30), radius: 7, stroke: fig-stroke, fill: white)
  line((32, 35), (46, 49), stroke: fig-stroke, mark: (end: ">"))
  lab((50, 50), [$arrow(F)_1$])
  line((32, 25), (46, 11), stroke: fig-stroke, mark: (end: ">"))
  lab((50, 9), [$arrow(F)_2$])
  arc((28, 30), radius: 18, start: -42deg, stop: 42deg, stroke: fig-thin-stroke)
  lab((48, 29.5), [$90 degree$])
})

// ---------------------------------------------------------------------------
// Fig. 23-20 (p.421, For Problem 30) 桌上滑块受与水平成 60° 的力 F。
// ---------------------------------------------------------------------------
#let fig-23-20() = fig-canvas(80, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (78, 58), stroke: fig-stroke, fill: none)

  line((6, 10), (74, 10), stroke: fig-stroke)
  rect((26, 10), (46, 13.5), stroke: fig-stroke, fill: white)
  rect((30, 13.5), (42, 21), stroke: fig-stroke, fill: white)

  line((42, 21), (66, 21), stroke: dashy)
  line((36, 21), (46.7, 39.3), stroke: fig-stroke, mark: (end: ">"))
  lab((49, 40), [$arrow(F)$])
  arc((36, 21), radius: 11, start: 0deg, stop: 60deg, stroke: fig-thin-stroke)
  lab((49.5, 26), [$60 degree$])
})
