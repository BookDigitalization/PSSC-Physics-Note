// 第 22 章 — 动量与动量守恒（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch22.typ
// 英文原名：Momentum and the Conservation of Momentum
// 中文暂译名（待术语表定稿）：动量与动量守恒
#import "/common/series-zh.typ": *
#import "/books/pssc-physics-2e/figures/ch22-figures.typ": *

= 动量与动量守恒

// p.378
== 冲量

试着让一只棒球和一颗 16-lb 的铅球以相同的速度运动。如你所知，要让铅球动起来要难得多。如果你施加一个恒力 $arrow(bold(F))$ 持续 $Delta t$ 时间，速度的变化由 $m Delta arrow(bold(v)) = arrow(bold(F)) Delta t$ 给出。因此，为了得到相同的 $Delta arrow(bold(v))$，你要加速的质量 $m$ 越大，乘积 $arrow(bold(F)) Delta t$ 就必须越大。

要让一颗 16-lb 的铅球从静止开始运动，并获得与棒球（同样从静止开始）相同的末速度，我们必须要么推得更用力，要么推得更久。真正起作用的是乘积 $arrow(bold(F)) Delta t$。这个乘积 $arrow(bold(F)) Delta t$ 自然地度量了我们为改变运动而推得多用力、推得多久。它叫作力的_冲量_。

我们可以用许多不同的方式施加给定的冲量：短时间的大力、较长时间的小力，甚至是作用过程中不断变化的力。在图 22-1 中，我们把一个恒力 $F$ 对它作用的时间作图。图形只是一条水平直线，位于时间轴上方高度 $F$ 处，长度为 $Delta t = t_2 - t_1$，即力作用的时间。这条线下方矩形的面积是 $F Delta t$，也就是该时间间隔内冲量的大小。（冲量的方向与力的方向相同。）对任何时间间隔内的恒力，我们总可以用该时间间隔内力—时间曲线下的面积得出冲量的大小，而冲量的方向就是力的方向。

现在假设力从恒定值 $arrow(bold(F))_1$ 变为恒定值 $arrow(bold(F))_2$。在 $Delta t_1$ 时间内力是恒定的，冲量为 $arrow(bold(F))_1 Delta t_1$。这个冲量使运动产生变化 $m (Delta arrow(bold(v)))_1$。在接下来的时间间隔 $Delta t_2$ 内，力再次恒定，这次是 $arrow(bold(F))_2$，于是有一个冲量 $arrow(bold(F))_2 Delta t_2$，它使运动产生变化 $m (Delta arrow(bold(v)))_2$。也就是说，

$ arrow(bold(F))_1 Delta t_1 = m (Delta arrow(bold(v)))_1 $

以及

$ arrow(bold(F))_2 Delta t_2 = m (Delta arrow(bold(v)))_2. $

如果按矢量加法把这两个式子相加，就得到

$ arrow(bold(F))_1 Delta t_1 + arrow(bold(F))_2 Delta t_2 = m (Delta arrow(bold(v)))_1 + m (Delta arrow(bold(v)))_2 \
  = m[(Delta arrow(bold(v)))_1 + (Delta arrow(bold(v)))_2]. $

因此，在 $Delta t = Delta t_1 + Delta t_2$ 期间的总冲量，恰好等于质量乘以 $Delta t$ 期间矢量速度的总变化。

// p.379
// FIG 22-1: 线条图（恒力 F 对时间作图，纵轴 Force (newtons)、横轴 Time (seconds)，矩形高 F、宽 Δt = t₂ − t₁，阴影面积 FΔt），印刷页 p.379 左栏；原书图注全文：22-1 A constant force F is plotted against time for the interval t₂ − t₁ = Δt. The area FΔt under the curve gives the impulse of this force in time Δt.
// 图来源：CeTZ 重绘 p.379
#fig("22-1", fig-22-1())[在 $t_2 - t_1 = Delta t$ 的时间间隔内，把恒力 $F$ 对时间作图。曲线下的面积 $F Delta t$ 给出了该力在时间 $Delta t$ 内的冲量。]

当我们处理连续变化的力时，仍可以把各个短时间间隔内的冲量全部加起来，从而得到总冲量。我们可以把每个时间间隔取得如此之短，使得 $arrow(bold(F))$ 在此期间实质上保持恒定。于是，作为所有 $arrow(bold(F)) Delta t$ 之和的总冲量，就给出了运动的总变化 $m Delta arrow(bold(v))$。

当力的大小变化但方向始终不变时，我们可以通过求 F-t 曲线下的面积来把各冲量相加。一个简单的例子见图 22-2，力连续变化的一个例子见图 22-3。然而，如果力的方向发生变化，这种图解方法就不够了。我们必须把各个小冲量 $arrow(bold(F)) Delta t$ 按它们各自正确的方向相加，用矢量加法求出总冲量。如果第一个小冲量发生在时刻 $t$，此时运动物体的速度为 $arrow(bold(v))$，而最后一个冲量发生在时刻 $t'$，此时物体的速度为 $arrow(bold(v))'$，那么

$ "total impulse" = m(arrow(bold(v))' - arrow(bold(v))) = m arrow(bold(v))' - m arrow(bold(v)). $

（我们将经常使用符号 $'$，读作"撇"，用来区分较晚时刻的量与同一量在较早时刻的值。）

// p.379 左栏末 "…the size of the forces" 与右栏首 "which act during the collision…" 为同一句跨栏续接，按阅读顺序合并。
一个大力的作用时间往往非常短。想一想你用球拍击打网球，或者两个钢球相撞时会发生什么。如果没有最精密的设备，就很难知道碰撞过程中作用力的大小。但通过观察 $m arrow(bold(v))$ 的净变化，很容易求出力的总冲量。作用时间很短、且只知道乘积 $arrow(bold(F)) Delta t$ 的力，叫作冲力。

// FIG 22-2: 线条图（阶梯状力-时间图，纵轴 Force、横轴 Time，前段高 F₁ 历时 Δt₁、后段高 F₂ 历时 Δt₂，阴影面积为总冲量），印刷页 p.379 右栏；原书图注全文：22-2 The force is F₁ in the time interval Δt₁, and changes to F₂ in time interval Δt₂. If the direction does not change, the total impulse in time Δt₁ + Δt₂ is F₁Δt₁ + F₂Δt₂, the shaded area under the curve.
// 图来源：CeTZ 重绘 p.379
#fig("22-2", fig-22-2())[在 $Delta t_1$ 时间间隔内力为 $F_1$，在 $Delta t_2$ 时间间隔内变为 $F_2$。如果方向不变，则在 $Delta t_1 + Delta t_2$ 内的总冲量为 $F_1 Delta t_1 + F_2 Delta t_2$，即曲线下的阴影面积。]

// FIG 22-3: 线条图（连续变化的力-时间曲线，纵轴 Force、横轴 Time，标出小矩形阴影面积 FΔt 与短间隔 Δt），印刷页 p.379 右栏下部；原书图注全文：22-3 When the force is continually changing, we can break up the area under the F-t curve into a large number of small areas that are nearly rectangles. (See shaded area.) Each such area FΔt is a little impulse. The total impulse is the sum of all these small impulses. Therefore, as long as the force points in the same direction, the area under the curve is the total impulse.
// 图来源：CeTZ 重绘 p.379
#fig("22-3", fig-22-3())[当力不断变化时，我们可以把 F-t 曲线下的面积分成大量近似为矩形的小面积（见阴影部分）。每一个这样的面积 $F Delta t$ 就是一个小冲量。总冲量就是所有这些小冲量之和。因此，只要力始终指向同一方向，曲线下的面积就是总冲量。]

// p.380
// FIG 22-4: 照片（高速摄影：网球拍击球瞬间，球与拍面大幅变形），印刷页 p.380 左栏；原书图注全文：22-4 This high-speed photograph shows a familiar example of an impulsive force. Notice the large distortion of the racket and the ball. (Courtesy: Harold E. Edgerton.)
// 图来源：扫描裁剪 p.380
#fig("22-4", image("/books/pssc-physics-2e/figures/fig22-4.png", width: 100%))[这张高速摄影照片展示了一个常见的冲力例子。注意球拍和球的巨大变形。（供图：Harold E. Edgerton。）]

== 动量

假设我们把相同的冲量施加到两个很不相同的物体上，比如一只棒球和一颗 16-lb 的铅球，两者起初都静止。由于这两种情况下 $m arrow(bold(v))$ 这个量的初值都是零，而且施加的冲量相等，所以棒球和铅球的末值 $m arrow(bold(v))'$ 将相等。然而，由于铅球的质量远大于棒球的质量，铅球的速度将远小于棒球的速度。可见，乘积 $m arrow(bold(v))$ 是一种与单看 $arrow(bold(v))$ 很不相同的运动度量，但它在物理学中将证明极其重要。我们把它叫作物体的_动量_，用千克·米/秒来度量。由于我们会经常用到动量，引入符号 $arrow(bold(p))$ 来表示一个物体的动量：

$ arrow(bold(p)) = m arrow(bold(v)). $

速度与动量虽然有联系，但告诉我们的是不同的事情。知道速度，只告诉我们物体运动得多快（以及朝哪个方向）。它完全没有告诉我们使物体运动起来需要付出多大的努力，也没有告诉我们使它停下来需要多大的努力。另一方面，动量并不告诉我们物体的速率（尽管它告诉我们物体运动的方向），但它决定了使物体动起来所需的冲量，以及使它停下所需的冲量。简言之，速度是一个运动学量——它参与对何时何地的几何描述；而动量是一个动力学量，它与冲量相联系，因而与质量运动发生变化的原因相联系。

注意，动量并不取决于物体是以何种方式获得目前这个运动的。方程 $arrow(bold(p)) = m arrow(bold(v))$ 中只包含质量以及它此刻的运动。使它动起来的冲量，可能以无穷多种方式中的任何一种施加（正如我们在上一节中所知道的），或者，就我们关心的问题而言，这个质量也许一直就以动量 $arrow(bold(p))$ 运动着。同样，使这个质量停下来所需的冲量，可以用无穷多种方式施加，也可以根本不施加；我们仍然能从当前的动量知道它会有多大。要使物体停下来，需要施加一个等于 $-m arrow(bold(v))$ 的反向冲量，不管我们是用大/* p.381 */力短时间，还是用小力长时间。

// p.380 末句 "whether we use a big" 与 p.381 左栏首 "force and short time…" 为同一句跨页续接，按阅读顺序合并，行内标 /* p.381 */。
由于动量与牛顿定律 $arrow(bold(F)) Delta t = m Delta arrow(bold(v))$ 中自然出现的冲量相联系，我们预期动量会自然地纳入牛顿动力学。事实上，牛顿就是用动量 $m arrow(bold(v))$ 来表述他的运动定律的，他把动量称为"运动的量"。我们可以很容易地用动量的变化而不是速度的变化来表述牛顿定律：

$ arrow(bold(F)) Delta t = m Delta arrow(bold(v)) = m(arrow(bold(v))' - arrow(bold(v))) $

其中 $arrow(bold(v))$ 和 $arrow(bold(v))'$ 分别是冲量 $arrow(bold(F)) Delta t$ 作用前后的速度。但上一方程的右边可以写成：

$ m(arrow(bold(v))' - arrow(bold(v))) = m arrow(bold(v))' - m arrow(bold(v)) = arrow(bold(p))' - arrow(bold(p)) = Delta arrow(bold(p)), $

即动量的变化。因此

$ arrow(bold(F)) Delta t = Delta arrow(bold(p)); $

换句话说，冲量等于动量的变化。于是，在 $Delta t$ 内产生所需冲量的平均力就是

$ overline(F)_"av" = (Delta arrow(bold(p)))/(Delta t). $

如果实际的力在变化，只要我们知道动量随时间如何变化，就能求出任一时刻力的瞬时值。我们只需把 $Delta t$ 取得越来越小，直到找到一个不因 $Delta t$ 再减小而发生多大变化的 $(Delta arrow(bold(p)))/(Delta t)$ 值。换句话说，瞬时力是

$ arrow(bold(F)) = lim_(Delta t -> 0) (Delta arrow(bold(p)))/(Delta t). $

任一时刻的力等于动量的变化率。牛顿最初正是以这种形式、而不是以 $arrow(bold(F)) = m arrow(bold(a))$ 的形式表述他的定律的。

对于讨论单个物体的运动，牛顿定律的两种形式同样方便。动量的极端重要性将在接下来几节中显现出来，那时我们要处理两个彼此施力的物体的运动。

// FIG 22-5: 示意图（两幅：(a) 男孩与男人立于冰上面对面；(b) 互推后分开，男孩 .40 m/sec 向左、男人 .25 m/sec 向右），印刷页 p.381 右栏上部；原书图注全文：22-5 On a frozen pond a 50-kg boy pushes on 80-kg man hard enough to give him a speed of 0.25 m/sec. The boy moves off at 0.40 m/sec.
// 图来源：CeTZ 重绘 p.381
#fig("22-5", fig-22-5())[在结冰的池塘上，一个 50-kg 的男孩推一个 80-kg 的男人，推得足够用力，使男人获得 0.25 m/sec 的速率。男孩则以 0.40 m/sec 的速率退开。]

== 两物体相互作用时动量的变化

一个男孩和一个男人并肩站在一片光滑的冰面上。男孩推了男人一把，两人都动起来，朝相反方向滑开，男孩滑得比男人稍快些。如果做这样的实验，我们会发现：只要两个人起初静止，其中一人推另一人，他们就会朝相反方向离去。我们还发现，他们的速率与各自的质量成反比。例如，一个 50-kg 的男孩推一个 80-kg 的男人，用力大到使男人以 .25 m/sec 离去，那么男孩会以 .40 m/sec 沿相反方向退开（图 22-5）。

这些实验事实，用男人的动量和男孩的动量来表达最为方便。男人的动量为 $m v = 80 "kg" times 0.25 "m/sec" = 20 "kg-m/sec"$，男孩沿相反方向的动量为 $m v = 50 "kg" times 0.40 "m/sec"/* p.382 */ = 20 "kg-m/sec"$。推过之后，两人的动量大小相等、方向相反。

// 图 22-6 原书印于 p.382 左栏页首（在跨页续句之前），按内容顺序置于引用段之后；图 22-7 原书跨双栏印于 p.382 页底。
// FIG 22-6: 照片（两个 Dry Ice pucks，中间夹一根用线扎住的压缩弹簧），印刷页 p.382 左栏上部；原书图注全文：22-6 The apparatus used to show a simple kind of explosion. A compressed spring is held between two Dry Ice pucks. The spring is screwed to the larger puck and secured by a thread.
// 图来源：扫描裁剪 p.382
#fig("22-6", image("/books/pssc-physics-2e/figures/fig22-6.png", width: 100%))[用来演示一种简单"爆炸"的装置。一根压缩的弹簧夹在两个干冰冰球之间。弹簧拧在较大的冰球上，并用一根线固定住。]

利用干冰冰球，我们可以精确地做上面描述的这类实验。我们把弹簧的一端拧在一个冰球的边缘上，把弹簧弯过来，用线把两端扎在一起（图 22-6）。然后把第二个冰球放在第一个旁边，如图所示。当线被烧断时，弹簧会猛地弹开，把第二个冰球推开。让两个冰球在一块水平的玻璃板上静止，我们烧断线，看看弹簧"爆炸"时会发生什么。两个冰球随后的运动如图 22-7 所示。

在这个实验中，大冰球的质量（包括装在它上面的弹簧）为 3.9 kg，小冰球的质量为 2.0 kg。看一眼照片就知道两个冰球朝不同方向飞出。在每次闪光之间的间隔里，小冰球移动的距离都比大冰球远。小冰球获得的速度必定大于大冰球。通过对照片作测量可以看出，推开之后小冰球以 0.48 m/sec 运动，大冰球以 0.24 m/sec 运动。小冰球的动量为 $m v = 2.0 "kg" times 0.48 "m/sec" = 0.96 "kg-m/sec"$，方向向右；大冰球的动量为 $m v = 3.9 "kg" times 0.24 "m/sec" = 0.94 "kg-m/sec"$，方向向左。在实验精度范围内，这两个动量大小相等、方向相反。

通过观察两个从静止开始、彼此相互作用的物体的运动，我们一次又一次地发现，由此产生的动量变化总是大小相等、方向相反。至于相互作用力由什么产生，这无关紧要。它们可以来自我们的肌肉、来自变形的弹簧，也可以来自化学爆炸。

再以化学爆炸为例。当一个人开枪时，炸药产生的气体在枪管内施加猛烈的力。子弹被推向一个方向，步枪则被推向相反方向。我们可以证明步枪的动量与子弹的动量大小相等、方向相反：把步枪用长绳悬挂起来，对子弹拍下适当的闪光照片，并测定反冲的步枪那慢得多的运动所需的时间。在通常使用中，枪的反冲速度会因肩膀施加的冲量而迅速/* p.383 */减小，事后测量它的动量，就不那么直接显示出这种相等与相反的关系了。

// p.382 末 "rapidly de-" 与 p.383 右栏首 "creased by an impulse…" 为跨页断字，按断字还原规则合并为 "decreased"，行内标 /* p.383 */。
// FIG 22-7: 频闪照片（multiple-flash，弹簧弹开后两冰球向相反方向运动的多重曝光，下方有厘米刻度尺），印刷页 p.382 页底跨双栏；原书图注全文：22-7 A multiple-flash picture of the motion of the two pucks after being pushed apart by the spring. The flash rate was 4 per second, and the scale is in centimeters.
// 图来源：扫描裁剪 p.382
#fig("22-7", image("/books/pssc-physics-2e/figures/fig22-7.png", width: 100%))[弹簧把两个冰球推开之后，它们运动的频闪照片。闪光频率为每秒 4 次，标尺以厘米为单位。]

// 以下为 p.383 内容（页界 /* p.383 */ 已标在上段跨页续句处）。
// FIG 22-8: 频闪电影帧（七幅放大画面，等质量台球对心碰撞，入射球停下、被撞球以同样速度前进；带刻度尺），印刷页 p.383 左栏；原书图注全文：22-8 Enlarged movie frames showing a head-on collision between two billiard balls of equal mass. The time interval between pictures is 1/48 second; the scale is in centimeters. Notice that all of the momentum of the incident ball is transferred to the ball initially at rest.
// 图来源：扫描裁剪 p.383
#fig("22-8", image("/books/pssc-physics-2e/figures/fig22-8.png", width: 60%))[放大的电影画面，显示两个质量相等的台球发生对心碰撞。两幅画面之间的时间间隔为 $1/48$ 秒，标尺以厘米为单位。注意，入射球的全部动量都传递给了原先静止的那个球。]

到目前为止，我们只考察了两个相互作用的物体起初都静止的情形。如果一个或两个物体起初就在运动，那么两个相互作用物体的动量变化又会怎样呢？

在图 22-8 中，一颗运动的台球与一颗静止的台球相撞。入射球停了下来，被撞的球则以入射球原来相同的速度飞出。两颗台球质量相同。因此，碰撞后第二颗球的动量与碰撞前入射球的动量相同。入射球失去了全部动量，而被它撞的球恰好获得了入射球所失去的动量。动量变化仍然是大小相等、方向相反。

图 22-8 所示的碰撞非常特殊：入射的台球正对着静止的球撞上去。通常，一颗台球会撞在另一颗球的侧面某处，于是两颗球朝不同方向飞出。图 22-9 所示就是这样的碰撞。在照片中，原先运动的球从下方进入。碰撞之后，正如我们所预料的，一颗球向右飞出，另一颗向左飞出。

这张闪光照片显示了碰撞前后两球的速度和方向。速率由相邻两次闪光之间球移动的距离来测定。利用这些测得的速率和观察到的运动方向，我们求出速度矢量 $arrow(bold(v))_1$、$arrow(bold(v))_1'$ 和 $arrow(bold(v))_2'$，它们分别表示第一颗球碰撞前后的速度以及第二颗球碰撞后的速度。然后，把速度矢量乘以质量，就得到两球的动量：对每一颗球都有 $arrow(bold(p)) = m arrow(bold(v))$。由于这里两球质量相等，在这个情形下用 $arrow(bold(p))$ 代替 $arrow(bold(v))$ 只是改变了标度。在图 22-10（a）中，我们画出了动量矢量 $arrow(bold(p))_1$、$arrow(bold(p))_1'$ 和 $arrow(bold(p))_2'$，分别表示入射球碰撞前的动量以及碰撞后每颗球的动量。（碰撞前第二颗球静止，所以它没有动量。）

// p.384
// FIG 22-9: 频闪照片（偏心碰撞，点纹球自下方进入撞击静止条纹球，两球分开；闪频 30/秒，每球质量 173 grams），印刷页 p.384 左栏上部照片、图注在右栏上部；原书图注全文：22-9 A multiple-flash photograph (flash rate 30 per second) of an off-center collision between two balls, each of mass 173 grams. The dotted ball entered at the bottom of the picture and struck the striped ball at rest. (The camera was pointed straight down and the balls were moving horizontally.) To get the velocities and momenta diagramed in Fig. 22-10, we used the fact that the photograph is about 1/2 actual size. Could this approximation affect the conclusion that Δp₁ = −Δp₂?
// 图来源：扫描裁剪 p.384
#fig("22-9", image("/books/pssc-physics-2e/figures/fig22-9.png", width: 100%))[一张多重闪光照片（闪光频率每秒 30 次），拍的是两个质量各为 173 克的球的偏心碰撞。带斑点的球从照片下方进入，撞上静止的带条纹的球。（相机正对下方，两球在水平面内运动。）为了得到图 22-10 中所画的速度和动量，我们利用了这张照片约为实物 $1/2$ 大小这一事实。这种近似会不会影响 $Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2$ 这一结论？]

// FIG 22-10: 矢量图（(a) 碰撞前后各球动量矢量 p₁、p₁′、p₂′；(b) 矢量相减求 Δp₁，虚线为合矢量；动量标尺 0–0.30 kg-m/sec，数值 .559、.247、.481 kg-m/sec），印刷页 p.384 页底跨双栏大图、图注在右栏中部；原书图注全文：22-10 Below: (a) The vectors representing the momenta of the balls in Fig. 22-9. The value p₁ is the original momentum of the dotted ball; p₁′, its momentum after the collision; and p₂′, the momentum acquired by the ball originally at rest. In (b) we obtain Δp₁ = p₁′ − p₁ graphically. We subtract p₁ from p₁′ by drawing −p₁ from the head of p₁′; then drawing the resultant (shown dashed in the figure). Note that Δp₁ is closely equal and opposite to Δp₂ = p₂′.
// 图来源：CeTZ 重绘 p.384
#fig("22-10", fig-22-10())[下图：(a) 图 22-9 中各球动量的矢量。$arrow(bold(p))_1$ 是带斑点球原来的动量，$arrow(bold(p))_1'$ 是它碰撞后的动量，而 $arrow(bold(p))_2'$ 是原先静止的那个球获得的动量。在 (b) 中，我们用图解法求出 $Delta arrow(bold(p))_1 = arrow(bold(p))_1' - arrow(bold(p))_1$。从 $arrow(bold(p))_1'$ 的矢端画 $-arrow(bold(p))_1$，再画出合矢量（图中用虚线表示），这样就从 $arrow(bold(p))_1'$ 中减去了 $arrow(bold(p))_1$。注意，$Delta arrow(bold(p))_1$ 与 $Delta arrow(bold(p))_2 = arrow(bold(p))_2'$ 几乎大小相等、方向相反。]

// p.385
现在我们要查明，在这个实验中两球的动量是否以相等的量沿相反方向变化。

在图 22-10（b）中，$Delta arrow(bold(p))_1$ 是用图解法求出的。我们从 $arrow(bold(p))_1'$ 的矢端画 $- arrow(bold(p))_1$。矢量 $Delta arrow(bold(p))_1$ 就是 $arrow(bold(p))_1'$ 与 $- arrow(bold(p))_1$ 的合矢量。它从 $arrow(bold(p))_1'$ 的矢尾延伸到 $- arrow(bold(p))_1$ 的矢端，我们看到它与 $Delta arrow(bold(p))_2 = arrow(bold(p))_2'$（被撞球的动量变化）大小相等、方向相反。入射球动量的变化，被另一球动量中一个大小相等、方向相反的变化所补偿，即

$ Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2. $

== 动量守恒定律

上一节我们看到了两个物体相互作用的例子。每个物体的运动都发生变化，其中一个物体的动量变化与另一个物体的动量变化大小相等、方向相反。随着进一步学习，我们会遇到越来越多的例子。任何一个单独的例子，都不能给出普遍证明，说明两个相互作用物体的动量总是等量反向地变化。但是，我们在各种情况下对两物体相互作用的经验，有力地表明动量等量反向的变化是自然界中一条不变的规则。

这条自然规则可以用另一种形式来表述。我们引入两个物体的总动量 $arrow(bold(P)) = arrow(bold(p))_1 + arrow(bold(p))_2$。由于动量 $arrow(bold(p))_1$ 和 $arrow(bold(p))_2$ 的任何变化都恰好相反，总动量 $arrow(bold(P))$ 就永不改变。即 $Delta arrow(bold(P)) = 0$，或者说 $arrow(bold(P))$ 是一个常量。我们把总动量保持恒定这一命题称为动量守恒定律。

让我们考察两个质量不同、且起初都在运动的球发生碰撞时的动量守恒。图 22-11 展示了这样一次碰撞。通过测量相邻两次闪光之间球移动的距离，我们确定它们的速度。速度矢量画在图 22-12（a）中。两个球的质量分别测得为 85.4 克和 201.1 克；乘以质量后，就得到碰撞前后各球单独的动量矢量 [图 22-12 (b)]。然后，在图 22-12（c）的左边，我们把碰撞前两球的动量矢量相加，得到总动量；在右边，我们把碰撞后两球的动量矢量相加。我们看到，两次测得的总动量值几乎完全相同。这个实验与动量守恒定律相符。

// 图 22-11、22-12 原书印于 p.386（整页插图页，正文在此中断），按引用位置置于该段之后。
// FIG 22-11: 照片（multiple-flash 频闪照片，两球自画面顶部进入并碰撞），印刷页 p.386 右栏整栏；原书图注以 "22-11" 开头，编号前缀由组件补出。图注全文：22-11 A multiple-flash photograph of a collision between two balls—one of mass 201.1 gm and the other 85.4 gm. Again the flash rate was 30 per second and the setup was the same as that described in Fig. 22-9. Both balls were initially in motion and entered from the top of the picture.
// 图来源：扫描裁剪 p.386
#fig("22-11", image("/books/pssc-physics-2e/figures/fig22-11.png", width: 100%))[两个球碰撞的多重闪光照片——一个质量为 201.1 gm，另一个为 85.4 gm。闪光频率仍为每秒 30 次，装置与图 22-9 所述相同。两球起初都在运动，从照片上方进入。]

// FIG 22-12: 线条图（三面板矢量图：(a) 速度矢量 v⃗₂、v⃗₁ 自上方进入相交，碰后为 v⃗₂′、v⃗₁′，标尺 $vec(v)$ ("m/sec") 0–4；(b) 动量矢量 p⃗₂、p⃗₁ 与碰后 p⃗₂′、p⃗₁′，标尺 $vec(p)$ ("kg-m/sec") 0–0.50；(c) 矢量加法，左：p⃗₁ 与 p⃗₂ 首尾相接，竖排标注 $1/2 arrow(bold(p))_2 + 1/2 arrow(bold(p))_1 = 1/2 arrow(bold(P))$，右：p⃗₁′ 与 p⃗₂′ 首尾相接，竖排标注 $1/2 arrow(bold(p))_1' + 1/2 arrow(bold(p))_2' = 1/2 arrow(bold(P))$，标尺 ("kg-m/sec") 0–0.50），印刷页 p.386 页底跨双栏；原书图注以 "22-12" 开头，编号前缀由组件补出。图注全文：22-12 Below: (a) The velocity vectors of the balls shown in Fig. 22-11. The subscript "1" refers to the smaller ball, and "2" to the larger. The primes indicate velocities and momenta after the collision. (b) The momentum vectors before and after the collision. (c) On the left we have added the momenta before the collision. On the right we have done the same for the momenta after. As you can see, p⃗₁ + p⃗₂ = p⃗₁′ + p⃗₂′. In fact, when we made the original drawing, they were equal within about 1 part in 200.
// 图来源：CeTZ 重绘 p.386
#fig("22-12", fig-22-12())[下图：(a) 图 22-11 中各球的速度矢量。下标"1"指较小的球，"2"指较大的球。带撇的量表示碰撞后的速度和动量。(b) 碰撞前后的动量矢量。(c) 左边我们把碰撞前的动量相加，右边我们对碰撞后的动量作了同样的处理。如你所见，$arrow(bold(p))_1 + arrow(bold(p))_2 = arrow(bold(p))_1' + arrow(bold(p))_2'$。事实上，我们最初作图时，二者在约 1/200 的误差内相等。]

// p.385 末断词 "colli-" 与 p.387 首 "sions" 属同一词 "collisions"；p.386 整页为图 22-11、22-12 与图注，无正文，故行内连续两个页界标记（断词还原为完整词，标记置于断点处）。
我们再试一种碰撞：两个相撞的质量粘在一起，碰撞后作为一个整体继续运动。图 22-13 显示的是高尔夫球与油灰球的碰撞。高尔夫球的质量为 45.7 gm，原先静止的油灰球质量为 69.7 gm。因此，碰撞后粘在一起的两球总质量为 115.4 gm。这个总质量是入射球质量的 2.53 倍。通过测量闪光照片中入射速度与末速度的比值，你会发现入射速度约为末速度的 2.53 倍。因此，末动量恰好等于初动量。

从现在起，我们将承认两个相互作用物体的动量守恒。我们认为这是一条以经验为依据的普遍定律。的确，我们在这里的讨论中所总结的那类经验，正是最初导致这条守恒定律的经验。由于碰撞规律对力学的发展显然十分重要，1668 年，伦敦皇家学会（当时才成立八年）发起对这一问题的研究。三位能力出众的人几乎各自得出了相同的解法：英国数学家约翰·沃利斯（John Wallis）；设计了圣保罗大教堂的英国科学家兼建筑师克里斯托弗·雷恩爵士（Sir Christopher Wren）；以及荷兰物理学家克里斯蒂安·惠更斯（Christian Huygens）。沃利斯在先，因此动量守恒这一一般原理的功劳归于他。

在 1669 年发表的一篇论文中，以及后来在他的著作《力学》（"Mechanica"，1670 年）中，沃利斯相当清楚地阐述了冲量和动量的概念及其联系。他认为，使一个物体朝另一个物体运动的冲量，会给单个物体、或给碰撞后结合在一起的两个物体，带来相同的动量。这样，他就得出了某一类碰撞中的动量守恒。他还论证说，守恒也适用于其他/* p.386 *//* p.387 */碰撞。他的所有论证，实际上都包含关于碰撞物体之间作用力或冲量的假设。法国物理学家马略特（Mariotte）用一系列可以相互撞击的摆的实验，证明了这些结论。惠更斯做了类似的实验，还做了另一些实验：让一个沿直线凹槽运动的相似球体，去撞击紧密相邻的一串硬球。牛顿在《原理》（"Principia"）中描述了这些实验以及他自己精心做的实验。动量守恒定律由此确立，成为现代物理学的基础之一。

// FIG 22-13: 照片（闪光照片：高尔夫球自左进入撞上 putty ball，两球结合在一起向右运动，多重影像），印刷页 p.387 顶部跨双栏大照片、图注全宽三行；原书图注以 "22-13" 开头，编号前缀由组件补出。图注全文：22-13 A flash photograph of a collision between a golf ball and a putty ball. The golf ball moved in from the left and struck the putty ball. The two balls moved off to the right, stuck together. Measure the ratio of the incident and final speeds yourself, and check them against the calculation in the text.
// 图来源：扫描裁剪 p.387
#fig("22-13", image("/books/pssc-physics-2e/figures/fig22-13.png", width: 100%))[一张闪光照片，拍的是高尔夫球与油灰球的碰撞。高尔夫球从左边进入，撞上油灰球。两球粘在一起向右飞出。请自己量一下入射速度与末速度之比，并与课文中的计算核对。]

== 质心

设想一枚在美国独立日（七月四日）燃放的烟花火箭，在飞行途中爆炸。爆炸之后，如果你看到所有碎片都落在轨迹的一侧，就会确信一定有什么地方不对劲。直觉告诉你，火箭炸成的碎片，其平均运动应当沿着原来的轨迹。在研究这类爆炸时，我们会发现有一个特殊的点，无论是否发生爆炸，它都始终以恒定方式运动。

对于初步考察这一效应来说，烟花火箭爆炸后的碎片有点太复杂了。让我们回到已经讨论过的那个简单爆炸：被压缩弹簧推开的两个干冰冰球。

通过测量照片（图 22-7），我们发现两个冰球虽然质量相差很大，爆炸后的动量却大小相等、方向相反。如果把左边的冰球记作 $m_1$，右边的记作 $m_2$，我们可以写成

$ m_1 arrow(bold(v))_1 = - m_2 arrow(bold(v))_2. $

因此，速率之比与质量之比成反比：

$ v_1 / v_2 = m_2 / m_1. $

我们假设爆炸在极短时间内结束，因而可以认为两个物体从一开始就以恒定速率运动。那么，经过时间 $Delta t$ 后，它们从爆炸点起分别移动了 $x_1 = v_1 Delta t$ 和 $x_2 = v_2 Delta t$ 的距离。这两段距离与速率成正比，因而与两物体的质量成反比：

$ x_1 / x_2 = v_1 / v_2 = m_2 / m_1. $

因此，在运动过程中的任何时刻，出发点都按与两物体质量成反比的方式，把两物体之间的距离分割开来。我们把按两物体质量的反比分割它们之间距离的点，称为这两个物体的_质心_。在这个情形下，出发点就是质心。

// p.387 末断词 "be-" 与 p.388 首 "tween" 属同一词 "between"（断词还原为完整词，页界标记置于断点处）。
让我们考察质心在物体之间更复杂的相互作用/* p.388 */中的行为——也就是本章讨论过的那些碰撞。在图 22-14 中，我们再次看到图 22-13 所示、并在上一节分析过的高尔夫球与油灰球的碰撞。已知质量为：高尔夫球 $m_1 = 45.7$ gm，油灰球 $m_2 = 69.7$ gm。由质心位置的定义可得

$ (x_1)/(x_2) = (69.7)/(45.7) tilde.eq 3/2. $

也就是说，在任一瞬间，质心都按 3 比 2 的比例分割两球之间的距离；它位于高尔夫球的右侧，恰在每次闪光时两球间距的 $3/5$ 处。照片上用箭头标出了每次闪光时质心的位置，其编号与两球位置的编号一一对应。你可以测出质心的速度，看到它继续作匀速运动，就好像根本没有发生碰撞一样。在这个两球粘在一起的情形中，质心的速度 $arrow(bold(v))_c$ 正是两球末速度 $arrow(bold(v))'$。根据动量守恒定律，现在总质量 $(m_1 + m_2)$ 所具有的总动量 $arrow(bold(p))'$，与入射球原先的动量相同：

$ arrow(bold(p))' = (m_1 + m_2) arrow(bold(v))' = m_1 arrow(bold(v))_1. $

但由于 $arrow(bold(v))' = arrow(bold(v))_c$，我们也可以写成

$ (m_1 + m_2) arrow(bold(v))_c = m_1 arrow(bold(v))_1. $

可见，总质量乘以质心速度就给出总动量。我们很快就会看到，即使两个相互作用的物体并不粘在一起，它们的质心也具有这样的行为。质心的运动，就好像全部质量都集中在它那里一样。

// 图 22-14 原书印于 p.388 页首（照片占左栏上部、图注全宽三行），按内容顺序置于 22-15 段之前。
// FIG 22-14: 照片（Fig. 22-13 同一碰撞的频闪照片，标注质心位置：每幅闪光像上方有圆圈数字 ①–⑦ 与箭头，球旁标 1、2、3、4、5、6、7 及 x 记号；结合后各幅为成对球加 x），印刷页 p.388 顶部跨双栏大照片；原书图注以 "22-14" 开头，编号前缀由组件补出。图注全文：22-14 The collision of Fig. 22-13 with the positions of the center of mass marked and numbered to correspond to the positions of the two balls at the time of each flash. The center of mass is located from m₁x₁ = m₂x₂, using the data of the text. You can see that the center of mass moves along at constant velocity through the collision.
// 图来源：扫描裁剪 p.388
#fig("22-14", image("/books/pssc-physics-2e/figures/fig22-14.png", width: 100%))[图 22-13 中的碰撞，图中标出了质心的位置，其编号与每次闪光时两球的位置相对应。质心的位置由 $m_1 x_1 = m_2 x_2$ 并利用课文中的数据确定。你可以看到，质心在整个碰撞过程中保持匀速前进。]

图 22-15 展示了一次更有趣的碰撞。这正是图 22-11 中质量为 201.1 gm 和 85.4 gm 的两球的那次碰撞。我们再次标出了每次闪光时质心的位置并编号。即使在这个较为复杂的情形中，质心仍然以恒定速度沿一条完全笔直的直线穿过整个碰撞过程。

显然，质心是一个非常特殊的点。让我们随着这个点一起运动——不管它去哪里——在质心静止的参考系中观察两个相互作用的球 $m_1$ 和 $m_2$ 的运动。为了求出两球相对于质心的速度，我们必须从每个球的速度中减去质心的速度。这些速度可以在图 22-15 上量出，并画在图 22-16（a）中。从质心上看，碰撞前两球的速度 $arrow(bold(V))_1$ 和 $arrow(bold(V))_2$ 方向恰好相反，其大小与质量成反比。碰撞后的速度 $arrow(bold(V))_1'$ 和 $arrow(bold(V))_2'$ 也是如此。把每个速度乘以相应的质量，就得到图 22-16（b）所示的动量图。显然，$m_1$ 和 $m_2$ 的动量大小相等/* p.389 */、方向相反：在质心参考系中，两球的总动量始终为零。

// 图 22-15 原书印于 p.389 左栏上部（照片），图注在照片下方左栏；图 22-16 原书印于 p.389 右栏上部（矢量图），图注在图下方右栏。按内容顺序一并置于引用段之后。
// FIG 22-15: 照片（Fig. 22-11 同一碰撞的频闪照片，标出每幅闪光时的质心位置 x 记号），印刷页 p.389 左栏上部；原书图注以 "22-15" 开头，编号前缀由组件补出。图注全文：22-15 The collision of Fig. 22-11, showing the position of the center of mass at the time of each flash. The two balls had a mass ratio of about 7 to 3, so the distances between each ball and the center of mass are in the ratio of 3 to 7. Again the center of mass moves at constant velocity, quite undisturbed by the collision.
// 图来源：扫描裁剪 p.389
#fig("22-15", image("/books/pssc-physics-2e/figures/fig22-15.png", width: 100%))[图 22-11 中的碰撞，图中标出了每次闪光时质心的位置。两球的质量比约为 7 比 3，因此每颗球到质心的距离之比为 3 比 7。质心同样作匀速运动，完全不受碰撞干扰。]

// FIG 22-16: 线条图（上下两部分：(a) 速度矢量图，标尺 $arrow(bold(v))$ ("m/sec") 0–4，"initial velocities"：$arrow(bold(V))_1 = arrow(bold(v))_1 + (- arrow(bold(v))_c)$ 与 $arrow(bold(V))_2 = arrow(bold(v))_2 + (- arrow(bold(v))_c)$（图中画成 v₁ 与 −v_c 首尾相接、v₂ 与 −v_c 首尾相接），"final velocities"：$arrow(bold(V))_2'$、$arrow(bold(V))_1'$ 同样由 v₂′/−v_c、v₁′/−v_c 合成；(b) 动量矢量图，标尺 $arrow(bold(P))$ ("kg-m/sec") 0–0.50（图中轴标作大写 P），"initial momenta"：P⃗₁ 与 P⃗₂ 反向共线交于 cm 点，"final momenta"：P⃗₂′ 与 P⃗₁′ 反向共线过 cm 点），印刷页 p.389 右栏上部；原书图注以 "22-16" 开头，编号前缀由组件补出。图注全文：22-16 (a) The velocity vectors of the balls and of the center of mass, measured from Fig. 22-15 and plotted. The subscript "1" refers to the smaller ball, and "2" refers to the larger. The primes indicate velocities after the collision. The vectors marked with capital letters are the velocities of the balls from the frame of reference of the center of mass. They are found by subtracting the velocity of the center of mass from the velocities of the balls. They are opposite in direction and the ratio of their magnitudes is just the inverse of the ratio of the masses of the corresponding balls. (b) The products mV, the momenta relative to the center of mass, are shown. They are equal in magnitude and opposite in direction, both before the collision and after the collision. The total momentum relative to the center of mass is always zero.
// 图来源：CeTZ 重绘 p.389
#fig("22-16", fig-22-16())[(a) 由图 22-15 量出并画出的两球及质心的速度矢量。下标"1"指较小的球，"2"指较大的球。带撇的量表示碰撞后的速度。用大写字母标记的矢量，是在质心参考系中看到的两球速度；它们是由球的速度减去质心速度得到的。这些矢量方向相反，其大小之比恰等于相应两球质量的反比。(b) 图中画出了乘积 $m V$，即相对于质心的动量。无论碰撞前还是碰撞后，它们都大小相等、方向相反。相对于质心的总动量始终为零。]

现在让我们从质心上下来，回到地面。地面上的观察者（例如拍摄这张照片的相机）所看到的 $m_1$ 的速度 $arrow(bold(v))_1$，是由质心的速度 $arrow(bold(v))_c$ 加上 $m_1$ 相对于质心的速度 $arrow(bold(V))_1$ 合成的：

$ arrow(bold(v))_1 = arrow(bold(v))_c + arrow(bold(V))_1. $

同样，$arrow(bold(v))_2 = arrow(bold(v))_c + arrow(bold(V))_2.$

因此，$m_1$ 和 $m_2$ 相对于地球的总动量为

$ arrow(bold(p)) = m_1 arrow(bold(v))_1 + m_2 arrow(bold(v))_2 = m_1 (arrow(bold(v))_c + arrow(bold(V))_1) + m_2 (arrow(bold(v))_c + arrow(bold(V))_2) $

即  $ arrow(bold(p)) = (m_1 + m_2) arrow(bold(v))_c + m_1 arrow(bold(V))_1 + m_2 arrow(bold(V))_2. $

// p.390
但是，通过随质心一起运动，我们发现 $m_1 arrow(bold(V))_1 + m_2 arrow(bold(V))_2$ 始终为零。所以最后得到

$ arrow(bold(p)) = (m_1 + m_2) arrow(bold(v))_c. $

我们再次发现，总动量就好像全部质量都随质心一起运动时的动量一样。

一个物体的各部分之间可以相对运动。它们可以绕着质心转动，也可以进进出出、朝质心靠近或远离质心。不管这些内部运动如何，物体的质心总是像全部质量都集中在那里一样运动（图 22-17）。

// 图 22-17 原书印于 p.390 顶部（照片跨双栏，图注全宽一行），按引用位置置于该段之后。
// FIG 22-17: 照片（multiple-flash 频闪照片：一把活动扳手在空中翻滚前行的多重影像，每幅扳手上都有黑色十字标记质心），印刷页 p.390 顶部跨双栏；原书图注以 "22-17" 开头，编号前缀由组件补出；图注中 1/30 为叠式分数。图注全文：22-17 A multiple-flash photograph (1/30 second between flashes) of a moving wrench. The black cross marks its center of mass.
// 图来源：扫描裁剪 p.390
#fig("22-17", image("/books/pssc-physics-2e/figures/fig22-17.png", width: 100%))[一把运动中的扳手的多重闪光照片（相邻两次闪光间隔 $1/30$ 秒）。黑色十字标示出它的质心。]

当两个质量只彼此相互作用时，我们知道总动量是恒定的。因此我们还可以得出结论：质心的速度永不改变。质心就像一个没有净外力作用的单个物体那样运动。它遵循伽利略的惯性原理。由于没有外力从外部作用——只有 $m_1$ 与 $m_2$ 之间的相互作用——看到这两个相互作用的质量在这方面确实像一个单独的物体，令人感到欣慰。

== 普遍的动量守恒

本章我们看到了许多两物体动量守恒的例子。动量守恒同样适用于任意数目相互作用的物体。在这一节里，我们将沿着一条推理思路，说明普遍的动量守恒与两物体动量守恒之间的关系。下一节我们将概述另一条推理思路，针对"牛顿式"力这一简单情形说明同样的联系。我们之所以相信多物体系统的动量守恒，并不只靠推理，它还得到大量实验证据的支持。

在图 22-18 中，我们看到两个物体的示意图。一个是单独的球，另一个由两个用很轻的弹簧连在一起的球组成。假设第二个物体静止，第一个物体以动量 $arrow(bold(p))_1$ 撞上它。碰撞之后，1 号球以动量 $arrow(bold(p))_1'$ 飞出，而那个复合物体则以动量 $arrow(bold(p))_2'$ 退开。

从我们一直在讨论的实验中我们知道，两个相互作用物体的动量是守恒的。这里，碰撞之前，总动量 $arrow(bold(P))$ 就是第一个物体的动量 $arrow(bold(p))_1$。碰撞之后，总动量 $arrow(bold(P))$ 是 $arrow(bold(p))_1' + arrow(bold(p))_2'$。于是

$ arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))_2'. $

到目前为止，我们所说的都来自对物体 1 和物体 2 这两个物体的考察。现在让我们更仔细地看看物体 2。它由 $2a$ 和 $2b$ 两个球组成。由上一节我们知道，它的质心动量 $arrow(bold(p))_2'$ 等于组成它的两个球的动量之和：

$ arrow(bold(p))_2' = arrow(bold(p))'_(2a) + arrow(bold(p))'_(2b). $

如果把 $arrow(bold(p))_2'$ 的这个表达式代入上式，就得到

$ arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))'_(2a) + arrow(bold(p))'_(2b). $

// p.391
// FIG 22-18: 线条图（跨双栏整幅，左右两半以竖线分隔：左半为单个球 1 带动量矢量 p⃗₁ 向右运动（球后画速度线）；右半为碰后情景：球 1′ 向右上方运动，复合体（球 2a 与 2b 以一段轻弹簧竖直相连）向左下方运动并带动量矢量 p⃗₂′），印刷页 p.391 顶部；原书图注全文：22-18 The single ball, body No. 1, collides with body No. 2, which is made of two parts, 2a and 2b, connected by a light spring.
// 图来源：CeTZ 重绘 p.391
#fig("22-18", fig-22-18())[单个的球（物体 1）与由两部分 $2a$ 和 $2b$ 组成的物体 2 相撞，这两部分用一根轻弹簧相连。]

这一推理表明，对于三个物体（$1$、$2a$ 和 $2b$），总动量也像对两个物体一样守恒——至少当三个物体中有两个被连在一起时如此。但是，$2a$ 和 $2b$ 两球是否由弹簧相连，其实无关紧要；我们的推理根本没有用到弹簧。无论有没有弹簧把两球连在一起，物体 2 的质心动量 $arrow(bold(p))_2'$ 都是恒定的，并且等于 $arrow(bold(p))'_(2a) + arrow(bold(p))'_(2b)$。

我们刚分析过的这个实验，与前面考虑过的其他一些实验并无不同。图 22-9 是一张运动物体撞击静止物体的照片。如果仔细看那张照片，你会发现碰撞后被撞的球除了整体向前运动之外，还发生了转动。我们在图 22-9 中为被撞球测出的动量，实际上就是那个球质心的动量。正如我们可以把上一段讨论的碰撞看成三个物体而非两个物体的碰撞一样，我们也可以把 §22-3 中的碰撞称为三个物体的碰撞——只要在心里把被撞的球分成两半，比如带黑斑的一半和不带黑斑的一半。由于有把两半维系在一起的作用力，这两半就是两个彼此相互作用的物体。说到底，把什么称作一个物体，是我们的选择。我们可以把那一堆"胳膊腿"称作一把椅子，也可以把它拆成八个物体：扶手、靠背、坐垫和四条腿。

通过把上面的 $1$、$2a$ 和 $2b$ 三个球看作一个三体系统，我们证明了三个物体相互作用时总动量保持不变。动量守恒对三个物体和对两个物体同样适用。现在我们可以看出，动量守恒根本不依赖于物体的数目。如果我们有任意一个只在内部相互作用的部件系统——即任何孤立系统——我们可以把它划分成任意数目的物体。我们刚刚经历的这种推理同样会表明，总动量不会改变，也不取决于我们决定把什么称作一个物体。因此，动量守恒适用于任何孤立系统。它似乎是一条完全普遍的定律。一切经验——无论是哪种相互作用、无论有多少物体——都证实了这个强有力的结论。

== 相互作用力

我们还可以用另一种方式，把两个相互作用物体的动量守恒与普遍的动量守恒定律联系起来。这条推理思路涉及力。我们先证明，两物体相互作用时的力大小相等、方向相反。然后考察多个物体相互作用，并假设每一对物体之间的力仍然是大小相等、方向相反的。在这一假设下，我们发现所有物体的总动量是守恒的。

在我们研究过的每一例两物体相互作用/* p.392 */中，动量都是守恒的：一个质量失去的，正是另一个得到的：$Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2$。进一步说，如果我们用 $arrow(bold(F))_(1-2)$ 表示 $m_1$ 施加在 $m_2$ 上的力，用 $arrow(bold(F))_(2-1)$ 表示 $m_2$ 施加在 $m_1$ 上的力，那么 $Delta arrow(bold(p))_1 = arrow(bold(F))_(2-1) Delta t$，而 $Delta arrow(bold(p))_2 = arrow(bold(F))_(1-2) Delta t$。

对承受碰撞的两个质量来说，$Delta t$ 必须相同。如果我推你，你必然也推我，我不可能推你的时间比推我的时间更长。于是，

$ Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2 $

变为

$ arrow(bold(F))_(2-1) Delta t = - arrow(bold(F))_(1-2) Delta t, $

由此得出

$ arrow(bold(F))_(2-1) = - arrow(bold(F))_(1-2). $

相互作用力必定大小相等、方向相反这一思想，是牛顿（在他做了动量守恒实验之后）提出的："每一个作用总有一个相等的反作用与之相对，或者说，两个物体彼此之间的相互作用总是大小相等、方向相反。"这一表述常被称为他的运动第三定律，尽管你可以看出，它实际上是一条关于相互作用中作用力的定律，而运动则是把它应用到每个物体上之后推断出来的。

甚至在学习动量之前，我们就已经相当仔细地研究过一种相互作用力。上一章我们看到，两物体之间的引力吸引对每一个物体施加大小相等的力，而且两力沿两球心连线方向相反。太阳对地球的引力与地球对太阳的引力大小相等、方向相反。地球对月球的引力与月球对地球的力方向相反，如此等等。在本书后面，我们会经常研究这种特别简单的力的情形。我们将把它们称为牛顿式力。

现在，让我们相信牛顿第三定律可以用来联系两个物体之间的力，即使在许多物体相互作用时也是如此。于是我们可以用它来给出"普遍"动量守恒的另一种论证。在一个孤立系统中，有许多质量以任意方式运动，彼此施加各种各样的力。由于所有力都成对出现，满足 $arrow(bold(F))_(1-2) = - arrow(bold(F))_(2-1)$，它们对物体动量的影响也成对地大小相等、方向相反。因此，当一个物体获得一些动量时，另一个物体就失去大小相等、方向相反的一份动量。在整个孤立系统中，不可能有动量的净变化。

如果牛顿第三定律成立，动量守恒就随之成立。但是，即使有些力不是牛顿式的，多物体系统的动量仍然可能守恒。事实上，正如我们将在第四部分看到的，有些力就不是牛顿式的。

这里有一个力显然不是牛顿式的例子。天空深处偶尔会有一道极其明亮的光突然爆发——超新星。这光按指数规律变暗，每 55 个夜晚衰减到原来的 $1/2$（与新发现的放射性元素锎的半衰期相同）。与超新星的光到达我们这里所需的数百万年相比，它变暗所需的时间很短。早在光到达之前，超新星就已经熄灭了。

当超新星的光到达这里时，它会轻轻推我们一下。但谁也不会认为，我们会在同一时刻给那颗已经熄灭的超新星一个反推力。如果认为我们与超新星之间存在瞬时相互作用的力，就没有理由期望这些力大小相等、方向相反。

然而，动量守恒并没有问题。我们所要做的，是把光也作为我们描述宇宙时的一个物体包括进来。光发出时，恒星推了它一下，自己也受到一个反向的推力。一部分光带着动量朝我们飞去；数百万年后它到达这里时，光推了我们，我们也推了光，于是光在这里被吸收时，它的动量就传递给了我们。

如果我们回到那些在冰上滑动的人，这种描述也许就不显得那么牵强了。这一次，我们想象他们在玩球。男人把球抛给男孩。抛球时，他给球一个方向的动量，自己则获得反方向的动量。后来男孩接住球时，动量就从球传递给了他。（当然，男孩接住球之后，球的质量/* p.393 */也算在他身上。）男人的动量变化与男孩（连球）的动量变化大小相等、方向相反。而且，男人与男孩之间的相互作用存在时间延迟。这个延迟比超新星发光到光在地球表面被吸收之间的延迟要短得多；不过，它仍然是一个可观、可测量的时间延迟。如果忘了球的存在，男人与男孩之间的相互作用看起来就不是牛顿式的；当球在空中时，动量似乎暂时消失了。但是，一旦把球也包括在系统中，一切都说得通了；同样，对于地球和超新星的情形，一旦把光包括进来，一切都说得通了。

把光看作男人抛给男孩的球，有助于使相互作用中的时间延迟不再那么神秘；也让我们确信，在整个相互作用中动量仍然是守恒的。抛球这个图景是光传递的一个"模型"——在这个模型里，我们可以使用牛顿式的相互作用。事实上，光并不是球——球被抛出时不会出现、停下时也不会消失，而光却会。所以我们不应把这个模型太当真。当我们在第四部分研究与光、磁场等的相互作用时，我们还可以继续设计模型，使我们的描述表面上保持牛顿式；但这些模型往往过于复杂，显得人为做作。我们通常干脆抛开它们，只牢牢抓住总体的动量守恒。

通过考察光的发射与吸收（第四部分我们会在某种程度上这样做），我们会发现"光携带动量"这一观念给出了一幅自洽的图景。我们能够、而且确实必须把动量守恒定律推广到超出动量仅由实物携带的那些相互作用之外。我们必须把辐射中到处传播的动量也包括进来。地球与超新星之间力的不对等，正发生在动量以辐射形式传播的时候。类似的例子还有很多：当一个原子发出辐射而另一个原子吸收它时，也会发生同样的事情。当辐射中的动量也被计入时，动量守恒便贯穿我们的整个宇宙。

// p.393 下部起为整宽特别栏目 ROCKETS（框线、居中标题），正文延续至 p.396；其中 p.394 为整页插图页（Fig. 22-19 与 22-20a），p.395 为整页插图页（Fig. 22-20b）。
#sidebar[
  #align(center)[#text(size: 1.15em, weight: "bold")[火箭]]

  我们可以用动量守恒定律来理解火箭的运动，并由此预言把地球卫星送入轨道所必须满足的一些条件。

  首先，想象一个穿着宇航服的人在行星际空间中运动。他所受的净力为零，所以速度恒定。他的质量为 $m$，手里拿着一个质量为 $Delta m$ 的小物体，这个物体正以与他相同的速度在空间中运动（图 22-19）。现在，这个人以相对于他原来运动方向的速度 $arrow(v)_"e"$ 把小质量 $Delta m$ 抛出去。这个小物体的动量改变了 $(Delta m) arrow(v)_"e"$。根据动量守恒原理，人的速度 $arrow(v)$ 会在相反方向上发生大小为 $Delta v$ 的变化，而他的动量将改变 $m Delta v$，其大小恰好等于小物体的动量变化 $(Delta m) v_"e"$。因此

  $ m Delta v = (Delta m) v_"e" $

  于是人的速率改变了

  $ Delta v = (Delta m)/m v_"e". $

  这个人很像一艘火箭飞船：他通过抛出质量来改变自己的动量。如果他想朝东提高速率，就朝西抛出质量。

  在火箭飞船中，抛出的质量采取气流的形式。气体以很高的喷气速度从飞船中射出，而飞船的动量则朝相反方向改变。我们必须小心记住，$m$ 是小质量 $Delta m$ 被抛出_之后_飞船的质量。它包括燃料、乘客、壳体——船上留下的一切。

  // p.394：整页插图页，无正文；两图占位按引用位置置于栏目内。
  // FIG 22-19: 线条插画（四幅场景，左侧四个钟面标 t、2t、3t、4t 刻度：第一、二幅宇航员匀速滑行，第三幅宇航员抛出小质量（标注 mass Δm thrown at this time）并画出"幽灵 ghost"以原速继续，第四幅人比 ghost 前进 (Δv)t、小质量落后 v_e t，底部标注 v_e t 与 (Δv)t 距离线），印刷页 p.394 上半页；原书图注全文：22-19 The successive positions of a man moving through outer space. He is shown at equal time intervals t. In the first two pictures he is moving with uniform velocity. In the third he throws away a small mass Δm, with a velocity v_e with respect to his original motion. In the next interval his ghost moves at the original speed, while he goes Δv = Δm/m v_e faster. He therefore ends up (Δv)t farther than the ghost. The small mass ends up v_e t behind the ghost.
  // 图来源：CeTZ 重绘 p.394
  #fig("22-19", fig-22-19())[一个人在外层空间中运动时所处位置的连续画面。各幅画面之间的时间间隔均为 $t$。前两幅中他作匀速运动。第三幅中他抛出一个小质量 $Delta m$，它相对于他原来的运动具有速度 $v_"e"$。在接下来的间隔里，他的"幽灵"仍以原速运动，而他以 $Delta v = (Delta m)/m v_"e"$ 走得更快。因此，最后他比"幽灵"多走了 $(Delta v) t$。那个小质量最后落在"幽灵"后面 $v_"e" t$ 处。]

  // FIG 22-20a: 坐标图（纵轴 m/m₀ 刻度 0–1.0，横轴 Speed v 刻度 0、v_e、2v_e、3v_e、4v_e、5v_e；不相连圆点为分次抛出质量的数据，下方平滑指数曲线，图中标注 "1/10 bursts" 与 "continuous ejection"），印刷页 p.394 下半页右侧；原书图注全文：22-20a A rocket throws out mass to gain speed. The fraction of the original mass remaining is plotted as a function of the speed v attained. This speed v is given as a multiple of the exhaust velocity v_e. The unconnected dots show the relation of the mass and speed when we throw out bursts of 1/10 the mass then present. The smooth curve slightly below shows this relation when mass is thrown out continuously—this is the exponential.
  // 图来源：CeTZ 重绘 p.394
  #fig("22-20a", fig-22-20a())[火箭抛出质量以获得速度。图中把剩余质量占原质量的比例画为所达到速率 $v$ 的函数。这个速率 $v$ 以喷气速度 $v_"e"$ 的倍数表示。不相连的点表示每次抛出当时质量的 $1/10$ 时，质量与速率的关系。稍低的平滑曲线表示连续抛出质量时的这种关系——这就是指数曲线。]

  // p.395：整页插图页，仅 Fig. 22-20b。扫描左缘裁切使图号印作 "20b"，据 p.394 的 "22-20a" 与正文引用 "Fig. 22-20 (b)" 还原。
  // FIG 22-20b: 坐标图（Fig. 22-20(a) 起始段放大：纵轴 Fraction of mass remaining, m/m₀ 刻度 0.780–1.000，横轴 Speed v 刻度 0、1/9 v_e、2/9 v_e；Key 图例：⊙ 1/10 mass bursts、● 1/100 mass bursts、— 1/1000 mass bursts），印刷页 p.395 上部整幅；原书图注全文：20b The initial part of the graph of Fig. 22-20(a) shown on an expanded scale to indicate the differences between fuel ejection in bursts of 1/10 of the remaining mass, 1/100 of the remaining mass, and 1/1000 of the remaining mass. For the latter case, the points are so close together that they form a curve which is indistinguishable from the continuous ejection curve when plotted to this scale.
  // 图来源：CeTZ 重绘 p.395
  #fig("22-20b", fig-22-20b())[图 22-20(a) 曲线的起始部分，用放大的标度画出，以显示按剩余质量的 $1/10$、$1/100$ 和 $1/1000$ 成批喷出燃料之间的差别。对最后一种情形，各点靠得很近，连成一条曲线；按这个标度作图时，它与连续喷射曲线无法区分。]

  // p.396：栏目正文续。
  让我们看看这样一艘火箭会怎样：它以相对于火箭恒定的喷气速度 $v_"e"$ 抛出质量。随着火箭加速，它的质量会如何减少？为了弄清火箭质量减少与速率增加之间的关系，我们不妨假定气体是一批一批喷出的。例如，我们可以让每一批喷出的质量恰好等于喷射当时火箭总质量 $m_"t"$ 的 $1/10$。于是每批喷出 $1/10 m_"t"$，剩下的 $9/10 m_"t"$ 以更大的速率继续前进。可见 $Delta m = 1/10 m_"t"$，而 $m = 9/10 m_"t"$。把前一式除以后一式，我们得到

  $ (Delta m)/m = 1/9 $

  对每一批都是如此。另外，正如我们在那个抛出小质量的人的例子中所发现的，

  $ Delta v = (Delta m)/m v_"e". $

  把这两个方程合并，得到

  $ Delta v = 1/9 v_"e". $

  这个方程表明，我们这样选择每批喷发，使得速率的变化 $Delta v$ 对每一批都相同。于是，从零开始，火箭的速率 $v$ 逐批增加到 $1/9 v_"e"$、$2/9 v_"e"$、$3/9 v_"e"$ 等等。

  现在让我们看看随着速率上升，火箭的质量会怎样变化。每喷出一批，它的质量就从 $m_"t"$ 变为 $9/10 m_"t"$。因此，第一批之后质量为 $9/10 m_"o"$；这里 $m_"o"$ 是火箭点火前的原始总质量。第二批之后质量为 $9/10 times 9/10 m_"o"$，即 $(9/10)^2 m_"o"$；第三批之后为 $(9/10)^3 m_"o"$，依此类推。在图 22-20（a）中，我们把剩余质量占原质量的比例对达到的速率作图，并以 $v_"e"$ 的倍数来度量这个速率。

  火箭喷出的气体分子，与质量 $m$ 相比是非常小的质量，因此我们可以把它看作连续喷出质量。每次喷出质量的 $1/10$，只是对连续喷射的一个粗略近似。但我们可以改用每次喷出质量的 $1/100$、$1/1000$ 等等，得到越来越好的近似。这样得到的曲线 [图 22-20 (b)] 略有不同，但随着每批喷出量变小，曲线越来越趋于一致。对充分小的喷发量——仍远大于单个分子——我们就趋近于连续喷射的那一条数学曲线。这条称为指数曲线的曲线，将告诉我们所能达到的速率与剩余质量之间的关系。#footnote[这些图给出的是 $m/m_"o"$ 对 $v$ 的关系，即剩余质量的比例与速率的关系。图中没有说明所需的时间。末速率只取决于 $v_"e"$ 和剩余质量占原质量的比例。只要想象发动机暂时关闭一会儿，你就能看出燃烧燃料所用的时间并不影响末速率：在那段时间里，火箭匀速滑行，速率不变。]这条曲线的形状你也许看着眼熟：它与衰变曲线的形状相同——后者告诉你随时间推移，样品中还剩下多少比例的放射性原子（图 8-5）。

  现在我们可以估算，要把一颗地球卫星送入轨道，必须抛掉火箭质量的多少部分。我们已经知道，绕地球作圆周运动需要约 8 km/sec 的卫星速率。为了以最小的火箭质量损失达到这一速率，我们应使喷气速度 $v_"e"$ 尽可能高。$v_"e"$ 最大能有多大？这取决于燃料；对化学燃料，我们充其量只能得到约 3 km/sec。这些化学燃料的威力就是不足以让我们获得更高的喷气速度。而且，实际中可能还没有达到 $v_"e"$ 的最大可实现值。因此，我们将取 $v_"e" = 2$ km/sec。这相当于气体温度超过 3000°C，只有巧妙的喷管设计才能防止大量气体冲击火箭壳体并将其汽化。

  当 $v_"e" = 2$ km/sec 时，对于要绕地球运行的火箭，$v \/ v_"e"$ 为 $8/2$，即 4。再参照图 22-20(a)，我们看到在这个速率比下，质量比 $m/m_"o"$ 为 0.02，即 $1/50$。必须抛掉原始质量的百分之九十八，剩下的 2% 才能达到 8 km/sec 的速率。此外，我们还必须把火箭送到轨道上，克服空气阻力和地球引力把它推上去。这意味着还要抛掉更多的质量；最终只有约 $1/200$ 的原始质量进入轨道。由此可见，为什么要把几千克的卫星送入轨道，需要好几吨的火箭。
]

// p.397
// 章末习题栏目 FOR HOME, DESK, AND LAB（p.397–401，题 1–32；带 * 的题有书末答案，用 short-problem）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[家庭、书桌与实验室]]]

  + #short-problem("22-1")[你用 3 newtons 的力推一个物体，持续 $1/2$ 秒。你给了这个物体多大的冲量？（§1。）]

  + #short-problem("22-1")[使一个 8.00-kg 的质量产生 4.00 m/sec 速度变化的冲量有多大？（§1。）]

  + #short-problem("22-1")[假设你把一个球朝墙扔去，并在它弹回时接住它。\
    #h(1em)\(a) 球受到了几次冲量？\
    #h(1em)\(b) 哪一次冲量最大？（§1。）]

  + 一个 3-kg 的物体在 12 newtons 的恒力作用下，从 10 m/sec 加速到 18 m/sec。\
    #h(1em)\(a) 物体得到了多大的冲量？\
    #h(1em)\(b) 这个力作用了多长时间？

  + 一个恒力作用在一个静止的 2.0-kg 物体上，使它在 2.0 秒内移动了 4.0 m。施加在这个物体上的冲量有多大？

  + 一节质量为 $5.0 times 10^4$ kg 的铁路货车，正以 0.30 m/sec（0.7 mi/hr）沿水平轨道行驶。车后拖着一根绳子。\
    #h(1em)\(a) 合理估计，你拉绳使车停下所能施加的最大力为 250 newtons。你要用多长时间才能让车停下来？\
    #h(1em)\(b) 在你开始拉绳处前方十米，停着另一节车。会不会撞车？

  + 一颗质量为 10-gm、以 850 m/sec 飞行的步枪子弹，在沙袋中停下，已查明它穿透了 20 cm 的沙。\
    #h(1em)\(a) 作用在子弹上的力有多大？（假设力是恒定的。）\
    #h(1em)\(b) 子弹停下来用了多长时间？

  + #short-problem("22-2")[要在 0.05 秒内使动量为 25 newton-sec 的锤子停下来，需要多大的平均力？（§2。）]

  + 一个人静止在完全无摩擦的冰封池塘中央。他怎样才能把自己弄到岸边？

  + 一个质量为 10 kg 的物体沿直线以 10 m/sec 的恒定速度运动。随后一个恒力作用在该物体上，持续 4.0 秒，使它的速度变为 $-2$ m/sec。\
    #h(1em)\(a) 计算作用在该物体上的冲量。\
    #h(1em)\(b) 这个力的大小和方向如何？\
    #h(1em)\(c) 力作用前后，物体的动量各是多大？

  + 一个物体由两个质量 $m_1$ 和 $m_2$ 组成，分别为 2.00 kg 和 0.500 kg，用一根轻线连在一起 [图 22-21 (a)]。它从静止开始在无摩擦的桌面上运动。我们给这个物体施加一个 10 newton-sec 的冲量使它动起来，但不巧的是，在冲量作用过程中，连接 $m_1$ 和 $m_2$ 的线断了 [图 22-21(b)]。结果 $m_2$ 高速飞出，而 $m_1$ 最后只以 0.20 m/sec 的速率运动。\
    #h(1em)\(a) $m_1$ 得到了多大的冲量？\
    #h(1em)\(b) $m_2$ 得到了多大的冲量？\
    #h(1em)\(c) 冲量作用结束时 $m_2$ 运动得多快？

    // FIG 22-21: 线条图（两个带框面板 (a)(b)：(a) 桌面上两小车以 thread 相连，左车标 m₁ = 2 kg，右车标 m₂ = ½ kg，右车旁箭头与标注 impulse = 10 newton-seconds；(b) 线断开后左车 m₁ = 2 kg 以 v₁ = 20 cm/sec 向右运动，右车 m₂ = ½ kg 以 v₂ = ? 向右运动，车后画断线残段），印刷页 p.397 页底通栏；原书图注无编号前缀，图题全文：For Problem 11.（正文以 [Fig. 22-21 (a)]、[Fig. 22-21(b)] 引用，故编号取 22-21）
    // 图来源：CeTZ 重绘 p.397
    #fig("22-21", fig-22-21())[供第 11 题使用。]

  + #short-problem("22-2")[对一个运动中的物体施加一个冲量，冲量与其速度矢量成 120° 角。/* p.398 */冲量矢量 $arrow(bold(F)) Delta t$ 与动量变化矢量 $Delta arrow(bold(p))$ 之间的夹角是多少？（§2。）]

  + #short-problem("22-4")[在图 22-12 中，图 (b) 是怎样由图 (a) 作出的？（§4。）]

  + #short-problem("22-4")[两个起初静止的冰球被一次爆炸推开，速度分别为 5 cm/sec 和 $-2$ cm/sec。它们的质量比是多少？（§4。）]

  + 一辆 20-kg 的小车正以 2.0 m/sec 的速度运动。一个质量为 60 kg 的男孩从车上跳下。当他落地时，他是\
    #h(1em)\(a) 以与小车相同的速度运动\
    #h(1em)\(b) 相对地面静止\
    #h(1em)\(c) 以小车初速度的两倍运动。\
    在每种情形下，小车速度的变化是多少？

  + 两辆笨重且无摩擦的小车静止着，用一圈绳子系在一起。它们之间夹着一根压缩的轻弹簧（图 22-22）。当绳子被烧断时，弹簧从 2.0 cm 伸长到 3.0 cm，两车随之分开。两车同时撞上固定在桌边的挡板，但小车 _A_ 移动了 0.45 m，而小车 _B_ 移动了 0.87 m。求下列各量的比值：\
    #h(1em)\(a) 相互作用后 _A_ 与 _B_ 的速率之比？\
    #h(1em)\(b) 它们的质量之比？\
    #h(1em)\(c) 施加在两车上的冲量之比？\
    #h(1em)\(d) 弹簧把两车推开时，两车的加速度之比？

    // FIG 22-22: 线条图（上下两层轨道各一辆小车，上层为 cart A（斜线阴影载荷）与 cart B 以销连接，下层为分开后的两车；标注尺寸 0.87 m 与 0.45 m），印刷页 p.398 页底通栏；原书图注全文：22-22 For Problem 16.
    // 图来源：CeTZ 重绘 p.398
    #fig("22-22", fig-22-22())[供第 16 题使用。]

  + 一个质子（质量 $1.67 times 10^(-27)$ kg）以 $1 times 10^7$ m/sec 的速率与一个静止的氦核碰撞，质子以 $6 times 10^6$ m/sec 的速率反弹回来。受轰击后，氦核以 $4 times 10^6$ m/sec 的速率向前运动。\
    #h(1em)\(a) 你能算出氦核的质量吗？如果能，是多少？\
    #h(1em)\(b) 你能算出碰撞过程中作用力吗？如果能，是多少？\
    #h(1em)\(c) 如果你对 (a) 或 (b) 的回答是"不能"，请准备在课堂上讨论你为什么这样回答。

  + 一节质量为 $2.0 times 10^4$ kg 的静止冷藏车，被一节载货的、质量为 $3.0 times 10^4$ kg 的敞车撞上。碰撞前敞车以 1.0 m/sec 行驶。如果两车锁在一起，新的速度是多少？

  + 一辆实验用的火箭橇，靠一个伸入水槽的勺斗减速。如图 22-23 所示，勺斗的设计使水以与橇运动方向成直角的方向喷出，并使水离开管道时的速率在任何时刻都等于橇的速率。\
    #h(1em)\(a) 当橇以速率 $v$ 行驶时，向任一侧喷出的小质量水 $m$ 的动量变化是多少？\
    #h(1em)\(b) 每铲起一份质量为 $m$ 的水，橇的动量变化是多少？\
    #h(1em)\(c) 把水一半从一侧喷出、一半从另一侧喷出，有什么好处吗？为什么不把水全部从一侧喷出？

    // FIG 22-23: 线条图（轨道上火箭橇 sled 与水槽：水从上方管流入 scoop、以直角向上下喷出（标注 water ×3、scoop ×2、v⃗、1、2），注 "(tracks and rockets not shown)"），印刷页 p.399 左栏上部；扫描左缘裁切使图号印作 "-23"，据同页 "22-24" 与正文引用还原；原书图注全文：22-23 For Problem 19.
    // 图来源：CeTZ 重绘 p.399
    #fig("22-23", fig-22-23())[供第 19 题使用。]

  + 一名总质量为 $M$（包括装备）的宇航员不小心与飞船分离，在距飞船 $d$ 处相对飞船静止。他的储罐里装有质量为 $m_"o"$ 的氧气（$m_"o" << M$），并装有一个喷嘴，气体可以平均速率 $v$ 非常快地喷出。他必须/* p.399 */释放氧气作为推进才能返回飞船，但他也需要氧气呼吸。他以速率 $R$ 消耗氧气。\
    #h(1em)\(a) 如果他释放质量为 $m$ 的氧气用于推进，他将获得多大的速率 $V$？他需要多长时间才能到达飞船？\
    #h(1em)\(b) 剩下的氧气够他呼吸多久？\
    #h(1em)\(c) 如果他要成功返回飞船，他的呼吸时间 $t_"B"$ 必须等于（或大于）他的飞行时间 $t_"T"$。这对 $m$ 提出了什么条件？\
    #h(1em)\(d) 若 $M = 100$ kg、$m_"o" = 0.5$ kg、$d = 45$ m、$v = 50$ m/sec、$R = 2.5 times 10^(-4)$ kg/sec，计算宇航员可以安全地释放多少氧气用于推进。

  + #short-problem("22-5")[图 22-9 中两球的质心在碰撞后沿什么方向运动？（§5。）]

  + 两辆 1-kg 的小车正一起以 0.5 m/sec 的速度运动，此时一根弹簧把它们推开。其中一辆继续以 0.7 m/sec 的速度运动，运动方向未变。\
    #h(1em)\(a) 弹簧作用后，质心的速度是多少？\
    #h(1em)\(b) 另一辆小车被弹簧推开后的速度是多少？

  + 一艘火箭在自由空间中喷出一股废气，并朝相反方向逐渐加速。所有物质——被喷出的部分和留在火箭里的部分——的质心会怎样？

  + 在图 22-24 中，大球从画面上方进入，小球从下方进入。如你所见，碰撞发生在中间。\
    #h(1em)\(a) 画出表示大球速度变化和小球速度变化的矢量。用同一标度画出这些矢量，并确保每个矢量的方向正确。\
    #h(1em)\(b) 这些速度变化方向相反吗？\
    #h(1em)\(c) 它们大小相等吗？\
    #h(1em)\(d) 如果它们的大小不同，其比值应该是多少？\
    #h(1em)\(e) 大球的质量为 201 gm。小球的质量是多少？

    // FIG 22-24: 照片（multiple-flash 频闪照片，深色背景：大球自画面顶部进入、小球自底部进入，中部碰撞后分开），印刷页 p.399 右栏整栏；原书图注全文：22-24 For Problem 24.
    // 图来源：扫描裁剪 p.399
    #fig("22-24", image("/books/pssc-physics-2e/figures/fig22-24.png", width: 100%))[供第 24 题使用。]

  + 一块没有水平运动的 2.0-kg 砖块，落在一辆以 0.40 m/sec 在无摩擦桌面上行驶的 2.0-kg 小车上。\
    #h(1em)\(a) 小车速度的变化是多少？\
    #h(1em)\(b) 在砖块落下之前，由小车和砖块组成的系统的质心速度是多少？

  + 一次爆炸把一块岩石炸成三块。其中两块沿相互垂直的方向飞出：一块 1.0-kg/* p.400 */ 的碎片以 12 m/sec 飞出，一块 2.0-kg 的碎片以 8.0 m/sec 飞出。第三块以 40 m/sec 飞出。\
    #h(1em)\(a) 画图表示第三块碎片的飞出方向。\
    #h(1em)\(b) 它的质量是多少？

  + 图 22-25 所示的系统由一个 5.0-kg 的框架和位于其中间的一个 1.0-kg、一个 4.0-kg 的质量组成。框架两端各有一个油灰制的挡块。两个质量和框架都装在干冰冰球上。（干冰的质量已包含在上述数值中。）整个系统的质心位于框架中心。一次爆炸把两个质量推开。1.0-kg 的质量以 12 m/sec 的速率飞出。最终每一块质量都被油灰挡块粘住。\
    #h(1em)\(a) 爆炸刚结束时，4.0-kg 质量的速率是多少？\
    #h(1em)\(b) 1 秒后整个系统的质心在哪里？2 秒后呢？\
    #h(1em)\(c) 100 秒后，框架以及附着其上的质量的速度是多少？\
    #h(1em)\(d) 定性地描述从爆炸到 100 秒这段时间内的运动。\
    #h(1em)\(e) 框架移动了多远？

    // FIG 22-25: 线条图（桌面上的框架：中央 1 kg 与 4 kg 两个质量、两端 putty 挡块，中央双向箭头与标注 v = 12 m/sec，四角支承点），印刷页 p.400 右栏上部；原书图注全文：22-25 For Problem 27.
    // 图来源：CeTZ 重绘 p.400
    #fig("22-25", fig-22-25())[供第 27 题使用。]

  + 如图 22-26 所示，一辆 20-kg 的小车静止在一块 80-kg 的平台上。小车可以由电动机驱动沿平台行驶，而平台装在滚轮上，可以基本上无摩擦地沿实验室地面移动。一台频闪相机记录下发生的一切运动。\
    接通电动机后，对照片的研究表明，在 3.0 秒的时间内平台获得了 0.30 m/sec 的速度。\
    #h(1em)\(a) 同一张照片显示，在 3.0 秒结束时小车的速度是多少？\
    #h(1em)\(b) 小车的轮子以多大的力推平台？\
    #h(1em)\(c) 在 3.0 秒结束时，小车相对于平台的速度是多少？\
    #h(1em)\(d) 如果你只知道小车相对于平台的运动，你会算出需要多大的力才能在 3.0 秒内使小车达到这个速度？你能解释为什么这里算出的力与你在 (b) 中求得的力不同吗？

    // FIG 22-26: 线条图（台车 car 置于装滚轮的长平台 platform 上，平台下一台照相机以三脚架向上拍摄），印刷页 p.400 右栏中部；原书图注全文：22-26 For Problem 28.
    // 图来源：CeTZ 重绘 p.400
    #fig("22-26", fig-22-26())[供第 28 题使用。]

  + #short-problem("22-6")[一辆车停下来时，它的动量怎么了？（§6。）]

  + 双星由两个在引力上相互吸引的大质量天体组成。通过观察这两个质量的运动，我们可以看到它们彼此绕转。\
    #h(1em)\(a) 你认为随着时间的流逝，双星中每个质量的动量会怎样？解释你的答案。\
    #h(1em)\(b) 仔细观察时，明亮的天狼星似乎在晃动，而不是其质心作匀速运动。根据这一点和其他证据，天文学家认为天狼星有一颗暗伴星——它其实是一颗双星。这如何解释所观察到的奇特运动？

  + #short-problem("22-7")[考虑两个粒子之间的一次碰撞，碰撞中沿某个方向发出了光。由于光会产生压力，它必定具有动量。如果总动量（包括光的动量）守恒，那么两个粒子之间的相互作用力是否大小相等、方向相反？（§7。）]

  + 图 22-27 给出了两个物体之间假想的力—时间图；$F_(1-2)$ 和 $F_(2-1)$ 是两物体彼此施加的力。\
    #h(1em)\(a) 总的末动量与总的初动量不同吗？\
    #h(1em)\(b) 在整个碰撞过程中动量守恒吗？

    // p.401：本页自 Fig. 22-27 图起，右栏为 FURTHER READING。
    // FIG 22-27: 坐标图（纵轴 F 上端标 +、下端标 −，0 在轴中部；横轴 t；轴上一个矩形脉冲 F₁₋₂ 在轴上方、另一个 F₂₋₁ 在轴下方（下标 1-2、2-1），两矩形等宽），印刷页 p.401 左栏上部；扫描左缘裁切使图号印作 "-27"，据正文引用 Figure 22-27 还原；原书图注全文：22-27 For Problem 32.
    // 图来源：CeTZ 重绘 p.401
    #fig("22-27", fig-22-27())[供第 32 题使用。]
]

// p.401：FURTHER READING
=== 延伸阅读

这些推荐书目并不详尽，仅限于那些被认为特别有用、同时又容易找到的著作。

邦迪（BONDI, HERMANN），_《相对论与常识》（Relativity and Common Sense）_。Doubleday Anchor，1964 年；Science Study Series。（第 1、2、3、4 章）

霍尔顿（HOLTON, G.）与罗勒（ROLLER, D. H. D.），_《现代自然科学的基础》（Foundations of Modern Physical Science）_。Addison-Wesley，1958 年。动量守恒。（第 17 章）
