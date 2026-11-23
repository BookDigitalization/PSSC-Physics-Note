// Ch.29 (Electric Circuits) CeTZ 线条图 —— p.528–p.545。
// 照片／半色调插图另存 fig29-*.png 灰度位图（29-1/2a/2b/5a/5b/8/9）。
// 图的结构与标注依据 chapters/ch29.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#EEEEEE")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
// 断开的闸刀开关：左触点(a)、右触点(b)两个圆点，斜杆自 a 抬起指向 b。
#let switch(a, b) = {
  dot(a); dot(b)
  cetz.draw.line(a, (b.at(0) - 1.5, b.at(1) + 3), stroke: fig-stroke)
}
#let ell(cx, cy, rx, ry, st: fig-stroke, fill: none) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st, fill: fill)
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
#let battery(x, y, w: 9, h: 6, label: none) = {
  cetz.draw.rect((x, y), (x + w, y + h), stroke: fig-stroke, fill: none)
  if label != none { lab((x + w / 2, y - 3), label) }
}
#let meter(p, r, needle: true) = {
  cetz.draw.circle(p, radius: r, stroke: fig-stroke)
  if needle {
    cetz.draw.line(p, (p.at(0) + r * 0.45, p.at(1) + r * 0.5), stroke: fig-stroke)
  }
}
#let axes(ox, oy, ex, ey, xlabel, ylabel, xticks: (), yticks: ()) = {
  arw((ox, oy), (ex, oy)); arw((ox, oy), (ox, ey))
  for t in xticks { cetz.draw.line((t, oy), (t, oy + 1.2), stroke: fig-thin-stroke) }
  for t in yticks { cetz.draw.line((ox, t), (ox + 1.2, t), stroke: fig-thin-stroke) }
  lab((ex - 4, oy - 4), xlabel)
  lab((ox - 3, ey + 1), ylabel)
}
// 竖直弹簧线圈：从 (x0,y0) 螺旋下降到 (x1,y1)。
#let coil-down(x0, y0, x1, y1, turns: 4, amp: 5) = {
  let pts = ()
  let n = turns * 16
  for i in range(n + 1) {
    let t = i / n
    let x = x0 + (x1 - x0) * t + amp * calc.sin(t * turns * 360deg)
    let y = y0 + (y1 - y0) * t
    pts.push((x, y))
  }
  cetz.draw.line(..pts, stroke: fig-stroke)
}
// Catmull-Rom 样条：把控制点采样为平滑折线，避免多段 bezier 拼接打结。
#let smooth-path(pts, samples: 10) = {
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
#let diode-circle(cx, cy, r) = {
  cetz.draw.circle((cx, cy), radius: r, stroke: fig-stroke)
  cetz.draw.line((cx - r * 0.6, cy + r * 0.5), (cx - r * 0.6, cy - r * 0.5), stroke: fig-stroke)
  cetz.draw.line((cx + r * 0.35, cy + r * 0.6), (cx + r * 0.35, cy - r * 0.6), stroke: fig-stroke)
}

// 29-3：导线接电池成环，导线内电场从 + 指向 −（p.530 左栏）。
#let fig-29-3() = fig-canvas(110, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 电池盒
  cetz.draw.rect((34, 8), (76, 26), stroke: fig-stroke, fill: none)
  cetz.draw.line((34, 26), (76, 26), stroke: fig-stroke)
  lab((41, 30), [$+$]); lab((70, 30), [$-$])
    // 导线回路：自 + 端上行为大圆环，右侧绕出小回环后回到 − 端。
  // 用平滑样条沿控制点走一遍（大环近似顺时针：左→上→右→下→小环→回 − 端）。
  let wire = (
    (41, 26), (30, 30), (22, 42), (20, 58), (24, 72), (36, 82),
    (52, 84), (66, 78), (72, 66), (70, 54), (74, 44), (86, 42),
    (96, 46), (98, 56), (90, 60), (80, 56), (76, 46), (80, 36),
    (88, 32), (90, 26), (80, 24), (68, 26),
  )
  cetz.draw.line(..smooth-path(wire, samples: 8), stroke: fig-stroke)
  // 电场箭头沿导线（从 + 出发一侧向上）
  arw((25, 50), (24, 60))
  lab((100, 70), [$E$])
})

// 29-4：E vs l 阶梯曲线（p.531 左栏）。
#let fig-29-4() = fig-canvas(120, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(16, 14, 112, 74, [Distance along wire], [Magnitude of electric field in wire], yticks: ())
  let e1 = 22; let e2 = 60; let xm = 76; let xe = 106
  // 阴影矩形
  cetz.draw.rect((16, 14), (xm, e1), stroke: none, fill: shade)
  cetz.draw.rect((xm, 14), (xe, e2), stroke: none, fill: shade)
  // 阶梯曲线
  cetz.draw.line((16, e1), (xm, e1), stroke: fig-stroke)
  cetz.draw.line((xm, e1), (xm, e2), stroke: fig-stroke)
  cetz.draw.line((xm, e2), (xe, e2), stroke: fig-stroke)
  // 虚线框
  dsh((16, e2), (xm, e2)); dsh((xe, e2), (xe, 14))
  lab((10, e1), [$E_1$]); lab((10, e2), [$E_2$])
  lab((46, 10), [$l_1$]); lab((90, 10), [$l_2$])
})

// 29-6：能量/元电荷 vs 极板电荷，斜线三角形（p.533 右栏）。
#let fig-29-6() = fig-canvas(110, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(16, 12, 102, 68, [Charge on plates], [Energy trans/elem ch])
  let ex = 96; let ey = 62
  cetz.draw.line((16, 12), (ex, ey), stroke: fig-stroke)
  cetz.draw.rect((16, 12), (ex, ey), stroke: none, fill: shade)
  // 重新画斜线（阴影盖住后补线）
  cetz.draw.line((16, 12), (ex, ey), stroke: fig-stroke)
  dsh((16, ey), (ex, ey))
  lab((10, 64), [$V$]); lab((ex - 1, 8), [$q$])
})

// 29-7：高电阻与电流表串联的电压表（p.533 右栏）。
#let fig-29-7() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((16, 58), (34, 58), stroke: fig-stroke)
  zigzag(34, 58, 58)
  cetz.draw.line((58, 58), (64, 58), stroke: fig-stroke)
  meter((76, 58), 12)
  cetz.draw.line((88, 58), (92, 58), stroke: fig-stroke)
  cetz.draw.line((92, 58), (92, 14), stroke: fig-stroke, mark: (end: ">"))
  cetz.draw.line((16, 58), (16, 14), stroke: fig-stroke, mark: (end: ">"))
  lab((34, 64), [high resistance]); lab((66, 74), [current meter])
  lab((40, 8), [potential difference])
})

// 29-10a：氩气低电压 I-V 曲线（p.535 右栏）。
#let axis-iv-a() = {
  axes(16, 12, 106, 72, [Potential difference in volts], [Current])
  lab((36, 8), [100]); lab((62, 8), [200]); lab((86, 8), [300])
}
#let fig-29-10a() = fig-canvas(118, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axis-iv-a()
  let pts = ((17, 13), (19, 20), (21, 32), (24, 44), (30, 53), (42, 58), (60, 60), (82, 61), (102, 62))
  cetz.draw.line(..pts, stroke: fig-stroke)
})

// 29-10b：氩气高电压 I-V 曲线，饱和后陡升（p.536 左栏）。
#let fig-29-10b() = fig-canvas(118, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(16, 12, 108, 72, [Potential difference in volts], [current])
  lab((92, 14), [10,000])
  let pts = ((17, 13), (20, 24), (23, 40), (27, 52), (35, 56), (55, 57), (78, 57), (94, 58), (100, 62), (104, 70))
  cetz.draw.line(..pts, stroke: fig-stroke)
})

// 29-11：二极管热电子发射三温度曲线（p.537 左栏）。
#let fig-29-11() = fig-canvas(120, 86, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(16, 12, 108, 78, [Potential difference in volts], [Current in units of $10^(-3)$ amperes],
    xticks: (30, 48, 71, 94), yticks: (22, 33, 44, 55))
  lab((28, 8), [20]); lab((46, 8), [60]); lab((69, 8), [100]); lab((90, 17), [140])
  lab((8, 23), [.4]); lab((8, 34), [.8]); lab((7, 45), [1.2]); lab((7, 56), [1.6])
  lab((12, 8), [0])
  // 三条曲线
  cetz.draw.line(..((17, 13), (19, 22), (21, 38), (25, 50), (32, 56), (45, 58), (70, 59), (100, 60)), stroke: fig-stroke)
  cetz.draw.line(..((17, 13), (19, 18), (21, 24), (25, 29), (32, 31), (45, 32), (70, 32), (100, 32)), stroke: fig-stroke)
  cetz.draw.line(..((17, 13), (20, 16), (24, 18), (32, 19), (45, 19), (70, 19), (100, 19)), stroke: fig-stroke)
  lab((98, 63), [2100°K]); lab((98, 35), [2035°K]); lab((98, 22), [1925°K])
})

// 29-12：二极管中电子从灯丝到板极（p.538 右栏）。
#let fig-29-12() = fig-canvas(100, 90, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 二极管圆
  cetz.draw.circle((50, 62), radius: 24, stroke: fig-stroke)
  cetz.draw.line((36, 60), (62, 60), stroke: fig-stroke)
  cetz.draw.line((62, 52), (62, 72), stroke: fig-stroke)
  arw((38, 60), (58, 60)); lab((46, 66), [$minus$]); lab((66, 68), [$plus$])
  // 两条螺旋线圈从管子两极外侧引到下方电池
  cetz.draw.line((26, 62), (20, 58), stroke: fig-stroke)
  coil-down(20, 58, 40, 16, turns: 4, amp: 4)
  cetz.draw.line((74, 62), (80, 58), stroke: fig-stroke)
  coil-down(80, 58, 60, 16, turns: 4, amp: 4)
  // 电池
  battery(38, 8, w: 24, h: 8)
  lab((40, 18), [$-$]); lab((60, 18), [$+$])
})

// 29-13：两个电路元件的 I-V 曲线（上下两幅，p.539 左栏）。
#let fig-29-13() = fig-canvas(112, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 上图：circuit element no. 1（S 形趋于饱和）
  axes(14, 52, 104, 90, [$V$], [$I$])
  lab((44, 92), [circuit element no. 1])
  cetz.draw.line(..((15, 58), (25, 58), (40, 62), (55, 72), (70, 79), (88, 82), (102, 83)), stroke: fig-stroke)
  dsh((55, 72), (55, 52))
  // 下图：circuit element no. 2（近直线）
  axes(14, 6, 104, 44, [$V$], [$I$])
  lab((62, 34), [circuit element no. 2])
  cetz.draw.line((15, 7), (76, 42), stroke: fig-stroke)
  dsh((48, 25), (48, 6))
})

// 29-14：两元件并联（p.539 右栏）。
#let fig-29-14() = fig-canvas(108, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.line((6, 33), (24, 33), stroke: fig-stroke)
  dot((24, 33)); lab((19, 38), [$A$])
  cetz.draw.line((24, 33), (24, 54), stroke: fig-stroke)
  cetz.draw.line((24, 33), (24, 12), stroke: fig-stroke)
  cetz.draw.rect((24, 46), (78, 62), stroke: fig-stroke)
  lab((51, 55), [circuit element no. 1])
  cetz.draw.rect((24, 4), (78, 20), stroke: fig-stroke)
  lab((51, 13), [circuit element no. 2])
  cetz.draw.line((78, 54), (90, 54), stroke: fig-stroke)
  cetz.draw.line((78, 12), (90, 12), stroke: fig-stroke)
  cetz.draw.line((90, 54), (90, 33), stroke: fig-stroke)
  cetz.draw.line((90, 12), (90, 33), stroke: fig-stroke)
  dot((90, 33)); lab((93, 38), [$B$])
  cetz.draw.line((90, 33), (104, 33), stroke: fig-stroke)
})

// 29-15：并联等效元件 I-V（实线+两虚线，p.539 右栏）。
#let fig-29-15() = fig-canvas(110, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(16, 12, 106, 76, [$V$], [$I$])
  cetz.draw.line(..((17, 13), (25, 30), (36, 46), (50, 58), (68, 66), (86, 70), (104, 72)), stroke: fig-stroke)
  cetz.draw.line(..((17, 13), (26, 26), (40, 38), (56, 46), (74, 50), (100, 53)), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(..((17, 13), (28, 20), (44, 27), (62, 30), (82, 31), (100, 31)), stroke: (paint: fig-ink, dash: "dotted"))
})

// 29-16：串联等效元件 I-V（点线最陡+两曲线，p.540 右栏）。
#let fig-29-16() = fig-canvas(110, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  axes(16, 12, 106, 76, [$V$], [$I$])
  cetz.draw.line(..((17, 13), (30, 30), (46, 48), (62, 66), (78, 82), (90, 92)), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(..((17, 13), (26, 20), (38, 29), (54, 39), (72, 45), (90, 47), (104, 48)), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(..((17, 13), (28, 18), (42, 24), (58, 30), (76, 34), (92, 36), (104, 37)), stroke: fig-stroke)
})

// 29-17：三幅导线回路（习题6，p.541 页底）。
#let fig-29-17() = fig-canvas(140, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (138, 54), stroke: fig-thin-stroke, fill: none)
  for ox in (6, 50, 94) {
    // 回路上边 A-B，下边接电池
    cetz.draw.line((ox + 4, 44), (ox + 38, 44), stroke: fig-stroke)
    cetz.draw.line((ox + 4, 44), (ox + 4, 22), stroke: fig-stroke)
    cetz.draw.line((ox + 38, 44), (ox + 38, 22), stroke: fig-stroke)
    cetz.draw.line((ox + 4, 22), (ox + 16, 22), stroke: fig-stroke)
    cetz.draw.line((ox + 26, 22), (ox + 38, 22), stroke: fig-stroke)
    battery(ox + 16, 14, w: 10, h: 8)
    lab((ox + 16, 24), [$+$]); lab((ox + 26, 24), [$-$])
    lab((ox + 3, 46), [$A$]); lab((ox + 37, 46), [$B$])
  }
  // (2) A-C 间双线
  cetz.draw.line((54, 46), (70, 46), stroke: fig-thin-stroke)
  lab((68, 48), [$C$])
  // (3) C 处两块竖直平行板
  cetz.draw.line((124, 36), (124, 52), stroke: fig-stroke)
  cetz.draw.line((128, 36), (128, 52), stroke: fig-stroke)
  lab((124, 48), [$C$])
})

// 29-18：平行板经开关接电池（习题7，p.541 右栏）。
#let fig-29-18() = fig-canvas(106, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (104, 58), stroke: fig-thin-stroke, fill: none)
  // 两条水平平行板
  cetz.draw.line((12, 42), (46, 42), stroke: fig-stroke)
  cetz.draw.line((12, 34), (46, 34), stroke: fig-stroke)
  // 上板 -> 锯齿电阻 -> 开关 -> 右侧绕下 -> 电池负极(−,右端)
  cetz.draw.line((26, 42), (26, 50), stroke: fig-stroke)
  cetz.draw.line((26, 50), (44, 50), stroke: fig-stroke)
  zigzag(44, 66, 50, amp: 1.8, teeth: 6)
  cetz.draw.line((66, 50), (70, 50), stroke: fig-stroke)
  switch((70, 50), (84, 50))
  cetz.draw.line((84, 50), (96, 50), stroke: fig-stroke)
  cetz.draw.line((96, 50), (96, 16), stroke: fig-stroke)
  cetz.draw.line((96, 16), (86, 16), stroke: fig-stroke)
  // 下板 -> 开关 -> 电池正极(+,左端)
  cetz.draw.line((46, 34), (58, 34), stroke: fig-stroke)
  switch((58, 34), (70, 34))
  cetz.draw.line((70, 34), (70, 16), stroke: fig-stroke)
  // 电池盒：左端 +、右端 −
  battery(70, 6, w: 16, h: 10)
  lab((72, 19), [$+$]); lab((84, 19), [$-$])
})

// 29-19：电子枪与偏转板（习题12，p.542 页顶）。
#let fig-29-19() = fig-canvas(146, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (144, 72), stroke: fig-thin-stroke, fill: none)
  // 电子枪弧形板
  cetz.draw.bezier((20, 56), (24, 44), (24, 34), (18, 28), stroke: fig-stroke, fill: none)
  lab((12, 20), [$-$]); lab((33, 20), [$V$]); lab((40, 20), [2500 volts]); lab((54, 20), [$+$])
  cetz.draw.line((20, 44), (20, 28), stroke: fig-stroke)
  cetz.draw.line((20, 28), (16, 28), stroke: fig-stroke)
  // 偏转板
  cetz.draw.line((40, 52), (86, 52), stroke: fig-stroke)
  cetz.draw.line((40, 44), (86, 44), stroke: fig-stroke)
  for x in (44, 52, 60, 68, 76, 84) { cetz.draw.line((x, 44), (x, 52), stroke: fig-thin-stroke, mark: (end: ">")) }
  lab((60, 56), [$l = 6 "cm"$])
  lab((60, 37), [E = 1000 newtons/coulomb])
  // 两条虚线轨迹
  cetz.draw.line(..((20, 48), (40, 48), (86, 48), (120, 50), (140, 51)), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(..((20, 48), (40, 48), (86, 44), (120, 33), (140, 28)), stroke: (paint: fig-ink, dash: "dashed"))
  lab((104, 46), [beam when E = 0]); lab((104, 29), [beam deflected])
  // 板端位移箭头
  cetz.draw.line((88, 48), (88, 44), stroke: fig-stroke, mark: (start: ">", end: ">"))
  lab((82, 62), [distance beam]); lab((82, 57), [pushed sideways])
  // 右下矢量图
  arw((104, 18), (132, 18))
  arw((104, 18), (132, 13))
  lab((126, 21), [$v$]); lab((132, 9), [$v_x$])
})

// 29-20：量热器校准安培计装置（习题17，p.543 左栏）。
#let fig-29-20() = fig-canvas(118, 104, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (116, 102), stroke: fig-thin-stroke, fill: none)
  // 水平圆管
  cetz.draw.rect((18, 54), (80, 68), stroke: fig-stroke, fill: none)
  // 管内线圈
  for x in (30, 38, 46, 54, 62, 70) { cetz.draw.line((x, 56), (x + 3, 66), stroke: fig-thin-stroke) }
  lab((10, 72), [heat insulation])
  lab((14, 50), [$alpha$]); lab((78, 72), [$beta$])
  // 上方烧杯倒水
  cetz.draw.line((40, 68), (40, 84), stroke: fig-stroke)
  cetz.draw.line((34, 96), (58, 96), stroke: fig-stroke)
  cetz.draw.line((34, 96), (40, 84), stroke: fig-stroke)
  cetz.draw.line((58, 96), (50, 84), stroke: fig-stroke)
  lab((40, 88), [$T_1$])
  // 温度计 T1
  cetz.draw.line((50, 84), (50, 70), stroke: fig-stroke)
  // 右接安培计 A
  cetz.draw.line((80, 61), (90, 61), stroke: fig-stroke)
  meter((99, 61), 8)
  lab((97, 61), [$A$])
  // 龙头与温度计 T2
  cetz.draw.line((24, 54), (24, 40), stroke: fig-stroke)
  lab((30, 46), [$T_2$])
  cetz.draw.circle((24, 37), radius: 2, stroke: fig-stroke)
  // 烧杯接水
  cetz.draw.line((14, 20), (34, 20), stroke: fig-stroke)
  cetz.draw.line((14, 20), (17, 34), stroke: fig-stroke)
  cetz.draw.line((34, 20), (31, 34), stroke: fig-stroke)
  // 下方仪器（静电计）
  cetz.draw.rect((78, 8), (96, 26), stroke: fig-stroke, fill: none)
  cetz.draw.line((87, 26), (87, 40), stroke: fig-stroke)
  cetz.draw.line((87, 40), (60, 40), stroke: fig-stroke)
  cetz.draw.line((60, 40), (60, 54), stroke: fig-stroke)
  cetz.draw.line((78, 17), (40, 17), stroke: fig-stroke, mark: (end: ">"))
})

// 29-21：含马达电解池的串联电路（习题18，p.543 右栏）。
#let fig-29-21() = fig-canvas(118, 104, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (116, 102), stroke: fig-thin-stroke, fill: none)
  // 顶部电池（左 −、右 +）
  cetz.draw.rect((14, 82), (44, 94), stroke: fig-stroke, fill: none)
  lab((16, 96), [$-$]); lab((40, 96), [$+$])
  // 电池 + → R1 → 右侧下行 → 电流表 A
  cetz.draw.line((44, 88), (56, 88), stroke: fig-stroke)
  zigzag(56, 88, 88, amp: 2, teeth: 8)
  lab((68, 94), [$R_1$])
  cetz.draw.line((88, 88), (102, 88), stroke: fig-stroke)
  cetz.draw.line((102, 88), (102, 54), stroke: fig-stroke)
  meter((102, 44), 8)
  lab((88, 32), [heating current])
  cetz.draw.line((102, 36), (102, 22), stroke: fig-stroke)
  // → 电解池（右极 B 进、左极 A 出）
  cetz.draw.line((102, 22), (72, 22), stroke: fig-stroke)
  cetz.draw.line((72, 22), (72, 34), stroke: fig-stroke)
  cetz.draw.line((40, 22), (40, 34), stroke: fig-stroke)
  cetz.draw.line((36, 36), (76, 36), stroke: fig-stroke)
  cetz.draw.line((40, 22), (36, 36), stroke: fig-stroke)
  cetz.draw.line((72, 22), (76, 36), stroke: fig-stroke)
  cetz.draw.line((50, 24), (50, 33), stroke: fig-stroke)
  cetz.draw.line((62, 24), (62, 33), stroke: fig-stroke)
  lab((46, 39), [$A$]); lab((60, 39), [$B$])
  // A 极 → R2 → 左侧上行 → 马达 M → 回电池 −
  cetz.draw.line((40, 22), (34, 22), stroke: fig-stroke)
  zigzag(18, 34, 22, amp: 2, teeth: 4)
  lab((22, 28), [$R_2$])
  cetz.draw.line((18, 22), (18, 50), stroke: fig-stroke)
  // 马达（圆 + 四叶）串在左侧竖线中
  cetz.draw.line((18, 50), (18, 56), stroke: fig-stroke)
  cetz.draw.circle((18, 64), radius: 8, stroke: fig-stroke)
  for a in (0deg, 90deg, 180deg, 270deg) {
    cetz.draw.line((18, 64), (18 + 6 * calc.cos(a), 64 + 6 * calc.sin(a)), stroke: fig-stroke)
  }
  lab((28, 64), [$M$])
  cetz.draw.line((18, 72), (18, 88), stroke: fig-stroke)
  cetz.draw.line((18, 88), (14, 88), stroke: fig-stroke)
  lab((56, 10), [$R_1$ and $R_2$ are metal resistors])
})

// 29-22a：金属电阻 I-V 直线（习题25，p.544 右栏）。
#let fig-29-22a() = fig-canvas(110, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (108, 80), stroke: fig-thin-stroke, fill: none)
  axes(18, 12, 102, 72, [Potential difference in volts], [Current in units of $10^(-3)$ amperes],
    xticks: (32, 60, 88), yticks: (32, 52, 72))
  lab((29, 8), [200]); lab((57, 8), [400]); lab((85, 15), [600])
  lab((12, 30), [5]); lab((12, 50), [10]); lab((12, 70), [15])
  cetz.draw.line((18, 12), (86, 70), stroke: fig-stroke)
})

// 29-22b：二极管 I-V 饱和曲线（习题25，p.544 右栏）。
#let fig-29-22b() = fig-canvas(110, 82, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (108, 80), stroke: fig-thin-stroke, fill: none)
  axes(18, 12, 102, 72, [Potential difference in volts], [Current in units of $10^(-3)$ amperes],
    xticks: (32, 60, 88), yticks: (32, 52, 72))
  lab((29, 8), [200]); lab((57, 8), [400]); lab((85, 15), [600])
  lab((12, 30), [5]); lab((12, 50), [10]); lab((12, 70), [15])
  cetz.draw.line(..((18, 12), (23, 24), (30, 34), (40, 40), (55, 44), (72, 45), (90, 45)), stroke: fig-stroke)
})

// 29-22c：电阻与二极管并联（习题25，p.544 右栏）。
#let fig-29-22c() = fig-canvas(110, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  cetz.draw.rect((2, 2), (108, 82), stroke: fig-thin-stroke, fill: none)
  // 电池在上
  cetz.draw.rect((40, 68), (66, 80), stroke: fig-stroke, fill: none)
  lab((46, 72), [$-$]); lab((58, 72), [$+$])
  cetz.draw.line((40, 74), (16, 74), stroke: fig-stroke)
  cetz.draw.line((16, 74), (16, 16), stroke: fig-stroke)
  cetz.draw.line((66, 74), (96, 74), stroke: fig-stroke)
  cetz.draw.line((96, 74), (96, 16), stroke: fig-stroke)
  dot((96, 44)); lab((99, 48), [$A$])
  // 中间电阻支路
  cetz.draw.line((16, 52), (30, 52), stroke: fig-stroke)
  zigzag(30, 62, 52, amp: 2, teeth: 7)
  cetz.draw.line((62, 52), (96, 52), stroke: fig-stroke)
  lab((42, 58), [resistor])
  // 下方二极管支路
  cetz.draw.line((16, 16), (48, 16), stroke: fig-stroke)
  diode-circle(58, 16, 10)
  cetz.draw.line((68, 16), (96, 16), stroke: fig-stroke)
  lab((74, 8), [diode])
})
