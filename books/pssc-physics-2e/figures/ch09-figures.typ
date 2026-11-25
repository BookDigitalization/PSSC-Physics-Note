// Ch.9 插图（Fig. 9-2 … Fig. 9-17）——线条图／坐标图／示意图，CeTZ 矢量重绘。
// 全部按 200 dpi 整页图 + 局部放大图逐字读取（扫描页 p.162–p.177）。
// 图中文字、数字、字母一律为真文字；阴影灰度、虚线样式在本文件内用 fig-* 常量派生。
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；画布按 width/w 自动缩放。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// cetz.draw 的 rotate 是坐标变换，会把 Typst 内置 rotate 遮蔽；存成 rot 专用于竖排轴标。
#let rot = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")

// ---------------------------------------------------------------------------
// Fig. 9-2 (p.162) 房间中氧气分子的小立方体；右侧放大一对氧分子。
// 图中标注：立方体棱长 5 × 10⁻⁹ m、分子直径 2.4 × 10⁻¹⁰ m；立方体内 3 个分子。
// 原图为「线条＋半色调分子」混合图；线条与两处尺寸数字均须为真文字，故 CeTZ 重绘。
// ---------------------------------------------------------------------------
#let fig-9-2() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 立方体：前表面 A(14,16) B(50,16) C(50,50) D(14,50)；后表面偏移 (+12,+9)。
  let a = (14, 16)
  let b = (50, 16)
  let c = (50, 50)
  let d = (14, 50)
  let ap = (26, 25)
  let bp = (62, 25)
  let cp = (62, 59)
  let dp = (26, 59)
  line(a, b, c, d, a, stroke: fig-stroke)
  line(ap, bp, cp, dp, ap, stroke: fig-thin-stroke)
  line(a, ap, stroke: fig-thin-stroke)
  line(b, bp, stroke: fig-thin-stroke)
  line(c, cp, stroke: dashy)
  line(d, dp, stroke: fig-thin-stroke)

  // 立方体内 3 个氧分子（一对相连的球，简化为填充椭圆对）。
  for (p) in ((31, 40), (45, 27), (33, 22)) {
    circle((p.at(0) - 1.2, p.at(1)), radius: (1.7, 1.15), fill: shade, stroke: fig-thin-stroke)
    circle((p.at(0) + 1.2, p.at(1)), radius: (1.7, 1.15), fill: shade, stroke: fig-thin-stroke)
  }

  // 立方体棱长尺寸线。
  line((14, 10), (50, 10), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((14, 15), (14, 9), stroke: fig-thin-stroke)
  line((50, 15), (50, 9), stroke: fig-thin-stroke)
  content((32, 6), text(size: fig-font-size)[$5 times 10^(-9) thin "m"$])

  // 右侧放大分子与直径尺寸线。
  circle((78, 38), radius: (5.2, 3.4), fill: shade, stroke: fig-thin-stroke)
  circle((86, 38), radius: (5.2, 3.4), fill: shade, stroke: fig-thin-stroke)
  line((72, 30), (92, 30), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content((82, 26), text(size: fig-font-size)[$2.4 times 10^(-10) thin "m"$])
})

// ---------------------------------------------------------------------------
// Fig. 9-3 (p.163) 容器内气体分子沿虚线折线路径运动、彼此及与器壁碰撞。
// 原图无文字标注；黑点为分子，虚线为运动路径，折点在器壁处反弹。
// ---------------------------------------------------------------------------
#let fig-9-3() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((12, 7), (92, 50), stroke: fig-stroke)

  // 分子（黑点）。
  for p in ((22, 43), (39, 40), (57, 44), (76, 41), (20, 27), (35, 30),
            (50, 25), (63, 31), (80, 30), (26, 15), (42, 13), (58, 16), (73, 12)) {
    circle(p, radius: 1.25, fill: fig-ink, stroke: none)
  }

  // 虚线折线路径（含器壁反弹点）；箭头表示运动方向。
  line((13, 47), (22, 43), (30, 39), stroke: dashy, mark: (end: ">"))
  line((39, 40), (47, 36), (55, 38), stroke: dashy, mark: (end: ">"))
  line((76, 41), (85, 45), (91, 43), stroke: dashy, mark: (end: ">"))
  line((20, 27), (28, 22), (35, 30), stroke: dashy, mark: (end: ">"))
  line((57, 44), (52, 37), (50, 25), stroke: dashy, mark: (end: ">"))
  line((63, 31), (72, 25), (80, 30), stroke: dashy, mark: (end: ">"))
  line((26, 15), (33, 9), (42, 13), stroke: dashy, mark: (end: ">"))
  line((58, 16), (66, 10), (73, 12), stroke: dashy, mark: (end: ">"))
  line((42, 13), (40, 8), (35, 9), stroke: dashy, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 9-4 (p.164) 两个面积不同的活塞：左活塞面积为右侧四倍，承载四倍书本。
// 原图只画书脊数字（1–5 与 1），无其它文字；书本与气体区域为图示。
// ---------------------------------------------------------------------------
#let fig-9-4() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 共用底座（带竖直排线阴影）。
  rect((8, 6), (88, 18), fill: white, stroke: fig-stroke)
  for x in range(10, 88, step: 4) {
    line((x, 6), (x, 10), stroke: fig-thin-stroke)
  }

  // 左：大活塞。
  rect((17, 18), (39, 27), fill: shade, stroke: fig-stroke)
  line((28, 27), (28, 32), stroke: fig-stroke)
  line((15, 32), (41, 32), stroke: fig-stroke)
  for (i) in range(4) {
    let y = 32.6 + i * 2.1
    rect((19, y), (37, y + 1.7), fill: white, stroke: fig-thin-stroke)
    content((28, y + 0.85), text(size: 5.5pt)[#(str(i + 1))])
  }

  // 右：小活塞（面积约左者四分之一，仅一本）。
  rect((57, 18), (65, 27), fill: shade, stroke: fig-stroke)
  line((61, 27), (61, 32), stroke: fig-stroke)
  line((53, 32), (69, 32), stroke: fig-stroke)
  rect((55, 32.6), (67, 34.3), fill: white, stroke: fig-thin-stroke)
  content((61, 33.4), text(size: 5.5pt)[1])
})

// ---------------------------------------------------------------------------
// Fig. 9-5 (p.164) U 形水银管：右侧球形容器 V₀，阀门开启，两侧水银面等高。
// 图中标注：V₀、mercury、valve open。
// ---------------------------------------------------------------------------
#let fig-9-5() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // U 形玻璃管外轮廓（两条平行 U 线）。
  let left = (24, 12)
  let right = (52, 12)
  let mid = 38
  line((22, 52), (22, 26), (24, 18), (30, 13), (38, 11), (46, 13), (52, 18), (54, 26), (54, 40), stroke: fig-stroke)
  line((26, 52), (26, 27), (28, 20), (32, 16), (38, 14), (44, 16), (48, 20), (50, 27), (50, 40), stroke: fig-thin-stroke)

  // 水银：两侧等高液面（y=33），底部连通。
  line((24, 33), (24, 22), (29, 16), (38, 14), (47, 16), (52, 22), (52, 33), stroke: 3pt + rgb("#555555"))

  // 右侧球形容器 V₀（胶囊形），与右管口相接。
  line((52, 31), (60, 31), (60, 43), (52, 43), stroke: fig-stroke)
  line((60, 31), (62, 33), stroke: fig-stroke)
  line((60, 43), (62, 41), stroke: fig-stroke)
  rect((62, 33), (84, 41), stroke: fig-stroke)
  content((72, 37), text(size: fig-font-size)[$V_0$])

  // 阀门（开启）。
  line((84, 37), (90, 37), stroke: fig-stroke)
  line((90, 37), (90, 43), stroke: fig-stroke)
  circle((90, 44), radius: 1.4, stroke: fig-stroke)
  content((94, 40), text(size: fig-font-size)[valve open])

  content((70, 27), text(size: fig-font-size)[mercury])
})

// ---------------------------------------------------------------------------
// Fig. 9-6 (p.164) 同装置，阀门关闭、左管水银柱升高，标 extra height。
// 图中标注：V₀、mercury、valve shut、extra height。
// ---------------------------------------------------------------------------
#let fig-9-6() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((22, 52), (22, 26), (24, 18), (30, 13), (38, 11), (46, 13), (52, 18), (54, 26), (54, 40), stroke: fig-stroke)
  line((26, 52), (26, 27), (28, 20), (32, 16), (38, 14), (44, 16), (48, 20), (50, 27), (50, 40), stroke: fig-thin-stroke)

  // 左侧液面升到 y=45，右侧被压到 y=30。
  line((24, 45), (24, 22), (29, 16), (38, 14), (47, 16), (52, 22), (52, 30), stroke: 3pt + rgb("#555555"))

  line((52, 31), (60, 31), (60, 43), (52, 43), stroke: fig-stroke)
  line((60, 31), (62, 33), stroke: fig-stroke)
  line((60, 43), (62, 41), stroke: fig-stroke)
  rect((62, 33), (84, 41), stroke: fig-stroke)
  content((72, 37), text(size: fig-font-size)[$V_0$])

  // 阀门（关闭）。
  line((84, 37), (90, 37), stroke: fig-stroke)
  line((90, 37), (90, 42), stroke: fig-stroke)
  circle((90, 43), radius: 1.4, stroke: fig-stroke)
  content((94, 40), text(size: fig-font-size)[valve shut])

  // 左侧 extra height 括号（原液面 y=33 → 新液面 y=45）。
  line((18, 33), (18, 45), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((18, 33), (22, 33), stroke: fig-thin-stroke)
  line((18, 45), (22, 45), stroke: fig-thin-stroke)
  content((17, 39), rot(90deg, text(size: fig-font-size)[extra height]))

  content((70, 27), text(size: fig-font-size)[mercury])
})

// ---------------------------------------------------------------------------
// Fig. 9-7 (p.165) 附加压强 vs 单位体积分子数：直线过原点，
// 数据点 (0,0)、(0.6,20)、(1.4,40)、(2.2,60)、(2.9,80)（空心圆）。
// 纵轴 Pressure (cm of mercury)：0/20/40/60/80；横轴 0–3.0 ×10²⁵。
// ---------------------------------------------------------------------------
#let fig-9-7() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 54), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (92, 8), stroke: fig-stroke, mark: (end: ">"))

  for v in (0, 20, 40, 60, 80) {
    let yy = 8 + v * 0.55
    line((15.2, yy), (16, yy), stroke: fig-thin-stroke)
    content((12.5, yy), text(size: fig-font-size)[#v])
  }
  for (t, lbl) in ((0, [0]), (1, [1.0]), (2, [2.0]), (3, [3.0])) {
    let xx = 16 + t * 24
    line((xx, 8), (xx, 9.4), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#lbl])
  }
  content((90, 11), text(size: fig-font-size)[$times 10^25$])
  content((5, 31), rot(90deg, text(size: fig-font-size)[Pressure (cm of mercury)]))
  content((53, 1.5), text(size: fig-font-size)[Number of molecules per m³])

  let pts = ((16, 8), (30, 19), (50, 30), (66, 41), (86, 52))
  line(..pts, stroke: fig-stroke)
  for p in pts {
    circle(p, radius: 1.1, fill: white, stroke: fig-stroke)
  }
})

// ---------------------------------------------------------------------------
// Fig. 9-8 (p.166) 活塞圆筒上叠书：筒壁刻度 0–100，气体柱高随载荷变化。
// 原图刻度数字 0/10/…/100 为真文字；书本仅画轮廓与书脊。
// ---------------------------------------------------------------------------
#let fig-9-8() = fig-canvas(100, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 底座。
  line((50, 6), (80, 6), stroke: fig-stroke)
  line((65, 6), (65, 14), stroke: fig-stroke)
  line((56, 14), (74, 14), stroke: fig-stroke)

  // 圆筒（量筒形），气体柱用浅灰表示。
  rect((56, 14), (74, 48), fill: white, stroke: fig-stroke)
  rect((56.5, 15), (73.5, 36), fill: shade, stroke: none)

  // 左侧刻度 0–100（每 10 一格，数字为真文字）。
  for v in range(0, 101, step: 10) {
    let yy = 15 + v * 0.32
    line((54.5, yy), (56, yy), stroke: fig-thin-stroke)
    if calc.rem(v, 20) == 0 {
      content((51, yy), text(size: 6pt)[#v])
    }
  }

  // 活塞杆与载物台。
  line((65, 48), (65, 58), stroke: fig-stroke)
  line((54, 58), (76, 58), stroke: fig-stroke)

  // 书本五册。
  for (i) in range(5) {
    let y = 58.6 + i * 1.35
    rect((58, y), (72, y + 1.05), fill: white, stroke: fig-thin-stroke)
  }
})

// ---------------------------------------------------------------------------
// Fig. 9-9 (p.167) Boyle 定律曲线：方格纸上 N/V 随压载书本数 0–5 略升的直线。
// 纵轴 N/V（无刻度数字），横轴 Mass pressing down (number of books)：0–5。
// ---------------------------------------------------------------------------
#let fig-9-9() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 方格纸。
  for i in range(0, 7) {
    let x = 16 + i * 12
    line((x, 10), (x, 52), stroke: fig-thin-stroke)
  }
  for j in range(0, 7) {
    let y = 10 + j * 7
    line((16, y), (88, y), stroke: fig-thin-stroke)
  }

  for t in range(0, 6) {
    let xx = 16 + t * 12
    content((xx, 7), text(size: fig-font-size)[#t])
  }
  content((52, 3), text(size: fig-font-size)[Mass pressing down \ (number of books)])
  content((10, 31), rot(90deg, text(size: fig-font-size)[N/V]))

  // 直线：书本数 0 时 N/V 不为零（大气压），随载荷近似线性上升。
  line((16, 30), (88, 45), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 9-10 (p.168，顶部通栏) 三条温标：基本气体温标、开氏温标、摄氏温标，
// 下方 physical scale 与十个物质相变点方框。刻度数字、方框文字均为真文字。
// ---------------------------------------------------------------------------
#let fig-9-10() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 基本气体温标 0–5.00 ×10⁻²⁴（x 12→86）。
  line((12, 44), (87, 44), stroke: fig-stroke)
  for t in (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0) {
    let x = 12 + t * 14.8
    line((x, 44), (x, 45.6), stroke: fig-thin-stroke)
    let lbl = if t == 0 { "0" } else if t == 5 { "5.00" } else { if calc.rem(t, 1) == 0 { str(t) + ".00" } else { str(t) + "0" } }
    content((x, 47.5), text(size: 6pt)[#lbl])
  }
  content((95, 47.5), text(size: 6pt)[$times 10^(-24)$])
  content((95, 43), text(size: 6pt)[$"cm. mercury" / "molec./m"^3$])

  // 开氏温标 0–450 °K。
  line((12, 34), (87, 34), stroke: fig-stroke)
  for (t, lbl) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400]), (450, [450])) {
    let x = 12 + t / 473 * 74
    line((x, 34), (x, 35.4), stroke: fig-thin-stroke)
    content((x, 30.6), text(size: 6pt)[#lbl])
  }
  content((90, 34), text(size: 6pt)[°K])

  // 摄氏温标 −273–200 °C。
  line((12, 24), (87, 24), stroke: fig-stroke)
  for (t, lbl) in ((-273, [−273]), (-200, [−200]), (-100, [−100]), (0, [0]), (100, [100]), (200, [200])) {
    let x = 12 + (t + 273) / 473 * 74
    line((x, 24), (x, 25.4), stroke: fig-thin-stroke)
    content((x, 20.6), text(size: 6pt)[#lbl])
  }
  content((90, 24), text(size: 6pt)[°C])
  content((94, 18), text(size: 6pt)[physical \ scale])

  // 十个相变点方框（文字照原书逐字）。
  let boxes = (
    [Helium \ boils], [Oxygen \ melts], [Oxygen \ boils],
    [Dry Ice \ vaporizes, \ Ammonia melts], [Ammonia \ boils], [Ice \ melts],
    [Potassium \ melts], [Water \ boils], [Lithium \ melts],
  )
  for (i, lbl) in boxes.enumerate() {
    let x = 12 + i * 8.35
    line((x + 4.2, 23), (x + 4.2, 14), stroke: fig-thin-stroke)
    rect((x, 9), (x + 8.4, 14.2), stroke: fig-thin-stroke)
    content((x + 4.2, 11.6), text(size: 5pt)[#lbl])
  }
})

// ---------------------------------------------------------------------------
// Fig. 9-11 (p.170) 分子速度测量装置：oven、三道狭缝、revolving cylinder。
// 虚线为分子束路径；图中英文标注为真文字。来源：O. Oldenberg。
// ---------------------------------------------------------------------------
#let fig-9-11() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 烘箱。
  rect((8, 12), (20, 24), stroke: fig-stroke)
  content((14, 18), text(size: fig-font-size)[oven])

  // 三道狭缝（竖线，中间开口）。
  for (x, lbl) in ((34, [1st slit]), (50, [2nd slit]), (64, [3rd slit])) {
    line((x, 10), (x, 19), stroke: fig-stroke)
    line((x, 23), (x, 33), stroke: fig-stroke)
    content((x, 35), text(size: 6.5pt)[#lbl])
  }

  // 分子束虚线路径：从烘箱经三缝进入旋转圆筒。
  line((20, 21), (34, 21), (50, 25), (64, 21), (74, 21), stroke: dashy)
  line((20, 19), (34, 19), (50, 22), (64, 19), (74, 19), stroke: dashy)
  line((20, 23), (34, 23), (50, 28), (64, 23), (74, 23), stroke: dashy)

  // 旋转圆筒（椭圆轮廓）与落点。
  circle((82, 21), radius: (15, 11), stroke: fig-stroke)
  line((67, 21), (97, 21), stroke: fig-thin-stroke)
  circle((89, 21), radius: 1.1, fill: fig-ink, stroke: none)
  content((82, 34), text(size: fig-font-size)[revolving cylinder])
})

// ---------------------------------------------------------------------------
// Fig. 9-14a (p.173) 布朗运动演示装置：钟罩内悬镜、光源、相机、真空泵。
// 三联图中 (a) 为线条装置图（(b)(c) 为光斑径迹照片，见位图版）。
// 图中标注：light source、mirror、camera、to vacuum pump（真文字）。
// ---------------------------------------------------------------------------
#let fig-9-14a() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 钟罩：圆柱身 + 半球顶。
  line((22, 10), (22, 30), stroke: fig-stroke)
  line((46, 10), (46, 30), stroke: fig-stroke)
  arc((34, 30), radius: 12, start: 0deg, stop: 180deg, stroke: fig-stroke)
  circle((34, 10), radius: (12, 3.4), stroke: fig-stroke)
  rect((18, 6), (50, 9), stroke: fig-stroke)

  // 悬镜（钟罩中央，略微倾斜）。
  line((32, 27), (36, 25.5), stroke: fig-stroke)
  content((28, 22), text(size: fig-font-size)[mirror])

  // 光源（右上）与相机（右下）。
  rect((78, 30), (90, 36), stroke: fig-stroke)
  content((84, 38), text(size: fig-font-size)[light source])
  rect((76, 16), (88, 24), stroke: fig-stroke)
  circle((76, 20), radius: 1.6, stroke: fig-stroke)
  content((82, 13), text(size: fig-font-size)[camera])

  // 入射与反射光路。
  line((78, 33), (34, 26), stroke: fig-stroke)
  line((34, 26), (76, 20), stroke: fig-stroke)

  // 真空泵（左下）。
  line((18, 8), (10, 8), stroke: fig-stroke)
  circle((8, 8), radius: 1.4, stroke: fig-stroke)
  content((13, 3), text(size: fig-font-size)[to vacuum pump])
})

// ---------------------------------------------------------------------------
// Fig. 9-16 (p.176, For Problem 14) 水银气压计：封闭竖管内水银柱与下方水银皿。
// 图中标注：empty (no air)、h = ?、mercury（真文字）。原图有外框。
// ---------------------------------------------------------------------------
#let fig-9-16() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((8, 4), (92, 46), stroke: fig-thin-stroke)

  // 水银皿。
  rect((30, 7), (52, 14), fill: rgb("#555555"), stroke: fig-stroke)
  content((68, 11), text(size: fig-font-size)[mercury])
  line((58, 12), (52, 12), stroke: fig-thin-stroke, mark: (end: ">"))

  // 倒置封闭管：两壁 + 顶部圆帽，管内水银柱。
  line((39, 12), (39, 40), stroke: fig-stroke)
  line((43, 12), (43, 40), stroke: fig-stroke)
  arc((41, 40), radius: 2, start: 0deg, stop: 180deg, stroke: fig-stroke)
  rect((39.4, 12), (42.6, 33), fill: rgb("#555555"), stroke: none)

  // 管顶真空标注。
  content((29, 38), text(size: fig-font-size)[empty \ (no air)])
  line((36, 38), (39, 38), stroke: fig-thin-stroke, mark: (end: ">"))

  // 高度 h = ?。
  line((52, 14), (52, 33), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content((56, 23), text(size: fig-font-size)[$h = ?$])
})

// ---------------------------------------------------------------------------
// Fig. 9-17 (p.177, For Problem 29) 钟形曲线：纵轴 Number of trials，
// 横轴 Start 与 Net distance in one direction moved in a given time；原点 0。
// ---------------------------------------------------------------------------
#let fig-9-17() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 10), (16, 42), stroke: fig-stroke, mark: (end: ">"))
  line((16, 10), (94, 10), stroke: fig-stroke, mark: (end: ">"))
  content((12, 10), text(size: fig-font-size)[0])
  content((6, 26), rot(90deg, text(size: fig-font-size)[Number of trials]))

  // 钟形曲线（左右近似对称，中心在 Start 处）。
  line(
    (18, 10.8), (24, 11.3), (30, 12.6), (36, 16), (42, 24), (46, 31),
    (49, 35.5), (52, 37), (55, 35.5), (58, 31), (62, 24), (68, 16),
    (74, 12.6), (80, 11.3), (86, 10.8), (92, 10.5),
    stroke: fig-stroke,
  )

  // Start 标记（与横轴标题错层，避免重叠）。
  line((52, 10), (52, 11.6), stroke: fig-stroke)
  content((52, 7), text(size: fig-font-size)[Start])
  content((52, 1), text(size: fig-font-size)[Net distance in one direction \ moved in a given time])
})
