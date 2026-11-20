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
