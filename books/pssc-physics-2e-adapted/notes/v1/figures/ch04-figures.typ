// 第 4 章图的 CeTZ 重绘（图 4-1、4-4、4-5、4-6、4-7）。数据点均按原书页面图读出。
#import "@preview/cetz:0.4.2": canvas, draw
#let fs = 8pt

// 图 4-1：W = kV，k = 440 lb/ft³
#let fig-4-1() = canvas(length: 1cm, {
  import draw: *
  // 横轴 0–4 ft³，纵轴 0–1500 lb（刻度 300）
  let ux = 2.4; let uy = 0.0018*1.0
  for x in (1,2,3,4) { line((x*ux, 0), (x*ux, 1500*uy), stroke: 0.3pt + luma(200)) }
  for y in (300,600,900,1200,1500) { line((0, y*uy), (4*ux, y*uy), stroke: 0.3pt + luma(200)) }
  line((0, 0), (4*ux, 0), stroke: 0.6pt)
  line((0, 0), (0, 1500*uy), stroke: 0.6pt)
  for x in (1,2,3,4) { content((x*ux, -0.1), text(size: fs)[#x], anchor: "north") }
  for y in (300,600,900,1200,1500) { content((-0.12, y*uy), text(size: fs)[#y], anchor: "east") }
  content((2*ux, -0.7), text(size: fs)[体积（ft#super[3]）], anchor: "north")
  content((-1.0, 750*uy), text(size: fs)[重量（lb）], anchor: "east", angle: 90deg)
  line((0, 0), (3.4*ux, 440*3.4*uy), stroke: 1.6pt)
  for v in (1,2,3) {
    line((v*ux, 0), (v*ux, 440*v*uy), stroke: 0.6pt)
    circle((v*ux, 440*v*uy), radius: 0.07, fill: black)
  }
})

// 图 4-4：A = L²
#let fig-4-4() = canvas(length: 1cm, {
  import draw: *
  let ux = 0.7; let uy = 0.045
  for x in (0,2,4,6,8,10) { line((x*ux, 0), (x*ux, 100*uy), stroke: 0.3pt + luma(200)) }
  for y in (0,20,40,60,80,100) { line((0, y*uy), (10*ux, y*uy), stroke: 0.3pt + luma(200)) }
  line((0, 0), (10*ux, 0), stroke: 0.6pt)
  line((0, 0), (0, 100*uy), stroke: 0.6pt)
  for x in (0,2,4,6,8,10) { content((x*ux, -0.1), text(size: fs)[#x], anchor: "north") }
  for y in (0,20,40,60,80,100) { content((-0.12, y*uy), text(size: fs)[#y], anchor: "east") }
  content((5*ux, -0.7), text(size: fs)[边长（m）], anchor: "north")
  content((-1.0, 50*uy), text(size: fs)[面积（m#super[2]）], anchor: "east", angle: 90deg)
  line(..range(0, 101).map(i => (i/10*ux, calc.pow(i/10, 2)*uy)), stroke: 1.2pt)
  for x in (2,4,6,8) { circle((x*ux, x*x*uy), radius: 0.08, fill: white, stroke: 0.8pt) }
})

// 图 4-5：V = L³
#let fig-4-5() = canvas(length: 1cm, {
  import draw: *
  let ux = 2.4; let uy = 0.075
  for x in (0,1,2,3,4) { line((x*ux, 0), (x*ux, 70*uy), stroke: 0.3pt + luma(200)) }
  for y in (0,10,20,30,40,50,60,70) { line((0, y*uy), (4*ux, y*uy), stroke: 0.3pt + luma(200)) }
  line((0, 0), (4*ux, 0), stroke: 0.6pt)
  line((0, 0), (0, 70*uy), stroke: 0.6pt)
  for x in (0,1,2,3,4) { content((x*ux, -0.1), text(size: fs)[#x], anchor: "north") }
  for y in (0,10,20,30,40,50,60,70) { content((-0.12, y*uy), text(size: fs)[#y], anchor: "east") }
  content((2*ux, -0.7), text(size: fs)[边长（m）], anchor: "north")
  content((-1.0, 35*uy), text(size: fs)[体积（m#super[3]）], anchor: "east", angle: 90deg)
  line(..range(0, 81).map(i => (i/20*ux, calc.pow(i/20, 3)*uy)), stroke: 1.2pt)
  for x in (0,2,3,4) { circle((x*ux, calc.pow(x, 3)*uy), radius: 0.08, fill: white, stroke: 0.8pt) }
})

// 图 4-7：I = I₁(10 m / d)²。原书只标 0 与 1，纵轴以 I₁ 为 1
#let fig-4-7() = canvas(length: 1cm, {
  import draw: *
  let ux = 0.14; let uy = 4.2
  for x in (0,10,20,30,40,50) { line((x*ux, 0), (x*ux, uy), stroke: 0.3pt + luma(200)) }
  for y in (0, 1) { line((0, y*uy), (50*ux, y*uy), stroke: 0.3pt + luma(200)) }
  line((0, 0), (52*ux, 0), stroke: 0.6pt)
  line((0, 0), (0, 1.05*uy), stroke: 0.6pt)
  for x in (0,10,20,30,40,50) { content((x*ux, -0.1), text(size: fs)[#x], anchor: "north") }
  for y in (0, 1) { content((-0.12, y*uy), text(size: fs)[#y], anchor: "east") }
  content((25*ux, -0.7), text(size: fs)[距离（m）], anchor: "north")
  content((-0.8, 0.5*uy), text(size: fs)[强度], anchor: "east", angle: 90deg)
  line(..range(0, 81).map(i => { let d = 10 + i*0.5; (d*ux, calc.pow(10/d, 2)*uy) }), stroke: 1.2pt)
  let labs = ((10, [$I_1$]), (20, [$1/4 thin I_1$]), (30, [$1/9 thin I_1$]), (40, [$1/16 thin I_1$]), (50, [$1/25 thin I_1$]))
  for (d, l) in labs {
    circle((d*ux, calc.pow(10/d, 2)*uy), radius: 0.07, fill: black)
    content((d*ux + 0.15, calc.pow(10/d, 2)*uy + 0.25), text(size: fs)[#l], anchor: "west")
  }
})

// 图 4-6：点光源 P 的光向各方向辐射，距离加倍则面积为 4 倍（示意图，按原书示意重绘）
#let fig-4-6() = canvas(length: 1cm, {
  import draw: *
  let d1 = 4.0; let d2 = 8.0; let h = 0.55   // 半高：距离 6 m 处 h*? 示意
  // 四条棱线（金字塔），自 P 出发
  for s in (1, -1) {
    line((0, 0), (d2*1.12, s*h*d2*1.12/d1), stroke: 0.8pt)
  }
  // 两个截面（正对观察者的正方形，画成线段）
  line((d1, -h), (d1, h), stroke: 0.8pt)
  line((d2, -2*h), (d2, 2*h), stroke: 0.8pt)
  circle((0, 0), radius: 0.1, fill: black)
  content((-0.2, 0), text(size: fs)[*P*], anchor: "east")
  // 距离标注
  line((0.2, -0.05), (d1 - 0.1, -0.05), mark: (end: ">"), stroke: 0.5pt)
  content((d1/2, 0.25), text(size: fs)[6 m])
  line((d1 + 0.2, -0.05), (d2 - 0.1, -0.05), mark: (end: ">"), stroke: 0.5pt)
  content((d1 + (d2 - d1)/2, 0.25), text(size: fs)[12 m])
  content((d1 + 0.1, h + 0.35), text(size: fs)[4 m#super[2]], anchor: "west")
  content((d2 + 0.1, 2*h + 0.35), text(size: fs)[16 m#super[2]], anchor: "west")
})
