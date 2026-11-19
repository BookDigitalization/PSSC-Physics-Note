// Ch.19 (Newton's Law of Motion) CeTZ 线条图 —— 扫描页 p.318–p.334。
// 实验装置／运动示意图／坐标图／矢量图一律矢量重绘；照片与雕版/写实插图另存 fig19-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

// 文字标注（真文字）
#let lab(p, body, angle: 0deg) = cetz.draw.content(p, text(size: fig-font-size)[#body], angle: angle)
// 虚线样式
#let dashy = (paint: fig-ink, dash: "dashed")
// 示意小球
#let ball(p, r: 2.2) = cetz.draw.circle(p, radius: r, stroke: fig-stroke, fill: white)

// ---------------------------------------------------------------------------
// Fig. 19-3 (p.320) 三幅斜面运动示意：下坡加速 / 上坡减速 / 水平面是否变速。
// ---------------------------------------------------------------------------
#let fig-19-3() = fig-canvas(108, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 左：下坡，球在高端，虚线箭头沿斜面向下
  line((4, 9), (35, 9), stroke: fig-stroke)
  line((7, 27), (33, 11), stroke: fig-stroke)
  line((9, 25), (12, 10), (18, 10), close: true, stroke: fig-thin-stroke)
  ball((8, 29))
  line((13, 26), (29, 14), stroke: dashy, mark: (end: ">"))
  lab((16, 44), [slope downward \ motion downward \ speed increases])

  // 中：上坡，球在高端，虚线箭头沿斜面向上
  line((38, 9), (71, 9), stroke: fig-stroke)
  line((40, 11), (68, 27), stroke: fig-stroke)
  line((62, 25), (65, 10), (59, 10), close: true, stroke: fig-thin-stroke)
  ball((69, 29))
  line((45, 14), (63, 25), stroke: dashy, mark: (end: ">"))
  lab((53, 4), [slope upward \ motion upward \ speed decreases])

  // 右：水平面，虚线箭头水平向右
  line((74, 9), (106, 9), stroke: fig-stroke)
  ball((79, 12))
  line((83, 10), (102, 10), stroke: dashy, mark: (end: ">"))
  lab((92, 4), [no slope \ does speed change ?])
})

// ---------------------------------------------------------------------------
// Fig. 19-4 (p.321) 三幅 U 形轨道：有限斜面 / 较缓斜面 / 零斜面。
// ---------------------------------------------------------------------------
#let fig-19-4() = fig-canvas(100, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 上：两斜面等高，球回到 final position
  line((12, 47), (86, 47), stroke: fig-thin-stroke)
  line((16, 63), (34, 49), (62, 49), (80, 63), stroke: fig-stroke)
  ball((16, 63))
  ball((80, 63))
  line((36, 52), (60, 52), stroke: dashy, mark: (end: ">"))
  lab((16, 66), [initial position])
  lab((81, 66), [final position])

  // 中：上升斜面较缓，球走更远
  line((12, 28), (88, 28), stroke: fig-thin-stroke)
  line((16, 43), (34, 30), (58, 30), (86, 40), stroke: fig-stroke)
  ball((16, 43))
  ball((86, 41))
  line((36, 33), (56, 33), stroke: dashy, mark: (end: ">"))
  lab((86, 44), [final position])

  // 下：斜面为零，水平面永远达不到原高度
  line((12, 6), (90, 6), stroke: fig-thin-stroke)
  line((16, 21), (34, 8), (88, 8), stroke: fig-stroke)
  ball((16, 21))
  line((36, 11), (62, 11), stroke: dashy, mark: (end: ">"))
  line((64, 11), (87, 11), stroke: dashy, mark: (end: ">"))
  lab((73, 17), [where is final position?])
})

// ---------------------------------------------------------------------------
// Fig. 19-10 (p.327) 装置示意：烧瓶 + 盛化学品的斜置小试管，置于 Dry Ice bearing 的 disc 上。
// ---------------------------------------------------------------------------
#let fig-19-10() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 玻璃面
  line((6, 9), (96, 9), stroke: fig-stroke)

  // Dry Ice bearing 上的圆盘（椭圆）与弹簧环
  circle((48, 13), radius: (23, 5), stroke: fig-stroke, fill: white)
  circle((48, 13), radius: (18, 3.2), stroke: fig-thin-stroke, fill: none)
  circle((78, 11), radius: (6.5, 2.6), stroke: fig-stroke, fill: white)
  line((70, 16), (75, 12), stroke: fig-thin-stroke)
  line((84, 11), (95, 9), stroke: fig-thin-stroke)

  // 锥形烧瓶
  line((42, 43), (54, 43), (70, 19), (26, 19), close: true, stroke: fig-stroke, fill: white)
  line((44, 43), (44, 50), stroke: fig-stroke)
  line((52, 43), (52, 50), stroke: fig-stroke)
  line((43, 50), (53, 50), (53, 53), (43, 53), close: true, stroke: fig-stroke)

  // 瓶内斜置小试管
  line((34, 20), (49, 34), (53, 30), (38, 16), close: true, stroke: fig-thin-stroke)

  // 标注与引线
  lab((11, 16), [disc on \ Dry Ice \ bearing])
  line((24, 15), (30, 13), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 19-12 (p.330) 三力矢量示意：向左 1 N、向右 3 N、合力向右 2 N。
// ---------------------------------------------------------------------------
#let fig-19-12() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((12, 5), (12, 35), stroke: fig-stroke)
  line((42, 5), (42, 35), stroke: fig-stroke)
  line((90, 5), (90, 35), stroke: fig-stroke)

  line((42, 27), (13, 27), stroke: fig-stroke, mark: (end: ">"))
  line((13, 20), (89, 20), stroke: fig-stroke, mark: (end: ">"))
  line((42, 12), (89, 12), stroke: fig-stroke, mark: (end: ">"))

  lab((27, 32), [$arrow(bold(F))_1$])
  lab((66, 25), [$arrow(bold(F))_2$])
  lab((66, 6), [$arrow(bold(F))$])
})

// ---------------------------------------------------------------------------
// Fig. 19-14 (p.330) 两力矢量平行四边形加法，F2 平移虚线。
// ---------------------------------------------------------------------------
#let fig-19-14() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let o = (12, 23)
  let a = (46, 38)
  let b = (44, 9)
  let c = (80, 23)

  line((5, 23), (95, 23), stroke: dashy)
  line(o, a, stroke: fig-stroke, mark: (end: ">"))
  line(o, b, stroke: fig-stroke, mark: (end: ">"))
  line(o, c, stroke: fig-stroke, mark: (end: ">"))
  line(a, c, stroke: dashy)

  lab((27, 34), [$arrow(bold(F))_1$])
  lab((27, 11), [$arrow(bold(F))_2$])
  lab((47, 27), [$arrow(bold(F))$])
  lab((67, 36), [$(arrow(bold(F))_2)$])
})

// ---------------------------------------------------------------------------
// Fig. 19-15 (p.331) 线条画：两人隔门框对拉，示所施力未必是唯一的力。
// ---------------------------------------------------------------------------
#let fig-19-15() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 门框（含少量透视）
  rect((40, 6), (64, 46), stroke: fig-stroke, fill: none)
  rect((44, 10), (60, 42), stroke: fig-thin-stroke, fill: none)
  line((40, 46), (46, 50), (70, 50), (64, 46), stroke: fig-thin-stroke)
  line((40, 6), (46, 3), (70, 3), (64, 6), stroke: fig-thin-stroke)
  line((64, 46), (70, 50), stroke: fig-thin-stroke)
  line((64, 6), (70, 3), stroke: fig-thin-stroke)

  // 左人：头、身、腿、伸出的手臂
  circle((19, 38), radius: 3, stroke: fig-stroke, fill: white)
  line((19, 35), (19, 21), stroke: fig-stroke)
  line((19, 21), (14, 8), stroke: fig-stroke)
  line((19, 21), (25, 8), stroke: fig-stroke)
  line((19, 33), (30, 29), (40, 27), stroke: fig-stroke)
  line((18, 31), (28, 26), (38, 24), stroke: fig-thin-stroke)

  // 右人：头、身、腿、伸出的手臂
  circle((84, 37), radius: 3, stroke: fig-stroke, fill: white)
  line((84, 34), (84, 20), stroke: fig-stroke)
  line((84, 20), (78, 8), stroke: fig-stroke)
  line((84, 20), (90, 8), stroke: fig-stroke)
  line((84, 32), (74, 28), (64, 26), stroke: fig-stroke)
  line((85, 30), (76, 25), (66, 23), stroke: fig-thin-stroke)

  // 两人力矢量（真文字）
  line((16, 35), (7, 43), stroke: fig-stroke, mark: (end: ">"))
  lab((6, 47), [$arrow(bold(F))_2$])
  line((88, 31), (97, 31), stroke: fig-stroke, mark: (end: ">"))
  lab((91, 35), [$arrow(bold(F))_1$])
})

// ---------------------------------------------------------------------------
// Fig. 19-16 (p.332, For Problem 11) 加速度—橡皮筋条数坐标图（直线不通过原点）。
// ---------------------------------------------------------------------------
#let fig-19-16() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((14, 7), (14, 55), stroke: fig-stroke)
  line((14, 8), (92, 8), stroke: fig-stroke)

  // 纵轴刻度 0 / 25 / 50 / 75
  for (v, y) in ((25, 23), (50, 39), (75, 55)) {
    line((14, y), (16.5, y), stroke: fig-stroke)
    lab((10.5, y), [#v])
  }
  lab((8.5, 4), [0])
  lab((14, 4), [0])

  // 横轴刻度 0 / 2 / 4 / 6 / 8
  for (n, x) in ((2, 33), (4, 52), (6, 71), (8, 90)) {
    line((x, 8), (x, 10.5), stroke: fig-stroke)
    lab((x, 4), [#n])
  }

  // 直线与数据点：x=1 处截距，随后近似线性上升
  line((23.5, 8), (90, 55), stroke: fig-stroke)
  for (p) in ((33, 15.5), (52, 28.5), (71, 41.5), (90, 55)) {
    circle(p, radius: 1.3, stroke: none, fill: fig-ink)
  }

  lab((7, 31), [Acceleration (cm/sec²)], angle: 90deg)
  lab((53, 0.5), [Number of Bands])
})

// ---------------------------------------------------------------------------
// Fig. 19-17 (p.333, For Problem 21) 速度—时间折线图。
// ---------------------------------------------------------------------------
#let fig-19-17() = fig-canvas(105, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((7, 3), (101, 55), stroke: fig-stroke, fill: none)

  line((16, 6), (16, 52), stroke: fig-stroke)
  line((16, 6), (98, 6), stroke: fig-stroke)

  // 纵轴刻度 0/10/20/30/40/50
  for (v) in (10, 20, 30, 40, 50) {
    let y = 6 + v * 0.88
    line((16, y), (18.5, y), stroke: fig-stroke)
    lab((13, y), [#v])
  }
  lab((13, 3), [0])

  // 横轴刻度 0/4/8/12/16/20（每 2 秒一个小刻度）
  for t in (0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20) {
    let x = 16 + t * 4
    line((x, 6), (x, 8), stroke: fig-stroke)
  }
  for (t) in (0, 4, 8, 12, 16, 20) {
    lab((16 + t * 4, 3), [#t])
  }

  // 折线：(0,10)-(2,10)-(6,30)-(8,50)-(12,50)-(14,20)-(20,0)
  let pts = ((16, 14.8), (24, 14.8), (40, 32.4), (48, 50), (64, 50), (72, 23.6), (96, 6))
  line(..pts, stroke: fig-stroke)

  lab((9, 29), [Velocity (m/sec)], angle: 90deg)
  lab((58, -1), [Time (seconds)])
})

// ---------------------------------------------------------------------------
// Fig. 19-18 (p.333, For Problem 23) 上下两方块 m1、m2，v0 指向 m2。
// ---------------------------------------------------------------------------
#let fig-19-18() = fig-canvas(72, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (68, 38), stroke: fig-stroke, fill: none)
  rect((26, 23), (52, 33), stroke: fig-stroke, fill: none)
  rect((26, 9), (52, 19), stroke: fig-stroke, fill: none)
  lab((39, 28), [$m_1$])
  lab((39, 14), [$m_2$])
  line((7, 12), (24, 12), stroke: fig-stroke, mark: (end: ">"))
  lab((12, 17), [$arrow(bold(v))_0$])
})

// ---------------------------------------------------------------------------
// Fig. 19-19 (p.334, For Problem 30) 运河与船：两绳拉力 F1/F2 与 60°/30° 夹角。
// ---------------------------------------------------------------------------
#let fig-19-19() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((3, 3), (97, 49), stroke: fig-stroke, fill: none)
  line((8, 30), (96, 30), stroke: fig-stroke)
  line((8, 18), (96, 18), stroke: fig-stroke)
  lab((74, 24), [canal])

  // 船（尖头向右）
  line((14, 25), (28, 25), (34, 24), (34, 22), (28, 21), (14, 21), close: true,
    stroke: fig-stroke, fill: white)
  for x in (17, 20, 23, 26, 29) {
    line((x, 21.5), (x, 24.5), stroke: fig-thin-stroke)
  }

  // 两条绳与拉力
  line((34, 24), (58, 44), stroke: fig-stroke, mark: (end: ">"))
  line((34, 22), (64, 6), stroke: fig-stroke, mark: (end: ">"))
  lab((73, 46), [$F_1 = 400 "Newtons"$])
  lab((73, 6), [$F_2 = 320 "Newtons"$])

  // 夹角弧与参考水平线
  arc((34, 24), radius: 9, start: 0deg, stop: 60deg, stroke: fig-thin-stroke)
  lab((44, 29), [$60 degree$])
  line((38, 17), (54, 17), stroke: fig-thin-stroke)
  arc((34, 22), radius: 10, start: 0deg, stop: -30deg, stroke: fig-thin-stroke)
  lab((46, 15), [$30 degree$])
})
