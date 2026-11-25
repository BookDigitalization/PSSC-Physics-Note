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
  let c = (50, 58)

  circle(c, radius: 44, stroke: fig-stroke, fill: none)
  circle(c, radius: 40.5, stroke: fig-stroke, fill: none)

  // 外球旋转箭头：左上部与右下部各一枚，沿环顺时针
  line(
    ..curve-pts(a => (50 + 42.2 * calc.cos(a), 58 + 42.2 * calc.sin(a)), 118deg, 148deg, 16),
    stroke: fig-stroke, mark: (end: ">"),
  )
  line(
    ..curve-pts(a => (50 + 42.2 * calc.cos(a), 58 + 42.2 * calc.sin(a)), 315deg, 295deg, 16),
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
// Fig. 21-4 (p.360 右栏) 托勒密体系简化图：Earth 左上带月轨圆与新月 Moon；
// 各行星均轮为弧线（带运动方向箭头），行星置于小本轮上（含辐线与箭头）；
// Sun 为均轮上的点（无本轮）。
// ---------------------------------------------------------------------------
#let fig-21-4() = fig-canvas(110, 88, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 均轮弧（圆心偏画面左上），箭头示沿弧运动方向
  let oc = (5, 80)
  let arcs = (
    (39, -95deg, -15deg), (49, -90deg, -12deg), (60, -88deg, -10deg),
    (63, -88deg, -9deg), (67, -86deg, -8deg), (81, -80deg, -6deg),
  )
  for a in arcs {
    line(
      ..curve-pts(th => (oc.at(0) + a.at(0) * calc.cos(th), oc.at(1) + a.at(0) * calc.sin(th)), a.at(1), a.at(2), 30),
      stroke: fig-thin-stroke, mark: (end: ">"),
    )
  }

  // 行星本轮：圆 + 辐线（带箭头）+ 中心点
  let epis = (
    (28.8, 49, 4.7, 0deg), (33.5, 40.2, 5.2, 20deg), (57.1, 44.6, 5.2, 100deg),
    (69.6, 63.5, 5.2, 200deg), (75.9, 40.9, 5.8, -30deg),
  )
  for e in epis {
    circle((e.at(0), e.at(1)), radius: e.at(2), stroke: fig-thin-stroke, fill: none)
    circle((e.at(0), e.at(1)), radius: 0.8, stroke: none, fill: fig-ink)
    line((e.at(0), e.at(1)),
      (e.at(0) + e.at(2) * calc.cos(e.at(3)), e.at(1) + e.at(2) * calc.sin(e.at(3))),
      stroke: fig-thin-stroke, mark: (end: ">"))
  }

  // 行星与太阳标注
  lab((17.4, 49.3), [Mercury])
  lab((43, 40), [Venus])
  circle((37.2, 29.5), radius: 0.9, stroke: none, fill: fig-ink)
  lab((41.5, 29.9), [Sun])
  lab((65.5, 41), [Mars])
  lab((79, 64), [Jupiter])
  lab((88, 42.8), [Saturn])

  // Earth（左上）与月轨圆、新月 Moon
  circle((20, 64.7), radius: 8.9, stroke: fig-thin-stroke, fill: none)
  circle((20, 64.7), radius: 1.3, stroke: none, fill: fig-ink)
  line((19.3, 64), (20.7, 65.4), stroke: white)
  circle((28.4, 67.7), radius: 1.5, stroke: none, fill: fig-ink)
  circle((29.1, 67.7), radius: 1.3, stroke: none, fill: white)
  lab((23.5, 70.5), [Earth])
  lab((32.5, 59.5), [Moon])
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

  // 8 个本轮（圆心在均轮上）
  for i in range(8) {
    let th = 113deg - i * 8deg
    circle(on-arc(th, R), radius: 65 * 100 / 660, stroke: fig-thin-stroke, fill: none)
  }

  // 行星实际轨迹（粗线）：中段折返成圈
  line(
    ..(
      (95, 160), (118, 135), (165, 105), (220, 90), (270, 100), (305, 115),
      (322, 130), (336, 165), (327, 200), (312, 168), (322, 130), (345, 115),
      (385, 95), (440, 88), (480, 95), (520, 122),
    ).map(q => tf(q.at(0), q.at(1))),
    stroke: fig-stroke,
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
  lab((8, 24), [(a) Saturn])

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
  lab((49, 3.5), [(b) Jupiter])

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
  lab((85, -3), [(c) Mars])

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
  lab((95.2, 23), [(d) Earth])

  // (e) Venus：圆内接八面体
  circle((81, 41.5), radius: 10, stroke: fig-thin-stroke, fill: none)
  let mids = ((77.5, 41), (83.5, 43), (86.5, 39.5), (80.5, 37.5))
  line(..mids, close: true, stroke: fig-stroke)
  for m in mids {
    line((82.5, 50), m, stroke: fig-stroke)
    line((82, 33.5), m, stroke: fig-stroke)
  }
  lab((62.5, 42), [(e) Venus])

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
