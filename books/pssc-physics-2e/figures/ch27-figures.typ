// Ch.27 (Coulomb's Law and the Elementary Electric Charge) CeTZ 线条图 —— p.485–p.505。
// 照片／半色调插图另存 fig27-*.png 灰度位图。
// 图的结构与标注依据 chapters/ch27.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#EEEEEE")
#let plate-shade = rgb("#D9D9D9")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
#let ball(p, r, sign: none) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  if sign != none { lab((p.at(0) - r * 0.45, p.at(1) + r * 0.35), sign) }
}
#let battery(x, y, n: 1) = {
  for i in range(n) {
    let bx = x + i * 9
    cetz.draw.rect((bx, y), (bx + 7, y + 6), stroke: fig-stroke, fill: none)
    cetz.draw.line((bx + 1.5, y + 6), (bx + 1.5, y + 8), stroke: fig-stroke)
    cetz.draw.line((bx + 5.5, y + 6), (bx + 5.5, y + 8), stroke: fig-stroke)
    lab((bx + 0.2, y + 9), [$-$])
    lab((bx + 5.3, y + 9), [$+$])
  }
}

// 27-2：电荷平分，三行 (a)(b)(c)。
#let fig-27-2() = fig-canvas(110, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  ball((20, 36), 9, sign: [$+$])
  lab((17, 39), [$+$]); lab((23, 35), [$+$]); lab((17, 33), [$+$]); lab((23, 39), [$+$])
  ball((88, 36), 9)
  lab((3, 40), [(a)])
  ball((47, 19), 9, sign: [$+$]); lab((44, 22), [$+$]); lab((50, 18), [$+$])
  ball((65, 19), 9, sign: [$+$]); lab((62, 22), [$+$]); lab((68, 18), [$+$])
  lab((3, 23), [(b)])
  ball((28, 4), 9, sign: [$+$]); lab((25, 7), [$+$]); lab((31, 3), [$+$])
  ball((86, 4), 9, sign: [$+$]); lab((83, 7), [$+$]); lab((89, 3), [$+$])
  lab((3, 8), [(c)])
})

// 27-3：同一距离 d 下比较 A、B 对 X 的力。
#let fig-27-3() = fig-canvas(110, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  ball((28, 48), 9); lab((28, 48), [$A$])
  ball((88, 48), 9); lab((88, 48), [$X$])
  arw((19, 48), (2, 48))
  lab((4, 52), [$arrow(bold(F))_A$])
  line((28, 34), (28, 38), stroke: fig-thin-stroke)
  line((88, 34), (88, 38), stroke: fig-thin-stroke)
  line((29, 36), (87, 36), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((57, 39), [$d$])
  line((2, 30), (108, 30), stroke: fig-stroke)
  ball((28, 14), 9); lab((28, 14), [$B$])
  ball((88, 14), 9); lab((88, 14), [$X$])
  arw((19, 14), (2, 14))
  lab((4, 18), [$arrow(bold(F))_B$])
  line((28, 2), (28, 6), stroke: fig-thin-stroke)
  line((88, 2), (88, 6), stroke: fig-thin-stroke)
  line((29, 4), (87, 4), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((57, 7), [$d$])
})

// 27-4 为半色调图，见 figures/fig27-4.png。

// 27-5：三个固定电荷的力矢量及矢量求和。
#let fig-27-5() = fig-canvas(130, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((4, 57), [(a)])
  dot((12, 46)); lab((15, 46), [1])
  dot((10, 30)); lab((13, 30), [2])
  dot((18, 16)); lab((21, 16), [3])
  circle((58, 42), radius: 2, stroke: fig-stroke)
  arw((58, 42), (94, 42)); lab((76, 45), [$arrow(bold(F))_1$])
  arw((58, 42), (45, 24)); lab((42, 27), [$arrow(bold(F))_2$])
  arw((58, 42), (38, 58)); lab((32, 55), [$arrow(bold(F))_3$])
  arw((58, 42), (83, 58)); lab((84, 55), [$arrow(bold(F))$])
  lab((72, 57), [(b)])
  dot((72, 12))
  arw((72, 12), (100, 12)); lab((86, 8), [$arrow(bold(F))_1$])
  arw((72, 12), (84, 3)); lab((80, 2), [$arrow(bold(F))_2$])
  arw((84, 3), (106, 28)); lab((99, 20), [$arrow(bold(F))_3$])
  arw((72, 12), (106, 28)); lab((104, 31), [$arrow(bold(F))$])
})

// 27-6：带电平面上方的可动电荷，靠近平面时合力趋于抵消。
#let fig-27-6() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((8, 4), (92, 12), stroke: fig-stroke)
  line((8, 4), (24, 26), stroke: fig-stroke)
  line((24, 26), (92, 32), stroke: fig-stroke)
  ball((22, 10), 2); lab((12, 8), [$A$])
  ball((80, 16), 2); lab((86, 15), [$B$])
  dot((52, 52)); lab((56, 53), [$C$])
  arw((52, 48), (52, 56)); arw((52, 48), (45, 40)); arw((52, 48), (59, 40))
  lab((46, 56), [$arrow(bold(F))$])
  dot((52, 34)); lab((56, 32), [$C'$])
  arw((52, 34), (45, 39)); arw((52, 34), (59, 39)); arw((52, 34), (52, 44))
  lab((60, 43), [$arrow(bold(F))'$])
})

// 27-7：均匀带电平面两侧的场矢量。
#let fig-27-7() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((4, 24), (96, 24), stroke: fig-stroke)
  for x in range(12, 92, step: 10) {
    lab((x, 25), [$+$])
    arw((x, 28), (x, 44))
    arw((x, 20), (x, 4))
  }
})

// 27-8、27-9 为半色调／照片，见 figures/fig27-8.png、fig27-9a…f.png。

// 27-10：两平行板之间的均匀力场。
#let fig-27-10() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((30, 6), (30, 50), stroke: fig-stroke)
  line((70, 6), (70, 50), stroke: fig-stroke)
  for y in (14, 24, 34, 44) {
    lab((26, 14), [$-$]); lab((26, 24), [$-$]); lab((26, 34), [$-$]); lab((26, 44), [$-$])
    lab((72, 14), [$+$]); lab((72, 24), [$+$]); lab((72, 34), [$+$]); lab((72, 44), [$+$])
    arw((33, y), (67, y))
  }
  lab((4, 28), [negatively\charged])
  lab((76, 28), [positively\charged])
})

// 27-11 为电子显微照片，见 figures/fig27-11.png。

// 27-12：从高处经窄锥俯视带电平面。
#let fig-27-12() = fig-canvas(120, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for py in (54, 26) {
    dot((16, py))
    line((18, py - 1), (86, py - 24), stroke: fig-stroke)
    line((18, py - 2), (108, py - 24), stroke: fig-stroke)
    line((18, py - 2), (96, py - 34), stroke: fig-thin-stroke)
    line((86, py - 24), (110, py - 20), (98, py - 34), (76, py - 31),
      close: true, stroke: fig-stroke, fill: shade)
    dsh((16, py - 2), (16, py - 27))
    lab((3, py - 15), [height])
    if py < 30 {
      lab((72, py - 8), [shaded patch is area of plane visible through cone as above])
    }
  }
  arw((18, 53), (84, 29))
  lab((58, 58), [force on charge exerted by charge in shaded patch])
})

// 27-13 为多重曝光照片，见 figures/fig27-13.png。

// 27-14：平衡小球的两极板装置与示意画法。
#let fig-27-14() = fig-canvas(120, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((40, 46), (78, 46), (66, 38), (28, 38), close: true, stroke: fig-stroke, fill: none)
  line((32, 32), (72, 32), (62, 26), (22, 26), close: true, stroke: fig-stroke, fill: shade)
  for x in (38, 48, 58, 68) { lab((x, 34), [$+$]) }
  lab((8, 34), [(a)])
  cetz.draw.rect((18, 8), (36, 18), stroke: fig-stroke)
  lab((20, 19), [$+$]); lab((30, 19), [$-$])
  arw((20, 18), (20, 26)); arw((36, 18), (72, 32))
  lab((1, 54), [+ charges on under surface])
  line((62, 54), (110, 54), stroke: fig-stroke)
  line((62, 38), (110, 38), stroke: fig-stroke)
  lab((64, 55), [$+$]); lab((64, 34), [$-$])
  dot((86, 46))
  arw((86, 43), (86, 34)); lab((88, 39), [$arrow(bold(F))_E$])
  arw((86, 43), (86, 51)); lab((88, 49), [$arrow(bold(F))_g$])
  cetz.draw.rect((72, 22), (88, 31), stroke: fig-stroke)
  lab((73, 32), [$+$]); lab((83, 32), [$-$])
  lab((96, 54), [(b)])
})

// 27-15：电池反接，电力与重力同向。
#let fig-27-15() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((18, 44), (88, 44), stroke: fig-stroke)
  line((18, 30), (88, 30), stroke: fig-stroke)
  lab((16, 46), [$-$]); lab((16, 32), [$+$])
  dot((54, 37))
  arw((54, 34), (54, 23)); lab((57, 27), [$arrow(bold(F))_E$])
  arw((54, 34), (54, 16)); lab((57, 18), [$arrow(bold(F))_g$])
  line((18, 44), (18, 16), stroke: fig-stroke)
  line((18, 16), (38, 16), stroke: fig-stroke)
  cetz.draw.rect((38, 5), (56, 14), stroke: fig-stroke)
  lab((39, 15), [$+$]); lab((49, 15), [$-$])
  line((56, 9), (88, 9), stroke: fig-stroke)
  line((88, 9), (88, 30), stroke: fig-stroke)
})

// 27-16、27-17 为装置照片，见 figures/fig27-16.png、fig27-17.png。

// 27-18：终端速度与驱动力三行对照。
#let fig-27-18() = fig-canvas(130, 92, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((16, 89), [Terminal Velocity])
  lab((80, 89), [Driving Force])
  for (row, tag) in ((0, [(a)]), (1, [(b)]), (2, [(c)])) {
    let yb = 8 + row * 28
    let yt = yb + 18
    lab((1, yt + 3), tag)
    // 左列：极板与小球
    line((14, yt), (56, yt), stroke: fig-stroke)
    line((14, yb), (56, yb), stroke: fig-stroke)
    dot((35, yb + 9))
    if row == 0 {
      arw((35, yb + 14), (35, yb + 10)); lab((38, yb + 12), [$arrow(v)_0$])
      arw((35, yb + 16), (35, yb + 12)); lab((38, yb + 15), [$arrow(F)_g$])
    } else if row == 1 {
      lab((14, yt + 1), [$+$]); lab((14, yb + 1), [$-$])
      lab((34, yb + 12), [$arrow(v) = 0$])
      arw((35, yb + 16), (35, yb + 12)); lab((38, yb + 15), [$arrow(F)_e$])
      arw((35, yb + 12), (35, yb + 8)); lab((38, yb + 9), [$arrow(F)_g$])
    } else {
      lab((14, yt + 1), [$+++$]); lab((14, yb + 1), [$---$])
      arw((35, yb + 8), (35, yb + 14)); lab((38, yb + 12), [$arrow(v)_0$])
      arw((35, yb + 16), (35, yb + 12)); lab((38, yb + 15), [$arrow(F)_g$])
    }
    // 右列
    line((78, yt), (122, yt), stroke: fig-stroke)
    line((78, yb), (122, yb), stroke: fig-stroke)
    dot((100, yb + 9))
    if row == 0 {
      arw((100, yb + 16), (100, yb + 11)); lab((103, yb + 14), [$arrow(F)_g$])
    } else if row == 1 {
      lab((78, yt + 1), [$+$]); lab((78, yb + 1), [$-$])
      arw((100, yb + 9), (100, yb + 15)); lab((103, yb + 14), [$arrow(F)_e$])
      arw((100, yb + 9), (100, yb + 4)); lab((103, yb + 5), [$arrow(F)_g$])
    } else {
      lab((78, yt + 1), [$+++$]); lab((78, yb + 1), [$---$])
      arw((100, yb + 9), (100, yb + 17)); lab((103, yb + 16), [$2 arrow(F)_e$])
      arw((100, yb + 9), (100, yb + 4)); lab((103, yb + 5), [$arrow(F)_g$])
    }
  }
  battery(14, 1, n: 1); battery(78, 1, n: 1)
})

// 27-19：五袋弹子的质量柱状图。
#let fig-27-19() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((18, 6), (18, 58), stroke: fig-stroke, mark: (end: ">"))
  line((18, 6), (96, 6), stroke: fig-stroke, mark: (end: ">"))
  for (y, t) in ((23, [0.0100]), (40, [0.0200]), (57, [0.0300])) {
    dsh((17, y), (94, y))
    lab((2, y), t)
  }
  let bars = ((30, 40, [A]), (44, 12.5, [B]), (58, 30, [C]), (72, 20, [D]), (86, 38, [E]))
  for b in bars {
    arw((b.at(0), 6), (b.at(0), b.at(1)))
    lab((b.at(0) - 1.5, 3), b.at(2))
  }
  lab((20, 59), [mass in kg])
})

// 27-20：按实验原始顺序排列的终端速度柱状图。
#let fig-27-20() = fig-canvas(110, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((18, 5), (18, 58), stroke: fig-stroke, mark: (end: ">"))
  line((18, 5), (106, 5), stroke: fig-stroke, mark: (end: ">"))
  for (y, t) in ((13, [5]), (28, [10]), (43, [15]), (57, [20])) { lab((7, y), t) }
  let hs = (13, 7, 28, 21, 19, 13, 7, 6, 13, 21, 13, 13, 14, 13,
            13, 14, 28, 27, 13, 6, 7, 14, 13, 13, 19, 28, 20, 13)
  for (i, h) in hs.enumerate() {
    let x = 21 + i * 3
    arw((x, 5), (x, 5 + h))
  }
  lab((7, 59), [30])
  lab((58, 61), [Terminal velocity due to electrical driving force])
})

// 27-21：同一数据按大小重排，聚簇于整数倍附近。
#let fig-27-21() = fig-canvas(110, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((18, 5), (18, 58), stroke: fig-stroke, mark: (end: ">"))
  line((18, 5), (106, 5), stroke: fig-stroke, mark: (end: ">"))
  let hs = (6, 6, 7, 7, 7, 13, 13, 13, 13, 13, 13, 13, 13, 13,
            13, 13, 13, 13, 14, 14, 19, 20, 20, 21, 27, 27, 28, 28)
  for (i, h) in hs.enumerate() {
    let x = 21 + i * 3
    arw((x, 5), (x, 5 + h))
  }
  for (h, t) in ((7, [6.8]), (14, [13.5]), (21, [20.4]), (28, [27.3])) {
    dsh((22, 5 + h), (104, 5 + h))
    lab((26, 6 + h), t)
  }
  lab((7, 59), [30])
  lab((58, 61), [Terminal velocity due to electrical driving force])
})

// 27-22：改变极板面积／间距的对照。
#let fig-27-22() = fig-canvas(120, 86, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((4, 82), [(a)])
  for (y, w) in ((72, 24), (52, 44)) {
    line((18, y), (18 + w, y), stroke: fig-stroke)
    line((18, y - 8), (18 + w, y - 8), stroke: fig-stroke)
    dot((18 + w / 2, y - 4))
    arw((18 + w / 2, y - 4), (18 + w / 2, y + 2))
    dsh((10, y - 8), (10, y)); lab((5, y - 4), [$d$])
    battery(24 + w, y - 14, n: 1)
  }
  lab((4, 44), [(b)])
  for (y, gap, tag) in ((38, 8, [$d$]), (24, 16, [$2 d$])) {
    line((18, y), (62, y), stroke: fig-stroke)
    line((18, y - gap), (62, y - gap), stroke: fig-stroke)
    dot((40, y - gap / 2))
    arw((40, y - gap / 2), (40, y - gap / 2 + 4))
    dsh((10, y - gap), (10, y)); lab((4, y - gap / 2), tag)
    battery(68, y - gap - 4, n: 1)
  }
})

// 27-23 为大电力天平照片，见 figures/fig27-23a.png、fig27-23b.png。

// 27-24：电子束计数与电荷收集。
#let fig-27-24() = fig-canvas(110, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  for (y, tag) in ((50, [(a)]), (18, [(b)])) {
    cetz.draw.rect((10, y + 12), (100, y + 25), stroke: fig-stroke, fill: shade)
    lab((14, y + 22), [vacuum])
    lab((3, y + 24), tag)
    line((16, y + 17), (28, y + 17), stroke: fig-stroke)
    line((24, y + 14), (24, y + 20), stroke: fig-stroke)
    dot((13, y + 17))
    arw((30, y + 17), (86, y + 17))
  }
  line((86, 62), (86, 58), stroke: fig-stroke)
  lab((70, 60), [electron multiplier])
  cetz.draw.rect((78, 52), (100, 58), stroke: fig-stroke)
  lab((83, 55), [counter])
  ball((88, 35), 4.5)
  cetz.draw.rect((82, 30), (94, 32), stroke: fig-stroke)
  lab((70, 41), [metal bottle])
})

// 27-25：习题 2，三点间距。
#let fig-27-25() = fig-canvas(82, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (80, 34), stroke: fig-stroke)
  line((14, 20), (68, 20), stroke: fig-stroke)
  for (x, t) in ((14, [A]), (46, [B]), (68, [C])) {
    dot((x, 20)); lab((x - 1.5, 24), t)
  }
  line((15, 10), (45, 10), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((27, 12), [2 cm])
  line((47, 10), (67, 10), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((54, 12), [1 cm])
})

// 27-26：习题 3，两球直角排列。
#let fig-27-26() = fig-canvas(82, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (80, 40), stroke: fig-stroke)
  ball((22, 28), 3); lab((18, 32), [$A$])
  ball((60, 28), 3); lab((62, 32), [$B$])
  ball((60, 10), 3); lab((62, 8), [$C$])
  line((22, 28), (60, 28), stroke: fig-stroke)
  line((60, 28), (60, 10), stroke: fig-stroke)
  lab((32, 32), [$2 / sqrt(3)$ cm])
  lab((63, 18), [1 cm])
})

// 27-27：习题 4，正方形四角的电荷。
#let fig-27-27() = fig-canvas(82, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (80, 50), stroke: fig-stroke)
  for (x, y, s, t) in ((18, 38, [$+q$], [1]), (62, 38, [$-q$], [2]),
                       (18, 10, [$-q$], [3]), (62, 10, [$+q$], [4])) {
    ball((x, y), 6, sign: s); lab((x - 1, y - 10), t)
  }
  line((20, 46), (60, 46), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((37, 47), [$r$])
  line((72, 12), (72, 36), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((74, 23), [$r$])
})

// 27-28：习题 5，电荷分享的三步。
#let fig-27-28() = fig-canvas(82, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (80, 56), stroke: fig-stroke)
  for (y, tag) in ((46, [(a)]), (28, [(b)]), (10, [(c)])) { lab((5, y + 2), tag) }
  ball((28, 46), 5); lab((26, 52), [$A$])
  ball((60, 46), 5); lab((58, 52), [$B$])
  ball((30, 26), 5); ball((30, 19), 5); lab((37, 26), [$A$]); lab((37, 19), [$C$])
  ball((60, 28), 5); lab((58, 34), [$B$])
  ball((26, 10), 5); lab((24, 16), [$A$])
  ball((56, 12), 5); ball((56, 5), 5); lab((63, 12), [$B$]); lab((63, 5), [$C$])
})

// 27-29：习题 6，两摆球与力矢量。
#let fig-27-29() = fig-canvas(82, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (80, 60), stroke: fig-stroke)
  line((50, 58), (50, 38), stroke: fig-stroke)
  line((50, 58), (25, 25), stroke: fig-stroke)
  ball((50, 38), 3); lab((53, 38), [$B$])
  ball((25, 25), 3); lab((20, 30), [$A$])
  dsh((25, 25), (50, 25)); lab((36, 27), [$X$])
  lab((39, 47), [$l$]); lab((54, 48), [$l$])
  arw((23, 25), (10, 25)); lab((12, 28), [$F_e$])
  arw((25, 23), (25, 12)); lab((27, 16), [$m g$])
  dsh((25, 23), (16, 8)); dsh((10, 25), (16, 8))
})

// 27-30：习题 7，排斥力随距离变化曲线。
#let fig-27-30() = fig-canvas(92, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((14, 6), (14, 50), stroke: fig-stroke, mark: (end: ">"))
  line((14, 6), (88, 6), stroke: fig-stroke, mark: (end: ">"))
  for x in (29, 44, 59, 74) { line((x, 6), (x, 50), stroke: fig-thin-stroke) }
  line((14, 28), (88, 28), stroke: fig-thin-stroke)
  for (x, t) in ((29, [1]), (44, [2]), (59, [3]), (74, [4]), (87, [5])) { lab((x - 1, 3), t) }
  lab((3, 28), [2.0]); lab((3, 49), [4.0])
  let pts = ((30, 7), (31, 15), (32, 42), (34, 46), (36, 43), (39, 35),
             (44, 30), (52, 24), (62, 19), (74, 15), (86, 12))
  for i in range(0, pts.len() - 1) {
    line(pts.at(i), pts.at(i + 1), stroke: fig-stroke)
  }
  lab((1, 51), [Force of repulsion in $10^(-7)$ newtons])
})

// 27-31：习题 12，继续增加串联电池。
#let fig-27-31() = fig-canvas(82, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (80, 80), stroke: fig-stroke)
  for (y, tag, top, bot, nb) in ((68, [(a)], [$-$], [$+$], 1),
                                  (45, [(b)], [$- -$], [$+ +$], 2),
                                  (22, [(c)], [$+ + +$], [$- - -$], 3)) {
    line((22, y + 4), (72, y + 4), stroke: fig-stroke)
    line((22, y - 4), (72, y - 4), stroke: fig-stroke)
    lab((16, y + 5), top); lab((16, y - 3), bot)
    dot((48, y))
    battery(24, y - 16, n: nb)
  }
})

// 27-32：习题 22，悬球位于两竖直板间。
#let fig-27-32() = fig-canvas(76, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (74, 64), stroke: fig-stroke)
  line((38, 60), (38, 16), stroke: fig-stroke)
  ball((38, 16), 2)
  line((28, 8), (28, 26), stroke: fig-stroke)
  line((48, 8), (48, 26), stroke: fig-stroke)
  dsh((38, 60), (56, 60)); dsh((38, 16), (56, 16))
  line((54, 17), (54, 59), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((57, 37), [2.0 meters])
  line((29, 11), (47, 11), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((50, 11), [2.0 cm])
})

// 27-33：习题 24，抽空容器内的放射源小球。
#let fig-27-33() = fig-canvas(82, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (80, 64), stroke: fig-stroke)
  let cx = 42
  // 圆柱上下椭圆（Bezier 近似）
  cetz.draw.bezier((cx - 22, 52), (cx + 22, 52), (cx - 22, 58), (cx + 22, 58),
    stroke: fig-stroke, fill: none)
  cetz.draw.bezier((cx + 22, 52), (cx - 22, 52), (cx + 22, 46), (cx - 22, 46),
    stroke: fig-stroke, fill: none)
  line((cx - 22, 52), (cx - 22, 16), stroke: fig-stroke)
  line((cx + 22, 52), (cx + 22, 16), stroke: fig-stroke)
  cetz.draw.bezier((cx + 22, 16), (cx - 22, 16), (cx + 22, 22), (cx - 22, 22),
    stroke: fig-thin-stroke, fill: none)
  line((cx, 52), (cx, 38), stroke: fig-thin-stroke)
  ball((cx, 34), 9, sign: none)
  lab((10, 60), [evacuated chamber]); arw((26, 58), (34, 52))
  lab((58, 40), [radioactive\source]); arw((56, 39), (48, 35))
  lab((8, 21), [small sphere]); arw((24, 24), (32, 30))
})
