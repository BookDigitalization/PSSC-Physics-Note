// 第 31 章 — 电磁感应与电磁波（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch31.typ
// 英文原名：Electromagnetic Induction and Electromagnetic Waves
#import "/common/series-zh.typ": *
#import "/books/pssc-physics-2e/figures/ch31-figures.typ": *

= 电磁感应与电磁波

// 本章脚注原书用 * 编号（同 ch29 的处理）。
#set footnote(numbering: "*")

// p.572
== 感应电流

奥斯特发现电流总伴随着磁场之后，有几个人开始寻找一种"反向"效应：磁体能否产生电流？

假设你想做些实验，弄清磁体究竟能不能产生电流。你会怎么做？你也许把导线绕在磁体上，接到一只电流表上构成闭合回路，然后看看会发生什么。当发现表的读数始终为零时，你可能会换一块更大的磁体。失望之余，你又换上更灵敏的电表。或者，不用永磁体，而是让电流通过线圈来产生磁场。你还会在圈内放进一块软铁，做成电磁铁，从而获得更强的磁场。如果你把这些办法都试了一遍，那你就是踏着那位伟大的实验家迈克尔·法拉第（Michael Faraday）的足迹前行。不过，和法拉第一样，你不会看到电流表的指针有丝毫动静。

接着，你也许会想，关于带电粒子在磁场中运动的知识能不能给你一点线索。你还记得第 30 章讲过，磁场中电荷所受的力与电荷的速率成正比。所以静止的电荷不受力，不管磁场有多强。你马上就会得出结论：要想在磁场中的导线里得到电流，必须让导线_运动_起来！

在图 31-1 中，一根短短的直导线正在横过磁场向左移动。右手定则告诉我们导线中负电荷所受力的方向：力指向 $Q$。正电荷会被推向导线的近端，负电荷则被推向远端。当然，你不会指望出现什么彻底的电荷分离，因为静电斥力会与之抗衡。$P$ 附近的正电荷吸引 $Q$ 附近的负电荷，同时又把更多的正电荷从自己这一端斥开。这正是任何开路接上电池时发生的事情：电荷在导线两端积累起来。图 29-2 显示了这些电荷在静电计上的读数。

在图 31-2 中，回路已在磁场之外接通/* p.573 */，并接入一只电表以指示可能存在的电流。现在电荷可以沿回路流动了。电表会有读数吗？

如果你在实验室里真的做这个实验，你会有相当把握地看到电表指针偏转。这一次你的期望建立在已有知识之上，而不只是凭直觉。倘若什么也没看到，你可能又会换更大的磁体，或让导线在磁场中运动得更快，或换用更灵敏的电表。最终你一定会检测到电流！我们说，导线回路穿过磁场的运动在回路中_感应_出了电流。

// FIG 31-1: 照片（装置模型：短直导线在磁极 N/S 间向左移动，箭头标 v，导线两端标 P、Q 与 + 电荷），印刷页 p.573 左栏中部；原书图题全文：31-1 As the wire moves to the left across the field of the magnet, charges in the wire are pushed toward the two ends.
// 图来源：扫描裁剪 p.573
#fig("31-1", image("/books/pssc-physics-2e/figures/fig31-1.png", width: 100%))[当导线向左横过磁体的磁场时，导线中的电荷被推向两端。]

// FIG 31-2: 照片（装置模型：手拉导线框横过磁极 N/S，框内接电流表 A，箭头标 v 与 I），印刷页 p.573 左栏下部；原书图题全文：31-2 As the wire loop is pulled across the magnetic field by an external force, current is induced in the loop. Note that part of the loop is in a region of very weak field, well away from the magnet.
// 图来源：扫描裁剪 p.573
#fig("31-2", image("/books/pssc-physics-2e/figures/fig31-2.png", width: 100%))[当导线回路在外力作用下被拉过磁场时，回路中产生感应电流。注意，回路的一部分处在磁场极弱的区域，远离磁体。]

把回路的速度加倍，电流也随之加倍——这大概不会令你惊讶；如果你以同样的速率把回路向右而不是向左移动，电流方向反转，但大小不变；把磁体上下翻转也产生同样的效果，只是让感应电流反向。

== 相对运动

但是，假设你让导线回路和磁体以相同的速度一起运动（图 31-3）。你预期回路中会产生电流吗？

仔细想想这个问题，你会发现第 30 章根本没有谈到磁体的运动。你也许能对这个答案作出相当聪明的猜测，但在这个阶段那仅仅是猜测，必须通过实验来检验。结果是——没有感应电流。

由此你能得出什么结论？你当然可以认为，必须把磁体保持静止/* p.574 */才能得到感应电流。或者你也可能想试试图 31-4 所示的实验：让回路静止，移动磁体。如果你做了，你会发现：磁体向右移动、回路不动，与图 31-2 中回路向左移动、磁体不动，在回路中产生的是同样的电流。显然，真正起作用的只有相对运动。

// FIG 31-3: 照片（装置模型：磁铁与导线框以同速 v 一起移动，框内电流表 A 读数为零，标 I = 0），印刷页 p.573 右栏下部；原书图题全文：31-3 When magnet and loop move along together, no current is induced.
// 图来源：扫描裁剪 p.573
#fig("31-3", image("/books/pssc-physics-2e/figures/fig31-3.png", width: 100%))[当磁体与回路一起移动时，不会感应出电流。]

// FIG 31-4: 照片（装置模型：导线框静止，磁极 N/S 以速度 v 向右移动，框内电流表 A 与 I），印刷页 p.574 左栏上部；原书图题全文：31-4 With the magnet moving to the right at speed v and the loop stationary, the induced current is the same as with the loop moving to the left at speed v and the magnet stationary. Apparently it is the relative motion that counts.
// 图来源：扫描裁剪 p.574
#fig("31-4", image("/books/pssc-physics-2e/figures/fig31-4.png", width: 100%))[磁体以速度 $v$ 向右运动而回路静止时，回路中的感应电流与回路以速度 $v$ 向左运动而磁体静止时相同。显然，起作用的正是相对运动。]

你在力学学习中大概已经熟悉这个想法。你也许有过这样的经历：坐在红灯前停着的汽车里，忽然觉得自己正在缓缓向后溜车，过了一瞬才意识到，是旁边车道上慢慢向前开的卡车骗了你。假如你的车没有窗户，你能在车内做任何实验来判断车是在前进、后退还是静止吗？力学定律告诉你，任何动力学实验都无法察觉绝对静止或匀速运动。现在看来，电学和磁学的定律对"绝对"同样漠不关心。它们不会告诉你"是谁在动"。在一个参考系中成立的规律，在任何相对它作匀速运动的参考系中也同样成立。物理定律拒绝对某个参考系另眼相看——在阿尔伯特·爱因斯坦（Albert Einstein）手中，这一点成了狭义相对论的基石。

// FIG 31-5: 照片（装置模型：小导线框整个处于磁极 N/S 间的均匀场内，框上标 R、Q、S、P 与电流表 A），印刷页 p.574 右栏下部；原书图题全文：31-5 When the whole loop is in a uniform magnetic field, the motion induces no current.
// 图来源：扫描裁剪 p.574
#fig("31-5", image("/books/pssc-physics-2e/figures/fig31-5.png", width: 100%))[当整个回路处于匀强磁场中时，这种运动不会感应出电流。]

== 磁通量的变化

读上一节时，你多次遇到"移动磁体"这个说法。如果不提作为场源的磁体，只用磁场的语言，该怎样表达同一件事呢？让我们再做几个关于感应电流的实验，从中寻找线索。假设我们重做回路在磁场中运动的实验，但改用一个非常小的回路，小到在整个运动过程中它始终处于匀强磁场区域（图 31-5）。只有当回路的一部分靠近磁体边缘、那里磁场变弱时，我们才看到电表指针有所动作。这是不是一个提示？是不是电路的某一部分磁场必须_变化_才行？

我们既不移动电路，也不移动磁体，就能检验这个假设。利用电磁铁（图 31-6），我们可以通过改变线圈中的电流来改变磁场。当我们合上开关、让线圈中通入电流时，回路中会短暂地产生感应电流/* p.575 */；当我们断开开关、让线圈中的电流停止时，回路中又会产生电流，但方向相反。#footnote[从历史上看，正是通过这类实验，迈克尔·法拉第于 1831 年在英国、约瑟夫·亨利（Joseph Henry，当时在纽约州奥尔巴尼的一所男校任教）也独立地发现了感应电流。]看来，"感应电流与变化的磁场有关"这一线索已经把我们引上了正确的道路。

// FIG 31-6: 照片（装置：C 形电磁铁带线圈，导线 I 接开关；极间放带电流表 A 的导线框），印刷页 p.575 左栏中部；原书图题全文：31-6 Current can be induced in a stationary loop by changing the magnetic field of the electromagnet.
// 图来源：扫描裁剪 p.575
#fig("31-6", image("/books/pssc-physics-2e/figures/fig31-6.png", width: 100%))[改变电磁铁的磁场，可以在静止的回路中感应出电流。]

// FIG 31-7: 照片（装置：同一电磁铁，大导线框套在极外、导线本身处于极弱场区，串接电流表），印刷页 p.575 左栏下部；原书图题全文：31-7 Current can be induced in a stationary loop when the magnetic field changes, even though the wire itself is in a region of very weak field.
// 图来源：扫描裁剪 p.575
#fig("31-7", image("/books/pssc-physics-2e/figures/fig31-7.png", width: 100%))[即使导线本身处于磁场极弱的区域，只要磁场变化，静止的回路中也能感应出电流。]

把最后这套装置稍作改动，就得到图 31-7。这里我们使用一个足够大的回路，导线没有任何一段处在电磁铁两极之间，全部导线都在磁场几乎为零的区域。但当我们合上开关时，电流表的指针还是跳了一下。可见感应电流确实似乎取决于变化的磁场，但并不要求导线本身处于磁场的强区。真正重要的，似乎是穿过电路闭合回路的磁场"总量"发生了变化。

怎样用一个能适用于我们讨论过的所有情形（图 31-2 至图 31-7）的方式来描述穿过电路回路的磁场"总量"呢？诚然，磁场强度 $B$ 是磁场"总量"的一个重要量度，但它只描述每一点的强弱。磁场分布在一片面积上，我们必须考虑穿过回路所围面积的总磁场。我们将定义一个新的量——_磁通量_ $phi_B$——来量度穿过给定面积的磁场总量。对于匀强磁场，只要该面积与磁场垂直，磁通量就等于场强乘以面积［图 31-8(a)］。如果面积倾斜了一个角度，使磁场不是径直穿过它，那么穿过它的磁场就较少［图 31-8(b)］。例如，若一个面积与磁感线平行，就没有磁场穿过它。只有磁场中垂直于给定面积的分量，才把磁场带过该面积。于是，我们把穿过该面积的磁通量定义为

$ phi_B = bold(B)_(perp) A. $

$bold(B)$ 在面积 $A$ 上不均匀的一般情形，见栏目框。

// BOX：原书 p.576 右栏带框栏目（p.575 "treated in the box" 所指），标题为小型大写字母；数字版用 #sidebar 呈现（ch05/ch24 先例）。
#sidebar[
  #align(center)[#smallcaps[磁通量]]

  当 $bold(B)$ 场在回路面积上不均匀时，用 $phi_B = bold(B)_(perp) A$ 来定义穿过电路回路的磁通量就不完整了。对于不均匀的情形，合理的做法是对回路所围面积上的 $bold(B)_(perp)$ 取某种适当的平均值。为求出这样的平均值，我们用一张由面积为 $Delta A$ 的小回路组成的网格覆盖这块所围面积，每个小回路选得足够小，使得 $bold(B)_(perp)$ 在其中可以看作均匀的（图 31-9）。于是总磁通量就是所有小回路的磁通量贡献之和，即

  $ phi_B = sum(bold(B)_(perp) Delta A) $

  对回路所围的全部 $Delta A$ 求和。可以证明，只要 $Delta A$ 选得足够小，这种磁通量之和与网格的画法无关。
]

有了这个新概念，我们现在尝试作一个普遍的表述：要在电路中得到感应电流，穿过电路的磁通量必须发生变化。

让我们检验这一表述，看看它如何适用于每一种情形：

在图 31-2 中，回路有一部分处在磁场/* p.576 */之外。当回路向左移动时，回路在磁场中的有效面积减小，穿过回路的磁通量越来越少，于是产生感应电流。

对图 31-4 的分析与图 31-2 相同。谁在运动无关紧要；感应电流来自穿过回路的磁通量的变化。

// FIG 31-8a: 立体线条图（磁极 N/S 间平放导线框，标 area A 与 circuit PQRS），印刷页 p.576 左栏中部；原书图题全文：31-8a The magnetic flux φ_B through the circuit PQRS is the product of the field B times the area A of the circuit: φ_B = BA.
// 图来源：CeTZ 重绘
#fig("31-8a", fig-31-8a())[穿过电路 $P Q R S$ 的磁通量 $phi_B$ 等于磁场 $B$ 乘以电路面积 $A$：$phi_B = B A$。]

// FIG 31-8b: 立体线条图（导线框对磁场倾斜，有效面积为阴影 PQRS'），印刷页 p.576 左栏下部；原书图题全文：31-8b When the circuit PQRS is oblique to the magnetic field, it intercepts less magnetic flux. The effective area A is now the shaded area PQRS'.
// 图来源：CeTZ 重绘
#fig("31-8b", fig-31-8b())[当电路 $P Q R S$ 相对磁场倾斜时，它截获的磁通量较少。有效面积 $A$ 现在是阴影部分 $P Q R S'$。]

// FIG 31-9: 立体线条图（大扁平导线框罩在磁极区上方，两极间强场区画阴影），印刷页 p.576 右栏上部；原书图题全文：31-9 When the magnetic field is not uniform over the circuit, we consider the circuit as divided into a network of little loops. Each loop of the net is small enough so that it may be considered as being in a uniform field, and we can use our definition of flux. The flux through the whole circuit is defined as the sum of the fluxes through the separate loops of the net. The magnetic field is strong in the region between the poles and falls off rapidly outside this region. Hence, the major contribution to the flux comes from the region between the poles (shown shaded).
// 图来源：CeTZ 重绘
#fig("31-9", fig-31-9())[当磁场在电路上分布不均匀时，我们把电路看作划分为一张由小回路组成的网格。网格中的每个回路都足够小，可以认为它处于匀强磁场中，于是我们可以使用磁通量的定义。穿过整个电路的磁通量定义为穿过网格各单个回路的磁通量之和。两极之间的磁场很强，在该区域之外迅速衰减。因此，对磁通量的主要贡献来自两极之间（图中阴影部分）。]

// p.577
在图 31-3 中，没有相对运动，穿过电路的磁通量不变；不产生感应电流。

在图 31-6 中，回路在磁场中的有效面积保持不变（没有运动）。当磁场变化时，穿过回路的磁通量随之变化；于是产生感应电流。

图 31-7 也是如此，尽管那里磁通密集（磁场很强）的区域只在回路中部附近，远离导线。若把这个回路放置得让一部分导线处于磁场的强区，回路所包围的磁通量就会减少，于是线圈中给定的电流变化所引起的穿过回路的磁通变化较小，感应电流也较小。要看出在错位位置穿过回路的磁通量确实较少，不妨把电磁铁想象成：给定线圈电流就提供给定的磁通量。这样，在错位位置，原先穿过回路的一部分磁通现在落到了回路之外。事实上，如果把回路平移自身宽度的一半，使一根导线恰好沿电磁铁端面的正中间通过，那么它所包围的磁通量就只有原来的一半。（顺便说一句，如果在平移过程中让电磁铁一直通着电，你会看到电流表指针抖动一下。）

现在再来看几种新的情形：

在图 31-10 中，由弹簧构成的回路所处磁场是匀强的。当让回路收缩时，穿过它的磁通量减小，于是产生感应电流。

在图 31-11(a) 中，回路完全处于匀强磁场中，与图 31-5 一样，但磁通量是通过让回路绕一条水平轴转动来改变的。有效面积 $A$［见图 31-8(b)］现在就是回路在水平面上的投影。当回路转出水平面时，穿过它的磁通量减/* p.578 */小，回路中沿图示方向产生感应电流。当回路转过 90° 时，穿过它的磁通量降为零［图 31-11(b)］。继续转动时，磁通量又开始增加。从磁体（以及读者）的角度看，这仍和先前一样是_向下_穿过回路的磁通量；但从骑在回路上的人的角度看，磁通量的方向相反。因此磁通量的变化与之前同号，回路中感应电流的方向仍然不变。但当回路转过 180° 时，它的平面又回到水平，穿过它的磁通量达到最大，因而磁通量的变化率瞬间为零。再继续转动［图 31-11(c)］，磁通量减小，于是产生方向相反的感应电流。我们刚才描述的，正是一台简单的交流发电机。为整座城市供电的大型发电机，工作原理与此相同。

把这类表面上各不相同的情形用磁通量概念统一起来加以描述的功劳，应当归于迈克尔·法拉第。他不仅是一位足智多谋的仪器制作家和实验家，而且富有创造性的想象力，能看出许多截然不同的实验结果都可以用一条普遍原理来解释。

// FIG 31-10: 照片（两幅并置：双手把张长的弹簧圈压扁；压扁后的弹簧圈放在磁极 N/S 间的台面上，导线接电流表 A），印刷页 p.577 下部通栏；原书图题全文：31-10 Current is induced by changing the area of the circuit. Here an extended spring is allowed to contract to a smaller area.
// 图来源：扫描裁剪 p.577
#fig("31-10", image("/books/pssc-physics-2e/figures/fig31-10.png", width: 100%))[改变电路面积即可产生感应电流。这里让一个拉伸开的弹簧收缩到较小的面积。]

// FIG 31-11a: 照片（装置模型：导线框在磁极 N/S 间绕水平轴旋转，标 R、Q、S、P 与电流表 A、I），印刷页 p.578 左栏上部；原书图题全文：31-11a Current is induced by changing the orientation of the circuit with respect to the magnetic field. As the loop rotates, the area of its projection on the horizontal plane changes.
// 图来源：扫描裁剪 p.578
#fig("31-11a", image("/books/pssc-physics-2e/figures/fig31-11a.png", width: 100%))[改变电路相对于磁场的取向即可产生感应电流。回路转动时，它在水平面上的投影面积随之改变。]

// FIG 31-11b: 照片（装置模型：同框转过 90° 竖立，电流表 A 与 I），印刷页 p.578 左栏中部；原书图题全文：31-11b The flux through the loop is now zero. The area of the loop's horizontal projection will start to increase as the loop rotates. However, from the point of view of someone riding on the loop, the direction of the field will now be in the opposite direction through the loop. Hence, the flux is still decreasing and the induced current is still in the same direction as before.
// 图来源：扫描裁剪 p.578
#fig("31-11b", image("/books/pssc-physics-2e/figures/fig31-11b.png", width: 100%))[此时穿过回路的磁通量为零。回路继续转动时，其水平投影面积将开始增大。然而，从骑在回路上的人的角度看，此时磁场穿过回路的方向已经相反。因此磁通量仍在减小，感应电流的方向仍与之前相同。]

// FIG 31-11c: 照片（装置模型：框转过 180° 倒置，电流表 A 与 I），印刷页 p.578 右栏上部；原书图题全文：31-11c The situation is now the same as in (a) except that the loop now is upside down. As viewed from the outside, the current will flow in the same direction as in (a), but the ammeter will register a current in the opposite direction.
// 图来源：扫描裁剪 p.578
#fig("31-11c", image("/books/pssc-physics-2e/figures/fig31-11c.png", width: 100%))[现在情形与 (a) 相同，只是回路倒置了。从外部看，电流流动方向与 (a) 相同，但电流表指示的电流方向相反。]

// p.579
== 感应电动势

如果我们试图把感应电流与磁通量变化之间的关系定量化，就会发现还涉及其他变量。若改用尺寸不同或材料不同的导线，电流也随之改变。把导线断开，电流就停止。电流的表现与电路中放着一节电池、而不是有变化的磁通量穿过电路时完全一样。对于由电池供电、但断开的电路，电流表读数为零，而静电计则指示断口两端的电势差等于电池的 EMF。这促使我们试着分析图 31-2 的情形，看看给定的运动对应的不是确定的电流，而是确定的 EMF。我们将设法把这个 EMF 与磁通量的变化率联系起来。我们得到的关系，放到"新"情形中经受实验检验时，将被发现普遍成立，无论磁通量变化是如何引起的。

在图 31-2 中，假设回路以速度 $arrow(v)$ 向左匀速穿过磁场 $arrow(bold(B))$，在回路中感应出如图所示的电流 $I$。那么，正如你在 §30-4 中所学，磁场作用在这段长为 $l$ 的导线上的力为

$ F_("magnetic") = I l B. $

如果你用一下右手定则，就会看到这个力指向右方，有阻止运动的趋势。要使回路保持匀速，这个磁力必须被一个大小相等、方向向左的力 $F$ 所平衡；图中那只手提供的正是这个力。它把回路向左拉，因而做功。在时间间隔 $Delta t$ 内，它把回路拉动距离 $v Delta t$，所做的功为 $W = F v Delta t$。但由于

$ F = -F_("magnetic") = - I l B, $

因此，所做的功用电学和磁学的量来表示就是

$ W = - I l B v Delta t. $

这份功提供了驱动电流绕回路流动所需的能量。驱动一个电荷绕行回路所需的每单位电荷能量，正是我们称之为 $cal(E)$ 的 EMF。在时间 $Delta t$ 内通过电路任一点的电荷量为 $I Delta t$，因此推动这些电荷所需的总能量为 $cal(E) I Delta t$。若把它与拉回路所做的功相等，就得到

$ cal(E) I Delta t = - I l B v Delta t $

$ "or" quad cal(E) Delta t = - l B v Delta t. $

方程中 $I$ 的消失很重要，因为它告诉我们：导线的长度、场强和速率直接关联的是感应 EMF，而不是电流。为什么我们没有把 $Delta t$ 也消掉呢？因为长度 $l$ 移动距离 $v Delta t$ 时扫过的面积为 $l v Delta t$，因此磁通量的变化为：

$ Delta phi_B = B l v Delta t. $

把它代入前一方程的右边，解出感应 EMF：

$ cal(E) = - (Delta phi_B)/(Delta t). $

我们看到，感应 EMF 与磁通量的变化率成正比。比例常数恰好为一，这是由于在 §30-4 中对磁场强度单位的选择。

== 感应电动势的方向

最后一个方程中的负号意味着什么？在推理过程中，我们一定在什么地方默认了磁通量正负的含义，只是没有明说。在把 $+ B l v Delta t$ 认作磁通量变化时，我们一定引入了某种磁通量的符号约定。不过，与其逐一分析 $B$、$v$ 和 $Delta t$ 取正值或负值各是什么意思，不如借助能量守恒原理来理解这个负号。

回路中的感应电流会产生磁场，从而产生穿过回路的磁通量。这个磁通量必须反抗最初引起 EMF 的磁通量变化。因为若不如此——假如感应电流建立起_有助于_总磁通量变化的磁通量，那么 EMF 就会增大，导致电流增大，进而磁通量增大，又使 EMF 增大，如此循环——而整个过程无需消耗任何能量。感应 EMF 的这一性质/* p.580 */，是德国物理学家 H. F. 楞次（H. F. Lenz）在俄国工作时发现的。实际上，楞次定律让能量守恒对感应电流加以限制。感应电流所做的一切功，都必须由引起磁通量变化的那个力来做：在图 31-2 中是那只手，在为你的城镇供电的发电站里则是汽轮机。

== 变化磁通量周围的电场

如果把 §31-4 的电磁感应方程改写成"场"的语言而不是 EMF 的语言，我们就能对它获得更充分的理解。这种场的描述要归功于詹姆斯·克拉克·麦克斯韦（James Clerk Maxwell），他还引入了另一条场的关系式（将在 §31-7 讨论），从而首次预言了电磁波。

我们从这样一个观察开始这串思路：电流周围的磁感线总是闭合的，它们不在任何地方起始或终止。事实上，很长的直导线中电流所产生的磁感线，是围绕导线的完美圆形。另一方面，第 28 章描述的电场线起于正电荷、止于负电荷。电场线有没有可能也形成闭合的回路呢？

为了回答这个问题，我们考虑一个半径为 $r$ 的圆形导线回路，沿其轴线有变化的磁通量（图 31-12）。感应定律告诉我们：只要穿过回路的磁通量发生变化，回路中就会感应出 EMF。导线中会有感应电流流过，这意味着电荷被驱动着绕行回路。这些电荷必定受到一个净力，驱动它们绕电路运动——例如提供导线发热所消耗的能量。这个按单位元电荷度量的力，正是我们要找的电场。在这个十分对称的例子中，圆环的任何一部分都与其他部分毫无区别，因此电场在回路各处的大小必定相同，并且沿导线方向。

我们可以由感应定律求出 $E$ 的大小。在第 28 章中，EMF 定义为每元电荷所做的功；在这里就是绕行整个电路一周（路程 $2 pi r$）所做的功。于是每元电荷所做的功与每元电荷所受的力由关系式 $cal(E) = 2 pi r E$ 相联系。用磁通量变化率来表示，我们得到

$ 2 pi r E = - (Delta phi_B)/(Delta t). $

// FIG 31-12: 立体喷修示意图（圆形导线环绕着带阴影的圆柱，柱顶标 Δφ_B 下箭头，环上沿导线标 E 箭头与半径 r），印刷页 p.580 右栏上部；原书图题全文：31-12 When the flux changes through the shaded area, the magnitude of the electric field that circles around it must be the same everywhere along the wire. Therefore the energy per elementary charge received by a charge pushed all the way around the wire is 2πrE.
// 图来源：CeTZ 重绘
#fig("31-12", fig-31-12())[当穿过阴影面积的磁通量变化时，环绕它的电场在导线各处的大小必定相同。因此，被推着绕导线一整圈的电荷所获得的每元电荷能量为 $2 pi r E$。]

// FIG 31-13: 立体喷修示意图（同一圆柱与 Δφ_B，但无导线，只有三层圆形电场线，标 E 与 r，图中注 E = Δφ_B/2πr），印刷页 p.580 右栏中部；原书图题全文：31-13 The induced electric field around a changing magnetic flux runs around in circles. Its magnitude varies inversely with the distance.
// 图来源：CeTZ 重绘
#fig("31-13", fig-31-13())[变化磁通量周围的感应电场沿圆周绕行，其大小随距离成反比。]

// p.581
我们看到，在半径为 $r$ 的圆周上电场的大小确实恒定，正如我们所预期。但我们也看到，若有一个半径更大的导线回路，在更大半径处的 $E$ 场必定按比例变小，因为场强乘以圆周长必须始终等于磁通量变化率的负值。

但在第 28 章中，定义电场是为了描述每单位电荷所受的力，而不管那里是否真的有电荷。麦克斯韦指出，无论是否存在实际的电路，感应定律都应当成立：围绕一个磁通量变化的圆柱体的 $E$ 线，在空无一物的空间中同样存在，如图 31-13 所示。这个场是否真的存在，可以用不受导线回路约束的带电粒子作实验检验。有一种现代高能加速机器——电子感应加速器（betatron）——正是利用这种圆形电场把单个带电粒子加速到很高能量。在这台机器中，真空环形室里的电子绕着变化的磁通量越转越快（图 31-14）。它们加速的方式，恰恰如我们根据电磁感应所产生的电场的作用所预言的那样/* p.582 */。

// FIG 31-14: 线条图（betatron 示意：中央立柱与外圈环形磁铁段，中部环形真空室），印刷页 p.581 下部通栏；原书图题全文：31-14 A schematic diagram of a betatron. The changing flux in the center produces an electric field which accelerates electrons. The electrons are made to move in circular paths by the outer ring of magnets. We correctly predict the paths from the local magnetic field for deflection and from the induced electric field giving the acceleration along the path.
// 图来源：CeTZ 重绘
#fig("31-14", fig-31-14())[电子感应加速器的示意图。中心变化的磁通量产生电场，使电子加速。外围的磁环使电子沿圆形路径运动。我们由局部磁场决定偏转、由感应电场决定沿路径的加速，可以正确预言电子的轨迹。]

// FIG 31-15: 线条图（四幅 (a)(b)(c)(d)：感应电场矢量 E⃗ 沿环形路径的分布；(a) 圆路径环绕减小中的磁通，(b) 不对心，(c) 非圆路径，(d) 不共面；(a)(d) 含带 Δφ_B 的阴影圆柱），印刷页 p.582 上部通栏；原书图题全文：31-15 The circulation law for the induced electric field around a changing magnetic flux. Divide the path into small segments. For each one take the component of E along the segment times the length of that segment. The sum of the contributions along the entire path is the circulation of E, or the induced EMF, and equals minus the rate of change of magnetic flux through the region bounded by the path, no matter what the shape of the path. In (a) the path is circular and is centered around a region of decreasing magnetic flux, as in Fig. 31-12. When viewed from directly above, the electric field vectors have the same length at every point on the path. In (b) the path is not centered around the changing flux, in (c) the path is not circular, and in (d) the path is not even in one plane. In these three cases the magnitude of E is not the same at every point on the path. Yet the circulation of E still equals minus the rate of change of the magnetic flux enclosed by the path.
// 图来源：CeTZ 重绘
#fig("31-15", fig-31-15())[变化磁通量周围感应电场的环流定律。把路径分成许多小段，对每一段取 $arrow(E)$ 沿该段的分量乘以该段长度。沿整个路径各贡献之和就是 $arrow(E)$ 的环流，即感应 EMF，它等于穿过该路径所围区域磁通量变化率的负值，无论路径形状如何。在 (a) 中，路径是圆形的，并环绕着一个磁通量正在减小的区域，如图 31-12。从正上方看，电场矢量在路径各点长度相同。在 (b) 中，路径并未以变化的磁通量为中心；在 (c) 中，路径不是圆形；在 (d) 中，路径甚至不在同一平面内。在这三种情形下，$arrow(E)$ 的大小在路径各点并不相同。然而 $arrow(E)$ 的环流仍等于路径所包围磁通量变化率的负值。]

我们只考虑了用"场"的语言描述感应定律的一个特殊而非常简单的例子。在一般情形下，当没有图 31-12 那样漂亮的对称性时，我们必须取 $arrow(E)$ 沿路径的分量，乘以该分量保持不变的那段路径长度，然后沿给定回路绕一周把这些贡献加起来。我们发现，所得 EMF 仍等于穿过回路所围区域磁通量变化率的负值。事实上，回路不必是圆形，甚至不必位于一个平面内；感应定律依然成立（图 31-15）。它是物理学的基本定律之一，常被称为电场的"环流定律"。

== 变化电通量周围的磁场

包围一个磁场变化圆柱体的电场（图 31-13），与包围电流的磁场［图 30-7(a)］非常相似。这两种情形的环流定律结果也十分相似，这也许并不令人意外。我们在 §30-10 中看到

$ 2 pi r B = 2 pi K I $

这就是 $arrow(bold(B))$ 的安培环流定律。把它与

$ 2 pi r E = - (Delta phi_B)/(Delta t), $ /* p.583 */

即 $arrow(E)$ 的环流定律相比较，见图 31-16(a) 和 31-16(b)。

// FIG 31-16a: 立体喷修示意图（竖直导线/针状电极通电流 I，周围画圆形磁场线，标 1/r），印刷页 p.583 左栏下部；原书图题全文：31-16a The magnetic field of an electric current circles the current, falling off in magnitude as 1/r.
// 图来源：CeTZ 重绘
#fig("31-16a", fig-31-16a())[电流的磁场环绕电流，其大小按 $1\/r$ 衰减。]

// FIG 31-16b: 立体喷修示意图（带阴影圆柱标 Δφ_B/Δt 下箭头，周围圆形电场线，标 1/r），印刷页 p.583 右栏上部；原书图题全文：31-16b Similarly the electric field around a changing magnetic flux circles the flux and falls off as 1/r far from the region of strong magnetic field.
// 图来源：CeTZ 重绘
#fig("31-16b", fig-31-16b())[同样，变化磁通量周围的电场环绕磁通量，在远离强磁场区域处按 $1\/r$ 衰减。]

// FIG 31-17: 立体喷修示意图（两幅 (a)(b)：长直导线中断接入两块平行圆板，电流 I 沿导线与板轴流动，导线周围画圆形磁场线标 B），印刷页 p.583 右栏中部；原书图题全文：31-17 (a) A long straight wire has been broken and two parallel circular plates have been connected into the current path. (b) While the current flows, charging the plates, there will be circular magnetic field lines around the wire.
// 图来源：CeTZ 重绘
#fig("31-17", fig-31-17())[(a) 一根长直导线被断开，在电路中接入两块平行的圆形极板。(b) 电流流动、给极板充电的过程中，导线周围会出现圆形磁感线。]

在第一种情形中，磁场 $arrow(bold(B))$ 环绕电流，若电流保持不变，其大小按 $1\/r$ 衰减；在第二种情形中，电场 $arrow(E)$ 环绕变化的磁通量，若磁通量变化率保持不变，其大小也按 $1\/r$ 衰减。只有沿回路轴线的箭头方向不同，这正如第二个方程中的负号所预期的。而且，这两个方程都只是更普遍定律的简单特例。例如，安培环流定律的一般形式告诉我们：$arrow(bold(B))$ 沿闭合路径的分量，乘以保持该分量的那段路径长度，再对整个回路求和，等于 $2 pi K$ 乘以穿过该回路所围表面的总电流。

但如果电流不是恒定的，会发生什么呢？我们考虑一根长直导线附近的磁场；这根导线已被断开，以便如图 31-17(a) 那样把两块相距很近的平行极板接入电流通路。我们可以把电路的其余部分放得很远，从而可以认为具有轴对称性；甚至把极板做成圆形，这样就能确定任何 $B$ 线都是圆形。导线中的电流会向极板输送电荷，在充电过/* p.584 */程中，导线周围应当出现如图 31-17(b) 所示的圆形 $B$ 线。在充电过程中的任一时刻，这个 $B$ 都应满足环流定律：

$ 2 pi r B = 2 pi K I $

其中 $I$ 是穿过由 $B$ 的圆形线所围表面的瞬时电流。但这里我们遇到了一个悖论！安培环流定律中并没有说回路所围的表面必须是平面。事实上，当只有一根很长的导线时，我们完全可以取一个杯状曲面（或任何以该回路为边界的其他形状），这对环流定律的表述毫无影响［图 31-18(a) 和 (b)］。然而，当电路中接入极板时，假设我们选取杯状曲面，让它穿过两极板之间的空隙——那里没有电荷流动，因而没有电流穿过该表面［图 31-18(c) 和 (d)］。可是那里确有 $arrow(bold(B))$ 场，所以环流 $(2 pi r B)$ 不为零。环流定律似乎失效了。我们遇到了一个真正的悖论。

// FIG 31-18: 线条图（四幅 (a)(b)(c)(d)：(a)(b) 长直导线穿过平面/杯形曲面，均围绕圆形磁场线标 B；(c)(d) 导线中断接入两块平行圆板，杯形曲面穿过板间，仍围绕磁场线 B），印刷页 p.584 底部通栏；原书图题全文：31-18 (a) and (b). Nothing in Ampère's circulation law (applied here to the field of a long, straight wire carrying a current) said that the surface bounded by the loop had to be plane. (c) and (d). Applying the same reasoning when parallel plates are in the circuit, however, leads to a genuine paradox.
// 图来源：CeTZ 重绘
#fig("31-18", fig-31-18())[(a) 和 (b)：安培环流定律（此处用于一根载流长直导线的场）中，并没有要求回路所围的表面必须是平面。(c) 和 (d)：当电路中接入平行极板时，同样的推理却导致一个真正的悖论。]

要解决这个难题，我们必须在两种做法中择其一：要么宣称 $arrow(bold(B))$ 的环流定律只对恒定电流成立，要么修改这一定律，使它也适用于电路中某处电荷积累的情形。我们将遵循麦克斯韦的做法，选择后者。

首先我们注意到，尽管两极板之间没有电流流过，但在充电开始后的任一时刻，极板之间都存在电场，其电场线从一块极板上的正电荷指向另一块极板上的负电荷。其次我们注意到，只要有电流流过，极板上的电荷数目就会发生变化，因而电场的强弱也会变化。如果我们像定义磁通量那样，把电通量 $phi_E$ 定义为场 $E$ 乘以 $arrow(E)$ 所垂直穿过的面积，就能把电场强弱的变化描述为电通量的变化。现在，倘若我们说这个变化的电通量在某种意义下等效于电流，就可以"挽救" $arrow(bold(B))$ 的环流定律。穿过我们回路所围杯状表面［图 31-18(d)］的，不是真实的电流，而是变化的电通量。

栏目框中说明了电通/* p.585 */量的变化如何与极板上电荷的变化相联系。我们在那里看到，当电流不恒定时，要使安培环流定律成立所需的总电流，等于真实电流 $I$ 与"等效电流" $1/(4 pi k) (Delta phi_E)/(Delta t)$ 之和，其中 $k$ 是库仑定律中的常量。对于穿过两极板之间的杯状表面，真实电流为零，而由变化电通量产生的"等效电流"则至关重要。于是，

$ 2 pi r B = (2 pi K)/(4 pi k) (Delta phi_E)/(Delta t) $

$ = 1/(9 times 10^16 "m"^2\/"sec"^2) (Delta phi_E)/(Delta t). $

麦克斯韦添上的这一项，其重要性与其说在于解决了悖论，不如说在于引导他预言了电磁波，并在实验证实之前许多年就断言：光不过是电磁辐射。

变化的电通量会产生磁场，这一事实一向很难用实验直接演示。即使在今天，电磁波的存在及其行为恰如麦克斯韦所预言，仍然是电流与变化电通量等效的最有说服力的证据。

// BOX：原书 p.585 通栏带框栏目（无标题），由正文 "In the box it is shown…" 引出，给出"等效电流"推导；数字版用 #sidebar 呈现（ch05/ch24 先例）。
#sidebar[
  要确切看出电通量与电荷如何相联系，有许多办法。其中最简单的一种是：设想一个带电 $Q$ 的小物体，在想象中用一个半径为 $r$ 的球面把它围住。沿半径径直向外的电场，其强度为

  $ E = k Q\/r^2. $

  球面面积为 $4 pi r^2$。因此，总的外向通量（场强乘以面积；此处面积处处与场垂直）为

  $ phi_E = 4 pi r^2 E = 4 pi k Q. $

  可见通量与半径无关；对于包围电荷 $Q$ 的所有球面都相同。因而电通量的变化率为：

  $ (Delta phi_E)/(Delta t) = 4 pi k (Delta Q)/(Delta t). $

  而 $Delta Q\/Delta t$ 正是为给物体充电而流入物体的电流。由于

  $ (Delta Q)/(Delta t) = 1/(4 pi k) (Delta phi_E)/(Delta t), $

  量 $1/(4 pi k) (Delta phi_E)/(Delta t)$ 在任一时刻的大小必定等于充电电流。在没有真实电流、只有变化电场的地方，它相当于一种"等效电流"。

  我们可以利用这个"等效电流"来修改平行极板接在长导线这一问题中 $arrow(bold(B))$ 的环流定律。在真实电流之外加上"等效电流"项，得到

  $ 2 pi r B = 2 pi K (I + (Delta Q)/(Delta t)) $

  $ = 2 pi K (I + 1/(4 pi k) (Delta phi_E)/(Delta t)). $

  在 §27-7 中我们求得 $k = 2.3 times 10^(-28) "newton-meter"^2\/("elem. ch.")^2$。既然我们现在知道一个元电荷等于 $1.6 times 10^(-19)$ coulombs，就不难确定用实用单位表示时

  $ k = (2.3 times 10^(-28))/(1.6 times 10^(-19))^2 = 9 times 10^9 "newton-meters"^2\/"coul"^2. $

  由 §30-11 我们知道

  $ K = 2 times 10^(-7) "newton"\/"amp"^2. $

  因此，"等效电流"对环流的贡献为

  $ (2 pi K)/(4 pi k) (Delta phi_E)/(Delta t) = (4 pi times 10^(-7) "nt"\/"amp"^2)/(4 pi (9 times 10^9 "nt-m"^2\/"coul"^2)) (Delta phi_E)/(Delta t) $

  $ = 1/(9 times 10^16 "m"^2\/"sec"^2) (Delta phi_E)/(Delta t). $
]

// p.586
// FIG 31-19: 线条图（两幅 (a)(b)：(a) 磁场 B⃗ 在 sharp boundary 左侧均匀、右侧为零，边界平行 y–z 平面以 v⃗ 向 +x 移动，x–y 平面矩形线圈标 l、L；(b) 感应电场在 x–z 平面产生变化电通量，感应磁场 B⃗′ 与原 B⃗ 同向），印刷页 p.586 左栏上部与中部；原书图题全文：31-19 (a) A region of space containing magnetic field B = constant to the left, and B = 0 to the right of a sharp boundary. The boundary, a plane parallel to the y-z plane, is assumed to move to the right with a velocity v. Magnetic flux through a rectangular loop in the x-y plane increases at a rate Blv, inducing an electric field in the left leg of the loop. (b) The induced electric field causes a changing electric flux in a rectangular loop in the x-z plane at the rate Elv, inducing a magnetic field B′ in the same direction as the original B.
// 图来源：CeTZ 重绘
#fig("31-19", fig-31-19())[(a) 一片空间区域，在清晰的边界左侧磁场 $B$ 为常量、右侧 $B = 0$。该边界是一个平行于 $y-z$ 平面的平面，假定它以速度 $arrow(v)$ 向右移动。$x-y$ 平面内矩形回路中的磁通量以速率 $B l v$ 增加，在回路左边那段导线上感应出电场。(b) 感应电场使 $x-z$ 平面内矩形回路中的电通量以速率 $E l v$ 变化，从而在与原 $arrow(bold(B))$ 相同的方向上感应出磁场 $arrow(bold(B))'$。]

== 电磁辐射的机制

借助这两条环流定律，我们可以推导出真空中电磁波的重要性质。首先必须把定律改写，使之适用于由直线段组成、而非对称圆形路径的回路。我们需要每个场在该点沿路径方向的分量；用它乘以该分量保持此特定值的那段路径长度，然后把回路所有各段的结果相加。于是，

$ cal(E) = sum E_l l = - (Delta phi_B)/(Delta t), $

$ sum B_l l = 1/(9 times 10^16 "m"^2\/"sec"^2) (Delta phi_E)/(Delta t), $

其中大写字母 sigma（$Sigma$）表示沿整个回路"求和"。（我们略去了普通电流项 $I$，因为在我们要考察的空间区域内没有运动电荷——实际上也没有静止电荷，因为那里根本没有任何物质。）麦克斯韦正是把这两条定律结合起来，预言了电磁波。如果我们_假定_空间中存在一个变化的场，再用环流定律考察会发生什么，就能从物理上理解他的论证。

我们考虑一个磁场 $arrow(bold(B))$：它在其存在的区域内是匀强的，但有一个陡峭的前沿或边界——在这个前沿右侧 $B = 0$，左侧 $B$ 为常量。假定"有场"与"无场"之间的这条边界以我们称为 $arrow(v)$ 的速度在空间中移动。图 31-19(a) 画出了这样一个磁场，它沿图中所示的 z 方向指向我们，其边界沿 x 方向向右移动。现在设想一个位于 x-y 平面内的矩形回路，它与 $arrow(bold(B))$ 垂直；回路在 y 方向的边长为 $l$，其长度 $L$ 大于边界在我们所考察的时间 $Delta t$ 内移动的距离。图中画出了时间间隔 $Delta t$ 开始的时刻，回路的一条边刚好位于场区内侧。那么，在时间 $Delta t$ 内，穿过回路的磁通量将增加

$ Delta phi_B = B v l Delta t. $

// p.587
这个表达式看起来很眼熟：事实上，它很像 §31-4 末尾附近的一个方程。诚然，那里我们处理的是真实的电路，而这里我们的回路是想象的；但我们已经发现，环流定律对想象回路与对真实导线回路同样成立。穿过回路所围表面有磁通量变化，因而有 EMF。如果我们看看是什么对所有的 $E_l l$ 之和作出贡献，就会注意到回路的右端很远，而沿整个回路绕行一周时，两条平行于 x 的边上的贡献会相互抵消。必定有某个地方存在 $arrow(E)$ 才能满足环流定律，而沿着回路后边那段、沿 y 方向向上的 $arrow(E)$ 恰好可以做到。我们可以由下式求出 $arrow(E)$ 的大小

$ (Delta phi_B)/(Delta t) = B v l = E l. $

因此，在回路左侧 $E = v B$。你能用楞次定律验证 $arrow(E)$ 是沿 y 方向_向上_而不是向下吗？

这个与 $arrow(bold(B))$ 垂直的电场，必定存在于 $arrow(bold(B))$ 运动前沿左侧的所有地方，因为要应用 $arrow(E)$ 的环流定律，我们可以取任何一部分在区域内、一部分在区域外的回路。因此，边界以速度 $arrow(v)$ 移动的场 $arrow(bold(B))$，总伴随着一个同时垂直于 $arrow(v)$ 和 $arrow(bold(B))$、大小为 $E = v B$ 的电场。但把 $B$ 与_电_通量变化联系起来的环流定律也必须满足。如果我们考虑 x-z 平面内的一个矩形回路，它与先前考虑的回路垂直，那么在时间 $Delta t$ 内穿过其表面的电通量发生变化，因而在回路周边某处出现感应磁场［图 31-19(b)］。完全仿照我们刚才用的论证，可得：

$ Delta phi_E = E v l Delta t $

以及

$ (Delta phi_E)/(Delta t) = E v l. $

如果把按第二条环流定律感应出的磁场称为 $arrow(bold(B))'$，那么可以推出：在 $arrow(E)$ 前进前沿之后的所有地方，必定存在一个与 $arrow(E)$ 垂直的场 $arrow(bold(B))'$，满足

$ B' = (E v)/(9 times 10^16 "m"^2\/"sec"^2). $

这个伴随 $arrow(E)$ 的 $arrow(bold(B))'$，与我们最初的那个 $arrow(bold(B))$ 方向相同。如果从这两个方程中消去 $E$，我们得到

$ B' = (v^2 B)/(9 times 10^16 "m"^2\/"sec"^2). $

迄今为止，我们对 $v$ 的大小还一无所言。现在我们看到，如果

$ v = 3 times 10^8 "m"\/"sec", $

那么 $B' = B$；简而言之，场 $arrow(bold(B))$ 维持着自身和一个不振荡的场 $arrow(E)$，整个构型以 $3 times 10^8$ m/sec 的速度向前传播，这个独特的速度称为 $c$。

为简单起见，我们考虑的是具有突变前沿的场。同样的论证也适用于一系列场强上升或下降的阶跃。时间 $Delta t$ 可以取得任意短，因而回路在场传播方向上的尺度也可以相应地取得很小；对于其中一个场的每一点增量（正或负），另一个场都有相应的增量，满足我们刚才针对从零突变到匀强场所详细展示的同一关系。因此，场的变化可以从一点到另一点连续进行，在空间中可以具有任意的形状；例如，场在空间中可以按正弦函数变化。在这样一个运动构型中的任何一点，任一时刻都有 $E = c B$，而场的图样以速度 $c$ 在空间中传播，这正是光速。从电场和磁场的环流定律得出的这一结论，使麦克斯韦断言："光本身（包括辐射热以及可能存在的其他辐射）是以波的形式传播的电磁扰动……"在麦克斯韦时代，还没有直接证据表明光或任何其他辐射具有电的性质。在这一预言二十多年之后，海因里希·赫兹（Heinrich Hertz）用显然是电学的装置产生了我们今天称为无线电波的辐射，并证明这些波确实以光速传播。于是麦克斯韦的理论得到了辉煌的证实。下一节我们将简要考察电磁辐射存在及其电学性质的证据。

// p.588
== 电磁辐射的证据；电磁波谱

// FIG 31-20: 线条漫画图（两幅 (a)(b)：(a) 观察者与匀速运动的点电荷 v⃗ 并排走，只看到径向 Coulomb 电场 E⃗；(b) 电荷从观察者身边掠过，除电场外还看到环绕的磁场 B⃗），印刷页 p.588 右栏上部；原书图题全文：31-20 (a) If we walk along beside a moving charge, we see only its Coulomb field. (b) If the charge moves past us, we also see a magnetic field in the same region.
// 图来源：CeTZ 重绘
#fig("31-20", fig-31-20())[(a) 如果我们与一个运动的电荷并肩行走，只看到它的库仑场。(b) 如果电荷从我们身边掠过，在同一区域我们还会看到磁场。]

一切电场和磁场都起源于电荷及其运动。在什么情况下我们应当预期这些场会从产生它们的带电粒子那里辐射出去呢？静止的电荷只有径向的库仑场，它随距离平方反比衰减，并不向外传播。匀速运动的电荷与静止的电荷其实没有区别（图 31-20）。如果我们与它并肩行走，我们看到的是静止的电荷，周围的场是库仑场。如果我们从它旁边走过，或者它从我们身边走过，它的电场仍然跟随着电荷。由于穿过任一区域的电通量发生变化，我们还会看到磁场。但这个磁场和库仑场一样，始终附着在运动电荷上。因此，匀速运动的电荷所带的电场和磁场并不离开它，不会辐射出去。

另一方面，如果我们加速一个电荷，那么在牛顿定律和电磁学定律适用的任何动力学参考系中，它都不可能保持静止。就在那一刻，我们才唯一有机会让一束相互垂直的电场和磁场脉冲向外传播。因此，要寻找电磁辐射，就应当寻找加速电荷发出的辐射。

让我们用实验来核查加速电荷时会发生什么。无线电发射台沿天线推送电荷，先是一个方向，然后另一个方向。这些电荷并非匀速运动，而是来回往复，先向一侧加速，再向另一侧加速。脱离天线传播出去的无线电波以 $3 times 10^8$ meters per second 的速率行进。显然，它们来自沿天线来回推送的电荷的加速运动。当我们让高速电子停在 X 射线管的靶上时，我们给它们一个迅速的反向加速度使之静止。X 射线从电荷被加速的区域辐射出去。测量 X 射线的传播速率，我们发现它同样是 $3 times 10^8$ meters per second。

在同步加速器中——这是一种把电子加速到高速的机器——能量极高的电子被偏转磁场强迫沿大轨道运行。环顾轨道四周，我们会看到有光发出。事实上，我们能把电子加速到的能量，实际上受到它们在偏转磁场加速时以光的形式辐射掉的能量所限制。我们尽可能快地从一台巨大的电振荡器输入能量，但当电子达到某一速率时，能量辐射出去的速度就跟我们供应的一样快。因此，普通可见光就是起源于带电粒子加速的电磁辐射。光速与麦克斯韦算出的电磁辐射速率恰好一致，这绝非偶然。我们提到的所有辐射都以 $3 times 10^8$ meters per second 传播；它们全都起源于电；它们全都是电磁辐射（图 31-21）。

// FIG 31-21: 坐标/频谱条带图（log 横轴 f in cycles/sec 10^4…10^20 与 λ in meters 10^4…10^-20，标注 radio waves、microwaves、infrared、visible、ultraviolet、x-rays、γ-rays 各波段；原书图题无图号前缀，正文 Fig. 31-21 的引用在本页右栏），印刷页 p.589 顶部通栏；原书图题全文：The electromagnetic spectrum: this is a continuous range of radiation spreading from gamma rays to radio waves. The descriptive names for sections of the spectrum are historical; they merely give a convenient classification according to the source of the radiation. The physical nature of radiation is the same throughout the whole range. In all sections it has the same speed, the same electromagnetic nature, and the only difference from one part of the spectrum to another is in frequency and wavelength. The regions with historical names overlap, but the names still give a hint of the common sources: radio waves and microwaves from electrons moving in conductors; infrared from hot objects; visible light from very hot objects; ultraviolet from arcs and gas discharges; X rays from electrons striking a target; gamma rays from nuclei of radioactive atoms.
// 图来源：CeTZ 重绘
#fig("31-21", fig-31-21())[电磁波谱：这是从 γ 射线一直延伸到无线电波的连续辐射范围。对波谱各段所用的描述性名称是历史形成的，只是按辐射来源作出的方便分类。在整个范围内，辐射的物理性质完全相同：各段都具有相同的速率、相同的电磁本性，波谱各部分之间唯一的区别在于频率和波长。这些带有历史名称的区域彼此重叠，但名称仍能提示其常见来源：无线电波和微波来自导体中运动的电子；红外线来自灼热物体；可见光来自极热的物体；紫外线来自电弧和气体放电；X 射线来自轰击靶的电子；γ 射线来自放射性原子的原子核。]

这些辐射具有共同的速率、都起源于加速电荷，这并不是我们掌握的唯一证据，说明它们具有电磁本性。还有别的证据把从 X 射线到无线电波的整个辐射波谱联系起来。如果我们以给定频率使带电粒子来回加速，那么从它们身上抖落出去的辐射电场和磁场就应当具有这个振荡频率。每一座无线电发射台都以确定的频率使电荷沿天线来回脉冲。它必定把这个频率赋予发出的无线电波。这些波中的振荡电场又应当以同样的频率驱动接收天线中的电荷来回运动。那些振荡电流真的存在吗？我们靠调谐接收机来检测无线电信/* p.589 */号；当把接收机调到发射机发出的完全相同的频率时，我们就接收到某一特定电台。振荡频率是由电磁辐射从发射机带到我们这里的。

利用各种电路和天线，我们可以制成发射机，发出频率从约 $10^4$ cycles per second 到约 $3 times 10^11$ cycles per second 的无线电波。所有这些电磁波都以光速传播。因此我们可以用第 30 页提到的干涉法，测量从约 30 千米直到毫米量级的波长。在长波端，这些波会绕过任何普通障碍物发生衍射；但随着频率升高，它们越来越像光：沿直线传播，并且像光一样明显地反射和折射。

即使在我们能产生的最高无线电频率下，电磁辐射的波长仍比可见光的最长波长长许多倍。两者之间则是热辐射区域。这种辐射由高温气体中相互碰撞的分子发出。分子的热运动涉及电荷的加速，因而发出频率高于人造尺度电路所能产生的电磁辐射。

在更高的温度下——例如在电弧和火花中——受到扰动的原子会发光：红外线、可见光，甚至紫外线。波谱的可见部分对应频率在 $4 times 10^14$ cycles per second 到 $8 times 10^14$ cycles per second 之间。这里早已超出我们能够直接测量频率的区域，但我们可以通过测量波长来辨认单一光谱色光的频率。这样，使用抽成真空的分光镜，我们就能求出原子发出的紫外辐射的频率，这些频率高达 $10^15$ cycles per second 的数倍。

对于微波、红外线、可见光，甚至也许紫外线，都可以制成特殊的强锁相源，称为微波激射器（maser，"m" 代表 microwaves）、红外激射器（irasers）或激光器（lasers）。它们的特殊性质已在 §18-3 中作过简要介绍。迄今它们总功率还相当小，但由于功率在频率和方向上高度集中，这些辐射对任何吸收物质都能产生相当惊人的效应。

原子除了发光，还会吸光。某一特定种类的原子只吸收某些非常确定的频率的光。这些大概就是原子中电子固有运动的频率。原子只对这几个频率"调谐"，只对以这些频率振荡的电场作出响应。我们无法像调谐自己搭建的振荡电路那样去调谐原子。但通过寻找合适的

// p.590
原子，我们也许能找到一种电子运动，它正好调谐在我们想要吸收光的频率范围内。

频率再高，我们就进入 X 射线区域。这里我们可以通过计算 X 射线管中高速电子撞击管内重金属靶时减速所需的时间，对预期频率作一个粗略估计。我们预期所产生的 X 射线的频率最高约等于这个时间的倒数。如果 X 射线的频率不太高，其波长就与原子大小相当。于是我们可以利用晶体中原子自然重复排列所形成的规则光栅间距来测量波长。此外，还有一些间接测量（其原理你将在第 33 章的讨论中弄懂），它们与由晶体光栅测波长算出的频率相符。这些间接测量可以推广到更高的频率，结果表明观测到的 X 射线频率，正是我们根据加速电荷停止时间的估计所预言的值。

最后，在极高的频率处，我们来到 γ 射线。它们在某些放射性衰变过程中自发发出。和光一样，它们以 $3 times 10^8$ m/sec 沿直线传播，不能被电场或磁场偏转。用来测定高 X 射线频率的那类测量表明，存在频率高达 $10^21$ cycles per second 的 γ 射线。

所有这些电磁辐射都携带能量。当它们被吸收时，吸收它们的物体会变热。这意味着，正如我们所预期的，电磁辐射只能在有能量供给的过程中发出。正如我们一开始所假定的，辐射的电场和磁场必定是在力使电荷加速时建立起来的。电磁辐射起源于加速电荷的证据，如今已压倒性地确凿。电磁辐射确实存在；它以光速传播；它起源于加速的电荷。

// p.590 起章末栏目：FOR HOME, DESK, AND LAB（习题 1–31 跨 p.590–593；章末无独立 Problems 标题，全部并入本 sidebar；带 * 的题用 #short-problem）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[家庭、书桌与实验室]]]

  + #short-problem("31-1")[如果导线沿相反方向运动，图 31-1 中所示电荷将位于何处？（§1。）]

  + #short-problem("31-1")[\(a) 图 31-2 回路侧边中的电荷所受（因穿越磁场运动而产生的）力朝哪个方向？\
    #h(1em)\(b) 这个力是否有助于推动电荷绕回路运动？（§1。）]

  + \(a) 完全从导线在磁场中运动时其中电荷所受力的观点，分析图 31-5 的情形，说明为什么没有感应电流。\
    #h(1em)\(b) 沿着这条思路继续论证，说明为什么当回路的一侧进入磁体边缘的较弱磁场时会产生感应电流。

  + #short-problem("31-3")[在图 31-5 中，若让磁体运动而回路保持静止，你预期会有感应电流吗？（§3。）]

  + #short-problem("31-3")[在图 31-11 中，导线回路转动时，\(a) 在什么取向感应电流最大，\
    #h(1em)\(b) 感应电流在什么时候反向？（§3。）]

  + #short-problem("31-3")[为什么让回路在匀强磁场中沿与自身平行的方向移动，无法在回路中感应出电流？（§3。）]

  + #short-problem("31-3")[一个面积为 $0.5 "m"^2$ 的导线回路处在 $2 times 10^(-2)$ newton/amp-m 的匀强磁场中。若回路平面与磁场垂直，穿过回路的磁通量是多少？（§3。）]

  + 一个长 4.0 cm、每厘米长度 10 匝的螺线管，当电流为 1.0 amp 时，管内的磁通量是多少？

  // p.591
  + #short-problem("31-4")[如果你以恒定速率拉动图 31-2 中的回路，若其电阻增大，你会觉得拉动更容易吗？（§4。）]

  + #short-problem("31-4")[把线圈从磁场中拉出，高速时还是低速时做功更多？（§4。）]

  + #short-problem("31-4")[一根长 5-cm 的导线以 10 m/sec 的速率横过 0.02 newton/amp-m 的磁场，感应出的 EMF 是多少？（§4。）]

  + #short-problem("31-4")[若穿过回路的磁通量以 0.5 newton-m/amp-sec 的速率变化，回路中感应出的 EMF 是多少？（§4。）]

  + 假设在图 31-2 中磁场强度为 0.5 newton/amp-m，$l$ 为 10 cm，回路电阻为 0.5 ohm，回路以 2 m/sec 的恒定速率移动。\
    #h(1em)\(a) 导线中产生的 EMF 是多少？\
    #h(1em)\(b) 电路中的电流是多少？\
    #h(1em)\(c) 作用在导线上的磁力是多少？

  + 图 30-17 是一台电动机的示意图。\
    #h(1em)\(a) 说明你如何利用同样的磁场与导线回路布置，制成一台在外电路中只产生单一方向电流的发电机。\
    #h(1em)\(b) 当换向器交换回路两端与外部电路导线之间的连接时，导线回路在磁场中应如何取向？

    // FIG 31-22: 线条电路图（整页宽框图：矩形导线回路 A–B–C–D，左方虚线轴 P₁，中部虚线轴 P₂，P₂ 处画旋转箭头，右边 B 点接至电磁铁 N 极；标 A、B、C、D、P₁、P₂），印刷页 p.591 左栏下部；原书图题全文：31-22 For Problem 15.
    // 图来源：CeTZ 重绘
    #fig("31-22", fig-31-22())[第 15 题用图。]

  + 图 31-22 所示的矩形导线回路处于匀强磁场中。\
    #h(1em)\(a) 当回路位于纸面内、_BC_ 绕 $P_1$ 轴转入纸面时，感应电流的方向是顺时针还是逆时针？绕 $P_2$ 呢？\
    #h(1em)\(b) 对给定的转动速率，回路绕 $P_1$ 与绕 $P_2$ 转动时的感应电流相比如何？\
    #h(1em)\(c) 对给定的转动速率，感应 EMF 与回路面积有怎样的关系？\
    #h(1em)\(d) 若磁场大小为 1.5 newtons/amp-m，_AB_ = 10 cm，_BC_ = 4 cm，回路以 19.1 转/秒（$120/(2 pi)$ rps）绕 $P_1$ 转动时，最大感应 EMF（以 volts 计）是多少？

    // FIG 31-23: 线条电路图（整页宽框图：细长 U 形导线，上边长 15 cm 标 A 端接电流表，下边距上端 2 cm 标 B 端；U 形可动导线 AB），印刷页 p.591 右栏下部；原书图题全文：31-23 For Problem 16.
    // 图来源：CeTZ 重绘
    #fig("31-23", fig-31-23())[第 16 题用图。]

  + 一个 U 形导线（图 31-23）上接有一根可动导线 _AB_。该装置处在垂直纸面向里的匀强磁场中。\
    #h(1em)\(a) 若磁场强度为 40 newtons/amp-m，当 _AB_ 处于图示位置并以 20 cm/sec 运动时，感应 EMF（以 volts 计）是多少？先由磁通量变化率计算，再由导线中元电荷所受磁力计算。\
    #h(1em)\(b) 当 _AB_ 距左端 5.0 cm、以 20 cm/sec 运动时，感应 EMF 是多少？以 10 cm/sec 呢？\
    #h(1em)\(c) 当 _AB_ 以 20 cm/sec 运动、感应电流为 2.0 amperes 时，能量以多大速率输入回路？\
    #h(1em)\(d) 若感应电流为 2.0 amperes，要以 20 cm/sec 移动 _AB_ 需要多大的力？

  + 假设第 13 题中的运动电路质量为 200 grams，当它以 2 m/sec 运动时外力突然撤去。此后它的运动将如何？

  + #short-problem("31-5")[如果我们对图 31-2 中的回路施加恒力，只要长为 $l$ 的那段导线还在磁场中，回路就会匀加速吗？（§5。）]

  // p.592
  + 如图 31-24(a) 所示，导线回路 _JKL_ 位于磁体两极之间，回路平面与极面平行。它接在一只灵敏电流表上：无电流时指针停在刻度中央，且电流从哪一接线端（$P$ 或 $Q$）流入，指针就朝哪一端偏转。\
    #h(1em)\(a) 把回路拉出磁场时，指针朝哪边偏？按图 31-24(a) 那样放回时呢？\
    #h(1em)\(b) 按图 31-24(b) 那样放回时，指针朝哪边偏？\
    #h(1em)\(c) 若把回路从第一个位置翻转到第二个位置而不拉出磁场，指针如何移动？

    // FIG 31-24: 线条装置图（两幅 (a)(b)，每幅上为 S 极、下为 N 极磁体，中间导线框标 J、K、L（b 中标 J′）与电流表 P、Q，磁场 B⃗ 向上），印刷页 p.592 顶部通栏；原书图题全文：31-24 For Problem 19.
    // 图来源：CeTZ 重绘
    #fig("31-24", fig-31-24())[第 19 题用图。]

  + \(a) 地磁场会在沿赤道轨道运行、表面为金属的人造卫星中感应出电流吗？沿极地轨道呢？\
    #h(1em)\(b) 如果有，这些电流会怎样影响卫星的运动？

  + 如图 31-25 所示，让一根条形磁铁穿过导线回路落下。\
    #h(1em)\(a) 描述磁铁穿过回路过程中，回路中感应电流方向和大小的变化。\
    #h(1em)\(b) 忽略空气阻力，下落磁铁的加速度是否恒定？

    // FIG 31-25: 线条示意图（条形磁铁 S 上 N 下、箭头向下，穿过椭圆导线环，标 wire loop），印刷页 p.592 右栏下部；原书图题全文：31-25 For Problem 21.
    // 图来源：CeTZ 重绘
    #fig("31-25", fig-31-25())[第 21 题用图。]

  + 如图 31-26 所示，让一个矩形铜线回路在磁体两极之间下落。定性描述回路的运动，忽略空气阻力。

    // FIG 31-26: 线条立体图（竖直矩形线圈高 10 cm、宽 2 cm，虚线轴穿过方块形磁体 N/S（宽 3 cm、高 4 cm）），印刷页 p.593 左栏顶部；原书图题全文：31-26 For Problem 22.
    // 图来源：CeTZ 重绘
    #fig("31-26", fig-31-26())[第 22 题用图。]

  + #short-problem("31-6")[由磁通量变化感应出的电场线有起点和终点吗？（§6。）]

  + 在电子感应加速器中，电子被变化的磁通量加速到极高能量。电子沿真空玻璃"甜甜圈"内侧作圆周运动，当穿过甜甜圈中心孔的磁通量增加时便加速。另有一个单独的磁场垂直穿过/* p.593 */甜甜圈平面，使电子保持圆周运动。

    一个电子在电子感应加速器的甜甜圈中沿半径 50 cm 的圆以光速的 98% 运动。若甜甜圈内的磁通量以 24 newton-meters/amp-sec 的速率增加 $1/240$ 秒，有多少能量（以 electron volts 计）传给这个电子？（_注：_ 假定速率近似保持为光速。）

  + #short-problem("31-7")[电路中两块平行极板之间的"等效电流"由什么决定？（§7。）]

  + #short-problem("31-7")[能否无限期地维持：(a) 恒定的磁环流？(b) 恒定的电环流？（§7。）]

  + #short-problem("31-7")[在图 31-18(c) 中，设极板起初不带电，且图示电流已流动一段时间。\(a) 每块极板上的电荷符号是什么？\(b) 电场方向如何？（§7。）]

  + 假设此刻你所在之处没有电场，但片刻之后将出现一个竖直向下的电场。边界正朝你直线移动。当它到达你所在之处时，你所在位置的磁场方向是什么？

  + #short-problem("31-9")[真空中 (a) 无线电波、(b) 红外线、(c) γ 射线的速率各是多少？（§9。）]

  + 当以 $3 times 10^7$ m/sec 运动的电子轰击 X 射线管的靶时，它们在一个原子直径——约 $10^(-10)$ m——的距离内停下。\
    #h(1em)\(a) 停止时间是多少？\
    #h(1em)\(b) 若用这个时间的倒数来估计这种减速所产生的电磁辐射中可能出现的频率，你得到什么频率？\
    #h(1em)\(c) 这个频率对应的波长是多少？

  + 有什么证据表明声不是电磁辐射？
]

=== 延伸阅读

这些推荐书目并不详尽，仅限于那些被认为特别有用、同时又容易找到的著作。

霍尔顿（HOLTON, G.）与罗勒（ROLLER, D. H. D.），_《现代物理科学基础》（Foundations of Modern Physical Science）_。Addison-Wesley，1958 年。（第 28、29 章）

麦克唐纳（MACDONALD, D. K. C.），_《法拉第、麦克斯韦与开尔文》（Faraday, Maxwell and Kelvin）_。Doubleday Anchor，1964 年；Science Study Series。（第 2 章）

皮尔斯（PIERCE, JOHN R.），_《电子与波》（Electrons and Waves）_。Doubleday Anchor，1964 年；Science Study Series。（第 5、6、7 章）

威尔逊（WILSON, ROBERT R.）与利陶尔（LITTAUER, RAPHAEL），_《加速器》（Accelerators）_。Doubleday Anchor，1960 年；Science Study Series。对现代高能物理机器有趣而详尽的描述。（第 5、6 章）
