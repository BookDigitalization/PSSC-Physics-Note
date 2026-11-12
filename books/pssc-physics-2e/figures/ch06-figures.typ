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
    // TODO: 原书 p.84 图 6-3 (a)(b) 中 A→B 竖直箭头左侧标注模糊，
    // 形为数字 "1" 加一个横置小半箭头状符号，无法确认为 $arrow(bold(r))$，
    // 按底线不凭常识补，用黄底如实标出（详见 notes/ch06-figures-notes.md）。
    content((37, oy + 52), text(size: fig-font-size)[#unclear[1 ?]])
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
  content((56, 47), text(size: fig-font-size)[$arrow(bold(r))$])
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
  line((10, 106), (29, 119), stroke: fig-stroke, mark: (end: ">"))
  line((36, 118), (29, 142), stroke: fig-stroke, mark: (end: ">"))
  content((20, 104), text(size: fig-font-size)[$arrow(bold(a))$])
  content((35, 130), text(size: fig-font-size)[$arrow(bold(b))$])
  // 中段
  line((12, 56), (32, 68), stroke: fig-stroke, mark: (end: ">"))
  line((30, 91), (38, 66), stroke: fig-stroke, mark: (end: ">"))
  content((21, 54), text(size: fig-font-size)[$arrow(bold(a))$])
  content((37, 84), text(size: fig-font-size)[$-arrow(bold(b))$])
  // 下段（三角形：L 左、U 上右、D 下右）
  let L = (14, 20)
  let U = (33, 34)
  let D = (41, 9)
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
  line((10, 100), (29, 113), stroke: fig-stroke, mark: (end: ">"))
  line((36, 112), (29, 137), stroke: fig-stroke, mark: (end: ">"))
  content((20, 97), text(size: fig-font-size)[$arrow(bold(a))$])
  content((38, 125), text(size: fig-font-size)[$arrow(bold(b))$])
  // 下组
  let L = (15, 55)
  let M = (35, 20)
  let R = (88, 42)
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
  circle((42, 17), radius: 0.9, fill: fig-ink)
  circle((73, 24), radius: 0.9, fill: fig-ink)
  circle((63, 22), radius: 0.9, fill: fig-ink)
  content((52, 36), text(size: fig-font-size)[$arrow(bold(A))$])
  content((58, 13), text(size: fig-font-size)[$1/4 arrow(bold(A))$])
})
