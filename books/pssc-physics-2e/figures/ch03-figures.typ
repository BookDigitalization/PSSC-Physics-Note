// Ch.3 (Space and Its Measures) 的 CeTZ 线条图。
// 三张图均依扫描页 p.24 / p.25 / p.26 的拓扑、比例与标注位置矢量重绘，
// 图中字母、数字、文字一律为真文字（非位图）。
// 图来源：扫描裁剪/重绘见各章 // FIG 注释。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---- Fig. 3-1  Measuring a distance by triangulation.  (扫描 p.24) ----
// 虚线三角测量：T–A–B 共线（视线）、A–C–D 共线（量得的基线）、
// T–C–E 共线（远视线）、D–E；A、D 各作直角（BAC、CDE）。
#let fig-3-1() = fig-canvas(100, 52, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)

  // 视线 T–A–B
  line((7.4, 42.8), (48.8, 11.6), stroke: dash)
  // 基线 A–C–D
  line((36.2, 21.1), (78.2, 27.1), stroke: dash)
  // 远视线 T–C–E
  line((7.4, 42.8), (87.6, 21.6), stroke: dash)
  // 直角边 D–E
  line((78.2, 27.1), (87.6, 21.6), stroke: dash)

  // A 处直角标记（BAC）
  line((37.0, 23.2), (39.1, 23.5), stroke: hair)
  line((39.1, 23.5), (39.4, 21.4), stroke: hair)
  // D 处直角标记（CDE）
  line((78.4, 29.2), (80.3, 28.9), stroke: hair)
  line((80.3, 28.9), (80.0, 27.0), stroke: hair)

  // 图中字母（真文字）
  content((6.0, 45.0), text(size: fig-font-size)[T])
  content((33.0, 18.5), text(size: fig-font-size)[A])
  content((49.5, 8.5), text(size: fig-font-size)[B])
  content((69.5, 22.0), text(size: fig-font-size)[C])
  content((76.5, 31.0), text(size: fig-font-size)[D])
  content((91.0, 18.5), text(size: fig-font-size)[E])

  // 图中量得的数值（对应正文 AC = 60 m、DC = 2 m、DE = 6 m），沿线段斜写
  content((52.0, 26.0), trotate(8deg)[#text(size: fig-font-size)[60 m]])
  content((74.0, 30.0), trotate(-10deg)[#text(size: fig-font-size)[2 m]])
  content((84.0, 27.0), trotate(-32deg)[#text(size: fig-font-size)[6 m]])
})

// ---- Fig. 3-2  base line / two directions  (扫描 p.25) ----
// 竖直虚线 direction 1、斜虚线 direction 2、水平实线 base line，
// 三顶点为 far object 与基线两端。
#let fig-3-2() = fig-canvas(100, 80, {
  let trotate = rotate  // 捕获 Typst 原生 rotate（cetz.draw 里也有同名变换）
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let apex = (30, 66)
  let bl = (30, 16)
  let br = (74, 16)

  line(apex, bl, stroke: dash)
  line(apex, br, stroke: dash)
  line(bl, br, stroke: fig-stroke)

  circle(apex, radius: 1.0, fill: fig-ink)
  circle(bl, radius: 1.0, fill: fig-ink)
  circle(br, radius: 1.0, fill: fig-ink)

  content((52, 66), text(size: fig-font-size)[far object])
  content((23, 41), trotate(90deg)[#text(size: fig-font-size)[direction 1]])
  // direction 2 原书沿斜线斜写；为让 pdftotext 文本层可检索，改为水平排布（内容照录）
  content((56, 44), text(size: fig-font-size)[direction 2])
  content((52, 11), text(size: fig-font-size)[base line])
})

// ---- Fig. 3-4  Finding the distance to a near star by geometry.  (扫描 p.26) ----
// 两条「to far star」竖虚线（顶端箭头），near star 在左虚线上；
// 大三角形：竖直边 d、水平基线 b、斜边；相机内相似小三角形：l、s；
// 相机底片两端分别为 image of far star / image of near star。
#let fig-3-4() = fig-canvas(100, 250, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)

  // 外围矩形边框
  rect((2, 248), (98, 2), stroke: hair)

  // 左虚线上段（near star 以上）带向上箭头；右虚线整段带向上箭头
  line((30, 180), (30, 246), stroke: dash, mark: (end: ">"))
  line((72, 73), (72, 246), stroke: dash, mark: (end: ">"))

  // 大三角形：竖直边 d、斜边、水平基线 b
  line((30, 180), (30, 70), stroke: fig-stroke)
  line((30, 180), (70, 73), stroke: fig-stroke)
  line((30, 70), (68, 70), stroke: fig-stroke)

  // near star 黑点
  circle((30, 180), radius: 1.0, fill: fig-ink)

  // 相机（灰底矩形）
  rect((68, 73), (86, 28), fill: fig-ink.lighten(88%), stroke: fig-stroke)

  // 相机内相似小三角形：竖边 l、斜边、底边 s
  line((70, 73), (70, 29), stroke: fig-stroke)
  line((70, 73), (81, 29), stroke: fig-stroke)
  line((70, 29), (81, 29), stroke: fig-stroke)
  circle((70, 29), radius: 1.0, fill: fig-ink)
  circle((81, 29), radius: 1.0, fill: fig-ink)

  // 指示箭头（细线）
  line((88, 82), (78.5, 73.5), stroke: hair, mark: (end: ">"))   // camera
  line((42, 59), (52, 69), stroke: hair, mark: (end: ">"))        // base line
  line((36, 40), (69.5, 48), stroke: hair, mark: (end: ">"))      // length of path
  line((50, 16), (69.5, 28.5), stroke: hair, mark: (end: ">"))    // image of far star
  line((86, 16), (81.5, 28.5), stroke: hair, mark: (end: ">"))    // image of near star

  // 图中文字（真文字）
  content((22, 234), text(size: fig-font-size)[to])
  content((22, 230), text(size: fig-font-size)[far])
  content((22, 226), text(size: fig-font-size)[star])
  content((78, 234), text(size: fig-font-size)[to])
  content((78, 230), text(size: fig-font-size)[far])
  content((78, 226), text(size: fig-font-size)[star])

  content((22, 181), text(size: fig-font-size)[near])
  content((22, 177), text(size: fig-font-size)[star])

  content((18, 140), text(size: fig-font-size)[distance])
  content((18, 136), text(size: fig-font-size)[to near])
  content((18, 132), text(size: fig-font-size)[star])
  content((25, 110), text(size: fig-font-size)[d])
  content((49, 74), text(size: fig-font-size)[b])

  content((28, 58), text(size: fig-font-size)[base line-diameter])
  content((28, 54), text(size: fig-font-size)[of earth's orbit])
  content((90, 84), text(size: fig-font-size)[camera])
  content((26, 42), text(size: fig-font-size)[length of path of])
  content((26, 38), text(size: fig-font-size)[light in camera])
  content((74, 50), text(size: fig-font-size)[l])
  content((75, 32), text(size: fig-font-size)[s])

  content((44, 14), text(size: fig-font-size)[image of])
  content((44, 10), text(size: fig-font-size)[far star])
  content((84, 14), text(size: fig-font-size)[image of])
  content((84, 10), text(size: fig-font-size)[near star])
}, width: 60%)

// ---- Fig. 3-10b  micrometer caliper, simplified  (扫描 p.30 右栏) ----
// 千分卡尺简化示意：底座 + 立柱 + 套筒 + 水平测微螺杆 + 带刻度圆盘 +
// 上方一列螺纹（标 Pitch）+ 左侧尺寸线（标 1）。图中数字为真文字。
#let fig-3-10b() = fig-canvas(100, 62, {
  let trotate = rotate
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)

  // 底座（L 形）
  line((16, 8), (63, 8), stroke: fig-stroke)
  line((16, 8), (16, 13), stroke: fig-stroke)
  line((63, 8), (63, 15), stroke: fig-stroke)
  // 立柱（框）
  rect((40, 15), (50, 40), stroke: fig-stroke)
  // 套筒（水平圆筒）
  rect((50, 26), (84, 38), stroke: fig-stroke)
  // 测微螺杆（自左穿入立柱）
  line((20, 31), (40, 31), stroke: fig-stroke)
  line((24, 28), (24, 34), stroke: fig-stroke)   // 测砧
  // 套筒右端旋钮
  rect((84, 27), (92, 37), stroke: fig-stroke)

  // 圆盘刻度（套筒下方圆形刻度盘，数字 0–9 绕下半圈）
  circle((70, 19), radius: 8, stroke: fig-stroke)
  let dial-nums = (0, 1, 2, 3, 4, 5, 6, 7, 8, 9)
  let dial-degs = (200, 215, 230, 245, 260, 275, 290, 305, 320, 335)
  for i in range(dial-nums.len()) {
    let a = dial-degs.at(i) * 1deg
    let px = 70 + 11 * calc.cos(a)
    let py = 19 + 11 * calc.sin(a)
    content((px, py), text(size: fig-font-size)[#dial-nums.at(i)])
  }
  // 指针
  line((70, 19), (70 + 6 * calc.cos(250deg), 19 + 6 * calc.sin(250deg)),
       stroke: fig-stroke, mark: (end: ">"))

  // 螺纹（右上方一列小的螺旋圈）
  for i in range(6) {
    let y = 44 + i * 2.6
    circle((84, y), radius: (4.0, 1.1), stroke: hair)
  }
  // Pitch 标注
  line((90, 50), (85.5, 49), stroke: hair, mark: (end: ">"))
  content((92, 52), text(size: fig-font-size)[Pitch])

  // 左侧尺寸线（标 1）
  line((22, 12), (24, 12), stroke: hair)
  line((22, 40), (24, 40), stroke: hair)
  line((23, 12), (23, 40), stroke: hair, mark: (start: ">", end: ">"))
  content((18, 26), text(size: fig-font-size)[1])
})

// ---- Fig. 3-12  locating a point (a) on a surface, (b) in a volume  (扫描 p.32) ----
// 弧线用多段折线采样绘制（规避 arc API 差异），图中数字为真文字。
#let fig-3-12() = fig-canvas(100, 190, {
  let trotate = rotate
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dot = (paint: fig-ink, thickness: fig-stroke)

  // 采样一段圆弧（圆心 cx,cy，半径 r，角度 a0->a1 度），返回折线段
  let arcpts(cx, cy, r, a0, a1) = {
    let pts = ()
    let n = 24
    for i in range(n + 1) {
      let a = (a0 + (a1 - a0) * i / n) * 1deg
      pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    pts
  }

  // ============ (a) 扇形刻度盘 ============
  let cx = 50; let cy = 96
  let ro = 46; let ri = 26
  let a0 = 145; let a1 = 35   // 从左上到右上
  // 外弧、内弧
  line(..arcpts(cx, cy, ro, a0, a1), stroke: dot)
  line(..arcpts(cx, cy, ri, a0, a1), stroke: dot)
  // 两条边界半径
  let pa0 = (cx + ro * calc.cos(a0 * 1deg), cy + ro * calc.sin(a0 * 1deg))
  let pb0 = (cx + ri * calc.cos(a0 * 1deg), cy + ri * calc.sin(a0 * 1deg))
  let pa1 = (cx + ro * calc.cos(a1 * 1deg), cy + ro * calc.sin(a1 * 1deg))
  let pb1 = (cx + ri * calc.cos(a1 * 1deg), cy + ri * calc.sin(a1 * 1deg))
  line(pa0, pb0, stroke: dot)
  line(pa1, pb1, stroke: dot)
  // 外弧数字 0–10（沿弧外侧）
  for i in range(11) {
    let a = (a0 + (a1 - a0) * i / 10) * 1deg
    let r = ro + 5
    content((cx + r * calc.cos(a), cy + r * calc.sin(a)),
            text(size: fig-font-size)[#i])
    // 短刻线
    line((cx + ro * calc.cos(a), cy + ro * calc.sin(a)),
         ((cx + (ro - 2.5) * calc.cos(a)), (cy + (ro - 2.5) * calc.sin(a))),
         stroke: hair)
  }
  // 中间径向"尺"：从内弧到外弧，标 0(内)…6(外)
  let ra = 88 * 1deg
  let s0 = (cx + (ri - 1) * calc.cos(ra), cy + (ri - 1) * calc.sin(ra))
  let s1 = (cx + (ro + 1) * calc.cos(ra), cy + (ro + 1) * calc.sin(ra))
  line(s0, s1, stroke: dot)
  line((cx + (ri - 1) * calc.cos(ra) - 2.2, cy + (ri - 1) * calc.sin(ra)),
       (cx + (ri - 1) * calc.cos(ra) + 2.2, cy + (ri - 1) * calc.sin(ra)),
       stroke: dot)
  for i in range(7) {
    let r = ri + 2.5 + i * (ro - ri - 5) / 6
    content((cx + (r - 3.5) * calc.cos(ra), cy + (r - 3.5) * calc.sin(ra)),
            text(size: fig-font-size)[#i])
  }
  // 黑点（在径向尺左侧）
  circle((cx + 34 * calc.cos(ra) - 2.0, cy + 34 * calc.sin(ra)),
         radius: 1.3, fill: fig-ink)
  content((5, 100), text(size: fig-font-size)[(a)])

  // ============ (b) 圆柱体积内定位 ============
  let ccx = 50; let top = 78; let bot = 20
  let rx = 26; let ry = 8
  // 椭圆用参数折线绘制

  let ellipse(cx, cy, rx, ry) = {
    let pts = ()
    for i in range(49) {
      let a = i * 360deg / 48
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    pts
  }
  // 画顶面、底面椭圆
  line(..ellipse(ccx, top, rx, ry), stroke: dot)
  line(..ellipse(ccx, bot, rx, ry), stroke: dot)
  // 左右竖母线
  line((ccx - rx, top), (ccx - rx, bot), stroke: dot)
  line((ccx + rx, top), (ccx + rx, bot), stroke: dot)
  // 左侧锯齿开口（剖开的前缘）
  line((ccx - rx, top), (ccx - 14, top - 4), stroke: dot)
  line((ccx - 14, top - 4), (ccx - 14, bot + 2), stroke: dot)
  for i in range(10) {
    let yy = top - 4 - i * (top - 4 - (bot + 2)) / 10
    line((ccx - 14, yy), (ccx - 11, yy - 1.2), stroke: hair)
  }
  // 顶面周向数字 0–8
  for i in range(9) {
    let a = (180 - i * 22) * 1deg
    let px = ccx + rx * calc.cos(a)
    let py = top + ry * calc.sin(a)
    line((px, py), (px, py + 3), stroke: hair)
    content((px, py + 5), text(size: fig-font-size)[#i])
  }
  // 右侧竖向数字 0–9（底 0，向上递增）
  for i in range(10) {
    let yy = bot + 2 + i * (top - 2 - (bot + 2)) / 9
    line((ccx + rx, yy), (ccx + rx + 3, yy), stroke: hair)
    content((ccx + rx + 5, yy), text(size: fig-font-size)[#i])
  }
  // 中间截面椭圆（活塞面）上的点与数字 0–3
  let midy = bot + 13
  line(..ellipse(ccx, midy, rx, ry * 0.8), stroke: hair)
  circle((ccx + 6, midy + 3), radius: 1.3, fill: fig-ink)
  for i in range(4) {
    let a = (200 - i * 20) * 1deg
    content((ccx + (10 + i * 5) * calc.cos(a), midy - 5 - i * 0.5),
            text(size: fig-font-size)[#i])
  }
  content((5, 62), text(size: fig-font-size)[(b)])
})

// ---- Fig. 3-13  measurement of a surface (hand on a grid)  (扫描 p.33) ----
// 张开的左手轮廓覆在方格网上；边缘处若干单位格被进一步细分为小格（阴影），
// 表示对不规则边缘不断细分。细网格用于表现"细分"，均为真线条。
#let fig-3-13() = fig-canvas(100, 112, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dot = (paint: fig-ink, thickness: fig-stroke)

  // 方格网（4 列 × 11 行，格宽约 9，覆盖 x 26..62, y 4..103）
  let gx0 = 26; let gy0 = 4; let cw = 9; let ch = 9
  for i in range(5) {
    line((gx0 + i * cw, gy0), (gx0 + i * cw, gy0 + 11 * ch), stroke: hair)
  }
  for j in range(12) {
    line((gx0, gy0 + j * ch), (gx0 + 4 * cw, gy0 + j * ch), stroke: hair)
  }
  // 细分阴影格：在指定格内画更密的交叉细网格（表示把单位格再细分）
  let hatch(cx, cy, w, h, n) = {
    for k in range(1, n) {
      line((cx + k * w / n, cy), (cx + k * w / n, cy + h), stroke: hair)
      line((cx, cy + k * h / n), (cx + w, cy + k * h / n), stroke: hair)
    }
  }
  // 左侧一列若干格细分
  hatch(gx0, gy0 + 3 * ch, cw, ch, 5)
  hatch(gx0, gy0 + 4 * ch, cw, ch, 5)
  // 右侧（掌根外缘）若干格细分
  hatch(gx0 + 3 * cw, gy0 + 2 * ch, cw, ch, 5)
  hatch(gx0 + 3 * cw, gy0 + 3 * ch, cw, ch, 5)
  // 拇指区域细分
  hatch(gx0 + 4 * cw, gy0 + 2 * ch, cw, ch, 6)

  // 手掌轮廓（折线近似，手指朝上，拇指在右侧伸出）
  let hand = (
    (28, 4), (27, 30), (28, 55), (28, 72), (31, 78), (36, 78), (38, 72),
    (38, 56), (40, 51), (40, 54), (41, 84), (44, 90), (49, 90), (51, 84),
    (51, 54), (53, 49), (53, 52), (55, 92), (58, 98), (63, 98), (65, 92),
    (65, 52), (67, 49), (67, 52), (69, 86), (72, 91), (77, 91), (79, 86),
    (79, 50), (82, 46), (88, 40), (95, 30), (97, 22), (92, 18),
    (84, 24), (76, 32), (72, 36), (70, 30), (70, 4),
  )
  line(..hand, (28, 4), stroke: dot)
})

// ---- Fig. 3-15  sight lines from a small boat  (扫描 p.38 左栏, For Problem 12) ----
// 小艇俯视（船头朝右尖、船尾在左带舵），艇上观测者与仪器；
// 三支视线箭头：垂直向上(90°)一支、左上与右下斜向(45°)各一支；左侧为岸。
#let fig-3-15() = fig-canvas(100, 62, {
  let trotate = rotate
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dot = (paint: fig-ink, thickness: fig-stroke)

  // 船体外形（细长，船头在右端尖）
  let hull = (
    (24, 26), (30, 18), (58, 15), (82, 17), (92, 24),
    (95, 28), (92, 33), (82, 41), (58, 43), (30, 40), (24, 32),
  )
  line(..hull, (24, 26), stroke: dot)
  // 内舱线
  let inner = (
    (30, 27), (34, 21), (58, 19), (80, 21), (88, 27),
    (88, 30), (80, 36), (58, 38), (34, 35), (30, 30),
  )
  line(..inner, (30, 27), stroke: hair)
  // 船尾舵/螺旋桨（左侧）
  circle((20, 29), radius: 4.5, stroke: dot)
  line((20, 24.5), (20, 33.5), stroke: dot)

  // 观测者（船中偏右，简化为坐着的方形+头）
  rect((70, 30), (77, 38), stroke: dot)     // 身体/座椅
  circle((73.5, 40), radius: 2.2, stroke: dot)  // 头
  // 仪器（右下方圆形罗盘状物）
  circle((72, 22), radius: 4.5, stroke: dot)
  circle((72, 22), radius: 2.0, stroke: hair)

  // 三支视线箭头（自观测者头部附近出发）
  let eye = (73.5, 42)
  line(eye, (73.5, 60), stroke: fig-stroke, mark: (end: ">"))        // 90° 垂直向上
  line(eye, (49, 59), stroke: fig-stroke, mark: (end: ">"))          // 45° 左上
  line(eye, (97, 24), stroke: fig-stroke, mark: (end: ">"))          // 45° 右下（穿出船头方向）

  // 左侧岸（不规则海岸线与灌木丛）
  line((2, 40), (8, 42), (12, 39), (16, 43), (21, 41), stroke: hair)
  for i in range(5) {
    let bx = 4 + i * 3.2
    circle((bx, 47 + calc.rem(i, 2) * 1.5), radius: 2.2, stroke: hair)
  }
})
