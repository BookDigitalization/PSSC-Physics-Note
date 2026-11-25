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
#let fig-8-4() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 双层壁真空室
  rect((9, 20), (60, 48), stroke: fig-stroke, fill: none)
  rect((10.6, 21.6), (58.4, 46.4), stroke: fig-thin-stroke, fill: none)

  // 源与发散粒子射线
  circle((17, 34), radius: 1.7, fill: fig-ink, stroke: none)
  for yy in (23, 27, 31, 37, 43, 46) {
    line((18.4, 34), (55, yy), stroke: fig-thin-stroke, mark: (end: ">"))
  }
  // 荧光屏
  line((55, 22), (55, 45), stroke: fig-stroke)

  content((17, 39), text(size: fig-font-size)[Source])
  content((49, 41), text(size: fig-font-size)[Screen])

  // 显微镜（镜筒 + 目镜）
  line((55, 34), (63, 34), stroke: fig-stroke)
  rect((63, 30.5), (79, 37.5), stroke: fig-stroke, fill: none)
  line((79, 34), (87, 34), stroke: fig-stroke)
  circle((90, 34), radius: 3.6, stroke: fig-stroke, fill: none)
  line((93.6, 34), (98, 34), stroke: fig-stroke)
  content((71, 43), text(size: fig-font-size)[Microscope])

  // 真空泵与连接管
  line((32, 20), (32, 12), stroke: fig-stroke)
  rect((26, 6), (38, 12), stroke: fig-stroke, fill: none)
  line((32, 6), (32, 3), stroke: fig-stroke)
  content((32, 1), text(size: fig-font-size)[To Vacuum Pump])
})

// ---------------------------------------------------------------------------
// Fig. 8-5 (p.131) 钋的衰变曲线：活性(每分计数, %) 100→0 对时间(天) 0–700。
// 每 138 天减半；曲线平滑指数衰减，700 天时约 2–3%。
// ---------------------------------------------------------------------------
#let fig-8-5() = fig-canvas(100, 60, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  line((16, 8), (16, 54), stroke: fig-stroke, mark: (end: ">"))
  line((16, 8), (96, 8), stroke: fig-stroke, mark: (end: ">"))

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
  )), stroke: fig-stroke)
})

// ---------------------------------------------------------------------------
// Fig. 8-7 (p.135) Dalton 元素符号表：圆形刻纹符号编号 1–37，按组排列。
// 组名 Sample / Binary / Ternary / Quaternary / Quinquenary & Senary / Septenary。
// 每个元素与化合物的符号和组合均逐项依 p.135 扫描，不循环替代。
// ---------------------------------------------------------------------------
#let fig-8-7() = fig-canvas(100, 180, {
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
#let fig-8-8() = fig-canvas(120, 42, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // HCl 蒸气：一个框分两格
  rect((5, 8), (45, 31), stroke: fig-stroke, fill: none)
  line((25, 8), (25, 31), stroke: fig-stroke)
  content((25, 35), text(size: fig-font-size)[Hydrochloric acid vapor])

  let hcl-pairs = (((11, 26), (14, 25)), ((18, 22), (21, 21)),
                   ((10, 17), (13, 16)), ((19, 13), (22, 12)),
                   ((14, 11), (17, 10)), ((8, 21), (11, 20)),
                   ((29, 26), (32, 25)), ((36, 23), (39, 22)),
                   ((28, 18), (31, 17)), ((37, 16), (40, 15)),
                   ((30, 12), (33, 11)), ((38, 10), (41, 9)))
  for (pa, pb) in hcl-pairs {
    circle(pa, radius: 1.2, stroke: fig-thin-stroke, fill: white)
    circle(pb, radius: 1.2, stroke: none, fill: fig-ink)
  }

  // 箭头
  line((48, 19), (58, 19), stroke: fig-stroke, mark: (end: ">"))

  // Hydrogen：白球成对
  rect((60, 8), (83, 31), stroke: fig-stroke, fill: none)
  content((71.5, 35), text(size: fig-font-size)[Hydrogen])
  let h2-pairs = (((64, 26), (67, 26)), ((75, 25), (78, 25)),
                  ((69, 21), (72, 21)), ((64, 17), (67, 17)),
                  ((75, 15), (78, 15)), ((69, 11), (72, 11)))
  for (pa, pb) in h2-pairs {
    circle(pa, radius: 1.2, stroke: fig-thin-stroke, fill: white)
    circle(pb, radius: 1.2, stroke: fig-thin-stroke, fill: white)
  }
  content((88, 19), text(size: 11pt)[$+$])

  // Chlorine：黑球成对
  rect((93, 8), (118, 31), stroke: fig-stroke, fill: none)
  content((105.5, 35), text(size: fig-font-size)[Chlorine])
  let cl-pairs = (((97, 26), (100, 26)), ((108, 25), (111, 25)),
                  ((102, 21), (105, 21)), ((97, 17), (100, 17)),
                  ((108, 15), (111, 15)), ((102, 11), (105, 11)))
  for (pa, pb) in cl-pairs {
    circle(pa, radius: 1.2, stroke: none, fill: fig-ink)
    circle(pb, radius: 1.2, stroke: none, fill: fig-ink)
  }
})

// ---------------------------------------------------------------------------
// Fig. 8-15 (p.148): two blocks across for every one-block rise.
#let fig-8-15() = fig-canvas(100, 140, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let p = (x,y,z) => (50 + 2.5*x - 2.5*y, 5 + 1.2*x + 1.2*y + 8*z)
  for z in range(8) {
    let n = 16-2*z
    for i in range(n) {
      line(p(i,n,z),p(i+1,n,z),p(i+1,n,z+1),p(i,n,z+1),close:true,stroke:fig-thin-stroke)
      line(p(n,i,z),p(n,i+1,z),p(n,i+1,z+1),p(n,i,z+1),close:true,stroke:fig-thin-stroke)
      for j in range(2) {
        line(p(i, n - j, z+1),p(i+1, n - j, z+1),p(i+1, n - j - 1, z+1),p(i, n - j - 1, z+1),close:true,stroke:fig-thin-stroke)
        line(p(n - j, i, z+1),p(n - j, i+1, z+1),p(n - j - 1, i+1, z+1),p(n - j - 1, i, z+1),close:true,stroke:fig-thin-stroke)
      }
    }
  }
  line(p(0,16,1),(50,136),stroke:dashy)
  line(p(0,2,8),(50,136),stroke:dashy)
  for (pos,lbl) in ((p(0,16,1),[E]),(p(0,6,6),[$f$]),(p(0,4,7),[$d'$]),(p(0,2,8),[$h$])) {
    content((pos.at(0)-3,pos.at(1)+2),text(size:fig-font-size)[#lbl])
  }
  content((50,138),text(size:fig-font-size)[$s$])
  content((50,76),text(size:fig-font-size)[$s'$])
})

// Fig. 8-16 (p.149): A=(8,-4), B=(0,8); all five edges follow
// the scanned integer combinations, in both panels.
#let fig-8-16() = fig-canvas(190, 100, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let draw-vector = (a,b,lbl,pos) => {
    line(a,b,stroke:fig-stroke,mark:(end:">"))
    content(pos,text(size:fig-font-size)[#lbl])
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
    draw-vector(p(32,36),p(40,32),[$arrow(A)$],p(40,29))
    draw-vector(p(32,36),p(32,44),[$arrow(B)$],p(35,43))
    content(p(0,78),text(size:fig-font-size)[#if fish { [(b)] } else { [(a)] }])
    if not fish {
      for (x,y,lbl) in ((44,67,[edge 1]),(61,46,[edge 2]),(37,15,[edge 3]),(6,8,[edge 4]),(10,46,[edge 5])) {
        content(p(x,y),text(size:fig-font-size)[#lbl])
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
      draw-vector(p(40,5),p(48,9),[$arrow(A)+arrow(B)$],p(42,12))
      line(p(40,5),p(48,1),p(48,9),stroke:dashy)
      content(p(44,-2),text(size:fig-font-size)[$arrow(A)$])
      content(p(51,5),text(size:fig-font-size)[$arrow(B)$])
      draw-vector(p(0,3),p(8,-1),[$arrow(A)$],p(3,6))
      draw-vector(p(62,56),p(62,64),[$arrow(B)$],p(66,60))
    }
  }
})

// ---------------------------------------------------------------------------
// Fig. 8-18 (p.152) 乙醇与二甲醚结构式（同分异构体），标签 ethyl alcohol /
// dimethyl ether；图中 C、H、O 与键均为真文字／真线条。
// ---------------------------------------------------------------------------
#let fig-8-18() = fig-canvas(100, 56, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *

  // 乙醇：H-C-C-O-H 主链，两个 C 各带上下 H
  let bond = (p, q) => line(p, q, stroke: fig-stroke)
  bond((22, 43), (34, 43)); bond((34, 43), (46, 43))
  bond((46, 43), (58, 43)); bond((58, 43), (70, 43))
  bond((34, 43), (34, 52)); bond((34, 43), (34, 34))
  bond((46, 43), (46, 52)); bond((46, 43), (46, 34))
  for (x, y, s) in ((22, 43, [H]), (34, 43, [C]), (46, 43, [C]),
                    (58, 43, [O]), (70, 43, [H]),
                    (34, 53, [H]), (34, 33, [H]),
                    (46, 53, [H]), (46, 33, [H])) {
    content((x, y), text(size: fig-font-size)[#s])
  }
  content((86, 43), text(size: fig-font-size)[ethyl alcohol])

  // 二甲醚：H-C-O-C-H 主链
  bond((22, 18), (34, 18)); bond((34, 18), (46, 18))
  bond((46, 18), (58, 18)); bond((58, 18), (70, 18))
  bond((34, 18), (34, 27)); bond((34, 18), (34, 9))
  bond((58, 18), (58, 27)); bond((58, 18), (58, 9))
  for (x, y, s) in ((22, 18, [H]), (34, 18, [C]), (46, 18, [O]),
                    (58, 18, [C]), (70, 18, [H]),
                    (34, 28, [H]), (34, 8, [H]),
                    (58, 28, [H]), (58, 8, [H])) {
    content((x, y), text(size: fig-font-size)[#s])
  }
  content((86, 18), text(size: fig-font-size)[dimethyl ether])
})

// ---------------------------------------------------------------------------
// Fig. 8-21b (p.156): explicit, continuous backbone in the scanned projection.
#let fig-8-21b() = fig-canvas(120, 320, {
  import "@preview/cetz:0.4.2" as cetz
  import cetz.draw: *
  let nodes = (
    (140,70,"N"),(118,130,"C"),(225,230,"C"),(325,184,"N"),
    (420,255,"C"),(405,340,"C"),(366,312,"N"),(344,397,"C"),
    (267,480,"C"),(170,447,"N"),(95,528,"C"),(154,615,"C"),
    (215,560,"N"),(276,650,"C"),(345,730,"C"),(420,675,"N"),
    (480,756,"C"),(407,846,"C"),(330,810,"N"),(265,893,"C"),
    (221,986,"C"),(170,947,"N"),(148,1039,"C"),(230,1110,"C"),
    (333,1050,"N"),(433,1130,"C"),(440,1220,"C"),(454,1175,"N"),
    (485,1265,"C"),(396,1349,"C"),(289,1318,"N"),(210,1404,"C"),
  )
  let p = (x,y) => (x/5,315-y/5)
  let bond = (a,b) => line(p(a.at(0),a.at(1)),p(b.at(0),b.at(1)),stroke:fig-stroke)
  for i in range(nodes.len()-1) { bond(nodes.at(i),nodes.at(i+1)) }
  let branches = (
    (1,135,217,"O"),(2,215,335,"O"),(4,485,225,"R"),(5,417,447,"O"),
    (7,317,350,"R"),(8,292,585,"O"),(10,35,505,"R"),(11,157,727,"O"),
    (13,324,610,"R"),(14,340,845,"O"),(16,540,697,"R"),(17,441,952,"O"),
    (19,192,872,"R"),(20,242,1090,"O"),(22,103,999,"R"),(23,224,1216,"O"),
    (25,485,1110,"R"),(26,456,1328,"O"),(28,499,1215,"R"),(29,425,1455,"O"),
    (31,125,1384,"R"),
    (1,70,197,""),(3,337,85,"O"),(4,437,294,""),(6,356,234,""),
    (7,394,418,""),(9,157,370,""),(10,70,575,""),(12,211,486,""),
    (13,232,680,""),(15,418,596,""),(16,513,775,""),(18,318,738,""),
    (19,294,929,""),(21,167,874,""),(22,91,1070,""),(24,335,975,""),
    (25,420,1160,""),(27,449,1097,""),(28,553,1273,""),(30,277,1245,""),
    (31,197,1446,""),
  )
  for (i,x,y,lbl) in branches { bond(nodes.at(i),(x,y)) }
  for (a,b) in (((135,217),(157,370)),((215,335),(211,486)),((417,447),(418,596)),
    ((292,585),(318,738)),((157,727),(167,874)),((340,845),(335,975)),
    ((441,952),(449,1097)),((242,1090),(277,1245))) {
    line(p(..a),p(..b),stroke:dashy)
  }
  let atom = (x,y,lbl) => {
    let r = if lbl == "" { 1.4 } else { 2.8 }
    circle(p(x,y),radius:r,stroke:fig-stroke,fill:white)
    if lbl != "" { content(p(x,y),text(size:6pt)[#lbl]) }
  }
  for (x,y,lbl) in nodes { atom(x,y,lbl) }
  for (i,x,y,lbl) in branches { atom(x,y,lbl) }
})

// p.153, unnumbered: all 18 carbon atoms, 36 hydrogens, and both oxygens.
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
