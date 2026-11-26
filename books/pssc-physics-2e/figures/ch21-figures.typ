// Ch.21 (Universal Gravitation and the Solar System) CeTZ 线条图 —— 扫描页 p.358–p.375。
// 本批 16 张线条图（21-2…21-18，除照片 21-1/21-7b/21-13/21-16 由主会话裁剪外）。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上）；图中文字、字母、数字一律真文字。
// 共用样式常量来自 common/series.typ；图文件不另定线宽／字号（浅灰填充 shade 沿用 ch12 先例）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size, note-color

#import "@preview/cetz:0.4.2" as cetz
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])

// 沿圆弧逐字排布文字（原书雕刻体铭文、曲线标注）。items 里字符串按字符逐个上弧；
// 其余 content 按默认权重 3 个字符位计，也可传 (content, 权重) 元组指定占位宽。
#let arc-text(c, r, a0, a1, items, size: fig-font-size) = {
  let ws = items.map(it => {
    if type(it) == str { calc.max(it.clusters().len(), 1) }
    else if type(it) == array { it.at(1) }
    else { 3 }
  })
  let total = ws.fold(0, (a, b) => a + b)
  let acc = 0
  for i in range(items.len()) {
    let it = items.at(i)
    if type(it) == str {
      let clusters = it.clusters()
      for j in range(clusters.len()) {
        let frac = (acc + j + 0.5) / total
        let a = a0 + (a1 - a0) * frac
        let ch = clusters.at(j)
        if ch != " " {
          cetz.draw.content(
            (c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)),
            text(size: size)[#ch],
            angle: a - 90deg,
          )
        }
      }
      acc += clusters.len()
    } else {
      let body = if type(it) == array { it.at(0) } else { it }
      let frac = (acc + ws.at(i) / 2) / total
      let a = a0 + (a1 - a0) * frac
      cetz.draw.content(
        (c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)),
        body,
        angle: a - 90deg,
      )
      acc += ws.at(i)
    }
  }
}

// 参数曲线点列：f(a) 返回 (x, y)。
#let curve-pts(f, a0, a1, n) = {
  let pts = ()
  for i in range(n + 1) {
    pts = pts + (f(a0 + (a1 - a0) * i / n),)
  }
  pts
}

// 五角星（实心）。
#let star(p, r1, r2) = {
  let pts = ()
  for i in range(10) {
    let r = if calc.odd(i) { r2 } else { r1 }
    let a = 90deg - i * 36deg
    pts = pts + ((p.at(0) + r * calc.cos(a), p.at(1) + r * calc.sin(a)),)
  }
  cetz.draw.line(..pts, close: true, fill: fig-ink, stroke: none)
}

// 矩形斜线剖面（左下→右上 45°）。
#let hatch-rect(x0, y0, x1, y1, gap: 2.4) = {
  let w = x1 - x0
  let h = y1 - y0
  let n = calc.floor((w + h) / gap)
  for i in range(1, n) {
    let d = i * gap
    cetz.draw.line(
      (x0 + calc.min(d, w), y0 + calc.max(d - w, 0)),
      (x0 + calc.max(d - h, 0), y0 + calc.min(d, h)),
      stroke: fig-thin-stroke,
    )
  }
}

// 水平线上方的斜线阴影（天花板等）。
#let hatch-up(x0, x1, y, n, len) = {
  for i in range(n + 1) {
    let xx = x0 + (x1 - x0) * i / n
    cetz.draw.line((xx, y), (xx + len * 0.55, y + len), stroke: fig-thin-stroke)
  }
}

// 沿折线边缘的法向剖面短线（球壳切口）。
#let tear-hatch(pts, len: 2.2) = {
  for i in range(pts.len() - 1) {
    let p = pts.at(i)
    let q = pts.at(i + 1)
    let dx = q.at(0) - p.at(0)
    let dy = q.at(1) - p.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    if l > 0.5 {
      let n = calc.floor(l / 2)
      let ux = dx / l
      let uy = dy / l
      for j in range(1, n + 1) {
        let t = j / (n + 1)
        let px = p.at(0) + dx * t
        let py = p.at(1) + dy * t
        cetz.draw.line((px, py), (px + uy * len, py - ux * len), stroke: fig-thin-stroke)
      }
    }
  }
}

// 顶端 N 轴销（球极轴）：rod 底部 y、销顶 y-top；bot: true 画底部 S 销。
#let pole-pin(c, y0, y1, bot: false) = {
  let s = if bot { -1 } else { 1 }
  cetz.draw.line((c.at(0) - 1.1, y0), (c.at(0) - 1.1, y1), stroke: fig-stroke)
  cetz.draw.line((c.at(0) + 1.1, y0), (c.at(0) + 1.1, y1), stroke: fig-stroke)
  cetz.draw.line(
    (c.at(0) - 1.1, y0), (c.at(0) - 2.7, y0 - s * 1.2),
    stroke: fig-stroke,
  )
  cetz.draw.line(
    (c.at(0) + 1.1, y0), (c.at(0) + 2.7, y0 - s * 1.2),
    stroke: fig-stroke,
  )
  // 销端圆头
  if bot {
    cetz.draw.arc((c.at(0), y1), radius: 1.1, start: 180deg, stop: 360deg, stroke: fig-stroke)
  } else {
    cetz.draw.arc((c.at(0), y1), radius: 1.1, start: 0deg, stop: 180deg, stroke: fig-stroke)
  }
}

// 绕轴销的旋转箭头（椭圆弧线）。
#let spin-arrow(c, rx, ry) = {
  let pts = curve-pts(a => (c.at(0) + rx * calc.cos(a), c.at(1) + ry * calc.sin(a)), 5deg, 175deg, 24)
  cetz.draw.line(..pts, stroke: fig-stroke, mark: (end: ">"))
}

// ---------------------------------------------------------------------------
// Fig. 21-2 (p.359 左栏) 火星相对恒星的视运动星图：日期点 2/1→6/1，
// Sept.–Nov. 间折返打圈；恒星 Aries、Pegasus、Altair、Aquarius、Fomalhaut。
// ---------------------------------------------------------------------------
#let fig-21-2() = fig-canvas(100, 77, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 路径：主弧 Feb.1 → Nov.1
  line(
    (3.7, 65), (7.5, 61.8), (11.7, 58.2), (15.5, 55.6), (19.4, 53.3),
    (22.5, 51.6), (25.4, 50.1),
    stroke: fig-stroke,
  )
  // 折返圈：Nov.1 →(上弧) Sept.1 →(下弧) Oct.1 → Aug 1
  line((25.4, 50.1), (22.3, 51.2), (19.9, 50.1), stroke: fig-stroke)
  line((19.9, 50.1), (21, 48.4), (23.5, 48.05), (25.1, 48.4), stroke: fig-stroke)
  line((25.1, 48.4), (25.5, 49.1), (26.3, 49.5), stroke: fig-stroke)
  // Aug 1 → July 1 → June 1
  line((26.3, 49.5), (30.5, 48.1), (34.1, 46.9), (40, 46.7), (45.3, 46.7), stroke: fig-stroke)

  // 日期点（空心小圆）与日期标注
  let dates = (
    "Feb. 1", (3.7, 65), (7.2, 66.7),
    "Jan. 1", (11.7, 58.2), (14.8, 59.6),
    "Dec. 1", (19.4, 53.3), (22.4, 54.7),
    "Sept. 1", (19.9, 50.1), (15.2, 50.9),
    "Nov. 1", (25.4, 50.1), (27.4, 53.4),
    "Oct. 1", (25.1, 48.4), (27.4, 45.9),
    "Aug 1", (26.3, 49.5), (30.8, 50.6),
    "July 1", (34.1, 46.9), (36.9, 48.9),
    "June 1", (45.3, 46.7), (48.6, 48.3),
  )
  for i in range(0, dates.len(), step: 3) {
    circle(dates.at(i + 1), radius: 0.9, stroke: fig-stroke, fill: white)
    lab(dates.at(i + 2), dates.at(i))
  }

  // 恒星（散布小黑点）与星名
  let dots = (
    (5, 70.7), (6, 69.1), (6.4, 68.1), (19, 69.3), (26.3, 67.9),
    (17.4, 62.4), (26.2, 61.7), (31.4, 54.2), (32, 53.5), (32.5, 52.9),
    (31.3, 53.1), (34.6, 54), (39.1, 52.3), (50.5, 51.3), (50, 49.7),
    (12.1, 45.7),
  )
  for d in dots { circle(d, radius: 0.55, stroke: none, fill: fig-ink) }
  lab((10.2, 68.6), [Aries])
  lab((21.6, 63.4), [Pegasus])
  lab((47, 65.9), [Altair])
  lab((37, 56.3), [Aquarius])
  lab((32, 41.2), [Fomalhaut])
  star((51.2, 64), 1.1, 0.45)
  star((27.3, 38.9), 1.1, 0.45)
})

// ---------------------------------------------------------------------------
// Fig. 21-3a (p.359 左栏下部) Eudoxus 同心球：外球（恒星天）与内球（太阳球），
// N/S 轴销与旋转箭头，中央 Earth。
// ---------------------------------------------------------------------------
#let fig-21-3a() = fig-canvas(100, 112, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.359 逐像素量（环中线半径 41.1 / 37.0，圆心 (50,56.1)；旧稿 44 / 40.5、(50,58) 偏大 8%）
  let c = (50, 56.1)

  circle(c, radius: 41.1, stroke: fig-stroke, fill: none)
  circle(c, radius: 37.0, stroke: fig-stroke, fill: none)

  // 外球旋转箭头：左上部与右下部各一枚，沿环顺时针
  line(
    ..curve-pts(a => (50 + 39.0 * calc.cos(a), 56.1 + 39.0 * calc.sin(a)), 118deg, 148deg, 16),
    stroke: fig-stroke, mark: (end: ">"),
  )
  line(
    ..curve-pts(a => (50 + 39.0 * calc.cos(a), 56.1 + 39.0 * calc.sin(a)), 315deg, 295deg, 16),
    stroke: fig-stroke, mark: (end: ">"),
  )

  pole-pin(c, 98.0, 107.4)
  pole-pin(c, 14.0, 4.5, bot: true)
  lab((50, 111.5), [N])
  lab((50, 3.2), [S])

  // 顶部轴销旁的旋转弧箭头
  spin-arrow((50, 104.8), 4.5, 1.5)

  // Earth
  circle((50.2, 56.1), radius: 1.4, stroke: none, fill: fig-ink)
  line((49.5, 55.4), (50.9, 56.8), stroke: white)
  lab((57.5, 56.1), [Earth])
})

// ---------------------------------------------------------------------------
// Fig. 21-3b (p.359 右栏) 内套球体剖视图：恒星天球内嵌三层球壳，前方锯齿状
// 切口暴露剖面；earth 居中，planet 在最内壳表面；N/S 轴销与旋转箭头。
// ---------------------------------------------------------------------------
#let fig-21-3b() = fig-canvas(100, 117, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.359 重画（200 dpi，裁图 633×742 px，1 单位 = 6.33 px，y 向下）：球心 (320,374)；
  // 四层球壳中线半径 268 / 230 / 193 / 161 px，左半为带绳纹的粗壳（旧稿只有细圆），
  // 右半隐去、仅留虚线与外圈细线；锯齿切口自左上 (150,163) 经 (335,298) 至右下 (480,590)。
  let k = 100 / 633
  let P(x, y) = (x * k, (742 - y) * k)
  let C = (320, 374)
  let on(r, a) = P(C.at(0) + r * calc.cos(a * 1deg), C.at(1) - r * calc.sin(a * 1deg))
  let arc(r, a0, a1, n: 60) = curve-pts(a => on(r, a), a0, a1, n)
  let pl(pts, st: fig-stroke) = line(..pts.map(q => P(..q)), stroke: st)
  let thick = 1.5pt

  // 外圈（全圆，细）及右侧两条同心细线
  line(..arc(271, 0, 360, n: 120), stroke: fig-stroke)
  line(..arc(265, -55, 62, n: 40), stroke: fig-thin-stroke)
  line(..arc(259, -50, 55, n: 40), stroke: fig-thin-stroke)

  // 左半四层粗壳：(中线半径, 起角, 止角)——外缘线 + 内缘线 + 绳纹短径向线
  for (r, a0, a1) in ((268, 129, 307.2), (230, 124.6, 301.2), (193, 119.4, 297.8), (161, 117.6, 273.5)) {
    line(..arc(r + 4.5, a0, a1), stroke: thick)
    line(..arc(r - 4.5, a0, a1), stroke: fig-stroke)
    let n = calc.floor((a1 - a0) * calc.pi / 180 * r / 11)
    for i in range(0, n) {
      let a = a0 + (a1 - a0) * (i + 0.5) / n
      line(on(r - 4.5, a), on(r + 4.5, a), stroke: fig-thin-stroke)
    }
  }

  // 右侧隐去部分的虚线弧（Mars/Venus/Mercury 壳）
  for rr in (231, 196, 161) {
    line(..arc(rr, 112, -64, n: 60), stroke: dashy)
  }
  // 内球左上细弧
  line(..arc(158, 118, 200, n: 20), stroke: fig-thin-stroke)

  // 锯齿切口（粗）：外缘
  pl(((150, 163), (175, 172), (200, 185), (218, 190), (235, 208), (250, 240), (265, 255), (280, 268), (300, 280),
      (335, 298), (375, 315), (385, 330), (395, 350), (402, 375), (412, 392), (425, 410), (440, 435), (455, 460),
      (465, 478), (472, 500), (478, 540), (480, 590)), st: thick)
  // 切口内侧两条断面线与断面横纹
  pl(((335, 298), (340, 320), (350, 350), (355, 375), (375, 425), (390, 455), (400, 480), (405, 520), (405, 545)), st: thick)
  pl(((412, 392), (410, 440), (410, 490), (408, 545)), st: thick)
  pl(((425, 410), (428, 450), (432, 500), (438, 555), (440, 572)), st: thick)
  for yy in range(488, 540, step: 7) {
    pl(((345 + (yy - 488) * 0.6, yy), (404, yy)), st: fig-thin-stroke)
  }
  // 掀开处的内核轮廓（earth 所在的球心空腔）
  pl(((160, 398), (185, 375), (205, 355), (240, 342), (278, 318), (290, 325), (305, 338), (325, 360), (335, 372),
      (345, 395), (350, 415), (348, 450), (345, 480), (338, 498), (325, 520), (318, 538)), st: fig-stroke)

  // 壳间连接小三角（左下、右下）
  for t in (((112, 470), (140, 458), (142, 468)), ((215, 520), (233, 508), (237, 520)), ((412, 590), (422, 600), (420, 578))) {
    line(..t.map(q => P(..q)), close: true, fill: fig-ink, stroke: none)
  }
  // 右上小楔形刻记
  pl(((215, 140), (222, 155), (232, 156)), st: fig-thin-stroke)
  pl(((402, 238), (420, 222), (415, 245)), st: fig-thin-stroke)
  pl(((500, 285), (508, 295), (498, 298)), st: fig-thin-stroke)
  // 星点
  for q in ((316, 242), (435, 283), (481, 313), (456, 388)) {
    circle(P(..q), radius: 0.4, stroke: none, fill: fig-ink)
  }

  // N/S 极轴销（圆头窄柱）与自转弧箭头
  for (y0, y1) in ((50, 105), (645, 700)) {
    rect(P(311, y0), P(329, y1), stroke: fig-stroke, radius: 1.2, fill: white)
  }
  lab(P(320, 25), [N])
  lab(P(320, 722), [S])
  let sp = curve-pts(a => P(320 - 33 * calc.cos(a), 74 - 7 * calc.sin(a)), 5deg, 175deg, 24)
  line(..sp, stroke: fig-stroke, mark: (end: ">", fill: fig-ink))

  // 恒星天球名称沿上弧
  arc-text(P(..C), 290 * k, 122deg, 102deg, ("Celestial",))
  arc-text(P(..C), 285 * k, 78deg, 63deg, ("Sphere",))

  // earth 与 planet
  circle(P(320, 375), radius: 1.3, stroke: fig-stroke, fill: none)
  circle(P(320, 375), radius: 0.7, stroke: none, fill: fig-ink)
  lab(P(273, 372), [earth])
  circle(P(372, 482), radius: 1.3, stroke: fig-stroke, fill: none)
  circle(P(372, 482), radius: 0.6, stroke: none, fill: fig-ink)
  lab(P(298, 482), [planet])
})

// ---------------------------------------------------------------------------
// Fig. 21-4 (p.360 右栏) 托勒密体系简化图：Earth 左上带月轨圆与新月 Moon；
// 各行星均轮为弧线（带运动方向箭头），行星置于小本轮上（含辐线与箭头）；
// Sun 为均轮上的点（无本轮）。
// ---------------------------------------------------------------------------
#let fig-21-4() = fig-canvas(110, 63.6, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.360 重量（2024 复测）：灰底框 637×368 px（200 dpi）→ 110×63.6 单位；y 向下像素换算。
  // 旧稿把整图左右压缩约 23%，均轮圆心也不在 Earth；实测各均轮是以 Earth (80,85) 为心的同心圆弧，
  // 各行星本轮圆心均落在相应均轮上（半径 118/186/257/322/382/455 px）。
  let s = 110 / 637
  let P(x, y) = (x * s, (368 - y) * s)
  let E = (80, 85)
  let on(r, a) = P(E.at(0) + r * calc.cos(a), E.at(1) - r * calc.sin(a))
  // 均轮：(半径, 起角, 止角, 箭头所在角)，角度逆时针，y 向上
  for (r, a0, a1, am) in (
    (118, -125.8, 36.4, -22), (186, -108.4, 21.8, -19.8), (257, -103, 15.8, -16),
    (322, -60, 11.5, -14.4), (382, -46.6, 8.2, -13.6), (455, -37, 8.2, -12.7),
  ) {
    line(..curve-pts(a => on(r, a * 1deg), a0, a1, 60), stroke: fig-thin-stroke)
    line(on(r, (am - 4) * 1deg), on(r, am * 1deg), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  }

  // 行星本轮：圆 + 辐线（带箭头）+ 中心小圆点
  for (cx, cy, rr, ang) in (
    (136, 189, 24, 0), (167, 245, 30, -10), (363, 237, 30, 99), (466, 90, 30, 217), (503, 244, 30, 36),
  ) {
    circle(P(cx, cy), radius: rr * s, stroke: fig-thin-stroke, fill: none)
    circle(P(cx, cy), radius: 0.7, stroke: fig-thin-stroke, fill: white)
    line(P(cx, cy), P(cx + rr * calc.cos(ang * 1deg), cy - rr * calc.sin(ang * 1deg)),
      stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  }

  // Sun：均轮上的点（无本轮）
  circle(P(200, 303), radius: 0.8, stroke: fig-thin-stroke, fill: white)
  circle(P(200, 303), radius: 0.35, stroke: none, fill: fig-ink)

  // Earth 与月轨圆、新月 Moon
  circle(P(..E), radius: 53 * s, stroke: fig-thin-stroke, fill: none)
  circle(P(..E), radius: 0.8, stroke: fig-thin-stroke, fill: white)
  circle(P(..E), radius: 0.35, stroke: none, fill: fig-ink)
  circle(P(131, 96), radius: 1.1, stroke: none, fill: fig-ink)
  circle(P(128, 94), radius: 0.9, stroke: none, fill: white)

  // 标注
  lab(P(83, 58), [Earth])
  lab(P(161, 116), [Moon])
  lab(P(218, 182), [Mercury])
  lab(P(243, 250), [Venus])
  lab(P(232, 316), [Sun])
  lab(P(348, 189), [Mars])
  lab(P(386, 111), [Jupiter])
  lab(P(578, 226), [Saturn])
})

// ---------------------------------------------------------------------------
// Fig. 21-5 (p.360 右栏) 本轮运动：大圆（均轮）上串 9 个小本轮，行星点在
// 本轮上；粗线为行星实际轨迹（中段折返打圈），Earth 在大圆内右下。
// ---------------------------------------------------------------------------
#let fig-21-5() = fig-canvas(100, 69.7, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描像素坐标（660×460，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 660, (460 - y) * 100 / 660)
  let c = (325, 415)
  let R = 288
  let on-arc(a, r) = tf(c.at(0) + r * calc.cos(a), c.at(1) - r * calc.sin(a))

  // 均轮大圆弧（圆心即 Earth），右端带箭头
  line(
    ..curve-pts(a => on-arc(a, R), 183deg, -3deg, 70),
    stroke: fig-thin-stroke, mark: (end: ">"),
  )

  // 9 个本轮（圆心在均轮上）：按扫描实测，圆心角 121°→59°，间隔 7.75°，关于竖直线对称（旧稿 8 个、113°→57°）
  for i in range(9) {
    let th = 121deg - i * 7.75deg
    circle(on-arc(th, R), radius: 65 * 100 / 660, stroke: fig-thin-stroke, fill: none)
  }

  // 行星实际轨迹（粗线）：中段折返成圈
  catmull(
    ..(
      (95, 160), (118, 135), (165, 105), (220, 90), (270, 100), (305, 115),
      (322, 130), (336, 165), (327, 200), (312, 168), (322, 130), (345, 115),
      (385, 95), (440, 88), (480, 95), (520, 122), (537, 153),
    ).map(q => tf(q.at(0), q.at(1))),
    tension: 0.5, stroke: fig-stroke,
  )
  // 运动方向箭头
  for ar in (((165, 105), (185, 98)), ((350, 112), (372, 100)), ((455, 89), (475, 92))) {
    line(tf(..ar.at(0)), tf(..ar.at(1)), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  }
  // 行星各时刻位置
  for q in ((118, 135), (220, 90), (310, 118), (345, 117), (313, 168), (340, 168), (327, 200), (450, 88), (521, 123)) {
    circle(tf(..q), radius: 0.85, stroke: none, fill: fig-ink)
  }

  lab(tf(65, 127), [planet])
  circle(tf(..c), radius: 0.8, stroke: fig-thin-stroke, fill: white)
  lab(tf(372, 412), [Earth])
})

// ---------------------------------------------------------------------------
// Fig. 21-6 (p.361 右栏) 哥白尼体系（De revolutionibus 原图摹绘）：七重同心圆
// 轨道沿弧拉丁铭文，中心 Sol，地球圈上带月亮小轨道（Terra）。
// 铭文 I–V 依扫描可辨；VI/VII 后半依扫描不清，黄底存疑。
// ---------------------------------------------------------------------------
#let fig-21-6() = fig-canvas(100, 100, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (50, 50)
  let yb = body => box(fill: note-color, inset: (x: 1.5pt, y: 0.3pt), radius: 1.5pt)[#body]

  for rr in (47, 40, 33, 26.5, 21, 16.5, 11.7) {
    circle(c, radius: rr, stroke: fig-stroke, fill: none)
  }

  // 中心太阳 Sol（无放射线）
  circle((50, 50), radius: 2.4, stroke: fig-stroke, fill: none)
  circle((50, 50), radius: 0.8, stroke: none, fill: fig-ink)
  lab((50, 45.6), [Sol.])

  // 地球圈顶部的小月亮轨道（Terra）
  circle((50, 71), radius: 3.2, stroke: fig-stroke, fill: none)
  circle((50, 71.6), radius: 1.2, stroke: none, fill: fig-ink)
  circle((50.5, 71.8), radius: 0.95, stroke: none, fill: white)
  lab((46.5, 66.4), [Terra])

  // 沿弧铭文：半径取相邻两环之间的带中线；罗马数字上的横线逐字母加，避免弦向斜出
  let ol(t, sz) = t.clusters().map(ch => ([#text(size: sz)[#math.overline(ch)]], 1))
  arc-text(c, 43.5, 150deg, 62deg, ("I. Stellarum fixarum sphaera immobilis.",))
  arc-text(c, 36.5, 140deg, 62deg, ("II. Saturnus anno ", ..ol("XXX", fig-font-size), " revoluitur."))
  arc-text(c, 29.7, 145deg, 55deg, ("III. Iovis ", ..ol("XII", fig-font-size), " annorum revolutio."))
  // IIII 圈：扫描读作 bima（旧稿猜作 biennis，字形不符），见 REVISIONS 第十五节 Fig. 21-6
  arc-text(c, 23.7, 175deg, 100deg, ("IIII. Martis bima revolutio.",))
  arc-text(c, 19.2, 172deg, 121deg, ("V. Telluris",))
  arc-text(c, 19.2, 70deg, 3deg, ("cum orbe Lunari",))
  arc-text(c, 19.2, -8deg, -82deg, ("annua revolutio.",))
  // VI 圈：扫描清楚是 Venus（旧稿作 Veneris）；后半漫漶，据哥白尼原图标准铭文补全，见 REVISIONS
  arc-text(c, 14.1, 165deg, -35deg, ("VI. Venus nono mense reducitur.",))
  // VII 圈：扫描清楚是 Mercurius … dierum（旧稿作 Mercurii … diebus reducitur）；末尾 spacio circuit 漫漶，据原图补全，见 REVISIONS
  arc-text(c, 8.2, 170deg, -151deg, ("VII. Mercurius ", ..ol("LXXX", 0.8 * fig-font-size), " dierum spacio circuit."), size: 0.8 * fig-font-size)
})

// ---------------------------------------------------------------------------
// Fig. 21-7a (p.362 右栏) 第谷地心体系：Saturn/Jupiter/Mars 绕 Sun 的三层大圆，
// Mercury/Venus 小圆绕 Sun；Moon 小圆绕 Earth，月球大圆（月道）上达日下。
// 行星点在各圆顶部，标注沿弧排布。
// ---------------------------------------------------------------------------
#let fig-21-7a() = fig-canvas(105, 103, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.362 重量（200 dpi，1 单位 = 5 px，裁图 525×515 px）：Sun (260,275)，Earth (260,371)；
  // 行星圆半径 Mercury 40 / Venus 61 / Mars 142 / Jupiter 208 / Saturn 250 px，月球大圆（心在 Earth）r=95，月轨 r=24。
  // 旧稿 Mercury–Mars 圆相对 Saturn 偏大 20–60%，月球大圆偏大 ~30%，Earth 太近。
  let k = 0.2
  let P(x, y) = (x * k, (515 - y) * k)
  let S = P(260, 275)
  let E = P(260, 371)

  for rr in (40, 61, 142, 208, 250) {
    circle(S, radius: rr * k, stroke: fig-thin-stroke, fill: none)
  }

  // Sun：水平线 + 放射短线
  line(P(242, 273), P(278, 273), stroke: fig-stroke)
  for a in (20deg, 65deg, 110deg, 155deg, 200deg, 245deg, 290deg, 335deg) {
    line((S.at(0) + 1.5 * calc.cos(a), S.at(1) + 1.5 * calc.sin(a)), (S.at(0) + 4.2 * calc.cos(a), S.at(1) + 4.2 * calc.sin(a)), stroke: fig-thin-stroke)
  }
  lab(P(288, 268), [S])

  // 各圆顶部行星点与沿弧标注
  for p in ((260, 235), (260, 212), (260, 132), (260, 67), (260, 25)) {
    circle(P(..p), radius: 1.2, stroke: none, fill: fig-ink)
  }
  arc-text(S, 259 * k, 82deg, 68deg, ("Saturn",))
  arc-text(S, 223 * k, 80.5deg, 63.4deg, ("Jupiter",))
  arc-text(S, 157 * k, 80deg, 60.7deg, ("Mars",))
  arc-text(S, 79 * k, 77deg, 29.6deg, ("Venus",))
  arc-text(S, 55 * k, 84.6deg, -3deg, ("Mercury",))

  // Moon 大圆（月道，心在 Earth）与 Moon 小轨道
  circle(E, radius: 95 * k, stroke: fig-thin-stroke, fill: none)
  circle(E, radius: 24 * k, stroke: fig-stroke, fill: none)
  circle(P(260, 347), radius: 1.1, stroke: none, fill: fig-ink)
  arc-text(E, 38 * k, 70deg, -24deg, ("Moon",))

  // Earth
  circle(E, radius: 2.0, stroke: none, fill: fig-ink)
  line((E.at(0) - 1.1, E.at(1) - 0.9), (E.at(0) + 1.1, E.at(1) + 1.1), stroke: white)
  lab(P(266, 386), [E])
})

// ---------------------------------------------------------------------------
// Fig. 21-8 (p.363 右栏) 开普勒五正多面体：(a) 立方体—Saturn、(b) 四面体—
// Jupiter、(c) 十二面体—Mars、(d) 二十面体—Earth、(e) 八面体—Venus、
// (f) 八面体（无外接球）—Mercury。
// ---------------------------------------------------------------------------
#let fig-21-8() = fig-canvas(100, 100.5, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.363 重量（200 dpi，裁图 635×638 px，1 单位 = 6.35 px，y 向下像素换算）。
  // 旧稿画布仅 100×62：各圆与多面体纵向压挤、(c)(d)(e) 圆互相重叠且偏大 30–80%，
  // 实测五个球半径 (a)122 (b)102 (c)52 (d)45 (e)38 px，球心分布见下。多面体内部棱线为示意（位置与大小按扫描）。
  let s = 100 / 635
  let P(x, y) = (x * s, (638 - y) * s)
  let seg(p, q, st: fig-stroke) = line(P(..p), P(..q), stroke: st)
  let poly(..pts, st: fig-stroke, fill: none) = line(..pts.pos().map(q => P(..q)), close: true, stroke: st, fill: fill)
  let mix(p, q, t) = (p.at(0) + (q.at(0) - p.at(0)) * t, p.at(1) + (q.at(1) - p.at(1)) * t)
  let ball(c, r) = circle(P(..c), radius: r * s, stroke: fig-thin-stroke, fill: none)
  let arrow-on(c, r, a0, a1) = {
    line(
      ..curve-pts(a => P(c.at(0) + r * calc.cos(a), c.at(1) - r * calc.sin(a)), a0 * 1deg, a1 * 1deg, 8),
      stroke: fig-stroke, mark: (end: ">", fill: fig-ink),
    )
  }
  let pt(x, y) = circle(P(x, y), radius: 0.55, stroke: none, fill: fig-ink)
  // 凸四边形内点判断与短斜线排线（扫描 (a) 立方体两侧面为短斜划线，非整条横线）
  let inside(poly, p) = {
    let sg = ()
    for i in range(poly.len()) {
      let q = poly.at(i)
      let r = poly.at(calc.rem(i + 1, poly.len()))
      sg.push((r.at(0) - q.at(0)) * (p.at(1) - q.at(1)) - (r.at(1) - q.at(1)) * (p.at(0) - q.at(0)))
    }
    sg.all(v => v >= 0) or sg.all(v => v <= 0)
  }
  let dashes(poly, slope, dx0, dx1, y0, y1, gx: 30, gy: 11, len: 15) = {
    for (j, yy) in range(y0, y1, step: gy).enumerate() {
      for xx in range(dx0, dx1, step: gx) {
        let cx = xx + calc.rem(j, 2) * gx / 2
        let p = (cx - len, yy - len * slope)
        let q = (cx + len, yy + len * slope)
        if inside(poly, p) and inside(poly, q) { seg(p, q, st: fig-thin-stroke) }
      }
    }
  }

  // (a) Saturn：圆内接立方体（左、右侧面剖面线）
  ball((160, 165), 122)
  let top = (158, 55)
  let ul = (55, 130)
  let ur = (267, 130)
  let mid = (160, 210)
  let ll = (68, 215)
  let lr = (265, 215)
  let bot = (160, 290)
  poly(top, ur, mid, ul)
  poly(ul, mid, bot, ll)
  poly(mid, ur, lr, bot)
  dashes((ul, mid, bot, ll), 0.45, 60, 170, 140, 290, gx: 22, gy: 9, len: 9)
  dashes((mid, ur, lr, bot), -0.5, 165, 275, 140, 290, gx: 22, gy: 9, len: 9)
  pt(225, 274)
  arrow-on((160, 165), 122, -35, -48)
  lab(P(195, 318), [(a) Saturn])

  // (b) Jupiter：圆内接四面体
  ball((245, 505), 102)
  let apex = (245, 403)
  let bl = (155, 553)
  let br = (333, 553)
  let c0 = (245, 520)
  poly(apex, bl, br)
  seg(apex, c0)
  seg(c0, bl)
  seg(c0, br)
  for yy in (526, 532, 538, 544, 550) {
    let xl = 245 - (yy - 520) / 33 * 90
    let xr = 245 + (yy - 520) / 33 * 88
    seg((xl, yy), (xr, yy), st: fig-thin-stroke)
  }
  for i in range(1, 10) {
    let t = i / 10
    seg(mix(apex, c0, t), mix(apex, br, t), st: fig-thin-stroke)
  }
  pt(278, 603)
  arrow-on((245, 505), 102, -70, -57)
  lab(P(400, 588), [(b) Jupiter])

  // (c) Mars：圆内接十二面体（中央五边形 + 外环五边形面）
  ball((425, 398), 52)
  let ip = ()
  let op = ()
  for k in range(5) {
    ip = ip + ((428 + 26 * calc.cos((270 + 72 * k) * 1deg), 402 - 26 * calc.sin((270 + 72 * k) * 1deg)),)
    op = op + ((425 + 48 * calc.cos((270 + 72 * k) * 1deg), 398 - 48 * calc.sin((270 + 72 * k) * 1deg)),)
  }
  poly(..ip)
  for k in range(5) {
    seg(ip.at(k), op.at(k))
    seg(op.at(k), op.at(calc.rem(k + 1, 5)), st: fig-thin-stroke)
  }
  pt(470, 432)
  arrow-on((425, 398), 52, -40, -25)
  lab(P(500, 467), [(c) Mars])

  // (d) Earth：圆内接二十面体正视投影——外接圆内正六边形，内有朝上大三角、倒三角与横线（按扫描 6 倍放大量得）
  ball((491, 267), 46)
  let hx = ((491, 221), (531, 244), (531, 290), (491, 313), (451, 290), (451, 244))
  poly(..hx)
  let tl = (469, 255)
  let tr = (514, 255)
  let bm = (491, 289)
  seg(hx.at(0), tl)
  seg(hx.at(0), tr)
  seg(tl, tr)
  seg(tl, bm)
  seg(tr, bm)
  seg(tl, (456, 289))
  seg(tr, (528, 290))
  seg((456, 289), (528, 290))
  seg(bm, (491, 313))
  // 排线：上侧两块、左右竖条、底部扇形
  for i in range(1, 4) {
    let t = i / 4
    seg(mix(hx.at(5), hx.at(0), t), mix(tl, hx.at(0), t), st: fig-thin-stroke)
    seg(mix(hx.at(1), hx.at(0), t), mix(tr, hx.at(0), t), st: fig-thin-stroke)
    seg((455 + 4 * i, 247 + 6 * i), (455 + 4 * i, 285), st: fig-thin-stroke)
    seg((524 - 4 * i, 247 + 6 * i), (524 - 4 * i, 285), st: fig-thin-stroke)
    seg(mix((456, 289), (451, 290), t), mix((491, 313), (451, 290), t), st: fig-thin-stroke)
    seg(mix((528, 290), (531, 290), t), mix((491, 313), (531, 290), t), st: fig-thin-stroke)
  }
  for q in ((476, 273), (482, 281), (500, 273), (506, 281)) {
    circle(P(..q), radius: 0.22, stroke: none, fill: fig-ink)
  }
  circle(P(514, 307), radius: 0.7, stroke: none, fill: fig-ink)
  line(P(537, 285), P(537, 260), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  lab(P(552, 333), [(d) Earth])

  // (e) Venus：圆内接八面体
  ball((518, 160), 38)
  poly((515, 127), (550, 160), (518, 195), (480, 160))
  seg((480, 160), (550, 160))
  seg((515, 127), (518, 195))
  for i in range(1, 6) {
    let t = i / 6
    seg(mix((550, 160), (518, 195), t), mix((518, 160), (518, 195), t), st: fig-thin-stroke)
  }
  pt(545, 182)
  lab(P(437, 195), [(e) Venus])

  // (f) Mercury：八面体（球内接于其中）
  poly((553, 40), (580, 70), (552, 103), (525, 72))
  seg((525, 72), (580, 70))
  seg((553, 40), (552, 103))
  circle(P(552, 72), radius: 17 * s, stroke: fig-thin-stroke, fill: none)
  lab(P(460, 85), [(f) Mercury])
})

// ---------------------------------------------------------------------------
// Fig. 21-9 (p.364 右栏) 开普勒等面积定律：椭圆上 Mars，Sun 在左焦点附近；
// 近日侧扇形 A 弧宽、远侧扇形 B 弧窄但矢径长，面积相等；t1–t4 标注。
// ---------------------------------------------------------------------------
#let fig-21-9() = fig-canvas(100, 67.7, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描像素坐标（620×420，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 620, (420 - y) * 100 / 620)
  let ep = a => tf(300 + 275 * calc.cos(a), 200 - 195 * calc.sin(a))

  let t3 = ep(138deg)
  let t4 = ep(-136.5deg)
  let t2 = ep(15.8deg)
  let t1 = ep(-10.3deg)
  let sun = tf(150, 200)

  // 扇形 A（近日侧，弧宽）与 B（远侧，窄）
  line(sun, t3, ..curve-pts(ep, 138deg, 223.5deg, 20), t4, close: true, fill: shade, stroke: none)
  line(sun, t2, ..curve-pts(ep, 15.8deg, -10.3deg, 8), t1, close: true, fill: shade, stroke: none)

  // 椭圆
  line(..curve-pts(ep, 0deg, 360deg, 96), stroke: fig-stroke)

  // 矢径
  line(sun, t3, stroke: fig-thin-stroke)
  line(sun, t4, stroke: fig-thin-stroke)
  line(sun, t2, stroke: fig-thin-stroke)
  line(sun, t1, stroke: fig-thin-stroke)

  // 顶部运动方向箭头（指向左）
  line(ep(68deg), ep(84deg), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))

  // Mars 与 Sun
  circle(ep(62deg), radius: 1.0, stroke: none, fill: fig-ink)
  lab(tf(480, 38), [Mars])
  circle(sun, radius: 1.6, stroke: fig-stroke, fill: white)
  circle(sun, radius: 0.55, stroke: none, fill: fig-ink)
  lab(tf(172, 228), [Sun])

  lab(tf(80, 62), [$t_3$])
  lab(tf(92, 352), [$t_4$])
  lab(tf(568, 138), [$t_2$])
  lab(tf(575, 240), [$t_1$])
  lab(tf(80, 197), [A])
  lab(tf(405, 192), [B])
})

// ---------------------------------------------------------------------------
// Fig. 21-10 (p.366 左栏) 主要行星近似圆轨道（俯视）：Pluto/Neptune/Uranus
// 轨道沿左上对角标注；Pluto 轨道左下段虚线（纸面以下）。
// ---------------------------------------------------------------------------
#let fig-21-10() = fig-canvas(100, 95.5, width: 75%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描像素坐标（660×630，y 向下）换算到画布；各轨道为偏心圆，在右侧近乎相切
  let tf(x, y) = (x * 100 / 660, (630 - y) * 100 / 660)
  let circ(cx, cy, r, a0, a1, st) = line(
    ..curve-pts(a => tf(cx + r * calc.cos(a), cy - r * calc.sin(a)), a0, a1, 72),
    stroke: st,
  )
  // Neptune、Uranus、Saturn、Jupiter、Mars、Earth
  circ(394, 357, 209, 0deg, 360deg, fig-thin-stroke)
  circ(432, 385, 170, 0deg, 360deg, fig-thin-stroke)
  circ(397, 360, 72, 0deg, 360deg, fig-thin-stroke)
  circ(397, 360, 40, 0deg, 360deg, fig-thin-stroke)
  circ(397, 360, 14, 0deg, 360deg, fig-thin-stroke)
  circ(397, 360, 8, 0deg, 360deg, fig-thin-stroke)
  // Pluto：纸面以下的部分为虚线
  circ(320, 315, 270, 200deg, 380deg, fig-thin-stroke)
  circ(320, 315, 270, 20deg, 200deg, dashy)

  // 轨道运动方向小箭头（向左）
  for (x, y) in ((365, 47), (390, 150), (405, 288), (415, 320)) {
    line(tf(x + 14, y), tf(x - 4, y), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  }

  lab(tf(185, 40), [orbit of Pluto])
  lab(tf(327, 125), [orbit of Neptune])
  lab(tf(400, 196), [orbit of Uranus])
  lab(tf(375, 271), [Saturn])
  lab(tf(525, 320), [Jupiter])
  lab(tf(515, 355), [Mars])
  lab(tf(512, 390), [Earth])
  line(tf(476, 322), tf(432, 333), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  line(tf(478, 355), tf(418, 357), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  line(tf(480, 388), tf(405, 366), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
})

// ---------------------------------------------------------------------------
// Fig. 21-11 (p.366 下半页) 斜视行星轨道：各轨道成扁椭圆、近乎共面（平行四边形
// 平面 A–B）；Pluto 轨道倾斜出平面，左下段虚线；内行星标注带指示箭头。
// ---------------------------------------------------------------------------
#let fig-21-11() = fig-canvas(100, 64.1, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描像素坐标（1420×910，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 1420, (910 - y) * 100 / 1420)
  let pl(..pts) = pts.pos().map(q => tf(q.at(0), q.at(1)))

  // 公共平面的四条边（右上角被 Pluto 轨道遮断，上边在 A 处断开）
  line(..pl((10, 465), (470, 130), (765, 140)), stroke: fig-stroke)
  line(..pl((803, 142), (1385, 160)), stroke: fig-stroke)
  line(..pl((1405, 448), (1190, 730), (10, 583)), stroke: fig-stroke)

  // 各行星轨道：平行于公共平面的扁椭圆（Neptune … Venus）
  let cx = 800
  let cy = 402
  for rx in (595, 385, 190, 100, 40, 27, 20) {
    line(
      ..curve-pts(a => tf(cx + rx * calc.cos(a), cy - rx * 0.235 * calc.sin(a)), 0deg, 360deg, 80),
      stroke: fig-thin-stroke,
    )
  }
  circle(tf(cx, cy), radius: 0.5, stroke: none, fill: fig-ink)

  // Pluto 轨道：倾斜的大椭圆，纸面（平面）以上实线，以下虚线
  catmull(
    ..pl(
      (725, 175), (780, 152), (870, 110), (960, 72), (1050, 50), (1150, 42), (1250, 50),
      (1330, 75), (1385, 115), (1395, 160), (1380, 230), (1320, 330), (1230, 430),
      (1130, 515), (1050, 570), (985, 610),
    ),
    tension: 0.5, stroke: fig-stroke,
  )
  catmull(
    ..pl(
      (985, 610), (900, 650), (800, 690), (700, 730), (600, 780), (480, 830),
      (350, 865), (250, 880), (150, 870), (60, 840), (15, 790), (8, 740), (20, 680),
      (60, 620), (130, 540), (220, 450), (310, 370), (420, 285), (530, 225),
      (640, 195), (725, 175),
    ),
    tension: 0.5, stroke: dashy,
  )

  lab(tf(612, 345), [Jupiter])
  lab(tf(752, 332), [Mars])
  lab(tf(855, 332), [Earth])
  lab(tf(967, 350), [Venus])
  bezier(tf(655, 350), tf(718, 388), tf(690, 352), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  line(tf(758, 346), tf(782, 392), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  line(tf(832, 348), tf(811, 392), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  bezier(tf(930, 350), tf(816, 402), tf(900, 395), stroke: fig-thin-stroke, mark: (end: ">", fill: fig-ink))
  lab(tf(630, 442), [Saturn])
  lab(tf(595, 496), [Uranus])
  lab(tf(552, 555), [Neptune])
  lab(tf(520, 772), [Pluto])
  lab(tf(703, 197), [A])
  lab(tf(902, 655), [B])
})

// ---------------------------------------------------------------------------
// Fig. 21-12 (p.367 左栏) 行星与太阳视圆面大小比较：左侧大圆弧为太阳边缘，
// 各行星圆面自上而下按相对大小排成一列（Jupiter/Saturn/Uranus/Neptune 带阴影）。
// ---------------------------------------------------------------------------
#let fig-21-12() = fig-canvas(100, 140.2, width: 50%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描像素坐标（660×925，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 660, (925 - y) * 100 / 660)
  let u = 100 / 660
  let pl(..pts) = pts.pos().map(q => tf(q.at(0), q.at(1)))

  // 外框与太阳边缘大圆弧
  rect(tf(10, 10), tf(648, 912), stroke: fig-stroke, fill: none)
  catmull(
    ..pl((545, 12), (430, 45), (300, 110), (180, 200), (110, 300), (60, 420), (40, 560), (60, 700), (110, 820), (180, 912)),
    tension: 0.5, stroke: (paint: fig-ink, thickness: 1.4pt),
  )
  content(tf(150, 215), text(size: fig-font-size)[edge of Sun's disc], angle: 49deg)

  // 小行星
  circle(tf(345, 178), radius: 4 * u, stroke: none, fill: fig-ink)
  lab(tf(450, 168), [Mercury])
  circle(tf(345, 217), radius: 4.5 * u, stroke: fig-stroke, fill: none)
  lab(tf(440, 214), [Venus])
  circle(tf(345, 258), radius: 4.5 * u, stroke: fig-stroke, fill: none)
  lab(tf(435, 258), [Earth])
  circle(tf(345, 298), radius: 4 * u, stroke: fig-stroke, fill: none)
  lab(tf(435, 298), [Mars])

  // Jupiter
  circle(tf(345, 425), radius: 58 * u, stroke: fig-stroke, fill: none)
  for rr in (50, 43, 36, 29) {
    line(
      ..curve-pts(a => tf(345 + rr * calc.cos(a), 425 - rr * calc.sin(a)), -88deg, 5deg, 14),
      stroke: fig-thin-stroke,
    )
  }
  lab(tf(485, 412), [Jupiter])

  // Saturn（球体 + 倾斜光环）
  circle(tf(360, 566), radius: 50 * u, stroke: fig-stroke, fill: none)
  for rr in (42, 35, 28) {
    line(
      ..curve-pts(a => tf(360 + rr * calc.cos(a), 566 - rr * calc.sin(a)), -80deg, 20deg, 12),
      stroke: fig-thin-stroke,
    )
  }
  for (rx, ry) in ((88, 22), (74, 15)) {
    line(
      ..curve-pts(a => {
        let x = rx * calc.cos(a)
        let y = ry * calc.sin(a)
        tf(350 + x * calc.cos(17deg) - y * calc.sin(17deg), 592 - x * calc.sin(17deg) - y * calc.cos(17deg))
      }, 0deg, 360deg, 48),
      stroke: fig-thin-stroke,
    )
  }
  lab(tf(515, 572), [Saturn])

  // Uranus、Neptune（带新月形阴影）
  for (y, nm, lx) in ((685, [Uranus], 448), (790, [Neptune], 453)) {
    circle(tf(350, y), radius: 22 * u, stroke: fig-stroke, fill: none)
    circle(tf(355, y + 5), radius: 13 * u, stroke: none, fill: fig-ink)
    circle(tf(351, y + 1), radius: 12 * u, stroke: none, fill: white)
    lab(tf(lx, y + 3), nm)
  }

  circle(tf(345, 877), radius: 4.5 * u, stroke: fig-stroke, fill: none)
  lab(tf(455, 876), [Pluto])
})

// ---------------------------------------------------------------------------
// Fig. 21-14 (p.370 左栏) 太阳对行星的引力与质量、距离的关系：内椭圆（地球
// 轨道）与外椭圆（火星轨道），F_e、F_M 指向太阳，R_1、R_2 为日行距离线，
// 公式标注上下。
// ---------------------------------------------------------------------------
#let fig-21-14() = fig-canvas(120, 94.5, width: 90%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描像素坐标（550×520，y 向下）换算到画布
  let tf(x, y) = (x * 100 / 550, (520 - y) * 100 / 550)
  let u = 100 / 550
  let hv = (end: ">", fill: fig-ink)

  // 内椭圆（地球轨道）与外椭圆（火星轨道，闭合）
  line(
    ..curve-pts(a => tf(325 + 160 * calc.cos(a), 239 - 59 * calc.sin(a)), 0deg, 360deg, 72),
    stroke: fig-stroke,
  )
  line(
    ..curve-pts(a => tf(306 + 262 * calc.cos(a), 261 - 124 * calc.sin(a)), 0deg, 360deg, 96),
    stroke: fig-stroke,
  )

  // Sun
  circle(tf(325, 240), radius: 8 * u, stroke: fig-stroke, fill: white)
  circle(tf(325, 240), radius: 2.5 * u, stroke: none, fill: fig-ink)
  lab(tf(362, 228), [Sun])

  // Earth 与 F_e
  circle(tf(190, 210), radius: 6 * u, stroke: none, fill: fig-ink)
  lab(tf(150, 205), [Earth])
  line(tf(205, 214), tf(285, 232), stroke: fig-stroke, mark: hv)
  lab(tf(240, 197), [$arrow(F)_e$])

  // R_1、R_2 距离线（双向箭头）
  line(tf(183, 263), tf(318, 242), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  lab(tf(262, 274), [$R_1$])
  line(tf(334, 250), tf(500, 352), stroke: fig-thin-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  lab(tf(461, 308), [$R_2$])

  // Mars 与 F_M
  circle(tf(450, 376), radius: 6 * u, stroke: none, fill: fig-ink)
  lab(tf(493, 390), [Mars])
  line(tf(440, 368), tf(398, 320), stroke: fig-stroke, mark: hv)
  lab(tf(404, 357), [$arrow(F)_M$])

  lab(tf(290, 52), [$F_e = 4pi^2 K thin display(m_e / R_1^2)$])
  lab(tf(350, 445), [$F_M = 4pi^2 K thin display(m_M / R_2^2)$])
})

// ---------------------------------------------------------------------------
// Fig. 21-15 (p.371 右栏) 两质量 m_1、m_2 之间的引力：相向等大的力矢量
// F_{2-1}、F_{1-2}，下方 R 为质心间距（双箭头尺寸线）。
// ---------------------------------------------------------------------------
#let fig-21-15() = fig-canvas(100, 57.4, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 按扫描 p.371 重量（灰底框 639×367 px，1 单位 = 6.39 px，y 向下）：
  // m1 心 (98,108) r=33，m2 心 (516,108) r=59，R 线 y=304。旧稿两球间距短 23%、m2 偏小 40%，力箭头与 R 的相对位置也不对。
  let s = 100 / 639
  let P(x, y) = (x * s, (367 - y) * s)

  circle(P(98, 108), radius: 33 * s, stroke: fig-stroke, fill: none)
  circle(P(516, 108), radius: 59 * s, stroke: fig-stroke, fill: none)
  lab(P(88, 106), [$m_1$])
  lab(P(540, 108), [$m_2$])

  line(P(98, 108), P(296, 108), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  line(P(516, 108), P(317, 108), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  lab(P(212, 84), [$arrow(F)_(2-1)$])
  lab(P(380, 134), [$arrow(F)_(1-2)$])

  // 球心到 R 线的竖直引线（原书为白色虚线）
  line(P(98, 141), P(98, 304), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  line(P(516, 167), P(516, 304), stroke: (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed"))
  line(P(98, 304), P(516, 304), stroke: fig-stroke, mark: (start: ">", end: ">", fill: fig-ink))
  content(P(307, 304), text(size: fig-font-size)[R], frame: "rect", fill: white, stroke: none, padding: 0.4)
})

// ---------------------------------------------------------------------------
// Fig. 21-17 (p.374 左栏) 卡文迪许扭秤简图：顶棚吊钩悬细丝，丝中部有扭转
// 标记圈，下端经三角吊带连水平轻杆（两端小球）；两个大球置于对角位置，
// F 为小球所受引力。
// ---------------------------------------------------------------------------
#let fig-21-17() = fig-canvas(100, 84, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 顶棚
  line((8, 80), (92, 80), stroke: fig-stroke)
  hatch-up(8, 92, 80, 24, 3)

  // 吊钩与悬丝
  line((50, 80), (50, 77), stroke: fig-stroke)
  line(
    ..curve-pts(a => (50 + 2 * calc.cos(a), 75.5 + 1.5 * calc.sin(a)), -170deg, 100deg, 16),
    stroke: fig-stroke,
  )
  line((50, 74), (50, 26), stroke: fig-stroke)

  // 扭转标记圈
  line(
    ..curve-pts(a => (50 + 5 * calc.cos(a), 50 + 1.7 * calc.sin(a)), 0deg, 360deg, 36),
    stroke: fig-thin-stroke,
  )

  // 三角吊带与横杆
  line((50, 26), (33, 14.6), stroke: fig-stroke)
  line((50, 26), (67, 17.6), stroke: fig-stroke)
  line((25, 13.5), (75, 18.5), stroke: fig-stroke)

  // 小球（空心）
  circle((25, 13.5), radius: 2, stroke: fig-stroke, fill: white)
  circle((75, 18.5), radius: 2, stroke: fig-stroke, fill: white)

  // 大球（实心，对角布置）
  circle((13, 22), radius: 4.5, stroke: none, fill: fig-ink)
  circle((88, 8), radius: 4.5, stroke: none, fill: fig-ink)

  // 力矢量 F
  line((23, 14.5), (17, 19.5), stroke: fig-stroke, mark: (end: ">"))
  lab((12.5, 12.5), [$arrow(F)$])
  line((77, 17), (84, 12), stroke: fig-stroke, mark: (end: ">"))
  lab((87.5, 18), [$arrow(F)$])
})

// ---------------------------------------------------------------------------
// Fig. 21-18 (p.375 上半页) 卡文迪许原始论文装置图摹绘：木架 G、顶梁 H、
// 顶部绞盘 M/p/P 与三角桁架 r–r，中央扭丝架 F–F/E–E、调杆 H–K，横梁 m 两端
// 标尺 A 与小球 x，大球 W 挂于钩 R，箱外灯 L（右箱内火焰）与望远镜 T。
// 原图左缘在扫描页被裁（左上滑轮与灯箱部分可见），绳与重物按可见部分补全。
// ---------------------------------------------------------------------------
#let fig-21-18() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 左右立柱与顶梁（剖面阴影）
  hatch-rect(1.7, 0.3, 8.1, 68.3)
  rect((1.7, 0.3), (8.1, 68.3), stroke: fig-stroke, fill: none)
  hatch-rect(90.8, 0.3, 97.4, 68.3)
  rect((90.8, 0.3), (97.4, 68.3), stroke: fig-stroke, fill: none)
  hatch-rect(8.1, 65.9, 90.8, 68.3)
  rect((8.1, 65.9), (90.8, 68.3), stroke: fig-stroke, fill: none)
  lab((5.4, 64.6), [G])
  lab((5.4, 6.6), [G])
  lab((94, 64.6), [G])
  lab((94, 6.6), [G])
  lab((10.1, 67.2), [H])
  lab((88.3, 67.2), [H])

  // 左上滑轮 m 与绳（绳末端带小重锤）
  circle((2.5, 60.5), radius: 2.2, stroke: fig-stroke, fill: none)
  circle((2.5, 60.5), radius: 0.5, stroke: none, fill: fig-ink)
  lab((0.9, 63.5), [$m$])
  line((4.7, 61.2), (37.6, 62.4), stroke: fig-thin-stroke)
  line((2.5, 58.3), (2.5, 51), stroke: fig-thin-stroke)
  circle((2.5, 50.2), radius: 0.8, stroke: fig-stroke, fill: white)

  // 顶部小滑轮 p 与绞盘 M M，下连 P
  circle((45.8, 66.5), radius: 0.9, stroke: fig-stroke, fill: none)
  lab((47.3, 67.8), [p])
  line((45.8, 65.6), (45.8, 63.9), stroke: fig-stroke)
  rect((37.8, 62.9), (54.4, 63.7), stroke: fig-stroke, fill: none)
  lab((37.8, 61.7), [M])
  lab((54.4, 61.7), [M])
  line((45.8, 62.9), (45.8, 60.8), stroke: fig-stroke)
  lab((43.9, 60.2), [P])

  // 三角桁架 P–r–r 与端部小滑轮、垂线
  line((45.8, 60.3), (30.2, 52), stroke: fig-stroke)
  line((45.8, 60.3), (62.1, 52), stroke: fig-stroke)
  line((30.2, 52.4), (62.1, 52.4), stroke: fig-thin-stroke)
  line((30.2, 51.7), (62.1, 51.7), stroke: fig-thin-stroke)
  lab((28.6, 53.8), [$r$])
  lab((63.6, 53.8), [$r$])
  circle((30.2, 50.6), radius: 1, stroke: none, fill: fig-ink)
  circle((62.1, 50.6), radius: 1, stroke: none, fill: fig-ink)
  line((30.2, 49.6), (30.2, 21.5), stroke: fig-thin-stroke)
  line((62.1, 49.6), (62.1, 21.5), stroke: fig-thin-stroke)

  // 中央扭丝架：枢轴 F F、下展立柱 E E、锥尖 q、梁中 m
  circle((45.9, 48.9), radius: 0.8, stroke: fig-stroke, fill: none)
  line((44.6, 48.9), (47.2, 48.9), stroke: fig-stroke)
  line((45.9, 47.6), (45.9, 50.2), stroke: fig-stroke)
  lab((43.4, 47.6), [F])
  lab((48.4, 47.6), [F])
  line((45, 48.2), (42.5, 22.5), stroke: fig-stroke)
  line((46.8, 48.2), (49.3, 22.5), stroke: fig-stroke)
  lab((41.3, 23.2), [E])
  lab((50.5, 23.2), [E])
  line((42.5, 22.5), (45.9, 20.7), stroke: fig-thin-stroke)
  line((49.3, 22.5), (45.9, 20.7), stroke: fig-thin-stroke)
  lab((43.6, 22.4), [q])
  lab((45.7, 17.2), [m])

  // 调节横杆 H–K（右端旋钮）
  line((48, 49.5), (90.5, 49.5), stroke: fig-stroke)
  lab((49.5, 51.3), [H])
  line((90.5, 48), (90.5, 51), stroke: fig-stroke)
  line(
    ..curve-pts(a => (91.7 + 1.3 * calc.cos(a), 49.5 + 1.9 * calc.sin(a)), -80deg, 80deg, 12),
    stroke: fig-thin-stroke,
  )
  lab((93.5, 50.6), [K])

  // 横梁 m（细长六边形杆，微垂）
  line(
    (21.8, 21), (45.9, 19.7), (73.6, 21), (73.6, 19.8), (45.9, 18.5), (21.8, 19.8),
    close: true, stroke: fig-stroke, fill: none,
  )

  // 左右端结构：标尺 A、小球 x、外标 S、滑轮 D、钩 B C、 hh
  // 左端
  lab((20.6, 22.8), [A])
  rect((22, 12), (26.5, 18), stroke: fig-thin-stroke, fill: none)
  circle((24.2, 15.5), radius: 1.1, stroke: fig-stroke, fill: none)
  lab((24.2, 16.9), [x])
  lab((19.7, 16.5), [S])
  lab((28.2, 14.2), [D])
  lab((23, 10.6), [B])
  lab((26, 10.6), [C])
  lab((29, 17.8), [$h\,h$])
  // 右端
  lab((74.8, 22.8), [A])
  rect((69, 12), (73.5, 18), stroke: fig-thin-stroke, fill: none)
  circle((71.3, 15.5), radius: 1.1, stroke: fig-stroke, fill: none)
  lab((71.3, 16.9), [x])
  lab((75.8, 16.5), [S])
  lab((67.4, 14.2), [D])
  lab((69.5, 10.6), [B])
  lab((72.3, 10.6), [C])
  lab((66.4, 17.8), [$h\,h$])

  // 大球 W（同心弧阴影）与吊钩 R
  for (bx, wlx) in ((31.3, 37.6), (62.9, 57)) {
    circle((bx, 14.2), radius: 4.4, stroke: fig-stroke, fill: none)
    for rr in (3.2, 2.1) {
      line(
        ..curve-pts(a => (bx + rr * calc.cos(a), 14.2 + rr * calc.sin(a)), -160deg, -20deg, 20),
        stroke: fig-thin-stroke,
      )
    }
    line((bx, 9.8), (bx, 8.4), stroke: fig-stroke)
    lab((bx, 7), [R])
    lab((wlx, 15), [W])
  }

  // 左右灯箱与望远镜
  rect((0.5, 21), (5.5, 26.5), stroke: fig-thin-stroke, fill: none)
  line((0.5, 26.5), (5.5, 25), stroke: fig-thin-stroke)
  lab((1.8, 27.8), [L])
  rect((0.5, 18.2), (11, 20.2), stroke: fig-thin-stroke, fill: none)
  lab((6, 16.8), [T])
  rect((89.5, 21), (96.5, 27), stroke: fig-thin-stroke, fill: none)
  // 右箱内火焰
  bezier((92.5, 22), (93, 25.2), (92, 23.5), (93.5, 24), stroke: fig-thin-stroke, fill: none)
  bezier((93, 25.2), (93.5, 22), (93.8, 24), (94.3, 23.2), stroke: fig-thin-stroke, fill: none)
  rect((84, 18.2), (95.5, 20.2), stroke: fig-thin-stroke, fill: none)
  lab((88.5, 16.8), [T])
})
