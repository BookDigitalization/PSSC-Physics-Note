// Ch.31 (Electromagnetic Induction and Electromagnetic Waves) CeTZ 线条图 —— p.576–p.593。
// 照片／半色调插图另存 fig31-*.png 灰度位图（31-1/2/3/4/5/6/7/10/11a/11b/11c）。
// 图的结构与标注依据 chapters/ch31.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E2E2E2")
#let shade2 = rgb("#CFCFCF")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.7, fill: fig-ink, stroke: none)
// 49 点参数折线椭圆（不要用手凑 bezier）
#let ell(cx, cy, rx, ry, st: fig-stroke, fc: none) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st, fill: fc)
}
// 闭合/回环曲线用 Catmull-Rom 一次采样成平滑折线
#let smooth-path(pts, samples: 8) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(if i > 0 { i - 1 } else { 0 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < n { i + 2 } else { n - 1 })
    for j in range(samples) {
      let t = j / samples
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (p2.at(0) - p0.at(0)) * t
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (p2.at(1) - p0.at(1)) * t
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(n - 1))
  out
}
#let smooth-line(pts, samples: 8, fc: none) = cetz.draw.line(..smooth-path(pts, samples: samples), stroke: fig-stroke, fill: fc)
// 椭圆上一点的切向箭头（逆时针）
#let tarrow(cx, cy, rx, ry, a, alen: 3) = {
  let px = cx + rx * calc.cos(a)
  let py = cy + ry * calc.sin(a)
  let vx = -rx * calc.sin(a)
  let vy = ry * calc.cos(a)
  let nn = calc.sqrt(vx * vx + vy * vy)
  if nn > 0 {
    let ux = vx / nn
    let uy = vy / nn
    arw((px - alen * ux, py - alen * uy), (px + alen * ux, py + alen * uy))
  }
}
// 带斜侧面（排线）的磁极块
#let pole(x0, y0, x1, y1, dx, dy, lbl, lp) = {
  cetz.draw.rect((x0, y0), (x1, y1), stroke: fig-stroke, fill: none)
  cetz.draw.line((x1, y0), (x1 + dx, y0 + dy), (x1 + dx, y1 + dy), (x1, y1), stroke: fig-stroke)
  for i in range(1, 6) {
    let t = i / 6
    cetz.draw.line((x1 + dx * t, y0 + dy * t), (x1 + dx * t, y1 + dy * t), stroke: fig-thin-stroke)
  }
  lab(lp, lbl)
}
// 电流表（圆+指针）
#let meter(p, r, needle: true) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  if needle { cetz.draw.line(p, (p.at(0) + r * 0.4, p.at(1) + r * 0.5), stroke: fig-stroke) }
}

// 31-8a：平放导线框 PQRS 在匀强磁场中，面积 A（p.576 左栏）
#let fig-31-8a() = fig-canvas(112, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  pole(12, 50, 48, 72, 9, 6, [$N$], (30, 60))
  pole(12, 8, 48, 26, 9, 6, [$S$], (30, 16))
  // 平放矩形回路（透视平行四边形）
  cetz.draw.line((24, 33), (52, 33), (60, 40), (32, 40), close: true, fill: shade, stroke: fig-stroke)
  lab((42, 36), [area A])
  lab((30, 42), [$R$]); lab((61, 41), [$Q$]); lab((52, 30), [$P$]); lab((21, 31), [$S$])
  dsh((24, 33), (24, 27)); dsh((52, 33), (52, 27)); dsh((60, 40), (52, 27))
})

// 31-8b：倾斜导线框，有效投影面积 PQRS'（p.576 左栏）
#let fig-31-8b() = fig-canvas(112, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  pole(12, 52, 48, 74, 9, 6, [$N$], (30, 62))
  pole(12, 6, 48, 24, 9, 6, [$S$], (30, 14))
  cetz.draw.line((26, 27), (52, 27), (60, 33), (34, 33), close: true, fill: shade, stroke: fig-stroke)
  lab((40, 31), [area A])
  cetz.draw.line((26, 30), (34, 49), (60, 39), (52, 27), close: true, stroke: fig-stroke)
  lab((23, 30), [$S$]); lab((33, 51), [$R$]); lab((62, 39), [$Q$]); lab((52, 24), [$P$])
  lab((24, 26), [$S'$]); lab((33, 33), [$R'$])
  dsh((34, 49), (34, 33)); dsh((26, 30), (26, 27))
})

// 31-9：大导线框罩在磁极区上，网格小回路，极间阴影（p.576 右栏）
#let fig-31-9() = fig-canvas(122, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  pole(42, 56, 70, 74, 8, 6, [$N$], (56, 65))
  pole(42, 6, 70, 20, 8, 6, [$S$], (56, 13))
  cetz.draw.line((8, 24), (76, 24), (114, 44), (46, 44), close: true, fill: none, stroke: fig-stroke)
  // 网格小回路
  for i in range(1, 6) {
    let t = i / 6
    dsh((8 + 38 * t, 24), (46 + 38 * t, 44))
  }
  for i in range(1, 4) {
    let t = i / 4
    dsh((8 + 38 * t, 24 + 20 * t), (76 + 38 * t, 24 + 20 * t))
  }
  cetz.draw.rect((48, 26), (68, 36), stroke: none, fill: shade2)
  arw((104, 49), (110, 46))
})

// 31-12：变化磁通的圆柱 + 圆形导线环，环上 E（p.580 右栏）
#let fig-31-12() = fig-canvas(112, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((53, 16), (59, 64), stroke: fig-stroke, fill: shade2)
  arw((56, 74), (56, 64))
  lab((58, 73), [$Delta phi_B$])
  ell(56, 40, 42, 23)
  for a in (20deg, 95deg, 165deg, 245deg, 315deg) { tarrow(56, 40, 42, 23, a, alen: 3.5) }
  lab((16, 50), [$E$]); lab((90, 52), [$E$]); lab((14, 25), [$E$]); lab((94, 26), [$E$])
  arw((56, 40), (28, 31))
  lab((41, 33), [$r$])
})

// 31-13：无导线的三层圆形电场线，标 E 与 r 及公式（p.580 右栏）
#let fig-31-13() = fig-canvas(112, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((52, 14), (58, 66), stroke: fig-stroke, fill: shade2)
  arw((55, 76), (55, 66))
  lab((57, 75), [$Delta phi_B$])
  ell(55, 42, 18, 10, st: fig-thin-stroke)
  ell(55, 42, 32, 17, st: fig-thin-stroke)
  ell(55, 42, 45, 24, st: fig-stroke)
  for a in (30deg, 120deg, 210deg, 300deg) { tarrow(55, 42, 45, 24, a, alen: 3.5) }
  arw((55, 42), (30, 34))
  lab((41, 36), [$r$]); lab((88, 56), [$E$])
  lab((60, 8), [$E = Delta phi_B / 2 pi r$])
})

// 31-14：betatron 示意（p.581 下部）
#let fig-31-14() = fig-canvas(112, 92, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((47, 26), (65, 68), stroke: fig-stroke, fill: none)
  for i in range(1, 6) { let y = 60 + i * 1.5; cetz.draw.line((43, y), (69, y), stroke: fig-thin-stroke) }
  for i in range(1, 5) { let y = 30 - i * 1.5; cetz.draw.line((43, y), (69, y), stroke: fig-thin-stroke) }
  ell(56, 46, 44, 27, st: fig-stroke, fc: none)
  for a in range(0, 360, step: 45) {
    let ar = a * 1deg
    let bx = 56 + 44 * calc.cos(ar)
    let by = 46 + 27 * calc.sin(ar)
    cetz.draw.rect((bx - 3, by - 2.5), (bx + 3, by + 2.5), stroke: fig-thin-stroke, fill: shade)
  }
  tarrow(56, 46, 44, 27, 300deg, alen: 5)
  lab((56, 84), [changing flux in center])
  lab((56, 4), [outer ring of magnets deflects electrons])
})

// 31-15：感应电场环流律四幅（p.582 上部）
#let fig-31-15() = fig-canvas(124, 92, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a) 同心圆路径
  cetz.draw.rect((24, 55), (28, 79), stroke: fig-stroke, fill: shade2)
  arw((26, 84), (26, 79)); lab((28, 83), [$Delta phi_B$])
  ell(26, 67, 20, 13)
  for a in range(0, 360, step: 60) { tarrow(26, 67, 20, 13, a * 1deg, alen: 3) }
  lab((26, 88), [(a)])
  // (b) 偏心圆路径
  cetz.draw.circle((92, 67), radius: 3, stroke: fig-stroke)
  ell(92, 67, 24, 16)
  for a in range(0, 360, step: 60) { tarrow(92, 67, 24, 16, a * 1deg, alen: 4) }
  lab((92, 88), [(b)])
  // (c) 非圆闭合路径
  smooth-line(((24, 30), (34, 40), (48, 38), (52, 26), (42, 16), (28, 18), (24, 30)))
  cetz.draw.circle((38, 27), radius: 2.5, stroke: fig-stroke)
  for a in range(0, 360, step: 90) { tarrow(38, 27, 16, 12, a * 1deg, alen: 3.5) }
  lab((38, 8), [(c)])
  // (d) 非共面路径（透视）
  cetz.draw.rect((88, 23), (92, 44), stroke: fig-stroke, fill: shade2)
  arw((90, 49), (90, 44)); lab((92, 48), [$Delta phi_B$])
  smooth-line(((70, 30), (80, 40), (100, 38), (108, 26), (96, 18), (76, 22), (70, 30)))
  for a in range(0, 360, step: 90) { tarrow(90, 29, 19, 11, a * 1deg, alen: 3.5) }
  lab((90, 8), [(d)])
})

// 31-16a：电流的圆形磁场，按 1/r 衰减（p.583 左栏）
#let fig-31-16a() = fig-canvas(92, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((46, 8), (46, 70), stroke: fig-stroke, mark: (end: ">"))
  lab((49, 69), [$I$])
  ell(46, 38, 14, 6, st: fig-thin-stroke)
  ell(46, 38, 26, 11, st: fig-thin-stroke)
  ell(46, 38, 38, 16, st: fig-thin-stroke)
  lab((46, 4), [magnetic field of a current])
  lab((72, 60), [$1\/r$])
})

// 31-16b：变化磁通的圆形电场，按 1/r 衰减（p.583 右栏）
#let fig-31-16b() = fig-canvas(92, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((44, 16), (50, 64), stroke: fig-stroke, fill: shade2)
  arw((47, 74), (47, 64)); lab((49, 73), [$Delta phi_B / Delta t$])
  ell(47, 38, 14, 6, st: fig-thin-stroke)
  ell(47, 38, 26, 11, st: fig-thin-stroke)
  ell(47, 38, 38, 16, st: fig-thin-stroke)
  lab((47, 4), [electric field around changing flux])
  lab((72, 60), [$1\/r$])
})

// 31-17：断线接平行板，充电时的圆形磁场（p.583 右栏）
#let fig-31-17() = fig-canvas(124, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a)
  cetz.draw.line((28, 8), (28, 76), stroke: fig-stroke, mark: (end: ">"))
  lab((30, 74), [$I$]); cetz.draw.line((28, 36), (28, 30), stroke: fig-stroke, mark: (end: ">"))
  ell(28, 34, 15, 6, st: fig-stroke, fc: shade)
  ell(28, 22, 15, 6, st: fig-stroke, fc: shade)
  lab((28, 4), [(a)])
  // (b)
  cetz.draw.line((92, 8), (92, 76), stroke: fig-stroke, mark: (end: ">"))
  lab((94, 74), [$I$]); cetz.draw.line((92, 36), (92, 30), stroke: fig-stroke, mark: (end: ">"))
  ell(92, 34, 15, 6, st: fig-stroke, fc: shade)
  ell(92, 22, 15, 6, st: fig-stroke, fc: shade)
  for yy in (52, 62, 72) { ell(92, yy, 16, 5, st: fig-thin-stroke); lab((106, yy), [$B$]) }
  lab((92, 4), [(b)])
})

// 31-18：安培环流律佯谬四幅（p.584 底部）
#let fig-31-18() = fig-canvas(124, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a) 平面曲面
  cetz.draw.line((24, 6), (24, 68), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line((24, 6), (24, 12), stroke: fig-stroke, mark: (end: ">"))
  ell(24, 36, 18, 8, st: fig-thin-stroke, fc: shade)
  lab((8, 44), [$B$]); lab((24, 3), [(a)])
  // (b) 杯形曲面
  cetz.draw.line((68, 6), (68, 68), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line((68, 6), (68, 12), stroke: fig-stroke, mark: (end: ">"))
  ell(68, 46, 18, 8, st: fig-thin-stroke, fc: none)
  smooth-line(((50, 46), (54, 30), (68, 26), (82, 30), (86, 46)), samples: 6, fc: shade)
  lab((52, 44), [$B$]); lab((68, 3), [(b)])
  // (c) 平行板 + 平面
  cetz.draw.line((106, 6), (106, 74), stroke: fig-stroke, mark: (end: ">"))
  lab((108, 72), [$I$])
  ell(106, 50, 17, 7, st: fig-thin-stroke, fc: shade)
  ell(106, 34, 14, 6, st: fig-stroke, fc: shade2)
  ell(106, 22, 14, 6, st: fig-stroke, fc: shade2)
  lab((90, 58), [$B$]); lab((106, 3), [(c)])
  // (d) 平行板 + 杯形曲面穿过极板间
  cetz.draw.line((148, 6), (148, 74), stroke: fig-stroke, mark: (end: ">"))
  lab((150, 72), [$I$])
  ell(148, 46, 18, 8, st: fig-thin-stroke, fc: none)
  smooth-line(((130, 46), (134, 32), (148, 28), (162, 32), (166, 46)), samples: 6, fc: shade)
  ell(148, 34, 13, 5, st: fig-stroke, fc: shade2)
  ell(148, 20, 13, 5, st: fig-stroke, fc: shade2)
  lab((132, 54), [$B$]); lab((148, 3), [(d)])
})

// 31-19：电磁辐射机制，运动边界与矩形回路（p.586）
#let fig-31-19() = fig-canvas(124, 106, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a) x-y 平面回路：原点在左下，y 轴竖直向上
  arw((16, 60), (58, 60)); lab((56, 63), [$x$])
  arw((16, 60), (16, 96)); lab((13, 97), [$y$])
  arw((16, 60), (6, 50)); lab((4, 49), [$z$])
  dsh((34, 56), (34, 98))
  arw((34, 91), (48, 91)); lab((48, 94), [$v$])
  for yy in range(62, 96, step: 6) { dsh((18, yy), (34, yy)) }
  lab((20, 58), [$B$])
  cetz.draw.rect((58, 68), (92, 84), stroke: fig-stroke, fill: none)
  lab((74, 65), [$L$]); lab((94, 76), [$l$])
  arw((34, 72), (34, 82)); lab((28, 77), [$E$])
  lab((16, 103), [(a)])
  // (b) x-z 平面回路：原点在左下
  arw((16, 18), (58, 18)); lab((56, 21), [$x$])
  arw((16, 18), (16, 50)); lab((13, 51), [$y$])
  arw((16, 18), (6, 8)); lab((4, 7), [$z$])
  dsh((30, 4), (66, 52))
  arw((42, 10), (56, 10)); lab((56, 13), [$v$])
  cetz.draw.line((44, 28), (72, 28), (64, 20), (36, 20), close: true, stroke: fig-stroke, fill: shade)
  lab((56, 25), [$l$]); lab((74, 28), [$L$])
  arw((16, 34), (16, 44)); lab((10, 43), [$B'$])
  lab((20, 24), [$E$]); lab((16, 3), [(b)])
})

// 31-20：匀速电荷的场，两幅（p.588 右栏）
#let fig-31-20() = fig-canvas(116, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a)
  dot((26, 52)); arw((26, 52), (50, 52)); lab((48, 56), [$v$])
  for a in range(0, 360, step: 45) {
    let ar = a * 1deg
    cetz.draw.line((26 + 3 * calc.cos(ar), 52 + 3 * calc.sin(ar)), (26 + 10 * calc.cos(ar), 52 + 10 * calc.sin(ar)), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((14, 66), [$E$]); lab((26, 68), [(a)])
  // 观察者（简笔）
  cetz.draw.circle((26, 18), radius: 4, stroke: fig-stroke)
  cetz.draw.line((26, 14), (26, 4), stroke: fig-stroke)
  arw((26, 8), (44, 8)); lab((44, 11), [$v$])
  lab((26, 2), [only Coulomb field])
  // (b)
  dot((88, 52)); arw((88, 52), (112, 52)); lab((110, 56), [$v$])
  for a in range(0, 360, step: 45) {
    let ar = a * 1deg
    cetz.draw.line((88 + 3 * calc.cos(ar), 52 + 3 * calc.sin(ar)), (88 + 10 * calc.cos(ar), 52 + 10 * calc.sin(ar)), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  ell(88, 52, 15, 8, st: fig-thin-stroke)
  lab((104, 60), [$B$]); lab((88, 68), [(b)])
  cetz.draw.circle((88, 18), radius: 4, stroke: fig-stroke)
  cetz.draw.line((88, 14), (88, 4), stroke: fig-stroke)
  lab((88, 2), [Coulomb + magnetic field])
})

// 31-21：电磁波谱双对数坐标条带图（p.589 顶部）
#let fig-31-21() = fig-canvas(130, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let blab(p, body) = cetz.draw.content(p, text(size: fig-font-size * 0.72)[#body])
  let xa = 12
  let xb = 122
  arw((xa, 34), (xb, 34))
  arw((xa, 34), (xa - 6, 34))
  // 频段括号；相邻标签错层排布，避免 visible/ultraviolet 粘连
  let bands = (
    (12, 38, [radio waves]), (38, 56, [microwaves]), (56, 90, [infrared]),
    (90, 96, [visible]), (96, 108, [ultraviolet]), (108, 118, [x-rays]), (118, 126, [$gamma$-rays]),
  )
  let bi = 0
  for b in bands {
    cetz.draw.line((b.at(0), 40), (b.at(0), 44), stroke: fig-thin-stroke)
    cetz.draw.line((b.at(0), 44), (b.at(1), 44), stroke: fig-thin-stroke)
    cetz.draw.line((b.at(1), 40), (b.at(1), 44), stroke: fig-thin-stroke)
    let ly = if calc.even(bi) { 47 } else { 52 }
    blab(((b.at(0) + b.at(1)) / 2, ly), b.at(2))
    bi += 1
  }
  // 频率刻度（最右刻度上移到轴线端点上方，避免与轴标签重叠）
  let xt = ((12, [$10^4$]), (38, [$10^8$]), (64, [$10^12$]), (90, [$10^16$]), (116, [$10^20$]))
  for t in xt {
    cetz.draw.line((t.at(0), 34), (t.at(0), 31), stroke: fig-thin-stroke)
    lab((t.at(0), 26), t.at(1))
  }
  lab((78, 20), [$f$ in cycles/sec])
  // 波长刻度（反向）
  let wl = ((12, [$10^4$]), (38, [$10^0$]), (64, [$10^-4$]), (90, [$10^-8$]), (116, [$10^-12$]))
  for t in wl {
    cetz.draw.line((t.at(0), 16), (t.at(0), 13), stroke: fig-thin-stroke)
    lab((t.at(0), 9), t.at(1))
  }
  lab((78, 3), [$lambda$ in meters])
})

// 31-22：矩形回路绕 P1/P2 轴转动（p.591 左栏，For Problem 15）
#let fig-31-22() = fig-canvas(116, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((8, 8), (108, 70), stroke: fig-thin-stroke, fill: none)
  cetz.draw.rect((24, 24), (92, 54), stroke: fig-stroke, fill: none)
  lab((20, 56), [$A$]); lab((94, 56), [$B$]); lab((94, 21), [$C$]); lab((20, 21), [$D$])
  dsh((30, 14), (30, 66)); lab((26, 68), [$P_1$])
  dsh((62, 14), (62, 66)); lab((58, 68), [$P_2$])
  cetz.draw.arc((30, 44), radius: 6, start: 200deg, stop: 340deg, stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.arc((62, 44), radius: 6, start: 200deg, stop: 340deg, stroke: fig-stroke, mark: (end: ">"))
  arw((92, 40), (104, 40)); lab((104, 44), [$N$])
})

// 31-23：U 形导线与可动导线 AB（p.591 右栏，For Problem 16）
#let fig-31-23() = fig-canvas(116, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((14, 14), (14, 52), (94, 52), stroke: fig-stroke)
  cetz.draw.line((14, 14), (94, 14), stroke: fig-stroke)
  cetz.draw.line((94, 14), (94, 52), stroke: fig-stroke)
  lab((96, 55), [$A$]); lab((96, 11), [$B$])
  cetz.draw.line((24, 56), (24, 60), stroke: fig-thin-stroke)
  cetz.draw.line((24, 58), (94, 58), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((59, 62), [15 cm])
  cetz.draw.line((84, 20), (84, 46), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((72, 34), [2 cm])
})

// 31-24：JKL 线圈在磁极间翻转（p.592 顶部，For Problem 19）
#let fig-31-24() = fig-canvas(124, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for bx in (10, 68) {
    pole(bx, 54, bx + 26, 68, 7, 5, [$S$], (bx + 12, 60))
    pole(bx, 18, bx + 26, 32, 7, 5, [$N$], (bx + 12, 24))
    arw((bx - 4, 38), (bx - 4, 48)); lab((bx - 8, 48), [$arrow(B)$])
  }
  cetz.draw.line((14, 42), (32, 46), (46, 44), (52, 38), stroke: fig-stroke)
  lab((22, 48), [$K$]); lab((38, 49), [$L$]); lab((34, 39), [$J$])
  cetz.draw.line((52, 38), (60, 30), (56, 22), stroke: fig-stroke)
  meter((56, 16), 5)
  lab((49, 12), [$P$]); lab((62, 12), [$Q$])
  // (b)
  cetz.draw.line((72, 42), (90, 46), (104, 44), (110, 38), stroke: fig-stroke)
  lab((82, 48), [$K$]); lab((98, 49), [$L$]); lab((104, 40), [$J'$])
  cetz.draw.line((110, 38), (118, 30), (114, 22), stroke: fig-stroke)
  meter((114, 16), 5)
  lab((107, 12), [$P$]); lab((120, 12), [$Q$])
  lab((10, 4), [(a)]); lab((68, 4), [(b)])
})

// 31-25：条形磁铁落过线圈（p.592 右栏，For Problem 21）
#let fig-31-25() = fig-canvas(104, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((48, 46), (56, 56), stroke: fig-stroke, fill: shade)
  cetz.draw.rect((48, 36), (56, 46), stroke: fig-stroke, fill: none)
  lab((52, 52), [$S$]); lab((52, 41), [$N$])
  arw((60, 54), (60, 40)); lab((62, 48), [$v$])
  ell(52, 20, 34, 11)
  arw((92, 34), (76, 26)); lab((90, 38), [wire loop])
})

// 31-26：矩形线圈落入磁极间（p.593 左栏，For Problem 22）
#let fig-31-26() = fig-canvas(104, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  dsh((48, 10), (48, 88))
  cetz.draw.line((43, 54), (49, 54), (49, 88), (43, 88), close: true, stroke: fig-stroke, fill: none)
  cetz.draw.line((68, 92), (68, 62), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((72, 77), [10 cm])
  cetz.draw.line((40, 94), (52, 94), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((26, 97), [2 cm])
  // 磁极块（透视）
  cetz.draw.line((18, 30), (44, 38), (70, 30), (44, 22), close: true, stroke: fig-stroke, fill: shade)
  cetz.draw.line((18, 30), (18, 44), (44, 52), (44, 38), close: true, stroke: fig-stroke, fill: none)
  cetz.draw.line((44, 38), (70, 30), (70, 44), (44, 52), close: true, stroke: fig-stroke, fill: shade2)
  lab((30, 36), [$N$]); lab((56, 40), [$S$])
  cetz.draw.line((78, 42), (78, 60), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((80, 51), [4 cm])
  cetz.draw.line((44, 62), (70, 54), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((62, 64), [3 cm])
})
