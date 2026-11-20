// Ch.26 (Electric Charge and Electric Force) CeTZ 线条图 —— p.468–p.480。
// 照片类另存 fig26-*.png 灰度位图（26 - 1/2a-d/3/7a-c/12/14/15/17/18/19/20/22/23/27）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz
#let trotate = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 验电器简笔：瓶身 + 旋钮 + 两片叶
#let electroscope(x, y, spread: 5, sign: none) = {
  cetz.draw.line((x - 8, y), (x - 8, y - 16), (x + 8, y - 16), (x + 8, y), stroke: fig-stroke)
  cetz.draw.line((x, y), (x, y + 5), stroke: fig-stroke)
  cetz.draw.circle((x, y + 6), radius: 1.6, stroke: fig-stroke)
  cetz.draw.line((x, y), (x - spread, y - 13), stroke: fig-stroke)
  cetz.draw.line((x, y), (x + spread, y - 13), stroke: fig-stroke)
  if sign != none { lab((x, y + 10), sign) }
}

// ---------------------------------------------------------------------------
// Fig. 26-4 (p.468) 验电器：带电金属球接触旋钮前后。
// ---------------------------------------------------------------------------
#let fig-26-4() = fig-canvas(90, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  electroscope(24, 30, spread: 6, sign: [$+$])
  lab((24, 3), [(a)])
  electroscope(66, 30, spread: 3, sign: [$+$])
  circle((78, 36), radius: 2.5, stroke: fig-stroke)
  lab((66, 3), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 26-5 (p.468) 手持石墨棒接触验电器旋钮。
// ---------------------------------------------------------------------------
#let fig-26-5() = fig-canvas(90, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  electroscope(45, 32, spread: 5)
  line((45, 38), (62, 30), stroke: fig-stroke)
  circle((62, 30), radius: 3, stroke: fig-stroke)
  lab((70, 34), [graphite])
  line((24, 22), (32, 30), stroke: fig-stroke)
  lab((16, 28), [hand])
})

// ---------------------------------------------------------------------------
// Fig. 26-6 (p.469) 静电感应三幅：两金属棒接触/分开/移走带电体。
// ---------------------------------------------------------------------------
#let fig-26-6() = fig-canvas(140, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for i in range(0, 3) {
    let ox = i * 46
    rect((ox+8, 20), (ox+38, 26), fill: shade, stroke: fig-stroke)
    line((ox+23, 20), (ox+23, 26), stroke: fig-thin-stroke)
    lab((ox+12, 29), [$−$])
    lab((ox+30, 29), [$+$])
    circle((ox+40, 36), radius: 2.5, fill: shade, stroke: fig-stroke)
    lab((ox+42, 39), [$+$])
    lab((ox+23, 4), if i==0 {[(a)]} else if i==1 {[(b)]} else {[(c)]})
  }
})

// ---------------------------------------------------------------------------
// Fig. 26-8 (p.471) 验电器检验电荷符号：(a) 张开更大；(b) 系列变化。
// ---------------------------------------------------------------------------
#let fig-26-8() = fig-canvas(130, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  electroscope(28, 32, spread: 10, sign: [$+$])
  circle((44, 36), radius: 2.5, fill: shade, stroke: fig-stroke)
  lab((40, 40), [$+$])
  lab((28, 4), [(a)])
  for i in range(0, 3) {
    let x = 72 + i * 20
    electroscope(x, 32, spread: 9 - i*4)
    lab((x+8, 38), [$−$])
    lab((x, 4), [(b)])
  }
})

// ---------------------------------------------------------------------------
// Fig. 26-9 (p.471) 带正电棒吸引中性导体。
// ---------------------------------------------------------------------------
#let fig-26-9() = fig-canvas(90, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((10, 20), (34, 20), stroke: fig-stroke, mark: (end: ">"))
  lab((16, 25), [$A$])
  for x in (18, 24, 30) { lab((x, 29), [$+$]) }
  rect((52, 12), (76, 28), fill: shade, stroke: fig-stroke)
  for x in (55, 60, 65) { lab((x, 9), [$+$]) }
  for x in (68, 73) { lab((x, 32), [$−$]) }
  circle((80, 20), radius: 2, stroke: fig-stroke)
  line((76, 20), (79, 20), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 26-10 (p.471) 带正电棒吸引中性绝缘体（分子电荷位移）。
// ---------------------------------------------------------------------------
#let fig-26-10() = fig-canvas(90, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((10, 20), (32, 20), stroke: fig-stroke, mark: (end: ">"))
  for x in (16, 22, 28) { lab((x, 26), [$+$]) }
  rect((48, 8), (80, 32), stroke: fig-stroke)
  for j in range(0, 3) {
    for i in range(0, 3) {
      let x = 54 + i*10
      let y = 12 + j*8
      circle((x - 1.5, y), radius: 1.2, fill: fig-ink, stroke: none)
      circle((x+2.5, y), radius: 1.2, stroke: fig-stroke)
    }
  }
  lab((64, 36), [insulator])
})

// ---------------------------------------------------------------------------
// Fig. 26-11 (p.472) 金属壳验电器剖面：外电荷在壳内被屏蔽。
// ---------------------------------------------------------------------------
#let fig-26-11() = fig-canvas(95, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((26, 8), (70, 40), stroke: fig-stroke, fill: none)
  line((48, 16), (48, 34), stroke: fig-stroke)
  circle((48, 38), radius: 1.6, stroke: fig-stroke)
  line((48, 16), (42, 24), stroke: fig-stroke)
  line((48, 16), (54, 24), stroke: fig-stroke)
  for x in (30, 34, 38) { lab((x, 12), [$+$]) }
  for x in (60, 64, 68) { lab((x, 36), [$−$]) }
  circle((82, 24), radius: 2.5, fill: shade, stroke: fig-stroke)
  lab((82, 30), [$A$])
  lab((14, 24), [insulating sleeve])
  lab((48, 4), [no change here when A is removed])
})

// ---------------------------------------------------------------------------
// Fig. 26-13 (p.472) 辐射剂量计剖面：细导线 + 透镜 + 刻度。
// ---------------------------------------------------------------------------
#let fig-26-13() = fig-canvas(90, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((20, 6), (72, 40), stroke: fig-stroke)
  line((30, 12), (30, 34), stroke: fig-stroke)
  line((30, 20), (62, 20), stroke: fig-thin-stroke)
  circle((62, 20), radius: 3, stroke: fig-stroke)
  line((52, 8), (52, 38), stroke: fig-thin-stroke)
  lab((52, 42), [glass scale])
  lab((10, 32), [stem])
  lab((28, 4), [insulator])
  lab((40, 24), [conducting thread])
  lab((66, 14), [lens])
  lab((72, 4), [case])
})

// ---------------------------------------------------------------------------
// Fig. 26-16 (p.474) 圆形验电器内正负离子向相反电极漂移。
// ---------------------------------------------------------------------------
#let fig-26-16() = fig-canvas(80, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  circle((40, 28), radius: 22, stroke: fig-stroke)
  line((40, 6), (40, 50), stroke: fig-stroke)
  circle((40, 50), radius: 1.6, stroke: fig-stroke)
  for i in range(0, 5) {
    let x = 26 + i*7
    let y = 14 + calc.rem(i, 2)*4
    lab((x, y), [$+$])
    lab((x+2, y - 6), [$−$])
  }
  line((26, 40), (26, 32), mark: (end: ">"), stroke: fig-thin-stroke)
  line((54, 16), (54, 24), mark: (end: ">"), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 26-21 (p.477) 液体导电装置：烧杯、极板、电流计、电池。
// ---------------------------------------------------------------------------
#let fig-26-21() = fig-canvas(120, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((12, 8), (42, 34), stroke: fig-stroke)
  line((12, 26), (42, 26), stroke: fig-thin-stroke)
  rect((18, 14), (21, 30), fill: shade, stroke: fig-stroke)
  rect((33, 14), (36, 30), fill: shade, stroke: fig-stroke)
  lab((18, 11), [$−$])
  lab((33, 11), [$+$])
  lab((26, 20), [$+$])
  lab((29, 17), [$−$])
  // 电流计
  circle((66, 22), radius: 8, stroke: fig-stroke)
  lab((66, 22), [G])
  line((42, 32), (58, 26), stroke: fig-stroke)
  line((74, 26), (94, 32), stroke: fig-stroke)
  // 电池
  line((94, 10), (94, 34), stroke: fig-stroke)
  line((100, 14), (100, 30), stroke: fig-thin-stroke)
  lab((94, 4), [battery])
  lab((66, 4), [meter])
})

// ---------------------------------------------------------------------------
// Fig. 26-24 (p.479) 电子枪：开孔圆柱 + 玻璃管 + 荧光屏亮点。
// ---------------------------------------------------------------------------
#let fig-26-24() = fig-canvas(110, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((16, 14), (30, 26), stroke: fig-stroke)
  circle((30, 20), radius: 2, stroke: fig-stroke)
  lab((30, 29), [hole])
  line((30, 14), (74, 10), stroke: fig-stroke)
  line((30, 26), (74, 30), stroke: fig-stroke)
  arc((88, 20), radius: 12, start: 250deg, stop: 110deg, stroke: fig-stroke)
  circle((86, 20), radius: 1.5, fill: fig-ink, stroke: none)
  lab((94, 29), [bright spot])
  lab((22, 6), [cylinder])
})

// ---------------------------------------------------------------------------
// Fig. 26-25 (p.480) 电子枪 + 一对水平偏转板作静电计。
// ---------------------------------------------------------------------------
#let fig-26-25() = fig-canvas(120, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  circle((18, 24), radius: 8, stroke: fig-stroke)
  line((26, 24), (86, 24), stroke: dashy)
  line((40, 30), (70, 30), stroke: fig-stroke)
  line((40, 18), (70, 18), stroke: fig-stroke)
  lab((54, 34), [$+$])
  lab((54, 14), [$−$])
  arc((96, 24), radius: 12, start: 250deg, stop: 110deg, stroke: fig-stroke)
  circle((92, 28), radius: 1.5, fill: fig-ink, stroke: none)
  circle((92, 24), radius: 1.2, stroke: fig-stroke)
  lab((62, 42), [deflecting plates])
  lab((100, 32), [bright spot])
  lab((70, 6), [position when no charge])
})

// ---------------------------------------------------------------------------
// Fig. 26-26 (p.480) 示波管的第二对偏转板（水平扫描）。
// ---------------------------------------------------------------------------
#let fig-26-26() = fig-canvas(120, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  circle((18, 23), radius: 8, stroke: fig-stroke)
  line((26, 23), (88, 23), stroke: dashy)
  line((34, 30), (58, 30), stroke: fig-stroke)
  line((34, 16), (58, 16), stroke: fig-stroke)
  lab((46, 35), [horizontal deflectors (sweep)])
  line((68, 32), (82, 32), stroke: fig-stroke)
  line((68, 14), (82, 14), stroke: fig-stroke)
  lab((74, 8), [vertical deflectors (signal)])
  arc((98, 23), radius: 12, start: 250deg, stop: 110deg, stroke: fig-stroke)
  lab((96, 38), [screen])
})
