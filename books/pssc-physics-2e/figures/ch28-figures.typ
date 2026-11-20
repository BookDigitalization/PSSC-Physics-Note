// Ch.28 (Energy and Motion of Charges in Electric Fields) CeTZ 线条图 —— p.507–p.527。
// 照片／半色调插图另存 fig28-*.png 灰度位图。
// 图的结构与标注依据 chapters/ch28.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#EEEEEE")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
#let ball(p, r, sign: none) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  if sign != none { lab((p.at(0) - r * 0.5, p.at(1) + r * 0.35), sign) }
}
#let battery(x, y, n: 1, label: none) = {
  for i in range(n) {
    let bx = x + i * 9
    cetz.draw.rect((bx, y), (bx + 7, y + 6), stroke: fig-stroke, fill: none)
  }
  if label != none { lab((x + 3.5, y - 3), label) }
}
#let zigzag(x1, x2, y, amp: 2.2, teeth: 9) = {
  let pts = ((x1, y),)
  let step = (x2 - x1) / (2 * teeth)
  for i in range(2 * teeth) {
    pts += ((x1 + (i + 1) * step, y + if calc.even(i) { amp } else { -amp }),)
  }
  pts += ((x2, y),)
  cetz.draw.line(..pts, stroke: fig-stroke)
}
#let meter(p, r, needle: true) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  if needle { cetz.draw.line((p.at(0), p.at(1)), (p.at(0) + r * 0.5, p.at(1) + r * 0.45), stroke: fig-stroke) }
}
#let ell(cx, cy, rx, ry, st: fig-stroke) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st)
}
#let cyl(cx, cy, len, rx, ry) = {
  ell(cx, cy, rx, ry)
  ell(cx + len, cy, rx, ry)
  cetz.draw.line((cx, cy + ry), (cx + len, cy + ry), stroke: fig-stroke)
  cetz.draw.line((cx, cy - ry), (cx + len, cy - ry), stroke: fig-stroke)
}

// 28-1：离子源盒 + 平行板加速区（p.507 右栏）。
#let fig-28-1() = fig-canvas(130, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((14, 34), (44, 62), stroke: fig-stroke, fill: none)
  lab((29, 70), [$"H"_2$]); arw((29, 67), (29, 62))
  cetz.draw.line((14, 56), (8, 56)); cetz.draw.line((8, 56), (8, 72))
  cetz.draw.line((14, 46), (3, 46)); cetz.draw.line((3, 46), (3, 66))
  lab((22, 77), [to spark coil])
  ball((22, 50), 3.2, sign: [$minus$])
  ball((35, 42), 3.2, sign: [$+$])
  ball((27, 38), 3.2, sign: [$minus$])
  lab((29, 27), [ion source])
  cetz.draw.line((66, 16), (66, 70), stroke: fig-stroke)
  cetz.draw.line((80, 16), (80, 70), stroke: fig-stroke)
  for yy in (22, 32, 42, 52, 62) { lab((85, yy), [$+$]) }
  lab((62, 75), [$minus$])
  arw((44, 44), (106, 44))
  for xx in (54, 64, 74, 88, 100) { lab((xx, 49), [$+$]) }
  cetz.draw.line((66, 16), (66, 7)); cetz.draw.line((66, 7), (57, 7))
  cetz.draw.line((80, 16), (80, 7)); cetz.draw.line((80, 7), (95, 7))
  lab((54, 7), [$+$]); lab((98, 7), [$minus$])
  lab((76, 0), [to 90-volt battery])
})

// 28-2：离子进入 0.50 m 长空腔，直线前进（p.507 底部跨全宽）。
#let fig-28-2() = fig-canvas(140, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((6, 22), (26, 44), stroke: fig-stroke, fill: none)
  cetz.draw.line((6, 39), (2, 39)); cetz.draw.line((2, 39), (2, 51))
  cetz.draw.line((6, 29), (0, 29)); cetz.draw.line((0, 29), (0, 47))
  cetz.draw.line((38, 10), (38, 51), stroke: fig-stroke)
  cetz.draw.line((46, 10), (46, 51), stroke: fig-stroke)
  cetz.draw.line((46, 14), (128, 14), stroke: fig-stroke)
  cetz.draw.line((46, 46), (128, 46), stroke: fig-stroke)
  cetz.draw.line((128, 14), (128, 22), stroke: fig-stroke)
  cetz.draw.line((128, 38), (128, 46), stroke: fig-stroke)
  arw((26, 29), (126, 29))
  for xx in range(50, 124, step: 7) { lab((xx, 33), [$+$]) }
  cetz.draw.bezier((128, 30), (133, 30), (128, 24), (134, 25), stroke: fig-stroke, fill: none)
  cetz.draw.bezier((134, 25), (130, 19), (135, 20), (130, 16), stroke: fig-stroke, fill: none)
  cetz.draw.line((38, 10), (38, 3)); cetz.draw.line((38, 3), (30, 3))
  cetz.draw.line((46, 10), (46, 3)); cetz.draw.line((46, 3), (60, 3))
  lab((27, 3), [$+$]); lab((63, 3), [$minus$]); lab((45, -3), [to 90-volt battery])
})

// 28-3：带电偏转板使离子束侧弯，末端为 detector（p.508 顶部）。
#let fig-28-3() = fig-canvas(150, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((6, 24), (26, 46), stroke: fig-stroke, fill: none)
  cetz.draw.line((6, 41), (2, 41)); cetz.draw.line((2, 41), (2, 53))
  cetz.draw.line((6, 31), (0, 31)); cetz.draw.line((0, 31), (0, 49))
  cetz.draw.line((38, 12), (38, 55), stroke: fig-stroke)
  cetz.draw.line((46, 12), (46, 55), stroke: fig-stroke)
  cetz.draw.line((46, 16), (138, 16), stroke: fig-stroke)
  cetz.draw.line((46, 48), (138, 48), stroke: fig-stroke)
  cetz.draw.line((138, 16), (138, 25), stroke: fig-stroke)
  cetz.draw.line((138, 39), (138, 48), stroke: fig-stroke)
  // 偏转板（上下两短横）及虚线框
  cetz.draw.line((52, 44), (68, 44), stroke: fig-stroke)
  cetz.draw.line((52, 20), (68, 20), stroke: fig-stroke)
  cetz.draw.rect((50, 18), (70, 46), stroke: (paint: fig-ink, dash: "dashed"), fill: none)
  // 离子束：先向上弯，后直行
  cetz.draw.bezier((26, 29), (56, 29), (58, 41), (72, 41), stroke: fig-stroke, fill: none, mark: (end: ">"))
  for xx in (76, 84, 92, 100, 108) { lab((xx, 44), [$+$]) }
  // 未偏转的直线参考（虚线）
  dsh((46, 29), (136, 29))
  lab((132, 21), [detector])
  cetz.draw.line((138, 32), (143, 29), stroke: fig-thin-stroke)
  cetz.draw.line((46, 12), (46, 5)); cetz.draw.line((46, 5), (36, 5))
  cetz.draw.line((38, 12), (38, 5))
  lab((33, 5), [$+$]); lab((31, 1), [to 90 volt]); lab((31, -4), [battery])
  cetz.draw.line((52, 44), (52, 50)); lab((52, 52), [$+$])
  cetz.draw.line((68, 20), (68, 14)); lab((68, 12), [$minus$])
  cetz.draw.line((46, 16), (46, 9)); cetz.draw.line((46, 9), (140, 9), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((92, 6), [$50  "cm"$])
})

// 28-4：放电产生短脉冲，盒 A 触发示波器尖峰（p.508 中部）。
#let fig-28-4() = fig-canvas(150, 104, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((6, 52), (26, 72), stroke: fig-stroke, fill: none)
  cetz.draw.line((6, 68), (2, 68)); cetz.draw.line((2, 68), (2, 80))
  cetz.draw.line((6, 58), (0, 58)); cetz.draw.line((0, 58), (0, 76))
  cetz.draw.line((38, 40), (38, 82), stroke: fig-stroke)
  cetz.draw.line((46, 40), (46, 82), stroke: fig-stroke)
  cetz.draw.line((46, 44), (138, 44), stroke: fig-stroke)
  cetz.draw.line((46, 76), (138, 76), stroke: fig-stroke)
  cetz.draw.line((138, 44), (138, 52), stroke: fig-stroke)
  cetz.draw.line((138, 68), (138, 76), stroke: fig-stroke)
  cetz.draw.line((52, 72), (68, 72), stroke: fig-stroke)
  cetz.draw.line((52, 48), (68, 48), stroke: fig-stroke)
  cetz.draw.line((46, 40), (46, 34)); cetz.draw.line((46, 34), (36, 34))
  cetz.draw.line((38, 40), (38, 34))
  lab((33, 34), [$+$]); lab((31, 28), [to 90 volt]); lab((31, 23), [battery])
  // 短脉冲离子串
  arw((26, 60), (120, 60))
  for xx in (74, 84, 94, 104) { lab((xx, 64), [$+$]) }
  // 盒 A 与示波器
  cetz.draw.rect((52, 28), (72, 40), stroke: fig-stroke, fill: none)
  lab((62, 34), [$A$])
  cetz.draw.line((52, 28), (52, 20)); cetz.draw.line((52, 20), (92, 20))
  cetz.draw.line((92, 20), (92, 8))
  cetz.draw.rect((74, 2), (110, 30), stroke: fig-stroke, fill: none)
  meter((92, 16), 11, needle: false)
  cetz.draw.line((80, 13), (87, 13), (90, 24), (93, 13), (104, 13), stroke: fig-stroke)
  lab((60, 16), [pulse from A])
  cetz.draw.line((75, 20), (84, 18), stroke: fig-thin-stroke)
})

// 28-6：斜槽中金属球触发 A、B 两盒，示波器显示两尖峰（p.510 加框栏）。
#let fig-28-6() = fig-canvas(132, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((8, 86), (66, 56), stroke: fig-stroke)
  cetz.draw.line((8, 80), (66, 50), stroke: fig-stroke)
  cetz.draw.line((8, 86), (8, 80), stroke: fig-stroke)
  ball((40, 66), 4)
  dot((34, 69)); dot((56, 58))
  cetz.draw.line((34, 69), (30, 50), stroke: fig-thin-stroke)
  cetz.draw.line((30, 50), (30, 34), stroke: fig-thin-stroke)
  cetz.draw.line((56, 58), (62, 42), stroke: fig-thin-stroke)
  cetz.draw.line((62, 42), (80, 42), stroke: fig-thin-stroke)
  cetz.draw.line((80, 42), (80, 34), stroke: fig-thin-stroke)
  cetz.draw.rect((22, 22), (38, 34), stroke: fig-stroke, fill: none); lab((30, 28), [$A$])
  cetz.draw.rect((72, 22), (88, 34), stroke: fig-stroke, fill: none); lab((80, 28), [$B$])
  cetz.draw.line((30, 22), (30, 16)); cetz.draw.line((30, 16), (54, 16))
  cetz.draw.line((80, 22), (80, 16)); cetz.draw.line((80, 16), (66, 16))
  cetz.draw.rect((48, 2), (88, 18), stroke: fig-stroke, fill: none)
  meter((68, 10), 6, needle: false)
  // 尖峰在圆屏内（基线自左向右扫描）
  cetz.draw.line((54, 9), (58, 9), (61, 16), (64, 9), (72, 9), (75, 16), (78, 9), (82, 9), stroke: fig-stroke)
  lab((20, 14), [pulse from A])
  cetz.draw.line((38, 13), (54, 11), stroke: fig-thin-stroke)
  lab((94, 14), [pulse from B])
  cetz.draw.line((88, 12), (80, 11), stroke: fig-thin-stroke)
})

// 28-8：电解池与电池串联，正负离子反向运动（p.512 右栏）。
#let fig-28-8() = fig-canvas(112, 100, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((8, 70), (30, 92), stroke: fig-stroke, fill: none)
  lab((13, 87), [$+$]); lab((26, 74), [$minus$])
  cetz.draw.line((8, 80), (4, 80)); cetz.draw.line((4, 80), (4, 66)); cetz.draw.line((4, 66), (58, 66))
  cetz.draw.line((30, 80), (36, 80)); cetz.draw.line((36, 80), (36, 62)); cetz.draw.line((36, 62), (84, 62)); cetz.draw.line((84, 62), (84, 66))
  cetz.draw.rect((42, 10), (100, 66), stroke: fig-stroke, fill: none)
  ell(71, 66, 29, 7)
  cetz.draw.line((58, 66), (58, 24), stroke: fig-stroke)
  cetz.draw.line((84, 66), (84, 24), stroke: fig-stroke)
  lab((58, 70), [$A$]); lab((84, 70), [$C$])
  for (xx, yy, sg) in ((48, 20, [$+$]), (65, 20, [$minus$]), (76, 30, [$+$]), (93, 28, [$minus$]),
                       (50, 40, [$minus$]), (70, 42, [$+$]), (91, 42, [$+$]), (60, 54, [$minus$]), (80, 54, [$+$])) {
    lab((xx, yy), sg)
  }
  arw((62, 36), (56, 36)); arw((78, 48), (82, 48))
})

// 28-9a：同一段电路进出电荷数相等（p.513 左上）。
#let fig-28-9a() = fig-canvas(110, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cyl(36, 26, 52, 5, 14)
  for yy in (38, 26, 14) {
    arw((8, yy), (30, yy)); lab((4, yy), [$+$])
    arw((94, yy + 6), (106, yy + 10)); lab((106, yy + 13), [$+$])
  }
})

// 28-9b：进入多于离开，电荷积累（p.513 左中）。
#let fig-28-9b() = fig-canvas(110, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cyl(36, 26, 52, 5, 14)
  for yy in (38, 26, 14) {
    arw((8, yy), (30, yy)); lab((4, yy), [$+$])
  }
  arw((94, 30), (106, 36)); lab((106, 39), [$+$])
})

// 28-9c：导线中电子流与电解池中离子运动（p.513 左下）。
#let fig-28-9c() = fig-canvas(110, 98, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((40, 12), (96, 62), stroke: fig-stroke, fill: none)
  ell(68, 62, 28, 6)
  cetz.draw.line((34, 90), (60, 90), stroke: fig-stroke)
  cetz.draw.line((60, 90), (60, 70), stroke: fig-stroke)
  cetz.draw.line((60, 70), (60, 64), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.rect((54, 52), (64, 64), stroke: fig-stroke, fill: none); lab((59, 58), [$A$])
  for (xx, yy, sg) in ((48, 22, [$+$]), (62, 24, [$minus$]), (78, 22, [$+$]), (88, 30, [$minus$]),
                       (50, 38, [$minus$]), (72, 38, [$+$]), (86, 44, [$+$])) { lab((xx, yy), sg) }
  arw((104, 70), (98, 66)); lab((104, 74), [$minus$])
  arw((104, 44), (98, 40)); lab((104, 48), [$+$])
  arw((22, 34), (16, 30)); lab((20, 38), [$minus$])
})

// 28-10：离子对向两极运动，穿过多条边界的总数相同（p.513 右栏）。
#let fig-28-10() = fig-canvas(100, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((8, 8), (92, 76), stroke: fig-stroke, fill: shade)
  cetz.draw.line((28, 24), (28, 70), stroke: fig-stroke)
  cetz.draw.line((72, 24), (72, 70), stroke: fig-stroke)
  lab((27, 74), [$minus$]); lab((73, 74), [$+$])
  dsh((50, 22), (50, 72))
  for (py, px, qx) in ((58, 42, 58), (44, 38, 62), (30, 44, 56)) {
    lab((px, py), [$+$]); lab((qx, py), [$minus$])
    arw((px - 3, py), (31, py))
    arw((qx + 3, py - 4), (69, py - 4))
  }
  for yy in (50, 36) { dsh((8, yy), (92, yy)) }
})

// 28-11：四只电解池串联，各池沉积质量成比例（p.514 底部）。
#let fig-28-11() = fig-canvas(168, 104, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 电池与总连线
  cetz.draw.rect((74, 90), (96, 100), stroke: fig-stroke, fill: none)
  lab((79, 96), [$+$]); lab((92, 92), [$minus$])
  cetz.draw.line((74, 96), (52, 96)); cetz.draw.line((52, 96), (52, 84)); cetz.draw.line((52, 84), (16, 84)); cetz.draw.line((16, 84), (16, 60))
  cetz.draw.line((96, 96), (154, 96)); cetz.draw.line((154, 96), (154, 60))
  // 四只烧杯（左电极为下一池右电极串联）
  for (x0, x1) in ((6, 40), (48, 82), (90, 124), (132, 166)) {
    cetz.draw.rect((x0, 16), (x1, 52), stroke: fig-stroke, fill: shade)
    ell((x0 + x1) / 2, 52, (x1 - x0) / 2, 5)
  }
  for xx in (16, 42, 58, 84, 100, 126, 154) {
    cetz.draw.line((xx, 62), (xx, 34), stroke: fig-stroke)
  }
  for (xx, sg) in ((16, [$+$]), (42, [$minus$]), (58, [$+$]), (84, [$minus$]), (100, [$+$]), (126, [$minus$]), (154, [$minus$])) {
    lab((xx, 66), sg)
  }
  for (xx, yy, sg) in ((14, 30, [$"O"^(- -)$]), (30, 34, [$"Al"^(+ + +)$]), (22, 22, [$"Al"^(+ + +)$]),
                       (54, 28, [$"Cl"^-$]), (72, 32, [$"H"^(+)$]), (64, 22, [$"Cl"^-$]),
                       (96, 28, [$"SO"_4^(- -)$]), (116, 32, [$"Cu"^(+ +)$]), (108, 22, [$"Cu"^(+ +)$]),
                       (138, 28, [$"NO"_3^-$]), (158, 32, [$"Ag"^(+)$]), (148, 22, [$"Ag"^(+)$])) { lab((xx, yy), sg) }
  lab((22, 8), [aluminum deposits]); lab((65, 8), [hydrogen gas]); lab((65, 3), [bubbles up])
  lab((107, 8), [copper deposits]); lab((149, 8), [silver deposits])
})

// 28-12：量热器测电阻丝耗散能量（p.518 左栏）。
#let fig-28-12() = fig-canvas(120, 98, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  meter((16, 72), 9)
  cetz.draw.line((16, 63), (16, 52)); cetz.draw.line((16, 52), (4, 52)); cetz.draw.line((4, 52), (4, 8))
  cetz.draw.line((100, 52), (114, 52)); cetz.draw.line((114, 52), (114, 8))
  cetz.draw.line((4, 8), (44, 8)); cetz.draw.line((72, 8), (114, 8))
  cetz.draw.rect((44, 2), (72, 18), stroke: fig-stroke, fill: none)
  lab((58, 22), [battery])
  cetz.draw.rect((46, 40), (100, 76), stroke: fig-stroke, fill: shade)
  cetz.draw.line((25, 52), (46, 52)); cetz.draw.line((100, 52), (114, 52))
  ell(73, 62, 22, 10, st: fig-thin-stroke)
  zigzag(60, 86, 54, amp: 2, teeth: 6)
  cetz.draw.line((73, 90), (73, 62), stroke: fig-stroke)
  cetz.draw.rect((71, 82), (75, 90), stroke: fig-stroke, fill: none)
  lab((73, 94), [water]); lab((102, 78), [heat insulation])
  cetz.draw.line((68, 80), (65, 68), stroke: fig-thin-stroke)
  cetz.draw.line((96, 74), (92, 64), stroke: fig-thin-stroke)
})

// 28-13：V–r 曲线绕竖直轴旋转成势能"山"（p.521 左栏顶部）。
#let fig-28-13() = fig-canvas(100, 108, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((8, 20), (74, 20), stroke: fig-stroke)
  cetz.draw.line((74, 20), (58, 34), stroke: fig-stroke)
  cetz.draw.line((58, 34), (24, 34), stroke: fig-stroke)
  cetz.draw.line((24, 34), (8, 20), stroke: fig-stroke)
  dsh((40, 32), (40, 100))
  arw((40, 32), (40, 104))
  lab((35, 102), [$V$]); lab((30, 27), [$q_1$])
  // 双曲线母线与网格曲面
  cetz.draw.bezier((42, 92), (46, 60), (54, 38), (76, 34), stroke: fig-stroke, fill: none)
  cetz.draw.bezier((38, 92), (34, 60), (26, 38), (20, 33), stroke: fig-thin-stroke, fill: none)
  for (yy, ex) in ((84, 6), (70, 12), (56, 20), (44, 28)) {
    cetz.draw.line((40, yy), (40 + ex, yy), stroke: fig-thin-stroke)
    cetz.draw.line((40 - ex * 0.35, yy), (40, yy), stroke: fig-thin-stroke)
  }
  for xx in (44, 48, 54, 62) {
    let top = 62 - (xx - 40) * 0.9
    cetz.draw.line((xx, 34), (xx, calc.min(top, 44)), stroke: fig-thin-stroke)
  }
  cetz.draw.bezier((30, 106), (40, 112), (52, 108), (54, 101), stroke: fig-stroke, fill: none, mark: (end: ">"))
  lab((62, 102), [rotate])
})

// 28-14：三维势能"山"，峰高代表电势（p.521 左栏中部）。
#let fig-28-14() = fig-canvas(120, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  dsh((60, 16), (60, 80))
  // 底座网格：放射线 + 同心弧
  for (dx, dy) in ((-52, -8), (-40, -16), (-20, -20), (0, -22), (20, -20), (40, -16), (52, -8), (52, 8), (40, 16), (20, 20), (0, 22), (-20, 20), (-40, 16), (-52, 8)) {
    cetz.draw.bezier((60, 74), (60 + dx * 0.35, 66 + dy * 0.3), (60 + dx * 0.8, 40 + dy * 0.6), (60 + dx, 34 + dy), stroke: fig-thin-stroke, fill: none)
  }
  for (rr, ry) in ((12, 5), (24, 10), (36, 15), (48, 20)) {
    ell(60, 34, rr, ry, st: fig-thin-stroke)
  }
  cetz.draw.bezier((60, 78), (56, 58), (44, 44), (8, 34), stroke: fig-stroke, fill: none)
  cetz.draw.bezier((60, 78), (64, 58), (76, 44), (112, 34), stroke: fig-stroke, fill: none)
  lab((62, 80), [$V$])
  lab((34, 26), [$q_1$]); dot((38, 30))
})

// 28-16：用相同电流表与电阻线圈标定 2 安培（p.525 右栏）。
#let fig-28-16() = fig-canvas(110, 94, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((4, 4), (106, 90), stroke: fig-stroke, fill: none)
  meter((26, 68), 9); meter((52, 80), 9); meter((52, 56), 9)
  cetz.draw.line((26, 77), (42, 80), stroke: fig-stroke)
  cetz.draw.line((26, 62), (42, 56), stroke: fig-stroke)
  cetz.draw.line((61, 80), (74, 80)); cetz.draw.line((74, 80), (74, 56)); cetz.draw.line((74, 56), (61, 56))
  cetz.draw.line((17, 68), (10, 68)); cetz.draw.line((10, 68), (10, 34)); cetz.draw.line((10, 34), (20, 34))
  cetz.draw.line((74, 68), (94, 68)); cetz.draw.line((94, 68), (94, 34)); cetz.draw.line((94, 34), (84, 34))
  zigzag(20, 84, 34, amp: 2.4, teeth: 9)
  cetz.draw.line((40, 31), (40, 24)); cetz.draw.line((64, 31), (64, 24))
  battery(40, 18, n: 1)
  lab((14, 88), [identical wires]); cetz.draw.line((22, 86), (32, 82), stroke: fig-thin-stroke)
  lab((76, 88), [identical wires]); cetz.draw.line((76, 86), (72, 82), stroke: fig-thin-stroke)
  lab((12, 52), [current meters]); cetz.draw.line((28, 48), (24, 60), stroke: fig-thin-stroke)
  lab((60, 22), [uniform coil]); lab((60, 17), [of resistance wire])
})

// 28-17：三块金属板与两只电池，电子加速（p.526 左栏）。
#let fig-28-17() = fig-canvas(120, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((4, 4), (116, 92), stroke: fig-stroke, fill: none)
  for xx in (42, 74, 102) { cetz.draw.line((xx, 20), (xx, 72), stroke: fig-stroke) }
  lab((38, 68), [$A$]); lab((70, 68), [$B$]); lab((98, 68), [$C$])
  cetz.draw.line((42, 78), (74, 78), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  cetz.draw.line((42, 76), (42, 80)); cetz.draw.line((74, 76), (74, 80))
  lab((58, 82), [$1.0  "cm"$])
  cetz.draw.line((74, 78), (102, 78), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  cetz.draw.line((102, 76), (102, 80))
  lab((88, 82), [$0.5  "cm"$])
  // 灯丝 F 与引线
  cetz.draw.line((16, 66), (30, 66), stroke: fig-stroke)
  cetz.draw.line((30, 66), (30, 60), stroke: fig-stroke)
  cetz.draw.line((30, 60), (38, 60), stroke: fig-stroke)
  lab((14, 70), [$F$])
  cetz.draw.line((16, 66), (16, 24)); cetz.draw.line((16, 24), (30, 24))
  cetz.draw.line((30, 60), (30, 32)); cetz.draw.line((30, 32), (42, 32))
  cetz.draw.rect((10, 8), (30, 22), stroke: fig-stroke, fill: none)
  lab((14, 20), [$+$]); lab((26, 12), [$minus$])
  for (x0, x1, txt) in ((42, 70, [100 volts]), (74, 102, [200 volts])) {
    cetz.draw.rect((x0, 8), (x1, 22), stroke: fig-stroke, fill: none)
    lab((x0 + 4, 20), [$+$]); lab((x1 - 10, 12), [$minus$])
    lab((x0 + 5, 14), txt)
  }
  cetz.draw.line((42, 20), (42, 24)); cetz.draw.line((70, 20), (70, 24))
  cetz.draw.line((74, 20), (74, 24)); cetz.draw.line((102, 20), (102, 24))
  arw((46, 62), (70, 62))
})

// 28-18：绝缘底座上两平行板，弹簧连接，B 板可自由移动（p.527 左栏）。
#let fig-28-18() = fig-canvas(110, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((4, 4), (106, 66), stroke: fig-stroke, fill: none)
  cetz.draw.line((8, 14), (102, 14), stroke: fig-stroke)
  cetz.draw.rect((14, 14), (48, 20), stroke: fig-stroke, fill: none)
  cetz.draw.rect((66, 14), (100, 20), stroke: fig-stroke, fill: none)
  cetz.draw.rect((18, 8), (30, 14), stroke: fig-stroke, fill: none)
  cetz.draw.rect((76, 8), (88, 14), stroke: fig-stroke, fill: none)
  cetz.draw.line((44, 20), (44, 58), stroke: fig-stroke)
  cetz.draw.line((70, 20), (70, 58), stroke: fig-stroke)
  lab((40, 56), [$A$]); lab((74, 56), [$B$])
  for xx in (48, 52, 56, 60, 64) {
    cetz.draw.arc((xx, 54), radius: 2, start: 0deg, stop: 180deg, stroke: fig-stroke)
  }
  cetz.draw.rect((82, 20), (94, 34), stroke: fig-stroke, fill: none)
})
