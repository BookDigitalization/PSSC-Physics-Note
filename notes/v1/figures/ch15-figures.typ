// 第 15 章 CeTZ 矢量重绘。坐标均在原书扫描页上量得（150 dpi 或 200 dpi 的像素，见各图注释），再换算成 cm。
// 脉冲形状按页面图上读出的宽度、高度、峰位用光滑函数近似；叠加图中的“合成曲线”是按叠加原理由两个分量实际相加算出的。
#import "@preview/cetz:0.4.2": canvas, draw

#let lw = 0.8pt
#let thin = 0.45pt
#let fs = 8.5pt
#let dsh = (dash: "dashed", paint: black, thickness: 0.5pt)

// 空心大箭头（原书用来表示脉冲传播方向）；p 为箭尾中点，dir = 1 向右，-1 向左，单位 cm
#let oarrow(p, dir: 1, len: 0.95, hh: 0.17) = {
  import draw: *
  let (x, y) = p
  let sh = hh * 0.42
  let hd = len * 0.38
  let raw = ((0, sh), (len - hd, sh), (len - hd, hh), (len, 0), (len - hd, -hh), (len - hd, -sh), (0, -sh))
  let pts = raw.map(r => (x + dir * r.at(0), y + r.at(1)))
  line(..pts, close: true, fill: white, stroke: 0.6pt)
}

// 在 [a,b] 上取 n+1 个点，返回 (x, f(x)) 序列
#let samp(f, a, b, n: 80) = range(n + 1).map(i => { let x = a + (b - a) * i / n; (x, f(x)) })

// 偏斜脉冲：支撑 [x0, x0+w]，峰高 h（向上为正），峰位在 u = p（占宽度的比例）
#let skew(x, x0, w, h, p) = {
  let u = (x - x0) / w
  if u <= 0 or u >= 1 { 0 } else {
    let a = calc.ln(0.5) / calc.ln(p)
    h * calc.sin(calc.pi * calc.pow(u, a))
  }
}

// ---------- 图 15-3 下方的示意图：自右向左传播的脉冲与弹簧各部分的运动（200 dpi 局部像素）----------
#let fig-15-3-diagram() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0127
  let q(x, y) = (x * s, -y * s)
  set-style(stroke: lw)
  let h(x) = { let u = (x - 190) / 380; if u <= 0 or u >= 1 { 0 } else { 48 * calc.pow(calc.sin(calc.pi * u), 2) } }
  line(q(10, 100), q(190, 100))
  line(..samp(x => 100 - h(x), 190, 570).map(p => q(..p)))
  line(q(570, 100), q(645, 100))
  let ar = (mark: (end: ">", fill: black, scale: 0.55), stroke: 0.9pt)
  // 左半（向上）
  for (x, l) in ((207, 12), (232, 22), (256, 32), (280, 36), (303, 36)) {
    line(q(x, 100 - h(x) + l), q(x, 100 - h(x) + 1), ..ar)
  }
  // 右半（向下）
  for (x, l) in ((380, 8), (408, 24), (438, 26), (470, 24), (500, 20)) {
    line(q(x, 100 - h(x) + 1), q(x, 100 - h(x) + l), ..ar)
  }
  oarrow(q(525, 27), dir: -1, len: 1.1)
})

// ---------- 图 15-4：自左向右传播的脉冲（200 dpi 局部像素）----------
#let fig-15-4() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0127
  let q(x, y) = (x * s, -y * s)
  set-style(stroke: lw)
  // 半椭圆脉冲，支撑 [110, 510]，峰高 129
  let h(x) = { let u = (x - 110) / 400; if u <= 0 or u >= 1 { 0 } else { 129 * calc.sqrt(1 - calc.pow(2 * u - 1, 2)) } }
  let d = 35
  line(q(18, 195), q(110, 195))
  line(..samp(x => 195 - h(x), 110, 510).map(p => q(..p)))
  line(q(510, 195), q(625, 195))
  // 稍后的位置（虚线）
  line(..samp(x => 195 - h(x - d), 110 + d, 510 + d).map(p => q(..p)), stroke: dsh)
  line(q(110, 195), q(110 + d, 195), stroke: dsh)
  line(q(510, 195), q(510 + d, 195), stroke: dsh)
  let ar = (mark: (end: ">", fill: black, scale: 0.5), stroke: 0.8pt)
  for x in (140, 175, 208, 240) {
    line(q(x, 195 - h(x) + 2), q(x, 195 - h(x - d) - 2), ..ar)
  }
  for x in (398, 430, 462, 495) {
    line(q(x, 195 - h(x) - 2), q(x, 195 - h(x - d) + 2), ..ar)
  }
  oarrow(q(95, 22), len: 1.1)
  content(q(95, 72), text(size: fs)[脉冲], anchor: "east", padding: 3pt)
  line(q(118, 68), q(178, 98), mark: (end: ">", fill: black, scale: 0.45), stroke: 0.5pt)
  content(q(560, 28), text(size: fs)[稍后的同一脉冲], anchor: "center")
  line(q(555, 62), q(523, 170), mark: (end: ">", fill: black, scale: 0.45), stroke: 0.5pt)
})

// ---------- 图 15-6：两个脉冲的叠加（150 dpi 页面像素，原书 PDF 280）----------
#let fig-15-6() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0150
  let q(x, y) = ((x - 760) * s, -(y - 160) * s)
  set-style(stroke: lw)
  let base = (250, 428, 608, 755, 903, 1047)
  // A：向右传播，宽 178，高 51，峰在 0.7；B：向左传播，宽 150，高 30，峰在 0.3（A 的镜像形状）
  let aS = (800, 848, 896, 944, 976, 1020)
  let bS = (1020, 972, 924, 876, 844, 800)
  for k in range(6) {
    let y0 = base.at(k)
    let a0 = aS.at(k)
    let b0 = bS.at(k)
    let fa(x) = skew(x, a0, 178, 51, 0.7)
    let fb(x) = skew(x, b0, 150, 30, 0.3)
    let lo = calc.min(a0, b0)
    let hi = calc.max(a0 + 178, b0 + 150)
    line(q(760, y0), q(lo, y0), stroke: 1.6pt)
    line(q(hi, y0), q(1235, y0), stroke: 1.6pt)
    line(q(lo, y0), q(hi, y0), stroke: dsh)
    line(..samp(x => y0 - fa(x) - fb(x), lo, hi, n: 120).map(p => q(..p)))
    // 重叠区：分量（虚线）与竖线
    let ov0 = calc.max(a0, b0)
    let ov1 = calc.min(a0 + 178, b0 + 150)
    if k > 0 and k < 5 and ov1 > ov0 {
      line(..samp(x => y0 - fa(x), ov0, ov1, n: 30).map(p => q(..p)), stroke: dsh)
      line(..samp(x => y0 - fb(x), ov0, ov1, n: 30).map(p => q(..p)), stroke: dsh)
      let m = calc.max(2, calc.floor((ov1 - ov0) / 16))
      for i in range(m + 1) {
        let x = ov0 + (ov1 - ov0) * i / m
        line(q(x, y0), q(x, y0 - fa(x) - fb(x)), stroke: thin)
      }
    }
    if k == 5 {
      // 终态：不再重叠
    }
  }
  oarrow(q(808, 182), len: 1.0)
  oarrow(q(1178, 186), dir: -1, len: 1.0)
  oarrow(q(930, 965), dir: -1, len: 1.0)
  oarrow(q(1055, 970), len: 1.0)
})

// ---------- 图 15-8：两个相等、相反的脉冲的叠加（150 dpi，PDF 281）----------
#let fig-15-8() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0160
  let q(x, y) = ((x - 750) * s, -(y - 150) * s)
  set-style(stroke: lw)
  // (A) 基线 y = 265；脉冲 1 向上、峰在 925；脉冲 2 向下、谷在 1035；半宽 110
  let h1(x) = { let u = (x - 815) / 220; if u <= 0 or u >= 1 { 0 } else { 105 * calc.sin(calc.pi * u) } }
  let h2(x) = { let u = (x - 925) / 220; if u <= 0 or u >= 1 { 0 } else { -105 * calc.sin(calc.pi * u) } }
  let y0 = 265
  line(q(755, y0), q(815, y0), stroke: 1.6pt)
  line(q(1145, y0), q(1225, y0), stroke: 1.6pt)
  line(q(815, y0), q(1145, y0), stroke: dsh)
  line(q(925, y0), q(1035, y0), stroke: thin)
  line(..samp(x => y0 - h1(x), 815, 1035).map(p => q(..p)), stroke: dsh)
  line(..samp(x => y0 - h2(x), 925, 1145).map(p => q(..p)), stroke: dsh)
  line(..samp(x => y0 - h1(x) - h2(x), 815, 1145, n: 120).map(p => q(..p)))
  for x in (815, 925, 1035, 1145) { line(q(x, 158), q(x, 328), stroke: thin) }
  content(q(762, 252), text(size: fs, weight: "bold")[A], anchor: "south")
  oarrow(q(778, 180), len: 1.0)
  oarrow(q(1185, 352), dir: -1, len: 1.0)
  // (B) 基线 y = 497，完全抵消的瞬间
  let y1 = 497
  let g(x) = { let u = (x - 880) / 210; if u <= 0 or u >= 1 { 0 } else { 100 * calc.sin(calc.pi * u) } }
  line(q(752, y1), q(1225, y1), stroke: 1.6pt)
  line(..samp(x => y1 - g(x), 880, 1090).map(p => q(..p)), stroke: dsh)
  line(..samp(x => y1 + g(x), 880, 1090).map(p => q(..p)), stroke: dsh)
  line(q(985, 385), q(985, 607), stroke: thin)
  content(q(762, 484), text(size: fs, weight: "bold")[B], anchor: "south")
  // 虚线空心箭头
  let darrow(p, dir) = {
    let (x, y) = p
    let len = 1.0
    let hh = 0.17
    let sh = hh * 0.42
    let hd = len * 0.38
    let raw = ((0, sh), (len - hd, sh), (len - hd, hh), (len, 0), (len - hd, -hh), (len - hd, -sh), (0, -sh))
    let pts = raw.map(r => (x + dir * r.at(0), y + r.at(1)))
    line(..pts, close: true, fill: white, stroke: (dash: (3pt, 2pt), paint: black, thickness: 0.6pt))
  }
  darrow(q(778, 432), 1)
  darrow(q(1185, 558), -1)
})

// ---------- 图 15-9：两个不对称的、形状相似的脉冲的叠加（150 dpi，PDF 282）----------
#let fig-15-9() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0150
  let q(x, y) = ((x - 185) * s, -(y - 130) * s)
  set-style(stroke: lw)
  let base = (222, 385, 548, 712, 875)
  let aS = (218, 300, 318, 345, 420)
  // A：向上、峰在 0.65、宽 204、高 74；B 是 A 关于 P（x = 420）的镜像并取负
  for k in range(5) {
    let y0 = base.at(k)
    let a0 = aS.at(k)
    let fa(x) = skew(x, a0, 204, 74, 0.65)
    let fb(x) = -skew(840 - x, a0, 204, 74, 0.65)
    let lo = calc.min(a0, 636 - a0)
    let hi = calc.max(a0 + 204, 840 - a0)
    line(q(188, y0), q(lo, y0), stroke: 1.6pt)
    line(q(hi, y0), q(655, y0), stroke: 1.6pt)
    line(q(lo, y0), q(hi, y0), stroke: dsh)
    line(..samp(x => y0 - fa(x) - fb(x), lo, hi, n: 140).map(p => q(..p)))
    let ov0 = calc.max(a0, 636 - a0)
    let ov1 = calc.min(a0 + 204, 840 - a0)
    if k > 0 and k < 4 {
      line(..samp(x => y0 - fa(x), ov0, ov1, n: 40).map(p => q(..p)), stroke: dsh)
      line(..samp(x => y0 - fb(x), ov0, ov1, n: 40).map(p => q(..p)), stroke: dsh)
      let m = calc.max(2, calc.floor((ov1 - ov0) / 22))
      for i in range(m + 1) {
        let x = ov0 + (ov1 - ov0) * i / m
        line(q(x, y0 - fa(x)), q(x, y0 - fb(x)), stroke: thin)
      }
    }
  }
  // 点 P 所在的竖线
  line(q(420, 130), q(420, 948), stroke: thin)
  content(q(432, 174), text(size: fs, weight: "bold")[P], anchor: "west")
  oarrow(q(205, 165), len: 1.0)
  oarrow(q(572, 282), dir: -1, len: 1.0)
  oarrow(q(426, 823), len: 1.0)
  oarrow(q(448, 925), dir: -1, len: 1.0)
})

// ---------- 图 15-14：向右传播的脉冲（习题 6）（150 dpi，PDF 287）----------
#let fig-15-14() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0150
  let q(x, y) = ((x - 195) * s, -(y - 1000) * s)
  set-style(stroke: lw)
  let y0 = 1093
  let f(x) = { let u = (x - 245) / 390; if u <= 0 or u >= 1 { 0 } else if u < 0.5 { 55 * calc.sin(2 * calc.pi * u) } else { 65 * calc.sin(2 * calc.pi * u) } }
  line(q(198, y0), q(245, y0))
  line(..samp(x => y0 - f(x), 245, 635).map(p => q(..p)))
  line(q(635, y0), q(680, y0))
  oarrow(q(213, 1022), len: 1.0)
})

// ---------- 图 15-15：习题 9 的两个相等脉冲（150 dpi，PDF 287）----------
#let fig-15-15() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0150
  let q(x, y) = ((x - 755) * s, -(y - 470) * s)
  set-style(stroke: lw)
  let hump(x, x0, w, h) = { let u = (x - x0) / w; if u <= 0 or u >= 1 { 0 } else { h * calc.sin(calc.pi * u) } }
  let ya = 590
  line(q(758, ya), q(825, ya))
  line(..samp(x => ya - hump(x, 825, 215, 105), 825, 1040).map(p => q(..p)))
  line(q(1040, ya), q(1228, ya))
  oarrow(q(780, 497), len: 1.0)
  let yb = 738
  line(q(758, yb), q(930, yb))
  line(..samp(x => yb - hump(x, 930, 210, 104), 930, 1140).map(p => q(..p)))
  line(q(1140, yb), q(1228, yb))
  oarrow(q(1195, 655), dir: -1, len: 1.0)
})

// ---------- 图 15-16：习题 12 的脉冲（150 dpi，PDF 287）----------
#let fig-15-16() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0150
  let q(x, y) = ((x - 755) * s, -(y - 1370) * s)
  set-style(stroke: lw)
  let y0 = 1435
  line(q(758, y0), q(880, y0))
  line(..samp(x => y0 - skew(x, 880, 230, 50, 0.8), 880, 1110).map(p => q(..p)))
  line(q(1110, y0), q(1228, y0))
  oarrow(q(1125, 1392), len: 1.0)
})

// ---------- 图 15-18：习题 19 的绳上脉冲（200 dpi 局部像素，PDF 288 右栏）----------
#let fig-15-18() = canvas(length: 1cm, {
  import draw: *
  let s = 0.0127
  let q(x, y) = (x * s, -y * s)
  set-style(stroke: lw)
  let lab(x, y, t) = content(q(x, y), text(size: 7pt)[#t], anchor: "east")
  // (a)
  let ya = 93
  line(q(28, ya), q(185, ya))
  line(..samp(x => ya - skew(x, 185, 85, 33, 0.7), 185, 270).map(p => q(..p)))
  line(q(270, ya), q(663, ya))
  oarrow(q(190, 45), len: 1.0)
  lab(26, 66, [(a)])
  // (b)
  let yb = 176
  let fb(x) = skew(x, 185, 105, 18, 0.35) + skew(x, 290, 165, 30, 0.8)
  line(q(28, yb), q(185, yb))
  line(..samp(x => yb - fb(x), 185, 455, n: 140).map(p => q(..p)))
  line(q(455, yb), q(663, yb))
  oarrow(q(245, 142), dir: -1, len: 1.0)
  oarrow(q(372, 129), len: 1.0)
  lab(26, 150, [(b)])
  // (c)：左端的反射小脉冲、中部凹陷、右端的透射小脉冲
  let yc = 258
  let fc(x) = skew(x, 75, 105, 21, 0.3) - skew(x, 180, 320, 18, 0.45) + skew(x, 500, 110, 10, 0.75) + 0
  line(q(28, yc), q(75, yc))
  line(..samp(x => yc - fc(x), 75, 610, n: 200).map(p => q(..p)))
  line(q(610, yc), q(663, yc))
  oarrow(q(165, 227), dir: -1, len: 1.0)
  oarrow(q(528, 230), len: 1.0)
  oarrow(q(397, 296), dir: -1, len: 1.0)
  lab(26, 233, [(c)])
})
