// 第 27 章 CeTZ 矢量重绘：图 27-2、27-3、27-7、27-19。位置与数据按原书扫描页量取，仅供示意。
#import "@preview/cetz:0.4.2": canvas, draw
#import "../lib.typ": vect

// 图 27-2：电荷共享。
#let fig-27-2() = canvas(length: 1cm, {
  import draw: *
  let sph(c, n, r: 0.9) = {
    circle(c, radius: r, stroke: 0.9pt)
    let pts = if n == 6 { ((0, 0.55), (-0.5, 0.25), (0.5, 0.25), (-0.5, -0.25), (0.5, -0.25), (0, -0.55)) }
      else if n == 4 { ((0, 0.55), (-0.55, 0), (0.55, 0), (0, -0.55)) } else { () }
    for p in pts { content((c.at(0) + p.at(0), c.at(1) + p.at(1)), text(size: 9pt)[+]) }
  }
  // (a)
  content((-3.2, 2.6), text(size: 8pt)[(a)], anchor: "west")
  sph((-1.2, 2.6), 6); sph((2.2, 2.6), 0)
  // (b)
  content((-3.2, 0.2), text(size: 8pt)[(b)], anchor: "west")
  sph((-0.8, 0.2), 4); sph((0.8, 0.2), 4)
  // (c)
  content((-3.2, -2.4), text(size: 8pt)[(c)], anchor: "west")
  sph((-1.2, -2.4), 4); sph((2.2, -2.4), 4)
})

// 图 27-3：比较两个电荷 A、B：依次放在离第三个电荷 X 同样远处。
#let fig-27-3() = canvas(length: 1cm, {
  import draw: *
  let ball(c, s) = { circle(c, radius: 0.5, stroke: 0.9pt); content(c, text(size: 9pt, style: "italic")[#s]) }
  let dim(a, b, y) = {
    line((a, y), (b, y), mark: (start: "|", end: "|"), stroke: 0.6pt)
    content(((a + b) / 2, y), text(size: 8pt, style: "italic")[d], fill: white, frame: "rect", stroke: none, padding: 0.05)
  }
  // 上：A 与 X
  ball((0, 2.4), "A"); ball((5, 2.4), "X")
  dim(0, 5, 1.5)
  line((-0.2, 3.2), (-1.4, 3.2), mark: (end: ">", fill: black), stroke: 1.2pt)
  content((-0.8, 3.55), text(size: 8pt)[$vect(F)_A$])
  line((-1.6, 0.8), (6.2, 0.8), stroke: 0.6pt)
  // 下：B 与 X
  ball((0, -1.6), "B"); ball((5, -1.6), "X")
  dim(0, 5, -0.7)
  line((-0.2, -1.0 - 0.1), (-1.9, -1.0 - 0.1), mark: (end: ">", fill: black), stroke: 1.8pt)
  content((-1.1, -0.65), text(size: 8pt)[$vect(F)_B$])
})

// 图 27-7：均匀带电平面周围的电力场（侧视）。
#let fig-27-7() = canvas(length: 1cm, {
  import draw: *
  let xs = range(8).map(i => i * 0.9)
  for x in xs {
    line((x, 0.35), (x, 1.5), mark: (end: ">", fill: black), stroke: 1pt)
    line((x, -0.35), (x, -1.5), mark: (end: ">", fill: black), stroke: 1pt)
  }
  line((-0.5, 0.18), (6.8, 0.18), stroke: 0.9pt)
  line((-0.5, -0.18), (6.8, -0.18), stroke: 0.9pt)
  for x in range(14) { content((-0.25 + x * 0.5, 0), text(size: 8pt)[+]) }
})

// 图 27-19：五袋弹子的质量（数据取自表 27-1，单位 kg）。
#let fig-27-19() = canvas(length: 1cm, {
  import draw: *
  let m = (("A", 0.0280), ("B", 0.0056), ("C", 0.0168), ("D", 0.0112), ("E", 0.0224))
  let s = 140  // cm per kg
  line((0, 0), (0, 0.0300 * s + 0.2), stroke: 0.8pt)
  for v in (0.0100, 0.0200, 0.0300) {
    line((-0.1, v * s), (0.1, v * s), stroke: 0.8pt)
    line((0.1, v * s), (7, v * s), stroke: (dash: "dashed", thickness: 0.4pt, paint: gray))
    content((-0.15, v * s), text(size: 8pt)[#v], anchor: "east")
  }
  line((0, 0), (7, 0), stroke: 0.8pt)
  for (i, (n, v)) in m.enumerate() {
    let x = 0.9 + i * 1.3
    line((x, 0), (x, v * s), mark: (end: ">", fill: black), stroke: 1.1pt)
    content((x, -0.3), text(size: 9pt)[#n])
  }
  content((-1.3, 2.3), text(size: 8pt)[质量/kg], angle: 90deg)
})

// ======================================================================
// 以下为第二批重绘：图 27-12、27-14、27-15、27-18、27-22、27-24 与习题图 27-25…27-33。
// 坐标取自原书扫描页裁图的像素坐标（y 向下），由各图自己的比例 s（厘米/像素）换算；仅供示意，几何、布局与原图一致。
// ======================================================================
#let _pt(s, p) = (p.at(0) * s, -p.at(1) * s)
#let _pl(s, ..a) = draw.line(..a.pos().map(p => _pt(s, p)), ..a.named())
#let _dot(s, p, r: 4) = draw.circle(_pt(s, p), radius: r * s, fill: black, stroke: none)
#let _arr(s, a, b, th: 1pt, both: false, sc: 0.7) = draw.line(_pt(s, a), _pt(s, b), stroke: th,
  mark: if both { (start: ">", end: ">", fill: black, scale: sc) } else { (end: ">", fill: black, scale: sc) })
#let _txt(s, p, body, sz: 7.5pt, anchor: "center", fill: none) = draw.content(_pt(s, p), text(size: sz)[#body],
  anchor: anchor, fill: fill, frame: if fill == none { none } else { "rect" }, stroke: none, padding: 0.03)
// 电池：前面 (x0,y0)-(x1,y1)，右侧与顶面向右上偏移 (dx,dy)；两个接线柱 tl、tr 及其连线
#let _bat(s, x0, y0, x1, y1, tl, tr, dx: 18, dy: 16, hatch: 3) = {
  _pl(s, (x0, y0), (x1, y0), (x1, y1), (x0, y1), close: true, fill: white, stroke: 0.9pt)
  _pl(s, (x0, y0), (x0 + dx, y0 - dy), (x1 + dx, y0 - dy), (x1, y0), stroke: 0.9pt)
  _pl(s, (x1, y0), (x1 + dx, y0 - dy), (x1 + dx, y1 - dy), (x1, y1), stroke: 0.9pt)
  for k in range(1, hatch + 1) {
    let t = k / (hatch + 1)
    _pl(s, (x1 + dx * t, y0 - dy * t), (x1 + dx * t, y1 - dy * t), stroke: 0.5pt)
  }
  _pl(s, tl, tr, stroke: 1.6pt)
  for t in (tl, tr) { draw.circle(_pt(s, t), radius: 6 * s, fill: white, stroke: 0.8pt) }
}
// 透视平板：L 前左角；R 沿前缘的向量；K 指向后方的向量；th 厚度；dashes (列数, 行数) 画负电荷短横
#let _plate(s, L, R, K, th: 6, dashes: none) = {
  let a = L
  let b = (L.at(0) + R.at(0), L.at(1) + R.at(1))
  let c = (b.at(0) + K.at(0), b.at(1) + K.at(1))
  let d = (a.at(0) + K.at(0), a.at(1) + K.at(1))
  _pl(s, a, b, c, d, close: true, fill: white, stroke: 0.8pt)
  _pl(s, a, b, (b.at(0), b.at(1) + th), (a.at(0), a.at(1) + th), close: true, fill: black, stroke: 0.6pt)
  _pl(s, b, c, (c.at(0), c.at(1) + th), (b.at(0), b.at(1) + th), close: true, fill: luma(90), stroke: 0.6pt)
  if dashes != none {
    for i in range(dashes.at(0)) {
      for j in range(dashes.at(1)) {
        let u = (i + 0.5) / dashes.at(0) * 0.9 + 0.05 + if calc.odd(j) { 0.03 } else { 0 }
        let v = (j + 0.5) / dashes.at(1) * 0.8 + 0.1
        let cx = a.at(0) + R.at(0) * u + K.at(0) * v
        let cy = a.at(1) + R.at(1) * u + K.at(1) * v
        _pl(s, (cx - R.at(0) * 0.03, cy - R.at(1) * 0.03), (cx + R.at(0) * 0.03, cy + R.at(1) * 0.03), stroke: 0.8pt)
      }
    }
  }
}
// 平行板侧视：一条粗线
#let _bar(s, x0, x1, y, th: 2.4pt) = _pl(s, (x0, y), (x1, y), stroke: th)
#let _frame(s, x0, y0, x1, y1) = draw.rect(_pt(s, (x0, y0)), _pt(s, (x1, y1)), stroke: 1pt)

// 图 27-12：通过一个窄锥向下看平面（两个高度）
#let fig-27-12() = canvas(length: 1cm, {
  let s = 0.0155
  let panel(A, cone, patchp, hbase, hfoot, force-end) = {
    let (fl, bl, br, fr) = patchp
    _pl(s, fl, bl, br, fr, close: true, fill: luma(205), stroke: 0.8pt)
    _pl(s, A, fl, stroke: 0.8pt); _pl(s, A, br, stroke: 0.8pt)
    _pl(s, A, bl, stroke: (thickness: 0.6pt, dash: "dashed")); _pl(s, A, fr, stroke: (thickness: 0.6pt, dash: "dashed"))
    // 小锥
    let (q1, q2, q3, q4) = cone
    _pl(s, q1, q2, q3, q4, close: true, fill: luma(225), stroke: 0.7pt)
    for q in cone { _pl(s, A, q, stroke: 0.6pt) }
    _dot(s, A, r: 4)
    // 高度
    _pl(s, (A.at(0) + 2, A.at(1) + 22), (A.at(0) + 2, hfoot - 6), stroke: (thickness: 0.7pt, dash: "dashed"))
    _arr(s, (A.at(0) + 2, hfoot - 25), (A.at(0) + 2, hfoot - 3), th: 0.6pt, sc: 0.5)
    _arr(s, (A.at(0) + 2, A.at(1) + 45), (A.at(0) + 2, A.at(1) + 22), th: 0.6pt, sc: 0.5)
    _pl(s, (A.at(0) + 2, hfoot), hbase, stroke: (thickness: 0.7pt, dash: "dashed"))
    _arr(s, A, force-end, th: 1.8pt, sc: 0.8)
  }
  // 上图
  panel((55, 55), ((88, 95), (108, 88), (104, 108), (90, 110)),
    ((193, 282), (232, 256), (342, 270), (300, 297)), (193, 282), 252, (36, 28))
  _txt(s, (80, 38), [阴影区里的电荷对\ 该电荷所施的力], anchor: "west")
  _txt(s, (350, 190), [阴影区是透过锥\ 看到的平面面积], anchor: "west")
  _pl(s, (345, 212), (342, 236), (322, 268), stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.5))
  _txt(s, (45, 175), [高度], anchor: "east")
  // 下图
  panel((55, 365), ((92, 408), (112, 402), (108, 425), (94, 427)),
    ((297, 770), (372, 717), (558, 738), (500, 805)), (297, 770), 708, (38, 338))
  _txt(s, (145, 385), [阴影区里的电荷\ 所施的力], anchor: "west")
  _pl(s, (128, 372), (118, 350), (80, 343), (58, 350), stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.5))
  _txt(s, (322, 600), [阴影区是透过与\ 上面同一个锥看到\ 的平面面积], anchor: "west", fill: white)
  _pl(s, (478, 650), (484, 680), (470, 727), stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.5))
  _txt(s, (45, 620), [高度], anchor: "east")
})

// 图 27-14：两块带电板与电池，球保持平衡。(a) 示意透视图 (b) 侧视草图
#let fig-27-14() = canvas(length: 1cm, {
  let s = 0.0125
  _txt(s, (38, 60), [(a)], sz: 8pt, anchor: "west")
  _txt(s, (38, 490), [(b)], sz: 8pt, anchor: "west")
  // (a)
  _bat(s, 48, 312, 195, 405, (80, 298), (178, 298), dx: 20, dy: 15)
  _plate(s, (215, 232), (290, 4), (77, -58), dashes: (7, 4))
  _plate(s, (215, 143), (290, 3), (77, -48))
  _pl(s, (80, 292), (80, 104), (90, 97), (284, 97), stroke: 0.9pt)
  _dot(s, (289, 107), r: 5)
  _pl(s, (178, 292), (178, 266), (186, 262), (288, 262), (292, 244), stroke: 0.9pt)
  _txt(s, (370, 50), [#text(size: 11pt)[+]电荷在下表面], sz: 8pt)
  _pl(s, (528, 56), (556, 96), (544, 144), stroke: 0.7pt, mark: (end: ">", fill: black, scale: 0.5))
  // (b)
  _bar(s, 160, 565, 487, th: 2.8pt); _bar(s, 160, 565, 598, th: 2.8pt)
  _dot(s, (183, 485), r: 5); _dot(s, (180, 602), r: 5)
  _bat(s, 70, 715, 205, 805, (103, 702), (222, 702), dx: 20, dy: 15)
  _pl(s, (103, 696), (103, 462), (112, 455), (176, 455), (183, 484), stroke: 0.9pt)
  _pl(s, (180, 602), (222, 696), stroke: 0.9pt)
  _txt(s, (80, 676), [+], sz: 10pt); _txt(s, (216, 676), [−], sz: 10pt)
  _txt(s, (240, 512), [+], sz: 10pt); _txt(s, (240, 580), [−], sz: 10pt)
  _dot(s, (342, 552), r: 3.5)
  _arr(s, (342, 548), (342, 516), th: 1.2pt); _arr(s, (342, 556), (342, 588), th: 1.2pt)
  _txt(s, (378, 526), [$vect(F)_e$]); _txt(s, (378, 575), [$vect(F)_g$])
})

// 图 27-15：电池接法对调后，电力向下
#let fig-27-15() = canvas(length: 1cm, {
  let s = 0.0125
  _bar(s, 172, 600, 67); _bar(s, 172, 600, 178)
  _dot(s, (338, 64), r: 5); _dot(s, (338, 181), r: 5)
  _bat(s, 97, 288, 250, 385, (128, 276), (222, 276), dx: 18, dy: 14)
  _pl(s, (338, 64), (338, 28), (330, 18), (142, 18), (133, 28), (133, 196), (140, 205), (212, 205), (218, 212), (222, 270), stroke: 0.9pt)
  _pl(s, (338, 181), (338, 400), (330, 410), (70, 410), (60, 400), (60, 248), (68, 240), (120, 240), (128, 270), stroke: 0.9pt)
  _txt(s, (315, 82), [−], sz: 10pt); _txt(s, (315, 160), [+], sz: 10pt)
  _txt(s, (113, 255), [+], sz: 10pt); _txt(s, (243, 255), [−], sz: 10pt)
  _dot(s, (437, 105), r: 3.5)
  _arr(s, (437, 105), (437, 130), th: 1.2pt); _arr(s, (437, 130), (437, 162), th: 1.2pt)
  _txt(s, (473, 100), [$vect(F)_g$]); _txt(s, (473, 156), [$vect(F)_e$])
})

// 图 27-18：左列终端速度，右列驱动力。(a) 无电池 (b) 一个电池 (c) 两个电池
#let fig-27-18() = canvas(length: 1cm, {
  let s = 0.0095
  _txt(s, (440, 45), [终端速度], sz: 8.5pt)
  _txt(s, (1138, 45), [驱动力], sz: 8.5pt)
  for (t, y) in (([(a)], 127), ([(b)], 420), ([(c)], 845)) { _txt(s, (75, y), t, sz: 8.5pt) }
  for dx in (0, 690) {
    let X(x) = x + dx
    // (a)
    _bar(s, X(273), X(606 + dx / 690 * 11), 101); _bar(s, X(273), X(606 + dx / 690 * 11), 242)
    // (b)
    _bar(s, X(273), X(606 + dx / 690 * 11), 391); _bar(s, X(273), X(606 + dx / 690 * 11), 535)
    _dot(s, (X(310), 388), r: 5); _dot(s, (X(310), 538), r: 5)
    draw.rect(_pt(s, (X(153), 600)), _pt(s, (X(276), 688)), stroke: 0.9pt)
    _pl(s, (X(310), 388), (X(310), 352), (X(302), 345), (X(130), 345), (X(122), 353), (X(122), 562), (X(130), 570), (X(165), 570), (X(165), 600), stroke: 0.9pt)
    _pl(s, (X(310), 538), (X(310), 562), (X(302), 570), (X(270), 570), (X(262), 578), (X(262), 600), stroke: 0.9pt)
    _txt(s, (X(310), 408), [+], sz: 9pt); _txt(s, (X(310), 523), [−], sz: 9pt)
    _txt(s, (X(160), 583), [+], sz: 9pt); _txt(s, (X(270), 583), [−], sz: 9pt)
    // (c)
    _bar(s, X(273), X(606 + dx / 690 * 11), 823); _bar(s, X(273), X(606 + dx / 690 * 11), 968)
    _dot(s, (X(302), 820), r: 5); _dot(s, (X(302), 970), r: 5)
    draw.rect(_pt(s, (X(155), 1065)), _pt(s, (X(277), 1152)), stroke: 0.9pt)
    draw.rect(_pt(s, (X(300), 1065)), _pt(s, (X(421), 1152)), stroke: 0.9pt)
    _pl(s, (X(302), 820), (X(302), 788), (X(294), 780), (X(130), 780), (X(122), 788), (X(122), 1022), (X(130), 1030), (X(167), 1030), (X(167), 1065), stroke: 0.9pt)
    _pl(s, (X(262), 1065), (X(262), 1048), (X(270), 1040), (X(302), 1040), (X(310), 1048), (X(310), 1065), stroke: 0.9pt)
    _pl(s, (X(302), 970), (X(302), 998), (X(310), 1006), (X(390), 1006), (X(397), 1014), (X(397), 1065), stroke: 0.9pt)
    _txt(s, (X(302), 842), "+ +", sz: 7.5pt); _txt(s, (X(302), 957), "− −", sz: 7.5pt)
    _txt(s, (X(163), 1050), [+], sz: 9pt); _txt(s, (X(240), 1050), [−], sz: 9pt)
    _txt(s, (X(309), 1050), [+], sz: 9pt); _txt(s, (X(410), 1050), [−], sz: 9pt)
  }
  // 左列：速度
  _dot(s, (440, 174), r: 4.5); _arr(s, (440, 176), (440, 211), th: 1pt)
  _txt(s, (470, 174), [$vect(v)_0$])
  _dot(s, (440, 462), r: 4.5); _txt(s, (505, 460), [$vect(v) = 0$])
  _dot(s, (440, 892), r: 4.5); _arr(s, (440, 888), (440, 858), th: 1pt)
  _txt(s, (476, 893), [$-vect(v)_0$])
  // 右列：力
  _dot(s, (1137, 174), r: 4.5); _arr(s, (1137, 176), (1137, 210), th: 1.6pt)
  _txt(s, (1165, 172), [$vect(F)_g$])
  _dot(s, (1137, 463), r: 4.5)
  _arr(s, (1137, 460), (1137, 428), th: 1.2pt); _arr(s, (1137, 466), (1137, 497), th: 1.2pt)
  _txt(s, (1164, 438), [$vect(F)_e$]); _txt(s, (1164, 486), [$vect(F)_g$])
  _dot(s, (1137, 892), r: 4.5)
  _arr(s, (1137, 888), (1137, 832), th: 1pt)
  _arr(s, (1137, 895), (1137, 925), th: 1.6pt)
  _txt(s, (1180, 861), [$2 vect(F)_e$]); _txt(s, (1166, 905), [$vect(F)_g$])
})

// 图 27-22：板面积与板间距（(a) 增大面积 (b) 间距加倍）
#let fig-27-22() = canvas(length: 1cm, {
  let s = 0.0105
  // 一组：上板、下板、电池、导线、尺寸标注
  let grp(y0, big, gap, lbl, ex) = {
    // y0：上板前左角的 y；big：是否大板
    if big {
      _bat(s, 1035, y0 + 47, 1200, y0 + 162, (1062, y0 + 29), (1180, y0 + 29), dx: 18, dy: 20)
      _plate(s, (297, y0 + 57), (438, 17), (145, -103), th: 7, dashes: none)
      _plate(s, (297, y0 + 115), (436, 17), (145, -103), th: 7, dashes: (9, 4))
    }
  }
  // (a) 上组
  _bat(s, 1035, 170, 1200, 285, (1062, 152), (1180, 152), dx: 18, dy: 20)
  _plate(s, (477, 172), (237, 5), (68, -45), th: 6, dashes: (5, 3))
  _plate(s, (477, 108), (241, 10), (68, -45), th: 6)
  _dot(s, (730, 88), r: 5)
  _pl(s, (730, 88), (730, 42), (738, 35), (1172, 35), (1180, 43), (1180, 152), stroke: 0.9pt)
  _pl(s, (735, 182), (740, 190), (920, 192), (930, 184), (930, 125), (938, 118), (1054, 118), (1062, 126), (1062, 152), stroke: 0.9pt)
  _arr(s, (628, 163), (625, 128), th: 1.6pt); _dot(s, (628, 163), r: 4)
  // (a) 大板组
  _bat(s, 1035, 430, 1200, 545, (1062, 412), (1180, 412), dx: 18, dy: 20)
  _plate(s, (297, 445), (436, 17), (145, -103), th: 7, dashes: (9, 4))
  _plate(s, (297, 383), (438, 17), (145, -103), th: 7)
  _dot(s, (787, 340), r: 5)
  _pl(s, (787, 340), (788, 282), (796, 275), (922, 275), (930, 283), (930, 318), (938, 325), (1172, 325), (1180, 333), (1180, 412), stroke: 0.9pt)
  _pl(s, (790, 425), (790, 448), (798, 455), (918, 455), (930, 447), (932, 380), (940, 372), (1054, 372), (1062, 380), (1062, 412), stroke: 0.9pt)
  _arr(s, (545, 440), (545, 405), th: 1.6pt); _dot(s, (545, 440), r: 4)
  // 尺寸 d
  let dimd(x, yt, yb, ytop_line, ybot_line, lbl, xr) = {
    _pl(s, (x, ytop_line), (xr, ytop_line), stroke: (thickness: 0.7pt, dash: "dashed"))
    _pl(s, (x, ybot_line), (xr, ybot_line), stroke: (thickness: 0.7pt, dash: "dashed"))
    _arr(s, (x, yt), (x, ytop_line - 4), th: 0.7pt, sc: 0.5)
    _arr(s, (x, yb), (x, ybot_line + 4), th: 0.7pt, sc: 0.5)
    _txt(s, (x, (ytop_line + ybot_line) / 2), lbl, sz: 8pt, fill: white)
  }
  dimd(400, 65, 218, 112, 172, [$d$], 474)
  dimd(222, 340, 487, 388, 440, [$d$], 294)
  _txt(s, (125, 85), [(a)], sz: 8.5pt)
  // (b) 上：板距 d
  _bat(s, 1035, 740, 1200, 850, (1062, 722), (1180, 722), dx: 18, dy: 20)
  _plate(s, (477, 792), (247, 8), (68, -47), th: 6, dashes: (5, 3))
  _plate(s, (477, 725), (247, 10), (68, -47), th: 6)
  _dot(s, (740, 705), r: 5)
  _pl(s, (740, 705), (740, 640), (748, 632), (1172, 652), (1180, 660), (1180, 722), stroke: 0.9pt)
  _pl(s, (742, 815), (748, 832), (912, 836), (924, 828), (932, 690), (940, 683), (1054, 683), (1062, 691), (1062, 722), stroke: 0.9pt)
  _arr(s, (606, 778), (604, 745), th: 1.6pt); _dot(s, (606, 778), r: 4)
  dimd(400, 678, 835, 724, 790, [$d$], 474)
  // (b) 下：板距 2d
  _bat(s, 1038, 1010, 1200, 1112, (1062, 992), (1180, 992), dx: 18, dy: 20)
  _plate(s, (477, 1078), (247, 8), (68, -42), th: 6, dashes: (5, 3))
  _plate(s, (477, 958), (247, 8), (68, -40), th: 6)
  _dot(s, (735, 935), r: 5)
  _pl(s, (735, 935), (735, 900), (743, 892), (1172, 892), (1180, 900), (1180, 992), stroke: 0.9pt)
  _pl(s, (740, 1100), (748, 1115), (916, 1117), (928, 1108), (930, 950), (938, 942), (1054, 942), (1062, 950), (1062, 992), stroke: 0.9pt)
  _arr(s, (606, 1012), (606, 990), th: 1.6pt); _dot(s, (606, 1012), r: 4)
  dimd(400, 905, 1130, 958, 1075, [$2 d$], 474)
  _txt(s, (125, 710), [(b)], sz: 8.5pt)
  // 电池极性
  for (y) in (150, 410, 722, 992) {
    _txt(s, (1092, y - 22), [−], sz: 9pt); _txt(s, (1200, y - 22), [+], sz: 9pt)
  }
})

// 图 27-24：电子束计数与测电荷
#let fig-27-24() = canvas(length: 1cm, {
  let s = 0.0125
  let hatch(x0, y0, x1, y1) = {
    draw.rect(_pt(s, (x0, y0)), _pt(s, (x1, y1)), stroke: 0.8pt, fill: white)
    let k = 0
    while y0 + k * 5 < y1 + (x1 - x0) {
      let c = y0 + k * 5
      let ys = calc.min(c, y1)
      let xs = x0 + (c - ys)
      let xe = x1
      let ye = c - (x1 - x0)
      if ye < y0 { xe = x0 + (c - y0); ye = y0 }
      if xs < x1 and ye < y1 { _pl(s, (xs, ys), (xe, ye), stroke: 0.4pt) }
      k += 1
    }
  }
  let box(oy) = {
    draw.rect(_pt(s, (55, 65 + oy)), _pt(s, (590, 300 + oy)), radius: 0.3, fill: luma(230), stroke: none)
    _txt(s, (180, 125 + oy), [真空], sz: 7.5pt)
    _dot(s, (88, 208 + oy), r: 6)
    for dy in (-20, -10, 0, 10, 20) { _pl(s, (92, 208 + oy), (146, 208 + oy + dy), stroke: 0.4pt) }
    hatch(148, 150 + oy, 176, 206 + oy); hatch(148, 214 + oy, 176, 268 + oy)
    _pl(s, (176, 210 + oy), (500, 210 + oy), stroke: 0.5pt)
    _pl(s, (470, 145 + oy), (470, 300 + oy), stroke: 1.6pt)
  }
  _txt(s, (40, 15), [(a)], sz: 8.5pt); _txt(s, (40, 440), [(b)], sz: 8.5pt)
  box(0)
  // (a) 电子倍增器与计数器
  for (cx, cy) in ((492, 224), (508, 240), (498, 258)) {
    draw.arc(_pt(s, (cx, cy)), start: 110deg, stop: 290deg, radius: 0.12, anchor: "origin", stroke: 0.8pt)
  }
  _pl(s, (506, 262), (518, 268), (525, 285), (525, 345), stroke: 0.9pt)
  draw.rect(_pt(s, (468, 345)), _pt(s, (590, 420)), stroke: 1pt, fill: white)
  _txt(s, (529, 383), [*计数器*], sz: 8pt)
  _txt(s, (527, 158), [电子\ 倍增器], sz: 7.5pt)
  _pl(s, (537, 188), (542, 205), (522, 222), stroke: 0.7pt, mark: (end: ">", fill: black, scale: 0.5))
  // (b) 金属瓶
  box(407)
  draw.circle(_pt(s, (530, 610)), radius: 30 * s, fill: white, stroke: 0.9pt)
  _pl(s, (491, 603), (502, 603), (502, 618), (491, 618), stroke: 0.9pt)
  for k in range(3) { _pl(s, (522 + 4 * k, 625 - 2 * k), (540 + 4 * k, 600 - 2 * k), stroke: 0.4pt) }
  _txt(s, (545, 543), [金属瓶], sz: 7.5pt)
  _pl(s, (538, 558), (534, 580), stroke: 0.7pt, mark: (end: ">", fill: black, scale: 0.5))
})

// ---- 习题图 ----
// 图 27-25：A、B、C 三点在一直线上，AB = 2 cm，BC = 1 cm
#let fig-27-25() = canvas(length: 1cm, {
  let s = 0.0125
  _frame(s, 8, 8, 632, 215)
  _pl(s, (80, 92), (511, 92), stroke: 1.4pt)
  for (x, n) in ((80, [$A$]), (366, [$B$]), (511, [$C$])) {
    _dot(s, (x, 92), r: 7); _txt(s, (x, 66), n, sz: 8.5pt)
    _pl(s, (x, 102), (x, 162), stroke: 0.6pt)
  }
  _arr(s, (140, 148), (82, 148), th: 0.7pt, sc: 0.5); _arr(s, (306, 148), (364, 148), th: 0.7pt, sc: 0.5)
  _pl(s, (140, 148), (306, 148), stroke: 0.7pt)
  _txt(s, (223, 148), [2 cm], sz: 8pt, fill: white)
  _arr(s, (402, 148), (368, 148), th: 0.7pt, sc: 0.5); _arr(s, (478, 148), (509, 148), th: 0.7pt, sc: 0.5)
  _pl(s, (402, 148), (478, 148), stroke: 0.7pt)
  _txt(s, (440, 148), [1 cm], sz: 8pt, fill: white)
})

// 图 27-26：A–B 水平 2/√3 cm，B–C 竖直 1 cm
#let fig-27-26() = canvas(length: 1cm, {
  let s = 0.0125
  _frame(s, 8, 8, 633, 392)
  _pl(s, (187, 100), (448, 100), (448, 328), stroke: 2.2pt)
  for (c, n, nx, ny) in (((187, 100), [$A$], 153, 88), ((448, 100), [$B$], 482, 88), ((448, 328), [$C$], 483, 332)) {
    draw.circle(_pt(s, c), radius: 18 * s, fill: white, stroke: 0.9pt)
    _txt(s, (nx, ny), n, sz: 8.5pt)
  }
  _txt(s, (270, 62), [$display((2) / (sqrt(3)))$ cm], sz: 8pt)
  _txt(s, (476, 205), [1 cm], sz: 8pt)
})

// 图 27-27：正方形四角的带电球
#let fig-27-27() = canvas(length: 1cm, {
  let s = 0.0125
  let q(x, y) = (x - 90, y)
  _frame(s, 100 - 90, 8, 727 - 90, 625)
  for (c, t, n) in (((203, 133), [$+q$], [1]), ((588, 133), [$-q$], [2]), ((203, 515), [$-q$], [3]), ((588, 515), [$+q$], [4])) {
    draw.circle(_pt(s, q(..c)), radius: 52 * s, fill: white, stroke: 1pt)
    _txt(s, q(c.at(0), c.at(1) - 33), t, sz: 8pt); _txt(s, q(c.at(0), c.at(1) + 27), n, sz: 8pt)
  }
  _pl(s, q(205, 38), q(205, 66), stroke: 0.8pt); _pl(s, q(586, 38), q(586, 66), stroke: 0.8pt)
  _arr(s, q(360, 52), q(206, 52), th: 0.7pt, sc: 0.5); _arr(s, q(432, 52), q(585, 52), th: 0.7pt, sc: 0.5)
  _txt(s, q(396, 52), [$r$], sz: 8pt)
  _pl(s, q(650, 133), q(680, 133), stroke: 0.8pt); _pl(s, q(650, 517), q(680, 517), stroke: 0.8pt)
  _arr(s, q(665, 300), q(665, 134), th: 0.7pt, sc: 0.5); _arr(s, q(665, 350), q(665, 516), th: 0.7pt, sc: 0.5)
  _txt(s, q(665, 325), [$r$], sz: 8pt)
})

// 图 27-28：电荷共享三步
#let fig-27-28() = canvas(length: 1cm, {
  let s = 0.0125
  let sph(c) = {
    draw.circle(_pt(s, c), radius: 27 * s, fill: white, stroke: 1pt)
    for k in range(3) {
      _pl(s, (c.at(0) + 2 + 4 * k, c.at(1) + 6 + 3 * k), (c.at(0) + 10 + 4 * k, c.at(1) - 8 + 3 * k), stroke: 0.5pt)
    }
  }
  draw.line(_pt(s, (8, -8)), _pt(s, (8, 551)), _pt(s, (633, 551)), _pt(s, (633, -8)), close: true, stroke: 1pt)
  for (y, t) in ((22, [(a)]), (187, [(b)]), (412, [(c)])) { _txt(s, (45, y), t, sz: 8.5pt) }
  sph((143, 88)); sph((497, 88))
  _txt(s, (143, 40), [$A$], sz: 8.5pt); _txt(s, (497, 40), [$B$], sz: 8.5pt)
  sph((137, 250)); sph((140, 298)); sph((495, 272))
  _txt(s, (183, 232), [$A$], sz: 8.5pt); _txt(s, (183, 318), [$C$], sz: 8.5pt); _txt(s, (540, 275), [$B$], sz: 8.5pt)
  sph((140, 480)); sph((498, 453)); sph((500, 503))
  _txt(s, (140, 530), [$A$], sz: 8.5pt); _txt(s, (545, 437), [$B$], sz: 8.5pt); _txt(s, (545, 510), [$C$], sz: 8.5pt)
})

// 图 27-29：两个挂在线上的带电球
#let fig-27-29() = canvas(length: 1cm, {
  let s = 0.0125
  _frame(s, 8, 8, 625, 620)
  _pl(s, (338, 65), (405, 65), stroke: 1.6pt)
  for k in range(6) { _pl(s, (346 + 11 * k, 65), (356 + 11 * k, 52), stroke: 0.6pt) }
  _pl(s, (375, 65), (233, 416), stroke: 1.6pt)
  _pl(s, (375, 65), (374, 434), stroke: 1.6pt)
  draw.circle(_pt(s, (232, 425)), radius: 10 * s, fill: white, stroke: 1pt)
  draw.circle(_pt(s, (373, 445)), radius: 11 * s, fill: white, stroke: 1pt)
  _pl(s, (243, 428), (362, 442), stroke: (thickness: 1pt, dash: "dashed"))
  _txt(s, (305, 415), [$X$], sz: 8.5pt)
  _txt(s, (278, 235), [$ell$], sz: 9pt); _txt(s, (402, 235), [$ell$], sz: 9pt)
  _txt(s, (236, 310), [$A$], sz: 8.5pt); _txt(s, (462, 335), [$B$], sz: 8.5pt)
  _pl(s, (238, 326), (228, 358), (231, 413), stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.5))
  _pl(s, (445, 345), (418, 352), (392, 432), stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.5))
  // 力的平行四边形
  _arr(s, (222, 425), (182, 421), th: 1.6pt)
  _txt(s, (203, 396), [$vect(F)_e$], sz: 8pt)
  _pl(s, (180, 421), (180, 566), stroke: (thickness: 0.9pt, dash: "dashed"))
  _pl(s, (232, 436), (232, 566), stroke: 1.6pt, mark: (end: ">", fill: black, scale: 0.7))
  _arr(s, (232, 566), (186, 566), th: 1.4pt)
  _txt(s, (258, 510), [$m g$], sz: 8.5pt)
  _pl(s, (232, 433), (160, 612), stroke: (thickness: 0.9pt, dash: "dashed"))
})

// 图 27-30：小球所受排斥力随到大球距离的变化（数据点按原图读取）
#let fig-27-30() = canvas(length: 1cm, {
  import draw: *
  let X = 1.6
  let Y = 0.8
  let pts = ((1.19, -0.47), (1.21, 0), (1.25, 1.38), (1.28, 2.3), (1.32, 3.07), (1.38, 3.5), (1.47, 3.6), (1.56, 3.57),
    (1.69, 3.12), (1.86, 2.72), (2.0, 2.38), (2.2, 2.02), (2.47, 1.6), (2.75, 1.27), (3.0, 1.06), (3.25, 0.9),
    (3.5, 0.76), (4.0, 0.58), (4.5, 0.47), (5.0, 0.38))
  let pp = pts.map(p => (p.at(0) * X, p.at(1) * Y))
  rect((0, 0), (5 * X, 4 * Y), stroke: 0.9pt)
  for i in range(1, 5) { line((i * X, 0), (i * X, 4 * Y), stroke: 0.5pt) }
  line((0, 2 * Y), (5 * X, 2 * Y), stroke: 0.5pt)
  for i in range(6) { content((i * X, -0.35), text(size: 8pt)[#i]) }
  for (v, t) in ((0, "0"), (2, "2.0"), (4, "4.0")) { content((-0.15, v * Y), text(size: 8pt)[#t], anchor: "east") }
  content((-1.0, 2 * Y), text(size: 8pt, align(center)[排斥力 \ 单位 $10^(-7)$ 牛顿]), angle: 90deg)
  catmull(..pp, stroke: 1.8pt, tension: 0.5)
})

// 图 27-31：不同个数电池串联时的平行板（(a) 1 个 (b) 2 个 (c) 3 个）
#let fig-27-31() = canvas(length: 1cm, {
  let s = 0.0078
  _frame(s, 8, 8, 640, 1265)
  for (y, t) in ((105, [(a)]), (497, [(b)]), (887, [(c)])) { _txt(s, (62, y), t, sz: 8.5pt) }
  for (y1, y2, ly, t1, t2, dxp) in ((76, 222, 152, [−], [+], (291, 291)), (465, 607, 535, "− −", "+ +", (293, 292)), (850, 993, 922, "+ + +", "− − −", (293, 293))) {
    _bar(s, 262, 590, y1); _bar(s, 262, 590, y2)
    _dot(s, (dxp.at(0), y1 - 2), r: 6); _dot(s, (dxp.at(1), y2 + 3), r: 6)
    _dot(s, (428, ly), r: 7)
    _txt(s, (338, y1 - 14), t1, sz: 9pt); _txt(s, (338, y2 + 18), t2, sz: 9pt)
  }
  // (a)
  _bat(s, 78, 303, 217, 397, (108, 291), (205, 291), dx: 23, dy: 17)
  _pl(s, (108, 288), (108, 44), (116, 36), (283, 36), (291, 44), (291, 72), stroke: 0.9pt)
  _pl(s, (205, 288), (205, 262), (213, 254), (284, 254), (291, 246), (291, 228), stroke: 0.9pt)
  _txt(s, (88, 272), [−], sz: 10pt); _txt(s, (228, 270), [+], sz: 10pt)
  // (b)：两个电池，后一个向右上错开
  _bat(s, 118, 706, 247, 805, (136, 688), (234, 688), dx: 22, dy: 16)
  _bat(s, 74, 725, 215, 815, (105, 712), (202, 712), dx: 24, dy: 18)
  _pl(s, (293, 464), (293, 446), (285, 438), (146, 438), (138, 446), (136, 685), stroke: 0.9pt)
  _pl(s, (234, 685), (234, 668), (226, 662), (210, 662), (203, 668), (203, 710), stroke: 0.9pt)
  _pl(s, (105, 709), (105, 688), (97, 681), (56, 677), (48, 685), (46, 826), (54, 836), (218, 836), (230, 832), (284, 792), (292, 780), (292, 616), stroke: 0.9pt)
  _txt(s, (85, 694), [+], sz: 10pt); _txt(s, (155, 664), [−], sz: 10pt)
  // (c)：三个电池，依次向右上错开
  _bat(s, 135, 1099, 275, 1190, (165, 1082), (254, 1082), dx: 20, dy: 16)
  _bat(s, 105, 1119, 245, 1210, (139, 1102), (229, 1102), dx: 22, dy: 16)
  _bat(s, 75, 1139, 215, 1230, (106, 1122), (202, 1122), dx: 24, dy: 17)
  _pl(s, (293, 847), (291, 822), (283, 818), (215, 850), (210, 1048), (218, 1056), (246, 1058), (254, 1066), (254, 1082), stroke: 0.9pt)
  _pl(s, (293, 1000), (291, 1030), (297, 1044), (308, 1048), (316, 1060), (316, 1196), (262, 1232), (236, 1248), (56, 1250), (47, 1242), (47, 1098), (55, 1089), (98, 1089), (106, 1099), (106, 1118), stroke: 0.9pt)
  _pl(s, (202, 1118), (202, 1092), (210, 1078), (222, 1070), (229, 1078), (229, 1098), stroke: 0.9pt)
  _pl(s, (139, 1098), (139, 1076), (146, 1066), (160, 1062), (165, 1070), (165, 1078), stroke: 0.9pt)
  _txt(s, (92, 1105), [−], sz: 10pt); _txt(s, (272, 1062), [+], sz: 10pt)
})

// 图 27-32：悬挂在两块带电板之间的球（线长 2.0 m，偏离 2.0 cm）
#let fig-27-32() = canvas(length: 1cm, {
  let s = 0.0125
  _frame(s, 8, 8, 620, 835)
  _pl(s, (255, 28), (300, 28), stroke: 2.4pt)
  _pl(s, (278, 28), (257, 716), stroke: 2pt)
  _pl(s, (278, 100), (278, 716), stroke: (thickness: 0.7pt, dash: "dash-dotted"))
  _dot(s, (257, 716), r: 8)
  _pl(s, (220, 625), (220, 815), stroke: 2pt); _pl(s, (297, 625), (297, 815), stroke: 2pt)
  _pl(s, (305, 28), (375, 28), stroke: 0.6pt); _pl(s, (265, 716), (375, 716), stroke: 0.6pt)
  _pl(s, (350, 28), (350, 340), stroke: 0.7pt); _pl(s, (350, 395), (350, 716), stroke: 0.7pt)
  _arr(s, (350, 100), (350, 29), th: 0.7pt, sc: 0.5); _arr(s, (350, 640), (350, 715), th: 0.7pt, sc: 0.5)
  _txt(s, (363, 367), [2.0 米], sz: 8.5pt, anchor: "west")
  _pl(s, (253, 745), (253, 770), stroke: 0.8pt); _pl(s, (278, 745), (278, 770), stroke: 0.8pt)
  _arr(s, (226, 757), (252, 757), th: 0.7pt, sc: 0.5); _arr(s, (306, 757), (279, 757), th: 0.7pt, sc: 0.5)
  _pl(s, (306, 757), (330, 757), stroke: 0.7pt)
  _txt(s, (338, 757), [2.0 cm], sz: 8.5pt, anchor: "west")
})

// 图 27-33：抽成真空的容器里挂着涂有放射性物质的小球
#let fig-27-33() = canvas(length: 1cm, {
  let s = 0.0125
  _frame(s, 8, 8, 620, 575)
  let cx = 310
  draw.circle(_pt(s, (cx, 150)), radius: (148 * s, 28 * s), fill: white, stroke: 0.9pt)
  _pl(s, (162, 150), (162, 487), stroke: 0.9pt); _pl(s, (458, 150), (458, 487), stroke: 0.9pt)
  draw.arc(_pt(s, (cx, 487)), start: 180deg, stop: 360deg, radius: (148 * s, 28 * s), anchor: "origin", stroke: 0.9pt)
  draw.arc(_pt(s, (cx, 487)), start: 0deg, stop: 180deg, radius: (148 * s, 28 * s), anchor: "origin", stroke: (thickness: 0.6pt, dash: "dashed"))
  _pl(s, (312, 147), (312, 280), stroke: 0.7pt)
  _dot(s, (312, 148), r: 3)
  let (sx, sy, sr) = (312, 330, 60)
  draw.circle(_pt(s, (sx, sy)), radius: sr * s, fill: white, stroke: 1pt)
  // 点彩：伪随机，右下方更密
  let st = 12345
  for i in range(1500) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let u = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let v = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let w = st / 2147483648
    let r = sr * 0.97 * calc.sqrt(u)
    let th = 2 * calc.pi * v
    let px = sx + r * calc.cos(th * 1rad)
    let py = sy + r * calc.sin(th * 1rad)
    let d = ((px - sx) + (py - sy)) / (2 * sr)
    let rr = r / sr
    let dn = calc.max(0, (d + 0.2) / 1.2)
    let bot = calc.max(0, (py - sy) / sr)
    if w < 0.10 + 0.85 * calc.pow(dn, 2.5) * (0.3 + 0.7 * rr * rr) + 0.3 * calc.pow(rr, 6) * bot { _dot(s, (px, py), r: 2.0) }
  }
  _txt(s, (175, 68), [真空容器], sz: 8.5pt)
  _pl(s, (205, 82), (235, 98), (262, 132), stroke: 0.7pt, mark: (end: ">", fill: black, scale: 0.5))
  _txt(s, (528, 236), [放射性源], sz: 8.5pt)
  _pl(s, (478, 252), (420, 288), (352, 320), stroke: 0.7pt, mark: (end: ">", fill: black, scale: 0.5))
  _txt(s, (108, 425), [小球], sz: 8.5pt)
  _pl(s, (140, 408), (200, 395), (252, 356), stroke: 0.7pt, mark: (end: ">", fill: black, scale: 0.5))
})
