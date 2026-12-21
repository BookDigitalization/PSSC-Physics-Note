// 第 3 章线条图（CeTZ 重绘）：图 3-1、3-2、3-4
// 坐标取自原书页 150 dpi 的像素坐标（y 向下，已在代码里翻转），1 单位 = 0.3 pt。
#import "@preview/cetz:0.4.2": canvas, draw

#let _p(x, y) = (x, -y)

// 图 3-1：用三角测量法测河宽（原图为斜视透视画法，按原图点位重绘）
#let fig-3-1() = canvas(length: 0.3pt, {
  import draw: *
  set-style(stroke: (thickness: 1.2pt, dash: "dashed"))
  let T = _p(300, 55)
  let A = _p(620, 355)
  let B = _p(790, 520)
  let C = _p(1010, 272)
  let D = _p(1110, 262)
  let E = _p(1245, 345)
  line(T, A, B)
  line(A, C, D)
  line(T, C, E)
  line(D, E)
  // 直角记号（A 处 ∠BAC，D 处 ∠CDE）
  let sq(o, p, q, k) = {
    let n(v, w) = {
      let dx = w.at(0) - v.at(0)
      let dy = w.at(1) - v.at(1)
      let l = calc.sqrt(dx * dx + dy * dy)
      (dx / l * k, dy / l * k)
    }
    let u = n(o, p)
    let v = n(o, q)
    line(o, (o.at(0) + u.at(0), o.at(1) + u.at(1)),
      (o.at(0) + u.at(0) + v.at(0), o.at(1) + u.at(1) + v.at(1)),
      (o.at(0) + v.at(0), o.at(1) + v.at(1)), close: true,
      stroke: (thickness: 1pt, dash: none))
  }
  sq(A, B, C, 30)
  sq(D, C, E, 26)
  set-style(stroke: none)
  content(_p(255, 40), text(size: 9pt)[$T$])
  content(_p(590, 392), text(size: 9pt)[$A$])
  content(_p(762, 552), text(size: 9pt)[$B$])
  content(_p(1038, 305), text(size: 9pt)[$C$])
  content(_p(1172, 262), text(size: 9pt)[$D$])
  content(_p(1305, 375), text(size: 9pt)[$E$])
  content(_p(770, 298), angle: 12deg, text(size: 8pt)[60 m])
  content(_p(1055, 240), text(size: 8pt)[2 m])
  content(_p(1225, 296), angle: -30deg, text(size: 8pt)[6 m])
})

// 图 3-2：已知基线长度与从基线两端看目标的方向，可求目标距离
#let fig-3-2() = canvas(length: 0.4pt, {
  import draw: *
  rect(_p(685, 145), _p(1185, 490), fill: luma(235), stroke: none)
  let F = _p(850, 178)
  let L = _p(850, 437)
  let R = _p(1003, 437)
  set-style(stroke: 1.2pt + black)
  line(F, L, R, F)
  circle(F, radius: 9, fill: black)
  circle(L, radius: 9, fill: black)
  circle(R, radius: 9, fill: black)
  set-style(stroke: none)
  content(_p(962, 172), text(size: 8pt)[远处物体])
  content(_p(824, 310), angle: 90deg, text(size: 8pt)[方向 1])
  content(_p(938, 300), angle: -59.4deg, text(size: 8pt)[方向 2])
  content(_p(920, 455), text(size: 8pt)[基线])
})

// 图 3-4：用几何方法求近星距离。三角形相似：d/b = l/s，d = b × l/s
#let fig-3-4() = canvas(length: 0.4pt, {
  import draw: *
  let t(x, y, body, ..a) = content(_p(x, y), text(size: 7.5pt, body), ..a)
  rect(_p(185, 145), _p(655, 1437), stroke: 0.8pt + black)
  // 照相机
  rect(_p(503, 1140), _p(595, 1307), fill: luma(200), stroke: 0.8pt + luma(100))
  // 虚线：指向远星的方向
  set-style(stroke: (thickness: 1.4pt, dash: "dashed"))
  line(_p(317, 512), _p(317, 175), mark: (end: ">", fill: black, scale: 0.9))
  line(_p(523, 1160), _p(523, 175), mark: (end: ">", fill: black, scale: 0.9))
  // 实线
  set-style(stroke: 1.4pt + black)
  line(_p(317, 512), _p(317, 1162), _p(523, 1162))
  line(_p(317, 520), _p(523, 1160))
  line(_p(523, 1160), _p(523, 1303))
  line(_p(523, 1160), _p(570, 1303))
  line(_p(523, 1303), _p(570, 1303))
  for p in ((317, 512), (523, 1160), (523, 1303), (570, 1303)) {
    circle(_p(..p), radius: 7, fill: black, stroke: none)
  }
  // 标注
  set-style(stroke: none)
  t(290, 236, align(center)[指向\ 远星])
  t(553, 236, align(center)[指向\ 远星])
  t(283, 510, align(center)[近星])
  t(270, 796, align(center)[到近星的\ 距离])
  t(330, 887, $d$)
  t(405, 1143, $b$)
  t(330, 1223, align(center)[基线——地球\ 轨道的直径])
  t(618, 1097, [照相机])
  t(533, 1287, $ell$)
  t(547, 1293, $s$, anchor: "west")
  t(335, 1327, align(center)[光在照相机里\ 所走路径的长度])
  t(385, 1405, align(center)[远星的像])
  t(590, 1405, align(center)[近星的像])
  set-style(stroke: (thickness: 0.8pt, paint: black))
  line(_p(445, 1175), _p(437, 1200), mark: (start: ">", fill: black, scale: 0.6))
  line(_p(485, 1275), _p(505, 1273), mark: (end: ">", fill: black, scale: 0.6))
  line(_p(430, 1325), _p(510, 1270), stroke: 0.8pt + black)
  line(_p(440, 1388), _p(515, 1318), mark: (end: ">", fill: black, scale: 0.6))
  line(_p(572, 1380), _p(570, 1318), mark: (end: ">", fill: black, scale: 0.6))
  line(_p(612, 1112), _p(578, 1138), mark: (end: ">", fill: black, scale: 0.6))
})
