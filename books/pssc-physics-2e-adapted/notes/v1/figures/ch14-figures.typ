// 第 14 章插图（CeTZ 重绘）：图 14-5、14-6、14-7、14-11
// 其余图（14-1…14-4 照片，14-2、14-8、14-9、14-10 线条/半色调图）为扫描页裁剪的灰度 PNG。
#import "@preview/cetz:0.4.2": canvas, draw

// ---------- 图 14-5：速度分量矢量图 ----------
// 坐标：以边界上的交点为原点，单位 1 = 原图 100 个像素（200 dpi 裁剪图），y 向上。
#let fig-14-5() = canvas(length: 0.75cm, {
  import draw: *
  let ar = (end: ">", fill: black, scale: 0.7)
  // 边界与法线
  line((-2.72, 0), (2.83, 0), stroke: 0.7pt)
  line((0, 2.7), (0, -5.3), stroke: 0.7pt)
  content((-1.5, 0.28), text(size: 8pt)[upper surface], anchor: "south")
  content((-1.5, -0.28), text(size: 8pt)[lower surface], anchor: "north")
  // 上侧：v_u 及其分量
  line((1.58, 2.45), (0, 0), stroke: 1pt, mark: ar)
  line((1.58, 2.45), (1.58, 0), stroke: 1pt, mark: ar)
  line((1.58, 0), (0, 0), stroke: 1pt, mark: ar)
  content((0.62, 1.55), text(size: 8pt)[$v_"u"$])
  content((0.8, -0.33), text(size: 8pt)[$v_"u" sin theta_"u"$], anchor: "north")
  arc((0, 0.75), start: 90deg, stop: 90deg - 32.8deg, radius: 0.75, stroke: 0.5pt)
  content((0.32, 1.1), text(size: 8pt)[$theta_"u"$])
  arc((1.58, 1.7), start: -90deg, stop: -90deg - 32.8deg, radius: 0.75, stroke: 0.5pt)
  content((1.36, 1.55), text(size: 8pt)[$theta_"u"$])
  // 下侧：v_l 及其分量
  line((0, 0), (-1.57, -4.95), stroke: 1pt, mark: ar)
  line((0, 0), (0, -4.95), stroke: 1pt, mark: ar)
  line((0, -4.95), (-1.57, -4.95), stroke: 1pt, mark: ar)
  content((-0.95, -2.6), text(size: 8pt)[$v_ell$])
  content((-0.8, -5.3), text(size: 8pt)[$v_ell sin theta_ell$], anchor: "north")
  arc((0, -1.4), start: -90deg, stop: -90deg - 17.6deg, radius: 1.4, stroke: 0.5pt)
  content((0.35, -1.9), text(size: 8pt)[$theta_ell$])
})

// ---------- 图 14-6：强度与距离 ----------
#let _rd = ((1.2, 1.0), (1.0, 1.5), (0.8, 2.3), (0.7, 3.2), (0.6, 4.3), (0.5, 5.4), (0.4, 8.5), (0.3, 17.7), (0.25, 23.5), (0.2, 33.3))

#let _sq(x, y, s: 0.09) = {
  import draw: *
  rect((x - s, y - s), (x + s, y + s), stroke: 0.8pt, fill: white)
}

#let fig-14-6() = {
  // 左图：I 对 r
  let left = canvas(length: 1cm, {
    import draw: *
    let sx = 6.4 / 1.24   // cm / m
    let sy = 0.1        // cm / 单位强度
    // 网格
    for i in range(0, 7) { line((i * 0.2 * sx, 0), (i * 0.2 * sx, 40 * sy), stroke: 0.4pt + luma(220)) }
    for j in range(0, 9) { line((0, j * 5 * sy), (1.24 * sx, j * 5 * sy), stroke: 0.4pt + luma(220)) }
    line((0, 0), (1.24 * sx, 0), stroke: 0.7pt)
    line((0, 0), (0, 40 * sy), stroke: 0.7pt)
    for (v, t) in ((0, [0]), (0.4, [0.40]), (0.8, [0.80]), (1.2, [1.2])) {
      content((v * sx, -0.1), text(size: 8pt, t), anchor: "north")
    }
    for v in (0, 10, 20, 30, 40) { content((-0.1, v * sy), text(size: 8pt, str(v)), anchor: "east") }
    content((0.6 * sx, -0.75), text(size: 8pt)[Distance from source, $r$ in m])
    content((-0.95, 20 * sy), std.rotate(-90deg, text(size: 8pt)[Intensity, $I$]))
    // 曲线 I = k/r^2，k = 1.45
    let pts = range(0, 101).map(i => { let r = 0.2 + i * (1.22 - 0.2) / 100; (r * sx, 1.45 / (r * r) * sy) })
    line(..pts, stroke: 1.4pt)
    for r in (0.2, 0.25, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 1.0, 1.2) {
      circle((r * sx, 1.45 / (r * r) * sy), radius: 0.07, stroke: 0.7pt, fill: white)
    }
    for (r, i) in _rd { _sq(r * sx, i * sy) }
    // 图例
    _sq(0.62 * sx, 31 * sy, s: 0.09)
    content((0.62 * sx + 0.3, 31 * sy), text(size: 8pt)[experimental points], anchor: "west")
    circle((0.62 * sx, 26 * sy), radius: 0.07, stroke: 0.7pt, fill: white)
    content((0.62 * sx + 0.3, 26 * sy), text(size: 8pt)[$I = k slash r^2$], anchor: "west")
  })
  // 右图：I 对 1/r^2
  let right = canvas(length: 1cm, {
    import draw: *
    let sx = 6.4 / 30
    let sy = 0.1
    for i in range(0, 7) { line((i * 5 * sx, 0), (i * 5 * sx, 40 * sy), stroke: 0.4pt + luma(220)) }
    for j in range(0, 9) { line((0, j * 5 * sy), (30 * sx, j * 5 * sy), stroke: 0.4pt + luma(220)) }
    line((0, 0), (30 * sx, 0), stroke: 0.7pt)
    line((0, 0), (0, 40 * sy), stroke: 0.7pt)
    for v in (0, 10, 20, 30) { content((v * sx, -0.1), text(size: 8pt, str(v)), anchor: "north") }
    for v in (0, 10, 20, 30, 40) { content((-0.1, v * sy), text(size: 8pt, str(v)), anchor: "east") }
    content((15 * sx, -0.85), text(size: 8pt)[$1 slash r^2$ in m$""^(-2)$])
    content((-0.95, 20 * sy), std.rotate(-90deg, text(size: 8pt)[Intensity, $I$]))
    line((0, 0), (25.2 * sx, 37.5 * sy), stroke: 1.4pt)
    // 横坐标 1/r^2：除 r = 0.3 的点按原图位置（约 10.5）外，其余取 1/r^2
    for (r, i) in _rd {
      let x = if r == 0.3 { 10.5 } else { 1 / (r * r) }
      _sq(x * sx, i * sy)
    }
    _sq(5 * sx, 31 * sy, s: 0.09)
    content((5 * sx + 0.3, 31 * sy), text(size: 8pt)[experimental points], anchor: "west")
  })
  grid(columns: (1fr, 1fr), column-gutter: 12pt, align(center, left), align(center, right))
}

// ---------- 图 14-7：点光源的粒子向外扩散 ----------
// 圆心取原图 (345,328)，内圆半径 107 像素 = 1 个单位；端点为原图像素坐标。
#let fig-14-7() = canvas(length: 1.5cm, {
  import draw: *
  let cx = 345
  let cy = 328
  let u = 107
  let P(x, y) = ((x - cx) / u, -(y - cy) / u)
  circle((0, 0), radius: 1, stroke: 0.8pt)
  circle((0, 0), radius: 1.97, stroke: 0.8pt)
  // 外圈之外的长射线（有端点圆点）
  for (x, y) in ((120, 224), (62, 383), (186, 531), (313, 605), (594, 287), (681, 344), (558, 359)) {
    line((0, 0), P(x, y), stroke: 0.6pt)
    circle(P(x, y), radius: 0.035, fill: black, stroke: none)
  }
  line((0, 0), P(383, 20), stroke: 0.6pt)
  // 内圈之内的短射线
  for (x, y) in ((279, 191), (410, 160), (471, 247), (337, 285), (392, 272), (273, 272), (298, 297), (293, 352),
      (194, 333), (457, 323), (404, 393), (476, 404), (231, 408), (207, 459), (283, 436), (326, 391), (388, 460), (375, 487)) {
    line((0, 0), P(x, y), stroke: 0.6pt)
    circle(P(x, y), radius: 0.035, fill: black, stroke: none)
  }
  content(P(425, 427), text(size: 9pt)[$r$])
  content(P(502, 518), text(size: 9pt)[$2r$])
})

// ---------- 图 14-11：习题 14 ----------
#let fig-14-11() = canvas(length: 1cm, {
  import draw: *
  let u(px) = (px - 58) / 100 * 1.0
  rect((-0.6, -1.9), (6.6, 2.0), stroke: 0.9pt)
  line((0, 0), (5.62, 0), stroke: 1.6pt)
  // 灯泡
  circle((u(133), 0.75), radius: 0.38, stroke: 0.8pt)
  line((u(133) - 0.12, 0.38), (u(133) - 0.12, 0.12), stroke: 0.8pt)
  line((u(133) + 0.12, 0.38), (u(133) + 0.12, 0.12), stroke: 0.8pt)
  rect((u(133) - 0.28, 0), (u(133) + 0.28, 0.12), stroke: 0.8pt, fill: white)
  circle((u(378), 0), radius: 0.07, fill: black)
  circle((u(585), 0), radius: 0.07, fill: black)
  content((u(378), 0.35), text(size: 9pt, weight: "bold")[A])
  content((u(585), 0.35), text(size: 9pt, weight: "bold")[B])
  // 尺寸线
  let yy = -0.65
  for x in (u(133), u(378), u(585)) { line((x, yy - 0.3), (x, yy + 0.3), stroke: 0.7pt) }
  line((u(133), yy), (u(378) - 0.02, yy), stroke: 0.6pt, mark: (start: ">", end: ">", fill: black, scale: 0.5))
  line((u(378), yy), (u(585) - 0.02, yy), stroke: 0.6pt, mark: (start: ">", end: ">", fill: black, scale: 0.5))
  content(((u(133) + u(378)) / 2, yy), text(size: 9pt, weight: "bold")[?], fill: white, frame: "rect", stroke: none, padding: 0.05)
  content(((u(378) + u(585)) / 2, yy), text(size: 9pt, weight: "bold")[6m], fill: white, frame: "rect", stroke: none, padding: 0.05)
})
