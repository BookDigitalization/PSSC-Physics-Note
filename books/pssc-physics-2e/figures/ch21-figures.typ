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
#let arc-text(c, r, a0, a1, items) = {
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
            text(size: fig-font-size)[#ch],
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
    "Nov. 1", (25.4, 50.1), (28.3, 52.3),
    "Oct. 1", (25.1, 48.4), (27.4, 45.9),
    "Aug 1", (26.3, 49.5), (30.3, 50.8),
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
  lab((8.7, 68.6), [Aries])
  lab((21.6, 63.4), [Pegasus])
  lab((47, 65.9), [Altair])
  lab((35.6, 51.2), [Aquarius])
  lab((30, 40.3), [Fomalhaut])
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
  let c = (50, 58)

  circle(c, radius: 44, stroke: fig-stroke, fill: none)
  circle(c, radius: 40.5, stroke: fig-stroke, fill: none)
  circle(c, radius: 30.5, stroke: fig-stroke, fill: none)

  // 外球旋转箭头（左上部，指左）与内球旋转箭头（底部，指右）
  line(
    ..curve-pts(a => (50 + 42.2 * calc.cos(a), 58 + 42.2 * calc.sin(a)), 118deg, 148deg, 16),
    stroke: fig-stroke, mark: (end: ">"),
  )
  line(
    ..curve-pts(a => (50 + 30.5 * calc.cos(a), 58 + 30.5 * calc.sin(a)), 253deg, 287deg, 16),
    stroke: fig-stroke, mark: (end: ">"),
  )

  pole-pin(c, 101.5, 108.5)
  pole-pin(c, 14.5, 7.5, bot: true)
  lab((50, 111.5), [N])
  lab((50, 3.2), [S])

  // 顶部轴销旁的旋转弧箭头
  spin-arrow((50, 104.8), 4.5, 1.5)

  // Earth
  circle((52, 57), radius: 1.4, stroke: none, fill: fig-ink)
  line((51.3, 56.3), (52.7, 57.7), stroke: white)
  lab((58.5, 57), [Earth])
})

// ---------------------------------------------------------------------------
// Fig. 21-3b (p.359 右栏) 内套球体剖视图：恒星天球内嵌三层球壳，前方锯齿状
// 切口暴露剖面；earth 居中，planet 在最内壳表面；N/S 轴销与旋转箭头。
// ---------------------------------------------------------------------------
#let fig-21-3b() = fig-canvas(100, 112, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (50, 58)

  // 球壳（切口完成后再补右半可见弧）
  circle(c, radius: 45, stroke: fig-stroke, fill: none)
  circle(c, radius: 33.5, stroke: fig-stroke, fill: none)
  circle(c, radius: 23.5, stroke: fig-stroke, fill: none)
  circle(c, radius: 13.5, stroke: fig-stroke, fill: none)

  // 右侧隐藏轮廓（虚线弧）
  for rr in (38.5, 28.5, 18.5) {
    line(
      ..curve-pts(a => (50 + rr * calc.cos(a), 58 + rr * calc.sin(a)), -62deg, 62deg, 24),
      stroke: dashy,
    )
  }

  // 前方锯齿切口：白色多边形（切口线 + 左侧外圆弧）盖掉被切除的壳层
  let tear = (
    (26, 95), (31, 90), (35, 85.5), (39, 80), (43, 74), (47, 67.5),
    (50.5, 61), (53, 54.5), (53.5, 48), (55.5, 42), (57, 36), (55, 31),
    (52, 27.5),
  )
  let arcpts = curve-pts(
    a => (50 + 45 * calc.cos(a), 58 + 45 * calc.sin(a)),
    -86deg, -237deg, 26,
  )
  line(..tear, ..arcpts, close: true, fill: white, stroke: none)
  // 切口锯齿线与剖面短线
  line(..tear, stroke: fig-stroke)
  tear-hatch(tear)

  // 重画外圆（切口盖掉其左弧）
  circle(c, radius: 45, stroke: fig-stroke, fill: none)

  // 左侧撕裂小三角
  for t in (((25, 65), (29, 67), (29, 63)), ((27, 57), (31, 59), (31, 55)), ((49.5, 25), (52.5, 26.3), (52.5, 23.7))) {
    line(..t, close: true, fill: fig-ink, stroke: none)
  }

  pole-pin(c, 102.5, 109.5)
  pole-pin(c, 13.5, 6.5, bot: true)
  lab((50, 111.7), [N])
  lab((50, 2.6), [S])
  spin-arrow((50, 105.8), 4.5, 1.5)

  // 恒星天球名称沿上弧
  arc-text(c, 50, 133deg, 96deg, ("Celestial",))
  arc-text(c, 50, 88deg, 54deg, ("Sphere",))

  // earth 与 planet
  circle((46, 57), radius: 1.4, stroke: none, fill: fig-ink)
  line((45.3, 56.3), (46.7, 57.7), stroke: white)
  lab((38.5, 57), [earth])
  circle((56, 44), radius: 1.2, stroke: none, fill: fig-ink)
  lab((49, 44), [planet])
})

// ---------------------------------------------------------------------------
// Fig. 21-4 (p.360 右栏) 托勒密体系简化图：以 Earth 为心的同心圆轨道，
// 各行星以"点＋外环"符号置于轨道上（Saturn 大圆越出画面被裁）。
// ---------------------------------------------------------------------------
#let fig-21-4() = fig-canvas(110, 88, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (42, 46)

  for rr in (8, 14, 20.5, 27.5, 35, 41) {
    circle(c, radius: rr, stroke: fig-thin-stroke, fill: none)
  }
  // Saturn 大圆（画面内可见的两段弧）
  for (a0, a1) in ((-113deg, 56deg), (123deg, 146deg)) {
    line(
      ..curve-pts(a => (42 + 49 * calc.cos(a), 46 + 49 * calc.sin(a)), a0, a1, 36),
      stroke: fig-thin-stroke,
    )
  }

  // 行星：点 + 外环
  let planets = (
    (44.1, 38.3), (47.5, 35.2), [Moon],
    (28.8, 41.2), (24, 38.8), [Mercury],
    (39.1, 25.7), (39.5, 21.8), [Venus],
    (47.7, 19.2), (48, 15.6), [Sun],
    (77, 46), (81.5, 46), [Mars],
    (73.4, 72.4), (78, 74.6), [Jupiter],
    (90.5, 52.8), (97.5, 53.6), [Saturn],
  )
  for i in range(0, planets.len(), step: 3) {
    circle(planets.at(i), radius: 2.4, stroke: fig-thin-stroke, fill: none)
    circle(planets.at(i), radius: 0.85, stroke: none, fill: fig-ink)
    lab(planets.at(i + 1), planets.at(i + 2))
  }

  // Earth
  circle((42, 46), radius: 1.3, stroke: none, fill: fig-ink)
  line((41.3, 45.3), (42.7, 46.7), stroke: white)
  lab((42, 50.3), [Earth])
})

// ---------------------------------------------------------------------------
// Fig. 21-5 (p.360 右栏) 本轮运动：大圆（均轮）上串 9 个小本轮，行星点在
// 本轮上；粗线为行星实际轨迹（中段折返打圈），Earth 在大圆内右下。
// ---------------------------------------------------------------------------
#let fig-21-5() = fig-canvas(100, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (50, 26)

  // 均轮大圆（底部越出画面，画可见弧）
  line(
    ..curve-pts(a => (50 + 36 * calc.cos(a), 26 + 36 * calc.sin(a)), -46deg, 226deg, 68),
    stroke: fig-thin-stroke,
  )

  // 9 个本轮与行星点
  for i in range(9) {
    let th = 118deg - i * 12deg
    let cc = (50 + 36 * calc.cos(th), 26 + 36 * calc.sin(th))
    circle(cc, radius: 6.5, stroke: fig-thin-stroke, fill: none)
    let pa = th + 70deg
    circle((cc.at(0) + 6.5 * calc.cos(pa), cc.at(1) + 6.5 * calc.sin(pa)), radius: 0.85, stroke: none, fill: fig-ink)
  }

  // 行星实际轨迹（粗线）：左上起点 → 沿本轮顶部 → 中段折返圈 → 右下箭头
  line(
    (16, 48.5), (20, 51), (27, 53), (34, 53.5), (41, 52), (47, 48),
    (51, 43), (54, 37), (53, 32.5), (50, 31), (49.5, 34), (52, 39),
    (57, 41), (63, 40), (69, 37), (75, 32.5), (81, 27.5), (86, 22.5),
    (89, 19),
    stroke: fig-stroke, mark: (end: ">"),
  )

  lab((10, 47.5), [planet])
  circle((66, 10), radius: 1.3, stroke: none, fill: fig-ink)
  line((65.3, 9.3), (66.7, 10.7), stroke: white)
  lab((70.5, 10), [Earth])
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

  for rr in (47, 40, 33, 26, 20, 14.5, 10) {
    circle(c, radius: rr, stroke: fig-stroke, fill: none)
  }

  // 中心太阳 Sol
  circle((50, 50), radius: 3, stroke: fig-stroke, fill: none)
  circle((50, 50), radius: 0.9, stroke: none, fill: fig-ink)
  for k in range(8) {
    let a = k * 45deg
    line((50 + 3.6 * calc.cos(a), 50 + 3.6 * calc.sin(a)), (50 + 5 * calc.cos(a), 50 + 5 * calc.sin(a)), stroke: fig-thin-stroke)
  }
  lab((44.5, 44), [Sol.])

  // 地球圈顶部的小月亮轨道（Terra）
  circle((50, 70), radius: 3.2, stroke: fig-stroke, fill: none)
  circle((50, 70.6), radius: 1.2, stroke: none, fill: fig-ink)
  circle((50.5, 70.8), radius: 0.95, stroke: none, fill: white)
  lab((46.5, 65.6), [Terra])

  // 沿弧铭文
  arc-text(c, 47, 150deg, 62deg, ("I. Stellarum fixarum sphaera immobilis.",))
  arc-text(c, 40, 134deg, 70deg, ("II. Saturnus anno ", ($overline("xxx")$, 4), " revoluitur."))
  arc-text(c, 33, 130deg, 74deg, ("III. Iovis ", ($overline("xii")$, 4), " annorum revolutio."))
  // TODO p.361：IV 圈铭文中段印刷漫漶，"biennis" 依字形与文义读出
  arc-text(c, 26, 130deg, 78deg, ("IIII. Martis ", (yb[biennis], 7.5), " revolutio."))
  arc-text(c, 20, 170deg, 118deg, ("V. Telluris",))
  arc-text(c, 20, 88deg, 15deg, ("cum orbe Lunari",))
  arc-text(c, 20, -5deg, -78deg, ("annua revolutio.",))
  // TODO p.361：VI 圈铭文后半漫漶，试读 "mense reducitur."
  arc-text(c, 14.5, 166deg, -92deg, ("VI. Veneris nono ", (yb[mense reducitur.], 16.5)))
  // TODO p.361：VII 圈铭文后半漫漶，试读 "diebus reducitur."
  arc-text(c, 10, 170deg, -118deg, ("VII. Mercurii ", ($overline("lxxx")$, 4), " ", (yb[diebus reducitur.], 17.5)))
})

// ---------------------------------------------------------------------------
// Fig. 21-7a (p.362 右栏) 第谷地心体系：Saturn/Jupiter/Mars 绕 Sun 的三层大圆，
// Mercury/Venus 小圆绕 Sun；Moon 小圆绕 Earth，月球大圆（月道）上达日下。
// 行星点在各圆顶部，标注沿弧排布。
// ---------------------------------------------------------------------------
#let fig-21-7a() = fig-canvas(100, 106, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let s = (50, 57)

  for rr in (12, 19, 30, 38.5, 46) {
    circle(s, radius: rr, stroke: fig-thin-stroke, fill: none)
  }

  // Sun：水平线 + 放射短线
  line((44, 57), (56, 57), stroke: fig-stroke)
  for a in (20deg, 65deg, 110deg, 155deg, 200deg, 245deg, 290deg, 335deg) {
    line((50 + 3 * calc.cos(a), 57 + 3 * calc.sin(a)), (50 + 6.5 * calc.cos(a), 57 + 6.5 * calc.sin(a)), stroke: fig-thin-stroke)
  }
  lab((58.5, 57.5), [S])

  // 各圆顶部行星点与沿弧标注
  for p in ((50, 69), (50, 76), (50, 87), (50, 95.5), (50, 103)) {
    circle(p, radius: 1.2, stroke: none, fill: fig-ink)
  }
  arc-text(s, 48.8, 62deg, 40deg, ("Saturn",))
  arc-text(s, 41, 60deg, 38deg, ("Jupiter",))
  arc-text(s, 32.6, 55deg, 36deg, ("Mars",))
  arc-text(s, 21.6, 52deg, 27deg, ("Venus",))
  arc-text(s, 14.6, 48deg, 14deg, ("Mercury",))

  // Moon 大圆（月道）与 Moon 小轨道
  circle((50, 28), radius: 25, stroke: fig-thin-stroke, fill: none)
  circle((50, 28), radius: 6, stroke: fig-stroke, fill: none)
  circle((50, 34), radius: 1.1, stroke: none, fill: fig-ink)
  arc-text((50, 28), 8.6, 48deg, -12deg, ("Moon",))

  // Earth
  circle((50, 28), radius: 2.2, stroke: none, fill: fig-ink)
  line((48.8, 27), (51.2, 29), stroke: white)
  line((48.8, 28.6), (51.2, 30.6), stroke: white)
  lab((54.5, 23.5), [E])
})

// ---------------------------------------------------------------------------
// Fig. 21-8 (p.363 右栏) 开普勒五正多面体：(a) 立方体—Saturn、(b) 四面体—
// Jupiter、(c) 十二面体—Mars、(d) 二十面体—Earth、(e) 八面体—Venus、
// (f) 八面体（无外接球）—Mercury。
// ---------------------------------------------------------------------------
#let fig-21-8() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // (a) Saturn：圆内接立方体（正面与顶面加剖面线）
  circle((24, 45.5), radius: 18.5, stroke: fig-thin-stroke, fill: none)
  line(
    (13, 39), (27, 39), (27, 53), (13, 53), (13, 39),
    stroke: fig-stroke,
  )
  line(
    (20.5, 33.5), (34.5, 33.5), (34.5, 47.5), (20.5, 47.5), (20.5, 33.5),
    stroke: fig-stroke,
  )
  for p in ((13, 39), (27, 39), (27, 53), (13, 53)) {
    line(p, (p.at(0) + 7.5, p.at(1) - 5.5), stroke: fig-stroke)
  }
  for yy in (41, 43.5, 46, 48.5, 51) {
    line((13, yy), (27, yy), stroke: fig-thin-stroke)
  }
  for i in range(1, 5) {
    line((13 + 3.5 * i, 53), (20.5 + 3.5 * i, 47.5), stroke: fig-thin-stroke)
  }
  line(
    ..curve-pts(a => (24 + 21 * calc.cos(a), 45.5 + 21 * calc.sin(a)), -60deg, -33deg, 14),
    stroke: fig-stroke, mark: (end: ">"),
  )
  lab((17, 22), [(a) Saturn])

  // (b) Jupiter：圆内接四面体
  circle((28, 10.5), radius: 15.5, stroke: fig-thin-stroke, fill: none)
  line((28, 23), (13, 2), (43, 2), (28, 23), stroke: fig-stroke)
  line((28, 23), (30, 8.5), stroke: fig-stroke)
  line((13, 2), (30, 8.5), (43, 2), stroke: fig-stroke)
  for yy in (5, 8, 11, 14, 17, 20) {
    let xl = 13 + (yy - 2) / 21 * 15
    let xr = 43 - (yy - 2) / 21 * 15
    line((xl, yy), (xr, yy), stroke: fig-thin-stroke)
  }
  line(
    ..curve-pts(a => (28 + 18 * calc.cos(a), 10.5 + 18 * calc.sin(a)), -57deg, -32deg, 14),
    stroke: fig-stroke, mark: (end: ">"),
  )
  lab((48, 3.5), [(b) Jupiter])

  // (c) Mars：圆内接十二面体（前后双五边形 + 连线）
  circle((76, 10), radius: 10.5, stroke: fig-thin-stroke, fill: none)
  let fp = ()
  let bp = ()
  for k in range(5) {
    let a = 90deg - k * 72deg
    fp = fp + ((74 + 6.5 * calc.cos(a), 9 + 6.5 * calc.sin(a)),)
    let b = 126deg - k * 72deg
    bp = bp + ((77 + 6.5 * calc.cos(b), 12 + 6.5 * calc.sin(b)),)
  }
  line(..fp, close: true, stroke: fig-thin-stroke)
  line(..bp, close: true, stroke: fig-thin-stroke)
  for k in range(5) {
    line(fp.at(k), bp.at(k), stroke: fig-thin-stroke)
    line(fp.at(k), bp.at(calc.rem(k + 4, 5)), stroke: fig-thin-stroke)
  }
  lab((83.5, 1.5), [(c) Mars])

  // (d) Earth：圆内接二十面体（前后双三角 + 连线）
  circle((79, 25), radius: 11.5, stroke: fig-thin-stroke, fill: none)
  let t1 = ((79, 32), (71.5, 21), (86.5, 21))
  let t2 = ((83, 29), (75.5, 18), (90.5, 18))
  line(..t1, close: true, stroke: fig-stroke)
  line(..t2, close: true, stroke: fig-stroke)
  for k in range(3) {
    line(t1.at(k), t2.at(k), stroke: fig-thin-stroke)
    line(t1.at(k), t2.at(calc.rem(k + 1, 3)), stroke: fig-thin-stroke)
  }
  lab((94.5, 23), [(d) Earth])

  // (e) Venus：圆内接八面体
  circle((81, 41.5), radius: 10, stroke: fig-thin-stroke, fill: none)
  let mids = ((77.5, 41), (83.5, 43), (86.5, 39.5), (80.5, 37.5))
  line(..mids, close: true, stroke: fig-stroke)
  for m in mids {
    line((82.5, 50), m, stroke: fig-stroke)
    line((82, 33.5), m, stroke: fig-stroke)
  }
  lab((69.5, 42), [(e) Venus])

  // (f) Mercury：八面体（外无球——球内接于其中）
  let mids2 = ((84.5, 55.5), (89.5, 57.3), (91.5, 54.5), (86, 52.8))
  line(..mids2, close: true, stroke: fig-stroke)
  for m in mids2 {
    line((88.5, 61.5), m, stroke: fig-stroke)
    line((87.5, 50.5), m, stroke: fig-stroke)
  }
  lab((78.5, 57.5), [(f) Mercury])
})

// ---------------------------------------------------------------------------
// Fig. 21-9 (p.364 右栏) 开普勒等面积定律：椭圆上 Mars，Sun 在左焦点附近；
// 近日侧扇形 A 弧宽、远侧扇形 B 弧窄但矢径长，面积相等；t1–t4 标注。
// ---------------------------------------------------------------------------
#let fig-21-9() = fig-canvas(100, 58, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (50, 28)
  let ep = a => (50 + 38 * calc.cos(a), 28 + 20 * calc.sin(a))

  let t2 = ep(140deg)
  let t4 = ep(218deg)
  let t3 = ep(42deg)
  let t1 = ep(-40deg)
  let sun = (26, 28)

  // 扇形 A（近日侧，弧宽）与 B（远侧，弧窄）
  line(sun, t2, ..curve-pts(ep, 140deg, 218deg, 20), t4, close: true, fill: shade, stroke: none)
  line(sun, t3, ..curve-pts(ep, 42deg, -40deg, 20), t1, close: true, fill: shade, stroke: none)

  // 椭圆
  line(..curve-pts(ep, 0deg, 360deg, 96), stroke: fig-stroke)

  // 矢径
  line(sun, t2, stroke: fig-thin-stroke)
  line(sun, t4, stroke: fig-thin-stroke)
  line(sun, t3, stroke: fig-thin-stroke)
  line(sun, t1, stroke: fig-thin-stroke)

  // 顶部运动方向箭头（指向左）
  line(ep(96deg), ep(112deg), stroke: fig-stroke, mark: (end: ">"))

  // Mars 与 Sun
  circle(ep(76deg), radius: 1.5, stroke: none, fill: fig-ink)
  lab((63.5, 49.5), [Mars])
  circle(sun, radius: 2, stroke: fig-stroke, fill: white)
  circle(sun, radius: 0.7, stroke: none, fill: fig-ink)
  lab((26, 23), [Sun])

  lab((16, 43.5), [$t_2$])
  lab((15, 12.5), [$t_4$])
  lab((82, 43.5), [$t_3$])
  lab((82.5, 12.5), [$t_1$])
  lab((21, 29.5), [A])
  lab((55, 29.5), [B])
})

// ---------------------------------------------------------------------------
// Fig. 21-10 (p.366 左栏) 主要行星近似圆轨道（俯视）：Pluto/Neptune/Uranus
// 轨道沿左上对角标注；Pluto 轨道左下段虚线（纸面以下）。
// ---------------------------------------------------------------------------
#let fig-21-10() = fig-canvas(100, 78, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (38, 36)

  for rr in (26.5, 20.5, 14.5, 9.5, 6, 3.5) {
    circle(c, radius: rr, stroke: fig-thin-stroke, fill: none)
  }
  // Pluto 轨道：实线 + 左下虚线段
  line(
    ..curve-pts(a => (38 + 33 * calc.cos(a), 36 + 33 * calc.sin(a)), -60deg, 175deg, 60),
    stroke: fig-thin-stroke,
  )
  line(
    ..curve-pts(a => (38 + 33 * calc.cos(a), 36 + 33 * calc.sin(a)), 175deg, 300deg, 32),
    stroke: dashy,
  )

  // 太阳与行星点
  circle(c, radius: 1.5, stroke: fig-thin-stroke, fill: none)
  circle(c, radius: 0.6, stroke: none, fill: fig-ink)
  for (rr, da) in ((14.5, 75deg), (9.5, 75deg), (6, 75deg), (3.5, 75deg)) {
    circle((38 + rr * calc.cos(da), 36 + rr * calc.sin(da)), radius: 0.8, stroke: none, fill: fig-ink)
  }

  lab((8, 70), [orbit of Pluto])
  lab((17, 62), [orbit of Neptune])
  lab((25, 54), [orbit of Uranus])
  lab((38, 53.5), [Saturn])
  lab((48, 49.5), [Jupiter])
  lab((48, 45.5), [Mars])
  lab((48, 42), [Earth])
  line((45.8, 48.8), (44.4, 44.2), stroke: fig-thin-stroke, mark: (end: ">"))
  line((45.7, 44.9), (42.5, 41.3), stroke: fig-thin-stroke, mark: (end: ">"))
  line((45.3, 41.4), (40.8, 39), stroke: fig-thin-stroke, mark: (end: ">"))
})

// ---------------------------------------------------------------------------
// Fig. 21-11 (p.366 下半页) 斜视行星轨道：各轨道成扁椭圆、近乎共面（平行四边形
// 平面 A–B）；Pluto 轨道倾斜出平面，左下段虚线；内行星标注带指示箭头。
// ---------------------------------------------------------------------------
#let fig-21-11() = fig-canvas(100, 62, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let c = (52, 37)
  let phi = 8deg
  let el = (rx, ry) => {
    let f = a => {
      let x = rx * calc.cos(a)
      let y = ry * calc.sin(a)
      (c.at(0) + x * calc.cos(phi) - y * calc.sin(phi), c.at(1) + x * calc.sin(phi) + y * calc.cos(phi))
    }
    f
  }

  // 公共平面（平行四边形）
  line((2, 41), (52, 60), (98, 39), (48, 20), close: true, stroke: fig-stroke)

  // 各行星轨道扁椭圆
  for (rx, dashed) in ((44, true), (30, false), (24.5, false), (19, false), (13.5, false), (9.5, false), (6.5, false), (4, false)) {
    let f = el(rx, rx * 0.3)
    if dashed {
      line(..curve-pts(f, -40deg, 190deg, 60), stroke: fig-thin-stroke)
      line(..curve-pts(f, 190deg, 320deg, 34), stroke: dashy)
    } else {
      line(..curve-pts(f, 0deg, 360deg, 72), stroke: fig-thin-stroke)
    }
  }

  // 太阳
  circle(c, radius: 1.8, stroke: fig-thin-stroke, fill: none)
  circle(c, radius: 0.7, stroke: none, fill: fig-ink)

  lab((39, 40.5), [Jupiter])
  lab((55, 41), [Mars])
  lab((61, 40.5), [Earth])
  lab((68, 39), [Venus])
  line((41.5, 39.6), (48, 37.3), stroke: fig-thin-stroke, mark: (end: ">"))
  line((54.5, 39.6), (53, 37.4), stroke: fig-thin-stroke, mark: (end: ">"))
  line((59.5, 39.3), (56, 37.3), stroke: fig-thin-stroke, mark: (end: ">"))
  line((65.5, 38.4), (58, 36.9), stroke: fig-thin-stroke, mark: (end: ">"))
  lab((44, 31), [Saturn])
  lab((38, 27.5), [Uranus])
  lab((34.5, 24), [Neptune])
  lab((34, 10), [Pluto])
  lab((49, 53.5), [A])
  lab((64, 18), [B])
})

// ---------------------------------------------------------------------------
// Fig. 21-12 (p.367 左栏) 行星与太阳视圆面大小比较：左侧大圆弧为太阳边缘，
// 各行星圆面自上而下按相对大小排成一列（Jupiter/Saturn/Uranus/Neptune 带阴影）。
// ---------------------------------------------------------------------------
#let fig-21-12() = fig-canvas(100, 74, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  rect((6, 4), (94, 70), stroke: fig-stroke, fill: none)

  // 太阳边缘大圆弧
  line(
    ..curve-pts(a => (-32 + 65 * calc.cos(a), 37 + 65 * calc.sin(a)), -30.5deg, 30.5deg, 26),
    stroke: fig-stroke,
  )
  content((37, 44), text(size: fig-font-size)[edge of Sun's disc], angle: 62deg)

  // 行星列
  circle((44, 62), radius: 0.55, stroke: none, fill: fig-ink)
  lab((49.5, 62), [Mercury])
  circle((44, 57.5), radius: 1.5, stroke: fig-stroke, fill: none)
  lab((50, 57.5), [Venus])
  circle((44, 53), radius: 1.5, stroke: fig-stroke, fill: none)
  lab((50, 53), [Earth])
  circle((44, 48.5), radius: 0.8, stroke: none, fill: fig-ink)
  lab((49.5, 48.5), [Mars])

  circle((45, 38), radius: 6.5, stroke: fig-stroke, fill: none)
  for rr in (5.5, 4.5, 3.5) {
    line(
      ..curve-pts(a => (45 + rr * calc.cos(a), 38 + rr * calc.sin(a)), 190deg, 255deg, 14),
      stroke: fig-thin-stroke,
    )
  }
  lab((54.5, 38), [Jupiter])

  circle((45, 26.5), radius: 4.8, stroke: fig-stroke, fill: none)
  // 土星环
  line(
    ..curve-pts(a => {
      let x = 10 * calc.cos(a)
      let y = 2.6 * calc.sin(a)
      (45 + x * calc.cos(-18deg) - y * calc.sin(-18deg), 26.5 + x * calc.sin(-18deg) + y * calc.cos(-18deg))
    }, 0deg, 360deg, 48),
    stroke: fig-stroke,
  )
  for rr in (3.8, 2.9) {
    line(
      ..curve-pts(a => (45 + rr * calc.cos(a), 26.5 + rr * calc.sin(a)), 190deg, 250deg, 12),
      stroke: fig-thin-stroke,
    )
  }
  lab((54.5, 26.5), [Saturn])

  circle((45, 17.5), radius: 2.9, stroke: fig-stroke, fill: none)
  for rr in (2.2, 1.5) {
    line(
      ..curve-pts(a => (45 + rr * calc.cos(a), 17.5 + rr * calc.sin(a)), 195deg, 250deg, 10),
      stroke: fig-thin-stroke,
    )
  }
  lab((50.5, 17.5), [Uranus])

  circle((45, 11.5), radius: 2.9, stroke: fig-stroke, fill: none)
  for rr in (2.2, 1.5) {
    line(
      ..curve-pts(a => (45 + rr * calc.cos(a), 11.5 + rr * calc.sin(a)), 195deg, 250deg, 10),
      stroke: fig-thin-stroke,
    )
  }
  lab((50.5, 11.5), [Neptune])

  circle((45, 6.5), radius: 0.9, stroke: fig-stroke, fill: none)
  lab((49.5, 6.5), [Pluto])
})

// ---------------------------------------------------------------------------
// Fig. 21-14 (p.370 左栏) 太阳对行星的引力与质量、距离的关系：内椭圆（地球
// 轨道）与外椭圆（火星轨道），F_e、F_M 指向太阳，R_1、R_2 为日行距离线，
// 公式标注上下。
// ---------------------------------------------------------------------------
#let fig-21-14() = fig-canvas(100, 70, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 内椭圆（地球轨道）与外椭圆（火星轨道）
  line(
    ..curve-pts(a => (46 + 26 * calc.cos(a), 34 + 10 * calc.sin(a)), 0deg, 360deg, 72),
    stroke: fig-stroke,
  )
  line(
    ..curve-pts(a => (48 + 44 * calc.cos(a), 30 + 20 * calc.sin(a)), 0deg, 360deg, 96),
    stroke: fig-stroke,
  )

  // Sun
  circle((60, 35), radius: 2, stroke: fig-stroke, fill: white)
  circle((60, 35), radius: 0.7, stroke: none, fill: fig-ink)
  lab((66.5, 36.5), [Sun])

  // Earth 与 F_e
  circle((23.5, 39), radius: 1.3, stroke: none, fill: fig-ink)
  lab((16.5, 40.5), [Earth])
  line((25.5, 38.3), (56, 35.5), stroke: fig-stroke, mark: (end: ">"))
  lab((38, 41), [$arrow(F)_e$])

  // R_1 距离线（指向左下）
  line((58, 33.5), (30, 25.5), stroke: fig-stroke, mark: (end: ">"))
  lab((40, 24.3), [$R_1$])

  // Mars、R_2 与 F_M
  circle((86.9, 20.6), radius: 1.5, stroke: none, fill: fig-ink)
  lab((91.5, 17.5), [Mars])
  line((62, 33), (82, 23), stroke: fig-stroke, mark: (end: ">"))
  lab((75.5, 30.5), [$R_2$])
  line((80, 22), (66, 31.5), stroke: fig-stroke, mark: (end: ">"))
  lab((62.5, 25), [$arrow(F)_M$])

  lab((46, 66), [$arrow(F)_e = 4pi^2 K (m_e / R_1^2)$])
  lab((58, 4.5), [$arrow(F)_M = 4pi^2 K (m_M / R_2^2)$])
})

// ---------------------------------------------------------------------------
// Fig. 21-15 (p.371 右栏) 两质量 m_1、m_2 之间的引力：相向等大的力矢量
// F_{2-1}、F_{1-2}，下方 R 为质心间距（双箭头尺寸线）。
// ---------------------------------------------------------------------------
#let fig-21-15() = fig-canvas(100, 48, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  circle((19, 40.5), radius: 4.3, stroke: fig-stroke, fill: none)
  lab((19, 40.5), [$m_1$])
  circle((69, 41), radius: 5.4, stroke: fig-stroke, fill: none)
  lab((69, 41), [$m_2$])

  line((24, 41), (46, 41), stroke: fig-stroke, mark: (end: ">"))
  lab((35, 44), [$arrow(F)_(2-1)$])
  line((63, 38.6), (41, 38.6), stroke: fig-stroke, mark: (end: ">"))
  lab((52, 35.6), [$arrow(F)_(1-2)$])

  line((19, 36.2), (19, 26), stroke: fig-thin-stroke)
  line((69, 35.6), (69, 26), stroke: fig-thin-stroke)
  line((19, 26), (69, 26), stroke: fig-stroke, mark: (start: ">", end: ">"))
  lab((44, 28.5), [R])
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

  // 左上滑轮与绳（原图此角被裁）
  circle((2.5, 60.5), radius: 2.2, stroke: fig-stroke, fill: none)
  circle((2.5, 60.5), radius: 0.5, stroke: none, fill: fig-ink)
  line((4.7, 61.2), (37.6, 62.4), stroke: fig-thin-stroke)
  line((2.5, 58.3), (2.5, 51), stroke: fig-thin-stroke)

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
  bezier((92.5, 22), (92, 23.5), (93.5, 24), (93, 25.2), stroke: fig-thin-stroke, fill: none)
  bezier((93, 25.2), (93.8, 24), (94.3, 23.2), (93.5, 22), stroke: fig-thin-stroke, fill: none)
  rect((84, 18.2), (95.5, 20.2), stroke: fig-thin-stroke, fill: none)
  lab((88.5, 16.8), [T])
})
