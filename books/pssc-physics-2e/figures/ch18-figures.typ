// Ch.18 (Light Waves) CeTZ 线条图/光路图/薄膜干涉图/坐标图 —— 扫描页 p.296–p.313。
// 文字、字母、数字一律真文字；样式常量来自 common/series.typ，图文件不另定颜色／线宽／字号。
// 照片（18-5、18-7、18-13、18-15）另存 fig18-*.png，不在本文件。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// ---------------------------------------------------------------------------
// Fig. 18-1 (p.296) 两个普通点光源 S1、S2 相距 d，屏幕在距离 L 处。
// 图来源：CeTZ 重绘（扫描 p.296）
// ---------------------------------------------------------------------------
#let fig-18-1() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  circle((24, 33), radius: 1.3, stroke: fig-stroke, fill: white)
  circle((24, 21), radius: 1.3, stroke: fig-stroke, fill: white)
  lab((27, 35), [$S_1$])
  lab((27, 17), [$S_2$])
  line((20, 21), (20, 33), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((14, 26), [$d$])

  line((27, 27), (86, 27), stroke: fig-stroke, mark: (end: ">"))
  lab((55, 31), [$L$])

  line((89, 6), (89, 48), stroke: 1.6pt + fig-ink)
  lab((89, 3), [screen])
})

// ---------------------------------------------------------------------------
// Fig. 18-2 (p.297) Young 实验装置：white light → barrier(S) → barrier(S1,S2) → screen。
// 图来源：CeTZ 重绘（扫描 p.297；原为半色调示意图，标注照录为真文字）
// ---------------------------------------------------------------------------
#let fig-18-2() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  for y0 in (14, 20, 26, 32, 38) {
    line((8, y0), (30, y0), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((8, 44), [white light])

  line((30, 10), (36, 14), (36, 48), (30, 44), close: true, stroke: fig-stroke, fill: none)
  circle((33, 28), radius: 1, stroke: none, fill: fig-ink)
  lab((30, 51), [barrier])
  lab((28, 28), [$S$])
  for r in (8, 14, 20, 26) {
    arc((33, 28), radius: r, start: -45deg, stop: 45deg, stroke: fig-thin-stroke)
  }

  line((64, 10), (70, 14), (70, 48), (64, 44), close: true, stroke: fig-stroke, fill: none)
  circle((67, 33), radius: 1, stroke: none, fill: fig-ink)
  circle((67, 23), radius: 1, stroke: none, fill: fig-ink)
  lab((63, 51), [barrier])
  lab((61, 35), [$S_1$])
  lab((61, 20), [$S_2$])
  for r in (10, 18, 26, 34) {
    arc((67, 33), radius: r, start: -50deg, stop: 50deg, stroke: fig-thin-stroke)
    arc((67, 23), radius: r, start: -50deg, stop: 50deg, stroke: fig-thin-stroke)
  }

  line((92, 8), (97, 12), (97, 46), (92, 42), close: true, stroke: fig-stroke, fill: none)
  for y0 in (20, 24, 28, 32, 36) {
    line((93, y0), (96, y0 + 1), stroke: fig-stroke)
  }
  lab((90, 51), [screen])
})

// ---------------------------------------------------------------------------
// Fig. 18-3 (p.298) 波纹干涉示意图：source / barrier / S1,S2 / screen，右侧 light、dark、central maximum。
// 图来源：CeTZ 重绘（扫描 p.298）
// ---------------------------------------------------------------------------
#let fig-18-3() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((8, 6), (92, 56), stroke: fig-thin-stroke, fill: none)

  circle((24, 31), radius: 1.4, stroke: none, fill: fig-ink)
  for r in range(2, 29, step: 3) {
    circle((24, 31), radius: r, stroke: fig-thin-stroke, fill: none)
  }
  lab((20, 36), [source])

  line((50, 6), (50, 56), stroke: fig-stroke)
  lab((50, 59), [barrier])
  circle((50, 37), radius: 1, stroke: none, fill: fig-ink)
  circle((50, 25), radius: 1, stroke: none, fill: fig-ink)
  lab((46, 39), [$S_1$])
  lab((46, 21), [$S_2$])

  for r in range(3, 48, step: 3) {
    arc((50, 37), radius: r, start: -90deg, stop: 90deg, stroke: fig-thin-stroke)
    arc((50, 25), radius: r, start: -90deg, stop: 90deg, stroke: fig-thin-stroke)
  }

  line((90, 6), (90, 56), stroke: 1.2pt + fig-ink)
  lab((90, 59), [screen])
  for y0 in (52, 38, 24, 10) {
    lab((92, y0), [light])
  }
  for y0 in (45, 31, 17) {
    lab((92, y0), [dark])
  }
  lab((76, 33), [central maximum])
})

// ---------------------------------------------------------------------------
// Fig. 18-4 (p.299) 源远离狭缝：到两狭缝的光线近平行、距离近等。
// 图来源：CeTZ 重绘（扫描 p.299；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-4() = fig-canvas(100, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  for (dx, dy) in ((-2, -1), (0, 0), (2, 1), (-1, 2), (1, -2), (3, -1), (-3, 0)) {
    circle((14 + dx, 18 + dy), radius: 0.7, stroke: none, fill: fig-ink)
  }
  lab((14, 25), [source])

  for y0 in (9, 13, 17, 21, 25) {
    line((17, 18), (88, y0), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  line((89, 6), (89, 14), stroke: fig-stroke)
  line((89, 22), (89, 30), stroke: fig-stroke)
  lab((89, 33), [slits])
})

// ---------------------------------------------------------------------------
// Fig. 18-6 (p.301) 用人眼观察双缝干涉：直灯丝源 S、光线、双缝卡片、眼。
// 图来源：CeTZ 重绘（扫描 p.301；原为半色调示意图／线条混合）
// ---------------------------------------------------------------------------
#let fig-18-6() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  circle((18, 30), radius: 3.5, stroke: fig-stroke, fill: none)
  circle((18, 18), radius: 3.5, stroke: fig-stroke, fill: none)
  line((14.5, 18), (14.5, 30), stroke: fig-stroke)
  line((21.5, 18), (21.5, 30), stroke: fig-stroke)
  lab((18, 38), [$S$])
  lab((18, 6), [straight filament source])

  for y0 in (12, 18, 24, 30, 36) {
    line((22, 24), (66, y0), stroke: fig-thin-stroke, mark: (end: ">"))
  }

  line((66, 8), (66, 16), stroke: fig-stroke)
  line((66, 22), (66, 42), stroke: fig-stroke)

  circle((84, 28), radius: 8, stroke: fig-stroke, fill: none)
  circle((80, 28), radius: 1, stroke: none, fill: fig-ink)
  line((76, 26), (73, 24), (76, 22), stroke: fig-thin-stroke)
  line((68, 14), (76, 16), (78, 20), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 18-8 (p.303) 一排点源 A、B、C（宽 w）到远处点 P 的近平行光线，中心线与 θ。
// 图来源：CeTZ 重绘（扫描 p.303）
// ---------------------------------------------------------------------------
#let fig-18-8() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((10, 12), (94, 12), stroke: fig-stroke)
  for i in range(0, 23) {
    circle((24 + i * 2.4, 12), radius: 0.75, stroke: none, fill: fig-ink)
  }
  circle((24, 12), radius: 1.6, stroke: none, fill: fig-ink)
  circle((48, 12), radius: 1.6, stroke: none, fill: fig-ink)
  circle((72, 12), radius: 1.6, stroke: none, fill: fig-ink)
  lab((23, 6), [$A$])
  lab((47, 6), [$B$])
  lab((71, 6), [$C$])
  line((24, 4), (72, 4), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((46, 0), [$w$])

  line((48, 13), (48, 66), stroke: dashy)
  lab((50, 64), [center line])
  for x0 in (24, 36, 48, 60, 72) {
    line((x0, 13), (x0 + 14, 66), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((70, 68), [to P])

  line((22, 17), (78, 7), stroke: fig-stroke)
  line((24, 16), (27, 17.5), (29, 15), stroke: fig-thin-stroke)
  arc((48, 32), radius: 7, start: 90deg, stop: 106deg, stroke: fig-thin-stroke)
  lab((42, 36), [$theta$])
})

// ---------------------------------------------------------------------------
// Fig. 18-9 (p.303) sinθ=λ/w： outermost 与 first pair 相差 λ 与 1/2 λ，波相消。
// 图来源：CeTZ 重绘（扫描 p.303）
// ---------------------------------------------------------------------------
#let fig-18-9() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((10, 10), (94, 10), stroke: fig-stroke)
  for i in range(0, 25) {
    circle((20 + i * 2.5, 10), radius: 0.8, stroke: none, fill: fig-ink)
  }
  lab((18, 5), [$A$])
  lab((48, 5), [$B$])
  lab((78, 5), [$C$])
  line((20, 3), (80, 3), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((47, -1), [$w$])

  line((50, 11), (50, 58), stroke: dashy)
  lab((52, 58), [center line])
  for x0 in (20, 50, 80) {
    line((x0, 11), (x0 + 11, 58), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((78, 60), [to P])

  line((18, 18), (84, 7), stroke: fig-stroke)
  line((30, 30), (60, 24), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((43, 32), [$lambda$])
  line((60, 24), (78, 21), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((66, 27), [$1/2 lambda$])
  arc((50, 20), radius: 6, start: 90deg, stop: 106deg, stroke: fig-thin-stroke)
  lab((43, 25), [$theta$])
  lab((13, 14), [outer])
  lab((55, 14), [first pair])
})

// ---------------------------------------------------------------------------
// Fig. 18-10 (p.304) sinθ=2λ/w：点源分 4 区间 1/2/3/4，成对相消。
// 图来源：CeTZ 重绘（扫描 p.304）
// ---------------------------------------------------------------------------
#let fig-18-10() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((10, 14), (94, 14), stroke: fig-stroke)
  for i in range(0, 33) {
    circle((18 + i * 2, 14), radius: 0.8, stroke: none, fill: fig-ink)
  }
  for x in (18, 34, 50, 66, 82) {
    line((x, 12), (x, 16), stroke: fig-thin-stroke)
  }
  lab((25, 9), [1])
  lab((41, 9), [2])
  lab((57, 9), [3])
  lab((73, 9), [4])
  line((18, 5), (82, 5), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((48, 1), [$w$])

  line((16, 24), (86, 14), stroke: fig-stroke)
  for x0 in (20, 32, 44, 56, 68, 80) {
    line((x0, 15), (x0 + 10, 52), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  line((20, 34), (68, 27), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((43, 38), [$2 lambda$])
  line((34, 42), (50, 39), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((41, 45), [$lambda$])
  line((58, 30), (66, 29), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((59, 34), [$1/2 lambda$])
})

// ---------------------------------------------------------------------------
// Fig. 18-11 (p.304) sinθ=3λ/2w：三区间，部分加强。
// 图来源：CeTZ 重绘（扫描 p.304）
// ---------------------------------------------------------------------------
#let fig-18-11() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((10, 14), (94, 14), stroke: fig-stroke)
  for i in range(0, 30) {
    circle((18 + i * 2.2, 14), radius: 0.8, stroke: none, fill: fig-ink)
  }
  for x in (18, 40, 62, 84) {
    line((x, 12), (x, 16), stroke: fig-thin-stroke)
  }
  line((18, 5), (84, 5), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((49, 1), [$w$])

  line((16, 24), (86, 13), stroke: fig-stroke)
  for x0 in (20, 34, 48, 62, 76) {
    line((x0, 15), (x0 + 10, 50), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  line((22, 33), (48, 27), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((33, 36), [$3/2 lambda$])
  line((40, 40), (62, 36), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((49, 43), [$lambda$])
  line((62, 31), (78, 28), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((68, 34), [$1/2 lambda$])
  arc((76, 22), radius: 7, start: 90deg, stop: 106deg, stroke: fig-thin-stroke)
  lab((70, 27), [$theta$])
})

// ---------------------------------------------------------------------------
// Fig. 18-12 (p.304) 单缝衍射强度分布曲线（中央主极大 + 递减旁极大）。
// 图来源：CeTZ 重绘（扫描 p.304）
// ---------------------------------------------------------------------------
#let fig-18-12() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((8, 8), (96, 8), stroke: fig-thin-stroke, mark: (end: ">"))
  line((50, 8), (50, 44), stroke: fig-thin-stroke, mark: (end: ">"))

  let pts = ()
  for i in range(0, 181) {
    let x = 8 + i * 88 / 180
    let u = (x - 50) * 0.28
    let s = if calc.abs(u) < 0.0001 { 1 } else { calc.sin(u) / u }
    let y = 8 + 34 * s * s
    pts = pts + ((x, y),)
  }
  line(..pts, stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 18-14 (p.306) 分辨率：(a) 小孔成模糊但可分辨的像；(b) 孔更小，像重叠不可分辨。
// 图来源：CeTZ 重绘（扫描 p.306；原为半色调示意图／线条混合）
// ---------------------------------------------------------------------------
#let res-panel(cy, small) = {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let ph = if small { 1.2 } else { 2.6 }
  let r = if small { 7 } else { 3.2 }
  circle((10, cy + 5), radius: 1.2, stroke: none, fill: fig-ink)
  circle((10, cy - 5), radius: 1.2, stroke: none, fill: fig-ink)
  lab((6, cy + 9), [$S_1$])
  lab((6, cy - 10), [$S_2$])
  lab((10, cy - 15), [point sources])

  line((38, cy - 14), (44, cy - 10), (44, cy + 10), (38, cy + 14), close: true, stroke: fig-stroke, fill: none)
  circle((41, cy), radius: ph, stroke: none, fill: fig-ink)
  lab((38, cy + 17), [barrier])
  lab((34, cy - 2), [pinhole])

  line((80, cy - 14), (86, cy - 10), (86, cy + 10), (80, cy + 14), close: true, stroke: fig-stroke, fill: none)
  lab((82, cy + 17), [screen])
  line((11, cy + 5), (41, cy), (83, cy + 4), stroke: fig-thin-stroke)
  line((11, cy - 5), (41, cy), (83, cy - 4), stroke: fig-thin-stroke)
  for rr in (r, r * 0.72, r * 0.44) {
    circle((83, cy + 4), radius: rr, stroke: fig-thin-stroke, fill: none)
    circle((83, cy - 4), radius: rr, stroke: fig-thin-stroke, fill: none)
  }
  lab((88, cy + 6), [$I_2$])
  lab((88, cy - 6), [$I_1$])
}

#let fig-18-14() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  res-panel(48, false)
  res-panel(17, true)
  lab((4, 67), [(a)])
  lab((4, 36), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 18-16 (p.308) 薄膜两条最重要的反射光线 1、2。
// 图来源：CeTZ 重绘（扫描 p.308；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-16() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((22, 22), (88, 30), fill: shade, stroke: fig-thin-stroke)
  for x in range(24, 88, step: 7) {
    line((x, 22), (x + 5, 30), stroke: fig-thin-stroke)
  }
  line((22, 52), (52, 30), stroke: fig-stroke, mark: (end: ">"))
  line((52, 30), (78, 52), stroke: fig-stroke, mark: (end: ">"))
  line((52, 30), (58, 22), (64, 30), (90, 52), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((78, 54), [1])
  lab((90, 54), [2])
})

// ---------------------------------------------------------------------------
// Fig. 18-17 / 18-18 / 18-19 (p.308–p.309) 三种膜厚下反射光线 1、2。
// 图来源：CeTZ 重绘（扫描 p.308–p.309；原为半色调示意图）
// ---------------------------------------------------------------------------
#let thin-film(bracket, ytop, ybot) = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((14, ybot), (14, ytop), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((5, (ytop + ybot) / 2), bracket)

  rect((28, ybot), (90, ytop), fill: shade, stroke: fig-thin-stroke)
  for x in range(30, 90, step: 7) {
    line((x, ybot), (x + 5, ytop), stroke: fig-thin-stroke)
  }
  line((60, 52), (57, ytop), stroke: fig-stroke, mark: (end: ">"))
  line((57, ytop), (53, 52), stroke: fig-stroke, mark: (end: ">"))
  line((57, ytop), (60, ybot), (63, ytop), (67, 52), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((52, 54), [1])
  lab((67, 54), [2])
})

#let fig-18-17() = thin-film([$lambda$], 27, 24)
#let fig-18-18() = thin-film([$1/4 lambda$], 31, 22)
#let fig-18-19() = thin-film([$1/2 lambda$], 34, 19)

// ---------------------------------------------------------------------------
// Fig. 18-20 (p.310) 透射光：未反射光线 a 与两次反射光线 b 叠加。
// 图来源：CeTZ 重绘（扫描 p.310；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-20() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((24, 22), (88, 30), fill: shade, stroke: fig-thin-stroke)
  for x in range(26, 88, step: 7) {
    line((x, 22), (x + 5, 30), stroke: fig-thin-stroke)
  }
  line((28, 52), (52, 30), stroke: fig-stroke, mark: (end: ">"))
  line((52, 30), (60, 22), (68, 4), stroke: fig-stroke, mark: (end: ">"))
  line((52, 30), (48, 22), (56, 30), (64, 22), (74, 4), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((66, 1), [$a$])
  lab((76, 1), [$b$])
  lab((47, 24), [1])
  lab((57, 30), [2])
})

// ---------------------------------------------------------------------------
// Fig. 18-21 (p.310) 膜厚 λ/2：透射光线 a 与两次反射光线 b 相互加强。
// 图来源：CeTZ 重绘（扫描 p.310；原为半色调示意图）
// ---------------------------------------------------------------------------
#let fig-18-21() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((12, 18), (12, 30), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((3, 24), [$1/2 lambda$])

  rect((28, 18), (90, 30), fill: shade, stroke: fig-thin-stroke)
  for x in range(30, 90, step: 7) {
    line((x, 18), (x + 5, 30), stroke: fig-thin-stroke)
  }
  line((44, 52), (54, 30), stroke: fig-stroke, mark: (end: ">"))
  line((54, 30), (62, 18), (70, 3), stroke: fig-stroke, mark: (end: ">"))
  line((54, 30), (50, 18), (58, 30), (66, 18), (76, 3), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((68, 1), [$a$])
  lab((78, 1), [$b$])
})

// ---------------------------------------------------------------------------
// Fig. 18-22 (p.312, For Problem 6) 单缝直射光 + 玻璃板反射光构成双缝源，60 cm，放大镜与眼。
// 图来源：CeTZ 重绘（扫描 p.312）
// ---------------------------------------------------------------------------
#let fig-18-22() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 52), stroke: fig-thin-stroke, fill: none)
  circle((12, 30), radius: 1.4, stroke: none, fill: fig-ink)
  lab((7, 35), [light source])
  line((12, 30), (12, 18), stroke: fig-stroke)
  lab((14, 30), [single slit])

  line((12, 30), (84, 24), stroke: fig-stroke, mark: (end: ">"))
  line((12, 18), (84, 20), stroke: dashy)
  lab((12, 11), [virtual image of slit])

  rect((46, 8), (82, 16), fill: shade, stroke: fig-stroke)
  for x in (50, 58, 66, 74) {
    line((x, 9), (x + 3, 15), stroke: fig-thin-stroke)
  }
  lab((62, 5), [glass plate])

  circle((86, 24), radius: 3, stroke: fig-stroke, fill: none)
  circle((94, 24), radius: 3.5, stroke: fig-stroke, fill: none)
  circle((95, 23), radius: 1, stroke: none, fill: fig-ink)

  line((14, 44), (84, 44), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((46, 47), [60 cm])
})

// ---------------------------------------------------------------------------
// Fig. 18-23 (p.313, For Problem 12) 光线斜穿单缝（小于 90°），人眼观察。
// 图来源：CeTZ 重绘（扫描 p.313）
// ---------------------------------------------------------------------------
#let fig-18-23() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 44), stroke: fig-thin-stroke, fill: none)

  circle((18, 28), radius: 3, stroke: fig-stroke, fill: none)
  circle((18, 20), radius: 3, stroke: fig-stroke, fill: none)
  line((15, 20), (15, 28), stroke: fig-stroke)
  line((21, 20), (21, 28), stroke: fig-stroke)
  lab((18, 36), [$S$])
  lab((18, 7), [straight filament source])

  line((22, 25), (62, 19), stroke: fig-stroke, mark: (end: ">"))
  line((22, 19), (62, 13), stroke: fig-stroke, mark: (end: ">"))
  line((62, 8), (62, 16), stroke: fig-stroke)
  line((62, 22), (62, 34), stroke: fig-stroke)

  arc((62, 16), radius: 8, start: 180deg, stop: 201deg, stroke: fig-thin-stroke)
  lab((48, 22), [less than $90 degree$])

  circle((84, 20), radius: 7, stroke: fig-stroke, fill: none)
  circle((79, 20), radius: 1, stroke: none, fill: fig-ink)
  line((76, 18), (73, 16), (76, 14), stroke: fig-thin-stroke)
})
