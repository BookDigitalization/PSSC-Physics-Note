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
#let fig-5-4() = fig-canvas(100, 100, width: 72%, {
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

// ===========================================================================
// 以下为插图批次新增（5-9 … 5-44），按图号顺序。5-44 为照片，见章文件位图版。
// ===========================================================================

// ---------------------------------------------------------------------------
// Fig. 5-9 (p.60) 曲线速度-时间图；阴影为 0.020–0.080 hr 曲线下面积（正文 p.60 明确）。
// 纵轴 Velocity (mi/hr)：0/10/20/30/40；横轴 Time (hours)：0.000/0.040/0.080。
// 曲线自 (0,20) 平滑上升（凹向下）至 (0.080,40)。
// ---------------------------------------------------------------------------
#let fig-5-9() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((15, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  line((15, 10), (15, 53), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40) {
    let yy = 10 + v
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    content((11.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.000", "0.040", "0.080").enumerate() {
    let xx = 15 + idx * 40
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#lbl])
  }
  content((4, 31), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 2.5), text(size: fig-font-size)[Time (hours)])

  let curve = range(81).map(i => {
    let u = i / 80
    (15 + i, 30 + (160 * u - 180 * u * u + 80 * u * u * u) / 3 - (64 / 3) * u * (u - 0.25) * (u - 0.5) * (u - 1))
  })
  line((35, 10), (95, 10), ..curve.slice(20).rev(), close: true, fill: shade, stroke: none)
  line(..curve, stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-10 (p.60) 同 5-9，叠加 Car A / Car B 两辆假想车的三级阶梯速度线。
// ---------------------------------------------------------------------------
#let fig-5-10() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((15, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  line((15, 10), (15, 53), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40) {
    let yy = 10 + v
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    content((11.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.000", "0.040", "0.080").enumerate() {
    let xx = 15 + idx * 40
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#lbl])
  }
  content((4, 31), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 2.5), text(size: fig-font-size)[Time (hours)])

  let curve = range(81).map(i => {
    let u = i / 80
    (15 + i, 30 + (160 * u - 180 * u * u + 80 * u * u * u) / 3 - (64 / 3) * u * (u - 0.25) * (u - 0.5) * (u - 1))
  })
  line((35, 10), (95, 10), ..curve.slice(20).rev(), close: true, fill: shade, stroke: none)
  line(..curve, stroke: fig-stroke)
  for i in range(3) {
    let xa = 35 + i * 20
    let xb = xa + 20
    let ya = curve.at(20 + i * 20).at(1)
    let yb = curve.at(40 + i * 20).at(1)
    line((xa, yb), (xb, yb), stroke: fig-thin-stroke)
    line((xa, ya), (xb, ya), stroke: fig-thin-stroke)
    line((xa, ya), (xa, yb), stroke: fig-thin-stroke)
    line((xb, ya), (xb, yb), stroke: fig-thin-stroke)
  }
  content((50, 54), text(size: fig-font-size)[Car A])
  line((49, 52), (43, 45), stroke: fig-thin-stroke, mark: (end: ">"))
  content((56, 33), text(size: fig-font-size)[Car B])
  line((55, 35), (47, 40), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-11 (p.60) 同 5-10，但阶梯更细密（六级）。
// ---------------------------------------------------------------------------
#let fig-5-11() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((15, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  line((15, 10), (15, 53), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40) {
    let yy = 10 + v
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    content((11.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.000", "0.040", "0.080").enumerate() {
    let xx = 15 + idx * 40
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#lbl])
  }
  content((4, 31), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 2.5), text(size: fig-font-size)[Time (hours)])

  let curve = range(81).map(i => {
    let u = i / 80
    (15 + i, 30 + (160 * u - 180 * u * u + 80 * u * u * u) / 3 - (64 / 3) * u * (u - 0.25) * (u - 0.5) * (u - 1))
  })
  line((35, 10), (95, 10), ..curve.slice(20).rev(), close: true, fill: shade, stroke: none)
  line(..curve, stroke: fig-stroke)
  for i in range(6) {
    let xa = 35 + i * 10
    let xb = xa + 10
    let ya = curve.at(20 + i * 10).at(1)
    let yb = curve.at(30 + i * 10).at(1)
    line((xa, yb), (xb, yb), stroke: fig-thin-stroke)
    line((xa, ya), (xb, ya), stroke: fig-thin-stroke)
    line((xa, ya), (xa, yb), stroke: fig-thin-stroke)
    line((xb, ya), (xb, yb), stroke: fig-thin-stroke)
  }
  content((50, 54), text(size: fig-font-size)[Car A])
  line((49, 52), (40, 43.04), stroke: fig-thin-stroke, mark: (end: ">"))
  content((56, 33), text(size: fig-font-size)[Car B])
  line((55, 35), (40, 40), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-12 (p.61) 匀速直线 position-time：过原点，斜率 +0.60 m/sec。
// 纵轴 Position x (meters)：0/10/20/30；横轴 Time (seconds)：0/20/40/60。
// ---------------------------------------------------------------------------
#let fig-5-12() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 54), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (95, 8), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30) {
    let yy = 8 + v * 1.3
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 20, 40, 60) {
    let xx = 16 + t * 1.3
    line((xx, 8), (xx, 9.4), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#t])
  }
  content((4, 28), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((55, 1), text(size: fig-font-size)[Time (seconds)])
  line((16, 8), (88.8, 51.7), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-13 (p.62) 同速但初位置 +10 m：斜率 +0.60 m/sec。
// ---------------------------------------------------------------------------
#let fig-5-13() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 53), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (95, 8), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40) {
    let yy = 8 + v * 1.1
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 20, 40, 60) {
    let xx = 16 + t * 1.3
    line((xx, 8), (xx, 9.4), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#t])
  }
  content((4, 30), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((55, 1), text(size: fig-font-size)[Time (seconds)])
  line((16, 19), (87.5, 55.3), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-14 (p.62) 负方向匀速：直线 (0,+10)→(60,-25)。横轴刻度标在上方（照原书）。
// 纵轴 Position x (meters)：+10/0/-10/-20；横轴 Time (seconds)：0/20/40/60。
// ---------------------------------------------------------------------------
#let fig-5-14() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 6), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 34), (95, 34), stroke: fig-stroke, mark: (end: ">"))
  for v in (10, 0, -10, -20) {
    let yy = 34 + v * 1.2
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((11.5, yy), text(size: fig-font-size)[#lbl])
  }
  for t in (0, 20, 40, 60) {
    let xx = 16 + t * 1.3
    line((xx, 34), (xx, 35.4), stroke: fig-thin-stroke)
    content((xx, 38), text(size: fig-font-size)[#t])
  }
  content((4, 30), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((55, 43), text(size: fig-font-size)[Time (seconds)])
  line((16, 46), (94, 4), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-15 (p.62) A、B 两物体 position-time 图，t=40 s 处 A 追上 B（x=20 m）。
// 纵轴 Position x (meters)：0/5/10/15/20/25；横轴 Time (seconds)：0…50。
// 虚线：t=10 竖线，x=5、x=12.5 两条水平线（照原书）。
// ---------------------------------------------------------------------------
#let fig-5-15() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (94, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 5, 10, 15, 20, 25) {
    let yy = 10 + v * 1.5
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 10, 20, 30, 40, 50) {
    let xx = 16 + t * 1.5
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 30), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((55, 2), text(size: fig-font-size)[Time (seconds)])

  line((31, 10), (31, 28.75), stroke: dashy)
  line((16, 17.5), (31, 17.5), stroke: dashy)
  line((16, 28.75), (31, 28.75), stroke: dashy)
  line((16, 10), (91, 47.5), stroke: fig-stroke)
  line((16, 25), (91, 43.75), stroke: fig-stroke)

  content((53, 36), text(size: fig-font-size)[B])
  line((50, 35), (41, 33), stroke: fig-thin-stroke, mark: (end: ">"))
  content((52, 22), text(size: fig-font-size)[A])
  line((49, 23), (41, 26), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-16 (p.63) 斜率越大图越陡：实线 2.5 m/sec、虚线 5.0 m/sec，均自 (0,10) 出发。
// 纵轴 Position x (meters)：10/20/30；横轴 Time (seconds)：0…5.0。
// 右侧双箭头标注 20 meters（虚线增量）与 10 meters（实线增量）；底部 4.0 sec elapsed。
// ---------------------------------------------------------------------------
#let fig-5-16() = fig-canvas(100, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 63), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (88, 8), stroke: fig-stroke, mark: (end: ">"))
  for v in (10, 20, 30) {
    let yy = 8 + v * 1.7
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 1, 2, 3, 4, 5) {
    let xx = 16 + t * 11
    line((xx, 8), (xx, 9.4), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#if t == 0 [0] else [#t.0]])
  }
  content((4, 32), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((52, 1), text(size: fig-font-size)[Time (seconds)])

  // 实线 2.5 m/sec：(0,10)→(4.0,20)；虚线 5.0 m/sec：(0,10)→(4.0,30)
  line((16, 25), (60, 42), stroke: fig-stroke)
  line((16, 25), (60, 59), stroke: dashy)
  content((36, 38.5), angle: 21.1deg, text(size: fig-font-size)[2.5 m/sec])
  content((38, 51.5), angle: 37.7deg, text(size: fig-font-size)[5.0 m/sec])

  // 水平虚线（10 与 30 m 处）自 t = 4.0 向右
  line((60, 25), (80, 25), stroke: dashy)
  line((60, 59), (80, 59), stroke: dashy)
  // 4.0 sec elapsed
  line((16, 25), (28, 25), stroke: fig-thin-stroke, mark: (start: ">"))
  line((50, 25), (60, 25), stroke: fig-thin-stroke, mark: (end: ">"))
  content((39, 25), text(size: fig-font-size)[4.0 sec elapsed])
  // 10 meters
  line((60, 25), (60, 42), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content((63, 33.5), angle: 90deg, text(size: fig-font-size)[10 meters])
  // 20 meters
  line((74, 25), (74, 31), stroke: fig-thin-stroke, mark: (start: ">"))
  line((74, 53), (74, 59), stroke: fig-thin-stroke, mark: (end: ">"))
  content((74, 42), angle: 90deg, text(size: fig-font-size)[20 meters])
})

// ---------------------------------------------------------------------------
// Fig. 5-17 (p.64) 斜率 = (x2-x1)/(t2-t1)：直线上两点 A、B 及直角三角形虚线。
// ---------------------------------------------------------------------------
#let fig-5-17() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 48), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (92, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 30), rot(90deg, text(size: fig-font-size)[Position x]))
  content((62, 2), text(size: fig-font-size)[Time (t)])

  line((20, 17), (86, 50), stroke: fig-stroke)
  line((16, 26), (38, 26), stroke: dashy)
  line((16, 42), (70, 42), stroke: dashy)
  line((38, 10), (38, 26), stroke: dashy)
  line((70, 10), (70, 42), stroke: dashy)
  line((38, 20), (70, 20), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content((54, 17), text(size: fig-font-size)[$t_2 - t_1$])
  line((78, 26), (78, 42), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content((84, 35), text(size: fig-font-size)[$x_2 - x_1$])

  content((9, 26), text(size: fig-font-size)[$x_1$])
  content((9, 42), text(size: fig-font-size)[$x_2$])
  content((38, 7.5), text(size: fig-font-size)[$t_1$])
  content((70, 7.5), text(size: fig-font-size)[$t_2$])
  content((33, 28), text(size: fig-font-size)[A])
  content((68, 44), text(size: fig-font-size)[B])
})

// ---------------------------------------------------------------------------
// Fig. 5-18 (p.64) 同一直线上两组相似三角形（A-C-B 与 A'-C'-B'），斜率处处相同。
// ---------------------------------------------------------------------------
#let fig-5-18() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 48), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (92, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 30), rot(90deg, text(size: fig-font-size)[Position x]))
  content((62, 2), text(size: fig-font-size)[Time (t)])

  line((20, 16), (90, 48), stroke: fig-stroke)
  line((34, 22), (72, 22), stroke: dashy)
  line((72, 22), (72, 40), stroke: dashy)
  line((48, 29), (62, 29), stroke: dashy)
  line((62, 29), (62, 36), stroke: dashy)

  for (p, lbl) in (((34, 22), [A]), ((72, 22), [C]), ((72, 40), [B]), ((48, 29), [$A'$]), ((62, 29), [$C'$]), ((62, 36), [$B'$])) {
    content((p.at(0) - 1, p.at(1) + 2), text(size: fig-font-size)[#lbl])
  }
})

// ---------------------------------------------------------------------------
// Fig. 5-19 (p.65) 两幅并排：斜率都是 5.0 m/sec，但横轴比例不同故外观陡缓不同。
// ---------------------------------------------------------------------------
#let fig-5-19() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // (a) 左图：横轴 0…3.0 s
  line((12, 10), (12, 52), stroke: fig-stroke, mark: (end: ">"))
  line((12, 10), (60, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (5, 10, 15, 20) {
    let yy = 10 + v * 2
    line((11.2, yy), (12, yy), stroke: fig-thin-stroke)
    content((8.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 1, 2, 3) {
    let xx = 12 + t * 15
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#if t == 0 [0] else [#t.0]])
  }
  content((3, 31), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((34, 2), text(size: fig-font-size)[Time (seconds)])
  line((12, 20), (58, 50), stroke: fig-stroke)
  for (t, v) in ((1, 10), (2, 15), (3, 20)) {
    let xx = 12 + t * 15
    let yy = 10 + v * 2
    line((12, yy), (xx, yy), stroke: dashy)
    line((xx, 10), (xx, yy), stroke: dashy)
  }
  content((27, 54), text(size: fig-font-size)[Slope = 5.0 m/sec])

  // (b) 右图：横轴压缩到 0…3.0 s（更陡）
  line((76, 10), (76, 52), stroke: fig-stroke, mark: (end: ">"))
  line((76, 10), (98, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (5, 10, 15, 20) {
    let yy = 10 + v * 2
    line((75.2, yy), (76, yy), stroke: fig-thin-stroke)
    content((72.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 3) {
    let xx = 76 + t * 6
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#if t == 0 [0] else [3.0]])
  }
  content((67, 31), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  line((76, 20), (94, 50), stroke: fig-stroke)
  for (t, v) in ((1, 10), (2, 15), (3, 20)) {
    let xx = 76 + t * 6
    let yy = 10 + v * 2
    line((76, yy), (xx, yy), stroke: dashy)
    line((xx, 10), (xx, yy), stroke: dashy)
  }
  content((86, 2), text(size: fig-font-size)[Time (seconds)])
  content((86, 54), text(size: fig-font-size)[Slope = 5.0 m/sec])
})

// ---------------------------------------------------------------------------
// Fig. 5-20 (p.65) 一次完整行车：0–0.20 hr 匀速前进至 6 mi，0.20–0.50 hr 停止，
// 0.50–0.80 hr 匀速返回原点。纵轴 Position x (miles)：0/2/4/6/8。
// ---------------------------------------------------------------------------
#let fig-5-20() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 46), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (96, 8), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 2, 4, 6, 8) {
    let yy = 8 + v * 4
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.00", "0.20", "0.40", "0.60", "0.80").enumerate() {
    let xx = 16 + idx * 20
    line((xx, 8), (xx, 9.4), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#lbl])
  }
  content((4, 27), rot(90deg, text(size: fig-font-size)[Position x (miles)]))
  content((55, 1), text(size: fig-font-size)[Time (hours)])

  line((16, 8), (36, 32), (66, 32), (96, 8), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-21 (p.66) 由 5-20 导出的速度-时间图：0–0.20 hr 为 +30 mi/hr，
// 0.20–0.50 hr 为 0，0.50–0.80 hr 为 -20 mi/hr。纵轴 -20/0/20/40；横轴 0.20/0.40/0.60。
// ---------------------------------------------------------------------------
#let fig-5-21() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 52), stroke: fig-stroke, mark: (end: ">"))
  line((16, 28), (96, 28), stroke: fig-stroke, mark: (end: ">"))
  for v in (40, 20, 0, -20) {
    let yy = 28 + v * 0.7
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.20", "0.40", "0.60").enumerate() {
    let xx = 36 + idx * 20
    line((xx, 28), (xx, 29.4), stroke: fig-thin-stroke)
    content((xx, 24.5), text(size: fig-font-size)[#lbl])
  }
  content((4, 30), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((62, 33), text(size: fig-font-size)[Time (hours)])

  line((16, 49), (36, 49), (36, 28), (66, 28), (66, 14), (96, 14), (96, 28), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-22 (p.67，通栏) 连续变化速度的 position-time 图，S 形曲线；
// 虚线矩形框标出 t=50 s 附近放大区，圈出切点。纵轴 0…50 m，横轴 0…100 s。
// ---------------------------------------------------------------------------
#let fig-5-22() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 55), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40, 50) {
    let yy = 10 + v * 0.9
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 20, 40, 60, 80, 100) {
    let xx = 16 + t * 0.8
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 33), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((60, 2), text(size: fig-font-size)[Time (seconds)])

  catmull((16.0, 16.1), (24.0, 16.3), (32.0, 18.1), (37.6, 21.2), (42.4, 25.8), (46.4, 31.6), (49.6, 37.0), (52.0, 40.4), (56.0, 44.6), (60.0, 45.8), (68.0, 46.6), (76.0, 47.4), (80.0, 48.2), (84.0, 50.5), (88.3, 54.6), tension: 0.5, stroke: fig-stroke)
  line((52, 38.8), (60, 38.8), (60, 46), (52, 46), close: true, stroke: dashy)
  circle((56.0, 44.6), radius: 0.9, stroke: fig-stroke, fill: white)
})

// ---------------------------------------------------------------------------
// Fig. 5-23 (p.67，通栏) 虚线框区域放大十倍：横轴 45–55 s（每 2 s），
// 纵轴 33.0–40.0 m（每 1.0 m），曲线凹向下，圈出 t=50 s 的点。
// ---------------------------------------------------------------------------
#let fig-5-23() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 56), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in range(33, 41) {
    let yy = 10 + (v - 33) * 5.75
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#(str(v) + ".0")])
  }
  for t in (45, 47, 49, 51, 53, 55) {
    let xx = 16 + (t - 45) * 8
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 34), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((60, 2), text(size: fig-font-size)[Time (seconds)])

  catmull((16.0, 10.0), (27.2, 22.7), (39.2, 34.2), (48.0, 39.0), (56.8, 41.6), (64.0, 44.4), (80.0, 47.8), (96.0, 49.4), tension: 0.5, stroke: fig-stroke)
  circle((56.8, 41.6), radius: 0.9, stroke: fig-stroke, fill: white)
})

// ---------------------------------------------------------------------------
// Fig. 5-24 (p.68，通栏) 放大一百倍：横轴 49.5–50.5 s，纵轴 38.2–38.7 m。
// 近乎直线的一段曲线，取点 1（t=49.86, x=38.42）与点 2（t=50.16, x=38.58），
// 虚线直角三角形标出 Δt 与 Δx。
// ---------------------------------------------------------------------------
#let fig-5-24() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 55), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (38.2, 38.3, 38.4, 38.5, 38.6, 38.7) {
    let yy = 10 + (v - 38.2) * 72
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#(str(v))])
  }
  for t in (49.5, 50.0, 50.5) {
    let xx = 16 + (t - 49.5) * 80
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#(str(t))])
  }
  content((4, 33), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((60, 2), text(size: fig-font-size)[Time (seconds)])

  let curve = range(81).map(i => {
    let u = i / 80
    (16 + i, 10 + 50.4 * u - 14.4 * u * u)
  })
  line(..curve, stroke: fig-stroke)
  let p1 = curve.at(29)
  let p2 = curve.at(53)
  let slope = (p2.at(1) - p1.at(1)) / (p2.at(0) - p1.at(0))
  line((32, p1.at(1) + (32 - p1.at(0)) * slope), (82, p1.at(1) + (82 - p1.at(0)) * slope), stroke: dashy)
  circle(p1, radius: 0.9, stroke: fig-stroke, fill: white)
  circle(p2, radius: 0.9, stroke: fig-stroke, fill: white)
  circle(curve.at(40), radius: 0.8, stroke: fig-stroke, fill: white)
  line((p1.at(0), p1.at(1)), (p2.at(0), p1.at(1)), stroke: fig-thin-stroke)
  line((p2.at(0), p1.at(1)), (p2.at(0), p2.at(1)), stroke: fig-thin-stroke)
  content((p1.at(0) - 8, p1.at(1) + 8), text(size: fig-font-size)[Point 1])
  line((p1.at(0) - 5, p1.at(1) + 6), (p1.at(0) - 1, p1.at(1) + 1.5), stroke: fig-thin-stroke, mark: (end: ">"))
  content((p2.at(0) - 6, p2.at(1) + 9), text(size: fig-font-size)[Point 2])
  line((p2.at(0) - 3, p2.at(1) + 7), (p2.at(0) - 0.5, p2.at(1) + 1.5), stroke: fig-thin-stroke, mark: (end: ">"))
  content((56, 24), text(size: fig-font-size)[$Delta t$])
  content((70, 31), text(size: fig-font-size)[$Delta x$])
})

// ---------------------------------------------------------------------------
// Fig. 5-25 (p.69，通栏) 同 5-22 的 S 形曲线，在 t=50 s 处作切线；
// 切线上取点 1（t≈10, x≈16）与点 2（t≈70, x=50），虚线读出 Δt=60 s、Δx=32 m。
// ---------------------------------------------------------------------------
#let fig-5-25() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 55), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40, 50) {
    let yy = 10 + v * 0.9
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 20, 40, 60, 80, 100) {
    let xx = 16 + t * 0.8
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 33), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((60, 2), text(size: fig-font-size)[Time (seconds)])

  catmull((16.0, 16.1), (24.0, 16.3), (32.0, 18.1), (37.6, 21.2), (42.4, 25.8), (46.4, 31.6), (49.6, 37.0), (52.0, 40.4), (56.0, 44.6), (60.0, 45.8), (68.0, 46.6), (76.0, 47.4), (80.0, 48.2), (84.0, 50.5), (88.3, 54.6), tension: 0.5, stroke: fig-stroke)
  line((24, 24.4), (72, 55), stroke: fig-stroke)
  line((16, 24.4), (24, 24.4), stroke: dashy)
  line((24, 10), (24, 24.4), stroke: dashy)
  line((16, 55), (72, 55), stroke: dashy)
  line((72, 10), (72, 55), stroke: dashy)
  circle((24, 24.4), radius: 0.9, stroke: fig-stroke, fill: white)
  circle((72, 55), radius: 0.9, stroke: fig-stroke, fill: white)
  line((56, 10), (56, 44.6), stroke: dashy)
  content((22, 33), text(size: fig-font-size)[Point 1])
  line((22.5, 31), (23.4, 25.6), stroke: fig-thin-stroke, mark: (end: ">"))
  content((83, 55), text(size: fig-font-size)[Point 2])
  line((77.5, 55), (73.2, 55), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-26 (p.70，通栏) 一百倍放大：曲线与切线在切点附近几乎重合。
// ---------------------------------------------------------------------------
#let fig-5-26() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 55), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (38.2, 38.3, 38.4, 38.5, 38.6, 38.7) {
    let yy = 10 + (v - 38.2) * 72
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#(str(v))])
  }
  for t in ("49.5", "50.0", "50.5") {
    let xx = 16 + (float(t) - 49.5) * 80
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 33), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((60, 2), text(size: fig-font-size)[Time (seconds)])

  let curve = range(81).map(i => {
    let u = i / 80
    (16 + i, 10 + 50.4 * u - 14.4 * u * u)
  })
  line(..curve, stroke: fig-stroke)
  line((16, 13.6), (96, 49.6), stroke: fig-stroke)
  circle(curve.at(40), radius: 0.9, stroke: fig-stroke, fill: white)
  content((64, 50), text(size: fig-font-size)[Tangent])
  line((70, 49), (80, 43.8), stroke: fig-thin-stroke, mark: (end: ">"))
  content((71, 24), text(size: fig-font-size)[Point of tangency])
  line((62, 26), (57, 30.4), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-27 (p.70) 平均速度是端点连线（弦）的斜率：曲线上两点间的弦，
// 虚线标出 Δx 与 Δt。纵轴 Position x (meters)：0/10/20/30；横轴 Time (seconds)：0/20/40。
// ---------------------------------------------------------------------------
#let fig-5-27() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (95, 8), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30) {
    let yy = 8 + v * 1.3
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 20, 40) {
    let xx = 16 + t * 1.9
    line((xx, 8), (xx, 9.4), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#t])
  }
  content((4, 29), rot(90deg, text(size: fig-font-size)[Position x (meters)]))
  content((58, 1), text(size: fig-font-size)[Time (seconds)])

  // 读数自 p.70 放大图：t 轴 0/20/40，x 轴 0/10/20/30；两标记点在 (10 s, 15 m) 与 (30 s, 约 35 m)
  let P(t, m) = (16 + t * 1.9, 8 + m * 1.3)
  let pts = ((0, 8), (4, 8), (7, 10.2), (10, 15), (13, 22), (16, 27.8), (20, 32), (24, 33.4), (28, 34.4), (30, 35), (34, 35.5), (38, 37.8), (41, 40))
  // Catmull-Rom 平滑采样
  let smooth = ()
  for i in range(pts.len() - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, pts.len() - 1))
    for k in range(8) {
      let u = k / 8
      let c(a, b, c_, d) = 0.5 * ((2 * b) + (-a + c_) * u + (2 * a - 5 * b + 4 * c_ - d) * u * u + (-a + 3 * b - 3 * c_ + d) * u * u * u)
      smooth.push(P(c(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), c(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  smooth.push(P(..pts.last()))
  line(..smooth, stroke: fig-stroke)
  line(P(10, 15), P(30, 35), stroke: fig-thin-stroke)
  // 虚线：水平（x=15 m、x≈35 m）、竖直（t=10 s、t=30 s 连到时间轴）
  line(P(2.4, 15), P(10, 15), stroke: dashy)
  line(P(2.4, 35), P(30, 35), stroke: dashy)
  line(P(10, 15), P(10, 3.6), stroke: dashy)
  line(P(30, 35), P(30, 3.6), stroke: dashy)
  circle(P(10, 15), radius: 0.9, stroke: fig-stroke, fill: white)
  circle(P(30, 35), radius: 0.9, stroke: fig-stroke, fill: white)
  // Δx 箭头（向上）与 Δt 箭头（向右）
  line(P(5.5, 15), P(5.5, 21.5), stroke: fig-thin-stroke)
  line(P(5.5, 29.5), P(5.5, 35), stroke: fig-thin-stroke, mark: (end: ">"))
  content(P(5.5, 25.5), text(size: fig-font-size)[$Delta x$])
  line(P(10, 9.6), P(17, 9.6), stroke: fig-thin-stroke)
  line(P(22, 9.6), P(30, 9.6), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(10, 8.4), P(10, 10.8), stroke: fig-thin-stroke)
  content(P(19.5, 9.6), text(size: fig-font-size)[$Delta t$])
})

// ---------------------------------------------------------------------------
// Fig. 5-28 (p.71) 从静止匀加速：直线 (0,0)→(10 s,50 mi/hr)，虚线标末点。
// ---------------------------------------------------------------------------
#let fig-5-28() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 52), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (95, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40, 50) {
    let yy = 10 + v * 0.8
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 2, 4, 6, 8, 10) {
    let xx = 16 + t * 7.6
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 31), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((60, 2), text(size: fig-font-size)[Time (seconds)])

  line((16, 10), (92, 50), stroke: fig-stroke)
  line((16, 50), (92, 50), stroke: dashy)
  line((92, 10), (92, 50), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 5-29 (p.71) 汽车在 t=0 已有 10 mi/hr，30 s 后达 55 mi/hr。
// ---------------------------------------------------------------------------
#let fig-5-29() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 52), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40, 50) {
    let yy = 10 + v * 0.8
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 10, 20, 30, 40) {
    let xx = 16 + t * 2
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 31), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((62, 2), text(size: fig-font-size)[Time (seconds)])

  line((16, 18), (76, 54), stroke: fig-stroke)
  line((16, 54), (76, 54), stroke: dashy)
  line((76, 10), (76, 54), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 5-30 (p.71) 减速：初速 40 mi/hr，约 67 s 过零后继续为负。
// ---------------------------------------------------------------------------
#let fig-5-30() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 32), (16, 54), stroke: fig-stroke, mark: (end: ">"))
  line((16, 32), (95, 32), stroke: fig-stroke, mark: (end: ">"))
  for v in (-20, -10, 0, 10, 20, 30, 40, 50) {
    let yy = 32 + v * 0.55
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 10, 20, 30, 40, 50, 60) {
    let xx = 16 + t
    line((xx, 32), (xx, 33.4), stroke: fig-thin-stroke)
    content((xx, 28.5), text(size: fig-font-size)[#t])
  }
  content((4, 44), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((62, 24), text(size: fig-font-size)[Time (seconds)])

  line((16, 54), (94, 28.26), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-31 (p.72) (a)(b) 上下两幅：速度曲线上取两点作切线，Δt=20 s、Δv=30 m/sec。
// (a) 切点处切线正斜率（加速）；(b) 负斜率（减速）。
// ---------------------------------------------------------------------------
#let fig-5-31() = fig-canvas(100, 94, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let ox = 16
  let sx = 1.6
  let sy = 0.55
  let axes(oy, label-y) = {
    line((ox, oy - 2), (ox, oy + 37), stroke: fig-stroke, mark: (end: ">"))
    line((ox, oy), (ox + 44 * sx, oy), stroke: fig-stroke, mark: (end: ">"))
    for v in (0, 10, 20, 30, 40, 50) {
      let yy = oy + v * sy
      line((ox - 0.8, yy), (ox, yy), stroke: fig-thin-stroke)
      content((ox - 3.5, yy), text(size: fig-font-size)[#v])
    }
    for t in (0, 10, 20, 30, 40) {
      let xx = ox + t * sx
      line((xx, oy), (xx, oy + 1.4), stroke: fig-thin-stroke)
      content((xx, oy - 3.5), text(size: fig-font-size)[#t])
    }
    content((4, oy + 17), rot(90deg, text(size: fig-font-size)[Velocity (m/sec)]))
    content((ox + 20 * sx, oy - 8), text(size: fig-font-size)[Time (seconds)])
  }
  let pt(oy, t, v) = (ox + t * sx, oy + v * sy)

  // (a) 正加速度
  let ay = 56
  axes(ay, true)
  line(pt(ay, 4.5, 10.7), pt(ay, 35.3, 58), stroke: fig-thin-stroke)
  catmull(pt(ay, 11.9, 12.6), pt(ay, 13.3, 18.7), pt(ay, 15, 24.5), pt(ay, 17.6, 27.5), pt(ay, 19.3, 32.9), pt(ay, 20.5, 34.7), pt(ay, 24, 34.9), pt(ay, 28, 38.8), pt(ay, 31.1, 43.4), pt(ay, 32.5, 47.3), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.4pt))
  line(pt(ay, 10, 20), pt(ay, 10, 69), stroke: dashy)
  line(pt(ay, 30, 50), pt(ay, 30, 69), stroke: dashy)
  line(pt(ay, 10, 20), pt(ay, 38.5, 20), stroke: dashy)
  line(pt(ay, 30, 50), pt(ay, 38.5, 50), stroke: dashy)
  circle(pt(ay, 10, 20), radius: 0.7, stroke: fig-stroke, fill: white)
  circle(pt(ay, 30, 50), radius: 0.7, stroke: fig-stroke, fill: white)
  content(pt(ay, 7.5, 24), text(size: fig-font-size)[1])
  content(pt(ay, 31.5, 54), text(size: fig-font-size)[2])
  // Δt = 20 sec
  line(pt(ay, 10, 62), pt(ay, 15, 62), stroke: fig-thin-stroke)
  content(pt(ay, 20, 62), text(size: fig-font-size)[$Delta t$ = 20 sec])
  line(pt(ay, 25, 62), pt(ay, 30, 62), stroke: fig-thin-stroke, mark: (end: ">"))
  // Δv = 30 m/sec
  line(pt(ay, 35.2, 20), pt(ay, 35.2, 28), stroke: fig-thin-stroke)
  line(pt(ay, 35.2, 43), pt(ay, 35.2, 50), stroke: fig-thin-stroke, mark: (end: ">"))
  content(pt(ay, 35.2, 35.5), text(size: fig-font-size)[$Delta v$ = 30 m/sec])
  content((ox - 11, ay + 37), text(size: fig-font-size)[(a)])

  // (b) 负加速度
  let by = 9
  axes(by, true)
  line(pt(by, 17.9, 53), pt(by, 41.8, 17.3), stroke: fig-thin-stroke)
  catmull(pt(by, 17.1, 47.8), pt(by, 17.7, 44.4), pt(by, 19.3, 39.6), pt(by, 21.8, 36.7), pt(by, 25, 35.4), pt(by, 28.5, 35.1), pt(by, 30.4, 32.5), pt(by, 31.6, 28.5), pt(by, 33, 25.7), pt(by, 35, 23.8), pt(by, 36.6, 20.5), pt(by, 37.8, 15.1), pt(by, 38, 12.2), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.4pt))
  line(pt(by, 20, 50), pt(by, 20, 63), stroke: dashy)
  line(pt(by, 40, 20), pt(by, 40, 63), stroke: dashy)
  line(pt(by, 10, 50), pt(by, 20, 50), stroke: dashy)
  line(pt(by, 10, 20), pt(by, 40, 20), stroke: dashy)
  // Δt = 20 sec
  line(pt(by, 20, 56), pt(by, 23, 56), stroke: fig-thin-stroke)
  content(pt(by, 29.5, 56), text(size: fig-font-size)[$Delta t$ = 20 sec])
  line(pt(by, 36, 56), pt(by, 40, 56), stroke: fig-thin-stroke, mark: (end: ">"))
  // Δv = -30 m/sec
  line(pt(by, 12, 50), pt(by, 12, 38), stroke: fig-thin-stroke)
  line(pt(by, 12, 31), pt(by, 12, 20), stroke: fig-thin-stroke, mark: (end: ">"))
  content(pt(by, 12.5, 34.5), text(size: fig-font-size)[$Delta v$ = #sym.minus 30 m/sec])
  content((ox - 11, by + 37), text(size: fig-font-size)[(b)])
})

// ---------------------------------------------------------------------------
// Fig. 5-32 (p.73) 匀加速 v-t 图：梯形阴影为位移，右侧标 v_f - v_i，底部标 t。
// ---------------------------------------------------------------------------
#let fig-5-32() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (94, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 30), rot(90deg, text(size: fig-font-size)[Velocity]))
  content((62, 2), text(size: fig-font-size)[Time (t)])

  line((20, 18), (85, 48), stroke: fig-stroke)
  line((38, 10), (70, 10), (70, 42), (38, 26), close: true, fill: shade, stroke: none)
  line((16, 26), (38, 26), stroke: dashy)
  line((16, 42), (70, 42), stroke: dashy)
  line((38, 10), (38, 26), stroke: dashy)
  line((70, 10), (70, 42), stroke: dashy)
  line((38, 19), (70, 19), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content((54, 16), text(size: fig-font-size)[t])
  line((79, 26), (79, 42), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content((82, 35), text(size: fig-font-size)[$v_f - v_i$])
  content((10, 26), text(size: fig-font-size)[$v_i$])
  content((10, 42), text(size: fig-font-size)[$v_f$])
  content((38, 7.5), text(size: fig-font-size)[$t_i$])
  content((70, 7.5), text(size: fig-font-size)[$t_f$])
})

// ---------------------------------------------------------------------------
// Fig. 5-33 (p.74) v-t 图两种用途：t_i 到 t_f 曲线下面积为位移；t 处切线斜率为瞬时加速度。
// 曲线先缓升、过峰、下谷后直线上升；虚线标 v1/v2 与 t1/t/t2；阴影在 ti 到 tf 之间。
// ---------------------------------------------------------------------------
#let fig-5-33() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 30), rot(90deg, text(size: fig-font-size)[Velocity]))
  content((60, 2), text(size: fig-font-size)[Time])
  content((12.5, 10), text(size: fig-font-size)[0])

  // 阴影：t_i 到 t_f 之间曲线下面积
  merge-path(fill: shade, stroke: none, {
    line((62.2, 10.0), (62.2, 22.5))
    catmull((62.2, 22.5), (67.0, 23.0), (71.5, 25.3), (77.0, 29.8), tension: 0.5)
    line((77.0, 29.8), (77.0, 10.0))
  })
  catmull((16.8, 14.8), (25.3, 17.1), (31.0, 21.7), (36.7, 29.5), (40.3, 31.1), (44.2, 31.3), (50.5, 27.6), (58.0, 23.6), (62.5, 22.5), (67.0, 23.0), (71.5, 25.3), (77.0, 29.8), (85.0, 38.0), (91.8, 44.5), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.4pt))
  line((25.3, 21.1), (55.0, 44.1), stroke: fig-thin-stroke)
  line((16, 21.1), (25.3, 21.1), stroke: dashy)
  line((16, 44.1), (55.0, 44.1), stroke: dashy)
  line((25.3, 21.1), (25.3, 10.0), stroke: dashy)
  line((36.7, 29.5), (36.7, 10.0), stroke: dashy)
  line((55.0, 44.1), (55.0, 10.0), stroke: dashy)
  content((12.5, 21.1), text(size: fig-font-size)[$v_1$])
  content((12.5, 44.1), text(size: fig-font-size)[$v_2$])
  for (x, lbl) in ((25.3, [$t_1$]), (36.7, [t]), (55.0, [$t_2$]), (62.2, [$t_i$]), (77.0, [$t_f$])) {
    content((x, 7), text(size: fig-font-size)[#lbl])
  }
})

// ---------------------------------------------------------------------------
// Fig. 5-34 (p.75) position-time 曲线：端点连线（弦）的斜率即速度 v=(x2-x1)/(t2-t1)。
// ---------------------------------------------------------------------------
#let fig-5-34() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (96, 8), stroke: fig-stroke, mark: (end: ">"))
  content((4, 27), rot(90deg, text(size: fig-font-size)[Position x]))
  content((60, 1), text(size: fig-font-size)[Time])

  catmull((18.7, 14.3), (22.7, 23.3), (29.1, 29.1), (35.5, 31.4), (41.1, 31.8), (46.7, 29.1), (52.3, 26.9), (59.5, 27.4), (67.5, 29.6), (73.9, 34.1), (79.5, 41.3), (83.5, 44.9), (87.5, 46.2), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.4pt))
  line((52.3, 20.1), (85.9, 39.0), stroke: fig-thin-stroke)
  line((16, 20.1), (52.3, 20.1), stroke: dashy)
  line((16, 39.0), (85.9, 39.0), stroke: dashy)
  line((52.3, 20.1), (52.3, 8.0), stroke: dashy)
  line((85.9, 39.0), (85.9, 8.0), stroke: dashy)
  content((10, 20.1), text(size: fig-font-size)[$x_1$])
  content((10, 39.0), text(size: fig-font-size)[$x_2$])
  content((52.3, 4.5), text(size: fig-font-size)[$t_1$])
  content((85.9, 4.5), text(size: fig-font-size)[$t_2$])
})

// ---------------------------------------------------------------------------
// Fig. 5-35 (p.76, For Problem 5) (a)(b)(c) 三幅速度-时间小图，轴上只有 +/0/- 与 tf。
// (a) 速度由正穿零变负；(b) 三角脉冲（正）；(c) V 形速度（恒正）。
// ---------------------------------------------------------------------------
#let fig-5-35() = fig-canvas(100, 38, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let y0 = 19
  let panel(ox, tag, body) = {
    line((ox, y0 - 14.5), (ox, y0 + 14.5), stroke: fig-stroke)
    line((ox, y0), (ox + 20, y0), stroke: fig-stroke)
    line((ox + 14.25, y0 - 1), (ox + 14.25, y0 + 1.5), stroke: fig-stroke)
    content((ox + 2.5, y0 + 15), text(size: fig-font-size)[+])
    content((ox - 1.5, y0 - 15), text(size: fig-font-size)[#sym.minus])
    content((ox - 2.5, y0), text(size: fig-font-size)[0])
    content((ox + 14.25, y0 - 3.5), text(size: fig-font-size)[$t_f$])
    content((ox + 17.5, y0 + 2.5), text(size: fig-font-size)[Time])
    content((ox - 5, y0), rot(90deg, text(size: fig-font-size)[Velocity]))
    content((ox - 5, y0 + 15), text(size: fig-font-size)[#tag])
    body
  }
  panel(14, "(a)", line((14, y0 + 7), (14 + 14.25, y0 - 7.2), stroke: fig-stroke))
  panel(46, "(b)", line((46, y0), (46 + 7, y0 + 7), (46 + 14.25, y0), stroke: fig-stroke))
  panel(78, "(c)", line((78, y0 + 7), (78 + 7, y0), (78 + 14.25, y0 + 7), stroke: fig-stroke))
})

// ---------------------------------------------------------------------------
// Fig. 5-36 (p.76, For Problem 7) 网格纸上的速度曲线，趋向 70 mi/hr。
// 纵轴 Velocity (mi/hr)：0…80（每 10）；横轴 Time (hours)：0.00…0.18（每 0.02）。
// ---------------------------------------------------------------------------
#let fig-5-36() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80) {
    let yy = 10 + v * 0.5
    line((16, yy), (95, yy), stroke: fig-thin-stroke)
    content((13, yy), text(size: fig-font-size)[#v])
  }
  for (idx, t) in (0.00, 0.02, 0.04, 0.06, 0.08, 0.10, 0.12, 0.14, 0.16, 0.18).enumerate() {
    let xx = 16 + idx * 8.8
    line((xx, 10), (xx, 50), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#(str(t))])
  }
  line((16, 10), (16, 52), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 30), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((58, 2), text(size: fig-font-size)[Time (hours)])

  let curve = range(46).map(i => {
    let u = i / 45
    (16 + 44 * u, 10 + 34.5 * (2 * u - u * u))
  })
  line(..curve, (95, 44.5), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-37 (p.76, For Problem 8) car A 从静止加速至 60 mi/hr 后匀速；car B 恒 40 mi/hr。
// 纵轴 Velocity (mi/hr)：0…80（每 10）；横轴 Time (hours)：0…0.018（每 0.002）。
// ---------------------------------------------------------------------------
#let fig-5-37() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 52), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80) {
    let yy = 10 + v * 0.5
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, t) in (0.000, 0.002, 0.004, 0.006, 0.008, 0.010, 0.012, 0.014, 0.016, 0.018).enumerate() {
    let xx = 16 + idx * 8.8
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#(str(t))])
  }
  content((4, 30), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((58, 2), text(size: fig-font-size)[Time (hours)])

  line((16, 10), (60, 40), (95, 40), stroke: fig-stroke)
  line((16, 30), (95, 30), stroke: fig-stroke)
  content((66, 45), text(size: fig-font-size)[car A])
  line((65, 43), (61, 40), stroke: fig-thin-stroke, mark: (end: ">"))
  content((66, 27), text(size: fig-font-size)[car B])
  line((65, 28), (60, 30), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-38 (p.77, For Problem 10) 平行四边形状 position-time 折线（右斜边向左下，时间为倒退的疑点）。
// 纵轴 Position (miles)：0/25/50；横轴 Time (hours)：0/1/2/3。
// ---------------------------------------------------------------------------
#let fig-5-38() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (95, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 25, 50) {
    let yy = 10 + v * 0.7
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for t in (0, 1, 2, 3) {
    let xx = 16 + t * 25
    line((xx, 10), (xx, 11.4), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  content((4, 30), rot(90deg, text(size: fig-font-size)[Position (miles)]))
  content((60, 2), text(size: fig-font-size)[Time (hours)])

  line((16, 10), (41, 45), (91, 45), (66, 10), (16, 10), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 5-39 (p.78, For Problem 12) (a)(b)(c)(d) 四幅小图，求斜率。
// (a) Position-Time（miles/hours）；(b) Position-Time（无单位标，0–6/0–6）；
// (c) Position-Gasoline consumed（miles/gallons）；(d) Weight-Weeks of dieting（pounds/weeks）。
// ---------------------------------------------------------------------------
#let fig-5-39() = fig-canvas(100, 76, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 四幅小图的公共坐标框：纵轴、横轴（无箭头）、刻度与标签、轴标题、图序 (a)…(d)
  let panel(ox, oy, xlen, ylen, xt, yt, xtitle, ytitle, tag) = {
    line((ox, oy - 0.5), (ox, oy + ylen), stroke: fig-stroke)
    line((ox - 0.5, oy), (ox + xlen, oy), stroke: fig-stroke)
    for (pos, lbl, major) in xt {
      line((ox + pos, oy), (ox + pos, oy + if major { 2 } else { 1 }), stroke: fig-thin-stroke)
      if lbl != none { content((ox + pos, oy - 3), text(size: fig-font-size)[#lbl]) }
    }
    for (pos, lbl, major) in yt {
      line((ox, oy + pos), (ox + if major { 2 } else { 1 }, oy + pos), stroke: fig-thin-stroke)
      if lbl != none { content((ox - 3.5, oy + pos), text(size: fig-font-size)[#lbl]) }
    }
    if xtitle != none { content((ox + xlen / 2, oy - 8), text(size: fig-font-size)[#xtitle]) }
    if ytitle != none { content((ox - 10.5, oy + ylen / 2 - 2), rot(90deg, text(size: fig-font-size)[#ytitle])) }
    content((ox + 1.5, oy + ylen + 3), text(size: fig-font-size)[#tag])
  }

  // (a) Position (miles) vs Time (hours)
  let (oxa, oya) = (16, 46)
  panel(oxa, oya, 34, 25,
    ("0.00", "0.20", "0.40", "0.60", "0.80", "1.00").enumerate().map(((i, l)) => (i * 6.2, l, true)),
    range(7).map(i => (i * 3.667, str(i * 10), true)),
    [Time (hours)], [Position (miles)], [(a)])
  line((oxa, oya), (oxa + 31, oya + 22), stroke: (paint: fig-ink, thickness: 1.4pt))
  line((oxa, oya + 22), (oxa + 31, oya + 22), stroke: dashy)
  line((oxa + 31, oya), (oxa + 31, oya + 22), stroke: dashy)

  // (b) 无轴标题
  let (oxb, oyb) = (62, 46)
  panel(oxb, oyb, 34, 25,
    range(7).map(i => (i * 5.2, str(i), true)),
    range(1, 7).map(i => (i * 3.9, str(i), true)),
    none, none, [(b)])
  content((oxb - 3.5, oyb), text(size: fig-font-size)[0])
  line((oxb, oyb + 7.8), (oxb + 31.2, oyb + 23.4), stroke: (paint: fig-ink, thickness: 1.4pt))
  line((oxb, oyb + 23.4), (oxb + 31.2, oyb + 23.4), stroke: dashy)
  line((oxb + 31.2, oyb), (oxb + 31.2, oyb + 23.4), stroke: dashy)

  // (c) Position (miles) vs Gasoline consumed (gallons)
  let (oxc, oyc) = (16, 8)
  panel(oxc, oyc, 34, 25,
    range(4).map(i => (i * 10, str(i), true)),
    range(6).map(i => (i * 4.4, str(i * 10), true)),
    [Gasoline consumed (gallons)], [Position (miles)], [(c)])
  line((oxc, oyc), (oxc + 30, oyc + 19.8), stroke: (paint: fig-ink, thickness: 1.4pt))
  line((oxc, oyc + 19.8), (oxc + 30, oyc + 19.8), stroke: dashy)
  line((oxc + 30, oyc), (oxc + 30, oyc + 19.8), stroke: dashy)

  // (d) Weight (pounds) vs Weeks of dieting（纵轴自 190 起）
  let (oxd, oyd) = (62, 8)
  panel(oxd, oyd, 34, 25,
    range(9).map(i => (i * 3.75, if calc.even(i) { str(calc.div-euclid(i, 2)) } else { none }, calc.even(i))),
    range(11).map(i => (i * 2.2, if i == 0 { "190" } else if i == 5 { "195" } else if i == 10 { "200" } else { none }, calc.rem(i, 5) == 0)),
    [Weeks of dieting], [Weight (pounds)], [(d)])
  line((oxd, oyd + 22), (oxd + 18.75, oyd), stroke: (paint: fig-ink, thickness: 1.4pt))
})

// ---------------------------------------------------------------------------
// Fig. 5-40 (p.78, For Problem 13) position-time 折线：0–0.50 hr 缓升，0.50–1.00 hr 变陡。
// ---------------------------------------------------------------------------
#let fig-5-40() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 50), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  for v in (0, 10, 20, 30, 40, 50, 60) {
    let yy = 10 + v * 0.6
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.00", "0.10", "0.20", "0.30", "0.40", "0.50", "0.60", "0.70", "0.80", "0.90", "1.00").enumerate() {
    let xx = 16 + idx * 7.8
    line((xx, 10), (xx, if calc.rem(idx, 2) == 0 { 12 } else { 11 }), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#lbl])
  }
  content((4, 30), rot(90deg, text(size: fig-font-size)[Position (miles)]))
  content((58, 2), text(size: fig-font-size)[Time (hours)])

  line((16, 10), (55, 19), (94, 37), stroke: fig-stroke)
  line((16, 19), (55, 19), stroke: dashy)
  line((55, 10), (55, 19), stroke: dashy)
  line((16, 37), (94, 37), stroke: dashy)
  line((94, 10), (94, 37), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 5-41 (p.79, For Problem 14) 网格上自行车往返 position-time 折线，峰值 5 miles。
// ---------------------------------------------------------------------------
#let fig-5-41() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  for v in range(0, 6) {
    let yy = 10 + v * 7
    line((16, yy), (96, yy), stroke: fig-thin-stroke)
    content((13, yy), text(size: fig-font-size)[#v])
  }
  for (idx, t) in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4, 1.6).enumerate() {
    let xx = 16 + idx * 10
    line((xx, 10), (xx, 45), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#(str(t))])
  }
  line((16, 10), (16, 47), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (96, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 28), rot(90deg, text(size: fig-font-size)[Position (miles)]))
  content((60, 2), text(size: fig-font-size)[Time (hours)])

  line((16.0, 10.0), (36.5, 31.0), (42.5, 45.0), (56.0, 45.0), (80.0, 31.0), (91.0, 10.3), (92.0, 10.0), stroke: (paint: fig-ink, thickness: 1.4pt))
})

// ---------------------------------------------------------------------------
// Fig. 5-42 (p.79, For Problem 16) 网格上 position-time 曲线（求最大速度等）。
// 纵轴 Position (miles)：0…60（每 10）；横轴 Time (hours)：0…2.20，标数每 0.50。
// ---------------------------------------------------------------------------
#let fig-5-42() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  for v in (0, 10, 20, 30, 40, 50, 60) {
    let yy = 10 + v * 0.6
    line((16, yy), (94, yy), stroke: fig-thin-stroke)
    content((13, yy), text(size: fig-font-size)[#v])
  }
  for idx in range(23) {
    let xx = 16 + idx * (78 / 22)
    line((xx, 10), (xx, 46), stroke: fig-thin-stroke)
    if calc.rem(idx, 5) == 0 {
      let lbl = ("0.00", "0.50", "1.00", "1.50", "2.00").at(calc.floor(idx / 5))
      content((xx, 6.5), text(size: fig-font-size)[#lbl])
    }
  }
  line((16, 10), (16, 48), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (95, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 28), rot(90deg, text(size: fig-font-size)[Position (miles)]))
  content((58, 2), text(size: fig-font-size)[Time (hours)])

  let curve = (
    (0, 0), (0.1, 0), (0.2, 1.5), (0.3, 5), (0.4, 12), (0.45, 18),
    (0.5, 26), (0.55, 31), (0.6, 33), (0.7, 35), (0.8, 37),
    (0.9, 39), (1.0, 41), (1.1, 43), (1.2, 45), (1.3, 47),
    (1.4, 49), (1.5, 51), (1.55, 51.7), (1.6, 52), (1.65, 51.9),
    (1.7, 51.6), (1.75, 51.2),
  ).map(p => (16 + p.at(0) * 78 / 2.2, 10 + p.at(1) * 0.6))
  catmull(..curve, tension: 0.5, stroke: (paint: fig-ink, thickness: 1.4pt))
})

// ---------------------------------------------------------------------------
// Fig. 5-43 (p.80, For Problem 21) 网格上速度-时间曲线，用于推导加速度-时间图。
// 纵轴 Velocity (m/sec)：0…120（每 20）；横轴 Time (seconds)：0…100（每 10）。
// ---------------------------------------------------------------------------
#let fig-5-43() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  for v in (0, 20, 40, 60, 80, 100, 120) {
    let yy = 10 + v * 0.3
    line((16, yy), (94, yy), stroke: fig-thin-stroke)
    content((13, yy), text(size: fig-font-size)[#v])
  }
  for (idx, t) in (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100).enumerate() {
    let xx = 16 + idx * 7.8
    line((xx, 10), (xx, 46), stroke: fig-thin-stroke)
    content((xx, 6.5), text(size: fig-font-size)[#t])
  }
  line((16, 10), (16, 48), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (95, 10), stroke: fig-stroke, mark: (end: ">"))
  content((4, 28), rot(90deg, text(size: fig-font-size)[Velocity (m/sec)]))
  content((58, 2), text(size: fig-font-size)[Time (seconds)])

  let curve = range(91).map(t => {
    let v = if t <= 47 {
      let u = t / 47
      100 * (2 * u - u * u)
    } else if t <= 74 {
      let u = (t - 47) / 27
      100 - 32 * (3 * u * u - 2 * u * u * u)
    } else {
      let u = (t - 74) / 16
      68 + 12 * u * u
    }
    (16 + t * 0.78, 10 + v * 0.3)
  })
  line(..curve, stroke: fig-stroke)
})
