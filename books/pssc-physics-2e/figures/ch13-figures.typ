// Ch.13 (Refraction) CeTZ 线条图 —— 扫描页 p.220–p.240。
// 线条图／光路／折射示意图一律矢量重绘；照片／写实插图另存 fig13-*.png（见章文件）。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let rot = rotate
#let shade = rgb("#E8E8E8")
#let gridcol = rgb("#D8D8D8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let dashthin = (paint: rgb("#888888"), dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 椭圆（采样折线，规避 CeTZ 0.4.2 ellipse API 差异）。
#let ellip(c, rx, ry) = {
  let pts = ()
  for i in range(0, 37) {
    let a = i * 360deg / 36
    pts = pts + ((c.at(0) + rx * calc.cos(a), c.at(1) + ry * calc.sin(a)),)
  }
  cetz.draw.line(..pts, close: true, stroke: fig-stroke, fill: white)
}

// 玻璃区域短斜线（阴影线）：沿直线 (x0,y0)->(x1,y1) 均布。
#let hatch(x0, y0, x1, y1, n: 12, len: 1.8) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// 平行／会聚／发散光束：p0a,p0b 为入射端上、下缘，p1a,p1b 为出射端上、下缘。
// 上、下缘画小箭头标记对应边（照原书）；其余为细线。
#let beam(p0a, p0b, p1a, p1b, n: 9) = {
  for i in range(0, n) {
    let t = i / (n - 1)
    let a = (p0a.at(0) + (p0b.at(0) - p0a.at(0)) * t, p0a.at(1) + (p0b.at(1) - p0a.at(1)) * t)
    let b = (p1a.at(0) + (p1b.at(0) - p1a.at(0)) * t, p1a.at(1) + (p1b.at(1) - p1a.at(1)) * t)
    if i == 0 or i == n - 1 {
      cetz.draw.line(a, b, stroke: fig-thin-stroke, mark: (end: ">"))
    } else {
      cetz.draw.line(a, b, stroke: fig-thin-stroke)
    }
  }
}

// 双凸透镜（浅色填充）：中心 xc，中心 y=yc，半高 h，最大半厚 t。
#let lens(xc, yc, h, t) = {
  cetz.draw.bezier((xc, yc + h), (xc + t * 1.6, yc + h * 0.55), (xc + t * 1.6, yc - h * 0.55), (xc, yc - h), stroke: fig-stroke, fill: shade)
  cetz.draw.bezier((xc, yc - h), (xc - t * 1.6, yc - h * 0.55), (xc - t * 1.6, yc + h * 0.55), (xc, yc + h), stroke: fig-stroke, fill: shade)
  cetz.draw.line((xc, yc - h), (xc, yc + h), stroke: fig-thin-stroke)
}

// 焦距括弧（两端箭头，中间标 f）。
#let flabel(x0, x1, y, txt: [f]) = {
  cetz.draw.line((x0, y), (x1, y), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  cetz.draw.line((x0, y - 1), (x0, y + 1), stroke: fig-thin-stroke)
  cetz.draw.line((x1, y - 1), (x1, y + 1), stroke: fig-thin-stroke)
  cetz.draw.content(((x0 + x1) / 2, y + 1.6), text(size: fig-font-size)[#txt])
}

// ===========================================================================
// Fig. 13-3 (p.223) Graph of r versus i —— air 直线、water 虚线、glass 实线带实验点。
// 横轴 Angle of Incidence i：0°…90°（每 10°）；纵轴 Angle of Refraction r：0°…50°（每 10°）。
// ===========================================================================
#let fig-13-3() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let gx(i) = 11 + i * 0.92
  let gy(r) = 7 + r * 0.86

  // 淡网格与阴影背景
  rect((gx(0), gy(0)), (gx(90), gy(50)), fill: shade, stroke: none)
  for i in range(0, 91, step: 10) { line((gx(i), gy(0)), (gx(i), gy(50)), stroke: 0.3pt + gridcol) }
  for r in range(0, 51, step: 10) { line((gx(0), gy(r)), (gx(90), gy(r)), stroke: 0.3pt + gridcol) }

  // 坐标轴
  line((gx(0), gy(0)), (gx(92), gy(0)), stroke: fig-stroke, mark: (end: ">"))
  line((gx(0), gy(0)), (gx(0), gy(53)), stroke: fig-stroke, mark: (end: ">"))
  for i in range(0, 91, step: 10) {
    line((gx(i), gy(0)), (gx(i), gy(0) - 0.8), stroke: fig-thin-stroke)
    lab((gx(i), gy(0) - 2.6), [#(str(i) + "°")])
  }
  for r in range(0, 51, step: 10) {
    line((gx(0) - 0.8, gy(r)), (gx(0), gy(r)), stroke: fig-thin-stroke)
    lab((gx(0) - 2.5, gy(r)), [#(str(r) + "°")])
  }
  lab((gx(46), gy(0) - 6.2), [Angle of Incidence $i$])
  lab((3, gy(25)), rot(90deg, text(size: fig-font-size)[Angle of Refraction $r$]))

  // air：45° 直线 (0,0)->(50,50)
  line((gx(0), gy(0)), (gx(50), gy(50)), stroke: fig-stroke)
  lab((gx(38), gy(48)), [air])

  // water：虚线，i=0→0, 50→35, 80→47, 90→48
  let water = ((0, 0), (10, 8), (20, 15), (30, 21), (40, 27), (50, 32), (60, 36.5), (70, 40.5), (80, 44), (90, 46))
  line(..water.map(p => (gx(p.at(0)), gy(p.at(1)))), stroke: dashy)
  lab((gx(74), gy(49)), [water])

  // glass：实线带实验点（表 1 数据）
  let glass = ((0, 0), (10, 6.7), (20, 13.3), (30, 19.6), (40, 25.2), (50, 30.7), (60, 35.1), (70, 38.6), (80, 40.6))
  line(..glass.map(p => (gx(p.at(0)), gy(p.at(1)))), stroke: fig-stroke)
  for p in glass.slice(1) {
    circle((gx(p.at(0)), gy(p.at(1))), radius: 0.7, stroke: none, fill: fig-ink)
  }
  lab((gx(70), gy(35)), [glass])
})

// ===========================================================================
// Fig. 13-4 (p.224) Graph of i/r versus i —— air to glass 实线、air to water 虚线。
// 横轴 0°…90°；纵轴 0…2.0（每 0.2）。
// ===========================================================================
#let fig-13-4() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let gx(i) = 11 + i * 0.92
  let gy(v) = 7 + v * 23

  rect((gx(0), gy(0)), (gx(90), gy(2)), fill: shade, stroke: none)
  for i in range(0, 91, step: 10) { line((gx(i), gy(0)), (gx(i), gy(2)), stroke: 0.3pt + gridcol) }
  for v in range(0, 21, step: 2) { line((gx(0), gy(v / 10)), (gx(90), gy(v / 10)), stroke: 0.3pt + gridcol) }

  line((gx(0), gy(0)), (gx(92), gy(0)), stroke: fig-stroke, mark: (end: ">"))
  line((gx(0), gy(0)), (gx(0), gy(2.08)), stroke: fig-stroke, mark: (end: ">"))
  for i in range(0, 91, step: 10) {
    line((gx(i), gy(0)), (gx(i), gy(0) - 0.8), stroke: fig-thin-stroke)
    lab((gx(i), gy(0) - 2.6), [#(str(i) + "°")])
  }
  for v in range(0, 21, step: 2) {
    let vv = v / 10
    line((gx(0) - 0.8, gy(vv)), (gx(0), gy(vv)), stroke: fig-thin-stroke)
    lab((gx(0) - 2.5, gy(vv)), [#(str(vv))])
  }
  lab((gx(46), gy(0) - 6.2), [Angle of Incidence $i$])
  lab((3.5, gy(1)), rot(90deg, text(size: fig-font-size)[$i \/ r$]))

  // air to glass：实线，起点 1.5，80°≈1.95
  let ag = ((0, 1.50), (10, 1.50), (20, 1.50), (30, 1.52), (40, 1.56), (50, 1.63), (60, 1.71), (70, 1.80), (80, 1.90))
  line(..ag.map(p => (gx(p.at(0)), gy(p.at(1)))), stroke: fig-stroke)
  lab((gx(66), gy(1.96)), [air to glass])
  line((gx(70), gy(1.9)), (gx(68), gy(1.86)), stroke: fig-thin-stroke, mark: (end: ">"))

  // air to water：虚线，起点 1.33，90°≈1.75
  let aw = ((0, 1.33), (10, 1.33), (20, 1.33), (30, 1.35), (40, 1.38), (50, 1.43), (60, 1.50), (70, 1.57), (80, 1.65), (90, 1.73))
  line(..aw.map(p => (gx(p.at(0)), gy(p.at(1)))), stroke: dashy)
  lab((gx(70), gy(1.50)), [air to water])
  line((gx(66), gy(1.55)), (gx(66), gy(1.60)), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ===========================================================================
// Fig. 13-5 (p.225) 折射几何（Snell 定律来源）：圆、法线、入射线、折射线、半弦。
// ===========================================================================
#let fig-13-5() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let P = (50, 32)
  let R = 22
  let A = (36.8, 49.6)
  let C = (50, 49.6)
  let D = (58.2, 11.6)
  let F = (50, 11.6)

  // 下半部玻璃（浅阴影 + 斜线）
  line((7, 32), (95, 32), stroke: none, fill: none)
  rect((7, 7), (95, 32), fill: shade, stroke: none)
  for k in range(0, 12) { hatch(9 + k * 7.5, 9, 13 + k * 7.5, 22, n: 2, len: 1.4) }

  // 界面与法线
  line((7, 32), (95, 32), stroke: fig-stroke)
  line((50, 5), (50, 60), stroke: fig-stroke)
  circle(P, radius: R, stroke: fig-stroke)

  // 半弦 AC、FD
  line(A, C, stroke: fig-thin-stroke)
  line(F, D, stroke: fig-thin-stroke)

  // 入射线（右上箭头指向 P）、折射线（右下箭头离开）
  line((18, 54), P, stroke: fig-stroke, mark: (end: ">"))
  line(P, (66, 4), stroke: fig-stroke, mark: (end: ">"))

  // 角 i、r 的弧
  arc(P, radius: 8, start: 90deg, stop: 127deg, stroke: fig-thin-stroke)
  arc(P, radius: 9, start: 270deg, stop: 292deg, stroke: fig-thin-stroke)
  lab((42, 42), [$i$])
  lab((56, 21), [$r$])

  // 标注
  lab((51, 60), [B]); lab((52, 50), [C]); lab((33, 51), [A])
  lab((52, 33), [P]); lab((46, 10), [F]); lab((48, 5), [E]); lab((60, 10), [D])
  lab((86, 42), [air]); lab((86, 24), [glass])
})

// ===========================================================================
// Fig. 13-6 (p.225) 直角三角形：顶点 A、B、C，边 a、b、c，直角在 C。
// ===========================================================================
#let fig-13-6() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((14, 6), (86, 6), (86, 40), (14, 6), stroke: fig-stroke)
  // 直角记号
  line((80.5, 6), (80.5, 11.5), (86, 11.5), stroke: fig-thin-stroke)
  // 角 A 标记
  arc((14, 6), radius: 6, start: 0deg, stop: 25deg, stroke: fig-thin-stroke)
  lab((12, 3), [A]); lab((88, 42), [B]); lab((88, 3), [C])
  lab((50, 2.5), [$b$]); lab((89, 23), [$a$]); lab((49, 24), [$c$])
})

// ===========================================================================
// Fig. 13-8 (p.226) 平行面玻璃砖光路：theta_air / theta_glass / theta_glass / theta_air。
// ===========================================================================
#let fig-13-8() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 玻璃砖（上下平行面）
  rect((10, 17), (94, 42), fill: shade, stroke: fig-stroke)
  for k in range(0, 14) { hatch(12 + k * 6, 19, 15 + k * 6, 27, n: 2, len: 1.3) }

  // 光路
  let S = (30, 52); let T = (46, 42); let U = (60, 17); let V = (84, 3)
  line(S, T, stroke: fig-stroke, mark: (end: ">"))
  line(T, U, stroke: fig-stroke)
  line(U, V, stroke: fig-stroke, mark: (end: ">"))

  // 两条法线（虚线）
  line((46, 54), (46, 31), stroke: dashy)
  line((60, 27), (60, 4), stroke: dashy)

  // 角弧
  arc(T, radius: 7, start: 90deg, stop: 148deg, stroke: fig-thin-stroke)
  arc(T, radius: 6, start: 270deg, stop: 300deg, stroke: fig-thin-stroke)
  arc(U, radius: 6, start: 90deg, stop: 120deg, stroke: fig-thin-stroke)
  arc(U, radius: 7, start: 270deg, stop: 328deg, stroke: fig-thin-stroke)
  lab((58, 50), [$theta_"air"$])
  lab((38, 30), [$theta_"glass"$])
  lab((64, 27), [$theta_"glass"$])
  lab((66, 8), [$theta_"air"$])
})

// ===========================================================================
// Fig. 13-10 (p.228) 光经空气层从玻璃进入水：glass / air / water 三层。
// ===========================================================================
#let fig-13-10() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 三层
  rect((8, 38), (94, 58), fill: shade, stroke: none)
  for k in range(0, 12) { hatch(10 + k * 7, 40, 13 + k * 7, 48, n: 2, len: 1.2) }
  line((8, 38), (94, 38), stroke: fig-stroke)
  line((8, 19), (94, 19), stroke: fig-stroke)
  rect((8, 4), (94, 19), fill: shade, stroke: none)
  for k in range(0, 10) { line((11 + k * 8.5, 6), (18 + k * 8.5, 6), stroke: fig-thin-stroke) }

  // 光路
  let S = (34, 54); let T = (46, 38); let U = (66, 19); let V = (80, 3)
  line(S, T, stroke: fig-stroke, mark: (end: ">"))
  line(T, U, stroke: fig-stroke)
  line(U, V, stroke: fig-stroke, mark: (end: ">"))

  // 法线
  line((46, 54), (46, 29), stroke: dashy)
  line((66, 33), (66, 6), stroke: dashy)

  // 角弧与标注
  arc(T, radius: 8, start: 90deg, stop: 124deg, stroke: fig-thin-stroke)
  arc(T, radius: 7, start: 270deg, stop: 318deg, stroke: fig-thin-stroke)
  arc(U, radius: 7, start: 90deg, stop: 138deg, stroke: fig-thin-stroke)
  arc(U, radius: 7, start: 270deg, stop: 308deg, stroke: fig-thin-stroke)
  lab((52, 51), [$theta_"glass"$])
  lab((50, 28), [$theta_"air"$])
  lab((70, 30), [$theta_"air"$])
  lab((72, 9), [$theta_"water"$])
  lab((86, 50), [glass]); lab((86, 29), [air]); lab((86, 10), [water])
})

// ===========================================================================
// Fig. 13-12 (p.230) 鱼所知像：折射与全反射对鱼所见像的影响（示意光路）。
// ===========================================================================
#let fig-13-12() = fig-canvas(100, 92, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 90), stroke: fig-stroke)
  // 水面
  line((3, 42), (97, 42), stroke: fig-stroke)
  for k in range(0, 8) { line((6 + k * 12, 39), (13 + k * 12, 39), stroke: fig-thin-stroke) }

  // 鱼（左下）
  ellip((14, 10), 3.2, 1.6)
  line((11, 10), (6, 13), (7, 10), (6, 7), (11, 10), stroke: fig-stroke)
  circle((16, 10.4), radius: 0.4, stroke: none, fill: fig-ink)

  // 岸与树（右，水面上）
  line((78, 42), (78, 30), (82, 30), (88, 34), (97, 36), stroke: fig-stroke)
  line((78, 42), (78, 56), stroke: fig-stroke)
  line((70, 50), (78, 70), (86, 50), close: true, fill: shade, stroke: fig-stroke)
  line((72, 58), (78, 75), (84, 58), close: true, fill: shade, stroke: fig-stroke)

  //  swimmer（水中）
  ellip((58, 26), 3.5, 1.1)
  circle((62, 27), radius: 1, stroke: fig-stroke, fill: white)

  // 树的虚像（右上，虚线、缩短）
  line((66, 78), (74, 88), (80, 78), close: true, stroke: dashy)
  line((67, 74), (73, 83), (78, 74), close: true, stroke: dashy)

  // 来自树顶与树基的光线：实线到鱼眼，虚线反向延长到虚像
  line((78, 70), (60, 42), (16, 11), stroke: fig-stroke, mark: (mid: ">"))
  line((78, 56), (52, 42), (16, 11), stroke: fig-stroke, mark: (mid: ">"))
  line((60, 42), (70, 82), stroke: dashy, mark: (end: ">"))
  line((52, 42), (68, 80), stroke: dashy, mark: (end: ">"))

  // 来自 swimmer 的光线到鱼眼
  line((62, 27), (44, 42), (16, 11), stroke: fig-stroke, mark: (mid: ">"))
  line((44, 42), (58, 34), stroke: dashy, mark: (end: ">"))
})

// ===========================================================================
// Fig. 13-17 (p.233) 由棱镜分割构造透镜：(a)(b)(c) 三幅。
// ===========================================================================
#let fig-13-17() = fig-canvas(100, 124, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let panel(yb, kind, lbl) = {
    let yc = yb + 22
    // 入射平行光
    for dy in (-14, -10.5, -7, -3.5, 0, 3.5, 7, 10.5, 14) {
      let y0 = yc + dy
      let bend = if kind == 0 { dy * 0.0 } else if kind == 1 { -dy * 0.52 } else { -dy * 0.95 }
      let y2 = yc + dy * 0.28
      if dy == 0 {
        line((8, y0), (95, y0), stroke: fig-thin-stroke)
      } else {
        line((8, y0), (34, y0), stroke: fig-thin-stroke, mark: (end: ">"))
        line((34, y0), (64, yc + bend * 0.15), (95, y2), stroke: fig-thin-stroke)
      }
    }
    // 中央平板与棱镜（浅色）
    if kind == 0 {
      rect((30, yc - 5), (36, yc + 5), fill: shade, stroke: fig-stroke)
      line((24, yc + 14), (30, yc + 5), (30, yc - 5), (24, yc - 14), close: true, fill: shade, stroke: fig-stroke)
      line((42, yc + 14), (36, yc + 5), (36, yc - 5), (42, yc - 14), close: true, fill: shade, stroke: fig-stroke)
    } else if kind == 1 {
      rect((32, yc - 4), (35, yc + 4), fill: shade, stroke: fig-stroke)
      line((28, yc + 12), (32, yc + 4), (32, yc - 4), (28, yc - 12), close: true, fill: shade, stroke: fig-stroke)
      line((39, yc + 12), (35, yc + 4), (35, yc - 4), (39, yc - 12), close: true, fill: shade, stroke: fig-stroke)
    } else {
      lens(34, yc, 15, 3.5)
    }
    lab((50, yb), lbl)
  }

  panel(83, 0, [(a)])
  panel(42, 1, [(b)])
  panel(1, 2, [(c)])
})

// ===========================================================================
// Fig. 13-20 (p.234) 两球面半径不等的透镜；右侧半径较大，标焦距离 f。
// ===========================================================================
#let fig-13-20() = fig-canvas(100, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let xc = 32; let yc = 21
  lens(xc, yc, 14, 3.2)
  line((5, yc), (96, yc), stroke: dashy)
  for dy in (-12, -9, -6, -3, 0, 3, 6, 9, 12) {
    if dy == 0 { line((6, yc), (95, yc), stroke: fig-thin-stroke) }
    else {
      line((6, yc + dy), (27, yc + dy), stroke: fig-thin-stroke, mark: (end: ">"))
      line((27, yc + dy), (72, yc), (95, yc + dy * 1.6), stroke: fig-thin-stroke)
    }
  }
  flabel(xc, 72, 5)
})

// ===========================================================================
// Fig. 13-21 (p.235) 薄透镜的主焦点：(a) 小半径面朝左、(b) 大半径面朝左。
// ===========================================================================
#let fig-13-21() = fig-canvas(100, 104, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let panel(yb, smallLeft, lbl) = {
    let yc = yb + 30
    let xc = 26; let focus = 74
    if smallLeft { lens(xc, yc, 18, 4) } else { lens(xc, yc, 18, 4) }
    line((5, yc), (96, yc), stroke: dashy)
    for dy in (-15, -11, -7, -3.5, 0, 3.5, 7, 11, 15) {
      if dy == 0 { line((5, yc), (95, yc), stroke: fig-thin-stroke, mark: (end: ">")) }
      else {
        line((5, yc + dy), (22, yc + dy), stroke: fig-thin-stroke, mark: (end: ">"))
        line((22, yc + dy), (focus, yc), stroke: fig-thin-stroke)
      }
    }
    line((focus, yb + 7), (focus, yb + 53), stroke: dashy)
    lab((42, yc + 2.5), [axis])
    line((48, yc + 2), (43, yc - 0.5), stroke: fig-thin-stroke, mark: (end: ">"))
    flabel(xc, focus, yb + 4)
    lab((6, yc + 30), lbl)
  }

  panel(53, true, [(a)])
  panel(1, false, [(b)])
})

// ===========================================================================
// Fig. 13-22 (p.235) 半径越小焦距越短：(a) R=9,R=6；(b) R=6,R=3。
// ===========================================================================
#let fig-13-22() = fig-canvas(100, 104, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let panel(yb, r1, r2, focus, lbl) = {
    let yc = yb + 30
    let xc = 26
    lens(xc, yc, 16, 3.6)
    line((5, yc), (96, yc), stroke: dashy)
    for dy in (-14, -10, -6, -2, 2, 6, 10, 14) {
      line((5, yc + dy), (22, yc + dy), stroke: fig-thin-stroke, mark: (end: ">"))
      line((22, yc + dy), (focus, yc), stroke: fig-thin-stroke)
    }
    line((focus, yb + 8), (focus, yb + 54), stroke: dashy)
    lab((11, yc + 24), [$R = #r1$])
    line((18, yc + 23), (24, yc + 15), stroke: fig-thin-stroke, mark: (end: ">"))
    lab((30, yc + 24), [$R = #r2$])
    line((38, yc + 23), (30, yc + 15), stroke: fig-thin-stroke, mark: (end: ">"))
    flabel(xc, focus, yb + 4)
    lab((80, yb + 30), lbl)
  }

  panel(53, [9], [6], 80, [(a)])
  panel(1, [6], [3], 66, [(b)])
})

// ===========================================================================
// Fig. 13-23 (p.236) 会聚透镜成实像：Ho、F2、F1、So、f、f、Si、Hi、相似三角形。
// ===========================================================================
#let fig-13-23() = fig-canvas(100, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let ax = 19
  let xl = 50; let xf2 = 38; let xf1 = 62; let xo = 14; let xi = 68
  let top = 30; let bot = 19

  // 主轴（点划线）
  line((5, ax), (97, ax), stroke: dashy)
  // 物（向上箭头）与像（向下箭头）
  line((xo, ax), (xo, top), stroke: fig-stroke, mark: (end: ">"))
  line((xi, ax), (xi, bot), stroke: fig-stroke, mark: (end: ">"))
  // 透镜
  lens(xl, ax, 11, 2.6)

  // 相似三角形阴影
  line((xo, top), (xl, ax), (xo, ax), close: true, fill: shade, stroke: none)
  line((xl, top), (xi, bot), (xl, ax), close: true, fill: shade, stroke: none)

  // 两条主光线
  line((xo, top), (xl, top), (xf1, ax), (xi, bot), stroke: fig-stroke, mark: (mid: ">"))
  line((xo, top), (xf2, ax), (xl, ax - (top - ax) * (xl - xf2) / (xf2 - xo)), (xi, bot), stroke: fig-stroke)

  // 焦点竖虚线
  line((xf2, 6), (xf2, ax + 2), stroke: fig-thin-stroke)
  line((xf1, 6), (xf1, ax + 2), stroke: fig-thin-stroke)
  line((xo, 6), (xo, ax + 2), stroke: fig-thin-stroke)
  line((xi, 6), (xi, ax + 2), stroke: fig-thin-stroke)

  // 距离括弧
  flabel(xo, xl, 4.5, txt: [$S_o$])
  flabel(xf2, xl, 4.5, txt: [$f$])
  flabel(xl, xf1, 4.5, txt: [$f$])
  flabel(xf1, xi, 4.5, txt: [$S_i$])

  lab((xo - 2.5, top + 2), [$H_o$])
  lab((xi + 1.5, bot - 1), [$H_i$])
  lab((xf2 - 3, ax + 2), [$F_2$])
  lab((xf1 - 3, ax + 2), [$F_1$])
})

// ===========================================================================
// Fig. 13-24 (p.237, For Problem 1) 界面与法线，四射线标 1、2、3、4。
// ===========================================================================
#let fig-13-24() = fig-canvas(100, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 74), stroke: fig-stroke)
  // 界面（斜线，左上到右下）
  let S = (22, 56); let E = (78, 12)
  line(S, E, stroke: fig-stroke)
  // 法线（过交点，垂直于界面）
  let X = (50, 34)
  line((32, 9), (68, 60), stroke: fig-thin-stroke)
  // 直角记号（界面与法线之间）
  line((50, 34), (55, 30), (59, 35), stroke: fig-thin-stroke)

  // 四条射线
  line((48, 66), X, stroke: fig-stroke, mark: (end: ">"))
  line(X, (90, 52), stroke: fig-stroke)
  line((18, 8), X, stroke: fig-stroke, mark: (end: ">"))
  line(X, (74, 6), stroke: fig-stroke)

  lab((10, 48), [surface]); line((27, 47), (37, 44), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((46, 48), [1]); lab((56, 47), [2]); lab((46, 23), [3]); lab((28, 17), [4])
})

// ===========================================================================
// Fig. 13-25 (p.237, For Problem 4) 一条折射线在界面处偏折，标 surface。
// ===========================================================================
#let fig-13-25() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 54), stroke: fig-stroke)
  line((52, 8), (52, 48), stroke: fig-stroke)
  line((14, 46), (52, 30), stroke: fig-stroke, mark: (mid: ">"))
  line((52, 30), (92, 8), stroke: fig-stroke, mark: (end: ">"))
  lab((58, 42), [surface]); line((57, 41), (53, 36), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ===========================================================================
// Fig. 13-26 (p.237, For Problem 7) substance X 与 air：45°、45°、30°、60°。
// ===========================================================================
#let fig-13-26() = fig-canvas(100, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 70), stroke: fig-stroke)
  let X = (50, 35)
  line((8, 35), (94, 35), stroke: fig-stroke)
  line((50, 8), (50, 64), stroke: dashy)
  // 直角记号
  line((50, 35), (55, 35), (55, 40), stroke: fig-thin-stroke)

  // 入射线（左上，箭头朝外上）与折射线（右下）
  line((18, 58), X, stroke: fig-stroke, mark: (start: ">"))
  line(X, (90, 12), stroke: fig-stroke, mark: (end: ">"))

  // 角弧
  arc(X, radius: 12, start: 135deg, stop: 180deg, stroke: fig-thin-stroke)
  arc(X, radius: 9, start: 90deg, stop: 135deg, stroke: fig-thin-stroke)
  arc(X, radius: 13, start: 0deg, stop: -30deg, stroke: fig-thin-stroke)
  arc(X, radius: 10, start: 270deg, stop: 330deg, stroke: fig-thin-stroke)
  lab((31, 44), [$45 degree$])
  lab((52, 47), [$45 degree$])
  lab((70, 31), [$30 degree$])
  lab((56, 22), [$60 degree$])
  lab((72, 39), [substance X]); lab((80, 27), [air])
})

// ===========================================================================
// Fig. 13-27 (p.238, For Problem 16) 介质 A、B：折线穿过界面后斜率变大。
// ===========================================================================
#let fig-13-27() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 60), stroke: fig-stroke)
  let X = (48, 24)
  line((48, 6), (48, 56), stroke: fig-stroke)
  line((12, 12), X, (90, 54), stroke: fig-stroke, mark: (end: ">"))
  lab((38, 46), [A]); lab((54, 46), [B])
})

// ===========================================================================
// Fig. 13-28 (p.238, For Problem 22) 水／玻璃／空气三层，60° 角，玻璃层阴影。
// ===========================================================================
#let fig-13-28() = fig-canvas(100, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 80), stroke: fig-stroke)
  // 水面波纹
  line((3, 66), (97, 66), stroke: fig-thin-stroke)
  for k in range(0, 9) { line((6 + k * 11, 64), (13 + k * 11, 64), stroke: fig-thin-stroke) }
  // 三层分界
  line((3, 44), (97, 44), stroke: fig-stroke)
  line((3, 27), (97, 27), stroke: fig-stroke)
  // 玻璃层阴影
  rect((3, 27), (97, 44), fill: shade, stroke: none)
  for k in range(0, 11) { hatch(5 + k * 9, 29, 9 + k * 9, 40, n: 3, len: 1.2) }

  // 入射光线（止于水-玻璃界面）
  let X = (50, 44)
  line((16, 60), X, stroke: fig-stroke, mark: (mid: ">"))
  line((50, 44), (50, 62), stroke: dashy)
  arc(X, radius: 13, start: 90deg, stop: 150deg, stroke: fig-thin-stroke)
  lab((56, 54), [$60 degree$])

  lab((84, 54), [water]); lab((84, 34), [glass]); lab((84, 15), [air])
})

// ===========================================================================
// Fig. 13-29 (p.239, For Problem 26) 四方框与出射光束 (a)–(d)。
// ===========================================================================
#let fig-13-29() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 68), stroke: fig-stroke)

  // (a) 平行进、平行出
  rect((20, 38), (42, 62), stroke: fig-stroke)
  beam((6, 40), (6, 60), (20, 40), (20, 60))
  beam((42, 40), (42, 60), (58, 40), (58, 60))
  lab((31, 34), [(a)])

  // (b) 从上、下两面射出
  rect((62, 38), (84, 62), stroke: fig-stroke)
  beam((48, 40), (48, 60), (62, 40), (62, 60))
  beam((66, 62), (80, 62), (66, 68), (80, 68))
  beam((66, 38), (80, 38), (66, 30), (80, 30))
  lab((73, 34), [(b)])

  // (c) 出射光向右与右下
  rect((20, 6), (42, 30), stroke: fig-stroke)
  beam((6, 10), (6, 28), (20, 10), (20, 28))
  beam((42, 22), (42, 28), (58, 22), (58, 28))
  beam((42, 10), (42, 21), (60, 2), (62, 8))
  lab((31, 3), [(c)])

  // (d) 出射光右上与右下
  rect((62, 6), (84, 30), stroke: fig-stroke)
  beam((48, 10), (48, 28), (62, 10), (62, 28))
  beam((84, 22), (84, 28), (98, 32), (98, 26))
  beam((84, 10), (84, 18), (98, 4), (98, 10))
  lab((73, 3), [(d)])
})

// ===========================================================================
// Fig. 13-30 (p.239, For Problem 27) 玻璃砖与两个 30-60-90 棱镜，三段 5 cm。
// ===========================================================================
#let fig-13-30() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 48), stroke: fig-stroke)
  // 拼合体：左侧竖直玻璃板 + 右侧尖角（上下两棱镜夹中央玻璃块）
  line((54, 8), (54, 40), stroke: fig-stroke)
  line((54, 31), (70, 31), (70, 17), (54, 17), stroke: fig-stroke)
  line((54, 40), (70, 31), stroke: fig-stroke)
  line((54, 8), (70, 17), stroke: fig-stroke)

  // 三段 5 cm 尺寸标注
  for (y0, y1) in ((40, 31), (31, 17), (17, 8)) {
    line((36, y0), (36, y1), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
    line((33, y0), (39, y0), stroke: fig-thin-stroke)
    line((33, y1), (39, y1), stroke: fig-thin-stroke)
    lab((22, (y0 + y1) / 2), [5 cm])
  }
})

// ===========================================================================
// Fig. 13-31 (p.239, For Problem 28) 四条平行射线射入 45° 棱镜的竖直面。
// ===========================================================================
#let fig-13-31() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 48), stroke: fig-stroke)
  // 棱镜（尖角朝右的三角形）
  line((50, 8), (50, 40), (76, 24), close: true, stroke: fig-stroke, fill: shade)
  line((50, 24), (76, 24), stroke: fig-thin-stroke)
  // 四条平行入射光
  for y in (14, 20.5, 27, 33.5) {
    line((18, y), (50, y), stroke: fig-stroke, mark: (end: ">"))
  }
})

// ===========================================================================
// Fig. 13-32 (p.240, For Problem 34) 四方框与出射光束 (a)–(d)。
// ===========================================================================
#let fig-13-32() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((2, 2), (98, 58), stroke: fig-stroke)

  // (a) 会聚后再发散
  rect((20, 32), (42, 54), stroke: fig-stroke)
  beam((6, 34), (6, 52), (20, 34), (20, 52))
  beam((42, 34), (42, 52), (58, 43), (58, 43))
  beam((58, 43), (58, 43), (70, 52), (70, 34))
  lab((31, 28), [(a)])

  // (b) 大幅发散
  rect((62, 32), (84, 54), stroke: fig-stroke)
  beam((48, 34), (48, 52), (62, 34), (62, 52))
  beam((84, 52), (84, 34), (98, 58), (98, 28))
  lab((73, 28), [(b)])

  // (c) 平行射出（较窄）
  rect((20, 6), (42, 26), stroke: fig-stroke)
  beam((6, 8), (6, 24), (20, 8), (20, 24))
  beam((42, 11), (42, 21), (62, 11), (62, 21))
  lab((31, 3), [(c)])

  // (d) 平行射出
  rect((62, 6), (84, 26), stroke: fig-stroke)
  beam((48, 8), (48, 24), (62, 8), (62, 24))
  beam((84, 11), (84, 21), (98, 11), (98, 21))
  lab((73, 3), [(d)])
})
