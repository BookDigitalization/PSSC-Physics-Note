// Ch.22 (Momentum and the Conservation of Momentum) CeTZ 线条图 —— 扫描页 p.379–p.401。
// 示意图／力-时间图／矢量图／坐标图一律矢量重绘；照片另存 fig22-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 均布阴影斜线（沿 (x0,y0)->(x1,y1) 线段）。
#let hatch(x0, y0, x1, y1, n: 8, len: 2.2) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// 简笔人形：脚底位于 (x, y0)，面向 dir（+1 向右 / -1 向左），scale 放大倍数。
#let person(x, y0, dir: 1, scale: 1) = {
  let s = scale
  cetz.draw.circle((x, y0 + 16 * s), radius: 2.4 * s, stroke: fig-stroke, fill: white)
  cetz.draw.line((x, y0 + 13.5 * s), (x, y0 + 6 * s), stroke: fig-stroke)
  cetz.draw.line((x, y0 + 6 * s), (x - 2.6 * s, y0), stroke: fig-stroke)
  cetz.draw.line((x, y0 + 6 * s), (x + 2.6 * s, y0), stroke: fig-stroke)
  cetz.draw.line((x, y0 + 11 * s), (x + dir * 5 * s, y0 + 9 * s), stroke: fig-stroke)
}

// ---------------------------------------------------------------------------
// Fig. 22-1 (p.379) 恒力 F 对时间作图：矩形高 F、宽 Δt，阴影面积 FΔt。
// ---------------------------------------------------------------------------
#let fig-22-1() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((20, 12), (20, 54), stroke: fig-stroke, mark: (end: ">"))
  line((20, 12), (96, 12), stroke: fig-stroke, mark: (end: ">"))
  rect((38, 12), (82, 44), fill: shade, stroke: fig-thin-stroke)
  line((38, 44), (82, 44), stroke: fig-stroke)

  line((28, 12), (28, 44), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((38, 6), (82, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((38, 11), (38, 46), stroke: fig-thin-stroke)
  line((82, 11), (82, 46), stroke: fig-thin-stroke)

  lab((15, 55), [Force])
  lab((11, 40), [(newtons)])
  lab((92, 8), [Time])
  lab((88, 5), [(seconds)])
  lab((24, 28), [$F$])
  lab((60, 3), [$Delta t$])
  lab((37, 8), [$t_1$])
  lab((81, 8), [$t_2$])
  lab((60, 29), [$F Delta t$])
})

// ---------------------------------------------------------------------------
// Fig. 22-2 (p.379) 阶梯状力-时间图：F₁ 历时 Δt₁，F₂ 历时 Δt₂。
// ---------------------------------------------------------------------------
#let fig-22-2() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((20, 12), (20, 54), stroke: fig-stroke, mark: (end: ">"))
  line((20, 12), (96, 12), stroke: fig-stroke, mark: (end: ">"))
  rect((28, 12), (58, 36), fill: shade, stroke: fig-thin-stroke)
  rect((58, 12), (84, 48), fill: shade, stroke: fig-thin-stroke)
  line((28, 36), (58, 36), (58, 48), (84, 48), stroke: fig-stroke)

  line((24, 12), (24, 36), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((88, 12), (88, 48), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((28, 6), (58, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((58, 6), (84, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))

  lab((16, 55), [Force])
  lab((88, 8), [Time])
  lab((20, 33), [$F_1$])
  lab((90, 46), [$F_2$])
  lab((43, 3), [$Delta t_1$])
  lab((71, 3), [$Delta t_2$])
  lab((27, 8), [$t_1$])
  lab((57, 8), [$t_2$])
  lab((83, 8), [$t_3$])
  lab((38, 24), [$F_1 Delta t_1$])
  lab((62, 28), [$F_2 Delta t_2$])
})

// ---------------------------------------------------------------------------
// Fig. 22-3 (p.379) 连续变化力曲线下的许多小矩形近似（阴影 FΔt）。
// ---------------------------------------------------------------------------
#let fig-22-3() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((20, 12), (20, 54), stroke: fig-stroke, mark: (end: ">"))
  line((20, 12), (96, 12), stroke: fig-stroke, mark: (end: ">"))
  line((20, 40), (56, 40), stroke: dashy)

  // 用离散点画出连续变化力曲线（钟形）。
  let curve = ()
  for i in range(0, 41) {
    let t = i / 40
    let px = 24 + t * 66
    let py = 12 + 32 * calc.sin(t * calc.pi)
    curve = curve + ((px, py),)
  }
  line(..curve, stroke: fig-stroke)

  rect((50, 12), (57, 40), fill: shade, stroke: fig-thin-stroke)
  rect((57, 12), (64, 41), fill: shade, stroke: fig-thin-stroke)

  line((50, 6), (64, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((12, 50), [Force])
  lab((88, 8), [Time])
  lab((15, 41), [$F$])
  lab((56, 3), [$Delta t$])
  lab((53, 30), [$F Delta t$])
})

// ---------------------------------------------------------------------------
// Fig. 22-5 (p.381) 冰上男孩与男人互推：(a) 互推前，(b) 分开后。
// ---------------------------------------------------------------------------
#let fig-22-5() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((10, 26), (90, 26), stroke: fig-stroke)

  person(35, 27, dir: 1, scale: 1.3)
  person(63, 27, dir: -1, scale: 1.5)

  lab((13, 54), [(a)])
  lab((16, 16), [50-kg boy])
  lab((64, 16), [80-kg man])

  line((10, 7), (90, 7), stroke: fig-stroke)
  person(30, 8, dir: -1, scale: 1.2)
  person(72, 8, dir: 1, scale: 1.4)
  line((27, 14), (13, 14), stroke: fig-stroke, mark: (end: ">"))
  line((76, 14), (90, 14), stroke: fig-stroke, mark: (end: ">"))
  lab((17, 3), [.40 m/sec])
  lab((80, 3), [.25 m/sec])
  lab((14, 25), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 22-10 (p.384) 动量矢量：(a) p₁、p₁′、p₂′；(b) 矢量相减求 Δp₁。
// ---------------------------------------------------------------------------
#let fig-22-10() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 动量标尺
  line((78, 56), (96, 56), stroke: fig-thin-stroke)
  for xx in (78, 84, 90, 96) {
    line((xx, 55), (xx, 57), stroke: fig-thin-stroke)
  }
  lab((76, 59), [0])
  lab((91, 59), [0.30])
  lab((80, 60), [momentum scale])

  // (a) 碰撞前后动量矢量
  let o = (28, 10)
  line(o, (28, 47), stroke: fig-stroke, mark: (end: ">"))
  line(o, (8, 25), stroke: fig-stroke, mark: (end: ">"))
  line(o, (48, 32), stroke: fig-stroke, mark: (end: ">"))
  lab((30, 45), [$arrow(bold(p))_1$])
  lab((7, 29), [$arrow(bold(p))'_1$])
  lab((42, 37), [$arrow(bold(p))'_2$])
  lab((30, 30), [.559])
  lab((6, 22), [.247])
  lab((45, 28), [.481])
  lab((24, 4), [(a)])

  // (b) 求 Δp₁ = p₁′ − p₁
  let q = (74, 10)
  line(q, (54, 25), stroke: fig-stroke, mark: (end: ">"))
  line((54, 25), (54, 8), stroke: fig-thin-stroke, mark: (end: ">"))
  line(q, (54, 8), stroke: dashy, mark: (end: ">"))
  line(q, (94, 30), stroke: fig-stroke, mark: (end: ">"))
  lab((72, 47), [0.30 kg-m/sec])
  lab((50, 16), [$-arrow(bold(p))_1$])
  lab((59, 7), [$Delta arrow(bold(p))_1$])
  lab((90, 35), [$arrow(bold(p))'_2 = Delta arrow(bold(p))_2$])
  lab((70, 4), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 22-12 (p.386) 三面板：(a) 速度矢量 (b) 动量矢量 (c) 矢量加法。
// ---------------------------------------------------------------------------
#let fig-22-12() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // (a) 速度矢量：v₂、v₁ 自上方进入交叉，碰后 v₂′、v₁′ 向下分开。
  let a = (18, 30)
  line((8, 48), a, stroke: fig-stroke, mark: (end: ">"))
  line((28, 48), a, stroke: fig-stroke, mark: (end: ">"))
  line(a, (10, 6), stroke: fig-stroke, mark: (end: ">"))
  line(a, (28, 6), stroke: fig-stroke, mark: (end: ">"))
  lab((6, 47), [$arrow(bold(v))_2$])
  lab((29, 47), [$arrow(bold(v))_1$])
  lab((6, 6), [$arrow(bold(v))'_2$])
  lab((29, 6), [$arrow(bold(v))'_1$])
  lab((14, 50), [0 — 4  $arrow(bold(v))$ (m/sec)])
  lab((16, 2), [(a)])

  // (b) 动量矢量：p₂、p₁ 交叉，碰后 p₂′、p₁′ 分开。
  let b = (50, 30)
  line((40, 48), b, stroke: fig-stroke, mark: (end: ">"))
  line((60, 48), b, stroke: fig-stroke, mark: (end: ">"))
  line(b, (41, 6), stroke: fig-stroke, mark: (end: ">"))
  line(b, (61, 6), stroke: fig-stroke, mark: (end: ">"))
  lab((38, 47), [$arrow(bold(p))_2$])
  lab((61, 47), [$arrow(bold(p))_1$])
  lab((37, 6), [$arrow(bold(p))'_2$])
  lab((62, 6), [$arrow(bold(p))'_1$])
  lab((46, 50), [0 — 0.50  $arrow(bold(p))$ (kg-m/sec)])
  lab((48, 2), [(b)])

  // (c) 矢量加法：左碰前、右碰后，首尾相接。
  line((68, 46), (68, 8), stroke: fig-stroke, mark: (end: ">"))
  line((68, 46), (80, 26), stroke: fig-stroke, mark: (end: ">"))
  line((88, 46), (88, 8), stroke: fig-stroke, mark: (end: ">"))
  line((88, 46), (80, 26), stroke: fig-stroke, mark: (end: ">"))
  lab((62, 42), [$1/2 arrow(bold(p))_2 + 1/2 arrow(bold(p))_1$])
  lab((62, 37), [$= 1/2 arrow(bold(P))$])
  lab((92, 20), [$1/2 arrow(bold(p))'_1 + 1/2 arrow(bold(p))'_2$])
  lab((92, 15), [$= 1/2 arrow(bold(P))$])
  lab((78, 2), [(c)])
})

// ---------------------------------------------------------------------------
// Fig. 22-16 (p.389) 质心系：(a) 速度矢量 (b) 动量矢量。
// ---------------------------------------------------------------------------
#let fig-22-16() = fig-canvas(120, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // (a) 速度矢量：V = v + (−v_c)
  lab((4, 61), [0 — 4  $arrow(bold(v))$ (m/sec)])
  line((14, 54), (26, 38), stroke: fig-stroke, mark: (end: ">"))
  line((26, 38), (22, 18), stroke: fig-thin-stroke, mark: (end: ">"))
  line((14, 54), (22, 18), stroke: fig-stroke, mark: (end: ">"))
  lab((6, 39), [$arrow(bold(V))_1$])
  lab((15, 31), [$-arrow(bold(v))_c$])
  line((38, 54), (46, 36), stroke: fig-stroke, mark: (end: ">"))
  line((46, 36), (42, 16), stroke: fig-thin-stroke, mark: (end: ">"))
  line((38, 54), (42, 16), stroke: fig-stroke, mark: (end: ">"))
  lab((31, 39), [$arrow(bold(V))'_2$])
  lab((48, 32), [initial velocities])
  lab((48, 19), [final velocities])
  lab((10, 2), [(a)])

  // (b) 动量：过 cm 点反向共线
  lab((68, 61), [0 — 0.50  $arrow(bold(P))$ (kg-m/sec)])
  line((78, 38), (102, 46), stroke: fig-stroke, mark: (end: ">"))
  line((78, 38), (54, 30), stroke: fig-stroke, mark: (end: ">"))
  circle((78, 38), radius: 1, stroke: none, fill: fig-ink)
  lab((74, 42), [cm])
  lab((94, 50), [$arrow(bold(P))_1$])
  lab((52, 26), [$arrow(bold(P))_2$])
  line((78, 16), (102, 8), stroke: fig-stroke, mark: (end: ">"))
  line((78, 16), (54, 24), stroke: fig-stroke, mark: (end: ">"))
  circle((78, 16), radius: 1, stroke: none, fill: fig-ink)
  lab((74, 20), [cm])
  lab((94, 6), [$arrow(bold(P))'_1$])
  lab((50, 22), [$arrow(bold(P))'_2$])
  lab((104, 32), [initial momenta])
  lab((104, 12), [final momenta])
  lab((66, 2), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 22-18 (p.391) 球1 撞击由 2a、2b（轻弹簧相连）组成的复合体。
// ---------------------------------------------------------------------------
#let fig-22-18() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((50, 4), (50, 42), stroke: fig-stroke)
  // 碰前（左）
  circle((20, 24), radius: 3.2, stroke: fig-stroke, fill: white)
  for dx in (-4, -7, -10, -13) {
    line((20 + dx, 24), (20 + dx - 3, 24), stroke: fig-thin-stroke)
  }
  line((24, 24), (38, 24), stroke: fig-stroke, mark: (end: ">"))
  lab((32, 28), [$arrow(bold(p))_1$])
  lab((20, 29), [1])
  circle((76, 28), radius: 2.4, stroke: fig-stroke, fill: white)
  circle((76, 18), radius: 2.4, stroke: fig-stroke, fill: white)
  line((76, 25.6), (76, 20.4), stroke: fig-stroke)
  line((74.5, 24), (77.5, 22), stroke: fig-thin-stroke)
  lab((80, 29), [2a])
  lab((80, 16), [2b])
  // 碰后（右）
  circle((78, 36), radius: 3.2, stroke: fig-stroke, fill: white)
  for d in ((4, 3), (7, 5), (10, 7)) {
    line((78 - d.at(0), 36 - d.at(1)), (78 - d.at(0) - 2, 36 - d.at(1) - 2), stroke: fig-thin-stroke)
  }
  lab((82, 39), [$1'$])
  line((78, 36), (90, 43), stroke: fig-stroke, mark: (end: ">"))
  lab((88, 44), [$arrow(bold(p))'_1$])
  circle((68, 10), radius: 2.4, stroke: fig-stroke, fill: white)
  circle((68, 3.5), radius: 2.4, stroke: fig-stroke, fill: white)
  line((68, 7.6), (68, 5.9), stroke: fig-stroke)
  lab((62, 12), [$2a'$])
  lab((62, 1), [$2b'$])
  line((66, 8), (54, 1), stroke: fig-stroke, mark: (end: ">"))
  lab((50, 4), [$arrow(bold(p))'_2$])
})

// ---------------------------------------------------------------------------
// Fig. 22-19 (p.394) 太空中宇航员抛质量：四幅等时间间隔场景。
// ---------------------------------------------------------------------------
#let fig-22-19() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 四个钟面：7t/0/t/2t 刻度（同心圆 + 指针）
  let clock(cx, cy, hour-angle) = {
    circle((cx, cy), radius: 7, stroke: fig-stroke, fill: white)
    for k in range(0, 8) {
      let a = k * 45
      let r0 = 5.6
      let r1 = 6.6
      let ra = a * 1deg
      line((cx + r0 * calc.cos(ra), cy + r0 * calc.sin(ra)),
           (cx + r1 * calc.cos(ra), cy + r1 * calc.sin(ra)), stroke: fig-thin-stroke)
    }
    // 钟面刻度文字：0、t、2t … 7t（真文字）
    for (deg, nm) in ((90, "0"), (45, "t"), (0, "2t"), (315, "3t"),
                      (270, "4t"), (225, "5t"), (180, "6t"), (135, "7t")) {
      let ra = deg * 1deg
      cetz.draw.content((cx + 8.4 * calc.cos(ra), cy + 8.4 * calc.sin(ra)),
                        text(size: 5.5pt)[#nm])
    }
    let ha = hour-angle * 1deg
    line((cx, cy), (cx + 4.5 * calc.cos(ha), cy + 4.5 * calc.sin(ha)),
         stroke: fig-stroke, mark: (end: ">"))
  }
  clock(12, 52, 45)
  clock(12, 37, 0)
  clock(12, 22, -45)
  clock(12, 7, -90)
  lab((6, 61), [t])
  lab((6, 46), [2t])
  lab((6, 31), [3t])
  lab((6, 16), [4t])

  // 四个时刻的宇航员（简笔），位置逐格右移
  person(38, 44, dir: 1, scale: 1)
  person(55, 29, dir: 1, scale: 1)
  person(72, 14, dir: 1, scale: 1)
  // 第三幅：抛出的小质量（黑方块）与速度线
  rect((64, 18), (67, 21), fill: fig-ink, stroke: none)
  line((67, 19.5), (73, 19.5), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((60, 27), [mass $Delta m$ \ thrown at this time])
  // 第四幅：ghost（虚线轮廓）与赶上的人
  circle((80, 22), radius: 2.3, stroke: dashy, fill: none)
  lab((84, 26), [ghost])
  person(88, 8, dir: 1, scale: 1)

  // 底部距离标注
  line((62, 4), (80, 4), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((80, 4), (92, 4), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((69, 1), [$v_"e" t$])
  lab((84, 1), [$(Delta v) t$])
})

// ---------------------------------------------------------------------------
// Fig. 22-20a (p.394) 火箭质量比 m/m₀ 对速度 v：指数曲线 + 1/10 抛射散点。
// ---------------------------------------------------------------------------
#let fig-22-20a() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let ox = 20
  let oy = 10
  line((ox, oy), (ox, 56), stroke: fig-stroke, mark: (end: ">"))
  line((ox, oy), (96, oy), stroke: fig-stroke, mark: (end: ">"))
  for yy in (10, 19.2, 28.4, 37.6, 46.8, 56) {
    line((ox, yy), (96, yy), stroke: fig-thin-stroke)
  }
  for xx in (20, 35.2, 50.4, 65.6, 80.8, 96) {
    line((xx, oy), (xx, 56), stroke: fig-thin-stroke)
  }
  for yy in (10, 19.2, 28.4, 37.6, 46.8, 56) {
    line((ox - 1, yy), (ox + 1, yy), stroke: fig-stroke)
  }
  for xx in (20, 35.2, 50.4, 65.6, 80.8, 96) {
    line((xx, oy - 1), (xx, oy + 1), stroke: fig-stroke)
  }
  lab((12, 58), [$m/m_0$])
  lab((88, 6), [Speed $v$])
  lab((14, 10), [0])
  lab((14, 56), [1.0])
  lab((34, 6), [$v_"e"$])
  lab((49, 6), [$2v_"e"$])
  lab((64, 6), [$3v_"e"$])
  lab((79, 6), [$4v_"e"$])
  lab((93, 6), [$5v_"e"$])

  // 连续抛射指数曲线 m/m₀ = exp(−v/v_e)
  let pts = ()
  for i in range(0, 41) {
    let vx = i / 40 * 5
    let px = 20 + vx / 5 * 76
    let py = 10 + calc.exp(-vx) * 46
    pts = pts + ((px, py),)
  }
  line(..pts, stroke: fig-stroke)
  // 1/10 抛射散点，略高于曲线
  for i in range(0, 11) {
    let vx = i / 10 * 5
    let px = 20 + vx / 5 * 76
    let py = 10 + calc.exp(-vx) * 46 + 1.5
    circle((px, py), radius: 0.9, stroke: fig-ink, fill: white)
  }
  lab((24, 18), [continuous ejection])
  lab((46, 30), [$1/10$ bursts])
})

// ---------------------------------------------------------------------------
// Fig. 22-20b (p.395) 初始段放大图：m/m₀ 对 v，三种抛射方式 + Key 图例。
// ---------------------------------------------------------------------------
#let fig-22-20b() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let ox = 18
  let oy = 8
  line((ox, oy), (ox, 56), stroke: fig-stroke, mark: (end: ">"))
  line((ox, oy), (94, oy), stroke: fig-stroke, mark: (end: ">"))
  for yy in (8, 20, 32, 44, 56) {
    line((ox - 1, yy), (ox + 1, yy), stroke: fig-stroke)
  }
  for xx in (18, 56, 94) {
    line((xx, oy - 1), (xx, oy + 1), stroke: fig-stroke)
  }
  lab((10, 58), [Fraction of mass \ remaining, $m/m_0$])
  lab((84, 5), [Speed $v$])
  lab((12, 56), [1.000])
  lab((12, 44), [0.950])
  lab((12, 32), [0.900])
  lab((12, 20), [0.850])
  lab((12, 8), [0.780])
  lab((16, 4), [0])
  lab((52, 4), [$1/9 v_"e"$])
  lab((90, 4), [$2/9 v_"e"$])

  // 三种抛射：连续曲线（实线）+ 1/100 实心点 + 1/10 空心圈（略高）
  line((18, 56), (94, 11.5), stroke: fig-stroke)
  for i in range(1, 17) {
    let t = i / 17
    let px = 18 + t * 76
    let py = 56 - t * 44.5
    circle((px, py), radius: 0.8, stroke: none, fill: fig-ink)
  }
  circle((51, 30), radius: 1.4, stroke: fig-ink, fill: white)
  circle((93, 13.5), radius: 1.4, stroke: fig-ink, fill: white)

  // Key 图例（文字用普通文本，避免 $1/10$ 堆叠分数挤占行距）
  lab((62, 52), [Key])
  circle((64, 46), radius: 1.3, stroke: fig-ink, fill: white)
  lab((68, 46), [1/10 mass bursts])
  circle((64, 40), radius: 1, stroke: none, fill: fig-ink)
  lab((68, 40), [1/100 mass bursts])
  line((62, 34), (66, 34), stroke: fig-stroke)
  lab((68, 34), [1/1000 mass bursts])
})

// ---------------------------------------------------------------------------
// Fig. 22-21 (p.397) 两小车由细线相连，冲量施于右车时线断。
// ---------------------------------------------------------------------------
#let fig-22-21() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 48), stroke: fig-stroke, fill: none)
  lab((44, 45), [impulse = 10 newton-seconds])
  // (a) 相连
  line((10, 30), (90, 30), stroke: fig-stroke)
  rect((28, 30), (48, 40), stroke: fig-stroke, fill: white)
  rect((68, 30), (80, 40), stroke: fig-stroke, fill: white)
  line((48, 35), (68, 35), stroke: fig-stroke)
  lab((36, 34), [$m_1 = 2$ kg])
  lab((72, 34), [$m_2 = 1/2$ kg])
  lab((58, 37), [thread])
  line((80, 35), (92, 35), stroke: fig-stroke, mark: (end: ">"))
  lab((9, 46), [(a)])

  // (b) 线断后分开
  line((10, 10), (90, 10), stroke: fig-stroke)
  rect((24, 10), (44, 20), stroke: fig-stroke, fill: white)
  rect((76, 10), (88, 20), stroke: fig-stroke, fill: white)
  // 断线残段
  line((44, 15), (50, 15), (53, 17), stroke: fig-stroke)
  line((76, 15), (70, 15), (67, 17), stroke: fig-stroke)
  line((44, 24), (58, 24), stroke: fig-stroke, mark: (end: ">"))
  lab((48, 27), [$v_1 = 20$ cm/sec])
  line((88, 24), (96, 24), stroke: fig-stroke, mark: (end: ">"))
  lab((78, 27), [$v_2 = ?$])
  lab((32, 14), [$m_1 = 2$ kg])
  lab((80, 14), [$m_2 = 1/2$ kg])
  lab((9, 7), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 22-22 (p.398) 两轨道小车：cart A 与 cart B 由销连接，烧断后分开。
// ---------------------------------------------------------------------------
#let fig-22-22() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 48), stroke: fig-stroke, fill: none)
  // 上层轨道（连接）
  line((12, 38), (88, 38), stroke: fig-stroke)
  for xx in (12, 88) {
    line((xx, 36), (xx, 40), stroke: fig-stroke)
  }
  rect((56, 38), (70, 45), stroke: fig-stroke, fill: white)
  hatch(57, 39, 69, 44, n: 6, len: 1.4)
  lab((62, 47), [A])
  circle((50, 36), radius: 2.6, stroke: fig-stroke, fill: white)
  circle((56, 36), radius: 2.6, stroke: fig-stroke, fill: white)
  rect((40, 38), (50, 43), stroke: fig-stroke, fill: white)
  lab((43, 46), [B])
  line((50, 40.5), (56, 40.5), stroke: fig-stroke)

  // 下层轨道（分开）
  line((12, 14), (88, 14), stroke: fig-stroke)
  for xx in (12, 88) {
    line((xx, 12), (xx, 16), stroke: fig-stroke)
  }
  circle((24, 12), radius: 2.6, stroke: fig-stroke, fill: white)
  circle((32, 12), radius: 2.6, stroke: fig-stroke, fill: white)
  rect((22, 14), (34, 20), stroke: fig-stroke, fill: white)
  line((34, 17), (40, 17), (43, 19), stroke: fig-stroke)
  circle((70, 12), radius: 2.6, stroke: fig-stroke, fill: white)
  circle((78, 12), radius: 2.6, stroke: fig-stroke, fill: white)
  rect((68, 14), (80, 20), stroke: fig-stroke, fill: white)
  hatch(69, 15, 79, 19, n: 5, len: 1.4)
  line((68, 17), (62, 17), (59, 19), stroke: fig-stroke)

  // 中心线与尺寸
  line((56, 22), (56, 40), stroke: dashy)
  line((16, 26), (56, 26), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((33, 28), [0.87 m])
  line((56, 26), (86, 26), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((69, 28), [0.45 m])
})

// ---------------------------------------------------------------------------
// Fig. 22-23 (p.399) 火箭橇 scoop 向两侧直角喷水（tracks and rockets not shown）。
// ---------------------------------------------------------------------------
#let fig-22-23() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 46), stroke: fig-stroke, fill: none)
  line((12, 24), (88, 24), stroke: fig-stroke)
  line((12, 23), (88, 23), stroke: fig-stroke)
  // 水槽中的 scoop
  rect((46, 20), (62, 30), stroke: fig-stroke, fill: none)
  line((54, 30), (54, 38), stroke: fig-stroke)
  line((50, 38), (58, 38), stroke: fig-stroke)
  lab((63, 37), [water])
  lab((30, 32), [sled])
  // 上方来水
  line((54, 44), (54, 39), stroke: fig-stroke, mark: (end: ">"))
  lab((57, 44), [water])
  // 向两侧下喷的水（标记 1、2）
  line((50, 20), (48, 10), stroke: fig-stroke, mark: (end: ">"))
  line((58, 20), (60, 10), stroke: fig-stroke, mark: (end: ">"))
  lab((44, 10), [1])
  lab((62, 10), [2])
  // 速度矢量 v 向右
  line((70, 34), (84, 34), stroke: fig-stroke, mark: (end: ">"))
  lab((76, 37), [$arrow(bold(v))$])
  lab((66, 28), [scoop])
  lab((8, 6), [(tracks and rockets not shown)])
})

// ---------------------------------------------------------------------------
// Fig. 22-25 (p.400) 桌面框架：1 kg 与 4 kg 质量、putty 挡块、v = 12 m/sec。
// ---------------------------------------------------------------------------
#let fig-22-25() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 46), stroke: fig-stroke, fill: none)
  // 透视框架
  line((22, 18), (78, 18), (88, 34), (30, 34), close: true, stroke: fig-stroke)
  line((22, 18), (30, 34), stroke: fig-thin-stroke)
  line((78, 18), (88, 34), stroke: fig-thin-stroke)
  // 四角支承（干冰球）
  for p in ((22, 18), (78, 18), (88, 34), (30, 34)) {
    circle(p, radius: 2, stroke: fig-stroke, fill: white)
  }
  // 两端 putty 挡块
  rect((32, 26), (36, 30), stroke: fig-stroke, fill: shade)
  rect((76, 26), (80, 30), stroke: fig-stroke, fill: shade)
  lab((34, 32), [putty])
  lab((78, 32), [putty])
  // 中央两质量（爆炸分开）
  circle((52, 26), radius: 3, stroke: fig-stroke, fill: white)
  circle((60, 26), radius: 4, stroke: fig-stroke, fill: white)
  lab((49, 32), [1 kg])
  lab((58, 33), [4 kg])
  line((52, 22), (43, 18), stroke: fig-stroke, mark: (end: ">"))
  line((62, 22), (70, 18), stroke: fig-stroke, mark: (end: ">"))
  line((44, 12), (72, 12), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((52, 8), [$v = 12$ m/sec])
})

// ---------------------------------------------------------------------------
// Fig. 22-26 (p.400) 台车置于装滚轮的长平台上，下方相机三脚架向上拍摄。
// ---------------------------------------------------------------------------
#let fig-22-26() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 48), stroke: fig-stroke, fill: none)
  // 平台
  rect((14, 28), (86, 34), stroke: fig-stroke, fill: white)
  for xx in (20, 32, 44, 56, 68, 80) {
    circle((xx, 26), radius: 2, stroke: fig-stroke, fill: white)
    line((xx, 26), (xx, 22), stroke: fig-thin-stroke)
  }
  lab((78, 36), [platform])
  // 台车
  rect((30, 34), (52, 43), stroke: fig-stroke, fill: shade)
  circle((35, 33), radius: 2, stroke: fig-stroke, fill: white)
  circle((47, 33), radius: 2, stroke: fig-stroke, fill: white)
  lab((38, 45), [car])
  // 三脚架相机（向上）
  rect((44, 10), (56, 16), stroke: fig-stroke, fill: shade)
  circle((50, 17), radius: 2, stroke: fig-stroke, fill: white)
  line((50, 10), (42, 5), stroke: fig-stroke)
  line((50, 10), (58, 5), stroke: fig-stroke)
  line((50, 10), (50, 4), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 22-27 (p.401) F-t 图：F₁₋₂ 在轴上方、F₂₋₁ 在轴下方，等宽矩形脉冲。
// ---------------------------------------------------------------------------
#let fig-22-27() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 48), stroke: fig-stroke, fill: none)
  line((18, 8), (18, 44), stroke: fig-stroke, mark: (end: ">"))
  line((18, 26), (88, 26), stroke: fig-stroke, mark: (end: ">"))
  lab((9, 43), [$F$])
  lab((17, 41), [+])
  lab((13, 28), [0])
  lab((13, 10), [$-$])
  lab((86, 23), [$t$])
  for xx in (30, 42, 54, 66, 78) {
    line((xx, 25), (xx, 27), stroke: fig-stroke)
  }
  // 上方脉冲 F₁₋₂
  rect((30, 26), (58, 36), stroke: fig-stroke, fill: none)
  lab((40, 38), [$F_(1-2)$])
  // 下方脉冲 F₂₋₁（等宽、错开）
  rect((42, 26), (70, 14), stroke: fig-stroke, fill: none)
  lab((50, 10), [$F_(2-1)$])
})
