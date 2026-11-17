// Ch.12 (Reflection and Images) CeTZ 线条图 —— 扫描页 p.200–p.218。
// 线条图／光路／反射示意图一律矢量重绘；照片另存 fig12-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

#import "@preview/cetz:0.4.2" as cetz
#let rot = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 抛物线镜：顶点 (xv,yc)，开口向左，高度 h，焦距 f（k=1/(4f)）。
#let parabola(xv, yc, h, f, n: 24) = {
  let pts = ()
  for i in range(0, n + 1) {
    let yy = yc - h / 2 + i * h / n
    let xx = xv - (yy - yc) * (yy - yc) / (4 * f)
    pts = pts + ((xx, yy),)
  }
  pts
}

// 镜背短斜线（阴影线）：沿直线 (x0,y0)->(x1,y1) 均布。
#let hatch(x0, y0, x1, y1, n: 9, len: 2.2) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// ---------------------------------------------------------------------------
// Fig. 12-2 (p.201) 扩展光源成影截面图：光源、障碍物、屏、a b c d。
// ---------------------------------------------------------------------------
#let fig-12-2() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  circle((20, 30), radius: 11, stroke: fig-stroke, fill: white)
  circle((56, 30), radius: 7, stroke: fig-stroke, fill: white)
  circle((58.5, 30), radius: 5.6, stroke: none, fill: shade)

  line((76, 46), (93, 50), (93, 10), (76, 14), close: true, stroke: fig-stroke)

  // 本影／半影边界的四条光线
  line((20, 41), (56, 36), (93, 34), stroke: fig-thin-stroke)
  line((20, 19), (56, 24), (93, 26), stroke: fig-thin-stroke)
  line((20, 41), (56, 23), (93, 16), stroke: fig-thin-stroke)
  line((20, 19), (56, 37), (93, 44), stroke: fig-thin-stroke)

  // 半影点画（屏上本影两侧）
  for xi in (79, 83, 87, 91) {
    for yi in (18, 21, 24) {
      circle((xi, yi), radius: 0.35, stroke: none, fill: fig-ink)
    }
    for yi in (36, 39, 42) {
      circle((xi, yi), radius: 0.35, stroke: none, fill: fig-ink)
    }
  }

  lab((11, 47), [Light source])
  lab((50, 16), [obstacle])
  lab((83, 55), [screen])
  lab((72, 45), [$a$])
  lab((72, 8), [$b$])
  lab((94, 37), [$c$])
  lab((94, 25), [$d$])
})

// ---------------------------------------------------------------------------
// Fig. 12-5 (p.202) 单眼判断距离实验（两人以铁丝相触的素描线条图）。
// ---------------------------------------------------------------------------
#let fig-12-5() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 左人：头、身、腿、伸出的手臂
  circle((23, 44), radius: 6, stroke: fig-stroke, fill: white)
  line((27, 47), (29, 45), (26, 41), stroke: fig-thin-stroke)
  line((21, 38), (19, 20), stroke: fig-stroke)
  line((19, 20), (15, 7), stroke: fig-stroke)
  line((19, 20), (26, 9), stroke: fig-stroke)
  line((21, 35), (31, 29), (44, 27), stroke: fig-stroke)
  line((19, 34), (27, 26), (40, 25), stroke: fig-thin-stroke)

  // 右人：头（手遮一眼）、身、伸出的手臂
  circle((77, 44), radius: 6, stroke: fig-stroke, fill: white)
  line((73, 47), (70, 44), (73, 40), stroke: fig-thin-stroke)
  line((79, 38), (81, 20), stroke: fig-stroke)
  line((81, 20), (76, 7), stroke: fig-stroke)
  line((81, 20), (89, 11), stroke: fig-stroke)
  line((79, 35), (69, 29), (56, 27), stroke: fig-stroke)
  line((81, 34), (73, 26), (60, 25), stroke: fig-thin-stroke)
  line((73, 46), (69, 42), (72, 39), stroke: fig-stroke)

  // 两根相接的铁丝
  line((44, 27), (49, 26), (54, 26), stroke: fig-stroke)
  line((56, 27), (51, 26), stroke: fig-thin-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 12-6 (p.203) 双目视觉：两眼视线会聚于铁丝端点（素描线条图）。
// ---------------------------------------------------------------------------
#let fig-12-6() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 头部侧面
  circle((72, 34), radius: 15, stroke: fig-stroke, fill: white)
  line((58, 30), (54, 26), (58, 23), stroke: fig-stroke)
  circle((60, 40), radius: 1.6, stroke: fig-stroke, fill: white)
  circle((61, 35), radius: 1.6, stroke: fig-stroke, fill: white)
  line((66, 26), (72, 25), (78, 26), stroke: fig-thin-stroke)
  line((62, 19), (68, 16), (76, 16), stroke: fig-stroke)

  // 手握铁丝
  line((22, 12), (22, 34), stroke: fig-stroke)
  line((17, 14), (27, 14), (28, 22), (16, 22), close: true, stroke: fig-thin-stroke)
  line((19, 18), (25, 18), stroke: fig-thin-stroke)

  // 两条会聚视线（铁丝端 -> 两眼）
  line((22, 34), (60, 40), stroke: fig-stroke, mark: (end: ">"))
  line((22, 34), (61, 35), stroke: fig-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 12-9 (p.205) 平面镜成像：箭 HT 与虚像 H'T'，实线光线＋虚线延长线。
// ---------------------------------------------------------------------------
#let fig-12-9() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((50, 6), (50, 56), stroke: fig-stroke)
  hatch(50, 7, 50, 55, n: 16, len: 1.6)

  // 物箭 HT（右）与虚像 H'T'（左，虚线）
  line((80, 14), (80, 32), stroke: fig-stroke, mark: (end: ">"))
  line((20, 14), (20, 32), stroke: dashy, mark: (end: ">"))

  // 眼（右上）
  circle((91, 49), radius: 3.2, stroke: fig-stroke, fill: white)
  circle((91, 49), radius: 1.1, stroke: none, fill: fig-ink)

  // 来自 H 的两条光线 -> 镜 -> 眼；反向虚线延长交于 H'
  line((80, 32), (50, 42), (91, 49), stroke: fig-stroke)
  line((80, 32), (50, 36), (91, 49), stroke: fig-stroke)
  line((50, 42), (20, 32), stroke: dashy)
  line((50, 36), (20, 32), stroke: dashy)

  // 来自 T 的两条淡光线
  line((80, 14), (50, 26), (91, 49), stroke: fig-thin-stroke)
  line((80, 14), (50, 20), (91, 49), stroke: fig-thin-stroke)
  line((50, 26), (20, 14), stroke: dashy)
  line((50, 20), (20, 14), stroke: dashy)

  lab((55, 55), [Mirror])
  lab((82, 33), [$H$])
  lab((82, 11), [$T$])
  lab((14, 34), [$H'$])
  lab((14, 11), [$T'$])
})

// ---------------------------------------------------------------------------
// Fig. 12-10 (p.205) 平面镜单条光线几何：H、H'、L、M，角 i、r、1、2。
// ---------------------------------------------------------------------------
#let fig-12-10() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((50, 8), (50, 54), stroke: fig-stroke)
  hatch(50, 9, 50, 53, n: 18, len: 1.5)

  line((10, 10), (50, 38), (90, 10), close: true, fill: shade, stroke: none)

  line((90, 10), (50, 38), stroke: fig-stroke, mark: (end: ">"))
  line((50, 38), (96, 56), stroke: fig-stroke, mark: (end: ">"))
  line((50, 38), (92, 38), stroke: fig-thin-stroke)
  line((50, 38), (10, 10), stroke: dashy)
  line((50, 8), (50, 12), stroke: fig-thin-stroke)

  arc((50, 38), radius: 9, start: -35deg, stop: 0deg, stroke: fig-thin-stroke)
  arc((50, 38), radius: 11, start: 0deg, stop: 21deg, stroke: fig-thin-stroke)

  lab((46, 40), [$L$])
  lab((46, 6), [$M$])
  lab((92, 6), [$H$])
  lab((5, 6), [$H'$])
  lab((64, 33), [$i$])
  lab((64, 44), [$r$])
  lab((82, 13), [1])
  lab((16, 13), [2])
})

// ---------------------------------------------------------------------------
// Fig. 12-13 (p.207) 两面直角镜的两次反射成像。
// ---------------------------------------------------------------------------
#let fig-12-13() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((26, 50), (68, 12), stroke: fig-stroke)
  hatch(27, 49, 67, 13, n: 12, len: 2)
  line((30, 16), (70, 48), stroke: fig-stroke)
  hatch(31, 17, 69, 47, n: 12, len: 2)

  // 蜡烛
  line((78, 34), (78, 44), stroke: fig-stroke)
  line((76, 34), (80, 34), stroke: fig-stroke)
  bezier((78, 44), (78, 50), (76, 46), (80, 46), stroke: fig-stroke, fill: none)

  // 眼
  circle((90, 33), radius: 3.5, stroke: fig-stroke, fill: white)
  circle((90, 33), radius: 1.2, stroke: none, fill: fig-ink)

  // 两次反射的折线光路
  line((78, 38), (52, 26), stroke: dashy)
  line((52, 26), (56, 30), (90, 33), stroke: dashy)

  lab((80, 52), [candle])
})

// ---------------------------------------------------------------------------
// Fig. 12-16 (p.208) 曲面镜把平行光会聚于焦点 F。
// ---------------------------------------------------------------------------
#let fig-12-16() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(88, 30, 48, 20)
  line(..m, stroke: fig-stroke)

  for yy in (10, 15, 20, 25, 30, 35, 40, 45, 50) {
    let xx = 88 - (yy - 30) * (yy - 30) / 80
    line((10, yy), (xx, yy), stroke: fig-thin-stroke, mark: (end: ">"))
    line((xx, yy), (52, 30), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  lab((48, 26), [$F$])
})

// ---------------------------------------------------------------------------
// Fig. 12-17 (p.209) 探照灯：黑射线平行反射，白射线散开，灰色小球面镜折回。
// ---------------------------------------------------------------------------
#let fig-12-17() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(90, 35, 58, 22)
  line(..m, stroke: fig-stroke)

  // 发散锥 AFB 边界
  line((56, 35), (62, 2), stroke: fig-thin-stroke)
  line((56, 35), (62, 68), stroke: fig-thin-stroke)

  // 黑射线：自 F 射向镜面后平行射出
  for yy in (12, 22, 35, 48, 58) {
    let xx = 90 - (yy - 35) * (yy - 35) / 88
    line((56, 35), (xx, yy), stroke: fig-stroke, mark: (end: ">"))
    line((xx, yy), (8, yy), stroke: fig-stroke, mark: (end: ">"))
  }

  // 白射线：在锥内散开
  for yy in (18, 28, 42, 52) {
    line((56, 35), (8, yy), stroke: fig-thin-stroke, mark: (end: ">"))
  }

  // 小球面镜（深灰），球心在 F
  arc((56, 35), radius: 6, start: 100deg, stop: 260deg, stroke: fig-stroke, fill: shade)

  lab((58, 68), [$A$])
  lab((58, 1), [$B$])
  lab((58, 31), [$F$])
})

// ---------------------------------------------------------------------------
// Fig. 12-18 (p.210) 星光与镜轴成 α 角入射，反射线聚于 I 附近。
// ---------------------------------------------------------------------------
#let fig-12-18() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(92, 26, 36, 26)
  line(..m, stroke: fig-stroke)

  line((10, 26), (90, 26), stroke: dashy)

  for y0 in (42, 38, 34) {
    let y1 = y0 - 0.18 * 80
    line((10, y0), (90, y1), stroke: fig-thin-stroke, mark: (end: ">"))
    line((90, y1), (72, 20), stroke: fig-thin-stroke, mark: (end: ">"))
  }

  line((16, 45), (9, 47), stroke: fig-stroke, mark: (end: ">"))
  arc((36, 26), radius: 8, start: 0deg, stop: 10deg, stroke: fig-thin-stroke)

  lab((11, 48), [to star])
  lab((14, 21), [axis])
  lab((34, 30), [$alpha$])
  lab((60, 21), [$F$])
  lab((68, 13), [$I$])
})

// ---------------------------------------------------------------------------
// Fig. 12-19 (p.210) 简化版：两条特殊光线定像点 I。
// ---------------------------------------------------------------------------
#let fig-12-19() = fig-canvas(100, 46, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(90, 23, 32, 24)
  line(..m, stroke: fig-stroke)

  line((10, 23), (88, 23), stroke: dashy)

  // 过 F 的入射光 -> 镜面后平行射出
  line((20, 33.3), (60, 23), (90, 15.3), stroke: fig-stroke, mark: (end: ">"))
  line((90, 15.3), (16, 15.3), stroke: fig-stroke, mark: (end: ">"))
  // 射向镜心的光线 -> 对称折回
  line((20, 41), (90, 23), stroke: fig-stroke, mark: (end: ">"))
  line((90, 23), (70, 15.3), (52, 8), stroke: fig-stroke, mark: (end: ">"))

  arc((42, 23), radius: 8, start: 0deg, stop: 14deg, stroke: fig-thin-stroke)

  lab((14, 19), [axis])
  lab((40, 27), [$alpha$])
  lab((58, 20), [$F$])
  lab((71, 10), [$I$])
})

// ---------------------------------------------------------------------------
// Fig. 12-20 (p.210) 星象排列：肉眼所见与底片所摄（两幅示意图）。
// ---------------------------------------------------------------------------
#let fig-12-20() = fig-canvas(100, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((8, 7), (47, 30), fill: shade, stroke: none)
  rect((53, 7), (92, 30), fill: shade, stroke: none)

  let pat = ((15, 25), (23, 21), (31, 27), (38, 17), (19, 13), (43, 24))
  for p in pat {
    circle(p, radius: 1.2, fill: white, stroke: none)
  }
  for p in pat {
    circle((p.at(0) + 52, 37 - p.at(1)), radius: 1.2, fill: white, stroke: none)
  }

  lab((27, 32), [stars as seen])
  lab((71, 32), [stars as photographed])
  lab((27, 3), [(a)])
  lab((71, 3), [(b)])
})

// ---------------------------------------------------------------------------
// Fig. 12-23 (p.213) 双光线定像的位置与大小：H_o、H_i、S_i、f、S_o。
// ---------------------------------------------------------------------------
#let fig-12-23() = fig-canvas(100, 50, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(88, 28, 38, 26)
  line(..m, stroke: fig-stroke)
  line((8, 28), (88, 28), stroke: dashy)

  // 物（灯泡）与像（倒立小灯泡）
  circle((16, 36), radius: 4, stroke: fig-stroke, fill: white)
  line((14, 32), (18, 32), stroke: fig-stroke)
  circle((56, 20), radius: 1.8, stroke: fig-stroke, fill: white)
  line((55, 18), (57, 18), stroke: fig-stroke)

  // 过 F 的光线（出射平行）与平行入射的光线（过 F）
  line((16, 40), (70, 28), (88, 26), stroke: fig-thin-stroke, mark: (end: ">"))
  line((88, 26), (14, 26), stroke: fig-thin-stroke, mark: (end: ">"))
  line((16, 40), (88, 40), stroke: fig-thin-stroke, mark: (end: ">"))
  line((88, 40), (70, 28), (56, 22), stroke: fig-thin-stroke, mark: (end: ">"))

  line((16, 5), (70, 5), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((56, 12), (70, 12), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((70, 12), (88, 12), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))

  lab((22, 37), [$H_o$])
  lab((40, 24), [axis])
  lab((58, 15), [$H_i$])
  lab((68, 31), [$F$])
  lab((40, 2), [$S_o$])
  lab((61, 9), [$S_i$])
  lab((78, 9), [$f$])
})

// ---------------------------------------------------------------------------
// Fig. 12-24 (p.213) 相似三角形求 H_i/H_o = f/S_o。
// ---------------------------------------------------------------------------
#let fig-12-24() = fig-canvas(100, 38, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(90, 22, 30, 30)
  line(..m, stroke: fig-stroke)
  line((8, 22), (90, 22), stroke: dashy)

  line((16, 22), (16, 34), stroke: fig-stroke, mark: (end: ">"))
  line((56, 22), (56, 16), stroke: fig-stroke, mark: (end: ">"))
  line((16, 34), (72, 22), (90, 19), stroke: fig-stroke)

  line((16, 22), (16, 34), (72, 22), close: true, fill: shade, stroke: none)
  line((56, 22), (56, 16), (90, 19), close: true, fill: shade, stroke: none)

  line((16, 6), (72, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((72, 6), (90, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))

  lab((9, 36), [$H_o$])
  lab((57, 12), [$H_i$])
  lab((38, 18), [axis])
  lab((70, 26), [$F$])
  lab((42, 3), [$S_o$])
  lab((79, 3), [$f$])
})

// ---------------------------------------------------------------------------
// Fig. 12-25 (p.214) 相似三角形求 H_i/H_o = S_i/f。
// ---------------------------------------------------------------------------
#let fig-12-25() = fig-canvas(100, 38, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(90, 22, 30, 30)
  line(..m, stroke: fig-stroke)
  line((8, 22), (90, 22), stroke: dashy)

  line((16, 22), (16, 34), stroke: fig-stroke, mark: (end: ">"))
  line((56, 22), (56, 16), stroke: fig-stroke, mark: (end: ">"))
  line((16, 34), (90, 34), stroke: fig-thin-stroke, mark: (end: ">"))
  line((90, 34), (72, 22), (56, 16), stroke: fig-stroke, mark: (end: ">"))

  line((56, 22), (56, 16), (72, 22), close: true, fill: shade, stroke: none)
  line((72, 22), (90, 22), (90, 34), close: true, fill: shade, stroke: none)

  line((56, 6), (72, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((72, 6), (90, 6), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))

  lab((9, 36), [$H_o$])
  lab((57, 12), [$H_i$])
  lab((70, 26), [$F$])
  lab((75, 11), [small distance])
  lab((61, 3), [$S_i$])
  lab((79, 3), [$f$])
})

// ---------------------------------------------------------------------------
// Fig. 12-26 (p.215) 球面镜与抛物面镜的关系：C、F、两段 f。
// ---------------------------------------------------------------------------
#let fig-12-26() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((10, 32), (70, 32), stroke: fig-stroke)
  circle((18, 32), radius: 1.6, stroke: none, fill: fig-ink)
  circle((44, 32), radius: 1.6, stroke: none, fill: fig-ink)

  line((18, 24), (44, 24), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((44, 24), (70, 24), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))

  arc((18, 32), radius: 52, start: -52deg, stop: 18deg, stroke: fig-stroke)
  let pp = parabola(70, 32, 56, 26)
  line(..pp, stroke: fig-stroke)

  lab((14, 36), [$C$])
  lab((41, 36), [$F$])
  lab((29, 20), [$f$])
  lab((55, 20), [$f$])
  lab((30, 5), [sphere])
  line((40, 8), (53, 14), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((66, 3), [paraboloid])
  line((74, 6), (63, 12), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 12-27 (p.215) 凹面镜成放大虚像：两小段镜面、物、像与眼。
// ---------------------------------------------------------------------------
#let fig-12-27() = fig-canvas(100, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(66, 21, 26, 26)
  line(..m, stroke: fig-stroke)

  line((30, 14), (30, 26), stroke: fig-stroke, mark: (end: ">"))
  line((80, 10), (80, 32), stroke: fig-stroke, mark: (end: ">"))

  // 眼（左下素描）
  circle((10, 6), radius: 3, stroke: fig-stroke, fill: white)
  line((6, 6), (4, 5), stroke: fig-thin-stroke)

  // 两段镜面反射：物顶/物底 -> 小镜段 -> 眼；反向虚线延至像
  line((30, 26), (62, 24), (13, 7), stroke: fig-stroke)
  line((62, 24), (80, 32), stroke: dashy)
  line((30, 14), (62, 18), (13, 7), stroke: fig-stroke)
  line((62, 18), (80, 10), stroke: dashy)
  line((61, 23), (63, 25), stroke: fig-stroke)
  line((61, 17), (63, 19), stroke: fig-stroke)

  lab((24, 30), [object])
  lab((83, 34), [image])
  lab((33, 38), [Small section of mirror \ reflecting light from \ top of object to eye])
  line((46, 35), (61, 25), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((60, 1), [Small section of mirror \ reflecting light from \ bottom of object to eye])
  line((68, 8), (62, 17), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 12-28 (p.216) 凹面镜虚像双光线光路：H_o、F、S_o、f、H_i、S_i。
// ---------------------------------------------------------------------------
#let fig-12-28() = fig-canvas(100, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let m = parabola(60, 22, 30, 28)
  line(..m, stroke: fig-stroke)
  line((8, 22), (96, 22), stroke: dashy)

  line((46, 22), (46, 30), stroke: fig-stroke, mark: (end: ">"))
  line((88, 22), (88, 38), stroke: fig-stroke, mark: (end: ">"))
  circle((32, 22), radius: 1.2, stroke: none, fill: fig-ink)

  line((46, 30), (60, 30), stroke: fig-stroke, mark: (end: ">"))
  line((60, 30), (88, 38), stroke: dashy)
  line((32, 22), (46, 30), (60, 34), stroke: fig-stroke, mark: (end: ">"))
  line((60, 34), (88, 38), stroke: dashy)

  line((32, 14), (46, 14), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((32, 10), (60, 10), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((32, 5), (88, 5), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))

  lab((29, 26), [$F$])
  lab((43, 33), [$H_o$])
  lab((66, 19), [axis of revolution])
  lab((90, 40), [$H_i$])
  lab((37, 11), [$S_o$])
  lab((44, 7), [$f$])
  lab((57, 2), [$S_i$])
})

// ---------------------------------------------------------------------------
// Fig. 12-29 (p.217, For Problem 5) 测量员、塔与平面镜光路。
// ---------------------------------------------------------------------------
#let fig-12-29() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 44), stroke: fig-stroke, fill: none)

  circle((20, 36), radius: 1.5, stroke: none, fill: fig-ink)
  circle((76, 32), radius: 1.5, stroke: none, fill: fig-ink)
  circle((14, 10), radius: 1.5, stroke: none, fill: fig-ink)

  line((76, 32), (20, 36), stroke: fig-stroke, mark: (end: ">"))
  line((76, 32), (58, 13), stroke: fig-stroke)
  line((58, 13), (14, 10), stroke: fig-stroke, mark: (end: ">"))
  line((55, 10), (61, 16), stroke: fig-stroke)
  hatch(55, 10, 61, 16, n: 5, len: 1.5)

  lab((11, 41), [first surveyor])
  lab((78, 28), [tower])
  lab((16, 6), [second surveyor])
  lab((64, 7), [mirror])
})

// ---------------------------------------------------------------------------
// Fig. 12-30 (p.217, For Problem 6) 入射角与反射角四角标记 1、2、3、4。
// ---------------------------------------------------------------------------
#let fig-12-30() = fig-canvas(100, 44, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 40), stroke: fig-stroke, fill: none)

  line((14, 34), (88, 8), stroke: fig-stroke)
  line((48, 20), (61, 33), stroke: fig-thin-stroke)
  line((28, 37), (48, 20), stroke: fig-stroke, mark: (end: ">"))
  line((48, 20), (78, 34), stroke: fig-stroke, mark: (end: ">"))

  // 直角记号
  line((48, 20), (51.4, 23), (54.5, 21.6), stroke: fig-thin-stroke)

  lab((30, 25), [1])
  lab((48, 29), [2])
  lab((63, 22), [3])
  lab((70, 15), [4])
  lab((76, 6), [mirror])
})

// ---------------------------------------------------------------------------
// Fig. 12-31 (p.218, For Problem 12) 汽车后视镜：8'-0"、3'-0"、2'-0"、30°。
// ---------------------------------------------------------------------------
#let fig-12-31() = fig-canvas(100, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 38), stroke: fig-stroke, fill: none)
  line((10, 22), (92, 22), stroke: fig-stroke)

  line((36, 22), (39, 13), stroke: fig-stroke)
  hatch(36, 22, 39, 13, n: 4, len: 1.5)
  line((84, 12), (84, 28), stroke: fig-stroke)
  hatch(84, 13, 84, 27, n: 5, len: 1.5)

  circle((18, 8), radius: 1.3, stroke: none, fill: fig-ink)
  line((18, 8), (36, 22), stroke: fig-stroke)
  line((36, 22), (84, 22), stroke: fig-stroke)
  arc((36, 22), radius: 10, start: 0deg, stop: -30deg, stroke: fig-thin-stroke)

  line((36, 33), (84, 33), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((24, 12), (32, 20), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  line((78, 12), (78, 28), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))

  lab((41, 30), [mirror])
  lab((72, 6), [window])
  lab((55, 34), [8'-0"])
  lab((72, 18), [3'-0"])
  lab((19, 12), [2'-0"])
  lab((50, 18), [$30 degree$])
})

// ---------------------------------------------------------------------------
// Fig. 12-32 (p.218, For Problem 13) 潜望镜：两块 45° 镜、4'-0"、眼。
// ---------------------------------------------------------------------------
#let fig-12-32() = fig-canvas(100, 64, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 60), stroke: fig-stroke, fill: none)
  line((44, 12), (44, 54), stroke: fig-stroke)
  line((58, 12), (58, 54), stroke: fig-stroke)
  line((44, 54), (58, 54), stroke: fig-stroke)
  line((44, 12), (58, 12), stroke: fig-stroke)
  line((51, 14), (51, 52), stroke: dashy)

  line((44, 40), (58, 54), stroke: fig-stroke)
  hatch(45, 41, 57, 53, n: 7, len: 1.6)
  line((44, 14), (58, 28), stroke: fig-stroke)
  hatch(45, 15, 57, 27, n: 7, len: 1.6)

  // 眼与光路
  circle((16, 20), radius: 3, stroke: fig-stroke, fill: white)
  circle((16, 20), radius: 1, stroke: none, fill: fig-ink)
  line((20, 20), (48, 20), stroke: fig-stroke, mark: (end: ">"))
  line((48, 20), (48, 46), stroke: fig-stroke, mark: (end: ">"))
  line((48, 46), (78, 46), stroke: fig-stroke, mark: (end: ">"))

  line((68, 24), (68, 44), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  arc((51, 28), radius: 7, start: 0deg, stop: 45deg, stroke: fig-thin-stroke)
  arc((51, 54), radius: 7, start: 0deg, stop: -45deg, stroke: fig-thin-stroke)

  lab((24, 38), [mirror])
  line((36, 37), (46, 26), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((70, 32), [4'-0"])
  lab((59, 27), [$45 degree$])
  lab((58, 56), [$45 degree$])
})
