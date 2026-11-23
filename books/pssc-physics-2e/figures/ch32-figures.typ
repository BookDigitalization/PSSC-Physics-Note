// Ch.32 (Exploring the Atom) CeTZ 线条图 —— p.595–p.609。
// 照片／半色调插图另存 fig32-*.png 灰度位图
// （32-2/32-3/32-5/32-7/32-10/32-17/32-18）。
// 图的结构与标注依据 chapters/ch32.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E2E2E2")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let pnt(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
#let ell(cx, cy, rx, ry, st: fig-stroke, fill: none) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st, fill: fill)
}
#let arcpts(cx, cy, r, a0, a1, n: 16) = {
  let pts = ()
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts
}
#let smooth-path(pts, samples: 8) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(if i > 0 { i - 1 } else { 0 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < n { i + 2 } else { n - 1 })
    for j in range(samples) {
      let t = j / samples
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (p2.at(0) - p0.at(0)) * t
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (p2.at(1) - p0.at(1)) * t
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(n - 1))
  out
}
// 坐标图通用坐标轴；xticks 为位置数组，最右刻度标签由各图自行上移避让横轴标签。
#let axes(ox, oy, ex, ey, xlabel, ylabel, xt: (), yt: ()) = {
  arw((ox, oy), (ex, oy))
  arw((ox, oy), (ox, ey))
  for t in xt { cetz.draw.line((t, oy), (t, oy + 1.1), stroke: fig-thin-stroke) }
  for t in yt { cetz.draw.line((ox, t), (ox + 1.1, t), stroke: fig-thin-stroke) }
  lab((ex - 5, oy - 4), xlabel)
  lab((ox - 3, ey + 1), ylabel)
}

// 32-1：干草捆剖面与子弹束路径（p.595 左栏）。
#let fig-32-1() = fig-canvas(112, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 干草捆：浅灰矩形 + 竖直草料划痕
  cetz.draw.rect((36, 8), (74, 64), stroke: fig-stroke, fill: shade)
  for i in range(22) {
    let x = 38 + i * 1.6
    let y0 = 10 + calc.rem(i * 7, 9)
    let y1 = 62 - calc.rem(i * 5, 11)
    cetz.draw.line((x, y0), (x + calc.rem(i, 3) - 1, y1), stroke: fig-thin-stroke)
  }
  // 铂块（暗色不规则小块）
  ell(52, 46, 3.2, 2.4, st: fig-stroke, fill: fig-ink)
  ell(63, 24, 2.8, 2.0, st: fig-stroke, fill: fig-ink)
  ell(44, 17, 2.4, 1.8, st: fig-stroke, fill: fig-ink)
  // 水平穿过的子弹路径
  for yy in (15, 22, 30, 38, 48, 56) {
    cetz.draw.line((8, yy), (104, yy), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 撞击铂块后反弹弹出的子弹
  cetz.draw.line(..smooth-path(((8, 46), (34, 46), (50, 46), (58, 54), (72, 64), (100, 69))), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(..smooth-path(((8, 24), (36, 24), (62, 24), (70, 16), (84, 9), (104, 5))), stroke: fig-stroke, mark: (end: ">"))
  pnt((13, 42)); pnt((101, 35))
})

// 32-4：卢瑟福氢原子模型（p.598 左栏）。
#let fig-32-4() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  ell(50, 29, 43, 17)
  cetz.draw.circle((70, 29), radius: 3.2, stroke: fig-stroke, fill: none)
  lab((70, 29), [$+$])
  pnt((10, 29))
  lab((11, 35), [electron])
})

// 32-6：势能山机械模型立体线描（p.599 右栏）。
#let fig-32-6() = fig-canvas(106, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 底面平面（透视平行四边形）
  cetz.draw.line((12, 12), (70, 9), (98, 26), (38, 30), close: true, stroke: fig-stroke)
  // 势能山：峰顶与放射状经线
  let peak = (66, 48)
  for a in (200deg, 230deg, 260deg, 290deg, 320deg, 350deg, 20deg, 50deg, 80deg, 110deg) {
    let bx = 66 + 26 * calc.cos(a)
    let by = 19 + 7 * calc.sin(a)
    cetz.draw.line(peak, (bx, by), stroke: fig-thin-stroke)
  }
  // 等高线（由大到小的椭圆）
  ell(66, 19, 28, 8, st: fig-thin-stroke)
  ell(66, 27, 19, 6, st: fig-thin-stroke)
  ell(66, 35, 12, 4, st: fig-thin-stroke)
  ell(66, 42, 6, 2.2, st: fig-thin-stroke)
  // 剖面：h = k/r 的阴影三角形与双曲线
  cetz.draw.line((44, 12), (66, 48), (80, 11), close: true, fill: shade, stroke: fig-thin-stroke)
  let hp = ()
  for i in range(17) {
    let t = i / 16
    hp.push((46 + t * 32, 13 + 34 / (1 + 5 * t)))
  }
  cetz.draw.line(..hp, stroke: fig-stroke)
  lab((50, 27), [$h = k \/ r$])
  lab((63, 7), [nucleus])
})

// 32-8：瞄准误差 b 与散射角 θ（p.600 右栏）。
#let fig-32-8() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  dsh((8, 18), (94, 18))
  pnt((56, 30))
  lab((56, 34), [nucleus])
  cetz.draw.line((56, 18), (56, 30), stroke: fig-stroke, mark: (start: "|", end: "|"))
  lab((49, 23), [$b$])
  // 入射并被向下偏折的径迹
  cetz.draw.line(..smooth-path(((10, 30), (30, 28), (48, 26), (56, 22), (70, 15), (90, 7))), stroke: fig-stroke, mark: (end: ">"))
  // θ 角弧（在折转处，水平方向与出射方向之间）
  let tharc = arcpts(50, 24, 12, -32deg, 0deg, n: 12)
  cetz.draw.line(..tharc, stroke: fig-thin-stroke)
  lab((64, 19), [$theta$])
})

// 32-9：圆锥曲线（p.600 栏目框内）。
#let fig-32-9() = fig-canvas(112, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let cones = ((22, [ellipse], 12deg), (56, [parabola], 35deg), (90, [hyperbola], 68deg))
  for c in cones {
    let cx = c.at(0)
    // 双锥：上下两个锥面
    cetz.draw.line((cx - 13, 58), (cx, 37), (cx + 13, 58), stroke: fig-stroke)
    cetz.draw.line((cx - 13, 16), (cx, 37), (cx + 13, 16), stroke: fig-stroke)
    ell(cx, 58, 13, 3.6, st: fig-stroke)
    ell(cx, 16, 13, 3.6, st: fig-stroke)
    lab((cx, 66), c.at(1))
    // 截平面（用平行四边形近似）
    let tilt = c.at(2)
    let w = 15
    let dy = w * calc.tan(tilt)
    if tilt < 20deg {
      cetz.draw.line((cx - 11, 51), (cx + 11, 51), (cx + 11, 54), (cx - 11, 54), close: true, fill: shade, stroke: fig-stroke)
    } else if tilt < 50deg {
      cetz.draw.line((cx - 11, 54 - dy / 2), (cx + 11, 54 + dy / 2), (cx + 11, 58 + dy / 2), (cx - 11, 58 - dy / 2), close: true, fill: shade, stroke: fig-stroke)
    } else {
      cetz.draw.line((cx - 3, 60), (cx + 3, 18), (cx + 8, 18), (cx + 2, 60), close: true, fill: shade, stroke: fig-stroke)
    }
    // 下方侧视小示意：锥截面夹角
    cetz.draw.line((cx - 7, 6), (cx, 12), (cx + 7, 6), stroke: fig-thin-stroke)
    cetz.draw.line((cx - 6, 9), (cx + 6, 9), stroke: fig-thin-stroke, mark: (end: ">"))
  }
})

// 32-11：b 对 θ 的关系曲线（p.601 右栏）。
#let fig-32-11() = fig-canvas(112, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let ox = 16
  let ex = 104
  let oy = 12
  let degx(a) = ox + a / 180 * (ex - ox)
  axes(ox, oy, ex, 72, [$theta$], [aiming error $b$], xt: (degx(0), degx(30), degx(60), degx(90), degx(120), degx(150), degx(180)))
  lab((degx(0) - 1, 8), [$0 degree$])
  lab((degx(30) - 3, 8), [$30 degree$])
  lab((degx(60) - 3, 8), [$60 degree$])
  lab((degx(90) - 3, 8), [$90 degree$])
  lab((degx(120) - 4, 8), [$120 degree$])
  lab((degx(150) - 4, 15), [$150 degree$])
  lab((degx(180) - 7, 21), [$180 degree$])
  let bpts = ((0, 70), (30, 48), (60, 35), (90, 27), (120, 22), (150, 19), (180, 17))
  let pts = ()
  for p in bpts { pts.push((degx(p.at(0)), p.at(1))) }
  cetz.draw.line(..smooth-path(pts, samples: 8), stroke: fig-stroke)
})

// 32-12：瞄准误差越小散射角越大（p.602 左栏）。
#let fig-32-12() = fig-canvas(100, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  pnt((26, 36))
  lab((26, 31), [nucleus])
  // 四条不同瞄准误差的入射径迹，越靠近核偏折越大
  let tracks = (
    ((6, 44), (22, 44), (30, 42), (42, 34), (58, 22), (78, 10)),
    ((6, 40), (22, 40), (30, 37), (40, 29), (54, 18), (72, 8)),
    ((6, 32), (22, 32), (30, 34), (40, 42), (54, 55), (70, 66)),
    ((6, 28), (22, 28), (30, 30), (40, 36), (54, 47), (72, 58)),
  )
  for t in tracks {
    cetz.draw.line(..smooth-path(t, samples: 8), stroke: fig-stroke, mark: (end: ">"))
  }
  cetz.draw.line((26, 36), (26, 44), stroke: fig-stroke, mark: (start: "|", end: "|"))
  lab((20, 40), [$b$])
  let th = arcpts(34, 44, 10, -55deg, 0deg, n: 12)
  cetz.draw.line(..th, stroke: fig-thin-stroke)
  lab((46, 41), [$theta$])
})

// 32-13：球面上的散射帽（p.602 右栏）。
#let fig-32-13() = fig-canvas(100, 92, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let spheres = ((35, 75, 11, 62deg, [$145 degree$]), (35, 47, 19, 48deg, [$75 degree$]), (35, 18, 26, 18deg, [$5 degree$]))
  for s in spheres {
    let cx = s.at(0)
    let cy = s.at(1)
    let r = s.at(2)
    let a = s.at(3)
    ell(cx, cy, r, r, st: fig-stroke, fill: shade)
    let cap = arcpts(cx, cy, r, -a, a, n: 20)
    cetz.draw.line(..cap, close: true, fill: rgb("#9A9A9A"), stroke: fig-stroke)
    arw((cx - r - 14, cy), (cx - r - 1, cy))
    lab((cx + r + 5, cy + 3), s.at(4))
  }
})

// 32-14：α 粒子均匀喷洒在靶区（p.603 右栏）。
#let fig-32-14() = fig-canvas(106, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((10, 8), (98, 64), stroke: fig-thin-stroke, fill: none)
  for i in range(16) {
    for j in range(10) {
      let x = 13 + i * 5.3 + calc.rem(i * 7 + j * 3, 3)
      let y = 11 + j * 5.2 + calc.rem(i * 5 + j * 11, 3)
      pnt((x, y))
    }
  }
  for c in ((33, 47), (75, 47), (33, 24), (75, 24)) {
    ell(c.at(0), c.at(1), 11, 11, st: fig-stroke, fill: rgb("#F4F4F4"))
    ell(c.at(0), c.at(1), 5, 5, st: fig-thin-stroke, fill: shade)
    pnt(c)
    arw((c.at(0) - 16, c.at(1) + 16), (c.at(0) - 4, c.at(1) + 4))
  }
})

// 32-15：N_θ 对 θ：库仑曲线 + Geiger-Marsden 数据 + 小角度插图（p.603 右栏）。
#let fig-32-15() = fig-canvas(116, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let ox = 18
  let ex = 108
  let oy = 12
  let degx(a) = ox + a / 180 * (ex - ox)
  axes(ox, oy, ex, 74, [$theta$], [$N_theta$], xt: (degx(0), degx(30), degx(60), degx(90), degx(120), degx(150), degx(180)))
  lab((degx(0) - 1, 8), [$0 degree$])
  lab((degx(30) - 3, 8), [$30 degree$])
  lab((degx(60) - 3, 8), [$60 degree$])
  lab((degx(90) - 3, 8), [$90 degree$])
  lab((degx(120) - 4, 8), [$120 degree$])
  lab((degx(150) - 4, 8), [$150 degree$])
  lab((degx(180) - 7, 18), [$180 degree$])
  let dat = ((0, 71), (30, 44), (60, 30), (90, 23), (120, 19), (150, 17), (180, 16))
  let pts = ()
  for d in dat { pts.push((degx(d.at(0)), d.at(1))) }
  cetz.draw.line(..smooth-path(pts, samples: 8), stroke: fig-stroke)
  for d in dat {
    cetz.draw.rect((degx(d.at(0)) - 0.9, d.at(1) - 0.9), (degx(d.at(0)) + 0.9, d.at(1) + 0.9), stroke: fig-stroke, fill: none)
  }
  // 小角度插图
  let ix = 40
  let iy = 30
  cetz.draw.line((ix, iy), (ix + 30, iy), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.line((ix, iy), (ix, iy + 22), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((ix + 12, iy - 5), [0° 15° 30° 45° 60°])
  lab((ix - 6, iy + 20), [$N_theta$])
  let ip = ()
  for i in range(7) { ip.push((ix + 2 + i * 4.4, iy + 20 - i * i * 0.45)) }
  cetz.draw.line(..smooth-path(ip, samples: 6), stroke: fig-stroke)
})

// 32-16：骤然上升短程力与实验曲线的比较（p.604 左栏）。
#let fig-32-16() = fig-canvas(112, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let ox = 16
  let ex = 104
  let oy = 12
  let degx(a) = ox + a / 180 * (ex - ox)
  axes(ox, oy, ex, 70, [$theta$], [$N_theta$], xt: (degx(0), degx(30), degx(60), degx(90), degx(120), degx(150), degx(180)))
  lab((degx(0) - 1, 8), [$0 degree$])
  lab((degx(30) - 3, 8), [$30 degree$])
  lab((degx(60) - 3, 8), [$60 degree$])
  lab((degx(90) - 3, 8), [$90 degree$])
  lab((degx(120) - 4, 8), [$120 degree$])
  lab((degx(150) - 4, 8), [$150 degree$])
  lab((degx(180) - 7, 18), [$180 degree$])
  // 实线：短程力
  let solid = ((0, 57), (30, 57), (60, 54), (90, 42), (120, 24), (150, 18), (180, 15))
  let sp = ()
  for d in solid { sp.push((degx(d.at(0)), d.at(1))) }
  cetz.draw.line(..smooth-path(sp, samples: 8), stroke: fig-stroke)
  // 虚线：实验点，120° 处与实线对齐
  let expts = ((60, 66), (90, 44), (120, 24), (150, 18), (180, 15))
  let ep = ()
  for d in expts { ep.push((degx(d.at(0)), d.at(1))) }
  cetz.draw.line(..smooth-path(ep, samples: 8), stroke: (paint: fig-ink, dash: "dashed"))
  for d in expts {
    cetz.draw.rect((degx(d.at(0)) - 1, d.at(1) - 1), (degx(d.at(0)) + 1, d.at(1) + 1), stroke: fig-stroke, fill: none)
  }
})

// 32-19：圆形孔与中央圆锥（Problem 13，p.609 左栏）。
#let fig-32-19() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((8, 5), (92, 53), stroke: fig-thin-stroke, fill: none)
  ell(50, 26, 38, 11, st: fig-stroke)
  // 圆锥
  cetz.draw.line((39, 29), (50, 48), (61, 29), stroke: fig-stroke)
  ell(50, 29, 11, 3, st: fig-stroke)
  // 钢球路径：远处平行，靠近锥体被侧向弹开
  for yy in (18, 22, 30, 34) {
    cetz.draw.line((12, yy), (39, yy), stroke: fig-thin-stroke, mark: (end: ">"))
    cetz.draw.line((61, yy), (88, yy), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  for s in (-1, 1) {
    cetz.draw.line((50 + s * 12, 30), (50 + s * 20, 37), stroke: fig-stroke, mark: (end: ">"))
    for k in range(4) {
      cetz.draw.line((50 + s * (21 + k), 22), (50 + s * (24 + k), 30), stroke: fig-thin-stroke)
    }
  }
})

// 32-20：截顶圆锥与圆形孔（Problem 14，p.609 左栏）。
#let fig-32-20() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((8, 5), (92, 53), stroke: fig-thin-stroke, fill: none)
  ell(50, 26, 38, 11, st: fig-stroke)
  // 截顶圆锥
  cetz.draw.line((39, 29), (46, 43), stroke: fig-stroke)
  cetz.draw.line((61, 29), (54, 43), stroke: fig-stroke)
  ell(50, 43, 4, 1.6, st: fig-stroke, fill: shade)
  ell(50, 29, 11, 3, st: fig-stroke)
  for yy in (18, 22, 30, 34) {
    cetz.draw.line((12, yy), (39, yy), stroke: fig-thin-stroke, mark: (end: ">"))
    cetz.draw.line((61, yy), (88, yy), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  cetz.draw.line((50, 44), (50, 34), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line((47, 41), (50, 35), stroke: fig-stroke, mark: (end: ">"))
})
