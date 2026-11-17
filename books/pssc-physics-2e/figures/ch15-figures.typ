// Ch.15 (Introduction to Waves) CeTZ 线条图 —— 扫描页 p.255–p.266。
// 波形／坐标／示意图一律矢量重绘；照片另存 fig15-*.png（见章文件）。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let dashy = (paint: fig-ink, dash: "dashed")
#let shade = rgb("#E8E8E8")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 空心大箭头（原书脉冲传播方向记号）。
#let openarrow(a, b, sz: 2.6) = {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: line
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  if len < 0.001 { return }
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let p1 = (b.at(0) - sz * ux + sz * 0.62 * nx, b.at(1) - sz * uy + sz * 0.62 * ny)
  let p2 = (b.at(0) - sz * ux - sz * 0.62 * nx, b.at(1) - sz * uy - sz * 0.62 * ny)
  line(a, b, stroke: fig-stroke)
  line(p1, b, p2, stroke: fig-stroke)
}

// 不对称脉冲高度函数：x0→xp 缓升，xp→x1 陡降；amp 为有符号高度。
// mirror = true 时陡升缓降。
#let pv(x, x0, xp, x1, amp, mirror: false) = {
  if x <= x0 or x >= x1 { 0 }
  else {
    let l = xp - x0
    let r = x1 - xp
    if not mirror {
      if x <= xp {
        let t = (x - x0) / l
        amp * (0.5 - 0.5 * calc.cos(calc.pi * t))
      } else {
        let t = (x - xp) / r
        amp * (0.5 + 0.5 * calc.cos(calc.pi * t))
      }
    } else {
      if x <= xp {
        let t = (x - x0) / l
        amp * (0.5 + 0.5 * calc.cos(calc.pi * t))
      } else {
        let t = (x - xp) / r
        amp * (0.5 - 0.5 * calc.cos(calc.pi * t))
      }
    }
  }
}

// 采样画脉冲曲线（实线或虚线）。
#let curve(x0, x1, base, f, n: 48, stroke: fig-stroke) = {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: line
  let pts = ()
  for i in range(0, n + 1) {
    let x = x0 + (x1 - x0) * i / n
    pts = pts + ((x, base + f(x)),)
  }
  line(..pts, stroke: stroke)
}

// ===========================================================================
// Fig. 15-4 (p.257) 脉冲右行：实线脉冲 + 稍后虚线脉冲，左右侧小箭头示线圈运动。
// ===========================================================================
#let fig-15-4() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let base = 11
  line((5, base), (95, base), stroke: fig-stroke)
  // 稍后的同一脉冲（虚线，向右平移）
  curve(24, 90, base, x => pv(x, 26, 56, 88, 17), n: 60, stroke: dashy)
  // 当前脉冲（实线）
  curve(18, 84, base, x => pv(x, 20, 50, 82, 17), n: 60, stroke: fig-stroke)
  // 传播方向（空心大箭头，向右）
  openarrow((9, 34), (20, 34))
  // 左侧小箭头向下、右侧小箭头向上（线圈局部运动）
  for x in (28, 33, 38) {
    let y = base + pv(x, 20, 50, 82, 17)
    line((x, y + 0.6), (x, y - 3.4), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  for x in (62, 67, 72) {
    let y = base + pv(x, 20, 50, 82, 17)
    line((x, y - 0.6), (x, y + 3.4), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((10, 27), [pulse])
  line((19, 25), (29, 20), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((62, 38), [the same pulse an \ instant later])
  line((78, 33), (80, 23), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ===========================================================================
// Fig. 15-6 (p.258) 两脉冲叠加六幅（相向→相交→分离）。每个脉冲不对称。
// ===========================================================================
#let fig-15-6() = fig-canvas(100, 126, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 画一幅：xa/xb 为两脉冲峰位；ha/hb 为高度；mode 决定箭头。
  let panel = (yb, xa, xb, mode) => {
    let yb0 = yb + 8.5
    let ha = 8.5
    let hb = 6.5
    let fa = x => pv(x, xa - 17, xa, xa + 9, ha, mirror: false)
    let fb = x => pv(x, xb - 9, xb, xb + 17, hb, mirror: true)
    line((6, yb0), (94, yb0), stroke: dashy)
    // 两个分量（虚线）
    curve(6, 94, yb0, fa, n: 60, stroke: dashy)
    curve(6, 94, yb0, fb, n: 60, stroke: dashy)
    // 合成曲线（实线，逐点取和）
    let pts = ()
    for i in range(0, 61) {
      let x = 6 + 88 * i / 60
      pts = pts + ((x, yb0 + fa(x) + fb(x)),)
    }
    line(..pts, stroke: fig-stroke)
    // 重叠区竖阴影线
    let lo = calc.max(xa - 17, xb - 9)
    let hi = calc.min(xa + 9, xb + 17)
    if hi > lo {
      for x in range(int(lo) + 1, int(hi), step: 3) {
        let h = fa(x) + fb(x)
        if h > 0.5 { line((x, yb0 + 0.3), (x, yb0 + h - 0.3), stroke: fig-thin-stroke) }
      }
    }
    if mode == 1 {
      openarrow((8, yb + 18), (20, yb + 18), sz: 1.8)
      openarrow((92, yb + 18), (80, yb + 18), sz: 1.8)
    }
    if mode == 2 {
      openarrow((10, yb + 18), (22, yb + 18), sz: 1.8)
      openarrow((90, yb + 18), (78, yb + 18), sz: 1.8)
    }
  }
  panel(106, 30, 70, 1)
  panel(85, 42, 60, 0)
  panel(64, 50, 50, 0)
  panel(43, 58, 42, 0)
  panel(22, 70, 30, 2)
  panel(1, 78, 22, 2)
})

// ===========================================================================
// Fig. 15-8 (p.259) 两等大反向脉冲：(A) 未完全抵消、(B) 完全抵消。
// ===========================================================================
#let fig-15-8() = fig-canvas(100, 88, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // ---- A：部分抵消 ----
  let ya = 64
  line((8, ya), (92, ya), stroke: dashy)
  for x in (20, 38, 62, 78) { line((x, ya - 22), (x, ya + 9), stroke: fig-thin-stroke) }
  // 正脉冲分量（虚线拱）
  curve(20, 62, ya, x => pv(x, 20, 38, 62, 20), n: 40, stroke: dashy)
  // 负脉冲分量（虚线谷）
  curve(38, 78, ya, x => pv(x, 38, 58, 78, -18), n: 40, stroke: dashy)
  // 合成实线
  curve(20, 78, ya, x => pv(x, 20, 38, 62, 20) + pv(x, 38, 58, 78, -18), n: 60, stroke: fig-stroke)
  openarrow((8, 84), (19, 84), sz: 2.0)
  openarrow((92, 44), (81, 44), sz: 2.0)
  lab((3, ya), [A])
  // ---- B：完全抵消，基线水平，两虚线半圆 ----
  let yb = 24
  line((8, yb), (92, yb), stroke: fig-stroke)
  curve(28, 72, yb, x => 22 * calc.sqrt(calc.max(0, 1 - ((x - 50) / 22) * ((x - 50) / 22))), n: 48, stroke: dashy)
  curve(28, 72, yb, x => -22 * calc.sqrt(calc.max(0, 1 - ((x - 50) / 22) * ((x - 50) / 22))), n: 48, stroke: dashy)
  line((50, 2), (50, 46), stroke: dashy)
  openarrow((8, 40), (19, 40), sz: 2.0)
  openarrow((92, 8), (81, 8), sz: 2.0)
  lab((3, yb), [B])
})

// ===========================================================================
// Fig. 15-9 (p.260) 两不对称相似脉冲叠加五幅，中点 P 始终静止。
// ===========================================================================
#let fig-15-9() = fig-canvas(100, 132, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let panel = (yb, xu, xd, arrows) => {
    let yb0 = yb + 11
    let fa = x => pv(x, xu - 17, xu, xu + 9, 9)
    let fb = x => pv(x, xd - 9, xd, xd + 17, -9, mirror: true)
    line((6, yb0), (94, yb0), stroke: dashy)
    curve(6, 94, yb0, fa, n: 60, stroke: dashy)
    curve(6, 94, yb0, fb, n: 60, stroke: dashy)
    let pts = ()
    for i in range(0, 61) {
      let x = 6 + 88 * i / 60
      pts = pts + ((x, yb0 + fa(x) + fb(x)),)
    }
    line(..pts, stroke: fig-stroke)
    let lo = calc.max(xu - 17, xd - 9)
    let hi = calc.min(xu + 9, xd + 17)
    if hi > lo {
      for x in range(int(lo) + 1, int(hi), step: 3) {
        let h = calc.abs(fa(x) + fb(x))
        if h > 0.4 { line((x, yb0 - h + 0.3), (x, yb0 + h - 0.3), stroke: fig-thin-stroke) }
      }
    }
    if arrows == 1 {
      openarrow((8, yb + 21), (20, yb + 21), sz: 1.8)
      openarrow((92, yb + 1), (80, yb + 1), sz: 1.8)
    }
    if arrows == 2 {
      openarrow((10, yb + 21), (22, yb + 21), sz: 1.8)
      openarrow((90, yb + 1), (78, yb + 1), sz: 1.8)
    }
  }
  panel(107, 30, 70, 1)
  panel(86, 42, 59, 0)
  panel(65, 50, 50, 0)
  panel(44, 58, 41, 0)
  panel(23, 70, 30, 2)
  line((50, 2), (50, 130), stroke: dashy)
  lab((51, 128), [P])
})

// ===========================================================================
// Fig. 15-14 (p.265, For Problem 6) 一段先上后下的脉冲向右传播。
// ===========================================================================
#let fig-15-14() = fig-canvas(100, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let base = 10
  line((5, base), (95, base), stroke: fig-stroke)
  curve(18, 96, base, x => pv(x, 20, 44, 66, 11) + pv(x, 66, 80, 96, -7, mirror: true), n: 60, stroke: fig-stroke)
  openarrow((8, 27), (21, 27))
})

// ===========================================================================
// Fig. 15-15 (p.265, For Problem 9) 两相等脉冲在相反方向上行进（上下并列）。
// ===========================================================================
#let fig-15-15() = fig-canvas(100, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((5, 28), (95, 28), stroke: fig-stroke)
  curve(16, 84, 28, x => pv(x, 18, 46, 82, 12), n: 56, stroke: fig-stroke)
  openarrow((7, 38), (20, 38), sz: 2.2)
  line((5, 6), (95, 6), stroke: fig-stroke)
  curve(16, 84, 6, x => pv(x, 18, 54, 82, 12, mirror: true), n: 56, stroke: fig-stroke)
  openarrow((93, 16), (80, 16), sz: 2.2)
})

// ===========================================================================
// Fig. 15-16 (p.265, For Problem 12) 向右传播的不对称脉冲。
// ===========================================================================
#let fig-15-16() = fig-canvas(100, 28, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let base = 7
  line((5, base), (95, base), stroke: fig-stroke)
  curve(20, 72, base, x => pv(x, 22, 56, 70, 9), n: 56, stroke: fig-stroke)
  openarrow((78, 21), (91, 21))
})

// ===========================================================================
// Fig. 15-18 (p.266, For Problem 19) 绳上脉冲经过不同密度绳段，三幅 (a)(b)(c)。
// ===========================================================================
#let fig-15-18() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a)
  let ya = 48
  line((8, ya), (96, ya), stroke: fig-stroke)
  curve(34, 66, ya, x => pv(x, 36, 50, 64, 10), n: 40, stroke: fig-stroke)
  openarrow((38, 59), (51, 59), sz: 2.0)
  lab((2, ya), [(a)])
  // (b)
  let yb = 29
  line((8, yb), (96, yb), stroke: fig-stroke)
  curve(16, 48, yb, x => pv(x, 18, 30, 46, 5.5), n: 40, stroke: fig-stroke)
  curve(50, 88, yb, x => pv(x, 52, 70, 86, 9), n: 40, stroke: fig-stroke)
  openarrow((28, 39), (16, 39), sz: 2.0)
  openarrow((62, 39), (74, 39), sz: 2.0)
  lab((2, yb), [(b)])
  // (c)
  let yc = 10
  line((8, yc), (96, yc), stroke: fig-stroke)
  curve(10, 30, yc, x => pv(x, 12, 19, 28, 4), n: 30, stroke: fig-stroke)
  curve(38, 72, yc, x => pv(x, 40, 55, 70, -6, mirror: true), n: 40, stroke: fig-stroke)
  curve(76, 96, yc, x => pv(x, 78, 86, 94, 4), n: 30, stroke: fig-stroke)
  openarrow((24, 20), (12, 20), sz: 2.0)
  openarrow((66, 1), (54, 1), sz: 2.0)
  openarrow((80, 20), (92, 20), sz: 2.0)
  lab((2, yc), [(c)])
})
