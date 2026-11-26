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

// ---- H4 复核辅助：以扫描像素坐标作图（y 向下），由 q(p) 换成画布坐标 ----
#let h4-grey = rgb("#9A9A9A")
#let h4-thick = 1.3pt
#let h4-pts(q, cx, cy, rx, ry, a0, a1, n: 40) = range(n + 1).map(i => {
  let t = (a0 + (a1 - a0) * i / n) * 1deg
  q((cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
})
// 椭圆弧：角度以度计，y 向下（90° 在前方/下方，270° 在后方/上方）
#let h4-arc(q, cx, cy, rx, ry, a0, a1, st: fig-thin-stroke, fc: none) = cetz.draw.line(..h4-pts(q, cx, cy, rx, ry, a0, a1), stroke: st, fill: fc)
#let h4-ar(q, a, b, st: fig-stroke, sc: 1) = cetz.draw.line(q(a), q(b), stroke: st, mark: (end: ">", scale: sc))
#let h4-ln(q, a, b, st: fig-stroke) = cetz.draw.line(q(a), q(b), stroke: st)
#let h4-dl(q, a, b) = cetz.draw.line(q(a), q(b), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
#let h4-poly(q, pts, st: fig-stroke, fc: none, close: true) = cetz.draw.line(..pts.map(q), stroke: st, fill: fc, close: close)
#let h4-lab(q, p, body, angle: 0deg) = cetz.draw.content(q(p), text(size: fig-font-size)[#body], angle: angle)
// 沿椭圆（y 向上角 th，逆时针）的切向箭头
#let h4-tar(q, cx, cy, rx, ry, th, len: 12, st: fig-thin-stroke) = {
  let t = th * 1deg
  let px = cx + rx * calc.cos(t)
  let py = cy - ry * calc.sin(t)
  let vx = -rx * calc.sin(t)
  let vy = -ry * calc.cos(t)
  let nn = calc.sqrt(vx * vx + vy * vy)
  let ux = vx / nn
  let uy = vy / nn
  cetz.draw.line(q((px - len * ux, py - len * uy)), q((px + len * ux, py + len * uy)), stroke: st, mark: (end: ">", scale: 0.7))
}
// 竖线排线（磁极块斜侧面）
#let h4-hatch(q, x0, x1, step, ya, yb) = {
  let x = x0
  while x <= x1 {
    cetz.draw.line(q((x, ya(x))), q((x, yb(x))), stroke: fig-thin-stroke)
    x += step
  }
}
// 带阴影的竖直圆柱：先画本体（盖住后方的弧线）
#let h4-cyl(q, cx, hw, ytop, ybot, ery) = {
  cetz.draw.line(q((cx - hw, ytop)), q((cx - hw, ybot)), q((cx + hw, ybot)), q((cx + hw, ytop)), stroke: none, fill: shade2)
  h4-arc(q, cx, ybot, hw, ery, 0, 180, st: fig-stroke, fc: shade2)
  h4-ln(q, (cx - hw, ytop), (cx - hw, ybot))
  h4-ln(q, (cx + hw, ytop), (cx + hw, ybot))
  h4-arc(q, cx, ytop, hw, ery, 0, 360, st: fig-stroke, fc: white)
}

// 31-8a：平放导线框 PQRS 在匀强磁场中，面积 A（p.576 左栏；按 200 dpi 裁图像素坐标重画）
#let fig-31-8a() = {
  let q(p) = ((p.at(0) - 10) / 4, (450 - p.at(1)) / 4)
  fig-canvas(75, 90, width: 52%, {
    import "@preview/cetz:0.4.2" as cetz
    // N 极块（上）
    cetz.draw.line(q((22, 90)), q((22, 205)), q((232, 205)), q((232, 90)), stroke: fig-stroke)
    cetz.draw.line(q((298, 90)), q((298, 168)), q((232, 205)), stroke: fig-stroke)
    h4-hatch(q, 238, 292, 6, x => 90, x => 205 - (x - 232) * 37 / 66)
    h4-lab(q, (128, 150), [$N$])
    // S 极块（下）
    cetz.draw.line(q((22, 450)), q((22, 352)), q((232, 352)), q((232, 450)), stroke: fig-stroke)
    cetz.draw.line(q((232, 352)), q((298, 267)), q((298, 450)), stroke: fig-stroke)
    h4-hatch(q, 238, 292, 6, x => 352 - (x - 232) * 85 / 66, x => 450)
    h4-lab(q, (125, 410), [$S$])
    // 顶面不可见棱
    h4-ln(q, (22, 352), (92, 272))
    h4-dl(q, (207, 265), (298, 267))
    // 磁场线
    for (x, y1) in ((35, 340), (137, 345), (177, 306), (225, 340), (255, 300)) {
      h4-ar(q, (x, 207), (x, y1), st: fig-thin-stroke, sc: 0.7)
    }
    // 线框 PQRS（双线）与有效面积
    h4-poly(q, ((95, 263), (145, 219), (232, 219), (190, 263)), st: h4-thick, fc: shade)
    h4-poly(q, ((107, 258), (148, 224), (222, 224), (186, 258)), st: fig-thin-stroke)
    h4-lab(q, (172, 241), [area $A$])
    h4-lab(q, (129, 213), [$R$]); h4-lab(q, (254, 215), [$Q$])
    h4-lab(q, (87, 256), [$S$]); h4-lab(q, (201, 276), [$P$])
  })
}

// 31-8b：倾斜导线框，有效投影面积 PQR'S'（p.576 左栏；按 200 dpi 裁图像素坐标重画）
#let fig-31-8b() = {
  let q(p) = ((p.at(0) - 10) / 4, (470 - p.at(1)) / 4)
  fig-canvas(75, 90, width: 52%, {
    import "@preview/cetz:0.4.2" as cetz
    cetz.draw.line(q((17, 110)), q((17, 225)), q((232, 225)), q((232, 110)), stroke: fig-stroke)
    cetz.draw.line(q((298, 110)), q((298, 190)), q((232, 225)), stroke: fig-stroke)
    h4-hatch(q, 238, 292, 6, x => 110, x => 225 - (x - 232) * 35 / 66)
    h4-lab(q, (128, 170), [$N$])
    cetz.draw.line(q((17, 470)), q((17, 375)), q((232, 375)), q((232, 470)), stroke: fig-stroke)
    cetz.draw.line(q((232, 375)), q((298, 290)), q((298, 470)), stroke: fig-stroke)
    h4-hatch(q, 238, 292, 6, x => 375 - (x - 232) * 85 / 66, x => 470)
    h4-lab(q, (125, 430), [$S$])
    // 顶面棱（左棱实线、后棱虚线）
    h4-ln(q, (17, 375), (90, 295))
    h4-dl(q, (90, 291), (298, 291))
    // 磁场线
    for (x, y1) in ((35, 362), (78, 346), (115, 340), (168, 290), (220, 332), (250, 300)) {
      h4-ar(q, (x, if x > 232 { 213 } else { 227 }), (x, y1), st: fig-thin-stroke, sc: 0.7)
    }
    // 有效面积 PQR'S'（深色阴影）
    h4-poly(q, ((170, 310), (222, 310), (222, 342), (195, 352), (137, 351), (162, 317)), st: none, fc: rgb("#8C8C8C"))
    // 倾斜线框 PQRS（双线）
    h4-poly(q, ((174, 240), (234, 308), (197, 350), (134, 272)), st: h4-thick)
    h4-poly(q, ((175, 250), (224, 308), (196, 341), (145, 274)), st: fig-thin-stroke)
    h4-lab(q, (112, 315), [area]); h4-lab(q, (148, 315), [$A$])
    h4-lab(q, (196, 242), [$R$]); h4-lab(q, (127, 275), [$S$]); h4-lab(q, (180, 297), [$R'$])
    h4-lab(q, (246, 306), [$Q$]); h4-lab(q, (211, 360), [$P$]); h4-lab(q, (125, 353), [$S'$])
  })
}

// 31-9：大导线框罩在磁极之间，表面网格小回路，极间区域阴影（p.576 右栏；按 200 dpi 裁图像素坐标重画）
#let fig-31-9() = {
  let q(p) = ((p.at(0) - 20) / 5, (570 - p.at(1)) / 5)
  let bl = (30, 380)
  let br = (497, 390)
  let tl = (205, 262)
  let tr = (598, 238)
  let sp(u, v) = (
    (1 - v) * (bl.at(0) + u * (br.at(0) - bl.at(0))) + v * (tl.at(0) + u * (tr.at(0) - tl.at(0))),
    (1 - v) * (bl.at(1) + u * (br.at(1) - bl.at(1))) + v * (tl.at(1) + u * (tr.at(1) - tl.at(1))),
  )
  let gridst = (paint: h4-grey, thickness: fig-thin-stroke)
  fig-canvas(118, 106, width: 62%, {
    import "@preview/cetz:0.4.2" as cetz
    // 极间阴影区
    h4-poly(q, ((205, 268), (430, 266), (380, 335), (150, 335)), st: none, fc: rgb("#E2E2E2"))
    // 网格
    for i in range(1, 10) { cetz.draw.line(q(sp(i / 10, 0)), q(sp(i / 10, 1)), stroke: gridst) }
    for j in range(1, 6) { cetz.draw.line(q(sp(0, j / 6)), q(sp(1, j / 6)), stroke: gridst) }
    // S 极块（在框下方）
    cetz.draw.line(q((203, 570)), q((203, 405)), q((430, 405)), q((430, 570)), stroke: fig-stroke)
    h4-hatch(q, 436, 494, 5, x => 400 - (x - 430) * 40 / 67, x => 570)
    h4-lab(q, (320, 520), [$S$])
    // N 极块（在框上方）
    cetz.draw.line(q((203, 40)), q((203, 265)), q((430, 265)), q((430, 40)), stroke: fig-stroke)
    cetz.draw.line(q((497, 40)), q((497, 225)), q((430, 265)), stroke: fig-stroke)
    h4-hatch(q, 436, 494, 5, x => 40, x => calc.min(265 - (x - 430) * 40 / 67, 238))
    h4-lab(q, (320, 208), [$N$])
    // 导线框（左棱、远棱右段、右棱、近棱）
    let st = (paint: fig-ink, thickness: h4-thick, join: "round")
    cetz.draw.line(q(bl), q(sp(0, 0.97)), stroke: st)
    cetz.draw.line(q(sp(0.64, 1)), q(tr), q(br), q(bl), stroke: st)
    // 小回路 ΔA 的示意标记
    h4-ln(q, (445, 327), (488, 327), st: fig-stroke)
    h4-ar(q, (488, 327), (488, 336), st: fig-stroke, sc: 0.8)
    h4-dl(q, (488, 336), (488, 358))
    h4-dl(q, (454, 378), (480, 348))
    h4-dl(q, (240, 372), (283, 342))
  })
}

// 31-12：变化磁通的圆柱 + 圆形导线环，环上 E（p.580 右栏；按 200 dpi 裁图像素坐标重画）
#let fig-31-12() = {
  let q(p) = ((p.at(0) - 30) / 4, (500 - p.at(1)) / 4)
  let ring = (paint: fig-ink, thickness: 1.1pt)
  fig-canvas(127.5, 117.5, width: 70%, {
    import "@preview/cetz:0.4.2" as cetz
    // 后半环（被圆柱挡住中段）
    h4-arc(q, 286, 282, 244, 143, 180, 263, st: ring)
    h4-arc(q, 286, 282, 244, 143, 277, 360, st: ring)
    h4-cyl(q, 287, 25, 105, 492, 10)
    // 前半环
    h4-arc(q, 286, 282, 244, 143, 0, 180, st: ring)
    // 变化磁通 Δφ_B
    h4-ar(q, (287, 40), (287, 98))
    h4-lab(q, (346, 66), [$Delta phi_B$])
    // 环上 E
    h4-ar(q, (102, 170), (72, 187)); h4-lab(q, (92, 158), [$E$])
    h4-ar(q, (468, 163), (432, 150)); h4-lab(q, (456, 146), [$E$])
    h4-ar(q, (92, 384), (128, 409)); h4-lab(q, (100, 408), [$E$])
    h4-ar(q, (452, 410), (485, 390)); h4-lab(q, (470, 405), [$E$])
    // 半径 r
    h4-ln(q, (292, 284), (186, 321))
    h4-ar(q, (150, 334), (87, 357))
    h4-lab(q, (167, 327), [$r$])
  })
}

// 31-13：无导线的三层圆形电场线，r 与公式（p.580 右栏；按 200 dpi 裁图像素坐标重画）
#let fig-31-13() = {
  let q(p) = ((p.at(0) - 20) / 4, (500 - p.at(1)) / 4)
  let rings = ((108, 66), (185, 108), (247, 140))
  fig-canvas(135, 117.5, width: 70%, {
    import "@preview/cetz:0.4.2" as cetz
    for r in rings { h4-arc(q, 287, 282, r.at(0), r.at(1), 180, 262) }
    for r in rings { h4-arc(q, 287, 282, r.at(0), r.at(1), 278, 360) }
    h4-cyl(q, 287, 26, 105, 492, 10)
    for r in rings { h4-arc(q, 287, 282, r.at(0), r.at(1), 0, 180) }
    h4-tar(q, 287, 282, 108, 66, 345)
    h4-tar(q, 287, 282, 185, 108, 338)
    h4-tar(q, 287, 282, 185, 108, 154)
    h4-tar(q, 287, 282, 247, 140, 330)
    h4-ar(q, (287, 45), (287, 100))
    h4-lab(q, (346, 68), [$Delta phi_B$])
    // 半径 r（从圆柱中心到外圈）
    h4-ln(q, (292, 285), (216, 321))
    h4-ar(q, (176, 340), (108, 372))
    h4-lab(q, (196, 331), [$r$])
    // E 与小箭头
    h4-lab(q, (163, 238), [$E$])
    h4-ar(q, (198, 243), (180, 257), sc: 0.7)
    // 沿透视斜写的公式 E = (1/2πr)(Δφ_B/Δt)
    h4-lab(q, (480, 403), [$E = 1/(2 pi r) thin (Delta phi_B)/(Delta t)$], angle: 24deg)
  })
}

// 31-14：betatron 示意（p.581 下部；按 210 dpi 裁图像素坐标重画，图内无文字）
#let fig-31-14() = {
  let q(p) = ((p.at(0) - 30) / 10, (1160 - p.at(1)) / 10)
  let ccx = 565
  let ccy = 672
  fig-canvas(126, 114, width: 72%, {
    import "@preview/cetz:0.4.2" as cetz
    // ---- 铁轭：上横梁、右立柱、下横梁 ----
    h4-poly(q, ((440, 190), (552, 236), (552, 402), (440, 350)))
    h4-poly(q, ((440, 190), (1030, 32), (1143, 66), (552, 236)))
    h4-ln(q, (1143, 66), (1097, 880))
    h4-ln(q, (552, 402), (1030, 248))
    h4-ln(q, (1030, 248), (1000, 800))
    h4-ln(q, (915, 290), (915, 440))
    h4-ln(q, (448, 918), (448, 1088))
    h4-ln(q, (448, 1088), (548, 1150))
    h4-ln(q, (548, 1005), (548, 1150))
    h4-ln(q, (548, 1150), (1097, 880))
    h4-ln(q, (548, 1005), (1000, 800))
    h4-ln(q, (1000, 800), (1097, 880))
    h4-ln(q, (448, 918), (490, 942))
    // 右立柱上的线圈与引线
    for k in range(6) {
      let y0 = 430 + k * 15
      cetz.draw.line(q((905, y0)), q((1015, y0 + 58)), q((1123, y0 + 15)), stroke: fig-thin-stroke)
    }
    h4-ln(q, (1280, 378), (1100, 458))
    h4-ln(q, (985, 495), (895, 528))
    // ---- 中央立柱（上端藏在上横梁后，下端落在下横梁内）----
    h4-ln(q, (487, 380), (487, 945))
    h4-ln(q, (493, 380), (493, 945))
    h4-ln(q, (620, 384), (620, 945))
    h4-ln(q, (628, 384), (628, 945))
    cetz.draw.line(..h4-pts(q, 557, 945, 70, 55, 0, 180), stroke: fig-stroke)
    // ---- 环形真空室（后半被立柱遮住）----
    let hidden(t) = {
      let x = ccx + 365 * calc.cos(t * 1deg)
      calc.sin(t * 1deg) < 0 and x > 475 and x < 640
    }
    for (rx, ry, cy) in ((365, 198, 672), (300, 150, 665)) {
      let segs = ((0, 180),)
      cetz.draw.line(..h4-pts(q, ccx, cy, rx, ry, 0, 180), stroke: fig-stroke)
      cetz.draw.line(..h4-pts(q, ccx, cy, rx, ry, 180, 231), stroke: fig-stroke)
      cetz.draw.line(..h4-pts(q, ccx, cy, rx, ry, 309, 360), stroke: fig-stroke)
    }
    for i in range(0, 90) {
      let t = i * 4
      if not hidden(t) {
        let a = t * 1deg
        cetz.draw.line(
          q((ccx + 300 * calc.cos(a) + 12 * calc.cos(a), 665 + 150 * calc.sin(a) + 12 * calc.sin(a))),
          q((ccx + 365 * calc.cos(a) - 6 * calc.cos(a), 672 + 198 * calc.sin(a) - 6 * calc.sin(a))),
          stroke: fig-thin-stroke)
      }
    }
    // ---- 12 个 C 形磁铁：(x0, y0, x1, y1, 开口方向) ----
    let mags = (
      (415, 378, 472, 475, "u"), (635, 382, 685, 470, "u"), (232, 440, 330, 520, "u"),
      (140, 520, 262, 595, "u"), (130, 618, 262, 750, "u"), (208, 685, 330, 860, "u"),
      (415, 740, 478, 930, "l"), (610, 752, 670, 945, "r"), (750, 722, 865, 905, "u"),
      (855, 650, 990, 820, "u"), (875, 565, 1000, 660, "u"), (805, 468, 892, 560, "u"),
    )
    for m in mags {
      let (x0, y0, x1, y1, k) = m
      let w = (x1 - x0) * 0.28
      let t = (y1 - y0) * 0.28
      let pts = if k == "u" {
        ((x0, y0), (x1, y0), (x1, y1), (x1 - w, y1), (x1 - w, y0 + t), (x0 + w, y0 + t), (x0 + w, y1), (x0, y1))
      } else if k == "l" {
        ((x0, y0), (x1, y0), (x1, y0 + t * 0.8), (x0 + w, y0 + t * 0.8), (x0 + w, y1 - t * 0.8), (x1, y1 - t * 0.8), (x1, y1), (x0, y1))
      } else {
        ((x1, y0), (x0, y0), (x0, y0 + t * 0.8), (x1 - w, y0 + t * 0.8), (x1 - w, y1 - t * 0.8), (x0, y1 - t * 0.8), (x0, y1), (x1, y1))
      }
      h4-poly(q, pts, fc: white)
    }
    // ---- 线圈（三道短线）与引线：(引线起点, 线圈中心) ----
    let leads = (
      ((380, 392), (430, 462)), ((715, 368), (670, 440)), ((155, 462), (250, 505)),
      ((48, 592), (160, 598)), ((42, 702), (143, 697)), ((68, 716), (152, 708)),
      ((108, 797), (213, 768)), ((160, 837), (240, 800)), ((373, 912), (433, 850)),
      ((393, 980), (445, 880)), ((715, 975), (655, 875)), ((672, 900), (645, 862)),
      ((940, 890), (830, 830)), ((1050, 745), (970, 742)), ((1060, 760), (975, 748)),
      ((1082, 623), (975, 630)),
    )
    for l in leads {
      let (a, c) = l
      h4-ln(q, a, c, st: fig-thin-stroke)
      for d in (-5, 0, 5) {
        h4-ln(q, (c.at(0) - 13, c.at(1) + d), (c.at(0) + 13, c.at(1) + d), st: fig-thin-stroke)
      }
    }
  })
}

// 31-15：感应电场环流律四幅（p.582 上部；按 200 dpi 裁图像素坐标重画，路径为扫描中的白线，此处用灰线）
#let fig-31-15() = {
  let q(p) = ((p.at(0) - 30) / 10, (850 - p.at(1)) / 10)
  let pst = (paint: h4-grey, thickness: fig-thin-stroke)
  let vecs(l) = for v in l { h4-ar(q, v.at(0), v.at(1)) }
  let loop(pts) = cetz.draw.line(..smooth-path(pts.map(q), samples: 8), stroke: pst)
  let dotc(p) = cetz.draw.circle(q(p), radius: 2, stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dotted"))
  fig-canvas(138, 85, width: 100%, {
    import "@preview/cetz:0.4.2" as cetz
    // (a) 左：透视，带 Δφ_B 的圆柱
    h4-arc(q, 447, 228, 163, 78, 0, 360, st: pst)
    h4-cyl(q, 450, 20, 100, 355, 8)
    h4-ar(q, (450, 45), (450, 98))
    h4-lab(q, (482, 55), [$Delta phi_B$])
    vecs((
      ((428, 155), (360, 155)), ((552, 178), (490, 147)), ((593, 228), (593, 182)), ((552, 278), (614, 248)),
      ((450, 298), (542, 298)), ((345, 280), (413, 313)), ((304, 230), (304, 272)), ((347, 178), (285, 208)),
    ))
    // (a) 右：俯视，圆路径，E 等长
    h4-arc(q, 955, 230, 145, 145, 0, 360, st: pst)
    dotc((952, 226))
    vecs((
      ((955, 82), (865, 82)), ((1055, 125), (995, 65)), ((1098, 225), (1098, 138)), ((1055, 330), (1117, 268)),
      ((955, 370), (1043, 370)), ((853, 330), (915, 392)), ((810, 228), (810, 318)), ((850, 125), (788, 187)),
    ))
    for p in ((1043, 85), (803, 143), (1097, 315), (850, 360)) { h4-lab(q, p, [$arrow(E)$]) }
    h4-lab(q, (700, 397), [(a)])
    // (b) 偏心路径
    loop(((92, 690), (105, 590), (180, 525), (290, 500), (380, 495), (382, 640), (365, 712), (300, 775), (200, 790), (130, 745), (92, 690)))
    dotc((321, 645))
    vecs((
      ((135, 545), (115, 580)), ((91, 648), (91, 690)), ((133, 750), (153, 787)), ((263, 790), (320, 812)),
      ((322, 762), (405, 762)), ((365, 712), (468, 650)), ((380, 645), (380, 480)), ((362, 578), (258, 515)),
      ((320, 531), (237, 533)), ((264, 507), (207, 530)),
    ))
    h4-lab(q, (233, 850), [(b)])
    // (c) 非圆路径
    loop(((700, 535), (790, 545), (865, 570), (868, 630), (820, 690), (740, 770), (650, 815), (585, 800), (580, 720), (555, 640), (560, 575), (630, 545), (700, 535)))
    dotc((677, 643))
    vecs((
      ((750, 543), (693, 503)), ((655, 553), (548, 580)), ((556, 615), (543, 685)), ((592, 687), (640, 783)),
      ((592, 816), (640, 840)), ((772, 725), (817, 672)), ((865, 622), (861, 572)),
    ))
    h4-lab(q, (733, 850), [(c)])
    // (d) 非共面路径，带 Δφ_B 的圆柱
    loop(((1070, 612), (1010, 650), (1025, 715), (1090, 745), (1160, 748), (1260, 748), (1310, 725), (1318, 680), (1295, 640), (1255, 608), (1200, 595), (1150, 602), (1070, 612)))
    h4-cyl(q, 1170, 20, 548, 805, 8)
    h4-ln(q, (1130, 748), (1260, 748), st: pst)
    h4-ar(q, (1170, 495), (1170, 546))
    h4-lab(q, (1202, 510), [$Delta phi_B$])
    vecs((
      ((1147, 606), (1077, 606)), ((1070, 628), (1007, 656)), ((1025, 678), (1025, 722)), ((1068, 730), (1133, 763)),
      ((1170, 748), (1262, 748)), ((1215, 778), (1290, 765)), ((1270, 765), (1335, 730)), ((1313, 710), (1313, 667)),
      ((1270, 627), (1207, 593)),
    ))
    h4-lab(q, (1170, 850), [(d)])
  })
}

// 31-16a：电流的圆形磁场，按 1/r 衰减（p.583 左栏；按 220 dpi 裁图像素坐标重画）
#let fig-31-16a() = {
  let q(p) = ((p.at(0) - 60) / 6, (560 - p.at(1)) / 6)
  let rings = ((258, 142, 312), (196, 118, 314), (115, 72, 302))
  fig-canvas(96.7, 90, width: 60%, {
    import "@preview/cetz:0.4.2" as cetz
    for r in rings { h4-arc(q, 346, r.at(2), r.at(0), r.at(1), 180, 263) }
    for r in rings { h4-arc(q, 346, r.at(2), r.at(0), r.at(1), 277, 360) }
    // 针状导线：锥形箭头向上，针身渐尖
    cetz.draw.line(q((348, 540)), q((358, 118)), q((338, 118)), stroke: fig-thin-stroke, fill: h4-grey, close: true)
    cetz.draw.line(q((348, 40)), q((378, 103)), q((318, 103)), stroke: fig-stroke, fill: fig-ink, close: true)
    for r in rings { h4-arc(q, 346, r.at(2), r.at(0), r.at(1), 0, 180) }
    h4-tar(q, 346, 312, 258, 142, 151)
    h4-tar(q, 346, 312, 258, 142, 340)
    h4-tar(q, 346, 314, 196, 118, 158)
    h4-tar(q, 346, 302, 115, 72, 167)
    h4-tar(q, 346, 302, 115, 72, 339)
    h4-lab(q, (382, 62), [$I$])
    h4-lab(q, (558, 352), [$1\/r$], angle: -22deg)
  })
}

// 31-16b：变化磁通的圆形电场，按 1/r 衰减（p.583 右栏；按 220 dpi 裁图像素坐标重画）
#let fig-31-16b() = {
  let q(p) = ((p.at(0) - 40) / 6, (565 - p.at(1)) / 6)
  let rings = ((262, 145, 305), (195, 118, 305), (115, 72, 304))
  fig-canvas(100, 91, width: 60%, {
    import "@preview/cetz:0.4.2" as cetz
    for r in rings { h4-arc(q, 338, r.at(2), r.at(0), r.at(1), 180, 268) }
    for r in rings { h4-arc(q, 338, r.at(2), r.at(0), r.at(1), 272, 360) }
    h4-cyl(q, 350, 30, 100, 545, 12)
    for r in rings { h4-arc(q, 338, r.at(2), r.at(0), r.at(1), 0, 180) }
    h4-tar(q, 338, 305, 262, 145, 151)
    h4-tar(q, 338, 305, 262, 145, 340)
    h4-tar(q, 338, 305, 195, 118, 160)
    h4-tar(q, 338, 304, 115, 72, 165)
    h4-ar(q, (347, 30), (347, 98))
    h4-lab(q, (462, 48), [$Delta phi_B \/ Delta t$])
    h4-lab(q, (566, 355), [$1\/r$], angle: -22deg)
  })
}

// 31-17：断线接平行板，(a)(b) 两幅（p.583 右栏；按 220 dpi 裁图像素坐标重画）
#let fig-31-17() = {
  let q(p) = ((p.at(0) - 90) / 6, (770 - p.at(1)) / 6)
  fig-canvas(83.3, 123.3, width: 44%, {
    import "@preview/cetz:0.4.2" as cetz
    for (cx, lx) in ((205, "a"), (440, "b")) {
      if lx == "b" {
        for (cy, rx, ry) in ((205, 100, 38), (300, 105, 37), (602, 102, 38)) {
          h4-arc(q, cx, cy, rx, ry, 0, 360)
          h4-tar(q, cx, cy, rx, ry, 340, len: 14)
        }
        for y in (205, 308, 602) { h4-lab(q, (565, y), [$B$]) }
      }
      // 导线：上段带箭头，下段带箭头
      h4-ar(q, (cx, 408), (cx, 55))
      h4-ln(q, (cx, 530), (cx, 740))
      h4-ar(q, (cx, 702), (cx, 676))
      // 两块圆板
      for cy in (408, 495) {
        h4-arc(q, cx, cy, 80, 32, 0, 360, st: h4-thick, fc: shade2)
      }
      h4-ln(q, (cx, 408), (cx, 380))
      h4-lab(q, (cx + 25, 95), [$I$])
      h4-lab(q, (cx - 95, 747), [(#lx)])
    }
  })
}

// 31-18：安培环流律佯谬四幅（p.584 底部）；按扫描 1420×690 裁图（200 dpi）坐标换算
#let fig-31-18() = fig-canvas(124, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 11.5, (690 - y) / 11.5)
  let E(cx, cy, rx, ry, st: fig-thin-stroke, fc: none) = ell(cx / 11.5, (690 - cy) / 11.5, rx / 11.5, ry / 11.5, st: st, fc: fc)
  let L(a, b) = cetz.draw.line(P(..a), P(..b), stroke: fig-stroke)
  let cup(x) = smooth-line((P(x - 108, 270), P(x - 100, 330), P(x - 60, 380), P(x, 396), P(x + 60, 380), P(x + 100, 330), P(x + 108, 270)), samples: 6, fc: shade)
  let wire-arrows(x) = {
    cetz.draw.line(P(x, 640), P(x, 585), stroke: fig-stroke)
    cetz.draw.line(P(x, 600), P(x, 570), stroke: fig-stroke, mark: (end: ">"))
  }
  // (a)
  cetz.draw.line(P(272, 640), P(272, 60), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(272, 600), P(272, 575), stroke: fig-stroke, mark: (end: ">"))
  E(272, 270, 108, 40, fc: shade)
  lab(P(178, 218), [$B$]); lab(P(200, 645), [(a)])
  // (b)
  cetz.draw.line(P(561, 640), P(561, 60), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(561, 600), P(561, 575), stroke: fig-stroke, mark: (end: ">"))
  cup(561)
  E(561, 270, 108, 40)
  lab(P(468, 218), [$B$]); lab(P(490, 645), [(b)])
  // (c)：导线在两极板间中断
  cetz.draw.line(P(849, 345), P(849, 60), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(849, 640), P(849, 470), stroke: fig-stroke)
  cetz.draw.line(P(849, 600), P(849, 575), stroke: fig-stroke, mark: (end: ">"))
  E(849, 270, 108, 40, fc: shade)
  E(849, 342, 68, 22, st: fig-stroke, fc: shade2)
  E(849, 440, 68, 22, st: fig-stroke, fc: shade2)
  lab(P(870, 85), [$I$]); lab(P(762, 218), [$B$]); lab(P(778, 645), [(c)])
  // (d)：杯形曲面穿过两极板之间
  cetz.draw.line(P(1138, 345), P(1138, 60), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(1138, 640), P(1138, 470), stroke: fig-stroke)
  cetz.draw.line(P(1138, 600), P(1138, 575), stroke: fig-stroke, mark: (end: ">"))
  cup(1138)
  E(1138, 270, 108, 40)
  E(1138, 350, 68, 22, st: (paint: fig-ink, dash: "dashed"), fc: shade2)
  E(1138, 440, 68, 22, st: fig-stroke, fc: shade2)
  lab(P(1160, 85), [$I$]); lab(P(1050, 218), [$B$]); lab(P(1066, 645), [(d)])
})

// 31-19：电磁辐射机制，运动边界与矩形回路（p.586）；按扫描 750×2050 裁图（200 dpi）坐标换算
#let fig-31-19() = fig-canvas(100, 184, width: 37%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 118) / 6.2, (1150 - y) / 6.2)
  let ln(a, b, st: fig-stroke) = cetz.draw.line(P(..a), P(..b), stroke: st)
  let ar(a, b) = cetz.draw.line(P(..a), P(..b), stroke: fig-stroke, mark: (end: ">"))
  let thick = (paint: fig-ink, thickness: 1.6pt)
  let tar(a, b) = cetz.draw.line(P(..a), P(..b), stroke: thick, mark: (end: ">", fill: fig-ink))
  let lb(a, t) = lab(P(..a), t)
  // (a) 磁场区在左（淡底），边界虚线向右运动
  cetz.draw.rect(P(118, 40), P(400, 555), stroke: none, fill: shade)
  ar((342, 442), (722, 442)); lb((715, 425), [$x$])
  ar((342, 442), (342, 78)); lb((354, 78), [$y$])
  ln((342, 442), (185, 550)); lb((192, 548), [$z$])
  cetz.draw.line(P(400, 40), P(400, 555), stroke: (paint: fig-ink, dash: "dashed"))
  tar((420, 168), (480, 168)); lb((446, 152), [$v$])
  tar((420, 503), (480, 503)); lb((446, 488), [$v$])
  lb((190, 118), [$B$]); lb((190, 300), [$B$]); lb((290, 395), [$B$])
  ln((350, 303), (632, 303)); ln((632, 303), (632, 438)); ln((350, 438), (632, 438))
  tar((342, 438), (342, 305)); lb((358, 400), [$E$])
  cetz.draw.line(P(585, 303), P(585, 438), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lb((596, 370), [$l$]); lb((512, 458), [$L$]); lb((712, 540), [(a)])
  // (b) x-z 平面回路
  cetz.draw.rect(P(118, 605), P(745, 1145), stroke: none, fill: shade)
  ar((342, 928), (722, 928)); lb((712, 913), [$x$])
  ar((342, 928), (342, 650)); lb((354, 645), [$y$])
  cetz.draw.line(P(342, 928), P(140, 1085), stroke: (paint: fig-ink, dash: "dashed"))
  lb((140, 1100), [$z$])
  cetz.draw.line(P(195, 1135), P(740, 688), stroke: (paint: fig-ink, dash: "dashed"))
  tar((590, 805), (650, 805)); lb((615, 790), [$v$])
  tar((305, 1065), (385, 1065)); lb((342, 1050), [$v$])
  cetz.draw.line(P(342, 930), P(610, 930), P(548, 1000), P(272, 1000), stroke: fig-stroke)
  tar((300, 970), (342, 930)); lb((290, 938), [$B'$])
  cetz.draw.line(P(570, 930), P(490, 985), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lb((518, 963), [$l$]); lb((500, 915), [$L$]); lb((178, 898), [$E$]); lb((712, 1110), [(b)])
})

// 31-20：匀速电荷的场，两幅（p.588 右栏）；按扫描 830×350 裁图（200 dpi）坐标换算
#let fig-31-20() = fig-canvas(100, 44, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 20) / 8, (350 - y) / 8)
  let lb(a, t) = lab(P(..a), t)
  let tar(a, b) = cetz.draw.line(P(..a), P(..b), stroke: (paint: fig-ink, thickness: 1.4pt), mark: (end: ">", fill: fig-ink))
  let charge(cx, cy) = {
    cetz.draw.circle(P(cx, cy), radius: 0.5, fill: fig-ink, stroke: none)
    for i in range(16) {
      let a = i * 22.5deg
      cetz.draw.line(P(cx + 9 * calc.cos(a), cy + 9 * calc.sin(a)), P(cx + 38 * calc.cos(a), cy + 38 * calc.sin(a)), stroke: fig-thin-stroke)
    }
  }
  let person(cx, walk) = {
    cetz.draw.circle(P(cx, 183), radius: 1.1, stroke: fig-stroke)
    cetz.draw.line(P(cx - 12, 200), P(cx + 12, 200), P(cx + 15, 280), P(cx - 15, 280), close: true, stroke: fig-stroke)
    if walk {
      cetz.draw.line(P(cx - 6, 280), P(cx - 18, 320), stroke: fig-stroke)
      cetz.draw.line(P(cx + 6, 280), P(cx + 10, 320), stroke: fig-stroke)
    } else {
      cetz.draw.line(P(cx - 6, 280), P(cx - 7, 320), stroke: fig-stroke)
      cetz.draw.line(P(cx + 6, 280), P(cx + 7, 320), stroke: fig-stroke)
    }
  }
  charge(226, 101); tar((238, 101), (308, 101)); lb((290, 78), [$v$]); lb((200, 44), [(a)])
  person(155, true); tar((248, 243), (322, 243)); lb((290, 228), [$v$])
  charge(460, 101); tar((472, 101), (545, 101))
  ell((515 - 20) / 8, (350 - 101) / 8, 1.2, 2.7, st: fig-stroke)
  lb((537, 123), [$B$]); lb((490, 44), [(b)])
  person(530, false)
})

// 31-21：电磁波谱条带图（p.589 顶部）；按扫描 1460×370 裁图（200 dpi）坐标换算
#let fig-31-21() = fig-canvas(130, 33, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 11.2, (370 - y) / 11.2)
  let lb(a, t) = cetz.draw.content(P(..a), text(size: fig-font-size * 0.85)[#t])
  let ts(a, t) = cetz.draw.content(P(..a), text(size: fig-font-size * 0.8)[#t])
  let ln(..pts, st: fig-stroke) = cetz.draw.line(..pts.pos().map(q => P(..q)), stroke: st)
  let dd = (paint: fig-ink, dash: "dashed")
  // 钢轨状双线与刻度
  ln((160, 215), (1330, 215)); ln((160, 238), (1330, 238))
  ln((115, 213), (135, 213), st: dd); ln((115, 238), (135, 238), st: dd)
  ln((1345, 215), (1365, 215), st: dd); ln((1345, 238), (1365, 238), st: dd)
  for x in (205, 325, 445, 570, 692, 815, 937, 1060, 1180, 1300) { ln((x, 215), (x, 238)) }
  let fl = ((205, [$10^4$]), (325, [$10^6$]), (445, [$10^8$]), (570, [$10^(10)$]), (692, [$10^(12)$]), (815, [$10^(14)$]), (937, [$10^(16)$]), (1060, [$10^(18)$]))
  for t in fl { ts((t.at(0), 262), t.at(1)) }
  ts((1260, 262), [$f$ in cycles/sec])
  let wl = ((225, [$10^4$]), (350, [$10^2$]), (475, [$10^0$]), (605, [$10^(-2)$]), (735, [$10^(-4)$]), (855, [$10^(-6)$]), (980, [$10^(-8)$]), (1100, [$10^(-10)$]))
  for t in wl { ts((t.at(0), 295), t.at(1)) }
  ts((1260, 295), [$lambda$ in meters])
  // 频段
  ln((205, 179), (415, 179)); cetz.draw.line(P(290, 179), P(300, 170), P(310, 179), stroke: fig-stroke)
  cetz.draw.line(P(205, 178), P(112, 178), stroke: dd, mark: (end: ">"))
  lb((295, 155), [radio waves])
  ln((445, 179), (610, 179)); ln((610, 179), (650, 208), st: dd)
  lb((505, 133), [micro-]); lb((505, 155), [waves])
  ln((598, 150), (610, 135), (840, 133), (850, 150), st: fig-stroke)
  lb((735, 103), [infrared])
  ln((850, 95), (850, 238), st: dd); ln((862, 95), (862, 238), st: dd)
  cetz.draw.line(P(890, 72), P(872, 66), P(858, 80), stroke: fig-stroke, mark: (end: ">", scale: 0.6))
  lb((937, 72), [visible])
  ln((865, 185), (880, 178), (970, 178), st: fig-stroke); ln((970, 178), (972, 198), st: dd)
  lb((920, 157), [ultraviolet])
  ln((925, 140), (935, 133), (1090, 133), st: fig-stroke); ln((1090, 133), (1225, 133), st: dd)
  cetz.draw.line(P(1190, 133), P(1228, 133), stroke: dd, mark: (end: ">"))
  lb((1010, 105), [x-rays])
  ln((990, 197), (1000, 182), (1260, 182), st: dd)
  cetz.draw.line(P(1220, 182), P(1262, 182), stroke: dd, mark: (end: ">"))
  lb((1120, 157), [$gamma$-rays])
})

// 31-22：矩形回路绕 P1/P2 轴转动（p.591 左栏，For Problem 15）；按扫描 720×520 裁图（200 dpi）坐标换算
#let fig-31-22() = fig-canvas(116, 84, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6.2, (520 - y) / 6.2)
  let lb(a, t) = lab(P(..a), t)
  let heavy = (paint: fig-ink, thickness: 1.5pt)
  cetz.draw.rect(P(80, 38), P(695, 428), stroke: heavy, fill: none)
  cetz.draw.rect(P(155, 160), P(582, 312), stroke: heavy, fill: none)
  lb((124, 160), [$A$]); lb((608, 150), [$B$]); lb((608, 322), [$C$]); lb((124, 312), [$D$])
  for x in (155, 368) {
    cetz.draw.line(P(x, 65), P(x, 390), stroke: (paint: fig-ink, dash: "dashed"))
    cetz.draw.arc(P(x, 143), radius: 1.6, start: 20deg, stop: 340deg, stroke: fig-stroke, mark: (end: ">", scale: 0.6))
  }
  lb((178, 75), [$P_1$]); lb((391, 75), [$P_2$])
  cetz.draw.line(P(125, 205), P(665, 205), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line(P(125, 272), P(665, 272), stroke: fig-stroke, mark: (end: ">"))
  lb((650, 240), [$arrow(B)$])
})

// 31-23：U 形导线与可动导线 AB（p.591 右栏，For Problem 16）；按扫描 620×470 裁图（200 dpi）坐标换算
#let fig-31-23() = fig-canvas(113, 86, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 5.5, (470 - y) / 5.5)
  let lb(a, t) = lab(P(..a), t)
  let heavy = (paint: fig-ink, thickness: 1.4pt)
  cetz.draw.rect(P(5, 15), P(612, 452), stroke: heavy, fill: none)
  cetz.draw.line(P(600, 200), P(25, 200), P(25, 298), P(600, 298), stroke: heavy)
  cetz.draw.line(P(568, 200), P(568, 298), stroke: fig-stroke)
  cetz.draw.rect(P(556, 192), P(580, 207), stroke: fig-stroke, fill: none)
  cetz.draw.rect(P(556, 291), P(580, 306), stroke: fig-stroke, fill: none)
  lb((598, 172), [$A$]); lb((598, 328), [$B$])
  cetz.draw.line(P(25, 90), P(25, 190), stroke: fig-thin-stroke)
  cetz.draw.line(P(568, 90), P(568, 190), stroke: fig-thin-stroke)
  cetz.draw.line(P(278, 115), P(28, 115), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.line(P(362, 115), P(565, 115), stroke: fig-thin-stroke, mark: (end: ">"))
  lb((320, 115), [15 cm])
  cetz.draw.line(P(163, 235), P(163, 203), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.line(P(163, 268), P(163, 296), stroke: fig-thin-stroke, mark: (end: ">"))
  lb((155, 252), [2 cm])
})

// 31-24：JKL 线圈在磁极间（p.592 顶部，For Problem 19）；按扫描 1420×790 裁图（200 dpi）坐标换算
#let fig-31-24() = fig-canvas(121, 68, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 20) / 11.5, (780 - y) / 11.5)
  let lb(a, t) = lab(P(..a), t)
  let ln(..pts, st: fig-stroke) = cetz.draw.line(..pts.pos().map(q => P(..q)), stroke: st)
  let sm(..pts) = smooth-line(pts.pos().map(q => P(..q)), samples: 6)
  ln((28, 18), (1410, 18), (1410, 770), (28, 770), (28, 18), st: fig-thin-stroke)
  for dx in (0, 680) {
    // S 磁极块
    ln((170 + dx, 100), (170 + dx, 290), (358 + dx, 290), (358 + dx, 115))
    ln((358 + dx, 290), (418 + dx, 268), (418 + dx, 115))
    for i in range(1, 7) { ln((358 + dx + 10 * i, 285 - 3 * i), (358 + dx + 10 * i, 120), st: fig-thin-stroke) }
    lb((264 + dx, 205), text(weight: "bold")[$S$])
    // N 磁极块
    ln((170 + dx, 690), (170 + dx, 485), (240 + dx, 445), (418 + dx, 445), (418 + dx, 640))
    ln((170 + dx, 485), (358 + dx, 485), (358 + dx, 690))
    ln((358 + dx, 485), (418 + dx, 445))
    for i in range(1, 7) { ln((358 + dx + 10 * i, 480 - 6 * i), (358 + dx + 10 * i, 650 - 3 * i), st: fig-thin-stroke) }
    lb((264 + dx, 575), text(weight: "bold")[$N$])
    // B 箭头
    cetz.draw.line(P(168 + dx, 440), P(168 + dx, 345), stroke: fig-stroke, mark: (end: ">"))
    ln((168 + dx, 440), (168 + dx, 690), st: fig-thin-stroke)
    lb((125 + dx, 380), [$arrow(B)$])
    // 电流表
    let mx = dx + (if dx == 0 { 0 } else { 3 })
    ln((482 + mx, 600), (570 + mx, 590), (570 + mx, 650), (470 + mx, 670), (482 + mx, 600))
    ln((570 + mx, 590), (580 + mx, 575), (580 + mx, 635), (570 + mx, 650))
    ln((482 + mx, 600), (500 + mx, 580), (580 + mx, 575), st: fig-thin-stroke)
    cetz.draw.circle(P(515 + mx, 628), radius: 1.9, stroke: fig-thin-stroke)
    ln((515 + mx, 620), (508 + mx, 645), st: fig-thin-stroke)
    for tx in (508, 548) { cetz.draw.circle(P(tx + mx, 574), radius: 0.7, stroke: fig-stroke, fill: none) }
    lb((487 + mx, 553), [$P$]); lb((587 + mx, 553), [$Q$])
  }
  // 线圈与导线：坐标取自扫描 p.592（200 dpi 像素；换算 src = 扫描 − (250, 167)）
  let Q(x, y) = P(x - 250, y - 167)
  let smq(..pts) = smooth-line(pts.pos().map(q => Q(..q)), samples: 6)
  // (a)
  smq((462, 543), (472, 532), (500, 525), (540, 521), (580, 522), (610, 526), (630, 533), (645, 539), (660, 537), (700, 537), (750, 537), (765, 540), (780, 552), (790, 575), (793, 610), (793, 650), (792, 690), (794, 725), (796, 738))
  smq((462, 543), (472, 553), (500, 560), (540, 561), (580, 559), (610, 553), (630, 548), (645, 547), (680, 547), (720, 548), (740, 555), (755, 575), (762, 600), (760, 630), (757, 660), (756, 700), (756, 727))
  // (b)
  smq((1142, 540), (1150, 531), (1190, 525), (1230, 523), (1270, 524), (1300, 528), (1330, 530), (1360, 526), (1390, 522), (1410, 521), (1420, 526), (1400, 534), (1392, 540), (1387, 550), (1385, 562), (1395, 572), (1420, 582), (1437, 597), (1445, 617), (1439, 645), (1436, 680), (1438, 715), (1440, 735))
  smq((1142, 540), (1150, 548), (1190, 553), (1230, 555), (1270, 553), (1310, 547), (1330, 545), (1382, 544))
  smq((1392, 544), (1430, 544), (1452, 550), (1467, 562), (1475, 580), (1474, 605), (1475, 630), (1477, 680), (1480, 720), (1480, 735))
  // 标注
  lb((1142 - 250, 565 - 167), [$K$]); lb((1313 - 250, 511 - 167), [$J$]); lb((1295 - 250, 566 - 167), [$L$])
  lb((451 - 250, 573 - 167), [$K$]); lb((635 - 250, 513 - 167), [$L$]); lb((616 - 250, 573 - 167), [$J$])
  lb((370, 725), [(a)]); lb((1050, 725), [(b)])
})

// 31-25：条形磁铁落过线圈（p.592 右栏，For Problem 21）；按扫描 660×410 裁图（200 dpi）坐标换算
#let fig-31-25() = fig-canvas(103, 64, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6.4, (400 - y) / 6.4)
  let lb(a, t) = lab(P(..a), t)
  cetz.draw.rect(P(8, 45), P(650, 382), stroke: fig-stroke, fill: none)
  // 磁铁（圆柱）
  cetz.draw.line(P(307, 120), P(307, 205), stroke: fig-stroke)
  cetz.draw.line(P(335, 120), P(335, 205), stroke: fig-stroke)
  cetz.draw.line(P(307, 205), P(321, 210), P(335, 205), stroke: fig-stroke)
  ell(321 / 6.4, (400 - 120) / 6.4, 14 / 6.4, 6 / 6.4)
  lb((321, 138), [$S$]); lb((321, 185), [$N$])
  // 下落标记线
  cetz.draw.line(P(308, 62), P(308, 105), stroke: fig-thin-stroke)
  cetz.draw.line(P(320, 62), P(320, 95), stroke: fig-thin-stroke)
  cetz.draw.line(P(332, 80), P(332, 112), stroke: fig-thin-stroke)
  cetz.draw.line(P(353, 130), P(353, 192), stroke: fig-stroke, mark: (end: ">"))
  ell(322 / 6.4, (400 - 288) / 6.4, 194 / 6.4, 72 / 6.4)
  lb((510, 185), [wire loop])
  cetz.draw.line(P(512, 198), P(508, 215), P(490, 225), P(470, 238), stroke: fig-thin-stroke, mark: (end: ">", scale: 0.5))
})

// 31-26：矩形线圈落入磁极间（p.593 左栏，For Problem 22）；按扫描 650×1060 裁图（200 dpi）坐标换算
#let fig-31-26() = fig-canvas(101, 165, width: 42%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 p.593 的 200 dpi 像素（1 单位 = 6.5 px）
  let P(x, y) = ((x - 262) / 6.5, (1252 - y) / 6.5)
  let lb(a, t) = lab(P(..a), t)
  let ln(..pts, st: fig-stroke) = cetz.draw.line(..pts.pos().map(q => P(..q)), stroke: st)
  let heavy = (paint: fig-ink, thickness: 1.5pt)
  let dd = (paint: fig-ink, dash: "dashed")
  let da(a, b) = cetz.draw.line(P(..a), P(..b), stroke: fig-thin-stroke, mark: (start: ">", end: ">", scale: 0.6))
  cetz.draw.rect(P(262, 184), P(888, 1252), stroke: fig-stroke, fill: none)
  // 线圈（圆角矩形）及其下垂虚线
  ln((490, 300), (536, 316), (542, 324), (542, 694), (536, 702), (494, 658), (487, 650), (487, 308), (490, 300), st: heavy)
  ln((489, 670), (489, 915), st: dd); ln((542, 705), (542, 1215), st: dd)
  // 尺寸
  ln((489, 243), (489, 287), st: fig-thin-stroke); ln((545, 267), (545, 297), st: fig-thin-stroke)
  cetz.draw.line(P(463, 252), P(489, 261), stroke: fig-thin-stroke, mark: (end: ">", scale: 0.6))
  cetz.draw.line(P(578, 299), P(549, 287), stroke: fig-thin-stroke, mark: (end: ">", scale: 0.6))
  lb((620, 301), [2 cm])
  da((587, 350), (587, 723))
  ln((558, 328), (615, 355), st: fig-thin-stroke); ln((562, 707), (617, 748), st: fig-thin-stroke)
  lb((605, 531), [10 cm])
  // N 极块（左）
  ln((287, 928), (451, 888), (530, 961), (531, 1143), (347, 1190), st: fig-stroke)
  ln((347, 1010), (530, 963), st: fig-stroke)
  ln((533, 1079), (582, 1128), st: fig-stroke)
  lb((471, 1059), text(weight: "bold")[$N$])
  // S 极块（右）
  ln((505, 933), (505, 877), (547, 867), (670, 839))
  ln((505, 877), (583, 948), (583, 1127), (778, 1077))
  ln((583, 948), (740, 907), st: fig-stroke)
  lb((645, 1013), text(weight: "bold")[$S$])
  // 3 cm、4 cm
  ln((690, 832), (747, 820), st: fig-thin-stroke)
  da((720, 825), (801, 885))
  lb((773, 858), [3 cm])
  da((803, 887), (803, 1070))
  ln((765, 901), (832, 883), st: fig-thin-stroke); ln((789, 1072), (833, 1061), st: fig-thin-stroke)
  lb((829, 973), [4 cm])
})
