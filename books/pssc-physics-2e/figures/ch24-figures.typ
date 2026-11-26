// Ch.24 (Potential Energy) CeTZ 线条图 —— 扫描页 p.423–p.442。
// 势能/力曲线、坐标图、装置示意图矢量重绘；图中文字数字一律真文字。
// 照片 24-13 / 24-15 另存 fig24-*.png 灰度位图，由主会话裁剪。
// 共用样式常量来自 common/series.typ。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz
#let trotate = rotate
#let shade = rgb("#E8E8E8")
#let shade-dk = rgb("#c9c9c9")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 坐标轴（原点 x0,y0；顶端 x1,y1）
#let axes(x0, y0, x1, y1) = {
  cetz.draw.line((x0, y0), (x0, y1), stroke: fig-thin-stroke, mark: (end: ">"))
  cetz.draw.line((x0, y0), (x1, y0), stroke: fig-thin-stroke, mark: (end: ">"))
}

// 力—分离曲线（24-9 用）：参数 (x0, ybase, w, h) 为扫描像素坐标（y 取像素行），
// 返回自左上起点到右下终点的点列；控制点取自扫描并做 Catmull-Rom 平滑（与 ch23 相同形状）。
#let force-curve(x0, ybase, w, h, per: 8) = {
  let ctl = ((0, 1), (0.07, 0.957), (0.135, 0.826), (0.207, 0.696), (0.28, 0.594), (0.404, 0.522), (0.61, 0.397), (0.838, 0.261), (0.92, 0.217), (0.973, 0.145), (1, 0.01))
  let n = ctl.len()
  let at(i) = ctl.at(calc.min(calc.max(i, 0), n - 1))
  let pts = ()
  for i in range(0, n - 1) {
    let p0 = at(i - 1)
    let p1 = at(i)
    let p2 = at(i + 1)
    let p3 = at(i + 2)
    for k in range(0, per) {
      let t = k / per
      let t2 = t * t
      let t3 = t2 * t
      let f(a, b, c, d) = 0.5 * ((2 * b) + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      pts = pts + ((x0 + w * f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), ybase - h * f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))),)
    }
  }
  pts + ((x0 + w * ctl.last().at(0), ybase - h * ctl.last().at(1)),)
}

// ---------------------------------------------------------------------------
// Fig. 24-1 (p.423) 质量块 m 与弹簧 bumper 碰撞全过程：7 幅小图 + 左侧原书说明。
// ---------------------------------------------------------------------------
#let fig-24-1() = fig-canvas(1340, 1390, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 右侧七幅小图的坐标取自扫描 p.423 的 200 dpi 裁图像素（A：页 y 起 170；B：页 y 起 800；x 均自页 x=640 起）。
  // A(x, y) / B(x, y) 换算为画布坐标（画布 x 自页 x=200 起，y 自页 y=1560 向上）。
  let A(x, y) = (x + 440, 1390 - y)
  let B(x, y) = (x + 440, 760 - y)
  let sz = 0.8 * fig-font-size
  let lab(p, body) = cetz.draw.content(p, text(size: sz)[#body])
  let thick = (paint: fig-ink, thickness: 1.2pt)
  let arr = (paint: fig-ink, thickness: 1.6pt)

  // 一幅小图：H 换算函数；fl 地面线行；块 (bl, br, bt)；弹簧自由端 sx、峰数 n；墙顶 wt
  let scene(H, fl, bl, br, bt, sx, n, wt) = {
    // 地面灰带与墙体
    rect(H(30, fl), H(880, fl + 25), fill: shade-dk, stroke: none)
    rect(H(742, fl), H(880, wt), fill: shade-dk, stroke: none)
    line(H(28, fl), H(742, fl), H(742, wt), H(880, wt), stroke: thick)
    // 弹簧折线
    let pts = ()
    for i in range(0, 2 * n + 1) {
      let x = sx + (738 - sx) * i / (2 * n)
      pts = pts + (H(x, if calc.rem(i, 2) == 0 { fl - 17 } else { fl - 82 }),)
    }
    line(..pts, stroke: fig-stroke)
    // 斜线填充的方块
    rect(H(bl, fl), H(br, bt), fill: white, stroke: thick)
    let w = br - bl
    for k in (0.3, 0.75, 1.2, 1.65) {
      let x0 = bl + (k - 0.35) * w * 0.9
      let xa = calc.max(bl, x0)
      let ya = fl - (xa - x0)
      let xb = calc.min(br, x0 + (fl - bt))
      let yb = fl - (xb - x0)
      if xb > xa { line(H(xa, ya), H(xb, yb), stroke: fig-thin-stroke) }
    }
    lab(H((bl + br) / 2 - 4, (fl + bt) / 2 + 2), [$m$])
  }
  let x0mark(H, x, fl) = {
    line(H(x, fl), H(x, fl + 28), stroke: fig-thin-stroke)
    lab(H(x + 12, fl + 40), [$x = 0$])
  }
  let note(yc, body) = cetz.draw.content((10, yc), anchor: "west", text(size: sz)[#body])

  // (1)
  scene(A, 143, 100, 210, 38, 385, 7, 42)
  line(A(135, 20), A(228, 20), stroke: arr, mark: (end: ">", fill: fig-ink, scale: 0.6))
  lab(A(246, 25), [$v_0$])
  x0mark(A, 385, 143)
  note(1338, [A mass $m$ is approaching a spring \ bumper with speed $v_0$.])
  // (2)
  scene(A, 330, 275, 382, 225, 385, 7, 230)
  line(A(310, 211), A(408, 211), stroke: arr, mark: (end: ">", fill: fig-ink, scale: 0.6))
  lab(A(430, 215), [$v_0$])
  x0mark(A, 383, 330)
  note(1194, [It hits the spring and starts to \ compress it.])
  // (3)
  scene(A, 530, 455, 565, 424, 568, 9, 430)
  line(A(560, 410), A(600, 410), stroke: arr, mark: (end: ">", fill: fig-ink, scale: 0.6))
  lab(A(612, 410), [$v$])
  for xx in (383, 565, 745) {
    line(A(xx, 535), A(xx, 575), stroke: fig-thin-stroke)
  }
  line(A(383, 565), A(450, 565), stroke: fig-thin-stroke, mark: (start: ">"))
  line(A(500, 565), A(565, 565), stroke: fig-thin-stroke, mark: (end: ">"))
  line(A(567, 565), A(625, 565), stroke: fig-thin-stroke, mark: (start: ">"))
  line(A(680, 565), A(745, 565), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(A(475, 565), [$x$])
  lab(A(652, 565), [$s$])
  note(982, [When the spring is compressed a \ distance $x$ to separation $s$, the \ speed of the mass has decreased \ to $v$. The mass has lost kinetic \ energy, which has been stored as \ potential energy by the \ compressed spring.])
  // (4)
  scene(B, 93, 520, 625, -12, 628, 11, -10)
  lab(A(570, 603), [$v = 0$])
  note(734, [At maximum compression, the \ mass has come to rest. All its \ kinetic energy has disappeared.])
  // (5)
  scene(B, 287, 375, 482, 182, 485, 8, 186)
  line(B(430, 170), B(305, 170), stroke: arr, mark: (end: ">", fill: fig-ink, scale: 0.6))
  lab(B(345, 150), [$v$])
  note(536, [As the spring is still shoving, the \ mass gains speed and kinetic \ energy.])
  // (6)
  scene(B, 483, 275, 382, 380, 385, 7, 385)
  line(B(380, 367), B(295, 367), stroke: arr, mark: (end: ">", fill: fig-ink, scale: 0.6))
  lab(B(278, 352), [$v_0$])
  x0mark(B, 383, 483)
  note(328, [The mass has returned to the \ place where it first hit the spring. \ It now has its original speed $v_0$, \ and its original kinetic energy. \ The interaction is completed.])
  // (7)
  scene(B, 680, 98, 205, 574, 385, 7, 577)
  line(B(225, 560), B(135, 560), stroke: arr, mark: (end: ">", fill: fig-ink, scale: 0.6))
  lab(B(112, 545), [$v_0$])
  x0mark(B, 378, 680)
  note(116, [The mass continues to move away \ with speed $v_0$, and its original \ kinetic energy.])
})

// ---------------------------------------------------------------------------
// Fig. 24-2 (p.424) 弹簧恢复力 F 对压缩量的曲线。
// ---------------------------------------------------------------------------
#let fig-24-2() = fig-canvas(660, 680, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 680 - 像素行）
  let P(x, py) = (x, 680 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(15, 15), P(650, 630), fill: shade, stroke: none)
  line(P(120, 55), P(120, 495), stroke: wl)
  line(P(120, 495), P(600, 495), stroke: wl)
  lab(P(120, 522), [0])
  lab(P(355, 548), [Compression])
  lab(P(90, 265), trotate(-90deg)[Force])

  // 先近似直线、末端急弯向上的力-压缩曲线
  line(P(120, 495), P(355, 180), stroke: 1.6pt + fig-ink)
  catmull(P(355, 180), P(370, 160), P(388, 125), P(400, 90), P(405, 50), stroke: 1.6pt + fig-ink, tension: 0.5)
})

// ---------------------------------------------------------------------------
// Fig. 24-3 (p.424) 曲线下的面积 = 压缩弹簧所做的功。
// ---------------------------------------------------------------------------
#let fig-24-3() = fig-canvas(660, 660, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 660 - 像素行）
  let P(x, py) = (x, 660 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(15, 12), P(650, 635), fill: shade, stroke: none)
  line(P(108, 62), P(108, 502), stroke: wl)
  line(P(108, 502), P(580, 502), stroke: wl)
  lab(P(110, 525), [0])
  lab(P(298, 527), [$x$])
  lab(P(362, 583), [Compression])
  lab(P(80, 260), trotate(-90deg)[Force])

  // 曲线下 0 到 x 的面积
  line(P(110, 497), P(298, 497), P(298, 255), close: true, fill: shade-dk, stroke: none)
  line(P(298, 255), P(298, 497), stroke: fig-stroke)
  line(P(110, 497), P(298, 255), stroke: 1.6pt + fig-ink)
  catmull(P(298, 255), P(340, 195), P(370, 130), P(385, 85), P(390, 65), stroke: 1.6pt + fig-ink, tension: 0.5)
})

// ---------------------------------------------------------------------------
// Fig. 24-4 (p.425) 势能 U 对压缩量的曲线。
// ---------------------------------------------------------------------------
#let fig-24-4() = fig-canvas(720, 640, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 640 - 像素行）
  let P(x, py) = (x, 640 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(35, 10), P(695, 620), fill: shade, stroke: none)
  line(P(135, 45), P(135, 548), stroke: wl)
  line(P(135, 548), P(620, 548), stroke: wl)
  lab(P(130, 566), [0])
  lab(P(400, 575), [Compression])
  lab(P(113, 290), trotate(-90deg)[Potential energy])

  catmull(P(135, 545), P(200, 535), P(260, 515), P(320, 475), P(380, 405), P(430, 320), P(465, 230), P(485, 130), P(492, 50), stroke: 1.6pt + fig-ink, tension: 0.5)
})

// ---------------------------------------------------------------------------
// Fig. 24-5 (p.425) F = kx 直线与三角形面积 1/2 k x^2。
// ---------------------------------------------------------------------------
#let fig-24-5() = fig-canvas(720, 560, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 560 - 像素行）
  let P(x, py) = (x, 560 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(40, 15), P(690, 540), fill: shade, stroke: none)
  line(P(152, 60), P(152, 450), stroke: wl)
  line(P(152, 450), P(600, 450), stroke: wl)
  lab(P(500, 475), [Compression])
  lab(P(130, 320), trotate(-90deg)[Force])

  // 阴影三角形与 F = kx 直线
  line(P(155, 450), P(325, 450), P(325, 185), close: true, fill: shade-dk, stroke: none)
  line(P(325, 185), P(325, 450), stroke: fig-stroke)
  line(P(155, 450), P(402, 62), stroke: 1.6pt + fig-ink)

  // F 水平线与标注
  line(P(153, 185), P(390, 185), stroke: fig-stroke)
  lab(P(130, 185), [$F$])

  // 竖向双箭头 F = kx
  line(P(363, 187), P(363, 270), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(363, 372), P(363, 448), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(363, 320), trotate(-90deg)[$F = k x$])

  // x 尺寸线
  line(P(155, 460), P(155, 487), stroke: fig-thin-stroke)
  line(P(325, 460), P(325, 487), stroke: fig-thin-stroke)
  line(P(155, 473), P(212, 473), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(265, 473), P(325, 473), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(238, 473), [$x$])
})

// ---------------------------------------------------------------------------
// Fig. 24-6 (p.426) 弹簧势能 U 与动能 1/2mv² 之和恒为 E。
// ---------------------------------------------------------------------------
#let fig-24-6() = fig-canvas(660, 540, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 540 - 像素行）
  let P(x, py) = (x, 540 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(10, 10), P(650, 520), fill: shade, stroke: none)
  line(P(343, 35), P(343, 410), stroke: wl)
  line(P(35, 410), P(600, 410), stroke: wl)

  // U（实线，两端延伸到 E 线以上）
  catmull(P(35, 115), P(80, 192), P(160, 300), P(250, 375), P(343, 410), P(430, 380), P(510, 300), P(572, 192), P(615, 85), stroke: 1.6pt + fig-ink, tension: 0.5)
  // ½mv²（虚线）
  catmull(P(78, 408), P(160, 300), P(250, 218), P(343, 192), P(430, 224), P(510, 308), P(570, 408), stroke: (paint: fig-ink, thickness: fig-stroke, dash: (4pt, 3pt)), tension: 0.5)
  // E 水平虚线
  line(P(78, 192), P(575, 192), stroke: (paint: fig-ink, thickness: fig-stroke, dash: (8pt, 4pt)))

  lab(P(190, 172), [$E = frac(1, 2) m v^2 + U$])
  lab(P(392, 172), [$m v_0^2 \/ 2$])
  lab(P(260, 258), [$frac(1, 2) m v^2$])
  lab(P(452, 350), [$U$])
  lab(P(325, 98), trotate(-90deg)[Energy])
  lab(P(88, 430), [$x_2$])
  lab(P(573, 430), [$x_1$])
  lab(P(343, 435), [0])
  lab(P(208, 448), [Expansion])
  lab(P(448, 448), [Compression])
})

// ---------------------------------------------------------------------------
// Fig. 24-7 (p.427) 两质量相互作用 + 轻笼序列。
// ---------------------------------------------------------------------------
#let fig-24-7() = fig-canvas(1420, 760, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 760 - 像素行）
  let P(x, py) = (x, 760 - py)
  let sz = 0.85 * fig-font-size
  let lab(p, body) = cetz.draw.content(p, text(size: sz)[#body])
  let lab-w(p, body) = cetz.draw.content(p, anchor: "west", text(size: sz)[#body])
  let thick = (paint: fig-ink, thickness: 1.6pt)

  rect(P(0, 0), P(1420, 760), fill: shade, stroke: none)

  // 质量 A：斜纹圆；质量 B：实心小点
  let ma(x, py, r: 13) = {
    circle(P(x, py), radius: r, fill: shade, stroke: fig-stroke)
    for c in (-0.55, 0, 0.55) {
      let h = c * r
      let hc = calc.sqrt(r * r - h * h)
      let ox = -h / calc.sqrt(2)
      let oy = h / calc.sqrt(2)
      line(P(x + ox - hc / calc.sqrt(2), py - (oy - hc / calc.sqrt(2))), P(x + ox + hc / calc.sqrt(2), py - (oy + hc / calc.sqrt(2))), stroke: fig-thin-stroke)
    }
  }
  let mb(x, py) = circle(P(x, py), radius: 6, fill: fig-ink, stroke: none)
  let arr(x1, x2, py) = line(P(x1, py), P(x2, py), stroke: thick, mark: (end: ">", fill: fig-ink, scale: 0.6))
  // 笼：顶线（带小凸起）+ 两侧短竖线；顶线向右延伸为速度箭头
  let cage(x1, x2, xa, py, drop, bx) = {
    line(P(x1, py + drop), P(x1, py), P(bx, py), P(bx + 8, py - 9), P(bx + 30, py - 9), P(bx + 38, py), P(xa, py), stroke: thick, mark: (end: ">", fill: fig-ink, scale: 0.6))
    line(P(x2, py), P(x2, py + drop), stroke: fig-stroke)
  }

  // 阶段 1：interaction starts
  lab(P(135, 112), [$m_A$])
  lab(P(403, 112), [$m_B$])
  ma(145, 142)
  arr(158, 230, 142)
  mb(401, 142)
  ma(209, 207)
  arr(222, 295, 207)
  mb(401, 207)
  line(P(208, 168), P(208, 190), stroke: fig-thin-stroke)
  line(P(401, 168), P(401, 190), stroke: fig-thin-stroke)
  line(P(208, 180), P(315, 180), stroke: fig-thin-stroke, mark: (start: ">"))
  line(P(348, 180), P(401, 180), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(331, 180), [$d$])
  lab-w(P(465, 208), [interaction starts])

  // 阶段 2：minimum separation — equal velocities
  ma(322, 283)
  arr(335, 385, 283)
  mb(438, 285)
  arr(445, 470, 285)
  lab-w(P(622, 331), [minimum separation — equal velocities])

  // 阶段 3：cage put on
  cage(408, 512, 553, 337, 35, 443)
  ma(420, 355)
  mb(508, 355)
  lab-w(P(622, 362), [cage put on])

  // 阶段 4：cage removed
  cage(776, 879, 913, 568, 32, 805)
  ma(790, 586)
  mb(874, 583)
  lab-w(P(1014, 580), [cage removed])

  // 阶段 5、6：分开
  ma(880, 663, r: 12)
  arr(893, 920, 663)
  mb(978, 663)
  arr(985, 1030, 663)
  ma(957, 740, r: 12)
  arr(970, 995, 740)
  mb(1118, 740)
  arr(1125, 1185, 740)
})

// ---------------------------------------------------------------------------
// Fig. 24-8 (p.428) 货车相撞 / 原子间小弹簧 / 力场三种模型。
// ---------------------------------------------------------------------------
// 原图为手绘货车与原子-弹簧/点阵插画（细节密集），按规则改用扫描裁剪的灰度位图：p.428。
#let fig-24-8() = image("/books/pssc-physics-2e/figures/fig24-8.png", width: 100%)

// ---------------------------------------------------------------------------
// Fig. 24-9 (p.429) 力-分离曲线下的阴影 = 相距 s 时的势能。
// ---------------------------------------------------------------------------
#let fig-24-9() = fig-canvas(635, 560, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 560 - 像素行）
  let P(x, py) = (x, 560 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(0, 10), P(635, 555), fill: shade, stroke: none)
  line(P(90, 50), P(90, 440), stroke: wl)
  line(P(90, 440), P(600, 440), stroke: wl)
  lab(P(62, 240), trotate(-90deg)[Force])
  lab(P(335, 497), [Separation])

  let crv = force-curve(120, 437, 468, 350)
  let xs = 358
  let under = ()
  for p in crv {
    if p.at(0) >= xs { under = under + (p,) }
  }
  let ys = under.first().at(1)
  line(P(xs, ys), ..under.map(q => P(q.at(0), q.at(1))), P(588, 437), P(xs, 437), close: true, fill: shade-dk, stroke: none)
  line(..crv.map(q => P(q.at(0), q.at(1))), stroke: 1.6pt + fig-ink)
  line(P(xs, ys), P(xs, 440), stroke: fig-stroke)
  lab(P(xs, 462), [$s$])
})

// ---------------------------------------------------------------------------
// Fig. 24-10 (p.429) 两体 A、B 的弹性相互作用矢量图。
// ---------------------------------------------------------------------------
#let fig-24-10() = fig-canvas(700, 770, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 770 - 像素行）
  let P(x, py) = (x, 770 - py)
  let thick = (paint: fig-ink, thickness: 1.6pt)
  let wl = (paint: white, thickness: 0.8pt)
  let bold(a, b) = line(P(..a), P(..b), stroke: thick, mark: (end: ">", fill: fig-ink, scale: 0.6))
  let dbl = (start: ">", end: ">", scale: 0.6)

  rect(P(45, 10), P(690, 745), fill: shade, stroke: none)

  // 背景白箭头（物体的运动路径）
  line(P(160, 213), P(230, 204), stroke: wl, mark: (end: ">", scale: 0.5))
  line(P(570, 108), P(640, 76), stroke: wl, mark: (end: ">", scale: 0.5))
  line(P(95, 455), P(150, 505), stroke: wl, mark: (end: ">", scale: 0.5))

  // A、B（实线圆）与末位置 A'、B'（虚线圆）
  circle(P(395, 170), radius: 17, stroke: fig-stroke, fill: shade)
  lab(P(395, 170), [$A$])
  circle(P(535, 127), radius: 17, stroke: dashy, fill: shade)
  lab(P(535, 127), [$A$])
  circle(P(205, 563), radius: 17, stroke: fig-stroke, fill: shade)
  lab(P(205, 563), [$B$])
  circle(P(280, 645), radius: 17, stroke: dashy, fill: shade)
  lab(P(280, 645), [$B$])

  // A：F_{B-A}、v_AΔt、Δs_A（白色虚线直角三角形）
  bold((410, 138), (450, 48))
  lab(P(388, 55), [$arrow(F)_(B - A)$])
  bold((410, 200), (547, 155))
  lab(P(452, 152), [$arrow(v)_A Delta t$])
  line(P(410, 200), P(497, 243), P(548, 158), stroke: (paint: white, thickness: 0.8pt, dash: "dashed"))
  line(P(487, 241), P(490, 231), P(500, 233), stroke: (paint: white, thickness: 0.8pt))
  lab(P(560, 210), [$arrow(Delta s)_A$])

  // B：F_{A-B}、v_BΔt、Δs_B
  bold((188, 592), (150, 676))
  lab(P(140, 612), [$arrow(F)_(A - B)$])
  bold((230, 545), (303, 620))
  lab(P(240, 602), [$arrow(v)_B Delta t$])
  lab(P(352, 612), [$arrow(Delta s)_B$])

  // 分离 s：端线与双箭头
  line(P(323, 142), P(365, 160), stroke: fig-thin-stroke)
  line(P(145, 536), P(187, 552), stroke: fig-thin-stroke)
  line(P(352, 158), P(268, 305), stroke: fig-thin-stroke, mark: (start: ">", scale: 0.6))
  line(P(262, 345), P(162, 533), stroke: fig-thin-stroke, mark: (end: ">", scale: 0.6))
  lab(P(265, 325), [$s$])

  // s + Δs_A + Δs_B
  line(P(565, 142), P(627, 170), stroke: fig-thin-stroke)
  line(P(322, 672), P(360, 690), stroke: fig-thin-stroke)
  line(P(617, 168), P(525, 360), stroke: fig-thin-stroke, mark: (start: ">", scale: 0.6))
  line(P(475, 455), P(358, 680), stroke: fig-thin-stroke, mark: (end: ">", scale: 0.6))
  lab(P(500, 420), [$s + Delta s_A + Delta s_B$])
})

// ---------------------------------------------------------------------------
// Fig. 24-11 (p.431) 楼房斜视图：零势能面可任意选择。
// ---------------------------------------------------------------------------
// 原图为带透视的手绘楼房斜视图（细节密集），按规则改用扫描裁剪的灰度位图：p.431。
#let fig-24-11() = image("/books/pssc-physics-2e/figures/fig24-11.png", width: 27%)

// ---------------------------------------------------------------------------
// Fig. 24-12 (p.432) 重力场中势能、动能与总能量对高度的图。
// ---------------------------------------------------------------------------
#let fig-24-12() = fig-canvas(750, 480, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 480 - 像素行）
  let P(x, py) = (x, 480 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(80, 5), P(705, 468), fill: shade, stroke: none)
  line(P(160, 40), P(160, 352), stroke: wl)
  line(P(160, 352), P(690, 352), stroke: wl)

  // 总能量（长虚线）、U（粗实线）、E_K（短虚线）
  line(P(160, 66), P(668, 66), stroke: (paint: fig-ink, thickness: fig-stroke, dash: (8pt, 4pt)))
  line(P(160, 297), P(690, 55), stroke: 1.6pt + fig-ink)
  line(P(160, 120), P(668, 350), stroke: (paint: fig-ink, thickness: fig-stroke, dash: (3pt, 2pt)))

  lab(P(410, 40), [total energy $E = U + E_K$])
  lab(P(355, 102), [potential energy])
  lab(P(345, 130), [$U = U_0 + m g h$])
  lab(P(131, 122), [$E_(K "max")$])
  lab(P(140, 303), [$U_0$])
  lab(P(160, 375), [0])
  lab(P(655, 378), [$h_"max"$])
  lab(P(410, 405), [Height])
  lab(P(115, 215), trotate(-90deg)[Energy])

  // 弯曲指引箭头
  bezier(P(465, 105), P(530, 122), P(495, 100), P(515, 108), stroke: fig-thin-stroke, mark: (end: ">", scale: 0.6))
  bezier(P(470, 222), P(420, 238), P(450, 218), P(435, 228), stroke: fig-thin-stroke, mark: (end: ">", scale: 0.6))
  lab(P(570, 222), [kinetic energy $E_K$])
})

// ---------------------------------------------------------------------------
// Fig. 24-14 (p.434) 引力对距离的曲线：两块阴影面积。
// ---------------------------------------------------------------------------
#let fig-24-14() = fig-canvas(650, 690, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图像素（y = 690 - 像素行）
  let P(x, py) = (x, 690 - py)
  let wl = (paint: white, thickness: 0.8pt)

  rect(P(20, 35), P(650, 690), fill: shade, stroke: none)
  line(P(120, 70), P(120, 548), stroke: wl)
  line(P(120, 548), P(600, 548), stroke: wl)

  // r′ 与 r 之间的未阴影区与背景同色（不另填充）；r 以右到无穷远处的深灰阴影
  line(P(362, 435), P(420, 470), P(500, 497), P(600, 522), P(600, 548), P(362, 548), close: true, fill: shade-dk, stroke: none)
  catmull(P(240, 72), P(248, 115), P(262, 180), P(280, 250), P(310, 372), P(335, 405), P(362, 435), P(420, 470), P(500, 497), P(600, 522), stroke: 1.6pt + fig-ink, tension: 0.5)
  line(P(310, 372), P(310, 548), stroke: dashy)
  line(P(362, 435), P(362, 548), stroke: dashy)

  lab(P(310, 572), [$r prime$])
  lab(P(365, 572), [$r$])
  lab(P(343, 607), [Separation])
  lab(P(95, 300), trotate(-90deg)[Gravitational force (attractive)])
})

// ---------------------------------------------------------------------------
// Fig. 24-16 (p.438) 力-压缩坐标图（习题 5）。
// ---------------------------------------------------------------------------
#let fig-24-16() = fig-canvas(100, 97, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（p.438，200 dpi，y 向下）换算到画布：1 单位 = 6.4 px
  let tf(x, y) = (x / 6.4, (622 - y) / 6.4)
  rect(tf(5, 4), tf(632, 622), stroke: fig-thin-stroke)
  // 坐标轴
  line(tf(145, 519), tf(145, 20), stroke: fig-thin-stroke)
  line(tf(145, 519), tf(595, 519), stroke: fig-thin-stroke)
  // 引线：横轴引线到折线，竖线从横轴到折线；0.4 处整高竖线
  for (fy, xr) in ((411, 253), (303, 361), (194, 415), (86, 470)) {
    line(tf(145, fy), tf(xr, fy), stroke: fig-thin-stroke)
  }
  for (fx, fy) in ((253, 411), (361, 303), (470, 86)) {
    line(tf(fx, 519), tf(fx, fy), stroke: fig-thin-stroke)
  }
  line(tf(580, 519), tf(580, 20), stroke: fig-thin-stroke)
  // 折线：(0,0)-(0.1,1)-(0.2,2)，之后变陡，经 (0.3,4) 继续上升
  line(tf(145, 519), tf(361, 303), tf(503, 18), stroke: fig-stroke)
  for (k, fy) in ((0, 515), (1, 411), (2, 303), (3, 194), (4, 86)) {
    lab(tf(127, fy), str(k))
  }
  for (t, fx) in (([0], 145), ([0.1], 253), ([0.2], 361), ([0.3], 470), ([0.4], 580)) {
    lab(tf(fx, 545), t)
  }
  lab(tf(360, 581), [Compression (meters)])
  lab(tf(75, 290), trotate(90deg)[Force (newtons)])
})

// ---------------------------------------------------------------------------
// Fig. 24-17 (p.439) 三幅力-压缩回线 (a)(b)(c)（习题 7）。
// ---------------------------------------------------------------------------
#let fig-24-17() = fig-canvas(1390, 775, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 重测后重绘：坐标一律取自扫描 p.439 的 200 dpi 整页像素（框 248..1638 × 1188..1963，y 向下），
  // 横轴 0.1 m = 135.5 px，纵轴 200 N = 72.5 px（与扫描一致，旧稿纵轴压缩一半）。
  let T(x, y) = (x - 248, 1963 - y)
  let TT(pts) = pts.map(q => T(q.at(0), q.at(1)))
  let tk = fig-thin-stroke
  rect(T(248, 1188), T(1638, 1963), stroke: fig-thin-stroke)

  // 沿曲线在第 i 点画切向小箭头（sign +1 顺 pts 方向 / -1 逆方向）
  let curve-arrow(pts, i, sign) = {
    let p = pts.at(i)
    let t = (pts.at(i + 1).at(0) - pts.at(i - 1).at(0), pts.at(i + 1).at(1) - pts.at(i - 1).at(1))
    let n = calc.sqrt(t.at(0) * t.at(0) + t.at(1) * t.at(1))
    let u = (sign * 14 * t.at(0) / n, sign * 14 * t.at(1) / n)
    line((p.at(0) - u.at(0) / 2, p.at(1) - u.at(1) / 2), (p.at(0) + u.at(0) / 2, p.at(1) + u.at(1) / 2), mark: (end: ">"), stroke: fig-stroke)
  }

  // 坐标轴：原点 (ox, oy)，纵轴到 600，横轴到 0.3，刻度、数字、单位
  let panel(ox, oy, sub, subx, suby, mx, my, ylab-dx: 32) = {
    // y 轴：600 N 在 oy-218，每 200 N = 72.5 px
    line(T(ox, oy), T(ox, oy - 218), stroke: tk)
    for (k, dy) in ((600, 218), (400, 145), (200, 72.5)) {
      line(T(ox, oy - dy), T(ox + 22, oy - dy), stroke: tk)
      lab(T(ox - ylab-dx, oy - dy), [#k])
    }
    lab(T(ox - 18, oy - 4), [0])
    // x 轴：0.1 m = 135.5 px
    line(T(ox, oy), T(ox + 406, oy), stroke: tk)
    line(T(ox + 135, oy), T(ox + 135, oy - 22), stroke: tk)
    line(T(ox + 271, oy), T(ox + 271, oy - 22), stroke: tk)
    line(T(ox + 401, oy), T(ox + 401, oy - 23), stroke: tk)
    for (t, dx) in (([0], 0), ([0.1], 135), ([0.2], 271), ([0.3], 401)) {
      lab(T(ox + dx, oy + 25), t)
    }
    lab(T(ox + mx, oy + my), [meters])
    lab(T(subx, suby), sub)
    // newtons 与向上箭头
    lab(T(ox - 101, oy - 132), trotate(90deg)[newtons])
    line(T(ox - 101, oy - 190), T(ox - 101, oy - 232), mark: (end: ">"), stroke: fig-stroke)
  }

  // (a) 回线：上支加载，下支卸载；阴影在下支与横轴之间，右缘在 0.2 m
  let up-a = ((460, 1479), (500, 1430), (550, 1391), (575, 1374), (600, 1361), (630, 1349), (660, 1336), (695, 1325), (715, 1328), (727.5, 1337.5), (731, 1349))
  let lo-a = ((731, 1350), (727.5, 1375), (710, 1395), (690, 1411), (660, 1426), (630, 1437.5), (600, 1446), (570, 1454), (540, 1463), (500, 1472), (460, 1479))
  line(..TT(lo-a), T(731, 1479), close: true, fill: shade, stroke: none)
  panel(460, 1479, [(a)], 612, 1252, 192, 63)
  line(..TT(up-a), stroke: 1.6pt + fig-ink)
  line(..TT(lo-a), stroke: 1.6pt + fig-ink)
  curve-arrow(TT(up-a), 3, 1)
  curve-arrow(TT(lo-a), 4, 1)

  // (b) 单支曲线；阴影：曲线下至 300 N 水平线，右缘在 0.2 m
  let cv-b = ((1120, 1479), (1140, 1455), (1170, 1427.5), (1200, 1409), (1230, 1391), (1260, 1375), (1280, 1367.5), (1310, 1355), (1350, 1344), (1390, 1334), (1415, 1327.5))
  line(..TT(cv-b.slice(0, 6)), T(1395, 1374), T(1395, 1479), close: true, fill: shade, stroke: none)
  panel(1120, 1479, [(b)], 1290, 1252, 202, 63)
  line(..TT(cv-b), stroke: 1.6pt + fig-ink)
  curve-arrow(TT(cv-b), 6, 1)
  curve-arrow(TT(cv-b), 3, -1)

  // (c) 回线：下支加载，上支卸载；阴影在下支与横轴之间，右缘在 0.2 m
  let up-c = ((825, 1851), (850, 1805), (875, 1765), (900, 1732.5), (925, 1707.5), (950, 1687.5), (972, 1675), (1000, 1657.5), (1025, 1642.5), (1050, 1632.5), (1075, 1630), (1090, 1640), (1096, 1660), (1096.5, 1672.5))
  let lo-c = ((1096.5, 1672.5), (1095, 1680), (1085, 1697.5), (1072.5, 1720), (1050, 1737.5), (1025, 1751), (1000, 1762.5), (975, 1775), (950, 1785), (900, 1805), (850, 1830), (825, 1851))
  line(..TT(lo-c), T(1096, 1851), close: true, fill: shade, stroke: none)
  panel(825, 1851, [(c)], 960, 1595, 207, 59, ylab-dx: 30)
  line(..TT(up-c), stroke: 1.6pt + fig-ink)
  line(..TT(lo-c), stroke: 1.6pt + fig-ink)
  curve-arrow(TT(up-c), 5, -1)
  curve-arrow(TT(lo-c), 5, -1)
})

// ---------------------------------------------------------------------------
// Fig. 24-18 (p.439) 四轮溜冰鞋 + 钢锯条架起质量 M（习题 10）；写实带阴影插画，按规则改用扫描裁剪的灰度位图。
// ---------------------------------------------------------------------------
#let fig-24-18() = image("/books/pssc-physics-2e/figures/fig24-18.png", width: 55%)

// ---------------------------------------------------------------------------
// Fig. 24-19 (p.440) 弹簧枪剖面（习题 13）。
// ---------------------------------------------------------------------------
#let fig-24-19() = fig-canvas(1392, 509, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 重测后重绘：坐标取自扫描 p.440 的 200 dpi 整页像素（框 238..1630 × 128..637，y 向下）。
  let T(x, y) = (x - 238, 637 - y)
  let TT(pts) = pts.map(q => T(q.at(0), q.at(1)))
  rect(T(238, 128), T(1630, 637), stroke: fig-thin-stroke)

  // 枪管上沿（与枪托上缘连成一线）与下沿
  catmull(..TT(((352, 372), (500, 325), (530, 342), (560, 347), (600, 335), (650, 305), (690, 282), (715, 277))), stroke: fig-stroke, tension: 0.5)
  line(T(715, 277), T(1515, 280), stroke: fig-stroke)
  line(T(1160, 385), T(1515, 384), stroke: fig-stroke)
  // 弹簧室左壁与室底、m 块下方包边
  line(T(752, 278), T(752, 378), stroke: fig-stroke)
  line(T(752, 380), T(1000, 388), T(1045, 393), T(1058, 380), T(1058, 372), stroke: fig-stroke)
  line(T(1058, 402), T(1130, 402), T(1150, 390), T(1160, 385), stroke: fig-stroke)
  // 枪托下缘、扳机护圈、扳机
  catmull(..TT(((355, 585), (460, 520), (560, 450), (585, 448), (615, 472), (640, 483), (660, 462), (700, 413), (725, 400), (750, 398))), stroke: fig-stroke, tension: 0.5)
  catmull(..TT(((745, 400), (752, 432), (775, 455), (800, 467), (862, 462), (878, 440), (890, 420), (900, 405), (930, 400), (1000, 400))), stroke: fig-stroke, tension: 0.5)
  catmull(..TT(((822, 408), (820, 430), (832, 448), (838, 455))), stroke: fig-stroke, tension: 0.5)

  // 弹簧（重叠椭圆圈）
  for i in range(0, 11) {
    circle(T(772 + i * 24, 331), radius: (21, 43), stroke: fig-thin-stroke)
  }
  // m 方块、M 圆、虚线末位置方块
  rect(T(1005, 287), T(1068, 363), fill: white, stroke: fig-stroke)
  lab(T(1036, 325), [$m$])
  circle(T(1113, 325), radius: 42, fill: white, stroke: fig-stroke)
  lab(T(1113, 325), [$M$])
  rect(T(1232, 287), T(1295, 363), stroke: (paint: fig-ink, dash: "dashed", thickness: fig-stroke))

  // d 标距（枪管下方）
  line(T(1065, 400), T(1065, 467), stroke: fig-thin-stroke)
  line(T(1293, 385), T(1293, 467), stroke: fig-thin-stroke)
  line(T(1065, 445), T(1150, 445), mark: (start: ">"), stroke: fig-thin-stroke)
  line(T(1195, 445), T(1293, 445), mark: (end: ">"), stroke: fig-thin-stroke)
  lab(T(1173, 445), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 24-20 (p.440) 位移-时间网格：1 kg 与 3 kg 两条曲线（习题 16）。
// ---------------------------------------------------------------------------
#let fig-24-20() = fig-canvas(1395, 1319, width: 68%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 重测后重绘：坐标取自扫描 p.440 的 200 dpi 整页像素（外框 235..1630 × 734..2053，y 向下）。
  // 方格：竖线每 0.01 s 一条（x = 412.5 + 48.125 n，粗线在 0.04 的倍数），
  // 横线每 0.01 m 一条（y = 1933 − 38.6 n，粗线在 0.05 m 的倍数；0.25 为细线，照扫描）。
  let T(x, y) = (x - 235, 2053 - y)
  let TT(pts) = pts.map(q => T(q.at(0), q.at(1)))
  let gx0 = 412.5
  let gx1 = 1567.5
  let gy0 = 1933
  let gy1 = 774.5
  let cw = (gx1 - gx0) / 24
  let ch = (gy0 - gy1) / 30
  let wbox(p, w, h, body) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), fill: white, stroke: none)
    lab(p, body)
  }

  rect(T(235, 734), T(1630, 2053), stroke: fig-thin-stroke)
  for n in range(0, 25) {
    let x = gx0 + n * cw
    line(T(x, gy0), T(x, gy1), stroke: if calc.rem(n, 4) == 0 { fig-stroke } else { fig-thin-stroke })
  }
  for n in range(0, 31) {
    let y = gy0 - n * ch
    line(T(gx0, y), T(gx1, y), stroke: if n == 0 or n == 30 or (calc.rem(n, 5) == 0 and n != 25) { fig-stroke } else { fig-thin-stroke })
  }

  // 刻度数字
  lab(T(377, 774), [0.30])
  lab(T(377, 1159), [0.20])
  lab(T(377, 1546), [0.10])
  lab(T(394, 1926), [0])
  lab(T(413, 1951), [0])
  lab(T(606, 1951), [0.04])
  lab(T(799, 1951), [0.08])
  lab(T(991, 1951), [0.12])
  lab(T(1182, 1951), [0.16])
  lab(T(1375, 1951), [0.20])
  lab(T(1555, 1951), [0.24])
  lab(T(979, 2000), [*Time* (seconds)])
  lab(T(310, 1402), trotate(-90deg)[*Displacement* (meters)])

  // 两条曲线：1 kg 自 (0, 0.10) 上凹升至 0.30；3 kg 自 0 起近直线升至约 0.165
  let k1 = ((413, 1546), (503, 1541), (599, 1517.5), (695, 1489), (799, 1439), (920, 1357), (991, 1295), (1091, 1204), (1182, 1104), (1273, 1004), (1375, 877), (1462, 774))
  let k3 = ((413, 1931), (514, 1856), (606, 1785), (799, 1661), (991, 1552), (1182, 1466), (1246, 1434), (1375, 1375), (1568, 1295))
  catmull(..TT(k1), stroke: 1.6pt + fig-ink, tension: 0.5)
  catmull(..TT(k3), stroke: 1.6pt + fig-ink, tension: 0.5)

  // 两处 d 竖向双箭头
  line(T(428, 1925), T(428, 1552), mark: (start: ">", end: ">"), stroke: fig-thin-stroke)
  wbox(T(423, 1699), 14, 14, [$d$])
  line(T(1218, 1434), T(1218, 1081), mark: (start: ">", end: ">"), stroke: fig-thin-stroke)
  wbox(T(1216, 1260), 14, 14, [$d$])

  // 曲线标签与指示线
  wbox(T(1367, 1022), 66, 17, [1 kg mass])
  line(T(1302, 1012), T(1273, 1004), mark: (end: ">"), stroke: fig-thin-stroke)
  wbox(T(1361, 1477), 66, 17, [3 kg mass])
  line(T(1297, 1468), T(1249, 1434), mark: (end: ">"), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 24-21 (p.441) 摩擦轨道：平台—谷底—45° 上坡（习题 18）。
// ---------------------------------------------------------------------------
#let fig-24-21() = fig-canvas(1316, 489, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 重测后重绘：坐标取自扫描 p.441 的显示网格坐标（×1.07 即 200 dpi 页像素），框 246..1476 × 171..628。
  let D(xd, yd) = (xd * 1.07 - 263, 672 - yd * 1.07)
  let DD(pts) = pts.map(q => D(q.at(0), q.at(1)))
  rect(D(246, 171), D(1476, 628), stroke: fig-thin-stroke)

  // 平台、下坡、谷底、45° 斜坡
  let track = ((298, 338), (440, 338), (490, 338), (520, 342), (545, 355), (565, 378), (590, 420), (615, 455), (640, 487), (680, 530), (720, 565), (760, 590), (800, 607), (840, 616), (880, 615), (920, 603), (950, 585), (985, 555), (1030, 515), (1080, 468), (1140, 412), (1190, 365), (1245, 312), (1280, 278), (1352, 181))
  catmull(..DD(track), stroke: 1.6pt + fig-ink, tension: 0.5)

  // 参考水平线与高度标距
  line(D(515, 337), D(870, 337), stroke: fig-thin-stroke)
  line(D(640, 477), D(760, 477), stroke: fig-thin-stroke)
  line(D(715, 385), D(715, 338), mark: (end: ">"), stroke: fig-thin-stroke)
  line(D(715, 430), D(715, 477), mark: (end: ">"), stroke: fig-thin-stroke)
  lab(D(718, 408), [0.5 m])
  line(D(839, 465), D(839, 338), mark: (end: ">"), stroke: fig-thin-stroke)
  line(D(839, 495), D(839, 613), mark: (end: ">"), stroke: fig-thin-stroke)
  lab(D(845, 480), [1 m])

  // P 点小球
  circle(D(644, 466), radius: 10, stroke: fig-stroke)
  lab(D(604, 468), [$P$])

  // 45° 角记号：水平参考线与斜坡之间的弧箭头
  line(D(1190, 338), D(1360, 338), stroke: fig-thin-stroke)
  line(D(1282, 250), D(1299, 270), D(1308, 282), mark: (start: ">"), stroke: fig-thin-stroke)
  lab(D(1313, 292), [$45 degree$])
  line(D(1316, 306), D(1316, 338), mark: (end: ">"), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 24-22 (p.442) 小球自高度 h 落到弹簧上压缩 x（习题 21）。
// ---------------------------------------------------------------------------
#let fig-24-22() = fig-canvas(628, 549, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M6 重测后重绘：坐标取自扫描 p.442 的显示网格坐标（×1.07 即 200 dpi 页像素），框 913..1500 × 172..685。
  let D(xd, yd) = (xd * 1.07 - 977, 733 - yd * 1.07)
  rect(D(913, 172), D(1500, 685), stroke: fig-thin-stroke)
  // 小球
  circle(D(1207, 271), radius: 45, stroke: fig-stroke)
  lab(D(1206, 271), [$m$])
  // 台面（平行四边形）
  line(D(1141, 511), D(1296, 511), D(1287, 607), D(1093, 604), close: true, stroke: fig-stroke)
  // 紧密螺旋弹簧（椭圆截面，约 6.5 圈，自 y=435 至 y=570）
  let pts = ()
  for i in range(0, 131) {
    let t = i / 130 * 6.5 * 2 * calc.pi
    pts.push(D(1208 + 35 * calc.cos(t), 436 + 134 * (t / (6.5 * 2 * calc.pi)) + 12 * calc.sin(t)))
  }
  line(..pts, stroke: fig-stroke)
  // 右侧 h 与 x 标距
  line(D(1228, 313), D(1302, 313), stroke: fig-thin-stroke)
  line(D(1255, 423), D(1302, 423), stroke: fig-thin-stroke)
  line(D(1255, 476), D(1305, 476), stroke: fig-thin-stroke)
  line(D(1282, 355), D(1282, 316), mark: (end: ">"), stroke: fig-thin-stroke)
  line(D(1282, 385), D(1282, 421), mark: (end: ">"), stroke: fig-thin-stroke)
  lab(D(1281, 370), [$h$])
  line(D(1282, 438), D(1282, 425), stroke: fig-thin-stroke)
  line(D(1282, 462), D(1282, 474), mark: (end: ">"), stroke: fig-thin-stroke)
  lab(D(1281, 450), [$x$])
})

// ---------------------------------------------------------------------------
// Fig. 24-23 (p.442) 地球轨道与卫星（习题 30）。
// ---------------------------------------------------------------------------
#let fig-24-23() = fig-canvas(530, 540, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标（p.442，200 dpi，y 向下）换算到画布
  let tf(x, y) = (x, 540 - y)
  circle(tf(265, 290), radius: 235, stroke: fig-stroke)
  circle(tf(265, 288), radius: 13, stroke: fig-stroke, fill: none)
  content(tf(265, 256), text(size: fig-font-size)[sun])
  circle(tf(36, 285), radius: 9, fill: fig-ink, stroke: none)
  content(tf(88, 302), text(size: fig-font-size)[earth])
  circle(tf(500, 288), radius: 4, fill: fig-ink, stroke: none)
  content(tf(438, 302), text(size: fig-font-size)[satellite])
})
