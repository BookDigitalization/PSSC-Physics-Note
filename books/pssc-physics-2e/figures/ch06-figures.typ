// ch06 插图（12 张，全部 CeTZ 矢量重绘）
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；图中文字均为 Typst 原生真文字。
// 来源印刷页：6-1a/6-1b/6-2 → p.83；6-3/6-4 → p.84；6-5/6-6/6-7 → p.85；
//              6-8/6-9 → p.86；6-10a/6-10b → p.87。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size, unclear

// ---------------------------------------------------------------- 6-1a p.83
// 平面坐标图：四点 (-1,+3)、(+4,+2)、(-2,-2)、(+3,-3)；x 轴 -5..+5，y 轴 +4..-4。
#let fig-6-1a() = fig-canvas(100, 80, width: 92%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((8, 40), (97, 40), stroke: fig-stroke, mark: (end: ">"))
  line((52, 8), (52, 75), stroke: fig-stroke, mark: (end: ">"))
  for k in range(-5, 6) {
    let px = 52 + 8.5 * k
    line((px, 40), (px, 41.5), stroke: fig-thin-stroke)
    if k != 0 {
      let lab = if k > 0 { [+#k] } else { [#k] }
      content((px, 36), text(size: fig-font-size)[#lab])
    }
  }
  for k in (4, 3, 2, 1, -1, -2, -3, -4) {
    let py = 40 + 7.5 * k
    line((52, py), (53.5, py), stroke: fig-thin-stroke)
    let lab = if k > 0 { [+#k] } else { [#k] }
    content((57, py), text(size: fig-font-size)[#lab])
  }
  content((50, 77), text(size: fig-font-size)[$y$])
  content((98, 42), text(size: fig-font-size)[$x$])
  content((54, 37), text(size: fig-font-size)[$0$])
  circle((43.5, 62.5), radius: 0.9, fill: fig-ink)
  circle((86, 55), radius: 0.9, fill: fig-ink)
  circle((35, 25), radius: 0.9, fill: fig-ink)
  circle((77.5, 17.5), radius: 0.9, fill: fig-ink)
  content((32, 68), text(size: fig-font-size)[$(-1,+3)$])
  content((85, 61), text(size: fig-font-size)[$(+4,+2)$])
  content((27, 19), text(size: fig-font-size)[$(-2,-2)$])
  content((83, 12), text(size: fig-font-size)[$(+3,-3)$])
})

// ---------------------------------------------------------------- 6-1b p.83
// 同四点，自原点向四点各画一条带箭头的位置矢量。
#let fig-6-1b() = fig-canvas(100, 80, width: 92%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((8, 40), (97, 40), stroke: fig-stroke, mark: (end: ">"))
  line((52, 8), (52, 75), stroke: fig-stroke, mark: (end: ">"))
  for k in range(-5, 6) {
    let px = 52 + 8.5 * k
    line((px, 40), (px, 41.5), stroke: fig-thin-stroke)
    if k != 0 {
      let lab = if k > 0 { [+#k] } else { [#k] }
      content((px, 36), text(size: fig-font-size)[#lab])
    }
  }
  for k in (4, 3, 2, 1, -1, -2, -3, -4) {
    let py = 40 + 7.5 * k
    line((52, py), (53.5, py), stroke: fig-thin-stroke)
    let lab = if k > 0 { [+#k] } else { [#k] }
    content((57, py), text(size: fig-font-size)[#lab])
  }
  content((50, 77), text(size: fig-font-size)[$y$])
  content((98, 42), text(size: fig-font-size)[$x$])
  content((54, 37), text(size: fig-font-size)[$0$])
  line((52, 40), (43.5, 62.5), stroke: fig-stroke, mark: (end: ">"))
  line((52, 40), (86, 55), stroke: fig-stroke, mark: (end: ">"))
  line((52, 40), (35, 25), stroke: fig-stroke, mark: (end: ">"))
  line((52, 40), (77.5, 17.5), stroke: fig-stroke, mark: (end: ">"))
  content((30, 68), text(size: fig-font-size)[$(-1,+3)$])
  content((85, 61), text(size: fig-font-size)[$(+4,+2)$])
  content((26, 19), text(size: fig-font-size)[$(-2,-2)$])
  content((83, 12), text(size: fig-font-size)[$(+3,-3)$])
})

// ---------------------------------------------------------------- 6-2 p.83
// 位移矢量：两条细位置矢量 d1/d2 从原点出发，粗矢量 Δd 从 d1 头指向 d2 头。
#let fig-6-2() = fig-canvas(100, 80, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // M2/V2：x 轴右端按扫描止于 d2 箭头略外
  line((2, 18), (71, 18), stroke: fig-stroke, mark: (end: ">"))
  line((30, 6), (30, 76), stroke: fig-stroke, mark: (end: ">"))
  content((28, 77), text(size: fig-font-size)[$y$])
  content((74, 20), text(size: fig-font-size)[$x$])
  content((30, 14.5), text(size: fig-font-size)[$0$])
  // M2 实测修正：d1/d2 端点按扫描角度（68°、50°，Δd 23.5°）取
  line((30, 18), (44, 53.6), stroke: fig-thin-stroke)
  line((30, 18), (69, 64.4), stroke: fig-thin-stroke)
  line((44, 53.6), (69, 64.4), stroke: fig-stroke, mark: (end: ">"))
  content((35, 44), text(size: fig-font-size)[$arrow(bold(d))_1$])
  content((57, 41), text(size: fig-font-size)[$arrow(bold(d))_2$])
  content((55, 67), text(size: fig-font-size)[$Delta arrow(bold(d))$])
})

// ---------------------------------------------------------------- 6-3 p.84
// 矢量加法，(a)(b) 左右并排（原书上下排列；为满足版面高度而并排）。坐标取自扫描 200 dpi 裁图。
// (a) 实线 A→B、B→C；(b) 该两箭头改虚线而 A→C 为粗实线箭头。
// 原书 p.84 图 6-3 (a)(b)：A→B 竖直箭头左侧的标注是逆时针转 90° 的 r⃗
// （800 dpi 放大：左为带钩竖线=转向后的箭头帽，右为横置粗体 r），
// 与图题及正文 r⃗ + s⃗ = t⃗ 一致；依据见 REVISIONS 第十二节。
#let fig-6-3() = fig-canvas(1180, 600, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash-stroke = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let fs = fig-font-size
  for (ox, dashed) in ((0, false), (600, true)) {
    let P(x, y) = (ox + x - 40, 600 - y)
    let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
    line(P(75, 455), P(565, 455), stroke: fig-thin-stroke)
    line(P(315, 25), P(315, 590), stroke: fig-thin-stroke)
    let O = P(315, 455)
    let A = P(402, 235)
    let B = P(402, 72)
    let C = P(565, 72)
    line(O, A, stroke: fig-thin-stroke, mark: (end: ">"))
    line(O, C, stroke: fig-thin-stroke, mark: (end: ">"))
    lab(292, 48, $y$)
    lab(585, 455, $x$)
    lab(322, 478, $0$)
    lab(382, 75, $B$)
    lab(582, 72, $C$)
    lab(382, 228, $A$)
    lab(343, 300, $arrow(bold(d))_1$)
    lab(448, 300, $arrow(bold(d))_2$)
    lab(480, 47, $arrow(bold(s))$)
    content(P(372, 150), std.rotate(-90deg, text(size: fs)[$arrow(bold(r))$]))
    if not dashed {
      lab(85, 585, [(a)])
      line(A, B, stroke: fig-stroke, mark: (end: ">"))
      line(B, C, stroke: fig-stroke, mark: (end: ">"))
    } else {
      lab(85, 585, [(b)])
      line(A, B, stroke: dash-stroke, mark: (end: ">"))
      line(B, C, stroke: dash-stroke, mark: (end: ">"))
      line(A, C, stroke: fig-stroke, mark: (end: ">"))
      lab(470, 135, $arrow(bold(t))$)
    }
  }
})

// ---------------------------------------------------------------- 6-4 p.84
// 非直角矢量三角形：A→B=p、B→C=q、A→C=r；O→A=d1、O→C=d2 为细位置矢量。
#let fig-6-4() = fig-canvas(100, 80, width: 88%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((2, 6), (71, 6), stroke: fig-stroke, mark: (end: ">"))
  line((34, 4), (34, 78), stroke: fig-stroke, mark: (end: ">"))
  content((32, 78), text(size: fig-font-size)[$y$])
  content((74, 7), text(size: fig-font-size)[$x$])
  content((34, 3), text(size: fig-font-size)[$0$])
  let O = (34, 6)
  // M2 实测修正：按扫描 A/B/C 相对原点的位置（等比例）
  let A = (46.6, 36)
  let B = (43.4, 67.6)
  let C = (68.3, 57.1)
  line(O, A, stroke: fig-thin-stroke, mark: (end: ">"))
  line(O, C, stroke: fig-thin-stroke, mark: (end: ">"))
  line(A, B, stroke: fig-stroke, mark: (end: ">"))
  line(B, C, stroke: fig-stroke, mark: (end: ">"))
  line(A, C, stroke: fig-stroke, mark: (end: ">"))
  content((42, 32), text(size: fig-font-size)[$A$])
  content((39, 70), text(size: fig-font-size)[$B$])
  content((71.5, 58), text(size: fig-font-size)[$C$])
  content((38, 52), text(size: fig-font-size)[$arrow(bold(p))$])
  content((58, 66), text(size: fig-font-size)[$arrow(bold(q))$])
  content((58, 47), text(size: fig-font-size)[$arrow(bold(t))$])
  content((36, 23), text(size: fig-font-size)[$arrow(bold(d))_1$])
  content((52, 23), text(size: fig-font-size)[$arrow(bold(d))_2$])
})

// ---------------------------------------------------------------- 6-5 p.85
// 坐标图 + 任意曲线路径（多段折线模拟手绘环线）；粗直箭头 t 从路径起点指向终点，
// d1/d2 为细位置矢量。
#let fig-6-5() = fig-canvas(100, 80, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((5, 18), (70, 18), stroke: fig-stroke, mark: (end: ">"))
  line((35, 5), (35, 78), stroke: fig-stroke, mark: (end: ">"))
  content((33, 78), text(size: fig-font-size)[$y$])
  content((73, 19), text(size: fig-font-size)[$x$])
  content((35, 15), text(size: fig-font-size)[$0$])
  let O = (35, 18)
  // M2 实测修正：P1/P2 相对 O 的角度按扫描（68°、56°）；路径点同样变换（x×1.065、y×0.93，相对 O）
  let P1 = (46.7, 46.8)
  let P2 = (67.1, 65.6)
  // V2 复核：封闭路径为波浪曲线；以 d2 水平投影 (32.1) 为单位自扫描取点
  let T(u, v) = (35 + u * 32.1, 18 + v * 32.1)
  // 任意弯曲路径：从 P1 向左上绕一圈后回到 P2
  catmull(P1, T(0.289, 1.02), T(0.332, 1.25), T(0.343, 1.49), T(0.42, 1.56), T(0.71, 1.63), T(0.93, 1.61), T(1.0, 1.56), P2, stroke: fig-thin-stroke, tension: 0.5)
  line(O, P1, stroke: fig-thin-stroke, mark: (end: ">"))
  line(O, P2, stroke: fig-thin-stroke, mark: (end: ">"))
  line(P1, P2, stroke: fig-stroke, mark: (end: ">"))
  content((56, 59), text(size: fig-font-size)[$arrow(bold(t))$])
  content((38, 35), text(size: fig-font-size)[$arrow(bold(d))_1$])
  content((53, 38), text(size: fig-font-size)[$arrow(bold(d))_2$])
})

// ---------------------------------------------------------------- 6-6 p.85
// 双原点坐标图：主原点 O 与第二原点 O'；x/y 与 x'/y' 两组平行轴（x'、y' 为虚线）；
// 粗箭头 a；从 O 出发的两条细实线位置矢量、从 O' 出发的两条虚线位置矢量（均带箭头）。
// 坐标取自扫描 p.85 200 dpi 裁图（左上 1000,180）。
#let fig-6-6() = fig-canvas(660, 540, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 540 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dash-stroke = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  line(P(50, 430), P(475, 430), stroke: fig-thin-stroke)
  line(P(140, 60), P(140, 540), stroke: fig-thin-stroke)
  line(P(50, 287), P(570, 287), stroke: dash-stroke)
  line(P(513, 40), P(513, 410), stroke: dash-stroke)
  let O = P(140, 430)
  let Op = P(513, 287)
  let A1 = P(263, 128)
  let A2 = P(468, 55)
  line(A1, A2, stroke: fig-stroke, mark: (end: ">"))
  line(O, A1, stroke: fig-thin-stroke, mark: (end: ">"))
  line(O, A2, stroke: fig-thin-stroke, mark: (end: ">"))
  line(Op, A1, stroke: dash-stroke, mark: (end: ">"))
  line(Op, A2, stroke: dash-stroke, mark: (end: ">"))
  lab(118, 75, $y$)
  lab(487, 435, $x$)
  lab(150, 447, $0$)
  lab(528, 70, $y'$)
  lab(575, 283, $x'$)
  lab(530, 305, $O'$)
  lab(343, 78, $arrow(bold(a))$)
  lab(200, 200, $arrow(bold(d))_1$)
  lab(290, 205, $arrow(bold(d))_2$)
  lab(385, 235, $arrow(bold(d))_1'$)
  lab(463, 160, $arrow(bold(d))_2'$)
})

// ---------------------------------------------------------------- 6-7 p.85
// 矢量平移后首尾相接相加：(a) A、B 分离；(b) A、B、A+B 三角形。坐标取自扫描 200 dpi 裁图。
#let fig-6-7() = fig-canvas(660, 440, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 440 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  lab(100, 65, [(a)])
  line(P(557, 45), P(60, 157), stroke: fig-stroke, mark: (end: ">"))
  line(P(463, 105), P(548, 185), stroke: fig-stroke, mark: (end: ">"))
  lab(215, 95, $arrow(bold(A))$)
  lab(537, 138, $arrow(bold(B))$)
  lab(105, 250, [(b)])
  line(P(545, 208), P(68, 317), stroke: fig-stroke, mark: (end: ">"))
  line(P(68, 317), P(158, 393), stroke: fig-stroke, mark: (end: ">"))
  line(P(545, 208), P(158, 393), stroke: fig-stroke, mark: (end: ">"))
  lab(290, 243, $arrow(bold(A))$)
  lab(77, 380, $arrow(bold(B))$)
  lab(340, 355, $arrow(bold(A)) + arrow(bold(B))$)
})

// ---------------------------------------------------------------- 6-8 p.86
// 矢量减法（加负矢量），上中下三段：
// 上段 a、b 分离；中段 a、-b 分离；下段 a（虚）、-b（虚）、a-b（实线粗箭头）。
#let fig-6-8() = fig-canvas(100, 150, width: 45%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash-stroke = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  // 上段
  line((10, 106), (50, 119), stroke: fig-stroke, mark: (end: ">"))
  line((70, 118), (53, 142), stroke: fig-stroke, mark: (end: ">"))
  content((20, 104), text(size: fig-font-size)[$arrow(bold(a))$])
  content((35, 130), text(size: fig-font-size)[$arrow(bold(b))$])
  // 中段
  line((12, 56), (52, 69), stroke: fig-stroke, mark: (end: ">"))
  line((53, 91), (70, 67), stroke: fig-stroke, mark: (end: ">"))
  content((21, 54), text(size: fig-font-size)[$arrow(bold(a))$])
  content((37, 84), text(size: fig-font-size)[$-arrow(bold(b))$])
  // 下段（三角形：L 左、U 上右、D 下右）
  let L = (14, 20)
  let U = (54, 33)
  let D = (71, 9)
  line(L, U, stroke: dash-stroke, mark: (end: ">"))
  line(U, D, stroke: dash-stroke, mark: (end: ">"))
  line(L, D, stroke: fig-stroke, mark: (end: ">"))
  content((21, 31), text(size: fig-font-size)[$arrow(bold(a))$])
  content((40, 26), text(size: fig-font-size)[$-arrow(bold(b))$])
  content((25, 8), text(size: fig-font-size)[$arrow(bold(a)) - arrow(bold(b))$])
})

// ---------------------------------------------------------------- 6-9 p.86
// 矢量减法 tail to tail，上下两组：
// 上组 a、b 分离；下组 a、b 共起点 M，虚线 a(M→R)、b(M→L)，实线 a-b(L→R)。
#let fig-6-9() = fig-canvas(100, 140, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash-stroke = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  // 上组（与 6-8 上段同样的两个矢量，彼此分离不交叉）
  line((10, 100), (50, 113), stroke: fig-stroke, mark: (end: ">"))
  line((70, 112), (53, 136), stroke: fig-stroke, mark: (end: ">"))
  content((20, 97), text(size: fig-font-size)[$arrow(bold(a))$])
  content((38, 125), text(size: fig-font-size)[$arrow(bold(b))$])
  // 下组
  let L = (18, 44)
  let M = (35, 20)
  let R = (75, 33)
  line(M, L, stroke: dash-stroke, mark: (end: ">"))
  line(M, R, stroke: dash-stroke, mark: (end: ">"))
  line(L, R, stroke: fig-stroke, mark: (end: ">"))
  content((18, 36), text(size: fig-font-size)[$arrow(bold(b))$])
  content((62, 25), text(size: fig-font-size)[$arrow(bold(a))$])
  content((52, 49), text(size: fig-font-size)[$arrow(bold(a)) - arrow(bold(b))$])
})

// ---------------------------------------------------------------- 6-10a p.87
// k=2：短箭头 A（上）、长箭头 2A（下），平行同向；长箭头中部一条小刻度线。
#let fig-6-10a() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((37, 26), (71, 35), stroke: fig-stroke, mark: (end: ">"))
  line((19, 7), (87, 25), stroke: fig-stroke, mark: (end: ">"))
  line((52, 13), (54, 18), stroke: fig-thin-stroke)
  content((52, 39), text(size: fig-font-size)[$arrow(bold(A))$])
  content((72, 14), text(size: fig-font-size)[$2 arrow(bold(A))$])
})

// ---------------------------------------------------------------- 6-10b p.87
// k=1/4：长箭头 A、短箭头 1/4 A（水平略上，末端一个黑点）；另有若干小黑点。
#let fig-6-10b() = fig-canvas(100, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((31, 22), (73, 31), stroke: fig-stroke, mark: (end: ">"))
  line((52, 20), (63, 22), stroke: fig-stroke, mark: (end: ">"))
  circle((31, 15), radius: 0.9, fill: fig-ink)
  circle((52, 20), radius: 0.9, fill: fig-ink)
  circle((42, 17), radius: 0.9, fill: fig-ink)
  circle((73, 24), radius: 0.9, fill: fig-ink)
  circle((63, 22), radius: 0.9, fill: fig-ink)
  content((52, 36), text(size: fig-font-size)[$arrow(bold(A))$])
  content((58, 13), text(size: fig-font-size)[$1/4 arrow(bold(A))$])
})

// ---------------------------------------------------------------- 6-11 p.88
// 飞机相对地面的位移/速度合成，(a) 位移三角形（AB 竖直、BC 水平、AC 带箭头，两条弯箭头引线）、
// (b) 速度三角形＋比例尺。坐标取自扫描 p.88 200 dpi 裁图（左上 940,180）。
// 原图 v_g 下标经 p.88 放大核对为小写 g（与正文一致），非大写 G。原图 A、C 处的白色飞机剪影不重绘。
#let fig-6-11() = fig-canvas(720, 560, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 560 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  lab(190, 538, [(a)])
  lab(600, 538, [(b)])
  let A = P(97, 510)
  let B = P(97, 52)
  let C = P(187, 52)
  line(A, B, stroke: fig-stroke, mark: (end: ">"))
  line(B, C, stroke: fig-stroke, mark: (end: ">"))
  line(A, C, stroke: fig-stroke, mark: (end: ">"))
  lab(68, 482, $A$)
  lab(72, 30, $B$)
  lab(222, 28, $C$)
  lab(272, 118, $(50 "km/hr")(Delta t)$)
  lab(172, 190, $(250 "km/hr")(Delta t)$)
  bezier(P(183, 118), P(128, 58), P(150, 118), P(132, 90), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier(P(66, 185), P(97, 125), P(42, 175), P(62, 132), stroke: fig-thin-stroke, mark: (end: ">"))
  // (b)
  let O = P(480, 388)
  let V = P(480, 200)
  let W = P(518, 200)
  line(O, V, stroke: fig-stroke, mark: (end: ">"))
  line(V, W, stroke: fig-stroke, mark: (end: ">"))
  line(O, W, stroke: fig-stroke, mark: (end: ">"))
  lab(555, 165, $arrow(v)_w = 50 "km/hr"$)
  lab(578, 192, [east])
  lab(375, 322, $arrow(v)_a = 250 "km/hr"$)
  lab(385, 358, [north])
  lab(527, 322, $arrow(v)_g$)
  line(P(365, 478), P(365, 492), P(518, 492), P(518, 478), stroke: fig-thin-stroke)
  line(P(442, 478), P(442, 492), stroke: fig-thin-stroke)
  lab(365, 452, [0])
  lab(440, 452, [100])
  lab(545, 452, [200 km/hr])
})

// ---------------------------------------------------------------- 6-12 p.89
// (a) 河流示意（两岸粗线＋点描、水中细线、Current 箭头）；(b) 速度直角三角形 v_w/v_c/v_b
// （v_w : v_c = 1 : ½，竖直长边为 v_w）。坐标取自扫描 p.89 200 dpi 裁图（左上 940,180）。
#let fig-6-12() = fig-canvas(720, 920, width: 52%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 920 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  lab(150, 45, [(a)])
  let water = fig-ink.lighten(70%)
  // 两岸粗线与点描（确定性伪随机点）
  line(P(135, 101), P(380, 99), P(625, 100), stroke: fig-stroke)
  line(P(145, 329), P(380, 327), P(635, 329), stroke: fig-stroke)
  let seed = 7
  for i in range(0, 190) {
    seed = calc.rem(seed * 75 + 74, 65537)
    let x = 135 + 490 * (seed / 65537)
    seed = calc.rem(seed * 75 + 74, 65537)
    let y = 70 + 27 * (seed / 65537)
    circle(P(x, y), radius: 1.6, fill: fig-ink, stroke: none)
    seed = calc.rem(seed * 75 + 74, 65537)
    let x2 = 145 + 490 * (seed / 65537)
    seed = calc.rem(seed * 75 + 74, 65537)
    let y2 = 334 + 27 * (seed / 65537)
    circle(P(x2, y2), radius: 1.6, fill: fig-ink, stroke: none)
  }
  for yy in (108, 122, 138, 156, 180, 274, 292, 308, 320) {
    line(P(140, yy), P(620, yy), stroke: (paint: water, thickness: fig-thin-stroke))
  }
  line(P(218, 228), P(360, 228), stroke: fig-stroke, mark: (end: ">"))
  lab(283, 208, [Current])
  // (b)
  lab(163, 455, [(b)])
  let U = P(345, 485)
  let R = P(548, 485)
  let Bt = P(345, 893)
  line(Bt, U, stroke: fig-stroke, mark: (end: ">"))
  line(U, R, stroke: fig-stroke, mark: (end: ">"))
  line(Bt, R, stroke: fig-stroke, mark: (end: ">"))
  lab(428, 462, [$arrow(v)_c$ #h(0.8em) ½ mi/hr])
  lab(283, 622, $arrow(v)_w$)
  lab(293, 645, [1 mi/hr])
  lab(490, 672, $arrow(v)_b$)
})

// ---------------------------------------------------------------- 6-13 p.89
// 速度三角形：v_w 向左上，v_c 向右，合速度 v_b 竖直向上（起点略低于 v_w 起点）。
// 坐标取自扫描 p.89 200 dpi 裁图（左上 940,1330）。
#let fig-6-13() = fig-canvas(720, 570, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 570 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let TL = P(262, 122)
  let TR = P(458, 122)
  let J = P(458, 472)
  line(TL, TR, stroke: fig-stroke, mark: (end: ">"))
  line(J, TL, stroke: fig-stroke, mark: (end: ">"))
  line(P(458, 527), TR, stroke: fig-stroke, mark: (end: ">"))
  lab(358, 97, [$arrow(v)_c$ #h(0.8em) ½ mi/hr])
  lab(296, 272, $arrow(v)_w$)
  lab(312, 312, [1 mi/hr])
  lab(480, 268, $arrow(v)_b$)
  lab(525, 312, [.86 mi/hr])
})

// ---------------------------------------------------------------- 6-14 p.90
// x-y 坐标中矢量 A 的直角分量构造（白色虚线投影＋两处直角标记＋两条引线标注）。
// 坐标取自扫描 p.90 200 dpi 裁图（左上 200,170）。
#let fig-6-14() = fig-canvas(700, 530, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 530 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  line(P(140, 397), P(610, 397), stroke: fig-thin-stroke)
  line(P(168, 100), P(168, 440), stroke: fig-thin-stroke)
  // 原点直角标记
  line(P(168, 383), P(182, 383), P(182, 397), stroke: fig-thin-stroke)
  lab(147, 413, $O$)
  lab(632, 393, $x$)
  lab(165, 105, $y$)
  let T = P(328, 357)
  let H = P(545, 222)
  line(T, H, stroke: fig-stroke, mark: (end: ">"))
  lab(402, 283, std.rotate(-30deg, $arrow(bold(A))$))
  line(T, P(542, 357), stroke: fig-thin-stroke, mark: (end: ">"))
  line(T, P(328, 225), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(168, 222), P(600, 222), stroke: dashS)
  line(P(542, 175), P(542, 392), stroke: dashS)
  line(P(168, 210), P(180, 210), P(180, 222), stroke: fig-thin-stroke)
  line(P(530, 385), P(542, 385), stroke: fig-thin-stroke)
  line(P(530, 385), P(530, 397), stroke: fig-thin-stroke)
  lab(325, 155, [Component of $arrow(bold(A))$])
  lab(325, 182, [in the $y$ direction])
  lab(385, 435, [Component of $arrow(bold(A))$])
  lab(385, 462, [in the $x$ direction])
  bezier(P(272, 192), P(327, 270), P(280, 235), P(308, 258), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(393, 418), P(388, 362), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------- 6-15 p.90
// 矢量沿不同直线 EF / PQ / MN 的直角分量；(c) 中 A⊥MN 故沿 MN 分量为零。
// 原书 (a)(b)(c) 上下排列；为满足版面高度，(c) 移到 (a)(b) 右侧。
// 坐标取自扫描 p.90 200 dpi 裁图（左上 200,830）。
#let fig-6-15() = fig-canvas(860, 560, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  // 面板 (a)(b)：x−100, y−70；面板 (c)：x+350, y−642
  let P(x, y) = (x - 100, 560 - (y - 70))
  let Q(x, y) = (x + 350, 560 - (y - 642))
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let labq(x, y, body) = content(Q(x, y), text(size: fs)[#body])
  // (a)
  lab(118, 222, [(a)])
  line(P(140, 303), P(598, 303), stroke: fig-stroke)
  lab(143, 322, $E$)
  lab(597, 322, $F$)
  line(P(270, 303), P(420, 303), stroke: (paint: fig-ink, thickness: 2.2 * fig-stroke), mark: (end: ">"))
  lab(345, 275, $arrow(bold(B))$)
  line(P(270, 260), P(420, 152), stroke: fig-stroke, mark: (end: ">"))
  lab(325, 192, $arrow(bold(A))$)
  line(P(270, 303), P(270, 175), stroke: dashS)
  line(P(422, 303), P(422, 90), stroke: dashS)
  line(P(258, 303), P(258, 291), P(270, 291), stroke: fig-thin-stroke)
  line(P(422, 291), P(434, 291), P(434, 303), stroke: fig-thin-stroke)
  // (b)
  lab(118, 525, [(b)])
  line(P(140, 607), P(600, 463), stroke: fig-stroke)
  lab(122, 613, $P$)
  lab(620, 467, $Q$)
  let T = P(283, 557)
  line(T, P(437, 448), stroke: fig-stroke, mark: (end: ">"))
  line(T, P(452, 507), stroke: (paint: fig-ink, thickness: 2.2 * fig-stroke), mark: (end: ">"))
  lab(330, 470, $arrow(bold(A))$)
  lab(385, 570, $arrow(bold(C))$)
  line(P(425, 410), P(455, 508), stroke: dashS)
  line(P(446.5, 511), P(443.5, 501.5), P(453, 498.5), stroke: fig-thin-stroke)
  // (c)
  labq(118, 785, [(c)])
  // M2 实测修正：扫描中 MN 与 A 垂直（92°），原 MN 倾角 52° 使二者夹角 86°；改为垂直
  line(Q(262, 670), Q(431, 924), stroke: fig-stroke)
  labq(252, 662, $M$)
  labq(418, 936, $N$)
  line(Q(352, 805), Q(505, 700), stroke: fig-stroke, mark: (end: ">"))
  labq(400, 742, $arrow(bold(A))$)
  // 直角标记：沿 MN 向 N 方向与沿 A 方向各 14
  line(Q(352 + 7.75, 805 + 11.66), Q(352 + 7.75 + 11.5, 805 + 11.66 - 7.9), Q(352 + 11.5, 805 - 7.9), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------- 6-16 p.91
// 由已知分量合成速度：竖直 north 20 mi/hr、水平 east 10 mi/hr、斜向 velocity；
// 白色虚线（此处黑色虚线）补成矩形，直角标记。坐标取自扫描 p.91 200 dpi 裁图（左上 200,180）。
#let fig-6-16() = fig-canvas(700, 460, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 460 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  line(P(130, 352), P(525, 352), stroke: fig-thin-stroke)
  line(P(213, 45), P(213, 400), stroke: dashS)
  line(P(213, 65), P(395, 65), stroke: dashS)
  line(P(357, 352), P(357, 30), stroke: fig-thin-stroke)
  line(P(357, 352), P(357, 65), stroke: fig-stroke, mark: (end: ">"))
  line(P(215, 352), P(357, 65), stroke: fig-stroke, mark: (end: ">"))
  line(P(215, 352), P(357, 352), stroke: fig-stroke, mark: (end: ">"))
  line(P(357, 338), P(371, 338), P(371, 352), stroke: fig-thin-stroke)
  lab(262, 222, std.rotate(-63.7deg, text(size: fs)[velocity]))
  lab(466, 127, [north component])
  lab(466, 158, [20 mi/hr north])
  lab(322, 393, [east component])
  lab(322, 425, [10 mi/hr east])
})

// ---------------------------------------------------------------- 6-17 p.91
// 三维矢量分解：R = R_e + R_n + R_v；地面（浅灰四边形）、虚线投影、两处直角标记。
// 坐标取自扫描 p.91 200 dpi 裁图（左上 200,820）。
#let fig-6-17() = fig-canvas(700, 660, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 660 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  line(P(80, 440), P(445, 402), P(640, 540), P(172, 607), close: true,
       fill: rgb("#E8E8E8"), stroke: none)
  let O = P(172, 605)
  let E = P(555, 548)
  let B = P(443, 437)
  let H = P(443, 55)
  line(O, H, stroke: fig-stroke, mark: (end: ">"))
  line(O, E, stroke: fig-stroke, mark: (end: ">"))
  line(E, B, stroke: fig-stroke, mark: (end: ">"))
  line(B, H, stroke: fig-stroke, mark: (end: ">"))
  line(O, B, stroke: dashS)
  // 直角标记
  line(P(509, 553), P(513, 536), P(555, 534), stroke: fig-thin-stroke)
  line(P(414, 438), P(417, 408), P(443, 410), stroke: fig-thin-stroke)
  lab(285, 325, $arrow(bold(R))$)
  lab(470, 250, $arrow(bold(R))_v$)
  lab(525, 490, std.rotate(40deg, $arrow(bold(R))_n$))
  lab(370, 603, std.rotate(-8deg, $arrow(bold(R))_e$))
  lab(160, 627, $O$)
})

// ---------------------------------------------------------------- 6-19 p.92
// 左球下落的平均速度矢量序列（长度递增，等量增加），首个标 v、次个标 v+Δv，Δv 两条弯箭头引线；
// 虚线连各箭头尖端；下附速度比例尺。坐标取自扫描 p.92 200 dpi 裁图（左上 960,1290）。
#let fig-6-19() = fig-canvas(700, 540, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 540 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let xs = (80, 157, 237, 315, 393, 475, 552, 630)
  let tips = (188, 205, 225, 247, 268, 284, 303, 324)
  for i in range(8) {
    line(P(xs.at(i), 88), P(xs.at(i), tips.at(i)), stroke: fig-stroke, mark: (end: ">"))
  }
  line(P(72, 178), P(655, 332), stroke: dashS)
  lab(98, 65, $arrow(v)$)
  lab(205, 65, $arrow(v) + Delta arrow(v)$)
  lab(225, 268, $Delta arrow(v)$)
  bezier(P(98, 78), P(83, 118), P(100, 100), P(90, 115), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier(P(185, 85), P(163, 122), P(180, 105), P(170, 118), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier(P(205, 252), P(165, 208), P(195, 235), P(178, 220), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier(P(248, 268), P(312, 247), P(270, 275), P(298, 265), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(345, 388, [velocity scale])
  lab(345, 412, [cm/sec])
  line(P(210, 470), P(210, 484), P(485, 484), P(485, 470), stroke: fig-thin-stroke)
  for xx in (265, 320, 375, 430) {
    line(P(xx, 484), P(xx, 472), stroke: fig-thin-stroke)
  }
  lab(210, 452, [0])
  lab(265, 452, [100])
  lab(375, 452, [300])
  lab(485, 452, [500])
})

// ---------------------------------------------------------------- 6-20 p.93
// 由水平分量 2 m/sec 与轨迹切线构造瞬时速度矢量（两者共尾，虚线补成直角三角形）。
// 坐标取自扫描 p.93 200 dpi 裁图（左上 1000,190）。
#let fig-6-20() = fig-canvas(610, 330, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x - 30, 490 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  catmull(P(40, 237), P(120, 245), P(200, 262), P(300, 284), P(400, 320), P(500, 372), P(560, 410), P(630, 462),
          stroke: fig-thin-stroke, tension: 0.5)
  line(P(566, 283), P(566, 358), stroke: dashS)
  line(P(300, 283), P(566, 283), stroke: fig-stroke, mark: (end: ">"))
  line(P(300, 283), P(560, 358), stroke: fig-stroke, mark: (end: ">"))
  lab(183, 183, [path])
  line(P(190, 200), P(190, 252), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(425, 188, [horizontal])
  lab(425, 222, [component])
  lab(425, 258, [2 m/sec])
  lab(355, 395, [instantaneous velocity])
  bezier(P(468, 392), P(516, 347), P(490, 385), P(510, 366), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------- 6-21 p.93
// 抛体轨迹与逐时刻速度矢量合成图，附速度、距离两把比例尺。
#let fig-6-21() = fig-canvas(100, 100, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 同一长度单位：速度 2 m/sec 为 12，距离 0.2 m 为 12。
  line((55, 86), (91, 86), stroke: fig-thin-stroke)
  for k in range(7) {
    line((55 + 6*k, 86), (55 + 6*k, 87.5), stroke: fig-thin-stroke)
    if calc.rem(k, 2) == 0 {
      content((55 + 6*k, 82), text(size: fig-font-size)[#k])
    }
  }
  content((70, 92), text(size: fig-font-size)[Velocity scale])
  content((73, 78), text(size: fig-font-size)[m/sec])
  let traj = range(0, 81).map(k => {
    let t = k / 200
    (20 + 120*t, 92 - 294*t*t)
  })
  line(..traj, stroke: fig-thin-stroke)
  for k in range(5) {
    let t = k / 10
    let x = 20 + 120*t
    let y = 92 - 294*t*t
    line((x, y), (x + 12, y - 58.8*t), stroke: fig-stroke, mark: (end: ">"))
  }
  line((18, 18), (54, 18), stroke: fig-thin-stroke)
  for k in range(7) {
    line((18 + 6*k, 18), (18 + 6*k, 19.5), stroke: fig-thin-stroke)
    if calc.rem(k, 2) == 0 {
      content((18 + 6*k, 14), text(size: fig-font-size)[#if k == 0 [0.0] else [#(k / 10)]])
    }
  }
  content((34, 23), text(size: fig-font-size)[Distance scale])
  content((36, 10), text(size: fig-font-size)[meters])
})

// ---------------------------------------------------------------- 6-22 p.94
// 同一始点画出的五个速度矢量（0.00–0.40 sec），逐次叠加竖直向下的恒定增量；附比例尺。
#let fig-6-22() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let O = (16, 54)
  for k in range(5) {
    line(O, (40, 54 - 11.76*k), stroke: fig-stroke, mark: (end: ">"))
  }
  line((40, 54), (40, 6.96), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  for (yy, lab) in ((54, [0.00 sec]), (42, [0.10 sec]), (30, [0.20 sec]), (18, [0.30 sec]), (6, [0.40 sec])) {
    content((66, yy), text(size: fig-font-size)[#lab])
  }
  line((55, 3), (91, 3), stroke: fig-thin-stroke)
  for (xx, lab) in ((55, [0]), (67, [1]), (79, [2]), (91, [3])) {
    line((xx, 3), (xx, 4.5), stroke: fig-thin-stroke)
    content((xx, -1), text(size: fig-font-size)[#lab])
  }
  content((73, -6), text(size: fig-font-size)[Velocity Scale])
  content((97, -1), text(size: fig-font-size)[m/sec])
})

// ---------------------------------------------------------------- 6-23 p.95
// 六面板：左列 Horizontal Components、右列 Vertical Components；各为 a、v、位置对 t 的图。
// 坐标取自扫描 p.95 200 dpi 裁图（左上 220,480；各行纵向比例不同，照扫描）。
#let fig-6-23() = fig-canvas(1440, 1370, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 1370 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let rlab(x, y, ang, body) = content(P(x, y), std.rotate(ang, text(size: fs)[#body]))
  // 标题与下划线
  lab(362, 52, [Horizontal Components])
  line(P(222, 68), P(505, 68), stroke: fig-thin-stroke)
  lab(1118, 52, [Vertical Components])
  line(P(996, 68), P(1245, 68), stroke: fig-thin-stroke)
  // 一个面板：x0 为纵轴位置，y0 为横轴位置，ky 为纵向每单位像素，ytop 为纵轴上端
  let panel(x0, y0, ky, ytop, yvals, ylab, ylab-y) = {
    line(P(x0, y0), P(x0 + 456, y0), stroke: fig-thin-stroke)
    line(P(x0, y0), P(x0, ytop), stroke: fig-thin-stroke)
    for (t, s) in ((0, [0]), (0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5])) {
      line(P(x0 + 256 * t, y0), P(x0 + 256 * t, y0 + 6), stroke: fig-thin-stroke)
      lab(x0 + 256 * t, y0 + 24, s)
    }
    for v in yvals {
      line(P(x0, y0 - ky * v), P(x0 + 6, y0 - ky * v), stroke: fig-thin-stroke)
      lab(x0 - 22, y0 - ky * v + 2, [#v])
    }
    lab(x0 + 185, y0 + 65, [$t$ (sec)])
    rlab(x0 - 85, ylab-y, -90deg, ylab)
  }
  let thick = (paint: fig-ink, thickness: 1.8 * fig-stroke)
  // 第 1 行：加速度
  panel(172, 280, 15, 78, (0, 5, 10), [$a_h$ (m/sec²)], 160)
  line(P(172, 280), P(628, 280), stroke: thick)
  lab(455, 230, $a_h = 0 med "m/sec"^2$)
  panel(906, 280, 15, 78, (0, 5, 10), [$a_v$ (m/sec²)], 160)
  line(P(906, 133), P(1360, 133), stroke: thick)
  lab(1175, 112, $a_v = +9.8 med "m/sec"^2$)
  // 第 2 行：速度
  panel(172, 714, 22.7, 432, (0, 5, 10), [$v_h$ (m/sec)], 565)
  line(P(172, 669), P(628, 669), stroke: thick)
  lab(493, 638, $v_h = +2.00 med "m/sec"$)
  panel(906, 714, 22.7, 432, (0, 5, 10), [$v_v$ (m/sec)], 565)
  line(P(906, 714), P(1228, 434), stroke: thick)
  rlab(1058, 535, -41.5deg, $v_v = (+9.8 med "m/sec"^2)t$)
  // 第 3 行：位置
  panel(172, 1282, 75.6, 865, (0, 1, 2, 3, 4, 5), [$x$ (m)], 1095)
  line(P(172, 1282), P(628, 1013), stroke: thick)
  rlab(395, 1118, -30deg, $x = (+2.00 med "m/sec")t$)
  panel(906, 1282, 75.6, 865, (0, 1, 2, 3, 4, 5), [$y$ (m)], 1095)
  let parab = range(0, 41).map(k => {
    let t = 1.066 * k / 40  // M2：扫描曲线末端 t≈1.07 s（原 1.09）
    P(906 + 256 * t, 1282 - 75.6 * 4.9 * t * t)
  })
  line(..parab, stroke: thick)
  rlab(1055, 1075, -62deg, $y = +1/2 (9.8 med "m/sec"^2)t^2$)
})

// ---------------------------------------------------------------- 6-24 p.96
// (a) 快艇路径上 t1/t2 两速度矢量＋速度比例尺；(b) 共起点 v1/v2、Δv=aΔt 与加速度矢量及比例尺。
// 坐标取自扫描 p.96 200 dpi 裁图（左上 1000,180）。
#let fig-6-24() = fig-canvas(660, 850, width: 52%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 850 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  lab(65, 130, [(a)])
  catmull(P(80, 58), P(197, 78), P(295, 116), P(380, 165), P(470, 240), P(540, 325), P(598, 438),
          stroke: fig-thin-stroke, tension: 0.5)
  circle(P(197, 77), radius: 7, fill: fig-ink, stroke: none)
  circle(P(295, 116), radius: 7, fill: fig-ink, stroke: none)
  line(P(197, 77), P(448, 152), stroke: fig-stroke, mark: (end: ">"))
  line(P(295, 116), P(598, 268), stroke: fig-stroke, mark: (end: ">"))
  lab(192, 110, $t_1$)
  lab(290, 150, $t_2$)
  lab(362, 88, $arrow(v)_1$)
  lab(535, 205, $arrow(v)_2$)
  line(P(73, 250), P(73, 262), P(372, 262), P(372, 250), stroke: fig-thin-stroke)
  for xx in (148, 222, 297) {
    line(P(xx, 262), P(xx, 252), stroke: fig-thin-stroke)
  }
  for (xx, s) in ((73, [0]), (148, [5]), (222, [10]), (297, [15]), (366, [20])) {
    lab(xx, 238, s)
  }
  lab(222, 198, [velocity])
  lab(222, 292, [m/sec])
  lab(65, 388, [(b)])
  line(P(212, 412), P(465, 486), stroke: fig-stroke, mark: (end: ">"))
  line(P(212, 412), P(512, 562), stroke: fig-stroke, mark: (end: ">"))
  line(P(465, 486), P(512, 562), stroke: fig-stroke, mark: (end: ">"))
  lab(342, 420, $arrow(v)_1$)
  lab(320, 495, $arrow(v)_2$)
  lab(535, 505, $Delta arrow(v) = arrow(a) Delta t$)
  line(P(268, 608), P(305, 668), stroke: fig-stroke, mark: (end: ">"))
  lab(205, 625, $arrow(a) = (Delta arrow(v)) / (Delta t)$)
  lab(195, 708, [acceleration])
  line(P(73, 772), P(73, 785), P(308, 785), P(308, 772), stroke: fig-thin-stroke)
  line(P(190, 785), P(190, 773), stroke: fig-thin-stroke)
  lab(73, 750, [0])
  lab(190, 750, [2.5])
  lab(308, 750, [5.0])
  lab(190, 820, [m/sec#super[2]])
})

// ---------------------------------------------------------------- 6-25 p.97
// 快艇 10 秒间隔的五个相继速度矢量 v0–v4（各自在路径上的位置）。
// 坐标取自扫描 p.97 200 dpi 裁图（左上 260,170），只取含图的窄条。
#let fig-6-25() = fig-canvas(250, 850, width: 20%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x - 170, 870 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  line(P(187, 25), P(273, 103), stroke: fig-stroke, mark: (end: ">"))
  line(P(240, 85), P(327, 188), stroke: fig-stroke, mark: (end: ">"))
  line(P(293, 167), P(363, 317), stroke: fig-stroke, mark: (end: ">"))
  line(P(340, 305), P(381, 533), stroke: fig-stroke, mark: (end: ">"))
  line(P(333, 487), P(253, 842), stroke: fig-stroke, mark: (end: ">"))
  lab(245, 47, $arrow(v)_0$)
  lab(313, 138, $arrow(v)_1$)
  lab(355, 262, $arrow(v)_2$)
  lab(390, 465, $arrow(v)_3$)
  lab(310, 707, $arrow(v)_4$)
})

// ---------------------------------------------------------------- 6-26 p.97
// (a) 五矢量共起点；(b) 同一组矢量平移后：自共同起点的虚线扇形与相邻矢量头之间的 Δv 折线，
// (b) 为 (a) 平移 (+276, −4)。坐标取自扫描 p.97 200 dpi 裁图（左上 260,1230）。
#let fig-6-26() = fig-canvas(640, 570, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 570 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let O = (92, 72)
  let heads = ((185, 148), (191, 181), (166, 224), (138, 278), (20, 430))
  for h in heads {
    line(P(..O), P(..h), stroke: fig-stroke, mark: (end: ">"))
  }
  lab(185, 122, $arrow(v)_0$)
  lab(199, 177, $arrow(v)_1$)
  lab(188, 236, $arrow(v)_2$)
  lab(160, 296, $arrow(v)_3$)
  lab(40, 428, $arrow(v)_4$)
  lab(80, 497, [(a)])
  lab(418, 497, [(b)])
  let sh(p) = (p.at(0) + 276, p.at(1) - 4)
  for h in heads {
    line(P(..sh(O)), P(..sh(h)), stroke: dashS, mark: (end: ">"))
  }
  for i in range(4) {
    line(P(..sh(heads.at(i))), P(..sh(heads.at(i + 1))), stroke: fig-stroke, mark: (end: ">"))
  }
  lab(540, 153, $Delta arrow(v) = arrow(v)_1 - arrow(v)_0$)
  lab(540, 205, $Delta arrow(v) = arrow(v)_2 - arrow(v)_1$)
})

// ---------------------------------------------------------------- 6-27 p.97
// 2 秒间隔的共起点速度矢量扇形（v2 … v4，共 11 个），(b) 为淡虚线扇形加相邻矢量头之间的 Δv 折线
// （(b) 为 (a) 右移 293）。坐标取自扫描 p.97 200 dpi 裁图（左上 1000,170）。
#let fig-6-27() = fig-canvas(660, 590, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 590 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let p0 = (262, 238)
  let c1 = (248, 290)
  let c2 = (165, 400)
  let p3 = (107, 430)
  let heads = range(0, 11).map(i => {
    let s = i / 10
    let u = 1 - s
    (u*u*u*p0.at(0) + 3*u*u*s*c1.at(0) + 3*u*s*s*c2.at(0) + s*s*s*p3.at(0),
     u*u*u*p0.at(1) + 3*u*u*s*c1.at(1) + 3*u*s*s*c2.at(1) + s*s*s*p3.at(1))
  })
  let O = (187, 88)
  for h in heads {
    line(P(..O), P(..h), stroke: fig-stroke, mark: (end: ">"))
  }
  let sh(p) = (p.at(0) + 293, p.at(1))
  for h in heads {
    line(P(..sh(O)), P(..sh(h)), stroke: dashS)
  }
  for i in range(10) {
    line(P(..sh(heads.at(i))), P(..sh(heads.at(i + 1))), stroke: fig-stroke, mark: (end: ">"))
  }
  lab(273, 228, $arrow(v)_2$)
  lab(125, 442, $arrow(v)_4$)
  lab(130, 545, [(a)])
  lab(535, 548, [(b)])
})

// ---------------------------------------------------------------- 6-28 p.98
// 很短时间间隔下共起点速度矢量：六个速度矢量自同一点发出，相邻矢量头之间的 Δv 折线（放大 5 倍）。
// 坐标取自扫描 p.98 200 dpi 裁图（左上 240,180）。
#let fig-6-28() = fig-canvas(230, 915, width: 17%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x - 220, 975 - y)
  let O = (325, 60)
  let heads = ((426, 757), (398, 805), (371, 845), (338, 885), (298, 922), (242, 958))
  for h in heads {
    line(P(..O), P(..h), stroke: fig-stroke, mark: (end: ">"))
  }
  for i in range(5) {
    line(P(..heads.at(i)), P(..heads.at(i + 1)), stroke: fig-stroke, mark: (end: ">"))
  }
})

// ---------------------------------------------------------------- 6-29 p.98
// (a) 圆周上相切速度矢量 v1–v5；(b) 共起点速度扇形＋相邻 Δv；(c) 更短间隔扇形，Δv = aΔt。
// 原书 (a)(b)(c) 上下排列；为满足版面高度，(b)(c) 移到 (a) 右侧。
// 坐标取自扫描 p.98 200 dpi 裁图（左上 1000,560；(c) 细部另取放大图）。
#let fig-6-29() = fig-canvas(1070, 700, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let Pa(x, y) = (x - 60, 690 - y)
  let Pb(x, y) = (x + 420, 1340 - y)
  let Pc(x, y) = (x + 500, 1480 - y)
  let la(x, y, body) = content(Pa(x, y), text(size: fs)[#body])
  let lb(x, y, body) = content(Pb(x, y), text(size: fs)[#body])
  let lc(x, y, body) = content(Pc(x, y), text(size: fs)[#body])
  // (a)
  la(88, 70, [(a)])
  circle(Pa(308, 338), radius: 237, stroke: fig-thin-stroke)
  let va = (((307, 577), (465, 575)), ((448, 528), (577, 436)), ((528, 412), (580, 265)),
            ((527, 265), (485, 115)), ((443, 148), (318, 57)))
  for v in va {
    line(Pa(..v.at(0)), Pa(..v.at(1)), stroke: fig-stroke, mark: (end: ">"))
  }
  la(383, 605, $arrow(v)_1$)
  la(532, 505, $arrow(v)_2$)
  la(578, 350, $arrow(v)_3$)
  la(520, 180, $arrow(v)_4$)
  la(378, 78, $arrow(v)_5$)
  // (b)
  lb(65, 745, [(b)])
  let O = (273, 880)
  let hb = ((433, 880), (405, 790), (323, 732), (228, 732), (148, 790))
  for h in hb {
    line(Pb(..O), Pb(..h), stroke: fig-stroke, mark: (end: ">"))
  }
  for i in range(4) {
    line(Pb(..hb.at(i)), Pb(..hb.at(i + 1)), stroke: fig-stroke, mark: (end: ">"))
  }
  lb(373, 905, $arrow(v)_1$)
  lb(365, 850, $arrow(v)_2$)
  lb(325, 795, $arrow(v)_3$)
  lb(258, 775, $arrow(v)_4$)
  lb(190, 812, $arrow(v)_5$)
  lb(452, 738, $Delta arrow(v) = arrow(v)_3 - arrow(v)_2$)
  lb(505, 827, $Delta arrow(v) = arrow(v)_2 - arrow(v)_1$)
  line(Pb(372, 746), Pb(358, 741), stroke: fig-thin-stroke, mark: (end: ">"))
  line(Pb(440, 832), Pb(424, 822), stroke: fig-thin-stroke, mark: (end: ">"))
  // (c)
  lc(65, 1130, [(c)])
  let Q = (197, 1168)
  let hc = range(8).map(i => {
    let a = 72deg * i / 7
    (Q.at(0) + 155 * calc.cos(a), Q.at(1) - 155 * calc.sin(a))
  })
  for h in hc {
    line(Pc(..Q), Pc(..h), stroke: fig-stroke, mark: (end: ">"))
  }
  for i in range(7) {
    line(Pc(..hc.at(i)), Pc(..hc.at(i + 1)), stroke: fig-thin-stroke)
  }
  lc(197, 1095, $arrow(v)_3$)
  lc(305, 1198, $arrow(v)_1$)
  lc(430, 1120, $Delta arrow(v) = arrow(a) Delta t$)
  lc(430, 1162, $Delta arrow(v) = arrow(a) Delta t$)
  line(Pc(280, 1125), Pc(252, 1125), stroke: fig-thin-stroke, mark: (end: ">"))
  line(Pc(280, 1162), Pc(254, 1160), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------- 6-30 p.99
// 弯曲路径上速率非恒定时，加速度矢量 aΔt 与速度 v1 成某一角度（路径为波状曲线再向下弯）。
// 坐标取自扫描 p.99 200 dpi 裁图（左上 240,560）。
#let fig-6-30() = fig-canvas(640, 500, width: 80%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 500 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  catmull(P(125, 163), P(165, 195), P(210, 208), P(260, 190), P(310, 160), P(350, 150), P(388, 160),
          P(440, 200), P(470, 260), P(490, 330), P(498, 365), stroke: fig-thin-stroke, tension: 0.5)
  line(P(388, 160), P(560, 215), stroke: fig-stroke, mark: (end: ">"))
  line(P(388, 160), P(417, 235), stroke: fig-stroke, mark: (end: ">"))
  lab(200, 180, [path])
  lab(522, 345, [path])
  lab(475, 168, $arrow(v)_1$)
  lab(362, 205, $arrow(a) Delta t$)
})

// ---------------------------------------------------------------- 6-31 p.99
// (a) aΔt 沿 v1 及垂直 v1 两分量（虚线矩形）；(b) 末速度 v2 = v1 + aΔt。
// 坐标取自扫描 p.99 200 dpi 裁图（左上 240,1280）。
#let fig-6-31() = fig-canvas(640, 560, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 560 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  lab(90, 108, [(a)])
  line(P(192, 75), P(362, 128), stroke: fig-stroke, mark: (end: ">"))
  line(P(362, 128), P(392, 200), stroke: fig-stroke, mark: (end: ">"))
  line(P(362, 128), P(410, 143), P(392, 200), P(344, 185), close: true, stroke: dashS)
  lab(285, 70, $arrow(v)_1$)
  lab(432, 193, $arrow(a) Delta t$)
  lab(525, 95, [component of $arrow(a) Delta t$])
  lab(520, 133, [along $arrow(v)_1$])
  lab(190, 160, [component of $arrow(a) Delta t$])
  lab(185, 200, [perpendicular to $arrow(v)_1$])
  lab(90, 408, [(b)])
  line(P(192, 355), P(368, 408), stroke: fig-stroke, mark: (end: ">"))
  line(P(192, 355), P(398, 488), stroke: fig-stroke, mark: (end: ">"))
  line(P(368, 408), P(415, 415), P(398, 488), stroke: dashS)
  lab(270, 340, $arrow(v)_1$)
  lab(265, 445, $arrow(v)_2$)
})

// ---------------------------------------------------------------- 6-32 p.100
// 同一点 P 出发的三条位置矢量 R1、R2、R3（past / present / future position），飞机航迹为弧线；
// 原图 present position 处的白色飞机剪影不重绘。坐标取自扫描 p.100 200 dpi 裁图（左上 1000,170）。
#let fig-6-32() = fig-canvas(660, 500, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let fs = fig-font-size
  let P(x, y) = (x, 500 - y)
  let lab(x, y, body) = content(P(x, y), text(size: fs)[#body])
  catmull(P(88, 388), P(200, 290), P(300, 205), P(352, 170), P(450, 120), P(575, 55),
          stroke: fig-thin-stroke, tension: 0.5)
  line(P(352, 460), P(97, 383), stroke: fig-stroke, mark: (end: ">"))
  line(P(352, 460), P(352, 152), stroke: fig-stroke, mark: (end: ">"))
  line(P(352, 460), P(522, 72), stroke: fig-stroke, mark: (end: ">"))
  lab(352, 488, [P])
  lab(110, 447, [past position])
  lab(345, 50, [present])
  lab(345, 85, [position])
  lab(565, 108, [future])
  lab(565, 140, [position])
  lab(225, 398, $arrow(bold(R))_1$)
  lab(370, 255, $arrow(bold(R))_2$)
  lab(480, 243, $arrow(bold(R))_3$)
})
