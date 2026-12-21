// 第 8 章 CeTZ 重绘图：8-4、8-5、8-6（左上示意图）、8-8、8-18，以及硬脂酸“拉直式”。
// 坐标取自原书页面图（110 dpi 下的像素坐标），在各函数里用比例 s 换算为厘米；y 轴向下，故取负。
#import "@preview/cetz:0.4.2": canvas, draw

#let _ink = black
#let _lt = 0.8pt + black
#let _arr = (end: "stealth", fill: black, scale: 0.55)

// ---------------------------------------------------------------- 图 8-4
// 原图 crop：PDF 153，(140,100)–(490,360)@110dpi；下列像素坐标相对该裁剪框，按 200 dpi 量得。
#let fig-8-4() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 55
  let P(x, y) = (x * s, -y * s)
  // 容器
  rect(P(55, 72), P(440, 262), stroke: 1.4pt + black)
  // 放射源及其支管
  line(P(65, 164), P(155, 164), stroke: _lt)
  line(P(65, 172), P(155, 172), stroke: _lt)
  let src = P(157, 168)
  circle(src, radius: 0.05, fill: black)
  // 射线（虚线）
  for e in ((245, 92), (330, 105), (415, 167), (360, 205), (280, 237), (212, 243), (118, 247), (142, 148)) {
    line(src, P(..e), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  }
  // 荧光屏
  rect(P(421, 153), P(431, 182), fill: white, stroke: _lt)
  // 显微镜
  rect(P(437, 143), P(520, 190), fill: white, stroke: _lt)
  line(P(470, 143), P(470, 190), stroke: 0.5pt)
  // 眼睛
  arc(P(540, 168), start: 150deg, stop: 30deg, radius: 0.55, stroke: 0.6pt)
  circle(P(558, 170), radius: 0.12, fill: black)
  // 抽气管与泵
  line(P(272, 262), P(272, 285), stroke: _lt)
  line(P(288, 262), P(288, 285), stroke: _lt)
  rect(P(262, 285), P(298, 325), fill: white, stroke: _lt)
  line(P(280, 325), P(280, 372), stroke: _lt, mark: _arr)
  // 标注
  content(P(122, 108), anchor: "east", [放射源])
  line(P(128, 112), P(150, 160), stroke: 0.5pt, mark: _arr)
  content(P(380, 128), anchor: "east", [荧光屏])
  line(P(385, 132), P(420, 156), stroke: 0.5pt, mark: _arr)
  content(P(505, 92), [显微镜])
  line(P(485, 105), P(480, 140), stroke: 0.5pt, mark: _arr)
  content(P(280, 395), [通向真空泵])
})

// ---------------------------------------------------------------- 图 8-5
// 钋的衰变曲线：A(t) = 100 · 2^(-t/138)（半衰期 138 天，见图题）；坐标轴刻度照原图。
#let fig-8-5() = canvas(length: 1cm, {
  import draw: *
  let sx = 8.5 / 700   // cm / 天
  let sy = 6 / 100     // cm / 百分点
  // 网格
  for t in range(0, 701, step: 100) {
    line((t * sx, 0), (t * sx, 100 * sy), stroke: 0.5pt + luma(215))
  }
  for a in range(0, 101, step: 20) {
    line((0, a * sy), (700 * sx, a * sy), stroke: 0.5pt + luma(215))
  }
  // 坐标轴
  line((0, 0), (700 * sx, 0), stroke: 0.8pt)
  line((0, 0), (0, 100 * sy), stroke: 0.8pt)
  for t in range(0, 701, step: 100) {
    content((t * sx, -0.35), text(size: 9pt)[#t])
  }
  for a in range(0, 101, step: 20) {
    content((-0.4, a * sy), text(size: 9pt)[#a])
  }
  content((350 * sx, -0.95), [时间（天）])
  content((-1.25, 50 * sy), angle: 90deg, [活性（%）])
  // 曲线
  let pts = ()
  for i in range(0, 71) {
    let t = i * 10
    pts.push((t * sx, 100 * calc.pow(2, -t / 138) * sy))
  }
  line(..pts, stroke: 2pt + black)
})

// ---------------------------------------------------------------- 图 8-6 左上：场离子显微镜示意图
// 原图 crop：PDF 155，(125,95)–(445,445)@110dpi，按 200 dpi 量得的像素坐标。
#let fig-8-6-drawing() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 80
  let P(x, y) = (x * s, -y * s)
  let tip = P(150, 322)
  // 玻璃壳：上、下壁与右侧弧形荧光屏
  line(P(45, 238), P(517, 52), stroke: 1.6pt)
  line(P(40, 395), P(520, 592), stroke: 1.6pt)
  line(P(45, 238), P(45, 305), stroke: 1.6pt)
  line(P(40, 395), P(45, 345), stroke: 1.6pt)
  bezier(P(517, 52), P(520, 592), P(580, 200), P(580, 440), stroke: 2.2pt)
  // 引线与针
  line(P(15, 305), P(62, 305), stroke: 1.2pt)
  line(P(15, 342), P(62, 342), stroke: 1.2pt)
  line(P(62, 305), tip, stroke: 1.2pt)
  line(P(62, 342), tip, stroke: 1.2pt)
  // 离子径迹（示意）
  for e in ((500, 100), (510, 150), (505, 205), (508, 265), (508, 322), (508, 385), (505, 430), (488, 475), (430, 480)) {
    line(tip, P(..e), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  }
  // 标注
  content(P(122, 255), [针尖])
  line(P(130, 272), P(148, 312), stroke: 0.5pt, mark: _arr)
  content(P(405, 135), [荧光屏])
  line(P(445, 143), P(515, 185), stroke: 0.5pt, mark: _arr)
})

// ---------------------------------------------------------------- 图 8-8
// 原图 crop：PDF 162，(150,915)–(900,1130)@110dpi。白圈 = H，黑圈 = Cl。
#let _mol(c, a, col1, col2, s) = {
  import draw: *
  let (x, y) = c
  let d = 12   // 两原子中心距的一半（像素）
  let dx = calc.cos(a) * d
  let dy = calc.sin(a) * d
  let P(x, y) = (x * s, -y * s)
  circle(P(x - dx, y - dy), radius: 11 * s, fill: col1, stroke: 1pt + black)
  circle(P(x + dx, y + dy), radius: 11 * s, fill: col2, stroke: 1pt + black)
}

#let fig-8-8() = canvas(length: 1cm, {
  import draw: *
  let s = 1 / 85
  let P(x, y) = (x * s, -y * s)
  // 三个盒子
  rect(P(15, 50), P(505, 285), stroke: 1.2pt)
  line(P(262, 50), P(262, 285), stroke: 1.2pt)
  rect(P(725, 50), P(935, 285), stroke: 1.2pt)
  rect(P(1115, 50), P(1330, 285), stroke: 1.2pt)
  content(P(262, 18), [盐酸蒸气（HCl）])
  content(P(830, 18), [氢气（H#sub[2]）])
  content(P(1222, 18), [氯气（Cl#sub[2]）])
  line(P(545, 168), P(655, 168), stroke: 0.8pt + luma(150), mark: (end: "stealth", fill: luma(150), scale: 0.6))
  content(P(1030, 168), text(size: 16pt, fill: luma(150))[+])
  // HCl：每个分子 = 一个白圈(H) + 一个黑圈(Cl)；(中心x, 中心y, 角度)
  let hcl = (
    (62, 75, 0deg), (155, 85, -30deg), (212, 112, 45deg), (85, 149, 0deg), (140, 158, 90deg),
    (103, 208, 0deg), (216, 203, 0deg), (146, 241, -40deg),
    (350, 75, 0deg), (433, 98, -45deg), (298, 120, 90deg), (370, 148, -45deg),
    (346, 203, 0deg), (437, 182, -45deg), (297, 248, 45deg), (408, 243, 80deg),
  )
  for m in hcl {
    _mol((m.at(0), m.at(1)), m.at(2), white, black, s)
  }
  let h2 = ((760, 90, 0deg), (850, 82, 60deg), (910, 118, 90deg), (815, 140, 90deg),
    (768, 185, 55deg), (857, 188, 0deg), (800, 243, 0deg), (905, 240, 45deg))
  for m in h2 { _mol((m.at(0), m.at(1)), m.at(2), white, white, s) }
  let cl2 = ((1150, 98, 40deg), (1252, 82, 0deg), (1280, 133, 45deg), (1205, 168, 0deg),
    (1157, 218, 90deg), (1230, 232, 0deg), (1295, 207, 90deg), (1302, 262, 45deg))
  for m in cl2 { _mol((m.at(0), m.at(1)), m.at(2), black, black, s) }
  // 图例
  circle(P(560, 262), radius: 11 * s, fill: white, stroke: 1pt)
  content(P(590, 262), anchor: "west", text(size: 9pt)[H])
  circle(P(640, 262), radius: 11 * s, fill: black, stroke: 1pt)
  content(P(670, 262), anchor: "west", text(size: 9pt)[Cl])
  content(P(262, 315), text(size: 9pt)[（图例为本稿补充：白圈 H，黑圈 Cl）])
})

// ---------------------------------------------------------------- 图 8-18
#let fig-8-18() = canvas(length: 1cm, {
  import draw: *
  let atom(p, t) = content(p, box(fill: white, inset: 1.5pt, text(size: 11pt)[#t]))
  let bond(a, b) = line(a, b, stroke: 0.9pt)
  // 乙醇  H H / H-C-C-O-H / H H
  let y0 = 3.2
  let xs = (0, 1.6, 3.2, 4.8)
  bond((0.35, y0), (1.25, y0)); bond((1.95, y0), (2.85, y0)); bond((3.55, y0), (4.45, y0))
  bond((0, y0 + 0.3), (0, y0 + 0.85)); bond((0, y0 - 0.3), (0, y0 - 0.85))
  bond((1.6, y0 + 0.3), (1.6, y0 + 0.85)); bond((1.6, y0 - 0.3), (1.6, y0 - 0.85))
  bond((-0.35, y0), (-0.95, y0))
  atom((-1.2, y0), "H"); atom((0, y0), "C"); atom((1.6, y0), "C"); atom((3.2, y0), "O"); atom((4.8, y0), "H")
  atom((0, y0 + 1.1), "H"); atom((1.6, y0 + 1.1), "H"); atom((0, y0 - 1.1), "H"); atom((1.6, y0 - 1.1), "H")
  content((7.4, y0 - 0.9), text(size: 10pt)[乙醇])
  // 二甲醚  H-C-O-C-H
  let y1 = 0
  bond((-0.35, y1), (-0.95, y1)); bond((0.35, y1), (1.25, y1)); bond((1.95, y1), (2.85, y1)); bond((3.55, y1), (4.45, y1))
  bond((0, y1 + 0.3), (0, y1 + 0.85)); bond((0, y1 - 0.3), (0, y1 - 0.85))
  bond((3.2, y1 + 0.3), (3.2, y1 + 0.85)); bond((3.2, y1 - 0.3), (3.2, y1 - 0.85))
  atom((-1.2, y1), "H"); atom((0, y1), "C"); atom((1.6, y1), "O"); atom((3.2, y1), "C"); atom((4.8, y1), "H")
  atom((0, y1 + 1.1), "H"); atom((3.2, y1 + 1.1), "H"); atom((0, y1 - 1.1), "H"); atom((3.2, y1 - 1.1), "H")
  content((7.4, y1 - 0.9), text(size: 10pt)[二甲醚])
})

// ---------------------------------------------------------------- 硬脂酸“拉直式”（见 8-17 节后短文）
// 按原图（200 dpi 放大逐个数过）：左端 H，17 个各带上下 H 的 C（首个为 CH3，其后 16 个 CH2），末端羧基 C（=O 与 –O–H），共 18 个 C。
#let fig-8-stretched() = canvas(length: 1cm, {
  import draw: *
  let atom(p, t) = content(p, box(fill: white, inset: 1pt, text(size: 9pt)[#t]))
  let bond(a, b) = line(a, b, stroke: 0.7pt)
  let dx = 0.76
  let n = 18           // 链上的 C（含末端羧基 C）：首个 CH3 + 16 个 CH2 + COOH
  atom((-dx, 0), "H"); bond((-dx + 0.18, 0), (-0.2, 0))
  for i in range(0, n) {
    let x = i * dx
    atom((x, 0), "C")
    if i < n - 1 {
      bond((x + 0.2, 0), (x + dx - 0.2, 0))
      bond((x, 0.2), (x, 0.55)); bond((x, -0.2), (x, -0.55))
      atom((x, 0.75), "H"); atom((x, -0.75), "H")
    }
  }
  let xe = (n - 1) * dx
  bond((xe + 0.15, 0.12), (xe + 0.55, 0.45)); bond((xe + 0.2, 0.05), (xe + 0.6, 0.38))
  atom((xe + 0.75, 0.55), "O")
  bond((xe + 0.15, -0.12), (xe + 0.55, -0.45))
  atom((xe + 0.75, -0.55), "O")
  bond((xe + 0.9, -0.7), (xe + 1.15, -0.95))
  atom((xe + 1.25, -1.1), "H")
})
