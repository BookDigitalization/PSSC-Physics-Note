// Ch.33 (Photons and Matter Waves) CeTZ 线条图 —— p.612–p.631。
// 照片／半色调插图另存 fig33-*.png 灰度位图；混合图中的照片由 content()+image() 嵌入同一个画布。
// 图的结构与标注依据 chapters/ch33.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

// 提前捕获标准库 rotate：函数体内 import cetz.draw: * 会遮蔽它。
#let rot = rotate

#let lab(p, body, size: fig-font-size) = cetz.draw.content(p, text(size: size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
// 椭圆：49 点参数折线（不要用 bezier 手凑控制点）。
#let ell(cx, cy, rx, ry, st: fig-stroke) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st)
}
// Catmull-Rom 样条采样为平滑折线，避免多段 bezier 首尾打结。
#let smooth-path(pts, samples: 10) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(if i > 0 { i - 1 } else { 0 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < n { i + 2 } else { n - 1 })
    for j in range(samples) {
      let t = j / samples
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (p2.at(0) - p0.at(0)) * t
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (p2.at(1) - p0.at(1)) * t
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(n - 1))
  out
}
#let curve(pts, st: fig-stroke) = cetz.draw.line(..smooth-path(pts), stroke: st)
// 锯齿线（可调电阻）。
#let zigzag(x1, x2, y, amp: 1.8, teeth: 8) = {
  let pts = ((x1, y),)
  let step = (x2 - x1) / (2 * teeth)
  for i in range(2 * teeth) {
    pts += ((x1 + (i + 1) * step, y + if calc.even(i) { amp } else { -amp }),)
  }
  pts += ((x2, y),)
  cetz.draw.line(..pts, stroke: fig-stroke)
}
// 阶梯折线：bins 为各柱高度（抽象单位），x0 起点、bw 柱宽、base 基线。
#let steps(x0, base, bw, heights) = {
  let pts = ()
  let xx = x0
  pts.push((xx, base))
  for h in heights {
    pts.push((xx, base + h))
    xx = xx + bw
    pts.push((xx, base + h))
  }
  pts.push((xx, base))
  cetz.draw.line(..pts, stroke: fig-stroke)
}
// 固定画布宽 460pt，使嵌入照片的物理尺寸可换算：1 抽象单位 = 460/w pt。
#let pic(cx, cy, uw, path, sc) = cetz.draw.content(
  (cx, cy), image(path, width: (uw * sc) * 1pt), anchor: "center"
)

// ---------------- Fig. 33-1 弧灯照射带电平行板间的金属微粒 ----------------
// 坐标取自扫描裁图 620x550 px（y 向下），经 P() 换算。
#let fig-33-1() = fig-canvas(62, 55, width: 62%, {
  let P(x, y) = (x / 10, 55 - y / 10)
  let L(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-stroke)
  let thin(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke)
  lab(P(92, 22), [*arc lamp*])
  // 弧灯：立杆、上下夹具、两根灯管与中间的光芒
  cetz.draw.rect(P(62, 450), P(85, 70), stroke: fig-stroke)
  cetz.draw.rect(P(62, 100), P(85, 65), stroke: fig-stroke)
  cetz.draw.rect(P(52, 125), P(160, 100), stroke: fig-stroke)
  cetz.draw.rect(P(52, 308), P(165, 285), stroke: fig-stroke)
  cetz.draw.rect(P(130, 100), P(165, 82), stroke: fig-stroke)
  cetz.draw.rect(P(130, 325), P(165, 308), stroke: fig-stroke)
  cetz.draw.rect(P(115, 190), P(155, 125), stroke: fig-stroke)
  cetz.draw.rect(P(115, 285), P(155, 205), stroke: fig-stroke)
  for k in range(6) {
    let a = k * 60deg + 30deg
    thin((135 + 8 * calc.cos(a), 197 - 8 * calc.sin(a)), (135 + 28 * calc.cos(a), 197 - 22 * calc.sin(a)))
  }
  cetz.draw.line(..smooth-path(((55, 110), (30, 140), (15, 175), (22, 190)).map(p => P(..p))), stroke: fig-thin-stroke)
  cetz.draw.line(..smooth-path(((55, 295), (30, 270), (28, 230), (14, 220)).map(p => P(..p))), stroke: fig-thin-stroke)
  // 两块平行板（透视平行四边形）
  cetz.draw.line(P(258, 122), P(330, 88), P(600, 88), P(535, 122), close: true, stroke: fig-stroke)
  cetz.draw.line(P(258, 278), P(330, 228), P(600, 228), P(535, 278), close: true, stroke: fig-stroke)
  // 金属微粒（小圆点）与向上漂移箭头
  for c in ((300, 160), (330, 195), (440, 140), (470, 175), (515, 120), (560, 165), (580, 200), (420, 235), (350, 245), (400, 250), (480, 255), (560, 250), (305, 215)) {
    cetz.draw.circle(P(..c), radius: 0.35, fill: none, stroke: fig-thin-stroke)
  }
  cetz.draw.line(P(383, 205), P(383, 158), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  cetz.draw.line(P(516, 245), P(516, 190), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  // 电池与接线
  cetz.draw.line(P(300, 395), P(445, 395), P(445, 500), P(300, 500), close: true, stroke: fig-stroke)
  cetz.draw.line(P(445, 395), P(467, 382), P(467, 488), P(445, 500), stroke: fig-stroke)
  cetz.draw.line(P(300, 395), P(322, 382), P(467, 382), stroke: fig-stroke)
  cetz.draw.line(..smooth-path(((468, 100), (430, 125), (428, 200), (445, 300), (438, 378)).map(p => P(..p))), stroke: fig-stroke, mark: (start: ">"))
  cetz.draw.line(..smooth-path(((378, 290), (375, 315), (345, 350), (340, 378)).map(p => P(..p))), stroke: fig-stroke)
  cetz.draw.circle(P(340, 385), radius: 0.7, fill: fig-ink, stroke: none)
  cetz.draw.circle(P(438, 385), radius: 0.7, fill: fig-ink, stroke: none)
  lab(P(318, 365), [$+$])
  lab(P(458, 360), [$−$])
})

// ---------------- Fig. 33-2 首跳时间的阶梯直方图 (a)(b) ----------------
// 坐标取自扫描裁图 1420x490 px（y 向下），经 P() 换算；原图坐标轴为无箭头的细线。
#let fig-33-2() = fig-canvas(142, 49, {
  let P(x, y) = (x / 10, 49 - y / 10)
  let thick = (paint: fig-ink, thickness: 1.4pt)
  // (a)
  cetz.draw.line(P(303, 75), P(303, 370), P(865, 370), stroke: fig-thin-stroke)
  cetz.draw.line(..((303, 265), (375, 265), (375, 300), (448, 300), (448, 318), (523, 318), (523, 330), (600, 330), (600, 342), (675, 342), (675, 350), (750, 350), (750, 357), (828, 357)).map(p => P(..p)), stroke: thick)
  // (b)
  cetz.draw.line(P(935, 75), P(935, 370), P(1270, 370), stroke: fig-thin-stroke)
  cetz.draw.line(..((935, 102), (1007, 102), (1007, 295), (1082, 295), (1082, 352), (1157, 352), (1157, 361), (1233, 361)).map(p => P(..p)), stroke: thick)
  lab(P(560, 62), [(a)])
  lab(P(1085, 62), [(b)])
  lab(P(620, 115), [weak light])
  lab(P(1150, 112), [strong light])
  lab(P(775, 430), [Time interval during which first spark jumped])
  // 纵轴说明（四行，逆时针旋转 90°）；原书作 occured（拼写错误），已订正为 occurred，见 REVISIONS
  cetz.draw.content(P(200, 190), angle: 90deg, text(size: fig-font-size)[Number of trials in \ which a first jump \ occurred within each \ time interval])
})

// ---------------- Fig. 33-4 由偶然中生长出图样 ----------------
// 坐标取自扫描裁图 670x860 px（y 向下），经 P() 换算。(a) 为照片式明暗带，用灰度色块重现。
#let fig-33-4() = fig-canvas(67, 86, width: 60%, {
  let P(x, y) = (x / 10, 86 - y / 10)
  let thick = (paint: fig-ink, thickness: 1.4pt)
  let path(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: thick)
  let base(a, b, y) = cetz.draw.line(P(a, y), P(b, y), stroke: fig-thin-stroke)
  cetz.draw.rect(P(10, 835), P(655, 10), stroke: fig-stroke)
  lab(P(185, 50), [with photons])
  lab(P(510, 50), [with cards])
  lab(P(65, 118), [(a)])
  lab(P(385, 118), [(c)])
  lab(P(65, 435), [(b)])
  lab(P(468, 108), [_L_])
  lab(P(510, 108), [_C_])
  lab(P(550, 108), [_R_])
  // (a) 明暗带
  cetz.draw.rect(P(80, 205), P(135, 335), fill: rgb("#D8D8D8"), stroke: none)
  cetz.draw.rect(P(200, 205), P(262, 335), fill: rgb("#6A6A6A"), stroke: none)
  cetz.draw.line(P(80, 205), P(278, 205), stroke: fig-stroke)
  cetz.draw.line(P(80, 335), P(278, 335), stroke: fig-stroke)
  cetz.draw.line(..smooth-path(((78, 205), (52, 238), (52, 300), (78, 335)).map(p => P(..p))), stroke: fig-stroke)
  cetz.draw.line(..smooth-path(((278, 205), (292, 238), (292, 300), (278, 335)).map(p => P(..p))), stroke: fig-stroke)
  // (b) 强度曲线与 L C R 区间
  path((75, 688), (80, 688), (80, 607), (137, 607), (137, 662), (197, 662), (197, 533), (258, 533), (258, 688), (300, 688))
  base(85, 250, 690)
  for (x, y) in ((78, 607), (137, 607), (197, 533), (258, 533)) {
    cetz.draw.line(P(x, 495), P(x, y), stroke: (paint: fig-ink, dash: "dashed"))
  }
  for (a, b, t) in ((78, 137, [L]), (137, 197, [C]), (197, 258, [R])) {
    cetz.draw.line(P(a, 493), P(b, 493), stroke: fig-stroke, mark: (start: ">", end: ">"))
    cetz.draw.rect(P((a + b) / 2 - 10, 503), P((a + b) / 2 + 10, 483), fill: rgb("#FFFFFF"), stroke: none)
    lab(P((a + b) / 2, 493), t)
  }
  // (c) 三幅直方图
  path((403, 217), (485, 217), (485, 205), (545, 205), (545, 163), (605, 163), (605, 217), (625, 217))
  base(495, 600, 220)
  lab(P(450, 205), [0]); lab(P(515, 188), [2]); lab(P(575, 148), [8])
  lab(P(510, 245), [after 10 draws])
  path((395, 430), (428, 430), (428, 325), (485, 325), (485, 417), (545, 417), (545, 303), (605, 303), (605, 430), (625, 430))
  base(430, 605, 432)
  lab(P(455, 307), [43]); lab(P(515, 400), [6]); lab(P(575, 287), [51])
  lab(P(510, 452), [after 100 draws])
  path((398, 775), (430, 775), (430, 657), (485, 657), (485, 725), (545, 725), (545, 503), (605, 503), (605, 775), (630, 775))
  base(430, 605, 777)
  lab(P(455, 640), [275]); lab(P(515, 707), [107]); lab(P(575, 487), [618])
  lab(P(510, 797), [after 1000 draws])
})

// ---------------- Fig. 33-5 G. I. Taylor 实验装置 ----------------
// 坐标取自扫描裁图 1200x360 px（y 向下），经 P() 换算：长条箱体切开透视，内有 small lamp、smoked glass、slit、needle、photographic plate。
#let fig-33-5() = fig-canvas(120, 36, {
  let P(x, y) = (x / 10, 36 - y / 10)
  let L(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-stroke)
  let T(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke)
  let W(pts, st: fig-stroke) = cetz.draw.line(..smooth-path(pts.map(p => P(..p))), stroke: st)
  // 前壁（切开的波浪上沿）与底
  W(((25, 225), (160, 243), (280, 250), (450, 262), (600, 268), (750, 277), (900, 284), (1085, 277)))
  W(((25, 235), (160, 253), (280, 260), (450, 272), (600, 278), (750, 287), (900, 294), (1085, 287)), st: fig-thin-stroke)
  L((25, 225), (25, 298), (1085, 330), (1085, 277))
  // 后壁波浪上沿及其厚度
  W(((85, 122), (250, 137), (450, 140), (600, 153), (800, 140), (1000, 148), (1115, 150)))
  W(((85, 136), (250, 150), (450, 153), (600, 166), (800, 153), (1000, 161), (1115, 163)), st: fig-thin-stroke)
  // 顶面与右端面
  L((85, 122), (170, 102), (1150, 102), (1150, 165), (1085, 277))
  L((1115, 150), (1150, 102))
  // 隔板：左端板、smoked glass、slit 屏、photographic plate、右端板
  for (x0, y0, y1) in ((30, 175, 228), (270, 175, 255), (528, 178, 262), (918, 185, 275), (1085, 160, 280)) {
    cetz.draw.line(P(x0, y0), P(x0 + 14, y0), P(x0 + 14, y1), P(x0, y1 - 2), close: true, stroke: fig-stroke)
  }
  // 内壁与底棱线
  T((120, 148), (120, 215))
  T((365, 148), (365, 258))
  T((620, 150), (620, 262))
  T((1025, 150), (1025, 268))
  T((300, 250), (365, 238), (528, 238))
  T((650, 262), (918, 250))
  // 灯泡、狭缝、针
  cetz.draw.circle(P(140, 185), radius: 1.0, stroke: fig-stroke)
  L((135, 195), (135, 220))
  L((145, 195), (145, 220))
  cetz.draw.line(P(590, 185), P(590, 230), P(595, 230), P(595, 185), close: true, stroke: fig-stroke)
  L((638, 198), (633, 262), (643, 262), (638, 198))
  cetz.draw.circle(P(638, 265), radius: 1.3, stroke: fig-thin-stroke)
  // 标注与指引
  lab(P(150, 55), [small \ lamp])
  W(((152, 85), (160, 120), (148, 172)), st: fig-thin-stroke)
  lab(P(385, 52), [smoked \ glass])
  W(((375, 90), (378, 130), (330, 168)), st: fig-thin-stroke)
  lab(P(583, 50), [slit])
  T((598, 70), (592, 195))
  lab(P(722, 50), [needle])
  T((715, 75), (642, 200))
  lab(P(1010, 55), [photographic \ plate])
  W(((1000, 85), (1003, 120), (975, 175)), st: fig-thin-stroke)
})

// ---------------- Fig. 33-7 光电管与电路 ----------------
// 坐标取自扫描裁图 650x610 px（y 向下），经 P() 换算。注意电阻下端 + 在左、− 在右（旧图画反）；光电管板上无 +/− 标注。
#let fig-33-7() = fig-canvas(65, 61, width: 65%, {
  let P(x, y) = (x / 10, 61 - y / 10)
  let L(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-stroke)
  let T(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke)
  let W(pts, st: fig-stroke) = cetz.draw.line(..smooth-path(pts.map(p => P(..p))), stroke: st)
  // 玻璃罩与底座
  W(((140, 295), (138, 190), (160, 125), (205, 100), (250, 125), (272, 190), (270, 295)))
  W(((148, 298), (148, 335), (208, 352), (268, 335), (268, 298)))
  W(((148, 298), (208, 312), (268, 298)), st: fig-thin-stroke)
  // 两块极板与引线
  cetz.draw.line(P(168, 150), P(205, 138), P(208, 200), P(172, 225), close: true, stroke: fig-stroke)
  cetz.draw.line(P(213, 175), P(245, 165), P(247, 230), P(217, 242), close: true, stroke: fig-stroke)
  L((185, 225), (190, 310))
  L((237, 238), (238, 315))
  T((228, 238), (232, 315))
  T((195, 262), (205, 275), (215, 258))
  // 接头、旋塞与手柄
  L((262, 322), (300, 318), (300, 335), (262, 338))
  cetz.draw.line(P(300, 335), P(350, 345), P(352, 360), P(300, 345), close: true, fill: rgb("#D8D8D8"), stroke: fig-stroke)
  // 微安计
  cetz.draw.rect(P(470, 295), P(540, 222), stroke: fig-stroke)
  cetz.draw.circle(P(505, 255), radius: 1.8, stroke: fig-stroke)
  L((505, 255), (513, 247))
  lab(P(515, 150), text(weight: "bold")[micro- \ ammeter], size: fig-font-size)
  L((515, 190), (505, 215))
  // 导线
  W(((275, 265), (330, 255), (390, 238), (470, 235)))
  W(((540, 235), (580, 238), (595, 270), (595, 475)))
  L((300, 325), (415, 305), (415, 410))
  // 电阻（锯齿）与滑动触点
  let zz = ((368, 420),)
  for i in range(14) { zz.push((368 + (i + 0.5) * (192 / 14), if calc.even(i) { 408 } else { 432 })) }
  zz.push((560, 420))
  cetz.draw.line(..zz.map(p => P(..p)), stroke: fig-stroke)
  L((368, 420), (368, 535))
  L((560, 420), (560, 535))
  cetz.draw.line(P(415, 405), P(415, 420), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  cetz.draw.circle(P(463, 422), radius: 0.5, fill: fig-ink, stroke: none)
  L((463, 422), (463, 478), (548, 478), (548, 425))
  lab(P(352, 525), [$+$])
  lab(P(578, 525), [$−$])
  // 紫外光源（碟形灯）与光线
  W(((12, 395), (60, 380), (105, 420), (108, 480)))
  W(((12, 405), (55, 395), (95, 430), (98, 490)), st: fig-thin-stroke)
  L((12, 395), (12, 560))
  for (a, b) in (((30, 360), (150, 270)), ((55, 345), (170, 250)), ((80, 340), (180, 270)), ((100, 330), (190, 285))) {
    cetz.draw.line(P(..a), P(..b), stroke: (paint: fig-ink, dash: "dashed", thickness: 0.4pt))
  }
  lab(P(145, 478), text(weight: "bold")[UV \ light])
  T((118, 468), (100, 470))
})

// ---------------- Fig. 33-8 光电子电流—电压曲线 ----------------
// 坐标取自扫描裁图 650x590 px（y 向下），经 P() 换算；原图无坐标轴线，仅浅色方格背景。
#let fig-33-8() = fig-canvas(65, 59, width: 60%, {
  let P(x, y) = (x / 10, 59 - y / 10)
  let grid = (paint: rgb("#E2E2E2"), thickness: 0.6pt)
  for x in (87, 157, 232, 302, 375, 445, 520, 590) { cetz.draw.line(P(x, 70), P(x, 430), stroke: grid) }
  for y in (70, 142, 214, 286, 358, 430) { cetz.draw.line(P(87, y), P(590, y), stroke: grid) }
  cetz.draw.line(..smooth-path(((90, 430), (170, 430), (195, 425), (230, 395), (300, 320), (370, 215), (430, 130), (470, 85), (495, 72), (590, 72)).map(p => P(..p))), stroke: (paint: fig-ink, thickness: 1.5pt))
  lab(P(75, 450), [$−3$])
  lab(P(172, 450), [$−V_c$])
  lab(P(228, 450), [$−2$])
  lab(P(375, 450), [$−1$])
  lab(P(518, 450), [$0$])
  lab(P(305, 492), [Voltage of receiving plate])
  lab(P(305, 520), [measured from emitting plate])
  cetz.draw.content(P(58, 260), angle: 90deg, text(size: fig-font-size)[Current $I$])
})

// ---------------- Fig. 33-9 最大动能—频率图 ----------------
// 坐标取自扫描裁图 1450x830 px（y 向下），经 P() 换算；原图无坐标轴线，仅浅色方格背景。
#let fig-33-9() = fig-canvas(145, 83, {
  let P(x, y) = (x / 10, 83 - y / 10)
  let grid = (paint: rgb("#E2E2E2"), thickness: 0.6pt)
  for i in range(19) { cetz.draw.line(P(298 + i * 58.7, 58), P(298 + i * 58.7, 525), stroke: grid) }
  for i in range(9) { cetz.draw.line(P(298, 58 + i * 58.4), P(1355, 58 + i * 58.4), stroke: grid) }
  let thick = (paint: fig-ink, thickness: 1.5pt)
  cetz.draw.line(P(688, 525), P(1355, 78), stroke: thick)
  cetz.draw.line(P(655, 547), P(298, 785), stroke: (paint: fig-ink, dash: "dashed", thickness: 1.5pt))
  for c in ((910, 373), (937, 355), (1108, 241), (1167, 203)) {
    cetz.draw.circle(P(..c), radius: 0.7, fill: rgb("#FFFFFF"), stroke: fig-stroke)
  }
  // B：纵向线段
  cetz.draw.line(P(222, 527), P(222, 785), stroke: fig-stroke, mark: (start: ">", end: ">"))
  cetz.draw.line(P(208, 527), P(255, 527), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.line(P(208, 785), P(255, 785), stroke: (paint: fig-ink, dash: "dashed"))
  cetz.draw.rect(P(210, 680), P(234, 650), fill: rgb("#FFFFFF"), stroke: none)
  lab(P(222, 665), [B])
  for (y, t) in ((58, [4]), (172, [3]), (290, [2]), (407, [1]), (525, [0]), (645, [$−1$]), (762, [$−2$])) { lab(P(278, y), t) }
  for i in range(1, 10) { lab(P(413 + (i - 1) * 117.3, 545), [#i]) }
  lab(P(965, 580), [Frequency $nu$ in $10^14$ cycles/sec])
  cetz.draw.content(P(170, 400), angle: 90deg, text(size: fig-font-size)[Maximum kinetic energy $E_"el"$ \ in $10^(-19)$ joule])
})

// ---------------- Fig. 33-10 康普顿效应（两条：照片 + 径迹图 + 动量矢量图）----------------
// 径迹图与矢量图的坐标取自扫描裁图（850x640 px @200 dpi，y 向下），经 C() 换算；左侧云室照片为位图。
#let fig-33-10() = fig-canvas(61, 32, width: 460pt, {
  let sc = 460.0 / 61
  let C(x, y) = ((x + 500) / 20, 32 - y / 20)
  let L(..pts) = cetz.draw.line(..pts.pos().map(p => C(..p)), stroke: fig-stroke)
  let D(..pts) = cetz.draw.line(..pts.pos().map(p => C(..p)), stroke: (paint: fig-ink, dash: "dashed"))
  let DA(a, b) = cetz.draw.line(C(..a), C(..b), stroke: (paint: fig-ink, dash: "dashed"), mark: (end: ">", fill: fig-ink))
  let A(a, b) = cetz.draw.line(C(..a), C(..b), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  let W(pts, mk: false) = cetz.draw.line(..smooth-path(pts.map(p => C(..p))), stroke: fig-stroke, mark: if mk { (end: ">", fill: fig-ink) } else { none })
  let tx(p, body) = cetz.draw.content(C(..p), text(size: 6pt, weight: "bold")[#body])
  let pv(sub) = $arrow(p)_(#sub)$
  lab((1.6, 29.2), [(a)], size: 8pt)
  lab((1.6, 13), [(b)], size: 8pt)
  pic(13, 23.5, 13, "/books/pssc-physics-2e/figures/fig33-10a.png", sc)
  pic(13, 7.8, 13, "/books/pssc-physics-2e/figures/fig33-10b.png", sc)
  // (a) 径迹图
  L((105, 65), (105, 225)); L((111, 65), (111, 225))
  DA((185, 300), (185, 262)); D((185, 262), (185, 130))
  L((165, 128), (205, 128))
  W(((187, 125), (192, 85), (205, 62), (222, 45)), mk: true)
  DA((185, 130), (112, 225))
  W(((110, 226), (95, 215), (78, 195), (92, 187)), mk: true)
  tx((226, 95), [e#sub[1]]); tx((140, 152), [$gamma_2$]); tx((68, 242), [e#sub[2]])
  tx((250, 212), [gamma]); tx((250, 237), [ray]); tx((250, 262), [($gamma_1$)])
  // (a) 动量矢量
  D((441, 298), (441, 125)); L((441, 125), (441, 118))
  cetz.draw.line(C(441, 150), C(441, 118), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  A((441, 298), (510, 15))
  DA((508, 25), (447, 122))
  tx((405, 205), pv($gamma_1$)); tx((517, 180), pv($e_1$)); tx((440, 52), pv($gamma_2$))
  cetz.draw.line(C(-160, 325), C(800, 325), stroke: fig-stroke)
  // (b) 径迹图
  L((105, 385), (105, 545)); L((111, 385), (111, 545))
  DA((185, 610), (185, 570)); D((185, 570), (185, 412))
  L((165, 410), (205, 410))
  W(((187, 405), (192, 380), (205, 358), (222, 343)), mk: true)
  DA((185, 410), (112, 423))
  W(((110, 424), (95, 418), (78, 395), (66, 392)), mk: true)
  tx((226, 390), [e#sub[1]]); tx((138, 462), [$gamma_2$]); tx((68, 452), [e#sub[2]]); tx((205, 552), [$gamma_1$])
  // (b) 动量矢量
  D((441, 610), (441, 440))
  cetz.draw.line(C(441, 470), C(441, 427), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  A((441, 610), (512, 420))
  DA((512, 420), (443, 428))
  tx((415, 540), pv($gamma_1$)); tx((522, 525), pv($e_1$)); tx((480, 395), pv($gamma_2$))
})

// ---------------- Fig. 33-11 电子衍射与可见光边缘衍射（装置、曲线、两幅照片）----------------
// 线图坐标取自扫描：(a) 为 p.627 裁图 1220x660 px（200 dpi，y 向下）；(b) 为裁图 600x400 px；
// 经 A()/B() 换算到画布（1 单位 = 页面 3.75 px @100 dpi）。(c)(d) 为照片位图。
#let fig-33-11() = fig-canvas(200, 247, width: 400pt, {
  let sc = 400.0 / 200
  let A(x, y) = ((x + 180) / 7.5, 247 - (y + 10) / 7.5)
  let B(x, y) = ((x + 840) / 7.5, 247 - (y + 830) / 7.5)
  let Q(x, y) = ((x - 80) / 3.75, 247 - (y - 95) / 3.75)
  let ink-thin = fig-thin-stroke
  let ptA(pts) = pts.map(p => A(..p))
  let dd = (paint: fig-ink, dash: "dash-dotted", thickness: 0.5pt)
  let tx(p, body) = cetz.draw.content(p, text(size: 7pt, weight: "bold")[#body])
  lab(A(160, 72), [(a)], size: 8pt)
  // 障碍物（薄板）
  cetz.draw.line(..ptA(((228, 225), (462, 315), (458, 428), (228, 328))), close: true, stroke: fig-stroke)
  cetz.draw.line(..ptA(((228, 225), (232, 222), (466, 312), (462, 315))), close: true, fill: fig-ink, stroke: fig-stroke)
  // 光源：灯筒与底座
  cetz.draw.line(..ptA(((102, 435), (102, 525), (140, 525), (140, 435))), stroke: fig-stroke)
  cetz.draw.circle(A(120, 437), radius: (2.6, 1.0), stroke: fig-stroke)
  cetz.draw.line(..ptA(((95, 548), (95, 580), (145, 580), (145, 548), (120, 538))), close: true, stroke: fig-stroke)
  // 光线（虚线）
  cetz.draw.line(A(140, 435), A(462, 305), A(612, 255), stroke: dd)
  cetz.draw.line(A(140, 505), A(458, 410), A(840, 330), stroke: dd)
  // 障碍物后的阴影线
  for k in range(7) { cetz.draw.line(A(462, 372 + k * 8), A(500 + k * 12, 365 + k * 9), stroke: ink-thin) }
  // 屏：暗区 + 亮区（竖直明暗条纹）
  cetz.draw.line(..ptA(((598, 95), (1180, 258), (1180, 445), (598, 245))), close: true, stroke: fig-stroke)
  cetz.draw.line(..ptA(((598, 95), (845, 170), (845, 335), (598, 245))), close: true, fill: rgb("#444444"), stroke: none)
  cetz.draw.line(A(628, 247), A(840, 172), stroke: (paint: rgb("#FFFFFF"), dash: "dash-dotted", thickness: 0.5pt))
  let xs = (858, 870, 888, 903, 918, 930, 945, 956, 967, 976, 985, 993, 1000, 1006, 1013, 1019, 1025, 1031, 1038)
  for x in xs {
    let yt = 170 + (x - 845) * 88 / 335
    let yb = 335 + (x - 845) * 110 / 335
    cetz.draw.line(A(x, yt), A(x, yb), stroke: (paint: fig-ink, thickness: 0.5pt))
  }
  // 标注
  tx(A(485, 77), [screen]); cetz.draw.line(A(515, 90), A(560, 112), A(597, 125), stroke: ink-thin, mark: (end: ">", fill: fig-ink))
  tx(A(836, 80), [region of shadows]); cetz.draw.line(A(805, 102), A(765, 142), stroke: ink-thin)
  tx(A(250, 175), [obstacle]); cetz.draw.line(A(278, 190), A(295, 243), stroke: ink-thin, mark: (end: ">", fill: fig-ink))
  tx(A(1052, 157), [region of light]); cetz.draw.line(A(1022, 175), A(1015, 235), stroke: ink-thin, mark: (end: ">", fill: fig-ink))
  tx(A(118, 378), [light source]); cetz.draw.line(A(100, 392), A(103, 430), stroke: ink-thin, mark: (end: ">", fill: fig-ink))
  // (b) 强度曲线
  tx(Q(665, 510), [light-intensity pattern]); tx(Q(665, 523), [expected on the screen])
  lab(Q(552, 568), [(b)], size: 7pt)
  cetz.draw.line(B(228, 75), B(228, 355), stroke: fig-stroke)
  cetz.draw.line(B(45, 355), B(565, 355), stroke: fig-stroke)
  let bp = ((68, 350), (150, 342), (200, 332), (228, 315), (255, 254), (275, 200), (295, 136), (305, 129), (320, 138), (335, 188), (350, 213), (365, 195), (386, 161), (400, 175), (413, 208), (425, 190), (436, 167), (447, 185), (456, 201), (466, 190), (475, 173), (483, 190), (491, 199), (499, 185), (506, 176), (514, 188), (521, 195), (530, 185))
  cetz.draw.line(..smooth-path(bp.map(p => B(..p)), samples: 6), stroke: (paint: fig-ink, thickness: 1.4pt))
  // (c)(d) 照片
  lab(Q(333, 755), [(c)], size: 8pt)
  lab(Q(665, 755), [(d)], size: 8pt)
  pic(67.5, 247 - (895 - 95) / 3.75, 80, "/books/pssc-physics-2e/figures/fig33-11c.png", sc)
  pic(156, 247 - (895 - 95) / 3.75, 80, "/books/pssc-physics-2e/figures/fig33-11d.png", sc)
})

// ---------------- Fig. 33-12 双棱镜干涉（光与电子，各含照片）----------------
// 线图坐标取自扫描 p.628 的 200 dpi 裁图：(a) 上部 640x710（Aa），(a) 下部/屏 460x360（Cc），(b) 640x510（Bb）；
// 画布 1 单位 = 页面 3.35 px @100 dpi。干涉条纹照片为位图。
#let fig-33-12() = fig-canvas(200, 236, width: 420pt, {
  let sc = 420.0 / 200
  let Q(x, y) = ((x - 130) / 3.35, 236 - (y - 90) / 3.35)
  let Aa(x, y) = (x / 6.7, 236 - y / 6.7)
  let Cc(x, y) = ((x + 180) / 6.7, 236 - (y + 560) / 6.7)
  let Bb(x, y) = (x / 6.7, 236 - (y + 900) / 6.7)
  let tx(p, body) = cetz.draw.content(p, text(size: 6.5pt, weight: "bold")[#body])
  let ray = (paint: fig-ink, dash: "dashed", thickness: 0.4pt)
  let polyl(f, pts, st: fig-stroke, fill: none) = cetz.draw.line(..pts.map(p => f(..p)), close: true, stroke: st, fill: fill)
  let polyo(f, pts, st: fig-stroke) = cetz.draw.line(..pts.map(p => f(..p)), stroke: st)
  let thick = (paint: fig-ink, thickness: 1.4pt)
  // ---------- (a)
  tx(Aa(318, 35), [(a)])
  tx(Aa(95, 95), [$S_1$°]); tx(Aa(95, 143), [S°])
  polyl(Aa, ((326, 102), (331, 118), (331, 172), (328, 183), (322, 143)))
  polyl(Aa, ((542, 67), (549, 67), (549, 212), (542, 212)))
  polyo(Aa, ((110, 93), (325, 105), (540, 115)), st: ray)
  polyo(Aa, ((110, 93), (325, 140), (540, 188)), st: ray)
  polyo(Aa, ((110, 143), (325, 112), (540, 112)), st: ray)
  polyo(Aa, ((110, 143), (325, 145), (540, 185)), st: ray)
  tx(Aa(95, 297), [$S_1$°]); tx(Aa(95, 347), [S°]); tx(Aa(95, 402), [$S_2$°])
  polyl(Aa, ((326, 312), (331, 328), (331, 372), (328, 385), (322, 347)))
  polyl(Aa, ((542, 275), (549, 275), (549, 415), (542, 415)))
  polyo(Aa, ((110, 297), (325, 320), (540, 305)), st: ray)
  polyo(Aa, ((110, 297), (325, 345), (540, 380)), st: ray)
  polyo(Aa, ((110, 402), (325, 385), (540, 308)), st: ray)
  polyo(Aa, ((110, 402), (325, 355), (540, 378)), st: ray)
  tx(Aa(440, 418), [region of]); tx(Aa(440, 445), [overlap])
  cetz.draw.line(Aa(497, 425), Aa(542, 352), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  // 灯、玻璃双棱镜（片状）、屏
  polyl(Aa, ((70, 528), (190, 508), (203, 520), (196, 535), (105, 552), (68, 562)))
  polyo(Aa, ((95, 545), (170, 530)), st: fig-thin-stroke)
  polyo(Aa, ((70, 560), (210, 650)), st: ray)
  polyo(Aa, ((120, 550), (300, 640)), st: ray)
  polyl(Cc, ((30, 38), (155, 13), (155, 100), (32, 125)))
  for k in range(4) { polyo(Cc, ((55 + k * 25, 100 - k * 5), (70 + k * 25, 55 - k * 5)), st: fig-thin-stroke) }
  polyl(Cc, ((165, 95), (385, 48), (383, 238), (172, 318)))
  polyl(Cc, ((190, 138), (358, 108), (358, 185), (192, 215)), st: (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
  polyl(Cc, ((192, 172), (358, 135), (360, 210), (195, 258)), st: (paint: fig-ink, dash: "dash-dotted", thickness: 0.6pt))
  cetz.draw.line(Cc(165, 193), Cc(262, 187), stroke: (paint: fig-ink, dash: "dotted"), mark: (end: ">", fill: fig-ink))
  tx(Cc(70, 238), [region of]); tx(Cc(70, 262), [overlap])
  cetz.draw.line(Cc(118, 232), Cc(165, 195), stroke: fig-thin-stroke)
  // ---------- (b)
  tx(Bb(315, 40), [(b)])
  tx(Bb(100, 57), [electron]); tx(Bb(100, 82), [gun])
  cetz.draw.line(Bb(135, 90), Bb(148, 105), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  polyl(Bb, ((65, 125), (190, 115), (195, 150), (75, 160)), st: fig-stroke)
  cetz.draw.line(..smooth-path(((65, 130), (28, 150), (22, 250), (35, 360), (70, 420)).map(p => Bb(..p))), stroke: fig-stroke)
  tx(Bb(85, 208), [filament]); tx(Bb(105, 235), [$−$20,000 V])
  // 狭缝屏、静电双棱镜的丝线与电场线
  polyo(Bb, ((212, 90), (212, 380)), st: thick)
  polyo(Bb, ((218, 90), (218, 380)))
  polyo(Bb, ((340, 70), (340, 270)))
  polyo(Bb, ((345, 70), (345, 270)))
  polyo(Bb, ((218, 182), (335, 160)), st: thick)
  polyo(Bb, ((218, 245), (360, 200)), st: thick)
  polyl(Bb, ((215, 285), (345, 255), (345, 265), (215, 297)))
  for x in (232, 262, 300, 330) { polyo(Bb, ((x, 150), (x - 4, 220), (x, 290)), st: (paint: fig-ink, dash: "dashed", thickness: 0.5pt)) }
  // 电池与接线
  polyl(Bb, ((115, 345), (140, 328), (205, 336), (188, 348)))
  polyl(Bb, ((115, 345), (188, 348), (188, 435), (118, 395)))
  cetz.draw.line(..smooth-path(((215, 178), (195, 240), (160, 300), (135, 322)).map(p => Bb(..p))), stroke: fig-stroke)
  cetz.draw.line(..smooth-path(((212, 290), (190, 305), (170, 335), (160, 352)).map(p => Bb(..p))), stroke: fig-stroke)
  tx(Bb(122, 316), [$−$]); tx(Bb(182, 350), [$+$])
  // 屏与重叠区
  polyl(Bb, ((360, 232), (578, 182), (572, 445), (362, 465)))
  polyl(Bb, ((388, 285), (555, 248), (555, 325), (390, 360)), st: (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
  polyl(Bb, ((390, 318), (555, 275), (556, 352), (392, 395)), st: (paint: fig-ink, dash: "dash-dotted", thickness: 0.6pt))
  cetz.draw.line(Bb(372, 352), Bb(460, 335), stroke: (paint: fig-ink, dash: "dotted"), mark: (end: ">", fill: fig-ink))
  tx(Bb(270, 395), [region of]); tx(Bb(270, 420), [overlap])
  cetz.draw.line(Bb(335, 400), Bb(358, 380), stroke: fig-thin-stroke)
  // 照片
  pic((735 - 130) / 3.35, 236 - (294 - 90) / 3.35, 36, "/books/pssc-physics-2e/figures/fig33-12a.png", sc)
  pic((737 - 130) / 3.35, 236 - (737 - 90) / 3.35, 37.5, "/books/pssc-physics-2e/figures/fig33-12b.png", sc)
})

// ---------------- Fig. 33-13a 氦原子束光栅干涉实验构想 ----------------
// 坐标取自扫描 p.629 裁图 1120x570 px（200 dpi，y 向下），经 P() 换算。
#let fig-33-13a() = fig-canvas(112, 57, {
  let P(x, y) = (x / 10, 57 - y / 10)
  let L(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-stroke)
  let T(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke)
  let DD = (paint: fig-ink, dash: "dash-dotted", thickness: 0.5pt)
  cetz.draw.rect(P(8, 562), P(1112, 8), radius: 3, fill: rgb("#F2F2F2"), stroke: none)
  // 源盒
  cetz.draw.line(P(212, 283), P(238, 279), P(238, 358), P(212, 358), close: true, stroke: fig-stroke)
  L((140, 300), (212, 283)); L((140, 358), (212, 358)); L((140, 300), (140, 358))
  cetz.draw.circle(P(226, 320), radius: 0.35, fill: fig-ink, stroke: none)
  // 带孔屏
  cetz.draw.line(P(297, 180), P(385, 127), P(335, 425), P(297, 470), close: true, fill: rgb("#FFFFFF"), stroke: fig-stroke)
  cetz.draw.rect(P(347, 350), P(358, 337), stroke: fig-stroke)
  // 光束与到晶体的三条衍射束
  cetz.draw.line(P(238, 345), P(350, 345), P(782, 318), stroke: DD)
  for (a, b) in (((377, 185), (782, 315)), ((355, 207), (782, 316)), ((320, 235), (782, 317))) {
    cetz.draw.line(P(..a), P(..b), stroke: DD)
    cetz.draw.line(P(a.at(0) + 4, a.at(1) + 6), P(..b), stroke: DD)
  }
  for c in ((377, 185), (355, 207), (320, 235)) { cetz.draw.circle(P(..c), radius: 0.4, fill: fig-ink, stroke: none) }
  // 晶体（光栅）与支杆
  cetz.draw.line(P(783, 262), P(810, 255), P(818, 335), P(790, 360), close: true, stroke: fig-stroke)
  for k in range(5) { cetz.draw.line(P(789 + k * 5, 266 - k), P(795 + k * 5, 352 - k * 3), stroke: fig-thin-stroke) }
  cetz.draw.line(P(795, 350), P(830, 366), P(832, 382), P(796, 364), close: true, stroke: fig-stroke)
  // 标注与量测线
  lab(P(545, 200), text(weight: "bold")[$sin theta = lambda / d$])
  cetz.draw.line(P(500, 192), P(478, 205), P(458, 225), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  cetz.draw.line(P(430, 250), P(458, 215), stroke: (paint: fig-ink, dash: "dashed"), mark: (start: ">", end: ">"))
})

// ---------------- Fig. 33-13b 实际高真空腔中的氦束实验 ----------------
// 坐标取自扫描 p.629 裁图 1170x590 px（200 dpi，y 向下），经 P() 换算。
#let fig-33-13b() = fig-canvas(117, 59, {
  let P(x, y) = (x / 10, 59 - y / 10)
  let L(..pts) = cetz.draw.line(..pts.pos().map(p => P(..p)), stroke: fig-stroke)
  let DD = (paint: fig-ink, dash: "dash-dotted", thickness: 0.5pt)
  cetz.draw.rect(P(8, 580), P(1162, 8), radius: 3, fill: rgb("#F2F2F2"), stroke: none)
  // 源盒与狭缝板
  cetz.draw.line(P(75, 290), P(155, 285), P(155, 335), P(75, 345), close: true, stroke: fig-stroke)
  cetz.draw.line(P(170, 283), P(200, 270), P(198, 350), P(155, 385), close: true, fill: rgb("#FFFFFF"), stroke: fig-stroke)
  // 入射束与晶体
  cetz.draw.line(P(180, 332), P(430, 372), stroke: DD)
  cetz.draw.line(P(388, 383), P(435, 370), P(480, 375), P(468, 390), close: true, fill: rgb("#FFFFFF"), stroke: fig-stroke)
  cetz.draw.line(P(388, 383), P(468, 390), P(468, 418), P(388, 410), close: true, fill: rgb("#FFFFFF"), stroke: fig-stroke)
  L((435, 355), (435, 370)); L((412, 412), (425, 425))
  // 反射束：各方向衍射束到屏
  for (a, b) in (((470, 376), (1008, 187)), ((470, 376), (985, 245)), ((470, 376), (1012, 258)), ((470, 376), (1040, 268)), ((470, 378), (1035, 278)), ((470, 380), (1030, 290))) {
    cetz.draw.line(P(..a), P(..b), stroke: DD)
  }
  // 屏（右侧竖板）与点
  cetz.draw.line(P(968, 120), P(1062, 128), P(1065, 320), P(970, 285), close: true, fill: rgb("#FFFFFF"), stroke: fig-stroke)
  cetz.draw.line(P(1062, 128), P(1068, 126), P(1068, 322), P(1065, 320), stroke: fig-stroke)
  for c in ((1008, 187), (985, 245), (1012, 258)) { cetz.draw.circle(P(..c), radius: 0.4, fill: fig-ink, stroke: none) }
  lab(P(948, 233), text(weight: "bold")[A])
  lab(P(1085, 282), text(weight: "bold")[B])
  lab(P(990, 345), text(weight: "bold")[$sin theta = lambda / d$])
  cetz.draw.line(..smooth-path(((935, 330), (920, 305), (938, 285)).map(p => P(..p))), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  cetz.draw.line(P(905, 265), P(940, 285), stroke: (paint: fig-ink, dash: "dashed"), mark: (start: ">", end: ">"))
})

// ---------------- Fig. 33-13c 氦束反射强度曲线 ----------------
// 坐标取自扫描 p.630 裁图 620x940 px（200 dpi，y 向下），经 P() 换算。原图为 Estermann–Stern 德文记录图：
// 左侧框线、右侧 cm 刻度轴、中央峰曲线与两侧圆点、底部 −20°…20° 刻度，及 Angle θ／Intensity／Ausschlag 文字。
#let fig-33-13c() = fig-canvas(62, 94, width: 55%, {
  let P(x, y) = (x / 10, 94 - y / 10)
  let it(body) = text(size: fig-font-size, style: "italic")[#body]
  cetz.draw.line(P(22, 10), P(22, 880), P(497, 880), P(497, 10), stroke: fig-thin-stroke)
  // 右侧刻度
  for (y, t) in ((38, [35]), (158.5, [30]), (279, [25]), (399.5, [20]), (520, [15]), (640.5, [10]), (761, [5])) {
    cetz.draw.line(P(497, y), P(480, y), stroke: fig-thin-stroke)
    cetz.draw.content(P(515, y), it(t))
  }
  for k in range(0, 35) {
    let y = 38 + k * 24.1
    if y < 878 { cetz.draw.line(P(497, y), P(488, y), stroke: fig-thin-stroke) }
  }
  cetz.draw.content(P(520, 14), it([cm]))
  // 底部刻度
  for (x, t) in ((22, [$−20°$]), (140, [$−10°$]), (262, [$0°$]), (380, [$10°$]), (487, [$20°$])) {
    cetz.draw.line(P(x, 880), P(x, 868), stroke: fig-thin-stroke)
    cetz.draw.content(P(x, 893), it(t))
  }
  for k in range(0, 40) {
    let x = 22 + k * 12.0
    if x < 497 { cetz.draw.line(P(x, 880), P(x, 874), stroke: fig-thin-stroke) }
  }
  // 中央峰与实验点
  let peak = ((227, 830), (234, 769), (238, 664), (242, 559), (247, 350), (251, 193), (254, 100), (258, 62), (262, 50), (266, 62), (269, 140), (273, 245), (277, 350), (279, 454), (281, 559), (283, 664), (285, 769), (290, 830))
  cetz.draw.line(..smooth-path(peak.map(p => P(..p)), samples: 8), stroke: (paint: fig-ink, thickness: 1.2pt))
  let dots = ((45, 834), (57, 815), (68, 795), (80, 773), (93, 744), (103, 734), (117, 728), (128, 732), (140, 736), (152, 754), (164, 788), (176, 824), (188, 843), (200, 849), (211, 851), (234, 743), (247, 345), (262, 52), (273, 233), (283, 760), (307, 851), (318, 852), (330, 845), (342, 827), (354, 798), (366, 770), (378, 747), (390, 727), (403, 723), (414, 731), (425, 748), (438, 770), (449, 787), (461, 811), (473, 833))
  for d in dots { cetz.draw.circle(P(..d), radius: 0.25, fill: fig-ink, stroke: none) }
  // 箭头（指向 ±12° 处）
  cetz.draw.line(P(118, 874), P(118, 846), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  cetz.draw.line(P(397, 874), P(397, 846), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  // 文字
  cetz.draw.content(P(52, 40), text(size: fig-font-size, style: "italic")[#underline[XVI]])
  cetz.draw.content(P(135, 63), it([Direkter Strahl 370 cm.]))
  cetz.draw.content(P(535, 420), angle: 90deg, it([Ausschlag]))
  cetz.draw.content(P(572, 420), angle: 90deg, text(size: fig-font-size, weight: "bold")[Intensity])
  cetz.draw.content(P(240, 915), text(size: fig-font-size, weight: "bold")[Angle $theta$])
  cetz.draw.content(P(270, 940), text(size: fig-font-size)[Beugung von He an LiF, 295° K,])
})

// ---------------- Fig. 33-14a 中子束在可转动晶体上的干涉（三幅）----------------
#let fig-33-14a() = fig-canvas(1500, 330, {
  import cetz.draw: *
  let P(x, y) = (x, 330 - y)
  let slab(ox, oy) = {
    let Q(x, y) = P(x + ox, y + oy)
    // 上转轴杆
    line(Q(310, 168), Q(316, 144), stroke: fig-stroke * 1.6)
    // 薄片：顶面、前面、右侧面
    line(Q(215, 190), Q(240, 165), Q(380, 165), Q(335, 190), close: true, stroke: fig-stroke, fill: white)
    line(Q(215, 190), Q(335, 190), Q(335, 210), Q(215, 210), close: true, stroke: fig-stroke, fill: white)
    line(Q(335, 190), Q(380, 165), Q(380, 185), Q(335, 210), close: true, stroke: fig-stroke, fill: white)
    // 下转轴杆
    line(Q(290, 225), Q(296, 258), stroke: fig-stroke * 1.6)
    line(Q(302, 222), Q(308, 255), stroke: fig-stroke * 1.6)
    circle(Q(299, 258), radius: 7, stroke: fig-stroke)
  }
  let beam(a, b) = line(P(..a), P(..b), stroke: (paint: fig-ink, dash: "dash-dotted"), mark: (end: ">", fill: fig-ink))
  // 左：束穿过
  beam((135, 35), (460, 310))
  slab(0, 0)
  // 中：束被反射
  beam((575, 15), (752, 188))
  beam((752, 188), (915, 45))
  slab(440, 5)
  // 右：束穿过
  beam((1030, 15), (1370, 305))
  slab(900, 10)
})

// ---------------- Fig. 33-14b 两层原子面反射与额外路程差 ----------------
#let fig-33-14b() = fig-canvas(1320, 340, {
  import cetz.draw: *
  let P(x, y) = (x, 340 - y)
  let hv = (paint: fig-ink, dash: "dash-dotted", thickness: 0.4pt)
  let bm(a, b) = line(P(..a), P(..b), stroke: fig-stroke * 1.5, mark: (end: ">", fill: fig-ink))
  let wf(a, b) = line(P(..a), P(..b), stroke: hv)
  // 左幅
  rect(P(30, 178), P(555, 300), stroke: none, fill: rgb("#E8E8E8"))
  line(P(15, 178), P(550, 178), stroke: fig-stroke)
  line(P(20, 268), P(550, 268), stroke: fig-stroke)
  bm((20, 92), (253, 177)); bm((253, 177), (530, 78))
  bm((15, 180), (255, 266)); bm((260, 266), (560, 155))
  wf((70, 95), (40, 192)); wf((165, 130), (132, 228))
  wf((345, 145), (379, 239)); wf((440, 110), (474, 204)); wf((530, 78), (564, 172))
  wf((255, 178), (228, 268)); wf((255, 178), (292, 262))
  content(P(100, 155), text(size: fig-font-size)[$theta$])
  line(P(553, 178), P(553, 268), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  content(P(545, 228), text(size: fig-font-size)[*d*])
  // 右幅
  rect(P(625, 172), P(1115, 300), stroke: none, fill: rgb("#E8E8E8"))
  line(P(605, 172), P(1115, 172), stroke: fig-stroke)
  line(P(625, 268), P(1115, 268), stroke: fig-stroke)
  bm((655, 48), (853, 169)); bm((855, 170), (1105, 10))
  bm((610, 120), (856, 266)); bm((860, 266), (1150, 78))
  wf((690, 62), (640, 150)); wf((770, 112), (725, 205))
  wf((935, 120), (990, 205)); wf((1020, 65), (1075, 150)); wf((1100, 15), (1150, 80))
  wf((855, 172), (822, 268)); wf((855, 172), (895, 252))
  content(P(780, 158), text(size: fig-font-size)[$theta$])
  line(P(1130, 172), P(1130, 268), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  content(P(1122, 225), text(size: fig-font-size)[*d*])
  line(P(876, 258), P(886, 300), P(900, 312), stroke: fig-thin-stroke)
  content(P(935, 318), text(size: fig-font-size)[*d* sin $theta$])
})

// ---------------- Fig. 33-14c 中子衍射装置与计数曲线 ----------------
#let fig-33-14c() = fig-canvas(1360, 620, {
  import cetz.draw: *
  let P(x, y) = (x, 620 - y)
  let t(x, y, s, ..a) = content(P(x, y), text(size: fig-font-size, ..a)[#s])
  let gray = rgb("#D4D4D4")
  // 灰色弯箭头
  bezier(P(805, 312), P(920, 262), P(850, 312), P(890, 290), stroke: (paint: gray, thickness: 5pt), mark: (end: ">", fill: gray, stroke: gray))
  bezier(P(285, 475), P(1055, 510), P(420, 600), P(800, 590), stroke: (paint: gray, thickness: 6pt), mark: (end: ">", fill: gray, stroke: gray))
  // 源
  line(P(14, 322), P(70, 340), stroke: fig-stroke * 2)
  line(P(70, 288), P(105, 273), P(125, 285), P(122, 322), P(98, 338), P(70, 322), close: true, stroke: fig-stroke, fill: white)
  line(P(70, 288), P(98, 303), P(122, 285), stroke: fig-stroke)
  line(P(98, 303), P(98, 338), stroke: fig-stroke)
  line(P(40, 268), P(124, 283), stroke: fig-thin-stroke)
  // 束
  for d in (-3, 3) {
    line(P(125, 305 + d), P(265, 362 + d), stroke: (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
    line(P(268, 362 + d), P(625, 190 + d), stroke: (paint: fig-ink, dash: "dashed", thickness: 0.5pt))
  }
  // 晶体
  line(P(200, 383), P(270, 357), P(335, 350), P(265, 378), close: true, stroke: fig-stroke, fill: white)
  line(P(200, 383), P(265, 378), P(335, 350), P(335, 372), P(265, 405), P(200, 410), close: true, stroke: fig-stroke, fill: white)
  line(P(265, 378), P(265, 405), stroke: fig-stroke)
  line(P(228, 412), P(255, 395), stroke: fig-stroke * 1.8)
  circle(P(228, 412), radius: 7, stroke: fig-stroke)
  line(P(255, 400), P(262, 462), stroke: fig-stroke)
  line(P(270, 400), P(272, 462), stroke: fig-stroke)
  // 刻度弧
  let arcpts(r, n) = range(n + 1).map(i => {
    let a = (55 + 70 * i / n) * 1deg
    P(270 + r * calc.cos(a), 360 + r * calc.sin(a))
  })
  line(..arcpts(112, 14), stroke: fig-stroke)
  line(..arcpts(88, 14), stroke: fig-stroke)
  line(P(214, 453), P(231, 465), stroke: fig-stroke)
  line(P(326, 453), P(309, 465), stroke: fig-stroke)
  for i in range(1, 6) {
    let a = (60 + 10 * i) * 1deg
    line(P(270 + 88 * calc.cos(a), 360 + 88 * calc.sin(a)), P(270 + 96 * calc.cos(a), 360 + 96 * calc.sin(a)), stroke: fig-thin-stroke)
  }
  t(200, 360, [$theta$])
  line(P(222, 352), P(222, 372), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  t(425, 382, [crystal])
  line(P(335, 374), P(385, 382), stroke: fig-thin-stroke, mark: (start: ">", fill: fig-ink))
  // 探测器
  line(P(590, 112), P(645, 88), P(710, 190), P(660, 232), P(625, 220), close: true, stroke: fig-stroke, fill: white)
  line(P(600, 118), P(640, 100), P(695, 190), P(662, 218), stroke: fig-thin-stroke)
  t(515, 48, [neutron])
  t(515, 102, [detector])
  line(P(568, 102), P(592, 105), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  // 计数器
  rect(P(668, 285), P(795, 337), stroke: fig-stroke, fill: white)
  for x in (700, 727, 753, 779) { circle(P(x, 311), radius: 8, stroke: fig-thin-stroke) }
  line(P(668, 232), P(700, 252), P(715, 275), stroke: fig-thin-stroke)
  t(675, 372, [counter])
  line(P(715, 360), P(745, 340), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  // 曲线图
  let gx = 1028
  for (yy, s) in ((20, [5000]), (105, [4000]), (190, [3000]), (275, [2000]), (360, [1000])) {
    line(P(gx, yy), P(1185, yy), stroke: fig-thin-stroke)
    t(985, yy, s)
  }
  line(P(gx, 440), P(gx, 20), stroke: fig-stroke)
  line(P(955, 440), P(1200, 440), stroke: fig-stroke)
  line(P(1100, 440), P(1100, 20), stroke: fig-thin-stroke)
  line(P(1170, 440), P(1170, 20), stroke: fig-thin-stroke)
  line(P(1032, 440), P(1032, 446), stroke: fig-thin-stroke)
  t(1032, 452, [9°]); t(1100, 452, [10°]); t(1170, 452, [11°])
  t(1090, 478, [Glancing Angle $theta$])
  content(P(942, 230), angle: 90deg, text(size: fig-font-size)[Neutrons / 20 Seconds])
  line(..smooth-path(((1010, 437.5), (1038, 435.5), (1054, 433), (1064, 430), (1073, 427), (1083, 407), (1087, 368), (1088, 349), (1090, 289), (1091, 229), (1092, 199), (1093, 169), (1094, 140), (1095, 110), (1097, 80), (1098, 50), (1100, 22), (1102, 50), (1103, 80), (1105, 140), (1107, 169), (1109, 229), (1112, 259), (1115, 349), (1120, 387), (1124, 407), (1132, 417), (1140, 423), (1148, 427), (1160, 431), (1166, 434), (1182, 435.5), (1200, 437.5)).map(p => P(..p)), samples: 3), stroke: fig-stroke * 1.4)
})
