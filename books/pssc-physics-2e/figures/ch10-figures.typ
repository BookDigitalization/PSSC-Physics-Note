// Ch.10 插图（Fig. 10-2）——线条示意图，CeTZ 矢量重绘。
// Fig. 10-1/3/4/5/6/7 为照片，见章文件位图版与 figures/fig10-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；图中文字一律为真文字。
// 10-2 四幅 (a)–(d) 按扫描 p.179 @200dpi 逐幅重画：(a) 1 meter；(b) 1+1 meter；(c) 1 meter+1/2 meter；(d) 1 meter+1/4 meter。
// 每幅为透视桌面 + 桌腿 + 桌面上若干首尾相接的米尺段 + 引线标注。
// (a) 一把 1 meter，桌长超出一米；(b) 两把 1 meter，桌长不足两米；
// (c) 1 meter + 1/2 meter；(d) 1 meter + 1/2 meter + 1/4 meter。
// 分数标注照原书写成堆叠分式（1/2、1/4 meter）。
//
// 注意：本文件顶层【不要】写 `#import cetz.draw: *`——章文件用 `: *` 通配
// 导入本模块时会把它一并 re-export，遮蔽内置 grid/line 等（曾致 10-4 网格
// 出现 ((..) => ..,) 伪影并吞图）。cetz.draw 只在各 fig 函数 body 内导入。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size


// ---------------------------------------------------------------------------
// Fig. 10-2 (p.179) Decision in measurement —— 四幅 (a)–(d)。
// 坐标取自 p.179 @200 dpi 裁图（x 向右、y 向下，单位 px），k 换算到画布。
// (a) 1 meter；(b) 1 meter + 1 meter（第二把悬出桌外）；
// (c) 1 meter + 1/2 meter；(d) 1 meter + 1/4 meter。
// ---------------------------------------------------------------------------
#let fig-10-2() = fig-canvas(92, 55, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let k = 92 / 1470
  let H = 880 * k
  // xo,yo：该幅相对 (a) 的平移（px）；rulers：((x0,x1),…) 相对 (a)；
  // arrows：((标注内容, 标签中心x, 标签y, 箭尾x, 箭尾y, 箭头x, 箭头y),…)
  let scene(xo, yo, rulers, arrows, cap, capx, capy) = {
    let P(x, y) = ((x + xo) * k, H - (y + yo) * k)
    let L(..pts) = line(..pts.pos().map(p => P(..p)), stroke: fig-stroke)
    let T(..pts) = line(..pts.pos().map(p => P(..p)), stroke: fig-thin-stroke)
    // 桌面。
    L((143, 100), (588, 100), (545, 180), (38, 172))
    L((143, 100), (90, 135))
    L((545, 180), (545, 188), (38, 185), (38, 172))
    L((50, 188), (50, 222), (540, 222), (540, 188))
    L((588, 100), (575, 130), (570, 170))
    // 桌腿。
    for (x, y0, y1) in ((57, 225, 325), (90, 225, 305), (97, 225, 305), (500, 225, 325), (535, 225, 325), (545, 190, 240), (572, 170, 235)) {
      T((x, y0), (x, y1))
    }
    T((143, 230), (143, 245))
    T((170, 228), (170, 245))
    // 米尺段：白底盒子。
    for r in rulers {
      let (a, b) = r
      line(P(a, 142), P(b, 142), P(b, 172), P(a, 172), close: true, fill: white, stroke: fig-stroke)
    }
    for ar in arrows {
      let (txt, lx, ly, sx, sy, ex, ey) = ar
      content(P(lx, ly), text(size: fig-font-size)[#txt])
      line(P(sx, sy), P(ex, ey), stroke: fig-thin-stroke, mark: (end: ">"))
    }
    content(P(capx, capy), text(size: fig-font-size)[#cap])
  }
  let m = "1 meter"
  scene(0, 0, ((38, 405),),
    ((m, 303, 46, 277, 66, 262, 138),), "(a)", 296, 352)
  scene(627, 0, ((40, 400), (400, 760)),
    ((m, 295, 46, 283, 66, 270, 138), (m, 648, 46, 658, 66, 635, 138)), "(b)", 293, 352)
  scene(3, 456, ((38, 395), (395, 577)),
    ((m, 219, 49, 207, 68, 194, 138), ([#$frac(1, 2) "meter"$], 497, 49, 484, 70, 470, 138)), "(c)", 293, 369)
  scene(627, 456, ((40, 397), (397, 488)),
    ((m, 245, 47, 231, 66, 208, 138), ([#$frac(1, 4) "meter"$], 473, 47, 481, 70, 453, 138)), "(d)", 293, 369)
})
