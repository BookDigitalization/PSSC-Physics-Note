// 第 18 章 CeTZ 矢量重绘。图 18-1、18-8…18-12、18-16…18-21。
// 坐标均在原书扫描页上量取（薄膜图用放大 2 倍的像素坐标再除以 55 换算成 cm）。
// 这些是示意图，位置与比例按页面图量取；图中文字为真文字，符号照原书。
#import "@preview/cetz:0.4.2": canvas, draw

#let lw = 0.7pt
#let fs = 8.5pt
#let _ah = (end: ">", fill: black, scale: 0.55)
#let _ah2 = (start: ">", end: ">", fill: black, scale: 0.55)

// ---------- 图 18-1：两个光源与屏 ----------
#let fig-18-1() = canvas(length: 1cm, {
  import draw: *
  set-style(stroke: lw)
  // S1、S2 两点，间距 d
  circle((0, 0.2), radius: 0.07, fill: white, stroke: 0.6pt)
  circle((0, -0.2), radius: 0.07, fill: white, stroke: 0.6pt)
  content((0.25, 0.42), text(size: fs)[$S_1$], anchor: "west")
  content((0.25, -0.45), text(size: fs)[$S_2$], anchor: "west")
  // d 的标注：两条虚线与两个箭头
  line((-0.7, 0.2), (-0.1, 0.2), stroke: (dash: "dashed", paint: black, thickness: 0.5pt))
  line((-0.7, -0.2), (-0.1, -0.2), stroke: (dash: "dashed", paint: black, thickness: 0.5pt))
  line((-0.4, 0.75), (-0.4, 0.22), mark: _ah)
  line((-0.4, -0.75), (-0.4, -0.22), mark: _ah)
  content((-1.0, 0), text(size: fs, style: "italic")[d])
  // L
  line((0.25, 0), (3.1, 0), mark: (start: ">", fill: black, scale: 0.8))
  line((4.1, 0), (7.1, 0), mark: (end: ">", fill: black, scale: 0.8))
  content((3.6, 0), text(size: fs, style: "italic")[L])
  // 屏
  line((7.2, 1.7), (7.2, -2.0), stroke: 2.6pt)
  content((6.7, -1.5), text(size: fs)[screen], anchor: "east")
})

// ---------- 缝上的点光源行（供 18-8…18-11） ----------
// w：缝宽（cm）；n：点数；gaps：不画点的位置（x 坐标，使点分组）
#let _slit-row(w, n, ext-l: 1.3, ext-r: 2.6, gaps: ()) = {
  import draw: *
  line((-ext-l, 0), (0, 0), stroke: 2.2pt)
  line((w, 0), (w + ext-r, 0), stroke: 2.2pt)
  for i in range(n) {
    let x = w * i / (n - 1)
    let skip = gaps.any(g => calc.abs(x - g) < w / (n - 1) * 0.5)
    if not skip { circle((x, 0), radius: 0.065, fill: black, stroke: none) }
  }
}

// w 的标注：下方双箭头，中间字母 w
#let _w-dim(w, y) = {
  import draw: *
  line((0, y + 0.3), (0, y - 0.3), stroke: lw)
  line((w, y + 0.3), (w, y - 0.3), stroke: lw)
  line((0.02, y), (w / 2 - 0.3, y), mark: (start: ">", fill: black, scale: 0.5), stroke: lw)
  line((w / 2 + 0.3, y), (w - 0.02, y), mark: (end: ">", fill: black, scale: 0.5), stroke: lw)
  content((w / 2, y), text(size: fs, style: "italic")[w])
}

// ---------- 图 18-8：远处点 P 的光线几乎平行 ----------
#let fig-18-8() = canvas(length: 1cm, {
  import draw: *
  set-style(stroke: lw)
  let w = 6
  let th = 10deg
  let s = calc.sin(th)
  let c = calc.cos(th)
  _slit-row(w, 25)
  // 中心线（虚线，从 B 向上）
  line((w / 2, 0.1), (w / 2, 7.4), stroke: (dash: "dashed", paint: black, thickness: 0.6pt))
  content((w / 2 - 0.3, 3.9), angle: 90deg, text(size: fs)[center line])
  // 三条光线：A、B、C 出发，方向与中心线夹角 θ
  for x0 in (0, w / 2, w) {
    line((x0, 0.1), (x0 + 8 * s, 0.1 + 8 * c), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.5pt)
  }
  content((w / 2 + 8 * s + 0.4, 8.0), text(size: fs)[to P])
  // 波前：从 C 向左上，与 A 出发的光线垂直（垂足 F 在 A 光线上）
  let f = (w * s * s, w * s * c)
  line((w, 0), (f.at(0) - 0.4 * c, f.at(1) + 0.4 * s), stroke: lw)
  let u = 0.28
  line((f.at(0) + u * s, f.at(1) + u * c), (f.at(0) + u * s + u * c, f.at(1) + u * c - u * s), stroke: 0.5pt)
  line((f.at(0) + u * c, f.at(1) - u * s), (f.at(0) + u * s + u * c, f.at(1) + u * c - u * s), stroke: 0.5pt)
  // θ：在 C 处，波前与缝线之间
  arc((w, 0), start: 180deg - 10deg, stop: 180deg, radius: 1.6, stroke: 0.5pt, anchor: "origin")
  content((w - 1.95, 0.35), text(size: fs)[$theta$])
  // 点名与 w
  content((0, -0.4), text(size: fs, style: "italic")[A])
  content((w / 2, -0.4), text(size: fs, style: "italic")[B])
  content((w, -0.4), text(size: fs, style: "italic")[C])
  _w-dim(w, -1.2)
  // θ（中心线与 B 光线之间）
  arc((w / 2, 0.1), start: 90deg - 10deg, stop: 90deg, radius: 3.2, stroke: 0.5pt, anchor: "origin")
  content((w / 2 + 0.35, 3.55), text(size: fs)[$theta$])
})

// ---------- 图 18-9：sin θ = λ/w 时，各光源的波互相抵消 ----------
#let fig-18-9() = canvas(length: 1cm, {
  import draw: *
  set-style(stroke: lw)
  let w = 6
  let th = 26deg
  let s = calc.sin(th)
  let c = calc.cos(th)
  let lam = w * s
  _slit-row(w, 22, ext-l: 0.9, ext-r: 1.4)
  line((w / 2, 0.15), (w / 2, 5.3), stroke: (dash: "dashed", paint: black, thickness: 0.6pt))
  content((w / 2 - 0.3, 3.5), angle: 90deg, text(size: fs)[center line])
  for x0 in (0, w / 2, w) {
    line((x0, 0.1), (x0 + 6 * s, 0.1 + 6 * c), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.5pt)
  }
  content((w / 2 + 6 * s + 0.5, 6.0), text(size: fs)[to P])
  // 波前：过 C 的直线，与 A 的光线垂直，垂足 F = A + λ(sinθ, cosθ)
  let F = (lam * s, lam * c)
  line((w, 0), (F.at(0) - 0.6 * c, F.at(1) + 0.6 * s), stroke: lw)
  // 直角记号（在 F 处）
  let u = 0.28
  line((F.at(0) + u * s, F.at(1) + u * c), (F.at(0) + u * s + u * c, F.at(1) + u * c - u * s), stroke: 0.5pt)
  line((F.at(0) + u * c, F.at(1) - u * s), (F.at(0) + u * s + u * c, F.at(1) + u * c - u * s), stroke: 0.5pt)
  // λ 与 ½λ 的标注：沿光线方向，偏在光线左侧
  let off = (-0.5 * c, 0.5 * s)
  line((off.at(0), off.at(1)), (F.at(0) + off.at(0), F.at(1) + off.at(1)), mark: _ah2, stroke: 0.5pt)
  content((off.at(0) - 0.3, F.at(1) / 2 + off.at(1) - 0.1), text(size: fs)[$lambda$])
  let Bf = (w / 2 + lam / 2 * s, lam / 2 * c)
  line((w / 2 + off.at(0), off.at(1)), (Bf.at(0) + off.at(0), Bf.at(1) + off.at(1)), mark: _ah2, stroke: 0.5pt)
  content((w / 2 + off.at(0) - 0.4, Bf.at(1) / 2 + off.at(1)), text(size: fs)[$1/2 lambda$])
  // θ 两处
  arc((w / 2, 0.1), start: 90deg - 26deg, stop: 90deg, radius: 2.4, stroke: 0.5pt, anchor: "origin")
  content((w / 2 + 0.45, 2.7), text(size: fs)[$theta$])
  arc((w, 0), start: 180deg - 26deg, stop: 180deg, radius: 1.1, stroke: 0.5pt, anchor: "origin")
  content((w - 1.45, 0.3), text(size: fs)[$theta$])
  // 标注
  content((0, -0.4), text(size: fs, style: "italic")[A])
  content((w / 2, -0.4), text(size: fs, style: "italic")[B])
  content((w, -0.4), text(size: fs, style: "italic")[C])
  content((1.9, -0.4), text(size: fs)[sources])
  // “first pair”：从 B 下方到 C 下方的弧形双箭头
  bezier((w / 2 + 0.1, -0.15), (w - 0.1, -0.15), (w / 2 + 0.8, -0.95), (w - 0.8, -0.95),
    mark: _ah2, stroke: 0.5pt)
  content((w - 1.6, -1.15), text(size: fs)[first pair])
  _w-dim(w, -1.9)
})

// ---------- 图 18-10 / 18-11：把缝上的光源分成若干段 ----------
// 取 λ/w = 0.45（与原书图中的几何一致）。k 个等分点出发的光线，到波前的距离依次为 (k-i)/k * w sinθ。
#let _wave-fig(th, starts, labels, intervals: false, w: 6, theta-mark: false) = {
  import draw: *
  set-style(stroke: lw)
  let s = calc.sin(th)
  let c = calc.cos(th)
  _slit-row(w, 25, ext-l: 0.8, ext-r: 1.4,
    gaps: if intervals { (w / 4, w / 2, 3 * w / 4) } else { (w / 3, 2 * w / 3) })
  // 波前：过 C，方向 (-cosθ, sinθ)
  for (i, x0) in starts.enumerate() {
    let d = (w - x0) * s            // 到波前的距离
    let L = d + 1.2                 // 光线总长（越过波前）
    line((x0, 0.1), (x0 + L * s, 0.1 + L * c), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.5pt)
    let m = (x0 + d * s / 2, d * c / 2)
    content((m.at(0) - 0.45 * c + 0.15, m.at(1) + 0.45 * s), text(size: fs)[#labels.at(i)])
  }
  // 波前线：从 C 到 A 光线的垂足再略延长
  let d0 = w * s
  let F = (d0 * s, d0 * c)
  line((w, 0), (F.at(0) - 0.35 * c, F.at(1) + 0.35 * s), stroke: lw)
  let u = 0.28
  line((F.at(0) + u * s, F.at(1) + u * c), (F.at(0) + u * s + u * c, F.at(1) + u * c - u * s), stroke: 0.5pt)
  line((F.at(0) + u * c, F.at(1) - u * s), (F.at(0) + u * s + u * c, F.at(1) + u * c - u * s), stroke: 0.5pt)
  if intervals {
    for i in range(5) {
      line((w * i / 4, -0.45), (w * i / 4, 0.0), stroke: lw)
    }
    for i in range(4) {
      content((w * (i + 0.5) / 4, -0.6), text(size: fs)[#(i + 1)])
    }
  } else {
    arc((w, 0), start: 180deg - th, stop: 180deg, radius: 1.0, stroke: 0.5pt, anchor: "origin")
    content((w - 1.35, 0.3), text(size: fs)[$theta$])
  }
  _w-dim(w, if intervals { -1.4 } else { -0.9 })
}

#let fig-18-10() = canvas(length: 1cm, {
  _wave-fig(64.2deg, (0, 1.5, 3, 4.5),
    ([$2 lambda$], [$3/2 lambda$], [$lambda$], [$1/2 lambda$]), intervals: true)
})

#let fig-18-11() = canvas(length: 1cm, {
  _wave-fig(42.5deg, (0, 2, 4),
    ([$3/2 lambda$], [$lambda$], [$1/2 lambda$]))
})

// ---------- 图 18-12：单缝衍射的强度分布 ----------
#let fig-18-12() = canvas(length: 1cm, {
  import draw: *
  set-style(stroke: lw)
  let sinc2(x) = if calc.abs(x) < 1e-6 { 1.0 } else { calc.pow(calc.sin(calc.pi * x) / (calc.pi * x), 2) }
  let H = 2.7
  let pts = ()
  let n = 520
  for i in range(n + 1) {
    let x = -5.2 + 10.4 * i / n
    pts.push((x, H * sinc2(x)))
  }
  line((-5.3, 0), (5.3, 0), stroke: 0.6pt)
  line(..pts, stroke: 1.0pt)
})

// ---------- 薄膜图（18-16…18-21）：坐标取自放大 2 倍的像素图，y 向下 ----------
#let _fp(x, y) = (x / 55, -y / 55)

// 薄膜：白色矩形（条带）
#let _strip(x0, y0, x1, y1) = {
  import draw: *
  rect(_fp(x0, y0), _fp(x1, y1), fill: luma(238), stroke: 0.6pt + luma(120))
}

// 线段，终点带箭头；mid=true 时箭头画在中点
#let _r(a, b, mid: false, thick: false, dash: none) = {
  import draw: *
  let st = if dash == none { (paint: black, thickness: if thick { 1.8pt } else { 0.8pt }) } else { (paint: black, thickness: 0.8pt, dash: dash) }
  if mid {
    let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
    line(_fp(..a), _fp(..m), mark: (end: ">", fill: black, scale: 0.75), stroke: st)
    line(_fp(..m), _fp(..b), stroke: st)
  } else {
    line(_fp(..a), _fp(..b), mark: (end: ">", fill: black, scale: 0.75), stroke: st)
  }
}

#let _txt(x, y, t, anchor: "center") = {
  import draw: *
  content(_fp(x, y), text(size: 9pt)[#t])
}

// 厚度标注：竖直双箭头，上下各一条横短线
#let _dimv(x, y0, y1, t, tx: auto) = {
  import draw: *
  line(_fp(x - 16, y0), _fp(x + 16, y0), stroke: 0.6pt)
  line(_fp(x - 16, y1), _fp(x + 16, y1), stroke: 0.6pt)
  let ym = (y0 + y1) / 2
  line(_fp(x, ym - 14), _fp(x, y0 + 2), mark: (end: ">", fill: black, scale: 0.45), stroke: 0.6pt)
  line(_fp(x, ym + 14), _fp(x, y1 - 2), mark: (end: ">", fill: black, scale: 0.45), stroke: 0.6pt)
  content(_fp(if tx == auto { x } else { tx }, ym), text(size: 9pt)[#t])
}

// 图 18-16：薄膜的两条最重要的反射光线 1、2
#let fig-18-16() = canvas(length: 1cm, {
  _strip(80, 195, 568, 258)
  _r((135, 30), (250, 190), thick: true, mid: true)
  _r((250, 190), (270, 260), thick: true)
  _r((270, 260), (365, 405), mid: true)
  _r((250, 190), (365, 30), mid: true)
  _r((270, 260), (292, 195))
  _r((292, 195), (400, 30), mid: true)
  _r((295, 200), (305, 245), dash: "dashed")
  _txt(368, 45, [1]); _txt(415, 45, [2])
})

// 图 18-17：极薄的膜
#let fig-18-17() = canvas(length: 1cm, {
  import draw: *
  _strip(150, 257, 552, 272)
  _r((247, 58), (285, 258), thick: true, mid: true)
  _r((285, 258), (315, 400), mid: true)
  _r((285, 258), (322, 58), mid: true)
  _r((287, 258), (330, 58))
  // λ 的标注（长度标尺）
  line(_fp(100, 107), _fp(145, 107), stroke: 0.6pt)
  line(_fp(100, 405), _fp(145, 405), stroke: 0.6pt)
  line(_fp(125, 245), _fp(125, 109), mark: (end: ">", fill: black, scale: 0.45), stroke: 0.6pt)
  line(_fp(125, 270), _fp(125, 403), mark: (end: ">", fill: black, scale: 0.45), stroke: 0.6pt)
  _txt(125, 257, [$lambda$])
  _txt(303, 65, [1]); _txt(347, 65, [2])
})

// 图 18-18：厚 λ/4 的膜
#let fig-18-18() = canvas(length: 1cm, {
  _strip(105, 207, 595, 275)
  _r((228, 32), (262, 208), thick: true, mid: true)
  _r((262, 208), (275, 272), thick: true, mid: true)
  _r((275, 272), (300, 412), mid: true)
  _r((262, 208), (297, 45), mid: true)
  _r((275, 272), (323, 30), mid: true)
  _dimv(75, 207, 275, [$1/4 lambda$], tx: 38)
  _txt(283, 35, [1]); _txt(340, 38, [2])
})

// 图 18-19：厚 λ/2 的膜
#let fig-18-19() = canvas(length: 1cm, {
  _strip(108, 217, 565, 360)
  _r((232, 35), (268, 213), thick: true, mid: true)
  _r((268, 213), (297, 357), thick: true, mid: true)
  _r((297, 357), (320, 495), mid: true)
  _r((268, 213), (298, 40), mid: true)
  _r((297, 357), (357, 40), mid: true)
  _dimv(75, 217, 358, [$1/2 lambda$], tx: 38)
  _txt(284, 47, [1]); _txt(370, 52, [2])
})

// 图 18-20：未反射的光线 a 与两次反射的光线 b 叠加（透射光）
#let fig-18-20() = canvas(length: 1cm, {
  _strip(92, 213, 570, 285)
  _r((258, 35), (293, 215), thick: true, mid: true)
  _r((293, 215), (330, 395), thick: true, mid: true)
  _r((293, 215), (308, 120))
  _r((305, 285), (322, 215), mid: true)
  _r((322, 215), (340, 120))
  _r((322, 215), (360, 395), dash: "dashed", mid: true)
  _txt(295, 130, [1]); _txt(352, 132, [2])
  _txt(312, 402, [a]); _txt(376, 402, [b])
})

// 图 18-21：厚 λ/2 的膜，透射光线 a 与两次反射光线 b 加强
#let fig-18-21() = canvas(length: 1cm, {
  _strip(145, 182, 585, 322)
  _r((258, 45), (312, 322), thick: true, mid: true)
  _r((312, 322), (333, 440), thick: true)
  _r((312, 322), (340, 185), mid: true)
  _r((340, 185), (388, 440), dash: "dashed", mid: true)
  _dimv(90, 182, 325, [$1/2 lambda$], tx: 52)
  _txt(313, 435, [a]); _txt(408, 435, [b])
})
