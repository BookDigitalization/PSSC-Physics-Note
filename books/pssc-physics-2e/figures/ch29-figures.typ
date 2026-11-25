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

// 29-3：导线接电池成环，导线内电场从 + 指向 −（p.530 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-3() = fig-canvas(107, 123, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 6, (740 - y) / 6)
  let wh = rgb("#FFFFFF")
  // 电池（立体盒）
  cetz.draw.line(P(133, 545), P(225, 508), P(452, 540), P(362, 585), P(133, 545), stroke: fig-stroke)
  cetz.draw.line(P(133, 545), P(133, 690), P(362, 730), P(362, 585), stroke: fig-stroke)
  cetz.draw.line(P(362, 730), P(452, 690), P(452, 540), stroke: fig-stroke)
  cetz.draw.line(P(133, 575), P(362, 615), stroke: fig-thin-stroke)
  cetz.draw.line(P(362, 615), P(452, 575), stroke: fig-thin-stroke)
  cetz.draw.line(P(133, 680), P(362, 722), stroke: fig-thin-stroke)
  cetz.draw.line(P(362, 722), P(452, 682), stroke: fig-thin-stroke)
  cetz.draw.circle(P(222, 505), radius: 1.4, stroke: fig-stroke, fill: wh)
  cetz.draw.circle(P(342, 515), radius: 1.4, stroke: fig-stroke, fill: wh)
  lab(P(188, 487), [$+$]); lab(P(378, 512), [$minus$])
  // 导线（管状：粗黑线上叠白线）
  let wire = ((222, 480), (210, 410), (185, 380), (150, 350), (130, 320), (115, 270), (112, 215), (125, 170), (155, 125), (205, 98), (260, 90), (310, 108), (345, 145), (360, 190), (352, 235), (345, 290), (360, 320), (400, 340), (455, 340), (505, 355), (520, 385), (500, 410), (470, 425), (420, 435), (380, 440), (350, 455), (340, 490))
  let pts = smooth-path(wire.map(((x, y)) => P(x, y)), samples: 8)
  cetz.draw.line(..pts, stroke: (paint: fig-ink, thickness: 4.4pt))
  cetz.draw.line(..pts, stroke: (paint: wh, thickness: 2.4pt))
  // 沿导线的电场方向小箭头（从 + 端经大环到 − 端）
  for (x0, y0, x1, y1) in ((133, 328, 127, 308), (240, 92, 264, 90), (361, 180, 361, 204), (395, 339, 420, 342), (430, 433, 405, 437)) {
    cetz.draw.line(P(x0, y0), P(x1, y1), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  }
})

// 29-4：E vs l 阶梯曲线（p.531 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-4() = fig-canvas(126, 124, width: 52%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 5, (620 - y) / 5)
  // 阴影
  cetz.draw.rect(P(148, 462), P(388, 547), stroke: none, fill: shade)
  cetz.draw.rect(P(388, 30), P(558, 547), stroke: none, fill: shade)
  // 坐标轴（无箭头）
  cetz.draw.line(P(148, 22), P(148, 547), stroke: fig-stroke)
  cetz.draw.line(P(148, 547), P(598, 547), stroke: fig-stroke)
  // 阶梯曲线与虚线
  cetz.draw.line(P(148, 462), P(388, 462), P(388, 30), P(558, 30), stroke: fig-stroke)
  dsh(P(150, 33), P(388, 33))
  dsh(P(388, 462), P(388, 547))
  dsh(P(558, 30), P(558, 547))
  // 尺寸线
  cetz.draw.line(P(150, 517), P(250, 517), stroke: fig-thin-stroke, mark: (start: ">"))
  cetz.draw.line(P(305, 517), P(386, 517), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.line(P(390, 517), P(455, 517), stroke: fig-thin-stroke, mark: (start: ">"))
  cetz.draw.line(P(500, 517), P(556, 517), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(270, 513), [$l_1$]); lab(P(480, 513), [$l_2$])
  lab(P(130, 28), [*$E_2$*]); lab(P(130, 462), [*$E_1$*])
  cetz.draw.content(P(88, 290), angle: 90deg, text(size: fig-font-size)[*Magnitude of electric field in wire*])
  lab(P(358, 578), [*Distance along wire*])
})

// 29-6：能量/元电荷 vs 极板电荷，斜线三角形（p.533 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-6() = fig-canvas(112, 80, width: 78%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 5, (380 - y) / 5)
  cetz.draw.line(P(132, 312), P(397, 150), P(512, 150), P(512, 312), P(132, 312), stroke: none, fill: shade, close: true)
  cetz.draw.line(P(132, 30), P(132, 312), stroke: fig-stroke)
  cetz.draw.line(P(132, 312), P(548, 312), stroke: fig-stroke)
  cetz.draw.line(P(512, 80), P(512, 312), stroke: (paint: fig-ink, thickness: 2pt))
  cetz.draw.line(P(132, 312), P(512, 80), stroke: (paint: fig-ink, thickness: 2pt))
  dsh(P(132, 77), P(512, 77))
  lab(P(112, 77), [*V*]); lab(P(512, 330), [*q*])
  cetz.draw.content(P(65, 175), angle: 90deg, text(size: fig-font-size)[*Energy trans/elem ch*])
  lab(P(330, 358), [*Charge on plates*])
})

// 29-7：高电阻与电流表串联的电压表（p.533 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-7() = fig-canvas(112, 88, width: 78%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 5, (430 - y) / 5)
  cetz.draw.line(P(70, 400), P(70, 148), P(135, 148), stroke: fig-stroke, mark: (start: ">", fill: fig-ink))
  cetz.draw.line(P(135, 148), P(155, 130), P(180, 165), P(205, 130), P(230, 165), P(255, 130), P(280, 165), P(300, 148), P(373, 148), stroke: fig-stroke)
  cetz.draw.circle(P(430, 148), radius: 11.6, stroke: fig-stroke)
  cetz.draw.line(P(488, 148), P(545, 148), P(545, 405), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  lab(P(230, 85), [*high resistance*]); lab(P(435, 35), [*current*]); lab(P(435, 60), [*meter*])
  lab(P(310, 410), [*potential difference*])
})

// 29-10a：氩气低电压 I-V 曲线（p.535 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-10a() = fig-canvas(116, 72, width: 78%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 100) / 5.5, (400 - y) / 5.5)
  let thk = (paint: fig-ink, thickness: 2.4pt)
  cetz.draw.line(P(150, 20), P(150, 322), stroke: fig-thin-stroke)
  cetz.draw.line(P(150, 322), P(600, 322), stroke: fig-thin-stroke)
  for x in (280, 412, 545) { cetz.draw.line(P(x, 322), P(x, 312), stroke: fig-thin-stroke) }
  cetz.draw.hobby(P(153, 320), P(156, 250), P(165, 185), P(185, 128), P(215, 103), P(260, 95), P(340, 90), P(440, 87), P(545, 82), stroke: thk)
  lab(P(280, 340), [*100*]); lab(P(412, 340), [*200*]); lab(P(545, 340), [*300*])
  cetz.draw.content(P(122, 190), angle: 90deg, text(size: fig-font-size)[*Current*])
  lab(P(395, 372), [*Potential difference in volts*])
})

// 29-10b：氩气高电压 I-V 曲线，饱和后陡升（p.536 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-10b() = fig-canvas(100, 76, width: 78%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 200) / 5.5, (460 - y) / 5.5)
  let thk = (paint: fig-ink, thickness: 2.4pt)
  cetz.draw.line(P(240, 75), P(240, 395), stroke: fig-thin-stroke)
  cetz.draw.line(P(240, 395), P(655, 395), stroke: fig-thin-stroke)
  for x in (305, 375, 445, 515, 583) { cetz.draw.line(P(x, 395), P(x, 383), stroke: fig-thin-stroke) }
  cetz.draw.line(P(243, 390), P(244, 175), P(247, 162), P(255, 157), P(275, 155), P(560, 153), stroke: thk)
  cetz.draw.hobby(P(560, 153), P(590, 148), P(608, 128), P(618, 100), stroke: thk)
  cetz.draw.line(P(619, 97), P(624, 65), stroke: (paint: fig-ink, thickness: 2.4pt, dash: "dashed"))
  lab(P(590, 410), [*10,000*])
  cetz.draw.content(P(222, 230), angle: 90deg, text(size: fig-font-size)[*current*])
  lab(P(435, 440), [*Potential difference in volts*])
})

// 29-11：二极管热电子发射三温度曲线（p.537 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-11() = fig-canvas(124, 76, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 5, (380 - y) / 5)
  let thk = (paint: fig-ink, thickness: 2.2pt)
  cetz.draw.line(P(145, 50), P(145, 293), stroke: fig-thin-stroke)
  for x in (192, 282, 370, 460) { cetz.draw.line(P(x, 293), P(x, 287), stroke: fig-thin-stroke) }
  cetz.draw.catmull(P(148, 293), P(160, 250), P(172, 200), P(190, 172), P(230, 152), P(300, 144), P(400, 142), P(495, 141), stroke: thk)
  cetz.draw.catmull(P(148, 293), P(160, 266), P(175, 240), P(195, 230), P(240, 225), P(330, 222), P(490, 221), stroke: thk)
  cetz.draw.catmull(P(148, 293), P(170, 285), P(200, 281), P(280, 280), P(495, 279), stroke: thk)
  lab(P(545, 142), [*2100°K*]); lab(P(540, 221), [*2035°K*]); lab(P(540, 278), [*1925°K*])
  lab(P(120, 115), [*1.6*]); lab(P(120, 161), [*1.2*]); lab(P(122, 207), [*.8*]); lab(P(122, 252), [*.4*]); lab(P(128, 296), [*0*])
  lab(P(192, 312), [*20*]); lab(P(282, 312), [*60*]); lab(P(370, 312), [*100*]); lab(P(460, 312), [*140*])
  cetz.draw.content(P(58, 190), angle: 90deg, text(size: fig-font-size)[*Current in units of*])
  cetz.draw.content(P(88, 190), angle: 90deg, text(size: fig-font-size)[*$10^(-3)$ amperes*])
  lab(P(335, 353), [*Potential difference in volts*])
})

// 29-12：二极管中电子从灯丝到板极（p.538 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-12() = fig-canvas(60, 94, width: 42%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 160) / 5, (480 - y) / 5)
  let thk = (paint: fig-ink, thickness: 3pt)
  // 带圈螺旋导线：沿 (a→b) 前进，横向摆幅 A、纵向圈高 B（像素单位）
  let loops(a, b, turns, A, B) = {
    let n = turns * 24
    let pts = ()
    for i in range(n + 1) {
      let t = i / n
      let ph = t * turns * 360deg
      let amp = A * (1 - 0.35 * t)
      pts.push(P(a.at(0) + (b.at(0) - a.at(0)) * t + amp * calc.sin(ph),
                 a.at(1) + (b.at(1) - a.at(1)) * t + B * (1 - calc.cos(ph))))
    }
    cetz.draw.line(..pts, stroke: fig-stroke)
  }
  // 玻璃泡
  cetz.draw.circle(P(320, 130), radius: 20, stroke: fig-stroke)
  // 灯丝：发夹形，引线伸出泡外，下引线端有圆点
  cetz.draw.line(P(178, 122), P(245, 122), stroke: fig-stroke)
  cetz.draw.line(P(178, 147), P(245, 147), stroke: fig-stroke)
  cetz.draw.bezier(P(245, 122), P(245, 147), P(290, 124), P(290, 145), stroke: fig-stroke)
  cetz.draw.circle(P(200, 147), radius: 0.7, fill: fig-ink, stroke: none)
  // 电子（虚线束）
  for (y, x1) in ((115, 345), (123, 352), (131, 355), (139, 352), (147, 345)) {
    cetz.draw.line(P(288, y), P(x1, y), stroke: (paint: fig-ink, thickness: 1pt, dash: (array: (4pt, 3pt), phase: 0pt)))
  }
  // 板极：粗弧
  cetz.draw.bezier(P(362, 76), P(362, 190), P(380, 110), P(380, 156), stroke: thk)
  cetz.draw.line(P(372, 133), P(432, 133), stroke: fig-stroke)
  // 螺旋导线
  loops((205, 147), (268, 345), 5, 24, 13)
  loops((432, 133), (380, 345), 5, 26, 13)
  // 接线柱、短线、电池
  cetz.draw.circle(P(270, 358), radius: 0.8, stroke: fig-stroke)
  cetz.draw.circle(P(376, 358), radius: 0.8, stroke: fig-stroke)
  cetz.draw.line(P(280, 355), P(366, 355), stroke: fig-stroke)
  lab(P(255, 340), [$-$]); lab(P(392, 332), [$+$])
  cetz.draw.rect(P(243, 376), P(390, 463), stroke: fig-stroke)
  cetz.draw.line(P(243, 376), P(262, 366), P(408, 366), P(408, 446), P(390, 463), stroke: fig-stroke)
  cetz.draw.line(P(390, 376), P(408, 366), stroke: fig-stroke)
})

// 29-13：两个电路元件的 I-V 曲线（上下两幅，p.539 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-13() = fig-canvas(100, 160, width: 45%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 60) / 5, (830 - y) / 5)
  let thk = (paint: fig-ink, thickness: 2.4pt)
  let dd = (paint: fig-ink, dash: "dashed")
  // 上图：circuit element no. 1
  lab(P(270, 45), [circuit element no. 1])
  lab(P(65, 80), [*$I$*]); lab(P(518, 298), [*$V$*])
  cetz.draw.line(P(85, 72), P(85, 272), stroke: fig-thin-stroke)
  cetz.draw.line(P(85, 272), P(565, 272), stroke: fig-thin-stroke)
  for k in range(1, 9) { cetz.draw.line(P(85 + 56.5 * k, 272), P(85 + 56.5 * k, 260), stroke: fig-thin-stroke) }
  for y in (105, 161, 217) { cetz.draw.line(P(85, y), P(97, y), stroke: fig-thin-stroke) }
  cetz.draw.catmull(P(85, 272), P(130, 266), P(175, 240), P(225, 198), P(270, 163), P(330, 134), P(400, 118), P(480, 107), stroke: thk, tension: 0.5)
  cetz.draw.line(P(85, 162), P(270, 162), stroke: dd)
  cetz.draw.line(P(270, 162), P(270, 272), stroke: dd)
  // 下图：circuit element no. 2
  lab(P(400, 573), [circuit element no. 2])
  lab(P(65, 443), [*$I$*]); lab(P(518, 752), [*$V$*])
  cetz.draw.line(P(85, 440), P(85, 730), stroke: fig-thin-stroke)
  cetz.draw.line(P(85, 730), P(565, 730), stroke: fig-thin-stroke)
  for k in range(1, 9) { cetz.draw.line(P(85 + 56.5 * k, 730), P(85 + 56.5 * k, 718), stroke: fig-thin-stroke) }
  for y in (502, 559, 616, 673) { cetz.draw.line(P(85, y), P(97, y), stroke: fig-thin-stroke) }
  cetz.draw.catmull(P(85, 730), P(175, 620), P(270, 515), P(343, 445), stroke: thk, tension: 0.5)
  cetz.draw.line(P(85, 620), P(175, 620), stroke: dd)
  cetz.draw.line(P(175, 620), P(175, 730), stroke: dd)
})

// 29-14：两元件并联（p.539 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-14() = fig-canvas(104, 76, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 60) / 5, (380 - y) / 5)
  let ln(..pts) = cetz.draw.line(..pts, stroke: fig-stroke)
  ln(P(68, 203), P(140, 203))
  ln(P(140, 105), P(218, 105)); ln(P(140, 105), P(140, 300)); ln(P(140, 300), P(218, 300))
  ln(P(428, 105), P(505, 105)); ln(P(505, 105), P(505, 300)); ln(P(428, 300), P(505, 300))
  ln(P(505, 203), P(580, 203))
  cetz.draw.rect(P(222, 48), P(425, 160), stroke: fig-stroke)
  cetz.draw.rect(P(222, 243), P(425, 357), stroke: fig-stroke)
  for p in ((140, 203), (505, 203), (220, 105), (426, 105), (220, 300), (426, 300)) {
    cetz.draw.circle(P(..p), radius: 0.55, fill: fig-ink, stroke: none)
  }
  cetz.draw.content(P(254, 103), anchor: "west", text(size: fig-font-size)[circuit \ element no. 1])
  cetz.draw.content(P(254, 298), anchor: "west", text(size: fig-font-size)[circuit \ element no. 2])
  lab(P(120, 183), [*$A$*]); lab(P(527, 183), [*$B$*])
})

// 29-15：并联等效元件 I-V（实线+长虚线+点线，p.539 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-15() = fig-canvas(100, 94, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 60) / 5, (480 - y) / 5)
  let thk = (paint: fig-ink, thickness: 2.2pt)
  lab(P(78, 55), [*$I$*]); lab(P(530, 458), [*$V$*])
  cetz.draw.line(P(103, 32), P(103, 438), stroke: fig-thin-stroke)
  cetz.draw.line(P(103, 438), P(580, 438), stroke: fig-thin-stroke)
  for y in (90, 148, 205, 265, 322, 380) { cetz.draw.line(P(103, y), P(115, y), stroke: fig-thin-stroke) }
  for x in (158, 215, 272, 330, 390, 448, 508, 565) { cetz.draw.line(P(x, 438), P(x, 426), stroke: fig-thin-stroke) }
  cetz.draw.catmull(P(103, 436), P(150, 372), P(200, 285), P(250, 190), P(290, 112), P(330, 35), stroke: thk, tension: 0.5)
  cetz.draw.catmull(P(103, 436), P(180, 350), P(260, 262), P(350, 162), stroke: (paint: fig-ink, thickness: 2.2pt, dash: (array: (6pt, 3pt), phase: 0pt)), tension: 0.5)
  cetz.draw.catmull(P(103, 436), P(140, 432), P(190, 415), P(240, 370), P(290, 312), P(340, 290), P(420, 275), P(497, 268), stroke: (paint: fig-ink, thickness: 2.2pt, dash: (array: (2pt, 2pt), phase: 0pt)), tension: 0.5)
})

// 29-16：串联等效元件 I-V（长虚线最陡+点线+实线，p.540 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-16() = fig-canvas(100, 78, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 50) / 5, (400 - y) / 5)
  let thk = (paint: fig-ink, thickness: 2.2pt)
  lab(P(60, 45), [*$I$*]); lab(P(518, 355), [*$V$*])
  cetz.draw.line(P(80, 40), P(80, 330), stroke: fig-thin-stroke)
  cetz.draw.line(P(80, 330), P(565, 330), stroke: fig-thin-stroke)
  for y in (102, 160, 218, 272) { cetz.draw.line(P(80, y), P(92, y), stroke: fig-thin-stroke) }
  for x in (190, 250, 310, 370, 428, 485, 543) { cetz.draw.line(P(x, 330), P(x, 318), stroke: fig-thin-stroke) }
  cetz.draw.catmull(P(80, 330), P(210, 180), P(340, 47), stroke: (paint: fig-ink, thickness: 2.2pt, dash: (array: (6pt, 3pt), phase: 0pt)), tension: 0.5)
  cetz.draw.catmull(P(80, 330), P(140, 300), P(200, 268), P(250, 222), P(300, 190), P(350, 175), P(420, 166), P(480, 163), stroke: (paint: fig-ink, thickness: 2.2pt, dash: (array: (2.5pt, 1.5pt), phase: 0pt)), tension: 0.5)
  cetz.draw.catmull(P(80, 330), P(150, 320), P(250, 285), P(350, 235), P(450, 195), P(545, 170), stroke: thk, tension: 0.5)
})

// 29-17：三幅导线回路（习题6，p.541 页底）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-17() = fig-canvas(141, 49, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, (490 - y) / 10)
  let ln(..pts) = cetz.draw.line(..pts, stroke: fig-stroke)
  cetz.draw.rect(P(5, 5), P(1405, 480), stroke: fig-thin-stroke, fill: none)
  // 一幅回路：ox 为左边竖线横坐标，top 为 true 时上边是普通导线
  let battery-part(ox, xl, xr) = {
    // xl,xr：左右接线柱横坐标；电池方盒与端钮
    cetz.draw.rect(P(xl - 22, 305), P(xr + 22, 400), stroke: fig-stroke)
    cetz.draw.rect(P(xl - 5, 290), P(xl + 5, 305), stroke: fig-stroke)
    cetz.draw.rect(P(xr - 5, 290), P(xr + 5, 305), stroke: fig-stroke)
    lab(P(xl - 17, 283), [*$+$*]); lab(P(xr + 24, 283), [*$-$*])
  }
  // (1)
  ln(P(50, 122), P(437, 122), P(437, 267), P(298, 267), P(298, 290))
  ln(P(50, 122), P(50, 267), P(187, 267), P(187, 290))
  battery-part(50, 187, 298)
  lab(P(63, 100), [*A*]); lab(P(430, 100), [*B*]); lab(P(228, 438), [(1)])
  // (2)：A–C 为并排双线（管形）
  cetz.draw.rect(P(513, 112), P(727, 130), stroke: fig-stroke)
  ln(P(727, 122), P(893, 122), P(893, 267), P(758, 267), P(758, 290))
  ln(P(513, 130), P(513, 267), P(650, 267), P(650, 290))
  battery-part(513, 650, 758)
  lab(P(522, 92), [*A*]); lab(P(722, 92), [*C*]); lab(P(890, 92), [*B*]); lab(P(690, 438), [(2)])
  // (3)：C 为两块竖直平行板
  ln(P(973, 122), P(1130, 122))
  ln(P(973, 122), P(973, 267), P(1112, 267), P(1112, 290))
  ln(P(1200, 122), P(1357, 122), P(1357, 267), P(1220, 267), P(1220, 290))
  cetz.draw.line(P(1132, 35), P(1132, 205), stroke: (paint: fig-ink, thickness: 3.2pt))
  cetz.draw.line(P(1200, 35), P(1200, 205), stroke: (paint: fig-ink, thickness: 3.2pt))
  battery-part(973, 1112, 1220)
  lab(P(983, 100), [*A*]); lab(P(1165, 55), [*C*]); lab(P(1347, 100), [*B*]); lab(P(1165, 438), [(3)])
})

// 29-18：平行板经开关接电池（习题7，p.541 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-18() = fig-canvas(130, 70, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 5, (355 - y) / 5)
  let ln(..pts) = cetz.draw.line(..pts, stroke: fig-stroke)
  let sw(x, y) = {
    cetz.draw.circle(P(x, y), radius: 0.9, fill: fig-ink, stroke: none)
    cetz.draw.circle(P(x + 43, y), radius: 0.9, fill: fig-ink, stroke: none)
    ln(P(x, y), P(x + 36, y - 13))
  }
  cetz.draw.rect(P(8, 10), P(640, 345), stroke: fig-thin-stroke, fill: none)
  // 平行板
  cetz.draw.line(P(30, 90), P(258, 90), stroke: (paint: fig-ink, thickness: 3pt))
  cetz.draw.line(P(30, 125), P(258, 125), stroke: (paint: fig-ink, thickness: 3pt))
  // 上支路：板 → 电阻 → 开关 → 右侧下行 → 电池 −
  ln(P(145, 90), P(145, 50), P(295, 50))
  let zz = ((295, 50), (303, 40), (311, 60), (319, 40), (327, 60), (335, 40), (343, 50), (352, 50))
  ln(..zz.map(q => P(..q)))
  ln(P(352, 50), P(392, 50))
  sw(392, 52)
  ln(P(435, 52), P(620, 52), P(620, 160), P(585, 160), P(585, 210))
  // 下支路：板 → 开关 → 电池 +
  ln(P(145, 125), P(145, 160), P(392, 160))
  sw(392, 160)
  ln(P(435, 160), P(487, 160), P(487, 210))
  // 电池
  cetz.draw.rect(P(470, 225), P(605, 315), stroke: fig-stroke)
  cetz.draw.rect(P(483, 210), P(491, 225), stroke: fig-stroke)
  cetz.draw.rect(P(581, 210), P(589, 225), stroke: fig-stroke)
  lab(P(465, 203), [*$+$*]); lab(P(603, 203), [*$-$*])
})

// 29-19：电子枪与偏转板（习题12，p.542 页顶）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-19() = fig-canvas(140, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x / 10, (580 - y) / 10)
  let ln(..pts) = cetz.draw.line(..pts, stroke: fig-stroke)
  let thk = (paint: fig-ink, thickness: 3.2pt)
  let dd = (paint: fig-ink, dash: (array: (6pt, 4pt), phase: 0pt))
  cetz.draw.rect(P(3, 3), P(1393, 575), stroke: fig-thin-stroke, fill: none)
  // 电子枪：左引线（−）带钩，右侧带孔的粗弧板（+）
  ln(P(181, 375), P(181, 205), P(190, 190), P(203, 194))
  cetz.draw.bezier(P(225, 100), P(258, 188), P(232, 140), P(250, 170), stroke: thk)
  cetz.draw.bezier(P(256, 222), P(230, 283), P(252, 245), P(240, 265), stroke: thk)
  ln(P(260, 375), P(260, 282), P(254, 262))
  lab(P(170, 372), [$-$]); lab(P(275, 372), [$+$])
  lab(P(150, 404), [*V*]); lab(P(232, 404), [*2500 volts*])
  // 偏转板与板间向上箭头
  cetz.draw.line(P(290, 168), P(565, 168), stroke: thk)
  cetz.draw.line(P(290, 220), P(565, 220), stroke: thk)
  for x in (300, 328, 358, 420, 452, 485, 516, 548) {
    cetz.draw.line(P(x, 214), P(x, 176), stroke: fig-stroke, mark: (end: ">", fill: fig-ink, scale: 0.6))
  }
  lab(P(430, 140), [*$l$ = 6 cm*])
  // 两条虚线轨迹
  cetz.draw.line(P(203, 194), P(1245, 191), stroke: dd)
  cetz.draw.line(P(565, 200), P(1245, 305), stroke: dd)
  lab(P(1055, 172), [*beam when E = 0*])
  cetz.draw.content(P(1035, 248), angle: -9deg, text(size: fig-font-size)[*beam deflected*])
  // 板端位移标注
  cetz.draw.line(P(562, 195), P(562, 214), stroke: fig-stroke, mark: (start: "|", end: "|", scale: 0.6))
  lab(P(718, 108), [*distance beam*]); lab(P(718, 146), [*pushed sideways*])
  cetz.draw.bezier(P(630, 170), P(572, 204), P(618, 195), P(595, 203), stroke: fig-thin-stroke)
  // E 标注及引线
  lab(P(555, 283), [*E = 1000 newtons/coulomb*])
  cetz.draw.bezier(P(408, 268), P(372, 208), P(388, 262), P(375, 235), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.6))
  // 右下矢量图
  cetz.draw.circle(P(748, 417), radius: 0.5, fill: fig-ink, stroke: none)
  cetz.draw.line(P(748, 417), P(962, 417), stroke: (paint: fig-ink, thickness: 2pt), mark: (end: ">", fill: fig-ink, scale: 0.6))
  cetz.draw.line(P(962, 417), P(962, 452), stroke: (paint: fig-ink, thickness: 2pt), mark: (end: ">", fill: fig-ink, scale: 0.6))
  cetz.draw.line(P(748, 417), P(1090, 468), stroke: dd)
  lab(P(858, 384), [*$arrow(v)$*]); lab(P(1003, 432), [*$arrow(v)_s$*])  // 旧作 v_x；下标按题 12(d) "sidewise velocity" 订正为 s，见 REVISIONS
})

// 29-20：量热器校准安培计装置（习题17，p.543 左栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）；立体图以轮廓线简化重绘。
#let fig-29-20() = image("/books/pssc-physics-2e/figures/fig29-20.png", width: 48%)  // 扫描裁图 p.543（点彩立体插图，改位图；见 REVISIONS 第十五节）

// 29-21：含马达电解池的串联电路（习题18，p.543 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）；立体图以轮廓线简化重绘。
#let fig-29-21() = image("/books/pssc-physics-2e/figures/fig29-21.png", width: 70%)  // 扫描裁图 p.543（点彩立体插图，改位图；见 REVISIONS 第十五节）

// 29-22a/b 共用坐标轴（p.544 右栏）：依据扫描 @200 dpi 裁图像素坐标，P 换算为 (x-8)/5, (440-y)/5。
#let fig-29-22-axes(xend) = {
  import "@preview/cetz:0.4.2" as cetz
  let P(x, y) = ((x - 8) / 5, (440 - y) / 5)
  cetz.draw.rect(P(8, 12), P(640, 430), stroke: fig-thin-stroke, fill: none)
  cetz.draw.line(P(160, 82), P(160, 320), stroke: fig-stroke)
  cetz.draw.line(P(160, 320), P(xend, 320), stroke: fig-stroke)
  for y in (88, 165, 243) { cetz.draw.line(P(160, y), P(170, y), stroke: fig-stroke) }
  for x in (217, 275, 335, 395, 455, 510) { cetz.draw.line(P(x, 320), P(x, 310), stroke: fig-stroke) }
  lab(P(140, 84), [*15*]); lab(P(140, 163), [*10*]); lab(P(144, 243), [*5*])
  lab(P(275, 340), [*200*]); lab(P(393, 340), [*400*]); lab(P(508, 340), [*600*])
  cetz.draw.content(P(82, 195), angle: 90deg, text(size: fig-font-size)[*Current in units of*])
  cetz.draw.content(P(112, 195), angle: 90deg, text(size: fig-font-size)[*$10^(-3)$ amperes*])
  cetz.draw.content(P(248, 372), anchor: "west", text(size: fig-font-size)[*Potential difference*])
  cetz.draw.content(P(248, 400), anchor: "west", text(size: fig-font-size)[*in volts*])
}

// 29-22a：金属电阻 I-V 直线（习题25，p.544 右栏）。
#let fig-29-22a() = fig-canvas(127, 86, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 8) / 5, (440 - y) / 5)
  fig-29-22-axes(525)
  cetz.draw.line(P(160, 320), P(408, 90), stroke: (paint: fig-ink, thickness: 2.4pt))
})

// 29-22b：二极管 I-V 饱和曲线（习题25，p.544 右栏）。
#let fig-29-22b() = fig-canvas(127, 86, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 8) / 5, (440 - y) / 5)
  fig-29-22-axes(545)
  cetz.draw.catmull(P(170, 318), P(210, 292), P(250, 258), P(290, 232), P(330, 218), P(380, 212), P(430, 210), P(540, 211), stroke: (paint: fig-ink, thickness: 2.4pt), tension: 0.5)
})

// 29-22c：电阻与二极管并联（习题25，p.544 右栏）。依据扫描 @200 dpi 裁图像素坐标（P 换算）。
#let fig-29-22c() = fig-canvas(127, 120, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = ((x - 8) / 5, (610 - y) / 5)
  let ln(..pts) = cetz.draw.line(..pts, stroke: fig-stroke)
  cetz.draw.rect(P(8, 8), P(640, 605), stroke: fig-thin-stroke, fill: none)
  // 电池：立体方盒
  cetz.draw.rect(P(242, 100), P(362, 212), stroke: fig-stroke, fill: none)
  cetz.draw.line(P(362, 100), P(392, 105), P(392, 195), P(362, 212), stroke: fig-stroke)
  cetz.draw.line(P(372, 102), P(372, 205), stroke: fig-stroke)
  cetz.draw.line(P(382, 104), P(382, 200), stroke: fig-stroke)
  cetz.draw.circle(P(280, 100), radius: 0.9, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(360, 105), radius: 0.9, fill: fig-ink, stroke: none)
  lab(P(258, 80), [*$-$*]); lab(P(383, 90), [*$+$*])
  // 导线
  cetz.draw.bezier(P(280, 100), P(262, 68), P(278, 78), P(272, 68), stroke: fig-stroke)
  ln(P(262, 68), P(90, 68), P(90, 415), P(158, 415))
  cetz.draw.bezier(P(360, 105), P(375, 68), P(362, 80), P(366, 68), stroke: fig-stroke)
  ln(P(375, 68), P(565, 68), P(565, 340), P(475, 340), P(475, 370), P(320, 370), P(320, 415))
  cetz.draw.circle(P(565, 248), radius: 1.0, fill: fig-ink, stroke: none)
  lab(P(592, 253), [*A*])
  cetz.draw.circle(P(475, 342), radius: 0.9, fill: fig-ink, stroke: none)
  // 左侧粗竖线（并联公共点）
  cetz.draw.line(P(158, 312), P(158, 522), stroke: (paint: fig-ink, thickness: 2.6pt))
  // 电阻支路
  ln(P(158, 312), P(235, 312))
  zigzag((235 - 8) / 5, (400 - 8) / 5, (610 - 312) / 5, amp: 1.5, teeth: 12)
  ln(P(400, 312), P(475, 312), P(475, 342))
  lab(P(315, 277), [*resistor*])
  // 二极管支路
  cetz.draw.circle(P(320, 450), radius: 11, stroke: fig-stroke)
  cetz.draw.bezier(P(282, 440), P(358, 440), P(290, 410), P(350, 410), stroke: (paint: fig-ink, thickness: 2.6pt))
  cetz.draw.line(P(320, 413), P(320, 425), stroke: fig-stroke)
  ln(P(305, 570), P(305, 460)); ln(P(332, 570), P(332, 460))
  cetz.draw.bezier(P(305, 460), P(332, 460), P(308, 442), P(329, 442), stroke: fig-stroke)
  ln(P(158, 522), P(310, 522))
  cetz.draw.circle(P(310, 522), radius: 0.9, fill: fig-ink, stroke: none)
  lab(P(452, 490), [*diode*])
  cetz.draw.line(P(418, 489), P(376, 478), stroke: fig-stroke, mark: (end: ">", fill: fig-ink, scale: 0.5))
})
