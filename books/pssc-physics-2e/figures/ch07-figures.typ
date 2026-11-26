// Ch.7 (Mass and the Elements) 的 CeTZ 线条图。
// 三张图均依扫描页拓扑重绘；图中文字/字母一律为真文字（非位图）。
// 图来源：CeTZ 重绘，原书印刷页与各图 // FIG 注释见 ch07.typ。
// p.106 Fig 7-1b（埃及木制天平线描）、p.117 Fig 7-7（滤片分光示意）、
// p.118 Fig 7-8（LP 唱片分光示意）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---------- Fig. 7-1b  Egyptian wooden balance with bronze weights (扫描 p.106) ----------
// 半色调照片式图像：从扫描页裁剪的灰度位图（figures/fig7-1b.png），图内无文字标注。
#let fig-7-1b() = image("/books/pssc-physics-2e/figures/fig7-1b.png", width: 80%)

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
  // M2 实测：扫描柱高比 红:黄:蓝 = 36:178:36，纵轴高 150（黄柱高过纵轴）；按此比例重设
  line((20, 8), (20, 21.5), stroke: fig-stroke)
  rect((26, 8), (30, 11.2), fill: none, stroke: fig-stroke)
  rect((38, 8), (42, 24), fill: none, stroke: fig-stroke)
  rect((50, 8), (54, 11.2), fill: none, stroke: fig-stroke)
  content((28, 5.3), text(size: fig-font-size)[Red])
  content((40, 5.3), text(size: fig-font-size)[Yellow])
  content((52, 5.3), text(size: fig-font-size)[Blue])

  // 右下柱状图：红最高，黄中等，蓝最低
  line((64, 8), (102, 8), stroke: fig-stroke)
  // M2 实测：扫描柱高比 红:黄:蓝 = 178:84:19，纵轴高 150
  line((64, 8), (64, 21.5), stroke: fig-stroke)
  rect((70, 8), (74, 24), fill: none, stroke: fig-stroke)
  rect((82, 8), (86, 15.6), fill: none, stroke: fig-stroke)
  rect((94, 8), (98, 9.7), fill: none, stroke: fig-stroke)
  content((72, 5.3), text(size: fig-font-size)[Red])
  content((84, 5.3), text(size: fig-font-size)[Yellow])
  content((96, 5.3), text(size: fig-font-size)[Blue])
})

// ---------- Fig. 7-8  Using an LP record as a crude spectroscope (扫描 p.118) ----------
// 左侧灯泡与开狭缝的竖直屏；中间转盘上的 LP 唱片；唱片反射出的扇形光束射入右侧人眼。
// 图中无文字标注。
#let fig-7-8() = fig-canvas(76, 41, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let hair = (paint: fig-ink, thickness: fig-thin-stroke)
  let dd = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dash-dotted")
  let bg = fig-ink.lighten(94%)
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = (x / 10, 41 - y / 10)
  let ell(cx, cy, rx, ry, fill: none, stroke: fig-stroke) = {
    let k = 0.5523
    bezier(P(cx - rx, cy), P(cx + rx, cy), P(cx - rx, cy - ry * k), P(cx + rx, cy - ry * k), stroke: stroke, fill: fill)
    bezier(P(cx + rx, cy), P(cx - rx, cy), P(cx + rx, cy + ry * k), P(cx - rx, cy + ry * k), stroke: stroke, fill: fill)
  }

  rect((0, 0), (76, 41), fill: bg, stroke: none)

  // 左：灯箱与灯泡（灯箱被屏遮住一部分）
  line(P(42, 104), P(78, 104), P(78, 218), P(42, 218), close: true, fill: white, stroke: fig-stroke)
  line(P(78, 104), P(95, 98), P(95, 222), P(78, 218), close: true, fill: white, stroke: fig-stroke)
  circle(P(80, 90), radius: 0.7, fill: white, stroke: fig-stroke)
  line(P(76, 99), P(84, 96), stroke: hair)

  // 开狭缝的竖直屏（透视四边形）
  line(P(95, 65), P(228, 52), P(228, 170), P(95, 262), close: true, fill: white, stroke: fig-stroke)
  line(P(155, 138), P(183, 134), stroke: 1.6pt)
  line(P(183, 134), P(262, 184), stroke: dd)

  // 转盘（顶面 + 左右两侧面）
  line(P(142, 205), P(225, 168), P(372, 190), P(292, 245), close: true, fill: white, stroke: fig-stroke)
  line(P(142, 205), P(292, 245), P(292, 297), P(142, 258), close: true, fill: white, stroke: fig-stroke)
  line(P(292, 245), P(372, 190), P(372, 240), P(292, 297), close: true, fill: bg, stroke: fig-stroke)

  // LP 唱片（椭圆 + 中心标签）
  ell(262, 195, 85, 30, fill: white)
  ell(262, 187, 17, 7)
  circle(P(262, 187), radius: 0.2, fill: fig-ink, stroke: none)

  // 反射光束：四条点划线箭头射向人眼
  for y in (176, 187, 198, 209) {
    line(P(318, 196), P(548, y), stroke: dd, mark: (end: ">", fill: fig-ink))
  }

  // 右：人头侧影（朝左）与上身
  line(P(702, 105), P(640, 105), P(600, 133), P(586, 152), P(580, 172), P(570, 196), P(566, 206), P(574, 213),
       P(570, 226), P(580, 238), P(592, 262), stroke: fig-stroke)
  line(P(702, 105), P(716, 150), P(712, 235), stroke: fig-stroke)
  ell(640, 215, 8, 12, stroke: hair)
  circle(P(584, 186), radius: 0.35, fill: fig-ink, stroke: none)
  line(P(592, 262), P(612, 300), P(596, 345), P(588, 370), stroke: fig-stroke)
  line(P(712, 235), P(704, 290), P(660, 330), P(622, 358), stroke: fig-stroke)
  for p in ((640, 105), (660, 112), (680, 108)) {
    line(P(..p), P(p.at(0) - 8, p.at(1) + 22), stroke: hair)
  }
})
