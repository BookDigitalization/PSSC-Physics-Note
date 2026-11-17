// Ch.8 插图（Fig. 8-4/8-5/8-7/8-8/8-15/8-16/8-18/8-21b）——线条图／坐标图／示意图，CeTZ 矢量重绘。
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；图中数字与字母一律为真文字。
// 出处扫描页：p.131、p.135、p.140、p.148、p.149、p.152、p.156（200 dpi 整页图逐项核对）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#let rot = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")

// ---------------------------------------------------------------------------
// Fig. 8-4 (p.131) 闪烁计数装置示意：抽空 chamber 内的 Source 向四周发射，
// 一部分打到右侧 Screen；显微镜从右侧观察屏；chamber 下方接真空泵。
// 图中文字：Source / Screen / Microscope / To Vacuum Pump。
// ---------------------------------------------------------------------------
#let fig-8-4() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 双层壁真空室
  rect((9, 20), (60, 48), stroke: fig-stroke, fill: none)
  rect((10.6, 21.6), (58.4, 46.4), stroke: fig-thin-stroke, fill: none)

  // 源与发散粒子射线
  circle((17, 34), radius: 1.7, fill: fig-ink, stroke: none)
  for yy in (23, 27, 31, 37, 43, 46) {
    line((18.4, 34), (55, yy), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 荧光屏
  line((55, 22), (55, 45), stroke: fig-stroke)

  content((17, 39), text(size: fig-font-size)[Source])
  content((49, 41), text(size: fig-font-size)[Screen])

  // 显微镜（镜筒 + 目镜）
  line((55, 34), (63, 34), stroke: fig-stroke)
  rect((63, 30.5), (79, 37.5), stroke: fig-stroke, fill: none)
  line((79, 34), (87, 34), stroke: fig-stroke)
  circle((90, 34), radius: 3.6, stroke: fig-stroke, fill: none)
  line((93.6, 34), (98, 34), stroke: fig-stroke)
  content((71, 43), text(size: fig-font-size)[Microscope])

  // 真空泵与连接管
  line((32, 20), (32, 12), stroke: fig-stroke)
  rect((26, 6), (38, 12), stroke: fig-stroke, fill: none)
  line((32, 6), (32, 3), stroke: fig-stroke)
  content((32, 1), text(size: fig-font-size)[To Vacuum Pump])
})

// ---------------------------------------------------------------------------
// Fig. 8-5 (p.131) 钋的衰变曲线：活性(每分计数, %) 100→0 对时间(天) 0–700。
// 每 138 天减半；曲线平滑指数衰减，700 天时约 2–3%。
// ---------------------------------------------------------------------------
#let fig-8-5() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 54), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (96, 8), stroke: fig-stroke, mark: (end: ">"))

  // 网格（原图为浅灰方格纸）
  for v in (20, 40, 60, 80, 100) {
    let yy = 8 + v * 0.46
    line((16, yy), (94, yy), stroke: fig-thin-stroke)
    content((13, yy), text(size: fig-font-size)[#v])
  }
  for t in (100, 200, 300, 400, 500, 600, 700) {
    let xx = 16 + t * 0.111
    line((xx, 8), (xx, 53), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#t])
  }
  content((3.5, 31), rot(90deg, text(size: fig-font-size)[Activity (per cent)]))
  content((56, 1), text(size: fig-font-size)[Time (days)])

  // 指数衰减曲线（每 138 天减半）
  line(
    (16, 54), (23, 46), (30, 39), (37, 33), (44, 27), (51, 22),
    (58, 18), (65, 14.5), (72, 11.5), (79, 9.2), (86, 7.4),
    (93, 6),
    stroke: fig-stroke,
  )
})

// ---------------------------------------------------------------------------
// Fig. 8-7 (p.135) Dalton 元素符号表：圆形刻纹符号编号 1–37，按组排列。
// 组名 Sample / Binary / Ternary / Quaternary / Quinquenary & Senary / Septenary。
// 说明：原图为雕版刻纹符号，逐笔描摹不可行；以可区分的简化图案代替刻纹，
//       编号与组名为真文字，符号本体与分组位置按扫描核对。
// ---------------------------------------------------------------------------
#let fig-8-7() = fig-canvas(100, 118, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 单个符号：圆环 + 刻纹（kind 决定内部图案）
  let sym = (cx, cy, kind) => {
    circle((cx, cy), radius: 2.3, stroke: fig-stroke, fill: none)
    if kind == 2 {
      circle((cx, cy), radius: 2.2, stroke: none, fill: fig-ink)
    } else if kind == 1 {
      circle((cx, cy), radius: 0.55, stroke: none, fill: fig-ink)
    } else if kind == 3 {
      line((cx - 2.1, cy), (cx + 2.1, cy), stroke: fig-stroke)
    } else if kind == 4 {
      line((cx, cy - 2.1), (cx, cy + 2.1), stroke: fig-stroke)
    } else if kind == 5 {
      line((cx - 1.6, cy - 1.6), (cx + 1.6, cy + 1.6), stroke: fig-stroke)
      line((cx - 1.6, cy + 1.6), (cx + 1.6, cy - 1.6), stroke: fig-stroke)
    } else if kind == 6 {
      circle((cx - 0.9, cy), radius: 0.5, stroke: none, fill: fig-ink)
      circle((cx + 0.9, cy), radius: 0.5, stroke: none, fill: fig-ink)
    } else if kind == 7 {
      circle((cx, cy), radius: 1.1, stroke: fig-thin-stroke, fill: none)
    }
  }

  let rows = (
    (label: [Sample], nums: (1, 2, 3, 4, 5, 6, 7, 8, 9, 10)),
    (label: [], nums: (11, 12, 13, 14, 15, 16, 17, 18, 19, 20)),
    (label: [Binary], nums: (21, 22, 23, 24, 25)),
    (label: [Ternary], nums: (26, 27, 28, 29)),
    (label: [Quaternary], nums: (30, 31, 32, 33)),
    (label: [Quinquenary & Senary], nums: (34, 35)),
    (label: [Septenary], nums: (36, 37)),
  )

  let y = 104
  for row in rows {
    if row.label != [] {
      content((50, y + 5), text(size: fig-font-size, style: "italic")[#row.label])
    }
    let n = row.nums.len()
    let step = if n >= 8 { 9.5 } else { 13 }
    let x0 = 50 - (n - 1) * step / 2
    for (i, num) in row.nums.enumerate() {
      let cx = x0 + i * step
      sym(cx, y, calc.rem(num, 8))
      content((cx, y + 3.6), text(size: 7pt)[#num])
    }
    y = y - 15
  }
})

// ---------------------------------------------------------------------------
// Fig. 8-8 (p.140) 两体积 HCl 蒸气 → 各一体积 H2 与 Cl2。
// 左框（分两格）黑白成对双原子分子；箭头；右两框白球对 / 黑球对，中间加号。
// 文字：Hydrochloric acid vapor / Hydrogen / Chlorine。
// ---------------------------------------------------------------------------
#let fig-8-8() = fig-canvas(120, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // HCl 蒸气：一个框分两格
  rect((5, 8), (45, 31), stroke: fig-stroke, fill: none)
  line((25, 8), (25, 31), stroke: fig-stroke)
  content((25, 35), text(size: fig-font-size)[Hydrochloric acid vapor])

  let hcl-pairs = (((11, 26), (14, 25)), ((18, 22), (21, 21)),
                   ((10, 17), (13, 16)), ((19, 13), (22, 12)),
                   ((14, 11), (17, 10)), ((8, 21), (11, 20)),
                   ((29, 26), (32, 25)), ((36, 23), (39, 22)),
                   ((28, 18), (31, 17)), ((37, 16), (40, 15)),
                   ((30, 12), (33, 11)), ((38, 10), (41, 9)))
  for (pa, pb) in hcl-pairs {
    circle(pa, radius: 1.2, stroke: fig-thin-stroke, fill: white)
    circle(pb, radius: 1.2, stroke: none, fill: fig-ink)
  }

  // 箭头
  line((48, 19), (58, 19), stroke: fig-stroke, mark: (end: ">"))

  // Hydrogen：白球成对
  rect((60, 8), (83, 31), stroke: fig-stroke, fill: none)
  content((71.5, 35), text(size: fig-font-size)[Hydrogen])
  let h2-pairs = (((64, 26), (67, 26)), ((75, 25), (78, 25)),
                  ((69, 21), (72, 21)), ((64, 17), (67, 17)),
                  ((75, 15), (78, 15)), ((69, 11), (72, 11)))
  for (pa, pb) in h2-pairs {
    circle(pa, radius: 1.2, stroke: fig-thin-stroke, fill: white)
    circle(pb, radius: 1.2, stroke: fig-thin-stroke, fill: white)
  }
  content((88, 19), text(size: 11pt)[$+$])

  // Chlorine：黑球成对
  rect((93, 8), (118, 31), stroke: fig-stroke, fill: none)
  content((105.5, 35), text(size: fig-font-size)[Chlorine])
  let cl-pairs = (((97, 26), (100, 26)), ((108, 25), (111, 25)),
                  ((102, 21), (105, 21)), ((97, 17), (100, 17)),
                  ((108, 15), (111, 15)), ((102, 11), (105, 11)))
  for (pa, pb) in cl-pairs {
    circle(pa, radius: 1.2, stroke: none, fill: fig-ink)
    circle(pb, radius: 1.2, stroke: none, fill: fig-ink)
  }
})

// ---------------------------------------------------------------------------
// Fig. 8-15 (p.148) Haüy 晶体结构阶梯图：同种小菱块堆叠成阶梯状晶体，
// 左端标 E，顶部虚线外推标 c'、b'、d'、c''。简化为等轴测小平行四边形的堆垛。
// ---------------------------------------------------------------------------
#let fig-8-15() = fig-canvas(100, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let block = (cx, cy) => {
    line(
      (cx, cy + 2.6), (cx + 4.4, cy + 1.3), (cx + 4.4, cy - 1.3),
      (cx, cy - 2.6), (cx - 4.4, cy - 1.3), (cx - 4.4, cy + 1.3),
      close: true, stroke: fig-thin-stroke, fill: none,
    )
    line((cx - 4.4, cy + 1.3), (cx, cy + 4), (cx + 4.4, cy + 1.3), stroke: fig-thin-stroke)
    line((cx, cy + 4), (cx, cy + 2.6), stroke: fig-thin-stroke)
  }
  // 阶梯堆垛（每行递减，形成斜晶面）
  for row in range(9) {
    let y = 12 + row * 7
    let cols = 9 - row
    for col in range(cols) {
      let x = 16 + col * 8.6 + (9 - cols) * 4.3
      block(x, y)
    }
  }
  // 顶部虚线外推与字母
  line((74, 78), (86, 88), stroke: dashy)
  line((65, 71), (78, 82), stroke: dashy)
  content((87, 90), text(size: fig-font-size)[$c''$])
  content((79, 84), text(size: fig-font-size)[$b'$])
  content((70, 79), text(size: fig-font-size)[$d'$])
  content((62, 74), text(size: fig-font-size)[$c'$])
  content((8, 34), text(size: fig-font-size)[E])
})

// ---------------------------------------------------------------------------
// Fig. 8-16 (p.149) 二维六角"晶体"：(a) 六角砖拼成有大晶面的整块，标向量 A、B
// 与边界 1–5；(b) 不同形状单元但位移向量相同则边界夹角相同。
// ---------------------------------------------------------------------------
#let fig-8-16() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let hex = (cx, cy, r) => {
    line(
      ..range(6).map(i => {
        let a = i * 60 * 1deg
        (cx + r * calc.cos(a), cy + r * calc.sin(a))
      }),
      close: true, stroke: fig-thin-stroke, fill: none,
    )
  }

  // (a) 左：六角砖整块（3-4-5-4-3 排列）
  let rows = ((3, 0), (4, 1), (5, 0), (4, 1), (3, 0))
  let ry = 0
  for (cnt, off) in rows {
    for i in range(cnt) {
      let cx = 8 + i * 7.8 + off * 3.9 + (5 - cnt) * 3.9
      hex(cx, 12 + ry * 6.7, 4.2)
    }
    ry = ry + 1
  }
  // 位移向量 A、B
  line((9, 6), (17, 2), stroke: fig-stroke, mark: (end: ">"))
  content((6, 2), text(size: fig-font-size)[$A$])
  line((9, 6), (13, 13), stroke: fig-stroke, mark: (end: ">"))
  content((6, 13), text(size: fig-font-size)[$B$])
  // 边界编号
  content((28, 44), text(size: fig-font-size)[edge 1])
  content((48, 40), text(size: fig-font-size)[edge 2])
  content((45, 7), text(size: fig-font-size)[edge 3])
  content((8, 27), text(size: fig-font-size)[edge 4])
  content((6, 38), text(size: fig-font-size)[edge 5])
  content((8, 56), text(size: fig-font-size)[(a)])
  content((30, 52), text(size: fig-font-size)[$2 A + B$])

  // (b) 右：不同形状单元（示意用圆角方块簇 + 黑点）
  for (cx, cy) in ((66, 16), (78, 16), (90, 16), (72, 27), (84, 27),
                   (66, 38), (78, 38), (90, 38), (72, 49), (84, 49)) {
    rect((cx - 5, cy - 5), (cx + 5, cy + 5), stroke: fig-thin-stroke, fill: none)
    circle((cx, cy), radius: 0.7, stroke: none, fill: fig-ink)
  }
  line((60, 8), (68, 4), stroke: fig-stroke, mark: (end: ">"))
  content((57, 3), text(size: fig-font-size)[$A$])
  line((60, 8), (64, 15), stroke: fig-stroke, mark: (end: ">"))
  content((57, 15), text(size: fig-font-size)[$B$])
  content((62, 58), text(size: fig-font-size)[(b)])
})

// ---------------------------------------------------------------------------
// Fig. 8-18 (p.152) 乙醇与二甲醚结构式（同分异构体），标签 ethyl alcohol /
// dimethyl ether；图中 C、H、O 与键均为真文字／真线条。
// ---------------------------------------------------------------------------
#let fig-8-18() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 乙醇：H-C-C-O-H 主链，两个 C 各带上下 H
  let bond = (p, q) => line(p, q, stroke: fig-stroke)
  bond((22, 43), (34, 43)); bond((34, 43), (46, 43))
  bond((46, 43), (58, 43)); bond((58, 43), (70, 43))
  bond((34, 43), (34, 52)); bond((34, 43), (34, 34))
  bond((46, 43), (46, 52)); bond((46, 43), (46, 34))
  for (x, y, s) in ((22, 43, [H]), (34, 43, [C]), (46, 43, [C]),
                    (58, 43, [O]), (70, 43, [H]),
                    (34, 53, [H]), (34, 33, [H]),
                    (46, 53, [H]), (46, 33, [H])) {
    content((x, y), text(size: fig-font-size)[#s])
  }
  content((86, 43), text(size: fig-font-size)[ethyl alcohol])

  // 二甲醚：H-C-O-C-H 主链
  bond((22, 18), (34, 18)); bond((34, 18), (46, 18))
  bond((46, 18), (58, 18)); bond((58, 18), (70, 18))
  bond((34, 18), (34, 27)); bond((34, 18), (34, 9))
  bond((58, 18), (58, 27)); bond((58, 18), (58, 9))
  for (x, y, s) in ((22, 18, [H]), (34, 18, [C]), (46, 18, [O]),
                    (58, 18, [C]), (70, 18, [H]),
                    (34, 28, [H]), (34, 8, [H]),
                    (58, 28, [H]), (58, 8, [H])) {
    content((x, y), text(size: fig-font-size)[#s])
  }
  content((86, 18), text(size: fig-font-size)[dimethyl ether])
})

// ---------------------------------------------------------------------------
// Fig. 8-21b (p.156) 蛋白质分子"骨架"螺旋：C、N、O、R 标注原子，
// 小空心圆为 H，虚线为螺旋内氢键。简化为重复的 C–N–C=O 单元与侧链 R。
// ---------------------------------------------------------------------------
#let fig-8-21b() = fig-canvas(100, 116, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let atom = (p, lbl, dark) => {
    circle(p, radius: 2.6, stroke: fig-stroke, fill: if dark { fig-ink } else { white })
    content(p, text(size: 6pt, fill: if dark { white } else { fig-ink })[#lbl])
  }
  let small = (p) => circle(p, radius: 1, stroke: fig-stroke, fill: white)

  for i in range(5) {
    let y = 100 - i * 20
    let sway = if calc.rem(i, 2) == 0 { 0 } else { 6 }
    let next-sway = if calc.rem(i + 1, 2) == 0 { 0 } else { 6 }
    let c1 = (34 + sway, y)
    let n1 = (48 + sway, y - 5)
    let c2 = (42 + sway, y - 13)
    let o1 = (56 + sway, y - 12)
    let r = (24 + sway, y + 2)

    atom(c1, [C], false)
    atom(n1, [N], true)
    atom(c2, [C], false)
    atom(o1, [O], false)
    atom(r, [R], false)

    line(c1, n1, stroke: fig-stroke)
    line(n1, c2, stroke: fig-stroke)
    line(c2, o1, stroke: fig-stroke, mark: (end: ">"))
    line(c1, r, stroke: fig-stroke)
    small((c1.at(0) - 3, c1.at(1) + 3))
    small((n1.at(0) + 3, n1.at(1) - 3))

    // 螺旋内氢键（虚线连到下一单元）
    if i < 4 {
      line((o1.at(0), o1.at(1)), (34 + next-sway, y - 16), stroke: dashy)
    }
  }
  content((50, 4), text(size: fig-font-size)[H-bonded helix])
})
