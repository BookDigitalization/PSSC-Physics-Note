// Ch.8 插图（Fig. 8-4/8-5/8-7/8-8/8-15/8-16/8-18/8-21b）——线条图／坐标图／示意图，CeTZ 矢量重绘。
// 抽象坐标 x∈[0,w]、y∈[0,h]，y 向上；图中数字与字母一律为真文字。
// 出处扫描页：p.131、p.135、p.140、p.148、p.149、p.152、p.156（200 dpi 整页图逐项核对）。
// 2026-11-24 重裁来源（200 dpi 全页像素；网格见 build/agents/ch08-fix-grid）：
// fig8-1b.png p.126 (245,800,885,1235); fig8-3.png p.129 (1010,180,1650,1330).
// fig8-11.png p.145 (250,1500,895,2185); fig8-6.png p.133 (240,180,1595,2090).
// fig8-17.png p.150 (240,195,1620,1030); fig8-19.png p.154 (350,110,1680,710).
// 8-6/17/19 仅清除图组内部的原图题／图外页眉，保留照片和原图内文字。
#import "/common/series.typ": fig-canvas, fig-ink, fig-stroke, fig-thin-stroke, fig-font-size
#let rot = rotate
#let shade = rgb("#E8E8E8")
#let dashy = (paint: fig-ink, dash: "dashed")

// ---------------------------------------------------------------------------
// Fig. 8-4 (p.131) 闪烁计数装置示意：抽空 chamber 内的 Source 向四周发射，
// 一部分打到右侧 Screen；显微镜从右侧观察屏；chamber 下方接真空泵。
// 图中文字：Source / Screen / Microscope / To Vacuum Pump。
// ---------------------------------------------------------------------------
#let fig-8-4() = fig-canvas(63, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = (x / 10, 42 - y / 10)
  let bold(t) = text(size: fig-font-size, weight: "bold")[#t]
  let dd = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dash-dotted")
  let ds = (paint: fig-ink, thickness: fig-thin-stroke, dash: "dashed")
  let ell(cx, cy, rx, ry, fill: none) = {
    let k = 0.5523
    bezier(P(cx - rx, cy), P(cx + rx, cy), P(cx - rx, cy - ry * k), P(cx + rx, cy - ry * k), stroke: fig-stroke, fill: fill)
    bezier(P(cx + rx, cy), P(cx - rx, cy), P(cx + rx, cy + ry * k), P(cx - rx, cy + ry * k), stroke: fig-stroke, fill: fill)
  }

  // 双层壁真空室
  rect(P(38, 25), P(412, 215), stroke: fig-stroke, fill: none)
  rect(P(46, 33), P(404, 207), stroke: fig-thin-stroke, fill: none)
  // 源的支杆（从左壁伸入）
  rect(P(46, 117), P(140, 123), stroke: fig-stroke, fill: none)

  // 向各方向射出的粒子线（虚线／点划线／实线）
  let o = (143, 120)
  for (e, st) in (((228, 42), ds), ((325, 60), dd), ((268, 78), fig-thin-stroke), ((392, 120), dd),
                  ((262, 140), fig-thin-stroke), ((345, 160), dd), ((268, 188), ds), ((196, 198), ds),
                  ((100, 208), ds), ((123, 84), ds), ((250, 100), fig-thin-stroke)) {
    line(P(..o), P(..e), stroke: st)
  }
  // 荧光屏与显微镜
  rect(P(404, 102), P(417, 130), stroke: fig-stroke, fill: none)
  rect(P(417, 95), P(505, 145), stroke: fig-stroke, fill: none)
  ell(440, 120, 8, 20)
  rect(P(487, 102), P(497, 138), stroke: fig-thin-stroke, fill: none)
  // 眼
  ell(545, 115, 14, 22)
  circle(P(545, 112), radius: 0.35, fill: fig-ink, stroke: none)
  for (a, b) in (((525, 85), (548, 98)), ((545, 82), (565, 98)), ((560, 125), (590, 120)), ((528, 150), (580, 130))) {
    line(P(..a), P(..b), stroke: fig-thin-stroke)
  }

  // 真空泵接口与烧瓶
  line(P(262, 215), P(262, 232), stroke: fig-stroke)
  line(P(250, 232), P(285, 232), P(280, 278), P(254, 278), close: true, stroke: fig-stroke, fill: none)
  line(P(268, 285), P(268, 320), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))

  content(P(118, 62), bold[Source])
  line(P(138, 75), P(143, 110), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  content(P(375, 82), bold[Screen])
  content(P(495, 45), bold[Microscope])
  line(P(470, 58), P(466, 90), stroke: fig-stroke, mark: (end: ">", fill: fig-ink))
  content(P(270, 345), bold[To Vacuum Pump])
})

// ---------------------------------------------------------------------------
// Fig. 8-5 (p.131) 钋的衰变曲线：活性(每分计数, %) 100→0 对时间(天) 0–700。
// 每 138 天减半；曲线平滑指数衰减，700 天时约 2–3%。
// ---------------------------------------------------------------------------
#let fig-8-5() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 54), stroke: fig-stroke)
  line((16, 8), (96, 8), stroke: fig-stroke)

  // 网格（原图为浅灰方格纸）
  for v in (0, 20, 40, 60, 80, 100) {
    let yy = 8 + v * 0.46
    line((16, yy), (94, yy), stroke: fig-thin-stroke)
    content((13, yy), text(size: fig-font-size)[#v])
  }
  for t in (100, 200, 300, 400, 500, 600, 700) {
    let xx = 16 + t * 0.111
    line((xx, 8), (xx, 53), stroke: fig-thin-stroke)
    content((xx, 4.5), text(size: fig-font-size)[#t])
  }
  content((16, 4.5), text(size: fig-font-size)[0])
  content((3.5, 31), rot(90deg, text(size: fig-font-size)[Activity (per cent)]))
  content((56, 1), text(size: fig-font-size)[Time (days)])

  // 指数衰减曲线（每 138 天减半）
  line(..range(0, 701, step: 5).map(t => (
    16 + t * 0.111,
    8 + 46 * calc.pow(2, -t / 138),
  )), stroke: (paint: fig-ink, thickness: 2 * fig-stroke))
})

// ---------------------------------------------------------------------------
// Fig. 8-7 (p.135) Dalton 元素符号表：圆形刻纹符号编号 1–37，按组排列。
// 组名 Sample / Binary / Ternary / Quaternary / Quinquenary & Senary / Septenary。
// 每个元素与化合物的符号和组合均逐项依 p.135 扫描，不循环替代。
// ---------------------------------------------------------------------------
#let fig-8-7() = fig-canvas(100, 180, width: 38%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let sym = (x, y, k) => {
    circle((x,y), radius: 2.4, stroke: fig-stroke, fill: if k == 3 { fig-ink } else { white })
    if k == 1 { circle((x,y), radius: .55, fill: fig-ink, stroke: none) }
    if k == 8 { circle((x,y), radius: .8, stroke: fig-thin-stroke) }
    if k == 2 or k == 9 or k == 10 {
      let offsets = if k == 2 { (0,) } else if k == 9 { (-.8,.8) } else { (-1.2,0,1.2) }
      for dx in offsets { line((x+dx, y - 2), (x+dx, y + 2), stroke: fig-stroke) }
    }
    if k == 5 {
      for a in (90deg,210deg,330deg) { line((x,y),(x+2.2*calc.cos(a),y+2.2*calc.sin(a)),stroke:fig-stroke) }
    }
    if k == 6 {
      line((x - 2.2, y), (x + 2.2, y), stroke: fig-stroke)
      line((x, y - 2.2), (x, y + 2.2), stroke: fig-stroke)
    }
    if k in (7,11,12,20) {
      let n = if k == 11 { 4 } else if k == 20 { 10 } else { 8 }
      if k != 7 { circle((x,y),radius:2.3,fill:fig-ink,stroke:none) }
      line(..range(n*4).map(i => {
        let a = i*360deg/(n*4)
        let r = if calc.rem(i,4) < 2 { if k == 7 { 1.2 } else { 1.9 } } else { if k == 7 { .9 } else { 1.4 } }
        (x+r*calc.cos(a),y+r*calc.sin(a))
      }),close:true,fill:if k == 7 { fig-ink } else { white },stroke:none)
    }
    if k >= 13 and k <= 19 {
      content((x,y),text(size:6pt)[#(("I","Z","C","L","S","P","G").at(k - 13))])
    }
  }
  content((50,176),text(size:fig-font-size,style:"italic")[Sample])
  for (row, nums) in ((1,2,3,4,5,6,7,8),(9,10,11,12,13,14,15,16),(17,18,19,20)).enumerate() {
    for (i,n) in nums.enumerate() {
      let x = 50 + (i - (nums.len()-1)/2)*12
      let y = 165-row*14
      sym(x,y,n)
      content((x,y+5),text(size:6pt)[#n])
    }
  }
  let groups = (
    (label:[Binary], y:116, items:(
      (21,((0,0,1),(4.8,0,4))), (22,((0,0,1),(4.8,0,2))),
      (23,((0,0,2),(4.8,0,4))), (24,((0,0,1),(4.8,0,3))),
      (25,((0,0,4),(4.8,0,3))))),
    (label:[Ternary], y:94, items:(
      (26,((-4.8,0,2),(0,0,4),(4.8,0,2))),
      (27,((-4.8,0,4),(0,0,2),(4.8,0,4))),
      (28,((-4.8,0,4),(0,0,3),(4.8,0,4))),
      (29,((-4.8,0,1),(0,0,3),(4.8,0,1))))),
    (label:[Quaternary], y:70, items:(
      (30,((0,0,2),(0,4.8,4),(-4.2,-2.4,4),(4.2,-2.4,4))),
      (31,((0,0,6),(0,4.8,4),(-4.2,-2.4,4),(4.2,-2.4,4))),
      (32,((0,0,6),(0,4.8,1),(-4.2,-2.4,1),(4.2,-2.4,1))),
      (33,((0,0,1),(0,4.8,3),(-4.2,-2.4,3),(4.2,-2.4,3))))),
    (label:[Quinquenary & Senary], y:43, items:(
      (34,((-4.8,0,2),(0,4.8,4),(0,-4.8,4),(4.8,0,2),(9.6,0,4))),
      (35,((-4.8,2.4,1),(0,2.4,3),(4.8,2.4,1),(-4.8,-2.4,4),(0,-2.4,3),(4.8,-2.4,4))))),
    (label:[Septenary], y:13, items:(
      (36,((0,0,4),(0,5.5,2),(-4.8,2.7,1),(4.8,2.7,1),(-4.8,-2.7,4),(4.8,-2.7,4),(0,-5.5,2))),
      (37,((0,0,3),(0,5.5,1),(-4.8,2.7,3),(4.8,2.7,3),(-4.8,-2.7,4),(4.8,-2.7,4),(0,-5.5,3))))),
  )
  for g in groups {
    content((50,g.y+13),text(size:fig-font-size,style:"italic")[#g.label])
    for (i,item) in g.items.enumerate() {
      let x = (i+.5)*100/g.items.len()
      let (n,atoms) = item
      content((x,g.y+8),text(size:6pt)[#n])
      for (dx,dy,k) in atoms { sym(x+dx,g.y+dy,k) }
    }
  }
})

// ---------------------------------------------------------------------------
// Fig. 8-8 (p.140) 两体积 HCl 蒸气 → 各一体积 H2 与 Cl2。
// 左框（分两格）黑白成对双原子分子；箭头；右两框白球对 / 黑球对，中间加号。
// 文字：Hydrochloric acid vapor / Hydrogen / Chlorine。
// ---------------------------------------------------------------------------
#let fig-8-8() = fig-canvas(157, 36, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = (x / 10, 36 - y / 10)
  let lab(x, t) = content(P(x, 45), text(size: fig-font-size, weight: "bold")[#t])
  let white-ball(p) = circle(P(..p), radius: 1.05, stroke: fig-stroke, fill: white)
  let black-ball(p) = circle(P(..p), radius: 1.05, stroke: fig-stroke, fill: fig-ink)

  // HCl 蒸气：一个框分两格，16 个 HCl 分子（白球 H + 黑球 Cl 相接）
  rect(P(150, 77), P(622, 312), stroke: fig-stroke, fill: none)
  line(P(386, 77), P(386, 312), stroke: fig-stroke)
  lab(385, [Hydrochloric acid vapor])
  let hcl = (((176, 100), (198, 102)), ((290, 103), (268, 113)), ((328, 132), (348, 146)), ((220, 172), (198, 172)),
             ((266, 192), (265, 172)), ((215, 232), (238, 232)), ((350, 228), (328, 226)), ((275, 258), (262, 272)),
             ((467, 100), (488, 100)), ((422, 135), (420, 157)), ((570, 115), (548, 128)), ((483, 182), (502, 163)),
             ((460, 225), (483, 225)), ((572, 196), (552, 213)), ((535, 257), (528, 278)), ((428, 282), (412, 267)))
  for (w, b) in hcl {
    black-ball(b)
    white-ball(w)
  }

  // 灰色箭头与加号
  line(P(690, 195), P(775, 193), stroke: (paint: fig-ink.lighten(65%), thickness: 1.6pt), mark: (end: ">", fill: fig-ink.lighten(65%)))
  line(P(1145, 193), P(1167, 193), stroke: (paint: fig-ink.lighten(65%), thickness: 1pt))
  line(P(1156, 182), P(1156, 204), stroke: (paint: fig-ink.lighten(65%), thickness: 1pt))

  // Hydrogen：8 个 H2 分子（白球成对）
  // M2 复核：扫描 H2 框与 HCl 框宽比 1:2.06（框右缘 1083），原 1052 使比例成 1:2.3；Cl2 框同（右缘 1470）
  rect(P(848, 77), P(1083, 312), stroke: fig-stroke, fill: none)
  lab(965, [Hydrogen])
  for (a, b) in (((874, 105), (896, 108)), ((955, 98), (970, 117)), ((1035, 138), (1035, 160)), ((935, 155), (937, 180)),
                 ((885, 210), (898, 228)), ((972, 210), (995, 213)), ((916, 268), (937, 270)), ((1045, 248), (1032, 262))) {
    white-ball(a)
    white-ball(b)
  }

  // Chlorine：8 个 Cl2 分子（黑球成对）
  rect(P(1240, 77), P(1470, 312), stroke: fig-stroke, fill: none)
  lab(1356, [Chlorine])
  for (a, b) in (((1265, 122), (1282, 138)), ((1352, 104), (1375, 105)), ((1382, 153), (1400, 168)), ((1320, 190), (1340, 194)),
                 ((1272, 238), (1278, 260)), ((1342, 250), (1365, 255)), ((1412, 218), (1405, 240)), ((1418, 272), (1437, 288))) {
    black-ball(a)
    black-ball(b)
  }
})

// ---------------------------------------------------------------------------
// Fig. 8-15 (p.148): two blocks across for every one-block rise.
#let fig-8-15() = image("/books/pssc-physics-2e/figures/fig8-15.png", width: 46%)


// Fig. 8-16 (p.149): A=(8,-4), B=(0,8); all five edges follow
// the scanned integer combinations, in both panels.
#let fig-8-16() = fig-canvas(190, 100, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let draw-vector = (a,b,lbl,pos) => {
    line(a,b,stroke:fig-stroke,mark:(end:">"))
    content(pos,box(fill: white, inset: 1pt, text(size:fig-font-size)[#lbl]))
  }
  for (off,fish) in ((25,false),(120,true)) {
    let p = (x,y) => (off+x,y+10)
    for i in range(8) {
      for j in range(12) {
        let x = i*8
        let y = j*8-i*4
        if y >= 16-x/2 and y >= x/2 and y <= 64 and x <= 56 and x >= (y - 16)/1.5 {
          if not fish {
            line(..((5.333,0),(2.667,4),(-2.667,4),(-5.333,0),(-2.667,-4),(2.667,-4)).map(v=>p(x+v.at(0),y+v.at(1))),close:true,stroke:fig-thin-stroke)
            for dy in (-2,0,2) {
              line(p(x - 3,y+dy),p(x+3,y+dy+1),stroke:fig-thin-stroke)
            }
          } else {
            // Fish-shaped repeated unit: head right, tail left, dorsal fin above.
            line(..((-5.3,0),(-3.6,1),(-2.7,4),(-1.5,3),(0,4),(1,2.8),
              (2.7,4),(3.2,2),(5.3,1),(4.2,0),(5.3,-1),(3.4,-2),
              (2.7,-4),(1,-2.8),(-.5,-4),(-2.7,-4),(-3,-1.5),(-5.3,-2),(-4.3,0)).map(v=>p(x+v.at(0),y+v.at(1))),close:true,stroke:fig-thin-stroke)
            circle(p(x+2,y+1),radius:.35,fill:fig-ink,stroke:none)
          }
        }
      }
    }
    line(p(0,16),p(16,8),p(56,28),p(56,64),p(32,64),close:true,stroke:dashy)
    draw-vector(p(32,36),p(40,32),[$arrow(A)$],p(44,30))
    draw-vector(p(32,36),p(32,44),[$arrow(B)$],p(29,42))
    content(p(0,78),text(size:fig-font-size)[#if fish { [(b)] } else { [(a)] }])
    if not fish {
      for (x,y,lbl) in ((52,70,[edge 1]),(65,46,[edge 2]),(31,7,[edge 3]),(-8,16,[edge 4]),(10,46,[edge 5])) {
        content(p(x,y),box(fill: white, inset: 1pt, text(size:fig-font-size)[#lbl]))
      }
      // Top: 2A+B is horizontal.
      draw-vector(p(28,76),p(44,76),[$2 arrow(A)+arrow(B)$],p(37,72))
      draw-vector(p(28,76),p(28,84),[$arrow(B)$],p(24,80))
      line(p(28,84),p(44,76),stroke:dashy,mark:(end:">"))
      content(p(39,83),text(size:fig-font-size)[$2 arrow(A)$])
      // Left edge: A+2B.
      draw-vector(p(-10,42),p(-2,54),[$arrow(A)+2 arrow(B)$],p(-8,57))
      line(p(-10,42),p(-2,38),p(-2,54),stroke:dashy)
      content(p(-5,36),text(size:fig-font-size)[$arrow(A)$])
      content(p(1,48),text(size:fig-font-size)[$2 arrow(B)$])
      // Lower-right edge: A+B.
      draw-vector(p(40,5),p(48,9),[$arrow(A)+arrow(B)$],p(55,12))
      line(p(40,5),p(48,1),p(48,9),stroke:dashy)
      content(p(44,-2),text(size:fig-font-size)[$arrow(A)$])
      content(p(51,5),text(size:fig-font-size)[$arrow(B)$])
      draw-vector(p(0,3),p(8,-1),[$arrow(A)$],p(4,-3))
      draw-vector(p(62,56),p(62,64),[$arrow(B)$],p(66,60))
    }
  }
})

// ---------------------------------------------------------------------------
// Fig. 8-18 (p.152) 乙醇与二甲醚结构式（同分异构体），标签 ethyl alcohol /
// dimethyl ether；图中 C、H、O 与键均为真文字／真线条。
// ---------------------------------------------------------------------------
#let fig-8-18() = fig-canvas(62, 46, width: 88%, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  // 扫描裁图像素坐标 (x, y 向下) -> 画布坐标
  let P(x, y) = ((x - 120) / 10, 46 - y / 10)
  let at(x, y, t) = content(P(x, y), text(size: fig-font-size, weight: "bold")[#t])
  // 键线在原子字母处断开
  let hb(x1, x2, y) = line(P(x1 + 13, y), P(x2 - 13, y), stroke: fig-stroke)
  let vb(x, y1, y2) = line(P(x, y1 + 14), P(x, y2 - 14), stroke: fig-stroke)

  // ethyl alcohol: H-C-C-O-H
  hb(140, 217, 88); hb(217, 295, 88); hb(295, 372, 88); hb(372, 447, 88)
  vb(217, 8, 88); vb(217, 88, 170); vb(295, 8, 88); vb(295, 88, 170)
  for (x, y, s) in ((140, 88, [H]), (217, 88, [C]), (295, 88, [C]), (372, 88, [O]), (447, 88, [H]),
                    (217, 8, [H]), (295, 8, [H]), (217, 170, [H]), (295, 170, [H])) { at(x, y, s) }
  at(570, 198, [ethyl alcohol])

  // dimethyl ether: H-C-O-C-H
  hb(140, 217, 345); hb(217, 295, 345); hb(295, 372, 345); hb(372, 447, 345)
  vb(217, 262, 345); vb(217, 345, 430); vb(372, 262, 345); vb(372, 345, 430)
  for (x, y, s) in ((140, 345, [H]), (217, 345, [C]), (295, 345, [O]), (372, 345, [C]), (447, 345, [H]),
                    (217, 262, [H]), (372, 262, [H]), (217, 430, [H]), (372, 430, [H])) { at(x, y, s) }
  at(570, 440, [dimethyl ether])
})

// ---------------------------------------------------------------------------
// Fig. 8-21b (p.156): explicit, continuous backbone in the scanned projection.
#let fig-8-21b() = image("/books/pssc-physics-2e/figures/fig8-21b.png", width: 29%)

#let stretched-formula-8() = fig-canvas(210, 34, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let label = (x,y,s) => content((x,y),text(size:fig-font-size)[#s])
  for i in range(18) {
    let x = 12+i*10
    label(x,17,[C])
    if i < 17 {
      line((x+2,17),(x+8,17),stroke:fig-thin-stroke)
      for y in (5,29) {
        label(x,y,[H])
        line((x,if y < 17 { 8 } else { 20 }),(x,if y < 17 { 14 } else { 26 }),stroke:fig-thin-stroke)
      }
    }
  }
  label(2,17,[H])
  line((4,17),(10,17),stroke:fig-thin-stroke)
  label(194,29,[O])
  line((184,19),(191,26),stroke:fig-thin-stroke)
  line((185,18),(192,25),stroke:fig-thin-stroke)
  label(194,8,[O])
  line((184,15),(191,10),stroke:fig-thin-stroke)
  label(207,1,[H])
  line((197,6),(204,2),stroke:fig-thin-stroke)
})
