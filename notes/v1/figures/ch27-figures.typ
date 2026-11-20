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
