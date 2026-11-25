// ch06 插图（12 张，全部 CeTZ 矢量重绘）
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；图中文字均为 Typst 原生真文字。
// 来源印刷页：6-1a/6-1b/6-2 → p.83；6-3/6-4 → p.84；6-5/6-6/6-7 → p.85；
//              6-8/6-9 → p.86；6-10a/6-10b → p.87。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size, unclear

// ---------------------------------------------------------------- 6-1a p.83
// 平面坐标图：四点 (-1,+3)、(+4,+2)、(-2,-2)、(+3,-3)；x 轴 -5..+5，y 轴 +4..-4。
#let fig-6-1a() = fig-canvas(100, 80, {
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
#let fig-6-1b() = fig-canvas(100, 80, {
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
#let fig-6-2() = fig-canvas(100, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((8, 18), (95, 18), stroke: fig-stroke, mark: (end: ">"))
  line((30, 6), (30, 76), stroke: fig-stroke, mark: (end: ">"))
  content((28, 77), text(size: fig-font-size)[$y$])
  content((95, 20), text(size: fig-font-size)[$x$])
  content((30, 14.5), text(size: fig-font-size)[$0$])
  line((30, 18), (46, 55), stroke: fig-thin-stroke)
  line((30, 18), (70, 68), stroke: fig-thin-stroke)
  line((46, 55), (70, 68), stroke: fig-stroke, mark: (end: ">"))
  content((37, 40), text(size: fig-font-size)[$arrow(bold(d))_1$])
  content((57, 41), text(size: fig-font-size)[$arrow(bold(d))_2$])
  content((57, 71), text(size: fig-font-size)[$Delta arrow(bold(d))$])
})

// ---------------------------------------------------------------- 6-3 p.84
// 矢量加法，含 (a)(b) 两幅（上下排列）。(a) 实线 A→B、B→C；(b) 该两箭头改虚线
// 而 A→C 为粗实线箭头。两幅 A→B 竖直箭头左侧原书标注模糊，用黄底如实标出。
#let fig-6-3() = fig-canvas(100, 150, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash-stroke = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  for oy in (75, 0) {
    // 坐标轴
    line((8, oy + 12), (95, oy + 12), stroke: fig-stroke, mark: (end: ">"))
    line((33, oy + 4), (33, oy + 74), stroke: fig-stroke, mark: (end: ">"))
    content((31, oy + 75), text(size: fig-font-size)[$y$])
    content((96, oy + 13), text(size: fig-font-size)[$x$])
    content((33, oy + 9), text(size: fig-font-size)[$0$])
    let O = (33, oy + 12)
    let A = (43, oy + 40)
    let B = (43, oy + 64)
    let C = (66, oy + 64)
    // 两条细位置矢量（原图为细白线，无箭头）
    line(O, A, stroke: fig-thin-stroke)
    line(O, C, stroke: fig-thin-stroke)
    // 三点
    content((40, oy + 38), text(size: fig-font-size)[$A$])
    content((40, oy + 67), text(size: fig-font-size)[$B$])
    content((68, oy + 64), text(size: fig-font-size)[$C$])
    content((36, oy + 27), text(size: fig-font-size)[$arrow(bold(d))_1$])
    content((55, oy + 27), text(size: fig-font-size)[$arrow(bold(d))_2$])
    content((54, oy + 68), text(size: fig-font-size)[$arrow(bold(s))$])
    // 原书 p.84 图 6-3 (a)(b)：A→B 竖直箭头左侧的标注是逆时针转 90° 的 r⃗
    // （800 dpi 放大：左为带钩竖线=转向后的箭头帽，右为横置粗体 r），
    // 与图题及正文 r⃗ + s⃗ = t⃗ 一致；依据见 REVISIONS 第十二节。
    content((37, oy + 52), std.rotate(-90deg, text(size: fig-font-size)[$arrow(bold(r))$]))
    if oy == 75 {
      content((10, oy + 70), text(size: fig-font-size)[(a)])
      line(A, B, stroke: fig-stroke, mark: (end: ">"))
      line(B, C, stroke: fig-stroke, mark: (end: ">"))
      line(A, C, stroke: fig-thin-stroke)
    } else {
      content((10, oy + 70), text(size: fig-font-size)[(b)])
      line(A, B, stroke: dash-stroke, mark: (end: ">"))
      line(B, C, stroke: dash-stroke, mark: (end: ">"))
      line(A, C, stroke: fig-stroke, mark: (end: ">"))
      content((55, oy + 52), text(size: fig-font-size)[$arrow(bold(t))$])
    }
  }
})

// ---------------------------------------------------------------- 6-4 p.84
// 非直角矢量三角形：A→B=p、B→C=q、A→C=r；O→A=d1、O→C=d2 为细位置矢量。
#let fig-6-4() = fig-canvas(100, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((8, 6), (95, 6), stroke: fig-stroke, mark: (end: ">"))
  line((34, 4), (34, 78), stroke: fig-stroke, mark: (end: ">"))
  content((32, 78), text(size: fig-font-size)[$y$])
  content((96, 7), text(size: fig-font-size)[$x$])
  content((34, 3), text(size: fig-font-size)[$0$])
  let O = (34, 6)
  let A = (45, 35)
  let B = (43, 71)
  let C = (66, 60)
  line(O, A, stroke: fig-thin-stroke)
  line(O, C, stroke: fig-thin-stroke)
  line(A, B, stroke: fig-stroke, mark: (end: ">"))
  line(B, C, stroke: fig-stroke, mark: (end: ">"))
  line(A, C, stroke: fig-stroke, mark: (end: ">"))
  content((41, 31), text(size: fig-font-size)[$A$])
  content((38, 73), text(size: fig-font-size)[$B$])
  content((69, 61), text(size: fig-font-size)[$C$])
  content((37, 52), text(size: fig-font-size)[$arrow(bold(p))$])
  content((56, 70), text(size: fig-font-size)[$arrow(bold(q))$])
  content((56, 47), text(size: fig-font-size)[$arrow(bold(t))$])
  content((36, 23), text(size: fig-font-size)[$arrow(bold(d))_1$])
  content((52, 23), text(size: fig-font-size)[$arrow(bold(d))_2$])
})

// ---------------------------------------------------------------- 6-5 p.85
// 坐标图 + 任意曲线路径（多段折线模拟手绘环线）；粗直箭头 t 从路径起点指向终点，
// d1/d2 为细位置矢量。
#let fig-6-5() = fig-canvas(100, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((8, 18), (95, 18), stroke: fig-stroke, mark: (end: ">"))
  line((35, 5), (35, 78), stroke: fig-stroke, mark: (end: ">"))
  content((33, 78), text(size: fig-font-size)[$y$])
  content((96, 19), text(size: fig-font-size)[$x$])
  content((35, 15), text(size: fig-font-size)[$0$])
  let O = (35, 18)
  let P1 = (46, 49)
  let P2 = (65, 69)
  // 任意弯曲路径：从 P1 向左上绕一圈后回到 P2
  line(P1, (42, 53), (39, 58), (38, 63), (40, 68), (45, 71), (52, 72), (59, 72), (64, 70), P2, stroke: fig-thin-stroke)
  line(O, P1, stroke: fig-thin-stroke)
  line(O, P2, stroke: fig-thin-stroke)
  line(P1, P2, stroke: fig-stroke, mark: (end: ">"))
  content((56, 59), text(size: fig-font-size)[$arrow(bold(t))$])
  content((38, 35), text(size: fig-font-size)[$arrow(bold(d))_1$])
  content((53, 38), text(size: fig-font-size)[$arrow(bold(d))_2$])
})

// ---------------------------------------------------------------- 6-6 p.85
// 双原点坐标图：主原点 O(0) 与第二原点 O'，x/y 与 x'/y' 两组平行轴；
// 粗箭头 a；从 O 出发的两条细实线位置矢量、从 O' 出发的两条细虚线位置矢量。
#let fig-6-6() = fig-canvas(100, 80, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash-stroke = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  // 主轴
  line((8, 21), (95, 21), stroke: fig-stroke, mark: (end: ">"))
  line((17, 6), (17, 78), stroke: fig-stroke, mark: (end: ">"))
  content((15, 78), text(size: fig-font-size)[$y$])
  content((78, 19), text(size: fig-font-size)[$x$])
  content((17, 18), text(size: fig-font-size)[$0$])
  // 次轴（与主轴平行，虚线）
  line((50, 39), (96, 39), stroke: dash-stroke, mark: (end: ">"))
  line((62, 38), (62, 78), stroke: dash-stroke, mark: (end: ">"))
  content((64, 77), text(size: fig-font-size)[$y'$])
  content((92, 41), text(size: fig-font-size)[$x'$])
  content((62, 36), text(size: fig-font-size)[$O'$])
  let O = (17, 21)
  let Op = (62, 39)
  let A1 = (32, 62)
  let A2 = (56, 73)
  // 粗位移矢量 a
  line(A1, A2, stroke: fig-stroke, mark: (end: ">"))
  // 从 O 出发的两条细实线
  line(O, A1, stroke: fig-thin-stroke)
  line(O, A2, stroke: fig-thin-stroke)
  // 从 O' 出发的两条细虚线
  line(Op, A1, stroke: dash-stroke)
  line(Op, A2, stroke: dash-stroke)
  content((43, 71), text(size: fig-font-size)[$arrow(bold(a))$])
  content((24, 48), text(size: fig-font-size)[$arrow(bold(d))_1$])
  content((36, 50), text(size: fig-font-size)[$arrow(bold(d))_2$])
  content((47, 47), text(size: fig-font-size)[$arrow(bold(d))_1'$])
  content((58, 58), text(size: fig-font-size)[$arrow(bold(d))_2'$])
})

// ---------------------------------------------------------------- 6-7 p.85
// 矢量平移后首尾相接相加：(a) A、B 分离；(b) A(R→L)、B(L→M)、A+B(R→M)。
#let fig-6-7() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // (a)
  content((12, 66), text(size: fig-font-size)[(a)])
  line((88, 66), (10, 42), stroke: fig-stroke, mark: (end: ">"))
  line((72, 58), (86, 42), stroke: fig-stroke, mark: (end: ">"))
  content((48, 60), text(size: fig-font-size)[$arrow(bold(A))$])
  content((90, 54), text(size: fig-font-size)[$arrow(bold(B))$])
  // (b)
  content((12, 34), text(size: fig-font-size)[(b)])
  let L = (10, 20)
  let M = (25, 6)
  let R = (86, 30)
  line(R, L, stroke: fig-stroke, mark: (end: ">"))
  line(L, M, stroke: fig-stroke, mark: (end: ">"))
  line(R, M, stroke: fig-stroke, mark: (end: ">"))
  content((45, 29), text(size: fig-font-size)[$arrow(bold(A))$])
  content((12, 9), text(size: fig-font-size)[$arrow(bold(B))$])
  content((57, 12), text(size: fig-font-size)[$arrow(bold(A)) + arrow(bold(B))$])
})

// ---------------------------------------------------------------- 6-8 p.86
// 矢量减法（加负矢量），上中下三段：
// 上段 a、b 分离；中段 a、-b 分离；下段 a（虚）、-b（虚）、a-b（实线粗箭头）。
#let fig-6-8() = fig-canvas(100, 150, {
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
#let fig-6-9() = fig-canvas(100, 140, {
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
// 飞机相对地面的位移/速度合成，(a) 位移三角形、(b) 速度三角形＋比例尺。
// 原图 v_g 下标经 p.88 放大核对为小写 g（与正文一致），非大写 G。
#let fig-6-11() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  content((5, 59), text(size: fig-font-size)[(a)])
  let A = (12, 8)
  let B = (27, 48)
  let C = (36, 48)
  line(A, B, stroke: fig-stroke, mark: (end: ">"))
  line(B, C, stroke: fig-stroke, mark: (end: ">"))
  line(A, C, stroke: fig-thin-stroke)
  content((9, 4), text(size: fig-font-size)[$A$])
  content((24, 51), text(size: fig-font-size)[$B$])
  content((37, 51), text(size: fig-font-size)[$C$])
  content((2, 30), text(size: fig-font-size)[$(250 "km/hr")(Delta t)$])
  content((30, 55), text(size: fig-font-size)[$(50 "km/hr")(Delta t)$])
  content((5, 59), text(size: fig-font-size)[(a)])
  content((56, 59), text(size: fig-font-size)[(b)])
  let O = (63, 12)
  let V = (63, 46)
  let W = (70, 46) // v_w = v_a/5（扫描 p.88：约 34:175 px）
  line(O, V, stroke: fig-stroke, mark: (end: ">"))
  line(V, W, stroke: fig-stroke, mark: (end: ">"))
  line(O, W, stroke: fig-stroke, mark: (end: ">"))
  content((63, 50), text(size: fig-font-size)[$arrow(v)_w = 50 "km/hr east"$])
  content((40, 30), text(size: fig-font-size)[$arrow(v)_a = 250 "km/hr north"$])
  content((72, 33), text(size: fig-font-size)[$arrow(v)_g$])
  line((63, 5), (90.2, 5), stroke: fig-thin-stroke)
  for (xx, lab) in ((63, [0]), (76.6, [100]), (90.2, [200])) {
    line((xx, 5), (xx, 6.5), stroke: fig-thin-stroke)
    content((xx, 1), text(size: fig-font-size)[#lab])
  }
  content((94, 1), text(size: fig-font-size)[km/hr])
})

// ---------------------------------------------------------------- 6-12 p.89
// (a) 河流示意（两岸点描＋Current 箭头）；(b) 速度直角三角形 v_w/v_c/v_b。
#let fig-6-12() = fig-canvas(100, 116, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  content((5, 111), text(size: fig-font-size)[(a)])
  let bank-top = ((10,104),(25,105),(40,103),(55,105),(70,104),(85,105),(92,104))
  let bank-bot = ((10,80),(25,81),(40,79),(55,81),(70,80),(85,81),(92,80))
  line(..bank-top, stroke: fig-thin-stroke)
  line(..bank-bot, stroke: fig-thin-stroke)
  line((38, 92), (62, 92), stroke: fig-stroke, mark: (end: ">"))
  content((47, 96), text(size: fig-font-size)[Current])
  content((5, 67), text(size: fig-font-size)[(b)])
  let O = (40, 10)
  let U = (40, 52)
  let R = (72, 52)
  line(O, U, stroke: fig-stroke, mark: (end: ">"))
  line(U, R, stroke: fig-stroke, mark: (end: ">"))
  line(O, R, stroke: fig-stroke, mark: (end: ">"))
  content((31, 30), text(size: fig-font-size)[$arrow(v)_w$])
  content((33.5, 24), text(size: fig-font-size)[1 mi/hr])
  content((53, 56), text(size: fig-font-size)[$arrow(v)_c$ #h(0.6em) ½ mi/hr])
  content((64, 33), text(size: fig-font-size)[$arrow(v)_b$])
})

// ---------------------------------------------------------------- 6-13 p.89
// 速度三角形：v_w 向左上，v_c 向右，合速度 v_b 竖直向上。
#let fig-6-13() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let TL = (46, 50)
  let TR = (70, 50)
  let BR = (70, 8)
  line(TL, TR, stroke: fig-stroke, mark: (end: ">"))
  line(BR, TL, stroke: fig-stroke, mark: (end: ">"))
  line(BR, TR, stroke: fig-stroke, mark: (end: ">"))
  content((38, 54), text(size: fig-font-size)[$arrow(v)_c$])
  content((32, 58), text(size: fig-font-size)[½ mi/hr])
  content((13, 30), text(size: fig-font-size)[$arrow(v)_w$])
  content((8, 24), text(size: fig-font-size)[1 mi/hr])
  content((74, 30), text(size: fig-font-size)[$arrow(v)_b$])
  content((72, 23), text(size: fig-font-size)[.86 mi/hr])
})

// ---------------------------------------------------------------- 6-14 p.90
// x-y 坐标中矢量 A 的直角分量构造（投影虚线＋两条引线标注）。
#let fig-6-14() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  line((10, 12), (92, 12), stroke: fig-stroke, mark: (end: ">"))
  line((20, 4), (20, 64), stroke: fig-stroke, mark: (end: ">"))
  content((16, 7), text(size: fig-font-size)[$O$])
  content((94, 10), text(size: fig-font-size)[$x$])
  content((18, 65), text(size: fig-font-size)[$y$])
  let T = (46, 18)
  let H = (78, 46)
  line(T, H, stroke: fig-stroke, mark: (end: ">"))
  content((61, 34), text(size: fig-font-size)[$arrow(bold(A))$])
  line(T, (78, 18), stroke: fig-thin-stroke, mark: (end: ">"))
  line(T, (46, 46), stroke: fig-thin-stroke, mark: (end: ">"))
  line((20, 46), (88, 46), stroke: dashS)
  line((78, 12), (78, 54), stroke: dashS)
  line((30, 51), (46, 36), stroke: fig-thin-stroke, mark: (end: ">"))
  content((8, 57), text(size: fig-font-size)[Component of $arrow(bold(A))$])
  content((8, 52), text(size: fig-font-size)[in the $y$ direction])
  content((44, 4), text(size: fig-font-size)[Component of $arrow(bold(A))$ in the $x$ direction])
  line((60, 7), (62, 18), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------- 6-15 p.90
// 矢量沿不同直线 EF / PQ / MN 的直角分量，(c) 中 A⊥MN 故沿 MN 分量为零。
#let fig-6-15() = fig-canvas(100, 124, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  content((5, 118), text(size: fig-font-size)[(a)])
  line((12, 110), (90, 110), stroke: fig-stroke)
  content((9, 104), text(size: fig-font-size)[$E$])
  content((91, 104), text(size: fig-font-size)[$F$])
  line((42, 110), (66, 123), stroke: fig-stroke, mark: (end: ">"))
  content((52, 121), text(size: fig-font-size)[$arrow(bold(A))$])
  line((42, 110), (66, 110), stroke: fig-stroke, mark: (end: ">"))
  content((54, 103), text(size: fig-font-size)[$arrow(bold(B))$])
  content((5, 80), text(size: fig-font-size)[(b)])
  line((12, 62), (90, 76), stroke: fig-stroke)
  content((9, 57), text(size: fig-font-size)[$P$])
  content((91, 77), text(size: fig-font-size)[$Q$])
  line((38, 69), (62, 88), stroke: fig-stroke, mark: (end: ">"))
  content((48, 85), text(size: fig-font-size)[$arrow(bold(A))$])
  line((38, 69), (62, 74), stroke: fig-stroke, mark: (end: ">"))
  content((50, 65), text(size: fig-font-size)[$arrow(bold(C))$])
  content((5, 44), text(size: fig-font-size)[(c)])
  line((36, 26), (56, 2), stroke: fig-stroke)
  content((33, 28), text(size: fig-font-size)[$M$])
  content((57, 1), text(size: fig-font-size)[$N$])
  line((46, 16), (74, 38), stroke: fig-stroke, mark: (end: ">"))
  content((62, 36), text(size: fig-font-size)[$arrow(bold(A))$])
  // A 与 MN 垂直的直角标记
  let u = (0.64, -0.77)
  let v = (0.77, 0.64)
  line((46 + 3*u.at(0), 16 + 3*u.at(1)),
       (46 + 3*u.at(0) + 3*v.at(0), 16 + 3*u.at(1) + 3*v.at(1)),
       (46 + 3*v.at(0), 16 + 3*v.at(1)), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------- 6-16 p.91
// 由已知分量合成速度：竖直 north 20 mi/hr、水平 east 10 mi/hr、斜向 velocity。
#let fig-6-16() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  line((22, 10), (74, 10), stroke: fig-thin-stroke)
  line((70, 10), (70, 13), stroke: fig-thin-stroke)
  line((67, 10), (70, 10), stroke: fig-thin-stroke)
  line((70, 10), (70, 50), stroke: fig-stroke, mark: (end: ">"))
  content((73, 34), text(size: fig-font-size)[north component])
  content((73, 28), text(size: fig-font-size)[20 mi/hr north])
  line((50, 10), (70, 50), stroke: fig-stroke, mark: (end: ">"))
  content((39, 39), text(size: fig-font-size)[velocity])
  line((50, 10), (70, 10), stroke: fig-stroke, mark: (end: ">"))
  content((28, 4), text(size: fig-font-size)[east component])
  content((28, 0), text(size: fig-font-size)[10 mi/hr east])
})

// ---------------------------------------------------------------- 6-17 p.91
// 三维矢量分解：R = R_e + R_n + R_v，水平投影用虚线补成平行四边形。
#let fig-6-17() = fig-canvas(100, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let O = (12, 8)
  let E = (44, 8)
  let B = (60, 22)
  let H = (60, 66)
  line(O, H, stroke: fig-stroke, mark: (end: ">"))
  content((30, 46), text(size: fig-font-size)[$arrow(bold(R))$])
  line(O, E, stroke: fig-stroke, mark: (end: ">"))
  content((24, 3), text(size: fig-font-size)[$arrow(bold(R))_e$])
  line(E, B, stroke: fig-stroke, mark: (end: ">"))
  content((48, 13), text(size: fig-font-size)[$arrow(bold(R))_n$])
  line(B, H, stroke: fig-stroke, mark: (end: ">"))
  content((62, 46), text(size: fig-font-size)[$arrow(bold(R))_v$])
  line(O, B, stroke: dashS)
  line(E, (60, 8), stroke: dashS)
  line((44, 22), B, stroke: dashS)
  line((58, 22), (60, 22), stroke: fig-thin-stroke)
  line((60, 20), (60, 22), stroke: fig-thin-stroke)
  content((9, 4), text(size: fig-font-size)[$O$])
})

// ---------------------------------------------------------------- 6-19 p.92
// 左球下落的平均速度矢量序列（长度递增），首个标 v、次个标 v+Δv；下附速度比例尺。
#let fig-6-19() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let xs = (14, 25, 36, 47, 58, 69, 80, 91)
  let lens = (14, 18, 22, 26, 30, 34, 38, 42)
  for i in range(8) {
    let xx = xs.at(i)
    let ll = lens.at(i)
    line((xx, 58), (xx, 58 - ll), stroke: fig-stroke, mark: (end: ">"))
  }
  content((6, 61), text(size: fig-font-size)[$arrow(v)$])
  content((18, 61), text(size: fig-font-size)[$arrow(v) + Delta arrow(v)$])
  line((25, 62), (25, 49), stroke: fig-thin-stroke, mark: (end: ">"))
  content((33, 33), text(size: fig-font-size)[$Delta arrow(v)$])
  line((31, 35), (25, 40), stroke: fig-thin-stroke, mark: (end: ">"))
  line((37, 35), (47, 32), stroke: fig-thin-stroke, mark: (end: ">"))
  line((30, 4), (80, 4), stroke: fig-thin-stroke)
  for (xx, lab) in ((30, [0]), (40, [100]), (50, []), (60, [300]), (70, []), (80, [500])) {
    line((xx, 4), (xx, 5.6), stroke: fig-thin-stroke)
    content((xx, 0), text(size: fig-font-size)[#lab])
  }
  content((48, 10), text(size: fig-font-size)[velocity scale cm/sec])
})

// ---------------------------------------------------------------- 6-20 p.93
// 由水平分量 2 m/sec 与轨迹切线构造瞬时速度矢量（两者共尾，虚线补成直角三角形）。
#let fig-6-20() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 曲线经过矢量共尾点，切线的水平投影与水平分量等长。
  let path = range(0, 81).map(x => (10 + x, 44 - 0.003 * x * x))
  line(..path, stroke: fig-thin-stroke)
  line((24, 48), (24, 43.4), stroke: fig-thin-stroke, mark: (end: ">"))
  content((24, 50), text(size: fig-font-size)[path])
  line((44, 40.532), (80, 40.532), stroke: fig-stroke, mark: (end: ">"))
  content((55, 48), text(size: fig-font-size)[horizontal component])
  content((60, 44), text(size: fig-font-size)[2 m/sec])
  line((44, 40.532), (80, 33.188), stroke: fig-stroke, mark: (end: ">"))
  content((48, 24), text(size: fig-font-size)[instantaneous velocity])
})

// ---------------------------------------------------------------- 6-21 p.93
// 抛体轨迹与逐时刻速度矢量合成图，附速度、距离两把比例尺。
#let fig-6-21() = fig-canvas(100, 100, {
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
      content((18 + 6*k, 14), text(size: fig-font-size)[#(k / 10)])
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
  content((64, 7), text(size: fig-font-size)[Velocity Scale])
  content((88, -1), text(size: fig-font-size)[m/sec])
})

// ---------------------------------------------------------------- 6-23 p.95
// 六面板：Horizontal / Vertical 各 a、v、位置对 t 的图；曲线为水平线、斜线、抛物线。
#let fig-6-23() = fig-canvas(100, 132, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let panel = (x0, y0, ww, hh, curve, lab, ylab) => {
    line((x0, y0), (x0 + ww, y0), stroke: fig-thin-stroke, mark: (end: ">"))
    line((x0, y0), (x0, y0 + hh), stroke: fig-thin-stroke, mark: (end: ">"))
    line(..curve, stroke: fig-stroke)
    for t in (0, 0.5, 1.0, 1.5) {
      let x = x0 + ww*t/1.75
      line((x, y0), (x, y0+1), stroke: fig-thin-stroke)
      content((x, y0 - 5), text(size: fig-font-size)[#t])
    }
    let ymax = if y0 == 20 { 5 } else { 10 }
    let step = if ymax == 5 { 1 } else { 5 }
    for n in range(0, ymax+1, step: step) {
      let y = y0 + hh*n/ymax
      line((x0,y),(x0+1,y),stroke:fig-thin-stroke)
      content((x0 - 4, y),text(size:fig-font-size)[#n])
    }
    content((x0+ww/2, y0 - 10),text(size:fig-font-size)[t (sec)])
    content((x0 - 10, y0+hh/2),text(size:fig-font-size)[#ylab])
    content((x0 + 2, y0 + hh - 3), text(size: fig-font-size)[#lab])
  }
  content((28, 127), text(size: fig-font-size)[Horizontal Components])
  content((74, 127), text(size: fig-font-size)[Vertical Components])
  panel(12,100,32,20,((12,100),(44,100)),[$a_h = 0 "m/sec"^2$],[$a_h$ (m/sec²)])
  panel(56,100,32,20,((56,119.6),(88,119.6)),[$a_v = +9.8 "m/sec"^2$],[$a_v$ (m/sec²)])
  panel(12,64,32,20,((12,68),(44,68)),[$v_h = +2.00 "m/sec"$],[$v_h$ (m/sec)])
  panel(56,64,32,20,((56,64),(78.86,88.5)),[$v_v = (+9.8 "m/sec"^2)t$],[$v_v$ (m/sec)])
  panel(12,20,32,22,((12,20),(44,35.4)),[$x = (+2.00 "m/sec")t$],[$x$ (m)])
  let parabola = range(51).map(k => {
    let t = 1.05*k/50
    (56+32*t/1.75,20+22*4.9*t*t/5)
  })
  panel(56,20,32,22,parabola,[$y = 1/2 (+9.8 "m/sec"^2)t^2$],[$y$ (m)])
})

// ---------------------------------------------------------------- 6-24 p.96
// (a) 快艇路径上 t1/t2 两速度矢量＋速度比例尺；(b) 共起点 v1/v2、Δv=aΔt 与加速度比例尺。
#let fig-6-24() = fig-canvas(100, 110, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  content((5, 106), text(size: fig-font-size)[(a)])
  let path = ((16,98),(30,94),(44,90.889),(58,86),(70,80),(80,70))
  line(..path, stroke: fig-thin-stroke)
  content((26, 98), text(size: fig-font-size)[$t_1$])
  content((56, 82), text(size: fig-font-size)[$t_2$])
  line((30, 94), (48, 90), stroke: fig-stroke, mark: (end: ">"))
  content((36, 98), text(size: fig-font-size)[$arrow(v)_1$])
  line((58,86),(82,74),stroke:fig-stroke,mark:(end:">"))
  content((68, 82), text(size: fig-font-size)[$arrow(v)_2$])
  line((30, 64), (80, 64), stroke: fig-thin-stroke)
  for (xx, lab) in ((30,[0]),(43,[5]),(56,[10]),(69,[15]),(80,[20])) {
    line((xx, 64), (xx, 65.5), stroke: fig-thin-stroke)
    content((xx, 60), text(size: fig-font-size)[#lab])
  }
  content((48, 68), text(size: fig-font-size)[velocity])
  content((83, 60), text(size: fig-font-size)[m/sec])
  content((5, 56), text(size: fig-font-size)[(b)])
  let O = (30, 44)
  line(O,(48,40),stroke:fig-stroke,mark:(end:">"))
  content((46, 47), text(size: fig-font-size)[$arrow(v)_1$])
  line(O,(54,32),stroke:fig-stroke,mark:(end:">"))
  content((39, 32), text(size: fig-font-size)[$arrow(v)_2$])
  line((48,40),(54,32),stroke:fig-stroke,mark:(end:">"))
  content((66, 36), text(size: fig-font-size)[$Delta arrow(v) = arrow(a) Delta t$])
  line((22,24),(28,16),stroke:fig-stroke,mark:(end:">"))
  content((20,11),text(size:fig-font-size)[$arrow(a) = Delta arrow(v) / Delta t$])
  line((46, 8), (78, 8), stroke: fig-thin-stroke)
  for (xx, lab) in ((46,[0]),(62,[2.5]),(78,[5.0])) {
    line((xx, 8), (xx, 9.5), stroke: fig-thin-stroke)
    content((xx, 4), text(size: fig-font-size)[#lab])
  }
  content((52, 12), text(size: fig-font-size)[acceleration])
  content((82, 4), text(size: fig-font-size)[m/sec²])
})

// ---------------------------------------------------------------- 6-25 p.97
// 五个分开的速度，与 Fig. 6-26 使用同一向量组。
#let fig-6-25() = fig-canvas(100,100,{
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let tails = ((25,94),(32,85),(41,74),(50,56),(49,34))
  let vectors = ((10,-9),(11,-13),(10,-20),(6,-29),(-9,-44))
  for i in range(5) {
    let p = tails.at(i)
    let v = vectors.at(i)
    line(p,(p.at(0)+v.at(0),p.at(1)+v.at(1)),stroke:fig-stroke,mark:(end:">"))
    content((p.at(0)+9,p.at(1)-3),text(size:fig-font-size)[$arrow(v)_#i$])
  }
})

// ---------------------------------------------------------------- 6-26 p.97
// (a) 五矢量共起点扇形；(b) 把 v 系画到共起点后，相邻头之间的 Δv 折线。
#let fig-6-26() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  content((5, 58), text(size: fig-font-size)[(a)])
  let O = (24, 56)
  let heads = ((34,47),(35,43),(34,36),(30,27),(15,12))
  for i in range(5) {
    line(O, heads.at(i), stroke: fig-stroke, mark: (end: ">"))
    content((heads.at(i).at(0) + 2, heads.at(i).at(1)), text(size: fig-font-size)[$arrow(v)_#i$])
  }
  content((5, 22), text(size: fig-font-size)[(b)])
  let M = (72,56)
  let heads = ((82,47),(83,43),(82,36),(78,27),(63,12))
  for p in heads {
    line(M,p,stroke:dashS,mark:(end:">"))
  }
  for i in range(4) {
    line(heads.at(i),heads.at(i+1),stroke:fig-stroke,mark:(end:">"))
  }
  content((88,49),text(size:fig-font-size)[$Delta arrow(v) = arrow(v)_1 - arrow(v)_0$])
  content((88,39),text(size:fig-font-size)[$Delta arrow(v) = arrow(v)_2 - arrow(v)_1$])
})

// ---------------------------------------------------------------- 6-27 p.97
// 2 秒间隔的共起点速度矢量扇形，(b) 以细线表示淡色图。
#let fig-6-27() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 原图显示 v_2 到 v_4：每两秒一个速度，十个变化。
  let heads = ((35,32),(34.2,29.8),(33.2,27.5),(32,25.1),(30.6,22.6),(29,20),(27.2,17.3),(25.2,14.5),(23,11.6),(20.6,8.6),(18,5.5))
  for ox in (0,50) {
    let shifted = heads.map(p => (p.at(0)+ox,p.at(1)))
    for p in shifted {
      line((24+ox,52),p,stroke:if ox == 0 { fig-stroke } else { fig-thin-stroke },mark:(end:">"))
    }
    if ox == 50 {
      for i in range(10) {
        line(shifted.at(i),shifted.at(i+1),stroke:fig-stroke,mark:(end:">"))
      }
    }
    content((6+ox,54),text(size:fig-font-size)[#if ox == 0 { [(a)] } else { [(b)] }])
  }
  content((38,32),text(size:fig-font-size)[$arrow(v)_2$])
  content((17,3),text(size:fig-font-size)[$arrow(v)_4$])
})

// ---------------------------------------------------------------- 6-28 p.98
// 很短时间间隔下共起点速度矢量，五个 Δv 近乎等长同向（第一 10 秒，放大 5 倍）。
#let fig-6-28() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let O = (48,60)
  let heads = ((61,24),(58,20),(54,16),(49,12),(43,9),(36,6))
  for p in heads {
    line(O,p,stroke:fig-stroke,mark:(end:">"))
  }
  for i in range(5) {
    line(heads.at(i),heads.at(i+1),stroke:fig-stroke,mark:(end:">"))
  }
})

// ---------------------------------------------------------------- 6-29 p.98
// (a) 圆周上相切速度矢量；(b) 共起点速度扇形＋相邻 Δv；(c) 更短间隔扇形，aΔt⊥v。
#let fig-6-29() = fig-canvas(100, 128, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  // (a) 圆与切向速度
  content((5, 124), text(size: fig-font-size)[(a)])
  circle((28, 98), radius: 20, stroke: fig-thin-stroke)
  for i in range(5) {
    let a = (-90+36*i)*1deg
    let P = (28+20*calc.cos(a),98+20*calc.sin(a))
    let H = (P.at(0)-13*calc.sin(a),P.at(1)+13*calc.cos(a))
    line(P,H,stroke:fig-stroke,mark:(end:">"))
    content((H.at(0)+2,H.at(1)),text(size:fig-font-size)[$arrow(v)_#(i+1)$])
  }
  // (b) 共起点扇形 ＋ Δv
  content((5, 82), text(size: fig-font-size)[(b)])
  let O = (26, 62)
  let h = range(5).map(i => (26+20*calc.cos(36*i*1deg),62+20*calc.sin(36*i*1deg)))
  for i in range(5) {
    line(O, h.at(i), stroke: fig-stroke, mark: (end: ">"))
    content((h.at(i).at(0) - 1, h.at(i).at(1) - 1), text(size: fig-font-size)[$arrow(v)_#(i+1)$])
  }
  for i in range(4) {
    line(h.at(i),h.at(i+1),stroke:fig-stroke,mark:(end:">"))
  }
  content((52, 52), text(size: fig-font-size)[$Delta arrow(v) = arrow(v)_3 - arrow(v)_2$])
  content((52, 45), text(size: fig-font-size)[$Delta arrow(v) = arrow(v)_2 - arrow(v)_1$])
  // (c) 短间隔扇形
  content((5, 28), text(size: fig-font-size)[(c)])
  let Q = (26, 16)
  let heads = range(8).map(i => (Q.at(0)+20*calc.cos(12*i*1deg),Q.at(1)+20*calc.sin(12*i*1deg)))
  for i in range(7) {
    line(heads.at(i),heads.at(i+1),stroke:fig-stroke,mark:(end:">"))
  }
  for ang in (0, 12, 24, 36, 48, 60, 72, 84) {
    let r = 20
    let x = Q.at(0) + r * calc.cos(ang * 1deg)
    let y = Q.at(1) + r * calc.sin(ang * 1deg)
    line(Q, (x, y), stroke: fig-stroke, mark: (end: ">"))
  }
  content((46, 16), text(size: fig-font-size)[$Delta arrow(v) = arrow(a) Delta t$])
  content((46, 10), text(size: fig-font-size)[$Delta arrow(v) = arrow(a) Delta t$])
})

// ---------------------------------------------------------------- 6-30 p.99
// 弯曲路径上速率非恒定时，加速度矢量 aΔt 与速度 v1 成某一角度。
#let fig-6-30() = fig-canvas(100, 54, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let path = ((12,36),(22,40),(32,40),(42,34),(52,24),(62,14),(72,8))
  line(..path, stroke: fig-thin-stroke)
  content((14, 42), text(size: fig-font-size)[path])
  content((62, 6), text(size: fig-font-size)[path])
  line((42, 34), (72, 28), stroke: fig-stroke, mark: (end: ">"))
  content((58, 36), text(size: fig-font-size)[$arrow(v)_1$])
  line((42, 34), (30, 22), stroke: fig-stroke, mark: (end: ">"))
  content((20, 26), text(size: fig-font-size)[$arrow(a) Delta t$])
})

// ---------------------------------------------------------------- 6-31 p.99
// (a) aΔt 沿 v1 及垂直 v1 两分量；(b) 末速度 v2 = v1 + aΔt。
#let fig-6-31() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dashS = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  content((5, 66), text(size: fig-font-size)[(a)])
  let O = (22,58)
  let H = (52,48)
  let P = (58,46)
  let E = (55,37)
  line(O,H,stroke:fig-stroke,mark:(end:">"))
  content((34,59),text(size:fig-font-size)[$arrow(v)_1$])
  line(H,E,stroke:fig-stroke,mark:(end:">"))
  content((61,35),text(size:fig-font-size)[$arrow(a) Delta t$])
  line(H,P,stroke:dashS,mark:(end:">"))
  line(P,E,stroke:dashS,mark:(end:">"))
  content((56, 44), text(size: fig-font-size)[component of $arrow(a) Delta t$ along $arrow(v)_1$])
  content((6, 24), text(size: fig-font-size)[component of $arrow(a) Delta t$ perpendicular to $arrow(v)_1$])
  content((5, 14), text(size: fig-font-size)[(b)])
  let M = (26,25)
  line(M,(56,15),stroke:fig-stroke,mark:(end:">"))
  content((38,28),text(size:fig-font-size)[$arrow(v)_1$])
  line(M,(59,4),stroke:fig-stroke,mark:(end:">"))
  line((56,15),(59,4),stroke:dashS)
  content((43,8),text(size:fig-font-size)[$arrow(v)_2$])
})

// ---------------------------------------------------------------- 6-32 p.100
// 同一点 P 出发的三条位置矢量：past / present / future position。
#let fig-6-32() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P = (22, 8)
  line(P, (6, 44), stroke: fig-stroke, mark: (end: ">"))
  line(P, (24, 58), stroke: fig-stroke, mark: (end: ">"))
  line(P, (52, 54), stroke: fig-stroke, mark: (end: ">"))
  content((19, 4), text(size: fig-font-size)[P])
  content((2, 46), text(size: fig-font-size)[past position])
  content((14, 60), text(size: fig-font-size)[present position])
  content((56, 56), text(size: fig-font-size)[future position])
  content((9, 28), text(size: fig-font-size)[$arrow(bold(R))_1$])
  content((25, 34), text(size: fig-font-size)[$arrow(bold(R))_2$])
  content((38, 32), text(size: fig-font-size)[$arrow(bold(R))_3$])
})
