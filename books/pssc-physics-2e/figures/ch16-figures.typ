// Ch.16 (Waves and Light) CeTZ 线条图 —— 扫描页 p.268–p.281。
// 波形／光路／几何／装置示意图一律矢量重绘；照片另存 fig16-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size, unclear

#import "@preview/cetz:0.4.2" as cetz
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 角度弧：用参数点折线绘制，避免 cetz.arc 对 start/stop 方向的歧义。
#let arcpts(cx, cy, r, a0, a1, n: 20) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts = pts + ((cx + r * calc.cos(a), cy + r * calc.sin(a)),)
  }
  pts
}

// 镜背／遮光罩短斜线（阴影线）：沿直线 (x0,y0)->(x1,y1) 均布。
#let hatch(x0, y0, x1, y1, n: 8, len: 1.6) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// 采样正弦波点列：y = yc + a·sin(2π(x-x0)/period + phase)
#let wave(x0, x1, yc, a, period, phase: 0, n: 160) = {
  let pts = ()
  for i in range(0, n + 1) {
    let xx = x0 + (x1 - x0) * i / n
    let yy = yc + a * calc.sin(2 * calc.pi * (xx - x0) / period + phase)
    pts = pts + ((xx, yy),)
  }
  pts
}

// ---------------------------------------------------------------------------
// Fig. 16-1 (p.268) 水面波剖面：crests / troughs 标注与箭头。
// ---------------------------------------------------------------------------
#let fig-16-1() = fig-canvas(100, 40, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let top = wave(6, 94, 22, 6, 22, phase: 0)
  let bot = wave(6, 94, 8, 2.2, 22, phase: 0)
  line(..top, stroke: fig-stroke, fill: rgb("#E8E8E8"))
  line(..bot, stroke: fig-thin-stroke)

  // crests 两处箭头（指向波峰）
  for px in (17.5, 61.5) {
    line((px, 36), (px + 1.5, 29), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((40, 36.5), [crests])
  // troughs 两处箭头（指向波谷）
  for px in (39.5, 83.5) {
    line((px + 6, 2), (px + 1.5, 6.5), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((39, 1), [troughs])
})

// ---------------------------------------------------------------------------
// Fig. 16-2 (p.269) 波纹槽装置侧视：屏蔽点光源、水面、玻璃底、白纸屏。
// 原 FIG 注释误标为「照片」，实际为带文字标注的线条示意图，按规则 CeTZ 重绘。
// ---------------------------------------------------------------------------
#let fig-16-2() = fig-canvas(100, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 屏蔽点光源（上方盒子 + 灯泡 + 右侧遮光罩）
  rect((40, 54), (66, 70), stroke: fig-stroke, fill: none)
  circle((51, 62), radius: 6.5, stroke: fig-stroke, fill: white)
  line((47.5, 59), (50, 62), (47.5, 65), (54, 65), (54, 59), (47.5, 59), stroke: fig-thin-stroke)
  line((57.5, 62), (63, 62), stroke: fig-thin-stroke)
  rect((63, 56), (70, 68), stroke: fig-stroke, fill: none)
  hatch(64, 57, 64, 67, n: 6, len: 1.5)
  lab((4, 62), [shielded point \ light source])
  line((30, 62), (40, 60), stroke: fig-thin-stroke, mark: (end: ">"))

  // 波纹槽侧视：两端支撑、波状水面、玻璃底
  rect((8, 33), (12, 44), stroke: fig-stroke, fill: none)
  rect((88, 33), (92, 44), stroke: fig-stroke, fill: none)
  hatch(9, 34, 9, 43, n: 6, len: 1.2)
  hatch(89, 34, 89, 43, n: 6, len: 1.2)
  let surf = wave(13, 87, 39, 1.6, 14, n: 100)
  line(..surf, stroke: fig-stroke)
  line((12, 33), (88, 33), stroke: fig-stroke)
  lab((30, 50), [water])
  line((38, 48), (44, 40.5), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((64, 24), [glass bottom])
  line((64, 27), (52, 32), stroke: fig-thin-stroke, mark: (end: ">"))

  // 白纸屏
  line((10, 6), (90, 6), stroke: fig-stroke)
  lab((22, 14), [white paper screen])
  line((42, 12), (50, 7), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 16-4 (p.269) 扩展中的圆形脉冲：内圈小圆、外圈大圆、沿半径向外的箭头。
// ---------------------------------------------------------------------------
#let fig-16-4() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let c = (50, 32)
  circle(c, radius: 18, stroke: fig-stroke, fill: none)
  circle(c, radius: 27, stroke: fig-thin-stroke, fill: none)

  // 八个方向的径向箭头（由内圈指向外圈）
  for a in (0, 45, 90, 135, 180, 225, 270, 315) {
    let r1 = 19
    let r2 = 26
    let x1 = c.at(0) + r1 * calc.cos(a * 1deg)
    let y1 = c.at(1) + r1 * calc.sin(a * 1deg)
    let x2 = c.at(0) + r2 * calc.cos(a * 1deg)
    let y2 = c.at(1) + r2 * calc.sin(a * 1deg)
    line((x1, y1), (x2, y2), stroke: fig-stroke, mark: (end: ">"))
  }

  lab((30, 28), [circular pulse])
  lab((30, 5), [the same pulse later])
})

// ---------------------------------------------------------------------------
// Fig. 16-5 (p.270) 圆形脉冲的一小段：大圆弧、segment（粗）、tangent、径向传播方向。
// ---------------------------------------------------------------------------
#let fig-16-5() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let c = (20, 20)
  arc(c, radius: 40, start: -5deg, stop: 40deg, stroke: fig-thin-stroke, fill: none)

  // segment：弧上一小段粗线（角度 15°~25°）
  let a1 = 16deg
  let a2 = 26deg
  let p1 = (c.at(0) + 40 * calc.cos(a1), c.at(1) + 40 * calc.sin(a1))
  let p2 = (c.at(0) + 40 * calc.cos(a2), c.at(1) + 40 * calc.sin(a2))
  line(p1, p2, stroke: 2pt + fig-ink)

  // tangent 切线（过 segment 中点，方向垂直于半径）
  let am = 21deg
  let pm = (c.at(0) + 40 * calc.cos(am), c.at(1) + 40 * calc.sin(am))
  let tx = -calc.sin(am)
  let ty = calc.cos(am)
  line((pm.at(0) - 9 * tx, pm.at(1) - 9 * ty), (pm.at(0) + 11 * tx, pm.at(1) + 11 * ty), stroke: fig-thin-stroke)

  // 径向传播方向（由圆心向外，穿过 segment 中点）
  line((pm.at(0) - 12 * calc.cos(am), pm.at(1) - 12 * calc.sin(am)),
       (pm.at(0) + 16 * calc.cos(am), pm.at(1) + 16 * calc.sin(am)),
       stroke: fig-stroke, mark: (end: ">"))

  lab((70, 50), [tangent])
  line((70, 48), (pm.at(0) + 6 * tx, pm.at(1) + 6 * ty), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((48, 39), [segment])
  lab((52, 14), [direction of \ propagation \ of segment])
})

// ---------------------------------------------------------------------------
// Fig. 16-7 (p.270) 直脉冲入射斜挡板：入射/反射脉冲、角 i′/r′/a/i 与公式。
// ---------------------------------------------------------------------------
#let fig-16-7() = fig-canvas(100, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 挡板：过 (8,20)~(92,52) 的斜线
  let b0 = (8, 20)
  let b1 = (92, 52)
  line(b0, b1, stroke: 3pt + fig-ink)

  // 入射点
  let P = (52, 36.8)
  let bang = calc.atan2(52 - 20, 92 - 8) // 挡板倾角 ≈20.9°
  let bd = bang / 1deg                   // 转为度数，供 arcpts 使用

  // 入射脉冲 crest：水平线（原图为白亮带，白纸上用墨线），传播箭头竖直向上
  line(P, (92, 36.8), stroke: 1.8pt + fig-ink)
  line((76, 40), (76, 52), stroke: fig-stroke, mark: (end: ">"))
  // 反射脉冲 crest：自 P 向左下（远离挡板），传播箭头指向右下
  line(P, (26, 8), stroke: 1.8pt + fig-ink)
  line((32, 16), (44, 11), stroke: fig-stroke, mark: (end: ">"))

  // 两条示意传播方向细线（竖直线＝入射传播方向，斜线＝反射传播方向）
  line(P, (52, 8), stroke: fig-thin-stroke)
  line(P, (68, 8), stroke: fig-thin-stroke)

  // 角 i'：挡板与水平入射 crest 之间（右）；角 r'：挡板与反射 crest 之间（左）
  line(..arcpts(P.at(0), P.at(1), 13, 0, bd), stroke: fig-thin-stroke)
  line(..arcpts(P.at(0), P.at(1), 13, bd + 180, 226), stroke: fig-thin-stroke)
  // 角 a：挡板与反射传播方向之间；角 i：入射与反射传播方向之间
  line(..arcpts(P.at(0), P.at(1), 10, -62, bd), stroke: fig-thin-stroke)
  line(..arcpts(P.at(0), P.at(1), 9, -90, -62), stroke: fig-thin-stroke)

  lab((12, 30), [barrier])
  lab((78, 55), [incident pulse])
  lab((8, 5), [reflected pulse])
  lab((66, 41), [$i prime$])
  lab((30, 25), [$r prime$])
  lab((62, 25), [$a$])
  lab((49, 18), [$i$])

  // 右下公式（原书：a + i = 90°、a + i' = 90°、∴ i = i'）
  lab((62, 13), [$a + i = 90 degree$])
  lab((62, 8), [$a + i prime = 90 degree$])
  lab((62, 3), [$therefore i = i prime$])
})

// ---------------------------------------------------------------------------
// Fig. 16-8 (p.271) 直波被直挡板反射：挡板、入射脉冲、反射脉冲(later)、法线、角 i、r。
// ---------------------------------------------------------------------------
#let fig-16-8() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 斜挡板
  let b0 = (12, 50)
  let b1 = (72, 14)
  line(b0, b1, stroke: 3pt + fig-ink)
  let P = (45, 33)

  // 法线（过 P 垂直挡板）
  let bang = calc.atan2(14 - 50, 72 - 12)
  let nx = -calc.sin(bang)
  let ny = calc.cos(bang)
  line((P.at(0) - 15 * nx, P.at(1) - 15 * ny), (P.at(0) + 15 * nx, P.at(1) + 15 * ny), stroke: dashy)

  // 入射脉冲（沿法线向挡板）
  line((P.at(0) - 15 * nx, P.at(1) - 15 * ny), P, stroke: fig-stroke, mark: (end: ">"))
  // 反射脉冲（later，沿法线离开）
  line(P, (P.at(0) - 13 * nx, P.at(1) - 13 * ny), stroke: fig-thin-stroke, mark: (end: ">"))

  lab((40, 52), [barrier])
  lab((30, 12), [incident pulse])
  lab((54, 12), [reflected pulse \ (later)])
  lab((68, 24), [normal to the barrier])
  lab((50, 44), [$i$])
  lab((50, 38), [$r$])
})

// ---------------------------------------------------------------------------
// Fig. 16-12 (p.273) 频闪快门相继开启所见周期波峰：上幅 A/B，下幅 A/B′。
// ---------------------------------------------------------------------------
#let fig-16-12() = fig-canvas(100, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  for xx in (18, 30, 42, 54, 66, 78, 90) {
    // A 排实线波峰（原图为亮带；白纸上改用墨色实线，后一时刻为虚线）
    line((xx, 56), (xx, 48), stroke: 1.4pt + fig-ink)
    // 虚线（后一时刻的波峰，向左下倾斜）
    line((xx, 48), (xx - 3, 40), stroke: dashy)
    // B 排实线波峰
    line((xx, 40), (xx, 32), stroke: 1.4pt + fig-ink)
  }
  lab((8, 55), [A])
  lab((8, 39), [B])
  line((42, 59), (54, 59), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((45, 61), [$lambda$])

  for xx in (18, 30, 42, 54, 66, 78, 90) {
    // A 排实线波峰
    line((xx, 25), (xx, 17), stroke: 1.4pt + fig-ink)
    // 虚线（频率相同：一个波长，向左下倾斜更多）
    line((xx, 17), (xx - 8, 7), stroke: dashy)
    // B′ 排实线波峰
    line((xx - 8, 7), (xx - 8, 1), stroke: 1.4pt + fig-ink)
  }
  lab((8, 24), [A])
  lab((4, 6), [$B prime$])
})

// ---------------------------------------------------------------------------
// Fig. 16-15 (p.274) 两连续波前折射几何：A/B、角 i/r、λ₁/λ₂、Snell 公式。
// ---------------------------------------------------------------------------
#let fig-16-15() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 挡板（倾斜的折射边界）
  let b0 = (10, 8)
  let b1 = (90, 50)
  line(b0, b1, stroke: 2.4pt + fig-ink)
  let bang = calc.atan2(50 - 8, 90 - 10)

  // 波前 1（过 A，垂直于深水侧传播方向）与波前 2（过 B，垂直于浅水侧）
  let A = (44, 24)
  let B = (60, 33)
  // 深水侧波前（陡）
  let dper = bang + 90deg - 18deg
  line((A.at(0) - 8 * calc.cos(dper), A.at(1) - 8 * calc.sin(dper)),
       (A.at(0) + 8 * calc.cos(dper), A.at(1) + 8 * calc.sin(dper)), stroke: fig-stroke)
  // 浅水侧波前（缓）
  let sper = bang + 90deg - 30deg
  line((B.at(0) - 8 * calc.cos(sper), B.at(1) - 8 * calc.sin(sper)),
       (B.at(0) + 8 * calc.cos(sper), B.at(1) + 8 * calc.sin(sper)), stroke: fig-stroke)

  // A、B 处法线（垂直挡板）
  let nx = -calc.sin(bang)
  let ny = calc.cos(bang)
  line((A.at(0) - 10 * nx, A.at(1) - 10 * ny), (A.at(0) + 10 * nx, A.at(1) + 10 * ny), stroke: dashy)
  line((B.at(0) - 10 * nx, B.at(1) - 10 * ny), (B.at(0) + 10 * nx, B.at(1) + 10 * ny), stroke: dashy)

  // 传播方向箭头
  line((30, 12), (A.at(0), A.at(1)), stroke: fig-thin-stroke, mark: (end: ">"))
  line((82, 46), (B.at(0), B.at(1)), stroke: fig-thin-stroke, mark: (end: ">"))

  lab((14, 40), [wave crests])
  lab((42, 21), [$A$])
  lab((58, 36), [$B$])
  lab((52, 24), [$i$])
  lab((67, 38), [$r$])
  lab((34, 30), [$lambda_2$])
  lab((72, 40), [$lambda_1$])

  lab((50, 6), [$frac(sin i, sin r) = frac(lambda_1, lambda_2) = "constant"$])
})

// ---------------------------------------------------------------------------
// Fig. 16-18 (p.277) 波纹槽布置：矩形槽、两 barrier 与开口、straight wave generator。
// ---------------------------------------------------------------------------
#let fig-16-18() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 57), stroke: fig-stroke, fill: none)
  // 两挡板（在同一水平线上，中间留开口）
  line((6, 30), (44, 30), stroke: 1.6pt + fig-ink)
  line((56, 30), (94, 30), stroke: 1.6pt + fig-ink)
  // 直波发生器
  line((22, 12), (78, 12), stroke: 1.6pt + fig-ink)

  lab((25, 26), [barrier])
  lab((65, 26), [barrier])
  lab((38, 16), [straight wave generator])
})

// ---------------------------------------------------------------------------
// Fig. 16-21 (p.278, For Problem 3) 两脉冲 (1)(2) 入射直挡板：对称角度标注。
// ---------------------------------------------------------------------------
#let fig-16-21() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 54), stroke: fig-stroke, fill: none)
  let O = (50, 8)

  // barrier 底线（两条略斜的参考线，与放大图一致）
  line((4, 22), (50, 8), stroke: fig-stroke)
  line((50, 8), (96, 20), stroke: fig-stroke)

  // 中央法线（虚线）
  line((50, 8), (50, 54), stroke: dashy)

  // 两个粗脉冲 (1)(2)
  line((37, 50), (50, 8), stroke: 3pt + fig-ink)
  line((63, 50), (50, 8), stroke: 3pt + fig-ink)

  // 传播方向小箭头（两支脉冲均朝挡板，即向右下）
  line((38, 44), (46, 41), stroke: fig-stroke, mark: (end: ">"))
  line((54, 44), (62, 41), stroke: fig-stroke, mark: (end: ">"))

  // 角度弧：20°（脉冲-法线）、50°（脉冲-挡板）、20°（挡板-水平底边）
  line(..arcpts(50, 8, 22, 70, 90), stroke: fig-thin-stroke)
  line(..arcpts(50, 8, 22, 90, 110), stroke: fig-thin-stroke)
  lab((40, 33), [$20 degree$])
  lab((57, 33), [$20 degree$])

  line(..arcpts(50, 8, 34, 110, 160), stroke: fig-thin-stroke)
  line(..arcpts(50, 8, 34, 20, 70), stroke: fig-thin-stroke)
  lab((30, 27), [$50 degree$])
  lab((68, 27), [$50 degree$])

  line(..arcpts(50, 8, 42, 160, 180), stroke: fig-thin-stroke)
  line(..arcpts(50, 8, 42, 0, 20), stroke: fig-thin-stroke)
  lab((20, 15), [$20 degree$])
  lab((76, 15), [$20 degree$])

  lab((28, 51), [(1)])
  lab((68, 51), [(2)])
  lab((80, 9), [barrier])
})

// ---------------------------------------------------------------------------
// Fig. 16-23 (p.279, For Problem 9) 直角(V 形)挡板、45°、虚线法线与入射箭头。
// ---------------------------------------------------------------------------
#let fig-16-23() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 58), stroke: fig-stroke, fill: none)
  let V = (50, 52)
  // V 形（直角）挡板
  line((12, 12), V, stroke: 4pt + fig-ink)
  line(V, (88, 12), stroke: 4pt + fig-ink)

  // 竖直虚线法线（角平分线）
  line((50, 52), (50, 16), stroke: dashy)
  // 入射箭头（竖直向上）
  line((50, 18), (50, 44), stroke: fig-stroke, mark: (end: ">"))

  lab((53, 40), [$45 degree$])
  lab((8, 8), [barrier])
})

// ---------------------------------------------------------------------------
// Fig. 16-25 (p.280, For Problem 25) 波纹槽布置：外框、上下 deep、中间椭圆 shallow、
// 左右 barrier、底部 straight wave generator、小圆点。
// ---------------------------------------------------------------------------
#let fig-16-25() = fig-canvas(100, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((8, 4), (92, 62), stroke: fig-stroke, fill: none)
  // 中间椭圆浅水区（CeTZ 0.4.2 无 ellipse 原语，参数点闭合折线）
  let ell = ()
  for i in range(0, 65) {
    let t = 2 * calc.pi * i / 64
    ell = ell + ((50 + 20 * calc.cos(t), 42 + 8 * calc.sin(t)),)
  }
  line(..ell, stroke: fig-stroke, close: true)
  // 左右挡板（与椭圆两端齐平的水平线）
  line((8, 42), (30, 42), stroke: 1.6pt + fig-ink)
  line((70, 42), (92, 42), stroke: 1.6pt + fig-ink)
  // 底部直波发生器
  line((32, 11), (68, 11), stroke: 1.6pt + fig-ink)
  // 小圆点（椭圆下方）
  circle((50, 29), radius: 1, stroke: none, fill: fig-ink)

  lab((44, 58), [(deep)])
  lab((44, 42), [(shallow)])
  lab((44, 23), [(deep)])
  lab((16, 38), [barrier])
  lab((76, 38), [barrier])
  lab((30, 15), [straight wave generator])
})
