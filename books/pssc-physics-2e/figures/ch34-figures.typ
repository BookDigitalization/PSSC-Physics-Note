// Ch.34 (Quantum Systems and the Structure of Atoms) CeTZ 线条图 —— p.638–p.658。
// 照片／半色调插图另存 fig34-*.png 灰度位图（34-4/5/7b/7c/8/9a/9b/9c/11/12）。
// 图的结构与标注依据 chapters/ch34.typ 的 // FIG 注释与对应扫描页；图中文字均为真文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#import "@preview/cetz:0.4.2" as cetz

#let shade = rgb("#EEEEEE")
#let ion-shade = rgb("#BFBFBF")
#let lab(p, body) = cetz.draw.content(p, text(size: fig-font-size)[#body])
#let arw(a, b) = cetz.draw.line(a, b, stroke: fig-stroke, mark: (end: ">"))
#let dsh(a, b) = cetz.draw.line(a, b, stroke: (paint: fig-ink, dash: "dashed"))
#let dot(p) = cetz.draw.circle(p, radius: 0.9, fill: fig-ink, stroke: none)
// 椭圆用 49 点参数折线，不要用 bezier 手凑控制点（见 ch03-figures.typ）。
#let ell(cx, cy, rx, ry, st: fig-stroke, fill: none) = {
  let pts = ()
  for i in range(49) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  cetz.draw.line(..pts, stroke: st, fill: fill)
}
// 参数正弦折线：波状线（x0,y0)->(x1,y1)。
#let wavy(x0, y0, x1, y1, amp: 1.2, cycles: 4, st: fig-thin-stroke) = {
  let pts = ()
  let n = int(cycles * 12)
  for i in range(n + 1) {
    let t = i / n
    pts.push((x0 + (x1 - x0) * t, y0 + (y1 - y0) * t + amp * calc.sin(t * cycles * 360deg)))
  }
  cetz.draw.line(..pts, stroke: st)
}
// 带横条纹的“load”矩形（表示电子动能／光子能量）。
#let load-bar(x, y, h, w: 2.8) = {
  cetz.draw.rect((x, y), (x + w, y + h), stroke: fig-stroke, fill: none)
  let yy = y + 1
  while yy < y + h {
    cetz.draw.line((x, yy), (x + w, yy), stroke: fig-thin-stroke)
    yy = yy + 1.8
  }
}
// 点画的电离连续区。
#let stipple-band(p0, p1) = {
  let x0 = p0.at(0)
  let y0 = p0.at(1)
  let x1 = p1.at(0)
  let y1 = p1.at(1)
  cetz.draw.rect((x0, y0), (x1, y1), stroke: none, fill: ion-shade)
  let rel = ((0.1, 0.25), (0.3, 0.7), (0.5, 0.3), (0.7, 0.8), (0.9, 0.4),
             (0.2, 0.9), (0.6, 0.6), (0.8, 0.15), (0.4, 0.5), (0.95, 0.85))
  for p in rel { dot((x0 + p.at(0) * (x1 - x0), y0 + p.at(1) * (y1 - y0))) }
}
// 原子“bill-board”：矩形能级板 + 能级线 + 核点 + 底部能量条。
#let billboard(x, y, level: 0, ion: false) = {
  cetz.draw.rect((x, y), (x + 16, y + 20), stroke: fig-stroke, fill: none)
  if ion { stipple-band((x + 1, y + 15.5), (x + 15, y + 19.2)) }
  for i in range(1, 5) {
    cetz.draw.line((x + 2, y + 3.5 + i * 2.4), (x + 14, y + 3.5 + i * 2.4), stroke: fig-thin-stroke)
  }
  dot((x + 8, y + 9))
  cetz.draw.line((x + 2, y + 1.5), (x + 14, y + 1.5), stroke: fig-stroke)
  if level > 0 {
    cetz.draw.rect((x + 2, y + 2), (x + 14, y + 2 + 1.4 * level), stroke: none, fill: fig-ink)
  }
}

// ---------------- 34-1 电子碰撞实验装置（p.640）----------------
#let fig-34-1() = fig-canvas(100, 68, {
  import cetz.draw: *
  // 电子枪
  rect((8, 22), (34, 44), stroke: fig-stroke, fill: none)
  line((11, 29), (19, 34), (11, 39), stroke: fig-stroke) // 阴极 V 形
  dsh((19, 34), (60, 34)) // 电子束
  rect((18, 44), (22, 58), stroke: fig-stroke, fill: none) // 枪真空泵管
  line((17, 58), (23, 58), stroke: fig-stroke)
  lab((7, 60), [to high speed])
  lab((7, 57), [vacuum pump])
  // 绝缘体
  rect((34, 31), (37, 37), stroke: fig-stroke, fill: shade)
  lab((24, 14), [insulator])
  line((30, 16), (35, 33), stroke: fig-stroke)
  // 气体室（导体壁）
  rect((37, 18), (63, 48), stroke: fig-stroke, fill: shade)
  for p in ((42,24),(48,22),(55,25),(59,30),(43,33),(50,35),(57,38),(46,42),(53,44),(60,42),(41,38),(55,29)) {
    dot(p)
  }
  lab((46, 51), [gas])
  arw((48, 49), (50, 44))
  rect((50, 48), (54, 60), stroke: fig-stroke, fill: none) // 右侧真空泵管
  line((49, 60), (55, 60), stroke: fig-stroke)
  lab((56, 61), [to high speed])
  lab((56, 58), [vacuum pump])
  // 右壁开口与斜向测量通道
  line((63, 48), (63, 40), stroke: fig-stroke)
  line((63, 34), (63, 18), stroke: fig-stroke)
  arw((63, 37), (73, 43))
  line((73, 43), (92, 43), stroke: fig-stroke)
  arw((92, 43), (92, 36))
  lab((74, 48), [electron energy])
  lab((74, 45), [measurement made here])
  lab((66, 29), [electron after])
  lab((66, 26), [collisions in gas])
  arw((66, 32), (64, 37))
  lab((54, 12), [conductor])
  arw((56, 14), (52, 18))
  // 加速电压括号
  line((8, 9), (34, 9), stroke: fig-stroke)
  line((8, 7), (8, 11), stroke: fig-stroke)
  line((34, 7), (34, 11), stroke: fig-stroke)
  lab((20, 4), [$V_A$])
})

// ---------------- 34-2 汞/铯能级图（p.641）----------------
#let fig-34-2() = fig-canvas(104, 66, {
  let rot = rotate
  import cetz.draw: *
  rect((2, 2), (102, 64), stroke: fig-thin-stroke, fill: none)
  cetz.draw.content((8, 24), rot(90deg)[#text(size: fig-font-size)[Energy above ground state in ev]])
  // (a) mercury
  lab((24, 59), [(a)])
  lab((21, 55), [mercury])
  line((26, 8), (26, 54), stroke: fig-stroke)
  stipple-band((26, 50), (38, 56))
  lab((46, 53), [ionization])
  let lv = ((48, [10.4]), (40, [8.84]), (32, [6.67]), (24, [4.86]))
  for e in lv {
    line((26, e.at(0)), (32, e.at(0)), stroke: fig-stroke)
    dsh((32, e.at(0)), (38, e.at(0)))
    lab((40, e.at(0) - 1), e.at(1))
  }
  line((24, 8), (34, 8), stroke: fig-stroke)
  lab((36, 8), [$0$])
  lab((42, 12), [ground state])
  // (b) cesium
  lab((66, 59), [(b)])
  lab((63, 55), [cesium])
  line((68, 8), (68, 34), stroke: fig-stroke)
  stipple-band((68, 31), (80, 37))
  lab((88, 34), [ionization])
  for e in ((29, [3.87]), (22, [2.3]), (16, [1.38])) {
    line((68, e.at(0)), (74, e.at(0)), stroke: fig-stroke)
    dsh((74, e.at(0)), (80, e.at(0)))
    lab((82, e.at(0) - 1), e.at(1))
  }
  line((66, 8), (76, 8), stroke: fig-stroke)
  lab((78, 8), [$0$])
})

// ---------------- 34-3 电子碰撞能量变化三幅（p.643）----------------
#let fig-34-3() = fig-canvas(100, 80, {
  import cetz.draw: *
  // (a) 弹性碰撞
  lab((2, 74), [(a)])
  lab((38, 74), [before])
  lab((72, 74), [after])
  lab((6, 66), [energy levels of atom])
  arw((26, 66), (31, 65))
  billboard(30, 48)
  lab((47, 54), [energy of atom])
  arw((47, 53), (43, 50))
  load-bar(12, 54, 9)
  dot((13, 52))
  arw((14, 52), (28, 55))
  billboard(66, 48)
  load-bar(88, 54, 5)
  dot((89, 52))
  arw((89, 52), (97, 54))
  // (b) 非弹性碰撞，激发到第二能级
  lab((2, 44), [(b)])
  lab((38, 44), [before])
  lab((72, 44), [after])
  billboard(30, 18)
  lab((47, 24), [energy of atom])
  arw((47, 23), (43, 20))
  load-bar(12, 24, 6)
  dot((13, 22))
  arw((14, 22), (28, 25))
  billboard(66, 18, level: 1)
  load-bar(88, 24, 2)
  dot((89, 22))
  arw((89, 22), (97, 24))
  // (c) 返回基态发射光子
  lab((2, 14), [(c)])
  billboard(30, 0, level: 1)
  lab((47, 8), [energy of atom])
  arw((47, 7), (43, 3))
  billboard(66, 0)
  wavy(74, 5, 96, 5, amp: 1.4, cycles: 5)
  load-bar(86, 10, 3)
  arw((94, 5), (98, 5))
})

// ---------------- 34-6 光子碰撞能量变化四幅（p.647）----------------
#let fig-34-6() = fig-canvas(100, 100, {
  import cetz.draw: *
  // (a) 光子能量不足，弹性散射
  lab((2, 94), [(a)])
  lab((38, 94), [before])
  lab((72, 94), [after])
  lab((6, 86), [energy levels of atom])
  arw((26, 86), (31, 85))
  billboard(30, 70, ion: true)
  lab((47, 76), [energy of atom])
  arw((47, 75), (43, 72))
  load-bar(11, 74, 4)
  wavy(6, 72, 28, 72, amp: 1.6, cycles: 5)
  billboard(66, 70)
  load-bar(82, 74, 4)
  wavy(66, 72, 96, 72, amp: 1.6, cycles: 5)
  // (b) 光子被吸收，激发到第一激发态
  lab((2, 68), [(b)])
  billboard(30, 44, ion: true)
  lab((45, 50), [energy of atom])
  arw((45, 49), (43, 46))
  load-bar(11, 48, 6)
  wavy(6, 46, 28, 46, amp: 1.6, cycles: 5)
  billboard(66, 44, level: 1, ion: true)
  lab((80, 56), [photon absorbed])
  // (c) 能量过多，光子再发射（弹性散射）
  lab((2, 42), [(c)])
  billboard(30, 18, ion: true)
  lab((45, 24), [energy of atom])
  arw((45, 23), (43, 20))
  load-bar(11, 22, 5)
  wavy(6, 20, 28, 20, amp: 1.6, cycles: 5)
  billboard(66, 18, ion: true)
  load-bar(82, 22, 5)
  wavy(66, 20, 96, 20, amp: 1.6, cycles: 5)
  // (d) 能量足以电离
  lab((2, 16), [(d)])
  billboard(30, -6, ion: true)
  lab((45, 0), [energy of atom])
  arw((45, -1), (43, -4))
  load-bar(11, -2, 10)
  wavy(6, -4, 28, -4, amp: 1.6, cycles: 5)
  billboard(66, -6, level: 7, ion: true)
  lab((84, 6), [same as])
  arw((86, 4), (80, 1))
  load-bar(90, -2, 2)
  dot((91, -4))
  arw((91, -4), (98, -4))
})

// ---------------- 34-7a 氢原子能级图（p.648）----------------
#let fig-34-7a() = fig-canvas(100, 86, {
  let rot = rotate
  import cetz.draw: *
  rect((2, 2), (98, 84), stroke: fig-thin-stroke, fill: none)
  cetz.draw.content((7, 26), rot(90deg)[#text(size: fig-font-size)[Energy above ground state in ev]])
  cetz.draw.content((93, 26), rot(90deg)[#text(size: fig-font-size)[Energy below ionized state in ev]])
  // 左能量轴（以基态为零）
  line((20, 8), (20, 62), stroke: fig-stroke)
  for t in (8, 16, 24, 32, 40, 48, 56) {
    line((20, t), (21.5, t), stroke: fig-thin-stroke)
  }
  for e in ((8,[0]),(16,[2]),(24,[4]),(32,[6]),(40,[8]),(48,[10]),(56,[12])) {
    lab((15, e.at(0) - 1.5), e.at(1))
  }
  lab((14, 61), [13.6])
  // 电离连续区
  stipple-band((20, 63), (80, 69))
  lab((82, 65), [ionization])
  // 右能量轴（以电离态为零）
  line((86, 8), (86, 63), stroke: fig-stroke)
  for e in ((8,[-13.6]),(16,[-12]),(24,[-10]),(32,[-8]),(40,[-6]),(48,[-4]),(56,[-2]),(62,[0])) {
    line((84.5, e.at(0)), (86, e.at(0)), stroke: fig-thin-stroke)
    lab((88, e.at(0) - 1.5), e.at(1))
  }
  // 束缚能级（水平线）
  for y in (8, 40, 48, 52, 55, 57, 59) {
    line((20, y), (80, y), stroke: fig-thin-stroke)
  }
  // Lyman 系：高能级 -> 基态
  arw((28, 50), (28, 8))
  lab((25, 26), [$alpha$])
  arw((38, 53), (38, 8))
  lab((35, 32), [$beta$])
  arw((48, 56), (48, 8))
  lab((45, 28), [$gamma$])
  lab((56, 24), [etc.])
  lab((34, 4), [Lyman series])
  // Balmer 系：高能级 -> n=2
  arw((56, 48), (56, 40))
  lab((55, 43), [$H_alpha$])
  arw((64, 52), (64, 40))
  lab((63, 43), [$H_beta$])
  arw((70, 55), (70, 40))
  lab((69, 43), [$H_gamma$])
  arw((76, 57), (76, 40))
  lab((75, 43), [$H_delta$])
  lab((81, 42), [etc.])
  lab((58, 36), [Balmer series])
})

// ---------------- 34-10 环形窄水槽水波（p.654）----------------
#let fig-34-10() = fig-canvas(100, 54, {
  import cetz.draw: *
  // (a) 整数倍波长：波峰叠波峰
  lab((4, 46), [(a)])
  ell(50, 38, 32, 8)
  ell(50, 38, 26, 6, st: fig-thin-stroke)
  line((18, 38), (18, 26), stroke: fig-stroke)
  line((82, 38), (82, 26), stroke: fig-stroke)
  ell(50, 26, 32, 8, st: fig-thin-stroke)
  wavy(22, 30, 78, 30, amp: 2.6, cycles: 6)
  wavy(22, 30, 78, 30, amp: 2.6, cycles: 6)
  // (b) 非整数倍：波峰波谷不重合
  lab((4, 18), [(b)])
  ell(50, 18, 32, 8)
  ell(50, 18, 26, 6, st: fig-thin-stroke)
  line((18, 18), (18, 6), stroke: fig-stroke)
  line((82, 18), (82, 6), stroke: fig-stroke)
  ell(50, 6, 32, 8, st: fig-thin-stroke)
  wavy(22, 10, 78, 10, amp: 2.6, cycles: 5)
  wavy(22, 10, 78, 10, amp: 2.6, cycles: 6.3)
})

// ---------------- 34-13 真空管电路（p.657）----------------
#let fig-34-13() = fig-canvas(100, 70, {
  import cetz.draw: *
  rect((3, 3), (97, 67), stroke: fig-thin-stroke, fill: none)
  // 阴极 S 与灯丝
  line((24, 20), (24, 54), stroke: fig-stroke)
  line((14, 45), (22, 48), (14, 51), stroke: fig-stroke)
  lab((22, 57), [S])
  // 底部导线与三个可变电压电源
  line((24, 20), (28, 20), stroke: fig-stroke)
  line((28, 16), (28, 24), stroke: fig-stroke)
  line((31, 18), (31, 22), stroke: fig-stroke)
  line((27, 24), (32, 17), stroke: fig-thin-stroke)
  lab((26, 10), [$V_1$])
  line((31, 20), (52, 20), stroke: fig-stroke)
  line((52, 16), (52, 24), stroke: fig-stroke)
  line((55, 18), (55, 22), stroke: fig-stroke)
  line((51, 24), (56, 17), stroke: fig-thin-stroke)
  lab((50, 10), [$V_2$])
  line((55, 20), (82, 20), stroke: fig-stroke)
  line((82, 16), (82, 24), stroke: fig-stroke)
  line((85, 18), (85, 22), stroke: fig-stroke)
  line((81, 24), (86, 17), stroke: fig-thin-stroke)
  lab((80, 10), [$V_3$])
  line((85, 20), (92, 20), stroke: fig-stroke)
  // 两个栅极
  dsh((38, 14), (38, 64))
  lab((36, 66), [$G_1$])
  dsh((70, 14), (70, 64))
  lab((68, 66), [$G_2$])
  // 板极 P 与电流表 I
  line((78, 34), (78, 56), stroke: fig-stroke)
  lab((79, 58), [P])
  line((78, 46), (88, 46), stroke: fig-stroke)
  cetz.draw.circle((92, 46), radius: 5, stroke: fig-stroke)
  lab((92, 46), [$I$])
  line((92, 41), (92, 20), stroke: fig-stroke)
})

// ---------------- 34-14 能级机械模型（p.658）----------------
#let fig-34-14() = fig-canvas(100, 70, {
  import cetz.draw: *
  // 地面 G
  line((8, 6), (66, 6), (92, 18), (34, 18), close: true, stroke: fig-stroke, fill: shade)
  lab((16, 12), [G])
  arw((20, 12), (30, 9))
  // 台阶主体（四层平台 A/B/C/D）
  line((32, 10), (66, 10), (66, 34), (32, 34), close: true, stroke: fig-stroke, fill: shade)
  for i in range(9) { line((33.5 + i * 3.5, 10), (33.5 + i * 3.5, 34), stroke: fig-thin-stroke) }
  // C 平台（左）
  line((24, 34), (42, 34), (52, 40), (34, 40), close: true, stroke: fig-stroke, fill: shade)
  line((24, 26), (42, 26), (42, 34), (24, 34), stroke: fig-stroke, fill: shade)
  // B 平台（中）
  line((42, 40), (58, 40), (68, 46), (52, 46), close: true, stroke: fig-stroke, fill: shade)
  // A 平台（顶，带油灰球）
  line((46, 52), (76, 52), (88, 58), (58, 58), close: true, stroke: fig-stroke, fill: none)
  for p in ((52,54),(58,55),(64,54),(70,56),(76,55),(55,56),(67,57),(80,56)) {
    ell(p.at(0), p.at(1), 1.1, 0.5, st: fig-thin-stroke)
  }
  for i in range(7) { line((49 + i * 4, 46), (49 + i * 4, 52), stroke: fig-thin-stroke) }
  // D 平台（右）
  line((68, 30), (82, 30), (92, 36), (78, 36), close: true, stroke: fig-stroke, fill: shade)
  for i in range(4) { line((70 + i * 3, 30), (70 + i * 3, 10), stroke: fig-thin-stroke) }
  // 标注
  lab((74, 63), [A])
  arw((73, 61), (68, 57))
  lab((48, 44), [B])
  arw((50, 43), (54, 44))
  lab((18, 40), [C])
  arw((23, 39), (30, 37))
  lab((74, 27), [D])
  arw((73, 28), (78, 33))
})
