// Ch.2 (Time and Measurement) 的 CeTZ 线条图重绘。
// ch02 的 4 处 #todofig 全为线条示意图／装置图，一律矢量重绘；图中文字均为真文字。
// 抽象坐标 x∈[0,w]、y∈[0,h]（y 向上），样式常量统一取自 common/series.typ。
// 图来源：原书扫描 p.13 / p.18 / p.19 / p.20（见章文件各 // FIG 注释）。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size

// ---- Fig. 2-7  The principle of the stroboscope.  (扫描 p.13) ----
// 三幅小图：观察者（侧面人头）手持带狭缝圆盘，透过狭缝看唱机转盘上的箭头。
// 第 1、3 幅有虚线视线（狭缝转到眼前的一瞥），第 2 幅无视线；圆盘狭缝方位互换。
// 图中无文字标注。
#let fig-2-7() = fig-canvas(60, 108, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")

  let scene = (dy, sight, upper) => {
    // 人头侧面轮廓（面向右）
    let head = (
      (6, 3 + dy), (6, 15 + dy), (5.6, 22 + dy), (7, 28 + dy),
      (11, 32 + dy), (16, 33 + dy), (19, 31 + dy), (20, 28 + dy),
      (21.2, 26 + dy), (19.6, 24.8 + dy), (19.4, 22 + dy),
      (20.6, 21 + dy), (18.6, 20 + dy), (18, 17 + dy),
      (15, 15.5 + dy), (12, 13 + dy), (9, 10 + dy), (7.5, 6 + dy),
    )
    line(..head, stroke: fig-stroke)
    circle((11.5, 24 + dy), radius: (1.4, 2.1), stroke: fig-thin-stroke)  // 耳
    circle((18, 26.5 + dy), radius: 0.45, fill: fig-ink)                   // 眼
    // 握盘的手
    line((18, 12 + dy), (21.5, 10.5 + dy), (24.5, 11.5 + dy), (26.5, 14 + dy), stroke: fig-stroke)
    line((21.5, 10.5 + dy), (22.5, 8.5 + dy), (24.5, 8 + dy), stroke: fig-thin-stroke)
    line((24.5, 11.5 + dy), (26.5, 9.5 + dy), stroke: fig-thin-stroke)
    // 手持频闪圆盘（椭圆盘 + 狭缝 + 转动箭头）
    circle((30, 20 + dy), radius: (7.5, 10), stroke: fig-stroke)
    if upper {
      line((31.5, 27 + dy), (33.5, 25 + dy), stroke: 1.8pt)
      line((27.5, 11 + dy), (27.5, 13.5 + dy), stroke: fig-thin-stroke)
    } else {
      line((31.5, 27 + dy), (33, 26 + dy), stroke: fig-thin-stroke)
      line((27.5, 10.5 + dy), (27.5, 13.5 + dy), stroke: 1.8pt)
    }
    line((24.5, 26 + dy), (22, 22 + dy), (23, 17 + dy), stroke: fig-thin-stroke, mark: (end: ">"))
    // 视线（仅第 1、3 幅）
    if sight {
      line((37.5, 22 + dy), (45, 16 + dy), stroke: dash)
    }
    // 唱机转盘：长方盒透视 + 椭圆唱片 + 中心轴 + 转动箭头
    line((45, 12 + dy), (55, 16 + dy), (59, 10 + dy), (49, 6 + dy), (45, 12 + dy), stroke: fig-stroke)
    line((49, 6 + dy), (59, 10 + dy), (59, 5 + dy), (49, 1 + dy), (49, 6 + dy), stroke: fig-stroke)
    line((45, 12 + dy), (49, 6 + dy), (49, 1 + dy), (45, 7 + dy), stroke: fig-thin-stroke)
    circle((52, 11 + dy), radius: (5.6, 2.4), stroke: fig-thin-stroke)
    circle((52, 11 + dy), radius: (4.6, 1.9), stroke: fig-thin-stroke)
    circle((52, 11 + dy), radius: 0.4, fill: fig-ink)
    if upper {
      line((48.5, 12 + dy), (50, 13 + dy), (52, 13.2 + dy), stroke: fig-thin-stroke, mark: (end: ">"))
    } else {
      line((50, 9 + dy), (52, 8.4 + dy), (54, 9 + dy), stroke: fig-thin-stroke, mark: (end: ">"))
    }
    line((54.5, 11 + dy), (56, 10.2 + dy), stroke: fig-thin-stroke)
    line((54, 12.2 + dy), (55.5, 11.5 + dy), stroke: fig-thin-stroke)
  }

  scene(73, true, true)
  scene(37, false, false)
  scene(0, true, true)
})

// ---- Fig. 2-8  For Problem 1（三柱视错觉图）(扫描 p.18) ----
// 外框内约 7 条向右收敛的透视斜线；三根圆顶柱实际等高，仅由左至右竖向上移；数字为真文字。
#let fig-2-8() = fig-canvas(100, 47, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  rect((3, 44), (97, 3), stroke: fig-stroke)

  // 透视收敛线：左端间距大、右端间距小
  for i in range(0, 7) {
    let ly = 42 - i * 5.6
    let ry = 26 - i * 3.0
    line((4, ly), (96, ry), stroke: fig-thin-stroke)
  }
  // 底部两条地面线
  line((4, 8.4), (96, 8), stroke: fig-stroke)
  line((4, 5), (96, 3.6), stroke: fig-stroke)

  // 三根圆顶柱等高（23 个坐标单位），上下端一起平移，不改变第 1 题的测量判断。
  let pillar = (x, base) => {
    let top = base + 23
    line(
      (x - 2, base), (x - 2, top - 2), (x - 1.2, top), (x + 1.2, top),
      (x + 2, top - 2), (x + 2, base),
      close: true, fill: white, stroke: fig-stroke,
    )
  }
  pillar(30, 4.5)
  pillar(56, 6.8)
  pillar(82, 9)

  content((25.5, 9.7), text(size: fig-font-size)[1])
  content((51.5, 12), text(size: fig-font-size)[2])
  content((77.5, 14.2), text(size: fig-font-size)[3])
})

// ---- Fig. 2-9  For Problem 14（落球计时装置）(扫描 p.19) ----
// 铁架台 + 顶部试管夹、上下两片 masonite 圆盘（上盘带槽）、中央立柱、底部唱机转盘
// 与复写纸／极坐标纸、胶带；图中所有英文标注均为真文字。
#let fig-2-9() = fig-canvas(60, 104, width: 55%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let dash = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  rect((1, 103), (59, 1), stroke: fig-thin-stroke)

  // 木质底座（平行六面体）
  line((8, 34), (40, 41), (53, 24), (21, 17), (8, 34), stroke: fig-stroke)
  line((21, 17), (53, 24), (53, 17), (21, 10), (21, 17), stroke: fig-stroke)
  line((8, 34), (21, 17), (21, 10), (8, 27), stroke: fig-thin-stroke)
  // 唱机转盘（双层椭圆盘）
  circle((30.5, 29), radius: (16, 7), stroke: fig-stroke)
  circle((30.5, 29), radius: (15, 6), stroke: fig-thin-stroke)
  circle((30.5, 29), radius: (12, 5.2), stroke: fig-thin-stroke)
  // 复写纸黑块
  line((19, 31.5), (24, 32), (23, 29.5), (18, 29), close: true, fill: fig-ink, stroke: none)
  line((38, 28), (43, 28.5), (42, 25.5), (37, 25), close: true, fill: fig-ink, stroke: none)
  // 胶带
  line((15.5, 23.5), (19, 24.5), (18, 22), (14.5, 21), close: true, fill: fig-ink, stroke: none)
  line((44, 24), (47, 23), (47.5, 25.5), (44.5, 26), close: true, fill: fig-ink, stroke: none)

  // 中央立柱（穿过两盘，顶端虚线表示切口）
  rect((29, 29), (32, 72), fill: white, stroke: fig-stroke)
  circle((30.5, 72), radius: (1.5, 0.8), stroke: dash)
  line((29, 72), (29, 76), stroke: dash)
  line((32, 72), (32, 76), stroke: dash)
  line((29, 76), (32, 76), stroke: dash)

  // 上 masonite 圆盘与狭缝
  circle((30.5, 72), radius: (17, 6), stroke: fig-stroke)
  circle((20, 71), radius: (3, 0.8), fill: white, stroke: fig-stroke)

  // 铁架台立柱 + 试管夹 + 夹住的小管
  line((10, 34), (10, 88), stroke: fig-stroke)
  circle((10, 86), radius: 1.2, fill: white, stroke: fig-stroke)
  line((8.5, 88), (11.5, 88), stroke: fig-thin-stroke)
  line((10, 86), (28, 86), stroke: fig-stroke)
  rect((28, 82), (30, 88), fill: white, stroke: fig-stroke)
  line((28, 86), (26, 85), stroke: fig-thin-stroke)

  // 标注（真文字）+ 细引线
  line((35, 89), (30, 87), stroke: fig-thin-stroke, mark: (end: ">"))
  content((38, 98), text(size: fig-font-size)[tube clamp])
  content((38, 95), text(size: fig-font-size)[to drop ball])
  content((38, 92), text(size: fig-font-size)[through slot])

  line((12, 64), (10, 64), stroke: fig-thin-stroke, mark: (end: ">"))
  content((2.5, 66), text(size: fig-font-size)[ring])
  content((2.5, 63), text(size: fig-font-size)[stand])

  line((16, 73), (19, 72), stroke: fig-thin-stroke, mark: (end: ">"))
  content((13, 78), text(size: fig-font-size)[slot])

  line((14, 45), (24, 31), stroke: fig-thin-stroke, mark: (end: ">"))
  content((2.5, 54), text(size: fig-font-size)[disc of])
  content((2.5, 51), text(size: fig-font-size)[carbon])
  content((2.5, 48), text(size: fig-font-size)[paper over])
  content((2.5, 45), text(size: fig-font-size)[disc of polar])
  content((2.5, 42), text(size: fig-font-size)[coordinate])
  content((2.5, 39), text(size: fig-font-size)[paper])

  line((41, 66), (43, 73), stroke: fig-thin-stroke, mark: (end: ">"))
  content((41, 63), text(size: fig-font-size)[masonite discs])
  content((41, 60), text(size: fig-font-size)[fastened to two])
  content((41, 57), text(size: fig-font-size)[ends of wood block])
  content((41, 54), text(size: fig-font-size)[6 inches between])
  content((41, 51), text(size: fig-font-size)[top of discs])

  line((25, 8), (29, 29), stroke: fig-thin-stroke, mark: (end: ">"))
  content((20, 7), text(size: fig-font-size)[cut to get disc])
  content((20, 4), text(size: fig-font-size)[around post])

  line((47, 18), (46, 24), stroke: fig-thin-stroke, mark: (end: ">"))
  content((49, 14), text(size: fig-font-size)[tape])

  line((14, 8), (19, 16), stroke: fig-thin-stroke, mark: (end: ">"))
  content((3, 8), text(size: fig-font-size)[phonograph])
  content((3, 5), text(size: fig-font-size)[turntable])
})

// ---- Fig. 2-10  For Problem 18（光源／狭缝／转盘／屏）(扫描 p.20) ----
// 筒状光源 → 竖直狭缝板 → 四象限（两黑两斜线）旋转塑料圆盘 → 屏；标注为真文字。
#let fig-2-10() = fig-canvas(100, 66, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 屏（先画，圆盘叠在其前）
  line((82, 60), (98, 58), (98, 18), (82, 16), close: true, fill: white, stroke: fig-stroke)

  // 筒状光源
  circle((11, 40), radius: (3, 6), fill: white, stroke: fig-stroke)
  line((11, 46), (25, 44), stroke: fig-stroke)
  line((11, 34), (25, 36), stroke: fig-stroke)
  circle((25, 40), radius: (1.8, 4), fill: white, stroke: fig-stroke)
  line((14, 40), (16, 38.5), (18, 41), (20, 38.5), (22, 40.5), stroke: fig-thin-stroke)

  // 光束（平行细线）：光源→狭缝、狭缝→圆盘、圆盘→屏
  for yy in (37, 38.4, 39.8, 41.2, 42.6) {
    line((26, yy), (30, yy), stroke: fig-thin-stroke)
    line((40, yy), (51, yy), stroke: fig-thin-stroke)
    line((78, yy), (82, yy), stroke: fig-thin-stroke)
  }

  // 狭缝板（椭圆盘 + 中央窄缝）
  circle((35, 40), radius: (6, 12), fill: white, stroke: fig-stroke)
  rect((34, 36), (36, 44), fill: fig-ink, stroke: none)

  // 旋转塑料圆盘：四象限，两黑两斜线
  circle((64, 32), radius: 14, fill: white, stroke: fig-stroke)
  let wedge = (a0, a1, shade) => {
    let pts = ((64, 32),)
    for a in range(a0, a1 + 1, step: 10) {
      pts.push((64 + 14 * calc.cos(a * 1deg), 32 + 14 * calc.sin(a * 1deg)))
    }
    pts.push((64 + 14 * calc.cos(a1 * 1deg), 32 + 14 * calc.sin(a1 * 1deg)))
    line(..pts, close: true, fill: shade, stroke: none)
  }
  wedge(90, 180, fig-ink)                    // 左上黑扇区
  wedge(270, 360, fig-ink)                   // 右下黑扇区
  wedge(0, 90, fig-ink.lighten(88%))         // 右上斜线扇区（浅底）
  wedge(180, 270, fig-ink.lighten(88%))      // 左下斜线扇区（浅底）
  // 斜线纹理
  for a in range(10, 90, step: 14) {
    line(
      (64 + 3 * calc.cos(a * 1deg), 32 + 3 * calc.sin(a * 1deg)),
      (64 + 13 * calc.cos(a * 1deg), 32 + 13 * calc.sin(a * 1deg)),
      stroke: fig-thin-stroke,
    )
  }
  for a in range(190, 270, step: 14) {
    line(
      (64 + 3 * calc.cos(a * 1deg), 32 + 3 * calc.sin(a * 1deg)),
      (64 + 13 * calc.cos(a * 1deg), 32 + 13 * calc.sin(a * 1deg)),
      stroke: fig-thin-stroke,
    )
  }
  // 分界半径与中心轴孔
  line((64, 46), (64, 18), stroke: fig-thin-stroke)
  line((50, 32), (78, 32), stroke: fig-thin-stroke)
  circle((64, 32), radius: 1.2, fill: white, stroke: fig-stroke)
  // 顺时针转动箭头
  line((54, 45), (62, 47.5), (70, 46), stroke: fig-stroke, mark: (end: ">"))
  line((74, 19), (66, 16.5), (58, 18), stroke: fig-stroke, mark: (end: ">"))

  // 标注（真文字）+ 引线
  line((12, 48), (11, 46), stroke: fig-thin-stroke, mark: (end: ">"))
  content((10, 55), text(size: fig-font-size)[light source])
  line((33, 27), (35, 28), stroke: fig-thin-stroke, mark: (end: ">"))
  content((31, 24), text(size: fig-font-size)[slit])
  line((58, 15), (62, 20), stroke: fig-thin-stroke, mark: (end: ">"))
  content((51, 11), text(size: fig-font-size)[plastic disc])
  line((88, 16), (90, 18), stroke: fig-thin-stroke, mark: (end: ">"))
  content((89, 11), text(size: fig-font-size)[screen])
})
