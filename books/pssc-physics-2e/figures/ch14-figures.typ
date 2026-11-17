// Ch.14 (The Particle Model of Light) CeTZ 线条图 —— 扫描页 p.242–p.252。
// 线条图／坐标图／示意图／矢量图一律矢量重绘；照片 fig14-1/3/4.png 另存灰度位图。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let vlab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#rotate(-90deg)[#body]])

// 沿直线 (x0,y0)->(x1,y1) 均布阴影短斜线。
#let hatch(x0, y0, x1, y1, n: 9, len: 2.2) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// 小灯泡（光源）素描：玻璃泡 + 灯座。
#let bulb(cx, cy) = {
  cetz.draw.circle((cx, cy), radius: 3, stroke: fig-stroke, fill: white)
  cetz.draw.line((cx - 1.6, cy - 2.6), (cx - 1.6, cy - 4.5), (cx + 1.6, cy - 4.5), (cx + 1.6, cy - 2.6), stroke: fig-thin-stroke)
  cetz.draw.line((cx - 2.2, cy - 4.5), (cx + 2.2, cy - 4.5), stroke: fig-stroke)
  cetz.draw.line((cx - 0.6, cy + 1), (cx + 0.4, cy - 0.6), stroke: fig-thin-stroke)
}

// ---------------------------------------------------------------------------
// Fig. 14-2 (p.242) 粒子在粗糙表面的漫反射：波浪形粗糙面 + 入射/四散反射箭头。
// ---------------------------------------------------------------------------
#let fig-14-2() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 粗糙表面（波浪折线）+ 下方阴影
  let surf = ()
  for i in range(0, 46) {
    let xx = 6 + i * 2
    let yy = 16 + 1.9 * calc.sin(i * 0.9)
    surf = surf + ((xx, yy),)
  }
  line(..surf, stroke: fig-stroke)
  for k in range(22) {
    let i = 1 + 2 * k
    let xx = 6 + i * 2
    let yy = 16 + 1.9 * calc.sin(i * 0.9)
    line((xx, yy), (xx + 1.2, yy - 3.4), stroke: fig-thin-stroke)
  }

  // 入射粒子（平行入射）
  for (ax, ay, bx, by) in ((16, 44, 30, 17), (30, 46, 44, 17), (46, 44, 60, 17)) {
    line((ax, ay), (bx, by), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 反射粒子（同一点入射角=反射角，但表面不平 → 四散）
  line((30, 17), (20, 42), stroke: fig-stroke, mark: (end: ">"))
  line((30, 17), (50, 40), stroke: fig-stroke, mark: (end: ">"))
  line((44, 17), (64, 44), stroke: fig-stroke, mark: (end: ">"))
  line((44, 17), (44, 46), stroke: fig-stroke, mark: (end: ">"))
  line((60, 17), (78, 40), stroke: fig-stroke, mark: (end: ">"))
  line((60, 17), (58, 47), stroke: fig-stroke, mark: (end: ">"))

  lab((30, 49), [incident particles])
  lab((72, 49), [reflected particles])
})

// ---------------------------------------------------------------------------
// Fig. 14-5 (p.245) 速度矢量图：界面、法线、上下两速度三角形与平行分量。
// ---------------------------------------------------------------------------
#let fig-14-5() = fig-canvas(100, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let ox = 52
  let oy = 36
  // 法线（竖直）与界面（水平）
  line((ox, 4), (ox, 68), stroke: fig-thin-stroke)
  line((8, oy), (94, oy), stroke: fig-stroke)

  // 上速度三角形：v_u 斜向右上 + 水平分量 v_u sinθ_u + 竖直分量
  let ux = 80
  let uy = 64
  line((ox, oy), (ux, oy), (ux, uy), close: true, fill: none, stroke: none)
  line((ox, oy), (ux, uy), stroke: fig-stroke, mark: (end: ">"))
  line((ox, oy), (ux, oy), stroke: fig-thin-stroke, mark: (end: ">"))
  line((ux, oy), (ux, uy), stroke: fig-thin-stroke)
  arc((ox, oy), radius: 9, start: 46deg, stop: 90deg, stroke: fig-thin-stroke)

  // 下速度三角形：v_l 斜向左下 + 水平分量 v_l sinθ_l + 竖直分量
  let lx = 24
  let ly = 8
  line((ox, oy), (lx, oy), (lx, ly), close: true, fill: none, stroke: none)
  line((ox, oy), (lx, ly), stroke: fig-stroke, mark: (end: ">"))
  line((ox, oy), (lx, oy), stroke: fig-thin-stroke, mark: (start: ">"))
  line((lx, oy), (lx, ly), stroke: fig-thin-stroke)
  arc((ox, oy), radius: 11, start: 228deg, stop: 270deg, stroke: fig-thin-stroke)

  lab((13, 39), [upper surface])
  lab((13, 33), [lower surface])
  lab((70, 53), [$v_u$])
  lab((62, 47), [$theta_u$])
  lab((66, 33), [$v_u sin theta_u$])
  lab((34, 20), [$v_l$])
  lab((42, 25), [$theta_l$])
  lab((36, 11), [$v_l sin theta_l$])
})

// ---------------------------------------------------------------------------
// Fig. 14-6 (p.246) 两幅并排坐标图：I 对 r（反平方曲线）与 I 对 1/r²（直线）。
// ---------------------------------------------------------------------------
#let fig-14-6() = fig-canvas(132, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // ---- 左图：I = k/r² ----
  let x0 = 14
  let y0 = 12
  let xs = 46 / 1.2   // r(0..1.2) -> px
  let ys = 42 / 40    // I(0..40) -> px
  line((x0, y0), (x0 + 48, y0), stroke: fig-stroke, mark: (end: ">"))
  line((x0, y0), (x0, y0 + 46), stroke: fig-stroke, mark: (end: ">"))
  for (v, t) in ((0, [0]), (0.4, [0.40]), (0.8, [0.80]), (1.2, [1.2])) {
    let xx = x0 + v * xs
    line((xx, y0), (xx, y0 - 1.3), stroke: fig-thin-stroke)
    lab((xx, y0 - 4), t)
  }
  for (v, t) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40])) {
    let yy = y0 + v * ys
    line((x0, yy), (x0 - 1.3, yy), stroke: fig-thin-stroke)
    lab((x0 - 6, yy), t)
  }
  // 反平方曲线（计算点 I = 1.5/r²）
  let curve = ()
  let comp = (0.2, 0.25, 0.3, 0.35, 0.4, 0.5, 0.6, 0.8, 1.0, 1.2)
  for r in comp {
    let I = 1.5 / (r * r)
    curve = curve + ((x0 + r * xs, y0 + I * ys),)
  }
  line(..curve, stroke: fig-stroke)
  for r in comp {
    let I = 1.5 / (r * r)
    circle((x0 + r * xs, y0 + I * ys), radius: 1.5, stroke: fig-stroke, fill: white)
  }
  // 实验点（Table 1）
  let rs = (1.2, 1.0, 0.8, 0.7, 0.6, 0.5, 0.4, 0.3, 0.25, 0.2)
  let Is = (1.0, 1.5, 2.3, 3.2, 4.3, 5.4, 8.5, 17.7, 23.5, 33.3)
  for i in range(rs.len()) {
    rect((x0 + rs.at(i) * xs - 1.2, y0 + Is.at(i) * ys - 1.2),
         (x0 + rs.at(i) * xs + 1.2, y0 + Is.at(i) * ys + 1.2), stroke: fig-stroke, fill: white)
  }
  lab((x0 + 24, y0 - 9), [Distance from source, r in m])
  vlab((x0 - 11, y0 + 21), [Intensity, I])
  // 图例
  rect((x0 + 24, y0 + 34), (x0 + 27, y0 + 37), stroke: fig-stroke, fill: white)
  lab((x0 + 45, y0 + 35.5), [experimental points])
  circle((x0 + 25.5, y0 + 30), radius: 1.5, stroke: fig-stroke, fill: white)
  lab((x0 + 45, y0 + 30), [$I = k/r^2$])

  // ---- 右图：I 对 1/r² ----
  let xr = 75
  let yr = 12
  let xs2 = 46 / 30  // (1/r²)(0..30) -> px
  let ys2 = 42 / 40
  line((xr, yr), (xr + 48, yr), stroke: fig-stroke, mark: (end: ">"))
  line((xr, yr), (xr, yr + 46), stroke: fig-stroke, mark: (end: ">"))
  for (v, t) in ((0, [0]), (10, [10]), (20, [20]), (30, [30])) {
    let xx = xr + v * xs2
    line((xx, yr), (xx, yr - 1.3), stroke: fig-thin-stroke)
    lab((xx, yr - 4), t)
  }
  for (v, t) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40])) {
    let yy = yr + v * ys2
    line((xr, yy), (xr - 1.3, yy), stroke: fig-thin-stroke)
    lab((xr - 6, yy), t)
  }
  // 拟合直线 I ≈ 1.4 × (1/r²)
  line((xr, yr), (xr + 27 * xs2, yr + 1.4 * 27 * ys2), stroke: fig-stroke)
  for i in range(rs.len()) {
    let iv = 1 / (rs.at(i) * rs.at(i))
    rect((xr + iv * xs2 - 1.2, yr + Is.at(i) * ys2 - 1.2),
         (xr + iv * xs2 + 1.2, yr + Is.at(i) * ys2 + 1.2), stroke: fig-stroke, fill: white)
  }
  lab((xr + 22, yr - 9), [$1/r^2$ in $m^(-2)$])
  vlab((xr - 11, yr + 21), [Intensity, I])
  rect((xr + 5, yr + 41), (xr + 8, yr + 44), stroke: fig-stroke, fill: white)
  lab((xr + 26, yr + 42.5), [experimental points])
})

// ---------------------------------------------------------------------------
// Fig. 14-7 (p.247) 点光源向各方向辐射 + 两个同心圆（r、2r）。
// ---------------------------------------------------------------------------
#let fig-14-7() = fig-canvas(100, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let cx = 50
  let cy = 38
  circle((cx, cy), radius: 21, stroke: fig-stroke, fill: none)
  circle((cx, cy), radius: 37, stroke: fig-stroke, fill: none)
  for i in range(0, 22) {
    let a = i * 360deg / 22
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    line((cx + 9 * dx, cy + 9 * dy), (cx + 40 * dx, cy + 40 * dy),
         stroke: fig-thin-stroke, mark: (end: ">"))
    circle((cx + 40 * dx, cy + 40 * dy), radius: 0.7, stroke: none, fill: fig-ink)
  }
  circle((cx, cy), radius: 1.6, stroke: none, fill: fig-ink)
  lab((cx + 15, cy - 15), [$r$])
  lab((cx + 27, cy - 27), [$2r$])
})

// ---------------------------------------------------------------------------
// Fig. 14-8 (p.250) Fizeau 频闪盘测光速装置（光源/玻璃片/频闪盘/远镜/观察者）。
// ---------------------------------------------------------------------------
#let fig-14-8() = fig-canvas(118, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 观察者侧脸（左下）
  circle((13, 18), radius: 6, stroke: fig-stroke, fill: white)
  line((18, 21), (21, 19), (18, 17), stroke: fig-thin-stroke)
  line((9, 13), (7, 4), (20, 4), stroke: fig-thin-stroke)

  bulb(26, 46)
  lab((17, 54), [light source])

  // 玻璃片（45°）
  line((38, 35), (46, 27), stroke: fig-stroke)
  line((38, 35), (39.5, 36.5), (47.5, 28.5), (46, 27), close: true, fill: shade, stroke: fig-thin-stroke)
  lab((34, 22), [glass plate])

  // 频闪盘（带孔 + 旋转箭头）
  circle((62, 30), radius: 8, stroke: fig-stroke, fill: white)
  circle((62, 30), radius: 1.6, stroke: fig-stroke, fill: white)
  arc((62, 30), radius: 11, start: 20deg, stop: 120deg, stroke: fig-thin-stroke, mark: (end: ">"))
  lab((56, 43), [strobe disc])

  // 远处平面镜（右上）
  line((106, 38), (110, 50), stroke: fig-stroke)
  line((106, 38), (104.5, 39), (108.5, 51), (110, 50), close: true, fill: shade, stroke: fig-thin-stroke)
  lab((96, 55), [distant mirror])

  // 光路：光源 -> 玻璃片（转折反射）-> 频闪盘 -> 远镜（往返同线）
  line((26, 43), (42, 30), stroke: fig-stroke, mark: (end: ">"))
  line((42, 30), (108, 43), stroke: fig-stroke, mark: (start: ">", end: ">"))
  // 返回光透过玻璃片到观察者眼睛
  line((42, 30), (19, 19), stroke: fig-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 14-9 (p.250) Michelson 八面转镜测光速装置（22 miles 光程）。
// ---------------------------------------------------------------------------
#let fig-14-9() = fig-canvas(118, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  bulb(20, 54)
  lab((11, 62), [light source])

  // 八面转镜（正八边形 + 转轴）
  let oct = ()
  for i in range(0, 8) {
    let a = i * 45deg + 22.5deg
    oct = oct + ((34 + 11 * calc.cos(a), 34 + 11 * calc.sin(a)),)
  }
  line(..oct, close: true, stroke: fig-stroke, fill: white)
  for p in oct {
    line((34, 34), p, stroke: fig-thin-stroke)
  }
  line((34, 23), (34, 15), stroke: fig-stroke)
  lab((47, 33), [octagonal mirror])

  // 远处平面镜（右上）
  line((108, 44), (112, 56), stroke: fig-stroke)
  line((108, 44), (106.5, 45), (110.5, 57), (112, 56), close: true, fill: shade, stroke: fig-thin-stroke)
  lab((98, 61), [distant mirror])

  // 观察者（下方侧脸）
  circle((30, 11), radius: 6, stroke: fig-stroke, fill: white)
  line((35, 14), (38, 12), (35, 10), stroke: fig-thin-stroke)
  line((26, 6), (24, 0), (37, 0), stroke: fig-thin-stroke)

  // 光路：光源 -> 八面镜 -> 远镜 -> 八面镜 -> 观察者
  line((21, 50), (31, 38), stroke: fig-stroke, mark: (end: ">"))
  line((40, 40), (110, 50), stroke: fig-stroke, mark: (start: ">", end: ">"))
  line((35, 25), (33, 17), stroke: fig-stroke, mark: (end: ">"))

  // 22 miles 光程标记
  line((52, 32), (104, 44), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((78, 36), [22 miles])
})

// ---------------------------------------------------------------------------
// Fig. 14-10 (p.251, For Problem 2) 全反射盒：波浪内壁、会聚透镜、点光源。
// ---------------------------------------------------------------------------
#let fig-14-10() = fig-canvas(120, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (116, 50), stroke: fig-stroke, fill: none)

  // 盒子（内壁为不规则波浪反射轮廓）
  let top = ()
  let bot = ()
  for i in range(0, 20) {
    let xx = 16 + i * 1.7
    top = top + ((xx, 40 + 1.7 * calc.sin(i * 1.1)),)
    bot = bot + ((xx, 14 + 1.7 * calc.sin(i * 1.3 + 1)),)
  }
  line((16, 14), (16, 40), stroke: fig-stroke)
  line(..top, stroke: fig-stroke)
  line(..bot, stroke: fig-stroke)
  line((48.3, 14), (48.3, 40), stroke: fig-stroke)

  // 会聚透镜（双凸）
  bezier((74, 41), (68, 34), (68, 20), (74, 13), stroke: fig-stroke, fill: none)
  bezier((74, 41), (80, 34), (80, 20), (74, 13), stroke: fig-stroke, fill: none)

  // 光轴
  line((50, 27), (100, 27), stroke: dashy)

  // 点光源
  circle((98, 27), radius: 1.8, stroke: none, fill: fig-ink)
  lab((94, 33), [light source])

  // 光：光源 -> 透镜上下缘 -> 会聚于盒内 -> 在波浪壁间多次反射
  line((98, 27), (74, 40), stroke: fig-thin-stroke, mark: (end: ">"))
  line((98, 27), (74, 14), stroke: fig-thin-stroke, mark: (end: ">"))
  line((74, 40), (44, 27), stroke: fig-stroke, mark: (end: ">"))
  line((74, 14), (44, 27), stroke: fig-stroke, mark: (end: ">"))
  line((44, 27), (18, 40), stroke: fig-stroke, mark: (end: ">"))
  line((44, 27), (18, 14), stroke: fig-stroke, mark: (end: ">"))
  line((18, 40), (46, 32), stroke: fig-thin-stroke, mark: (end: ">"))
  line((18, 14), (46, 22), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 14-11 (p.252, For Problem 14) 点光源、A/B 两点、距离 ? 与 6m。
// ---------------------------------------------------------------------------
#let fig-14-11() = fig-canvas(100, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 38), stroke: fig-stroke, fill: none)
  line((14, 20), (88, 20), stroke: fig-stroke)

  bulb(26, 32)
  let ax = 54
  let bx = 82
  line((ax, 17), (ax, 23), stroke: fig-stroke)
  line((bx, 17), (bx, 23), stroke: fig-stroke)
  lab((ax, 26), [$A$])
  lab((bx, 26), [$B$])

  line((26, 13), (ax, 13), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((40, 10), [?])
  line((ax, 13), (bx, 13), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((68, 10), [6m])
})
