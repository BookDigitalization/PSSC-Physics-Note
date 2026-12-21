// 第 26 章 CeTZ 重绘：图 26-6（静电感应）、图 26-9（中性导体受带电体吸引）。
// 原图 26-6 为斜向透视画法，这里改画成水平示意（仅供示意，符号位置与数量仅表意）。
#import "@preview/cetz:0.4.2": canvas, draw

#let _rod(x0, x1, y, h: 0.5, fillc: luma(225)) = draw.rect((x0, y - h / 2), (x1, y + h / 2), radius: 0.2, fill: fillc, stroke: 0.9pt)
#let _signs(x0, x1, y, s, n) = {
  for k in range(n) {
    let x = x0 + (x1 - x0) * (k + 0.5) / n
    draw.content((x, y), text(size: 9pt, weight: "bold", s))
  }
}

// 图 26-6：(a) 两金属棒接触，带正电体在右侧附近；(b) 在带电体仍在近旁时将两棒分开；(c) 移开带电体后两棒仍保持电荷
#let fig-26-6() = canvas(length: 1cm, {
  import draw: *
  let glass(y) = {
    _rod(6.4, 9.2, y, fillc: white)
    _signs(6.4, 7.6, y, [+], 4)
    content((9.9, y), text(size: 8pt)[带正电的玻璃棒], anchor: "west")
  }
  // (a)
  content((-0.7, 0), text(size: 9pt, weight: "bold")[(a)])
  _rod(0, 3, 0); _rod(3, 6, 0)
  _signs(0, 3, 0, [+], 4); _signs(3, 6, 0, [−], 4)
  glass(0)
  // (b)
  content((-0.7, -1.9), text(size: 9pt, weight: "bold")[(b)])
  _rod(0, 2.8, -1.9); _rod(3.2, 6, -1.9)
  _signs(0, 2.8, -1.9, [+], 4); _signs(3.2, 6, -1.9, [−], 4)
  glass(-1.9)
  // (c)
  content((-0.7, -3.8), text(size: 9pt, weight: "bold")[(c)])
  _rod(0, 2.8, -3.8); _rod(3.2, 6, -3.8)
  _signs(0, 2.8, -3.8, [+], 4); _signs(3.2, 6, -3.8, [−], 4)
  content((9.9, -3.8), text(size: 8pt)[（玻璃棒已移走）], anchor: "west")
})

// 图 26-9：带正电的物体 A（左，右端聚集正电荷）靠近一个中性导体球（右）。球上近端出现负的感应电荷，远端为正
#let fig-26-9() = canvas(length: 1cm, {
  import draw: *
  _rod(0, 4.2, 0, h: 0.9, fillc: white)
  content((1.2, 0), text(size: 10pt, style: "italic")[$A$])
  _signs(2.6, 4.0, 0.22, [+], 3); _signs(2.6, 4.0, -0.22, [+], 3)
  circle((5.6, 0), radius: 0.65, fill: luma(235), stroke: 0.9pt)
  line((5.6, 0.65), (5.9, 1.5), stroke: 0.7pt)
  for (x, y) in ((5.15, 0.3), (5.05, 0), (5.15, -0.3)) { content((x, y), text(size: 8pt, weight: "bold")[−]) }
  for (x, y) in ((5.95, 0.3), (6.05, 0), (5.95, -0.3)) { content((x, y), text(size: 8pt, weight: "bold")[+]) }
})

// ============ 以下为 2026-11-20 收尾重绘（坐标取自原图裁图的像素，y 向下；_p 把像素坐标转成 CeTZ 坐标） ============
#let _p(x, y) = (x, -y)
#let _sg(x, y, s, sz: 10pt) = draw.content(_p(x, y), text(size: sz, weight: "bold", s))
#let _fs = ("Libertinus Serif", "Noto Sans SC")
#let _lab(x, y, s, sz: 9.5pt, anchor: "center") = draw.content(_p(x, y), text(font: _fs, size: sz, weight: "bold", s), anchor: anchor)
#let _arr(..pts, st: 0.9pt) = draw.line(..pts.pos().map(q => _p(..q)), stroke: st, mark: (end: "stealth", fill: black, scale: 0.55))
#let _carr(a, c, b, st: 0.9pt) = draw.bezier(_p(..a), _p(..b), _p(..c), stroke: st, mark: (end: "stealth", fill: black, scale: 0.55))
// 粗管（棒）：外黑内白的圆头线；带符号
#let _tube(x0, y0, x1, y1, w, s: none, n: 0, sz: 6pt) = {
  draw.line(_p(x0, y0), _p(x1, y1), stroke: (paint: black, thickness: w, cap: "round"))
  draw.line(_p(x0, y0), _p(x1, y1), stroke: (paint: white, thickness: w - 1.6pt, cap: "round"))
  for k in range(n) {
    let t = 0.14 + 0.72 * k / calc.max(n - 1, 1)
    _sg(x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, s, sz: sz)
  }
}
// 锥形烧瓶（验电器的瓶）
#let _flask(cx, top, bot, nw, bw, sw: 1.2pt) = {
  let r = 12
  draw.line(_p(cx - nw / 2, top), _p(cx - nw / 2, top + 12), _p(cx - bw / 2, bot - r), _p(cx - bw / 2 + 3, bot - 4), _p(cx - bw / 2 + r + 4, bot),
    _p(cx + bw / 2 - r - 4, bot), _p(cx + bw / 2 - 3, bot - 4), _p(cx + bw / 2, bot - r), _p(cx + nw / 2, top + 12), _p(cx + nw / 2, top), stroke: sw)
}
// 验电器：瓶 + 塞 + 杆 + 旋钮 + 金箔。kx 为旋钮圆心 x，ky 为圆心 y，hinge 为金箔铰点 y，(lwl, lwr) 为两片金箔末端相对杆的水平偏移，lh 为竖直长度
#let _scope(cx, top, bot, nw, bw, kx, ky, kr, hinge, lwl, lwr, lh, ksigns: (), s: "+", sz: 8pt, w: 1) = {
  _flask(cx, top, bot, nw, bw, sw: 1.2pt * w)
  draw.rect(_p(cx - nw * 0.36, top - 22), _p(cx + nw * 0.36, top - 4), stroke: 1.1pt * w, fill: white)
  draw.line(_p(cx - nw * 0.55, top - 3), _p(cx + nw * 0.55, top - 3), stroke: 2.2pt * w)
  draw.line(_p(cx, ky + kr), _p(cx, hinge), stroke: 1.5pt * w)
  draw.circle(_p(kx, ky), radius: kr, stroke: 1.1pt * w, fill: white)
  if kx != cx { draw.line(_p(kx, ky + kr * 0.7), _p(cx, ky + kr * 1.6), stroke: 1.1pt * w) }
  draw.line(_p(cx, hinge), _p(cx - lwl, hinge + lh), stroke: 1.4pt * w)
  draw.line(_p(cx, hinge), _p(cx + lwr, hinge + lh), stroke: 1.4pt * w)
  for (dx, dy) in ksigns { _sg(kx + dx, ky + dy, s, sz: sz) }
}
// 带手柄的金属球
#let _ball(cx, cy, r, hx, hy) = {
  let dx = hx - cx
  let dy = hy - cy
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let nx = -uy
  let ny = ux
  draw.circle(_p(cx, cy), radius: r, stroke: 1.2pt, fill: white)
  let sx = cx + ux * r * 0.97
  let sy = cy + uy * r * 0.97
  draw.line(_p(sx + nx * 5, sy + ny * 5), _p(hx + nx * 1.5, hy + ny * 1.5), stroke: 1.1pt)
  draw.line(_p(sx - nx * 5, sy - ny * 5), _p(hx - nx * 1.5, hy - ny * 1.5), stroke: 1.1pt)
}

// 图 26-4：（a）带正电的验电器与一个不带电的金属球；（b）球碰旋钮后，电荷由球与验电器分享
#let fig-26-4() = canvas(length: 0.0172cm, {
  import draw: *
  _lab(103, 85, [(a)], sz: 10pt)
  _lab(392, 88, [(b)], sz: 10pt)
  _scope(180, 145, 365, 40, 135, 180, 88, 10, 310, 29, 31, 33, ksigns: ((0, 0),))
  for (x, y) in ((167, 205), (195, 258), (155, 308), (201, 308), (146, 323), (210, 325)) { _sg(x, y, [+]) }
  _ball(243, 70, 32, 390, 27)
  line(_p(105, 371), _p(380, 371), stroke: 1.2pt)
  _scope(472, 145, 365, 40, 139, 472, 88, 10, 310, 17, 18, 36)
  _ball(508, 68, 31, 650, 27)
  for (x, y) in ((499, 61), (518, 61), (499, 80), (518, 80)) { _sg(x, y, [+]) }
  for (x, y) in ((460, 182), (453, 322), (500, 322)) { _sg(x, y, [+]) }
  line(_p(405, 369), _p(565, 369), stroke: 1.2pt)
})

// 图 26-8：用验电器检测电荷并判断符号。（a）正电荷靠近带正电的验电器，金箔张得更开；（b）负电荷越来越近，金箔先合拢，最后又张开
#let fig-26-8() = canvas(length: 0.01286cm, {
  import draw: *
  let sc(cx, top, bot, ky, hinge, lwl, lwr, lh, ks, s, kr: 17, bw: 96) = _scope(cx, top, bot, 24, bw, cx, ky, kr, hinge, lwl, lwr, lh, ksigns: ks, s: s, sz: 6.5pt, w: 0.7)
  _lab(45, 177, [(a)], sz: 10pt)
  _lab(358, 350, [(b)], sz: 10pt)
  // (a)
  sc(130, 130, 288, 101, 242, 16, 20, 22, ((-6, -4), (6, 5)), [+], bw: 90)
  for (x, y) in ((114, 240), (145, 240), (108, 256), (154, 257)) { _sg(x, y, [+], sz: 8pt) }
  line(_p(70, 289), _p(425, 289), stroke: 1.2pt)
  sc(331, 130, 288, 100, 240, 29, 26, 13, ((-8, -5), (2, 2)), [−], bw: 90)
  for (x, y) in ((319, 210), (345, 199), (301, 245), (310, 239), (319, 234), (347, 239), (356, 246)) { _sg(x, y, [+], sz: 8pt) }
  _tube(350, 70, 458, 27, 4pt, s: [+], n: 7)
  // (b)
  sc(504, 280, 446, 254, 392, 16, 18, 31, ((-9, -7), (3, 5)), [+], bw: 98)
  for (x, y) in ((488, 398), (521, 398), (478, 413), (527, 413)) { _sg(x, y, [+], sz: 8pt) }
  sc(704, 280, 446, 254, 392, 9, 12, 33, ((-8, -6), (5, -6), (-8, 5), (5, 5)), [+], bw: 92)
  for (x, y) in ((693, 413), (722, 413)) { _sg(x, y, [+], sz: 8pt) }
  sc(906, 280, 446, 252, 401, 2, 3, 24, ((-6, -6), (4, -6), (-6, 0), (4, 0), (-6, 6), (4, 6)), [+], bw: 94)
  sc(1110, 280, 446, 252, 401, 10, 10, 26, ((-7, -7), (0, -7), (7, -7), (-7, 0), (0, 0), (7, 0), (-7, 7), (0, 7), (7, 7)), [+], bw: 92)
  for (x, y) in ((1092, 410), (1129, 410)) { _sg(x, y, [−], sz: 8pt) }
  line(_p(428, 448), _p(1205, 448), stroke: 1.2pt)
  _tube(752, 212, 895, 196, 4.4pt, s: [−], n: 4)
  _tube(935, 233, 1038, 200, 4pt, s: [−], n: 4)
  _tube(1125, 238, 1230, 195, 4pt, s: [−], n: 4)
})

// 图 26-10：带正电的物体靠近中性绝缘体；绝缘体里每个分子的正、负电荷稍稍错开
#let fig-26-10() = canvas(length: 0.0166cm, {
  import draw: *
  line(_p(325, 52), _p(515, 462), stroke: 2pt)
  // 带正电的物体：一根长条的端部
  line(_p(60, 366), _p(316, 252), stroke: 1.8pt)
  bezier(_p(316, 252), _p(356, 336), _p(344, 244), stroke: 1.8pt)
  line(_p(356, 336), _p(352, 342), stroke: 1.8pt)
  line(_p(354, 340), _p(66, 472), stroke: 1.8pt)
  for (x, y) in ((248, 298), (283, 282), (310, 293), (238, 328), (274, 311), (304, 322), (232, 354), (264, 362), (298, 347), (270, 337), (331, 328)) { _sg(x, y, [+], sz: 12pt) }
  let starts = ((365, 97), (383, 138), (403, 173), (425, 215), (437, 248), (458, 288), (475, 325), (490, 363), (508, 404))
  for (k, (sx, sy)) in starts.enumerate() {
    let a = 46 - 43 * k / 8
    let ux = calc.cos(a * 1deg)
    let uy = -calc.sin(a * 1deg)
    for j in range(3) {
      let x = sx + j * 35 * ux
      let y = sy + j * 35 * uy
      group({
        translate(_p(x, y))
        rotate(a * 1deg)
        circle((0, 0), radius: (17, 10), stroke: 1.1pt, fill: white)
      })
      _sg(x - 6, y, [−], sz: 8pt)
      _sg(x + 6, y, [+], sz: 8pt)
    }
  }
})

// 图 26-16：空气若含正、负粒子，验电器上的电荷将很快被抵消
#let fig-26-16() = canvas(length: 0.017cm, {
  import draw: *
  circle(_p(188, 205), radius: 142, stroke: 1.6pt)
  circle(_p(188, 205), radius: 135, stroke: 0.8pt)
  rect(_p(176, 44), _p(206, 82), stroke: 1.4pt, fill: white)
  line(_p(190, 24), _p(190, 44), stroke: 1.5pt)
  circle(_p(190, 13), radius: 12, stroke: 1.1pt, fill: white)
  _sg(190, 13, [++], sz: 6pt)
  line(_p(190, 82), _p(190, 205), stroke: 1.8pt)
  line(_p(190, 205), _p(162, 258), stroke: 1.4pt)
  line(_p(190, 205), _p(222, 256), stroke: 1.4pt)
  for (x, y) in ((172, 110), (207, 142), (206, 176), (167, 215), (155, 238), (213, 215), (223, 236)) { _sg(x, y, [+]) }
  for (x, y) in ((107, 102), (72, 152), (273, 110), (300, 157), (313, 218), (62, 230), (105, 303), (263, 308), (190, 335)) { _sg(x, y, [−], sz: 11pt) }
  let ion(x, y, s, ax, ay) = {
    circle(_p(x, y), radius: 8, stroke: 1pt, fill: white)
    _sg(x, y, s, sz: 7pt)
    line(_p(x, y), _p(ax, ay), stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 0.45))
  }
  ion(113, 130, [+], 95, 114)
  ion(213, 107, [+], 224, 89)
  ion(160, 163, [−], 176, 182)
  ion(268, 150, [+], 284, 134)
  ion(115, 210, [+], 90, 197)
  ion(288, 213, [−], 264, 212)
  ion(238, 263, [+], 264, 265)
  ion(190, 274, [−], 190, 254)
  ion(120, 288, [−], 130, 268)
})

// 图 26-13：辐射剂量计（静电计）示意图
#let fig-26-13() = canvas(length: 0.0208cm, {
  import draw: *
  // 外壳（双线）
  line(_p(15, 88), _p(545, 88), stroke: 1.4pt)
  line(_p(15, 93), _p(545, 93), stroke: 0.8pt)
  line(_p(15, 152), _p(545, 152), stroke: 0.8pt)
  line(_p(15, 157), _p(545, 157), stroke: 1.4pt)
  line(_p(545, 88), _p(545, 157), stroke: 1.4pt)
  // 绝缘体（斜线）
  rect(_p(15, 93), _p(135, 152), stroke: 1.2pt)
  for (ya, yb) in ((96, 117), (133, 150)) {
    for k in range(0, 9) {
      let ax = 28 + 12 * k
      line(_p(ax, ya), _p(ax + 9, yb), stroke: 0.9pt)
    }
  }
  rect(_p(26, 117), _p(132, 130), fill: white, stroke: 1.1pt)
  rect(_p(13, 117), _p(26, 130), fill: white, stroke: 1.1pt)
  line(_p(135, 93), _p(135, 152), stroke: 1.5pt)
  // 杆与导电细线
  circle(_p(160, 122), radius: (22, 9), stroke: 1pt)
  circle(_p(166, 128), radius: (15, 7), stroke: 1pt)
  // 透镜（中）
  rect(_p(225, 90), _p(272, 108), fill: black)
  rect(_p(225, 142), _p(272, 156), fill: black)
  circle(_p(251, 125), radius: (7, 18), stroke: 1.1pt, fill: white)
  // 玻璃刻度、右端透镜
  line(_p(445, 95), _p(445, 152), stroke: 1.1pt)
  line(_p(450, 95), _p(450, 152), stroke: 0.8pt)
  circle(_p(520, 125), radius: (9, 29), stroke: 1.1pt)
  circle(_p(514, 125), radius: (7, 26), stroke: 0.8pt)
  // 眼睛
  bezier(_p(550, 118), _p(612, 126), _p(570, 98), _p(600, 100), stroke: 1.1pt)
  bezier(_p(550, 118), _p(612, 126), _p(565, 150), _p(600, 145), stroke: 1.1pt)
  circle(_p(568, 126), radius: (7, 12), fill: black)
  // 标注
  _lab(8, 25, [绝缘体], anchor: "west")
  _carr((58, 42), (70, 62), (62, 90))
  _lab(255, 18, [导电])
  _lab(255, 44, [细线])
  _carr((205, 50), (170, 70), (172, 116))
  _lab(335, 62, [透镜])
  _carr((313, 72), (290, 118), (265, 124))
  _lab(538, 48, [玻璃刻度])
  _carr((492, 56), (460, 70), (452, 118))
  _lab(130, 232, [杆])
  _carr((172, 214), (186, 190), (178, 150))
  _lab(265, 232, [壳])
  _carr((236, 222), (205, 205), (200, 160))
  _lab(525, 232, [透镜])
  _carr((500, 214), (484, 190), (498, 152))
})

// 图 26-17：X 射线使 A 处的空气电离，带离子的空气被抽进验电器
#let fig-26-17() = canvas(length: 0.0183cm, {
  import draw: *
  let pipe(..pts) = {
    line(..pts.pos().map(q => _p(..q)), stroke: (paint: black, thickness: 7.5pt, join: "round"))
    line(..pts.pos().map(q => _p(..q)), stroke: (paint: white, thickness: 5.3pt, join: "round"))
  }
  rect(_p(158, 240), _p(550, 258), fill: luma(215), stroke: none)
  // 管道
  pipe((300, 205), (262, 205), (262, 330), (240, 342), (75, 340))
  pipe((414, 205), (540, 205), (540, 300))
  pipe((540, 322), (540, 380))
  // 验电器壳与旋钮
  rect(_p(295, 68), _p(418, 240), stroke: 1.6pt, fill: white)
  rect(_p(303, 76), _p(410, 232), stroke: 1pt)
  rect(_p(348, 53), _p(362, 68), stroke: 1pt, fill: white)
  circle(_p(355, 42), radius: 11, stroke: 1.2pt, fill: white)
  line(_p(356, 85), _p(356, 143), stroke: 1.6pt)
  line(_p(334, 112), _p(372, 186), stroke: 1.8pt)
  // 刻度盘：圆心 (346,143)，左边竖线、外弧与短刻线
  let c = _p(346, 143)
  line(c, _p(346, 198), stroke: 1.6pt)
  arc(c, start: -90deg, stop: -17deg, radius: 55, anchor: "origin", stroke: 1.6pt)
  arc(c, start: -90deg, stop: -50deg, radius: 43, anchor: "origin", stroke: 1pt)
  for k in range(0, 7) {
    let a = (-82 + 10 * k) * 1deg
    line((c.at(0) + 55 * calc.cos(a), c.at(1) + 55 * calc.sin(a)), (c.at(0) + 43 * calc.cos(a), c.at(1) + 43 * calc.sin(a)), stroke: 0.9pt)
  }
  // 阀与抽气泵
  rect(_p(530, 300), _p(551, 320), fill: white, stroke: 1.6pt)
  line(_p(551, 306), _p(558, 306), stroke: 1.3pt)
  line(_p(551, 314), _p(558, 314), stroke: 1.3pt)
  circle(_p(568, 310), radius: (10, 18), stroke: 2pt)
  rect(_p(487, 380), _p(598, 480), stroke: 1.5pt, fill: white)
  _lab(542, 428, [抽气泵])
  // 泡 A 与 X 射线管
  circle(_p(168, 336), radius: (38, 22), stroke: 1.5pt, fill: white)
  circle(_p(168, 336), radius: (30, 15), stroke: 0.8pt)
  line(_p(75, 340), _p(140, 340), stroke: (paint: white, thickness: 3pt))
  circle(_p(170, 418), radius: 30, stroke: 1.5pt, fill: white)
  line(_p(58, 412), _p(142, 412), stroke: 1.2pt)
  line(_p(58, 427), _p(142, 427), stroke: 1.2pt)
  line(_p(198, 413), _p(262, 413), stroke: 1.2pt)
  line(_p(198, 425), _p(262, 425), stroke: 1.2pt)
  line(_p(262, 413), _p(266, 419), _p(262, 425), stroke: 1.2pt)
  line(_p(146, 413), _p(166, 422), _p(146, 427), close: true, fill: black)
  line(_p(166, 421), _p(143, 298), stroke: 1pt)
  line(_p(166, 421), _p(166, 296), stroke: 0.6pt, dash: "dashed")
  line(_p(166, 421), _p(190, 300), stroke: 0.6pt, dash: "dashed")
  // 标注与箭头
  _lab(118, 208, [铅], anchor: "center")
  _carr((143, 209), (180, 215), (200, 238))
  content(_p(117, 322), text(size: 10pt, style: "italic")[$A$])
  _arr((22, 345), (72, 345), st: 1.2pt)
  _arr((240, 308), (240, 285))
  _carr((240, 226), (240, 190), (276, 184))
})

// ---- 立体示意用的小部件（电池、圆筒电池、电表、示波管） ----
#let _pt(a) = _p(a.at(0), a.at(1))
#let _lerp(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)
#let _quad(a, b, c, d, fill: white, st: 1.4pt) = draw.line(_pt(a), _pt(b), _pt(c), _pt(d), close: true, fill: fill, stroke: st)
#let _hatch(a, b, c, d, n) = {
  for k in range(1, n) {
    let t = k / n
    draw.line(_pt(_lerp(a, b, t)), _pt(_lerp(d, c, t)), stroke: 0.6pt)
  }
}
// 电池箱：front=(左上,右上,右下,左下)，side=右侧面(右上前, 右上后, 右下后, 右下前)，top=顶面
#let _batt(f, s, t) = {
  _quad(..t, fill: white)
  _quad(..f, fill: white)
  _quad(..s, fill: white)
  _hatch(..s, 6)
}
#let _nut(x, y) = {
  draw.circle(_p(x, y), radius: (11, 6), stroke: 1pt, fill: white)
  draw.circle(_p(x, y - 3), radius: (7, 3.5), stroke: 0.8pt, fill: black)
}
// 圆筒电池
#let _cyl(x0, x1, yt, yb, ry) = {
  draw.bezier(_p(x0, yb), _p(x1, yb), _p(x0, yb + ry * 1.33), _p(x1, yb + ry * 1.33), stroke: 1.4pt)
  draw.line(_p(x0, yt), _p(x0, yb), stroke: 1.4pt)
  draw.line(_p(x1, yt), _p(x1, yb), stroke: 1.4pt)
  draw.circle(_p((x0 + x1) / 2, yt), radius: ((x1 - x0) / 2, ry), stroke: 1.4pt, fill: white)
}
// 表盘（圆弧刻度）
#let _dial(cx, cy, r1, r2, a0, a1, n) = {
  draw.arc(_p(cx, cy), start: a0 * 1deg, stop: a1 * 1deg, radius: r1, stroke: 1pt)
  draw.arc(_p(cx, cy), start: a0 * 1deg, stop: a1 * 1deg, radius: r2, stroke: 1pt)
  for k in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * 1deg
    draw.line((cx + r2 * calc.cos(a), -cy + r2 * calc.sin(a)), (cx + (r2 - 6) * calc.cos(a), -cy + (r2 - 6) * calc.sin(a)), stroke: 0.6pt)
  }
}
#let _ion(x, y, s) = {
  draw.circle(_p(x, y), radius: (17, 9), stroke: 0.9pt, fill: white)
  _sg(x, y, s, sz: 9pt)
}

// 图 26-21：研究液体导电的装置
#let fig-26-21() = canvas(length: 0.011cm, {
  import draw: *
  let wire(..pts) = line(..pts.pos().map(_pt), stroke: 1.5pt)
  // 烧杯
  line(_p(240, 345), _p(240, 590), stroke: 1.4pt)
  line(_p(502, 345), _p(502, 590), stroke: 1.4pt)
  bezier(_p(240, 590), _p(502, 590), _p(240, 640), _p(502, 640), stroke: 1.4pt)
  circle(_p(371, 345), radius: (131, 23), stroke: 1.4pt)
  circle(_p(371, 350), radius: (125, 19), stroke: 0.8pt)
  circle(_p(371, 410), radius: (123, 14), stroke: 0.6pt)
  // 电极板
  _quad((272, 297), (290, 297), (303, 575), (280, 575), fill: luma(235), st: 1.1pt)
  _quad((472, 297), (492, 297), (447, 572), (424, 572), fill: luma(235), st: 1.1pt)
  line(_p(240, 296), _p(255, 289), _p(285, 292), _p(292, 300), stroke: 1.6pt)
  line(_p(502, 298), _p(488, 291), _p(462, 294), _p(458, 302), stroke: 1.6pt)
  // 离子
  for (x, y, s) in ((320, 447, [+]), (372, 440, [−]), (415, 440, [−]), (322, 472, [−]), (372, 468, [+]), (413, 467, [+]),
    (323, 505, [+]), (375, 495, [−]), (412, 495, [−]), (322, 531, [+]), (375, 523, [+]), (415, 525, [−])) { _ion(x, y, s) }
  // 导线
  wire((242, 295), (206, 290), (206, 190), (880, 138), (1255, 190), (1257, 410))
  wire((500, 298), (648, 288), (648, 400), (700, 432))
  line(_p(636, 441), _p(700, 432), stroke: (paint: black, thickness: 3.4pt))
  line(_p(636, 441), _p(700, 432), stroke: (paint: white, thickness: 1.8pt))
  wire((885, 402), (895, 260), (1150, 290), (1152, 398))
  // 电流计
  _quad((672, 402), (820, 382), (885, 392), (735, 420), fill: white)
  _quad((672, 402), (735, 420), (735, 545), (672, 538), fill: white)
  _quad((735, 420), (885, 392), (885, 520), (735, 545), fill: white)
  for (x, y0, y1) in ((736, 424, 514), (741, 428, 512), (761, 482, 532), (769, 482, 530), (777, 482, 528)) { line(_p(x, y0), _p(x, y1), stroke: 0.9pt) }
  // 表盘：弧形刻度带，顶弧向上凸，刻线自顶弧向下；一枚小箭头表示指针
  let ytop(x) = 433 - 11 * calc.sin(calc.pi * (x - 750) / 111) - 6 * (x - 750) / 111
  line(..range(0, 13).map(k => { let x = 750 + 111 * k / 12; _p(x, ytop(x)) }), stroke: 1.3pt)
  line(_p(861, 427), _p(858, 445), _p(848, 462), _p(830, 463), _p(805, 461), _p(785, 466), _p(770, 470), _p(750, 433), stroke: 1.3pt)
  for k in range(1, 12) {
    let x = 750 + 111 * k / 12
    line(_p(x, ytop(x)), _p(x + (805 - x) * 0.08, ytop(x) + 9), stroke: 0.9pt)
  }
  _arr((791, 458), (783, 445), st: 1pt)
  // 电池
  _batt(((1092, 415), (1262, 432), (1262, 600), (1092, 567)), ((1262, 432), (1325, 430), (1325, 585), (1262, 600)), ((1092, 415), (1140, 403), (1325, 430), (1262, 432)))
  _nut(1152, 405); _nut(1258, 420)
  _sg(528, 325, [+], sz: 16pt); _sg(228, 280, [−], sz: 16pt)
  _sg(1130, 380, [+], sz: 16pt); _sg(1282, 400, [−], sz: 14pt)
})

// 图 26-22：研究金属中导电的装置
#let fig-26-22() = canvas(length: 0.01095cm, {
  import draw: *
  let wire(..pts) = line(..pts.pos().map(_pt), stroke: 1.5pt)
  // 电池 A（三节）
  _cyl(183, 240, 400, 520, 10)
  _cyl(290, 350, 400, 525, 10)
  _cyl(237, 295, 378, 545, 10)
  for (x, y) in ((212, 395), (226, 394), (270, 372), (283, 372), (320, 392), (335, 392), (270, 408), (283, 408)) { rect(_p(x - 4, y - 5), _p(x + 4, y + 3), fill: white, stroke: 0.9pt) }
  line(_p(212, 390), _p(214, 358), _p(250, 352), _p(270, 366), stroke: 1.3pt)
  line(_p(283, 366), _p(298, 352), _p(318, 378), stroke: 1.3pt)
  // 电阻线、滑动触点
  wire((322, 388), (322, 255), (338, 255))
  line(_p(338, 255), _p(345, 242), _p(355, 266), _p(366, 242), _p(377, 266), _p(388, 242), _p(399, 266), _p(406, 255), _p(430, 255), stroke: 1.5pt)
  wire((383, 180), (383, 240))
  line(_p(383, 232), _p(378, 222), _p(388, 222), close: true, fill: black)
  wire((383, 180), (527, 180))
  circle(_p(527, 180), radius: 5, fill: black)
  wire((527, 180), (532, 105), (806, 76), (806, 234))
  wire((527, 180), (530, 325), (572, 325))
  // 玻璃泡：上半圆、下部带小尾
  line(_p(570, 335), _p(570, 505), _p(590, 520), _p(612, 522), _p(626, 532), _p(640, 522), _p(662, 520), _p(680, 505), _p(680, 335), stroke: 1.5pt)
  bezier(_p(570, 335), _p(680, 335), _p(570, 260), _p(680, 260), stroke: 1.5pt)
  line(_p(574, 345), _p(574, 500), stroke: 0.7pt)
  // 金属圆筒与灯丝
  _cyl(598, 650, 372, 432, 8)
  line(_p(624, 340), _p(624, 480), stroke: 0.9pt, dash: "dashed")
  line(_p(624, 340), _p(622, 330), _p(572, 325), stroke: 1pt)
  wire((570, 475), (265, 408))
  wire((650, 402), (1105, 402), (1108, 190), (1160, 178), (1225, 172), (1228, 242))
  circle(_p(682, 402), radius: 4, fill: black)
  circle(_p(570, 475), radius: 4, fill: black)
  // 电流计
  _quad((820, 228), (885, 213), (1000, 234), (950, 250), fill: white)
  _quad((820, 228), (950, 250), (950, 358), (820, 332), fill: white)
  _quad((950, 250), (1000, 234), (1000, 345), (950, 358), fill: white)
  _hatch((950, 250), (1000, 234), (1000, 345), (950, 358), 6)
  // 表盘：弧形刻度带（四角 (840,245) (918,257) (905,290) (850,277)），刻线自顶弧向下，小箭头表示指针
  let ytop(x) = 245 - 5 * calc.sin(calc.pi * (x - 840) / 78) + 12 * (x - 840) / 78
  line(..range(0, 11).map(k => { let x = 840 + 78 * k / 10; _p(x, ytop(x)) }), stroke: 1.2pt)
  line(_p(918, 257), _p(905, 290), _p(880, 286), _p(850, 277), _p(840, 245), stroke: 1.2pt)
  for k in range(1, 10) {
    let x = 840 + 78 * k / 10
    line(_p(x, ytop(x)), _p(x - 1, ytop(x) + 9), stroke: 0.9pt)
  }
  _arr((861, 270), (854, 256), st: 1pt)
  line(_p(798, 232), _p(822, 237), stroke: 1.5pt)
  line(_p(978, 262), _p(1025, 268), stroke: (paint: black, thickness: 3.4pt))
  line(_p(978, 262), _p(1025, 268), stroke: (paint: white, thickness: 1.8pt))
  wire((1022, 266), (1018, 86), (1335, 115), (1336, 258))
  // 电池 B
  _batt(((1168, 255), (1345, 277), (1345, 442), (1168, 405)), ((1345, 277), (1400, 272), (1400, 432), (1345, 442)), ((1168, 255), (1215, 247), (1400, 272), (1345, 277)))
  _nut(1230, 247); _nut(1335, 262)
  _sg(1205, 230, [+], sz: 16pt); _sg(1368, 250, [−], sz: 14pt)
  // 标注
  _lab(340, 155, [电阻线], sz: 11pt)
  _lab(632, 190, [抽成真空], sz: 11pt)
  _lab(632, 232, [的玻璃泡], sz: 11pt)
  _lab(908, 190, [电流计], sz: 11pt)
  _lab(745, 352, [灯丝], sz: 11pt)
  _arr((715, 360), (660, 374))
  _lab(500, 372, [金属], sz: 11pt)
  _lab(500, 414, [圆筒], sz: 11pt)
  _arr((540, 392), (594, 392))
  _lab(370, 553, [电池 $A$], sz: 11pt)
  _lab(1240, 470, [电池 $B$], sz: 11pt)
})

#let _tubeshell(top, bot, cap, ec, erx, ery) = {
  draw.catmull(..top.map(_pt), stroke: 1.5pt)
  draw.catmull(..bot.map(_pt), stroke: 1.5pt)
  draw.bezier(_pt(top.first()), _pt(bot.first()), _pt(cap.at(0)), _pt(cap.at(1)), stroke: 1.5pt)
  draw.circle(_pt(ec), radius: (erx, ery), stroke: 1.5pt)
}
#let _dot(x, y, r: 4) = draw.circle(_p(x, y), radius: r, fill: black)

// 图 26-24：简单的二极管改成电子枪
#let fig-26-24() = canvas(length: 0.014cm, {
  import draw: *
  let wire(..pts) = line(..pts.pos().map(_pt), stroke: 1.4pt)
  _tubeshell(((160, 68), (200, 70), (300, 76), (380, 64), (440, 55)), ((150, 142), (210, 150), (300, 163), (380, 190), (448, 202)),
    ((132, 85), (132, 128)), (472, 128), 40, 74)
  line(_p(226, 112), _p(468, 125), stroke: 0.7pt)
  line(_p(226, 112), _p(440, 112), stroke: 0.5pt)
  line(_p(226, 112), _p(440, 138), stroke: 0.5pt)
  circle(_p(468, 125), radius: 3, fill: white, stroke: 0.8pt)
  _cyl(189, 224, 92, 128, 7)
  wire((206, 86), (206, 38), (127, 45), (127, 342))
  wire((207, 128), (207, 355))
  wire((228, 152), (233, 176), (365, 258), (368, 318))
  wire((208, 205), (360, 262), (470, 276), (477, 328))
  _dot(207, 152); _dot(228, 152); _dot(208, 205, r: 6)
  // 两节电池
  _cyl(97, 155, 345, 478, 8)
  _cyl(160, 222, 360, 495, 8)
  for (x, y) in ((127, 342), (147, 342), (180, 357), (208, 357)) { rect(_p(x - 4, y - 5), _p(x + 4, y + 3), fill: white, stroke: 0.9pt) }
  line(_p(147, 337), _p(150, 318), _p(188, 320), _p(182, 352), stroke: 1.3pt)
  // 电池箱
  _batt(((307, 337), (500, 352), (500, 505), (312, 492)), ((500, 352), (545, 340), (545, 492), (500, 505)), ((307, 337), (350, 322), (545, 340), (500, 352)))
  _nut(365, 326); _nut(475, 343)
  line(_p(375, 328), _p(465, 340), stroke: 0.8pt)
  _sg(350, 305, [−], sz: 15pt); _sg(493, 313, [+], sz: 15pt)
  _lab(275, 14, [孔], sz: 11pt)
  _carr((262, 30), (252, 70), (228, 108))
  _lab(555, 18, [亮点], sz: 11pt)
  _carr((540, 34), (520, 82), (480, 122))
})

// 图 26-25：给电子枪加一对水平偏转板，做成静电计
#let fig-26-25() = canvas(length: 0.0157cm, {
  import draw: *
  let wire(..pts) = line(..pts.pos().map(_pt), stroke: 1.4pt)
  _tubeshell(((118, 124), (200, 122), (290, 142), (350, 127), (405, 105)), ((110, 205), (200, 213), (290, 238), (350, 247), (420, 252)),
    ((92, 140), (92, 190)), (428, 178), 34, 76)
  line(_p(180, 170), _p(425, 178), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  _dot(428, 178)
  _cyl(145, 178, 145, 182, 7)
  _quad((190, 152), (222, 148), (235, 157), (204, 161), fill: luma(225), st: 1pt)
  _quad((190, 180), (222, 176), (238, 187), (206, 192), fill: luma(225), st: 1pt)
  for (x, y) in ((190, 141), (203, 137), (216, 141), (228, 145)) { _sg(x, y, [+], sz: 9pt) }
  for (x, y) in ((205, 200), (222, 197)) { _sg(x, y, [−], sz: 9pt) }
  wire((207, 100), (207, 136))
  wire((207, 196), (207, 225))
  _dot(160, 203, r: 3); _dot(183, 206, r: 3); _dot(207, 206, r: 3)
  wire((85, 375), (85, 92), (153, 92), (153, 138))
  wire((162, 258), (162, 402))
  wire((162, 258), (310, 298), (322, 362))
  wire((183, 210), (183, 235), (425, 326), (432, 380))
  _dot(162, 258, r: 6)
  _cyl(52, 112, 392, 525, 8)
  _cyl(115, 178, 402, 545, 8)
  for (x, y) in ((82, 393), (100, 393), (145, 408), (165, 408)) { rect(_p(x - 4, y - 5), _p(x + 4, y + 3), fill: white, stroke: 0.9pt) }
  line(_p(100, 388), _p(102, 372), _p(135, 372), _p(140, 402), stroke: 1.3pt)
  _batt(((262, 378), (432, 398), (432, 558), (266, 538)), ((432, 398), (497, 390), (497, 545), (432, 558)), ((262, 378), (310, 362), (497, 390), (432, 398)))
  _nut(322, 368); _nut(432, 385)
  _sg(300, 345, [−], sz: 15pt); _sg(453, 358, [+], sz: 15pt)
  _lab(287, 62, [偏转板], sz: 11pt)
  _carr((297, 78), (292, 112), (240, 150))
  _lab(500, 85, [亮点], sz: 11pt)
  _arr((470, 100), (447, 134))
  _lab(483, 172, [偏转板上], sz: 10pt, anchor: "west")
  _lab(483, 202, [无电荷时], sz: 10pt, anchor: "west")
  _lab(483, 232, [光点的], sz: 10pt, anchor: "west")
  _lab(483, 262, [位置], sz: 10pt, anchor: "west")
  _arr((480, 178), (438, 178))
})

// 图 26-26：示波管有第二对板，使光点水平偏转
#let fig-26-26() = canvas(length: 0.0157cm, {
  import draw: *
  let wire(..pts) = line(..pts.pos().map(_pt), stroke: 1.4pt)
  _tubeshell(((118, 168), (200, 168), (280, 182), (340, 190), (410, 172), (480, 160)), ((112, 238), (200, 252), (300, 262), (400, 290), (480, 306)),
    ((98, 185), (98, 222)), (490, 235), 38, 73)
  line(_p(180, 210), _p(470, 222), stroke: 0.7pt)
  line(_p(180, 218), _p(470, 226), stroke: 0.5pt)
  _cyl(146, 178, 187, 228, 7)
  _quad((192, 198), (225, 196), (234, 206), (201, 209), fill: white, st: 1pt)
  _quad((192, 222), (225, 222), (236, 232), (202, 234), fill: white, st: 1pt)
  rect(_p(242, 208), _p(266, 228), stroke: 1pt, fill: white)
  rect(_p(248, 203), _p(272, 222), stroke: 1pt, fill: white)
  wire((165, 140), (165, 172))
  wire((165, 250), (165, 300))
  wire((186, 250), (186, 300))
  line(_p(208, 128), _p(214, 136), _p(214, 275), _p(208, 285), stroke: 1.4pt)
  line(_p(260, 128), _p(266, 136), _p(266, 312), _p(260, 322), stroke: 1.4pt)
  _dot(165, 172, r: 3); _dot(165, 255, r: 3); _dot(186, 255, r: 3); _dot(214, 255, r: 3); _dot(266, 180, r: 3); _dot(266, 258, r: 3)
  _lab(443, 76, [接扫描电路的], sz: 11pt)
  _lab(443, 106, [水平偏转板], sz: 11pt)
  _carr((322, 100), (300, 132), (268, 150))
  _lab(72, 362, [竖直偏转板接到], sz: 11pt, anchor: "west")
  _lab(72, 392, [我们要测量的], sz: 11pt, anchor: "west")
  _lab(72, 420, [变化电荷的来源], sz: 11pt, anchor: "west")
  _carr((240, 340), (236, 312), (216, 290))
})
