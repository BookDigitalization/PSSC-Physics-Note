// 第 10 章插图（CeTZ 重绘）：图 10-2
#import "@preview/cetz:0.4.2": canvas, draw

// 单个小图：桌面长 1.5 个单位（1 米棒 = 1 单位），在桌面上依次放棒。
// sticks：每根棒 (长度, 标注)，从桌面左端起首尾相接；标注在上方。
#let _panel(label, sticks, ox: 0, oy: 0) = {
  import draw: *
  let u = 2.6        // 1 米棒的长度（cm）
  let tw = 1.5 * u   // 桌面长度
  let d = 0.5        // 斜向纵深
  let th = 0.15      // 桌面厚度
  // 桌面（斜投影）：前沿矩形 + 顶面平行四边形
  line((ox, oy), (ox + tw, oy), (ox + tw, oy - th), (ox, oy - th), close: true, fill: white, stroke: 0.7pt)
  line((ox, oy), (ox + d, oy + d * 0.6), (ox + tw + d, oy + d * 0.6), (ox + tw, oy), close: true, fill: white, stroke: 0.7pt)
  line((ox + tw, oy), (ox + tw + d, oy + d * 0.6), (ox + tw + d, oy + d * 0.6 - th), (ox + tw, oy - th), close: true, fill: luma(235), stroke: 0.7pt)
  // 桌腿
  for x in (0.15, tw - 0.15) {
    line((ox + x, oy - th), (ox + x, oy - 1.4), stroke: 0.7pt)
    line((ox + x + 0.12, oy - th), (ox + x + 0.12, oy - 1.4), stroke: 0.7pt)
  }
  // 棒：放在桌面前沿，高 0.28
  let x = ox
  let bh = 0.28
  for (i, s) in sticks.enumerate() {
    let (len, txt) = s
    rect((x, oy), (x + len * u, oy + bh), fill: white, stroke: 0.8pt)
    let mid = x + len * u / 2
    let ly = oy + bh + 0.9 + (if i == 0 { 0 } else { 0 })
    content((mid, ly), text(size: 8pt, txt), anchor: "south")
    line((mid, ly - 0.02), (mid, oy + bh), mark: (end: ">", fill: black, scale: 0.5), stroke: 0.5pt)
    x += len * u
  }
  content((ox + tw / 2, oy - 1.9), text(size: 9pt, label))
}

#let fig-10-2() = canvas(length: 1cm, {
  _panel([(a)], ((1, [1 米]),), ox: 0, oy: 0)
  _panel([(b)], ((1, [1 米]), (1, [1 米])), ox: 6.2, oy: 0)
  _panel([(c)], ((1, [1 米]), (0.5, [$1/2$ 米])), ox: 0, oy: -3.9)
  _panel([(d)], ((1, [1 米]), (0.25, [$1/4$ 米])), ox: 6.2, oy: -3.9)
})
