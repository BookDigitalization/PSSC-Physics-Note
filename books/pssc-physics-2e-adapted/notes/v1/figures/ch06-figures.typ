// 第 6 章插图：CeTZ 矢量重绘。坐标取自原书页面图（150 dpi 像素坐标，y 向下），
// 作图时统一换算：1 像素 = U。照片类插图（6-18、6-33、6-34）见 fig-6-*.png。
#import "@preview/cetz:0.4.2": canvas, draw

#let U = 0.018cm
#let ink = rgb("#222222")
#let faint = luma(165)
#let fs = 8.5pt

// 矢量记号：粗体字母上加箭头
#let vect(x) = math.bold(math.arrow(x))

#let P(p) = (p.at(0), -p.at(1))
#let arr(a, b, w: 1.4pt, col: ink, dash: none, sc: 1.5) = draw.line(P(a), P(b),
  stroke: (paint: col, thickness: w, dash: dash), mark: (end: "stealth", fill: col, scale: sc))
#let seg(a, b, w: 0.8pt, col: ink, dash: none) = draw.line(P(a), P(b),
  stroke: (paint: col, thickness: w, dash: dash))
#let lab(p, body, anchor: "center", size: fs, angle: 0deg) = draw.content(P(p),
  text(size: size, body), anchor: anchor, angle: angle)
#let dot(p, r: 4) = draw.circle(P(p), radius: r, fill: ink, stroke: none)
#let poly(pts, w: 0.8pt, col: ink, dash: none) = draw.line(..pts.map(P),
  stroke: (paint: col, thickness: w, dash: dash))
#let curve(pts, w: 0.8pt, col: ink, dash: none) = draw.catmull(..pts.map(P),
  tension: 0.5, stroke: (paint: col, thickness: w, dash: dash))
// 直角标记
#let rmark(p, dx, dy, s: 9) = poly((
  (p.at(0) + dx * s, p.at(1)),
  (p.at(0) + dx * s, p.at(1) + dy * s),
  (p.at(0), p.at(1) + dy * s)), w: 0.6pt)
// 比例尺：左端 x0、右端 x1，纵向位置 y，刻度列表 (位置)
#let scalebar(x0, x1, y, ticks, h: 12) = {
  seg((x0, y), (x1, y), w: 0.9pt)
  for t in ticks { seg((t, y), (t, y + h), w: 0.9pt) }
}
#let cv(body, len: U) = canvas(length: len, body)

// ---------------------------------------------------------------- 图 6-1
#let _plane(ox, oy, pts, vectors: false) = {
  let u = 40
  seg((ox, oy - 165), (ox, oy + 165), col: faint, w: 1pt)
  seg((ox - 200, oy), (ox + 215, oy), col: faint, w: 1pt)
  for k in range(-5, 6) {
    if k != 0 {
      seg((ox + u * k, oy - 6), (ox + u * k, oy + 6), col: faint, w: 1pt)
      lab((ox + u * k + 4, oy + 18), if k > 0 { [+#k] } else { [#sym.minus#(-k)] })
    }
  }
  lab((ox - 8, oy + 18), [0])
  for k in range(-4, 5) {
    if k != 0 {
      seg((ox - 6, oy - u * k), (ox + 6, oy - u * k), col: faint, w: 1pt)
      lab((ox + 33, oy - u * k), if k > 0 { [+#k] } else { [#sym.minus#(-k)] })
    }
  }
  lab((ox + 6, oy - 175), [_y_])
  lab((ox + 232, oy - 6), [_x_])
  for (x, y, txt, dx, dy) in pts {
    let p = (ox + u * x, oy - u * y)
    if vectors { arr((ox, oy), p, w: 1.6pt) } else { dot(p) }
    lab((p.at(0) + dx, p.at(1) + dy), txt)
  }
}
#let fig-6-1a() = cv({
  _plane(426, 360, (
    (-1, 3, [(#sym.minus 1, +3)], -42, -22),
    (4, 2, [(+4, +2)], 10, -20),
    (-2, -2, [(#sym.minus 2, #sym.minus 2)], -27, 24),
    (3, -3, [(+3, #sym.minus 3)], 30, 22),
  ))
})
#let fig-6-1b() = cv({
  _plane(1003, 360, (
    (-1, 3, [(#sym.minus 1, +3)], -45, -22),
    (4, 2, [(+4, +2)], 5, -22),
    (-2, -2, [(#sym.minus 2, #sym.minus 2)], -20, 22),
    (3, -3, [(+3, #sym.minus 3)], 30, 22),
  ), vectors: true)
})

// ---------------------------------------------------------------- 图 6-2
#let _frame(o, xr, yt, xl, yl) = {
  // 白线坐标轴（原图为灰底白线），这里用浅灰线
  seg((o.at(0) - 3, o.at(1) + 10), (o.at(0) - 3, yt), col: faint, w: 1pt)
  seg((xl, o.at(1) - 3), (xr, o.at(1) - 3), col: faint, w: 1pt)
  lab((o.at(0) - 14, yt - 2), [_y_])
  lab((xr + 3, o.at(1) - 5), [_x_])
  lab((o.at(0) + 10, o.at(1) + 14), [0])
}
#let fig-6-2() = cv({
  let o = (960, 988)
  _frame(o, 1160, 718, 790, 0)
  seg(o, (1027, 813), col: faint, w: 1pt)
  seg(o, (1143, 762), col: faint, w: 1pt)
  arr((1027, 813), (1143, 762), w: 2.2pt)
  lab((1090, 768), [$Delta vect(d)$], anchor: "south")
  lab((984, 857), [$vect(d)_1$])
  lab((1083, 872), [$vect(d)_2$])
})

// ---------------------------------------------------------------- 图 6-3
#let fig-6-3a() = cv({
  let o = (392, 845)
  _frame(o, 592, 520, 190, 0)
  let (A, B, C) = ((452, 685), (452, 557), (568, 557))
  seg(o, A, col: faint, w: 1pt)
  seg(o, C, col: faint, w: 1pt)
  arr(A, B, w: 2.2pt)
  arr(B, C, w: 2.2pt)
  lab((435, 669), [A]); lab((435, 555), [B]); lab((588, 557), [C])
  lab((510, 532), [$vect(s)$])
  lab((420, 613), [1]); seg((432, 616), (442, 616), w: 1.2pt)
  lab((405, 725), [$vect(d)_1$]); lab((490, 727), [$vect(d)_2$])
  lab((215, 918), [(a)])
})
#let fig-6-3b() = cv({
  let o = (392, 1330)
  _frame(o, 592, 1005, 190, 0)
  let (A, B, C) = ((452, 1148), (452, 1030), (570, 1030))
  seg(o, A, col: faint, w: 1pt)
  seg(o, C, col: faint, w: 1pt)
  arr(A, B, w: 0.8pt, dash: "dashed", sc: 1.0)
  arr(B, C, w: 0.8pt, dash: "dashed", sc: 1.0)
  arr(A, C, w: 2.2pt)
  lab((437, 1145), [A]); lab((437, 1027), [B]); lab((590, 1032), [C])
  lab((518, 1005), [$vect(s)$]); lab((497, 1076), [$vect(t)$])
  lab((420, 1085), [1]); seg((432, 1088), (442, 1088), w: 1.2pt)
  lab((405, 1192), [$vect(d)_1$]); lab((492, 1192), [$vect(d)_2$])
  lab((215, 1385), [(b)])
})

// ---------------------------------------------------------------- 图 6-4
#let fig-6-4() = cv({
  let o = (960, 1350)
  _frame(o, 1162, 1010, 800, 0)
  let (A, B, C) = ((1026, 1180), (1012, 1004), (1148, 1088))
  seg(o, A, col: faint, w: 1pt)
  seg(o, C, col: faint, w: 1pt)
  arr(A, B, w: 2.2pt)
  arr(B, C, w: 2.2pt)
  arr(A, C, w: 2.2pt)
  lab((1012, 1181), [A]); lab((990, 1004), [B]); lab((1166, 1085), [C])
  lab((997, 1105), [$vect(p)$]); lab((1097, 1030), [$vect(q)$]); lab((1085, 1102), [$vect(t)$])
  lab((985, 1222), [$vect(d)_1$]); lab((1070, 1222), [$vect(d)_2$])
})

// ---------------------------------------------------------------- 图 6-5
#let fig-6-5() = cv({
  let o = (398, 477)
  _frame(o, 592, 165, 245, 0)
  let (A, B) = ((462, 308), (581, 198))
  seg(o, A, col: faint, w: 1pt)
  seg(o, B, col: faint, w: 1pt)
  curve(((462, 308), (451, 285), (455, 252), (464, 222), (482, 198), (505, 184), (535, 177), (565, 173), (583, 182), (581, 198)), w: 1pt)
  arr(A, B, w: 2.2pt)
  lab((518, 236), [$vect(t)$])
  lab((417, 358), [$vect(d)_1$]); lab((487, 358), [$vect(d)_2$])
})

// ---------------------------------------------------------------- 图 6-6
#let fig-6-6() = cv({
  let o = (858, 458)
  let o2 = (1136, 350)
  _frame(o, 1116, 175, 790, 0)
  seg((o2.at(0) + 3, 170), (o2.at(0) + 3, 470), col: faint, w: 1pt)
  seg((o2.at(0) - 345, o2.at(1) + 3), (o2.at(0) + 50, o2.at(1) + 3), col: faint, w: 1pt)
  lab((1148, 185), [_y_′]); lab((1186, 346), [_x_′]); lab((1150, 368), [_O_′])
  let (A, B) = ((948, 232), (1103, 176))
  seg(o, A, col: faint, w: 1pt); seg(o, B, col: faint, w: 1pt)
  seg(o2, A, col: faint, w: 1.2pt, dash: "dashed"); seg(o2, B, col: faint, w: 1.2pt, dash: "dashed")
  arr(A, B, w: 2.2pt)
  lab((1010, 195), [$vect(a)$])
  lab((900, 293), [$vect(d)_1$]); lab((968, 297), [$vect(d)_2$])
  lab((1045, 312), [$vect(d)'_1$]); lab((1103, 262), [$vect(d)'_2$])
})

// ---------------------------------------------------------------- 图 6-7
#let fig-6-7() = cv({
  lab((827, 770), [(a)]); lab((835, 910), [(b)])
  arr((1168, 757), (795, 837)); lab((912, 792), [$vect(A)$])
  arr((1100, 800), (1160, 862)); lab((1153, 823), [$vect(B)$])
  arr((1158, 876), (802, 957)); lab((968, 902), [$vect(A)$])
  arr((802, 957), (870, 1015)); lab((805, 995), [$vect(B)$])
  arr((1158, 876), (870, 1015)); lab((1018, 987), [$vect(A) + vect(B)$])
})

// ---------------------------------------------------------------- 图 6-8
#let fig-6-8() = cv({
  arr((1085, 273), (1005, 167)); lab((1067, 205), [$vect(b)$])
  arr((820, 358), (1010, 272)); lab((913, 322), [$vect(a)$])
  arr((1022, 400), (1100, 512)); lab((1093, 437), [$-vect(b)$])
  arr((840, 573), (1040, 510)); lab((928, 570), [$vect(a)$])
  arr((860, 738), (1057, 668), w: 0.9pt, dash: "dashed"); lab((937, 684), [$vect(a)$])
  arr((1057, 668), (1128, 785)); lab((1113, 705), [$-vect(b)$])
  arr((860, 738), (1128, 785), w: 2.2pt); lab((965, 806), [$vect(a) - vect(b)$])
})

// ---------------------------------------------------------------- 图 6-9
#let fig-6-9() = cv({
  arr((1100, 1088), (1025, 980)); lab((1085, 1022), [$vect(b)$])
  arr((835, 1148), (1015, 1090)); lab((930, 1146), [$vect(a)$])
  arr((905, 1388), (838, 1292)); lab((856, 1364), [$vect(b)$])
  arr((905, 1390), (1098, 1338), w: 0.9pt, dash: "dashed"); lab((1003, 1398), [$vect(a)$])
  arr((838, 1292), (1098, 1338), w: 2.2pt); lab((965, 1296), [$vect(a) - vect(b)$])
})

// ---------------------------------------------------------------- 图 6-10
#let fig-6-10a() = cv({
  arr((360, 972), (522, 930)); lab((433, 930), [$vect(A)$])
  arr((280, 1075), (598, 992)); lab((515, 1042), [$2 vect(A)$])
  seg((437, 1022), (443, 1040), w: 1pt)
})
#let fig-6-10b() = cv({
  arr((335, 1352), (538, 1305)); lab((437, 1310), [$vect(A)$])
  for p in ((330, 1390), (385, 1380), (432, 1367), (488, 1355), (540, 1342)) { dot(p, r: 3) }
  arr((432, 1367), (488, 1355), w: 1.2pt)
  lab((466, 1400), [$1\/4 space vect(A)$])
})

// ---------------------------------------------------------------- 图 6-11
#let fig-6-11() = cv({
  // (a)
  let (A, B, C) = ((781, 520), (781, 177), (848, 177))
  arr(A, B, w: 1.8pt); arr(B, C, w: 1.8pt); arr(A, C, w: 1.8pt)
  lab((766, 497), [_A_]); lab((766, 155), [_B_]); lab((850, 155), [_C_])
  lab((835, 276), [(250 km/hr)(Δ#emph[t])], anchor: "west")
  draw.bezier(P((822, 266)), P((750, 262)), P((800, 262)), P((760, 235)), mark: (end: "stealth", fill: ink, scale: 1.0), stroke: 0.8pt)
  lab((845, 224), [(50 km/hr)(Δ#emph[t])], anchor: "west")
  draw.bezier(P((880, 218)), P((830, 190)), P((865, 205)), P((840, 195)), mark: (end: "stealth", fill: ink, scale: 1.0), stroke: 0.8pt)
  lab((845, 541), [(a)])
  // (b)
  arr((1064, 442), (1068, 290), w: 1.8pt)
  arr((1068, 290), (1100, 288), w: 1.8pt)
  arr((1064, 442), (1100, 288), w: 1.8pt)
  lab((1164, 252), [$vect(v)_w = 50$ km/hr], anchor: "center")
  lab((1164, 280), [east])
  lab((985, 378), [$vect(v)_a = 250$ km/hr], anchor: "center")
  lab((985, 402), [north])
  lab((1120, 392), [$vect(v)_g$])
  scalebar(983, 1097, 497, (983, 1040, 1097))
  lab((983, 472), [0]); lab((1040, 472), [100]); lab((1097, 472), [200]); lab((1150, 472), [km/hr])
  lab((1172, 541), [(b)])
})

// ---------------------------------------------------------------- 图 6-12 / 6-13
#let fig-6-12() = cv({
  // (a) 河
  lab((803, 160), [(a)])
  for y in (190, 200) { seg((805, y), (1175, y), w: 2.5pt, col: faint, dash: "dotted") }
  for y in (386, 396) { seg((805, y), (1180, y), w: 2.5pt, col: faint, dash: "dotted") }
  for y in (225, 260, 330, 360) { seg((830, y), (1150, y), w: 0.5pt, col: luma(210)) }
  lab((915, 291), [Current])
  arr((886, 306), (975, 306), w: 1.4pt)
  // (b)
  lab((803, 480), [(b)])
  arr((960, 805), (960, 500), w: 1.8pt)
  arr((960, 497), (1114, 497), w: 1.8pt)
  arr((960, 805), (1114, 500), w: 1.8pt)
  lab((1020, 475), [$vect(v)_c$ #h(0.4em) $1/2$ mi/hr])
  lab((912, 583), [$vect(v)_w$]); lab((912, 622), [1 mi/hr])
  lab((1080, 620), [$vect(v)_b$])
})
#let fig-6-13() = cv({
  arr((1048, 1350), (900, 1090), w: 1.8pt)
  arr((900, 1090), (1048, 1090), w: 1.8pt)
  arr((1048, 1350), (1048, 1092), w: 1.8pt)
  seg((1048, 1350), (1048, 1392), w: 1.8pt)
  lab((972, 1068), [$vect(v)_c$ #h(0.4em) $1/2$ mi/hr])
  lab((920, 1205), [$vect(v)_w$]); lab((918, 1230), [1 mi/hr])
  lab((1088, 1203), [$vect(v)_b$]); lab((1103, 1230), [.86 mi/hr])
})

// ---------------------------------------------------------------- 图 6-14
#let fig-6-14() = cv({
  seg((275, 205), (275, 428), col: ink, w: 1pt)
  seg((245, 425), (610, 425), col: ink, w: 1pt)
  lab((270, 203), [_y_]); lab((628, 422), [_x_]); lab((258, 440), [_O_])
  rmark((275, 425), 1, -1, s: 9)
  seg((280, 295), (592, 295), w: 0.6pt, dash: "dashed", col: faint)
  seg((557, 240), (557, 425), w: 0.6pt, dash: "dashed", col: faint)
  rmark((557, 425), -1, -1, s: 9)
  arr((398, 396), (556, 302), w: 2pt)
  arr((398, 396), (398, 298), w: 1.4pt)
  arr((398, 396), (556, 396), w: 1.4pt)
  lab((460, 342), [$vect(A)$], angle: 31deg)
  lab((392, 246), [Component of $vect(A)$ \ in the _y_ direction])
  draw.bezier(P((352, 268)), P((390, 312)), P((355, 285)), P((378, 305)), mark: (end: "stealth", fill: ink, scale: 0.9), stroke: 0.7pt)
  lab((443, 470), [Component of $vect(A)$ \ in the _x_ direction])
  arr((440, 452), (440, 400), w: 0.7pt, sc: 0.9)
})

// ---------------------------------------------------------------- 图 6-15
#let fig-6-15() = cv({
  // (a)
  lab((236, 785), [(a)])
  seg((268, 850), (596, 850), w: 1pt)
  lab((258, 866), [_E_]); lab((597, 866), [_F_])
  seg((352, 745), (352, 850), w: 0.5pt, dash: "dashed", col: faint)
  seg((466, 735), (466, 850), w: 0.5pt, dash: "dashed", col: faint)
  arr((352, 815), (466, 737), w: 1.4pt); lab((393, 771), [$vect(A)$])
  arr((352, 850), (466, 850), w: 2.4pt); lab((410, 833), [$vect(B)$])
  // (b)
  lab((236, 990), [(b)])
  seg((248, 1077), (606, 970), w: 1pt)
  lab((240, 1083), [_P_]); lab((613, 968), [_Q_])
  arr((362, 1043), (478, 958), w: 1.4pt); lab((397, 997), [$vect(A)$])
  arr((362, 1043), (488, 1007), w: 2.4pt); lab((438, 1034), [$vect(C)$])
  seg((478, 958), (488, 1007), w: 0.5pt, dash: "dashed", col: faint)
  // (c)
  lab((236, 1215), [(c)])
  seg((354, 1140), (462, 1322), w: 1pt)
  lab((336, 1136), [_M_]); lab((463, 1330), [_N_])
  arr((418, 1235), (530, 1150), w: 1.4pt); lab((452, 1173), [$vect(A)$])
  rmark((417, 1236), 1, -1, s: 9)
})

// ---------------------------------------------------------------- 图 6-16
#let fig-6-16() = cv({
  seg((247, 398), (545, 398), w: 1pt)
  arr((312, 398), (417, 187), w: 1.6pt)
  arr((417, 398), (417, 187), w: 1.6pt)
  arr((312, 398), (417, 398), w: 1.6pt)
  rmark((417, 398), 1, -1, s: 9)
  lab((343, 300), [velocity], angle: 63deg)
  lab((498, 237), [north component \ 20 mi/hr north])
  lab((392, 441), [east component \ 10 mi/hr east])
})

// ---------------------------------------------------------------- 图 6-17
#let fig-6-17() = cv({
  let O = (280, 1050)
  poly(((283, 1050), (470, 905), (655, 1013), (578, 1033), (283, 1050)), col: faint, w: 0.8pt)
  seg(O, (490, 945), w: 0.9pt, dash: "dashed")
  arr(O, (487, 657), w: 1.6pt)
  arr(O, (575, 1024), w: 2.4pt)
  arr((575, 1024), (490, 947), w: 2.4pt)
  arr((490, 947), (487, 660), w: 1.6pt)
  rmark((575, 1024), -1, -1, s: 14)
  rmark((490, 947), -1, 1, s: 14)
  lab((365, 862), [$vect(R)$]); lab((503, 800), [$vect(R)_v$])
  lab((545, 988), [$vect(R)_n$]); lab((437, 1070), [$vect(R)_e$]); lab((278, 1082), [_O_])
})

// ---------------------------------------------------------------- 图 6-19
#let fig-6-19() = cv({
  let tips = range(8).map(k => 1105 + 14.7 * k)
  for k in range(8) {
    arr((782 + 59 * k, 1033), (782 + 59 * k, tips.at(k)), w: 1.4pt)
  }
  curve(tips.enumerate().map(((k, y)) => (782 + 59 * k, y)), w: 0.8pt, col: faint, dash: "dashed")
  lab((790, 1016), [$vect(v)$]); lab((862, 1016), [$vect(v) + Delta vect(v)$])
  arr((800, 1050), (788, 1070), w: 0.6pt, sc: 0.8)
  arr((862, 1040), (845, 1075), w: 0.6pt, sc: 0.8)
  lab((888, 1167), [$Delta vect(v)$])
  arr((905, 1156), (958, 1143), w: 0.8pt, sc: 0.9)
  lab((980, 1255), [velocity scale]); lab((980, 1275), [cm/sec])
  scalebar(878, 1083, 1330, (878, 919, 960, 1001, 1042, 1083), h: 12)
  lab((878, 1308), [0]); lab((920, 1308), [100]); lab((1001, 1308), [300]); lab((1083, 1308), [500])
})

// ---------------------------------------------------------------- 图 6-20
#let fig-6-20() = cv({
  curve(((788, 316), (880, 333), (975, 352), (1060, 380), (1150, 430), (1235, 495)), col: faint, w: 1pt)
  arr((977, 352), (1175, 352), w: 1.6pt)
  arr((977, 352), (1172, 413), w: 1.6pt)
  lab((1074, 310), [horizontal \ component \ 2 m/sec])
  lab((893, 277), [path])
  arr((893, 290), (893, 335), w: 0.8pt, sc: 0.9)
  lab((1018, 440), [instantaneous velocity])
  arr((1110, 432), (1132, 405), w: 0.7pt, sc: 0.8)
})

// ---------------------------------------------------------------- 图 6-21
#let fig-6-21() = cv({
  let s = 585   // 像素/米（位置）
  let sv = 59.2 // 像素/(m/sec)（速度）
  let o = (405, 775)
  let pos(t) = (o.at(0) + s * 2.0 * t, o.at(1) + s * 4.9 * t * t)
  curve(range(0, 10).map(i => pos(0.05 * i)), col: faint, w: 1pt)
  for n in range(5) {
    let t = 0.1 * n
    let p = pos(t)
    arr(p, (p.at(0) + 2.0 * sv, p.at(1) + 9.8 * t * sv), w: 1.6pt)
  }
  // 速度比例尺
  lab((912, 797), [Velocity scale]); lab((912, 877), [m/sec])
  scalebar(735, 1090, 855, range(7).map(i => 735 + 59.2 * i), h: 12)
  for (i, t) in ((0, [0]), (2, [2]), (4, [4]), (6, [6])) { lab((735 + 59.2 * i, 833), t) }
  // 距离比例尺
  lab((535, 1296), [Distance scale]); lab((535, 1368), [meters])
  scalebar(358, 710, 1340, range(7).map(i => 358 + 58.5 * i), h: 12)
  for (i, t) in ((0, [0.0]), (2, [0.2]), (4, [0.4]), (6, [0.6])) { lab((358 + 58.5 * i, 1322), t) }
})

// ---------------------------------------------------------------- 图 6-22
#let fig-6-22() = cv({
  for n in range(5) {
    arr((845, 175), (970, 175 + 58 * n), w: 1.5pt)
    lab((1050, 180 + 58 * n), [0.#(n)0 sec])
  }
  lab((967, 447), [Velocity Scale])
  scalebar(880, 1065, 497, (880, 941, 1003, 1065), h: 12)
  for (i, t) in ((0, [0]), (1, [1]), (2, [2]), (3, [3])) { lab((880 + 61.7 * i, 472), t) }
  lab((967, 521), [m/sec])
})

// ---------------------------------------------------------------- 图 6-23
// 单个曲线图。xs：横轴 0…xmax（秒）；ys：纵轴上限；yticks：纵轴刻度列表
#let _graph(title, ylab, ymax, yticks, xmax: 1.75, body, ytxt: auto) = {
  let w = 6.0   // cm
  let h = 3.7
  let X(t) = t / xmax * w
  let Y(v) = v / ymax * h
  canvas(length: 1cm, {
    import draw: *
    // 轴
    line((0, 0), (w, 0), stroke: 0.6pt)
    line((0, 0), (0, h), stroke: 0.6pt)
    for (t, tl) in ((0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5")) {
      line((X(t), 0), (X(t), -0.1), stroke: 0.6pt)
      content((X(t), -0.35), text(size: 7pt)[#tl])
    }
    content((X(0), -0.35), text(size: 7pt)[0])
    content((w / 2, -0.85), text(size: 7pt)[_t_ (sec)])
    for v in yticks {
      line((0, Y(v)), (-0.1, Y(v)), stroke: 0.6pt)
      content((-0.4, Y(v)), text(size: 7pt)[#v])
    }
    content((-1.0, h / 2), text(size: 7pt)[#ylab], angle: 90deg)
    content((w / 2, h + 0.35), text(size: 8pt, weight: "bold")[#title])
    body(X, Y)
  })
}
#let _flat(v, txt, ty) = (X, Y) => {
  draw.line((X(0), Y(v)), (X(1.75), Y(v)), stroke: 1.6pt)
  draw.content((X(0.95), Y(ty)), text(size: 7.5pt)[#txt])
}
#let _slope(slope, tmax, txt, tt) = (X, Y) => {
  draw.line((X(0), Y(0)), (X(tmax), Y(slope * tmax)), stroke: 1.6pt)
  draw.content((X(tt), Y(slope * tt) + 0.55), text(size: 7pt)[#txt], angle: 0deg)
}
#let fig-6-23() = {
  let ha = _graph("Horizontal Components", [_a_#sub[h] (m/sec#super[2])], 11, (0, 5, 10), _flat(0, [_a_#sub[h] = 0 m/sec#super[2]], 2.3))
  let va = _graph("Vertical Components", [_a_#sub[v] (m/sec#super[2])], 11, (0, 5, 10), _flat(9.8, [_a_#sub[v] = +9.8 m/sec#super[2]], 10.6))
  let vh = _graph("", [_v_#sub[h] (m/sec)], 11, (0, 5, 10), _flat(2.0, [_v_#sub[h] = +2.00 m/sec], 3.4))
  let vv = _graph("", [_v_#sub[v] (m/sec)], 11, (0, 5, 10), (X, Y) => {
    draw.line((X(0), Y(0)), (X(1.2), Y(9.8 * 1.2)), stroke: 1.6pt)
    draw.content((X(0.62), Y(9.8 * 0.62) + 0.9), text(size: 7pt)[_v_#sub[v] = (+9.8 m/sec#super[2])_t_], angle: 47deg)
  })
  let xx = _graph("", [_x_ (m)], 5.5, (0, 1, 2, 3, 4, 5), (X, Y) => {
    draw.line((X(0), Y(0)), (X(1.7), Y(3.4)), stroke: 1.6pt)
    draw.content((X(0.95), Y(1.9) + 0.65), text(size: 7pt)[_x_ = (+2.00 m/sec)_t_], angle: 27deg)
  })
  let yy = _graph("", [_y_ (m)], 5.5, (0, 1, 2, 3, 4, 5), (X, Y) => {
    draw.line(..range(0, 22).map(i => { let t = 1.05 * i / 21; (X(t), Y(4.9 * t * t)) }), stroke: 1.6pt)
    draw.content((X(0.78), Y(2.3)), text(size: 7pt)[_y_ = +½(9.8 m/sec#super[2])_t_#super[2]], angle: 66deg)
  })
  grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 22pt, align: center + horizon,
    ha, va, vh, vv, xx, yy)
}

// ---------------------------------------------------------------- 图 6-24
#let fig-6-24() = cv({
  lab((797, 232), [(a)]); lab((797, 428), [(b)])
  curve(((808, 176), (890, 192), (975, 218), (1060, 285), (1130, 360), (1200, 480)), col: faint, w: 1pt)
  dot((897, 192), r: 5); dot((975, 218), r: 5)
  lab((892, 216), [_t_#sub[1]]); lab((970, 244), [_t_#sub[2]])
  arr((897, 192), (1085, 243), w: 1.5pt); lab((1022, 203), [$vect(v)_1$])
  arr((975, 218), (1195, 333), w: 1.5pt); lab((1143, 288), [$vect(v)_2$])
  lab((925, 285), [velocity]); lab((925, 350), [m/sec])
  scalebar(805, 1025, 330, (805, 860, 915, 970, 1025), h: 12)
  for (x, t) in ((805, [0]), (860, [5]), (915, [10]), (970, [15]), (1025, [20])) { lab((x, 313), t) }
  // (b)
  arr((910, 452), (1088, 518), w: 1.5pt); lab((1006, 457), [$vect(v)_1$])
  arr((910, 452), (1135, 555), w: 1.5pt); lab((988, 506), [$vect(v)_2$])
  arr((1088, 518), (1135, 555), w: 2.2pt); lab((1175, 515), [$Delta vect(v) = vect(a) Delta t$])
  lab((895, 606), [$vect(a) = frac(Delta vect(v), Delta t)$])
  arr((950, 598), (985, 640), w: 1.8pt)
  lab((905, 665), [acceleration])
  scalebar(805, 985, 690, (805, 895, 985), h: 12)
  lab((805, 705), [0]); lab((895, 705), [2.5]); lab((985, 705), [5.0]); lab((885, 745), [m/sec#super[2]])
})

// ---------------------------------------------------------------- 图 6-25
#let fig-6-25() = cv({
  arr((335, 145), (400, 205), w: 1.5pt)
  arr((377, 188), (440, 268), w: 1.5pt)
  arr((415, 252), (467, 362), w: 1.5pt)
  arr((452, 355), (481, 527), w: 1.5pt)
  arr((445, 492), (385, 757), w: 1.5pt)
  lab((383, 160), [$vect(v)_0$]); lab((431, 236), [$vect(v)_1$]); lab((464, 323), [$vect(v)_2$])
  lab((489, 478), [$vect(v)_3$]); lab((430, 660), [$vect(v)_4$])
})

// ---------------------------------------------------------------- 图 6-26
#let _tips26 = ((545, 1032), (545, 1065), (532, 1103), (511, 1146), (415, 1245))
#let fig-6-26() = cv({
  // (a) 起点 (262,975)
  let oa = (262, 975)
  for (k, t) in _tips26.enumerate() {
    arr(oa, (t.at(0) - 208, t.at(1)), w: 1.5pt)
  }
  lab((335, 1012), [$vect(v)_0$]); lab((345, 1054), [$vect(v)_1$]); lab((337, 1095), [$vect(v)_2$])
  lab((313, 1142), [$vect(v)_3$]); lab((228, 1240), [$vect(v)_4$])
  lab((258, 1298), [(a)]); lab((510, 1293), [(b)])
  // (b) 速度变化链，虚线（原图为白色虚线）自 (470,975) 到各端点
  for t in _tips26 { seg((470, 975), t, w: 0.7pt, dash: "dashed", col: faint) }
  for k in range(4) { arr(_tips26.at(k), _tips26.at(k + 1), w: 1.6pt) }
  lab((553, 1036), [$Delta vect(v) = vect(v)_1 - vect(v)_0$], anchor: "west")
  lab((553, 1076), [$Delta vect(v) = vect(v)_2 - vect(v)_1$], anchor: "west")
})

// ---------------------------------------------------------------- 图 6-27
#let _tips27 = ((943, 297), (938, 304), (933, 311), (929, 319), (922, 337), (913, 352), (906, 370), (891, 387), (874, 407), (856, 425), (833, 447))
#let fig-6-27() = cv({
  let o = (889, 192)
  for t in _tips27 { arr(o, t, w: 1.3pt, sc: 1.1) }
  lab((962, 290), [$vect(v)_2$]); lab((846, 466), [$vect(v)_4$])
  lab((853, 540), [(a)]); lab((1150, 540), [(b)])
  for t in _tips27 { seg((o.at(0) + 216, 192), (t.at(0) + 216, t.at(1)), w: 0.6pt, dash: "dashed", col: faint) }
  for k in range(_tips27.len() - 1) {
    arr((_tips27.at(k).at(0) + 216, _tips27.at(k).at(1)), (_tips27.at(k + 1).at(0) + 216, _tips27.at(k + 1).at(1)), w: 1.4pt, sc: 1.0)
  }
})

// ---------------------------------------------------------------- 图 6-28
#let fig-6-28() = cv({
  let o = (424, 178)
  let tips = ((503, 718), (484, 748), (459, 777), (437, 801), (402, 833), (360, 856))
  for t in tips { arr(o, t, w: 1.5pt) }
  for k in range(5) { arr(tips.at(k), tips.at(k + 1), w: 1.5pt) }
})

// ---------------------------------------------------------------- 图 6-29
#let fig-6-29() = cv({
  // (a) 圆周与速度矢量
  let c = (979, 676)
  let R = 176
  curve(range(0, 37).map(i => (c.at(0) + R * calc.cos(i * 10deg - 90deg), c.at(1) - R * calc.sin(i * 10deg - 90deg))), col: faint, w: 1pt)
  lab((816, 470), [(a)])
  for k in range(5) {
    let th = k * 36deg
    let tail = (c.at(0) + R * calc.sin(th), c.at(1) + R * calc.cos(th))
    arr(tail, (tail.at(0) + 120 * calc.cos(th), tail.at(1) - 120 * calc.sin(th)), w: 1.6pt)
  }
  lab((1040, 872), [$vect(v)_1$]); lab((1150, 800), [$vect(v)_2$]); lab((1182, 681), [$vect(v)_3$])
  lab((1140, 548), [$vect(v)_4$]); lab((1034, 483), [$vect(v)_5$])
  // (b) 共同起点
  lab((796, 978), [(b)])
  let o = (955, 1080)
  let tips = range(5).map(k => (o.at(0) + 120 * calc.cos(k * 36deg), o.at(1) - 120 * calc.sin(k * 36deg)))
  for t in tips { arr(o, t, w: 1.5pt) }
  for k in range(4) { arr(tips.at(k), tips.at(k + 1), w: 1.5pt) }
  lab((1027, 1103), [$vect(v)_1$]); lab((1025, 1060), [$vect(v)_2$]); lab((996, 1016), [$vect(v)_3$])
  lab((942, 998), [$vect(v)_4$]); lab((897, 1025), [$vect(v)_5$])
  lab((1040, 968), [$Delta vect(v) = vect(v)_3 - vect(v)_2$], anchor: "west")
  lab((1092, 1037), [$Delta vect(v) = vect(v)_2 - vect(v)_1$], anchor: "west")
  // (c) 更短的时间间隔
  lab((799, 1180), [(c)])
  let o3 = (897, 1298)
  let t3 = range(7).map(k => (o3.at(0) + 118 * calc.cos(k * 12deg), o3.at(1) - 118 * calc.sin(k * 12deg)))
  for t in t3 { arr(o3, t, w: 1.4pt, sc: 1.2) }
  for k in range(6) { arr(t3.at(k), t3.at(k + 1), w: 1.2pt, sc: 1.0) }
  lab((902, 1240), [$vect(v)_3$]); lab((972, 1320), [$vect(v)_1$])
  lab((1040, 1262), [$Delta vect(v) = vect(a) Delta t$], anchor: "west")
  lab((1040, 1292), [$Delta vect(v) = vect(a) Delta t$], anchor: "west")
})

// ---------------------------------------------------------------- 图 6-30
#let fig-6-30() = cv({
  curve(((278, 545), (330, 572), (385, 580), (430, 565), (470, 540)), col: faint, w: 1.2pt)
  curve(((470, 540), (520, 575), (545, 615), (549, 660)), col: faint, w: 1.2pt)
  arr((470, 540), (600, 583), w: 1.6pt); lab((538, 547), [$vect(v)_1$])
  arr((470, 540), (493, 596), w: 1.8pt); lab((452, 573), [$vect(a) Delta t$])
  lab((320, 549), [path]); lab((570, 675), [path])
})

// ---------------------------------------------------------------- 图 6-31
#let fig-6-31() = cv({
  lab((246, 1042), [(a)]); lab((246, 1262), [(b)])
  arr((330, 1017), (455, 1056), w: 1.6pt); lab((395, 1005), [$vect(v)_1$])
  arr((455, 1056), (482, 1118), w: 2.0pt); lab((508, 1108), [$vect(a) Delta t$])
  // 分量（原图为不明显的浅色线）
  seg((455, 1056), (496, 1069), col: faint, w: 0.8pt, dash: "dashed")
  seg((496, 1069), (482, 1118), col: faint, w: 0.8pt, dash: "dashed")
  lab((578, 1042), [component of $vect(a) Delta t$ \ along $vect(v)_1$])
  lab((326, 1112), [component of $vect(a) Delta t$ \ perpendicular to $vect(v)_1$])
  arr((330, 1226), (455, 1266), w: 1.6pt); lab((380, 1217), [$vect(v)_1$])
  arr((330, 1226), (482, 1320), w: 1.6pt); lab((375, 1297), [$vect(v)_2$])
  seg((455, 1266), (482, 1320), col: faint, w: 0.8pt, dash: "dashed")
})

// ---------------------------------------------------------------- 图 6-32
#let fig-6-32() = cv({
  let Pp = (1015, 472)
  curve(((822, 412), (900, 345), (1010, 255), (1100, 208), (1180, 170), (1240, 160)), col: faint, w: 1pt)
  arr(Pp, (822, 410), w: 1.6pt)
  arr(Pp, (1015, 252), w: 1.6pt)
  arr(Pp, (1140, 180), w: 1.6pt)
  // 示意飞机
  seg((1013, 262), (1013, 232), w: 2pt)
  seg((990, 250), (1038, 238), w: 2pt)
  seg((1004, 262), (1022, 258), w: 1.5pt)
  lab((913, 424), [$vect(R)_1$]); lab((1031, 320), [$vect(R)_2$]); lab((1115, 309), [$vect(R)_3$])
  lab((830, 462), [past position]); lab((1010, 177), [present \ position]); lab((1175, 220), [future \ position])
  lab((1015, 490), [_P_])
})
