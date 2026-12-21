// 第 25 章 CeTZ 矢量重绘。坐标在原书扫描页（PDF 472，100 dpi）上量得（像素 → cm）。
#import "@preview/cetz:0.4.2": canvas, draw

// 图 25-2：速度 v 及其分量（毕达哥拉斯定理）。原图为透视图，这里按图上位置量取，仅供示意。
#let fig-25-2() = canvas(length: 1cm, {
  import draw: *
  let p(x, y) = ((x - 565) / 100 * 2.54, -(y - 332) / 100 * 2.54)
  let O = p(565, 332)
  let A = p(700, 215)   // v 的端点
  let B = p(697, 388)   // v_∥ 的端点（在 xy 平面内）
  let F = p(535, 375)   // v_x 的端点
  // 轴
  line(O, p(565, 168), mark: (end: ">", fill: black), stroke: 0.8pt)
  line(O, p(800, 342), mark: (end: ">", fill: black), stroke: 0.8pt)
  line(O, p(515, 408), mark: (end: ">", fill: black), stroke: 1.4pt)
  content(p(566, 185), text(size: 8pt, weight: "bold")[$z$], anchor: "west")
  content(p(790, 355), text(size: 8pt, weight: "bold")[$y$], anchor: "north")
  content(p(512, 412), text(size: 8pt, weight: "bold")[$x$], anchor: "north-east")
  // 阴影直角三角形 O-A-B（竖线填充）
  let n = 26
  for k in range(n + 1) {
    let t = k / n
    line((O.at(0) + (B.at(0) - O.at(0)) * t, O.at(1) + (B.at(1) - O.at(1)) * t),
         (O.at(0) + (A.at(0) - O.at(0)) * t, O.at(1) + (A.at(1) - O.at(1)) * t), stroke: 0.4pt)
  }
  line(O, A, stroke: 1.6pt)
  line(B, A, stroke: 1pt)
  line(O, B, stroke: 1pt)
  // 虚线：v_x、v_y 及 v_z 的垂线
  line(O, F, stroke: (dash: "dashed", thickness: 0.6pt))
  line(F, B, stroke: (dash: "dashed", thickness: 0.6pt))
  line(B, p(722, 345), stroke: (dash: "dashed", thickness: 0.6pt))
  line(p(565, 332), p(722, 332), stroke: (dash: "dashed", thickness: 0.6pt))
  let lab(pos, s, anc: "south") = content(pos, text(size: 7.5pt, style: "italic", s), anchor: anc)
  lab(p(625, 262), [$bold(v)$])
  lab(p(713, 295), [$v_z$], anc: "west")
  lab(p(612, 358), [$v_(parallel)$])
  lab(p(535, 352), [$v_x$], anc: "east")
  lab(p(612, 396), [$v_y$])
})
