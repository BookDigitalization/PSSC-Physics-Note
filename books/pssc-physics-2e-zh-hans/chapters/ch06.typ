// 第 6 章 — 空间中的运动（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch06.typ
// 英文原名：Motion in Space
// 中文译名：空间中的运动
#import "/common/series-zh.typ": *
#import "/books/pssc-physics-2e/figures/ch06-figures.typ": *

#set footnote(numbering: "*")
#show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")

= 空间中的运动

// p.82
上一章我们只考虑了沿直线的运动——即一维运动。位移、速度和加速度都必须沿同一条直线；视情况可以取正值或负值，但在方向上不允许有别的自由。显然，自然界中的大多数情形无法纳入如此严格的限制：游泳者横渡河流、多风天里飞机的航迹、卫星绕地球运行的路径。我们用第 5 章的方法无法描述这类运动。必须把那些方法推广开来，使位移、速度和加速度可以指向几个不同的方向，甚至可能同时出现；我们必须学会处理三维世界中的运动。不过，从一维推广到三维所需的大部分内容，在二维运动的描述中已经具备。因此，我们先从平面上的运动说起。

== 位置与位移

沿直线运动时，我们用物体相对于某个固定地标的距离和方向来描述它的位置。于是我们说："汽车在市中心以西 5 英里处"，此时只需考虑东、西两个方向。现在若允许汽车驶离笔直的公路，在小路上到处跑，我们仍可用类似方式描述它的位置，但需要给出更多信息。例如可以说："汽车在市中心以西 5.5 英里、以北 1.2 英里处。"我们描述的是它的_两个_坐标，它们是沿平面内两条相互垂直的参考方向量得的。更一般地说，我们可以用两条相互垂直的坐标线 $x$ 和 $y$ 表示这两个参考方向，各自都有正、负方向，并配有适当的单位。这样，平面上的一个位置就由两个坐标数给出：先写 $x$ 坐标，后写 $y$ 坐标。图 6-1 (a) 标出了几个点的坐标。

另一种确定平面上一点的方法，是使用一条从坐标原点出发、终止于该点的有向线段［图 6-1 (b)］/* p.83 */。该线段的长度（以适当的单位计）正是原点与该点之间的直线距离；线段的方向就是该点相对于原点的方向。这种有向线段同时表示某个物理量的大小和它在空间中的方向，叫作_矢量_，用上方带半箭头的粗体字母表示。描述物体相对于原点的位置的有向线段，就是_位置矢量_ $arrow(bold(d))$。

// FIG 6-1a: 线条图（坐标图）、印刷页 p.83、图题全文：6-1a Position on a plane can be specified by the two coordinate numbers of the point: first, the distance out from the origin along the $x$ axis; second, the distance up, parallel to the $y$ axis. 图中四点 (-1,+3)、(+4,+2)、(-2,-2)、(+3,-3)；x 轴刻度 -5..+5，y 轴刻度 +4..-4；轴标 x、y。
// 图来源：CeTZ 重绘 p.83
#fig("6-1a", fig-6-1a())[平面上的一个位置可以用该点的两个坐标数来确定：先是从原点沿 $x$ 轴向外的距离，其次是平行于 $y$ 轴向上的距离。]

// FIG 6-1b: 线条图（坐标图/矢量图）、印刷页 p.83、图题全文：6-1b Position can also be specified by a directed line segment, or position vector, from the origin to the point. 四点坐标同 6-1a，自原点向四点各画一条带箭头有向线段。
// 图来源：CeTZ 重绘 p.83
#fig("6-1b", fig-6-1b())[位置也可以用从原点指向该点的有向线段，即位置矢量来确定。]

要讨论平面上的_运动_，我们必须能够描述物体位置随时间的推移而发生的变化。例如，在图 6-2 中，若想描述从位置 $arrow(bold(d))_1$ 到位置 $arrow(bold(d))_2$ 的运动，我们看到仍可以用一条有向线段即矢量来表示。这条矢量从 $arrow(bold(d))_1$ 所描述的点出发，到达 $arrow(bold(d))_2$ 所描述的点。而"位置的变化"正是我们在第 5 章所说的"位移"。于是，这里就有了描述平面上位置变化的_位移矢量_ $Delta arrow(bold(d))$。现在我们具备了把上一章所有定义推广到平面运动的条件。不过，首先要研究矢量的性质，弄清怎样使用它们。

// FIG 6-2: 线条图（矢量坐标图）、印刷页 p.83、图题全文：6-2 The change of position from the point specified by $arrow(bold(d))_1$ to the point specified by $arrow(bold(d))_2$ can be represented by the displacement vector $Delta arrow(bold(d))$, directed from the initial point to the final point. 图中标注 x、y、0、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$Delta arrow(bold(d))$。
// 图来源：CeTZ 重绘 p.83
#fig("6-2", fig-6-2())[从 $arrow(bold(d))_1$ 所指定的点到 $arrow(bold(d))_2$ 所指定的点的位置变化，可以用位移矢量 $Delta arrow(bold(d))$ 表示，它由起点指向终点。]

== 位移的加法与减法

沿直线的位移用正数和负数表示；把这样的位移相加时，只需遵循普通算术的法则。而在平面上把位移相加时，我们遇到了新问题。在/* p.84 */图 6-3 (a) 中，我们从点 $A$ 出发，该点由位置矢量 $arrow(bold(d))_1$ 描述；先沿 $+y$ 方向移动 5.0 cm 到点 $B$，接着沿 $+x$ 方向移动 5.0 cm 到点 $C$。直接从 $A$ 移到 $C$ 所得的位移，与分两步做的两个位移结果相同［图 6-3 (b)］。因此可写成：

$ "displacement" A B + "displacement" B C = "displacement" A C, $

或者，用矢量记号把这三个位移分别记作 $arrow(bold(r))$、$arrow(bold(s))$ 和 $arrow(bold(t))$，就有：

$ arrow(bold(r)) + arrow(bold(s)) = arrow(bold(t)). $

当然，各个位移不必互相垂直；它们可以取任意方向，如图 6-4。无论方向如何，总可以用这种作图法把它们相加。可见，在二维情形下，位移相加的法则依赖的是几何关系，而不像一维情形那样依赖算术。

// FIG 6-3: 线条图（坐标图/矢量图，含 (a)(b) 两幅）、印刷页 p.84、图题全文：6-3 The displacement $arrow(bold(r))$ from point $A$ to point $B$ can be added to the displacement $arrow(bold(s))$ from point $B$ to point $C$ by the use of scale drawings. The resulting displacement is the same as a single displacement $arrow(bold(t))$ from $A$ to $C$: $arrow(bold(r)) + arrow(bold(s)) = arrow(bold(t))$. 可确认的图中标注：(a)、(b)、x、y、0、A、B、C、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(s))$（B→C 水平箭头）、$arrow(bold(t))$（(b) 中 A→C 斜箭头）；(a) 中 A→B 竖直箭头左侧的标注模糊，似为数字 1 加一小箭头／字母，未能确认是否为 $arrow(bold(r))$，留待重绘批次放大核对。
// 图来源：CeTZ 重绘 p.84
#fig("6-3", fig-6-3())[从点 $A$ 到点 $B$ 的位移 $arrow(bold(r))$ 与从点 $B$ 到点 $C$ 的位移 $arrow(bold(s))$，可以用按比例作图的方法相加。合成的位移等同于从 $A$ 到 $C$ 的单一位移 $arrow(bold(t))$：$arrow(bold(r)) + arrow(bold(s)) = arrow(bold(t))$。]

// FIG 6-4: 线条图（矢量三角形）、印刷页 p.84、图题全文：6-4 Displacements need not be at right angles to be added vectorially. Here $arrow(bold(p)) + arrow(bold(q)) = arrow(bold(t))$ also. 图中标注 x、y、0、A、B、C、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(p))$、$arrow(bold(q))$、$arrow(bold(t))$。
// 图来源：CeTZ 重绘 p.84
#fig("6-4", fig-6-4())[位移相加时不必互相垂直。这里同样有 $arrow(bold(p)) + arrow(bold(q)) = arrow(bold(t))$。]

位移矢量的用途并不限于直线行程。由于它只描述起点与终点之间位置的变化，连接两点的位移矢量与从一点走到另一点实际经过的路径无关。我们在图 6-3 和图 6-4 中已经看到这一点，图 6-5 则更一般地予以展示。

我们常常要比较两个位移，即使它们没有任何公共点。幸运的是，我们把位移定义为位置的_变化_，这使我们能够这样做。我们在第 5 章看到，对于直线运动，位移的大小和方向都与位移发生在直线上的哪个位置无关。我们/* p.85 */同样可以看出，对于平面上的运动，位移也与位置无关。在图 6-6 中，位移 $arrow(bold(a))$ 的两个端点用两组位置矢量来标记：从原点 $O$ 量起的 $arrow(bold(d))_1$ 和 $arrow(bold(d))_2$，以及从原点 $O'$ 量起的 $arrow(bold(d))_1'$ 和 $arrow(bold(d))_2'$。显然，位移 $arrow(bold(a))$ 完全不依赖于原点的选择，从而也不依赖于实际所选的位置矢量；它只取决于位置的_变化_。例如，你把一本书向东移动一米、再向北移动一米，它最终位于出发点东北方 $sqrt(2)$ 米处，无论出发点在哪里，也无论你选择哪一点作为量度的原点。

因此，我们可以不必指明两个端点在哪里就定义位移；相加时，按图 6-4 那样把它们"首尾相接"即可。于是，若要求图 6-7 (a) 中两个矢量的和，可以把其中一个"保持平行地"移动，直到它的"尾"与另一个的"头"重合，如图 6-7 (b) 所示。这意味着：只要两个位移的大小（长度）和方向相同，不管画在哪里，它们就是相同的。如果某个时刻矢量一端的位置确实很重要，我们使用时再补上这一信息。（例如，对选定的原点而言，位置矢量的一端必须始终位于该原点。我们可以把位置矢量看作尾端固定在原点上的位移矢量。）

// FIG 6-5: 线条图（坐标图 + 任意路径草图）、印刷页 p.85、图题全文：6-5 The displacement between two points does not depend on the actual path traversed in going from one point to another. 图中标注 x、y、0、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(t))$。
// 图来源：CeTZ 重绘 p.85
#fig("6-5", fig-6-5())[两点之间的位移与从一点到另一点实际经过的路径无关。]

// FIG 6-6: 线条图（双原点坐标图）、印刷页 p.85、图题全文：6-6 The displacement between two points does not depend on the choice of origin from which the position vectors are measured. 图中标注 x、y、x'、y'、0、O'、$arrow(bold(a))$、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(d))_1'$、$arrow(bold(d))_2'$。
// 图来源：CeTZ 重绘 p.85
#fig("6-6", fig-6-6())[两点之间的位移与量度位置矢量时所选取的原点无关。]

// FIG 6-7: 线条图（矢量首尾相接，含 (a)(b) 两幅）、印刷页 p.85、图题全文：6-7 Addition of two vectors after moving one parallel to itself. 图中标注 (a)、(b)、$arrow(bold(A))$、$arrow(bold(B))$、$arrow(bold(A)) + arrow(bold(B))$。
// 图来源：CeTZ 重绘 p.85
#fig("6-7", fig-6-7())[把一个矢量保持平行移动后再与另一个矢量相加。]

现在我们知道如何首尾相接把位移相加；那么，有没有相应的相减方法呢？可以回到沿直线位移的情形寻找线索。在那里我们发现，两个方向相反的位移相加实际上就是相减，因为这两个位移符号相反。我们还发现，若把两个大小相等、方向/* p.86 */相反的位移相加，得到的合位移为零；我们正好回到出发点。让我们把同样的原理用于二维位移。

我们来求图 6-8 中两个位移 $arrow(bold(a))$ 与 $arrow(bold(b))$ 之差。$arrow(bold(b))$ 的相反量是 $-arrow(bold(b))$，用一个长度相等而方向相反的箭头表示。于是，把 $-arrow(bold(b))$ 加到 $arrow(bold(a))$ 上，就得到从 $arrow(bold(a))$ 中减去 $arrow(bold(b))$ 的结果。这一过程如图 6-8 所示。

从 $arrow(bold(a))$ 中减去 $arrow(bold(b))$ 的另一种方法，是回答问题 $arrow(bold(a)) = arrow(bold(b)) + ?$。在图 6-9 中，我们画出与图 6-8 相同的位移 $arrow(bold(a))$ 和 $arrow(bold(b))$，同时画出差位移 $arrow(bold(a)) - arrow(bold(b))$。显然，正是这个差位移必须加到 $arrow(bold(b))$ 上才能得到 $arrow(bold(a))$。注意，图 6-9 中的位移 $arrow(bold(a)) - arrow(bold(b))$ 与图 6-8 中相应的、长度与方向都相同的位移平行，因此二者是同一个位移。两种方法给出相同的答案；用对你最方便的那种即可。

我们可以用第二种方法表明，位移矢量 $Delta arrow(bold(d))$ 确实正如其名称"位置的变化"所预期的那样，就是末位置矢量与初位置矢量之差。例如，由图 6-2 可见，位移矢量 $Delta arrow(bold(d))$ 可以看作加到位置矢量 $arrow(bold(d))_1$ 上而得到位置矢量 $arrow(bold(d))_2$：

$ arrow(bold(d))_1 + Delta arrow(bold(d)) = arrow(bold(d))_2. $

因此可写成：$Delta arrow(bold(d)) = arrow(bold(d))_2 - arrow(bold(d))_1$。

我们以位移和位移的加法作为这类新量——矢量——的例子。在物理研究中，还有几个重要的量也将证明是矢量。凡是像位移那样相加相减的量，都是矢量。我们总是用有向线段表示矢量：线段长度与量的大小成正比，方向由箭头指出。注意，矢量是不能只用单个数来描述的量。另一方面，标量是可以用单个数（以及适当的物理单位）确定的物理量。房间的温度是标量物理量的好例子，正如向东北方向 3 千米的位移是矢量物理量的好例子。

// FIG 6-8: 线条图（矢量图，上中下三段构造）、印刷页 p.86、图题全文：6-8 To find the difference of two vectors we add the negative of the second to the first. 图中标注 $arrow(bold(a))$、$arrow(bold(b))$、$-arrow(bold(b))$、$arrow(bold(a)) - arrow(bold(b))$。
// 图来源：CeTZ 重绘 p.86
#fig("6-8", fig-6-8())[求两个矢量之差时，把第二个矢量的负矢量加到第一个矢量上。]

// FIG 6-9: 线条图（矢量图，上下两组）、印刷页 p.86、图题全文：6-9 We can also find $arrow(bold(a)) - arrow(bold(b))$ by drawing $arrow(bold(a))$ and $arrow(bold(b))$ tail to tail, then drawing a vector from the head of $arrow(bold(b))$ to the head of $arrow(bold(a))$. You can check that you have drawn this vector in the right direction by remembering that $arrow(bold(b)) + (arrow(bold(a)) - arrow(bold(b))) = arrow(bold(a))$. 图中标注 $arrow(bold(a))$、$arrow(bold(b))$、$arrow(bold(a)) - arrow(bold(b))$。
// 图来源：CeTZ 重绘 p.86
#fig("6-9", fig-6-9())[也可以这样求 $arrow(bold(a)) - arrow(bold(b))$：把 $arrow(bold(a))$ 与 $arrow(bold(b))$ 尾尾相接画出，再从 $arrow(bold(b))$ 的箭头端画一个矢量指向 $arrow(bold(a))$ 的箭头端。记住 $arrow(bold(b)) + (arrow(bold(a)) - arrow(bold(b))) = arrow(bold(a))$，就能检验所画矢量的方向是否正确。]

// p.87
== 矢量与数及标量的乘法

假设给你任意一个矢量 $arrow(bold(A))$。你认为 $2 arrow(bold(A))$ 应该是什么意思？由于把一个量乘以二意味着把这个量与自身相加，因此合乎逻辑的定义是

$ 2 arrow(bold(A)) = arrow(bold(A)) + arrow(bold(A)); $

也就是说，$2 arrow(bold(A))$ 是一个与 $arrow(bold(A))$ 同向、长度为它两倍的矢量［图 6-10 (a)］。类似地，正如 $1/4 x$ 表示加四次之后得到 $x$ 的数，我们把 $1/4 arrow(bold(A))$ 定义为加四次之后得到 $arrow(bold(A))$ 的矢量；换句话说，$1/4 arrow(bold(A))$ 与 $arrow(bold(A))$ 同向，但长度只有它的 $1/4$［图 6-10 (b)］。注意，把 $arrow(bold(A))$ 乘以 $1/4$ 与把 $arrow(bold(A))$ 除以 4 是一回事，因此可以预期，除以一个数遵循与乘以一个数相同的规则。一般地，$k arrow(bold(A))$（其中 $k$ 为任意正数）表示一个平行于 $arrow(bold(A))$、长度为它 $k$ 倍的矢量。若 $k$ 为负数，你预期会怎样？

// FIG 6-10a: 线条图（矢量长度比较）、印刷页 p.87、图题全文：6-10a Multiplication of a vector $arrow(bold(A))$ by the scalar $k = 2$. 图中两条平行箭头，短者标 $arrow(bold(A))$、长者标 $2 arrow(bold(A))$。
// 图来源：CeTZ 重绘 p.87
#fig("6-10a", fig-6-10a())[矢量 $arrow(bold(A))$ 乘以标量 $k = 2$。]

// FIG 6-10b: 线条图（矢量长度比较）、印刷页 p.87、图题全文：6-10b Multiplication of a vector $arrow(bold(A))$ by the scalar $k = 1/4$. 图中长箭头标 $arrow(bold(A))$，短箭头标 $1/4 arrow(bold(A))$，另有若干点。
// 图来源：CeTZ 重绘 p.87
#fig("6-10b", fig-6-10b())[矢量 $arrow(bold(A))$ 乘以标量 $k = 1/4$。]

简而言之，矢量乘以或除以一个普通数，就是把它的大小乘以或除以该数的绝对值#footnote[一个数的_绝对值_就是去掉代数符号后的数。因此绝对值总是正的。例如，$-3.5$ 的绝对值是 3.5。]，而方向在该数为正时保持不变，为负时反向。

现在把这条规则推广到标量 $k$ 和矢量 $arrow(bold(A))$ 都带有物理单位（如秒、英里、1/秒、英里/秒等）的情形。若 $k$ 是不带物理单位的纯数，则 $k arrow(bold(A))$ 与 $arrow(bold(A))$ 有相同的单位。但当 $k$ 带有某个物理量的单位时，$k arrow(bold(A))$ 的单位由 $k$ 的单位乘以 $arrow(bold(A))$ 的单位得到。换言之，$k arrow(bold(A))$ 是与 $arrow(bold(A))$ 不同的物理量；例如，把 $k arrow(bold(A))$ 与 $arrow(bold(A))$ 相加是没有意义的。为避免混淆，最好把新矢量画在一张新的图上。

这些规则将帮助我们证明，速度、加速度以及其他各种物理量都可以称为矢量，因为它们满足矢量相加的要求：像位移那样相加。

== 空间中的速度矢量

设想我们乘坐一只自由气球，悬在空中几百米处。如果空气完全静止，气球就根本不会动。如果整团空气以 10 km/hr 运动——换句话说，如果有 10 km/hr 的风——气球就随它一起移动。只有当空气团的速度发生变化时，空气才会"吹到"气球上，使它加速或减速，直到重新与空气同速运动。

再设想我们置身于一艘飞艇，也就是装有发动机的大气球。发动机关闭时，飞艇只随气流移动。但发动机运转时，螺旋桨使我们以某个速度穿过空气——这是一个相对于整团空气的速度。此时我们相对于地面的运动，是空气相对于地面的运动与飞艇穿过空气的运动共同作用的结果。

在飞机中也是如此。/* p.88 */飞机由空气支撑。发动机赋予它穿过空气的速度，这个速度必须与风速相加，才得到飞机相对于地面的速度。特别地，假设飞机机头朝北，以 250 km/hr 的恒定速度穿过空气，同时有一股稳定的 50 km/hr 的风向东吹。所谓"机头朝北"，是指机头正好位于机尾的正北方。几分钟后机头仍在机尾的正北方，但飞机并不在先前位置的正北方。除了向北飞行，它还随整团空气向东移动。

我们来求飞机_相对于地面_的位移。在图 6-11 (a) 中，飞机在 $A$ 处机头朝北。_假如没有风_，飞机将沿机头所指方向运动，随后到达 $B$。但在短暂的时间间隔 $Delta t$ 内，当飞机本应从 $A$ 前进 $(250 "km/hr")(Delta t)$ 的距离到 $B$ 时，空气已向东移动了 $(50 "km/hr")(Delta t)$，于是飞机到达位置 $C$。

// FIG 6-11: 线条图（(a) 位移矢量图 + (b) 速度矢量图）、印刷页 p.88、图题全文：6-11 Part (a) shows the addition of the displacement vector AB, which represents the airplane's motion through the air, and BC, which represents the displacement of the air. Their sum is the vector AC, the displacement of the airplane relative to the ground. When the displacements are divided by the elapsed time, the velocity vectors are found as shown in part (b). The velocity of the airplane relative to the ground is the vector sum of its velocity relative to the air and the velocity of the wind relative to the ground. 可确认的图中标注：(a) A、B、C、(250 km/hr)(Δt)、(50 km/hr)(Δt)；(b) v⃗_w = 50 km/hr east、v⃗_a = 250 km/hr north、v⃗_g（图中下标似作大写 G，与正文 v_g 略异，留待重绘批次核对）、比例尺 0 100 200 km/hr、(a)、(b)。
// 图来源：CeTZ 重绘 p.88
#fig("6-11", fig-6-11())[图 (a) 表示位移矢量 $arrow(bold("AB"))$（飞机穿过空气的运动）与 $arrow(bold("BC"))$（空气的位移）的相加，二者的和是矢量 $arrow(bold("AC"))$，即飞机相对于地面的位移。把各位移除以经过的时间，就得到图 (b) 所示的速度矢量。飞机相对于地面的速度，是它相对于空气的速度与风相对于地面的速度的矢量和。]

两个位移矢量 $arrow(bold("AB"))$ 与 $arrow(bold("BC"))$ 相加得到矢量 $arrow(bold("AC"))$，即飞机相对于地面的位移。这三个矢量构成一个三角形。每个矢量都与某一特定方向上的速率_成比例_：$arrow(bold("AB"))$ 对应向北的速率，$arrow(bold("BC"))$ 对应向东的速率，$arrow(bold("AC"))$ 对应飞机相对于地面沿运动方向的速率。把每个位移除以经过的时间 $Delta t$，就得到一个表示相应速度的相似三角形（因为矢量除以标量后方向不变，尽管长度和单位可能不同）。现在可以看出，这些速度的相加方式与位移完全相同，于是我们证明了速度是矢量。

图 6-11 (b) 画出了速度矢量图。飞机相对于空气的速度 $arrow(v)_("a")$ 按与 $arrow(bold("AB"))$ 相同的方向画出，是一条向北、长度与 250 km/hr 成比例的线。在这个速度上必须加上风相对于地球的速度（$arrow(v)_("w") = 50$ km/hr，指向东），由此得到飞机相对于地面的速度 $arrow(v)_("g")$。它的方向和大小都可以直接从图解中读出。

由于本例中 $arrow(v)_("a")$ 与 $arrow(v)_("w")$ 互相垂直，计算相对于地球的速度（称为地速）的大小很容易。由勾股关系可知

$ v_("g") = sqrt(v_("a")^2 + v_("w")^2) $

$ v_("g") &= sqrt((250 "km/hr")^2 + (50 "km/hr")^2) \
  &= 255 "km/hr". $

注意，各个_速率_用 $v_("g")$、$v_("a")$ 和 $v_("w")$ 表示，与速度的符号相同，只是上面不带矢量号。这是一种非常方便且常用的记法。

既然已经证明速度是矢量，我们就应该用矢量记号写出速度的一般定义。对于在时间 $Delta t$ 内发生的位移 $Delta arrow(bold(d))$，该时间间隔内的平均速度为

$ arrow(v)_("ave") = frac(Delta arrow(bold(d)), Delta t) $

显然 $arrow(v)_("ave")$ 的方向与 $Delta arrow(bold(d))$ 相同。

// p.89
若把时间间隔取得越来越小，在极限情况下瞬时速度为

$ arrow(v) = lim_(Delta t -> 0) frac(Delta arrow(bold(d)), Delta t). $

$arrow(v)$ 的方向就是位移 $Delta arrow(bold(d))$ 非常小时的方向，因此沿路径方向，或者说与路径相切。

在飞机的例子中，我们假定飞机和风的速度都是恒定的。一个瞬时速度要称得上"恒定"，必须两样东西都恒定：它的大小_和_方向。因此，作恒定速度运动的物体将沿一条直线以恒定速率朝一个方向运动。

== 矢量的分量

假设你想横渡一条宽 $1/4$ 英里的河。河水流速为 $1/2$ mi/hr。你能以 1 mi/hr 的平均速率游泳，但只能游 15 分钟。

最佳方案是什么？

假设你游泳时始终让身体与河岸成直角。这样你就在水中垂直于水流运动，而水流会稳定地把你带向下游。此时你相对于河岸的速度是多少？若用 $arrow(v)_("w")$ 表示你相对于水的速度，$arrow(v)_("c")$ 表示水流速度，则相对于河岸的速度就是图 6-12 中的 $arrow(v)_("b")$。

// FIG 6-12: 线条图（(a) 河流示意图 + (b) 速度矢量三角形）、印刷页 p.89、图题全文：6-12 If you swim across a river with a velocity v_w through the water at right angles to the current v_c, your velocity relative to the bank will be v_b. Does the current help you reach the other side? 可确认的图中标注：(a) Current（箭头）、河岸点描；(b) v⃗_c ½ mi/hr（水平）、v⃗_w 1 mi/hr（竖直）、v⃗_b（斜边）、(a)、(b)。
// 图来源：CeTZ 重绘 p.89
#fig("6-12", fig-6-12())[如果你以相对于水的速度 $arrow(v)_("w")$ 垂直于水流 $arrow(v)_("c")$ 横渡河流，相对于河岸的速度就是 $arrow(v)_("b")$。水流是否帮助你到达对岸？]

可以看出，$arrow(v)_("b")$ 的大小大于 $arrow(v)_("w")$ 的大小，但这是否能让你更快渡河？不能，你垂直于河岸的运动（它决定渡河时间）仍然一样。你恰好能游到对岸。$arrow(v)_("b")$ 只告诉我们，你将在出发点的下游到达对岸。

速度 $arrow(v)_("b")$ 由两个相互垂直的部分组成，它们称为 $arrow(v)_("b")$ 的_直角分量_。在本例中，只有垂直于河岸的分量 $arrow(v)_("w")$ 影响渡河时间；另一个分量 $arrow(v)_("c")$ 不影响你向对岸的进展。这样的直角分量彼此独立，互不影响。

// FIG 6-13: 线条图（速度矢量图）、印刷页 p.89、图题全文：6-13 If you swim so that the rectangular component of v_w parallel to the banks is equal in magnitude but opposite in direction to v_c, then v_b will be at right angles to the bank. 可确认的图中标注：v⃗_c ½ mi/hr（水平）、v⃗_w 1 mi/hr（斜向）、v⃗_b .86 mi/hr（竖直向下）。
// 图来源：CeTZ 重绘 p.89
#fig("6-13", fig-6-13())[如果你游动时使 $arrow(v)_("w")$ 平行于河岸的直角分量与 $arrow(v)_("c")$ 大小相等、方向相反，那么 $arrow(v)_("b")$ 就与河岸垂直。]

// p.90
// FIG 6-14: 线条图（坐标图/矢量分解）、印刷页 p.90、图题全文：6-14 How to construct the rectangular components of a vector in a plane. 可确认的图中标注：轴 x、y、原点 O、A⃗、"Component of A in the y direction"（引线）、"Component of A in the x direction"（引线）。
// 图来源：CeTZ 重绘 p.90
#fig("6-14", fig-6-14())[如何作出平面内一个矢量的直角分量。]

// FIG 6-15: 线条图（矢量分解，含 (a)(b)(c) 三幅）、印刷页 p.90、图题全文：6-15 Examples of rectangular components of a vector along various directions. (a) B is the rectangular component of A along line EF. (b) C is the rectangular component of A along line PQ. (c) The rectangular component of A along line MN is zero. 可确认的图中标注：(a) A⃗、B⃗、E、F；(b) A⃗、C⃗、P、Q；(c) A⃗、M、N；(a)、(b)、(c)。图题中 B⃗、C⃗、A⃗ 为粗体带箭头，E F、P Q、M N 为斜体。
// 图来源：CeTZ 重绘 p.90
#fig("6-15", fig-6-15())[矢量沿不同方向分解出直角分量的例子。(a) $arrow(bold(B))$ 是 $arrow(bold(A))$ 沿直线 _EF_ 的直角分量。(b) $arrow(bold(C))$ 是 $arrow(bold(A))$ 沿直线 _PQ_ 的直角分量。(c) $arrow(bold(A))$ 沿直线 _MN_ 的直角分量为零。]

无论 $arrow(v)_("c")$ 是多大，你仍然能在 15 分钟内游到对岸。

假设你面临一个更难的问题：你只能在正对出发点的沙滩上岸。那么你相对于河岸的速度 $arrow(v)_("b")$ 必须与河岸垂直。这意味着 $arrow(v)_("b")$ 平行于河岸的直角分量必须为零。你必须让身体朝向上游，使 $arrow(v)_("w")$（图 6-13）平行于河岸的直角分量与 $arrow(v)_("c")$ 大小相等、方向相反。

此时你横渡河流的速度只有约 0.86 mi/hr，游不过去了。也许剩下的路可以涉水过去。

我们已经看到，朝上游游使渡河更加困难。如果稍微朝下游游会怎样？当然，你到不了那片沙滩，但你究竟能否渡到对岸？你是否同意，一股横穿你预定路线的水流绝不可能帮上忙？

到目前为止，我们只讨论了速度矢量的分量。其实，平面上的任何矢量 $arrow(bold(A))$ 都可以用两个直角分量表示。首先选择两个相互垂直的参考方向，例如图 6-14 中的 $x$ 轴和 $y$ 轴。要作出 $arrow(bold(A))$ 沿 $x$ 轴的矢量分量，就过 $arrow(bold(A))$ 的箭头端作一条垂直于 $x$ 轴的线。然后画一个平行于 $x$ 轴的矢量，从 $arrow(bold(A))$ 的尾端出发，终止于那条垂线。这就得到沿 $x$ 轴的矢量分量（有时称为 $arrow(bold(A))$ 在 $x$ 方向的矢量分量）。要得到 $y$ 方向的矢量分量（$arrow(bold(A))$ 的 $y$ 矢量分量），按类似步骤作一条垂直于 $y$ 轴的线，依此类推（见图 6-14）。矢量可能具有的各种直角分量的例子见图 6-15。

我们总能由分量重建矢量。说一艘船以 20 mi/hr 向北、10 mi/hr 向东行驶，就完全给出了它的速度：具有这一对分量的速度，其大小和方向只有一种可能。图 6-16 说明了这一点。如我们所见，北向分量与东向分量的矢量和就是速度。

在 §6-1 中，我们描述过平面上一/* p.91 */点的位置：或者给出该点的两个坐标值 $(x_1, y_1)$，或者从原点向该点画一个位置矢量。给出点的坐标，实际上是告诉我们从原点出发要横向走多远 $(x_1)$、向上走多远 $(y_1)$ 才能找到该点。而这恰恰就是位置矢量的直角分量所做的事。因此我们看到，描述一个点的位置矢量的 $x$ 分量和 $y$ 分量，正是该点的 $x$ 坐标和 $y$ 坐标。

若要描述平面上的运动，就可以用位置矢量各分量的变化来描述位置的变化。由于直角分量彼此独立（正如游泳者的例子中所见），我们可以把每个分量分别当作一维运动来处理。于是有两张图：$x$ 对 $t$ 的图和 $y$ 对 $t$ 的图。对每张图，因而对运动的每个分量，都可以应用第 5 章的所有方法。借助位置—时间坐标图的斜率，可得到每个分量的速度—时间图，进而得到每个分量的加速度—时间图。下一节我们将看到一个具体问题的应用。

我们只需两个分量就能确定一个矢量，因为到目前为止考虑的都是平面上的矢量，即二维情形。在三维中，可以通过给出矢量沿三个相互垂直方向的分量来确定它。如图 6-17 所示，这三个直角分量相加即得到该矢量。要用第 5 章的方法表示三维运动，需要三张坐标—时间图，但其他一切都照旧。

// FIG 6-16: 线条图（速度矢量分解图）、印刷页 p.91、图题全文：6-16 Finding a vector whose components are known. The velocity is 22 mi/hr, 27° east of north. 可确认的图中标注："north component 20 mi/hr north"（竖直分量）、"east component 10 mi/hr east"（水平分量）、"velocity"（沿斜矢量标注）。
// 图来源：CeTZ 重绘 p.91
#fig("6-16", fig-6-16())[已知分量，求矢量。速度为 22 mi/hr，方向为北偏东 $27 degree$。]

// FIG 6-17: 线条图（三维矢量分解图）、印刷页 p.91、图题全文：6-17 R_e, R_n, and R_v are the east, north, and vertical components of vector R. 可确认的图中标注：R⃗、R⃗_v（竖直）、R⃗_n（北向）、R⃗_e（东向）、原点 O、虚线（图中下标为小写，与图题一致）。
// 图来源：CeTZ 重绘 p.91
#fig("6-17", fig-6-17())[$arrow(bold(R))_("e")$、$arrow(bold(R))_("n")$ 和 $arrow(bold(R))_("v")$ 分别是矢量 $arrow(bold(R))$ 的向东、向北和竖直分量。]

== 速度的变化与恒定矢量加速度

图 6-18 是两颗同时开始运动的球的多次闪光照片。左边的球让它自由竖直下落；右边的球以 2.00 m/sec 的初速度水平抛出。我们通过求出两球在下落过程中相继时刻的速度矢量，来分析它们的运动。先从左边的球开始。

要得到某一时间间隔内的平均速度矢量，可以量出该球两个影像之间的距离，再除以产生这两个影像的两次闪光之间的时间。这就给出平均速度矢量的长度；其方向就是球从一个影像到另一个影像的位移方向。/* p.92 */

// FIG 6-18: 照片（频闪照片，两列高尔夫球）、印刷页 p.92、图题全文：6-18 A flash photograph of two golf balls released simultaneously from the mechanism shown. One of the balls was allowed to drop freely, and the other was projected horizontally with an initial velocity of 2.00 m/sec. The light flashes were 1/30 second apart. The white lines in the figure are a series of parallel strings placed behind the golf balls, 15 cm apart. Why do the strings appear to be in the foreground?
// 图来源：扫描裁剪 p.92
#fig("6-18", image("/books/pssc-physics-2e/figures/fig6-18.png", width: 70%))[两颗高尔夫球同时从图示装置释放的频闪照片。其中一个球自由下落，另一个以 2.00 m/sec 的初速度水平抛出。闪光间隔为 $1/30$ 秒。图中的白线是置于高尔夫球后方、相距 15 cm 的一排平行细绳。为什么这些细绳看上去像是在前景？]

另一个影像。在图 6-19 中，我们量出相继的各位移，并把它们并排画在一起。图 6-18 中的白线相距 15 cm，闪光间隔为 $1/30$ 秒。利用这些数据，我们定出了一个比例尺，从而可以直接把这些矢量读作平均速度。

图 6-19 表明，左侧小球的平均速度矢量在稳定地变化。在每一个相继的时间间隔内，它都增加同样的量。因此平均速度的变化率是恒定的。由于整个运动中平均速度的变化率恒定，我们几乎可以肯定，瞬时速度的变化率在整个运动中也是恒定的，且大小相同。当然，要证实这一点，我们可以对下落的小球拍摄更多频闪照片，采用越来越短的时间间隔以逼近 $Delta t -> 0$ 的极限。但即使不这样做，我们对结论也已有相当的把握。因此，在

// FIG 6-19: 线条图（矢量序列图 + 比例尺）、印刷页 p.92、图题全文：6-19 These arrows were drawn 2½ times as long as the displacements of the left-hand ball in Fig. 6-18 during the last eight successive intervals of 1/30 of a second. Because we know the actual separations of the white lines in Fig. 6-18 and the time intervals, we can turn these arrows into average velocities for each time interval. The scale enables you to read the lengths of the arrows directly in units of cm/sec. 可确认的图中标注：v⃗、v⃗ + Δv⃗、Δv⃗（引线）、"velocity scale cm/sec"、比例尺 0 100 300 500。
// 图来源：CeTZ 重绘 p.92
#fig("6-19", fig-6-19())[这些箭头的长度是图 6-18 中左侧小球在最后连续八个 $1/30$ 秒间隔内位移的 $2 1/2$ 倍。由于我们知道图 6-18 中白线的实际间距以及时间间隔，就可以把这些箭头转换为每个时间间隔内的平均速度。比例尺使你能直接以 cm/sec 为单位读出箭头的长度。]

// p.93
第 $n$ 次闪光的瞬间，可以把瞬时速度写成 $arrow(v)_("n") = arrow(v)_("i") + n Delta arrow(bold(v))$。这里 $arrow(v)_("i")$ 是我们起始时的瞬时速度矢量，$Delta arrow(bold(v))$ 是每个间隔中发生的恒定变化。把这个变化量加 $n$ 次到初始速度上，就得到往后 $n$ 个间隔处的速度。

可以把最后一个方程改写得更接近我们为描述直线运动所建立的那些方程（见第 5 章，尤其是 §5-8 和 §5-9）。在那里，我们把沿路径的加速度定义为 $a = Delta v \/ Delta t$。这里，通过用 $Delta t$ 除 $Delta arrow(bold(v))$，我们引入矢量加速度 $arrow(bold(a)) = Delta arrow(bold(v)) \/ Delta t$。用它，最后一个方程变成

$ arrow(v)_("n") &= arrow(v)_("i") + n Delta t (Delta arrow(bold(v)))/(Delta t) \
  &= arrow(v)_("i") + arrow(bold(a)) t. $

// FIG 6-20: 线条图（路径 + 速度矢量构造图，灰底）、印刷页 p.93、图题全文：6-20 How to find the instantaneous velocity vector. It is tangent to the path and of such length that its horizontal component is equal to the initial horizontal velocity of the projectile. 可确认的图中标注：path（两处）、"horizontal component 2 m/sec"、"instantaneous velocity"、v⃗_1。
// 图来源：CeTZ 重绘 p.93
#fig("6-20", fig-6-20())[如何求瞬时速度矢量。它与路径相切，其长度应使它的水平分量等于抛体的初始水平速度。]

// FIG 6-21: 线条图（抛体位置与速度合成图，含速度/距离两把比例尺）、印刷页 p.93、图题全文：6-21 The position and velocity of the "thrown" golf ball in Fig. 6-18 are shown here on a single graph. 可确认的图中标注："Velocity scale"、"0 2 4 6 m/sec"、"Distance scale"、"0.0 0.2 0.4 0.6 meters"。
// 图来源：CeTZ 重绘 p.93
#fig("6-21", fig-6-21())[图 6-18 中"抛出的"高尔夫球的位置与速度画在同一张图上。]

// p.94
在这个方程的最后一行，我们用 $t$ 代替了 $n Delta t$，即从初速度 $arrow(v)_("i")$ 变化到第 $n$ 次闪光时速度所经历的时间。

我们刚用矢量语言描述了落球的运动。但由于球沿（向下的）直线运动，其实几乎不需要矢量。用第 5 章的方法同样可以轻而易举地完成分析。然而，当我们分析更复杂的运动时，矢量语言就有用得多。为了说明这一点，我们回到图 6-18，研究另一个球的运动，即图中向右飞出的那个球。

图 6-18 中第二个球既向右又向下运动。从频闪灯相继闪光时各位置之间的距离在后几幅照片中更大，可以看出速率在增加。由于路径不是直线，速度的方向也在改变。我们可以分析图 6-18，求出球沿路径各点的瞬时速度。#footnote[在这种情况下求瞬时速度的一种方法，是注意到速度的水平分量恒定。这可由每个时间间隔内水平位移相同这一事实得出。然后利用这一事实和瞬时速度矢量总沿路径方向这一事实，即可求出 $arrow(v)$。（见图 6-20。）]这种分析的结果见图 6-21。图中把球的位置和它在相隔 0.10 秒时的瞬时速度画在同一张图上。注意图中有两把比例尺，一把用于距离，另一把用于速度。

图 6-22 只画了图 6-21 中的速度矢量序列。但这里我们把所有速度矢量都从同一起点画出。观察此图可见，相继的矢量是通过加上一个约 1 m/sec（实际上是 0.98 m/sec）、竖直向下的速度矢量得到的。我们可以把这个规则写成方程形式。为此，先写出速度的分量。水平分量

$ arrow(v)_("h") = 2.00 "m/sec", quad "to the right" $

在整个飞行过程中保持不变。另一方面，竖直分量在 $t = 0.00$ 秒时为零，此后每经过 0.10 秒增加 0.98 m/sec。这是以 $9.8 "m/sec"^2$ 的速率均匀增加，因此任意时刻 $t$ 的竖直速度分量为

$ arrow(v)_("v") = (9.8 "m/sec"^2)t, quad "downward", $

其中 $t$ 是以秒计的时间。

// FIG 6-22: 线条图（速度矢量序列 + 比例尺）、印刷页 p.94、图题全文：6-22 A sequence that shows only the velocity vectors of Fig. 6-21. Successive vectors are found by adding a constant vector directed vertically downward. 可确认的图中标注：0.00 sec、0.10 sec、0.20 sec、0.30 sec、0.40 sec、"Velocity Scale"、比例尺 0 1 2 3 m/sec。
// 图来源：CeTZ 重绘 p.94
#fig("6-22", fig-6-22())[只画出图 6-21 中的速度矢量序列。相继的矢量由加上一个竖直向下的常矢量而得到。]

确定了这两个直角速度分量后，现在可以用第 5 章的图解方法求出加速度矢量和位移矢量的分量。它们见图 6-23。

也可以利用这些速度分量，完全用矢量语言来表达运动。把两个分量合成，任意时刻 $t$ 的速度矢量为

$ arrow(v)_("t") &= 2.00 "m/sec", quad "to the right" \
  &+ (9.8 "m/sec"^2)t, quad "downward". $

我们可以把向右抛出的球的运动方程，写成与直接下落的球完全相同的形式。这里 $(2.00 "m/sec", "to the right")$ 是初速度 $arrow(v)_("i")$，而 $(9.8 "m/sec"^2, "downward")$ 是恒定加速度 $arrow(bold(a))$。于是再次得到 $arrow(v)_("t") = arrow(v)_("i") + arrow(bold(a))t$。注意，两球的加速度都向下。两个球的下落运动也相同：从图上横向比较即可看出，在每段时间里一个球下降的量与另一个相同。描述/* p.95 */两球运动的唯一不同之处，是 $arrow(v)_("i")$ 的值。两球的加速度矢量 $arrow(bold(a))$ 相同。

在第 5 章中，$v_("t") = v_("i") + a t$ 描述的是沿路径具有恒定加速度的直线运动在任意时刻的速度。方程 $arrow(v)_("t") = arrow(v)_("i") + arrow(bold(a)) t$ 描述的则是沿任意路径运动在任意时刻的速度矢量，只要加速度矢量在大小和方向上都是恒定的。注意，加速度矢量不必沿路径方向，如图 6-18 中右侧球的例子。此外，$arrow(bold(a))$ 可以是具有合适单位的任何常矢量。我们为这些球求出的竖直向下的 $9.8 "m/sec"^2$，

// FIG 6-23: 线条图（六面板坐标图：Horizontal Components / Vertical Components 各三幅）、印刷页 p.95、图题全文：6-23 The horizontal and vertical components of the motion of the right-hand ball of Fig. 6-18 are analyzed using the graphical methods of Chapter 5. The positive x coordinate line is chosen to the right; the positive y coordinate line downward. As functions of time, we find that the horizontal component of position is x = (2.00 m/sec)t; the vertical component of position is y = ½(9.8 m/sec²)t². If we eliminated t from these two equations, we would obtain an equation for the path in space, y as a function of x. 可确认的图中标注：Horizontal Components：a_h = 0 m/sec²、v_h = +2.00 m/sec、x = (+2.00 m/sec)t；Vertical Components：a_v = +9.8 m/sec²、v_v = (+9.8 m/sec²)t、y = ½(+9.8 m/sec²)t²；纵轴 a_h (m/sec²)、a_v (m/sec²)、v_h (m/sec)、v_v (m/sec)、x (m)、y (m)；横轴 t (sec)，刻度 0 0.5 1.0 1.5。
// 图来源：CeTZ 重绘 p.95
#fig("6-23", fig-6-23())[用第 5 章的图解方法分析图 6-18 中右侧小球的水平分量与竖直分量。取 $x$ 轴正方向向右，$y$ 轴正方向向下。作为时间的函数，位置的水平分量为 $x = (2.00 "m/sec")t$；位置的竖直分量为 $y = 1/2 (9.8 "m/sec"^2)t^2$。若从这两个方程中消去 $t$，即可得到空间路径的方程，即 $y$ 作为 $x$ 的函数。]

// p.96
只是小球在地球表面附近自由运动时出现的一个特殊值。研究其他运动时，我们会发现 $arrow(bold(a))$ 的其他恒定值——还会发现随时间变化的加速度矢量。例如，推一下球，就能得到我们想要的任何 $arrow(bold(a))$。

== 变化的加速度

上一节我们描述了具有恒定矢量加速度的运动。我们引入矢量加速度来描述速度矢量如何变化。即使加速度矢量本身并不恒定，也可以用完全相同的方式引入它。我们定义为 $arrow(bold(a)) = Delta arrow(bold(v)) \/ Delta t$，其中 $Delta arrow(bold(v))$ 是在极短时间间隔 $Delta t$ 内 $arrow(v)$ 的矢量变化。这个矢量加速度与速度的变化 $Delta arrow(bold(v))$ 同向；由于这个变化不必与 $arrow(v)$ 同向，加速度 $arrow(bold(a))$ 相对于运动可以指向任何方向。正如上一节右侧小球的例子所见，它不必沿运动方向。

我们刚才定义的矢量加速度，是时间间隔 $Delta t$ 内的平均加速度。如果加速度本身随时间变化，$arrow(bold(a))$ 就依赖于所取的时间间隔。举个例子。假设一艘快艇沿图 6-24 (a) 所示路径运动。在时刻 $t_1$，它的速度矢量为 $arrow(v)_1$；在稍后的时刻 $t_2$，速度矢量为 $arrow(v)_2$。时间间隔 $Delta t = t_2 - t_1$ 内的平均加速度是多少？为此必须确定速度的矢量变化 $Delta arrow(bold(v)) = arrow(v)_2 - arrow(v)_1$。于是平均加速度为 $arrow(bold(a)) = Delta arrow(bold(v)) \/ Delta t$。过程如图 6-24 (b) 所示。求出 $arrow(v)_2$ 与 $arrow(v)_1$ 的矢量差，用 $Delta t$ 除 $Delta arrow(bold(v))$，然后在另一张图上以适当比例尺画出该时间间隔 $Delta t$ 的平均加速度矢量 $arrow(bold(a))$。

随着快艇继续行进，它的加速度可能变化。事实上，我们不认为它即使在 $t_1$ 到 $t_2$ 这段间隔内也保持恒定。在这种情况下，我们需要知道各个时刻 $t$ 的瞬时矢量加速度，而不只是各个时间间隔内的平均加速度矢量。

// FIG 6-24: 线条图（(a) 路径 + 速度矢量、(b) 矢量三角形 + 加速度构造）、印刷页 p.96、图题全文：6-24 To find the average acceleration in the interval Δt = t₂ − t₁, first find the vector difference Δv = v₂ − v₁ and divide this by Δt. The result is the average acceleration vector a, which can now be plotted with an appropriate scale as shown above. 可确认的图中标注：(a) t₁、t₂、v⃗₁、v⃗₂、"velocity" 比例尺 0 5 10 15 20 m/sec；(b) v⃗₁、v⃗₂、Δv⃗ = a⃗Δt、方框 a⃗ = Δv⃗/Δt、"acceleration"、比例尺 0 2.5 5.0 m/sec²、(a)、(b)。
// 图来源：CeTZ 重绘 p.96
#fig("6-24", fig-6-24())[为求 $Delta t = t_2 - t_1$ 间隔内的平均加速度，先求速度的矢量差 $Delta arrow(bold(v)) = arrow(v)_2 - arrow(v)_1$，再除以 $Delta t$。所得即为平均加速度矢量 $arrow(bold(a))$，可用适当的比例尺按上图画出。]

要求某一时刻 $t$ 的瞬时加速度矢量，就取包含该时刻 $t$ 的时间间隔越来越短时的平均加速度矢量。把给定时刻的瞬时加速度定义为当间隔 $Delta t$ 越来越小时，平均加速度 $Delta arrow(bold(v)) \/ Delta t$ 的极限。通常这个极限矢量有确定的大小和方向。

例如，假设图 6-25 给出快艇每隔 10 秒的相继速度矢量。若把这些矢量的尾端重合做成一张合成图，就得到图 6-26。图中还画出了每个相继时间间隔内的速度变化。可以看出，四个间隔中每一个的速度变化 $Delta arrow(bold(v))$，其大小和方向都各不相同。由于时间间隔相同，平均加速度也就不同。

如果不是用 10 秒的间隔，而是/* p.97 */

// FIG 6-25: 线条图（相隔 10 秒的相继速度矢量链）、印刷页 p.97、图题全文：6-25 Successive velocity vectors of the speedboat at 10-second time intervals. 可确认的图中标注：v⃗₀、v⃗₁、v⃗₂、v⃗₃、v⃗₄。
// 图来源：CeTZ 重绘 p.97
#fig("6-25", fig-6-25())[快艇每隔 10 秒的相继速度矢量。]

// FIG 6-26: 线条图（(a) 共起点速度矢量扇形 + (b) Δv 矢量折线）、印刷页 p.97、图题全文：6-26 The vectors of Fig. 6-25 are shown here drawn from the same origin. The acceleration is not constant in direction or magnitude, as shown in (b). 可确认的图中标注：(a) v⃗₀…v⃗₄；(b) Δv⃗ = v⃗₁ − v⃗₀、Δv⃗ = v⃗₂ − v⃗₁；(a)、(b)。
// 图来源：CeTZ 重绘 p.97
#fig("6-26", fig-6-26())[图 6-25 中的矢量在这里都从同一点画出。如 (b) 所示，加速度的大小和方向都不是常量。]

// FIG 6-27: 线条图（2 秒间隔的共起点速度矢量，(a)(b) 两幅，(b) 为淡色）、印刷页 p.97、图题全文：6-27 If we take 2-sec time intervals, the motion described in Fig. 6-25 looks like this when the vectors are drawn from the same origin. By taking a shorter time interval, the changes of velocity become more nearly equal. 可确认的图中标注：v⃗₂、v⃗₄、(a)、(b)。
// 图来源：CeTZ 重绘 p.97
#fig("6-27", fig-6-27())[若取 2 秒的时间间隔，图 6-25 所描述的运动在矢量都从同原点画出时就像这样。取较短的时间间隔后，速度的变化就更加接近相等。]

改用 2 秒的间隔，我们会得到图 6-27 所示的情形。由于图 6-27 的细节难以看清，图 6-28 用五倍放大画出了前 10 秒的放大图。注意，与图 6-26 (b) 相比，这里所有五个速度变化在大小和方向上都更为接近相同。

假如选取比 2 秒更短的时间间隔，相继的速度变化会更加相似。通常我们可以选足够短的时间间隔，使得从一个间隔到下一个间隔，加速度在大小或方向上都没有明显变化。理解了这里的"很短"，就可以说：时刻 $t$ 的瞬时矢量加速度，就是包含 $t$ 在内的一段极短时间间隔内的平均加速度。因此可以说，瞬时加速度是当 $Delta t$ 变得非常小时，比值 $Delta arrow(bold(v)) \/ Delta t$ 的极限：

$ arrow(bold(a)) = lim_(Delta t -> 0) frac(Delta arrow(bold(v)), Delta t). $

把矢量加速度与沿直线的加速度比较，我们学到的真正新东西是：_速度方向的变化_表明存在加速度。即使物体沿/* p.98 */

// FIG 6-28: 线条图（共起点速度矢量扇形）、印刷页 p.98、图题全文：6-28 When the time intervals become very short, the successive velocity changes are nearly equal in magnitude and direction. Here are the first 10 sec from Fig. 6-27. The vectors are magnified 5 times.
// 图来源：CeTZ 重绘 p.98
#fig("6-28", fig-6-28())[当时间间隔变得非常短时，相继的速度变化在大小和方向上都几乎相同。这里是图 6-27 的前 10 秒，矢量放大了 5 倍。]

弯曲路径以恒定速率运动，它也是有加速度的。最简单而重要的例子，是物体以恒定速率沿圆形路径运动。这是加速运动，而且加速度是变化的。图 6-29 画出了圆形路径，以及路径上相隔相等时间的一系列速度矢量。这些矢量长度都相同，但每一个所指的方向都彼此不同。如果像图 6-29 (b) 那样作速度图，把速度矢量都从同一点画出，我们看到相继的速度变化 $Delta arrow(bold(v))$ 也都长度相同而方向各异。由于相继的速度变化不互相平行，量度速度随时间变化的矢量加速度就不可能是恒定的。通过取越来越小的时间间隔，如图 6-29 (c)，可以看出瞬时加速度矢量在每一时刻都垂直于速度矢量。加速度矢量的大小恒定_且_加速度与速度矢量的

// FIG 6-29: 线条图（(a) 圆周路径 + 相切速度矢量、(b) 共起点速度扇形 + Δv、(c) 短间隔速度扇形）、印刷页 p.98、图题全文：6-29 Part (a) shows the velocity of a body moving at constant speed in a circular path. In (b) the velocity vectors are drawn from a common origin, showing that the changes in velocity are in different directions. When shorter time intervals are taken, as in (c), the instantaneous acceleration vector is seen to be perpendicular to the velocity vector. 可确认的图中标注：(a) v⃗₁…v⃗₅；(b) v⃗₁…v⃗₅、Δv⃗ = v⃗₃ − v⃗₂、Δv⃗ = v⃗₂ − v⃗₁；(c) v⃗₁、v⃗₃、Δv⃗ = a⃗Δt（两处引线）；(a)、(b)、(c)。
// 图来源：CeTZ 重绘 p.98
#fig("6-29", fig-6-29())[(a) 表示物体沿圆形路径以恒定速率运动时的速度。在 (b) 中，速度矢量都从同一点画出，可见速度的变化方向各不相同。当取更短的时间间隔时，如 (c)，可见瞬时加速度矢量与速度矢量垂直。]

// p.99
夹角始终为 $90 degree$，这意味着二者以同样的均匀速率转动。

在一般情况下，物体沿弯曲路径运动且速率不恒定时，在任一时刻加速度矢量与速度矢量成某个角度。如图 6-30 所示。若把加速度矢量分解成两个分量，一个沿路径，

// FIG 6-30: 线条图（弯曲路径 + 速度与加速度矢量，灰底）、印刷页 p.99、图题全文：6-30 The acceleration vector stands at some angle to the velocity vector in the case of motion along a curved path at nonconstant speed. 可确认的图中标注：path（两处）、v⃗₁、a⃗Δt。
// 图来源：CeTZ 重绘 p.99
#fig("6-30", fig-6-30())[沿弯曲路径以非恒定速率运动时，加速度矢量与速度矢量成某一角度。]

// FIG 6-31: 线条图（(a) a⃗Δt 的两个分量 + (b) v⃗₁、v⃗₂ 矢量图）、印刷页 p.99、图题全文：6-31 (a) Breaking the vector aΔt into components allows us to separate the two independent effects of acceleration on the velocity vector shown in Fig. 6-30, during the very brief time interval Δt. The component of aΔt along v₁ is the change in magnitude of v; the component perpendicular to v₁ changes the direction of v. (b) The new velocity v₂ at the end of the time interval equals v₁ + aΔt. 可确认的图中标注：(a) v⃗₁、"component of a⃗Δt along v⃗₁"、"component of a⃗Δt perpendicular to v⃗₁"、a⃗Δt；(b) v⃗₁、v⃗₂；(a)、(b)。
// 图来源：CeTZ 重绘 p.99
#fig("6-31", fig-6-31())[(a) 把矢量 $arrow(bold(a)) Delta t$ 分解，可以把图 6-30 所示在极短时间 $Delta t$ 内加速度对速度矢量的两种独立效应分开。$arrow(bold(a)) Delta t$ 沿 $arrow(v)_1$ 的分量改变 $arrow(v)$ 的大小，垂直于 $arrow(v)_1$ 的分量改变 $arrow(v)$ 的方向。(b) 时间间隔末的新速度 $arrow(v)_2$ 等于 $arrow(v)_1 + arrow(bold(a)) Delta t$。]

另一个垂直于路径，如图 6-31 (a)，我们就能把它们在极短时间 $Delta t$ 内对速度的影响分开。$arrow(bold(a)) Delta t$ 沿路径的分量是速率的变化，而垂直分量则给出速度矢量方向的变化。因此，我们可以预测在极短时间间隔 $Delta t$ 末速度矢量的大小和方向［图 6-31 (b)］。当然，由于一般情况下加速度矢量也随时间变化，我们必须只用小的时间间隔，否则对新速度矢量的预测会很不准确。

完全可以想出这样的实际运动：速率恒定、路径弯曲但不一定是圆形；例如本节开头讨论的快艇就可以满足这些条件。对于加速度与速度的关系，我们能说些什么？它们与匀速圆周运动的情形相比如何？由于速率不变，此时瞬时加速度不可能有沿路径的分量。加速度矢量垂直于速度矢量，即在所有点都垂直于路径。然而，加速度矢量的大小会沿路径逐点变化：路径弯曲越急的地方越大，越接近直线的地方越小。因此，沿圆形路径以恒定速率运动，只是速度矢量与加速度矢量互相垂直的众多运动中的一种。它只是加速度大小恒定这一特殊情形。

== 运动的描述；参考系

我们研究矢量，主要是为了描述运动：描述物体在空间中的相继位置，以及它穿过这些位置有多快。华尔兹舞优雅的动作，可以（虽有些乏味地）完整描述为舞者双手、双脚及身体其余部分的一系列位置，每个瞬间对应一个恰当的位置。事实上，/* p.100 */随着音乐跳舞本身就意味着一种时间量度：每个音符都有相应的舞步图形，每个音符都对应一个恰当的瞬间。

最简单、最基本的运动，是单个物体的运动，我们没有必要区分它的各个部分——或者因为我们观察不到它们，或者因为它们彼此保持固定。一颗行星，如木星，在天空中运动。我们可以用想象中从地球画到木星的矢量来表示它每一时刻的位置。一架飞机沿着飞往某个目的地的航线嗡嗡飞行，它的位置同样可以用矢量表示（图 6-32）。行星和飞机都不是微小的点；若想知道它们内部发生的事，我们所需的信息远多于这些位置矢量所能提供的。但对于天文学或航海的许多需要来说，把每一个都看作矢量端点上的一个点就足够了。随着行星或飞机的运动，矢量也随之运动，其大小和方向都在改变。

// FIG 6-32: 线条图（飞机与三条位置矢量）、印刷页 p.100 右栏上；图中标注：present position、future position、past position、P、$\arrow(bold(R))_1$（past 方向）、$\arrow(bold(R))_2$（present 方向）、$\arrow(bold(R))_3$（future 方向）；原书图注全文：6-32 The positions of an airplane with respect to a point may be shown by position vectors giving distance and direction.
// 图来源：CeTZ 重绘 p.100
#fig("6-32", fig-6-32())[飞机相对于某一点的位置，可以用给出距离和方向的位置矢量来表示。]

在我们的每个例子中，位置矢量都从某个可辨认的点（称为原点）指向运动物体：从地球指向木星，从控制塔指向飞机。此外，运动总是相对于某个参考系来量度的，位置也是如此。例如，飞机的运动是相对于地球表面描述的，图 6-18 中落球的运动也是。

飞机相对于另一架飞机的运动，可能与它相对于地面的运动大不相同。图 6-18 中被抛出的球，相对于图左侧下落的那个球而言，正好是匀速运动。木星相对于太阳的运动，比它相对于地球的运动更简单。对于行驶中汽车的司机来说，相对于地球竖直下落的雨滴几乎是水平地朝他冲来。运动的描述因我们用来描述它的参考系不同而异。

一般说来，我们希望用使运动显得简单的方式来观察运动。因此，我们在心理上把自己置于一个使运动易于描述的参考系中，并从最方便的点画出确定物体位置的位置矢量。再举一个例子说明我们的意思。假设我们站在地球上，观察汽车缓慢移动的车轮轮缘上一点的运动。该点沿图 6-33 所示的曲线运动，这是一条称为摆线的复杂曲线。以我们/* p.101 */所在位置为原点、指向车轮上该点的位置矢量，运动得极其复杂。但地球上的一点并不总是位置矢量的最方便原点。我们最好坐进汽车，把头伸出窗外看车轮。这时轮上那一点稳定地绕圆周运动，位置矢量的运动看上去简单得多。


在描述运动时，我们尽量把原点放在最方便的地方，即使有时我们在物理上无法去那里。例如，若用以地球为原点的位置矢量描述行星的运动，它们看起来非常复杂。哥白尼指出，若假定太阳是太阳系的中心，并把位置矢量的原点移到太阳，行星运动的描述就简单得多。自从哥白尼指出把原点放在方便位置的重要性以来，恰当选择原点一直是物理学家用简单术语描述运动的一项重要技巧。

// FIG 6-33: 照片（长曝光：滚动车轮轮缘一点的光迹形成摆线，轮心另一点的光迹为直线）、印刷页 p.100 底部通栏；原书图注全文：6-33 Path of a point on the rim of a rolling wheel. This curve, a cycloid, shows the path as it appears to an observer standing alongside. One small light was mounted on the rim of a wheel, and another light at the center. The camera shutter was held open while the wheel rolled.
// 图来源：扫描裁剪 p.100
#fig("6-33", image("/books/pssc-physics-2e/figures/fig6-33.png", width: 100%))[滚动车轮轮缘上一点的路径。这条曲线称为摆线，显示的是站在旁边的观察者所看到的路径。轮缘上安装了一个小灯，轮心处安装了另一个小灯。车轮滚动时相机快门一直开着。]

== 运动学与动力学

我们讨论的内容，属于物理学中称为_运动学_的分支（源自希腊词 _kinema_，意为"运动"）。它是本学科中处理运动描述的部分，不考虑是什么在运动，也不考虑是什么引起了运动。力学的科学，乃至物理学的很大一部分，都受运动研究的支配；但只有把研究扩展到所谓的_动力学_（源自希腊词 _dynamis_，意为"力"），这种研究才算完整。在动力学中，人们讨论运动的原因、运动的是什么，以及它的性质如何影响运动。在运动学研究中，我们只需测量位置和时间；而在动力学中，还必须考虑引起、阻止和决定运动的推与拉。

运动可以很简单，也可以很复杂。物理学的方法是先分析较简单的情形，从中尽可能有所收获，再走向越来越复杂的情形。以为物理学的一门浅显入门课就能解释/* p.102 */海岸上浪花的破碎、天空中喷气式飞机的航迹或柴油机错综复杂的节律，那就错了。但这些运动以及更多别的运动，都可以沿着我们在简单情形中概述的同一套分析方法加以处理。当运动的不是卵石或汽车那样单个独立的物体，而是空气或水这样的整片流体时，就连运动学也可能变得困难。旋转的螺旋桨和飞行中的棒球（图 6-34）后方的涡流确实很复杂。研究它们是一种专门的梳理工作，需要大量的"记账"操作来跟踪运动空气的每一小块。为此需要强有力的数学方法，但解决这类问题所用的基本思想正是从我们上面的讨论中延伸出来的；其背后的定律并无不同。不过，对于显然在运动学上很复杂的东西，人们完全有理由警惕过于简单的解释。不通过实验检验理论，或者不用理论解释实验结果，就既无法设计飞机，也无法理解天气。我们必须在理论与对真实复杂运动的实验研究之间反复往返。尽管如此，这样一种过程已经并将继续带来巨大的进步。在自然界运动的整个领域中——无论地球上还是天空中，我们的大型机器还是交通工具——迄今尚未发现任何力学分析不适用的情形。运动学难的地方，进展就慢；运动学要求不高的地方，进展就快。在本课程中，我们试图学习基本原理，不想造成一种错误印象，似乎就没有值得关注的复杂情形了；其实是有的，尤其是在技术中。工程技术的目标是为人们做出可用的东西；而物理学这样一门科学的目标，是理解，从而预测和控制。在物理学中，我们挑出简单的情形加以考察，即使达到它既昂贵又困难。在工程中，这项研究所建立的有条不紊的方法被煞费苦心且常常才华横溢地应用于越来越复杂的情形，这些情形对人有着明确的用处。那种复杂的、反复试验的推广，始终建立在简单且已被充分理解的事物这一基础之上。

// FIG 6-34: 照片（上下两幅半色调：上＝快速旋转的球把气流带走（棒球曲线球）；下＝4080 rpm 螺旋桨后的涡流）、印刷页 p.101 右栏（两幅叠置，占满整栏高）；原书图注全文：6-34 (Above) The motion imparted to air particles by a rapidly spinning ball, such as a pitcher throws for a curve, is an example of a very complex form of motion. (Below) Eddies formed behind a propeller spinning at 4080 rpm. This is another example of a highly complex motion. (Courtesy: F. N. M. Brown.)
// 图来源：扫描裁剪 p.101（上下两幅）
#fig("6-34", [
  #image("/books/pssc-physics-2e/figures/fig6-34a.png", width: 55%)
  #image("/books/pssc-physics-2e/figures/fig6-34b.png", width: 55%)
])[(上) 快速旋转的球（如投手投出的曲线球）赋予空气粒子的运动，是一种非常复杂的运动形式。(下) 以 4080 rpm 旋转的螺旋桨后方形成的涡流。这是高度复杂运动的又一个例子。（F. N. M. 布朗提供。）]

== 光速

我们早先指出过，从日常经验出发可以作出广泛的延伸或外推。刚才我们所做的正是这种事：把对运动的研究建立在由经验建立起来的空间和时间观念之上。但若把这些图景推得太远，它们就可能出错，需要加以检验。五十年来，我们不断发现：我们通常的空间和时间观念，对于日常注意到的大多数运动极为可靠，却不适用于极快的运动。当速度开始达到与光速同一数量级时，我们刚讨论过的运动学便开始失效。结果表明，速率标度不能无限延伸；若把速度加得过大，就会进入加法规则失效的区域。于是出现了一个无法超越的天然速度极限。这个普适的速度极限就是自由空间中的光速，已知它非常接近 $3 times 10^8 "m/sec"$。最快的火箭的速度不超过约 $2 times 10^4 "m/sec"$。高达 $10^5 "m/sec"$ 的速度覆盖了太阳系中一切大物体的整个速度范围——从行星、流星到人类制造的工程装置。只有小粒子，如电子及其同类，运动得明显更快，它们十分接近光速。研究它们需要相对论运动学的观念。但对其余一切——太阳系天文学、工程技术或任何宏观尺度的实验室物理学——我们学过的牛顿运动学已经足够精确。这整个课题是一个例子：你可以从在很宽范围内成立得很熟悉的观念出发，而到达另一个数量级时把它们彻底改造。熟悉的观念可以被修改以适应极端条件，这并不否定它们在最初建立并经过充分检验的领域中的意义和用处。只要速度远小于光速，牛顿运动学就是相对论运动学的良好近似。

// p.103
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[家庭、书桌与实验室]]]

  + #short-problem("6-2")[你可以按任意顺序，依次走以下距离：(a) 正东走 3 米；(b) 正北走 2 米；(c) 正西走 3 米。走完后，你离出发点最远可能有多远？（§06-2）]

  + 证明两个互相垂直、长度相等的矢量之和与差也互相垂直，且长度相等。

  + 一个人按如下路线行走：从家里出发，向东走四个街区，向北走三个街区，向东走三个街区，向南走六个街区，向西走三个街区，向南走三个街区，向东走两个街区，向南走两个街区，向西走八个街区，向北走六个街区，再向东走两个街区。此时他离家多远、在什么方向？

  + 假设有三根长分别为 4.00、5.00 和 6.00 ft 的木棍，可以把它们的端点按 $90 degree$ 角连接起来。\
    #h(1em)\(a) 木棍未连接的两个端点之间可能的最大位移是多少？\
    #h(1em)\(b) 位移矢量可以按任意顺序相加，结果相同。为什么本题中改变木棍的次序，两端之间的距离却不同？

  + #short-problem("6-3")[(5)(6 km/hr, west) 与 (5 hr)(6 km/hr, west) 有何区别？（§06-3）]

  + (a) 求把一个 2 cm 向东的矢量与一个 3 cm 向西北的矢量相加的结果。\
    #h(1em)\(b) 求把一个 8 cm 向东的矢量与一个 12 cm 向西北的矢量相加的结果。\
    #h(1em)\(c) 比较 (a) 与 (b) 的结果，陈述一条关于把两矢量相加的定理：这两矢量分别是另一对矢量的倍数。你能一般地证明这条定理吗？

  + #short-problem("6-4")[如果你乘坐一只被风以恒定速度吹着走的气球，手里拿着一面很轻的布旗，旗子会朝哪个方向飘？（§06-4）]

  + 假设一架飞机以 100 mph 的恒定速率沿周长为 10 英里的圆周飞行。\
    #h(1em)\(a) 转过四分之一圈时，速度的变化是多少？\
    #h(1em)\(b) 转过半圈时，速度的变化是多少？

  + 一架飞机保持正南航向，空速为 540 mi/hr，穿过一股以 250 mi/hr 向东运动的急流。\
    #h(1em)\(a) 飞机相对于地面朝什么方向运动？\
    #h(1em)\(b) 飞机相对于地面的速率是多少？\
    #h(1em)\(c) 15 分钟内飞机在地面上飞过多少距离？

  + 一架飞机飞往起点正东 200 英里处的目的地，风从西北方向吹来，风速 30 mi/hr。飞行员希望在 40 分钟内完成航程。\
    #h(1em)\(a) 应保持什么航向？\
    #h(1em)\(b) 应以多大的空速飞行？

  + 一艘轮船在某海域以 25 km/hr 的速度正南航行，该海域的风从西南方向吹来，风速 18 km/hr。烟囱冒出的烟迹与正北方向成多大角度？

  + 一个人以 4.0 mi/hr 的速度"横渡"一条河（即船头始终与水流成直角）。河水流速 6.0 mi/hr，河宽 0.20 mi。\
    #h(1em)\(a) 他的船相对于河岸实际朝什么方向行驶？\
    #h(1em)\(b) 他渡河需要多长时间？\
    #h(1em)\(c) 他的登陆点在出发点下游多远处？\
    #h(1em)\(d) 若没有水流，他渡河需要多长时间？

  + #short-problem("6-5")[若取北和东为相互垂直的参考方向，一个大小为 100 mi/hr、方向为南偏西 $30 degree$ 的速度矢量的分量是什么？（§06-5）]

  + #short-problem("6-5")[若 $x$ 轴与 $y$ 轴是相互垂直的参考方向，一个沿 $x$ 方向、长度为 2 的矢量在 $y$ 方向的分量是多少？（§06-5）]

  + 一位移沿相互垂直的 $x$、$y$、$z$ 轴的分量分别为 4.00 m、2.50 m 和 8.50 m，其大小是多少？ // 原书作 `4.00 m.`（句点，印刷错误），订正为逗号，见英文版 REVISIONS.md 第十六节

  + #short-problem("6-6")[假设有人告诉你图 6-18 表示两个被_向上_抛出的球。为使图与右侧小球的运动相符，图 6-21 应如何改变？（§06-6）]

  + #short-problem("6-7")[恒定速率运动是否只能沿直线或圆周路径？（§06-7）]

  + #short-problem("6-7")[恒定速率的运动怎么可能是加速运动？（§06-7）]

  + 一个物体以 2.0 m/sec 的恒定速率沿圆形路径运动，在 3.0 秒内方向改变了 $30 degree$。\
    // p.104
    #h(1em)\(a) 它的速度变化是多少？\
    #h(1em)\(b) 这 3.0 秒内它的平均加速度是多少？

  + 一只手表的秒针长 2.0 cm。\
    #h(1em)\(a) 计算针尖的速率。\
    #h(1em)\(b) 针尖在 0.0 秒时的速度是多少？在 15 秒时呢？\
    #h(1em)\(c) 计算 0.0 秒到 15 秒之间速度的变化。\
    #h(1em)\(d) 计算 0.0 秒到 15 秒之间的平均矢量加速度。

  + #short-problem("6-8")[从另一个完全相同的秋千上观察一个秋千的运动，这两个秋千同时以同样方向、同样推力启动。请描述所见到的运动。（§06-8）]

  + #short-problem("6-8")[在图 6-18 中，停在另一个球上的苍蝇会看到左侧小球怎样运动？（§06-8）]

  + 把一只小虫放在留声机唱盘中心，它以恒定速率径直朝唱盘边缘上的一点爬行。唱盘转速为每分钟 16 转，小虫从中心爬到边缘需要 15 秒。请描述你从上方看到的这只虫的运动。

  + 一架飞机以 320 km/hr 的速度向北飞行，正好从另一架以 260 km/hr 向东飞行的飞机下方通过。\
    #h(1em)\(a) 相遇 20 分钟后，第二架飞机相对于第一架飞机的位移的水平分量是多少？50 分钟后呢？\
    #h(1em)\(b) 向东飞行的飞机相对于向北飞行的飞机的速度的水平分量是多少？\
    #h(1em)\(c) 这个速度矢量（相对于地球）的方向是否改变？

  + 一艘远洋客轮以 18 km/hr 航行。甲板上一位乘客以 4.0 m/sec 的速率向船尾走去。走了 30 米后，他向右转，以同样的速率走向距转弯处 12 米的栏杆。\
    #h(1em)\(a) 他向船尾走时以及走向栏杆时，相对于水面的速度各是多少？\
    #h(1em)\(b) 画出他这一散步过程相对于水面的位移矢量。他相对于出发点的总位移是多少？
]

=== 延伸阅读

这些推荐书目并不详尽，仅限于那些被认为特别有用、同时又容易找到的著作。

伽利略（GALILEO GALILEI），_《关于两门新科学的对话》（Dialogues Concerning Two New Sciences）_，H. 克鲁与 A. 德·萨尔维奥译。Macmillan，1914 年。（Dover 重印。）题为"第四日"的一节。

霍尔顿（HOLTON, G.）与罗勒（ROLLER, D. H. D.），_《近代物理科学基础》（Foundations of Modern Physical Science）_。Addison-Wesley，1958 年。（第 3 章）

罗杰斯（ROGERS, ERIC M.），_《探究的心智与物理学》（Physics for the Inquiring Mind）_。Princeton University Press，1960 年。书中有许多矢量运算的例题。（第 2 章）

_《矢量——大学物理入门的程序化教材》（Vectors—A Programmed Text for Introductory Physics）_。Appleton-Century-Crofts，1962 年：Basic Systems。对希望在矢量的加法与减法方面获得更多讲解和练习的学生来说，这是一本极好的书。
