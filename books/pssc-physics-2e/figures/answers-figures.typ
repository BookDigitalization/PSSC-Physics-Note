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
// 与 apparent position of tower 两个塔位；三支实线箭头为视线（first←real→mirror→second），
// 两条虚线为 real / mirror 到 apparent 的延长线，apparent 处另有一支短箭头。
#let fig-AN-1() = fig-canvas(100, 52, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-stroke, dash: "dashed")
  let dot = (28.5, 37.5)
  let tower = (47.5, 33.5)
  let second = (21, 16.5)
  let apparent = (82, 26.5)

  rect((16, 4), (85, 48), stroke: fig-stroke)

  // 虚线：实塔位 / 镜面 → 视塔位
  line(tower, apparent, stroke: dash)
  line((32, 17.5), apparent, stroke: dash)

  // 实线视线，箭头指向观测者方向
  line(tower, dot, stroke: fig-stroke, mark: (end: (symbol: ">", fill: fig-ink)))
  line(tower, (32.5, 18.5), stroke: fig-stroke, mark: (end: (symbol: ">", fill: fig-ink)))
  line((31, 17), second, stroke: fig-stroke, mark: (end: (symbol: ">", fill: fig-ink)))
  // apparent 处短箭头
  line((79.5, 21.5), apparent, stroke: fig-stroke, mark: (end: (symbol: ">", fill: fig-ink)))

  // 镜面：两道平行短线构成的细长平行四边形
  line((30.5, 16.2), (33.0, 18.3), (33.8, 17.4), (31.3, 15.3),
    close: true, stroke: fig-stroke)

  circle(dot, radius: 0.9, fill: fig-ink)
  circle(tower, radius: 0.9, fill: fig-ink)
  circle(second, radius: 0.9, fill: fig-ink)
  circle(apparent, radius: 0.8, fill: fig-ink)

  content((27.5, 40.5), text(size: fig-font-size)[first surveyor])
  content((51, 40.3), text(size: fig-font-size)[real position])
  content((51, 38.0), text(size: fig-font-size)[of tower])
  content((37, 14.5), text(size: fig-font-size)[mirror])
  content((26, 11.8), text(size: fig-font-size)[second surveyor])
  content((64, 19.5), text(size: fig-font-size)[apparent position])
  content((64, 17.0), text(size: fig-font-size)[of tower])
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
// 外框内一条水平基线上的单个波谷（先缓降后陡升），下方一支向左的空心箭头。
#let fig-AN-3() = fig-canvas(100, 32, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((5, 3), (95, 29), stroke: fig-stroke)
  line((10, 20), (88, 20), stroke: fig-stroke)

  let pulse = ((28, 20), (42, 18), (53, 13), (60, 11), (65, 13), (69, 20))
  line(..smooth-path(pulse, samples: 10), stroke: fig-stroke)

  // 空心左箭头
  line((17, 14), (22, 16.6), (22, 15.4), (32, 15.4),
    (32, 12.6), (22, 12.6), (22, 11.4), close: true,
    fill: white, stroke: fig-stroke)
})

// ---- AN-4：答案 17-1 入射脉冲与反射脉冲示意（p.682）----
// 外框内一条水平基线上的脉冲：先小波谷后大波峰，最后回到基线；
// 脉冲上方一支向左的空心箭头。
#let fig-AN-4() = fig-canvas(100, 30, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((4, 3), (95, 27), stroke: fig-stroke)
  line((9, 11.8), (90, 11.8), stroke: fig-stroke)

  let pulse = ((30, 11.8), (33, 10.8), (36, 10.1), (42, 13),
    (52, 18), (60, 17.5), (71, 11.8))
  line(..smooth-path(pulse, samples: 10), stroke: fig-stroke)

  // 空心左箭头
  line((18.6, 18.2), (24, 20.8), (24, 19.4), (34, 19.4),
    (34, 17.0), (24, 17.0), (24, 15.6), close: true,
    fill: white, stroke: fig-stroke)
})
