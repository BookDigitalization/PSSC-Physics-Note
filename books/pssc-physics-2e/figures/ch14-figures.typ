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
#let fig-14-6() = fig-canvas(82, 52, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 比例按扫描量定（200dpi 网格）：每图绘图区 宽:高 = 515:697（左）、520:697（右）；
  // 两图原点相距 652 px；单位 1 px = 0.0603 画布单位。
  // ---- 左图：I = k/r²（k 取扫描上计算点读得的 1.45） ----
  let x0 = 8
  let y0 = 7
  let xs = 31.05 / 1.2   // r(0..1.2)
  let ys = 42 / 40       // I(0..40)
  line((x0, y0), (x0 + 33.5, y0), stroke: fig-stroke, mark: (end: ">"))
  line((x0, y0), (x0, y0 + 43.5), stroke: fig-stroke, mark: (end: ">"))
  for (v, t) in ((0, [0]), (0.4, [0.40]), (0.8, [0.80]), (1.2, [1.2])) {
    let xx = x0 + v * xs
    line((xx, y0), (xx, y0 - 0.5), stroke: fig-thin-stroke)
    lab((xx, y0 - 1.7), t)
  }
  for (v, t) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40])) {
    let yy = y0 + v * ys
    line((x0, yy), (x0 - 0.5, yy), stroke: fig-thin-stroke)
    lab((x0 - 1.8, yy), t)
  }
  let kk = 1.45
  // 计算点：扫描上 r = 0.2, 0.25, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 1.0, 1.2（无 0.35）
  let comp = (0.2, 0.25, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 1.0, 1.2)
  let curve = ()
  for j in range(0, 51) {
    let r = 0.2 + j * 0.02
    curve = curve + ((x0 + r * xs, y0 + kk / (r * r) * ys),)
  }
  line(..curve, stroke: fig-stroke)
  for r in comp {
    circle((x0 + r * xs, y0 + kk / (r * r) * ys), radius: 0.5, stroke: fig-stroke, fill: white)
  }
  // 实验点（Table 1）
  let rs = (1.2, 1.0, 0.8, 0.7, 0.6, 0.5, 0.4, 0.3, 0.25, 0.2)
  let Is = (1.0, 1.5, 2.3, 3.2, 4.3, 5.4, 8.5, 17.7, 23.5, 33.3)
  for i in range(rs.len()) {
    rect((x0 + rs.at(i) * xs - 0.5, y0 + Is.at(i) * ys - 0.5),
         (x0 + rs.at(i) * xs + 0.5, y0 + Is.at(i) * ys + 0.5), stroke: fig-stroke, fill: white)
  }
  lab((x0 + 15.7, y0 - 5.0), [Distance from source, r in m])
  vlab((x0 - 4.1, y0 + 20.5), [Intensity, I])
  // 图例
  rect((x0 + 12.9, y0 + 32.9), (x0 + 13.9, y0 + 33.9), stroke: fig-stroke, fill: white)
  lab((x0 + 22.8, y0 + 33.4), [experimental points])
  circle((x0 + 13.4, y0 + 28.6), radius: 0.5, stroke: fig-stroke, fill: white)
  lab((x0 + 17.4, y0 + 28.4), [$I = k/r^2$])

  // ---- 右图：I 对 1/r² ----
  let xr = x0 + 40.2
  let yr = y0
  let xs2 = 31.9 / 30   // (1/r²)(0..30)
  let ys2 = 42 / 40
  line((xr, yr), (xr + 33.5, yr), stroke: fig-stroke, mark: (end: ">"))
  line((xr, yr), (xr, yr + 43.5), stroke: fig-stroke, mark: (end: ">"))
  for (v, t) in ((0, [0]), (10, [10]), (20, [20]), (30, [30])) {
    let xx = xr + v * xs2
    line((xx, yr), (xx, yr - 0.5), stroke: fig-thin-stroke)
    lab((xx, yr - 1.7), t)
  }
  for (v, t) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40])) {
    let yy = yr + v * ys2
    line((xr, yy), (xr - 0.5, yy), stroke: fig-thin-stroke)
    lab((xr - 1.8, yy), t)
  }
  // 拟合直线：扫描上自原点至 (1/r² = 25, I = 37.2)，斜率约 1.49
  line((xr, yr), (xr + 25 * xs2, yr + 37.2 * ys2), stroke: fig-stroke)
  for i in range(rs.len()) {
    let iv = 1 / (rs.at(i) * rs.at(i))
    rect((xr + iv * xs2 - 0.5, yr + Is.at(i) * ys2 - 0.5),
         (xr + iv * xs2 + 0.5, yr + Is.at(i) * ys2 + 0.5), stroke: fig-stroke, fill: white)
  }
  lab((xr + 13.6, yr - 5.5), [$1/r^2$ in $m^(-2)$])
  vlab((xr - 4.1, yr + 20.5), [Intensity, I])
  rect((xr + 2.6, yr + 33.3), (xr + 3.6, yr + 34.3), stroke: fig-stroke, fill: white)
  lab((xr + 12.9, yr + 33.8), [experimental points])
})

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
#let fig-14-7() = fig-canvas(84, 82, width: 84%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.247 读数（200 dpi 页像素，1 px = 0.13 单位）：圆心 (546,431)，
  // 内圆半径 r = 108 px，外圆 2r = 215 px（比值 2:1）；射线端点（黑点）逐个取自扫描。
  let cx = 38.5
  let cy = 38.9
  circle((cx, cy), radius: 14.0, stroke: fig-stroke, fill: none)
  circle((cx, cy), radius: 28.0, stroke: fig-stroke, fill: none)
  let tips = ((37.3, 44.9), (32.1, 39.8), (31.5, 36.0), (35.9, 31.1), (44.7, 46.4), (45.9, 30.6), (29.4, 46.4), (30.0, 23.5), (44.7, 22.0), (23.3, 28.7), (54.2, 49.4), (19.0, 38.5), (55.6, 29.2), (29.8, 57.1), (42.5, 18.3), (46.8, 61.0), (20.4, 22.1), (9.2, 52.5), (70.6, 44.6), (17.3, 12.5), (34.2, 3.2), (1.4, 32.0), (43.3, 79.0), (81.9, 37.1), (66.2, 35.1), (52.6, 39.9))
  for t in tips {
    line((cx, cy), t, stroke: fig-thin-stroke)
    circle(t, radius: 0.4, stroke: none, fill: fig-ink)
  }
  lab((cx + 10, cy - 12.4), [$r$])
  lab((cx + 19.9, cy - 23.9), [$2r$])
})

// ---------------------------------------------------------------------------
// Fig. 14-8 (p.250) Fizeau 频闪盘测光速装置（光源/玻璃片/频闪盘/远镜/观察者）。
// ---------------------------------------------------------------------------
#let fig-14-8() = fig-canvas(118, 43, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 布局按扫描 p.250 读数（页面显示像素，1 px = 0.0933 单位，原点取图左缘/下缘）。
  let X(x) = (x - 255) * 0.0933
  let Y(y) = (965 - y) * 0.0933

  // 观察者侧脸（左）
  circle((X(335), Y(800)), radius: 4.6, stroke: fig-stroke, fill: white)
  line((X(392), Y(790)), (X(405), Y(802)), (X(392), Y(815)), stroke: fig-thin-stroke)
  line((X(300), Y(850)), (X(258), Y(905)), stroke: fig-thin-stroke)
  line((X(385), Y(855)), (X(390), Y(955)), stroke: fig-thin-stroke)

  bulb(X(462), Y(640))
  lab((X(467), Y(596)), [light source])

  // 玻璃片
  line((X(618), Y(692)), (X(703), Y(697)), (X(702), Y(785)), (X(620), Y(790)), close: true,
       fill: shade, stroke: fig-thin-stroke)
  lab((X(660), Y(817)), [glass plate])

  // 频闪盘（椭圆 + 孔 + 旋转箭头）
  circle((X(772), Y(748)), radius: (4.5, 5.4), stroke: fig-stroke, fill: white)
  circle((X(768), Y(752)), radius: (0.6, 0.9), stroke: none, fill: fig-ink)
  arc((X(772), Y(748)), radius: 8.2, start: 299deg, stop: 262deg, stroke: fig-thin-stroke, mark: (end: ">"))
  lab((X(898), Y(741)), [strobe disc])

  // 远处平面镜
  line((X(1466), Y(535)), (X(1512), Y(545)), (X(1516), Y(592)), (X(1470), Y(595)), close: true,
       fill: shade, stroke: fig-stroke)
  lab((X(1370), Y(538)), [distant mirror])

  // 光路：光源 -> 玻璃片 -> 频闪盘孔 -> 远镜（往）；远镜 -> 频闪盘 -> 玻璃片 -> 眼睛（返）
  line((X(472), Y(648)), (X(612), Y(716)), stroke: fig-stroke, mark: (end: ">"))
  line((X(770), Y(722)), (X(1480), Y(566)), stroke: fig-stroke, mark: (end: ">"))
  line((X(1478), Y(570)), (X(420), Y(795)), stroke: fig-stroke, mark: (end: ">"))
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
  // 外框（扫描上盒子是一个粗矩形框，波浪内壁在框内；右侧光轴处开口）
  let fx0 = bx0 - 1.2
  let fx1 = bx1 + 0.8
  let fyt = ytop - 1.2
  let fyb = ybot - 0.6
  line((fx1, py(650)), (fx1, fyt), (fx0, fyt), (fx0, fyb), (fx1, fyb), (fx1, py(700)), stroke: fig-stroke)
  jag(bx0 + 0.6, ytop - 1.0, bx1 - 0.6, ytop - 1.0, 22, 1.0)
  jag(bx0 + 0.6, ybot + 0.2, bx1 - 0.6, ybot + 0.2, 22, 1.0)
  jag(bx0 + 0.6, ybot, bx0 + 0.6, ytop - 1.0, 16, 0.9)
  // 右侧开口：只在上、下两段有壁，光轴处留口
  jag(bx1 - 0.4, ytop - 1.0, bx1 - 0.4, py(650), 6, 0.8)
  jag(bx1 - 0.4, py(700), bx1 - 0.4, ybot, 6, 0.8)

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
#let fig-14-11() = fig-canvas(100, 33, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.252 网格读数换算（框 589×182 px -> 92×28.4）
  let cx(x) = 4 + (x - 918) * 0.1562
  let cy(y) = 4 + (635 - y) * 0.1562
  rect((4, 4), (96, 32.4), stroke: fig-stroke, fill: none)
  line((cx(950), cy(567)), (cx(1477), cy(567)), stroke: fig-stroke)

  bulb(cx(1022), 19.5)
  let ax = cx(1250)
  let bx = cx(1441)
  let sx = cx(1022)
  let dy = cy(596)
  line((ax, cy(567) + 1.2), (ax, cy(567) - 1.2), stroke: fig-stroke)
  line((bx, cy(567) + 1.2), (bx, cy(567) - 1.2), stroke: fig-stroke)
  lab((ax, cy(546)), [$A$])
  lab((bx, cy(546)), [$B$])

  line((sx, dy + 2), (sx, dy - 2), stroke: fig-thin-stroke)
  line((ax, dy + 2), (ax, dy - 2), stroke: fig-thin-stroke)
  line((bx, dy + 2), (bx, dy - 2), stroke: fig-thin-stroke)
  line((sx, dy), (ax, dy), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((cx(1136), dy), [?])
  line((ax, dy), (bx, dy), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((cx(1340), dy), [6m])
})
