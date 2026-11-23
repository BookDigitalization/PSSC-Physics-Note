// Ch.30 (The Magnetic Field) CeTZ 线条图 —— p.547–p.570。
// 照片／半色调插图另存 fig30-*.png 灰度位图。图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
#let ell(cx, cy, rx, ry, st: fig-stroke, dash: none) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: if dash == none { st } else { (paint: fig-ink, dash: dash) })
}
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
#let zigzag(x1, x2, y, amp: 2.2, teeth: 7) = {
  let pts = ((x1, y),)
  let step = (x2 - x1) / (2 * teeth)
  for i in range(2 * teeth) {
    pts += ((x1 + (i + 1) * step, y + if calc.even(i) { amp } else { -amp }),)
  }
  pts += ((x2, y),)
  cetz.draw.line(..pts, stroke: fig-stroke)
}
#let switch(a, b) = {
  dot(a); dot(b)
  cetz.draw.line(a, (b.at(0) - 1.5, b.at(1) + 3), stroke: fig-stroke)
}
#let meter(p, r: 3, label: [A]) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  lab((p.at(0) - 1.2, p.at(1) - 1.5), label)
}
#let battery(x, y, w: 8, h: 6) = {
  cetz.draw.rect((x, y), (x + w, y + h), stroke: fig-stroke, fill: none)
  lab((x + 0.5, y + h + 1), [+])
  lab((x + w - 2.5, y + h + 1), [−])
}
#let into-page(p, r: 1.4) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  cetz.draw.line((p.at(0) - r * 0.6, p.at(1) - r * 0.6), (p.at(0) + r * 0.6, p.at(1) + r * 0.6), stroke: fig-stroke)
  cetz.draw.line((p.at(0) - r * 0.6, p.at(1) + r * 0.6), (p.at(0) + r * 0.6, p.at(1) - r * 0.6), stroke: fig-stroke)
}
#let out-page(p, r: 1.4) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  dot(p)
}

// 30-2：条形磁铁断成两半、四段，每段仍有 S/N 极（p.547）。
#let fig-30-2() = fig-canvas(120, 100, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((28, 96), [(a)])
  cetz.draw.rect((28, 78), (92, 86), stroke: fig-stroke, fill: none)
  lab((32, 88), [S]); lab((84, 88), [N])
  ell(60, 82, 37, 11, st: fig-thin-stroke)
  ell(60, 82, 49, 21, st: fig-thin-stroke)
  arw((98, 82), (106, 82))
  lab((28, 70), [(b)])
  cetz.draw.rect((26, 53), (94, 61), stroke: fig-stroke, fill: none)
  lab((29, 63), [S]); lab((87, 63), [N])
  cetz.draw.rect((26, 40), (56, 48), stroke: fig-stroke, fill: none)
  lab((29, 50), [S]); lab((50, 50), [N])
  cetz.draw.rect((64, 40), (94, 48), stroke: fig-stroke, fill: none)
  lab((67, 50), [S]); lab((88, 50), [N])
  for x in (26, 43, 60, 77) {
    cetz.draw.rect((x, 27), (x + 15, 35), stroke: fig-stroke, fill: none)
    lab((x + 1, 37), [S]); lab((x + 11, 37), [N])
  }
  for x in (26, 43, 60, 77) {
    cetz.draw.rect((x, 13), (x + 15, 21), stroke: fig-stroke, fill: none)
    lab((x + 1, 23), [S]); lab((x + 11, 23), [N])
  }
})

// 30-6：永久磁铁的磁感线，条形与马蹄形（p.550）。
#let fig-30-6() = fig-canvas(120, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((26, 62), [(a)])
  cetz.draw.rect((12, 38), (48, 45), stroke: fig-stroke, fill: none)
  lab((16, 48), [N]); lab((41, 48), [S])
  ell(30, 41, 30, 12, st: fig-thin-stroke)
  ell(30, 41, 40, 19, st: fig-thin-stroke)
  arw((60, 41), (67, 41))
  lab((76, 62), [(b)])
  cetz.draw.line((82, 50), (82, 30), (100, 30), (100, 50), stroke: fig-stroke)
  cetz.draw.rect((78, 50), (86, 56), stroke: fig-stroke, fill: none)
  cetz.draw.rect((96, 50), (104, 56), stroke: fig-stroke, fill: none)
  lab((77, 59), [N]); lab((97, 59), [S])
  cetz.draw.line(..smooth-path(((84, 52), (91, 46), (98, 52))), stroke: fig-thin-stroke)
  cetz.draw.line(..smooth-path(((80, 54), (70, 38), (84, 28), (100, 27), (108, 42), (102, 54))), stroke: fig-thin-stroke)
  arw((86, 45), (96, 45))
})

// 30-7：载流导线周围的磁感线：直导线、线圈、螺线管（p.550）。
#let fig-30-7() = fig-canvas(130, 102, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((28, 98), [(a)])
  arw((30, 18), (30, 88))
  lab((33, 84), [$I$])
  ell(30, 60, 20, 8, st: fig-thin-stroke)
  ell(30, 60, 27, 13, st: fig-thin-stroke)
  arw((50, 60), (58, 60))
  lab((90, 98), [(b)])
  ell(92, 77, 24, 11, st: fig-stroke)
  arw((110, 82), (116, 85))
  lab((108, 72), [$I$])
  ell(92, 77, 35, 20, st: fig-thin-stroke)
  ell(92, 77, 14, 6, st: fig-thin-stroke)
  lab((28, 36), [(c)])
  for x in range(35, 121, step: 7) { ell(x, 22, 2.2, 9, st: fig-stroke) }
  arw((30, 14), (30, 30))
  lab((33, 15), [$I$])
  arw((115, 30), (115, 14))
  ell(77, 22, 52, 16, st: fig-thin-stroke)
  ell(77, 22, 58, 21, st: fig-thin-stroke)
})

// 30-9：正交磁场叠加，罗盘针平分夹角（p.551）。
#let fig-30-9() = fig-canvas(140, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((30, 68), [(a)])
  ell(38, 40, 13, 25, st: fig-stroke)
  cetz.draw.line((30, 40), (46, 40), stroke: fig-stroke)
  lab((46, 43), [N]); lab((26, 43), [S])
  arw((38, 63), (38, 52))
  lab((40, 58), [$I$])
  arw((52, 47), (70, 61))
  lab((70, 62), [earth's field])
  arw((52, 40), (22, 40))
  lab((2, 43), [current loop field])
  lab((100, 68), [(b)])
  cetz.draw.circle((108, 40), radius: 8, stroke: fig-thin-stroke)
  cetz.draw.line((108, 32), (108, 48), stroke: fig-stroke)
  lab((110, 49), [N])
  arw((108, 40), (108, 62))
  lab((110, 60), [earth's field])
  arw((108, 40), (78, 40))
  lab((62, 44), [field of current loop])
  arw((108, 40), (89, 59))
})

// 30-10：两垂直矢量按 2:1 合成，夹角 63½°（p.551）。
#let fig-30-10() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let o = (86, 12)
  arw(o, (86, 48))
  lab((89, 47), [1])
  arw(o, (58, 12))
  lab((68, 8), [2])
  arw(o, (58, 48))
  cetz.draw.line(..smooth-path(((70, 12), (72, 17), (77, 21))), stroke: fig-thin-stroke)
  lab((68, 22), [$63 1/2 degree$])
})

// 30-11：磁场中的柔性导线：开关断开下垂、接通拉直（p.552）。
#let fig-30-11() = fig-canvas(140, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((30, 74), [(a)])
  battery(14, 56, w: 8, h: 6)
  switch((40, 56), (52, 56))
  cetz.draw.line((22, 59), (14, 59), stroke: fig-stroke)
  cetz.draw.line((40, 56), (52, 56), stroke: fig-stroke)
  cetz.draw.line(..smooth-path(((52, 56), (60, 40), (72, 18), (90, 18), (104, 40), (112, 56))), stroke: fig-stroke)
  cetz.draw.rect((66, 26), (74, 46), stroke: fig-stroke, fill: none)
  cetz.draw.rect((92, 26), (100, 46), stroke: fig-stroke, fill: none)
  lab((95, 74), [(b)])
  battery(80, 56, w: 8, h: 6)
  switch((106, 56), (118, 56))
  cetz.draw.line((88, 59), (80, 59), stroke: fig-stroke)
  cetz.draw.line((106, 56), (118, 56), stroke: fig-stroke)
  cetz.draw.line((118, 56), (124, 24), stroke: fig-stroke)
  cetz.draw.line((124, 24), (133, 24), stroke: fig-stroke)
})

// 30-14：B 的垂直分量、导线电流与磁力方向（p.554）。
#let fig-30-14() = fig-canvas(104, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((18, 22), (52, 32), (88, 22), (52, 12), (18, 22), close: true, fill: rgb("#EEEEEE"), stroke: fig-stroke)
  cetz.draw.line((52, 32), (52, 72), (86, 82), (86, 42), (52, 32), close: true, fill: none, stroke: fig-stroke)
  arw((52, 32), (52, 68))
  lab((54, 66), [$B_perp$])
  arw((64, 53), (78, 66))
  lab((72, 68), [$arrow(bold(B))$])
  cetz.draw.line((28, 22), (78, 34), stroke: fig-stroke)
  arw((50, 27), (60, 29))
  lab((58, 24), [$I$])
  lab((24, 17), [$l$])
  arw((70, 24), (84, 19))
  lab((84, 16), [$F$])
})

// 30-15：动圈式电流表示意，线圈受 BIl 力偶（p.555）。
#let fig-30-15() = fig-canvas(112, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for y in (18, 32, 46, 60, 74) { arw((14, y), (36, y)) }
  lab((80, 80), [$arrow(bold(B))$])
  cetz.draw.line((48, 20), (82, 26), (82, 68), (48, 62), (48, 20), close: true, stroke: fig-stroke, fill: none)
  arw((48, 62), (48, 74))
  lab((42, 72), [$I$])
  arw((82, 26), (82, 14))
  arw((48, 40), (40, 40))
  lab((22, 43), [$B I l$])
  arw((82, 48), (90, 48))
  lab((92, 51), [$-B I l$])
  dsh((48, 20), (82, 26))
  dsh((48, 62), (82, 68))
  lab((60, 12), [$w$]); lab((42, 42), [$l$])
})

// 30-19：观察者数经过的元电荷（p.557）。
#let fig-30-19() = fig-canvas(124, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((62, 92), [Before])
  for x in range(16, 106, step: 10) { dot((x, 62)) }
  cetz.draw.line((16, 54), (96, 54), stroke: fig-thin-stroke)
  lab((46, 48), [$l$])
  arw((102, 62), (118, 62))
  lab((108, 66), [$v$])
  cetz.draw.line((70, 78), (70, 56), stroke: fig-stroke)
  cetz.draw.line((70, 78), (76, 70), stroke: fig-stroke)
  cetz.draw.circle((70, 84), radius: 2.5, stroke: fig-stroke)
  lab((40, 76), [last particle])
  lab((62, 34), [$N$ elementary charges in this length])
  lab((62, 26), [After $t = l\/v$: all $N$ charges have passed the observer.])
  for x in range(100, 121, step: 7) { dot((x, 14)) }
  cetz.draw.line((70, 20), (70, 6), stroke: fig-stroke)
  lab((72, 10), [$t = l\/v$])
})

// 30-20：匀强磁场中带电粒子作圆周运动（p.557）。
#let fig-30-20() = fig-canvas(112, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  ell(56, 40, 31, 26, st: fig-stroke)
  let pts = ()
  for i in range(121) {
    let t = i / 120
    let a = t * 720deg
    let r = 28 - 22 * t
    pts.push((56 + r * calc.cos(a), 40 + r * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: fig-stroke)
  arw((86, 54), (108, 64))
  lab((96, 68), [$arrow(bold(B))$])
  arw((70, 50), (56, 62))
  lab((76, 62), [$F = q v B$])
  arw((56, 40), (40, 18))
  lab((20, 14), [$r = m v \/ q B$])
})

// 30-21：简单质谱仪（p.558）。
#let fig-30-21() = fig-canvas(145, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((8, 30), (24, 52), stroke: fig-stroke, fill: none)
  lab((10, 56), [+]); lab((20, 56), [−])
  lab((4, 24), [potential difference])
  arw((24, 41), (42, 41))
  lab((28, 45), [ions])
  cetz.draw.line((40, 30), (40, 52), stroke: fig-stroke)
  cetz.draw.line((56, 30), (56, 52), stroke: fig-stroke)
  lab((42, 56), [+]); lab((52, 56), [−])
  cetz.draw.arc((76, 40), radius: 20, start: 170deg, stop: 350deg, stroke: fig-stroke)
  lab((74, 56), [S])
  cetz.draw.line(..smooth-path(((56, 41), (76, 41), (96, 40), (116, 32), (128, 24))), stroke: fig-stroke)
  dsh((56, 41), (130, 41))
  lab((104, 45), [beam with no field])
  cetz.draw.line((132, 12), (136, 60), (140, 60), (136, 12), (132, 12), close: true, stroke: fig-stroke, fill: none)
  lab((124, 8), [screen])
})

// 30-22：用正交电磁场测 α 粒子速度（p.561）。
#let fig-30-22() = fig-canvas(145, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((8, 42), (30, 62), stroke: fig-stroke, fill: none)
  lab((9, 66), [source of alpha particles])
  cetz.draw.line(..smooth-path(((30, 52), (42, 52), (44, 30), (58, 24), (70, 42), (74, 52))), stroke: fig-stroke)
  lab((46, 70), [S])
  cetz.draw.arc((64, 50), radius: 17, start: 190deg, stop: 350deg, stroke: fig-stroke)
  cetz.draw.line((80, 44), (114, 44), stroke: fig-stroke)
  cetz.draw.line((80, 38), (114, 38), stroke: fig-stroke)
  lab((82, 48), [+]); lab((82, 32), [−])
  dsh((30, 52), (130, 52))
  lab((104, 56), [beam])
  dsh((30, 52), (130, 26))
  lab((98, 22), [beam if $B$ is only field])
  cetz.draw.line((130, 16), (134, 74), (139, 74), (135, 16), (130, 16), close: true, stroke: fig-stroke, fill: none)
})

// 30-23：远离导线的电路部分对中部磁场无影响（p.561）。
#let fig-30-23() = fig-canvas(110, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((14, 52), (30, 64), stroke: fig-stroke, fill: none)
  lab((16, 67), [+]); lab((26, 67), [−])
  cetz.draw.line(..smooth-path(((30, 58), (44, 62), (58, 50), (72, 40), (86, 36), (100, 28), (90, 14), (60, 18), (34, 30), (14, 52))), stroke: fig-stroke)
  arw((62, 44), (76, 39))
  lab((72, 48), [$I$])
  arw((54, 32), (60, 26))
  lab((50, 24), [$arrow(bold(B))$])
})

// 30-24：不规则回路的环流为各段 $Delta l B_parallel$ 之和（p.562）。
#let fig-30-24() = fig-canvas(130, 90, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  out-page((65, 46))
  lab((68, 49), [$I$])
  ell(65, 46, 12, 12, st: fig-thin-stroke)
  ell(65, 46, 23, 23, st: fig-thin-stroke)
  ell(65, 46, 34, 34, st: fig-thin-stroke)
  let loop = ((24, 72), (46, 80), (72, 70), (98, 78), (114, 58), (104, 34), (82, 20), (54, 16), (28, 28), (18, 50), (24, 72))
  cetz.draw.line(..smooth-path(loop, samples: 7), stroke: fig-stroke)
  arw((46, 80), (58, 77))
  arw((82, 20), (68, 18))
  cetz.draw.line((98, 39), (108, 43), stroke: fig-stroke)
  lab((106, 34), [$Delta l$])
  arw((98, 44), (108, 48))
  lab((110, 50), [$B_parallel$])
})

// 30-25：三个回路，只有 (1)(2) 穿过电流（p.563）。
#let fig-30-25() = fig-canvas(112, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  out-page((56, 38))
  lab((59, 41), [$I$])
  cetz.draw.line(..smooth-path(((28, 52), (46, 62), (58, 50), (44, 26), (24, 30), (28, 52))), stroke: fig-stroke)
  arw((46, 62), (52, 58))
  lab((22, 66), [(2)])
  cetz.draw.line(..smooth-path(((44, 26), (62, 18), (88, 24), (94, 44), (78, 56), (58, 50), (44, 26))), stroke: fig-stroke)
  arw((62, 18), (72, 20))
  lab((92, 60), [(1)])
  cetz.draw.line(..smooth-path(((62, 44), (82, 38), (96, 48), (92, 62), (70, 64), (62, 44))), stroke: fig-stroke)
  lab((92, 68), [(3)])
})

// 30-26：环绕电流的两种闭合路径（p.563）。
#let fig-30-26() = fig-canvas(112, 90, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  out-page((56, 46))
  lab((59, 49), [$I$])
  ell(56, 46, 12, 12, st: fig-thin-stroke)
  ell(56, 46, 23, 23, st: fig-thin-stroke)
  ell(56, 46, 36, 36, st: fig-thin-stroke)
  cetz.draw.line((56, 46), (56, 82), stroke: fig-stroke)
  cetz.draw.line((56, 82), (92, 82), stroke: fig-stroke)
  arw((70, 82), (84, 82))
  lab((60, 78), [$a$]); lab((76, 78), [$b$])
  cetz.draw.line((92, 82), (92, 46), stroke: fig-stroke)
  lab((94, 78), [$c$])
  cetz.draw.line((92, 46), (56, 46), stroke: fig-stroke)
  lab((74, 42), [$d$])
  cetz.draw.line((56, 46), (56, 66), stroke: fig-thin-stroke)
  cetz.draw.line((56, 66), (34, 66), stroke: fig-thin-stroke)
  lab((40, 70), [$a$]); lab((28, 70), [$b'$])
  cetz.draw.line((34, 66), (34, 46), stroke: fig-thin-stroke)
  lab((30, 42), [$c'$])
  cetz.draw.line((34, 46), (56, 46), stroke: fig-thin-stroke)
  lab((44, 42), [$d'$])
})

// 30-27：回路环流正比于 I + I'（p.563）。
#let fig-30-27() = fig-canvas(112, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let loop = ((18, 44), (26, 68), (52, 74), (78, 66), (96, 44), (88, 20), (58, 12), (30, 20), (18, 44))
  cetz.draw.line(..smooth-path(loop, samples: 7), stroke: fig-stroke)
  out-page((44, 46)); lab((46, 51), [$I$])
  out-page((70, 42)); lab((72, 47), [$I'$])
  arw((18, 44), (22, 60))
})

// 30-29：长螺线管内的安培环路（p.564）。
#let fig-30-29() = fig-canvas(145, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for x in range(24, 137, step: 6) {
    cetz.draw.circle((x, 50), radius: 1.8, stroke: fig-stroke)
    cetz.draw.circle((x, 20), radius: 1.8, stroke: fig-stroke)
    cetz.draw.line((x, 48.2), (x, 21.8), stroke: fig-thin-stroke)
  }
  ell(80, 35, 60, 20, st: fig-thin-stroke)
  ell(80, 35, 68, 25, st: fig-thin-stroke)
  cetz.draw.rect((54, 24), (104, 46), stroke: (paint: fig-ink, dash: "dashed"), fill: none)
  lab((76, 21), [$l$])
  arw((60, 35), (96, 35))
  lab((98, 39), [$B$])
})

// 30-30b：电流天平电路（p.565）。
#let fig-30-30b() = fig-canvas(145, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((16, 46), [coil])
  for y in range(28, 50, step: 4) { ell(24, y, 3.5, 1.6, st: fig-stroke) }
  cetz.draw.line((28, 48), (46, 48), stroke: fig-stroke)
  zigzag(46, 66, 48)
  lab((50, 54), [variable resistor])
  cetz.draw.line((66, 48), (80, 48), stroke: fig-stroke)
  meter((88, 48))
  lab((88, 54), [ammeter])
  cetz.draw.line((96, 48), (132, 48), stroke: fig-stroke)
  dot((132, 48)); lab((134, 51), [+])
  dot((132, 40)); lab((134, 36), [−])
  lab((112, 54), [current supply])
  cetz.draw.line((28, 28), (28, 14), stroke: fig-stroke)
  lab((12, 24), [loop])
  cetz.draw.line((28, 14), (46, 14), stroke: fig-stroke)
  cetz.draw.line((46, 14), (46, 26), stroke: fig-stroke)
  arw((42, 20), (32, 20))
  lab((36, 8), [$I'$])
  lab((48, 20), [$l'$])
  cetz.draw.line((46, 26), (56, 26), stroke: fig-stroke)
  meter((68, 26))
  cetz.draw.line((76, 26), (96, 26), stroke: fig-stroke)
  cetz.draw.line((96, 26), (96, 40), stroke: fig-stroke)
  zigzag(104, 126, 14)
  cetz.draw.line((96, 14), (104, 14), stroke: fig-stroke)
  cetz.draw.line((126, 14), (132, 14), stroke: fig-stroke)
  cetz.draw.line((132, 14), (132, 40), stroke: fig-stroke)
  lab((106, 6), [variable resistor])
})

// 30-31：两个互相垂直的等半径圆线圈（p.567）。
#let fig-30-31() = fig-canvas(100, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  ell(50, 40, 18, 30, st: fig-stroke)
  ell(50, 40, 32, 15, st: fig-stroke)
  dot((50, 40))
  lab((53, 43), [O])
  arw((62, 66), (56, 70))
  lab((64, 68), [$I_1$])
  arw((34, 34), (48, 34))
  lab((26, 30), [$I_2$])
})

// 30-32：螺线管中的电流元与电流天平（p.567）。
#let fig-30-32() = fig-canvas(145, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for x in range(60, 138, step: 5) {
    cetz.draw.circle((x, 44), radius: 1.6, stroke: fig-stroke)
    cetz.draw.circle((x, 30), radius: 1.6, stroke: fig-stroke)
  }
  cetz.draw.line((20, 40), (90, 42), stroke: fig-stroke)
  cetz.draw.line((90, 42), (104, 38), stroke: fig-stroke)
  lab((96, 22), [C])
  lab((110, 22), [D])
  cetz.draw.line((20, 40), (20, 22), stroke: fig-stroke)
  cetz.draw.rect((16, 14), (24, 22), stroke: fig-stroke, fill: none)
  lab((6, 12), [$m$])
  arw((44, 37), (44, 54))
  lab((46, 52), [$I$])
  lab((46, 32), [$I = 1$ amp])
  arw((82, 36), (126, 36))
  lab((110, 42), [$B$])
})

// 30-33：弹簧秤悬挂线圈置于马蹄形磁铁极间（p.568）。
#let fig-30-33() = fig-canvas(112, 108, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((24, 12), (96, 12), stroke: fig-stroke)
  cetz.draw.line((32, 12), (32, 96), stroke: fig-stroke)
  cetz.draw.line((20, 96), (44, 96), stroke: fig-stroke)
  cetz.draw.rect((52, 66), (68, 86), stroke: fig-stroke, fill: none)
  lab((54, 82), [scale])
  cetz.draw.line((60, 66), (60, 54), stroke: fig-stroke)
  cetz.draw.rect((52, 32), (68, 54), stroke: fig-stroke, fill: none)
  cetz.draw.rect((36, 20), (52, 42), stroke: fig-stroke, fill: none)
  lab((38, 34), [N]); lab((54, 34), [S])
  cetz.draw.line(..smooth-path(((68, 50), (84, 58), (92, 44))), stroke: fig-stroke)
  cetz.draw.line((52, 32), (52, 26), stroke: fig-stroke)
  cetz.draw.line((52, 26), (84, 26), stroke: fig-stroke)
  cetz.draw.line((84, 26), (84, 38), stroke: fig-stroke)
  zigzag(84, 98, 38)
  meter((92, 18))
  cetz.draw.line((84, 26), (92, 26), stroke: fig-stroke)
  cetz.draw.line((92, 26), (92, 22), stroke: fig-stroke)
  cetz.draw.rect((70, 8), (84, 14), stroke: fig-stroke, fill: none)
  lab((72, 4), [battery])
})

// 30-34：导线两次穿过方框（p.569）。
#let fig-30-34() = fig-canvas(110, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((12, 8), (100, 48), stroke: fig-stroke, fill: none)
  cetz.draw.line((12, 34), (100, 34), stroke: fig-stroke)
  arw((40, 34), (28, 34))
  lab((14, 50), [$I = 10$ amps])
  ell(58, 34, 10, 16, st: fig-stroke)
  ell(80, 34, 18, 8, st: fig-stroke)
})

// 30-35：两条平行长直导线的磁场（p.569）。
#let fig-30-35() = fig-canvas(110, 88, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  arw((12, 64), (100, 64))
  lab((74, 68), [$I_1 = 10$ amps])
  arw((12, 24), (100, 24))
  lab((74, 16), [$I_2 = 20$ amps])
  dsh((54, 78), (54, 8))
  dot((54, 70)); lab((58, 72), [P])
  dot((54, 44)); lab((58, 46), [Q])
  dot((54, 12)); lab((58, 14), [R])
  for y in (64, 44, 24) {
    cetz.draw.line((52, y), (56, y), stroke: fig-thin-stroke)
    lab((44, y + 2), [5 cm])
  }
})

// 30-36：直导线电流与匀强磁场的合成（p.569）。
#let fig-30-36() = fig-canvas(110, 88, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for x in (14, 30, 46, 70, 86, 102) { arw((x, 12), (x, 74)) }
  lab((10, 80), [$B = 10^(-3)$ newton/amp-meter])
  into-page((56, 44))
  lab((62, 52), [$I = 100$ amps])
  ell(56, 44, 12, 12, st: fig-stroke)
  dot((56, 58)); lab((60, 62), [P])
  dot((70, 44)); lab((73, 46), [Q])
  dot((56, 30)); lab((60, 26), [R])
  dot((42, 44)); lab((36, 46), [S])
  arw((56, 44), (68, 44))
  lab((62, 38), [1 cm])
})

// 30-37：三条垂直纸面的电流与中心点 A（p.570）。
#let fig-30-37() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  dot((50, 34))
  lab((53, 37), [A])
  out-page((50, 58)); lab((54, 62), [$I_1$])
  out-page((18, 34)); lab((8, 38), [$I_2$])
  out-page((82, 34)); lab((76, 38), [$I_3$])
  cetz.draw.line((18, 28), (50, 28), stroke: fig-thin-stroke)
  cetz.draw.line((50, 28), (82, 28), stroke: fig-thin-stroke)
  lab((28, 22), [2 cm]); lab((60, 22), [2 cm])
  cetz.draw.line((56, 34), (56, 58), stroke: fig-thin-stroke)
  lab((60, 46), [2 cm])
})
