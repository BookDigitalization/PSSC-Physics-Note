// Ch.5 插图（Fig. 5-1 … Fig. 5-8）——全部为线条图／坐标图，CeTZ 矢量重绘。
// 刻度数字、轴标、阴影边界、分段竖线位置均按 200 dpi 整页图 +
// 400–800 dpi clip 放大图逐字读取（扫描页 p.55–p.59）。
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；图中数字与字母一律为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// `cetz.draw` 导出的 rotate 是坐标变换，会遮蔽 Typst 内置 rotate；
// 这里先把内置版存成 rot，专门用于竖排（旋转 90°）轴标。
#let rot = rotate
// 浅灰阴影与虚线样式（图文件不另定颜色／线宽）。
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")

// 注：CeTZ 0.4.2 的 polygon() 是「正多边形」签名（sides: int），
// 任意多边形填充因此用 line(..points, close: true, fill: shade, stroke: none)。

// ---------------------------------------------------------------------------
// Fig. 5-1 (p.55) The x coordinate line.
// 刻度 -9 … -1、0、+1 … +9；x₃→-5、origin→0、x₁→+3、x₂→+7；右端箭头标 x。
// ---------------------------------------------------------------------------
#let fig-5-1() = fig-canvas(100, 24, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((6, 9), (95, 9), stroke: fig-stroke, mark: (end: ">"))
  content((92, 12.5), text(size: fig-font-size)[$x$])

  for v in range(-9, 10) {
    let xx = 12 + (v + 9) * 4.2
    line((xx, 9), (xx, 10.3), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((xx, 5.5), text(size: fig-font-size)[#lbl])
  }

  let pa = 12 + (-5 + 9) * 4.2
  line((pa, 20), (pa, 10.5), stroke: fig-stroke, mark: (end: ">"))
  content((pa, 22), text(size: fig-font-size)[$x_3$])

  let po = 12 + (0 + 9) * 4.2
  line((po, 20), (po, 10.5), stroke: fig-stroke, mark: (end: ">"))
  content((po, 22), text(size: fig-font-size)[origin])

  let pb = 12 + (3 + 9) * 4.2
  line((pb, 20), (pb, 10.5), stroke: fig-stroke, mark: (end: ">"))
  content((pb, 22), text(size: fig-font-size)[$x_1$])

  let pc = 12 + (7 + 9) * 4.2
  line((pc, 20), (pc, 10.5), stroke: fig-stroke, mark: (end: ">"))
  content((pc, 22), text(size: fig-font-size)[$x_2$])
})

// ---------------------------------------------------------------------------
// Fig. 5-2 (p.55) A position-time graph for motion along the x coordinate line.
// 纵轴 Position x (cm)：+2.0/+1.0/0.0/-1.0；横轴 Time (seconds)：1–6。
// 曲线 (0,+1.0)→峰(≈1.7,+2.0)→平台(+0.5)→过 0→(≈4.7,-1.0)。
// ---------------------------------------------------------------------------
#let fig-5-2() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((15, 6), (15, 52), stroke: fig-stroke, mark: (end: ">"))
  line((15, 26), (94, 26), stroke: fig-stroke, mark: (end: ">"))

  line((14.2, 46), (15, 46), stroke: fig-thin-stroke)
  content((10.5, 46), text(size: fig-font-size)[+2.0])
  line((14.2, 36), (15, 36), stroke: fig-thin-stroke)
  content((10.5, 36), text(size: fig-font-size)[+1.0])
  line((14.2, 26), (15, 26), stroke: fig-thin-stroke)
  content((10.5, 26), text(size: fig-font-size)[0.0])
  line((14.2, 16), (15, 16), stroke: fig-thin-stroke)
  content((10.5, 16), text(size: fig-font-size)[-1.0])

  for t in range(1, 7) {
    let xx = 15 + t * 12
    line((xx, 26), (xx, 24.5), stroke: fig-thin-stroke)
    content((xx, 21), text(size: fig-font-size)[#t])
  }

  content((3.5, 30), rot(90deg, text(size: fig-font-size)[Position x (cm)]))
  content((66, 40), text(size: fig-font-size)[Time (seconds)])

  // 连续折线（点足够密，视觉光滑）：(0,+1.0)→峰(≈1.5,+2.0)→平台(+0.5)→过 0→(≈4.7,-1.0)
  line(
    (15, 36), (21, 40), (27, 44), (31, 45.8), (33.5, 46),
    (36, 45.5), (38.5, 42), (40.5, 35.5), (42.5, 31.8), (44, 31),
    (48, 31), (53, 31), (57.5, 31), (59.5, 30.6), (61.5, 29.6),
    (63.5, 27.8), (65.4, 26), (67.2, 22), (69, 18.5), (71.4, 16),
    stroke: fig-stroke,
  )
})

// ---------------------------------------------------------------------------
// Fig. 5-3 (p.56) 位移正负号示意。
// 刻度 -6 … -1、0、+1 … +6；轴标 Position x (cm)。
// 四个位移箭头（两端竖短线界定区间），上方两行公式照原书逐字录入。
// ---------------------------------------------------------------------------
#let fig-5-3() = fig-canvas(100, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((8, 10), (92, 10), stroke: fig-stroke)

  for v in range(-6, 7) {
    let xx = 14 + (v + 6) * 6
    line((xx, 10), (xx, 11.2), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((xx, 6.5), text(size: fig-font-size)[#lbl])
  }

  content((50, 2.5), text(size: fig-font-size, weight: "bold")[Position x (cm)])

  // d1 = (-5)-(-3) = -2 cm，-3 → -5（向左）
  line((20, 11), (20, 17), stroke: fig-thin-stroke)
  line((32, 11), (32, 17), stroke: fig-thin-stroke)
  line((32, 15.5), (20, 15.5), stroke: fig-stroke, mark: (end: ">"))
  content((26, 22), text(size: fig-font-size)[$d_1 = (-5)-(-3)$ \ $= -2 "cm"$])

  // d2 = 0-(-2) = +2 cm，-2 → 0（向右）
  line((38, 11), (38, 17), stroke: fig-thin-stroke)
  line((50, 11), (50, 17), stroke: fig-thin-stroke)
  line((38, 15.5), (50, 15.5), stroke: fig-stroke, mark: (end: ">"))
  content((44, 22), text(size: fig-font-size)[$d_2 = 0-(-2)$ \ $= +2 "cm"$])

  // d3 = 3-1 = +2 cm，+1 → +3（向右）
  line((56, 11), (56, 17), stroke: fig-thin-stroke)
  line((68, 11), (68, 17), stroke: fig-thin-stroke)
  line((56, 15.5), (68, 15.5), stroke: fig-stroke, mark: (end: ">"))
  content((62, 22), text(size: fig-font-size)[$d_3 = 3-1$ \ $= +2 "cm"$])

  // d4 = 4-6 = -2 cm，+6 → +4（向左）
  line((74, 11), (74, 17), stroke: fig-thin-stroke)
  line((86, 11), (86, 17), stroke: fig-thin-stroke)
  line((86, 15.5), (74, 15.5), stroke: fig-stroke, mark: (end: ">"))
  content((80, 22), text(size: fig-font-size)[$d_4 = 4-6$ \ $= -2 "cm"$])
})

// ---------------------------------------------------------------------------
// Fig. 5-4 (p.57) (a)(b) 两个 velocity-time 小图。
// 共用竖排轴标 Velocity (m/sec)（照原书；与 5-6 的 cm/sec 不同，未改）。
// 纵轴 +3…0…-3，横轴 1–8，图内 Time (seconds)；(a) 水平线 +3、(b) -3。
// ---------------------------------------------------------------------------
#let fig-5-4() = fig-canvas(100, 100, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  content((3, 52), rot(90deg, text(size: fig-font-size)[Velocity (m/sec)]))

  // ---- (a) ----
  let yc-a = 76
  line((15, 58), (15, 95), stroke: fig-stroke, mark: (end: ">"))
  line((15, yc-a), (94, yc-a), stroke: fig-stroke, mark: (end: ">"))
  for v in (3, 2, 1, 0, -1, -2, -3) {
    let yy = yc-a + v * 5
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((10.5, yy), text(size: fig-font-size)[#lbl])
  }
  for t in range(1, 9) {
    let xx = 15 + t * 9
    line((xx, yc-a), (xx, yc-a + 1.5), stroke: fig-thin-stroke)
    content((xx, yc-a - 4), text(size: fig-font-size)[#t])
  }
  content((55, yc-a + 10), text(size: fig-font-size)[Time (seconds)])
  line((16, 91), (87, 91), stroke: fig-stroke)
  content((50, 55), text(size: fig-font-size)[(a)])

  // ---- (b) ----
  let yc-b = 28
  line((15, 10), (15, 47), stroke: fig-stroke, mark: (end: ">"))
  line((15, yc-b), (94, yc-b), stroke: fig-stroke, mark: (end: ">"))
  for v in (3, 2, 1, 0, -1, -2, -3) {
    let yy = yc-b + v * 5
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((10.5, yy), text(size: fig-font-size)[#lbl])
  }
  for t in range(1, 9) {
    let xx = 15 + t * 9
    line((xx, yc-b), (xx, yc-b + 1.5), stroke: fig-thin-stroke)
    content((xx, yc-b - 4), text(size: fig-font-size)[#t])
  }
  content((55, yc-b + 10), text(size: fig-font-size)[Time (seconds)])
  line((16, 13), (87, 13), stroke: fig-stroke)
  content((50, 7), text(size: fig-font-size)[(b)])
})

// ---------------------------------------------------------------------------
// Fig. 5-5 (p.57) 汽车分段匀速运动速度-时间图。
// 纵轴 Velocity (mi/hr)：0/20/40/60；横轴 Time (hours)：0.00–1.20。
// 五段 a–e：30 / 50 / 25 / 60 / 25，区间 0-.1 / .1-.4 / .4-.5 / .5-1.0 / 1.0-1.1。
// 仅 a 段（0.00–0.10）下方有浅灰阴影；4 条竖直虚线（0.40/0.50/1.00/1.10）。
// ---------------------------------------------------------------------------
#let fig-5-5() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 56), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (95, 10), stroke: fig-stroke, mark: (end: ">"))

  for v in (0, 20, 40, 60) {
    let yy = 10 + v * 0.6
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((11.5, yy), text(size: fig-font-size)[#v])
  }
  for v in (10, 30, 50) {
    let yy = 10 + v * 0.6
    line((15.6, yy), (16, yy), stroke: fig-thin-stroke)
  }

  for (idx, lbl) in ("0.00", "0.20", "0.40", "0.60", "0.80", "1.00", "1.20").enumerate() {
    let xx = 16 + idx * 13
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6), text(size: fig-font-size)[#lbl])
  }
  for tx in (0.1, 0.3, 0.5, 0.7, 0.9, 1.1) {
    let xx = 16 + tx * 65
    line((xx, 10), (xx, 10.8), stroke: fig-thin-stroke)
  }

  content((4, 32), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 2), text(size: fig-font-size)[Time (hours)])

  // a 段阴影（唯一阴影区）
  rect((16, 10), (22.5, 28), fill: shade, stroke: none)

  // 阶梯速度图线
  line((16, 28), (22.5, 28), stroke: fig-stroke)
  line((22.5, 28), (22.5, 40), stroke: fig-stroke)
  line((22.5, 40), (42, 40), stroke: fig-stroke)
  line((42, 40), (42, 25), stroke: fig-stroke)
  line((42, 25), (48.5, 25), stroke: fig-stroke)
  line((48.5, 25), (48.5, 46), stroke: fig-stroke)
  line((48.5, 46), (81, 46), stroke: fig-stroke)
  line((81, 46), (81, 25), stroke: fig-stroke)
  line((81, 25), (87.5, 25), stroke: fig-stroke)

  // c、e 段下方的竖直虚线（补成矩形）
  line((42, 25), (42, 10), stroke: dashy)
  line((48.5, 25), (48.5, 10), stroke: dashy)
  line((81, 25), (81, 10), stroke: dashy)
  line((87.5, 25), (87.5, 10), stroke: dashy)

  content((19, 30.5), text(size: fig-font-size)[$a$])
  content((32, 42.5), text(size: fig-font-size)[$b$])
  content((45, 27.5), text(size: fig-font-size)[$c$])
  content((65, 48.5), text(size: fig-font-size)[$d$])
  content((84, 27.5), text(size: fig-font-size)[$e$])
})

// ---------------------------------------------------------------------------
// Fig. 5-6 (p.58) 含正、负速度的速度-时间图。
// 纵轴 Velocity (cm/sec)：+3…0…-3；图内 Time (sec)；横轴 1–10。
// 阶梯：+2 段 t=0→2、+3 段 t=2→4（宽 2 秒，700 dpi 放大确认竖线对齐刻度 2 与 4）、
// -3 段 t=4→10，右端竖线升回 0。无阴影、无虚线。
// 注：ch05-notes.md 曾疑 +3 台阶宽约 1 秒（200 dpi 误读）；按 700 dpi 放大图照录，
//     未凭正文或常识改动图中台阶宽度。
// ---------------------------------------------------------------------------
#let fig-5-6() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 6), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 28), (95, 28), stroke: fig-stroke, mark: (end: ">"))

  for v in (3, 2, 1, 0, -1, -2, -3) {
    let yy = 28 + v * 6
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((11.5, yy), text(size: fig-font-size)[#lbl])
  }
  for t in range(1, 11) {
    let xx = 16 + t * 7.2
    line((xx, 28), (xx, 29.4), stroke: fig-thin-stroke)
    content((xx, 24), text(size: fig-font-size)[#t])
  }

  content((4, 28), rot(90deg, text(size: fig-font-size)[Velocity (cm/sec)]))
  content((70, 42), text(size: fig-font-size)[Time (sec)])

  line((16, 40), (30.4, 40), stroke: fig-stroke)   // +2, t=0→2
  line((30.4, 40), (30.4, 46), stroke: fig-stroke) // 升到 +3（对齐刻度 2）
  line((30.4, 46), (44.8, 46), stroke: fig-stroke) // +3, t=2→4
  line((44.8, 46), (44.8, 10), stroke: fig-stroke) // 降到 -3（对齐刻度 4）
  line((44.8, 10), (88, 10), stroke: fig-stroke)   // -3, t=4→10
  line((88, 10), (88, 28), stroke: fig-stroke)     // 升回 0（对齐刻度 10）
})

// ---------------------------------------------------------------------------
// Fig. 5-7 (p.59) 速度连续变化的速度-时间图。
// 纵轴 Velocity (mi/hr)：0/20/40；横轴 Elapsed Time (hours)：0.000–0.040。
// 斜升 (0.000,20)→(0.020,40) 后水平平台 40 到 0.040。
// 阴影：0.000–0.020 斜升线下方梯形；0.020 细竖线为右界；
// 0.030、0.040 处竖直虚线。
// ---------------------------------------------------------------------------
#let fig-5-7() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((15, 12), (15, 48), stroke: fig-stroke, mark: (end: ">"))
  line((15, 12), (97, 12), stroke: fig-stroke, mark: (end: ">"))

  for v in (0, 20, 40) {
    let yy = 12 + v * 0.6
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    content((10.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.000", "0.010", "0.020", "0.030", "0.040").enumerate() {
    let xx = 15 + idx * 20
    line((xx, 12), (xx, 13.4), stroke: fig-thin-stroke)
    content((xx, 8), text(size: fig-font-size)[#lbl])
  }

  content((3.5, 28), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 3.5), text(size: fig-font-size, weight: "bold")[Elapsed Time (hours)])

  // 阴影梯形（0.000–0.020，斜升线下方）
  line((15, 12), (15, 24), (55, 36), (55, 12), close: true, fill: shade, stroke: none)
  line((55, 36), (55, 12), stroke: fig-thin-stroke)

  line((15, 24), (55, 36), stroke: fig-stroke)
  line((55, 36), (95, 36), stroke: fig-stroke)

  line((75, 36), (75, 12), stroke: dashy)
  line((95, 36), (95, 12), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 5-8 (p.59) 阶梯状速度图（与 5-7 对比）。
// 纵轴 Velocity (mi/hr)：0/20/40；横轴 Time (hours)：0.000 / 0.020 / 0.040。
// 粗斜升线 (0.000,20)→(0.020,40) + 平台；其下叠加 6 级小台阶（假想车）；
// 阴影区 0.000–0.020；0.020 处细竖线为右界；无虚线。
// ---------------------------------------------------------------------------
#let fig-5-8() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((15, 12), (15, 48), stroke: fig-stroke, mark: (end: ">"))
  line((15, 12), (97, 12), stroke: fig-stroke, mark: (end: ">"))

  for v in (0, 20, 40) {
    let yy = 12 + v * 0.6
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    content((10.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.000", "0.020", "0.040").enumerate() {
    let xx = 15 + idx * 40
    line((xx, 12), (xx, 13.4), stroke: fig-thin-stroke)
    content((xx, 8), text(size: fig-font-size)[#lbl])
  }
  for tx in (0.010, 0.030) {
    let xx = 15 + tx * 2000
    line((xx, 12), (xx, 12.8), stroke: fig-thin-stroke)
  }

  content((3.5, 28), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 3.5), text(size: fig-font-size, weight: "bold")[Time (hours)])

  // 阴影区（0.000–0.020，斜升线下方）
  line((15, 12), (15, 24), (55, 36), (55, 12), close: true, fill: shade, stroke: none)
  line((55, 36), (55, 12), stroke: fig-thin-stroke)

  // 真实车的粗斜升线 + 平台
  line((15, 24), (55, 36), stroke: fig-stroke)
  line((55, 36), (95, 36), stroke: fig-stroke)

  // 假想车的 6 级小台阶（每级右端竖直跳升）
  let steps = 6
  for i in range(steps) {
    let xa = 15 + i * (40 / steps)
    let xb = 15 + (i + 1) * (40 / steps)
    let ya = 24 + i * (12 / steps)
    let yb = 24 + (i + 1) * (12 / steps)
    line((xa, ya), (xb, ya), stroke: fig-thin-stroke)
    line((xb, ya), (xb, yb), stroke: fig-thin-stroke)
  }
})
