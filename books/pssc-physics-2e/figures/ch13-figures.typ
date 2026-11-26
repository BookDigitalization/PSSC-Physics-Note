// Ch.13 (Refraction) CeTZ 线条图 —— 扫描页 p.220–p.240。
// 线条图／光路／折射示意图一律矢量重绘；照片／写实插图另存 fig13-*.png（见章文件）。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定颜色／线宽／字号。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let rot = rotate
#let shade = rgb("#E8E8E8")
#let gridcol = rgb("#D8D8D8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let dashthin = (paint: rgb("#888888"), dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 椭圆（采样折线，规避 CeTZ 0.4.2 ellipse API 差异）。
#let ellip(c, rx, ry) = {
  let pts = ()
  for i in range(0, 37) {
    let a = i * 360deg / 36
    pts = pts + ((c.at(0) + rx * calc.cos(a), c.at(1) + ry * calc.sin(a)),)
  }
  cetz.draw.line(..pts, close: true, stroke: fig-stroke, fill: white)
}

// 玻璃区域短斜线（阴影线）：沿直线 (x0,y0)->(x1,y1) 均布。
#let hatch(x0, y0, x1, y1, n: 12, len: 1.8) = {
  for i in range(0, n + 1) {
    let t = i / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    cetz.draw.line((px, py), (px + len * 0.5, py + len), stroke: fig-thin-stroke)
  }
}

// 平行／会聚／发散光束：p0a,p0b 为入射端上、下缘，p1a,p1b 为出射端上、下缘。
// 上、下缘画小箭头标记对应边（照原书）；其余为细线。
#let beam(p0a, p0b, p1a, p1b, n: 9) = {
  for i in range(0, n) {
    let t = i / (n - 1)
    let a = (p0a.at(0) + (p0b.at(0) - p0a.at(0)) * t, p0a.at(1) + (p0b.at(1) - p0a.at(1)) * t)
    let b = (p1a.at(0) + (p1b.at(0) - p1a.at(0)) * t, p1a.at(1) + (p1b.at(1) - p1a.at(1)) * t)
    if i == 0 or i == n - 1 {
      cetz.draw.line(a, b, stroke: fig-thin-stroke, mark: (end: ">"))
    } else {
      cetz.draw.line(a, b, stroke: fig-thin-stroke)
    }
  }
}

// 双凸透镜（浅色填充）：中心 xc，中心 y=yc，半高 h，最大半厚 t。
#let lens(xc, yc, h, t) = {
  cetz.draw.bezier((xc, yc + h), (xc, yc - h), (xc + t * 1.6, yc + h * 0.55), (xc + t * 1.6, yc - h * 0.55), stroke: fig-stroke, fill: shade)
  cetz.draw.bezier((xc, yc - h), (xc, yc + h), (xc - t * 1.6, yc - h * 0.55), (xc - t * 1.6, yc + h * 0.55), stroke: fig-stroke, fill: shade)
  cetz.draw.line((xc, yc - h), (xc, yc + h), stroke: fig-thin-stroke)
}

// 焦距括弧（两端箭头，中间标 f）。
#let flabel(x0, x1, y, txt: [f]) = {
  cetz.draw.line((x0, y), (x1, y), stroke: fig-thin-stroke, mark: (start: ">", end: ">"))
  cetz.draw.line((x0, y - 1), (x0, y + 1), stroke: fig-thin-stroke)
  cetz.draw.line((x1, y - 1), (x1, y + 1), stroke: fig-thin-stroke)
  cetz.draw.content(((x0 + x1) / 2, y + 1.6), text(size: fig-font-size)[#txt])
}

// ===========================================================================
// Fig. 13-3 (p.223) Graph of r versus i —— air 直线、water 虚线、glass 实线带实验点。
// 横轴 Angle of Incidence i：0°…90°（每 10°）；纵轴 Angle of Refraction r：0°…50°（每 10°）。
// ===========================================================================
#let fig-13-3() = fig-canvas(140, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.223 @200dpi 裁图（rect 250,180,1650,940），px 经 k 换算；
  // i：0°→x=150，90°→x=1257；r：0°→y=650，50°→y=40。
  let k = 0.1
  let P(x, y) = (x * k, 76 - y * k)
  let gx(i) = 150 + i * 12.3
  let gy(r) = 650 - r * 12.2
  rect(P(15, 10), P(1390, 745), fill: shade, stroke: none)
  // 白色网格（扫描无坐标轴箭头）
  for i in range(0, 91, step: 10) { line(P(gx(i), gy(0)), P(gx(i), gy(50)), stroke: 0.5pt + white) }
  for r in range(0, 51, step: 10) { line(P(gx(0), gy(r)), P(gx(90), gy(r)), stroke: 0.5pt + white) }
  for i in range(0, 91, step: 10) { lab(P(gx(i) + 4, 668), [#(str(i) + "°")]) }
  for r in range(0, 51, step: 10) { lab(P(120, gy(r)), [#(str(r) + "°")]) }
  lab(P(700, 712), [Angle of Incidence $i$])
  lab(P(60, 330), rot(90deg, text(size: fig-font-size)[Angle of Refraction $r$]))
  // air：45° 直线
  line(P(gx(0), gy(0)), P(gx(50), gy(50)), stroke: fig-stroke)
  lab(P(685, 70), [air])
  // water：虚线（折射率 1.33 的正弦定律曲线）
  let water = ()
  for i in range(0, 91, step: 5) {
    water.push(P(gx(i), gy(calc.asin(calc.sin(i * 1deg) / 1.33).deg())))
  }
  line(..water, stroke: dashy)
  lab(P(1052, 62), [water])
  // glass：实线带实验点（点位按扫描）
  // 点值取 Table 1（原图点位按扫描目测约低 1°，如 10° 处约 5.6°，属绘图精度，不照录；见 REVISIONS 第十五节）
  let glass = ((0, 0), (10, 6.7), (20, 13.3), (30, 19.6), (40, 25.2), (50, 30.7), (60, 35.1), (70, 38.6), (80, 40.6), (90, 41.8))
  line(..glass.map(p => P(gx(p.at(0)), gy(p.at(1)))), stroke: fig-stroke)
  for p in glass.slice(1, 9) {
    circle(P(gx(p.at(0)), gy(p.at(1))), radius: 0.7, stroke: none, fill: fig-ink)
  }
  lab(P(1072, 198), [glass])
})

// ===========================================================================
// Fig. 13-4 (p.224) Graph of i/r versus i —— air to glass 实线、air to water 虚线。
// 横轴 0°…90°；纵轴 0…2.0（每 0.2）。
// ===========================================================================
#let fig-13-4() = fig-canvas(140, 76, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.224 @200dpi 裁图（rect 250,180,1650,940），px 经 k 换算；
  // i：0°→x=135，90°→x=1250；i/r：0→y=632，2.0→y=40。
  let k = 0.1
  let P(x, y) = (x * k, 76 - y * k)
  let gx(i) = 135 + i * 12.39
  let gy(v) = 632 - v * 296
  let th = 1.2pt + fig-ink
  rect(P(10, 10), P(1390, 735), fill: shade, stroke: none)
  for i in range(0, 91, step: 10) { line(P(gx(i), gy(0)), P(gx(i), gy(2)), stroke: 0.5pt + white) }
  for v in range(0, 11) { line(P(gx(0), gy(v / 5)), P(gx(90), gy(v / 5)), stroke: 0.5pt + white) }
  for i in range(0, 91, step: 10) { lab(P(gx(i), 668), [#(str(i) + "°")]) }
  let ylab = ("0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4", "1.6", "1.8", "2.0")
  for (j, t) in ylab.enumerate() { lab(P(100, gy(j / 5)), [#t]) }
  lab(P(690, 705), [Angle of Incidence $i$])
  lab(P(62, 340), rot(90deg, text(size: fig-font-size)[$i \/ r$]))
  // 两条短参考横线：1.5（至约 45°）、1.33（实线段自约 14°）
  line(P(gx(0), 188), P(700, 188), stroke: th)
  line(P(gx(0), 237), P(gx(13), 237), stroke: (paint: fig-ink, thickness: 1.2pt, dash: "dashed"))
  line(P(310, 237), P(603, 237), stroke: th)
  // air to glass 实曲线（n = 1.50，至 80°）
  let ag = ()
  for i in range(0, 81, step: 4) {
    let r = if i == 0 { 1.5 } else { i / calc.asin(calc.sin(i * 1deg) / 1.5).deg() }
    ag.push(P(gx(i), gy(r)))
  }
  line(..ag, stroke: th)
  // air to water 虚曲线（n = 1.33，至 90°）
  let aw = ()
  for i in range(0, 91, step: 5) {
    let r = if i == 0 { 1.33 } else { i / calc.asin(calc.sin(i * 1deg) / 1.33).deg() }
    aw.push(P(gx(i), gy(r)))
  }
  line(..aw, stroke: (paint: fig-ink, thickness: 1.2pt, dash: "dashed"))
  // 标注与引线
  lab(P(855, 70), [air to glass])
  bezier(P(935, 73), P(1015, 83), P(960, 68), P(1000, 72), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(1105, 243), [air to water])
  bezier(P(1030, 243), P(950, 192), P(985, 243), P(955, 225), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ===========================================================================
// Fig. 13-5 (p.225) 折射几何（Snell 定律来源）：圆、法线、入射线、折射线、半弦。
// ===========================================================================
#let fig-13-5() = fig-canvas(66, 55, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.225 @200dpi 裁图（rect 990,190,1650,740），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 55 - y * k)
  let th = 2pt + fig-ink
  let arr = (end: "stealth", fill: fig-ink)
  rect(P(0, 0), P(620, 500), fill: shade, stroke: none)
  // 玻璃区的白斜线
  for i in range(0, 18) {
    let x = -40 + i * 40
    line(P(x, 500), P(x + 160, 225), stroke: 0.5pt + white)
  }
  rect(P(0, 0), P(620, 224), fill: none, stroke: none)
  line(P(0, 225), P(620, 225), stroke: 0.8pt + white)
  // 圆与法线
  circle(P(305, 222), radius: 17.3, stroke: fig-stroke)
  line(P(305, 0), P(305, 475), stroke: fig-stroke)
  // 入射线与折射线
  line(P(75, 60), P(305, 225), P(420, 475), stroke: th)
  line(P(75, 60), P(110, 82), stroke: th, mark: arr)
  line(P(410, 457), P(420, 477), stroke: th, mark: arr)
  // 半弦 AC、FD
  line(P(160, 122), P(305, 122), stroke: fig-stroke)
  line(P(305, 382), P(378, 382), stroke: fig-stroke)
  // i、r 的小箭头标记
  line(P(262, 137), P(238, 160), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(280, 137), P(304, 128), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(262, 312), P(302, 320), stroke: fig-thin-stroke, mark: (end: ">"))
  line(P(372, 288), P(345, 308), stroke: fig-thin-stroke, mark: (end: ">"))
  lab(P(269, 148), [$i$])
  lab(P(322, 322), [$r$])
  lab(P(320, 25), [B])
  lab(P(135, 122), [A])
  lab(P(320, 127), [C])
  lab(P(322, 205), [P])
  lab(P(290, 385), [F])
  lab(P(395, 390), [D])
  lab(P(290, 417), [E])
  lab(P(545, 180), [air])
  lab(P(552, 245), [glass])
})

// ===========================================================================
// Fig. 13-6 (p.225) 直角三角形：顶点 A、B、C，边 a、b、c，直角在 C。
// ===========================================================================
#let fig-13-6() = fig-canvas(80, 48, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 比例按扫描 p.225 读数：A(972,1128)、B(1441,800)、C(1441,1128)（显示像素），
  // 水平 469 : 竖直 328 = 1.43 : 1。
  line((10, 3.5), (68, 3.5), (68, 44.1), (10, 3.5), stroke: fig-stroke)
  // 直角记号
  line((64, 3.5), (64, 7.5), (68, 7.5), stroke: fig-thin-stroke)
  lab((8.5, 1.5), [A]); lab((70, 45.8), [B]); lab((70, 1.5), [C])
  lab((39, 1.3), [$b$]); lab((71, 23), [$a$]); lab((37, 26), [$c$])
})

// ===========================================================================
// Fig. 13-8 (p.226) 平行面玻璃砖光路：theta_air / theta_glass / theta_glass / theta_air。
// ===========================================================================
#let fig-13-8() = fig-canvas(66, 52, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.226 @200dpi 裁图（rect 1000,1320,1660,1840），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 52 - y * k)
  let th = 2pt + fig-ink
  let arr = (end: "stealth", fill: fig-ink)
  rect(P(5, 5), P(655, 515), fill: shade, stroke: none)
  // 玻璃砖：白轮廓与斜纹
  rect(P(62, 148), P(610, 388), fill: none, stroke: 0.8pt + white)
  for i in range(0, 12) {
    let x = 90 + i * 40
    line(P(x, 385), P(x + 100, 150), stroke: 0.5pt + white)
  }
  // 法线
  line(P(280, 40), P(280, 245), stroke: fig-stroke)
  line(P(398, 305), P(398, 485), stroke: fig-stroke)
  // 光线
  line(P(180, 45), P(280, 148), P(398, 388), P(500, 490), stroke: th)
  line(P(212, 78), P(234, 101), stroke: th, mark: arr)
  line(P(412, 410), P(436, 428), stroke: th, mark: arr)
  // 角弧
  arc(P(280, 148), radius: 9.5, start: 90deg, stop: 134deg, anchor: "origin", stroke: fig-thin-stroke)
  arc(P(280, 148), radius: 7, start: -90deg, stop: -64deg, anchor: "origin", stroke: fig-thin-stroke)
  arc(P(398, 388), radius: 8, start: 90deg, stop: 116deg, anchor: "origin", stroke: fig-thin-stroke)
  arc(P(398, 388), radius: 7.5, start: -90deg, stop: -64deg, anchor: "origin", stroke: fig-thin-stroke)
  lab(P(318, 95), [$theta_"air"$])
  lab(P(275, 260), [$theta_"glass"$])
  lab(P(392, 283), [$theta_"glass"$])
  lab(P(362, 447), [$theta_"air"$])
})

// ===========================================================================
// Fig. 13-10 (p.228) 光经空气层从玻璃进入水：glass / air / water 三层。
// ===========================================================================
#let fig-13-10() = fig-canvas(64, 54, width: 65%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.228 @200dpi 裁图（rect 1010,1460,1650,2000），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 54 - y * k)
  let th = 2pt + fig-ink
  let arr = (end: "stealth", fill: fig-ink)
  rect(P(0, 0), P(640, 540), fill: shade, stroke: none)
  // 玻璃（斜纹）、空气层、水（横短线）的界面
  line(P(0, 228), P(640, 228), stroke: 0.8pt + white)
  line(P(0, 332), P(640, 332), stroke: 0.8pt + white)
  for i in range(0, 14) {
    let x = i * 50
    line(P(x, 225), P(x + 80, 20), stroke: 0.5pt + white)
  }
  for (y, x0, x1) in ((350, 20, 120), (380, 180, 260), (410, 40, 140), (440, 300, 400), (470, 100, 220), (500, 400, 520)) {
    line(P(x0, y), P(x1, y), stroke: 0.5pt + white)
  }
  // 法线
  line(P(182, 100), P(182, 318), stroke: fig-stroke)
  line(P(332, 262), P(332, 418), stroke: fig-stroke)
  // 光线
  line(P(95, 45), P(182, 228), P(330, 332), P(462, 502), stroke: th)
  line(P(105, 68), P(122, 105), stroke: th, mark: arr)
  line(P(450, 487), P(463, 503), stroke: th, mark: arr)
  // 角弧
  arc(P(182, 228), radius: 6.5, start: 90deg, stop: 115deg, anchor: "origin", stroke: fig-thin-stroke)
  arc(P(182, 228), radius: 4.5, start: -90deg, stop: -35deg, anchor: "origin", stroke: fig-thin-stroke)
  arc(P(332, 332), radius: 4.5, start: 90deg, stop: 145deg, anchor: "origin", stroke: fig-thin-stroke)
  arc(P(332, 332), radius: 5, start: -90deg, stop: -52deg, anchor: "origin", stroke: fig-thin-stroke)
  lab(P(210, 82), [$theta_"glass"$])
  lab(P(207, 295), [$theta_"air"$])
  lab(P(365, 288), [$theta_"air"$])
  lab(P(322, 445), [$theta_"water"$])
  lab(P(510, 128), [glass])
  lab(P(510, 270), [air])
  lab(P(510, 388), [water])
})

// ===========================================================================
// Fig. 13-12 (p.230) 鱼所知像：折射与全反射对鱼所见像的影响（示意光路）。
// ===========================================================================
#let fig-13-12() = fig-canvas(94, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.230 @200dpi 裁图（rect 200,1190,1140,2030），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 84 - y * k)
  let arr = (end: "stealth", fill: fig-ink)
  let dsh = (paint: fig-ink, thickness: 0.4pt, dash: "dashed")
  let eye = (110, 785)
  rect(P(22, 8), P(935, 835), stroke: fig-stroke)
  // 水面（粗线）与水纹
  line(P(22, 635), P(935, 635), stroke: 1.4pt + fig-ink)
  for (x0, x1, y) in ((50, 110, 665), (50, 90, 700), (60, 140, 730), (130, 220, 780), (280, 360, 745), (270, 340, 775), (380, 470, 740), (560, 650, 650), (600, 690, 668), (700, 800, 700), (710, 870, 718), (700, 780, 748), (640, 740, 785), (400, 480, 805), (230, 300, 705)) {
    line(P(x0, y), P(x1, y), stroke: fig-thin-stroke)
  }
  // 鱼
  ellip((7, 5.2), 4.0, 1.2)
  line(P(40, 776), P(60, 785), P(40, 800), stroke: fig-stroke)
  line(P(40, 776), P(40, 800), stroke: fig-stroke)
  circle(P(112, 786), radius: 0.25, stroke: none, fill: fig-ink)
  // 树与岸
  line(P(590, 430), P(572, 520), P(608, 520), close: true, stroke: fig-stroke, fill: shade)
  line(P(590, 480), P(568, 550), P(612, 550), close: true, stroke: fig-stroke, fill: shade)
  line(P(590, 548), P(590, 598), stroke: fig-stroke)
  line(P(548, 635), P(565, 585), P(585, 552), P(790, 578), stroke: fig-stroke)
  // 游泳者（水中）与其虚像（水面上，虚线）
  ellip((44, 15), 5.5, 0.8)
  circle(P(415, 683), radius: 0.8, stroke: fig-stroke, fill: white)
  line(P(480, 688), P(505, 691), stroke: fig-stroke)
  ellip((44, 24.8), 7, 0.6)
  // 光线（实线）：鱼眼 -> 水面 -> 树/岸/游泳者
  line(P(..eye), P(237, 636), P(590, 435), stroke: fig-stroke)
  line(P(..eye), P(275, 637), P(590, 520), stroke: fig-stroke)
  line(P(..eye), P(405, 637), P(548, 635), stroke: fig-stroke)
  line(P(..eye), P(338, 640), P(410, 690), stroke: fig-stroke)
  line(P(..eye), P(405, 640), P(500, 688), stroke: fig-stroke)
  // 光线上的箭头
  line(P(520, 466), P(497, 479), stroke: fig-stroke, mark: arr)
  line(P(538, 530), P(510, 538), stroke: fig-stroke, mark: arr)
  line(P(520, 635), P(500, 635), stroke: fig-stroke, mark: arr)
  // 虚线延长至虚像（天空）
  line(P(237, 636), P(685, 98), stroke: dsh)
  line(P(275, 637), P(745, 135), stroke: dsh)
  line(P(405, 637), P(745, 140), stroke: dsh)
  line(P(338, 640), P(375, 598), stroke: dsh)
  line(P(405, 640), P(470, 600), stroke: dsh)
  line(P(575, 235), P(585, 225), stroke: fig-stroke, mark: arr)
  line(P(603, 275), P(612, 265), stroke: fig-stroke, mark: arr)
  line(P(618, 318), P(628, 310), stroke: fig-stroke, mark: arr)
  // 树的虚像（天空，缩短）与虚地面曲线
  line(P(685, 97), P(700, 115), P(715, 100), P(728, 125), P(745, 135), stroke: dsh)
  bezier(P(750, 118), P(935, 35), P(800, 118), P(880, 75), stroke: dsh)
  bezier(P(748, 130), P(935, 48), P(800, 128), P(885, 90), stroke: dsh)
})

// ===========================================================================
// Fig. 13-17 (p.233) 由棱镜分割构造透镜：(a)(b)(c) 三幅。
// ===========================================================================
#let fig-13-17() = fig-canvas(65, 82, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 坐标取自 p.233 @200dpi 裁图（rect 1000,190,1650,1010），px 经 k 换算，y 向上。
  let k = 0.1
  let P(x, y) = (x * k, 82 - y * k)
  let arr = (end: "stealth", fill: fig-ink)
  let th = 1.1pt + fig-ink
  // 入射平行光并在 x=175 处偏折：c 为偏折斜率系数，yc 为中线
  let rays(ys, yc, c, xend) = {
    for y in ys {
      line(P(40, y), P(175, y), stroke: th)
      line(P(78, y), P(95, y), stroke: th, mark: arr)
      let sl = c * (yc - y)
      line(P(175, y), P(xend, y + sl * (xend - 175)), stroke: th)
    }
  }
  // 薄片：近似平板+棱镜的浅色轮廓
  let outline(yt, yb) = {
    let yc = (yt + yb) / 2
    bezier(P(172, yt), P(172, yb), P(195, yt + (yb - yt) * 0.3), P(195, yb - (yb - yt) * 0.3), stroke: fig-thin-stroke)
    bezier(P(172, yb), P(172, yt), P(150, yb - (yb - yt) * 0.3), P(150, yt + (yb - yt) * 0.3), stroke: fig-thin-stroke)
  }
  outline(35, 262)
  rays((65, 85, 105, 195, 217, 240), 152, 0.0057, 575)
  for y in (130, 152, 175) {
    line(P(40, y), P(600, y), stroke: th)
    line(P(78, y), P(95, y), stroke: th, mark: arr)
  }
  lab(P(343, 242), [(a)])
  outline(320, 525)
  rays((320, 342, 364, 386, 462, 482, 502, 522), 422, 0.0043, 580)
  for y in (402, 422, 442) {
    line(P(40, y), P(590, y), stroke: th)
    line(P(78, y), P(95, y), stroke: th, mark: arr)
  }
  lab(P(343, 508), [(b)])
  outline(580, 800)
  rays((595, 645, 745, 797), 695, 1 / 275, 540)
  line(P(40, 695), P(590, 695), stroke: th)
  line(P(78, 695), P(95, 695), stroke: th, mark: arr)
  lab(P(343, 795), [(c)])
})

// ===========================================================================
// 13-20 … 13-23 共用：按扫描像素坐标 p(x,y) 画细线双凸透镜轮廓（顶点 (xc,yt)、(xc,yb)，左/右最远处 xl、xr）。
// ===========================================================================
#let blobp(p, xc, yt, yb, xl, xr) = {
  let cl = (8 * xl - 2 * xc) / 6
  let cr = (8 * xr - 2 * xc) / 6
  let dy = (yb - yt) * 0.15
  cetz.draw.bezier(p(xc, yt), p(xc, yb), p(cl, yt + dy), p(cl, yb - dy), stroke: fig-thin-stroke)
  cetz.draw.bezier(p(xc, yt), p(xc, yb), p(cr, yt + dy), p(cr, yb - dy), stroke: fig-thin-stroke)
}
#let farrow = (end: ">", fill: fig-ink, scale: 0.55)
#let narrow = (start: ">", fill: fig-ink, scale: 0.55)
#let barrow = (end: ">", fill: fig-ink, scale: 1.0)

// ===========================================================================
// Fig. 13-20 (p.234) 两球面半径不等的透镜；13 条平行光线会聚于焦点并继续发散，标焦距离 f。
// 坐标取自 p.234 @200 dpi 裁图（650×390 px，rect 1020,1390,1670,1780），经 k 换算。
// ===========================================================================
#let fig-13-20() = fig-canvas(100, 60, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 650; let H = 390
  let p(x, y) = (x * k, (H - y) * k)
  let F = (478, 182)

  blobp(p, 283, 75, 289, 255, 310)
  for i in range(0, 13) {
    let y = 75 + i * 17.83
    let dy = F.at(1) - y
    let xb = 283 + 14 * (1 - calc.pow(calc.abs(dy) / 107, 2))
    line(p(103, y), p(178, y), stroke: fig-stroke, mark: farrow)
    if calc.abs(dy) < 3 {
      line(p(178, y), p(F.at(0), F.at(1)), stroke: fig-stroke)
    } else {
      line(p(178, y), p(xb, y), p(F.at(0), F.at(1)), stroke: fig-stroke)
      let m = dy / (F.at(0) - xb)
      line(p(520, F.at(1) + m * 42), p(565, F.at(1) + m * 87), stroke: fig-stroke)
    }
  }
  line(p(478, 182), p(478, 335), stroke: fig-stroke)
  line(p(283, 290), p(283, 335), stroke: fig-stroke)
  line(p(283, 320), p(355, 320), stroke: fig-stroke, mark: narrow)
  line(p(395, 320), p(478, 320), stroke: fig-stroke, mark: farrow)
  content(p(375, 320), text(size: fig-font-size)[f])
})

// ===========================================================================
// Fig. 13-21 (p.235) 薄透镜的主焦点：(a) 小半径面朝左、(b) 大半径面朝左；各 5 条光线，标 axis、f。
// 坐标取自 p.235 @400 dpi 裁图（(a) rect 2040,380,3340,1160；(b) rect 2040,1140,3340,1920），(b) 的 y 加 760。
// ===========================================================================
#let fig-13-21() = fig-canvas(100, 110, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 1300; let H = 1430
  let p(x, y) = (x * k, (H - y) * k)

  lab(p(90, 95), [(a)])
  lab(p(85, 785), [(b)])

  // 光线：(a) 与 (b) 的起点 y、折点 x、焦点
  let panel(off, ys, bends, F, axpos, axtip) = {
    if off == 0 { blobp(p, 238, 155, 605, 150, 290) } else { blobp(p, 238, 785, 1245, 175, 320) }
    for i in range(0, 5) {
      let y0 = ys.at(i) + off
      let bx = bends.at(i)
      line(p(65, y0), p(115, y0), stroke: fig-stroke, mark: farrow)
      if bx == none {
        line(p(115, y0), p(F.at(0), F.at(1)), stroke: fig-stroke)
      } else {
        line(p(115, y0), p(bx, y0), p(F.at(0), F.at(1)), stroke: fig-stroke)
      }
      let bxx = if bx == none { 115 } else { bx }
      let yy(x) = y0 + (F.at(1) - y0) * (x - bxx) / (F.at(0) - bxx)
      line(p(615, yy(615)), p(662, yy(662)), stroke: fig-stroke, mark: farrow)
    }
    for dy in (-8, 6, 20) {
      line(p(F.at(0), F.at(1)), p(1185, F.at(1) + dy), stroke: fig-stroke)
    }
    lab(p(..axpos), [axis])
    bezier(p(axpos.at(0) + 45, axpos.at(1) + 2), p(..axtip), p(axpos.at(0) + 85, axpos.at(1) - 4), stroke: fig-thin-stroke, mark: farrow)
  }
  panel(0, (207, 295, 385, 467, 545), (190, 100, none, 290, 190), (1105, 388), (385, 357), (500, 386))
  panel(760, (90, 172, 255, 335, 420), (210, 120, none, 120, 210), (1105, 1022), (410, 990), (518, 1015))

  // 透镜平面线与焦面竖线
  line(p(238, 155), p(238, 620), stroke: fig-stroke)
  line(p(238, 620), p(238, 750), stroke: dashy)
  line(p(238, 750), p(238, 1245), stroke: fig-stroke)
  line(p(238, 1245), p(238, 1330), stroke: dashy)
  line(p(1105, 372), p(1105, 1330), stroke: dashy)
  // f 括弧
  for yy in (668, 1314) {
    line(p(238, yy), p(645, yy), stroke: fig-stroke, mark: narrow)
    line(p(715, yy), p(1105, yy), stroke: fig-stroke, mark: farrow)
    lab(p(680, yy), [f])
  }
})

// ===========================================================================
// Fig. 13-22 (p.235) 半径越小焦距越短：(a) R=9、R=6；(b) R=6、R=3；各 3 条光线。
// 坐标取自 p.235 @400 dpi 裁图（(a) rect 2040,2200,3340,2960；(b) rect 2040,2900,3340,3700），(b) 的 y 加 700。
// ===========================================================================
#let fig-13-22() = fig-canvas(100, 110, width: 60%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 1300; let H = 1440
  let p(x, y) = (x * k, (H - y) * k)

  let panel(off, ys, F, blob, arrx, fy, fx, lblpos, lbl, dtop, dbot) = {
    blobp(p, 190, blob.at(0) + off, blob.at(1) + off, blob.at(2), blob.at(3))
    for i in range(0, 3) {
      let y0 = ys.at(i) + off
      line(p(45, y0), p(95, y0), stroke: fig-stroke, mark: farrow)
      let bx = if i == 1 { 95 } else { 190 }
      if i == 1 { line(p(95, y0), p(F.at(0), F.at(1) + off), stroke: fig-stroke) }
      else { line(p(95, y0), p(bx, y0), p(F.at(0), F.at(1) + off), stroke: fig-stroke) }
      let yy(x) = y0 + (F.at(1) + off - y0) * (x - bx) / (F.at(0) - bx)
      line(p(arrx - 25, yy(arrx - 25)), p(arrx + 22, yy(arrx + 22)), stroke: fig-stroke, mark: farrow)
    }
    for dy in (-9, 1, 10) {
      line(p(F.at(0), F.at(1) + off), p(F.at(0) + 85, F.at(1) + off + dy), stroke: fig-stroke)
    }
    lab(p(lblpos.at(0), lblpos.at(1) + off), lbl)
    line(p(F.at(0), dtop + off), p(F.at(0), dbot + off), stroke: dashy)
    line(p(192, blob.at(1) + off + 4), p(192, dbot + off), stroke: dashy)
    line(p(192, fy + off), p(fx.at(0), fy + off), stroke: fig-stroke, mark: narrow)
    line(p(fx.at(1), fy + off), p(F.at(0), fy + off), stroke: fig-stroke, mark: farrow)
    lab(p((fx.at(0) + fx.at(1)) / 2 + 0, fy + off), [f])
  }
  panel(0, (190, 290, 380), (1095, 292), (150, 435, 160, 220), 560, 587, (615, 665), (700, 150), [(a)], 280, 607)
  panel(700, (228, 320, 418), (785, 320), (190, 455, 135, 232), 410, 620, (450, 515), (695, 140), [(b)], 300, 635)
  // 标注：R = 9, R = 6 / R = 6, R = 3
  lab(p(110, 90), [$R = 9$]); lab(p(330, 105), [$R = 6$])
  line(p(88, 158), p(190, 125), stroke: fig-stroke, mark: farrow)
  line(p(175, 92), p(192, 132), stroke: fig-stroke)
  line(p(462, 290), p(220, 115), stroke: fig-stroke, mark: farrow)
  line(p(203, 135), p(235, 92), stroke: fig-stroke)
  lab(p(90, 822), [$R = 6$]); lab(p(290, 822), [$R = 3$])
  line(p(85, 897), p(162, 848), stroke: fig-stroke, mark: farrow)
  line(p(150, 812), p(187, 865), stroke: fig-stroke)
  line(p(300, 1020), p(222, 885), stroke: fig-stroke, mark: farrow)
  line(p(208, 882), p(250, 863), stroke: fig-stroke)
})

// ===========================================================================
// Fig. 13-23 (p.236) 会聚透镜成实像：Ho、F2、F1、So、f、f、Si、Hi，两组相似三角形画斜线。
// 坐标取自 p.236 @200 dpi 裁图（1470×590 px，rect 200,190,1670,780），经 k 换算。
// ===========================================================================
#let hatchfill = tiling(size: (2.6pt, 2.6pt), {
  place(line(start: (0%, 100%), end: (100%, 0%), stroke: fig-thin-stroke))
  place(line(start: (-50%, 50%), end: (50%, -50%), stroke: fig-thin-stroke))
  place(line(start: (50%, 150%), end: (150%, 50%), stroke: fig-thin-stroke))
})

#let fig-13-23() = fig-canvas(100, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 1470; let H = 520
  let p(x, y) = (x * k, (H - y) * k)
  let ax = 250
  let xo = 143; let xf2 = 700; let xl = 925; let xf1 = 1162; let xi = 1262

  // 相似三角形的斜线填充
  line(p(xo, 150), p(xo, ax), p(xf2, ax), close: true, fill: hatchfill, stroke: none)
  line(p(xf2, ax), p(xl, ax), p(xl, 290), close: true, fill: hatchfill, stroke: none)
  line(p(xl, 148), p(xl, ax), p(xf1, ax), close: true, fill: hatchfill, stroke: none)
  line(p(xl, ax), p(xf1, ax), p(1250, 290), p(xl, 290), close: true, fill: hatchfill, stroke: none)

  // 主轴与透镜平面（点划线）
  line(p(90, ax), p(1385, ax), stroke: (paint: fig-ink, dash: "dash-dotted", thickness: fig-stroke))
  line(p(xl, 62), p(xl, 460), stroke: (paint: fig-ink, dash: "dash-dotted", thickness: fig-stroke))

  // 透镜
  bezier(p(xl, 135), p(xl, 365), p(869, 170), p(869, 330), stroke: fig-stroke)
  bezier(p(xl, 135), p(xl, 365), p(952, 170), p(952, 330), stroke: fig-stroke)

  // 物与像
  line(p(xo, ax), p(xo, 152), stroke: 2.2pt, mark: farrow)
  line(p(xi, ax), p(xi, 296), stroke: 2.2pt, mark: farrow)
  lab(p(118, 200), [$H_o$]); lab(p(1292, 267), [$H_i$])

  // 两条主光线
  line(p(xo, 150), p(xl, 148), p(xf1, ax), p(1315, 320), stroke: fig-stroke)
  line(p(xo, 150), p(xf2, ax), p(xl, 290), p(1380, 290), stroke: fig-stroke)
  line(p(480, 148), p(520, 148), stroke: fig-stroke, mark: farrow)
  line(p(480, 205), p(520, 212), stroke: fig-stroke, mark: farrow)
  line(p(1000, 178), p(1040, 195), stroke: fig-stroke, mark: farrow)
  line(p(1000, 290), p(1040, 290), stroke: fig-stroke, mark: farrow)

  // 竖线（物、F2、F1、像）与距离括弧
  for x in (xo, xf1, xi) { line(p(x, ax + 2), p(x, 462), stroke: dashy) }
  line(p(xf2, 255), p(xf2, 462), stroke: dashy)
  lab(p(678, 272), [$F_2$]); lab(p(1160, 222), [$F_1$])
  let yd = 435
  let dim(x0, x1, g0, g1, txt) = {
    line(p(x0, yd), p(g0, yd), stroke: fig-stroke, mark: narrow)
    line(p(g1, yd), p(x1, yd), stroke: fig-stroke, mark: farrow)
    lab(p((g0 + g1) / 2, yd), txt)
  }
  dim(xo, xf2, 355, 440, [$S_o$])
  dim(xf2, xl, 790, 835, [$f$])
  dim(xl, xf1, 1020, 1075, [$f$])
  line(p(xf1, yd), p(xi, yd), stroke: fig-stroke, mark: (start: ">", end: ">", fill: fig-ink, scale: 0.55))
  lab(p(1212, 430), [$S_i$])
})
// ===========================================================================
// 13-24 … 13-32 共用：像素坐标下的圆弧折线（角度按 y 向上，c 为圆心像素）与光束。
// ===========================================================================
#let arcp(p, c, r, a0, a1, stroke: fig-thin-stroke) = {
  let n = 28
  let pts = ()
  for i in range(0, n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push(p(c.at(0) + r * calc.cos(a), c.at(1) - r * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: stroke)
}
// 平行／扇形光束：a0→a1 为入端的两缘，b0→b1 为出端的两缘，n 条细线；
// arrows 为 (线序号, 位置 t, 箭头长度) 列表，单箭头标一缘、双箭头标另一缘（照原书）。
#let beamp(p, a0, a1, b0, b1, n, arrows) = {
  let lerp(u, v, s) = (u.at(0) + (v.at(0) - u.at(0)) * s, u.at(1) + (v.at(1) - u.at(1)) * s)
  for j in range(0, n) {
    let s = j / (n - 1)
    cetz.draw.line(p(..lerp(a0, a1, s)), p(..lerp(b0, b1, s)), stroke: fig-thin-stroke)
  }
  for (j, t) in arrows {
    let s = j / (n - 1)
    let A = lerp(a0, a1, s); let B = lerp(b0, b1, s)
    let d = (B.at(0) - A.at(0), B.at(1) - A.at(1))
    let L = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
    let u = (d.at(0) / L, d.at(1) / L)
    let m = lerp(A, B, t)
    cetz.draw.line(p(m.at(0) - u.at(0) * 14, m.at(1) - u.at(1) * 14), p(m.at(0) + u.at(0) * 14, m.at(1) + u.at(1) * 14), stroke: fig-stroke, mark: farrow)
  }
}

// ===========================================================================
// Fig. 13-24 (p.237, For Problem 1) 界面（surface）与另一直线交于一点，两粗线光线 2、4，标 1、2、3、4。
// 坐标取自 p.237 @200 dpi 裁图（650×520 px，rect 250,400,900,920）。
// ===========================================================================
#let fig-13-24() = fig-canvas(100, 80, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 650; let H = 520
  let p(x, y) = (x * k, (H - y) * k)
  let X = (325, 262)

  rect(p(12, 12), p(636, 512), stroke: fig-stroke)
  line(p(170, 45), p(497, 463), stroke: fig-stroke)
  line(p(40, 468), p(597, 62), stroke: fig-stroke)
  line(p(341, 250), p(353, 266), p(337, 278), stroke: fig-thin-stroke)
  // 粗线光线：入射 2（箭头朝交点）与出射 4
  line(p(393, 57), p(..X), stroke: 2.2 * fig-stroke)
  line(p(372, 112), p(367, 136), stroke: fig-stroke, mark: barrow)
  line(p(..X), p(148, 447), stroke: 2.2 * fig-stroke, mark: barrow)
  lab(p(313, 200), [1]); lab(p(366, 200), [2]); lab(p(318, 330), [3]); lab(p(168, 410), [4])
  lab(p(118, 155), [surface])
  bezier(p(164, 152), p(232, 133), p(196, 160), stroke: fig-thin-stroke, mark: barrow)
})

// ===========================================================================
// Fig. 13-25 (p.237, For Problem 4) 一条粗线光线在竖直界面处偏折，标 surface。
// 坐标取自 p.237 @200 dpi 裁图（650×360 px，rect 250,1420,900,1780）。
// ===========================================================================
#let fig-13-25() = fig-canvas(100, 59.5, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 650; let H = 386
  let p(x, y) = (x * k, (H - y) * k)

  rect(p(12, 16), p(642, 380), stroke: fig-stroke)
  line(p(326, 54), p(326, 326), stroke: fig-stroke)
  line(p(48, 51), p(326, 162), p(601, 352), stroke: 2.2 * fig-stroke)
  lab(p(409, 105), [surface])
  line(p(352, 105), p(330, 105), stroke: fig-thin-stroke, mark: barrow)
})

// ===========================================================================
// Fig. 13-26 (p.237, For Problem 7) substance X 与 air：45°、45°、30°、60°；水平界面、竖直法线、直角记号。
// 坐标取自 p.237 @200 dpi 裁图（650×450 px，rect 1010,610,1660,1060）。
// ===========================================================================
#let fig-13-26() = fig-canvas(100, 69, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 650; let H = 450
  let p(x, y) = (x * k, (H - y) * k)
  let X = (324, 232)

  rect(p(10, 9), p(637, 441), stroke: fig-stroke)
  line(p(42, 232), p(605, 232), stroke: fig-stroke)
  line(p(324, 40), p(324, 421), stroke: fig-stroke)
  line(p(324, 211), p(346, 211), p(346, 232), stroke: fig-thin-stroke)
  line(p(..X), p(140, 48), stroke: 2.2 * fig-stroke, mark: barrow)
  line(p(..X), p(583, 380), stroke: 2.2 * fig-stroke)
  line(p(500, 331), p(522, 343), stroke: fig-stroke, mark: barrow)
  arcp(p, X, 121, 135deg, 180deg)
  arcp(p, X, 99, 90deg, 135deg)
  arcp(p, X, 121, -90deg, 0deg)
  lab(p(279, 127), [$45 degree$]); lab(p(186, 183), [$45 degree$])
  lab(p(415, 257), [$30 degree$]); lab(p(383, 330), [$60 degree$])
  lab(p(524, 212), [substance X]); lab(p(522, 258), [air])
})

// ===========================================================================
// Fig. 13-27 (p.238, For Problem 16) 介质 A、B：竖直界面，光线穿过后斜率变大，末端带箭头。
// 坐标取自 p.238 @200 dpi 裁图（650×400 px，rect 250,1350,900,1750）。
// ===========================================================================
#let fig-13-27() = fig-canvas(100, 61, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 650; let H = 400
  let p(x, y) = (x * k, (H - y) * k)

  rect(p(10, 4), p(639, 383), stroke: fig-stroke)
  line(p(324, 52), p(324, 352), stroke: fig-stroke)
  line(p(51, 345), p(324, 277), p(578, 40), stroke: 2.2 * fig-stroke, mark: barrow)
  lab(p(290, 87), [A]); lab(p(362, 87), [B])
})

// ===========================================================================
// Fig. 13-28 (p.238, For Problem 22) 水／玻璃／空气三层，水面起伏与水纹，60° 角（带箭头弧），玻璃层斜线。
// 坐标取自 p.238 @200 dpi 裁图（650×460 px，rect 1010,990,1660,1450）。
// ===========================================================================
#let fig-13-28() = fig-canvas(100, 70, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 650; let H = 460
  let p(x, y) = (x * k, (H - y) * k)
  let X = (323, 288)

  rect(p(8, 1), p(640, 451), stroke: fig-stroke)
  // 水面
  let wv = ()
  for i in range(0, 64) { let x = 8 + i * 10; wv.push(p(x, 65 + 2 * calc.sin(x * 360deg / 83))) }
  line(..wv, stroke: 2 * fig-stroke)
  // 水纹
  for (x0, x1, y) in ((66, 87, 84), (87, 113, 76), (126, 146, 72), (104, 110, 88), (135, 152, 84), (172, 183, 88), (176, 189, 76),
    (204, 236, 100), (235, 261, 84), (282, 310, 72), (282, 291, 88), (326, 347, 76), (362, 391, 72), (405, 431, 76), (408, 451, 88),
    (455, 476, 72), (490, 499, 88), (510, 520, 76), (522, 533, 88), (554, 561, 72), (566, 591, 88), (522, 531, 100), (552, 571, 100),
    (75, 135, 102), (55, 150, 121), (45, 80, 137), (370, 430, 101), (375, 415, 141), (423, 432, 124)) {
    line(p(x0, y), p(x1, y), stroke: fig-thin-stroke)
  }
  // 三层分界
  line(p(8, 288), p(640, 288), stroke: fig-stroke)
  line(p(8, 365), p(640, 365), stroke: fig-stroke)
  // 玻璃层斜线
  line(p(30, 363), p(165, 290), stroke: fig-thin-stroke)
  line(p(567, 350), p(640, 312), stroke: fig-thin-stroke)
  for (xb, yt, yb) in ((60, 305, 355), (110, 300, 357), (170, 320, 350), (250, 298, 355), (300, 298, 350), (360, 300, 355), (440, 330, 355), (580, 335, 355), (610, 318, 350)) {
    for o in (0, 8, 16) {
      line(p(xb + o, yb), p(xb + o + (yb - yt) * 0.3, yt), stroke: fig-thin-stroke)
    }
  }
  // 法线、入射光线、60° 弧
  line(p(323, 85), p(323, 288), stroke: fig-stroke)
  line(p(115, 167), p(..X), stroke: 2.2 * fig-stroke)
  line(p(268, 247), p(293, 264), stroke: fig-stroke, mark: barrow)
  arcp(p, X, 120, 90deg, 150deg, stroke: fig-stroke)
  line(p(298, 170), p(322, 168), stroke: fig-stroke, mark: barrow)
  lab(p(283, 205), [$60 degree$])
  lab(p(525, 243), [water]); lab(p(528, 328), [glass]); lab(p(525, 408), [air])
})

// ===========================================================================
// Fig. 13-29 (p.239, For Problem 26) 四个方框 (a)–(d) 与各自的入射束、出射束。
// 单箭头与双箭头标出射束与入射束对应的两缘（照原书）；坐标取自 p.239 @200 dpi 裁图（1420×990 px，rect 240,180,1660,1170）。
// ===========================================================================
#let fig-13-29() = fig-canvas(100, 70, width: 96%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 1420; let H = 990
  let p(x, y) = (x * k, (H - y) * k)
  let bx(x0, y0, x1, y1) = rect(p(x0, y0), p(x1, y1), stroke: 2 * fig-stroke)

  rect(p(12, 10), p(1405, 972), stroke: fig-stroke)

  // (a)
  bx(305, 145, 477, 341)
  beamp(p, (175, 180), (175, 285), (305, 180), (305, 285), 21, ((0, 0.3), (20, 0.25), (20, 0.55)))
  beamp(p, (478, 208), (478, 312), (612, 208), (612, 312), 21, ((0, 0.55), (20, 0.62), (20, 0.9)))
  lab(p(393, 468), [(a)])

  // (b)
  bx(880, 145, 1080, 342)
  beamp(p, (757, 175), (757, 316), (880, 175), (880, 316), 28, ((0, 0.28), (27, 0.2), (27, 0.5)))
  beamp(p, (985, 145), (1060, 145), (985, 38), (1060, 38), 16, ((0, 0.45), (0, 0.8)))
  beamp(p, (897, 342), (960, 342), (897, 442), (960, 442), 12, ((0, 0.52),))
  lab(p(980, 468), [(b)])

  // (c)
  bx(294, 628, 493, 822)
  beamp(p, (175, 664), (175, 780), (294, 664), (294, 780), 20, ((0, 0.32), (19, 0.15), (19, 0.5)))
  beamp(p, (493, 754), (493, 797), (702, 754), (702, 797), 14, ((0, 0.66), (0, 0.88)))
  beamp(p, (493, 717), (493, 797), (746, 850), (746, 934), 15, ((0, 0.85),))
  lab(p(391, 937), [(c)])

  // (d)
  bx(885, 617, 1078, 837)
  beamp(p, (778, 678), (778, 775), (885, 678), (885, 775), 18, ((0, 0.2), (17, 0.14), (17, 0.4)))
  beamp(p, (1078, 625), (1078, 687), (1243, 553), (1243, 607), 12, ((0, 0.7),))
  beamp(p, (1078, 765), (1078, 830), (1243, 845), (1248, 900), 12, ((11, 0.45), (11, 0.75)))
  lab(p(983, 937), [(d)])
})

// ===========================================================================
// Fig. 13-30 (p.239, For Problem 27) 玻璃块与两个 30°–60°–90° 棱镜，三段各 5 cm。
// 坐标取自 p.239 @200 dpi 裁图（660×370 px，rect 1000,1220,1660,1590）。
// ===========================================================================
#let fig-13-30() = fig-canvas(100, 56, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 660; let H = 370
  let p(x, y) = (x * k, (H - y) * k)

  rect(p(12, 12), p(640, 312), stroke: fig-stroke)
  // 粗线：棱镜／玻璃块
  line(p(348, 52), p(348, 285), p(392, 207), p(392, 130), p(348, 52), stroke: 2 * fig-stroke)
  // 尺寸线的延长线
  line(p(245, 52), p(348, 52), stroke: fig-thin-stroke)
  line(p(245, 130), p(392, 130), stroke: fig-thin-stroke)
  line(p(245, 207), p(392, 207), stroke: fig-thin-stroke)
  line(p(245, 285), p(348, 285), stroke: fig-thin-stroke)
  // 三段 5 cm
  for (y0, y1) in ((52, 130), (130, 207), (207, 285)) {
    let ym = (y0 + y1) / 2
    line(p(272, y0), p(272, ym - 16), stroke: fig-thin-stroke, mark: (start: ">", fill: fig-ink, scale: 0.5))
    line(p(272, ym + 16), p(272, y1), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink, scale: 0.5))
    lab(p(270, ym), [5 cm])
  }
})

// ===========================================================================
// Fig. 13-31 (p.239, For Problem 28) 四条粗线平行射线射向 45° 棱镜（两个 45° 棱镜合成的等腰直角形）的竖直面。
// 坐标取自 p.239 @200 dpi 裁图（660×400 px，rect 1000,1600,1660,2000）。
// ===========================================================================
#let fig-13-31() = fig-canvas(100, 61, width: 70%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 660; let H = 400
  let p(x, y) = (x * k, (H - y) * k)

  rect(p(15, 22), p(640, 362), stroke: fig-stroke)
  line(p(328, 68), p(328, 316), p(450, 190), p(328, 68), stroke: fig-stroke)
  line(p(328, 190), p(450, 190), stroke: fig-thin-stroke)
  for y in (120, 167, 215, 262) {
    line(p(118, y), p(326, y), stroke: 2.2 * fig-stroke, mark: barrow)
  }
})

// ===========================================================================
// Fig. 13-32 (p.240, For Problem 34) 四个方框 (a)–(d) 与各自的入射束、出射束（扇形发散、会聚后发散、平行）。
// 坐标取自 p.240 @200 dpi 裁图（1420×800 px，rect 240,240,1660,1040）。
// ===========================================================================
#let fig-13-32() = fig-canvas(100, 56, width: 96%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 100 / 1420; let H = 800
  let p(x, y) = (x * k, (H - y) * k)
  let bx(x0, y0, x1, y1) = rect(p(x0, y0), p(x1, y1), stroke: 2 * fig-stroke)

  rect(p(12, 8), p(1405, 775), stroke: fig-stroke)

  // (a) 自一点向右发散
  bx(317, 102, 493, 323)
  beamp(p, (185, 135), (185, 287), (317, 135), (317, 287), 20, ((0, 0.3), (19, 0.12), (19, 0.42)))
  beamp(p, (493, 212), (493, 212), (637, 120), (637, 300), 19, ((0, 0.62), (0, 0.85), (18, 0.6)))
  lab(p(403, 378), [(a)])

  // (b) 大角度发散
  bx(923, 102, 1100, 323)
  beamp(p, (783, 135), (783, 287), (923, 135), (923, 287), 20, ((0, 0.2), (19, 0.2), (19, 0.5)))
  beamp(p, (1100, 137), (1100, 287), (1240, 55), (1240, 370), 28, ((0, 0.65), (27, 0.35), (27, 0.65)))
  lab(p(1010, 378), [(b)])

  // (c) 平行射出（较窄）
  bx(260, 467, 560, 715)
  beamp(p, (133, 500), (133, 657), (260, 500), (260, 657), 20, ((0, 0.28), (19, 0.2), (19, 0.5)))
  beamp(p, (560, 540), (560, 625), (690, 540), (690, 625), 14, ((0, 0.3), (0, 0.6), (13, 0.5)))
  lab(p(405, 742), [(c)])

  // (d) 平行射出
  bx(863, 467, 1163, 715)
  beamp(p, (735, 500), (735, 665), (863, 500), (863, 665), 20, ((0, 0.4), (19, 0.2), (19, 0.5)))
  beamp(p, (1163, 543), (1163, 627), (1297, 543), (1297, 627), 14, ((0, 0.45), (13, 0.35), (13, 0.7)))
  lab(p(1010, 742), [(d)])
})
