// 第 30 章 — 磁场（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch30.typ
// 英文原名：The Magnetic Field
#import "/common/series-zh.typ": *
#import "/books/pssc-physics-2e/figures/ch30-figures.typ": *

= 磁场

// 本章脚注原书用 * 编号（同 ch29 的处理）。
#set footnote(numbering: "*")

// p.546
阿尔伯特·爱因斯坦（Albert Einstein）67 岁撰写生平回忆时，记起了自己四岁那年从父亲手中得到一件新玩具的喜悦。那件玩具是一根罗盘针；它激起的惊奇伴随了爱因斯坦一生。我们多数人都有过同样的惊奇，许多人小时候还为能吸铁的马蹄形磁铁着迷。本章将讨论磁力，以及我们借以最好地解释这些力的磁场概念。

== 磁针

一根可绕竖直轴自由转动的罗盘针会沿南北方向排列。我们说它沿着地球的磁场取向（这份磁场源自地球深处的核心）。我们把针尖指向北方的那一端称为北极尖。#footnote[实际上，只要我们在北极圈以南（且在南极圈以北），针的北极尖_大致_指向地理北极。在北半球，绕水平轴转动的罗盘针的北极尖还会向下指，这量出了地球磁场的“磁倾角”。]凡罗盘针受到使它取向的力的区域，我们就说那里存在_磁场_（图 30-1）。磁场的方向，就是一根能自由取向的罗盘针所取的方向。我们说磁场指向从罗盘针南极尖通向北极尖的方向。正如我们用草籽显示电场方向一样，我们用磁针来探测磁场的方向。你只要拿来另一根罗盘针，观察两者如何相互影响——每一根都拉着另一根——就能看出罗盘针自身也有磁场。每根针都产生磁场，并倾向于沿另一根针的磁场方向取向。

早在公元前 600 年，古希腊人就已熟悉磁性。米利都的泰勒斯（Thales of Miletus），常被称为希腊科学之父，知道一种能吸引普通铁的矿物（磁铁矿），并发现铁一经接触这种磁性矿物便被磁化。中国人大概在十一世纪发现磁体可用作罗盘。地球/* p.547 */本身是一块磁体这一统一观念，则是由威廉·吉尔伯特（William Gilbert）提出的；1600 年他在英格兰女王伊丽莎白一世的宫廷中任职，其时恰值莎士比亚写作《哈姆雷特》（_Hamlet_）前后。

// FIG 30-1: 照片（罗盘针置于条形磁铁上方，针沿磁感线方向取向；灰白半色调照片），印刷页 p.547 左栏上部；原书图题全文：30-1 A compass needle in a magnetic field lines up in the direction of the field.
// 图来源：扫描裁剪 p.547
#fig("30-1", image("/books/pssc-physics-2e/figures/fig30-1.png", width: 100%))[磁场中的罗盘针会沿磁场方向排列。]

磁体最引人注目的特点之一，是若把它折成两半，每一半仍是一块磁体（图 30-2）。我们不禁要问，这样一直分割下去，到什么时候“半块磁体”就不再是磁体了？答案是永远不会。我们甚至可以一直追溯到亚原子尺度，发现电子、质子和中子本身就是磁体。

== 磁体与电流的磁场

磁铁矿和磁化了的铁并不是磁场的唯一来源。让我们做一个实验，不用这类材料也产生出磁场。

如图 30-3 所示，我们通过一只开关把一根长导线接到电池两端。开关断开时，把导线平放在罗盘针上方并与针平行。然后合上开关。若导线中的电流足够强，我们会看到罗盘针突然偏转，转而指向横过导线的方向。由此我们得出结论：电流会在周围空间产生磁场。

// FIG 30-2: 线条图（(a) 一根条形磁铁 S—N 及其磁感线；(b) 磁铁折成两半各自带 S/N 极、再折成四段的示意，共四行磁铁图形），印刷页 p.547 右栏上部；原书图题全文：30-2 (a) When we break a magnet, each piece has opposite poles at its ends. (b) Any of these pieces will line up in a magnetic field.
// 图来源：CeTZ 重绘
#fig("30-2", fig-30-2())[(a) 把磁体折成两半后，每一半的两端都有相反的磁极。(b) 其中任何一段都会在磁场中取向。]

// FIG 30-3: 照片（(a) 电池经开关接一根长导线，导线平放在罗盘针上方，开关断开，针沿磁场取向；(b) 合上开关后针偏转指向横过导线的方向），印刷页 p.547 右栏下部；原书图题全文：30-3 (a) A wire is placed over a compass needle and parallel to it. The switch is open, and no current flows in the wire. (b) When current flows, the needle is deflected and points across the wire.
// 图来源：扫描裁剪 p.547（2 幅）
#fig("30-3", [
  #image("/books/pssc-physics-2e/figures/fig30-3a.png", width: 100%)
  #image("/books/pssc-physics-2e/figures/fig30-3b.png", width: 100%)
])[(a) 一根导线平放在罗盘针上方并与针平行。开关断开，导线中没有电流。(b) 有电流流过时，针发生偏转，指向横过导线的方向。]

如今这件事已是常识，所以我们很难体会十九世纪初丹麦教师奥斯特（Oersted）发现它时所引起的革命性/* p.548 */冲击。在那以前，电效应和磁效应一直被看作完全互不相干。奥斯特的发现揭示了一种从未料想到的联系：它把磁场的起源同电荷的运动联系了起来。

刚才描述的实验你自己也能做，而且大概足以使你相信运动电荷会产生磁场。但还有一个更直接的实验，尽管要困难得多。1876 年，亨利·罗兰（Henry Rowland）在巴尔的摩做了这个实验。他把能够加到一只直径约 20 cm 的硬橡胶圆盘上的最大电荷量充到盘上，然后让圆盘以每秒约 60 转的速率旋转。这样他就能直接寻找运动电荷的磁效应。他发现旋转的电荷确实产生了微弱的磁场。

在第 28 章我们学过，沿某一方向运动的正电荷，与沿相反方向运动的负电荷具有相同的电效应。实验表明，它们也具有相同的磁效应。假设我们把图 30-3 电路的一部分换成一根电解导体，如图 30-4 所示。当电解液中的电流与图 30-3 导线中的电流大小和方向都相同时，罗盘针仍偏转同样的角度、朝同一方向。在第一个电路中，电流完全由负电荷的运动造成；而在第二个电路中，电流由正电荷和负电荷的运动共同造成。因此，在描述稳定电流的磁效应时，我们不必操心运动的粒子带什么符号的电荷。

// FIG 30-4: 照片（与 Fig. 30-3 相同的电路，但导线中段换成一个标着 "tube containing electrolyte" 的管子，管下有罗盘针），印刷页 p.548 左栏下部；原书图题全文：30-4 If we replace part of the circuit of Fig. 30-3 with a tube containing electrolyte, the compass needle deflects just as before if the current in the circuit is the same as before.
// 图来源：扫描裁剪 p.548
#fig("30-4", image("/books/pssc-physics-2e/figures/fig30-4.png", width: 100%))[若把图 30-3 电路的一部分换成一根装有电解液的管子，只要电路中的电流与先前相同，罗盘针就和先前一样偏转。]

我们像画电场线描述电场那样，画磁感线来描述磁场。如果磁场足够强，而你又不在乎很高的精度，就可以在一张纸上撒些细铁屑来“看见”磁感线。铁屑像电场中的草籽一样沿磁感线排列（见 §27-3）。若铁屑粘住不动，就轻轻敲一敲纸。图 30-5 中的照片就是铁屑显示的图样。

当然，铁屑只让我们看到磁场的图样，并不能给出磁场的方向。我们可以在磁场中若干不同位置放置小罗盘针来确定方向，然后画出各种图样的磁感线，用箭头标出方向。图 30-6 和图 30-7 展示了各种磁体和电流所产生的磁场。你可以把它们同图 27-8 和图 27-10 所示的各种电场作比较。

静止电荷发出的电场线起始于、也终止于产生电场的电荷；而电流产生的磁场的磁感线却无始无终。它们环绕着载流导线（图 30-7）。永久磁铁（图 30-6）的磁感线_看似_起始于、终止于磁体表面，但这只是因为我们没有画出磁体内部的磁感线——在那里我们无法放置普通罗盘针。若用中子作罗盘针，我们就能探测永久磁铁的内部；这时会看到磁感线并不在表面中断。

你可以用“右手”定则记住磁场方向与电流方向的关系。想象把_右_手放好，拇指顺着电流方向；此时绕导线弯曲的四指所指的就是磁场方向（图 30-8）。注意，这一定则同样给出电流环内部磁场的方向。

// p.549
// FIG 30-5: 照片五幅（铁屑磁感线图形：(a) 条形磁铁；(b) 长直导线电流；(c) 得到 (b) 的装置全景；(d) 线圈电流；(e) 螺线管电流），整页印刷页 p.549；原书图题全文：30-5 Photographs of iron-filing magnetic field patterns. (a) A bar magnet. (b) Current in a long straight wire. (c) An overall view of the arrangement used to get (b). (d) Current in a loop of wire. (e) Current in a solenoid. [(e) From "Textbook of Physics," R. Kronig, Ed., Pergamon Press, Inc., 1959.]
// 图来源：扫描裁剪 p.549（5 幅）
#fig("30-5", [
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    image("/books/pssc-physics-2e/figures/fig30-5a.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5b.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5c.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5d.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5e.png", width: 100%),
  )
])[铁屑显示的磁场图样照片。(a) 条形磁铁。(b) 长直导线中的电流。(c) 得到 (b) 所用装置的全景。(d) 线圈中的电流。(e) 螺线管中的电流。[(e) 摘自 R. Kronig 编《物理学教科书》（"Textbook of Physics"），Pergamon Press, Inc.，1959 年。]]

// p.550
// FIG 30-6: 线条图（(a) 条形磁铁 N—S 及其磁感线；(b) 马蹄形磁铁 N—S 及其磁感线），印刷页 p.550 左栏上部；原书图题全文：30-6 Diagrams of the magnetic field lines of permanent magnets. (a) A bar magnet. (b) A horseshoe magnet.
// 图来源：CeTZ 重绘
#fig("30-6", fig-30-6())[永久磁铁磁感线的示意图。(a) 条形磁铁。(b) 马蹄形磁铁。]

// FIG 30-7: 线条图（(a) 竖直导线通电流 I，周围平面画圆形磁感线；(b) 线圈电流，平面磁感线；(c) 螺线管电流 I 与磁感线），印刷页 p.550 左栏中部；原书图题全文：30-7 Diagrams of the magnetic field lines around current-carrying wires. (a) A long straight wire. (b) A loop of wire. (c) A solenoid.
// 图来源：CeTZ 重绘
#fig("30-7", fig-30-7())[载流导线周围磁感线的示意图。(a) 长直导线。(b) 线圈。(c) 螺线管。]

// FIG 30-8: 照片（右手握导线，拇指沿电流 I 方向，四指卷曲方向即磁感线 B 的绕向），印刷页 p.550 右栏上部；原书图题全文：30-8 The "right-hand rule." When your thumb points in the direction of the current in a wire, your fingers curl the way the magnetic field goes around the current.
// 图来源：扫描裁剪 p.550
#fig("30-8", image("/books/pssc-physics-2e/figures/fig30-8.png", width: 100%))[“右手定则”。当拇指指向导线中电流的方向时，四指弯曲的方向就是磁场绕着电流延伸的方向。]

== 磁场的矢量叠加

我们已经看到，一根自由摆动的罗盘针在磁场中移动时会在某些方向上取向，我们已经用它所取的方向定义了磁场的方向。此外，我们对“磁场大小”或磁场强度的含义也有一个大致概念：把罗盘针放在大磁体附近，要把它扭离磁场方向所需的力，比把它放在只有地磁场这样相对较弱的场中时更大。既然磁场可以同时用大小和方向来表征，那么两个磁场共同作用时自然会像矢量一样相加。让我们用实验来检验这一点。#footnote[并非凡有大小和方向的东西都是矢量。例如，物体在三维空间中的转动就不能按矢量相加。试试把一本书绕水平轴转 90°，再绕竖直轴转 90°。然后按相反顺序做这两个转动。你得到的最终状态并不相同。转动不能按矢量相加。（我们知道矢量可以按任意顺序相加。）]

我们先研究一个简单的情形：两个等大磁场的叠加。我们用一根绕竖直轴转动的小罗盘针来探测合磁场。由于地磁场始终存在，我们就取它作为两个待检验磁场中的一个。另一个待检验

// p.551
// FIG 30-9: 线条图（(a) 电流环套在罗盘针上，图中标 I、N、S、earth's field、current loop field；(b) 罗盘针与两个矢量：earth's field 向上、field of current loop 向左，针指向合成方向），印刷页 p.551 顶部通栏；原书图题全文：30-9 (a) A magnetic field, equal in magnitude to the earth's field (as measured by a horizontal compass needle), is added at right angles to the earth's field. (b) The horizontal needle points at 45° away from magnetic north. For any other angles between the equal-magnitude fields, the compass needle always bisects the angle. Magnetic fields appear to add like vectors.
// 图来源：CeTZ 重绘
#fig("30-9", fig-30-9())[(a) 一个与地磁场大小相等（由水平罗盘针测出）的磁场，沿与地磁场成直角的方向叠加。(b) 水平针指向偏离磁北 45° 的方向。对两个等大磁场间的任何其他夹角，罗盘针总是平分该夹角。磁场看起来像矢量一样相加。]

磁场可由任何方向已知的便捷电流装置产生。我们选一个圆环，因为其中心的磁场相当均匀，且方向沿环的轴线 [图 30-5(d)]。为使圆环中心的磁场与地磁场大小相等，我们把罗盘针放在环心处，在电流为零时让环轴沿针的方向取向。我们用右手定则选择电流方向，使其磁场与地磁场相反。逐渐增大环中电流，会找到这样一个值：罗盘针可自由摆动，没有任何力使它沿某一特定方向取向；针指示磁场为零。这样，地磁场就恰好被环中电流产生的等大反向磁场抵消了。

现在让这两个等大磁场彼此成直角相加。我们绕一条竖直直径转动圆环，使环轴转过 90°。若电流未变，我们会发现罗盘针现在指向与地磁场方向成 45° 的方向（图 30-9）。若磁场像矢量一样相加，这正是预期的结果。但一次实验检验还不够。我们还可以取两个磁场方向间的其他夹角：30°、45°、60°；罗盘针总是恰好平分这两个等大磁场之间的夹角。

// FIG 30-10: 线条图（两条垂直矢量：标 1 的竖直矢量与标 2 的水平矢量，合矢量与短矢量夹角标 63½°），印刷页 p.551 右栏中部；原书图题全文：30-10 Two perpendicular vectors, with a two-to-one ratio of magnitudes, have a resultant lying at an angle of 63½° from the shorter of the two vectors. If we define magnetic field strength as proportional to the current producing it, we find that magnetic fields add in this way also. Therefore, magnetic fields are vectors.
// 图来源：CeTZ 重绘
#fig("30-10", fig-30-10())[两个互相垂直、大小之比为二比一的矢量，其合矢量与较短矢量的夹角为 $63 1/2 degree$。若把磁场强度定义为正比于产生它的电流，我们发现磁场也按这种方式相加。因此，磁场是矢量。]

矢量相加看起来行得通，至少对等强磁场如此。但大小不同的磁场又如何呢？这里我们遇到一个问题：还没有测量场强的办法。不过我们可以这样推理：若一个通有某给定电流的线圈产生的场恰好等于地磁场，那么把两个这样的线圈紧靠在一起，若磁场/* p.552 */真像矢量那样相加，就应给出两倍于地磁场的场。确实，一个通有双倍电流的线圈也应给出双倍的场强。于是我们把磁场强度 $B$ 定义为正比于产生它的电流，并再次检验矢量相加。我们回到线圈磁场与地磁场互相垂直的那种布置。用原来的电流，罗盘针与地磁场方向成 45°；电流加倍时，夹角增大到 $63 1/2 degree$。这正是长度比为二比一的两个垂直矢量相加所预期的结果（图 30-10）。无论我们怎样改变线圈中的电流和方向，只要把磁场强度定义为正比于产生它的电流，我们都会一次又一次地发现：总磁场的方向可由各个磁场的矢量相加正确给出。现在我们可以用矢量符号 $arrow(bold(B))$ 来表示磁场的大小和方向。

== 磁场中电流所受的力——磁场强度的单位

电荷产生电场，电场又对其他电荷施力。现在我们发现电流产生磁场，于是自然猜想，与之相应地，/* p.553 */磁场也会对电流施力。事实确实如此，而且在普通场和电流下，这些力相当可观。正是这些磁力驱动着全世界的电动机。

// FIG 30-11: 线条图两幅（(a) 电池经开关接一根可弯折导线，导线在磁场中下垂，开关断开无电流；(b) 通电流后导线被拉直绷紧，图中标 +、−），印刷页 p.552 顶部通栏；原书图题全文：30-11 (a) A flexible wire in a magnetic field. The switch is open, no current flows, the wire hangs down. (b) When current flows, there is a magnetic force on the wire that pulls it taut.
// 图来源：CeTZ 重绘
#fig("30-11", fig-30-11())[(a) 磁场中的一根柔软导线。开关断开，没有电流，导线垂下。(b) 有电流流过时，导线受到磁力而被拉直绷紧。]

// FIG 30-12: 照片（U 形导线架在天平边缘，置于两个大线圈的磁场中心，图中标 balance、I、U-shaped wire、F、B），印刷页 p.552 右栏下部；原书图题全文：30-12 A U-shaped wire runs on the edge of a light balance in the center of the magnetic field of two large coils. When the coils are separated a distance equal to their radii, the magnetic field at the center is almost uniform. (Such coils are called Helmholtz coils.) The straight section of wire on the end of the balance is acted on by a force F tending to tip the balance. By putting weights on the other end we measure F. By turning the balance, we find how the angle between the wire and B affects F. / Because the current runs in opposite directions in the two arms of the U, in a uniform field the forces on the arms cancel. Since the field is not perfectly uniform, these forces do not cancel exactly. However, the twist they apply to the balance is very small compared with the twist applied by F.
// 图来源：扫描裁剪 p.552
#fig("30-12", image("/books/pssc-physics-2e/figures/fig30-12.png", width: 100%))[一根 U 形导线架在轻质天平的边缘，置于两个大线圈磁场的中心。当两线圈的间距等于其半径时，中心的磁场几乎均匀。（这样的线圈称为亥姆霍兹线圈。）天平一端的那段直导线受到力 $F$ 的作用，使天平倾斜。在另一端加砝码，即可测出 $F$。转动天平，就能找出导线与 $B$ 之间的夹角如何影响 $F$。由于 U 形导线两臂中的电流方向相反，在匀强磁场中两臂所受力互相抵消。由于场并非完全均匀，这些力并不严格抵消；不过它们给天平带来的扭转，与 $F$ 造成的扭转相比非常小。]

首先，假设我们把一根柔软导线挂在磁场中（图 30-11）。磁场可以是永久磁体的场，也可以是我们能控制的电流的场。当导线中通上电流时，这根导线便被推着横穿磁场。

我们来试着找出描述磁场中电流所受力的规律。方法是：加上磁场时，测量为使一段可动导线保持在原位所需的力。采用类似图 30-12 的实验装置，我们得到以下结果：

(i) _力既垂直于磁场，也垂直于电流。_ 这里有一个简便的定则，帮你记住实际的方向关系。伸开你的_右_臂，手掌摊平，拇指与四指成直角伸出。转动右手，使_拇指沿电流方向_、_四指沿外磁场方向_。于是电流所受的_力_沿_掌心正前方_；也就是你用手推的方向（图 30-13）。

// FIG 30-13: 照片（左侧为 Fig. 30-11 装置的一部分：磁场中的载流导线，标 F、I、B；右侧为一只摊开的手掌示意同方向的 F、I、B），印刷页 p.553 顶部通栏；原书图题全文：30-13 A rule to give the direction of the magnetic force on a current. Extend the fingers of your right hand in the direction of the magnetic field, and turn your hand so your thumb points along the current. The magnetic force then points out from your palm—in the direction you would push with your hand.
// 图来源：扫描裁剪 p.553
#fig("30-13", image("/books/pssc-physics-2e/figures/fig30-13.png", width: 100%))[给出电流所受磁力方向的一个定则。右手四指沿磁场方向伸开，转动手掌使拇指指向电流方向。磁力便从掌心向外——即你用手推的方向。]

(ii) 保持磁场方向不变而改变其强弱，我们发现电流所受力正比于磁场的大小。改变磁场方向，我们发现只有 $arrow(bold(B))_perp$，即 $arrow(bold(B))$ 垂直于电流的分量，才对力有贡献。因此，_力正比于 $B_perp$，即磁场垂直分量的大小_（图 30-14）。

为求出力与电流及导线长度的关系，我们作如下推理。在磁场中并排放置两根通有相等电流的导线，它们合起来所受的力，是每根导线单独所受力的两倍。但两根导线合起来载有的电流也是一根导线的两倍。于是，电流加倍，力也加倍：

_力 $F$ 正比于电流 $I$。_

// p.554
// FIG 30-14: 线条图（两块竖直平面成直角相交，竖直矢量标 arrow(bold(B)) 与 B⊥，水平导线通电流 I，长 l，水平力矢量 F），印刷页 p.554 左栏上部；原书图题全文：30-14 The magnetic force on a piece of wire carrying a current is proportional to B⊥, the magnitude of the component of the magnetic field B perpendicular to the wire. The vector representing this force is perpendicular to the wire and to B⊥; its direction is given by the right-hand rule.
// 图来源：CeTZ 重绘
#fig("30-14", fig-30-14())[一段载流导线所受的磁力，正比于 $B_perp$，即磁场 $arrow(bold(B))$ 垂直于导线的分量大小。表示这个力的矢量既垂直于导线，也垂直于 $B_perp$；其方向由右手定则给出。]

接着，把两根等长的短直导线首尾相接成一根较长的导线，它们合起来所受的力，是每段单独所受力的两倍。于是，导线长度加倍，力也加倍：

_力 $F$ 正比于导线长度 $l$。_

总结我们的结果：现在我们知道力的方向，也知道力正比于 $B_perp$、$I$ 和 $l$。写成方程就是

$ F = ("const.") I l B_perp, $

其中比例常数只取决于单位的选择。

现在我们用已为 $F$、$I$ 和 $l$ 选定的单位来定义一个确定的磁场单位。我们用 newton 量度 $F$、用 ampere 量度 $I$、用 meter 量度 $l$，并选择磁场单位使常数等于 1。于是

$ F = I l B_perp $

而 $B$ 的单位就是 $display(("1 newton")/(("1 ampere")("1 meter")))$。强度为 1 newton/amp-meter 的磁场，对一根垂直横穿它、长度为 1 meter 的 1 ampere 电流施加 1 newton 的力。实际工作中常用的另一个磁场强度单位是_高斯_（gauss）。#footnote[这一单位以大数学家卡尔·弗里德里希·高斯（Carl Friedrich Gauss）命名；他开创了地磁场的绝对测量，建立起一种不依赖“标准”磁体的场强单位。事实证明，一高斯就是一个半径为 $2 pi$ cm、通有 10 amperes 电流的圆形线圈中心的场强。]一高斯等于 $10^(-4)$ newton/amp-meter。

== 电流表与电动机

测量微小电流的精细指针，与驱动轧钢机滚筒的巨大转轴，靠的是同一类力：磁场对载流线圈或绕组施加的力。电流大，力就大；电流小，力也只能很小。大多数这类装置中都有铁，它为工程师提供了一条途径，用给定的电流供应产生更强的磁场。

在我们国家，人人都清楚这类力的应用极为广泛，发明、设计和制造所有用到它的装置，必定倾注了大量的理解与技巧。这是电气工程师的工作；大约 75 年来，他们不断把这种力的应用推向新的用途。我们不打算描述他们找到的那些巧妙而往往复杂的应用方式，那是另一门学科的话题。不过，我们将简要介绍两种依靠磁力的简单装置。

(a) _动圈式电流表。_ 图 30-15 画出磁场中一个线圈所受的力。线圈为矩形，边长 $l$ 和 $w$；其平面与强度为 $B$ 的磁场成某一角度。当电流 $I$ 绕线圈流动时，各边所受力为 $B I l$ 和 $- B I l$。两力平行，但并不沿同一直线，故不会抵消。它们构成一个“力偶”，使线圈绕竖直轴扭转。顶边和底边所受力为 $B_perp I w$ 和 $- B_perp I w$，大小相等方向相反；它们倾向于把线圈拉伸，但不会使线圈整体移动。

// FIG 30-15: 线条图（矩形线圈 l × w 置于平行磁感线 arrow(bold(B)) 中，电流 I 从顶部引线流入，线圈两边画力箭头与扭转示意，顶部与底部画虚线受力），印刷页 p.555 左栏上部；原书图题全文：30-15 A schematic diagram of an ammeter. When current flows through the rectangular coil the magnetic force IlB and −IlB tend to twist the coil. It turns until the magnetic forces are just balanced by springs. A motor is usually made so the angle of twist is proportional to the current.
// 图来源：CeTZ 重绘
#fig("30-15", fig-30-15())[电流表的示意图。电流流过矩形线圈时，磁力 $I l B$ 与 $- I l B$ 使线圈扭转。线圈一直转到磁力恰与弹簧力平衡为止。电动机通常做成扭转角正比于电流。]

在普通的直流/* p.555 */（D.C.）电流表中，线圈装在带枢轴的轴上，其扭转受到一对游丝弹力的反抗（图 30-16）。磁场由永久磁铁产生，其场呈辐射状。（这是用特殊形状的极靴和置于线圈内部空腔中的圆柱形铁块得到的。）于是即使线圈转动，它仍发现自己各边都与磁场垂直，场的方向使磁力无论线圈转过多远都以同样大的力矩扭转它。另一方面，弹簧的反抗力随线圈转动而增大。因此，线圈一直转到弹簧力与磁力平衡为止。电流越大，磁力越大，线圈要转得越远才能达到平衡。由于弹簧力通常与扭转角成正比，这个角就正比于电流：电流表的刻度是线性的。这类电表做成各种各样的尺寸和量程。

(b) _直流电动机。_ 电动机就是一台更结实、在强磁场中载有电流的线圈。直流电动机的磁体可以是永久磁体，也可以是电磁铁，后者由驱动电动机的电源供电。线圈装在磁场中的轴上。若通过线圈的电流始终沿/* p.556 */同一方向，线圈就不会持续转动，而会到达一个平衡位置。但电动机有一个装置，每转半周就把线圈中的电流反向。线圈被拉着转过半周，然后电流反向，线圈又被拉着转过半周。这种反向开关（换向器）的一种简单结构如图 30-17 所示。实际的电动机不是只有一个线圈，而是一整组线圈，布置成能给出更平稳的转动力。此外，线圈绕在铁块上，以增强磁场。

// FIG 30-16: 照片两幅（(a) 拆开的动圈式电流表：游丝、多匝矩形线圈、固定铁圆柱与大永久磁铁的极靴；(b) 动圈部分特写），印刷页 p.555 右栏上部；原书图题全文：30-16 (a) An ammeter. When current enters the rectangular coil of many turns through the hairspring at the front of the shaft, the coil rotates around a fixed iron cylinder. The cylinder and the specially shaped poles of the large permanent magnet give a radial magnetic field of nearly uniform magnitude. (b) Close-up of the moving coil.
// 图来源：扫描裁剪 p.555（2 幅）
#fig("30-16", [
  #image("/books/pssc-physics-2e/figures/fig30-16a.png", width: 100%)
  #image("/books/pssc-physics-2e/figures/fig30-16b.png", width: 100%)
])[(a) 一台电流表。电流经轴前端的游丝进入多匝矩形线圈时，线圈绕固定的铁圆柱转动。圆柱与大永久磁铁特殊形状的极靴一起，产生大小近乎均匀的径向磁场。(b) 动圈的近照。]

// FIG 30-17: 照片（简易 D.C. 电动机：矩形大线圈、电池、换向开关，磁感线 arrow(bold(B)) 横过线圈），印刷页 p.555 右栏下部；原书图题全文：30-17 A D.C. motor is similar to a moving-coil meter. The coil is bigger, and a reversing switch or commutator is provided to reverse the direction of current flow every half turn.
// 图来源：扫描裁剪 p.555
#fig("30-17", image("/books/pssc-physics-2e/figures/fig30-17.png", width: 100%))[直流电动机与动圈式电表相似。线圈更大，并装有换向开关（换向器），每转半周就把电流方向反转一次。]

== 磁场中运动带电粒子所受的力

我们已经看到，载流导线置于磁场中会受到力。既然电流就是电粒子的运动，我们自然预期磁场直接作用在单个带电粒子上——作用在运动产生电流的离子或电子上。整根导线所受的力，不过是作用在这些粒子上的力的合力。

为检验这一想法，我们可以让电子枪发射的电子束穿过低压的汞蒸气或氢气。从狭缝射出的电子使低压气体发光，于是在暗室中能清楚看到电子束的路径（图 30-18）。然后把磁体移近管子，使它的磁场正对我们穿过管子射出。电子束便沿与其运动和磁场都成直角的方向偏转。

// FIG 30-18: 照片两幅（(a) 电子枪竖直向上发射电子束，低气压气体发光留下径迹，无磁场；(b) 加磁场后径迹弯成圆弧），印刷页 p.556 右栏上部；原书图题全文：30-18 An experiment to show the deflection of moving charged particles in a magnetic field. In (a), electrons accelerated by the gun travel vertically upward, leaving a path of glowing gas. There is no magnetic field. When there is a magnetic field (b), the path of the electrons is bent into a circular arc. (We used a pair of coils rather than a bar magnet, to get a uniform field in a space into which we can look.)
// 图来源：扫描裁剪 p.556（2 幅）
#fig("30-18", [
  #image("/books/pssc-physics-2e/figures/fig30-18a.png", width: 100%)
  #image("/books/pssc-physics-2e/figures/fig30-18b.png", width: 100%)
])[显示运动带电粒子在磁场中偏转的实验。(a) 被电子枪加速的电子竖直向上运动，留下一条发光气体的径迹，此时没有磁场。(b) 加上磁场时，电子的路径弯成圆弧。（我们用一对线圈而不是条形磁铁，以便在能观察的空间中获得匀强磁场。）]

具体地说，电子原先竖直向上运动。由于电子带负电，这束电子相当于方向竖直向下的电流。于是按我们的方向定则，作用在这些运动粒子上的力必把它们拉向右方。事实上，电子束上升时确实向右偏转。若把磁体反向，电子束就向相反方向偏转。

现在我们来计算在已知磁场中以给定速率运动的单个带电粒子所受的力。为此，我们考虑一列等间距排列、都以同一速率运动的元电荷流，它形成电流 $I$（图 30-19）。于是利用 $F = I l B_perp$，就能求出其中一个元电荷所受的力 $F_1$。若长度 $l$ 内有 $N$ 个元电荷，则

$ F_1 = (I l B_perp)/N. $

因此，为用电荷的速率 $v$ 表示力 $F_1$，我们必须用长度/* p.557 */ $l$ 内的电荷数 $N$ 来表示电流。为看清 $I$ 如何用 $N$、$l$ 和 $v$ 表示，我们设想在长度 $l$ 的起点安排一位观察者，数出经过的元电荷。由于每个电荷都以速率 $v$ 运动，长度 $l$ 内的全部 $N$ 个电荷都在时间 $t = l\/v$ 内从他身边流过。

电流 $I$ 正是每秒通过的总电荷，即 $N(1 "elem. ch.")\/t$。把时间代入 $l\/v$，可写成

$ I = (N(1 "elem. ch."))/t = (N(1 "elem. ch."))/(l\/v) = (N v (1 "elem. ch."))/l. $

把这个 $I$ 的表达式代入前面 $F_1$ 的表达式，得到

$ F_1 = (I l B_perp)/N = [(N v (1 "elem. ch."))/l][(l B_perp)/N] = v B_perp (1 "elem. ch."). $

正如我们意料之中，单个元电荷所受力的表达式只取决于它的速率以及磁场垂直分量的大小。若一个以速率 $v$ 运动的粒子带有 $n$ 个元电荷，它所受的力就正好是 $n$ 倍。换句话说，带电量为 $q = n(1 "elem. ch.")$、在磁场中以速率 $v$ 运动的粒子所受力为

$ F = n F_1 = q v B_perp. $

让我们用实验来证明这个运动电荷所受磁力的表达式是正确的：让带电粒子横穿磁场，观察它们在磁力作用下的偏转。由于磁力始终垂直于速度，它无法对横穿磁场的带电粒子做功。因此粒子以恒定速率运动，于是 $q v B_perp$ 始终取同一个值。换言之，只要磁场均匀，磁力就是一个大小恒定的偏转力。粒子应当沿圆周运动（见图 30-18）；把磁偏转力与使质量为 $m$、速率为 $v$ 的粒子沿半径 $r$ 的圆弧运动所需的向心力 $m v^2 \/ r$ 相等，就能算出这个圆的半径（图 30-20）。由 $m v^2 \/ r = q v B_perp$ 得 $r = m v \/ q B_perp$。因此，只要让已知动量和电荷的粒子穿过给定的磁场，量出它们运动圆弧的半径，就能检验我们的磁偏转力表达式。

// FIG 30-19: 线条图两幅（上：观察者俯身数一串以速度 v 移动的元电荷点，长度 l，右端箭头标 v；下：t = l/v 之后，长度 N = l 的点列全部经过观察者），印刷页 p.557 右栏中部；原书图题全文：30-19 An imaginary observer is watching a stream of elementary charges moving with speed v. He counts N particles passing him when a length l of the stream goes by. This takes a time t = l/v.
// 图来源：CeTZ 重绘
#fig("30-19", fig-30-19())[一位假想的观察者注视着一串以速率 $v$ 运动的元电荷。当其中长度为 $l$ 的一段经过他时，他数到有 $N$ 个粒子通过。这需要时间 $t = l\/v$。]

// FIG 30-20: 线条图（磁场 arrow(bold(B)) 横过一圆盘状区域，圆内画螺旋径迹；标注 F = qvB 与 r = mv/qB），印刷页 p.557 右栏下部；原书图题全文：30-20 When a charged particle moves across a magnetic field, it experiences a magnetic force F = qvB at right angles to its path. If the field is uniform, the particle moves in a circle of radius r = mv/qB.
// 图来源：CeTZ 重绘
#fig("30-20", fig-30-20())[带电粒子横穿磁场运动时，受到一个与路径成直角的磁力 $F = q v B$。若磁场均匀，粒子沿半径 $r = m v \/ q B$ 的圆运动。]

关于质子，我们已有作此检验所需的数据。在 §28-1 中我们测出质子的质量为 $1.7 times 10^(-27)$ kg；还知道质子从静止经过 90-volt 电势差加速后，/* p.558 */射出速率为 $1.3 times 10^5$ meters per second。这样我们就能产生动量已知的质子

$ m v = 1.7 times 10^(-27) "kg" times 1.3 times 10^5 "m/sec" = 2.2 times 10^(-22) frac("kg-m", "sec"). $

现在让检验用的质子垂直射入磁场。例如，一个实用的好磁场可取 $1.0 times 10^(-2)$ newtons/amp-m，用元电荷单位表示为

$ 1.6 times 10^(-21) "newton/(elem. ch./sec)(meter)." $

在这个场中，磁偏转力应使质子沿半径如下的圆运动

$ r = (m v)/(q B_perp) = (2.2 times 10^(-22))/(1 times 1.6 times 10^(-21)) = 0.14 "m". $

把能量为 90 电子伏特的质子射入这个磁场，实际观测到的正是这个预期半径。因此实验表明，磁偏转力确实由 $q v B_perp$ 给出，与我们由电流所受磁力所作的推理一致。

== #text(hyphenate: false)[用磁场测量带电粒子的质量]

在 §28-1 测量电子和质子的质量时，我们用已知的电势差把电子或质子加速到已知的动能 $1\/2 m v^2$，然后用飞行时间实验测定这些粒子的速率 $v$。

我们还有另一种更早的方法，可作非常精确的质量测量。我们不测粒子的速率 $v$，而是通过观察粒子在已知磁场中的偏转来求出它们的动量 $m v$。知道了动能和动量，就能轻易算出质量。过去最精确的离子质量测量用的正是这个方法。它对电子尤为宝贵，因为电子速率太高，飞行时间测量很难进行。

用磁场使粒子束偏转来测量动量，其原理与本节末尾所作的测量基本相同。那里我们用质子/* p.559 */的偏转来检验磁力表达式 $F = q v B_perp$；这里我们用已知的磁力去求未知的质量。

// FIG 30-21: 线条图（简易质谱仪：左侧离子源与加速板（标 +、−、potential difference），中部磁铁 S 极，离子束弯成弧线打到右侧屏幕；虚直线标 beam with no field），印刷页 p.558 底部通栏；原书图题全文：30-21 A simple mass spectrograph. Ions are accelerated to a known kinetic energy by the electric field between the plates. In the magnetic field their path is bent into a circular arc. The ions strike a screen or photographic plate, and from the deflection we can calculate the radius of the arc.
// 图来源：CeTZ 重绘
#fig("30-21", fig-30-21())[一台简易质谱仪。离子被极板间的电场加速到已知的动能。在磁场中它们的路径弯成圆弧。离子打到荧光屏或照相底片上，由偏转量即可算出圆弧的半径。]

要用这个方法测量离子质量，我们让质量未知的离子经过已知电势差 $V$ 加速（图 30-21）。这告诉我们它们的动能：$1/2 m v^2 = q V$。然后让离子垂直进入已知磁场，量出它们运动圆弧的半径。所需的向心力 $m v^2 \/ r$ 由磁偏转力 $q v B_perp = q v B$ 提供。于是 $m v^2 \/ r = q v B$，从而得到 $m v = q B r$。因此，只要量出圆弧的半径，就能求出粒子的动量。

举个具体例子。让单电荷钠离子经过 90 volts 的电势差加速。任何单电荷离子经 90 volts 加速后都获得 $1.44 times 10^(-17)$ joule 的动能。带着这份动能，钠离子以与其运动方向成直角的方式进入强度为 0.100 newton/(amp-meter) 的匀强磁场。我们量出它们在磁场中所走圆弧的半径为 0.066 meter。由于离子带单电荷，每个带电量为 $1.60 times 10^(-19)$ coulomb，

$ q B r = (1.60 times 10^(-19) "coul") ((0.100 "newton")/("amp-m")) (0.066 "m") $

$ = 1.05 times 10^(-21) "newton-sec." $

这就是离子的动量。现在由动能 $1/2 m v^2$ 和动量 $m v$，可同时求出 $m$ 和 $v$。速率很容易求：

$ v = (2(1/2 m v^2))/(m v) = (2(1.44 times 10^(-17) "joule"))/(1.05 times 10^(-21) "newton-second") $

$ = 2.74 times 10^4 "meters/second." $

最后，用速率去除动量，即得离子的质量：

$ m = (m v)/v = (1.05 times 10^(-21))/(2.74 times 10^4) = 3.84 times 10^(-26) "kg." $

这就是钠离子的质量——准确度在百分之一以内。钠原子由钠离子加一个电子构成，其质量必然几乎相同。因此我们的数值可以与别处测得的钠质量作比较。钠原子质量的公认值为 $3.82 times 10^(-26)$ kg。

我们在图 30-21 中画出的装置叫质谱仪，用这种装置测量质量的方法叫质谱法。我们的质谱仪非常粗糙。用于高精度测量的质谱仪通常还带有辅助装置，把粒子“聚焦”到一个小点上，并确保只有速率范围极窄的粒子才能进入磁场。用一台好的质谱仪，离子质量可以测定到很多位有效数字。

#align(center)[
  #text(weight: "bold")[表 I] \
  #emph[某些常见元素的几种同位素。一个原子质量单位是最常见碳同位素原子质量的 $1/12$。]
]
#table(
  columns: 3,
  align: (left, center, center),
  inset: (x: 6pt, y: 2.5pt),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.header(
    [*元素*],
    [*各同位素的质量 \ （以原子质量 \ 单位计）*],
    [*相对丰度： \ \ 百分比*],
  ),
  table.hline(stroke: 0.4pt),
  [氢], [1.008], [99.98],
  [], [2.014], [0.02],
  [锂], [6.015], [7.42],
  [], [7.016], [92.58],
  [碳], [12.000（标准）], [98.89],
  [], [13.003], [1.11],
  [氮], [14.003], [99.63],
  [], [15.000], [0.37],
  [氧], [15.995], [99.76],
  [], [16.999], [0.04],
  [], [17.999], [0.20],
  [氖], [19.992], [90.92],
  [], [20.994], [0.26],
  [], [21.991], [8.82],
  [钠], [22.999], [100],
  [镁], [23.985], [78.70],
  [], [24.986], [10.13],
  [], [25.983], [11.17],
  [氯], [34.969], [75.53],
  [], [36.966], [24.47],
  [铁], [53.940], [5.82],
  [], [55.935], [91.66],
  [], [56.935], [2.19],
  [], [57.933], [0.33],
  [银], [106.905], [51.82],
  [], [108.905], [48.18],
  [铅], [203.973], [1.5],
  [], [205.975], [23.6],
  [], [206.976], [22.6],
  [], [207.977], [52.3],
  table.hline(stroke: 0.8pt),
)

// p.560
大约五十年前 J. J. 汤姆孙（J. J. Thomson）引入质谱法以来，它一直是原子研究的有力工具。尤其是，由于质谱仪按离子各自的质量把它们分开，单一元素的各同位素质量主要靠质谱测量确定。虽然本世纪初头几年就有人指出重放射性元素中存在同位素的某些证据，但正是汤姆孙的测量显示出氖的同位素存在，才使这一观念得以确立，并开始了同位素系统数据的积累。如今我们积累的信息如此丰富，以至于需要一张巨大的表才能展示。表 I 只列出了已知同位素质量中的一小部分。

== α 粒子是什么

在第 32 章，我们将考察卢瑟福（Rutherford）及其同事在本世纪头几十年积累的关于原子结构的一些证据。卢瑟福的主要实验是用 α 粒子做的。我们已经知道卢瑟福和盖革如何确定 α 粒子带两个元电荷（见 §27-9）。下面描述两个实验，它们与卢瑟福和罗宾逊为测定 α 粒子质量所做的实验等价。其中之一是通过测量离子在磁场中的偏转来确定其动量。由于上一节刚描述过这类实验，这里只提结果：用钋作 α 粒子源做这个实验时，我们发现它们的动量为 $m v = 1.06 times 10^(-19)$ kg-meter/sec。

现在为求 α 粒子的质量，我们必须测量它的速率。我们可以用阻止电势差使 α 粒子停下来，从而确定其动能；但这需要约一百万伏特的电势差。不过我们可以更直接地得到速率：在 α 粒子运动方向上加磁场的同时，横着加一个电场。我们调节这个电场，使 α 粒子所受的电力恰好与磁力反向。于是运动粒子所受的合力为零，它们径直向前，沿着既无电场也无磁场时的同一路径运动（图 30-22）。粒子所受电力为 $q E$，磁力为 $q B v$；两力平衡时 $q B v = q E$。因此粒子速率由 $v = E\/B$ 给出，而电场和磁场都已知，答案便知道了。对钋的 α 粒子，测得的速率为 $v = 1.6 times 10^7$ meters per second。于是质量为

$ m = (m v)/v = (1.06 times 10^(-19))/(1.6 times 10^7) = 6.6 times 10^(-27) "kg." $

在实验精度范围内，这个质量几乎恰好等于氦原子的质量。因此自然会得出结论：α 粒子是带两个电荷的氦离子。我们可以直接检验这个结论：把强 α 粒子源放进抽真空的玻璃管中。卢瑟福和罗伊兹（Royds）在 1908 年做了这样的实验。等待足够长的时间后，他们发现了可检测量的氦。

我们将在第 32 章利用关于 α 粒子本性的知识来探索原子结构。

== 长直导线附近的磁场

研究静止电荷产生的电场时，我们最早回答的问题之一，是场如何随离电荷的距离而减弱。我们还没有问过：稳定电流的磁场随离电流的距离如何变化。

1820 年，法国物理学家毕奥（Biot）和萨伐尔（Savart）宣布了首次对电流所产生磁场作定量研究的结果。那就是长直导线附近的场（图 30-23）。在这种导线中部附近，场几乎完全由近旁的电流产生。电流的其他部分贡献不大，因为磁效应随距离迅速减弱。（你可以移动电路的/* p.561 */其他部分来检验这一点。）磁感线围绕导线形成同心圆 [图 30-5(b) 和图 30-7(a)]；毕奥和萨伐尔发现，距导线 $r$ 处的场强 $B$ 与 $r$ 成反比。本章前面已看到 $B$ 与 $I$ 成正比。于是

$ B_"st. wire" = K I/r. $

和往常一样，比例常数取决于单位的选择。我们将在 §30-11 对这个常数作一次实验测量。

== 环流

由直线电流的磁场公式可以导出一个重要的普遍关系。若把 $B = K I/r$ 两边同乘 $2 pi r$，就得到

$ 2 pi r B = 2 pi K I. $

// FIG 30-22: 线条示意图（整页宽：左侧铅盒源发出 α 粒子束穿过 S 形磁铁与一对水平金属板打到右方屏幕；虚线标 beam 与 beam if B is only field；板上标 +、−），印刷页 p.561 顶部通栏；原书图号印作 30-22（扫描字形近 "40-22"，正文作 Fig. 30-22）；原书图题全文：30-22 Measuring the speed of alpha particles. With a pair of metal plates placed horizontally in the tube we can apply an electric force equal and opposite to the magnetic force. Then the particles are not deflected, and their speed v = E/B. This figure is schematic. In a real experiment, we must change the dimensions to obtain known uniform electric and magnetic fields. Also, the apparatus is in a vacuum system to avoid scattering and energy loss by alpha particles hitting air molecules.
// 图来源：CeTZ 重绘
#fig("30-22", fig-30-22())[测量 α 粒子的速率。在管中水平放置一对金属板，就能施加一个与磁力大小相等、方向相反的电力。于是粒子不发生偏转，其速率为 $v = E\/B$。此图为示意图。实际实验中必须改变尺寸，以获得已知的匀强电场和磁场。此外，装置置于真空系统中，以免 α 粒子撞击空气分子而散射、损失能量。]

// FIG 30-23: 线条图（电池经导线形成不规则回路，导线附近标 I 与磁场 B 矢量），印刷页 p.561 左栏下部；原书图题全文：30-23 The field near the middle of the wire (where the field is shown) is uninfluenced by the parts of the circuit which are far away. See Fig. 30-5(b) and (c) and 30-7(a).
// 图来源：CeTZ 重绘
#fig("30-23", fig-30-23())[导线中部附近（图中画出磁场处）的场，不受远处电路部分的影响。见图 30-5(b)、(c) 和图 30-7(a)。]

// p.562
左边 $2 pi r B$ 就是场强乘以与场相切的闭合圆形路径的长度。由于 $B$ 与圆的半径成反比，乘积 $2 pi r B$ 对环绕直线电流 $I$ 的所有圆都相同。这个乘积 $2 pi r B$，是所谓 $arrow(bold(B))$ 的_环流_的一个特例。更一般地，我们可以取任意闭合路径，可以是光滑的圆，也可以是不规则的圈，如图 30-24 所示；把路径每一小段近乎直线的长度乘以 $arrow(bold(B))$ 沿该段的分量，再对所有小段的这些乘积求和，所得结果就是 $arrow(bold(B))$ 沿该闭合路径的环流。

环流概念的重要性在于：对任何回路，环流只取决于穿过回路的净电流。例如在图 30-25 中，回路 (1) 和回路 (2) 的环流相同，因为同一个电流 $I$ 穿过这两个回路；而相邻回路 (3) 虽然处在 $I$ 的磁场中，环流却为零，因为没有电流穿过它。

要明白其中的缘由，先看图 30-26 中沿路径 $a b c d$ 逆时针的实线。对 $arrow(bold(B))$ 环流的贡献只来自 $b$ 段和 $d$ 段，因为 $arrow(bold(B))$ 沿径向段 $a$ 和 $c$ 没有分量。弧 $b$ 的长度与其半径成正比，而 $B$ 与半径成反比，所以对环流的贡献 $b B$ 只取决于该弧所张的角。这对任何半径的弧都成立，因此若沿路径 $a b c d$ _绕电流_一周，总环流就是 $2 pi K I$。另一方面，假设回路是沿路径 $a b c d'$ 走的。沿虚线段 $d'$，$arrow(bold(B))$ 的分量与路径方向相反，$d'$ 的贡献便与 $a b c$ 的贡献抵消；因此路径 $a b c d'$ 的总环流为零。可见，即使一个回路处在磁场区域内，只要没有电流穿过它，它的环流就为零。

如果回路相对于穿过它的电流的位置无关紧要，而环流只取决于穿过回路的电流，那么穿过回路内不同位置的两股电流 $I$ 和 $I'$，产生的环流就正比于 $I + I'$（图 30-27）。$arrow(bold(B))$ 的环流只取决于穿过回路所围表面的总电流。这个表面甚至不必是/* p.563 */平面，回路本身也不必是平面的（图 30-28）。电流也不必局限于细长的直线 filaments。把磁场的某个性质与电流联系起来的这条普遍定理，是安培（Ampère，1775–1836）对稳定电流磁效应深入研究的巅峰之作。它称为安培环路定律，或磁场环流定理。

// FIG 30-24: 线条图（不规则闭合回路由多段小弧组成，每段标 Δl 与该段的 B 分量 B∥；内圈同心圆磁感线绕中心电流 I），印刷页 p.562 底部通栏；原书图题全文：30-24 The circulation around the irregular loop is the sum around the loop of the products of each tiny segment of length Δl times B∥, the component of B along the segment.
// 图来源：CeTZ 重绘
#fig("30-24", fig-30-24())[绕不规则回路的环流，是沿回路把每一小段长度 $Delta l$ 乘以 $B_parallel$（$arrow(bold(B))$ 沿该段的分量）后求和。]

// FIG 30-25: 线条图（三个闭合回路 (1)(2)(3) 绕同一电流 I；回路 (1)(2) 各穿过的电流为 I，(3) 不穿过电流），印刷页 p.563 左栏上部；原书图题全文：30-25 The circulation around loop (1) equals the circulation around loop (2), but the circulation around loop (3) is zero.
// 图来源：CeTZ 重绘
#fig("30-25", fig-30-25())[绕回路 (1) 的环流等于绕回路 (2) 的环流，但绕回路 (3) 的环流为零。]

// FIG 30-26: 线条图（电流垂直纸面向外（⊙ I），周围同心圆磁感线；两条闭合路径 a b c d 与 a b' c' d'，径向段 a、c 与圆弧 b、d），印刷页 p.563 左栏中部；原书图题全文：30-26 Circulation paths about a current-carrying wire that is perpendicular to the page. The direction of the current is out of the page and the direction of the magnetic field is therefore counterclockwise.
// 图来源：CeTZ 重绘
#fig("30-26", fig-30-26())[绕一根垂直于纸面的载流导线的环流路径。电流方向为穿出纸面，因此磁场方向为逆时针。]

// FIG 30-27: 线条图（不规则闭合回路内两处电流 I 与 I'，合环流正比于 I + I'），印刷页 p.563 右栏上部；原书图题全文：30-27 The circulation around the loop is proportional to I + I'.
// 图来源：CeTZ 重绘
#fig("30-27", fig-30-27())[绕回路的环流正比于 $I + I'$。]

// FIG 30-28: 照片三幅（三根竖直载流导线 I，周围画磁感线；示意环绕电流的曲面可取不同形状），印刷页 p.563 右栏中部；原书图题全文：30-28 The circulation of B depends only on the total current passing through the surface bounded by the loop. This is true even when the surface is not a plane surface; indeed, even the loop itself need not lie in a plane.
// 图来源：扫描裁剪 p.563
#fig("30-28", image("/books/pssc-physics-2e/figures/fig30-28.png", width: 100%))[$arrow(bold(B))$ 的环流只取决于穿过回路所围表面的总电流。即使这个表面不是平面也成立；事实上，回路本身也不必位于一个平面内。]

== 匀强磁场

要得到不随时间变化的磁场，我们只需让产生它的电流保持恒定。#footnote[磁场随时间变化时会发生什么，下一章再讨论。]但怎样才能在相当大一块空间内得到均匀的场呢？从第 27 章你会记得，为了在空间中获得匀强电场，我们用两块靠得很近、带等量异号电荷的平行金属板。用这种布置时，除边缘附近外，板间的电/* p.564 */场是恒定的。

同样的办法在这里管用吗？像电学情形中大片均匀电荷面那样，大片均匀的电流面是否产生匀强磁场？确实如此。事实上，对磁场而言，我们还可以把这个平面电流片弯成圆筒，筒内仍得到匀强场。实际中，电流片由一根很长、紧密而均匀绕成圆柱形线圈的导线构成。筒内磁场沿线圈轴线 [图 30-5(e)]，除端部附近外处处均匀。

为求这种线圈（通常称为“螺线管”）内部的磁场，我们可以用上一节讨论的环流定理。我们取一个矩形作回路：它的一边在线圈内部、平行于轴线，该处场为 $B$；矩形在线圈外部闭合，那里场很弱（图 30-29）。[注意，在图 30-5(e) 中，除非常靠近端部处外，线圈正外面的铁屑并没有明显沿某一方向排列。]因此这条边对环流没有值得考虑的贡献；两条短边也没有贡献，因为磁感线几乎与这些小段垂直，而只有平行于路径的场分量才对环流有贡献。于是几乎全部环流都来自线圈内长度为 $l$ 的那条边。我们得出结论：绕矩形的环流就是 $B l$。

设这个矩形穿过 $n$ 匝导线。于是由安培定理，$arrow(bold(B))$ 绕回路的环流为 $B l = 2 pi K n I$，线圈内的场为 $B = 2 pi K n I \/ l$。也就是说，它只取决于线圈单位长度上的匝数 $n\/l$ 和电流 $I$；只要 $n\/l$ 不变、且线圈长度远大于直径，它就不依赖于线圈的长度或直径。如果你把矩形向左或向右移动（但避开端部），它穿过的电流不变，因为线圈绕得均匀。把矩形前后、上/* p.565 */下移动也一样，只要那条边仍在线圈内部。所以根据安培定理，绕矩形的环流不变。图 30-5(e) 表明，线圈内部磁感线处处平行于边 $l$。因此，不仅环流恒定，而且除端部附近外，线圈内的场 $B$ 也是恒定的。若记 $N = n\/l$ 为线圈单位长度的匝数，线圈内磁场的表达式就是 $B = 2 pi N K I$。

现在，为确定这个表达式中 $K$ 的值，我们只需测量长螺线管内单位长度有 $N$ 匝、通有电流 $I$ 时的匀强场。我们可以用图 30-30(a) 所示的“电流天平”来做。天平的一端载有一段长为 $l'$ 的短直导线，把它置于螺线管的匀强场中 [图 30-30(b) 和 (c)]。线圈中通以电流 $I'$、环中通以 $l'$ 时，在天平位于线圈外/* p.566 */的另一端放上不同的已知质量 $m$，直到平衡。于是由 $F = I' l' B_perp$，线圈内的场为 $m g \/ I' l'$。把这个 $B$ 值与用环流定理得到的表达式相等，就有 $m g \/ I' l' = 2 pi K N I$。由此得到常数的值

$ K = (m g)/(2 pi N I I' l'). $

仔细做这个实验，得到 $K$ 的值为 $2.00 times 10^(-7)$ nt/amp²。现在我们可以把这个常数值代入环流方程、长直导线周围的场和长螺线管内部的场：

$ "Circulation" = (4 pi times 10^(-7) "nt/amp"^2) I $

$ B_"st. wire" = (2 times 10^(-7) "nt/amp"^2) I/r $

$ B_"solenoid" = (4 pi times 10^(-7) "nt/amp"^2) N I. $

这里 $I$ 必须用 ampere 量度、长度用 meter 量度，于是场 $B$ 按预期以 $"newtons"/("amp-m")$ 给出。你也许会纳闷：比例常数 $K$ 为什么会是 $2.00 times 10^(-7)$ nt/amp² 这么简单的数？答案在于我们在第 27 章选择单位时，把 ampere 定为每秒 $6.25 times 10^18$ 个元电荷。这使我们的电流单位与“绝对安培”一致——后者通常是通过取 $K$ _恰为_ $2 times 10^(-7)$ 并做一次与这里所述类似的实验来确定的。

回顾本章及前几章的内容，你会意识到，迄今我们处理的是静止电荷产生的电场和稳定电流产生的磁场，这类场不随时间变化。下一章我们将再次回到实验，看看电场和磁场随时间变化时会发生什么。

// FIG 30-29: 线条图（长螺线管纵剖面：上下两排线圈截面，外部与内部磁感线；虚线矩形回路一边在管内长 l，一边在管外），印刷页 p.564 顶部通栏；原书图题全文：30-29 To find the magnetic field inside a long solenoid, we take the circulation around a rectangle, one side of which is inside the coil and the other outside.
// 图来源：CeTZ 重绘
#fig("30-29", fig-30-29())[为求长螺线管内部的磁场，我们沿一个矩形取环流，矩形的一边在线圈内、另一边在线圈外。]

// FIG 30-30a: 照片（"current balance" 装置：矩形线圈架在支点上，一端为小方框电流元件，另一端挂砝码），印刷页 p.564 右栏下部；原书图题全文：30-30a One form of the "current balance" which can be used to determine absolute units for the magnetic field, B.
// 图来源：扫描裁剪 p.564
#fig("30-30a", image("/books/pssc-physics-2e/figures/fig30-30a.png", width: 100%))[可用来确定磁场 $B$ 绝对单位的一种“电流天平”。]

// FIG 30-30b: 线条电路图（线圈经可变电阻、安培计接电流源；下方 "loop" 支路含短电流元件 l'、电流 I' 与可变电阻），印刷页 p.565 顶部通栏；原书该图题无图号前缀，正文作 Fig. 30-30(b)；原书图题全文：The far end of the current balance, carrying the short current element I'l', is in the center of the solenoid where the magnetic field is uniform. Short pieces of string of known mass are hung on the near end to balance the magnetic force on the current element.
// 图来源：CeTZ 重绘
#fig("30-30b", fig-30-30b())[电流天平的远端载有短电流元件 $I' l'$，位于螺线管中心磁场均匀之处。近端挂上已知质量的短线，以平衡电流元件所受的磁力。]

// FIG 30-30c: 照片（实验电路连接：左为安培计，中为螺线管，导线与接线柱），印刷页 p.565 底部通栏；原书该图题无图号前缀，正文作 Fig. 30-30(c)；原书图题全文：The circuit connections for the experiment.
// 图来源：扫描裁剪 p.565
#fig("30-30c", image("/books/pssc-physics-2e/figures/fig30-30c.png", width: 100%))[实验的电路接线。]

// p.566 章末栏目：FOR HOME, DESK, AND LAB（习题 1–34 跨 p.566–570；p.567–570 页眉均为 FOR HOME, DESK, AND LAB，章末无独立 Problems 标题，习题全部并入本栏目）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[家庭、书桌与实验室]]]

  + #short-problem("30-2")[若把一根载有电流的长直导线平放在纸上，并在纸上撒铁屑，你预期铁屑会怎样？（§2。）]

  + #short-problem("30-2")[磁感线有起点和终点吗？（§2。）]

  + #short-problem("30-2")[正电荷朝你迎面运动时产生的磁场方向如何？负电荷朝你运动呢？（§2。）]

  + #short-problem("30-3")[两只相同的线圈通有相等电流，具有共同中心且互相垂直。它们产生的场的大小，与其中单独一只线圈产生的场相比如何？（§3。）]

  + #short-problem("30-3")[载流导线产生的磁场如何依赖于电流的大小？（§3。）]

  + 一个水平的匀强磁场 $arrow(bold(B))$ 垂直于地磁场的水平分量 $arrow(bold(B))_e$，并指向东方。\
    #h(1em)\(a) 若 $B\/B_e = sqrt(3)$，罗盘针将指向何方？\
    （_注：_ 罗盘针在水平面内转动。）\
    #h(1em)\(b) 若罗盘针指向东北，此时 $B$ 的大小是多少？

  // p.567
  + 两个半径相等的圆形线圈互相垂直、具有共同中心（图 30-31）。若 $I_1 = 3.0$ amperes、$I_2 = 4.0$ amperes，中心 $O$ 处的磁场方向如何？
    // FIG 30-31: 线条图（两个互相垂直的等半径圆线圈共中心 O，各标电流 I₁、I₂ 与流向箭头），印刷页 p.567 左栏上部；原书图题全文：30-31 For Problem 7.
    // 图来源：CeTZ 重绘
    #fig("30-31", fig-30-31())[第 7 题用图。]

  + 假设两个线圈固定成互相垂直，你可以让电流以任一方向通过任一线圈。若线圈接通时总有 2 amps 的电流流过，忽略地磁场，你能产生多少种不同的磁场？

  + #short-problem("30-4")[电荷以什么方向穿过磁场时不会受到力？（§4。）]

  + #short-problem("30-4")[假设一根导线中的电流从左向右穿过一个方向朝向你的磁场。导线所受磁力指向何方？（§4。）]

  + #short-problem("30-4")[一根长 0.20 meter 的导线载有 3.0 amps 的电流，置于强度为 5.0 newtons/amp-m 的匀强磁场中，与场成 45° 角。导线所受力是多少？（§4。）]

  + 长螺线管内部的磁场均匀且平行于轴线。\
    #h(1em)\(a) 螺线管内部一根平行于轴线的载流导线所受力是多少？\
    #h(1em)\(b) 若螺线管内磁场 $B$ 为 $1.0 times 10^(-2)$ newton/amp-m，导线 $C D$ 长 2 cm，图 30-32 所示导线中通有 1.0 ampere 电流，它受力多少？\
    #h(1em)\(c) 应在天平另一端放多大质量 $m$，才能使它不倾斜？\
    #h(1em)\(d) 说明你如何把这套装置当作电流表使用。
    // FIG 30-32: 线条图（长螺线管纵剖面：左侧天平横杆一端挂质量 m，短导线段 C D 位于管内磁场 B 中，导线电流 I = 1 amp），印刷页 p.567 底部通栏；原书图题全文：30-32 For Problem 12.
    // 图来源：CeTZ 重绘
    #fig("30-32", fig-30-32())[第 12 题用图。]

  + \(a) 证明载有电流的方形线圈在磁场中总有使线圈平面垂直于磁场的取向趋势。\
    #h(1em)\(b) 在线圈处于这一位置时，磁力倾向于对线圈做什么？（提示：画一个侧视图。）

  // p.568
  + 在图 30-16 的动圈式电流表中，线圈所受磁力由一个扭簧平衡。也可以按图 30-33 所示，用一只小弹簧秤测量线圈所受的磁力。通过调节支承位置，可使不同电流下导体在磁场中保持同一位置。有一只这样的线圈，宽 4.0 cm、高 25 cm，由 100 匝绕成，重 2.4 newtons；弹簧秤量程为 0 至 5 newtons。\
    #h(1em)\(a) 如图所示支承在磁场中时，电流由 0 增至 0.5 ampere，弹簧秤读数由 2.4 变为 2.7 newtons。这只弹簧秤能测量的最大电流是多少？\
    #h(1em)\(b) 磁铁气隙中的磁场是多少？
    // FIG 30-33: 线条图（弹簧秤悬挂矩形线圈置于马蹄形磁铁 N、S 极间，线圈经导线接电池与安培计 A、锯齿电阻），印刷页 p.568 左栏上部；原书图题全文：30-33 For Problem 14.
    // 图来源：CeTZ 重绘
    #fig("30-33", fig-30-33())[第 14 题用图。]

  + #short-problem("30-5")[动圈式电流表中反抗磁力的力，如何依赖于表盘指针的转角？（§5。）]

  + #short-problem("30-5")[怎样使图 30-17 中线圈的转动方向反过来？（§5。）]

  + #short-problem("30-6")[若提高电子枪内的加速电势，图 30-18(b) 中圆的半径会怎样变化？（§6。）]

  + #short-problem("30-6")[运动电荷所受磁力取决于哪些因素？（§6。）]

  + 若质子与电子都垂直于同一磁场、沿半径相同的圆运动，它们的动量相比如何？

  + 质谱仪分离轻元素的同位素更容易，还是分离重元素的同位素更容易？

  + 一束动能为 $E_k$ 的质子，沿与束流方向成直角的方向射入匀强磁场 $arrow(bold(B))$ 区域。\
    #h(1em)\(a) 用磁场强度表示由此产生的圆周运动的半径和周期。\
    #h(1em)\(b) 若入射能量增为四倍，你对 (a) 的答案会怎样变化？\
    #h(1em)\(c) 把能量为 $4.60 times 10^5$ 电子伏特的质子注入一台质子同步加速器，其中磁场强度为 $2.10 times 10^(-2)$ newton/amp-m。计算圆周运动的周期和半径。

  + #short-problem("30-7")[经 180 volts 电势差加速的 α 粒子，其动能是多少？（§7。）]

  + 带电粒子先被匀强电场加速，再被磁场偏转。要通过这个实验确定粒子的质量，必须测量哪些量？

  + 把氦气通入图 30-21 所示的装置；装置装在可抽气以维持低压的腔室中，于是产生 $"He"^+$ 和 $"He"^(++)$ 离子。这两种离子在无场时束流位置下方的屏上形成两个斑点。磁铁面为 3.0 cm × 1.5 cm，面中心距屏 10 cm，磁场强度为 $1.5 times 10^(-2)$ newton/amp-m。\
    #h(1em)\(a) 计算每种离子在磁场中那段路径的圆弧半径。\
    #h(1em)\(b) 按比例作图，确定每个斑点在屏上的位置。\
    #h(1em)\(c) 若一个 $"He"^(++)$ 离子/* p.569 */在电场中获得一个电子，它的路径会怎样？定性描述。\
    #h(1em)\(d) 若一个 $"He"^(++)$ 离子在磁场中获得一个电子，它的路径会怎样？定性描述。

  + 给两块大而平行的竖直金属板充电，在玻璃面桌面上方建立与桌面平行的近匀强电场。两板相距 0.50 m，电势差为 20 kv。一个总质量 60 grams 的小干冰盘载着一只镀铜乒乓球，球带电荷 $2.2 times 10^(-8)$ coulomb。\
    #h(1em)\(a) 把球放在两板之间时，它所受的电力是多少？\
    #h(1em)\(b) 若沿垂直于电场线的方向轻推它一下，它的路径形状如何？\
    #h(1em)\(c) 即使在受限区域内，相当容易获得的最大磁场也只有 0.50 newton/amp-m。若你以每秒一 meter 的速率让干冰盘垂直穿过这样一个场，盘所受磁力是多少？

  + 一束单电荷离子进入这样一个空间区域：其中既有 $E = 1.0 times 10^3$ newton per coulomb 的匀强电场，又有 $B = 2.0 times 10^(-2)$ newton/amp-m 的匀强磁场。电场与磁场互相垂直，且都垂直于束流，使离子所受电力与磁力方向相反。那些_不偏转_地穿过这组正交电磁场的离子，速率是多少？

  + 让第 26 题中未偏转的离子通过一条狭缝，进入一个磁场为 $B = 0.09$ newton/amp-m、与运动方向垂直的区域。若离子是质量为 20 和 22 原子质量单位的氖离子的混合物，它们走过半圆后，在照相底片上的落点相距多远？

  + #short-problem("30-10")[一根载有电流 $I$ 的导线穿过边长 2 cm 的方形回路。绕这个方形的环流是多少？（用 $K$ 表示答案。）（§10。）]

  + #short-problem("30-10")[绕图 30-34 所示回路的环流是多少？（§10。）]
    // FIG 30-34: 线条图（矩形框内水平长直导线载流 I = 10 amps，导线穿过方框两次），印刷页 p.569 左栏上部；原书图题全文：30-34 For Problem 29.
    // 图来源：CeTZ 重绘
    #fig("30-34", fig-30-34())[第 29 题用图。]

  + #short-problem("30-11")[一根每厘米 10 匝、通有 5 amp 电流的长螺线管，其中心处的场是多少？（§11。）]

  + 两根很长的平行直导线，一根通 10 amperes、另一根通 20 amperes，相距 10 cm（图 30-35）。求图中 $P$、$Q$、$R$ 各点处 $arrow(bold(B))$ 的大小和方向。
    // FIG 30-35: 线条图（两条水平平行长直导线，上导线电流 I₁ = 10 amps 向右，下导线 I₂ = 20 amps 向右；竖直虚线穿过 P、Q、R，各段间距 5 cm），印刷页 p.569 右栏中部；原书图题全文：30-35 For Problem 31.
    // 图来源：CeTZ 重绘
    #fig("30-35", fig-30-35())[第 31 题用图。]

  + 一根载有 $I = 100$ amperes 电流的长直导线，垂直于强度为 $B = 1.0 times 10^(-3)$ newton/amp-m 的匀强磁场（图 30-36）。求导线周围半径 1 cm 的圆上 $P$、$Q$、$R$、$S$ 各点处合成磁场 $arrow(bold(B))$ 的强度和方向。
    // FIG 30-36: 线条图（竖直向上的匀强磁场 B = 10⁻³ newton/amp-meter；中部水平长直导线载流 I = 100 amps 指向纸内，周围画圆形磁感线，圆上标 P、Q、R、S，半径 1 cm），印刷页 p.569 右栏下部；原书图题全文：30-36 For Problem 32.
    // 图来源：CeTZ 重绘
    #fig("30-36", fig-30-36())[第 32 题用图。]

  // p.570
  + 假设有一束电子以速率 $v = 3.00 times 10^6$ m/sec 运动，载有 1.00 microampere 的电流。\
    #h(1em)\(a) 每秒有多少个电子通过某给定点？\
    #h(1em)\(b) 1.00 meter 长的电子束中有多少个电子？\
    #h(1em)\(c) 这束电子在 1.00 m 远处产生多大的磁场？\
    #h(1em)\(d) 若让电子束穿过 0.10 newton/amp-m 的场，1.00 meter 长电子束中所有电子所受的总力是多少？\
    #h(1em)\(e) 若假定每个电子受力相同，单个电子所受的力是多少？

  + 如图 30-37 所示，点 $A$ 距 3 股电流 $I_1$、$I_2$、$I_3$ 各 2 cm，三股电流都由垂直于纸面的长导线载送。\
    #h(1em)\(a) 若 $I_1 = I_2 = I_3 = 10$ amperes，且三股电流都指向纸面外，这些导线中的电流在 $A$ 点产生的磁场大小和方向如何？\
    #h(1em)\(b) 若 $I_1 = I_2 = I_3 = 10$ amperes，但 $I_2$ 指向纸面内、$I_1$ 和 $I_3$ 指向纸面外，这些导线中的电流在 $A$ 点产生的磁场大小和方向如何？
    // FIG 30-37: 线条图（点 A 位于中心，三条电流 I₁、I₂、I₃ 分别在其正上方 2 cm、左方 2 cm、右方 2 cm，均垂直纸面），印刷页 p.570 左栏下部；原书图题全文：30-37 For Problem 34.
    // 图来源：CeTZ 重绘
    #fig("30-37", fig-30-37())[第 34 题用图。]
]

=== 延伸阅读

这些推荐书目并不详尽，仅限于那些被认为特别有用、同时又容易找到的著作。

安德拉德（ANDRADE, E. N. DA C.），_《卢瑟福与原子的本性》（Rutherford and the Nature of the Atom）_。Doubleday Anchor，1964 年：Science Study Series。

比特（BITTER, FRANCIS），_《磁体——一位物理学家的成长》（Magnets—The Education of a Physicist）_。Doubleday Anchor，1959 年：Science Study Series。（第 2、3、5 章）

邦迪（BONDI, HERMANN），_《大宇宙》（The Universe at Large）_。Doubleday Anchor，1960 年：Science Study Series。解释磁场在太空中和地球大气中的作用，并提出地磁的可能来源。（第 8、12 章）

麦克唐纳（MACDONALD, D. K. C.），_《法拉第、麦克斯韦与开尔文》（Faraday, Maxwell and Kelvin）_。Doubleday Anchor，1964 年：Science Study Series。

皮尔斯（PIERCE, JOHN R.），_《电子与波》（Electrons and Waves）_。Doubleday Anchor，1964 年：Science Study Series。（第 4 章）

魏斯科普夫（WEISSKOPF, VICTOR F.），_《知识与惊奇》（Knowledge and Wonder）_。Doubleday Anchor，1963 年：Science Study Series。（第 3 章）

威尔逊（WILSON, ROBERT R.）与利陶尔（LITTAUER, RAPHAEL），_《加速器》（Accelerators）_。Doubleday Anchor，1960 年：Science Study Series。（第 5、6 章）

// p.571 章末科学家肖像页：五幅无编号肖像，原书仅以人名作图注，按出现顺序编为 30-38…30-42；图题照录人名。
// FIG 30-38: 照片（Michael Faraday 半身像，黑白半色调），印刷页 p.571 左上；原书图注全文：Michael Faraday.
// 图来源：扫描裁剪 p.571
#fig("30-38", image("/books/pssc-physics-2e/figures/fig30-38.png", width: 100%))[迈克尔·法拉第（Michael Faraday）]

// FIG 30-39: 照片（Heinrich Hertz 侧面半身像，黑白半色调），印刷页 p.571 右上；原书图注全文：Heinrich Hertz.
// 图来源：扫描裁剪 p.571
#fig("30-39", image("/books/pssc-physics-2e/figures/fig30-39.png", width: 100%))[海因里希·赫兹（Heinrich Hertz）]

// FIG 30-40: 照片（J. J. Thomson 坐姿正面像，黑白半色调），印刷页 p.571 右中；原书图注全文：J. J. Thomson.
// 图来源：扫描裁剪 p.571
#fig("30-40", image("/books/pssc-physics-2e/figures/fig30-40.png", width: 100%))[J. J. 汤姆孙（J. J. Thomson）]

// FIG 30-41: 照片（James Clerk Maxwell 坐于仪器旁的半身像，黑白半色调），印刷页 p.571 左下；原书图注全文：James Clerk Maxwell.
// 图来源：扫描裁剪 p.571
#fig("30-41", image("/books/pssc-physics-2e/figures/fig30-41.png", width: 100%))[詹姆斯·克拉克·麦克斯韦（James Clerk Maxwell）]

// FIG 30-42: 照片（Ernest Rutherford 侧面像，黑白半色调），印刷页 p.571 右下；原书图注全文：Ernest Rutherford.
// 图来源：扫描裁剪 p.571
#fig("30-42", image("/books/pssc-physics-2e/figures/fig30-42.png", width: 100%))[欧内斯特·卢瑟福（Ernest Rutherford）]

_迈克尔·法拉第_（1791–1867）是电学最伟大的先驱之一。他的发现包括电磁感应和电解定律。他强调了电场与磁场概念的重要意义。

_詹姆斯·克拉克·麦克斯韦_（1831–1879）在法拉第工作的基础上，建立了形式化的电磁理论。他提出：变化的电通量会产生与电流所产生的磁场等效的磁场。他的理论表明，电磁波的行为应当像光一样。

_海因里希·赫兹_（1857–1894）在麦克斯韦作出预言十七年后，证实了今天称为无线电波的存在。他用火花产生电磁波，并通过形成驻波证明了它们的波动性。

_J. J. 汤姆孙_（1856–1940）对电磁理论作出了进一步贡献，例如提出了电磁动量的概念。他证实了电子的存在，并表明电子必定是带负电的粒子，质量甚至远小于最轻的原子。他指出，电子是所有原子的构件之一。

_欧内斯特·卢瑟福_（1871–1937）及其学生所做的实验确定了 α 粒子的本性。随后他用这些粒子探索原子结构，建立了核模型。

（法拉第、麦克斯韦和汤姆孙的照片承蒙 British Information Services 提供。卢瑟福的照片取自 _British Scientists of the Twentieth Century_，1952 年，Routledge & Kegan Paul Limited。赫兹的照片承蒙 _Journal of Chemical Education_ 提供。）
