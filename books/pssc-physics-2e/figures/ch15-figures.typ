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
#let openarrow(a, b, sz: 2.6, st: fig-stroke) = {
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
  line(a, b, stroke: st)
  line(p1, b, p2, stroke: st)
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
      // 与上一分支同一连续公式（旧公式在 x0 处跳到 amp，已订正）
      if x <= xp {
        let t = (x - x0) / l
        amp * (0.5 - 0.5 * calc.cos(calc.pi * t))
      } else {
        let t = (x - xp) / r
        amp * (0.5 + 0.5 * calc.cos(calc.pi * t))
      }
    }
  }
}

// 圆顶脉冲（问题图用，按扫描量得的丰满外形）：与 pv 同参数，另加指数 p（<1 更丰满）。
#let dome(x, x0, xp, x1, amp, p: 0.8) = {
  if x <= x0 or x >= x1 { 0 }
  else if x <= xp { amp * calc.pow(0.5 - 0.5 * calc.cos(calc.pi * (x - x0) / (xp - x0)), p) }
  else { amp * calc.pow(0.5 + 0.5 * calc.cos(calc.pi * (x - xp) / (x1 - xp)), p) }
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
  curve(19, 84, base, x => pv(x, 19, 51, 84, 19), n: 60, stroke: dashy)
  // 当前脉冲（实线）
  curve(17.6, 79.5, base, x => pv(x, 17.6, 48, 79.5, 19.3), n: 60, stroke: fig-stroke)
  // 传播方向（空心大箭头，向右）
  openarrow((16.4, 37), (29.2, 37))
  // 左侧小箭头向下、右侧小箭头向上（线圈局部运动）
  for x in (28, 33, 38) {
    let y = base + pv(x, 17.6, 48, 79.5, 19.3)
    line((x, y + 0.6), (x, y - 3.4), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  for x in (62, 67, 72) {
    let y = base + pv(x, 17.6, 48, 79.5, 19.3)
    line((x, y - 0.6), (x, y + 3.4), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((16, 30), [pulse])
  line((22, 29), (29.0, base + pv(29.0, 17.6, 48, 79.5, 19.3) + 0.4), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((77, 34), [the same pulse an \ instant later])
  line((84.5, 27), (78.5, 17), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ===========================================================================
// Fig. 15-6 (p.258) 两脉冲叠加六幅（相向→相交→分离）。每个脉冲不对称。
// ===========================================================================
#let fig-15-6() = fig-canvas(100, 190, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.258 实测：A（右行，缓升陡降，高 11.6）、B（左行，高 7.0）。
  // xa、xb 为两脉冲峰位；yb0 为基线。
  let panel = (yb0, xa, xb) => {
    let fa = x => pv(x, xa - 22.2, xa, xa + 14.9, 11.6, mirror: false)
    let fb = x => pv(x, xb - 15.7, xb, xb + 16.2, 7.0, mirror: true)
    line((0, yb0), (100, yb0), stroke: dashy)
    // 两个分量（虚线）
    curve(0, 100, yb0, fa, n: 100, stroke: dashy)
    curve(0, 100, yb0, fb, n: 100, stroke: dashy)
    // 合成曲线（实线，逐点取和）
    let pts = ()
    for i in range(0, 121) {
      let x = 100 * i / 120
      pts = pts + ((x, yb0 + fa(x) + fb(x)),)
    }
    line(..pts, stroke: fig-stroke)
    // 重叠区竖阴影线
    let lo = calc.max(xa - 22.2, xb - 15.7)
    let hi = calc.min(xa + 14.9, xb + 16.2)
    if hi > lo {
      for x in range(int(lo) + 1, int(hi), step: 3) {
        let h = fa(x) + fb(x)
        if h > 0.5 { line((x, yb0 + 0.3), (x, yb0 + h - 0.3), stroke: fig-thin-stroke) }
      }
    }
  }
  panel(171.7, 30.8, 70.1)
  panel(133.7, 40.5, 61.9)
  panel(94.9, 50.3, 53.7)
  panel(63.8, 60.0, 45.5)
  panel(32.5, 69.8, 37.3)
  panel(1.7, 79.5, 29.1)
  openarrow((9.4, 186.7), (21.4, 186.7), sz: 2.0)
  openarrow((87.7, 184.3), (75.8, 184.3), sz: 2.0)
  openarrow((35.6, 19.2), (23.1, 19.2), sz: 2.0)
  openarrow((62.1, 17.8), (74.4, 17.8), sz: 2.0)
})

// ===========================================================================
// Fig. 15-8 (p.259) 两等大反向脉冲：(A) 未完全抵消、(B) 完全抵消。
// ===========================================================================
#let fig-15-8() = fig-canvas(100, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.259 的 200 dpi 裁图坐标换算（px -> 画布）
  let px(x) = (x - 15) * 0.16
  let py(y) = (615 - y) * 0.16
  // ---- A：未完全抵消 ----
  let ya = py(165)
  line((px(15), ya), (px(97), ya), stroke: (paint: fig-ink, thickness: 1.6pt))
  line((px(535), ya), (px(640), ya), stroke: (paint: fig-ink, thickness: 1.6pt))
  line((px(97), ya), (px(535), ya), stroke: (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
  for x in (97, 245, 387, 535) { line((px(x), py(20)), (px(x), py(245)), stroke: fig-thin-stroke) }
  let h = 135 * 0.16
  curve(px(97), px(387), ya, x => pv(x, px(97), px(245), px(387), h), n: 48, stroke: dashy)
  curve(px(245), px(535), ya, x => pv(x, px(245), px(387), px(535), -h), n: 48, stroke: dashy)
  curve(px(97), px(535), ya, x => pv(x, px(97), px(245), px(387), h) + pv(x, px(245), px(387), px(535), -h), n: 80, stroke: (paint: fig-ink, thickness: 1.4pt))
  openarrow((px(45), py(48)), (px(132), py(48)), sz: 2.0)
  openarrow((px(590), py(285)), (px(505), py(285)), sz: 2.0)
  lab((px(30), py(150)), [A])
  // ---- B：完全抵消，两条虚线弧围成梭形，尖端落在基线 ----
  let yb = py(470)
  line((px(15), yb), (px(640), yb), stroke: (paint: fig-ink, thickness: 1.6pt))
  let lens(sign) = x => sign * 128 * 0.16 * (1 - calc.pow((x - px(325)) / (145 * 0.16), 2))
  curve(px(180), px(470), yb, lens(1), n: 48, stroke: dashy)
  curve(px(180), px(470), yb, lens(-1), n: 48, stroke: dashy)
  line((px(325), py(330)), (px(325), py(610)), stroke: fig-thin-stroke)
  openarrow((px(20), py(385)), (px(135), py(385)), sz: 2.0, st: dashy)
  openarrow((px(590), py(550)), (px(505), py(550)), sz: 2.0, st: dashy)
  lab((px(30), py(458)), [B])
})

// ===========================================================================
// Fig. 15-9 (p.260) 两不对称相似脉冲叠加五幅，中点 P 始终静止。
// ===========================================================================
#let fig-15-9() = fig-canvas(100, 155, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 右侧负脉冲 = 左侧正脉冲关于中线 P（x=50）的点对称像
  let wl = 24
  let wr = 9.5
  let amp = 14
  // arrows: (kind, 左箭头 x0,x1,y 偏移) 见下
  let panel = (yb0, xu, hatch) => {
    let fa = x => pv(x, xu - wl, xu, xu + wr, amp)
    let fb = x => -pv(100 - x, xu - wl, xu, xu + wr, amp)
    line((4, yb0), (96, yb0), stroke: dashy)
    curve(4, 96, yb0, fa, n: 80, stroke: dashy)
    curve(4, 96, yb0, fb, n: 80, stroke: dashy)
    if hatch {
      // 两个分量同时非零的区间，竖线画在正、负分量之间
      let lo = calc.max(xu - wl, 100 - xu - wr)
      let hi = calc.min(xu + wr, 100 - xu + wl)
      let n = int(calc.round((hi - lo) / 5.5))
      for i in range(0, n + 1) {
        let x = lo + (hi - lo) * i / calc.max(n, 1)
        line((x, yb0 + fa(x)), (x, yb0 + fb(x)), stroke: fig-thin-stroke)
      }
    }
    let pts = ()
    for i in range(0, 121) {
      let x = 4 + 92 * i / 120
      pts = pts + ((x, yb0 + fa(x) + fb(x)),)
    }
    line(..pts, stroke: (paint: fig-ink, thickness: 1.4pt))
  }
  let b1 = 138
  let b2 = 107.5
  let b3 = 77
  let b4 = 46.5
  let b5 = 16
  panel(b1, 36, false)
  panel(b2, 50, true)
  panel(b3, 54, true)
  panel(b4, 62, true)
  panel(b5, 80, false)
  line((50, 0), (50, 155), stroke: dashy)
  lab((53, b1 + 9), [P])
  openarrow((10, b1 + 11), (19, b1 + 11), sz: 1.8)
  openarrow((64, b1 - 10.6), (55, b1 - 10.6), sz: 1.8)
  openarrow((51.4, b5 + 13.8), (62, b5 + 13.8), sz: 1.8)
  openarrow((55, b5 - 9.9), (44, b5 - 9.9), sz: 1.8)
})

// ===========================================================================
// Fig. 15-14 (p.265, For Problem 6) 一段先上后下的脉冲向右传播。
// ===========================================================================
#let fig-15-14() = fig-canvas(100, 30, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.265 网格坐标换算：x 方向 0.286 单位/px
  let px(x) = 5 + (x - 135) * 0.286
  let base = 13.2
  line((5, base), (95, base), stroke: fig-stroke)
  // 连续的先上凸、再下凹的正弦形曲线（扫描复测，以两端基线中值计：峰高 11.7、谷深 11.9，过零 x≈51）
  let f(x) = {
    if x >= 12.5 and x <= 51 { 11.7 * calc.sin(calc.pi * (x - 12.5) / 38.5) }
    else if x > 51 and x <= 88.5 { -11.9 * calc.sin(calc.pi * (x - 51) / 37.5) }
    else { 0 }
  }
  curve(5, 95, base, f, n: 90, stroke: fig-stroke)
  openarrow((px(145), base + 14), (px(195), base + 14), sz: 2.4)
})

// ===========================================================================
// Fig. 15-15 (p.265, For Problem 9) 两相等脉冲在相反方向上行进（上下并列）。
// ===========================================================================
#let fig-15-15() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.265 网格坐标换算：0.286 单位/px；上、下基线相距 ≈27
  let bt = 32.5
  let bb = 4
  line((5, bt), (95, bt), stroke: fig-stroke)
  curve(14, 63, bt, x => dome(x, 14.5, 38.3, 61.1, 20), n: 80, stroke: fig-stroke)
  openarrow((8.3, bt + 17.8), (23.5, bt + 17.8), sz: 2.4)
  line((5, bb), (95, bb), stroke: fig-stroke)
  curve(36, 82, bb, x => dome(x, 36.4, 58.3, 80.1, 20.9), n: 80, stroke: fig-stroke)
  openarrow((89.2, bb + 18.8), (74, bb + 18.8), sz: 2.4)
})

// ===========================================================================
// Fig. 15-16 (p.265, For Problem 12) 向右传播的不对称脉冲。
// ===========================================================================
#let fig-15-16() = fig-canvas(100, 17, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let base = 5
  line((5, base), (95, base), stroke: fig-stroke)
  // 缓升、陡降（扫描 p.265 实测：基线 5–95，趾 x≈29.4，峰台 x≈62–66，陡降止于 74.4，高≈9.4）
  curve(28, 76, base, x => if x <= 64 { dome(x, 29.4, 64, 64.001, 9.4, p: 0.6) } else { dome(x, 63.99, 64, 74.4, 9.4, p: 1.0) }, n: 90)
  openarrow((75.8, base + 7.7), (92.1, base + 7.7), sz: 2.4)
})

// ===========================================================================
// Fig. 15-18 (p.266, For Problem 19) 绳上脉冲经过不同密度绳段，三幅 (a)(b)(c)。
// ===========================================================================
#let fig-15-18() = fig-canvas(100, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.266 的 200 dpi 裁图坐标换算（0.1587 单位/px）
  let px(x) = (x - 35) * 0.1587
  let hh(h) = h * 0.1587
  let ya = (290 - 80) * 0.1587
  let yb = (290 - 160) * 0.1587
  let yc = (290 - 245) * 0.1587
  let xs = (px(35), px(665))
  // (a)
  curve(xs.at(0), xs.at(1), ya, x => pv(x, px(195), px(255), px(292), hh(35)), n: 100, stroke: fig-stroke)
  openarrow((px(200), ya + hh(50)), (px(255), ya + hh(50)), sz: 1.6)
  lab((px(40), ya + hh(35)), [(a)])
  // (b)
  curve(xs.at(0), xs.at(1), yb, x => pv(x, px(195), px(225), px(290), hh(42)) + pv(x, px(290), px(430), px(470), hh(30)), n: 120, stroke: fig-stroke)
  openarrow((px(248), yb + hh(32)), (px(195), yb + hh(32)), sz: 1.6)
  openarrow((px(385), yb + hh(50)), (px(437), yb + hh(50)), sz: 1.6)
  lab((px(45), yb + hh(30)), [(b)])
  // (c)
  curve(xs.at(0), xs.at(1), yc, x => pv(x, px(75), px(115), px(210), hh(18)) + pv(x, px(290), px(370), px(470), -hh(17)) + pv(x, px(470), px(590), px(630), hh(10)), n: 140, stroke: fig-stroke)
  openarrow((px(170), yc + hh(32)), (px(110), yc + hh(32)), sz: 1.6)
  openarrow((px(405), yc - hh(35)), (px(350), yc - hh(35)), sz: 1.6)
  openarrow((px(535), yc + hh(30)), (px(590), yc + hh(30)), sz: 1.6)
  lab((px(45), yc + hh(30)), [(c)])
})
