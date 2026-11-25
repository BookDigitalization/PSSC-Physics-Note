// 书末 Answers to Short Problems 专用 CeTZ 线条图（p.680–682）。
// 原书这 4 处插图无图号与图题，按 // FIG AN-M 注释与扫描页逐图重绘；
// 图中文字一律为真文字。抽象坐标 y 向上。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// Catmull-Rom 采样成平滑折线（避免多段 bezier 打结），取自 ch29-figures.typ。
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

// ---- AN-1：答案 12-5 测绘员 / 塔 / 镜面示意（p.680）----
// 外框内：first surveyor 与 second surveyor 两个观测点，real position of tower
// 与 apparent position of tower 两个塔位；视线为粗实线箭头，两条虚线延长到 apparent，
// apparent 处另有一支短箭头。按扫描 @200 dpi 的像素坐标重绘。
#let fig-AN-1() = fig-canvas(660, 360, width: 62%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x, 360 - y)
  let t(x, y, s) = content(P(x, y), text(size: fig-font-size)[#s])
  let mk = (end: (symbol: ">", fill: fig-ink))
  let thick = fig-stroke * 1.6
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  rect(P(8, 8), P(648, 352), stroke: fig-stroke)
  line(P(303, 135), P(622, 194), stroke: dash)
  line(P(200, 270), P(622, 194), stroke: dash)
  line(P(303, 135), P(138, 104), stroke: thick, mark: mk)
  line(P(303, 137), P(178, 270), stroke: thick, mark: (end: (symbol: ">", fill: fig-ink), pos: 0.55))
  line(P(172, 275), P(66, 293), stroke: thick, mark: mk)
  line(P(157, 286), P(197, 264), P(204, 271), P(164, 293), close: true, stroke: fig-stroke, fill: white)
  line(P(607, 214), P(621, 198), stroke: fig-stroke, mark: mk)
  for p in ((133, 103), (303, 135), (62, 293), (622, 194)) { circle(P(..p), radius: 6, fill: fig-ink, stroke: none) }
  t(125, 80, [first surveyor])
  t(380, 91, [real position]); t(352, 118, [of tower])
  t(228, 291, [mirror]); t(128, 327, [second surveyor])
  t(540, 248, [apparent position]); t(482, 276, [of tower])
})

// ---- AN-2：答案 13-12 空气 / 玻璃界面光路（p.681）----
// 水平界面，air 在上、glass 在下。光自玻璃右下入射，界面处一支反射回玻璃左下、
// 一支折射入空气左上。原书交点处未画法线，此处照录（见 notes）。
#let fig-AN-2() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((6, 5), (94, 55), stroke: fig-stroke)
  line((14, 31), (86, 31), stroke: fig-stroke)

  // 三支箭头的箭首都落在光线中段（原书如此），并填实为三角箭头。
  // 入射（玻璃 → 交点）
  line((61, 9), (55.5, 20), stroke: fig-stroke, mark: (end: (symbol: ">", fill: fig-ink)))
  line((55.5, 20), (50, 31), stroke: fig-stroke)
  // 反射（交点 → 玻璃左下）
  line((50, 31), (44.7, 19.9), stroke: fig-stroke)
  line((44.7, 19.9), (39.4, 8.7), stroke: fig-stroke, mark: (end: (symbol: ">", fill: fig-ink)))
  // 折射（交点 → 空气左上）
  line((50, 31), (41, 40.5), stroke: fig-stroke)
  line((41, 40.5), (32, 50), stroke: fig-stroke, mark: (end: (symbol: ">", fill: fig-ink)))

  content((72, 33.6), text(size: fig-font-size)[air])
  content((72, 26.4), text(size: fig-font-size)[glass])
})

// ---- AN-3：答案 15-12 入射脉冲示意（p.681）----
// 外框内一条粗基线，中段缓降成一个波谷后陡升回到基线（基线与脉冲是同一条曲线），
// 左下方一支向左的空心箭头。按扫描 @200 dpi 的像素坐标重绘。
#let fig-AN-3() = fig-canvas(700, 220, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x, 220 - y)
  rect(P(12, 18), P(690, 215), stroke: fig-stroke)
  let pts = ((47, 85), (175, 85), (230, 100), (300, 125), (350, 137), (400, 141), (430, 135), (448, 112), (465, 90), (482, 85), (598, 85))
  line(..smooth-path(pts.map(p => P(..p)), samples: 10), stroke: fig-stroke * 1.8)
  line(P(95, 128), P(130, 108), P(130, 120), P(200, 120), P(200, 136), P(130, 136), P(130, 148),
    close: true, fill: white, stroke: fig-stroke)
})

// ---- AN-4：答案 17-1 入射脉冲与反射脉冲示意（p.682）----
// 外框内一条粗基线，先小波谷后大波峰再回到基线（与脉冲为同一条曲线），
// 左上方一支向左的空心箭头。按扫描 @200 dpi 的像素坐标重绘。
#let fig-AN-4() = fig-canvas(660, 230, width: 72%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let P(x, y) = (x, 230 - y)
  rect(P(12, 18), P(650, 212), stroke: fig-stroke)
  let pts = ((45, 143), (195, 143), (215, 146), (235, 153), (255, 148), (290, 110), (320, 98), (350, 95), (390, 103), (440, 125), (490, 141), (615, 141))
  line(..smooth-path(pts.map(p => P(..p)), samples: 10), stroke: fig-stroke * 1.8)
  line(P(112, 90), P(150, 68), P(150, 80), P(224, 80), P(224, 100), P(150, 100), P(150, 112),
    close: true, fill: white, stroke: fig-stroke)
})

