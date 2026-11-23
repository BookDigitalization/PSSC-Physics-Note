// Ch.33 (Photons and Matter Waves) CeTZ 线条图 —— p.612–p.631。
// 照片／半色调插图另存 fig33-*.png 灰度位图；混合图中的照片由 content()+image() 嵌入同一个画布。
// 图的结构与标注依据 chapters/ch33.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

// 提前捕获标准库 rotate：函数体内 import cetz.draw: * 会遮蔽它。
#let rot = rotate

#let lab(p, body, size: fig-font-size) = cetz.draw.content(p, text(size: size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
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
#let fig-33-1() = fig-canvas(170, 72, {
  import cetz.draw: *
  // 弧灯
  rect((14, 20), (30, 62), stroke: fig-stroke, fill: none)
  line((18, 24), (18, 58), stroke: fig-stroke)
  line((26, 24), (26, 58), stroke: fig-stroke)
  line((16, 22), (28, 22), stroke: fig-stroke)
  line((16, 60), (28, 60), stroke: fig-stroke)
  for yy in (30, 38, 46, 54) { arw((31, yy), (43, yy - 1)) }
  lab((22, 67), [arc lamp])
  // 平行板（透视四边形）
  line((70, 56), (150, 62), (150, 55), (70, 49), close: true, stroke: fig-stroke, fill: none)
  line((70, 18), (150, 24), (150, 17), (70, 11), close: true, stroke: fig-stroke, fill: none)
  for p in ((84, 30), (96, 40), (110, 28), (124, 44), (138, 32), (90, 50), (132, 20)) { dot(p) }
  arw((110, 28), (110, 45))
  arw((138, 32), (138, 49))
  lab((66, 60), [$−$])
  lab((66, 9), [$+$])
  // 电池与接线
  line((150, 55), (150, 8), stroke: fig-stroke)
  line((150, 8), (126, 8), stroke: fig-stroke)
  rect((98, 2), (126, 10), stroke: fig-stroke, fill: none)
  lab((103, 12), [$+$])
  lab((120, 12), [$−$])
  line((70, 11), (70, 4), stroke: fig-stroke)
  line((70, 4), (98, 4), stroke: fig-stroke)
})

// ---------------- Fig. 33-2 首跳时间的阶梯直方图 (a)(b) ----------------
#let fig-33-2() = fig-canvas(190, 70, {
  import cetz.draw: *
  // (a) weak light
  arw((12, 10), (90, 10)); arw((12, 10), (12, 60))
  steps(14, 10, 8.5, (26, 21, 17, 14, 11, 9, 7, 5))
  lab((50, 64), [(a) weak light])
  lab((30, 5), [Time interval during which first spark jumped], size: 7pt)
  // (b) strong light
  arw((108, 10), (186, 10)); arw((108, 10), (108, 60))
  steps(110, 10, 8.5, (44, 13, 9, 6, 4, 3, 2))
  lab((146, 64), [(b) strong light])
  lab((146, 5), [Time interval during which first spark jumped], size: 7pt)
  // 纵轴标题（旋转文字，用文件顶部捕获的标准库 rot）
  cetz.draw.content((6, 35), rot(-90deg)[
    #text(size: 7pt)[Number of trials in which a first jump occurred within each time interval]
  ], anchor: "center")
})

// ---------------- Fig. 33-4 由偶然中生长出图样 ----------------
#let fig-33-4() = fig-canvas(150, 120, {
  import cetz.draw: *
  rect((4, 4), (146, 116), stroke: fig-stroke, fill: none)
  lab((8, 112), [(a)], size: 7pt)
  lab((38, 112), [with photons], size: 7pt)
  // (a) 明暗条纹（用竖线表示，不混入位图）
  rect((12, 84), (70, 105), stroke: fig-thin-stroke, fill: none)
  for i in range(13) {
    let x = 13 + i * 4.3
    if calc.even(i) { line((x, 85), (x, 104), stroke: 2.2pt) }
  }
  // (b) 强度曲线 + L C R 虚线
  lab((8, 76), [(b)], size: 7pt)
  line((12, 16), (70, 16), stroke: fig-thin-stroke)
  for xx in (24, 38, 54) { dsh((xx, 18), (xx, 70)) }
  lab((22, 72), [L], size: 7pt); lab((36, 72), [C], size: 7pt); lab((52, 72), [R], size: 7pt)
  let cp = ((14, 20), (24, 20), (24, 34), (38, 34), (38, 25), (54, 25), (54, 62), (68, 62), (68, 20))
  cetz.draw.line(..smooth-path(cp, samples: 5), stroke: fig-stroke)
  // (c) 三幅直方图
  lab((112, 112), [with cards], size: 7pt)
  lab((78, 106), [(c)], size: 7pt)
  lab((84, 103), [L  C  R], size: 7pt)
  steps(84, 92, 15, (5, 8, 12))
  lab((94, 90), [after 10 draws], size: 7pt)
  lab((86, 88), [0], size: 6pt); lab((101, 88), [2], size: 6pt); lab((116, 88), [8], size: 6pt)
  steps(84, 70, 15, (22, 8, 26))
  lab((94, 68), [after 100 draws], size: 7pt)
  lab((86, 66), [43], size: 6pt); lab((101, 66), [6], size: 6pt); lab((116, 66), [51], size: 6pt)
  steps(84, 40, 15, (16, 7, 32))
  lab((94, 38), [after 1000 draws], size: 7pt)
  lab((86, 36), [275], size: 6pt); lab((101, 36), [107], size: 6pt); lab((116, 36), [618], size: 6pt)
})

// ---------------- Fig. 33-5 G. I. Taylor 实验装置 ----------------
#let fig-33-5() = fig-canvas(180, 54, {
  import cetz.draw: *
  // 箱体透视
  line((12, 10), (164, 10), (164, 30), (12, 30), close: true, stroke: fig-stroke, fill: none)
  line((12, 30), (24, 42), (176, 42), (164, 30), stroke: fig-stroke)
  line((164, 10), (176, 22), (176, 42), stroke: fig-stroke)
  line((12, 10), (24, 22), (176, 22), stroke: fig-thin-stroke)
  for xx in (42, 74, 108, 142) { line((xx, 10), (xx, 30), stroke: fig-thin-stroke) }
  // 灯
  ell(24, 34, 4, 5)
  line((24, 29), (24, 22), stroke: fig-stroke)
  // 标注
  lab((24, 51), [small lamp], size: 7pt); line((24, 48), (24, 40), stroke: fig-thin-stroke)
  lab((56, 51), [smoked glass], size: 7pt); line((56, 48), (56, 40), stroke: fig-thin-stroke)
  lab((88, 51), [slit], size: 7pt); line((88, 48), (88, 40), stroke: fig-thin-stroke)
  lab((122, 51), [needle], size: 7pt); line((122, 48), (122, 40), stroke: fig-thin-stroke)
  lab((156, 51), [photographic plate], size: 7pt); line((156, 48), (156, 40), stroke: fig-thin-stroke)
})

// ---------------- Fig. 33-7 光电管与电路 ----------------
#let fig-33-7() = fig-canvas(150, 110, {
  import cetz.draw: *
  ell(44, 70, 26, 33)
  // 两块铜极板
  line((36, 52), (36, 86), stroke: fig-stroke)
  line((52, 52), (52, 86), stroke: fig-stroke)
  lab((34, 90), [$+$], size: 8pt); lab((50, 90), [$−$], size: 8pt)
  // 紫外光
  for yy in (58, 66, 74) { arw((6, yy - 8), (18, yy)) }
  lab((9, 40), [UV light], size: 7pt)
  // 接线
  line((36, 52), (36, 38), stroke: fig-stroke)
  line((36, 38), (86, 38), stroke: fig-stroke)
  line((52, 86), (86, 86), stroke: fig-stroke)
  // 微安计
  cetz.draw.circle((116, 86), radius: 8, stroke: fig-stroke)
  line((116, 86), (120, 91), stroke: fig-stroke)
  line((86, 86), (108, 86), stroke: fig-stroke)
  lab((116, 100), [micro-], size: 7pt); lab((116, 96), [ammeter], size: 7pt)
  // 可调电阻与滑动触点
  zigzag(86, 128, 38)
  line((128, 38), (140, 38), stroke: fig-stroke)
  line((140, 38), (140, 86), stroke: fig-stroke)
  line((140, 86), (124, 86), stroke: fig-stroke)
  arw((104, 48), (104, 40))
  lab((128, 27), [$+$], size: 8pt); lab((86, 27), [$−$], size: 8pt)
  line((86, 38), (86, 30), stroke: fig-stroke)
  line((128, 38), (128, 30), stroke: fig-stroke)
})

// ---------------- Fig. 33-8 光电子电流—电压曲线 ----------------
#let fig-33-8() = fig-canvas(130, 88, {
  import cetz.draw: *
  arw((18, 14), (122, 14)); arw((18, 14), (18, 80))
  for (xx, s) in ((32, [−3]), (48, [−V]), (64, [−2]), (94, [−1]), (114, [0])) {
    if xx == 48 {
      line((xx, 14), (xx, 15.5), stroke: fig-thin-stroke)
      lab((xx, 18), [$−V_c$], size: 7pt)
    } else {
      line((xx, 14), (xx, 12.5), stroke: fig-thin-stroke)
      lab((xx, 9), s, size: 7pt)
    }
  }
  lab((8, 47), [Current I], size: 7pt)
  lab((64, 3), [Voltage of receiving plate measured from emitting plate], size: 7pt)
  curve(((32, 16), (46, 16), (58, 17), (68, 24), (78, 39), (88, 56), (100, 69), (112, 73), (122, 73)))
})

// ---------------- Fig. 33-9 最大动能—频率图 ----------------
#let fig-33-9() = fig-canvas(185, 110, {
  import cetz.draw: *
  arw((30, 28), (182, 28)); arw((30, 6), (30, 102))
  // y 刻度与数字
  for (yy, s) in ((98, [4]), (82, [3]), (66, [2]), (50, [1]), (28, [0]), (17, [−1]), (7, [−2])) {
    line((30, yy), (32, yy), stroke: fig-thin-stroke)
    lab((25, yy), s, size: 7pt)
  }
  // x 刻度（最右刻度上移到轴线上方，避免与横轴标签重叠）
  for i in range(1, 10) {
    let xx = 48 + (i - 1) * 15
    if i == 9 {
      line((xx, 28), (xx, 29.5), stroke: fig-thin-stroke)
      lab((xx, 32), [#i], size: 7pt)
    } else {
      line((xx, 28), (xx, 26.5), stroke: fig-thin-stroke)
      lab((xx, 23), [#i], size: 7pt)
    }
  }
  lab((96, 106), [Maximum kinetic energy $E_"el"$ in $10^(-19)$ joule], size: 7pt)
  lab((150, 17), [Frequency $nu$ in $10^14$ cycles/sec], size: 7pt)
  // 实线与数据点
  line((78, 28), (176, 100), stroke: fig-stroke)
  for p in ((120, 56), (124, 60), (156, 84)) { cetz.draw.circle(p, radius: 1.4, stroke: fig-stroke, fill: none) }
  // 虚线外推至 −2
  dsh((78, 28), (30, 7))
  // B 竖线段
  line((22, 28), (22, 7), stroke: fig-stroke, mark: (start: ">", end: ">"))
  lab((16, 17), [B], size: 7pt)
})

// ---------------- Fig. 33-10 康普顿效应（两条：照片 + 径迹图 + 动量矢量图）----------------
#let fig-33-10() = fig-canvas(200, 125, width: 460pt, {
  import cetz.draw: *
  let sc = 460.0 / 200.0
  lab((6, 120), [(a)], size: 8pt)
  lab((6, 60), [(b)], size: 8pt)
  // (a)
  pic(28, 94, 25, "/books/pssc-physics-2e/figures/fig33-10a.png", sc)
  line((84, 66), (84, 120), stroke: fig-stroke)
  arw((84, 72), (84, 96))
  lab((80, 104), [$gamma$ (ray)], size: 6pt)
  curve(((84, 112), (96, 116), (106, 112)), st: fig-thin-stroke)
  lab((104, 118), [$e_1$], size: 6pt)
  curve(((84, 88), (72, 84), (62, 80)), st: fig-thin-stroke)
  lab((58, 80), [$e_2$], size: 6pt)
  arw((84, 78), (100, 92))
  lab((98, 94), [$gamma_1$], size: 6pt)
  // 动量矢量 (a)
  line((146, 70), (146, 118), stroke: fig-thin-stroke)
  arw((146, 70), (172, 116))
  arw((146, 70), (162, 116))
  arw((146, 70), (156, 108))
  lab((170, 118), [$p_(gamma 2)$], size: 6pt)
  lab((154, 116), [$p_(gamma 1)$], size: 6pt)
  lab((162, 104), [$p_(e 1)$], size: 6pt)
  // (b)
  pic(28, 34, 25, "/books/pssc-physics-2e/figures/fig33-10b.png", sc)
  line((84, 8), (84, 60), stroke: fig-stroke)
  arw((84, 12), (84, 42))
  curve(((84, 56), (96, 60), (106, 56)), st: fig-thin-stroke)
  lab((104, 60), [$e_1$], size: 6pt)
  curve(((84, 34), (72, 30), (62, 26)), st: fig-thin-stroke)
  lab((58, 26), [$e_2$], size: 6pt)
  arw((84, 26), (100, 40))
  lab((96, 42), [$gamma_1$], size: 6pt)
  line((146, 10), (146, 58), stroke: fig-thin-stroke)
  arw((146, 10), (172, 56))
  arw((146, 10), (160, 56))
  arw((146, 10), (154, 46))
  lab((170, 58), [$p_(gamma 2)$], size: 6pt)
  lab((156, 56), [$p_(gamma 1)$], size: 6pt)
  lab((158, 46), [$p_(e 1)$], size: 6pt)
})

// ---------------- Fig. 33-11 电子衍射与可见光边缘衍射（装置、曲线、两幅照片）----------------
#let fig-33-11() = fig-canvas(200, 150, width: 460pt, {
  import cetz.draw: *
  let sc = 460.0 / 200.0
  // (a) 可见光装置
  lab((8, 146), [(a)], size: 8pt)
  lab((24, 116), [light source], size: 6pt)
  line((24, 88), (24, 110), stroke: fig-stroke)
  ell(24, 87, 4, 6)
  line((34, 129), (78, 110), (78, 88), (34, 107), close: true, stroke: fig-stroke, fill: none)
  lab((52, 134), [obstacle], size: 6pt)
  line((52, 132), (58, 120), stroke: fig-thin-stroke)
  line((140, 132), (192, 116), (192, 86), (140, 102), close: true, stroke: fig-stroke, fill: none)
  // 影区与亮区
  for i in range(14) {
    let yy = 105 + i * 1.9
    line((142, yy), (160, yy - 2.4), stroke: fig-thin-stroke)
  }
  for i in range(12) {
    let xx = 164 + i * 2.3
    line((xx, 103), (xx + 1.2, 90), stroke: fig-thin-stroke)
  }
  lab((142, 140), [region of shadows], size: 6pt)
  lab((172, 130), [region of light], size: 6pt)
  lab((168, 136), [screen], size: 6pt)
  for yy in (96, 100, 104) { dsh((80, yy), (138, yy + 2)) }
  // (b) 强度曲线
  lab((152, 82), [(b)], size: 7pt)
  lab((150, 78), [light-intensity pattern], size: 6pt)
  lab((152, 74), [expected on the screen], size: 6pt)
  line((142, 42), (196, 42), stroke: fig-thin-stroke)
  let wp = ((142, 44), (156, 45), (164, 52), (170, 62), (174, 52), (178, 60), (182, 53), (186, 59), (190, 54), (194, 58))
  cetz.draw.line(..smooth-path(wp, samples: 6), stroke: fig-stroke)
  // (c) (d) 条纹照片
  lab((42, 38), [(c)], size: 8pt)
  lab((164, 38), [(d)], size: 8pt)
  pic(56, 20, 55, "/books/pssc-physics-2e/figures/fig33-11c.png", sc)
  pic(152, 20, 55, "/books/pssc-physics-2e/figures/fig33-11d.png", sc)
})

// ---------------- Fig. 33-12 双棱镜干涉（光与电子，各含照片）----------------
#let fig-33-12() = fig-canvas(200, 175, width: 460pt, {
  import cetz.draw: *
  let sc = 460.0 / 200.0
  // (a) 可见光玻璃双棱镜
  lab((6, 171), [(a)], size: 8pt)
  lab((12, 164), [$S_1^*$], size: 6pt); lab((12, 156), [$S_2^*$], size: 6pt)
  lab((12, 144), [$S_1$], size: 6pt); lab((12, 134), [$S_2$], size: 6pt)
  for yy in (164, 156, 144, 134) { dot((20, yy)) }
  // 玻璃双棱镜：两块顶角相对的楔形
  line((54, 160), (62, 150), (54, 140), close: true, stroke: fig-stroke, fill: none)
  line((66, 140), (74, 150), (66, 160), close: true, stroke: fig-stroke, fill: none)
  for yy in (150, 128) {
    arw((30, 148), (60, yy))
    arw((30, 142), (70, yy))
  }
  line((108, 110), (108, 160), stroke: fig-stroke)
  lab((92, 122), [region of overlap], size: 6pt)
  lab((64, 166), [glass biprism], size: 6pt)
  pic(160, 132, 24, "/books/pssc-physics-2e/figures/fig33-12a.png", sc)
  // (b) 电子双棱镜
  lab((6, 84), [(b)], size: 8pt)
  ell(24, 66, 9, 5)
  lab((14, 78), [electron gun], size: 6pt)
  lab((8, 56), [filament —20,000 V], size: 6pt)
  line((34, 66), (62, 56), stroke: fig-stroke)
  line((70, 30), (70, 76), stroke: fig-thin-stroke)
  dot((70, 52))
  lab((58, 80), [silvered quartz thread], size: 6pt)
  arw((36, 64), (68, 60)); arw((36, 62), (68, 44))
  line((108, 26), (108, 76), stroke: fig-stroke)
  lab((92, 34), [region of overlap], size: 6pt)
  pic(160, 50, 24, "/books/pssc-physics-2e/figures/fig33-12b.png", sc)
})

// ---------------- Fig. 33-13a 氦原子束光栅干涉实验构想 ----------------
#let fig-33-13a() = fig-canvas(165, 72, {
  import cetz.draw: *
  line((5, 5), (160, 5), (160, 68), (5, 68), close: true, stroke: fig-thin-stroke, fill: none)
  // 源盒
  rect((16, 34), (34, 46), stroke: fig-stroke, fill: none)
  line((34, 40), (52, 40), stroke: fig-stroke)
  // 晶体光栅（竖直平板）
  line((56, 22), (68, 30), (68, 60), (56, 52), close: true, stroke: fig-stroke, fill: none)
  for yy in (30, 37, 44, 51) { line((57, yy), (67, yy + 5), stroke: fig-thin-stroke) }
  // 反射束到探测器
  for yy in (28, 36, 44) { arw((66, 44), (134, yy)) }
  cetz.draw.circle((138, 36), radius: 5, stroke: fig-stroke)
  lab((92, 56), [$sin theta = lambda / d$], size: 7pt)
  lab((20, 50), [source], size: 6pt)
  lab((132, 44), [detector], size: 6pt)
})

// ---------------- Fig. 33-13b 实际高真空腔中的氦束实验 ----------------
#let fig-33-13b() = fig-canvas(165, 76, {
  import cetz.draw: *
  line((5, 5), (160, 5), (160, 72), (5, 72), close: true, stroke: fig-thin-stroke, fill: none)
  // 源与狭缝
  line((16, 34), (28, 40), stroke: fig-stroke)
  line((16, 30), (28, 36), stroke: fig-stroke)
  // 晶体（低掠角）
  line((66, 16), (82, 20), (82, 28), (66, 24), close: true, stroke: fig-stroke, fill: none)
  arw((28, 36), (66, 22))
  // 探测器屏
  line((140, 34), (150, 40), (150, 62), (140, 56), close: true, stroke: fig-stroke, fill: none)
  for yy in (40, 47, 54) { arw((82, 22), (140, yy)) }
  lab((128, 48), [A], size: 7pt); lab((152, 50), [B], size: 7pt)
  lab((94, 18), [$sin theta = lambda / d$], size: 7pt)
  lab((96, 62), [intensity along AB], size: 6pt)
})

// ---------------- Fig. 33-13c 氦束反射强度曲线 ----------------
#let fig-33-13c() = fig-canvas(115, 95, {
  import cetz.draw: *
  lab((28, 92), [Beugung von Atomen am LiF, 290° K], size: 6pt)
  arw((16, 12), (108, 12)); arw((16, 12), (16, 86))
  for (xx, s) in ((20, [20°]), (42, [15°]), (64, [10°]), (86, [5°]), (104, [0°])) {
    line((xx, 12), (xx, 10), stroke: fig-thin-stroke)
    lab((xx, 6), s, size: 6pt)
  }
  for i in range(1, 8) {
    let yy = 18 + i * 8.5
    line((16, yy), (18, yy), stroke: fig-thin-stroke)
    lab((96, yy), [#(i * 5)], size: 6pt)
  }
  lab((58, 2), [Angle in units of $lambda / d$], size: 6pt)
  // 两侧小峰
  cetz.draw.line(..smooth-path(((22, 18), (30, 26), (36, 20), (42, 24), (48, 18))), stroke: (paint: fig-ink, dash: "dotted"))
  cetz.draw.line(..smooth-path(((74, 18), (80, 30), (86, 22), (92, 26), (98, 18))), stroke: (paint: fig-ink, dash: "dotted"))
  // 中央高耸峰
  cetz.draw.line(..smooth-path(((52, 17), (56, 20), (58, 34), (59, 70), (60, 80), (61, 68), (62, 34), (64, 20), (68, 17))), stroke: fig-stroke)
  lab((8, 50), [Intensity], size: 6pt)
})

// ---------------- Fig. 33-14a 中子束在可转动晶体上的干涉（三幅）----------------
#let fig-33-14a() = fig-canvas(185, 48, {
  import cetz.draw: *
  for cx in (32, 94, 156) {
    // 晶体板
    line((cx - 18, 14), (cx + 18, 14), (cx + 18, 20), (cx - 18, 20), close: true, stroke: fig-stroke, fill: none)
    line((cx, 20), (cx, 26), stroke: fig-stroke)
    cetz.draw.circle((cx, 12), radius: 2.5, stroke: fig-stroke)
    // 入射束与透射束
    dsh((cx - 28, 40), (cx - 4, 20))
    dsh((cx + 4, 20), (cx + 28, 6))
    if cx == 94 {
      arw((cx + 4, 20), (cx + 28, 38))
      lab((cx + 14, 42), [$theta$], size: 6pt)
    }
  }
})

// ---------------- Fig. 33-14b 两层原子面反射与额外路程差 ----------------
#let fig-33-14b() = fig-canvas(185, 62, {
  import cetz.draw: *
  for cx in (48, 138) {
    line((cx - 38, 16), (cx + 38, 16), stroke: fig-stroke)
    line((cx - 38, 6), (cx + 38, 6), stroke: fig-stroke)
    for i in range(5) { dot((cx - 30 + i * 15, 16)) }
    arw((cx - 38, 42), (cx - 8, 16))
    arw((cx - 8, 16), (cx + 22, 42))
    arw((cx - 30, 42), (cx + 2, 6))
    dsh((cx + 2, 6), (cx + 38, 26))
    lab((cx - 22, 30), [$theta$], size: 7pt)
    lab((cx + 42, 10), [$d$], size: 7pt)
  }
  lab((112, 4), [$d sin theta$], size: 7pt)
})

// ---------------- Fig. 33-14c 中子衍射装置与计数曲线 ----------------
#let fig-33-14c() = fig-canvas(200, 95, {
  import cetz.draw: *
  // 左：装置
  line((14, 48), (30, 52), stroke: fig-stroke)
  line((14, 44), (30, 48), stroke: fig-stroke)
  line((38, 20), (52, 24), (52, 30), (38, 26), close: true, stroke: fig-stroke, fill: none)
  dsh((30, 50), (38, 26))
  cetz.draw.circle((44, 16), radius: 3, stroke: fig-stroke)
  arw((44, 16), (52, 8))
  lab((24, 56), [neutron source], size: 6pt)
  lab((26, 12), [$theta$], size: 6pt)
  lab((38, 34), [crystal], size: 6pt)
  // 探测器
  line((102, 58), (112, 84), (120, 80), (110, 54), close: true, stroke: fig-stroke, fill: none)
  dsh((52, 28), (104, 62))
  lab((94, 90), [neutron detector], size: 6pt)
  rect((122, 34), (152, 48), stroke: fig-stroke, fill: none)
  for i in range(4) { cetz.draw.circle((127 + i * 7, 41), radius: 1.8, stroke: fig-thin-stroke) }
  lab((128, 30), [counter], size: 6pt)
  // 右：计数曲线
  arw((164, 14), (196, 14)); arw((164, 14), (164, 88))
  for (yy, s) in ((76, [5000]), (60, [4000]), (44, [3000]), (30, [2000]), (18, [1000])) {
    line((164, yy), (166, yy), stroke: fig-thin-stroke)
    lab((180, yy), s, size: 5pt)
  }
  for (xx, s) in ((170, [9°]), (180, [10°]), (192, [11°])) {
    line((xx, 14), (xx, 12), stroke: fig-thin-stroke)
    lab((xx, 9), s, size: 5pt)
  }
  lab((180, 3), [Glancing Angle $theta$], size: 5pt)
  cetz.draw.line(..smooth-path(((168, 16), (174, 17), (177, 20), (179, 40), (180, 76), (181, 40), (183, 20), (188, 16))), stroke: fig-stroke)
  lab((181, 84), [$10.01°$], size: 5pt)
})
