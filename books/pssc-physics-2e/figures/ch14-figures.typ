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

})

// ---------------------------------------------------------------------------
// Fig. 14-5 (p.245) 速度矢量图：界面、法线、上下两速度三角形与平行分量。
// ---------------------------------------------------------------------------
#let fig-14-5() = fig-canvas(60, 72, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.245 的网格坐标换算：原点 O 在界面与法线交点。
  let ox = 30
  let oy = 46
  let s = 0.0886
  let px(x) = ox + (x - 525) * s
  let py(y) = oy - (y - 482) * s

  // 法线（竖直）与界面（水平）
  line((ox, py(975)), (ox, py(230)), stroke: fig-thin-stroke)
  line((px(283), oy), (px(788), oy), stroke: fig-stroke)

  // 上方：v_u 从右上指向 O（箭头在 O 端）；竖直边向下，水平分量指向 O
  let ux = px(675)
  let uy = py(252)
  line((ux, uy), (ox, oy), stroke: fig-stroke, mark: (end: ">"))
  line((ux, uy), (ux, oy), stroke: fig-stroke, mark: (end: ">"))
  line((ux, oy), (ox, oy), stroke: fig-stroke, mark: (end: ">"))
  arc((ox, oy), radius: 7.5, start: 56.9deg, stop: 90deg, stroke: fig-thin-stroke)
  arc((ux, uy), radius: 6, start: 236.9deg, stop: 270deg, stroke: fig-thin-stroke)

  // 下方：v_l 从 O 指向左下，更陡更长；竖直边向下，水平分量指向左
  let lx = px(378)
  let ly = py(945)
  line((ox, oy), (lx, ly), stroke: fig-stroke, mark: (end: ">"))
  line((ox, oy), (ox, ly), stroke: fig-stroke, mark: (end: ">"))
  line((ox, ly), (lx, ly), stroke: fig-stroke, mark: (end: ">"))
  arc((ox, oy), radius: 11.5, start: 252.4deg, stop: 270deg, stroke: fig-thin-stroke)

  lab((px(373), py(460)), [upper surface])
  lab((px(375), py(503)), [lower surface])
  lab((px(597), py(340)), [$v_u$])
  lab((px(650), py(333)), [$theta_u$])
  lab((px(548), py(396)), [$theta_u$])
  lab((px(615), py(500)), [$v_u sin theta_u$])
  lab((px(503), py(617)), [$theta_l$])
  lab((px(420), py(745)), [$v_l$])
  lab((px(448), py(967)), [$v_l sin theta_l$])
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
#let fig-14-9() = fig-canvas(118, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.250 网格坐标换算（displayed px -> 画布）
  let px(x) = (x - 140) * 0.176
  let py(y) = (975 - y) * 0.176
  // 沿线段在比例 f 处画一个小箭头（箭头朝 (x1,y1) 方向）
  let midarrow(x0, y0, x1, y1, f) = {
    let ax = x0 + (x1 - x0) * f
    let ay = y0 + (y1 - y0) * f
    line((ax - (x1 - x0) * 0.02, ay - (y1 - y0) * 0.02), (ax + (x1 - x0) * 0.02, ay + (y1 - y0) * 0.02), stroke: fig-stroke, mark: (end: ">"))
  }

  bulb(px(190), py(633))
  lab((px(190), py(605)), [light source])

  // 八面转镜：立体八棱柱（上下两个压扁的八边形 + 竖棱）+ 转轴
  let cx = px(220)
  let ctop = py(722)
  let cbot = py(782)
  let rx = 8.8
  let ry = 3.4
  let top = ()
  let bot = ()
  for i in range(0, 8) {
    let a = i * 45deg + 22.5deg
    top = top + ((cx + rx * calc.cos(a), ctop + ry * calc.sin(a)),)
    bot = bot + ((cx + rx * calc.cos(a), cbot + ry * calc.sin(a)),)
  }
  line(..bot, close: true, stroke: fig-stroke, fill: white)
  for i in range(0, 8) {
    line(top.at(i), bot.at(i), stroke: fig-thin-stroke)
  }
  line(..top, close: true, stroke: fig-stroke, fill: white)
  line((cx, ctop), (cx - 2, ctop - 3), stroke: fig-thin-stroke)
  line((cx - 0.8, cbot - ry), (cx - 0.8, py(820)), (cx + 0.8, py(820)), (cx + 0.8, cbot - ry), stroke: fig-stroke)
  lab((px(293), py(697)), [octagonal mirror])

  // 远处平面镜（右上，倾斜小方块）
  line((px(738), py(600)), (px(760), py(592)), (px(768), py(616)), (px(746), py(624)), close: true, stroke: fig-stroke, fill: shade)
  lab((px(693), py(600)), [distant mirror])

  // 光路：光源 -> 八面镜；八面镜 <-> 远镜（去程、回程）；八面镜 -> 观察者
  line((px(198), py(652)), (px(228), py(704)), stroke: fig-stroke, mark: (end: ">"))
  line((px(262), py(730)), (px(738), py(612)), stroke: fig-stroke)
  midarrow(px(262), py(730), px(738), py(612), 0.55)
  line((px(740), py(624)), (px(262), py(766)), stroke: fig-stroke)
  midarrow(px(740), py(624), px(262), py(766), 0.55)
  line((px(262), py(770)), (px(302), py(872)), stroke: fig-stroke, mark: (end: ">"))

  // 观察者（头部侧脸，示意）
  circle((px(335), py(893)), radius: 5, stroke: fig-stroke, fill: white)
  line((px(318), py(920)), (px(300), py(965)), stroke: fig-thin-stroke)
  line((px(352), py(925)), (px(380), py(945)), stroke: fig-thin-stroke)

  // 22 miles 光程标注线：细实线，箭头在远镜一端；文字沿线倾斜
  line((px(575), py(732)), (px(800), py(638)), stroke: fig-thin-stroke, mark: (end: ">"))
  content((px(545), py(740)), angle: 22deg, text(size: fig-font-size)[22 miles])
})

// ---------------------------------------------------------------------------
// Fig. 14-10 (p.251, For Problem 2) 全反射盒：波浪内壁、会聚透镜、点光源。
// ---------------------------------------------------------------------------
#let fig-14-10() = fig-canvas(120, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.251 网格坐标换算（displayed px -> 画布）
  let px(x) = (x - 130) * 0.174
  let py(y) = (770 - y) * 0.174
  rect((0, 0), (120, 35), stroke: fig-stroke, fill: none)

  // 不规则内壁：沿线段叠加确定性的小起伏
  let jag(x0, y0, x1, y1, n, amp) = {
    let pts = ()
    for i in range(0, n + 1) {
      let tt = i / n
      let w = if i == 0 or i == n { 0 } else { calc.sin(i * 2.3) * amp + calc.cos(i * 1.1) * amp * 0.7 }
      let dx = x1 - x0
      let dy = y1 - y0
      let len = calc.sqrt(dx * dx + dy * dy)
      pts = pts + ((x0 + dx * tt - dy / len * w, y0 + dy * tt + dx / len * w),)
    }
    line(..pts, stroke: fig-stroke)
  }
  let bx0 = px(205)
  let bx1 = px(415)
  let ytop = py(588)
  let ybot = py(748)
  jag(bx0, ytop, bx1, ytop, 22, 1.0)
  jag(bx0, ybot, bx1, ybot, 22, 1.0)
  jag(bx0, ybot, bx0, ytop, 16, 0.9)
  // 右侧开口：只在上、下两段有壁，光轴处留口
  jag(bx1, ytop, bx1, py(650), 6, 0.8)
  jag(bx1, py(700), bx1, ybot, 6, 0.8)

  // 光轴
  line((px(150), py(678)), (px(740), py(678)), stroke: dashy)

  // 双凸透镜
  let lx = px(635)
  bezier((lx, py(620)), (lx, py(735)), (lx - 3.4, py(650)), (lx - 3.4, py(705)), stroke: fig-stroke, fill: none)
  bezier((lx, py(620)), (lx, py(735)), (lx + 3.4, py(650)), (lx + 3.4, py(705)), stroke: fig-stroke, fill: none)

  // 点光源与光线：光源 -> 透镜上下缘 -> 会聚于盒口 -> 散向盒内左壁上下角
  let sx = px(740)
  let sy = py(678)
  circle((sx, sy), radius: 0.6, stroke: fig-stroke, fill: white)
  lab((px(772), py(655)), [light source])
  line((sx, sy), (lx, py(620)), stroke: fig-stroke)
  line((sx, sy), (lx, py(735)), stroke: fig-stroke)
  line((lx, py(620)), (bx1, sy), stroke: fig-stroke)
  line((lx, py(735)), (bx1, sy), stroke: fig-stroke)
  line((bx1, sy), (px(210), py(610)), stroke: fig-stroke)
  line((bx1, sy), (px(210), py(745)), stroke: fig-stroke)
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
