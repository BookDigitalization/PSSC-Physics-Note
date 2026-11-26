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

// ---------------------------------------------------------------------------
// 逐点测量后重绘用的「像素坐标」画布：W×H 为 300 dpi 扫描灰底板裁图（对比度增强）的像素尺寸，
// 坐标一律为该裁图上的像素（x 向右、y 向下），画布单位 = 100/W 个像素，纵横比与扫描一致。
// fn(P, T, V)：P 为像素→画布坐标；T(x, y, 文字) 为居中文字；V(x, y, 文字) 为竖排（旋转 90°）文字。
// ---------------------------------------------------------------------------
#let pxg(W, H, width, fn) = fig-canvas(100, H * 100 / W, width: width, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let sc = 100 / W
  let P(x, y) = (x * sc, (H - y) * sc)
  let T(x, y, body) = content(P(x, y), text(size: fig-font-size)[#body])
  let V(x, y, body) = content(P(x, y), rot(90deg, text(size: fig-font-size)[#body]))
  fn(P, T, V)
})
#let thick = (paint: fig-ink, thickness: 1.6pt)

// 注：CeTZ 0.4.2 的 polygon() 是「正多边形」签名（sides: int），
// 任意多边形填充因此用 line(..points, close: true, fill: shade, stroke: none)。

// ---------------------------------------------------------------------------
// Fig. 5-1 (p.55) The x coordinate line.
// 刻度 -9 … -1、0、+1 … +9；x₃→-5、origin→0、x₁→+3、x₂→+7；右端箭头标 x。
// ---------------------------------------------------------------------------
#let fig-5-1() = fig-canvas(100, 18, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 竖向间距取自 300 dpi 扫描（1 单位 = 21.2 px）：标号行 → 轴线 2.1，→ 箭头尖 4.5，→ 箭头杆顶 8.8，→ 上方文字 10.4
  line((6, 7.6), (95, 7.6), stroke: fig-stroke, mark: (end: ">"))
  content((91.4, 9.5), text(size: fig-font-size)[$x$])

  for v in range(-9, 10) {
    let xx = 12 + (v + 9) * 4.2
    line((xx, 7.6), (xx, 8.7), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((xx, 5.5), text(size: fig-font-size)[#lbl])
  }

  let pa = 12 + (-5 + 9) * 4.2
  line((pa, 14.3), (pa, 10.0), stroke: fig-stroke, mark: (end: ">"))
  content((pa, 15.9), text(size: fig-font-size)[$x_3$])

  let po = 12 + (0 + 9) * 4.2
  line((po, 14.3), (po, 10.0), stroke: fig-stroke, mark: (end: ">"))
  content((po, 15.9), text(size: fig-font-size)[origin])

  let pb = 63.8  // 扫描：箭头在 +3 与 +4 标号之间（≈+3.3）
  line((pb, 14.3), (pb, 10.0), stroke: fig-stroke, mark: (end: ">"))
  content((pb, 15.9), text(size: fig-font-size)[$x_1$])

  let pc = 77.4  // 扫描：箭头在 +6 与 +7 标号之间（≈+6.6）
  line((pc, 14.3), (pc, 10.0), stroke: fig-stroke, mark: (end: ">"))
  content((pc, 15.9), text(size: fig-font-size)[$x_2$])
})

// ---------------------------------------------------------------------------
// Fig. 5-2 (p.55) A position-time graph for motion along the x coordinate line.
// 纵轴 Position x (cm)：+2.0/+1.0/0.0/-1.0；横轴 Time (seconds)：1–6。
// 曲线 (0,+1.0)→峰(≈1.5,+2.0)→平台(+0.5)→过 0（t≈4.1）→(≈4.6,-1.0)。
// 坐标取自 300 dpi 扫描裁图（955×558 px）：t=0 在 x=182，1 sec = 114 px；+2.0/+1.0/0.0/−1.0 在 y=88/203/318/435。
// ---------------------------------------------------------------------------
#let fig-5-2() = pxg(955, 558, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(182, 60), P(182, 495), stroke: fig-stroke)
  line(P(182, 318), P(900, 318), stroke: fig-stroke)
  for (lbl, y) in (("+2.0", 88), ("+1.0", 203), ("0.0", 318), ("-1.0", 435)) {
    T(140, y, lbl)
    line(P(182, y), P(192, y), stroke: fig-thin-stroke)
  }
  for (lbl, x) in (("1", 295), ("2", 412), ("3", 525), ("4", 640), ("5", 753), ("6", 865)) {
    T(x, 355, lbl)
    line(P(x - 12, 318), P(x - 12, 328), stroke: fig-thin-stroke)
  }
  V(62, 255, [Position x (cm)])
  T(790, 248, [Time (seconds)])
  let cv = ((185, 200), (200, 192), (230, 162), (260, 133), (290, 108), (320, 92), (350, 86), (380, 97), (400, 120), (415, 160), (425, 200), (435, 235), (450, 252), (470, 257), (500, 258), (560, 257), (590, 259), (620, 272), (650, 300), (680, 349), (700, 410), (706, 430))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: thick)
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
#let fig-5-4() = fig-canvas(100, 138.3, width: 52%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 坐标取自 300 dpi 扫描、对比度增强后的灰底板裁图（932×1289 px，1 单位 = 9.32 px，y 向下量取）。
  // 扫描实测：速度线并不在 ±3 刻度上，而在 ±2.65（刻度间距 79.2 px，线距横轴 210 px）。
  let sc = 100 / 932
  let P(x, y) = (x * sc, (1289 - y) * sc)
  let T(x, y, body) = content(P(x, y), text(size: fig-font-size)[#body])

  content(P(72, 615), rot(90deg, text(size: fig-font-size)[Velocity (m/sec)]))

  let panel(y0, ytop, ybot, yline, ytime, ytag, tag) = {
    line(P(205, ytop), P(205, ybot), stroke: fig-stroke)
    line(P(205, y0), P(880, y0), stroke: fig-stroke)
    for (i, v) in (3, 2, 1, 0, -1, -2, -3).enumerate() {
      let yy = y0 + (i - 3) * 79.4
      line(P(205, yy), P(235, yy), stroke: fig-thin-stroke)
      let lbl = if v > 0 { "+" + str(v) } else if v < 0 { sym.minus + str(-v) } else { "0" }
      T(160, yy, lbl)
    }
    for t in range(1, 9) {
      let xx = 204 + t * 79.3
      line(P(xx, y0), P(xx, y0 - 28), stroke: fig-thin-stroke)
      T(xx, y0 + 30, str(t))
    }
    T(530, ytime, [Time (seconds)])
    line(P(208, yline), P(880, yline), stroke: (paint: fig-ink, thickness: 1.8pt))
    T(525, ytag, tag)
  }
  panel(327, 80, 566, 115, 245, 565, [(a)])
  panel(930, 685, 1170, 1142, 848, 1215, [(b)])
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

  // 纵横单位等长（扫描：1 sec 与 1 cm/sec 同为约 70 px）；1 单位 = 7.2 画布单位
  line((16, 4), (16, 52), stroke: fig-stroke, mark: (end: ">"))
  line((16, 28), (95, 28), stroke: fig-stroke, mark: (end: ">"))

  for v in (3, 2, 1, 0, -1, -2, -3) {
    let yy = 28 + v * 7.2
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    let lbl = if v > 0 { "+" + str(v) } else { str(v) }
    content((11.5, yy), text(size: fig-font-size)[#lbl])
  }
  for t in range(1, 11) {
    let xx = 16 + t * 7.2
    line((xx, 28), (xx, 29.4), stroke: fig-thin-stroke)
    content((xx, 24), text(size: fig-font-size)[#t])
  }

  content((4, 31), rot(90deg, text(size: fig-font-size)[Velocity (cm/sec)]))
  content((66.4, 35.6), text(size: fig-font-size)[Time (sec)])

  line((16, 28 + 14.4), (16 + 2 * 7.2, 28 + 14.4), stroke: fig-stroke)             // +2, t=0→2
  line((16 + 2 * 7.2, 28 + 14.4), (16 + 2 * 7.2, 28 + 21.6), stroke: fig-stroke)   // 升到 +3（对齐刻度 2）
  line((16 + 2 * 7.2, 28 + 21.6), (16 + 4 * 7.2, 28 + 21.6), stroke: fig-stroke)   // +3, t=2→4
  line((16 + 4 * 7.2, 28 + 21.6), (16 + 4 * 7.2, 28 - 21.6), stroke: fig-stroke)   // 降到 -3（对齐刻度 4）
  line((16 + 4 * 7.2, 28 - 21.6), (16 + 10 * 7.2, 28 - 21.6), stroke: fig-stroke) // -3, t=4→10
  line((16 + 10 * 7.2, 28 - 21.6), (16 + 10 * 7.2, 28), stroke: fig-stroke)        // 升回 0（对齐刻度 10）
})

// ---------------------------------------------------------------------------
// Fig. 5-7 (p.59) 速度连续变化的速度-时间图。
// 纵轴 Velocity (mi/hr)：0/20/40；横轴 Elapsed Time (hours)：0.000–0.040。
// 斜升 (0.000,20)→(0.020,40) 后水平平台 40 到 0.040。
// 阴影：0.000–0.020 斜升线下方梯形；0.020 细竖线为右界；
// 0.030、0.040 处竖直虚线。
// ---------------------------------------------------------------------------
#let fig-5-7() = fig-canvas(100, 60, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 纵横比取自扫描：20 mi/hr 的纵向长度 ≈ 0.010 hr 的横向长度（实测比值 0.97），故 1 mi/hr = 1 画布单位
  line((15, 12), (15, 56), stroke: fig-stroke, mark: (end: ">"))
  line((15, 12), (97, 12), stroke: fig-stroke, mark: (end: ">"))

  for v in (0, 20, 40) {
    let yy = 12 + v
    line((14.2, yy), (15, yy), stroke: fig-thin-stroke)
    content((10.5, yy), text(size: fig-font-size)[#v])
  }
  for (idx, lbl) in ("0.000", "0.010", "0.020", "0.030", "0.040").enumerate() {
    let xx = 15 + idx * 20
    line((xx, 12), (xx, 13.4), stroke: fig-thin-stroke)
    content((xx, 8), text(size: fig-font-size)[#lbl])
  }

  content((3.5, 32), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 3.5), text(size: fig-font-size, weight: "bold")[Elapsed Time (hours)])

  // 阴影梯形（0.000–0.020，斜升线下方）
  line((15, 12), (15, 32), (55, 52), (55, 12), close: true, fill: shade, stroke: none)
  line((55, 52), (55, 12), stroke: fig-thin-stroke)

  line((15, 32), (55, 52), stroke: fig-stroke)
  line((55, 52), (95, 52), stroke: fig-stroke)

  // 虚线自平台落到横轴上方（扫描上止于约 4 mi/hr 高处）
  line((75, 52), (75, 16), stroke: dashy)
  line((95, 52), (95, 16), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 5-8 (p.59) 阶梯状速度图（与 5-7 对比）。
// 纵轴 Velocity (mi/hr)：0/20/40；横轴 Time (hours)：0.000 / 0.020 / 0.040。
// 粗斜升线 (0.000,20)→(0.020,40) + 平台；其下叠加 6 级小台阶（假想车）；
// 阴影区 0.000–0.020；0.020 处细竖线为右界；无虚线。
// ---------------------------------------------------------------------------
#let fig-5-8() = fig-canvas(100, 60, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 纵横比同 Fig. 5-7（1 mi/hr = 1 画布单位）；阶梯共 8 级，每级宽 0.0025 hr，
  // 每级高度等于真实车曲线在该级左端的值（20, 22.5, …, 37.5），阴影为阶梯下方整块区域
  line((15, 12), (15, 56), stroke: fig-stroke, mark: (end: ">"))
  line((15, 12), (97, 12), stroke: fig-stroke, mark: (end: ">"))

  for v in (0, 20, 40) {
    let yy = 12 + v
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

  content((3.5, 32), rot(90deg, text(size: fig-font-size)[Velocity (mi/hr)]))
  content((55, 3.5), text(size: fig-font-size, weight: "bold")[Time (hours)])

  // 阶梯下方的阴影区（假想车的位移）
  let pts = ((15, 12), (15, 32))
  for i in range(8) {
    let top = 32 + 2.5 * i
    pts.push((15 + 5 * i, top))
    pts.push((15 + 5 * (i + 1), top))
  }
  pts.push((55, 12))
  line(..pts, close: true, fill: shade, stroke: none)

  // 假想车的阶梯轮廓（每级右端竖直跳升）
  for i in range(8) {
    let top = 32 + 2.5 * i
    line((15 + 5 * i, top), (15 + 5 * (i + 1), top), stroke: fig-thin-stroke)
    if i < 7 { line((15 + 5 * (i + 1), top), (15 + 5 * (i + 1), top + 2.5), stroke: fig-thin-stroke) }
  }

  // 真实车的粗斜升线 + 平台（平台止于 t≈0.037 hr）
  line((15, 32), (55, 52), stroke: fig-stroke)
  line((55, 52), (89, 52), stroke: fig-stroke)
})

// ===========================================================================
// 以下为插图批次新增（5-9 … 5-44），按图号顺序。5-44 为照片，见章文件位图版。
// ===========================================================================

// ---------------------------------------------------------------------------
// Fig. 5-9 (p.60) 曲线速度-时间图；阴影为 0.020–0.080 hr 曲线下面积（正文 p.60 明确）。
// 纵轴 Velocity (mi/hr)：0/10/20/30/40；横轴 Time (hours)：0.000/0.040/0.080。
// 曲线自 (0,20) 平滑上升（凹向下）至 (0.080,40)。
// ---------------------------------------------------------------------------
// 5-9 / 5-10 / 5-11 共用的绘制函数：全部坐标取自 300 dpi 扫描（增强对比度后的灰底板裁图），
// 单位为裁图像素（x 向右、y 向下），映射到画布 100 × 95.2（1 单位 = 8.4 px）；
// 纵横比与扫描一致（原 100×58 的画布把纵向压扁了约 40%）。
#let vt-fig(yl, xl, tl, vl, curve, shade-x, ybase, tick-x, extra) = fig-canvas(100, 95.2, width: 46%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let sc = 100 / 840
  let P(x, y) = ((x - 60) * sc, (880 - y) * sc)
  let T(x, y, body) = content(P(x, y), text(size: fig-font-size)[#body])

  // 坐标轴与刻度
  line(P(228, ybase), P(890, ybase), stroke: fig-stroke, mark: (end: ">"))
  line(P(228, ybase), P(228, yl.at(0).at(2) - 45), stroke: fig-stroke, mark: (end: ">"))
  for (lbl, x, y) in yl {
    line(P(228, y), P(236, y), stroke: fig-thin-stroke)
    T(x, y, lbl)
  }
  for (lbl, x, y) in xl {
    T(x, y, lbl)
  }
  for x in tick-x { line(P(x, ybase), P(x, ybase - 22), stroke: fig-thin-stroke) }
  content(P(tl.at(0), tl.at(1)), text(size: fig-font-size, weight: "bold")[Time (hours)])
  content(P(vl.at(0), vl.at(1)), rot(90deg, text(size: fig-font-size, weight: "bold")[Velocity (mi/hr)]))

  // 曲线 y(x)（折线内插，用于阶梯与阴影）
  let cy(x) = {
    let r = if x > curve.last().at(0) { curve.last().at(1) } else { curve.at(0).at(1) }
    for i in range(curve.len() - 1) {
      let (xa, ya) = curve.at(i)
      let (xb, yb) = curve.at(i + 1)
      if x >= xa and x <= xb { r = ya + (yb - ya) * (x - xa) / (xb - xa) }
    }
    r
  }
  extra(P, T, cy)
  line(..curve.map(c => P(c.at(0), c.at(1))), stroke: (paint: fig-ink, thickness: 1.6pt))
})

// ---------------------------------------------------------------------------
// Fig. 5-9 (p.60) 曲线速度-时间图；阴影为 0.020–0.080 hr 曲线下面积（正文 p.60 明确）。
// 纵轴 Velocity (mi/hr)：0/10/20/30/40；横轴 Time (hours)：0.000/0.040/0.080。
// 扫描：曲线自 20（t=0.000）凹向下升至 40（t=0.080）；阴影自 x=372 px（0.020）到 815 px（0.080）。
// ---------------------------------------------------------------------------
#let fig-5-9() = vt-fig(
  (("40", 185, 95), ("30", 185, 210), ("20", 185, 355), ("10", 185, 505), ("0", 197, 638)),
  (("0.000", 235, 688), ("0.040", 525, 688), ("0.080", 820, 688)),
  (525, 775), (90, 350),
  ((228, 352), (265, 307), (305, 269), (345, 238), (385, 213), (425, 191), (465, 171), (505, 155), (545, 142), (585, 131), (625, 122), (665, 114), (705, 108), (745, 102), (785, 96), (815, 93)),
  (372, 815), 648, (372, 522, 667, 812),
  (P, T, cy) => {
    import "@preview/cetz:0.4.2" as cetz
    import cetz.draw: *
    let pts = ((372, 648),)
    for x in range(372, 816, step: 13) { pts.push((x, cy(x))) }
    pts.push((815, cy(815)))
    pts.push((815, 648))
    line(..pts.map(q => P(q.at(0), q.at(1))), close: true, fill: shade, stroke: none)
    line(P(372, cy(372)), P(372, 648), stroke: fig-thin-stroke)
    line(P(815, cy(815)), P(815, 648), stroke: fig-thin-stroke)
  },
)

// ---------------------------------------------------------------------------
// Fig. 5-10 (p.60) 同 5-9，叠加 Car A / Car B 两辆假想车的三级阶梯速度线。
// 扫描：台阶边 372/527/672/818 px；Car B 台阶顶 = 曲线在各台阶左端的值，Car A 台阶顶 = 右端的值。
// ---------------------------------------------------------------------------
#let fig-5-10() = vt-fig(
  (("40", 190, 105), ("30", 190, 258), ("20", 190, 405), ("10", 190, 553), ("0", 200, 690)),
  (("0.000", 237, 745), ("0.040", 533, 745), ("0.080", 830, 745)),
  (545, 845), (95, 410),
  ((230, 398), (268, 343), (308, 302), (348, 268), (388, 240), (428, 217), (468, 197), (508, 180), (548, 165), (588, 151), (628, 139), (668, 129), (708, 119), (748, 111), (788, 104), (818, 98)),
  (372, 818), 688, (527, 672),
  (P, T, cy) => {
    import "@preview/cetz:0.4.2" as cetz
    import cetz.draw: *
    let xs = (372, 527, 672, 818)
    // 阴影：Car B 阶梯下方
    let pts = ((372, 688),)
    for i in range(3) {
      pts.push((xs.at(i), cy(xs.at(i)) + 5))
      pts.push((xs.at(i + 1), cy(xs.at(i)) + 5))
    }
    pts.push((818, 688))
    line(..pts.map(q => P(q.at(0), q.at(1))), close: true, fill: shade, stroke: none)
    for i in range(3) {
      let (xa, xb) = (xs.at(i), xs.at(i + 1))
      let yb = cy(xa) + 5
      let ya = cy(xb) - 3
      line(P(xa, yb), P(xb, yb), stroke: fig-thin-stroke)
      line(P(xa, ya), P(xb, ya), stroke: dashy)
      line(P(xa, ya), P(xa, yb), stroke: fig-thin-stroke)
      line(P(xb, ya), P(xb, yb), stroke: fig-thin-stroke)
    }
    T(545, 93, [Car A])
    bezier(P(495, 105), P(407, 212), P(440, 112), P(410, 160), stroke: fig-thin-stroke, mark: (end: ">"))
    T(550, 293, [Car B])
    bezier(P(495, 290), P(422, 262), P(465, 288), P(440, 278), stroke: fig-thin-stroke, mark: (end: ">"))
  },
)

// ---------------------------------------------------------------------------
// Fig. 5-11 (p.60) 同 5-10，但阶梯更细密（六级）。台阶边 385/460/535/610/680/750/825 px。
// ---------------------------------------------------------------------------
#let fig-5-11() = vt-fig(
  (("40", 190, 112), ("30", 190, 262), ("20", 190, 410), ("10", 190, 560), ("0", 200, 692)),
  (("0.000", 237, 748), ("0.040", 533, 748), ("0.080", 830, 748)),
  (545, 848), (95, 415),
  ((237, 405), (270, 358), (310, 316), (350, 281), (390, 253), (430, 230), (470, 210), (510, 193), (550, 177), (590, 164), (630, 152), (670, 141), (710, 131), (750, 123), (790, 116), (822, 110)),
  (385, 825), 700, (545, 680),
  (P, T, cy) => {
    import "@preview/cetz:0.4.2" as cetz
    import cetz.draw: *
    let xs = (385, 460, 535, 610, 680, 750, 825)
    let pts = ((385, 700),)
    for i in range(6) {
      pts.push((xs.at(i), cy(xs.at(i)) + 5))
      pts.push((xs.at(i + 1), cy(xs.at(i)) + 5))
    }
    pts.push((825, 700))
    line(..pts.map(q => P(q.at(0), q.at(1))), close: true, fill: shade, stroke: none)
    for i in range(6) {
      let (xa, xb) = (xs.at(i), xs.at(i + 1))
      let yb = cy(xa) + 5
      let ya = cy(xb) - 3
      line(P(xa, yb), P(xb, yb), stroke: fig-thin-stroke)
      line(P(xa, ya), P(xb, ya), stroke: dashy)
      line(P(xa, ya), P(xa, yb), stroke: fig-thin-stroke)
      line(P(xb, ya), P(xb, yb), stroke: fig-thin-stroke)
    }
    T(555, 93, [Car A])
    bezier(P(495, 105), P(407, 212), P(440, 112), P(410, 160), stroke: fig-thin-stroke, mark: (end: ">"))
    T(555, 293, [Car B])
    bezier(P(495, 290), P(422, 262), P(465, 288), P(440, 278), stroke: fig-thin-stroke, mark: (end: ">"))
  },
)


// ---------------------------------------------------------------------------
// Fig. 5-12 (p.61) 匀速直线 position-time：过原点附近，扫描上直线自 (t=0, x≈0) 至 (t≈56 sec, x≈32 m)。
// 纵轴 Position x (meters)：0/10/20/30；横轴 Time (seconds)：0/20/40/60。
// 坐标取自 300 dpi 扫描裁图（946×644 px）：x(t)=183+11.2 t，y(x)=443−11.3 x。
// ---------------------------------------------------------------------------
#let fig-5-12() = pxg(946, 644, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(183, 70), P(183, 443), stroke: fig-stroke)
  line(P(183, 443), P(830, 443), stroke: fig-stroke)
  for (lbl, y) in (("30", 108), ("20", 222), ("10", 335), ("0", 435)) {
    T(142, y, lbl)
    line(P(183, y + (443 - 435) * 0), P(192, y + (443 - 435) * 0), stroke: fig-thin-stroke)
  }
  for (lbl, x) in (("0", 183), ("20", 407), ("40", 630), ("60", 855)) { T(x, 490, lbl) }
  V(72, 275, [Position x (meters)])
  T(525, 568, [Time (seconds)])
  line(P(183, 445), P(808, 80), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-13 (p.62) 速度同 Fig. 5-12，初始位置 +10 m。坐标取自 956×740 px 裁图：
// x(t)=200+11.3 t，y(x)=583−11.0 x；直线自 (200,472) 至 (822,103)。
// ---------------------------------------------------------------------------
#let fig-5-13() = pxg(956, 740, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(200, 110), P(200, 583), stroke: fig-stroke)
  line(P(200, 583), P(890, 583), stroke: fig-stroke)
  for (lbl, y) in (("40", 140), ("30", 252), ("20", 360), ("10", 473), ("0", 578)) {
    T(158, y, lbl)
    line(P(200, y), P(209, y), stroke: fig-thin-stroke)
  }
  for (lbl, x) in (("0", 200), ("20", 425), ("40", 650), ("60", 880)) { T(x, 628, lbl) }
  V(92, 365, [Position x (meters)])
  T(545, 698, [Time (seconds)])
  line(P(200, 472), P(822, 103), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-14 (p.62) 负方向运动：自 +10 m 起以 −0.6 m/sec 下降。坐标取自 956×571 px 裁图：
// 横轴（x=0 线）在 y=232，t 数字 20/40/60 在其上方 y=168；直线自 (218,118) 至 (875,507)。
// ---------------------------------------------------------------------------
#let fig-5-14() = pxg(956, 571, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(215, 90), P(215, 500), stroke: fig-stroke)
  line(P(215, 232), P(935, 232), stroke: fig-stroke)
  for (lbl, y) in (("+10", 118), ("0", 232), ("-10", 345), ("-20", 458)) {
    T(165, y, lbl)
    line(P(215, y), P(224, y), stroke: fig-thin-stroke)
  }
  for (lbl, x) in (("20", 442), ("40", 670), ("60", 897)) { T(x, 168, lbl) }
  V(72, 285, [Position x (meters)])
  T(672, 100, [Time (seconds)])
  line(P(218, 118), P(875, 507), stroke: thick)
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
// 坐标取自 300 dpi 扫描裁图（969×960 px）：t=0 在 x=178，1 sec = 124.5 px；10/20/30 m 在 y=565/340/112。
// ---------------------------------------------------------------------------
#let fig-5-16() = pxg(969, 960, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(175, 75), P(175, 785), stroke: fig-stroke)
  line(P(175, 785), P(940, 785), stroke: fig-stroke)
  for (lbl, y) in (("30", 112), ("20", 340), ("10", 565)) {
    T(142, y, lbl)
    line(P(175, y), P(184, y), stroke: fig-thin-stroke)
  }
  for (lbl, x) in (("0", 178), ("1.0", 303), ("2.0", 428), ("3.0", 553), ("4.0", 676), ("5.0", 800)) { T(x, 822, lbl) }
  V(80, 415, [Position x (meters)])
  T(528, 883, [Time (seconds)])

  // 实线 2.5 m/sec：(0,10)→(4.0,20)；虚线 5.0 m/sec：(0,10)→(4.0,30)
  line(P(178, 565), P(668, 340), stroke: thick)
  line(P(178, 565), P(668, 112), stroke: dsh)
  content(P(515, 365), angle: 23deg, text(size: fig-font-size)[2.5 m/sec])
  content(P(480, 245), angle: 40deg, text(size: fig-font-size)[5.0 m/sec])

  // 水平虚线（10 与 30 m 处）自 t = 4.0 向右
  line(P(590, 565), P(890, 565), stroke: dsh)
  line(P(690, 112), P(905, 112), stroke: dsh)
  // 4.0 sec elapsed
  line(P(180, 565), P(270, 565), stroke: fig-thin-stroke, mark: (start: ">"))
  T(430, 565, [4.0 sec elapsed])
  line(P(590, 565), P(670, 565), stroke: fig-thin-stroke, mark: (end: ">"))
  // 10 meters
  line(P(672, 340), P(672, 560), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content(P(718, 455), angle: 90deg, text(size: fig-font-size)[10 meters])
  // 20 meters
  line(P(827, 112), P(827, 395), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(827, 440), P(827, 560), stroke: fig-thin-stroke, mark: (end: ">"))
  content(P(827, 350), angle: 90deg, text(size: fig-font-size)[20 meters])
})

// ---------------------------------------------------------------------------
// Fig. 5-17 (p.64) 斜率 = (x2-x1)/(t2-t1)：直线上两点 A、B 及直角三角形虚线。
// 坐标取自 965×746 px 裁图：直线 (148,385)→(893,68)，A (328,305)，B (730,135)。
// ---------------------------------------------------------------------------
#let fig-5-17() = pxg(965, 746, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(145, 45), P(145, 570), stroke: fig-stroke)
  line(P(145, 570), P(915, 570), stroke: fig-stroke)
  V(55, 375, [Position x])
  T(500, 672, [Time (t)])

  line(P(148, 385), P(893, 68), stroke: thick)
  line(P(185, 135), P(915, 135), stroke: dsh)
  line(P(185, 305), P(915, 305), stroke: dsh)
  line(P(328, 305), P(328, 565), stroke: dsh)
  line(P(730, 135), P(730, 565), stroke: dsh)
  line(P(328, 430), P(450, 430), stroke: fig-thin-stroke)
  T(500, 430, [$t_2 - t_1$])
  line(P(585, 430), P(730, 430), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(822, 135), P(822, 195), stroke: fig-thin-stroke, mark: (start: ">"))
  T(825, 215, [$x_2 - x_1$])
  line(P(822, 245), P(822, 300), stroke: fig-thin-stroke)

  T(110, 308, [$x_1$])
  T(110, 135, [$x_2$])
  T(328, 603, [$t_1$])
  T(735, 603, [$t_2$])
  T(322, 275, [A])
  T(730, 108, [B])
})

// ---------------------------------------------------------------------------
// Fig. 5-18 (p.64) 同一直线上两组相似三角形（A-C-B 与 A'-C'-B'），斜率处处相同。
// 坐标取自 964×772 px 裁图：直线 (150,402)→(895,88)；A (338,320)、A' (482,260)、B' (630,195)、B (778,132)。
// ---------------------------------------------------------------------------
#let fig-5-18() = pxg(964, 772, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(150, 80), P(150, 592), stroke: fig-stroke)
  line(P(150, 592), P(960, 592), stroke: fig-stroke)
  V(80, 375, [Position x])
  T(503, 685, [Time (t)])

  line(P(150, 402), P(895, 88), stroke: thick)
  line(P(338, 320), P(778, 320), stroke: dsh)
  line(P(778, 320), P(778, 132), stroke: dsh)
  line(P(482, 260), P(632, 260), stroke: dsh)
  line(P(632, 260), P(632, 195), stroke: dsh)
  for p in ((338, 320), (482, 260), (630, 195), (778, 132)) {
    circle(P(p.at(0), p.at(1)), radius: 0.7, stroke: fig-stroke, fill: white)
  }
  T(350, 350, [A])
  T(478, 225, [$A'$])
  T(640, 160, [$B'$])
  T(808, 163, [B])
  T(808, 322, [C])
  T(665, 268, [$C'$])
})

// ---------------------------------------------------------------------------
// Fig. 5-19 (p.65) 两幅并排：斜率都是 5.0 m/sec，但横轴比例不同故外观陡缓不同。
// 坐标取自 300 dpi 扫描裁图（2075×930 px）：左图 t=0 在 x=325、1.0 sec = 170 px；
// 右图 t=0 在 x=1335、1.0 sec = 56.7 px；两图 y 向 5 m = 约 125 px（10/15/20 m 在 y=415/293/168）。
// ---------------------------------------------------------------------------
#let fig-5-19() = pxg(2075, 930, 100%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")

  // (a) 左图
  line(P(325, 105), P(325, 665), stroke: fig-stroke)
  line(P(325, 665), P(905, 665), stroke: fig-stroke)
  for (lbl, y) in (("20", 168), ("15", 293), ("10", 415), ("5", 542), ("0", 652)) { T(275, y, lbl) }
  for (lbl, x) in (("0", 325), ("1.0", 495), ("2.0", 667), ("3.0", 835)) { T(x, 702, lbl) }
  V(200, 380, [Position x (meters)])
  T(610, 783, [Time (seconds)])
  line(P(325, 541), P(890, 128), stroke: thick)
  line(P(365, 168), P(835, 168), stroke: dsh)
  line(P(365, 293), P(665, 293), stroke: dsh)
  line(P(365, 415), P(495, 415), stroke: dsh)
  line(P(495, 415), P(495, 625), stroke: dsh)
  line(P(665, 293), P(665, 622), stroke: dsh)
  line(P(835, 168), P(835, 622), stroke: dsh)
  T(675, 130, [Slope = 5.0 m/sec])

  // (b) 右图
  line(P(1335, 105), P(1335, 665), stroke: fig-stroke)
  line(P(1335, 665), P(1560, 665), stroke: fig-stroke)
  for (lbl, y) in (("20", 168), ("15", 292), ("10", 415), ("5", 542), ("0", 650)) { T(1285, y, lbl) }
  for (lbl, x) in (("0", 1335), ("3.0", 1505)) { T(x, 702, lbl) }
  V(1200, 385, [Position x (meters)])
  T(1593, 788, [Time (seconds)])
  line(P(1335, 538), P(1530, 112), stroke: thick)
  line(P(1372, 165), P(1500, 165), stroke: dsh)
  line(P(1372, 290), P(1445, 290), stroke: dsh)
  line(P(1372, 413), P(1392, 413), stroke: dsh)
  line(P(1393, 413), P(1393, 625), stroke: dsh)
  line(P(1448, 290), P(1448, 625), stroke: dsh)
  line(P(1503, 165), P(1503, 622), stroke: dsh)
  T(1700, 128, [Slope = 5.0 m/sec])
})

// ---------------------------------------------------------------------------
// Fig. 5-20 (p.65) 一次完整行车：0–0.20 hr 匀速前进至 6 mi，0.20–0.50 hr 停止，
// 0.50–0.80 hr 匀速返回原点。纵轴 Position x (miles)：0/2/4/6/8。
// 坐标取自 942×602 px 裁图：t=0 在 x=155，0.20 hr = 181 px；0/2/4/6/8 mi 在 y=422/335/245/158/72。
// ---------------------------------------------------------------------------
#let fig-5-20() = pxg(942, 602, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(155, 60), P(155, 432), stroke: fig-stroke)
  line(P(155, 432), P(910, 432), stroke: fig-stroke)
  for (lbl, y) in (("8", 72), ("6", 158), ("4", 245), ("2", 338), ("0", 420)) { T(125, y, lbl) }
  for (lbl, x) in (("0.00", 155), ("0.20", 335), ("0.40", 517), ("0.60", 700), ("0.80", 880)) { T(x, 468, lbl) }
  V(52, 255, [Position x (miles)])
  T(510, 540, [Time (hours)])
  line(P(158, 428), P(335, 160), P(605, 160), P(878, 430), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-21 (p.66) 由 5-20 导出的速度-时间图：0–0.20 hr 为 +30 mi/hr，
// 0.20–0.50 hr 为 0，0.50–0.80 hr 为 -20 mi/hr。纵轴 -20/0/20/40；横轴 0.20/0.40/0.60。
// 坐标取自 981×719 px 裁图：t=0 在 x=175，0.20 hr = 183 px；40/20/0/−20 在 y=88/265/452/630。
// ---------------------------------------------------------------------------
#let fig-5-21() = pxg(981, 719, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(175, 85), P(175, 632), stroke: fig-stroke)
  line(P(175, 452), P(905, 452), stroke: fig-stroke)
  for (lbl, y) in (("40", 88), ("20", 265), ("0", 452), ("-20", 630)) {
    T(135, y, lbl)
    line(P(175, y), P(184, y), stroke: fig-thin-stroke)
  }
  for (lbl, x) in (("0.20", 360), ("0.40", 540), ("0.60", 725)) { T(x, 487, lbl) }
  V(70, 362, [Velocity (mi/hr)])
  T(570, 370, [Time (hours)])
  line(P(178, 452), P(178, 175), P(360, 175), P(360, 452), P(630, 452), P(630, 630), P(905, 630), P(905, 452), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-22 (p.67，通栏) 连续变化速度的 position-time 图，S 形曲线；
// 虚线矩形框标出 t=50 s 附近放大区，圈出切点。纵轴 0…50 m，横轴 0…100 s。
// 坐标取自 300 dpi 扫描裁图（2087×1049 px）：t=0 在 x=410，1 sec = 14.35 px；
// 0/10/…/50 m 在 y=840/700/553/416/272/128（约 14.2 px/m）；曲线自 (410,747) 起约 7 m。
// ---------------------------------------------------------------------------
#let fig-5-22() = pxg(2087, 1049, 100%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(410, 55), P(410, 850), stroke: fig-stroke)
  line(P(410, 850), P(1850, 850), stroke: fig-stroke)
  for (lbl, y) in (("50", 128), ("40", 272), ("30", 416), ("20", 553), ("10", 700), ("0", 840)) { T(367, y, lbl) }
  for (lbl, x) in (("0", 410), ("20", 697), ("40", 982), ("60", 1275), ("80", 1558), ("100", 1845)) { T(x, 887, lbl) }
  V(258, 390, [Position x (meters)])
  T(1127, 975, [Time (seconds)])

  let cv = ((410, 747), (455, 746), (505, 743), (555, 739), (605, 733), (655, 724), (705, 711), (755, 694), (805, 671), (855, 642), (905, 604), (955, 549), (1005, 471), (1030, 420), (1055, 365), (1080, 330), (1105, 314), (1130, 298), (1155, 287), (1205, 276), (1255, 267), (1305, 262), (1355, 258), (1405, 255), (1455, 253), (1505, 247), (1555, 236), (1605, 215), (1655, 185), (1710, 135))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.6pt))
  line(P(1055, 268), P(1203, 268), P(1203, 377), P(1055, 377), close: true, stroke: dsh)
  circle(P(1130, 294), radius: 0.55, stroke: fig-stroke, fill: white)
})

// ---------------------------------------------------------------------------
// Fig. 5-23 (p.67，通栏) 虚线框区域放大十倍：横轴 45–55 s（每 2 s），
// 纵轴 33.0–40.0 m（每 1.0 m），曲线凹向下，圈出 t=50 s 的点。
// 坐标取自 2078×1321 px 裁图：t=45 在 x=405，1 sec = 143.5 px；33.0/…/40.0 m 在 y=1128…130（142.6 px/m）。
// ---------------------------------------------------------------------------
#let fig-5-23() = pxg(2078, 1321, 90%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(405, 55), P(405, 1135), stroke: fig-stroke)
  line(P(405, 1135), P(1850, 1135), stroke: fig-stroke)
  for (lbl, y) in (("40.0", 130), ("39.0", 272), ("38.0", 418), ("37.0", 560), ("36.0", 703), ("35.0", 845), ("34.0", 993), ("33.0", 1128)) { T(355, y, lbl) }
  for (lbl, x, y) in (("45", 405, 1168), ("47", 697, 1168), ("49", 985, 1165), ("51", 1270, 1165), ("53", 1557, 1163), ("55", 1835, 1160)) { T(x, y, lbl) }
  V(232, 655, [Position x (meters)])
  T(1145, 1243, [Time (seconds)])

  let cv = ((410, 1126), (470, 1030), (530, 939), (590, 851), (650, 774), (710, 701), (770, 636), (830, 573), (890, 515), (950, 462), (1010, 414), (1070, 373), (1130, 342), (1190, 310), (1250, 283), (1310, 261), (1370, 242), (1430, 223), (1490, 208), (1550, 194), (1610, 183), (1670, 172), (1730, 163), (1790, 156), (1840, 150))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.6pt))
  circle(P(1122, 342), radius: 0.55, stroke: fig-stroke, fill: white)
})

// ---------------------------------------------------------------------------
// Fig. 5-24 (p.68，通栏) 放大一百倍：横轴 49.5–50.5 s，纵轴 38.2–38.7 m。
// 近乎直线的一段曲线，取点 1 与点 2，虚线直角三角形标出 Δt 与 Δx；细虚线为切线。
// 坐标取自 300 dpi 扫描裁图（2107×1145 px）：49.5/50.0/50.5 s 在 x=405/1122/1842（1 s = 718 px）；
// 38.2…38.7 m 在 y=947/807/660/519/377/237（0.1 m = 142 px）。点 1 (921,634)，点 2 (1355,407)。
// ---------------------------------------------------------------------------
#let fig-5-24() = pxg(2107, 1145, 100%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(405, 95), P(405, 960), stroke: fig-stroke)
  line(P(405, 960), P(1845, 960), stroke: fig-stroke)
  for (lbl, y) in (("38.7", 237), ("38.6", 377), ("38.5", 519), ("38.4", 660), ("38.3", 807), ("38.2", 947)) { T(348, y, lbl) }
  for (lbl, x) in (("49.5", 405), ("50.0", 1122), ("50.5", 1842)) { T(x, 1000, lbl) }
  V(240, 525, [Position x (meters)])
  T(1135, 1068, [Time (seconds)])

  let cv = ((405, 948), (465, 909), (525, 872), (585, 835), (645, 798), (705, 761), (765, 725), (825, 687), (885, 654), (945, 619), (1005, 586), (1065, 553), (1125, 521), (1185, 490), (1245, 459), (1305, 429), (1365, 405), (1425, 374), (1485, 352), (1545, 329), (1605, 307), (1665, 287), (1725, 269), (1785, 252), (1845, 238))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.6pt))
  line(P(695, 750), P(1600, 282), stroke: dsh)
  for c in ((921, 634), (1123, 521), (1355, 407)) { circle(P(c.at(0), c.at(1)), radius: 0.5, stroke: fig-stroke, fill: white) }
  // Δt、Δx
  line(P(940, 636), P(1100, 636), stroke: fig-thin-stroke)
  T(1150, 625, [$Delta t$])
  line(P(1195, 636), P(1355, 636), P(1355, 555), stroke: fig-thin-stroke)
  T(1360, 510, [$Delta x$])
  line(P(1355, 470), P(1355, 425), stroke: fig-thin-stroke, mark: (end: ">"))
  T(770, 530, [Point 1])
  bezier(P(830, 560), P(905, 622), P(835, 595), P(875, 615), stroke: fig-thin-stroke, mark: (end: ">"))
  T(1272, 320, [Point 2])
  bezier(P(1305, 345), P(1340, 392), P(1310, 370), P(1325, 385), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-25 (p.69，通栏) 同 5-22 的 S 形曲线，在 t=50 s 处作切线；
// 切线上取点 1（t≈10, x≈16）与点 2（t≈70, x=50），虚线读出 Δt=60 s、Δx=32 m。
// 坐标取自 2096×1102 px 裁图：t=0 在 x=403，1 sec = 14.4 px；0/10/…/50 m 在 y=872/735/587/441/298/158。
// ---------------------------------------------------------------------------
#let fig-5-25() = pxg(2096, 1102, 100%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(405, 95), P(405, 890), stroke: fig-stroke)
  line(P(405, 890), P(1850, 890), stroke: fig-stroke)
  for (lbl, y) in (("50", 158), ("40", 298), ("30", 441), ("20", 587), ("10", 735), ("0", 872)) { T(362, y, lbl) }
  for (lbl, x, y) in (("0", 403, 910), ("20", 690, 910), ("40", 978, 910), ("60", 1265, 910), ("80", 1555, 910), ("100", 1840, 908)) { T(x, y, lbl) }
  V(280, 500, [Position x (meters)])
  T(1133, 995, [Time (seconds)])

  let cv = ((405, 785), (455, 783), (505, 779), (555, 775), (605, 769), (655, 759), (705, 745), (755, 727), (805, 703), (855, 673), (905, 631), (955, 573), (1005, 490), (1030, 440), (1055, 398), (1080, 360), (1105, 335), (1155, 315), (1205, 305), (1255, 298), (1305, 293), (1355, 288), (1405, 284), (1455, 282), (1505, 275), (1555, 261), (1605, 239), (1655, 206), (1700, 160))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: (paint: fig-ink, thickness: 1.6pt))
  line(P(545, 643), P(1407, 166), stroke: fig-stroke)
  line(P(405, 170), P(1395, 170), stroke: dsh)
  line(P(405, 643), P(530, 643), stroke: dsh)
  line(P(545, 660), P(545, 840), stroke: dsh)
  line(P(1120, 340), P(1120, 838), stroke: dsh)
  line(P(1410, 180), P(1410, 838), stroke: dsh)
  for c in ((545, 643), (1407, 166)) { circle(P(c.at(0), c.at(1)), radius: 0.55, stroke: fig-stroke, fill: white) }
  T(517, 545, [Point 1])
  line(P(487, 572), P(535, 625), stroke: fig-thin-stroke, mark: (end: ">"))
  T(1525, 148, [Point 2])
  line(P(1465, 152), P(1425, 163), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-26 (p.70，通栏) 一百倍放大：曲线与切线在切点附近几乎重合。
// 坐标取自 300 dpi 扫描裁图（2081×1164 px）：49.5/50.0/50.5 s 在 x=423/1147/1847；
// 38.2…38.7 m 在 y=942/810/657/516/372/230。切线 (415,886)→(1850,133)；切点 (1132,510)；
// 曲线在切线下方，左右两侧偏离量分别按 1.09e-4·dx² 与 1.78e-4·dx² 像素（由两端点定）。
// ---------------------------------------------------------------------------
#let fig-5-26() = pxg(2081, 1164, 100%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(405, 82), P(405, 950), stroke: fig-stroke)
  line(P(405, 950), P(1850, 950), stroke: fig-stroke)
  for (lbl, y) in (("38.7", 230), ("38.6", 372), ("38.5", 516), ("38.4", 657), ("38.3", 810), ("38.2", 942)) { T(358, y, lbl) }
  for (lbl, x, y) in (("49.5", 423, 987), ("50.0", 1147, 985), ("50.5", 1847, 983)) { T(x, y, lbl) }
  V(240, 590, [Position x (meters)])
  T(1135, 1067, [Time (seconds)])

  let ty(x) = 886 - 0.525 * (x - 415)
  line(P(415, ty(415)), P(1850, ty(1850)), stroke: thick)
  let cv = range(0, 25).map(i => {
    let x = 415 + i * (1850 - 415) / 24
    let a = if x < 1132 { 1.09e-4 } else { 1.78e-4 }
    (x, ty(x) + a * calc.pow(x - 1132, 2))
  })
  line(..cv.map(c => P(c.at(0), c.at(1))), stroke: thick)
  circle(P(1132, 510), radius: 0.55, stroke: fig-stroke, fill: white)
  T(1372, 253, [Tangent])
  bezier(P(1450, 257), P(1555, 282), P(1490, 252), P(1530, 265), stroke: fig-thin-stroke, mark: (end: ">"))
  T(1375, 588, [Point of tangency])
  bezier(P(1200, 572), P(1145, 530), P(1180, 565), P(1160, 548), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-27 (p.70) 平均速度是端点连线（弦）的斜率：曲线上两点间的弦，
// 虚线标出 Δx 与 Δt。纵轴 Position x (meters)：0/10/20/30；横轴 Time (seconds)：0/20/40。
// 坐标取自 946×612 px 裁图：t=0 在 x=188，1 sec = 17.3 px；30/20/10/0 m 在 y=140/225/312/385。
// ---------------------------------------------------------------------------
#let fig-5-27() = pxg(946, 612, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(188, 80), P(188, 400), stroke: fig-stroke)
  line(P(188, 400), P(900, 400), stroke: fig-stroke)
  for (lbl, y) in (("30", 140), ("20", 225), ("10", 312), ("0", 385)) { T(150, y, lbl) }
  for (lbl, x) in (("0", 188), ("20", 535), ("40", 880)) { T(x, 440, lbl) }
  V(85, 260, [Position x (meters)])
  T(540, 523, [Time (seconds)])

  let cv = ((188, 333), (250, 322), (300, 305), (340, 285), (360, 270), (380, 250), (400, 222), (430, 190), (470, 155), (520, 130), (580, 112), (640, 102), (700, 98), (760, 92), (820, 82), (880, 55))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: thick)
  line(P(358, 270), P(703, 98), stroke: fig-stroke)
  line(P(228, 98), P(703, 98), stroke: dsh)
  line(P(228, 270), P(345, 270), stroke: dsh)
  line(P(358, 285), P(358, 360), stroke: dsh)
  line(P(705, 100), P(705, 360), stroke: dsh)
  T(275, 185, [$Delta x$])
  line(P(283, 158), P(283, 100), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(283, 220), P(283, 268), stroke: fig-thin-stroke)
  line(P(360, 315), P(490, 315), stroke: fig-thin-stroke)
  T(540, 318, [$Delta t$])
  line(P(585, 315), P(700, 315), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-28 (p.71) 从静止匀加速：直线 (0,0)→(10 s,50 mi/hr)，虚线标末点。
// 坐标取自 300 dpi 扫描裁图（961×652 px）：t=0 在 x=165，1 sec = 73.5 px；0/10/…/50 mi/hr 在 y=465…95（7.4 px 每 mi/hr）。
// ---------------------------------------------------------------------------
#let fig-5-28() = pxg(961, 652, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(165, 70), P(165, 465), stroke: fig-stroke)
  line(P(165, 465), P(920, 465), stroke: fig-stroke)
  for (lbl, y) in (("50", 95), ("40", 170), ("30", 243), ("20", 317), ("10", 390), ("0", 447)) { T(130, y, lbl) }
  for (lbl, x) in (("0", 165), ("2", 308), ("4", 455), ("6", 602), ("8", 750), ("10", 900)) { T(x, 500, lbl) }
  V(55, 255, [Velocity (mi/hr)])
  T(510, 558, [Time (seconds)])
  line(P(165, 462), P(897, 100), stroke: thick)
  line(P(205, 97), P(895, 97), stroke: dsh)
  line(P(895, 100), P(895, 420), stroke: dsh)
})

// ---------------------------------------------------------------------------
// Fig. 5-29 (p.71) 初速 10 mi/hr 匀加速：直线自 (0,10) 起；虚线读出 t=30 s 时的速度。
// 坐标取自 960×706 px 裁图：t=0 在 x=175，1 sec = 18 px；0/10/…/50 mi/hr 在 y=515…168（7.2 px 每 mi/hr）。
// ---------------------------------------------------------------------------
#let fig-5-29() = pxg(960, 706, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(175, 95), P(175, 523), stroke: fig-stroke)
  line(P(175, 523), P(920, 523), stroke: fig-stroke)
  for (lbl, y) in (("50", 168), ("40", 238), ("30", 310), ("20", 380), ("10", 452), ("0", 515)) { T(130, y, lbl) }
  for (lbl, x) in (("0", 175), ("10", 355), ("20", 537), ("30", 715), ("40", 895)) { T(x, 560, lbl) }
  V(60, 300, [Velocity (mi/hr)])
  T(522, 632, [Time (seconds)])
  line(P(175, 455), P(768, 98), stroke: thick)
  line(P(190, 130), P(700, 130), stroke: dsh)
  line(P(715, 130), P(715, 485), stroke: dsh)
})

// ---------------------------------------------------------------------------
// Fig. 5-30 (p.71) 负加速度（减速）：直线自 (0,40) 下降，越过 0 后速度为负。
// 坐标取自 955×722 px 裁图：t=0 在 x=178，1 sec = 8.9 px；50/40/…/−20 mi/hr 在 y=110/188/258/328/395/460/540/608。
// ---------------------------------------------------------------------------
#let fig-5-30() = pxg(955, 722, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(178, 55), P(178, 640), stroke: fig-stroke)
  line(P(178, 462), P(910, 462), stroke: fig-stroke)
  for (lbl, y) in (("50", 110), ("40", 188), ("30", 258), ("20", 328), ("10", 395), ("0", 460), ("-10", 540), ("-20", 608)) { T(135, y, lbl) }
  for (lbl, x) in (("0", 178), ("10", 262), ("20", 350), ("30", 437), ("40", 525), ("50", 620), ("60", 713)) { T(x, 500, lbl) }
  V(60, 300, [Velocity (mi/hr)])
  T(535, 583, [Time (seconds)])
  line(P(178, 187), P(870, 513), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-31 (p.72) (a)(b) 上下两幅：速度曲线上取两点作切线，Δt=20 s、Δv=30 m/sec。
// (a) 切点处切线正斜率（加速）；(b) 负斜率（减速）。
// 坐标取自 300 dpi 扫描裁图（957×1451 px，两幅灰底板上下叠放）：(a) t=0 在 x=130，1 sec = 18.1 px，
// 0…50 m/sec 在 y=538…208；(b) t=0 在 x=152，1 sec = 17.9 px，0…50 m/sec 在 y=1250…918。
// ---------------------------------------------------------------------------
#let fig-5-31() = pxg(957, 1451, 46%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hv = rot(90deg, text(size: fig-font-size)[Velocity (m/sec)])

  // ---- (a) ----
  line(P(130, 170), P(130, 543), stroke: fig-stroke)
  line(P(130, 543), P(920, 543), stroke: fig-stroke)
  for (lbl, y) in (("50", 208), ("40", 273), ("30", 343), ("20", 408), ("10", 475), ("0", 538)) { T(98, y, lbl) }
  for (lbl, x) in (("0", 130), ("10", 308), ("20", 495), ("30", 677), ("40", 855)) { T(x, 577, lbl) }
  V(35, 320, [Velocity (m/sec)])
  T(500, 633, [Time (seconds)])
  T(65, 650, [(a)])
  line(P(208, 468), P(770, 152), stroke: fig-stroke)
  catmull(P(345, 455), P(360, 425), P(375, 400), P(395, 385), P(425, 375), P(445, 360), P(465, 335), P(480, 315), P(500, 305), P(540, 303), P(590, 298), P(630, 290), P(670, 270), P(700, 245), P(722, 225), tension: 0.5, stroke: thick)
  line(P(308, 80), P(308, 405), stroke: dsh)
  line(P(672, 85), P(672, 200), stroke: dsh)
  line(P(325, 410), P(825, 410), stroke: dsh)
  line(P(690, 208), P(830, 208), stroke: dsh)
  for c in ((308, 408), (672, 208)) { circle(P(c.at(0), c.at(1)), radius: 0.7, stroke: fig-stroke, fill: white) }
  T(278, 383, [1])
  T(692, 160, [2])
  line(P(308, 135), P(370, 135), stroke: fig-thin-stroke)
  T(495, 133, [$Delta t$ = 20 sec])
  line(P(608, 135), P(672, 135), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(772, 410), P(772, 320), stroke: fig-thin-stroke)
  line(P(772, 285), P(772, 208), stroke: fig-thin-stroke, mark: (end: ">"))
  T(800, 300, [$Delta v$ = 30 m/sec])

  // ---- (b) ----
  line(P(152, 870), P(152, 1258), stroke: fig-stroke)
  line(P(152, 1258), P(910, 1258), stroke: fig-stroke)
  for (lbl, y) in (("50", 918), ("40", 985), ("30", 1053), ("20", 1122), ("10", 1190), ("0", 1250)) { T(112, y, lbl) }
  for (lbl, x) in (("0", 152), ("10", 335), ("20", 515), ("30", 695), ("40", 872)) { T(x, 1302, lbl) }
  V(50, 1060, [Velocity (m/sec)])
  T(515, 1372, [Time (seconds)])
  T(65, 1345, [(b)])
  line(P(475, 897), P(905, 1145), stroke: fig-stroke)
  catmull(P(460, 930), P(480, 955), P(510, 980), P(540, 995), P(580, 1008), P(620, 1013), P(660, 1015), P(695, 1025), P(720, 1050), P(740, 1078), P(770, 1085), P(800, 1105), P(820, 1130), P(835, 1165), tension: 0.5, stroke: thick)
  line(P(335, 918), P(515, 918), stroke: dsh)
  line(P(325, 1125), P(870, 1125), stroke: dsh)
  line(P(515, 850), P(515, 918), stroke: dsh)
  line(P(870, 845), P(870, 1125), stroke: dsh)
  line(P(368, 918), P(368, 1030), stroke: fig-stroke)
  line(P(515, 882), P(568, 882), stroke: fig-thin-stroke)
  T(700, 880, [$Delta t$ = 20 sec])
  line(P(810, 882), P(868, 882), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(368, 1070), P(368, 1125), stroke: fig-thin-stroke, mark: (end: ">"))
  T(385, 1050, [$Delta v$ = #sym.minus 30 m/sec])
})

// ---------------------------------------------------------------------------
// Fig. 5-32 (p.73) 匀加速 v-t 图：梯形阴影为位移，右侧标 v_f - v_i，底部标 t。
// 坐标取自 300 dpi 扫描裁图（926×754 px）：直线 (158,362)→(905,60)；v_i、v_f 虚线在 y=277/125；
// 阴影自 t_i（x=372）到 t_f（x=752），底边 y=595。
// ---------------------------------------------------------------------------
#let fig-5-32() = pxg(926, 754, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  V(60, 330, [Velocity])
  T(500, 697, [Time (t)])
  line(P(372, 595), P(372, 277), P(752, 125), P(752, 595), close: true, fill: shade, stroke: none)
  line(P(158, 362), P(905, 60), stroke: thick)
  line(P(155, 125), P(898, 125), stroke: dsh)
  line(P(155, 277), P(898, 277), stroke: dsh)
  line(P(375, 350), P(548, 350), stroke: fig-thin-stroke)
  T(570, 352, [t])
  line(P(590, 350), P(755, 350), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(820, 170), P(820, 125), stroke: fig-thin-stroke, mark: (end: ">"))
  T(835, 208, [$v_f - v_i$])
  line(P(820, 225), P(820, 272), stroke: fig-thin-stroke)
  T(115, 130, [$v_f$])
  T(115, 283, [$v_i$])
  T(380, 632, [$t_i$])
  T(760, 632, [$t_f$])
})

// ---------------------------------------------------------------------------
// Fig. 5-33 (p.74) 一般 v-t 曲线：t1 处切线（斜率＝瞬时加速度）与弦（v1→v2 / t1→t2），
// 右侧阴影为 t_i 到 t_f 的曲线下面积。坐标取自 957×734 px 裁图。
// ---------------------------------------------------------------------------
#let fig-5-33() = pxg(957, 734, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  V(60, 330, [Velocity])
  T(505, 648, [Time])
  line(P(155, 567), P(905, 567), stroke: fig-thin-stroke)
  let cv = ((157, 510), (200, 503), (240, 490), (270, 470), (300, 430), (330, 375), (355, 345), (380, 330), (410, 322), (440, 330), (480, 355), (520, 385), (560, 408), (600, 420), (640, 420), (680, 405), (720, 380), (760, 345), (800, 305), (840, 255), (870, 215), (905, 165))
  line(P(608, 560), P(608, 420), P(640, 420), P(680, 405), P(720, 380), P(760, 345), P(760, 560), close: true, fill: shade, stroke: none)
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: thick)
  line(P(245, 432), P(540, 168), stroke: fig-stroke)
  line(P(160, 168), P(540, 168), stroke: dsh)
  line(P(160, 433), P(245, 433), stroke: dsh)
  line(P(245, 432), P(245, 570), stroke: dsh)
  line(P(357, 345), P(357, 570), stroke: dsh)
  line(P(542, 170), P(542, 570), stroke: dsh)
  T(130, 170, [$v_2$])
  T(130, 437, [$v_1$])
  T(135, 558, [0])
  for (x, lbl) in ((250, [$t_1$]), (360, [t]), (545, [$t_2$]), (612, [$t_i$]), (755, [$t_f$])) { T(x, 590, lbl) }
})

// ---------------------------------------------------------------------------
// Fig. 5-34 (p.75) 由 position-time 曲线求速度：割线 (t1,x1)→(t2,x2)；
// 虚线直角标出 x1、x2、t1、t2。坐标取自 951×560 px 裁图。
// ---------------------------------------------------------------------------
#let fig-5-34() = pxg(951, 560, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  V(68, 225, [Position x])
  T(430, 482, [Time])
  line(P(170, 70), P(170, 385), stroke: fig-thin-stroke)
  line(P(170, 385), P(870, 385), stroke: fig-thin-stroke)
  let cv = ((190, 335), (215, 310), (240, 275), (270, 235), (300, 215), (350, 203), (400, 193), (440, 198), (480, 225), (520, 240), (570, 240), (620, 228), (660, 210), (700, 180), (730, 135), (760, 100), (800, 75), (838, 72))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: thick)
  line(P(510, 288), P(822, 133), stroke: fig-stroke)
  line(P(170, 132), P(820, 132), stroke: dsh)
  line(P(170, 288), P(510, 288), stroke: dsh)
  line(P(510, 288), P(510, 385), stroke: dsh)
  line(P(822, 132), P(822, 385), stroke: dsh)
  T(125, 122, [$x_2$])
  T(125, 288, [$x_1$])
  T(520, 432, [$t_1$])
  T(828, 432, [$t_2$])
})

// ---------------------------------------------------------------------------
// Fig. 5-35 (p.76, For Problem 5) (a)(b)(c) 三幅速度-时间小图，轴上只有 +/0/- 与 tf。
// (a) 速度由正穿零变负；(b) 三角脉冲（正）；(c) V 形速度（恒正）。
// ---------------------------------------------------------------------------
#let fig-5-35() = fig-canvas(100, 38, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let y0 = 19
  let panel(ox, tag, tf, body) = {
    line((ox, y0 - 11.7), (ox, y0 + 11.7), stroke: fig-stroke)
    line((ox, y0), (ox + 20, y0), stroke: fig-stroke)
    line((ox + tf, y0 - 1), (ox + tf, y0 + 1.5), stroke: fig-stroke)
    content((ox + 2.5, y0 + 12.2), text(size: fig-font-size)[+])
    content((ox - 1.5, y0 - 12.2), text(size: fig-font-size)[#sym.minus])
    content((ox - 2.5, y0), text(size: fig-font-size)[0])
    content((ox + tf, y0 - 3.5), text(size: fig-font-size)[$t_f$])
    content((ox + 17.5, y0 + 2.5), text(size: fig-font-size)[Time])
    content((ox - 5, y0), rot(90deg, text(size: fig-font-size)[Velocity]))
    content((ox - 5, y0 + 12.2), text(size: fig-font-size)[#tag])
    body
  }
  panel(14, "(a)", 13.0, line((14, y0 + 6.5), (14 + 13.0, y0 - 6.5), stroke: fig-stroke))
  panel(46, "(b)", 13.6, line((46, y0), (46 + 6.7, y0 + 6.7), (46 + 13.6, y0), stroke: fig-stroke))
  panel(78, "(c)", 12.5, line((78, y0 + 6.3), (78 + 6.0, y0), (78 + 12.5, y0 + 6.5), stroke: fig-stroke))
})

// ---------------------------------------------------------------------------
// Fig. 5-36 (p.76, For Problem 7) 网格纸上的速度曲线，趋向 70 mi/hr。
// 纵轴 Velocity (mi/hr)：0…80（每 10）；横轴 Time (hours)：0.00…0.18（每 0.02）。
// 坐标取自 300 dpi 扫描裁图（1538×738 px）：t=0 在 x=148，0.02 hr = 150.2 px；80/70/…/0 mi/hr 在 y=20…610（74.4 px 每 10）；
// 曲线先陡后缓，约 0.09 hr 起平于 69 mi/hr（原书网格纸另有细格线，此处只画每 10 mi/hr、每 0.02 hr 的主格线）。
// ---------------------------------------------------------------------------
#let fig-5-36() = pxg(1538, 738, 85%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for (lbl, y) in (("80", 20), ("70", 98), ("60", 170), ("50", 245), ("40", 318), ("30", 395), ("20", 470), ("10", 545), ("0", 610)) {
    line(P(148, y + 1), P(1500, y + 1), stroke: fig-thin-stroke)
    T(118, y, lbl)
  }
  for i in range(10) {
    let x = 148 + i * 150.2
    line(P(x, 20), P(x, 611), stroke: fig-thin-stroke)
    T(x, 650, ("0.00", "0.02", "0.04", "0.06", "0.08", "0.10", "0.12", "0.14", "0.16", "0.18").at(i))
  }
  line(P(148, 20), P(148, 611), stroke: fig-stroke)
  line(P(148, 611), P(1500, 611), stroke: fig-stroke)
  V(35, 330, [Velocity (mi/hr)])
  T(820, 703, [Time (hours)])
  let cv = ((148, 622), (180, 578), (210, 535), (240, 495), (270, 455), (300, 420), (330, 385), (360, 350), (390, 320), (420, 298), (450, 272), (480, 250), (510, 232), (540, 214), (570, 198), (600, 184), (640, 166), (680, 146), (720, 130), (760, 118), (800, 110), (840, 105), (880, 103), (940, 103), (1500, 103))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-37 (p.76, For Problem 8) 车 A 自静止匀加速，到 0.010 hr 达 60 mi/hr 后匀速；车 B 以 40 mi/hr 匀速。
// 坐标取自 1626×638 px 裁图：t=0 在 x=230，0.002 hr = 143.5 px；0…80 mi/hr 在 y=465…48（约 5.2 px 每 mi/hr）。
// ---------------------------------------------------------------------------
#let fig-5-37() = pxg(1626, 638, 90%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(230, 5), P(230, 482), stroke: fig-stroke)
  line(P(230, 482), P(1580, 482), stroke: fig-stroke)
  for (lbl, y) in (("80", 48), ("70", 100), ("60", 150), ("50", 208), ("40", 265), ("30", 318), ("20", 370), ("10", 420), ("0", 465)) {
    T(180, y, lbl)
    line(P(230, y + 2), P(265, y + 2), stroke: fig-stroke)
  }
  for i in range(19) {
    let x = 230 + i * 72.2
    line(P(x, 482), P(x, 482 - (if calc.even(i) { 42 } else { 22 })), stroke: fig-stroke)
  }
  for (lbl, x) in (("0.000", 225), ("0.002", 370), ("0.004", 513), ("0.006", 665), ("0.008", 818), ("0.010", 950), ("0.012", 1095), ("0.014", 1238), ("0.016", 1380), ("0.018", 1530)) { T(x, 525, lbl) }
  V(30, 250, [Velocity (mi/hr)])
  T(890, 595, [Time (hours)])
  line(P(230, 482), P(950, 155), P(1610, 155), stroke: thick)
  line(P(230, 265), P(1610, 268), stroke: thick)
  T(1245, 100, [car A])
  bezier(P(1305, 95), P(1368, 150), P(1355, 95), P(1368, 125), stroke: fig-thin-stroke, mark: (end: ">"))
  T(1245, 212, [car B])
  bezier(P(1305, 208), P(1345, 262), P(1335, 208), P(1345, 235), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 5-38 (p.77, For Problem 10) 平行四边形状 position-time 折线（右斜边向左下，时间为倒退的疑点）。
// 纵轴 Position (miles)：0/25/50；横轴 Time (hours)：0/1/2/3。
// 坐标取自 851×662 px 裁图：t=0 在 x=155，1 hr = 196 px；50/25/0 mi 在 y=97/297/495。
// ---------------------------------------------------------------------------
#let fig-5-38() = pxg(851, 662, 50%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line(P(155, 10), P(155, 497), stroke: fig-stroke)
  line(P(155, 497), P(830, 497), stroke: fig-stroke)
  for (lbl, y) in (("50", 100), ("25", 303), ("0", 490)) { T(118, y, lbl) }
  line(P(155, 97), P(185, 97), stroke: fig-stroke)
  line(P(155, 297), P(185, 297), stroke: fig-stroke)
  for (lbl, x) in (("0", 155), ("1", 352), ("2", 548), ("3", 745)) {
    T(x, 540, lbl)
    line(P(x, 497), P(x, 470), stroke: fig-thin-stroke)
  }
  V(40, 355, [Position (miles)])
  T(455, 617, [Time (hours)])
  line(P(155, 495), P(355, 97), P(747, 97), P(550, 495), P(155, 495), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-39 (p.78, For Problem 12) (a)(b)(c)(d) 四幅小图，求斜率。
// (a) Position-Time（miles/hours）；(b) Position-Time（无单位标，0–6/0–6）；
// (c) Position-Gasoline consumed（miles/gallons）；(d) Weight-Weeks of dieting（pounds/weeks）。
// 坐标取自 300 dpi 扫描裁图（1776×1538 px）；四幅各自量取，线与虚线端点取自扫描。
// ---------------------------------------------------------------------------
#let fig-5-39() = pxg(1776, 1538, 80%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let tk(x0, y0, x1, y1) = line(P(x0, y0), P(x1, y1), stroke: fig-stroke)

  // ---- (a) Position (miles) vs Time (hours) ----
  tk(203, 55, 203, 648); tk(203, 648, 838, 648)
  for (lbl, y) in (("60", 102), ("50", 188), ("40", 285), ("30", 375), ("20", 468), ("10", 555), ("0", 636)) { T(152, y, lbl) }
  for y in (97, 190, 283, 375, 467, 555) { tk(203, y, 240, y) }
  for (lbl, x) in (("0.00", 203), ("0.20", 318), ("0.40", 432), ("0.60", 546), ("0.80", 662), ("1.00", 783)) { T(x, 688, lbl) }
  for x in (320, 431, 545, 659, 775) { tk(x, 648, x, 608) }
  V(28, 370, [Position (miles)])
  T(497, 760, [Time (hours)])
  T(260, 35, [(a)])
  line(P(205, 647), P(775, 100), stroke: thick)
  line(P(205, 97), P(775, 97), stroke: dsh)
  line(P(775, 105), P(775, 645), stroke: dsh)

  // ---- (b) ----
  tk(977, 55, 977, 695); tk(977, 695, 1776, 695)
  for (lbl, y) in (("6", 100), ("5", 195), ("4", 292), ("3", 388), ("2", 485), ("1", 582), ("0", 680)) { T(938, y, lbl) }
  for y in (197, 297, 395, 590) { tk(977, y, 1015, y) }
  for (lbl, x) in (("0", 983), ("1", 1103), ("2", 1226), ("3", 1348), ("4", 1470), ("5", 1592), ("6", 1713)) { T(x, 742, lbl) }
  for x in (1100, 1225, 1345, 1467, 1590, 1713) { tk(x, 695, x, 657) }
  T(1040, 35, [(b)])
  line(P(980, 490), P(1712, 100), stroke: thick)
  line(P(980, 97), P(1710, 97), stroke: dsh)
  line(P(1712, 105), P(1712, 695), stroke: dsh)

  // ---- (c) Position (miles) vs Gasoline consumed (gallons) ----
  tk(203, 840, 203, 1392); tk(203, 1392, 795, 1392)
  for (lbl, y) in (("50", 890), ("40", 990), ("30", 1090), ("20", 1190), ("10", 1293), ("0", 1380)) { T(155, y, lbl) }
  for y in (887, 988, 1088, 1188, 1292) { tk(203, y, 240, y) }
  for (lbl, x) in (("0", 203), ("1", 382), ("2", 562), ("3", 740)) { T(x, 1432, lbl) }
  for x in (382, 561, 740) { tk(x, 1392, x, 1362) }
  V(25, 1160, [Position (miles)])
  T(485, 1500, [Gasoline consumed (gallons)])
  T(258, 800, [(c)])
  line(P(205, 1392), P(740, 940), stroke: thick)
  line(P(210, 940), P(740, 940), stroke: dsh)
  line(P(740, 945), P(740, 1392), stroke: dsh)

  // ---- (d) Weight (pounds) vs Weeks of dieting ----
  tk(1102, 862, 1102, 1395); tk(1102, 1395, 1685, 1395)
  for (lbl, y) in (("200", 910), ("195", 1152), ("190", 1387)) { T(1035, y, lbl) }
  for y in (910, 1152) { tk(1102, y, 1150, y) }
  for y in (958, 1006, 1055, 1103, 1200, 1248, 1296, 1343) { tk(1102, y, 1125, y) }
  for (lbl, x) in (("0", 1103), ("1", 1242), ("2", 1373), ("3", 1508), ("4", 1645)) { T(x, 1432, lbl) }
  for (x, h) in ((1167, 25), (1238, 42), (1303, 25), (1372, 42), (1440, 25), (1507, 42), (1577, 25), (1648, 42)) { tk(x, 1395, x, 1395 - h) }
  V(935, 1140, [Weight (pounds)])
  T(1375, 1500, [Weeks of dieting])
  T(1160, 800, [(d)])
  line(P(1102, 912), P(1440, 1392), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-40 (p.78, For Problem 13) position-time 折线：0–0.50 hr 缓升，0.50–1.00 hr 变陡。
// 坐标取自 1688×812 px 裁图：t=0 在 x=185，0.10 hr = 143.5 px；0…60 mi 在 y=647…42。拐点 (903,510)，终点 (1618,203)。
// ---------------------------------------------------------------------------
#let fig-5-40() = pxg(1688, 812, 90%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dsh = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  line(P(185, 5), P(185, 665), stroke: fig-stroke)
  line(P(185, 665), P(1688, 665), stroke: fig-stroke)
  for (lbl, y) in (("60", 42), ("50", 145), ("40", 250), ("30", 355), ("20", 458), ("10", 560), ("0", 647)) { T(140, y, lbl) }
  for y in (42, 147, 250, 355, 457, 558) { line(P(185, y), P(220, y), stroke: fig-stroke) }
  for (i, lbl) in ("0.00", "0.10", "0.20", "0.30", "0.40", "0.50", "0.60", "0.70", "0.80", "0.90", "1.00").enumerate() {
    T(178 + i * 144, 702, lbl)
    if i > 0 { line(P(185 + i * 143.3, 665), P(185 + i * 143.3, 635), stroke: fig-stroke) }
  }
  V(28, 375, [Position (miles)])
  T(915, 785, [Time (hours)])
  line(P(190, 662), P(903, 510), P(1618, 203), stroke: thick)
  line(P(190, 200), P(1618, 200), stroke: dsh)
  line(P(190, 510), P(903, 510), stroke: dsh)
  line(P(903, 510), P(903, 660), stroke: dsh)
  line(P(1618, 205), P(1618, 660), stroke: dsh)
})

// ---------------------------------------------------------------------------
// Fig. 5-41 (p.79, For Problem 14) 网格上自行车往返 position-time 折线，峰值 5 miles。
// 坐标取自 1600×638 px 裁图：t=0 在 x=145，0.2 hr = 179 px；0…5 mi 在 y=478…28（约 90 px 每 mi）。
// ---------------------------------------------------------------------------
#let fig-5-41() = pxg(1600, 638, 90%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for (lbl, y) in (("5", 35), ("4", 120), ("3", 213), ("2", 303), ("1", 388), ("0", 470)) { T(115, y, lbl) }
  let ys = (28, 115, 208, 298, 390, 478)
  for y in ys { line(P(145, y), P(1583, y), stroke: fig-stroke) }
  for (i, lbl) in ("0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4", "1.6").enumerate() {
    let x = 145 + i * 179.2
    line(P(x, 28), P(x, 478), stroke: fig-stroke)
    T(x + 2, 520, lbl)
  }
  V(35, 258, [Position (miles)])
  T(870, 607, [Time (hours)])
  let cv = ((145, 470), (170, 466), (190, 450), (505, 208), (540, 150), (575, 95), (600, 50), (625, 28), (860, 28), (1042, 105), (1285, 208), (1300, 215), (1340, 270), (1400, 355), (1440, 410), (1470, 450), (1490, 470), (1515, 478))
  line(..cv.map(c => P(c.at(0), c.at(1))), stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-42 (p.79, For Problem 16) 网格上 position-time 曲线（求最大速度等）。
// 纵轴 Position (miles)：0…60（每 10）；横轴 Time (hours)：0…2.20，标数每 0.50。
// 坐标取自 1552×650 px 裁图：竖格线每 0.1 hr = 55.95 px，t=0 在 x=265；0…60 mi 在 y=498…72（71 px 每 10 mi）。
// ---------------------------------------------------------------------------
#let fig-5-42() = pxg(1552, 650, 90%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for i in range(7) { line(P(265, 498 - i * 71), P(1545, 498 - i * 71), stroke: fig-stroke) }
  for i in range(23) { line(P(265 + i * 55.95, 10), P(265 + i * 55.95, 498), stroke: fig-stroke) }
  for (lbl, y) in (("60", 75), ("50", 148), ("40", 215), ("30", 290), ("20", 358), ("10", 430), ("0", 488)) { T(215, y, lbl) }
  for (lbl, x) in (("0.00", 262), ("0.50", 540), ("1.00", 820), ("1.50", 1100), ("2.00", 1380)) { T(x, 545, lbl) }
  V(30, 250, [Position (miles)])
  T(830, 620, [Time (hours)])
  let cv = ((265, 498), (300, 498), (340, 495), (380, 485), (420, 468), (450, 440), (480, 405), (505, 365), (530, 320), (555, 285), (580, 265), (610, 258), (650, 250), (700, 240), (750, 230), (800, 215), (850, 200), (900, 190), (950, 178), (1000, 165), (1050, 152), (1100, 140), (1140, 132), (1180, 130), (1230, 136))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: thick)
})

// ---------------------------------------------------------------------------
// Fig. 5-43 (p.80, For Problem 21) 网格上速度曲线：自 0 升至约 100 m/sec（t≈48 s），再降到约 68（t≈75 s）后回升到约 78（t=90 s）。
// 纵轴 Velocity (m/sec)：0…120（每 20）；横轴 Time (seconds)：0…100（每 10）。
// 坐标取自 300 dpi 扫描裁图（913×713 px）：t=0 在 x=148，10 sec = 71.8 px；0/20/…/120 m/sec 在 y=570/483/397/310/225/137/50。
// ---------------------------------------------------------------------------
#let fig-5-43() = pxg(913, 713, 60%, (P, T, V) => {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for i in range(7) { line(P(148, 570 - i * 86.7), P(895, 570 - i * 86.7), stroke: fig-stroke) }
  for i in range(11) { line(P(148 + i * 72.2, 20), P(148 + i * 72.2, 570), stroke: fig-stroke) }
  for (lbl, y) in (("120", 45), ("100", 135), ("80", 222), ("60", 308), ("40", 392), ("20", 480), ("0", 560)) { T(100, y, lbl) }
  for (lbl, x) in (("0", 148), ("10", 218), ("20", 285), ("30", 355), ("40", 428), ("50", 503), ("60", 575), ("70", 645), ("80", 718), ("90", 792), ("100", 870)) { T(x, 608, lbl) }
  V(28, 330, [Velocity (m/sec)])
  T(495, 675, [Time (seconds)])
  let cv = ((148, 570), (160, 540), (180, 490), (200, 430), (220, 385), (250, 330), (280, 285), (320, 235), (360, 195), (400, 168), (440, 150), (480, 140), (510, 142), (540, 155), (570, 185), (590, 210), (610, 235), (640, 260), (670, 272), (700, 272), (740, 262), (770, 245), (795, 228))
  catmull(..cv.map(c => P(c.at(0), c.at(1))), tension: 0.5, stroke: thick)
})
