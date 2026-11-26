// Ch.20 (Motion at the Earth's Surface) CeTZ 线条图 —— 扫描页 p.336–p.356。
// 装置／坐标／示意／矢量图一律 CeTZ 矢量重绘；照片、频闪、版画另存 fig20-*.png（灰度）。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号（中性灰 shade、标黄 box 除外）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let vlab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let tick(x, y, body) = cetz.draw.content((x, y), text(size: fig-font-size)[#body])
// 看不清的标注：黄底 + 源码 // TODO，不凭常识补。
#let ybox(body) = box(fill: rgb("#ffe58f"), inset: 2pt)[#text(size: fig-font-size)[#body]]
// cetz.draw.arc 首参是弧上一点；此封装按圆心 + 起止角画弧（radius 可为数或 (rx,ry)）。
#let arc-c(center, radius, start, stop, stroke: fig-thin-stroke, mark: none) = {
  let (rx, ry) = if type(radius) == array { radius } else { (radius, radius) }
  let x = center.at(0) + rx * calc.cos(start)
  let y = center.at(1) + ry * calc.sin(start)
  if mark == none {
    cetz.draw.arc((x, y), radius: radius, start: start, stop: stop, stroke: stroke)
  } else {
    cetz.draw.arc((x, y), radius: radius, start: start, stop: stop, stroke: stroke, mark: mark)
  }
}

// 均匀分布在以 (cx,cy) 为心、半径 r 的圆上、指向圆心的箭头。
#let inward(cx, cy, r, len, n: 12, start: 90deg) = {
  for i in range(0, n) {
    let a = start + i * 360deg / n
    let dx = calc.cos(a); let dy = calc.sin(a)
    cetz.draw.line((cx + r * dx, cy + r * dy), (cx + (r - len) * dx, cy + (r - len) * dy),
      stroke: fig-stroke, mark: (end: ">"))
  }
}

// ---------------------------------------------------------------------------
// Fig. 20-1 (p.336) 地球引力场：地表内圈、3×10^6 m 中圈、6×10^6 m 外圈向心箭头。
// ---------------------------------------------------------------------------
#let fig-20-1() = fig-canvas(64, 55, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（640×580 px，1 单位 = 10 px）；地心 (33, 26.8)。
  let cx = 33; let cy = 26.8
  circle((cx, cy), radius: 14.2, stroke: fig-stroke, fill: shade)
  // stipple 点，示意地球
  for i in range(0, 9) {
    for j in range(0, 9) {
      let px = cx - 12.8 + i * 3.2; let py = cy - 12.8 + j * 3.2
      if (px - cx) * (px - cx) + (py - cy) * (py - cy) < 12.4 * 12.4 {
        circle((px, py), radius: 0.3, stroke: none, fill: fig-ink)
      }
    }
  }
  let ring(r0, r1, angs, sc: 1) = {
    for a in angs {
      let dx = calc.cos(a * 1deg); let dy = calc.sin(a * 1deg)
      line((cx + r0 * dx, cy + r0 * dy), (cx + r1 * dx, cy + r1 * dy),
        stroke: fig-stroke, mark: (end: ">", scale: sc))
    }
  }
  // 内圈（地面处，画在地球内）：8 支，尾在地表、箭头指向圆心
  ring(14.0, 8.7, range(0, 8).map(k => k * 45))
  // 中圈（3×10^6 m）：8 支，相对内圈错开 22.5°
  ring(22.0, 18.5, range(0, 8).map(k => 22.5 + k * 45), sc: 0.6)
  // 外圈（6×10^6 m）：8 支位置中缺正下方（扫描中该处被图框截去）
  ring(29.5, 26.5, (0, 45, 90, 135, 180, 225, 315), sc: 0.5)
  circle((cx - 25.2, cy - 0.3 + 5.4), radius: 0.35, stroke: none, fill: fig-ink)
  content((cx, cy + 0.3), text(size: fig-font-size, weight: "bold")[the \ earth])
})

// ---------------------------------------------------------------------------
// Fig. 20-3 (p.338) 速度-时间图：0–30 m/sec、0–3 sec，斜直线，阴影三角形底 t 高 gt。
// ---------------------------------------------------------------------------
#let fig-20-3() = fig-canvas(70, 66, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  import cetz.decorations: brace
  // 坐标取自扫描 200 dpi 裁图（700×660 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (660 - y) / 10)
  // 网格：竖线每 0.5 s，横线每 5 m/sec；外框
  rect(P(115, 25), P(655, 565), stroke: fig-stroke, fill: none)
  for k in range(1, 6) {
    let gx = 115 + k * 90
    line(P(gx, 25), P(gx, 565), stroke: fig-thin-stroke)
  }
  for k in range(1, 6) {
    let gy = 565 - k * 90
    line(P(115, gy), P(655, gy), stroke: fig-thin-stroke)
  }
  // 刻度数字
  for (v, gy) in ((0, 565), (10, 385), (20, 205), (30, 25)) {
    content(P(92, gy), text(size: fig-font-size)[#v])
  }
  for (k, gx) in ((0, 115), (1, 296), (2, 477), (3, 655)) {
    content(P(gx, 590), text(size: fig-font-size)[#k])
  }
  content(P(60, 300), angle: 90deg, text(size: fig-font-size, weight: "bold")[Velocity (m/sec)])
  content(P(395, 632), text(size: fig-font-size)[#text(weight: "bold")[Time] (seconds)])
  // 阴影三角形（t ≈ 2.27 s，gt ≈ 22 m/sec）与斜线 v = gt
  line(P(115, 565), P(526, 565), P(526, 165), close: true, fill: shade, stroke: none)
  line(P(115, 565), P(655, 40), stroke: 1.6pt)
  line(P(526, 165), P(526, 565), stroke: 1.6pt)
  line(P(115, 565), P(526, 565), stroke: 1.6pt)
  // 大括号：t（底边下方，尖朝上）、gt（右侧，尖朝右）
  brace(P(130, 548), P(520, 548), amplitude: 1.2, stroke: fig-stroke)
  content(P(340, 507), text(size: fig-font-size)[t])
  brace(P(548, 165), P(548, 562), amplitude: 1.2, stroke: fig-stroke)
  content(P(590, 345), text(size: fig-font-size)[gt])
})

// ---------------------------------------------------------------------------
// Fig. 20-5 (p.340) 抛物线轨迹：x/y 轴刻度 +1.0/+0.5/−0.5/−1.0，t=0.38 s 虚线投影。
// ---------------------------------------------------------------------------
#let fig-20-5() = fig-canvas(64, 80, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（640×800 px，1 单位 = 10 px，y 向上）。原点 (210, 370)，约 300 px / 单位。
  let P(x, y) = (x / 10, (800 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  line(P(210, 30), P(210, 790), stroke: fig-stroke)
  line(P(40, 370), P(590, 370), stroke: fig-stroke)
  for (v, py) in (([+1.0], 70), ([+0.5], 222), ([−0.5], 522), ([−1.0], 677)) {
    line(P(200, py), P(220, py), stroke: fig-thin-stroke)
    t((160, py), v)
  }
  for (v, px) in (([−0.5], 55), ([+0.5], 360), ([+1.0], 510)) {
    line(P(px, 360), P(px, 380), stroke: fig-thin-stroke)
    t((px, 328), v)
  }
  content(P(247, 120), angle: 90deg, text(size: fig-font-size)[y—axis →])
  t((520, 392), [x—axis →])
  // 轨迹：y = −(g/2v0²)x²，经过 (0.75, −0.7)
  line(..range(0, 27).map(i => { let xx = i * 0.04; P(210 + xx * 300, 370 + 1.244 * xx * xx * 300) }), stroke: 1.4pt)
  line(P(437, 370), P(437, 580), stroke: dashy)
  line(P(210, 580), P(437, 580), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 20-6 (p.341) 不同 v0 的多条抛物线：v0 = 10/5/2/1 m/sec。
// ---------------------------------------------------------------------------
#let fig-20-6() = fig-canvas(141, 93, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（1410×930 px，1 单位 = 10 px，y 向上）。原点 (255, 245)，约 300 px / 单位。
  let P(x, y) = (x / 10, (930 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  line(P(255, 40), P(255, 880), stroke: fig-stroke)
  line(P(70, 245), P(1330, 245), stroke: fig-stroke)
  for (v, py) in (([+0.5], 97), ([−0.5], 400), ([−1.0], 552), ([1.5], 704), ([2.0], 857)) {
    line(P(247, py), P(263, py), stroke: fig-thin-stroke)
    t((205, py), v)
  }
  for (v, px) in (([−0.5], 105), ([+0.5], 405), ([+1.0], 555), ([+1.5], 708), ([+2.0], 858), ([+2.5], 1010), ([+3.0], 1160), ([+3.5], 1310)) {
    line(P(px, 237), P(px, 253), stroke: fig-thin-stroke)
    t((if px == 105 { 100 } else { px }, 210), v)
  }
  line(P(290, 120), P(290, 45), stroke: fig-stroke, mark: (end: ">"))
  content(P(290, 150), angle: 90deg, text(size: fig-font-size)[y—axis])
  t((1195, 275), [x—axis])
  line(P(1255, 277), P(1325, 277), stroke: fig-stroke, mark: (end: ">"))
  // 四条轨迹（起点各略不同，取自扫描）
  let curve(..pts) = catmull(..pts.pos().map(q => P(..q)), tension: 0.5, stroke: 1.4pt)
  curve((372, 252), (550, 268), (700, 290), (850, 318), (1000, 345), (1200, 385), (1320, 425))
  curve((305, 250), (450, 285), (600, 345), (780, 445), (900, 520), (1000, 590), (1100, 665), (1190, 750), (1270, 838))
  curve((275, 248), (330, 285), (400, 350), (450, 415), (520, 520), (570, 620), (620, 750), (652, 845))
  curve((255, 248), (300, 285), (345, 380), (385, 500), (415, 600), (437, 720), (455, 845))
  t((932, 372), [$v_0 = 10 "m/sec"$])
  t((858, 574), [$v_0 = 5 "m/sec"$])
  t((703, 870), [$v_0 = 2 "m/sec"$])
  t((474, 872), [$v_0 = 1 "m/sec"$])
})

// ---------------------------------------------------------------------------
// Fig. 20-7 (p.341) 速度矢量变化：v、v′、Δv = (F/m)Δt（力垂直于路径）。
// ---------------------------------------------------------------------------
#let fig-20-7() = fig-canvas(75, 22, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（750×220 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (220 - y) / 10)
  line(P(30, 150), P(483, 148), stroke: fig-stroke, mark: (end: ">"))
  line(P(30, 150), P(483, 176), stroke: fig-stroke, mark: (end: ">"))
  line(P(480, 150), P(480, 174), stroke: fig-stroke, mark: (end: ">"))
  content(P(235, 118), text(size: fig-font-size)[$arrow(bold(v))$])
  content(P(238, 197), text(size: fig-font-size)[$arrow(bold(v))'$])
  content(P(565, 160), text(size: fig-font-size)[$Delta arrow(bold(v)) = (arrow(bold(F))) / m Delta t$])
})

// ---------------------------------------------------------------------------
// Fig. 20-8 (p.342) 圆周运动四幅 (a)(b)(c)(d)。
// ---------------------------------------------------------------------------
#let fig-20-8() = fig-canvas(64, 135, width: 48%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（以 (250,190) 为原点，640×1350 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (1350 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  let thin = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let big = 1.4pt
  let curved(a, c, b) = bezier(P(..a), P(..b), P(..c), stroke: fig-thin-stroke, mark: (end: ">"))

  // (a)
  circle(P(268, 235), radius: 17.1, stroke: big)
  line(P(268, 235), P(414, 157), stroke: fig-stroke, mark: (end: ">"))
  line(P(268, 235), P(384, 118), stroke: thin)
  line(P(414, 157), P(386, 120), stroke: fig-stroke, mark: (end: ">"))
  circle(P(418, 152), radius: 0.7, stroke: none, fill: fig-ink)
  curved((340, 62), (312, 56), (282, 48))
  t((348, 222), [$arrow(bold(R))$])
  t((303, 162), [$arrow(bold(R))'$])
  t((436, 124), [$arrow(bold(v)) Delta t$])
  t((127, 42), [(a)])

  // (b)
  circle(P(411, 602), radius: 14.6, stroke: fig-stroke)
  line(P(411, 602), P(344, 477), stroke: fig-stroke, mark: (end: ">"))
  line(P(411, 602), P(310, 500), stroke: thin)
  line(P(344, 477), P(311, 498), stroke: fig-stroke, mark: (end: ">"))
  curved((258, 530), (248, 555), (250, 588))
  t((410, 527), [$arrow(bold(v))$])
  t((352, 568), [$arrow(bold(v))'$])
  t((312, 460), [$a Delta t$])
  t((500, 422), [(b)])

  // (c)
  circle(P(200, 838), radius: 9.4, stroke: fig-stroke)
  line(P(200, 838), P(122, 880), stroke: fig-stroke, mark: (end: ">"))
  line(P(200, 838), P(140, 902), stroke: thin)
  line(P(124, 884), P(131, 898), stroke: fig-stroke, mark: (end: ">"))
  curved((150, 945), (180, 957), (206, 953))
  t((155, 833), [$arrow(bold(a))$])
  t((187, 886), [$arrow(bold(a))'$])
  t((105, 705), [(c)])

  // (d)
  circle(P(365, 1150), radius: 17.2, stroke: big)
  circle(P(365, 1150), radius: 0.25, stroke: none, fill: fig-ink)
  line(P(514, 1065), P(433, 1108), stroke: fig-stroke, mark: (end: ">"))
  line(P(497, 1028), P(425, 1088), stroke: thin)
  circle(P(514, 1065), radius: 0.7, stroke: none, fill: fig-ink)
  curved((432, 972), (405, 962), (364, 960))
  t((432, 1042), [$arrow(bold(a))'$])
  t((480, 1102), [$arrow(bold(a))$])
  t((477, 948), [(d)])
})

// ---------------------------------------------------------------------------
// Fig. 20-13 (p.347) 弹簧力-形变曲线：compression / stretch，两端虚线切线。
// ---------------------------------------------------------------------------
#let fig-20-13() = fig-canvas(63, 42, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（630×420 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (420 - y) / 10)
  line(P(40, 217), P(600, 217), stroke: fig-thin-stroke)
  line(P(283, 45), P(283, 390), stroke: fig-thin-stroke)
  content(P(262, 100), angle: 90deg, text(size: fig-font-size)[force])
  content(P(130, 240), text(size: fig-font-size)[compression])
  content(P(532, 240), text(size: fig-font-size)[stretch])
  // 实线：两端偏离直线（压缩端急剧上翘，拉伸端趋平）；虚线：直线部分的延长
  catmull(P(72, 75), P(88, 115), P(112, 148), P(145, 163), stroke: 1.4pt)
  line(P(140, 160), P(500, 292), stroke: 1.4pt)
  catmull(P(497, 291), P(530, 297), P(565, 299), P(600, 298), stroke: 1.4pt)
  line(P(40, 128), P(145, 163), stroke: dashy)
  line(P(497, 291), P(605, 335), stroke: dashy)
})

// ---------------------------------------------------------------------------
// Fig. 20-14 (p.347) 弹簧振子 ↔ 转盘投影对照图。
// ---------------------------------------------------------------------------
#let fig-20-14() = fig-canvas(140, 71, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（1400×710 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (710 - y) / 10)
  let heavy = (paint: fig-ink, dash: "dashed", thickness: 1.2pt)
  // 转盘：外圈、纹路圈、中心标签圈、中心孔
  let c = P(705, 295)
  circle(c, radius: 19.3, stroke: 1.3pt)
  for r in (18, 16.5, 14.5, 12.5, 10.5, 8.5) { circle(c, radius: r, stroke: fig-thin-stroke) }
  circle(c, radius: 7.2, stroke: fig-stroke)
  circle(c, radius: 0.7, stroke: fig-stroke)
  // 盘缘质点（右）与其圆弧轨迹（实线，箭头向下）
  circle(P(873, 300), radius: 1.5, stroke: fig-stroke, fill: shade)
  arc-c(c, 19.0, 4deg, -55deg, stroke: 1.2pt, mark: (end: ">"))
  circle(P(783, 448), radius: 1.5, stroke: dashy, fill: none)
  // 左侧重虚线轨迹弧（箭头向上）与两处虚线质点位置
  arc-c(c, 19.0, 210deg, 125deg, stroke: heavy, mark: (end: ">"))
  circle(P(620, 150), radius: 1.5, stroke: dashy, fill: none)
  circle(P(575, 408), radius: 1.5, stroke: dashy, fill: none)
  // 投影虚线
  line(P(570, 425), P(570, 580), stroke: dashy)
  line(P(878, 330), P(878, 604), stroke: dashy)
  // 弹簧：左侧疏、右侧密；两端墙
  let y = 568
  let zig(x0, x1, n, amp) = {
    let pts = ()
    for i in range(0, n + 1) {
      let xx = x0 + (x1 - x0) * i / n
      pts = pts + (P(xx, y + if calc.odd(i) { amp } else { -amp }),)
    }
    line(P(x0, y), ..pts, P(x1, y), stroke: fig-stroke)
  }
  zig(128, 870, 36, 17)
  zig(890, 1280, 52, 13)
  line(P(125, 545), P(125, 592), stroke: fig-stroke)
  line(P(1285, 545), P(1285, 592), stroke: fig-stroke)
  for k in range(0, 5) {
    line(P(125, 548 + k * 10), P(105, 568 + k * 10), stroke: fig-thin-stroke)
    line(P(1285, 548 + k * 10), P(1305, 568 + k * 10), stroke: fig-thin-stroke)
  }
  circle(P(875, 566), radius: 1.5, stroke: fig-stroke, fill: shade)
  circle(P(572, 568), radius: 1.7, stroke: dashy, fill: none)
  circle(P(625, 568), radius: 1.7, stroke: dashy, fill: none)
  circle(P(790, 568), radius: 1.7, stroke: dashy, fill: none)
  // 位移箭头：左侧回钩箭头，右侧向左箭头
  line(P(570, 590), P(570, 603), P(630, 608), stroke: fig-stroke, mark: (end: ">"))
  line(P(540, 592), P(540, 603), P(570, 603), stroke: fig-stroke)
  line(P(878, 600), P(782, 598), stroke: fig-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 20-15 (p.348) 圆周运动水平分量：圆、x/y 轴、位置矢量 R、水平分量 x、质点 m。
// ---------------------------------------------------------------------------
#let fig-20-15() = fig-canvas(75, 66, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（750×660 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (660 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  line(P(345, 15), P(345, 640), stroke: fig-thin-stroke)
  line(P(120, 368), P(700, 368), stroke: fig-thin-stroke)
  circle(P(345, 368), radius: 19, stroke: fig-stroke)
  line(P(345, 368), P(500, 271), stroke: fig-stroke, mark: (end: ">"))
  line(P(345, 368), P(500, 368), stroke: fig-stroke, mark: (end: ">"))
  line(P(502, 368), P(502, 274), stroke: dashy)
  circle(P(502, 268), radius: 0.7, stroke: none, fill: fig-ink)
  line(P(502, 268), P(480, 241), stroke: fig-stroke, mark: (end: ">"))
  content(P(325, 100), angle: 90deg, text(size: fig-font-size)[y—axis])
  t((630, 392), [x—axis])
  t((395, 300), [$arrow(bold(R))$])
  t((415, 393), [$arrow(bold(x))$])
  t((527, 257), [$m$])
})

// ---------------------------------------------------------------------------
// Fig. 20-16 (p.348) 两个相似直角三角形：R⃗ 与 x⃗；F⃗ 与 F⃗_x。
// ---------------------------------------------------------------------------
#let fig-20-16() = fig-canvas(75, 30, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（750×330 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (300 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  // 左三角形：R 与 x
  line(P(143, 158), P(295, 62), stroke: fig-stroke, mark: (end: ">"))
  line(P(143, 158), P(295, 158), stroke: fig-stroke, mark: (end: ">"))
  line(P(295, 158), P(295, 62), stroke: dashy)
  arc-c(P(143, 158), 4.0, 0deg, 32deg)
  t((203, 95), [$arrow(bold(R))$])
  t((213, 182), [$arrow(bold(x))$])
  // 右三角形：F_x 与 F（方向与 R、x 相反）
  line(P(557, 160), P(438, 160), stroke: fig-stroke, mark: (end: ">"))
  line(P(557, 160), P(440, 236), stroke: fig-stroke, mark: (end: ">"))
  line(P(438, 160), P(438, 236), stroke: dashy)
  arc-c(P(557, 160), 4.0, 180deg, 213deg)
  t((497, 135), [$arrow(bold(F))_x$])
  t((600, 218), [$arrow(bold(F)) = - (m 4 pi^2) / T^2 arrow(bold(R))$])
})

// ---------------------------------------------------------------------------
// Fig. 20-17 (p.349) 圆、x/y 轴、圆周点 P、x 轴点 N、R⃗ 与 x⃗。
// ---------------------------------------------------------------------------
#let fig-20-17() = fig-canvas(64, 60, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（以 (250,460) 为原点，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (600 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  line(P(310, 60), P(310, 590), stroke: fig-thin-stroke)
  line(P(55, 348), P(600, 348), stroke: fig-thin-stroke)
  circle(P(310, 348), radius: 23, stroke: fig-stroke)
  // R、x、PN
  line(P(310, 348), P(443, 170), stroke: fig-stroke, mark: (end: ">"))
  line(P(310, 348), P(438, 348), stroke: (paint: fig-ink, thickness: fig-stroke, dash: "dashed"), mark: (end: ">"))
  line(P(445, 168), P(445, 348), stroke: fig-stroke)
  circle(P(445, 348), radius: 0.7, stroke: none, fill: fig-ink)
  // N 处直角标记
  line(P(445, 326), P(470, 326), P(470, 348), stroke: fig-thin-stroke)
  // P 处沿圆周的切向小箭头
  line(P(445, 168), P(410, 146), stroke: fig-stroke, mark: (end: ">"))
  t((292, 85), [y])
  t((458, 150), [P])
  t((368, 235), [$arrow(bold(R))$])
  t((381, 377), [$arrow(bold(x))$])
  t((449, 378), [N])
  t((585, 365), [x])
})

// ---------------------------------------------------------------------------
// Fig. 20-18 (p.349) 单摆：vertical 虚线、绳长 l、摆球 m、equilibrium position 弧。
// ---------------------------------------------------------------------------
#let fig-20-18() = fig-canvas(64, 61, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（以 (250,1350) 为原点，640×610 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (610 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  line(P(318, 108), P(318, 505), stroke: dashy)
  line(P(318, 108), P(448, 485), stroke: 1.4pt)
  circle(P(448, 485), radius: 0.8, stroke: none, fill: fig-ink)
  // 平衡位置附近摆球轨迹弧（以悬点为心，半径 = 摆长）
  arc-c(P(318, 108), 39.7, 256deg, 302deg, stroke: dashy)
  content(P(292, 285), angle: 90deg, text(size: fig-font-size)[vertical])
  t((405, 285), [$l$])
  t((457, 505), [m])
  t((165, 537), [equilibrium])
  t((152, 570), [position])
  bezier(P(225, 553), P(305, 512), P(255, 565), stroke: fig-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 20-19 (p.350) 单摆小位移：s⃗ 实际位移、d⃗ 水平分量、vertical、equilibrium。
// ---------------------------------------------------------------------------
#let fig-20-19() = fig-canvas(64, 58, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（以 (250,180) 为原点，640×580 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (580 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  line(P(320, 45), P(320, 440), stroke: dashy)
  line(P(320, 45), P(458, 415), stroke: 1.4pt)
  circle(P(458, 415), radius: 0.7, stroke: none, fill: fig-ink)
  arc-c(P(320, 45), 39.5, 256deg, 304deg, stroke: dashy)
  // 水平分量 d 与沿弧的位移 s
  line(P(322, 415), P(452, 415), stroke: fig-stroke, mark: (end: ">"))
  line(P(320, 440), P(452, 418), stroke: fig-stroke, mark: (end: ">"))
  content(P(292, 240), angle: 90deg, text(size: fig-font-size)[vertical])
  t((405, 210), [$l$])
  t((468, 440), [m])
  t((395, 395), [$arrow(bold(d))$])
  t((343, 428), [$arrow(bold(s))$])
  t((170, 480), [equilibrium])
  t((150, 512), [position])
  bezier(P(235, 492), P(318, 446), P(285, 505), stroke: fig-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 20-20 (p.350) 两相似直角三角形：重力分解与绳长—水平位移三角形。
// ---------------------------------------------------------------------------
#let fig-20-20() = fig-canvas(64, 60, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 200 dpi 裁图（以 (250,1040) 为原点，640×600 px，1 单位 = 10 px，y 向上）。
  let P(x, y) = (x / 10, (600 - y) / 10)
  let t(p, body) = content(P(..p), text(size: fig-font-size)[#body])
  // 左三角形：mg 分解为沿绳（虚线）与垂直于绳（F_s）
  line(P(218, 78), P(218, 400), stroke: 1.4pt, mark: (end: ">"))
  line(P(218, 78), P(108, 122), stroke: 1.4pt, mark: (end: ">"))
  line(P(105, 122), P(218, 402), stroke: dashy)
  line(P(116, 150), P(140, 140), P(132, 112), stroke: fig-thin-stroke)
  line(P(188, 322), P(212, 318), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  t((170, 68), [$arrow(bold(F))_s$])
  t((248, 228), [$m arrow(bold(g))$])
  // 右三角形：绳长 l、水平位移 d、vertical
  line(P(382, 75), P(382, 490), stroke: dashy)
  line(P(382, 75), P(555, 490), stroke: 1.4pt)
  line(P(382, 490), P(555, 490), stroke: 1.4pt)
  line(P(382, 462), P(410, 462), P(410, 490), stroke: fig-thin-stroke)
  line(P(386, 162), P(412, 160), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  content(P(365, 285), angle: 90deg, text(size: fig-font-size)[vertical])
  t((497, 282), [$l$])
  t((467, 513), [d])
})

// ---------------------------------------------------------------------------
// Fig. 20-22 (p.353) 北极傅科摆：地球、摆动平面虚线、自转箭头。
// ---------------------------------------------------------------------------
// 扫描为带陆地轮廓的雕版地球仪插画，改为灰度位图裁剪（fig20-22.png，源 p.353）。
#let fig-20-22() = image("/books/pssc-physics-2e/figures/fig20-22.png", width: 45%)

// ---------------------------------------------------------------------------
// Fig. 20-23 (p.355, For Problem 33) 冰块 puck 与四根弹簧、销 A/B、位移 d。
// ---------------------------------------------------------------------------
#let fig-20-23() = fig-canvas(142, 39.5, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自扫描 p.355（200 dpi，1 单位 = 10 px）：x 自裁图左缘；y 为自外框上缘向下的像素（外框高 395 px，
  // 旧稿误按 330 px 且内容竖向比例失真：墙 61–348、puck 148–245、弹簧中线 195、销 127–265）。
  let P(x, y) = (x / 10, (395 - y) / 10)
  rect(P(18, 3), P(1405, 392), stroke: fig-stroke, fill: none)
  // 两面墙（"/" 向影线）
  for (wx, dir) in ((235, -1), (1190, 1)) {
    line(P(wx, 61), P(wx, 348), stroke: fig-stroke)
    for yy in range(75, 350, step: 18) {
      line(P(wx, yy), P(wx + dir * 45, yy - dir * 25), stroke: fig-thin-stroke)
    }
  }
  // 滑轨（puck 下方的水平线）
  line(P(235, 245), P(1190, 245), stroke: 1.4pt)
  // 四根弹簧：左右各两根，销 A、B 位于两根之间
  let zig(x0, x1, x2, x3) = {
    let n = 16
    let pts = ((x0, 195), (x1, 195))
    for i in range(0, n + 1) {
      let xx = x1 + (x2 - x1) * i / n
      pts.push((xx, if calc.odd(i) { 223 } else { 167 }))
    }
    pts.push((x2, 195)); pts.push((x3, 195))
    line(..pts.map(q => P(..q)), stroke: fig-stroke)
  }
  zig(235, 265, 420, 445)
  zig(445, 470, 625, 650)
  zig(770, 795, 950, 972)
  zig(972, 1000, 1155, 1190)
  // 小 puck
  rect(P(650, 148), P(770, 245), stroke: fig-stroke, fill: white)
  // 销 A、B
  for px in (442, 972) {
    line(P(px, 131), P(px, 265), stroke: fig-stroke)
    line(P(px - 9, 131), P(px + 9, 131), stroke: 1.4pt)
  }
  content(P(443, 113), text(size: fig-font-size, weight: "bold")[A])
  content(P(975, 113), text(size: fig-font-size, weight: "bold")[B])
})

// ---------------------------------------------------------------------------
// Fig. 20-24 (p.356, For Problem 36) 旋转平台、观察者 J、桌旁 H′/I′、参考线。
// ---------------------------------------------------------------------------
// 扫描为带人物的透视线条插画，改为灰度位图裁剪（fig20-24.png，源 p.356）。
#let fig-20-24() = image("/books/pssc-physics-2e/figures/fig20-24.png", width: 85%)
