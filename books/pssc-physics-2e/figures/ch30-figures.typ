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

// HELPERS（G7 订正新增）
#let dbl(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (start: ">", end: ">"))
#let labw(p, body) = cetz.draw.content(p, frame: "rect", fill: white, stroke: none, padding: 0.15, text(size: fig-font-size)[#body])
#let closed-smooth(pts, samples: 8) = {
  let n = pts.len()
  let ext = (pts.at(n - 1),) + pts + (pts.at(0), pts.at(1))
  let out = smooth-path(ext, samples: samples)
  out.slice(samples, samples * (n + 1) + 1)
}
// 在折线 pts 上离 tgt 最近处画一个沿折线方向的短箭头
#let arrow-at(pts, tgt, len: 1.4) = {
  let best = 0
  let bd = 1e12
  for (i, q) in pts.enumerate() {
    let d = calc.pow(q.at(0) - tgt.at(0), 2) + calc.pow(q.at(1) - tgt.at(1), 2)
    if d < bd { bd = d; best = i }
  }
  let a = pts.at(calc.max(best - 1, 0))
  let b = pts.at(calc.min(best + 1, pts.len() - 1))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let nn = calc.sqrt(dx * dx + dy * dy)
  let c = pts.at(best)
  arw((c.at(0) - len * dx / nn, c.at(1) - len * dy / nn), (c.at(0) + len * dx / nn, c.at(1) + len * dy / nn))
}
#let arc-pts(cx, cy, rx, ry, a0, a1, n: 60) = {
  let out = ()
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    out.push((cx + rx * calc.cos(a * 1deg), cy + ry * calc.sin(a * 1deg)))
  }
  out
}
#let pline(pts, st: fig-stroke) = cetz.draw.line(..pts, stroke: st)

// 30-2：条形磁铁断成两半、三段，每段仍有 S/N 极；(b) 悬挂的磁铁段在磁场中取向（p.547）。
#let fig-30-2() = fig-canvas(100, 120, width: 68%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = ((x - 40) / 6, (720 - y) / 6)
  let bar(x0, y0, x1, y1) = cetz.draw.rect(p(x0, y0), p(x1, y1), stroke: fig-stroke, fill: none)
  lab(p(62, 45), [(a)])
  bar(105, 108, 585, 135)
  lab(p(118, 92), [S]); lab(p(572, 92), [N])
  bar(105, 185, 340, 208)
  bar(352, 185, 585, 208)
  lab(p(118, 165), [S]); lab(p(320, 165), [N]); lab(p(360, 165), [S]); lab(p(572, 165), [N])
  bar(105, 260, 175, 285)
  bar(190, 260, 335, 285)
  bar(348, 260, 585, 285)
  lab(p(118, 243), [S]); lab(p(167, 243), [N]); lab(p(197, 243), [S]); lab(p(322, 243), [N]); lab(p(360, 243), [S]); lab(p(572, 243), [N])
  lab(p(62, 330), [(b)])
  for i in range(8) {
    let y0 = 340 + i * 36
    cetz.draw.line(p(60 + (if i > 1 { 0 } else { 45 }), y0 + (if i > 1 { 0 } else { 10 })), p(590, y0 + 106), stroke: fig-thin-stroke)
  }
  pline((p(228, 340), p(228, 440)))
  pline((p(148, 428), p(295, 460), p(293, 483), p(150, 450), p(148, 428)))
  pline((p(222, 445), p(220, 468)), st: fig-thin-stroke)
  cetz.draw.circle(p(228, 441), radius: 0.35, fill: fig-ink, stroke: none)
  lab(p(165, 412), [S]); lab(p(290, 436), [N])
  pline((p(460, 425), p(460, 595)))
  pline((p(418, 596), p(492, 612), p(490, 630), p(420, 612), p(418, 596)))
  pline((p(458, 600), p(456, 620)), st: fig-thin-stroke)
  cetz.draw.circle(p(460, 597), radius: 0.35, fill: fig-ink, stroke: none)
  lab(p(425, 572), [S]); lab(p(488, 590), [N])
})

// 30-6：永久磁铁的磁感线，条形与开口环形（p.550）。
#let fig-30-6() = fig-canvas(120, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  lab((26, 62), [(a)])
  cetz.draw.rect((12, 38), (48, 45), stroke: fig-stroke, fill: none)
  lab((16, 48), [N]); lab((41, 48), [S])
  ell(30, 41, 30, 12, st: fig-thin-stroke)
  ell(30, 41, 40, 19, st: fig-thin-stroke)
  arw((60, 41), (67, 41))
  lab((77, 64), [(b)])
  // 开口环形磁铁：N 在上、S 在下，磁感线在缺口内由 N 指向 S
  let oc = (100, 34.2)
  let ic = (103.7, 34.2)
  let outer = arc-pts(oc.at(0), oc.at(1), 13.7, 23.3, 200, 520, n: 70)
  let inner = arc-pts(ic.at(0), ic.at(1), 7, 14.2, 200, 520, n: 50)
  pline(outer)
  pline(inner)
  // 缺口两侧的极面
  let o1 = outer.first()
  let o2 = outer.last()
  let i1 = inner.first()
  let i2 = inner.last()
  pline((o1, i1))
  pline((o2, i2))
  for x in (92, 95.5, 99) { arw((x, 36.6), (x, 31.6)) }
  lab((89, 40.5), [N]); lab((90.5, 27), [S])
})

// 30-7：载流导线周围的磁感线：直导线、线圈、螺线管（p.550）。
#let fig-30-7() = fig-canvas(120, 214, width: 47%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 5, (1070 - y) / 5)
  let q(x, y) = p(x, y + 700)
  let e(x, y, rx, ry, st: fig-thin-stroke) = {
    let c = p(x, y)
    ell(c.at(0), c.at(1), rx / 5, ry / 5, st: st)
  }
  // (a) 长直导线穿过平面
  lab(p(18, 297), [(a)])
  pline((p(108, 196), p(215, 128), p(433, 150), p(310, 215), p(108, 196)))
  pline((p(277, 40), p(277, 170)))
  pline((p(277, 212), p(277, 305)))
  arw(p(288, 95), p(288, 62))
  lab(p(308, 78), [$I$])
  e(277, 172, 28, 12)
  e(277, 172, 62, 26)
  arw(p(318, 158), p(327, 153))
  // (b) 线圈：两根导线穿过平面
  lab(p(18, 610), [(b)])
  pline((p(105, 572), p(222, 502), p(432, 527), p(322, 600), p(105, 572)))
  pline(smooth-path((p(305, 372), p(290, 386), p(272, 398), p(262, 425), p(266, 455), p(254, 495), p(243, 540), p(238, 572), p(242, 602), p(256, 624), p(278, 630)), samples: 6))
  pline(smooth-path((p(335, 378), p(322, 388), p(308, 402), p(296, 430), p(298, 470), p(300, 520), p(306, 590), p(294, 620), p(278, 630)), samples: 6))
  arw(p(250, 438), p(250, 404))
  lab(p(234, 420), [$I$])
  arw(p(308, 418), p(308, 458))
  lab(p(324, 440), [$I$])
  e(238, 570, 28, 11)
  e(238, 570, 12, 5)
  e(300, 526, 28, 11)
  e(300, 526, 12, 5)
  arw(p(330, 553), p(195, 540))
  // (c) 螺线管
  lab(p(18, 965), [(c)])
  pline((q(180, 32), q(592, 86), q(385, 228), q(-20, 150), q(180, 32)))
  let xs = (185, 219, 251, 284, 317, 350)
  for i in range(5) {
    let x0 = xs.at(i)
    let x1 = xs.at(i + 1)
    pline(smooth-path((q(x0, 108), q(x0 + 3, 84), q((x0 + x1) / 2, 72), q(x1 - 3, 84), q(x1, 108)), samples: 6))
  }
  cetz.draw.line(q(185, 108), q(185, 205), stroke: (paint: fig-ink, dash: "dotted"))
  cetz.draw.line(q(352, 108), q(352, 215), stroke: (paint: fig-ink, dash: "dotted"))
  arw(q(188, 250), q(188, 205))
  lab(q(168, 222), [$I$])
  arw(q(352, 218), q(352, 292))
  let ec(x, y, rx, ry) = { let c = q(x, y); ell(c.at(0), c.at(1), rx / 5, ry / 5, st: fig-thin-stroke) }
  ec(268, 102, 60, 18)
  ec(268, 102, 100, 36)
  ec(268, 102, 140, 58)
})

// 30-9：正交磁场叠加，罗盘针平分夹角（p.551）。
#let fig-30-9() = fig-canvas(122, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = ((x - 90) / 10, (510 - y) / 10)
  let e(x, y, rx, ry, st: fig-stroke) = {
    let c = p(x, y)
    ell(c.at(0), c.at(1), rx / 10, ry / 10, st: st)
  }
  // (a)
  lab(p(115, 492), [(a)])
  e(445, 281, 37, 133)
  e(445, 281, 31, 127, st: fig-thin-stroke)
  pline((p(440, 237), p(562, 237), p(490, 327), p(352, 327), p(440, 237)), st: fig-thin-stroke)
  arw(p(612, 282), p(335, 282))
  arw(p(330, 418), p(553, 190))
  e(460, 271, 17, 9)
  arw(p(460, 276), p(457, 263))
  lab(p(215, 280), [current loop field])
  lab(p(628, 198), [earth's field])
  lab(p(572, 163), [_N_])
  lab(p(322, 426), [_S_])
  lab(p(388, 197), [$I$])
  lab(p(537, 378), [$I$])
  // (b)
  lab(p(802, 492), [(b)])
  pline((p(1145, 160), p(1145, 400)))
  pline((p(1159, 160), p(1159, 400)))
  cetz.draw.circle(p(1152, 157), radius: 0.6, stroke: fig-stroke)
  cetz.draw.circle(p(1152, 405), radius: 0.6, stroke: fig-stroke)
  arw(p(1152, 148), p(1152, 72))
  lab(p(1240, 88), [earth's field])
  cetz.draw.circle(p(1152, 282), radius: 2.2, stroke: fig-stroke, fill: white)
  arw(p(1160, 293), p(1143, 268))
  arw(p(1120, 282), p(945, 282))
  lab(p(825, 262), [field of])
  lab(p(850, 292), [current loop])
})

// 30-10：两垂直矢量按 2:1 合成，夹角 63½°（p.551）。
#let fig-30-10() = fig-canvas(100, 44, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let o = (90, 6)
  arw(o, (90, 30))
  lab((93, 29), [1])
  arw(o, (42, 6))
  lab((66, 2), [2])
  arw(o, (42, 30))
  let ang = arc-pts(90, 6, 12, 12, 90, 153.4, n: 20)
  pline(ang, st: fig-thin-stroke)
  lab((80, 22), [$63 1/2 degree$])
})

// 30-11：磁场中的柔性导线：开关断开下垂、接通拉直（p.552）。
#let fig-30-11() = fig-canvas(182, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let panel(ox, cur) = {
    let p(x, y) = ((x + ox) / 8, (540 - y) / 8)
    let pl(pts, st: fig-stroke) = pline(pts.map(t => p(t.at(0), t.at(1))), st: st)
    let sm(pts) = pline(smooth-path(pts.map(t => p(t.at(0), t.at(1))), samples: 6))
    // 电池
    pl(((128, 82), (158, 70), (235, 50), (235, 130), (158, 162), (128, 168), (128, 82)))
    pl(((158, 70), (158, 162)))
    for x in range(168, 232, step: 9) { pl(((x, 66 - (x - 168) * 0.28), (x, 150 - (x - 168) * 0.28)), st: fig-thin-stroke) }
    cetz.draw.circle(p(155, 66), radius: 0.7, stroke: fig-stroke)
    cetz.draw.circle(p(213, 40), radius: 0.7, stroke: fig-stroke)
    lab(p(143, 46), [+]); lab(p(228, 22), [−])
    // 开关
    pl(((510, 66), (550, 66), (550, 82), (510, 82), (510, 66)))
    pl(((520, 66), (538, 42)))
    sm(((213, 40), (300, 36), (420, 46), (515, 64)))
    sm(((155, 68), (150, 160), (152, 250), (165, 320), (188, 354)))
    // 导线（棒状）
    pl(((553, 76), (612, 86)))
    pl(((612, 86), (190, 356)))
    pl(((609, 93), (187, 363)))
    // 环形磁铁
    let ell-px(cx, cy, rx, ry, a0, a1) = arc-pts(cx, cy, rx, ry, a0, a1, n: 60).map(t => p(t.at(0), t.at(1)))
    // 以下 y 为像素行号（向下增大），角度 90° 即图下方
    pline(ell-px(385, 335, 132, 135, 290, 610))
    pline(ell-px(385, 335, 84, 90, 290, 610))
    pline(ell-px(445, 300, 132, 135, 250, 450))
    pl(((340, 208), (400, 173)))
    pl(((430, 208), (490, 173)))
    pl(((517, 335), (577, 300)))
    pl(((385, 470), (445, 435)))
    pl(((330, 188), (430, 150), (480, 175)))
    pl(((355, 200), (355, 250)))
    pl(((432, 222), (432, 266)))
    for yy in (205, 220, 235) { arw(p(430, yy), p(368, yy - 6)) }
    if cur {
      arw(p(548, 138), p(582, 116))
      lab(p(598, 110), [$I$])
      arw(p(205, 348), p(252, 322))
      lab(p(272, 330), [$I$])
    }
  }
  lab((12, 8), [(a)])
  lab((111, 8), [(b)])
  panel(0, false)
  panel(780, true)
})

// 30-14：B 的垂直分量、导线电流与磁力方向（p.554）。
#let fig-30-14() = fig-canvas(130, 104, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 5, (520 - y) / 5)
  // 两块互相垂直的板
  pline((p(65, 215), p(460, 45), p(462, 135)))
  pline((p(65, 215), p(75, 515), p(285, 412)))
  pline((p(282, 125), p(575, 172), p(582, 485), p(285, 412), p(282, 125)))
  arw(p(282, 325), p(282, 185))
  lab(p(262, 245), [$arrow(bold(B))_perp$])
  arw(p(282, 325), p(358, 205))
  lab(p(378, 222), [$arrow(bold(B))$])
  dsh(p(282, 185), p(358, 205))
  arw(p(282, 325), p(122, 400))
  lab(p(150, 410), [$arrow(bold(F))$])
  pline((p(282, 325), p(497, 372)), st: 1.6pt)
  arw(p(405, 338), p(465, 344))
  lab(p(425, 322), [$I$])
  dbl(p(292, 362), p(494, 396))
  dsh(p(497, 372), p(497, 418))
  labw(p(392, 380), [$l$])
})

// 30-15：动圈式电流表示意，线圈受力偶（p.555）。
#let fig-30-15() = fig-canvas(105, 100, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = ((x - 180) / 5, (530 - y) / 5)
  for (a, b) in (((197, 200), (628, 155)), ((197, 290), (628, 242)), ((197, 400), (628, 345))) { arw(p(..a), p(..b)) }
  lab(p(668, 240), [$arrow(bold(B))$])
  // 线圈（透视）与引线
  pline((p(380, 48), p(380, 172), p(330, 190), p(326, 410), p(425, 372), p(437, 362), p(437, 158), p(395, 158), p(395, 48)))
  arw(p(365, 45), p(365, 110))
  lab(p(347, 40), [$I$])
  arw(p(352, 165), p(352, 130))
  arw(p(417, 150), p(417, 120))
  for y in (225, 298, 375) { arw(p(335, y), p(350, y + 16)) }
  for y in (255, 335) { arw(p(432, y), p(417, y - 16)) }
  arw(p(366, 405), p(366, 448))
  arw(p(408, 410), p(408, 428))
  // 尺寸：l 与 w
  dbl(p(282, 200), p(282, 435))
  dsh(p(285, 200), p(330, 190))
  dsh(p(280, 435), p(325, 415))
  labw(p(277, 322), [$l$])
  dbl(p(325, 495), p(435, 442))
  dsh(p(325, 415), p(325, 500))
  dsh(p(435, 365), p(435, 448))
  labw(p(378, 476), [$w$])
})

// 30-19：观察者数经过的元电荷（p.557）。
#let fig-30-19() = fig-canvas(132, 94, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 5, (470 - y) / 5)
  let person(x, y0) = {
    cetz.draw.circle(p(x + 15, y0 + 14), radius: 1.8, stroke: fig-stroke)
    pline((p(x + 20, y0 + 28), p(x + 32, y0 + 72)))
    pline((p(x + 32, y0 + 72), p(x + 22, y0 + 112)))
    pline((p(x + 32, y0 + 72), p(x + 44, y0 + 112)))
    pline((p(x + 27, y0 + 40), p(x + 16, y0 + 72)))
  }
  // 上：t = 0
  person(285, -10)
  for x in range(15, 395, step: 17) { cetz.draw.circle(p(x, 115), radius: 0.5, stroke: fig-thin-stroke) }
  for x in (52, 278) { cetz.draw.circle(p(x, 115), radius: 0.9, fill: fig-ink, stroke: none) }
  arw(p(395, 115), p(442, 115))
  lab(p(440, 99), [$v$])
  dsh(p(285, 0), p(285, 168))
  dsh(p(45, 118), p(45, 168))
  dbl(p(45, 157), p(285, 157))
  labw(p(165, 157), [$l$])
  // 花括号
  pline(smooth-path((p(42, 178), p(48, 190), p(100, 192), p(160, 195), p(165, 200), p(170, 195), p(235, 192), p(284, 190), p(288, 178)), samples: 6))
  lab(p(176, 212), [N elementary charges])
  lab(p(165, 234), [in this length])
  lab(p(100, 32), [last])
  lab(p(112, 55), [particle])
  lab(p(100, 78), [in $l$])
  arw(p(96, 88), p(57, 111))
  // 下：t = l/v 之后
  person(288, 285)
  lab(p(170, 348), [$t = frac(l, v)$ later])
  dsh(p(288, 285), p(288, 450))
  for x in range(225, 585, step: 17) { cetz.draw.circle(p(x, 410), radius: 0.5, stroke: fig-thin-stroke) }
  for x in (295, 522) { cetz.draw.circle(p(x, 410), radius: 0.9, fill: fig-ink, stroke: none) }
  arw(p(585, 410), p(632, 410))
  lab(p(626, 388), [$v$])
  dsh(p(525, 415), p(525, 456))
  dbl(p(290, 445), p(525, 445))
  labw(p(408, 445), [$v t = l$])
})

// 30-20：匀强磁场中带电粒子作圆周运动（p.557）。
#let fig-30-20() = fig-canvas(132, 100, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 5, (500 - y) / 5)
  let c = p(318, 212)
  let th = 7.5deg
  let pts = ()
  for i in range(73) {
    let t = i * 5deg
    let ex = 72 / 5 * calc.cos(t)
    let ey = 168 / 5 * calc.sin(t)
    pts.push((c.at(0) + ex * calc.cos(th) - ey * calc.sin(th), c.at(1) + ex * calc.sin(th) + ey * calc.cos(th)))
  }
  pline(pts)
  arw(p(88, 252), p(555, 175))
  lab(p(575, 165), [$arrow(bold(B))$])
  arw(p(297, 52), p(302, 140))
  lab(p(190, 128), [$F = q v B$])
  pline((p(235, 126), p(293, 100)), st: fig-thin-stroke)
  pline((p(318, 212), p(372, 352)))
  lab(p(192, 328), [$r = frac(m v, q B)$])
  pline((p(250, 345), p(342, 296)), st: fig-thin-stroke)
  cetz.draw.circle(p(392, 272), radius: 0.7, stroke: fig-stroke)
})

// 30-21：简单质谱仪（p.558）。
#let fig-30-21() = fig-canvas(142, 75, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描页 p.558 的 200 dpi 像素（1 单位 = 8.2 px）
  let p(x, y) = ((x - 380) / 8.2, (1845 - y) / 8.2)
  let tl = fig-thin-stroke
  // 离子源盒
  pline((p(413, 1308), p(427, 1298), p(530, 1298), p(545, 1340), p(545, 1450), p(540, 1480), p(425, 1480), p(413, 1473), p(413, 1308)))
  pline((p(430, 1340), p(545, 1340)), st: tl)
  pline((p(430, 1340), p(430, 1478)), st: tl)
  pline((p(430, 1478), p(545, 1478)), st: tl)
  pline((p(380, 1394), p(455, 1394)), st: tl)
  pline((p(380, 1428), p(455, 1428)), st: tl)
  pline((p(455, 1394), p(468, 1411), p(455, 1428)), st: tl)
  // 弯曲电极
  pline((p(478, 1268), p(480, 1300), p(495, 1335), p(512, 1365)), st: tl)
  cetz.draw.circle(p(478, 1266), radius: 0.8, stroke: fig-stroke)
  // 两块极板
  pline((p(514, 1280), p(570, 1338), p(570, 1563), p(536, 1500)))
  pline((p(598, 1277), p(648, 1338), p(648, 1568), p(578, 1505)))
  // 导线与电位差
  pline(smooth-path((p(540, 1513), p(513, 1560), p(493, 1593), p(480, 1633), p(477, 1695)), samples: 6))
  pline(smooth-path((p(604, 1513), p(580, 1560), p(547, 1607), p(517, 1633), p(500, 1653), p(502, 1700)), samples: 6))
  lab(p(453, 1698), [+]); lab(p(523, 1696), [−])
  lab(p(487, 1720), [potential])
  lab(p(491, 1744), [difference])
  // 环形磁铁
  pline((p(668, 1480), p(668, 1368), p(812, 1368), p(812, 1425)), st: tl)
  pline((p(741, 1433), p(902, 1432)))
  pline((p(741, 1433), p(741, 1560)))
  pline(smooth-path((p(614, 1545), p(613, 1580), p(620, 1630), p(635, 1690), p(660, 1740), p(690, 1772), p(715, 1779)), samples: 6))
  pline(smooth-path((p(741, 1433), p(762, 1470), p(782, 1520), p(790, 1580), p(788, 1630), p(775, 1690), p(755, 1735), p(735, 1765), p(712, 1779)), samples: 8))
  pline(smooth-path((p(902, 1432), p(930, 1470), p(950, 1530), p(960, 1600), p(957, 1660), p(945, 1710), p(925, 1750), p(895, 1775), p(880, 1778)), samples: 8))
  pline((p(712, 1779), p(880, 1778)))
  ell(p(697, 1585).at(0), p(697, 1585).at(1), 49 / 8.2, 110 / 8.2)
  for (y, x0, x1) in ((1700, 775, 945), (1722, 768, 938), (1740, 760, 930), (1756, 750, 920), (1768, 735, 900)) {
    pline((p(x0, y), p(x1, y)), st: tl)
  }
  for y in range(1472, 1580, step: 12) { pline((p(660, y), p(740, y)), st: tl) }
  for (y, x0, x1) in ((1632, 822, 905), (1660, 790, 900), (1676, 750, 905)) {
    cetz.draw.line(p(x0, y), p(x1, y), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  }
  lab(p(845, 1470), [S])
  // 束与屏
  cetz.draw.line(p(470, 1413), p(1378, 1413), stroke: (paint: fig-ink, dash: "dashed"))
  dot(p(1378, 1413))
  lab(p(1088, 1397), [beam with no field])
  cetz.draw.line(p(935, 1461), p(1054, 1496), p(1169, 1531), p(1285, 1560), p(1387, 1590), stroke: (paint: fig-ink, dash: "dash-dotted"))
  dot(p(1387, 1592))
  pline((p(1278, 1236), p(1510, 1385), p(1510, 1845), p(1282, 1670), p(1278, 1236)))
  pline((p(1502, 1385), p(1502, 1840)), st: tl)
})

// 30-22：用正交电磁场测 α 粒子速度（p.561）。
#let fig-30-22() = fig-canvas(142, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = ((x - 125) / 5, (470 - y) / 5)
  // 铅盒（纵向剖开，内为源）
  pline((p(203, 190), p(285, 190), p(285, 285), p(203, 285), p(203, 190)))
  pline((p(203, 190), p(222, 178), p(300, 178), p(285, 190)), st: fig-thin-stroke)
  pline((p(285, 285), p(300, 272), p(300, 178)), st: fig-thin-stroke)
  pline((p(232, 222), p(270, 222), p(270, 250), p(232, 250), p(232, 222)), st: fig-thin-stroke)
  cetz.draw.circle(p(252, 236), radius: 0.5, stroke: fig-stroke)
  lab(p(270, 130), [lead box cut vertically in two])
  lab(p(270, 146), [to show source inside])
  pline((p(283, 160), p(278, 196)), st: fig-thin-stroke)
  lab(p(375, 172), [hole to let out])
  lab(p(375, 188), [alpha particle beam])
  pline((p(318, 180), p(296, 232)), st: fig-thin-stroke)
  lab(p(218, 308), [source of])
  lab(p(222, 325), [alpha particles])
  pline((p(246, 298), p(256, 252)), st: fig-thin-stroke)
  // 环形磁铁与极板
  for (cx, cy, rx, ry) in ((360, 330, 62, 108), (400, 340, 62, 108)) {
    let c = p(cx, cy)
    ell(c.at(0), c.at(1), rx / 5, ry / 5)
  }
  pline((p(360, 222), p(400, 232)), st: fig-thin-stroke)
  pline((p(360, 438), p(400, 448)), st: fig-thin-stroke)
  pline((p(330, 212), p(350, 205), p(432, 218), p(412, 228), p(330, 212)))
  pline((p(335, 262), p(350, 258), p(432, 262)), st: fig-thin-stroke)
  lab(p(415, 268), [S])
  pline((p(395, 300), p(405, 400), p(440, 430)), st: fig-thin-stroke)
  pline((p(430, 270), p(455, 428), p(470, 440)), st: fig-thin-stroke)
  lab(p(458, 432), [−]); lab(p(440, 452), [+])
  // 束
  cetz.draw.line(p(285, 237), p(682, 237), stroke: (paint: fig-ink, dash: "dash-dotted"), mark: (end: ">"))
  lab(p(540, 224), [beam])
  cetz.draw.line(..smooth-path((p(445, 256), p(560, 292), p(684, 326)), samples: 8), stroke: (paint: fig-ink, dash: "dotted"), mark: (end: ">"))
  cetz.draw.content(p(535, 303), angle: -22deg, text(size: fig-font-size)[beam if \ B is only field])
  pline((p(630, 150), p(760, 222), p(760, 445), p(632, 362), p(630, 150)))
})

// 30-23：远离导线的电路部分对中部磁场无影响（p.561）。
#let fig-30-23() = fig-canvas(100, 100, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 7, (710 - y) / 7)
  // 电池
  pline((p(108, 262), p(250, 262), p(250, 350), p(108, 350), p(108, 262)))
  pline((p(250, 262), p(268, 250), p(268, 335), p(250, 350)), st: fig-stroke)
  pline((p(108, 262), p(128, 250), p(268, 250)), st: fig-thin-stroke)
  cetz.draw.circle(p(145, 248), radius: 0.8, stroke: fig-stroke)
  cetz.draw.circle(p(240, 248), radius: 0.8, stroke: fig-stroke)
  pline((p(158, 244), p(228, 244)), st: fig-thin-stroke)
  lab(p(133, 215), [+]); lab(p(258, 215), [−])
  // 导线：从 + 极出发越过大弧到右侧，再斜下到左下端；从 − 极出发绕过内弧后并入
  pline(smooth-path((p(150, 245), p(185, 175), p(250, 140), p(330, 150), p(420, 190), p(480, 260), p(530, 320), p(590, 352), p(610, 362), p(590, 372), p(540, 395), p(430, 440), p(320, 495), p(200, 548), p(100, 595), p(72, 598), p(80, 575)), samples: 6))
  pline(smooth-path((p(240, 245), p(250, 215), p(300, 200), p(345, 215), p(350, 260), p(300, 340), p(240, 410), p(160, 480), p(110, 540), p(90, 585)), samples: 6))
  pline((p(90, 600), p(605, 365)), st: 2.2pt)
  ell(p(372, 465).at(0), p(372, 465).at(1), 3.2, 4.5, st: fig-thin-stroke)
  lab(p(372, 405), [$arrow(bold(B))$])
  arw(p(520, 325), p(562, 342))
  lab(p(545, 295), [$I$])
  arw(p(140, 520), p(172, 485))
  lab(p(168, 520), [$I$])
})

// 30-24：不规则回路的环流为各段 $Delta l B_parallel$ 之和（p.562）。
#let fig-30-24() = fig-canvas(140, 69, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 10, (690 - y) / 10)
  let cen = (343, 278)
  // 三个圆（最大的被图框裁切）
  let circ(r, a0: 200, a1: 560) = {
    let out = ()
    for i in range(a0, a1 + 1, step: 3) {
      let a = i * 1deg
      let x = cen.at(0) + r * calc.cos(a)
      let y = cen.at(1) - r * calc.sin(a)
      if x >= 0 and y >= 10 and y <= 690 { out.push(p(x, y)) }
    }
    out
  }
  let c1 = circ(95, a0: 0, a1: 360)
  let c2 = circ(190, a0: 0, a1: 360)
  let c3a = circ(375, a0: 204, a1: 405)
  let c3b = circ(375, a0: 494, a1: 556)
  pline(c1); pline(c2); pline(c3a); pline(c3b)
  // 圆上沿逆时针方向的箭头
  arrow-at(c1, p(315, 368), len: 0.8)
  arrow-at(c2, p(400, 465), len: 0.8)
  arrow-at(c3a, p(550, 597), len: 0.8)
  out-page(p(343, 278), r: 1.3)
  lab(p(372, 266), [$I$])
  lab(p(343, 405), [$arrow(bold(B))$])
  // 不规则回路
  let loop = ((330, 40), (450, 70), (520, 115), (600, 130), (690, 180), (760, 260), (775, 330), (740, 430), (670, 495), (560, 520), (460, 520), (400, 530), (350, 550), (290, 590), (230, 630), (160, 650), (105, 615), (90, 570), (125, 510), (190, 460), (215, 380), (210, 310), (195, 240), (195, 170), (235, 95)).map(t => p(..t))
  let sp = closed-smooth(loop, samples: 6)
  pline(sp, st: 1.4pt)
  for i in range(0, sp.len(), step: 4) {
    let a = sp.at(calc.max(i - 1, 0))
    let b = sp.at(calc.min(i + 1, sp.len() - 1))
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let nn = calc.sqrt(dx * dx + dy * dy)
    let c = sp.at(i)
    pline(((c.at(0) - 0.7 * dy / nn, c.at(1) + 0.7 * dx / nn), (c.at(0) + 0.7 * dy / nn, c.at(1) - 0.7 * dx / nn)), st: fig-thin-stroke)
  }
  dsh(p(180, 585), p(275, 585)); dsh(p(275, 585), p(275, 692))
  dsh(p(180, 585), p(180, 692))
  // 放大的一小段
  dsh(p(910, 172), p(1297, 172)); dsh(p(1297, 172), p(1297, 553))
  dsh(p(1297, 553), p(910, 553)); dsh(p(910, 553), p(910, 172))
  pline(smooth-path((p(915, 425), p(1015, 392), p(1100, 360), p(1190, 300), p(1297, 235)), samples: 6), st: 1.4pt)
  pline((p(1010, 378), p(1020, 404)), st: fig-thin-stroke)
  pline((p(1180, 292), p(1198, 312)), st: fig-thin-stroke)
  cetz.draw.line(..smooth-path((p(910, 275), p(1000, 320), p(1100, 360), p(1232, 395), p(1297, 410)), samples: 6), stroke: (paint: fig-ink, dash: "dashed"))
  arw(p(1100, 360), p(1187, 315))
  arw(p(1100, 360), p(1232, 395))
  dsh(p(1187, 315), p(1232, 395))
  pline((p(1176, 322), p(1186, 332), p(1196, 326)), st: fig-thin-stroke)
  lab(p(1118, 304), [$arrow(bold(B))_parallel$])
  lab(p(1150, 410), [$arrow(bold(B))$])
  dbl(p(1085, 522), p(1260, 432))
  pline((p(1078, 512), p(1093, 535)), st: fig-thin-stroke)
  pline((p(1253, 422), p(1268, 445)), st: fig-thin-stroke)
  labw(p(1170, 483), [$Delta l$])
})

// 30-25：三个回路，只有 (1)(2) 穿过电流（p.563）。
#let fig-30-25() = fig-canvas(127, 83, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 6, (500 - y) / 6)
  // 回路 (2)：圆
  let c2 = ()
  for i in range(0, 361, step: 5) {
    let a = i * 1deg
    c2.push(p(198 + 138 * calc.cos(a), 195 - 148 * calc.sin(a)))
  }
  pline(c2)
  arrow-at(c2, p(160, 57), len: 0.9)
  arrow-at(c2, p(240, 335), len: 0.9)
  // 回路 (1)、(3)（点序为逆时针）
  let l1 = closed-smooth(((315, 105), (380, 92), (450, 82), (520, 90), (535, 110), (525, 150), (490, 190), (430, 225), (370, 255), (320, 262), (265, 255), (230, 230), (222, 190), (240, 145), (285, 115)).map(t => p(..t)).rev(), samples: 6)
  pline(l1)
  arrow-at(l1, p(425, 87), len: 0.9)
  arrow-at(l1, p(420, 232), len: 0.9)
  let l3 = closed-smooth(((340, 275), (400, 255), (475, 250), (520, 255), (532, 280), (510, 330), (470, 380), (430, 415), (380, 438), (320, 445), (275, 435), (255, 410), (260, 380), (290, 335)).map(t => p(..t)).rev(), samples: 6)
  pline(l3)
  arrow-at(l3, p(365, 293), len: 0.9)
  arrow-at(l3, p(440, 415), len: 0.9)
  out-page(p(280, 183), r: 1.4)
  lab(p(304, 183), [$I$])
  lab(p(85, 35), [(2)]); lab(p(562, 160), [(1)]); lab(p(505, 428), [(3)])
})

// 30-26：环绕电流的两种闭合路径（p.563）。
#let fig-30-26() = fig-canvas(120, 98, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 6, (590 - y) / 6)
  let cx = 332
  let cy = 308
  let gray = (paint: rgb("#B5B5B5"), thickness: 2.4pt)
  let gdash = (paint: rgb("#B5B5B5"), thickness: 2.4pt, dash: "dashed")
  let arcp(r, a0, a1) = arc-pts(0, 0, r, r, a0, a1, n: 90).map(t => p(cx + t.at(0), cy - t.at(1)))
  // 路径 abcd（实）与 abcd'（虚），灰色
  pline((p(cx, 53), p(cx, 143)), st: gray)
  pline(arcp(165, 90, 270), st: gray)
  pline((p(cx, 473), p(cx, 563)), st: gray)
  pline(arcp(255, -90, 90), st: gray)
  cetz.draw.line(..arcp(255, 90, 270), stroke: gdash)
  // 圆形磁感线与径向段
  pline(arcp(283, 0, 360))
  pline(arcp(140, 90, 270))
  pline((p(cx, 150), p(cx, 190)))
  pline((p(cx, 426), p(cx, 468)))
  pline((p(cx, 5), p(cx, 45)))
  pline((p(cx, 573), p(cx, 590)))
  arw(p(305, 176), p(328, 171))
  arw(p(305, 440), p(328, 445))
  arw(p(300, 28), p(328, 28))
  arw(p(364, 28), p(336, 28))
  dbl(p(297, 60), p(297, 138))
  dbl(p(297, 480), p(297, 560))
  labw(p(297, 98), [$a$]); labw(p(297, 520), [$c$])
  lab(p(195, 306), [$b$]); lab(p(62, 306), [$d'$]); lab(p(612, 308), [$d$])
  out-page(p(310, 308), r: 1.1)
  lab(p(337, 300), [$I$])
})

// 30-27：回路环流正比于 I + I'（p.563）。
#let fig-30-27() = fig-canvas(110, 84, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 6, (505 - y) / 6)
  let pts = ((190, 2), (270, 15), (330, 50), (355, 110), (365, 160), (400, 185), (445, 185), (480, 155), (530, 140), (590, 150), (635, 190), (645, 245), (620, 330), (575, 420), (510, 480), (445, 498), (330, 470), (235, 430), (150, 395), (80, 330), (35, 255), (18, 190), (35, 110), (70, 50), (130, 10)).map(t => p(..t)).rev()
  let sp = closed-smooth(pts, samples: 6)
  pline(sp)
  arrow-at(sp, p(95, 28), len: 0.9)
  arrow-at(sp, p(553, 458), len: 0.9)
  out-page(p(172, 285), r: 1.1)
  lab(p(194, 270), [$I$])
  out-page(p(308, 242), r: 1.1)
  lab(p(332, 232), [$I'$])
})

// 30-29：长螺线管内的安培环路（p.564）。
#let fig-30-29() = fig-canvas(142, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 10, (420 - y) / 10)
  for k in range(0, 41) {
    cetz.draw.circle(p(422 + k * 14.3, 180), radius: 0.55, stroke: fig-stroke)
    cetz.draw.circle(p(415 + k * 14.5, 298), radius: 0.55, stroke: fig-stroke)
  }
  cetz.draw.rect(p(620, 278), p(738, 325), stroke: fig-stroke, fill: none)
  dbl(p(622, 345), p(736, 345))
  pline((p(620, 330), p(620, 352)), st: fig-thin-stroke)
  pline((p(738, 330), p(738, 352)), st: fig-thin-stroke)
  labw(p(678, 345), [$l$])
  // 磁感线（自左向右）：坐标取自扫描 p.564（200 dpi 像素），d = 距轴线的距离
  let q(x, d, s) = p(x - 233, 242 - s * d)
  pline((q(372, 0, 1), q(1535, 0, 1)), st: fig-thin-stroke)
  arw(q(1395, 0, 1), q(1415, 0, 1))
  arw(q(448, 0, 1), q(468, 0, 1))
  let lines = (
    ((402, 69), (440, 54), (475, 39), (500, 29), (550, 20), (600, 14), (650, 11), (700, 12), (1200, 12), (1250, 12), (1300, 17), (1350, 30), (1400, 44), (1450, 62), (1497, 75)),
    ((433, 129), (470, 102), (500, 79), (540, 60), (580, 45), (620, 34), (660, 27), (700, 24), (1200, 24), (1240, 25), (1300, 38), (1350, 64), (1400, 87), (1447, 123)),
    ((527, 152), (537, 122), (550, 87), (570, 70), (600, 54), (650, 38), (700, 36), (1200, 36), (1240, 36), (1280, 42), (1310, 62), (1335, 97), (1350, 132), (1356, 157)),
    ((583, 139), (595, 112), (603, 92), (620, 72), (645, 57), (670, 51), (710, 49), (1200, 49), (1230, 50), (1250, 54), (1270, 67), (1285, 87), (1295, 112), (1301, 142)),
  )
  let arrows = (((480, 38), (1397, 35)), ((507, 74), (1372, 70)), ((555, 85), (1325, 82)), ((605, 92), (1280, 85)))
  for s in (1, -1) {
    for (i, l) in lines.enumerate() {
      let sp = smooth-path(l.map(t => q(t.at(0), t.at(1), s)), samples: 6)
      pline(sp, st: fig-thin-stroke)
      let (a1, a2) = arrows.at(i)
      arrow-at(sp, q(a1.at(0), a1.at(1), s), len: 0.8)
      arrow-at(sp, q(a2.at(0), a2.at(1), s), len: 0.8)
    }
  }
})

// 30-30b：电流天平电路（p.565）。
#let fig-30-30b() = fig-canvas(144, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 10, (580 - y) / 10)
  let zz(x1, x2, y) = zigzag(x1 / 10, x2 / 10, (580 - y) / 10, amp: 1.1, teeth: 4)
  let circ(x, y, r) = cetz.draw.circle(p(x, y), radius: r / 10, stroke: fig-stroke)
  // 线圈
  for y in (120, 150, 180) { ell(p(224, y).at(0), p(224, y).at(1), 1.3, 1.0, st: fig-stroke) }
  pline((p(210, 90), p(210, 102)))
  pline((p(210, 90), p(645, 90)))
  pline((p(210, 198), p(210, 225), p(420, 225), p(420, 190)))
  arw(p(420, 205), p(420, 182))
  zz(360, 455, 178)
  pline((p(455, 178), p(895, 178), p(900, 170), p(905, 178), p(1295, 178)))
  // 上方电流表
  circ(707, 88, 38)
  lab(p(707, 90), [A])
  lab(p(650, 70), [−]); lab(p(765, 70), [+])
  lab(p(710, 35), [ammeter])
  pline((p(745, 88), p(1275, 88)))
  circ(1297, 88, 11); circ(1297, 172, 11)
  lab(p(1270, 68), [+]); lab(p(1272, 195), [−])
  cetz.draw.circle(p(897, 88), radius: 0.5, fill: fig-ink, stroke: none)
  pline((p(897, 88), p(897, 170)))
  pline((p(897, 185), p(897, 257)))
  // 下方电流表
  circ(900, 295, 38)
  lab(p(900, 297), [A])
  lab(p(878, 208), [+]); lab(p(880, 352), [−])
  lab(p(805, 283), [ammeter])
  pline((p(897, 333), p(897, 357), p(240, 357), p(240, 282)))
  // 回路与第二个变阻器
  pline((p(210, 282), p(210, 412), p(413, 412)))
  pline((p(210, 282), p(240, 282)))
  arw(p(413, 412), p(413, 458))
  zz(360, 455, 468)
  pline((p(455, 468), p(1015, 468), p(1015, 172)))
  cetz.draw.circle(p(1015, 172), radius: 0.5, fill: fig-ink, stroke: none)
  // 标注
  arw(p(330, 70), p(282, 70))
  lab(p(346, 70), [$I$])
  arw(p(330, 335), p(286, 335))
  lab(p(350, 335), [$I'$])
  lab(p(150, 155), [coil])
  lab(p(150, 350), [loop])
  lab(p(410, 140), [variable resistor])
  lab(p(410, 500), [variable resistor])
  lab(p(1190, 155), [current supply])
  lab(p(225, 258), [$l'$])
  pline((p(210, 245), p(210, 272)), st: fig-thin-stroke)
  pline((p(240, 245), p(240, 272)), st: fig-thin-stroke)
  arw(p(165, 258), p(208, 258))
  arw(p(290, 258), p(242, 258))
})

// 30-31：两个互相垂直的等半径圆线圈（p.567）。
#let fig-30-31() = fig-canvas(100, 96, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 5, (480 - y) / 5)
  // 坐标取自扫描 p.567（200 dpi 像素）：球面圆心与环形线圈椭圆同心 (152, 258)
  let c = p(152, 258)
  ell(c.at(0), c.at(1), 175 / 5, 174 / 5, st: fig-stroke)
  ell(c.at(0), c.at(1), 175 / 5, 73 / 5, st: fig-stroke)
  lab(p(138, 255), [O])
  cetz.draw.circle(p(153, 263), radius: 0.15, fill: fig-ink, stroke: none)
  arw(p(325, 174), p(269, 106))
  lab(p(324, 124), [$I_1$])
  arw(p(98, 334), p(194, 332))
  lab(p(146, 357), [$I_2$])
  pline(smooth-path((p(311, 210), p(336, 200), p(369, 190), p(403, 184)), samples: 5))
  pline(smooth-path((p(318, 224), p(347, 214), p(380, 205), p(404, 204)), samples: 5))
  pline(smooth-path((p(297, 286), p(314, 300), p(336, 314), p(364, 326)), samples: 5))
  pline(smooth-path((p(307, 281), p(316, 306), p(336, 327), p(364, 338)), samples: 5))
})

// 30-32：螺线管中的电流元与电流天平（p.567）。
#let fig-30-32() = fig-canvas(138, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 p.567 的 200 dpi 像素（1 单位 = 7.8 px）
  let p(x, y) = ((x - 440) / 7.8, (1860 - y) / 7.8)
  let tl = fig-thin-stroke
  // 螺线管：一串窄椭圆，轴线向右上倾斜
  for k in range(0, 50) {
    let x = 800 + k * 13
    let t = (x - 800) / 636
    let yc = 1666 - 46 * t
    let ry = 62 - 4 * t
    let c = p(x, yc)
    ell(c.at(0), c.at(1), 0.7, ry / 7.8, st: tl)
  }
  pline((p(800, 1604), p(1000, 1593), p(1200, 1578), p(1436, 1562)), st: tl)
  pline((p(800, 1729), p(1000, 1712), p(1300, 1687), p(1436, 1680)), st: tl)
  // 导入的粗导线
  pline(smooth-path((p(796, 1484), p(797, 1540), p(795, 1600), p(792, 1652)), samples: 5))
  pline(smooth-path((p(1461, 1474), p(1463, 1560), p(1457, 1625), p(1446, 1668)), samples: 5))
  // 天平臂
  pline((p(450, 1684), p(805, 1657), p(800, 1680), p(459, 1709), p(450, 1700), p(450, 1684)))
  pline((p(452, 1693), p(795, 1672)), st: tl)
  pline(smooth-path((p(646, 1662), p(700, 1652), p(760, 1650), p(780, 1658)), samples: 5), st: tl)
  // 线框 CD
  pline((p(805, 1655), p(980, 1642), p(1102, 1632), p(1133, 1652)))
  pline((p(805, 1675), p(1136, 1655)))
  pline((p(805, 1669), p(1136, 1649)), st: tl)
  arw(p(1133, 1643), p(1286, 1631))
  lab(p(1209, 1620), [$arrow(bold(B))$])
  lab(p(1092, 1620), [$C$])
  lab(p(1122, 1679), [$D$])
  // 砝码
  pline((p(450, 1700), p(450, 1774)), st: tl)
  pline((p(442, 1774), p(464, 1774), p(464, 1802), p(442, 1802), p(442, 1774)))
  lab(p(486, 1784), [$m$])
  // 电流导线
  pline(smooth-path((p(631, 1706), p(615, 1750), p(583, 1837)), samples: 5), st: tl)
  pline(smooth-path((p(792, 1687), p(786, 1709), p(742, 1712), p(699, 1721), p(667, 1746), p(649, 1777), p(630, 1827), p(614, 1865)), samples: 5), st: tl)
  arw(p(651, 1821), p(668, 1777))
  lab(p(750, 1804), [$I = 1$ amp])
  arw(p(779, 1568), p(783, 1518))
  lab(p(760, 1554), [$I$])
})

// 30-33：弹簧秤悬挂线圈置于马蹄形磁铁极间（p.568）。
#let fig-30-33() = fig-canvas(100, 160, width: 52%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 6.6, (1060 - y) / 6.6)
  // 底板与立杆
  pline((p(50, 960), p(160, 880), p(590, 880), p(520, 960), p(50, 960)))
  pline((p(50, 960), p(50, 980), p(520, 980), p(520, 960)), st: fig-thin-stroke)
  pline((p(520, 960), p(590, 880), p(590, 905), p(520, 980)), st: fig-thin-stroke)
  pline((p(185, 70), p(185, 900)))
  pline((p(212, 70), p(212, 900)))
  pline((p(185, 70), p(198, 62), p(212, 70)), st: fig-thin-stroke)
  // 横杆
  pline((p(68, 242), p(470, 242)))
  pline((p(68, 262), p(470, 262)))
  pline((p(68, 242), p(60, 252), p(68, 262)), st: fig-thin-stroke)
  // 弹簧秤与环
  pline((p(300, 270), p(342, 270), p(350, 400), p(318, 440), p(290, 430), p(300, 270)))
  for y in range(305, 390, step: 12) { pline((p(312, y), p(335, y)), st: fig-thin-stroke) }
  cetz.draw.circle(p(322, 252), radius: 0.9, stroke: fig-stroke)
  cetz.draw.circle(p(335, 478), radius: 1.2, stroke: fig-stroke)
  pline((p(335, 440), p(335, 465)))
  // 线圈
  pline((p(300, 495), p(300, 770), p(372, 770), p(368, 495)), st: 3pt)
  pline((p(310, 495), p(310, 770)), st: fig-thin-stroke)
  pline((p(358, 495), p(358, 770)), st: fig-thin-stroke)
  // 磁铁块
  pline((p(215, 710), p(285, 700), p(465, 700), p(465, 870), p(355, 930), p(215, 930), p(215, 710)))
  pline((p(215, 710), p(285, 720), p(465, 720)), st: fig-thin-stroke)
  pline((p(465, 700), p(465, 870)))
  pline((p(335, 710), p(335, 790), p(355, 790), p(355, 830), p(260, 830), p(260, 790), p(285, 790), p(285, 720)))
  pline((p(335, 720), p(355, 720), p(355, 830)), st: fig-thin-stroke)
  lab(p(248, 768), [N])
  lab(p(402, 768), [S])
  // 电路
  pline(smooth-path((p(355, 468), p(420, 450), p(500, 440), p(545, 540), p(515, 640), p(510, 790)), samples: 5), st: fig-thin-stroke)
  pline(smooth-path((p(345, 495), p(430, 500), p(480, 540), p(495, 700), p(510, 790)), samples: 5), st: fig-thin-stroke)
  pline((p(480, 800), p(620, 800), p(620, 840), p(480, 850), p(480, 800)))
  pline((p(520, 790), p(540, 790)), st: fig-thin-stroke)
  pline((p(582, 790), p(582, 740)))
  cetz.draw.circle(p(582, 705), radius: 2.3, stroke: fig-stroke)
  lab(p(582, 707), [A])
  pline((p(582, 668), p(582, 600)))
  arw(p(582, 640), p(582, 590))
  zigzag(530 / 6.6, 628 / 6.6, (1060 - 580) / 6.6, amp: 1.1, teeth: 4)
})

// 30-34：导线两次穿过方框（p.569）。
#let fig-30-34() = fig-canvas(100, 44, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = ((x - 80) / 6, (270 - y) / 6)
  pline((p(90, 125), p(410, 125)))
  arw(p(90, 125), p(160, 125))
  pline((p(90, 175), p(410, 175)))
  arw(p(250, 175), p(160, 175))
  pline(smooth-path((p(410, 125), p(500, 128), p(548, 150), p(500, 172), p(410, 175)), samples: 6))
  pline(smooth-path((p(310, 118), p(330, 85), p(365, 75), p(400, 100), p(415, 150), p(395, 200), p(360, 232), p(325, 215), p(300, 175), p(298, 145), p(318, 118)), samples: 6))
  lab(p(230, 70), [$I = 10$ amps])
})

// 30-35：两条平行长直导线的磁场（p.569）。
#let fig-30-35() = fig-canvas(128, 80, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 5, (400 - y) / 5)
  pline((p(15, 120), p(560, 120)), st: 1.2pt)
  pline((p(15, 263), p(560, 263)), st: 1.2pt)
  arw(p(410, 90), p(560, 90))
  lab(p(480, 66), [$I_1 = 10$ amps])
  arw(p(410, 290), p(560, 290))
  lab(p(490, 318), [$I_2 = 20$ amps])
  for (y, t) in ((48, [P]), (190, [Q]), (337, [R])) {
    cetz.draw.circle(p(222, y), radius: 0.35, fill: fig-ink, stroke: none)
  }
  lab(p(200, 45), [P]); lab(p(198, 190), [Q]); lab(p(203, 337), [R])
  dbl(p(222, 52), p(222, 118))
  dbl(p(222, 122), p(222, 186))
  dbl(p(222, 194), p(222, 261))
  dbl(p(222, 266), p(222, 332))
  lab(p(262, 83), [5 cm]); lab(p(262, 155), [5 cm]); lab(p(262, 228), [5 cm]); lab(p(262, 297), [5 cm])
})

// 30-36：直导线电流与匀强磁场的合成（p.569）。
#let fig-30-36() = fig-canvas(128, 112, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 5, (600 - y) / 5)
  for (x, y) in ((82, 155), (150, 155), (220, 155), (295, 150), (367, 155), (437, 160), (510, 152)) { arw(p(x, 530), p(x, y)) }
  lab(p(290, 98), [$arrow(bold(B)) = 10^(-3) thin frac("newtons", "amp. meter")$])
  pline((p(38, 318), p(548, 318)), st: 1.2pt)
  pline(smooth-path((p(38, 318), p(18, 400), p(15, 440), p(30, 490)), samples: 5), st: fig-thin-stroke)
  pline(smooth-path((p(548, 318), p(556, 380), p(545, 425), p(500, 470), p(450, 497)), samples: 5), st: fig-thin-stroke)
  arw(p(480, 488), p(525, 455))
  lab(p(500, 520), [$I = 100$ amps])
  let c = p(262, 320)
  ell(c.at(0), c.at(1), 28 / 5, 75 / 5, st: fig-stroke)
  arw(p(236, 285), p(240, 262))
  for (x, y) in ((262, 245), (290, 320), (262, 392), (232, 300)) { cetz.draw.circle(p(x, y), radius: 0.35, fill: fig-ink, stroke: none) }
  lab(p(265, 222), [P]); lab(p(310, 342), [Q]); lab(p(260, 415), [R]); lab(p(218, 285), [S])
  arw(p(290, 318), p(268, 276))
  lab(p(338, 282), [1 cm])
})

// 30-37：三条垂直纸面的电流与中心点 A（p.570）。
#let fig-30-37() = fig-canvas(100, 46, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p(x, y) = (x / 6, (280 - y) / 6)
  for (x, y) in ((330, 92), (90, 332), (572, 332)) { cetz.draw.circle(p(x, y), radius: 0.9, fill: fig-ink, stroke: none) }
  lab(p(322, 65), [$I_1$]); lab(p(88, 308), [$I_2$]); lab(p(572, 308), [$I_3$])
  cetz.draw.circle(p(330, 332), radius: 0.15, fill: fig-ink, stroke: none)
  lab(p(310, 322), [A])
  pline((p(350, 92), p(385, 92)), st: fig-thin-stroke)
  pline((p(350, 332), p(385, 332)), st: fig-thin-stroke)
  dbl(p(367, 94), p(367, 330))
  labw(p(367, 212), [2 cm])
  pline((p(92, 352), p(92, 380)), st: fig-thin-stroke)
  pline((p(330, 352), p(330, 380)), st: fig-thin-stroke)
  pline((p(574, 352), p(574, 380)), st: fig-thin-stroke)
  dbl(p(95, 367), p(328, 367))
  dbl(p(333, 367), p(572, 367))
  labw(p(215, 367), [2 cm]); labw(p(450, 367), [2 cm])
})

