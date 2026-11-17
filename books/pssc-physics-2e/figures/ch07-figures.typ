// Ch.7 (Mass and the Elements) 的 CeTZ 线条图。
// 三张图均依扫描页拓扑重绘；图中文字/字母一律为真文字（非位图）。
// 图来源：CeTZ 重绘，原书印刷页与各图 // FIG 注释见 ch07.typ。
// p.106 Fig 7-1b（埃及木制天平线描）、p.117 Fig 7-7（滤片分光示意）、
// p.118 Fig 7-8（LP 唱片分光示意）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---------- Fig. 7-1b  Egyptian wooden balance with bronze weights (扫描 p.106) ----------
// 横梁（略倾斜）、中央立柱与三角底座、两秤盘及三根悬绳；下方为青铜砝码：
// 左下一枚卧兽形大砝码，其右一碗形砝码、数枚小兽形与零散小砝码。图内无文字标注。
#let fig-7-1b() = fig-canvas(100, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let shade = fig-ink.lighten(86%)

  // 椭圆辅助（两条三次贝塞尔半弧闭合）
  let ell(cx, cy, rx, ry, fill: none) = {
    let k = 0.5523
    bezier((cx - rx, cy), (cx + rx, cy), (cx - rx, cy + ry * k), (cx + rx, cy + ry * k), stroke: hair, fill: fill)
    bezier((cx + rx, cy), (cx - rx, cy), (cx + rx, cy - ry * k), (cx - rx, cy - ry * k), stroke: hair, fill: fill)
  }
  let blob(x, y, r) = circle((x, y), radius: r, fill: shade, stroke: hair)

  // 外框
  rect((1.5, 2), (98.5, 70), stroke: hair)

  // 横梁（微倾，浅灰填充）
  line((12, 53), (88, 50), (88, 48.8), (12, 51.8), close: true, fill: shade, stroke: fig-stroke)
  circle((12, 52.4), radius: 0.8, fill: fig-ink, stroke: none)
  circle((88, 49.4), radius: 0.8, fill: fig-ink, stroke: none)

  // 中央立柱与三角底座
  line((50, 50.5), (50, 22), stroke: fig-stroke)
  line((43, 16), (57, 16), (50, 27), close: true, fill: shade, stroke: fig-stroke)
  // 立柱顶端指针
  line((50, 51), (50, 61), stroke: fig-stroke)
  rect((49, 60), (51, 63), fill: none, stroke: fig-stroke)

  // 左秤盘与三根悬绳
  line((13.5, 52), (14.5, 25), stroke: hair)
  line((13.5, 52), (20, 26), stroke: hair)
  line((13.5, 52), (26, 25), stroke: hair)
  ell(20, 23.5, 7.5, 2.2, fill: shade)

  // 右秤盘（篮状）与三根悬绳
  line((86.5, 49), (74, 23), stroke: hair)
  line((86.5, 49), (81, 24), stroke: hair)
  line((86.5, 49), (88, 23), stroke: hair)
  ell(81, 21, 8.5, 3.2, fill: shade)
  line((74, 20.5), (88, 20.5), stroke: hair)

  // 砝码：左下卧兽（身体 + 头 + 四足）
  ell(17, 8, 8.5, 3.2, fill: shade)
  circle((8, 10), radius: 2.0, fill: shade, stroke: hair)
  line((8.8, 8.5), (10, 6), stroke: hair)
  line((13, 5.5), (13, 3), stroke: hair)
  line((18, 5.2), (18, 3), stroke: hair)
  line((22, 6), (22.5, 3.5), stroke: hair)
  // 碗形砝码
  ell(34, 7.5, 4, 1.4, fill: shade)
  // 小兽形砝码
  ell(47, 8, 3, 1.3, fill: shade)
  circle((43.5, 8.8), radius: 1.1, fill: shade, stroke: hair)
  ell(58, 8.5, 3.2, 1.4, fill: shade)
  circle((54.5, 9.2), radius: 1.1, fill: shade, stroke: hair)
  ell(69, 9, 3.5, 1.5, fill: shade)
  circle((65.2, 9.8), radius: 1.2, fill: shade, stroke: hair)
  // 零散小砝码
  for p in ((36, 4, 1.0), (41, 4, 1.2), (46, 3.5, 0.9), (51, 4, 1.1), (56, 3.5, 0.9),
            (61, 4, 1.2), (66, 3.5, 1.0), (71, 4, 1.3), (76, 4, 0.9), (81, 4, 1.1),
            (86, 4, 1.0), (91, 4.5, 1.2), (44, 2, 0.8), (52, 2, 0.9), (60, 2, 0.8),
            (68, 2, 0.9), (76, 2, 0.8), (84, 2, 0.9)) {
    blob(p.at(0), p.at(1), p.at(2))
  }
})

// ---------- Fig. 7-7  Basic idea of spectroscopy (扫描 p.117) ----------
// 左煤气灯火焰、上方 NEON 灯牌；左右两人各持 RYB 三色滤片屏观察光源；
// 白弧箭头指向下方两组亮度柱状图。左图（钠焰）黄柱最高、红蓝很低；
// 右图（霓虹）红柱最高、黄柱中等、蓝柱最低。所有文字均为真文字。
#let fig-7-7() = fig-canvas(120, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dash = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let arrow-stroke = (paint: fig-ink.lighten(62%), thickness: 2.2pt)
  let bg = fig-ink.lighten(94%)

  rect((0, 0), (120, 78), fill: bg, stroke: none)

  // 左：煤气灯与火焰
  rect((9, 57.5), (15, 60), fill: bg, stroke: fig-stroke)
  line((11, 60), (11, 65), stroke: fig-stroke)
  line((13, 60), (13, 65), stroke: fig-stroke)
  bezier((12, 65), (12, 71.5), (10.6, 67.5), (13.4, 69.5), stroke: fig-stroke, fill: none)
  bezier((12, 65), (12, 71.5), (13.4, 67.5), (10.6, 69.5), stroke: fig-stroke, fill: none)
  line((12.5, 66), (24, 67), stroke: hair)
  // 火焰 -> 左滤片屏的视线（虚线）
  line((13, 64), (40, 49), stroke: dash)

  // 上：NEON 灯牌（带厚度的招牌框）
  rect((54, 67), (82, 75), fill: white, stroke: fig-stroke)
  line((54, 67), (57, 69), stroke: hair)
  line((82, 67), (85, 69), stroke: hair)
  line((57, 75), (85, 75), stroke: hair)
  line((85, 69), (85, 75), stroke: hair)
  content((68, 70.6), text(size: fig-font-size * 1.7)[NEON])
  // 霓虹灯 -> 右滤片屏的视线（虚线）
  line((83, 67), (101, 49), stroke: dash)

  // 左人：头、持屏的手、身体
  circle((49, 43), radius: 5.4, fill: bg, stroke: fig-stroke)
  // 面部侧影（朝右看滤片）
  line((53.5, 44.5), (55, 43.6), stroke: hair)
  circle((51.5, 44.5), radius: 0.5, fill: fig-ink, stroke: none)
  for a in (150deg, 175deg, 200deg, 225deg) {
    line((49 + 5.4 * calc.cos(a), 43 + 5.4 * calc.sin(a)),
         (49 + 6.4 * calc.cos(a), 43 + 6.4 * calc.sin(a)), stroke: hair)
  }
  line((47, 38), (44, 27), stroke: fig-stroke)
  line((52, 38), (56, 27), stroke: fig-stroke)
  line((44, 27), (56, 27), stroke: fig-stroke)
  // 滤片屏（RYB + 三条狭缝）
  rect((34, 45), (44, 51), fill: white, stroke: fig-stroke)
  content((39, 46.3), text(size: fig-font-size)[RYB])
  rect((35.2, 49), (37, 50.4), stroke: hair)
  rect((38.5, 49), (40.3, 50.4), stroke: hair)
  rect((41.8, 49), (43.6, 50.4), stroke: hair)
  line((46, 34), (40, 45), stroke: fig-stroke)   // 手臂

  // 右人：镜像
  circle((99, 43), radius: 5.4, fill: bg, stroke: fig-stroke)
  line((94.5, 44.5), (93, 43.6), stroke: hair)
  circle((97, 44.5), radius: 0.5, fill: fig-ink, stroke: none)
  for a in (-30deg, -5deg, 20deg, 45deg) {
    line((99 + 5.4 * calc.cos(a), 43 + 5.4 * calc.sin(a)),
         (99 + 6.4 * calc.cos(a), 43 + 6.4 * calc.sin(a)), stroke: hair)
  }
  line((97, 38), (94, 27), stroke: fig-stroke)
  line((102, 38), (106, 27), stroke: fig-stroke)
  line((94, 27), (106, 27), stroke: fig-stroke)
  rect((95, 45), (105, 51), fill: white, stroke: fig-stroke)
  content((100, 46.3), text(size: fig-font-size)[RYB])
  rect((96.2, 49), (98, 50.4), stroke: hair)
  rect((99.5, 49), (101.3, 50.4), stroke: hair)
  rect((102.8, 49), (104.6, 50.4), stroke: hair)
  line((102, 34), (104, 45), stroke: fig-stroke)

  // 指向柱状图的弧形箭头
  bezier((44, 36), (27, 17), (33, 30), (24, 26), stroke: arrow-stroke)
  bezier((104, 36), (87, 17), (93, 30), (84, 26), stroke: arrow-stroke)
  line((28.5, 20), (27, 17), stroke: arrow-stroke, mark: (end: ">"))
  line((88.5, 20), (87, 17), stroke: arrow-stroke, mark: (end: ">"))

  // 左下柱状图：黄最高，红蓝很低
  line((20, 8), (58, 8), stroke: fig-stroke)
  line((20, 8), (20, 25), stroke: fig-stroke)
  rect((26, 8), (30, 10.5), fill: none, stroke: fig-stroke)
  rect((38, 8), (42, 22), fill: none, stroke: fig-stroke)
  rect((50, 8), (54, 10.5), fill: none, stroke: fig-stroke)
  content((28, 5.3), text(size: fig-font-size)[Red])
  content((40, 5.3), text(size: fig-font-size)[Yellow])
  content((52, 5.3), text(size: fig-font-size)[Blue])

  // 右下柱状图：红最高，黄中等，蓝最低
  line((64, 8), (102, 8), stroke: fig-stroke)
  line((64, 8), (64, 25), stroke: fig-stroke)
  rect((70, 8), (74, 22), fill: none, stroke: fig-stroke)
  rect((82, 8), (86, 14.5), fill: none, stroke: fig-stroke)
  rect((94, 8), (98, 10), fill: none, stroke: fig-stroke)
  content((72, 5.3), text(size: fig-font-size)[Red])
  content((84, 5.3), text(size: fig-font-size)[Yellow])
  content((96, 5.3), text(size: fig-font-size)[Blue])
})

// ---------- Fig. 7-8  Using an LP record as a crude spectroscope (扫描 p.118) ----------
// 左侧灯泡与开狭缝的竖直屏；中间转盘上的 LP 唱片；唱片反射出的扇形光束射入右侧人眼。
// 图中无文字标注。
#let fig-7-8() = fig-canvas(110, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dash = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let bg = fig-ink.lighten(94%)

  rect((0, 0), (110, 60), fill: bg, stroke: none)

  // 左：灯座与灯泡
  rect((7, 13), (14, 31), fill: white, stroke: fig-stroke)
  rect((8.5, 31), (12.5, 33), fill: white, stroke: fig-stroke)
  circle((10.5, 35), radius: 2, fill: none, stroke: fig-stroke)
  line((9.3, 35), (11.7, 35), stroke: hair)
  line((10.5, 33.8), (10.5, 36.2), stroke: hair)

  // 开狭缝的竖直屏（透视平行四边形）
  line((17, 12), (28, 55), (35, 55), (24, 12), close: true, fill: white, stroke: fig-stroke)
  line((25, 33), (30, 34.4), stroke: 1.4pt)
  line((30, 34.4), (45, 25), stroke: dash)   // 入射光：灯->狭缝->唱片

  // 转盘（正面 + 顶面）
  rect((40, 6), (80, 16), fill: white, stroke: fig-stroke)
  line((40, 16), (48, 24), (88, 24), (80, 16), close: true, fill: white, stroke: fig-stroke)
  line((80, 6), (88, 14), (88, 24), (80, 16), close: true, fill: bg, stroke: fig-stroke)

  // LP 唱片（椭圆 + 中心标签 + 主轴）
  let cx = 64
  let cy = 21
  let k = 0.5523
  bezier((cx - 17, cy), (cx + 17, cy), (cx - 17, cy + 6 * k), (cx + 17, cy + 6 * k), fill: none, stroke: fig-stroke)
  bezier((cx + 17, cy), (cx - 17, cy), (cx + 17, cy - 6 * k), (cx - 17, cy - 6 * k), fill: none, stroke: fig-stroke)
  bezier((cx - 4, cy), (cx + 4, cy), (cx - 4, cy + 1.5 * k), (cx + 4, cy + 1.5 * k), fill: none, stroke: hair)
  bezier((cx + 4, cy), (cx - 4, cy), (cx + 4, cy - 1.5 * k), (cx - 4, cy - 1.5 * k), fill: none, stroke: hair)
  circle((cx, cy), radius: 0.5, fill: fig-ink, stroke: none)

  // 扇形反射光束射向人眼
  for dy in (0, 1.6, 3.2, 4.8, 6.4, 8) {
    line((80, 20), (98, 20 + dy), stroke: hair, mark: (end: ">"))
  }

  // 右：人眼侧脸轮廓（朝左）
  line((98, 41), (95, 38), (94, 34), (95.5, 30), (94, 27), (97, 26), stroke: fig-stroke)
  line((97, 26), (99, 23), (105, 22), stroke: fig-stroke)
  circle((96, 33.5), radius: 0.7, fill: fig-ink, stroke: none)
  circle((101, 30), radius: 1.8, fill: none, stroke: hair)
  // 头发（短斜线）
  for p in ((98, 43), (101, 43.5), (104, 43), (106, 41.5), (107.5, 39.5)) {
    line(p, (p.at(0) - 1, p.at(1) - 1.6), stroke: hair)
  }
  line((99, 23), (101, 14), (108, 12), stroke: fig-stroke)
})
