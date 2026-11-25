// Ch.16 (Waves and Light) CeTZ 线条图 —— 扫描页 p.268–p.281。
// 波形／光路／几何／装置示意图一律矢量重绘；照片另存 fig16-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size, unclear

#import "@preview/cetz:0.4.2" as cetz
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 角度弧：用参数点折线绘制，避免 cetz.arc 对 start/stop 方向的歧义。
#let arcpts(cx, cy, r, a0, a1, n: 20) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts = pts + ((cx + r * calc.cos(a), cy + r * calc.sin(a)),)
  }
  pts
}

// 镜背／遮光罩短斜线（阴影线）：沿直线 (x0,y0)->(x1,y1) 均布。
#let hatch(x0, y0, x1, y1, n: 8, len: 1.6) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// 采样正弦波点列：y = yc + a·sin(2π(x-x0)/period + phase)
#let wave(x0, x1, yc, a, period, phase: 0, n: 160) = {
  let pts = ()
  for i in range(0, n + 1) {
    let xx = x0 + (x1 - x0) * i / n
    let yy = yc + a * calc.sin(2 * calc.pi * (xx - x0) / period + phase)
    pts = pts + ((xx, yy),)
  }
  pts
}

// ---------------------------------------------------------------------------
// Fig. 16-1 (p.268) 水面波剖面：crests / troughs 标注与箭头。
// ---------------------------------------------------------------------------
#let fig-16-1() = fig-canvas(100, 51, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.268 的 100 dpi 网格坐标换算（0.3175 单位/px）
  let px(x) = (x - 503) * 0.3175
  let py(y) = (1070 - y) * 0.3175
  let yw(x) = 1013 - 16 * calc.cos(2 * calc.pi * (x - 655) / 145)
  let pts = ()
  for i in range(0, 61) {
    let x = 503 + 315 * i / 60
    pts = pts + ((px(x), py(yw(x))),)
  }
  // 灰色水体 + 波面粗线 + 边框
  line(..pts, (px(818), py(1070)), (px(503), py(1070)), close: true, fill: rgb("#E8E8E8"), stroke: none)
  line(..pts, stroke: 1.6pt + fig-ink)
  rect((px(503), py(1070)), (px(818), py(910)), stroke: fig-stroke, fill: none)

  // crests / troughs 的曲线箭头
  bezier((px(700), py(966)), (px(656), py(992)), (px(690), py(972)), (px(670), py(980)), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier((px(747), py(968)), (px(800), py(993)), (px(775), py(965)), (px(792), py(978)), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier((px(630), py(1042)), (px(574), py(1030)), (px(610), py(1045)), (px(590), py(1042)), stroke: fig-thin-stroke, mark: (end: ">"))
  bezier((px(692), py(1042)), (px(716), py(1029)), (px(708), py(1044)), (px(716), py(1038)), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((px(722), py(965)), [crests])
  lab((px(651), py(1043)), [troughs])
})

// ---------------------------------------------------------------------------
// Fig. 16-2 (p.269) 波纹槽装置侧视：屏蔽点光源、水面、玻璃底、白纸屏。
// 原 FIG 注释误标为「照片」，实际为带文字标注的线条示意图，按规则 CeTZ 重绘。
// ---------------------------------------------------------------------------
#let fig-16-2() = fig-canvas(100, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 屏蔽点光源（上方盒子 + 灯泡 + 右侧遮光罩）
  rect((40, 54), (66, 70), stroke: fig-stroke, fill: none)
  circle((51, 62), radius: 6.5, stroke: fig-stroke, fill: white)
  line((47.5, 59), (50, 62), (47.5, 65), (54, 65), (54, 59), (47.5, 59), stroke: fig-thin-stroke)
  line((57.5, 62), (63, 62), stroke: fig-thin-stroke)
  rect((63, 56), (70, 68), stroke: fig-stroke, fill: none)
  hatch(64, 57, 64, 67, n: 6, len: 1.5)
  lab((4, 62), [shielded point \ light source])
  line((30, 62), (40, 60), stroke: fig-thin-stroke, mark: (end: ">"))

  // 波纹槽侧视：两端支撑、波状水面、玻璃底
  rect((8, 33), (12, 44), stroke: fig-stroke, fill: none)
  rect((88, 33), (92, 44), stroke: fig-stroke, fill: none)
  hatch(9, 34, 9, 43, n: 6, len: 1.2)
  hatch(89, 34, 89, 43, n: 6, len: 1.2)
  let surf = wave(13, 87, 39, 1.6, 14, n: 100)
  line(..surf, stroke: fig-stroke)
  line((12, 33), (88, 33), stroke: fig-stroke)
  lab((30, 50), [water])
  line((38, 48), (44, 40.5), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((64, 24), [glass bottom])
  line((64, 27), (52, 32), stroke: fig-thin-stroke, mark: (end: ">"))

  // 白纸屏
  line((10, 6), (90, 6), stroke: fig-stroke)
  lab((22, 14), [white paper screen])
  line((42, 12), (50, 7), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 16-4 (p.269) 扩展中的圆形脉冲：内圈小圆、外圈大圆、沿半径向外的箭头。
// ---------------------------------------------------------------------------
#let fig-16-4() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  let c = (50, 32)
  circle(c, radius: 18, stroke: fig-stroke, fill: none)
  circle(c, radius: 27, stroke: fig-thin-stroke, fill: none)

  // 八个方向的径向箭头（由内圈指向外圈）
  for a in (0, 45, 90, 135, 180, 225, 270, 315) {
    let r1 = 19
    let r2 = 26
    let x1 = c.at(0) + r1 * calc.cos(a * 1deg)
    let y1 = c.at(1) + r1 * calc.sin(a * 1deg)
    let x2 = c.at(0) + r2 * calc.cos(a * 1deg)
    let y2 = c.at(1) + r2 * calc.sin(a * 1deg)
    line((x1, y1), (x2, y2), stroke: fig-stroke, mark: (end: ">"))
  }

  lab((30, 28), [circular pulse])
  lab((30, 5), [the same pulse later])
})

// ---------------------------------------------------------------------------
// Fig. 16-5 (p.270) 圆形脉冲的一小段：大圆弧、segment（粗）、tangent、径向传播方向。
// ---------------------------------------------------------------------------
#let fig-16-5() = fig-canvas(100, 78, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.270 的 100 dpi 网格坐标换算（0.31 单位/px）
  let px(x) = (x - 130) * 0.31
  let py(y) = (345 - y) * 0.31
  let r = 120 * 0.31
  let c = (px(247), py(225))

  // 大圆
  circle(c, radius: r, stroke: fig-thin-stroke)
  // 水平半径（由圆心附近向右，至圆的最右侧），箭头在圆上
  line((px(225), py(225)), (px(367), py(225)), stroke: fig-stroke, mark: (end: ">"))
  // 竖直切线
  line((px(367), py(105)), (px(367), py(295)), stroke: fig-thin-stroke)
  // 小段：圆最右侧的一小段粗线
  let sg = arcpts(c.at(0), c.at(1), r, 4, 14)
  line(..sg, stroke: 2.4pt + fig-ink)

  lab((px(398), py(116)), [tangent])
  line((px(380), py(124)), (px(369), py(142)), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((px(328), py(204)), [segment])
  line((px(344), py(212)), (px(366), py(220)), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((px(410), py(262)), [direction of \ propagation \ of segment])
  line((px(404), py(247)), (px(404), py(232)), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 16-7 (p.270) 直脉冲入射斜挡板：入射/反射脉冲、角 i′/r′/a/i 与公式。
// ---------------------------------------------------------------------------
#let fig-16-7() = fig-canvas(100, 72, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 挡板：过 (8,20)~(92,52) 的斜线
  let b0 = (8, 20)
  let b1 = (92, 52)
  line(b0, b1, stroke: 3pt + fig-ink)

  // 入射点
  let P = (52, 36.8)
  let bang = calc.atan2(52 - 20, 92 - 8) // 挡板倾角 ≈20.9°
  let bd = bang / 1deg                   // 转为度数，供 arcpts 使用

  // 入射脉冲 crest：水平线（原图为白亮带，白纸上用墨线），传播箭头竖直向上
  line(P, (92, 36.8), stroke: 1.8pt + fig-ink)
  line((76, 40), (76, 52), stroke: fig-stroke, mark: (end: ">"))
  // 反射脉冲 crest：自 P 向左下（远离挡板），传播箭头指向右下
  line(P, (26, 8), stroke: 1.8pt + fig-ink)
  line((32, 16), (44, 11), stroke: fig-stroke, mark: (end: ">"))

  // 两条示意传播方向细线（竖直线＝入射传播方向，斜线＝反射传播方向）
  line(P, (52, 8), stroke: fig-thin-stroke)
  line(P, (68, 8), stroke: fig-thin-stroke)

  // 角 i'：挡板与水平入射 crest 之间（右）；角 r'：挡板与反射 crest 之间（左）
  line(..arcpts(P.at(0), P.at(1), 13, 0, bd), stroke: fig-thin-stroke)
  line(..arcpts(P.at(0), P.at(1), 13, bd + 180, 226), stroke: fig-thin-stroke)
  // 角 a：挡板与反射传播方向之间；角 i：入射与反射传播方向之间
  line(..arcpts(P.at(0), P.at(1), 10, -62, bd), stroke: fig-thin-stroke)
  line(..arcpts(P.at(0), P.at(1), 9, -90, -62), stroke: fig-thin-stroke)

  lab((12, 30), [barrier])
  lab((78, 55), [incident pulse])
  lab((8, 5), [reflected pulse])
  lab((66, 41), [$i prime$])
  lab((30, 25), [$r prime$])
  lab((62, 25), [$a$])
  lab((49, 18), [$i$])

  // 右下公式（原书：a + i = 90°、a + i' = 90°、∴ i = i'）
  lab((62, 13), [$a + i = 90 degree$])
  lab((62, 8), [$a + i prime = 90 degree$])
  lab((62, 3), [$therefore i = i prime$])
})

// ---------------------------------------------------------------------------
// Fig. 16-8 (p.271) 直波被直挡板反射：挡板、入射脉冲、反射脉冲(later)、法线、角 i、r。
// ---------------------------------------------------------------------------
#let fig-16-8() = fig-canvas(100, 68, width: 85%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.271 的 200 dpi 裁图坐标换算（y 向下 -> 向上，0.15 单位/px）
  let px(x) = (x - 35) * 0.15
  let py(y) = (400 - y) * 0.15
  let C = (px(295), py(28))

  // 斜挡板：自左下向右上约 22°，粗黑带
  let ax = 45
  let ay = 128
  let bx = 485
  let by = -48
  let ang = calc.atan2(bx - ax, ay - by)
  let hx = -calc.sin(ang) * 9
  let hy = calc.cos(ang) * 9
  line((px(ax + hx), py(ay + hy)), (px(bx + hx), py(by + hy)), (px(bx - hx), py(by - hy)), (px(ax - hx), py(ay - hy)), close: true, fill: fig-ink, stroke: none)

  // 法线（实线细线）、入射（虚线）、反射（虚线）
  line(C, (px(425), py(300)), stroke: fig-thin-stroke)
  line((px(268), py(370)), C, stroke: dashy)
  line((px(274), py(285)), (px(277), py(240)), stroke: fig-stroke, mark: (end: ">"))
  line(C, (px(480), py(160)), stroke: dashy, mark: (end: ">"))

  // 波峰短线（原图为白色短条）
  line((px(205), py(272)), (px(335), py(285)), stroke: fig-thin-stroke)
  line((px(412), py(177)), (px(482), py(112)), stroke: fig-thin-stroke)

  // 角 i（入射—法线）、角 r（法线—反射）
  line(..arcpts(C.at(0), C.at(1), 16.5, -94.5, -64.5), stroke: fig-thin-stroke)
  line(..arcpts(C.at(0), C.at(1), 16.5, -64.5, -35.5), stroke: fig-thin-stroke)
  lab((px(318), py(158)), [$i$])
  lab((px(382), py(128)), [$r$])

  lab((px(180), py(305)), [incident pulse])
  lab((px(465), py(322)), [normal to the barrier])
  lab((px(510), py(213)), [reflected pulse \ (later)])
  lab((px(555), py(-8)), [barrier])
  line((px(490), py(-30)), (px(515), py(-14)), stroke: fig-thin-stroke, mark: (start: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 16-12 (p.273) 频闪快门相继开启所见周期波峰：上幅 A/B，下幅 A/B′。
// ---------------------------------------------------------------------------
#let fig-16-12() = fig-canvas(100, 88, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.273 的 200 dpi 裁图坐标换算（0.155 单位/px）
  let px(x) = (x - 25) * 0.155 + 3
  let py(y) = (578 - y) * 0.155 + 1
  let xa = (95, 167, 240, 313, 386, 459, 532)
  let crest = 1.4pt + fig-ink

  // 上幅：A 行、虚线（向右下）、B 行（右移约 25 px）
  for x in xa {
    line((px(x), py(30)), (px(x), py(115)), stroke: crest)
    line((px(x + 5), py(120)), (px(x + 25), py(168)), stroke: dashy)
    line((px(x + 25), py(178)), (px(x + 25), py(262)), stroke: crest)
  }
  lab((px(70), py(70)), [A])
  lab((px(82), py(212)), [B])
  line((px(243), py(75)), (px(313), py(75)), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  lab((px(278), py(75)), box(fill: white, inset: 1pt)[$lambda$])

  // 下幅：A 行、更长的虚线、B′ 行（右移一个波长 73 px）
  for x in xa {
    line((px(x), py(348)), (px(x), py(438)), stroke: crest)
    line((px(x + 3), py(442)), (px(x + 70), py(495)), stroke: dashy)
    line((px(x + 73), py(500)), (px(x + 73), py(570)), stroke: crest)
  }
  lab((px(70), py(395)), [A])
  lab((px(85), py(530)), [$B prime$])
})

// ---------------------------------------------------------------------------
// Fig. 16-15 (p.274) 两连续波前折射几何：A/B、角 i/r、λ₁/λ₂、Snell 公式。
// ---------------------------------------------------------------------------
#let fig-16-15() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.274 的 200 dpi 裁图坐标换算（0.15 单位/px）
  let px(x) = (x - 30) * 0.15
  let py(y) = (400 - y) * 0.15
  let A = (px(170), py(282))
  let B = (px(285), py(180))

  // 折射边界（挡板）
  line((px(90), py(358)), (px(440), py(38)), stroke: 2.4pt + fig-ink)

  // B 处竖直虚线（λ1 一侧）、A 左侧近竖直虚线（λ2 一侧）
  line((px(285), py(180)), (px(285), py(290)), stroke: dashy)
  line((px(153), py(205)), (px(172), py(290)), stroke: dashy)

  // 角 i（A 处，挡板与水平之间）、角 r（B 处，挡板与竖直虚线之间）
  line(..arcpts(A.at(0), A.at(1), 6, 0, 42), stroke: fig-thin-stroke)
  line(..arcpts(B.at(0), B.at(1), 5.5, 222.4, 270), stroke: fig-thin-stroke)

  // 传播方向（向上粗箭头）
  line((px(470), py(285)), (px(470), py(250)), stroke: 1.6pt + fig-ink, mark: (end: ">"))

  // wave crests 记号：Y 形 + 上、下小箭头
  line((px(48), py(246)), (px(66), py(264)), stroke: fig-stroke)
  line((px(82), py(243)), (px(66), py(264)), stroke: fig-stroke)
  line((px(66), py(264)), (px(74), py(310)), stroke: fig-stroke, mark: (end: ">"))
  line((px(54), py(316)), (px(52), py(286)), stroke: fig-stroke, mark: (end: ">"))
  content((px(115), py(195)), angle: 12deg, text(size: fig-font-size)[wave crests])

  lab((px(178), py(306)), [$A$])
  lab((px(277), py(160)), [$B$])
  lab((px(228), py(262)), [$i$])
  lab((px(237), py(207)), [$r$])
  lab((px(140), py(250)), [$lambda_2$])
  lab((px(333), py(230)), [$lambda_1$])

  lab((px(330), py(376)), [$display(frac(sin i, sin r) = frac(lambda_1, lambda_2)) = "constant"$])
})

// ---------------------------------------------------------------------------
// Fig. 16-18 (p.277) 波纹槽布置：矩形槽、两 barrier 与开口、straight wave generator。
// ---------------------------------------------------------------------------
#let fig-16-18() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 57), stroke: fig-stroke, fill: none)
  // 两挡板（在同一水平线上，中间留开口）
  line((6, 30), (44, 30), stroke: 1.6pt + fig-ink)
  line((56, 30), (94, 30), stroke: 1.6pt + fig-ink)
  // 直波发生器
  line((22, 12), (78, 12), stroke: 1.6pt + fig-ink)

  lab((25, 26), [barrier])
  lab((65, 26), [barrier])
  lab((38, 16), [straight wave generator])
})

// ---------------------------------------------------------------------------
// Fig. 16-21 (p.278, For Problem 3) 两脉冲 (1)(2) 入射直挡板：对称角度标注。
// ---------------------------------------------------------------------------
#let fig-16-21() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((4, 4), (96, 54), stroke: fig-stroke, fill: none)
  let O = (50, 8)

  // barrier 底线（两条略斜的参考线，与放大图一致）
  line((4, 22), (50, 8), stroke: fig-stroke)
  line((50, 8), (96, 20), stroke: fig-stroke)

  // 中央法线（虚线）
  line((50, 8), (50, 54), stroke: dashy)

  // 两个粗脉冲 (1)(2)
  line((37, 50), (50, 8), stroke: 3pt + fig-ink)
  line((63, 50), (50, 8), stroke: 3pt + fig-ink)

  // 传播方向小箭头（两支脉冲均朝挡板，即向右下）
  line((38, 44), (46, 41), stroke: fig-stroke, mark: (end: ">"))
  line((54, 44), (62, 41), stroke: fig-stroke, mark: (end: ">"))

  // 角度弧：20°（脉冲-法线）、50°（脉冲-挡板）、20°（挡板-水平底边）
  line(..arcpts(50, 8, 22, 70, 90), stroke: fig-thin-stroke)
  line(..arcpts(50, 8, 22, 90, 110), stroke: fig-thin-stroke)
  lab((40, 33), [$20 degree$])
  lab((57, 33), [$20 degree$])

  line(..arcpts(50, 8, 34, 110, 160), stroke: fig-thin-stroke)
  line(..arcpts(50, 8, 34, 20, 70), stroke: fig-thin-stroke)
  lab((30, 27), [$50 degree$])
  lab((68, 27), [$50 degree$])

  line(..arcpts(50, 8, 42, 160, 180), stroke: fig-thin-stroke)
  line(..arcpts(50, 8, 42, 0, 20), stroke: fig-thin-stroke)
  lab((20, 15), [$20 degree$])
  lab((76, 15), [$20 degree$])

  lab((28, 51), [(1)])
  lab((68, 51), [(2)])
  lab((80, 9), [barrier])
})

// ---------------------------------------------------------------------------
// Fig. 16-23 (p.279, For Problem 9) 直角(V 形)挡板、45°、虚线法线与入射箭头。
// ---------------------------------------------------------------------------
#let fig-16-23() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 按扫描 p.279 的 200 dpi 裁图坐标换算（0.15 单位/px）
  let px(x) = (x - 18) * 0.15
  let py(y) = (410 - y) * 0.15
  rect((px(18), py(410)), (px(640), py(15)), stroke: fig-stroke, fill: none)
  let V = (px(325), py(65))
  // 直角 V 形粗挡板
  line((px(62), py(355)), V, (px(595), py(355)), stroke: 3.4pt + fig-ink)
  // 竖直虚线（法线）、底部短脉冲线与向上箭头
  line((px(325), py(75)), (px(325), py(285)), stroke: dashy)
  line((px(250), py(330)), (px(410), py(330)), stroke: 2pt + fig-ink)
  line((px(325), py(330)), (px(325), py(278)), stroke: fig-stroke, mark: (end: ">"))
  // 45° 弧
  line(..arcpts(V.at(0), V.at(1), 14, -90, -45), stroke: fig-thin-stroke)
  content((px(364), py(185)), angle: 18deg, text(size: fig-font-size)[$45 degree$])
  lab((px(80), py(385)), [barrier])
})

// ---------------------------------------------------------------------------
// Fig. 16-25 (p.280, For Problem 25) 波纹槽布置：外框、上下 deep、中间椭圆 shallow、
// 左右 barrier、底部 straight wave generator、小圆点。
// ---------------------------------------------------------------------------
#let fig-16-25() = fig-canvas(100, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((8, 4), (92, 62), stroke: fig-stroke, fill: none)
  // 中间椭圆浅水区（CeTZ 0.4.2 无 ellipse 原语，参数点闭合折线）
  let ell = ()
  for i in range(0, 65) {
    let t = 2 * calc.pi * i / 64
    ell = ell + ((50 + 20 * calc.cos(t), 42 + 8 * calc.sin(t)),)
  }
  line(..ell, stroke: fig-stroke, close: true)
  // 左右挡板（与椭圆两端齐平的水平线）
  line((8, 42), (30, 42), stroke: 1.6pt + fig-ink)
  line((70, 42), (92, 42), stroke: 1.6pt + fig-ink)
  // 底部直波发生器
  line((32, 11), (68, 11), stroke: 1.6pt + fig-ink)
  // 小圆点（椭圆下方）
  circle((50, 29), radius: 1, stroke: none, fill: fig-ink)

  lab((44, 58), [(deep)])
  lab((44, 42), [(shallow)])
  lab((44, 23), [(deep)])
  lab((16, 38), [barrier])
  lab((76, 38), [barrier])
  lab((30, 15), [straight wave generator])
})
