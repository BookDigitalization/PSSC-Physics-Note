// 第 12 章插图（CeTZ 重绘）：图 12-2、12-10、12-16 … 12-20、12-23 … 12-32
// 坐标取自扫描页 200 dpi 下的像素位置（x 向右、y 向下），经 mkp 换算为 cm（y 翻转）。
// 原书图中的灰底、白色光线（白线画在灰底上）在重绘中改为白底上的细黑/灰线；
// 凡与原图不完全一致的地方（近似）见各图上方注释。
#import "@preview/cetz:0.4.2": canvas, draw

#let fs = 8.5pt
#let ar = (end: ">", fill: black, scale: 0.5)
#let ar2 = (start: ">", end: ">", fill: black, scale: 0.5)
#let mkp(s) = (x, y) => (x * s, -y * s)
#let lw = 0.75pt
#let thick = 2.2pt
#let gray = luma(130)

// 抛物线 x = vx - (y - vy)^2 / (4 f)（开口向左），返回折线点（像素坐标）
#let para-pts(vx, vy, f, y0, y1, n: 60) = {
  let out = ()
  for i in range(n + 1) {
    let y = y0 + (y1 - y0) * i / n
    out.push((vx - calc.pow(y - vy, 2) / (4 * f), y))
  }
  out
}

// 射线 (x0,y0)+t(dx,dy)（dx,dy 为单位向量）与抛物线的交点及反射方向（像素坐标）
#let phit(vx, vy, f, x0, y0, dx, dy) = {
  let a = dy * dy / (4 * f)
  let u0 = y0 - vy
  let b = dx + u0 * dy / (2 * f)
  let c = x0 - vx + u0 * u0 / (4 * f)
  let t = if a == 0 { -c / b } else { (-b + calc.sqrt(b * b - 4 * a * c)) / (2 * a) }
  let hx = x0 + t * dx
  let hy = y0 + t * dy
  let nx = 1.0
  let ny = (hy - vy) / (2 * f)
  let nn = nx * nx + ny * ny
  let dn = dx * nx + dy * ny
  (hx, hy, dx - 2 * dn * nx / nn, dy - 2 * dn * ny / nn)
}

#let _rand(seed, n) = {
  let s = seed
  let out = ()
  for _ in range(n) {
    s = calc.rem(s * 1103515245 + 12345, 2147483648)
    out.push(s / 2147483648)
  }
  out
}

#let _hatch(dir) = tiling(size: (3.2pt, 3.2pt))[
  #if dir == "/" {
    place(line(start: (0pt, 3.2pt), end: (3.2pt, 0pt), stroke: 0.45pt))
  } else {
    place(line(start: (0pt, 0pt), end: (3.2pt, 3.2pt), stroke: 0.45pt))
  }
]

// ---------------------------------------------------------------- 图 12-2
// 近似：屏上的斑点是用伪随机点重画的（中心浓、向外渐稀），不是原图点阵的逐点复制。
#let fig-12-2() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 62)
  // 光源与障碍物
  circle(P(150, 195), radius: (60 / 62, 55 / 62), stroke: lw)
  circle(P(395, 200), radius: (32 / 62, 38 / 62), stroke: lw)
  arc(P(395, 200), anchor: "origin", start: -72deg, stop: 72deg, radius: (32 / 62, 38 / 62), stroke: 4pt)
  // 屏
  line(P(478, 38), P(630, 80), P(630, 380), P(478, 325), close: true, stroke: lw)
  // 光线：外切线（到 c、d）与交叉线（到 a、b）
  line(P(170, 143), P(395, 163), P(548, 178), stroke: lw)
  line(P(170, 248), P(395, 238), P(548, 228), stroke: lw)
  line(P(165, 248), P(395, 165), P(548, 108), stroke: lw)
  line(P(165, 143), P(395, 238), P(548, 302), stroke: lw)
  // 斑点
  let r = _rand(7, 6 * 700)
  for i in range(700) {
    let u = r.slice(6 * i, 6 * i + 6)
    let gx = (u.at(0) + u.at(1) + u.at(2) - 1.5) * 2
    let gy = (u.at(3) + u.at(4) + u.at(5) - 1.5) * 2
    circle(P(548 + gx * 24, 200 + gy * 46), radius: 0.013, fill: black, stroke: none)
  }
  circle(P(548, 200), radius: (18 / 62, 34 / 62), fill: black, stroke: none)
  // 标注
  content(P(548, 88), text(size: fs, style: "italic")[a])
  content(P(548, 322), text(size: fs, style: "italic")[b])
  content(P(615, 150), text(size: fs, style: "italic")[c])
  content(P(615, 262), text(size: fs, style: "italic")[d])
  line(P(600, 158), P(560, 178), stroke: 0.5pt, mark: ar)
  line(P(600, 252), P(562, 232), stroke: 0.5pt, mark: ar)
  content(P(420, 48), text(size: fs)[屏])
  line(P(445, 52), P(486, 68), stroke: 0.5pt, mark: ar)
  content(P(125, 105), text(size: fs)[光源])
  bezier(P(100, 118), P(95, 168), P(80, 140), stroke: 0.5pt, mark: ar)
  content(P(318, 300), text(size: fs)[障碍物])
  bezier(P(360, 292), P(397, 245), P(405, 295), stroke: 0.5pt, mark: ar)
})

// ---------------------------------------------------------------- 图 12-10
#let fig-12-10() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 62)
  let L = (312, 238)
  let M = (312, 443)
  let Hp = (52, 443)
  let H = (572, 443)
  // 阴影三角形
  line(P(..L), P(..M), P(..H), close: true, fill: _hatch("/"), stroke: none)
  line(P(..L), P(..M), P(..Hp), close: true, fill: _hatch("\\"), stroke: none)
  // 镜面
  rect(P(300, 50), P(320, 432), fill: _hatch("/"), stroke: lw)
  line(P(312, 432), P(312, 468), stroke: lw)
  // 法线、底线
  line(P(..L), P(575, 240), stroke: lw)
  line(P(..Hp), P(..H), stroke: lw)
  // 入射线 HL（带箭头）、反射线、虚线延长 H'L
  line(P(..H), P(..L), stroke: 1.8pt)
  line(P(450, 348), P(430, 332), stroke: 1.8pt, mark: (end: ">", fill: black, scale: 0.7))
  line(P(..L), P(565, 38), stroke: 1.8pt)
  line(P(500, 112), P(520, 96), stroke: 1.8pt, mark: (end: ">", fill: black, scale: 0.7))
  line(P(..Hp), P(..L), stroke: (thickness: 1.8pt, dash: "dashed"))
  // 角度弧与标注
  let rr = 125 / 62
  arc(P(..L), anchor: "origin", start: 0deg, stop: 38.3deg, radius: rr, stroke: 0.6pt, mark: ar2)
  arc(P(..L), anchor: "origin", start: -38.3deg, stop: 0deg, radius: rr, stroke: 0.6pt, mark: ar2)
  content(P(448, 185), text(size: fs, style: "italic")[r])
  content(P(448, 292), text(size: fs, style: "italic")[i])
  content(P(498, 418), text(size: fs, style: "italic")[1])
  content(P(150, 415), text(size: fs, style: "italic")[2])
  content(P(292, 228), text(size: fs)[$L$])
  content(P(40, 462), text(size: fs)[$H'$])
  content(P(293, 462), text(size: fs)[$M$])
  content(P(590, 462), text(size: fs)[$H$])
  // M 处直角
  line(P(312, 425), P(326, 425), P(326, 443), stroke: 0.5pt)
})

// ---------------------------------------------------------------- 图 12-16
// 近似：抛物线按 f≈205 像素、顶点在 x=617 取；反射线用精确的反射定律重算，因此与原图手绘线条略有出入。
#let fig-12-16() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 65)
  let vx = 617
  let vy = 238
  let f = 205
  let Fx = vx - f
  line(..para-pts(vx, vy, f, 22, 458).map(p => P(..p)), stroke: 3pt)
  for y in (47, 95, 142, 190, 238, 285, 333, 382, 430) {
    let hx = vx - calc.pow(y - vy, 2) / (4 * f)
    line(P(50, y), P(hx, y), stroke: 0.6pt + gray)
    line(P(110, y), P(125, y), stroke: 0.6pt + gray, mark: ar)
    if y != vy {
      let ex = Fx - (hx - Fx) * 0.5
      // 过焦点向外延长至 x = ex
      let k = (y - vy) / (hx - Fx)
      line(P(hx, y), P(Fx, vy), P(ex, vy + k * (ex - Fx)), stroke: 0.6pt + gray)
      let mx = (hx + Fx) / 2
      line(P(mx + 6, vy + k * (mx + 6 - Fx)), P(mx, vy + k * (mx - Fx)), stroke: 0.6pt + gray, mark: ar)
    }
  }
  circle(P(Fx, vy), radius: 0.03, fill: black, stroke: none)
  content(P(Fx - 4, vy + 18), text(size: fs, weight: "bold")[F])
})

// ---------------------------------------------------------------- 图 12-17
// 近似：原图白色光线（灰底上的白线）未重绘；抛物线按 f≈108 像素取，反射线按反射定律重算。
#let fig-12-17() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 80)
  let vx = 640
  let vy = 408
  let f = 108
  let Fx = vx - f
  line(..para-pts(vx, vy, f, 130, 690).map(p => P(..p)), stroke: 3.2pt)
  // A–F–B
  line(P(462, 85), P(Fx, vy), P(462, 740), stroke: 2pt)
  content(P(438, 82), text(size: fs)[$A$])
  content(P(438, 745), text(size: fs)[$B$])
  // 小球面镜（深灰），圆心在 F
  arc(P(Fx, vy), anchor: "origin", start: 120deg, stop: 240deg, radius: 36 / 80, stroke: 4pt + luma(90))
  for y in (217, 295, 373, 452, 528, 607) {
    let hx = vx - calc.pow(y - vy, 2) / (4 * f)
    line(P(100, y), P(hx, y), stroke: 0.7pt)
    line(P(250, y), P(235, y), stroke: 0.7pt, mark: ar)
    line(P(Fx, vy), P(hx, y), stroke: 0.7pt)
    let mx = Fx + (hx - Fx) * 0.6
    let my = vy + (y - vy) * 0.6
    line(P(mx - 4, my - 4 * (y - vy) / (hx - Fx)), P(mx, my), stroke: 0.7pt, mark: ar)
  }
  circle(P(Fx, vy), radius: 0.05, fill: black, stroke: none)
  content(P(Fx + 40, vy + 18), text(size: fs, weight: "bold")[F])
})

// ---------------------------------------------------------------- 图 12-18
// 近似：原图为白线灰底；平行光方向取 α≈13.5°，入射线 4 条（同原图），反射线由反射定律重算（抛物面顶点 (603,218)，焦点 (365,218)）。
#let fig-12-18() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 62)
  let vx = 603
  let vy = 218
  let f = 238
  let a = 13.5deg
  let dx = calc.cos(a)
  let dy = calc.sin(a)
  line(..para-pts(vx, vy, f, 82, 350).map(p => P(..p)), stroke: 3pt)
  // 轴（带缺口）
  for (xa, xb) in ((50, 186), (208, 308), (350, 462), (480, 600)) {
    line(P(xa, vy), P(xb, vy), stroke: lw)
  }
  for y0 in (28, 75, 120, 168) {
    let h = phit(vx, vy, f, 150, y0, dx, dy)
    line(P(150, y0), P(h.at(0), h.at(1)), stroke: 0.6pt + gray)
    line(P(190, y0 + 40 * dy / dx), P(200, y0 + 40 * dy / dx + 10 * dy / dx), stroke: 0.6pt + gray, mark: ar)
    let L = (h.at(0) - 275) / (-h.at(2))
    line(P(h.at(0), h.at(1)), P(275, h.at(1) + L * h.at(3)), stroke: 0.6pt + gray)
  }
  content(P(365, 238), text(size: fs, weight: "bold")[F])
  content(P(383, 302), text(size: fs, weight: "bold")[$I$])
  content(P(65, 232), text(size: fs)[轴])
  content(P(200, 200), text(size: fs)[$alpha$])
  line(P(215, 186), P(215, vy), stroke: lw)
  content(P(80, 58), text(size: fs)[指向星])
  line(P(175, 90), P(118, 72), stroke: 3pt, mark: (end: ">", fill: black, scale: 0.8))
})

// ---------------------------------------------------------------- 图 12-19
#let fig-12-19() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 62)
  let vx = 610
  let vy = 220
  let f = 240
  let t = 0.24
  line(..para-pts(vx, vy, f, 92, 358).map(p => P(..p)), stroke: 3pt)
  for (xa, xb) in ((40, 140), (155, 205), (240, 300), (320, 420), (435, 455), (470, 600)) {
    line(P(xa, vy), P(xb, vy), stroke: lw)
  }
  // 射线 1：入射到顶点，反射
  line(P(100, vy - t * 510), P(vx, vy), stroke: 0.7pt + gray)
  line(P(250, vy - t * 360), P(262, vy - t * 348), stroke: 0.7pt + gray, mark: ar)
  line(P(vx, vy), P(230, vy + t * 380), stroke: 0.7pt + gray, mark: ar)
  // 射线 2：过焦点，反射后平行于轴
  let Fx = 370
  let hx = vx - calc.pow(t * (vx - Fx), 2) / (4 * f) // 近似交点（x 方向小修正可忽略）
  let hy = vy + t * (hx - Fx)
  line(P(100, vy - t * (Fx - 100)), P(Fx, vy), P(hx, hy), stroke: 0.7pt + gray)
  line(P(160, vy - t * (Fx - 160)), P(172, vy - t * (Fx - 172)), stroke: 0.7pt + gray, mark: ar)
  line(P(hx, hy), P(150, hy), stroke: 0.7pt + gray)
  line(P(195, hy), P(185, hy), stroke: 0.7pt + gray, mark: ar)
  // 标注
  content(P(215, 205), text(size: fs)[$alpha$])
  line(P(228, 190), P(228, vy), stroke: lw)
  content(P(475, 205), text(size: fs)[$alpha$])
  line(P(487, 195), P(487, vy), stroke: lw)
  content(P(485, 238), text(size: fs)[$alpha$])
  line(P(500, 222), P(500, 248), stroke: lw)
  content(P(65, 238), text(size: fs)[轴])
  content(P(368, 243), text(size: fs, weight: "bold")[F])
  content(P(385, 303), text(size: fs, weight: "bold")[$I$])
})

// ---------------------------------------------------------------- 图 12-20
// 近似：原图为浅灰底上的白点；这里用深灰底白点（有细描边）表示，位置按放大后的扫描量取。
#let fig-12-20() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 75)
  rect(P(0, 25), P(580, 480), fill: luma(150), stroke: none)
  rect(P(580, 25), P(935, 480), fill: luma(150), stroke: none)
  line(P(580, 25), P(580, 480), stroke: 0.6pt + white)
  for (x, y) in ((68, 260), (194, 260), (340, 190), (340, 228), (130, 322), (556, 290), (558, 326)) {
    circle(P(x, y), radius: 0.11, fill: white, stroke: none)
  }
  for (x, y) in ((767, 197), (704, 257), (828, 256)) {
    circle(P(x, y), radius: 0.11, fill: white, stroke: none)
  }
  content(P(205, 88), text(size: fs, fill: white)[肉眼所见的星])
  content(P(705, 85), text(size: fs, fill: white)[照片上的星])
  content(P(195, 430), text(size: fs, fill: white)[(a)])
  content(P(705, 428), text(size: fs, fill: white)[(b)])
})

// ---------------------------------------------------------------- 图 12-23
// 近似：抛物面按 f=420 像素（顶点 (1345,215)、焦点 (925,215)）精确作图，原图中镜面曲率略有不同；
// 灯泡为简化线条。图中距离未按比例（与原图一致）。
#let _bulb(P, cx, cy, r, up) = {
  import draw: *
  // up=true：灯头朝下（物）；up=false：倒立（像）
  let s = if up { 1 } else { -1 }
  circle(P(cx, cy), radius: r / 100, stroke: 1.3pt)
  line(P(cx - 14, cy + s * (r - 3)), P(cx - 9, cy + s * (r + 28)), stroke: 1.3pt)
  line(P(cx + 14, cy + s * (r - 3)), P(cx + 9, cy + s * (r + 28)), stroke: 1.3pt)
}
#let fig-12-23() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 100)
  let vx = 1345
  let vy = 215
  let f = 420
  let Fx = vx - f
  line(..para-pts(vx, vy, f, 62, 342, n: 40).map(p => P(..p)), stroke: 3pt)
  // 轴（带缺口）
  for (xa, xb) in ((108, 260), (300, 440), (470, 700), (730, 830), (860, 990), (1010, 1060), (1100, 1330)) {
    line(P(xa, vy), P(xb, vy), stroke: lw)
  }
  // 物（灯泡）
  line(P(105, 212), P(185, 212), stroke: 1.3pt)
  line(P(120, 200), P(172, 200), stroke: 1.3pt)
  _bulb(P, 142, 128, 32, true)
  line(P(125, 156), P(132, 200), stroke: 1.3pt)
  line(P(158, 156), P(152, 200), stroke: 1.3pt)
  // 像（倒立灯泡）
  line(P(685, 215), P(735, 215), stroke: 1.3pt)
  line(P(692, 225), P(728, 225), stroke: 1.3pt)
  circle(P(710, 260), radius: 25 / 100, stroke: 1.3pt)
  line(P(700, 235), P(700, 225), stroke: 1.3pt)
  line(P(720, 235), P(720, 225), stroke: 1.3pt)
  // 光线 1：自物顶端平行于轴，经镜面反射过 F
  let h1y = 97
  let h1x = vx - calc.pow(h1y - vy, 2) / (4 * f)
  line(P(150, h1y), P(h1x, h1y), stroke: 0.7pt + gray)
  line(P(520, h1y), P(535, h1y), stroke: 0.7pt + gray, mark: ar)
  line(P(1030, h1y), P(1045, h1y), stroke: 0.7pt + gray, mark: ar)
  let k1 = (vy - h1y) / (Fx - h1x)
  line(P(h1x, h1y), P(Fx, vy), P(410, vy + k1 * (410 - Fx)), stroke: 0.7pt + gray, mark: (end: ">", fill: black, scale: 0.5))
  // 光线 2：自物顶端过 F 到镜面，反射后平行于轴
  let k2 = (vy - 98) / (Fx - 150)
  let h2x = 1340
  let h2y = vy + k2 * (h2x - Fx)
  line(P(150, 98), P(Fx, vy), P(h2x, h2y), stroke: 0.7pt + gray)
  line(P(520, 98 + k2 * 370), P(535, 98 + k2 * 385), stroke: 0.7pt + gray, mark: ar)
  line(P(h2x, h2y), P(410, h2y), stroke: 0.7pt + gray, mark: ar)
  // 距离标注
  line(P(145, 222), P(145, 490), stroke: lw)
  line(P(710, 290), P(710, 420), stroke: lw)
  line(P(Fx, 222), P(Fx, 495), stroke: lw)
  line(P(1342, 290), P(1342, 432), stroke: lw)
  line(P(145, 482), P(Fx, 482), stroke: lw, mark: ar2)
  line(P(710, 408), P(Fx, 408), stroke: lw, mark: ar2)
  line(P(Fx, 410), P(1342, 410), stroke: lw, mark: ar2)
  let lab(p, t) = content(P(..p), text(size: fs)[#t], frame: "rect", fill: white, stroke: none, padding: 1pt)
  lab((530, 482), $S_"o"$)
  lab((822, 408), $S_"i"$)
  lab((1130, 410), $f$)
  content(P(205, 142), text(size: fs)[$H_"o"$])
  content(P(650, 257), text(size: fs)[$H_"i"$])
  content(P(360, 232), text(size: fs)[轴])
  content(P(Fx, 195), text(size: fs, weight: "bold")[F])
})

// ---------------------------------------------------------------- 图 12-24
// 近似：原图两个阴影相似三角形的斜线阴影、灰底未逐点复制；镜面取为圆弧。
#let fig-12-24() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 62)
  let ay = 165
  line(P(100, 105), P(100, ay), P(470, ay), close: true, fill: _hatch("/"), stroke: none)
  line(P(470, ay), P(662, ay), P(662, 196), close: true, fill: _hatch("/"), stroke: none)
  for (xa, xb) in ((100, 215), (235, 305), (385, 440), (470, 540), (560, 640)) {
    line(P(xa, ay), P(xb, ay), stroke: lw)
  }
  line(..para-pts(668, 172, 330, 98, 248, n: 30).map(p => P(..p)), stroke: 3pt)
  // 光线：自物顶端过 F 到镜面；反射后平行于轴
  line(P(100, 105), P(470, ay), P(660, 196), stroke: 0.7pt + gray)
  line(P(660, 196), P(358, 196), stroke: 0.7pt + gray, mark: ar)
  // 物与像
  line(P(100, ay), P(100, 108), stroke: 3.5pt, mark: (end: ">", fill: black, scale: 0.9))
  line(P(358, ay), P(358, 194), stroke: 3.5pt, mark: (end: ">", fill: black, scale: 0.9))
  content(P(80, 140), text(size: fs)[$H_"o"$])
  content(P(338, 182), text(size: fs)[$H_"i"$])
  content(P(205, 183), text(size: fs)[轴])
  content(P(470, 145), text(size: fs, weight: "bold")[F])
  // 距离
  line(P(100, 200), P(100, 292), stroke: lw)
  line(P(470, ay + 10), P(470, 292), stroke: lw)
  line(P(662, 270), P(662, 295), stroke: lw)
  line(P(100, 285), P(470, 285), stroke: lw, mark: ar2)
  line(P(470, 285), P(662, 285), stroke: lw, mark: ar2)
  content(P(285, 285), text(size: fs)[$S_"o"$], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(568, 283), text(size: fs)[$f$], frame: "rect", fill: white, stroke: none, padding: 1pt)
})

// ---------------------------------------------------------------- 图 12-25
// 近似：镜面取为圆弧；光线按图中位置作直线，非逐点复制。
#let fig-12-25() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 62)
  let ay = 293
  for (xa, xb) in ((50, 190), (210, 340), (360, 425), (445, 510), (530, 625)) {
    line(P(xa, ay), P(xb, ay), stroke: lw)
  }
  line(..para-pts(640, 300, 330, 222, 378, n: 30).map(p => P(..p)), stroke: 3pt)
  // 光线：平行于轴，镜面反射后过 F
  line(P(75, 243), P(622, 243), stroke: 0.7pt + gray)
  line(P(255, 243), P(270, 243), stroke: 0.7pt + gray, mark: ar)
  line(P(622, 243), P(435, ay), P(230, 352), stroke: 0.7pt + gray, mark: ar)
  // 物与像
  line(P(70, ay), P(70, 247), stroke: 3.5pt, mark: (end: ">", fill: black, scale: 0.9))
  line(P(330, ay), P(330, 326), stroke: 3.5pt, mark: (end: ">", fill: black, scale: 0.9))
  content(P(95, 272), text(size: fs)[$H_"o"$])
  content(P(302, 312), text(size: fs)[$H_"i"$])
  content(P(433, 270), text(size: fs, weight: "bold")[F])
  // 距离
  line(P(330, 330), P(330, 450), stroke: lw)
  line(P(435, 300), P(435, 450), stroke: lw)
  line(P(637, 340), P(637, 450), stroke: lw)
  line(P(330, 438), P(435, 438), stroke: lw, mark: ar2)
  line(P(435, 438), P(637, 438), stroke: lw, mark: ar2)
  content(P(382, 438), text(size: fs)[$S_"i"$], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(530, 438), text(size: fs)[$f$], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(535, 340), text(size: fs)[小距离], frame: "rect", fill: white, stroke: none, padding: 1pt)
  line(P(600, 328), P(627, 308), stroke: 0.5pt, mark: ar)
})

// ---------------------------------------------------------------- 图 12-26
#let fig-12-26() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 90)
  let Cx = 176
  let cy = 386
  let Fx = 413
  let vx = 648
  let R = vx - Cx
  // 球面
  let sph = ()
  for i in range(61) {
    let y = 18 + (828 - 18) * i / 60
    sph.push((Cx + calc.sqrt(R * R - calc.pow(y - cy, 2)), y))
  }
  line(..sph.map(p => P(..p)), stroke: 2.6pt)
  line(..para-pts(vx, cy, vx - Fx, 18, 852, n: 60).map(p => P(..p)), stroke: 2.6pt)
  // 轴与点
  line(P(143, cy), P(690, cy), stroke: 2pt)
  circle(P(Cx, cy), radius: 0.1, fill: black, stroke: none)
  circle(P(Fx, cy), radius: 0.1, fill: black, stroke: none)
  content(P(Cx, 358), text(size: fs, weight: "bold")[C])
  content(P(Fx, 358), text(size: fs, weight: "bold")[F])
  for x in (178, 413, 645) { line(P(x, 408), P(x, 438), stroke: lw) }
  line(P(178, 422), P(413, 422), stroke: lw, mark: ar2)
  line(P(413, 422), P(645, 422), stroke: lw, mark: ar2)
  content(P(293, 420), text(size: fs)[$f$], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(528, 420), text(size: fs)[$f$], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(398, 678), text(size: fs)[球面])
  bezier(P(452, 680), P(494, 732), P(485, 690), stroke: 0.6pt, mark: ar)
  content(P(618, 800), text(size: fs)[抛物面])
  line(P(560, 800), P(480, 795), stroke: 0.6pt, mark: ar)
})

// ---------------------------------------------------------------- 图 12-27
// 近似：眼睛为简化符号；原图中“白色”光线在扫描中不可见，未重绘。
#let fig-12-27() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 100)
  let curve(dx) = {
    let out = ()
    for i in range(31) {
      let y = 45 + (335 - 45) * i / 30
      out.push((1118 - 0.0012 * calc.pow(y - 245, 2) + dx, y))
    }
    out
  }
  line(..curve(0).map(p => P(..p)), stroke: 1.2pt)
  line(..curve(11).map(p => P(..p)), stroke: 1.2pt)
  // 物与像
  line(P(950, 138), P(950, 203), stroke: 2.4pt)
  line(P(1245, 90), P(1260, 185), stroke: 2.4pt)
  content(P(830, 200), text(size: fs)[物])
  line(P(865, 192), P(944, 172), stroke: 0.6pt, mark: ar)
  content(P(1362, 107), text(size: fs)[像])
  line(P(1335, 112), P(1262, 130), stroke: 0.6pt, mark: ar)
  // 标注
  content(P(790, 62), text(size: fs)[把物体顶端的光反射到眼里的\ 镜面小段], anchor: "center")
  bezier(P(905, 72), P(1096, 148), P(1040, 100), stroke: 0.6pt, mark: ar)
  content(P(1130, 440), text(size: fs)[把物体底端的光反射到眼里的\ 镜面小段])
  bezier(P(1045, 385), P(1100, 262), P(1065, 330), stroke: 0.6pt, mark: ar)
  // 眼睛
  let ex = 230
  let ey = 600
  bezier(P(ex - 55, ey + 50), P(ex + 55, ey + 40), P(ex, ey - 35), stroke: 1pt)
  bezier(P(ex - 55, ey + 50), P(ex + 55, ey + 40), P(ex, ey + 85), stroke: 1pt)
  circle(P(ex + 5, ey + 28), radius: 0.17, fill: black, stroke: none)
})

// ---------------------------------------------------------------- 图 12-28
// 近似：镜面取为抛物线弧；光线端点按图中位置取（原图未严格按比例）。
#let fig-12-28() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 100)
  let ay = 232
  for (xa, xb) in ((95, 340), (390, 480), (505, 700), (730, 870), (900, 1010), (1040, 1290), (1320, 1400)) {
    line(P(xa, ay), P(xb, ay), stroke: lw)
  }
  line(..para-pts(815, ay, 268, 25, 440, n: 40).map(p => P(..p)), stroke: 3pt)
  circle(P(365, ay), radius: 0.1, fill: black, stroke: none)
  content(P(368, 205), text(size: fs, weight: "bold")[F])
  // 光线
  line(P(365, ay), P(543, 180), P(800, 105), stroke: 0.7pt + gray)
  line(P(800, 105), P(150, 105), stroke: 0.7pt + gray)
  line(P(300, 105), P(285, 105), stroke: 0.7pt + gray, mark: ar)
  line(P(543, 180), P(812, 181), stroke: 0.7pt + gray)
  line(P(650, 180), P(665, 180), stroke: 0.7pt + gray, mark: ar)
  line(P(812, 181), P(365, ay), P(150, 263), stroke: 0.7pt + gray)
  line(P(200, 258), P(150, 263), stroke: 0.7pt + gray, mark: ar)
  // 虚线延长（反向）：汇聚于像的顶端
  line(P(800, 105), P(1362, 105), stroke: (thickness: 0.7pt, paint: gray, dash: "dashed"))
  line(P(812, 181), P(1362, 105), stroke: (thickness: 0.7pt, paint: gray, dash: "dashed"))
  // 物与像
  line(P(543, ay), P(543, 182), stroke: 3.5pt, mark: (end: ">", fill: black, scale: 0.9))
  line(P(1362, ay), P(1362, 108), stroke: 3.5pt, mark: (end: ">", fill: black, scale: 0.9))
  content(P(492, 158), text(size: fs)[$H_"o"$])
  line(P(512, 170), P(535, 193), stroke: 0.5pt, mark: ar)
  content(P(1325, 182), text(size: fs)[$H_"i"$])
  content(P(1145, 258), text(size: fs)[旋转轴])
  // 距离
  for x in (365, 1362) { line(P(x, ay + 20), P(x, 410), stroke: lw) }
  line(P(543, ay + 20), P(543, 315), stroke: lw)
  line(P(805, 300), P(805, 365), stroke: lw)
  line(P(365, 310), P(543, 310), stroke: lw, mark: ar2)
  line(P(365, 358), P(805, 358), stroke: lw, mark: ar2)
  line(P(365, 405), P(1362, 405), stroke: lw, mark: ar2)
  let lab(p, t) = content(P(..p), text(size: fs)[#t], frame: "rect", fill: white, stroke: none, padding: 1pt)
  lab((455, 310), $S_"o"$)
  lab((605, 358), $f$)
  lab((920, 405), $S_"i"$)
})

// ---------------------------------------------------------------- 图 12-29
#let fig-12-29() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 60)
  line(P(-8, 5), P(612, 5), P(612, 440), P(-8, 440), close: true, stroke: lw)
  circle(P(136, 97), radius: 0.12, fill: black, stroke: none)
  circle(P(488, 162), radius: 0.12, fill: black, stroke: none)
  circle(P(28, 405), radius: 0.12, fill: black, stroke: none)
  line(P(488, 162), P(150, 100), stroke: 1.6pt, mark: (end: ">", fill: black, scale: 0.7))
  line(P(488, 162), P(335, 350), stroke: 1.6pt)
  line(P(335, 350), P(40, 403), stroke: 1.6pt, mark: (end: ">", fill: black, scale: 0.7))
  // 镜子：细长的矩形，沿 (298,378)–(373,337)
  let ux = 75 / calc.sqrt(75 * 75 + 41 * 41)
  let uy = -41 / calc.sqrt(75 * 75 + 41 * 41)
  let nx = -uy * 6
  let ny = ux * 6
  line(P(298 + nx, 378 + ny), P(373 + nx, 337 + ny), P(373 - nx, 337 - ny), P(298 - nx, 378 - ny), close: true, fill: white, stroke: lw)
  content(P(135, 70), text(size: fs)[第一位测量员])
  content(P(530, 185), text(size: fs)[塔])
  content(P(100, 357), text(size: fs)[第二位测量员])
  content(P(381, 373), text(size: fs)[镜])
})

// ---------------------------------------------------------------- 图 12-30
#let fig-12-30() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 60)
  line(P(-8, 5), P(625, 5), P(625, 460), P(-8, 460), close: true, stroke: lw)
  let O = (285, 348)
  line(P(47, 263), P(520, 433), stroke: 1.8pt)
  content(P(570, 428), text(size: fs)[镜])
  line(P(..O), P(88, 115), stroke: 1.8pt)
  line(P(148, 183), P(130, 160), stroke: 1.8pt, mark: (end: ">", fill: black, scale: 0.7))
  line(P(..O), P(395, 42), stroke: 1.8pt)
  line(P(580, 295), P(..O), stroke: 1.8pt)
  line(P(540, 302), P(520, 306), stroke: 1.8pt, mark: (end: ">", fill: black, scale: 0.7))
  // 法线与镜面之间的直角记号
  line(P(298, 333), P(310, 337), P(305, 349), stroke: 0.6pt)
  content(P(180, 277), text(size: fs)[1])
  content(P(267, 235), text(size: fs)[2])
  content(P(375, 270), text(size: fs)[3])
  content(P(403, 358), text(size: fs)[4])
})

// ---------------------------------------------------------------- 图 12-31
// 近似：尺寸标注线的细部（箭头位置）按扫描图取，镜子与车窗为线段示意。
#let fig-12-31() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 60)
  line(P(-8, 7), P(620, 7), P(620, 400), P(-8, 400), close: true, stroke: lw)
  line(P(52, 240), P(580, 240), stroke: lw)
  // 8'-0" 尺寸线
  line(P(167, 70), P(167, 205), stroke: lw)
  line(P(548, 70), P(548, 100), stroke: lw)
  line(P(167, 82), P(548, 82), stroke: lw, mark: ar2)
  content(P(358, 82), text(size: fs)[8′-0″], frame: "rect", fill: white, stroke: none, padding: 1pt)
  // 镜子与窗
  line(P(180, 207), P(160, 282), stroke: 2.4pt)
  line(P(545, 100), P(548, 358), stroke: 1.6pt)
  content(P(255, 182), text(size: fs)[镜])
  bezier(P(212, 188), P(190, 215), P(215, 215), stroke: 0.5pt, mark: ar)
  // 窗宽 3'-0"
  line(P(480, 168), P(545, 168), stroke: lw)
  line(P(480, 313), P(545, 313), stroke: lw)
  line(P(500, 168), P(500, 313), stroke: lw, mark: ar2)
  content(P(510, 212), text(size: fs)[3′-0″], frame: "rect", fill: white, stroke: none, padding: 1pt)
  content(P(455, 348), text(size: fs)[窗])
  bezier(P(485, 342), P(545, 298), P(520, 325), stroke: 0.5pt, mark: ar)
  // 视线与 30°
  line(P(168, 243), P(258, 298), stroke: 1.2pt)
  arc(P(168, 243), anchor: "origin", start: 0deg, stop: -31.5deg, radius: 60 / 60, stroke: 0.5pt, mark: ar)
  content(P(258, 262), text(size: fs)[30°])
  // 眼到镜 2'-0"
  line(P(165, 250), P(122, 316), stroke: lw)
  line(P(258, 298), P(208, 368), stroke: lw)
  line(P(100, 275), P(130, 293), stroke: lw, mark: ar)
  line(P(262, 375), P(226, 355), stroke: lw, mark: ar)
  content(P(185, 325), text(size: fs)[2′-0″], angle: -32deg)
})

// ---------------------------------------------------------------- 图 12-32
// 近似：眼睛为简化符号；上方 45° 标注在扫描页中被裁到页面上缘，位置按推断补齐。
#let fig-12-32() = canvas(length: 1cm, {
  import draw: *
  let P = mkp(1 / 80)
  // 管壁
  line(P(310, 495), P(310, 42), P(402, 42), P(402, 100), stroke: 1.6pt)
  line(P(402, 165), P(402, 612), P(310, 612), P(310, 527), stroke: 1.6pt)
  // 反射镜（斜带）
  let band(a, b, c, d) = line(P(..a), P(..b), P(..c), P(..d), close: true, fill: _hatch("/"), stroke: lw)
  band((310, 172), (404, 72), (404, 90), (312, 190))
  band((310, 540), (404, 470), (404, 490), (312, 560))
  // 中线与视线
  line(P(358, 132), P(555, 132), stroke: (dash: "dash-dotted", thickness: lw))
  line(P(358, 132), P(358, 410), stroke: (dash: "dash-dotted", thickness: lw))
  line(P(200, 511), P(358, 511), stroke: lw)
  // 4'-0"
  line(P(435, 511), P(500, 511), stroke: lw)
  line(P(475, 132), P(475, 511), stroke: lw, mark: ar2)
  content(P(486, 370), text(size: fs)[4′-0″], frame: "rect", fill: white, stroke: none, padding: 1pt)
  // 45° 标注
  arc(P(358, 132), anchor: "origin", start: 90deg, stop: 45deg, radius: 100 / 80, stroke: 0.5pt, mark: ar2)
  line(P(404, 72), P(450, 38), stroke: lw)
  content(P(420, 12), text(size: fs)[45°])
  arc(P(358, 511), anchor: "origin", start: 90deg, stop: 45deg, radius: 100 / 80, stroke: 0.5pt, mark: ar2)
  line(P(400, 470), P(447, 420), stroke: lw)
  content(P(440, 408), text(size: fs)[45°])
  // 波形省略号
  for x in (310, 402, 475) { content(P(x, 303), text(size: 11pt)[≈], frame: "rect", fill: white, stroke: none, padding: 0pt) }
  // 标注
  content(P(180, 203), text(size: fs)[镜])
  bezier(P(222, 203), P(335, 168), P(280, 205), stroke: 0.5pt, mark: ar)
  bezier(P(237, 597), P(315, 553), P(250, 560), stroke: 0.5pt, mark: ar)
  // 眼睛（简化）
  let ex = 150
  let ey = 508
  bezier(P(ex - 45, ey + 5), P(ex + 45, ey + 5), P(ex, ey - 40), stroke: 1pt)
  bezier(P(ex - 45, ey + 5), P(ex + 45, ey + 5), P(ex, ey + 35), stroke: 1pt)
  circle(P(ex + 32, ey + 3), radius: 0.15, fill: black, stroke: none)
})
