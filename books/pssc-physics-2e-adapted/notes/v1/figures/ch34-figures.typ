// 第 34 章 CeTZ 重绘：仅 34-2（汞与铯的能级图）。坐标按原书页面图（PDF 665，120 dpi）近似量得；数值照原书。
// 其余插图都是扫描页裁剪的灰度 PNG（figures/fig-34-*.png）。
#import "@preview/cetz:0.4.2": canvas, draw

#let fig-34-2() = canvas(length: 1cm, {
  import draw: *
  let fs = 8pt
  let Y(e) = e * 0.52
  // 纵轴
  line((0, 0), (0, Y(11.2)), stroke: 0.8pt, mark: (end: ">", fill: black, scale: 0.5))
  content((-0.55, Y(5.4)), text(size: fs, weight: "bold")[高于基态的能量（电子伏）], angle: 90deg)
  for e in (0, 2, 4, 6, 8, 10) {
    line((0, Y(e)), (0.12, Y(e)), stroke: 0.6pt)
    content((-0.1, Y(e)), text(size: 7pt)[#e], anchor: "east")
  }
  // (a) 汞
  content((2.4, Y(11.1)), text(size: fs, weight: "bold")[(a) 汞], anchor: "south")
  for e in (0, 4.86, 6.67, 8.84) {
    line((1.4, Y(e)), (3.0, Y(e)), stroke: 1.2pt)
    content((3.1, Y(e)), text(size: fs)[#e], anchor: "west")
  }
  rect((1.4, Y(10.4)), (3.0, Y(11.0)), fill: luma(215), stroke: none)
  line((1.4, Y(10.4)), (3.0, Y(10.4)), stroke: 1.2pt)
  content((3.1, Y(10.4)), text(size: fs)[10.4（电离）], anchor: "west")
  content((0.7, Y(0.0) - 0.3), text(size: fs)[基态], anchor: "north")
  // (b) 铯
  content((6.6, Y(11.1)), text(size: fs, weight: "bold")[(b) 铯], anchor: "south")
  for e in (0, 1.38, 2.3) {
    line((5.6, Y(e)), (7.2, Y(e)), stroke: 1.2pt)
    content((7.3, Y(e)), text(size: fs)[#e], anchor: "west")
  }
  rect((5.6, Y(3.87)), (7.2, Y(4.5)), fill: luma(215), stroke: none)
  line((5.6, Y(3.87)), (7.2, Y(3.87)), stroke: 1.2pt)
  content((7.3, Y(3.87)), text(size: fs)[3.87（电离）], anchor: "west")
  content((4.9, Y(0.0) - 0.3), text(size: fs)[基态], anchor: "north")
})
