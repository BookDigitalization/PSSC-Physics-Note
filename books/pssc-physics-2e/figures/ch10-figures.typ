// Ch.10 插图（Fig. 10-2）——线条示意图，CeTZ 矢量重绘。
// Fig. 10-1/3/4/5/6/7 为照片，见章文件位图版与 figures/fig10-*.png。
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；图中文字一律为真文字。
// 10-2 四幅 (a)–(d) 按 200dpi 整页图 + 300dpi clip 放大图逐幅核对：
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
// ---------------------------------------------------------------------------
#let fig-10-2() = fig-canvas(92, 96, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 画一幅「桌面+桌腿+若干米尺段+标注」场景。
  // ox,oy：子图左下角锚点；segs：每项 (标注内容, 相对长度)。
  let draw-tablescene(ox, oy, segs) = {
    let x0 = ox + 4
    let x1 = ox + 40
    let yf = oy + 20   // 前缘 y
    let yb = oy + 25   // 后缘 y（纵深）
    let dx = 2.5       // 后缘右移量（透视）
    line((x0, yf), (x1, yf), stroke: fig-stroke)
    line((x0 + dx, yb), (x1 + dx, yb), stroke: fig-stroke)
    line((x0, yf), (x0 + dx, yb), stroke: fig-stroke)
    line((x1, yf), (x1 + dx, yb), stroke: fig-stroke)
    // 桌面前沿厚度。
    line((x0, yf - 1.6), (x1, yf - 1.6), stroke: fig-stroke)
    line((x0, yf), (x0, yf - 1.6), stroke: fig-thin-stroke)
    line((x1, yf), (x1, yf - 1.6), stroke: fig-thin-stroke)
    // 桌腿（简化示意）。
    for lx in (x0 + 1, x0 + 3.2, ox + 22, x1 - 3.2, x1 - 1) {
      line((lx, yf - 1.6), (lx, oy + 3), stroke: fig-thin-stroke)
    }
    // 米尺段：贴在前沿上，空心细长矩形，首尾相接。
    let ry0 = yf + 0.4
    let ry1 = yf + 2.4
    let sx = ox + 5
    for seg in segs {
      let w = seg.at(1) * 33
      line((sx, ry0), (sx + w, ry0), (sx + w, ry1), (sx, ry1), close: true, stroke: fig-stroke)
      let mx = sx + w / 2
      line((mx, oy + 30), (mx, ry1 + 0.3), stroke: fig-thin-stroke, mark: (end: ">"))
      content((mx, oy + 32), text(size: fig-font-size)[#seg.at(0)])
      sx = sx + w
    }
  }

  // (a) 一把 1 meter；桌长超出一米。
  draw-tablescene(3, 52, (("1 meter", 0.66),))
  content((24, 50), text(size: fig-font-size)[(a)])

  // (b) 两把 1 meter 首尾相接；桌长不足两米。
  draw-tablescene(48, 52, (("1 meter", 0.5), ("1 meter", 0.5)))
  content((69, 50), text(size: fig-font-size)[(b)])

  // (c) 1 meter + 1/2 meter。
  draw-tablescene(3, 4, (("1 meter", 0.66), ([#$frac(1, 2) "meter"$], 0.33)))
  content((24, 2), text(size: fig-font-size)[(c)])

  // (d) 1 meter + 1/2 meter + 1/4 meter。
  draw-tablescene(48, 4, (("1 meter", 0.57), ([#$frac(1, 2) "meter"$], 0.28), ([#$frac(1, 4) "meter"$], 0.14)))
  content((69, 2), text(size: fig-font-size)[(d)])
})
