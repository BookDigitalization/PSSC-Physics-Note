// 第 26 章 — 关于电的若干定性事实（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch26.typ
// 英文原名：Some Qualitative Facts About Electricity
#import "/common/series-zh.typ": *
#import "/books/pssc-physics-2e/figures/ch26-figures.typ": *

= 关于电的若干定性事实

// 原书脚注用 * 编号（同 ch23 的处理）。
#set footnote(numbering: "*")

// p.464（Part IV 第一章章首页；左半为章号与章名装饰，正文在右半栏）
在第三部分中，我们学到，每一个有形的物体都以一种称为_引力_的力吸引其他一切有形物体。只有当相互作用的物体中至少有一个具有巨大的质量——比如一整个行星——这种引力才会产生实际影响。然而，引力并不是在有形物体之间唯一能远距离起作用的力。有时，其他的力要大得多。一块小小的磁体能克服整个地球的引力，把一枚钢钉从桌面上吸起来。在袖子上摩擦过的梳子能吸起碎纸片。这两个例子分别说明了_磁力_和_电力_。

这类力的存在自古以来就为人所知。古希腊人熟悉磁石（lodestone）的特殊性质，这种铁矿石（磁铁矿，magnetite）是天然的磁体。“magnet”（磁体）一词来自小亚细亚一座名叫 Magnesia 的城市，这种矿石就是在那附近发现的。此外，据说希腊哲学家泰勒斯（Thales）在大约两千五百年前就观察过电力的作用。他发现琥珀经过摩擦后会吸引轻小物体。“electricity”（电）一词来自“elektron”，即希腊语中琥珀的说法。

不过，直到文艺复兴时期，人们才对电和磁展开系统的研究；而物理学家直到上一个世纪末才对这些课题有了清晰的理解。几乎没有什么科学成就曾产生如此深远而广泛的影响。实际应用不计其数。对电力的利用和电气通信的发展改变了我们整个生活方式。在科学方面，我们认识到电力支配着原子和分子的结构。电还与许多生物过程有关——例如与我们的神经和大脑的活动有关。

== 带电物体之间的吸引与排斥

我们现在来考察电与磁行为的一些基本事实，并讨论如何解释它们。先从一个简单/* p.465 */的电学实验做起。用一块丝绸摩擦一根玻璃棒，然后把它水平地悬挂在吊于丝线上的马镫形支架上。再摩擦第二根玻璃棒，把它靠近第一根。两根棒会相互_排斥_。

用两块毛皮摩擦过的塑料棒重复这个实验。这两根棒也像两根玻璃棒那样相互排斥（图 26-1）。

最后，用丝绸摩擦一根玻璃棒，用毛皮摩擦一根塑料棒。把其中一根放在支架上，另一根靠近它。这时我们发现两根棒相互_吸引_。

// FIG 26-1: 照片（两根带电塑料棒相互排斥的时间曝光照片，一只手把一根棒移近悬挂的棒），印刷页 p.465 右栏上部；原书图题全文：26-1 Two electrified plastic rods repel each other when they are brought close together. This photograph is a time exposure made while one rod was brought near the other. The repulsive force pushed away the near end of the suspended rod.
#fig("26-1", image("/books/pssc-physics-2e/figures/fig26-1.png", width: 100%))[两根带电的塑料棒相互靠近时会彼此排斥。这张照片是在一根棒移近另一根时拍摄的长时间曝光照片。斥力把悬挂棒靠近的那一端推开了。]

我们可以对许多其他材料做类似的实验。用同样方法“起电”的同种材料的物体总是相互排斥。不同的带电物体则可能相互吸引，也可能相互排斥。

我们发现，带电物体可分为两类。只存在两种“电状态”，一种类似于玻璃棒的状态，另一种类似于上例中塑料棒的状态。按照可追溯到本杰明·富兰克林（Benjamin Franklin）的惯例，我们说玻璃棒以及所有表现与之相同的带电物体带_正电_。同样，我们说塑料棒以及所有表现与之相同的带电物体带_负电_。#footnote[之所以使用“正”和“负”这两个词，是因为相邻的带正电和带负电物体对任何第三个物体施加的力趋于相互抵消。] 任意两个带正电的物体都相互排斥，就像两根带电的玻璃棒那样。同样，任意两个带负电的物体也相互排斥。任何带正电的物体都会吸引任何带负电的物体。

== 物质基本组成部分之间的电力

我们已经知道，物质由原子组成，而原子本身又可能由更小的单元组成。但到目前为止，本书还没有正面回答这样一个问题：是否存在某种终极的构件，一切原子都由它构成？对电的研究将为我们提供有关这个问题的重要信息。

首先，很自然地会认为，两个物体之间的力就是它们各组成部分之间所作用力的矢量和。既然两个带电物体会相互吸引或排斥，我们就假定，在这两个物体由之构成的某些部分之间，也存在类似的吸引力或排斥力。既然存在带正电和带负电的物体，我们就假定，在物质的组成部分中存在两类粒子：_带正电的_和_带负电的_。两个同号粒子相互排斥，两个异号粒子相互吸引。物质的某些组成部分属于第三类：例如，中子（§23-8）的行为既不像正电粒子，也不像负电粒子。

// FIG 26-2: 照片四幅（(a)(b) 在印刷页 p.466 页顶跨栏，(c)(d) 在印刷页 p.467 页顶跨栏；金属棒/塑料棒与轻金属涂层小球的起电实验），原书图题全文：26-2 (a) A metal rod on a beaker is in contact with a light metal-coated ball. (b) We touch the end of the metal rod with a charged rod, and the ball at the other end is repelled. (c) After the charged rod is removed, the metal rod still repels the ball. (d) We repeat the experiment with a plastic rod in place of the metal one. The ball stays still.
#fig("26-2", grid(columns: 2, gutter: 4pt, image("/books/pssc-physics-2e/figures/fig26-2a.png", width: 100%),image("/books/pssc-physics-2e/figures/fig26-2b.png", width: 100%),image("/books/pssc-physics-2e/figures/fig26-2c.png", width: 100%),image("/books/pssc-physics-2e/figures/fig26-2d.png", width: 100%)))[(a) 架在烧杯上的金属棒与一个轻质的镀金属小球接触。(b) 我们用带电棒接触金属棒的一端，另一端的小球被排斥。(c) 带电棒移开后，金属棒仍然排斥小球。(d) 我们用塑料棒代替金属棒重复实验，小球静止不动。]

尽管粒子之间的电力远大于引力，但当普通的“不带电”物体彼此靠近时，它们之间并不会产生可察觉的电力。这并不意味着我们必须放弃“物质中存在正、负电粒子”的想法。既然一个正粒子和一个负粒子对任何第三个电粒子施加的力方向相反，我们只需指出，这两类粒子所施加的力可以相互抵消。当正、负粒子的作用完全抵消时，我们就说该/* p.466 */物体不带电，即电中性。我们甚至可以这样来想象一个中性原子。#footnote[如果物体每一个小体积都是中性的，那么所有电粒子对外部任何电粒子施加的合力为零。然而，一个物体平均而言可以是中性的，却仍含有局部的电荷聚集。这时，靠近某一局部聚集处的电粒子就会受到力的作用。]

如果我们给一个电中性的物体添加一些正粒子，平衡就被打破。正粒子的作用大于负粒子的作用，于是我们说该物体带正电。我们也可以通过_移走_一些_负_粒子、留下多余的正粒子，使物体带正电。（同样，我们既可以通过给中性物体添加一些负粒子，也可以通过取走一些正粒子，使它带负电。）

我们已经看到，用丝绸摩擦玻璃棒会使玻璃棒带正电。这怎么可能呢？我们可以想到两种可能。或许是正粒子从丝绸转移到了玻璃棒上；或许是负粒子从玻璃棒转移到了丝绸上。无论哪种情形，随着玻璃带正电，丝绸必定带负电。我们可以把丝绸靠近悬挂着的玻璃棒来检验这个结论。我们发现玻璃棒被丝绸吸引。此外，丝绸还会排斥带负电的塑料棒。

== 绝缘体与导体

我们常常把不同材料分类，说这种是电的导体，那种是绝缘体。这种分类所依据的实验，就是我们下面要讨论的这类实验。假设我们把一个轻质的镀金属小球挂在丝线上。然后我们把一根金属棒水平支在玻璃或塑料支架上，使它一端接触小球。现在我们把一块玻璃起电，并用它摩擦金属棒的另一端。当我们用玻璃摩擦金属时，小球摆开了。我们改用一根塑料棒代替金属棒重复实验，这时小球不动（图 26-2）。由此可见，金属棒和塑料棒的作用不同。

要解释这种差别，我们只需假定：在金属中，某些电粒子可以自由地从一点移动到另一点，而在塑料中，没有电粒子能够自由移动。例如，假设金属中的自由粒子是负粒子。当带正电的玻璃接触中性的金属棒时，玻璃把金属棒和小球上的一些自由负粒子拉走。于是小球和金属棒都带上了正电，并相互排斥。即使玻璃移开之后，棒和小球上仍缺少负粒子，它们仍会继续排斥。

// p.467
同样，我们也可以假定自由粒子带正电。那么，当我们用带电的玻璃接触金属棒时，正粒子会从玻璃进入金属，并沿金属扩散到小球上。同样，棒和小球都会带正电并相互排斥。

现在来看看把金属棒换成塑料棒会发生什么。在塑料中，正、负粒子都不能自由移动。因此，只有棒上与带电玻璃直接接触的部分获得了多余的正粒子。棒的其余部分保持电中性，小球也是如此。于是，就没有力把小球从棒旁推开。

在这类实验中表现得像金属的物质，我们称之为_导体_。表现得像塑料的物质，我们称之为_绝缘体_。所有导体都含有可自由移动的电粒子，绝缘体则没有。

本章接近结尾时，我们将学习如何判定不同导体中自由移动粒子的符号。我们将发现，当液体和气体导电时，正、负粒子都会移动。而在金属中，导电性完全来自带负电粒子的运动。为简明起见，在接下来几节中，我们假定只有负粒子在移动。

== 验电器的几个实验

验电器是一种用来探测电荷是否存在的仪器。它最简单的形式是老式的_金箔验电器_。它由悬在玻璃瓶中金属杆上的两片薄金箔组成（图 26-3）。下面我们来说明它的工作原理。

如果我们用一块带电的塑料接触金属杆上端的旋钮，金箔就会张开。发生了什么？带负电的粒子从塑料转移到金属杆上，并迅速扩散到金箔上。两片金箔都带负电，因此相互排斥。由于金箔很轻，一点点电荷就足以使它明显张开。（如果我们用丝绸摩擦过的玻璃棒代替塑料棒，金箔同样会张开。不过在这种情况下，金箔带的是正电。）

给验电器带上电，然后用装在绝缘杆上的不带电金属球接触旋钮（图 26-4）。金箔会略微合拢，因为我们取走了一部分电荷。电荷在验电器和金属球之间分配。再换一个更大的球试试。金箔合拢得更多，因为大球分走了更多电荷。/* p.468 */ 如果用导线把验电器旋钮同一个大球连接起来，也会发生同样的情形。一部分电荷沿导线流向大球。球非常大时，几乎全部电荷都跑到球上，验电器剩下的电荷少得可怜，金箔完全合拢。我们可以使用现存最大的球——地球。把带电的验电器与地球连接时，几乎全部电荷都流走了——剩下的一点儿根本察觉不到。（这种与地球分享电荷的过程通常称为“接地”。）#footnote[地球有些区域是非导体——沙漠的沙、某些岩石等——但地下有足够好的导电材料，因此电荷会迅速分布到整个地球。人们常用一根金属管，例如供水系统的一部分，来确保与地下导电区域连通。]

虽然你没有地球那么大，但你本身也是一个导体球。如果你给验电器带上电，然后用手指触碰旋钮，金箔就会合拢。如果金属杆和金箔上原先有多余的负粒子，那么其中一些粒子一定跑到了你的身体上。它们可能经过你的身体流入大地。但即使你穿的是绝缘鞋，验电器的金箔也会合拢。在这种情况下，是你这个“小球”在分享电荷。

如果验电器带正电，你触碰旋钮同样会使它放电。一定有负粒子从你身上跑到验电器上，中和了金箔上的正电荷。无论哪种情况，从这些实验我们都可以得出结论：人体是电的导体。

我们还可以判定其他物质是否是导体。例如，假设我们再次给验电器充电，并用一根石墨棒——比如铅笔芯——接触旋钮（图 26-5）。金箔立刻合拢，/* p.469 */ 说明石墨也是导体。另一方面，如果我们在带电验电器的旋钮上接触不带电的玻璃、硬橡胶、瓷器或塑料，金箔纹丝不动。这些物质是电绝缘体。如果我们用一根木制火柴梗接触旋钮，金箔会合拢，但非常缓慢。显然，在木头中某些电粒子能够移动，但不如在金属中那样自由：与金属相比，木头对电粒子运动的“阻力”要大得多。

// p.468 处的插图（印刷页 p.468 左栏与右栏）：
// FIG 26-3: 照片（锥形瓶金箔验电器，瓶口软木塞插金属杆与金属球），印刷页 p.468 左栏上部；原书图题全文：26-3 A gold-leaf electroscope. The leaves stand out because they are charged.
#fig("26-3", image("/books/pssc-physics-2e/figures/fig26-3.png", width: 100%))[金箔验电器。金箔张开是因为它们带电。]

// FIG 26-4: 线条图（两幅验电器示意图 (a)(b)，带电金属球接触旋钮前后，图中标 + 号），印刷页 p.468 右栏中部；原书图题全文：26-4 (a) A charged electroscope, with the leaves repelling each other strongly. (b) We have touched the knob with a metal ball on an insulating handle. The charge is now shared between the ball and the electroscope; and the leaves have now fallen considerably.
#fig("26-4", fig-26-4())[(a) 带电的验电器，两片金箔强烈地相互排斥。(b) 我们用装在绝缘柄上的金属球接触旋钮。电荷现在由金属球和验电器分享；金箔明显合拢了。]

// FIG 26-5: 线条图（手持石墨棒接触验电器旋钮，一只手同时扶住瓶），印刷页 p.468 右栏下部；原书图题全文：26-5 When you touch the knob of a charged electroscope with a stick of graphite, the leaves fall. Both you and the graphite are conductors.
#fig("26-5", fig-26-5())[当你用一根石墨棒接触带电验电器的旋钮时，金箔会合拢。你和石墨都是导体。]

== 静电感应

我们不需要接触导体，也能使电荷在它上面移动。假设我们有两个装在绝缘支架上的金属圆柱体。我们让它们相互接触，形成一个长导体，如图 26-6 和图 26-7。然后把一根带正电的玻璃棒移到导体的一端附近。玻璃棒上的正电荷会吸引导体上的负电荷，并排斥正电荷。结果是，导体近端聚集了过剩的负电粒子，远端则留下正电。现在，在带正电的玻璃仍在附近时，我们把绝缘支架拉开，使两个金属圆柱体分开。近端的圆柱体应带净负电荷，远端的带净正电荷。我们可以把玻璃移开，再把一个挂在细线上、带正电的轻小球移过来，以检验这个结论。我们会看到，近端的圆柱体吸引带正电的小球，远端的则排斥它。

由于附近存在带电物体而使导体上正、负电荷分离的现象，称为_静电感应_；聚集在导体不同区域的局部过剩正电荷和负电荷，称为_感应电荷_。

静电感应使我们能够用验电器探测电荷的存在/* p.470 */，而不必把电荷转移到验电器上。事实上，我们甚至可以判定电荷的符号。为此，我们先给验电器带上电，比如说带正电。然后把未知电荷靠近旋钮。如果电荷是正的，它会在旋钮上感应出负电荷，从而增加金箔上的正电荷。于是金箔张得更开[图 26-8 (a)]。另一方面，如果未知电荷是负的，感应过程正好相反。金箔上的净正电荷减少，金箔合拢[图 26-8 (b)]。

// p.469 底部插图：
// FIG 26-6: 线条图（三幅金属棒静电感应示意图 (a)(b)(c)，棒上标 + / − 号），印刷页 p.469 下部跨全宽；原书图题全文：26-6 Electrostatic induction. (a) Two metal rods are in contact; a positively charged object is nearby. Negative particles are attracted to the right, leaving a positive charge to the left. (b) The rods are separated with the charged body still nearby. The right-hand one has a negative charge and the left-hand one positive. (c) The rods retain their charges even when the charged object is taken away.
#fig("26-6", fig-26-6())[静电感应。(a) 两根金属棒相互接触，附近有一个带正电的物体。负粒子被吸向右侧，左侧留下正电荷。(b) 带电物体仍在附近时把两根棒分开。右边一根带负电，左边一根带正电。(c) 即使把带电物体移走，两根棒仍保留各自的电荷。]

// FIG 26-7: 照片三幅（(a) 金属棒接触、带电棒靠近；(b) 分开两棒；(c) 用带正电小球检验两棒电荷），印刷页 p.470 左栏整栏；原书图题全文：26-7 Electrostatic induction. (a) Metal rods in contact, positive charge nearby. (b) The rods are separated. (c) We test the charge on each rod with a positively charged ball. The rod at left repels—it is positively charged. The one at right attracts—it is negatively charged.
#fig("26-7", grid(columns: 1, gutter: 4pt, image("/books/pssc-physics-2e/figures/fig26-7a.png", width: 80%),image("/books/pssc-physics-2e/figures/fig26-7b.png", width: 80%),image("/books/pssc-physics-2e/figures/fig26-7c.png", width: 80%)))[静电感应。(a) 金属棒相互接触，正电荷在附近。(b) 两根棒被分开。(c) 我们用带正电的小球检验每根棒上的电荷。左边的棒排斥小球——它带正电。右边的棒吸引小球——它带负电。]

静电感应还能帮助我们理解带电物体对中性导体施加的吸引力。假设带电物体 _A_ 带正电（图 26-9）。它会在导体最靠近它的部分感应出负电荷，在最远的部分感应出正电荷。感应出的负电荷被 _A_ 上的正电荷吸引，感应出的正电荷则被它排斥。不过，斥力比引力弱，因为感应正电荷比负电荷离 _A_ 更远。结果，导体受到一个把它拉向 _A_ 的净力。

中性绝缘体与邻近电荷之间也有类似但较小的吸引力。在绝缘体中，正、负粒子都不能从它们的原子中自由游走，但可以在短距离内被推或拉。例如，我们可以想象，绝缘体由被“钉住”、保持在原位的带正电粒子组成，负粒子则靠弹性力维持在正粒子附近。弹性力阻止负粒子移动太远。但是，当我们把带正电的物体靠近绝缘体时，负粒子被它吸引。于是，它们离开正粒子一小段距离，朝吸引它们的物体移动（图 26-10）。由于负粒子比对应的正粒子稍微更靠近带正电物体，作用在它们上面的引力略大于作用在正粒子上的斥力。结果，绝缘体与带正电物体之间存在净吸引力。

// p.471
// FIG 26-8: 线条图（(a) 带正电的验电器与正电荷靠近时叶片张开更大；(b) 负电荷逐渐靠近旋钮的系列图，叶片由张开到闭合再到反向张开），印刷页 p.471 上部跨全宽；原书图题全文：26-8 Using an electroscope to detect a charge and determine its sign. In (a) we bring a positive charge near a positively charged electroscope. The leaves diverge still farther. In the series of pictures (b) we move a negative charge nearer and nearer to the knob of a positively charged electroscope. More and more negative charges are repelled toward the leaves, and they fall. Finally, if a big negative charge gets very close, we may push so many minus charges on the leaves that they are given a net negative charge. They then diverge again.
#fig("26-8", fig-26-8())[用验电器探测电荷并判定其符号。在 (a) 中，我们把一个正电荷靠近带正电的验电器，金箔张得更开。在系列图 (b) 中，我们把一个负电荷越来越靠近带正电验电器的旋钮，越来越多的负电荷被排斥到金箔上，金箔因而合拢。最后，若一个很大的负电荷靠得很近，我们可能在金箔上压入大量负电荷，使它们带净负电，于是金箔再次张开。]

// FIG 26-9: 线条图（带正电棒 A 与中性导体，A 附近标 +++，小球带正电被吸引），印刷页 p.471 左栏中部；原书图题全文：26-9 Attraction of a neutral conductor. When a neutral conductor is near a positively charged body, negative electric particles are attracted to the end near the positive charge. A positive charge is left on the rest of the conductor. Since the induced negative charge is nearer the positive body, there is a net force of attraction.
#fig("26-9", fig-26-9())[中性导体的吸引。当中性导体靠近带正电物体时，负电粒子被吸引到靠近正电荷的一端，导体其余部分留下正电荷。由于感应负电荷更靠近带正电物体，结果是净吸引力。]

// FIG 26-10: 线条图（带正电棒与绝缘体平板，棒内标 + 号，平板上画分子椭圆对表示正负电荷的微小位移），印刷页 p.471 右栏中部；原书图题全文：26-10 Attraction of a neutral insulator. A positively charged object is near an uncharged insulator. There are no electric particles free to move through the insulators, but the positive and negative particles in each molecule can be displaced slightly. The negative particles are thus all slightly nearer the plus charge, giving again a net force of attraction. Note that in fact the molecules are extremely small and so are the charges on them. This diagram is far from being a realistic picture.
#fig("26-10", fig-26-10())[中性绝缘体的吸引。一个带正电物体靠近不带电的绝缘体。没有可以自由穿过绝缘体的电粒子，但每个分子中的正、负粒子可以发生微小位移。于是负粒子全都稍微更靠近正电荷，再次产生净吸引力。注意，实际上分子极其微小，分子上的电荷也非常小，这张图远非真实图景。]

== 改进的验电器与静电计

当验电器的金箔悬挂在玻璃瓶中时（如图 26-3），验电器对附近任何地方的电荷都敏感。这些电荷既直接对金箔施力（当金箔带电时），也通过静电感应施力。然而，在很多场合，我们希望验电器只对金箔上的电荷或旋钮附近的电荷作出响应。

我们可以用金属外壳代替玻璃瓶，并用绝缘套管使外壳与金箔在电学上隔离开来，从而排除不需要的电效应（图 26-11）。假设我们把一个带正电的物体 _A_ 靠近/* p.472 */一台带金属外壳的验电器。_A_ 上的电荷会在金属外壳近侧感应出负电荷，远侧则留下正电荷。实验发现，如果验电器完全被金属屏蔽罩包围，金箔完全不受屏蔽罩外 _A_ 这类电荷存在与否的影响。感应电荷对金箔施力，而这些力恰好平衡 _A_ 的正电荷所施加的力。因此，带屏蔽的验电器比我们那台放在玻璃瓶里的简陋装置可靠得多，它对外界无关影响不敏感。你可以照图 26-12 做一台带屏蔽的验电器。

有时我们希望探测比普通金箔验电器能明显响应的电荷更小的电荷。通过改变设计——把可动部分做成轻质导线，改变杆的结构，并缩小尺寸——我们可以造出灵敏得多的验电器。这些灵敏仪器每一台都有一个用于屏蔽的金属外壳，以及一个起到简单模型中杆和金箔作用的灵敏元件。我们把任何这样的灵敏元件称为验电器的悬丝。有了设计良好的悬丝和良好的金属屏蔽，我们能测量普通金箔模型所能探测电荷的千分之一甚至更少。

灵敏验电器如今相当常见（图 26-13）。用来判断某人是否受到放射性辐射照射的辐射剂量计，实际上就是灵敏验电器。它们加了一个刻度，使我们能定量测量替代简单仪器金箔的那根细线的位置。（带刻度的验电器通常称为_静电计_。）剂量计充电时，细线越过刻度移动；继续充电会使它移动得更远，而放电则使它向相反方向移动。

在设计静电计时，我们利用了金属屏蔽。“金属屏蔽把电的宇宙分成两部分”这一观察，其意义远不止让我们设计出更好的仪器。所观察到的/* p.473 */金属壳外电荷电效应的抵消，为我们提供了关于电力的信息。通过仔细推理可以证明，完全抵消只发生在力随距离平方反比变化的情况下。#footnote[我们这里不展开这一推理。PSSC 关于库仑定律的影片中给出了一个例子，§27-3 的栏目框里也有相关讨论。] 下一章要讨论的库仑实验直接表明，电力正是这种力。

// p.472 处的插图（印刷页 p.472 右栏）：
// FIG 26-11: 线条图（金属壳验电器剖面图，标注 insulating sleeve、no change here when A is removed、A，壳内外标 + / − 号），印刷页 p.472 右栏上部；原书图题全文：26-11 When a charged body is brought near a shielded electroscope, charges are induced on the case. Inside the case the forces from the induced charges just cancel those from the outside charge. Try the experiment yourself.
#fig("26-11", fig-26-11())[当带电物体靠近带屏蔽的验电器时，外壳上会感应出电荷。在壳内，感应电荷产生的力恰好抵消外部电荷产生的力。你可以自己做一做这个实验。]

// FIG 26-12: 照片（咖啡罐金属壳验电器，灵敏元件为金属涂层吸管，罐口有圆盘），印刷页 p.472 右栏中部；原书图题全文：26-12 A simple electroscope shielded by a metal case—a coffee can. Instead of thin metal leaves, the sensitive element is a metal-coated drinking straw hung by a pin that fits through two holes in the frame.
#fig("26-12", image("/books/pssc-physics-2e/figures/fig26-12.png", width: 100%))[一台用金属外壳——咖啡罐——屏蔽的简单验电器。灵敏元件不是薄金属箔，而是一根镀金属的吸管，用一根穿过框架上两个小孔的别针悬挂起来。]

// FIG 26-13: 线条图（辐射剂量计剖面示意图，标注 insulator、conducting thread、lens、glass scale、stem、case），印刷页 p.472 右栏下部；原书图题全文：26-13 Schematic diagram of a radiation dosimeter, which gets its high sensitivity by using a stem made of a very small and light conducting fiber.
#fig("26-13", fig-26-13())[辐射剂量计示意图，它之所以灵敏度高，是因为悬丝由一根极小极轻的导电纤维制成。]

== 电池

把两样东西相互摩擦（例如塑料棒和毛织物）并不是把正电粒子与负电粒子分离的唯一方法。电池（以及其他发电机）实际上就是分离电荷的机器。

质量好的金箔验电器能够检测出足够多的电池所产生的电荷分离（图 26-14）。两节“B”电池（无线电商店有售）就能给民防剂量计充上电，使细线完全越过刻度。

电池加在静电计上的电荷，与我们由摩擦过的玻璃棒或由任何其他带电物体加上的电荷是同一种电。当电池的正极接到静电计的旋钮、负极接到金属外壳时，旋钮带上的电荷与我们用摩擦玻璃得到的电荷相同——正电荷。电池反接时，旋钮带负电；而这些负电荷只需用摩擦玻璃产生的一小部分正电荷就能抵消掉。

因此，电池是一套复杂的化学机构，它不顾电力要把这些电荷拉到一起的倾向，仍把正电荷推向正极、把负电荷推向负极。当电池接到静电计的外壳和悬丝上时，外壳与悬丝获得异号电荷。电荷迅速积累，直到很短时间之后，把电荷推回电池的电力，抵消了驱动电荷离开电池的化学作用所施加的力。

// p.473 处的插图（印刷页 p.473 右栏）：
// FIG 26-14: 照片（三节 "B" 电池给金属壳验电器充电的实物照片，导线连接），印刷页 p.473 右栏上部；原书图题全文：26-14 Charging an electroscope with batteries. The three radio "B" batteries required to produce this deflection of the leaf are equivalent to 180 flashlight cells in series. The effect of a single flashlight cell would not be detectable.
#fig("26-14", image("/books/pssc-physics-2e/figures/fig26-14.png", width: 100%))[用电池给验电器充电。使金箔产生图示偏转所需的三节无线电“B”电池，相当于 180 节串联的手电筒电池。单节手电筒电池的效果是察觉不到的。]

// FIG 26-15: 照片（验电器经高电阻细线圈与电池相连保持带电的实物照片），印刷页 p.473 右栏下部；原书图题全文：26-15 An electroscope connected to a battery stays charged even though the stem and the case are joined by a high-resistance wire. Since the resistance wire is very fine and has to be very long, it is wound up in a coil around the circular form. If the battery is disconnected, the electroscope discharges.
#fig("26-15", image("/books/pssc-physics-2e/figures/fig26-15.png", width: 100%))[接在电池上的验电器保持带电，即使悬丝与外壳之间由一根高电阻导线相连也是如此。由于电阻丝非常细、又必须很长，它被绕成线圈缠在一个圆形框架上。如果把电池断开，验电器就会放电。]

== 电流

正如我们刚刚看到的，只要把悬丝和金属外壳瞬间接到电池两端，就能给静电计充电。断开电池后，静电计/* p.474 */仍保持带电。但是如果我们随后用金属线把悬丝和外壳连接起来，静电计很快就放电了。电粒子一定穿过了悬丝与外壳之间的导线。我们假定这些是负粒子。

现在假设我们让电池一直与静电计相连。这时，如果我们用一根导电不良的导线把悬丝与外壳接起来（图 26-15），静电计仍保持部分带电。#footnote[用一根细长的镍铬合金丝就行。] 导线中现在有持续的电粒子流。当这些负粒子到达电池正极时，它们抵消了那里的一部分正电荷；当它们离开电池负极时，它们排走了那里的一部分负电荷。另一方面，电池不断在两端补充电荷供应。化学变化持续驱动负粒子在电池内部从正极移向负极（或正粒子沿相反方向移动）。电池搬运这些电荷的速率，由电池外面的电荷流过导线并相互抵消的速率所控制。

导体中电粒子的流动称为_电流_。特别是，由电池所维持的稳定流动称为_稳恒电流_。电流有许多不同的效应。例如，通有足够大电流的金属丝会发热。我们可以制造仪器来探测这些效应，从而测量电流。在接下来几节以及第 28 章中，关于电流及其测量还有多得多的讨论。

== 气体的导电性；电离

让我们给验电器带上电，例如把悬丝瞬间接到电池正极、外壳接到负极。验电器里当然充满了空气。假如有些空气分子带正电、有些带负电，会发生什么？正分子会被带负电的外壳吸引，负分子会被带正电的悬丝吸引。带负电的分子到达悬丝后，会中和悬丝上多余的正粒子，验电器就会逐渐放电（图 26-16）。

// FIG 26-16: 线条图（圆形验电器内气体中正负带电粒子向相反电极漂移的示意图，瓶内标 + 与 − 粒子），印刷页 p.474 右栏上部；原书图题全文：26-16 If air contains electrically positive and negative particles, the charge on an electroscope will be rapidly canceled. Normally this is not true, but air can be ionized.
#fig("26-16", fig-26-16())[如果空气中含有带正电和带负电的粒子，验电器上的电荷会迅速被抵消。通常情况并非如此，但空气可以被电离。]

这种事并不会发生。在通常条件下，验电器能在很长时间内保持带电。其中的气体是有效的绝缘体。这意味着空气分子是_电中性的_。此外，如果我们把验电器充入其他气体，如二氧化碳、氦、氩等，结果总是一样，即使这些气体是单原子的也是如此。因此，完整的分子，包括那些单原子分子，都是电中性的。

不过，现在让我们把一些放射性物质靠近带电的验电器，或者把一束 X 射线射向它。验电器会逐渐放电。更进一步，如果在验电器完全放电之前移走放射性物质（或关掉 X 射线束），它就会停止放电。

我们可以这样解释这些结果：X 射线或来自放射性物质的辐射，把气体分子打碎成带电的碎片。其中某些碎片可能正是我们一直在说的物质终极组成部分，另一些则可能由若干个这样的粒子组成。还有些可能由一个带电的分子碎片附着在一个中性分子上构成，从而形成一个更重的带电单元。这些带电的分子碎片或更复杂的单元/* p.475 */称为_离子_；含有离子的气体称为_电离_气体。

普通气体是绝缘体，而电离气体的行为却像导体。浸在电离气体中的带正电物体吸引负离子，带负电物体吸引正离子。无论哪种情况，离子一接触物体，就逐渐中和原有的电荷。

我们可以做许多实验来证明气体的导电性来自电离。例如，我们可以确认，置于 X 射线束中的验电器发生放电，并不是 X 射线对验电器悬丝的直接作用造成的。图 26-17 所示的实验表明，X 射线作用的是气体。在这个实验中，我们通过一根管子把空气泵入验电器，管子的一部分可被照射。我们先给验电器充电，启动泵。然后打开 X 射线。验电器开始放电，因为 X 射线束产生的离子被流动的空气带入验电器外壳。X 射线机仍在运行的情况下，我们停下泵。空气停止流动，管中生成的离子不再到达验电器，验电器的逐渐放电也随之停止。

在本节开头我们说过，气体通常是良好的绝缘体。我们本可以说，在没有电离辐射时，它们是完美的绝缘体。然而事实上，各处都存在少量辐射。我们周围的大多数材料都含有痕量的放射性物质。即使我们能消除附近材料发出的辐射，宇宙射线仍会产生一些离子。即便用极厚的、不含放射性物质的材料作屏蔽，也无法完全抵挡这些来自大气层之外的穿透性辐射。因此，气体总是略微电离，因而略微导电。不过，这种导电性非常微弱，只有极其精密的仪器才能探测到。

// p.475 处的插图（印刷页 p.475 左栏上部）：
// FIG 26-17: 照片（X 射线使空气电离的实验装置：X 射线管、铅屏、吸气泵、验电器，图中标注 lead、A、suction pump），印刷页 p.475 左栏上部；原书图题全文：26-17 X rays ionize the air at A. When this air with the ions reaches the electroscope, the leaves fall.
#fig("26-17", image("/books/pssc-physics-2e/figures/fig26-17.png", width: 100%))[X 射线使 A 处的空气电离。当含有离子的空气到达验电器时，金箔合拢。]

== 云室

图 1-7 和图 8-3 展示了高速运动粒子在气泡室近沸液体中以及照相乳胶中留下的可见径迹。实际上，只有高速运动的_带电_粒子才会留下这些径迹。每条径迹都是经过的带电粒子对乳胶或液体中的原子施加电力而产生的间接效应。

_云室_也使我们能够“看到”带电粒子在气体中的路径（图 26-18）。粒子会留下一串正、负离子；云室的工作原理基于这样一个观察到的事实：蒸气在这些离子周围比在开阔空间中更容易凝结。

// p.475 处的插图（印刷页 p.475 右栏下部）：
// FIG 26-18: 照片（云室中 α 粒子在氦气中的白色径迹，束状自底部向上散开），印刷页 p.475 右栏下部；原书图题全文：26-18 A cloud-chamber photograph showing the paths of alpha particles in a chamber containing helium. (From P. M. S. Blackett, in Proceedings of the Royal Society, 107A, 349; 1925.)
#fig("26-18", image("/books/pssc-physics-2e/figures/fig26-18.png", width: 100%))[一张云室照片，显示 α 粒子在充有氦的云室中的路径。（摘自 P. M. S. 布莱基特（P. M. S. Blackett），《皇家学会会刊》（Proceedings of the Royal Society），107A，349；1925 年。）]

// p.476
图 26-19 所示是一种称为扩散云室的云室。它的简单结构是一个浅圆柱形盒子，盒底保持低温，透明顶盖保持较高温度。云室壁上有一条布制或吸水纸制的灯芯，浸有酒精。酒精不断从灯芯蒸发，并在冷的底盘上凝结。就在底盘上方有一个区域，那里的酒精蒸气不会自行凝结，但会围绕任何生成的离子凝结。当一个带电粒子穿过这个区域时，它的径迹就变得可见。这种云室造价低廉，而且能连续运行。有了它，我们可以看见偶尔穿过的带电宇宙射线。此外，在云室中放一点放射性物质，我们就能看到放射性衰变放出的带电碎片的径迹，如图 26-20。

// p.476 处的插图（印刷页 p.476 左栏）：
// FIG 26-19: 照片（干冰块上的简易扩散云室实物：圆柱塑料盒、深色毛毡带、瓶塞插针），印刷页 p.476 左栏上部；原书图题全文：26-19 A simple cloud chamber. The chamber itself is a cylindrical plastic box which rests on a large block of Dry Ice. A dark felt band, soaked in methanol, encircles the inside of the top of the chamber. A tiny radioactive source is placed in the eye of the needle projecting into the chamber. The needle is supported by a cork stopper inserted in a hole near the back of the plastic cover. The bottom of the chamber is painted black so that the white fog tracks will be plainly visible when viewed from above and illuminated from the side.
#fig("26-19", image("/books/pssc-physics-2e/figures/fig26-19.png", width: 100%))[一个简单的云室。云室本体是一个圆柱形塑料盒，安放在一大块干冰上。一条浸过甲醇的深色毛毡带环绕在云室顶部内侧。一根伸入云室的针的针眼中放有微量放射源。这根针由插在塑料盖后部附近小孔中的软木塞支撑。云室底部涂成黑色，这样从上方观察、从侧面照明时，白色雾状径迹便会清晰可见。]

// FIG 26-20: 照片（扩散云室中 α 粒子径迹的俯视照片，白色雾迹），印刷页 p.476 左栏下部；原书图题全文：26-20 Tracks of alpha particles in the diffusion cloud chamber.
#fig("26-20", image("/books/pssc-physics-2e/figures/fig26-20.png", width: 100%))[扩散云室中 α 粒子的径迹。]

== 溶液的导电性

有些液体是电的导体，另一些是绝缘体。水和水的溶液的行为尤其有趣。为了从实验上研究这种行为，我们使用图 26-21 所示的装置。我们把一块金属板、一个电流计、一节电池和另一块金属板串联起来，然后把这两块金属板（称为电极）插入一杯水中。

如果水是纯净的，电流计没有电流显示。由于液体中的分子可以自由移动，没有电流就证明水分子是电中性的。

当我们在水中溶解一些食盐时，电流计显示电路中有电流。许多其他化合物，如盐酸、硫酸、硫酸铜、氯化钾等，也会出现同样的情形。我们可以这样解释这些溶液的导电性：食盐（或其他溶解的物质）分裂成带正电和带负电的碎片，我们同样称之为正离子和负离子。这种解释很像对气体导电的解释。不过，液体与气体不同，/* p.477 */不需要外界的电离剂。离子似乎是在溶解物质自发分裂的过程中形成的。

// p.477 处的插图（印刷页 p.477 页顶跨全宽）：
// FIG 26-21: 线条图（液体导电实验装置：烧杯中两块极板、电流计、电池串联，图中标 + / − 号，杯内画离子），印刷页 p.477 页顶跨全宽；原书图题全文：26-21 Apparatus for studying electrical conduction in a liquid. When salt is dissolved in the water, the meter shows a current. The charge is carried through the solution by positive and negative ions.
#fig("26-21", fig-26-21())[研究液体中电传导的装置。当盐溶解在水中时，电流计显示有电流。电荷由正、负离子携带穿过溶液。]

通过观察电极上发生的事情，我们得到了对溶液导电性解释的有力支持。如果水中溶解的是铜盐（例如硫酸铜），我们发现有电流时负极上会逐渐覆上一层铜膜。如果改用银盐溶液（例如硝酸银），我们发现负极上会覆上一层银膜。这说明，当硫酸铜或硝酸银在溶液中分裂时，_金属_原子是由_正_离子携带的。这些离子在电流中的运动伴随着可察觉的物质输运。

上述现象称为_电解_。它常用于电镀以及许多其他制造过程，如炼铜、制氢和炼铝。在 §28-3 中，我们将看到如何利用电解来测量电流。

== 金属中的电子

金属是最常见的导体。在金属中自由移动、从而使其导电的是哪一类电粒子？这些粒子是正的、负的，还是两者都有？没有任何单一实验能像对导电气体和液体那样，如此干脆地回答这个问题。不过，有一项观察给了我们很有启发性的线索；再加上其他旁证，它给出了答案。

很自然地会认为，金属中的电粒子处于类似气体分子的热运动状态（见第 9 章和第 25 章）。然而实验表明，处在真空中的带电金属块会无限期地保持其电荷。因此我们知道，这些电粒子通常不能从金属中逃逸。我们由此得出结论：当这些粒子接近金属表面时，它们会受到力的作用，这些力把它们吸引回金属内部，阻止它们逃逸。

现在假设我们加热金属。随着温度升高，粒子的速率/* p.478 */必然增大，正如气体分子的速率那样。温度足够高时，相当一部分粒子应有足够的速率逃逸。就像速度大到足以挣脱地球引力吸引的火箭一样，这些高速粒子不会落回金属，它们会跑到吸引力达不到的地方。

// p.478 处的插图（印刷页 p.478 页顶跨全宽）：
// FIG 26-22: 照片（真空管热电子发射实验装置实物：电池组、真空玻璃管、电流计，图中标注 resistance wire、evacuated glass envelope、current meter、metal cylinder、filament、battery A、battery B），印刷页 p.478 页顶跨全宽；原书图题全文：26-22 Apparatus for investigating electrical conduction in metals. The electric current from battery A heats the filament. We can raise the temperature of the filament by removing resistance wire from the circuit of battery A. The current meter connected to battery B shows when charge flows through the space between the filament and the cylinder.
#fig("26-22", image("/books/pssc-physics-2e/figures/fig26-22.png", width: 100%))[研究金属中电传导的装置。电池 A 的电流加热灯丝。把电阻丝从电池 A 的电路中移除，可以提高灯丝温度。接在电池 B 上的电流计显示，何时有电荷流过灯丝与圆筒之间的空间。]

用图 26-22 所示的装置，我们可以做实验看看加热金属时究竟发生什么。这套装置的关键部分是一个空心金属圆筒，沿其轴线绷着一根细金属丝灯丝。圆筒和灯丝密封在一个玻璃容器中，容器内被彻底抽成真空。为了加热灯丝，我们把它接到图中标为 _A_ 的电池上。我们还通过电流计把灯丝接到电池 _B_ 的负极，电池 _B_ 的正极则接到圆筒上。

灯丝处于常温时，电池 _B_ 电路中没有电流。但如果逐渐升高灯丝温度，电流计最终会显示有电流，表明电粒子穿过了灯丝与圆筒之间的空旷空间。随着灯丝温度进一步升高，从橙热到白热，这个电流增长得非常快。

我们反接电池 _B_ 的接线，重复实验。这时圆筒带_负_电，灯丝带_正_电。在这种情况下，即使灯丝白热，电流计也没有电流显示。

这些结果意味着什么？先假设热灯丝向外“煮出”负粒子。当灯丝带负电、圆筒带正电时，这些粒子被灯丝排斥、被圆筒吸引。因此它们从灯丝飞向圆筒，然后经金属线流向电池正极，再从负极经金属线回到热灯丝。这样，灯丝发射负粒子实际上架起了灯丝与圆筒之间的桥梁，于是电路中观察到稳恒电流。

另一方面，假设灯丝发射的是正粒子。当灯丝带正电、圆筒带负电时，它们就会架起这座桥，我们就会在电池 _B_ 电路中观察到电流。因此，灯丝带正电时没有电流这一事实证明，灯丝不发射正粒子。我们由此得出结论：从热金属中逸出的电粒子全部带负电。

// p.479
我们自然会认为，在这里看到的是被“煮”进真空中的、与在金属内部运动着的同一种粒子。这些粒子称为_电子_。金属发射电子的现象称为热电子发射。进一步的实验表明，所有金属中的电子都是相同的。在上述实验中，我们可以把灯丝和圆筒做成不同金属——例如钨和镍。然后让热电子电流长时间通过（但温度要控制在钨不会明显蒸发的程度）。无论电子流过多久，我们在圆筒上都找不到灯丝金属的痕迹，圆筒和灯丝的化学成分都没有变化。从钨中出来的电子，必定与镍中原有的电子完全相同。

这一结论还得到来自相互接触的金属的类似证据的支持。我们可以把一根镍线跨接在电池的两个黄铜端子上，让电流连续流通数天，也不会察觉到镍线或电池端子本身有什么变化。大量电子通过接触处从一种金属跑到另一种金属，但黄铜和镍都没有发生变化。因此，镍和黄铜的电子是无法区分的。

最后我们得出结论：电子必定是一切金属、事实上是一切原子的终极组成部分之一。今天，这一结论的正确性已毋庸置疑。在后面几章中，我们将遇到更多支持它的证据。

== 二极管、电子枪、阴极射线示波器

热电子发射有许多实际应用，其中最重要的一个是无线电电子管。我们用来演示热电子发射的器件，是一种简单的无线电管，叫做二极管（图 26-23）。（在无线电术语中，发射电子的热丝称为阴极，电子到达的电极称为板极。）在二极管中，电子从阴极流向板极，而不能反向流动。因此，它/* p.480 */可以用作阀门（或“整流器”、“检波器”），把电路中来回交替方向的电流变成间歇流动但只沿一个方向的电流。

// p.479 处的插图（印刷页 p.479 右栏）：
// FIG 26-23: 照片（商品二极管实物，中央白色金属管被内部加热），印刷页 p.479 右栏上部；原书图题全文：26-23 A photograph of a commercial diode. The white metal tube in the center is heated internally and emits electrons. When it is charged negatively and the outer cylinder is positive, the electrons move through the space between.
#fig("26-23", image("/books/pssc-physics-2e/figures/fig26-23.png", width: 100%))[一只商品二极管的照片。中央的白色金属管内部被加热并发射电子。当它带负电而外圆筒带正电时，电子在两者之间的空间中运动。]

我们还可以用二极管制作电子枪，只要在板极上钻一个孔（见图 26-24）。虽然从热灯丝射出的大多数电子都打在板极上，但径直朝孔运动的电子会穿过去，继续前进直到碰到管壁。如果电子枪对面的管壁涂有荧光物质，电子撞击的地方就会出现一个亮点。

// FIG 26-24: 线条图（电子枪：圆柱开孔并延长玻璃管，一端涂荧光物质，图中标注 hole、bright spot），印刷页 p.479 右栏下部；原书图题全文：26-24 The simple diode can be converted to an electron gun by drilling a hole in the cylinder and extending the glass envelope. One end of the tube is coated with a fluorescent substance that glows where the beam of electrons strikes it.
#fig("26-24", fig-26-24())[只要在圆筒上钻一个孔并延长玻璃泡，简单的二极管就能变成电子枪。管子的一端涂有荧光物质，电子束打到那里就会发光。]

再作一点改进，我们描述的管子就成了阴极射线示波器。我们在管内放入两块小的水平金属板，使电子束从它们之间穿过（图 26-25）。如果一块板带正电、另一块带负电，电子就被竖直推向正极板，在不同的位置打到荧光屏上。即使只在偏转板之间接一节手电筒电池，也能使光点发生可见偏转。因此，我们可以把这台示波器当作静电计使用。如果再把它同一个类似无线电中的放大器耦合起来，它就能成为比前面描述的静电计灵敏得多的仪器。

// p.480 处的插图（印刷页 p.480 左栏）：
// FIG 26-25: 线条图（电子枪加一对水平偏转板作静电计，图中标注 deflecting plates、bright spot、position of spot when no charge on deflecting plates），印刷页 p.480 左栏上部；原书图题全文：26-25 The electron gun can be made to serve as an electrometer by putting a pair of horizontal metal plates in front of the hole. If, for example, we put a positive charge on the upper plate and a negative charge on the lower, the electron beam will be deflected upward. The movement of the spot away from its center position is a measure of the charge on the plates.
#fig("26-25", fig-26-25())[只要在孔前方放一对水平金属板，电子枪就可以充当静电计。例如，若在上板加正电荷、下板加负电荷，电子束就会向上偏转。光点偏离中心位置的位移，就是极板上电荷的量度。]

阴极射线示波器除了作为静电计的灵敏度之外，还有一个更为有用的性质：响应速度快。普通静电计由于可动部分有质量，充电后要花相当长时间才能到达平衡位置。而电子的质量同最轻的机械部件相比小得惊人，因此电子束的偏转几乎是瞬时发生的。于是，阴极射线示波器能够显示极快的电荷变化，这是普通静电计做不到的。

有了阴极射线示波器，我们甚至可以详细研究快速变化的电荷如何随时间变化。为此，我们给示波器配上第二对金属板，用来使电子束水平偏转（图 26-26）。一个“扫描电路”逐渐给这对板充电，然后/* p.481 */突然放电，接着又开始充电。在逐渐充电期间，电子撞击的亮点以恒定速度水平扫过屏幕；放电时，它迅速回到起点。与此同时，第一对板产生与其电荷相应的竖直偏转。两种偏转合成的结果是，光点描绘出一条曲线，以图形方式显示竖直板上电荷随时间变化的方式（图 26-27）。

// FIG 26-26: 线条图（示波管第二对偏转板，图中标注 horizontal deflectors connected to sweep、vertical deflectors connected to source of varying charge we want to measure），印刷页 p.480 左栏下部；原书图题全文：26-26 An oscilloscope tube has a second pair of plates to give a horizontal deflection. Charging these plates swings the spot across the face of the tube.
#fig("26-26", fig-26-26())[示波管有第二对极板，用来产生水平偏转。给这些极板充电会使光点扫过管面。]

// p.481 处的插图（印刷页 p.481 左栏下部）：
// FIG 26-27: 照片（示波管屏面上径迹的照片，屏上可见水平扫描中一段快速上移的曲线），印刷页 p.481 左栏下部；原书图题全文：26-27 A photograph of a trace on the face of an oscilloscope tube. While the sweep circuit moved the beam from left to right, a battery rapidly charged two metal plates connected to the vertical deflection plates of the tube. A moment later they were allowed to discharge more slowly through a wire of high resistance.
#fig("26-27", image("/books/pssc-physics-2e/figures/fig26-27.png", width: 100%))[示波管管面上径迹的照片。扫描电路把电子束从左向右移动时，一节电池迅速给两只与管子竖直偏转板相连的极板充电。片刻之后，它们被允许通过一根高电阻导线较缓慢地放电。]

阴极射线示波器有许多应用。电视和雷达显像管是阴极射线管的特殊类型。它们所描绘的图像，是通过使电子束在管面上水平和垂直偏转，同时根据来自电视摄像机的信号改变电子束强度，使屏幕上每个小区域发亮或保持黑暗而产生的。

// p.481 章末栏目：FOR HOME, DESK, AND LAB（本章习题栏，习题 1–9 在原书 p.481）
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[家庭、书桌与实验室]]]

  + #short-problem("26-1")[如果两根带电棒相互排斥，关于每根棒上电荷的符号能说些什么？（§26-1）]

  + #short-problem("26-1")[你发现物体 _A_ 排斥物体 _B_，_A_ 吸引 _C_，而 _C_ 排斥 _D_。如果已知 _D_ 带正电，那么 _B_ 带什么电？（§26-1）]

  + 假设你用毛织物摩擦一根塑料棒，使它带电。\
    #h(1em)\(a) 你预期毛织物会带电吗？\
    #h(1em)\(b) 你怎样才能知道它是否带电？

  + #short-problem("26-2")[要使一根棒带正电，是否必须把全部负电荷都移走？（§26-2）]

  + #short-problem("26-4")[(a) 为什么你用手拿着金属棒摩擦时，不能使它带电？\
    #h(1em)\(b) 你可以怎样做才能使金属棒带电？（§26-4）]

  + 飞机加油时，在把软管金属喷嘴插入油箱之前，总是要用一根导线小心地把喷嘴与飞机的金属部分连接起来。请准备好解释为什么要这样做，并说明它是如何达到目的的。

  + (a) 在干燥的冬日，你触摸像门把手这样的金属物体时，很可能会看到火花并感到明显的电击。我们通常解释为身上积累了静电荷。你怎样才能知道自己带的电荷是正还是负？\
    #h(1em)\(b) 如果你积累了静电荷，然后触摸门的木框，常常既看不到火花也感觉不到电击——尽管触摸金属把手时会有。为什么？\
    #h(1em)\(c) 有时，你先摸木框、再摸金属把手，两次都没有火花或电击——尽管如果先摸把手本来是会有火花的。请提出一种解释。

  + #short-problem("26-4")[如果你观察到一台孤立验电器的金箔强烈地相互排斥，关于金箔和验电器旋钮上的电荷你能说些什么？（§26-4）]

  + #short-problem("26-4")[如果你把两台完全相同、带等量电荷的验电器的旋钮触碰在一起，会发生什么\
    #h(1em)\(a) 如果两者都带正电？\
    #h(1em)\(b) 如果两者都带负电？\
    #h(1em)\(c) 如果一个带负电、另一个带正电？（§26-4）]

// p.482（习题 10 起在原书 p.482）
  + #short-problem("26-5")[当你把一根带电棒靠近带负电的验电器时，金箔开始合拢。棒上带的是什么电？（§26-5）]

  + #short-problem("26-5")[如果你把一根带电棒移向带正电的验电器，金箔先合拢然后又张开。棒上带的是什么电？（§26-5）]

  + 三块相互接触的金属块放在塑料桌面上。你把两个带强正电荷的物体分别放在这排金属块的两端附近，靠近但不接触金属块。然后在强正电物体仍在附近时，用一根（不带电的）绝缘棒把金属块拨开。最后移走两个带正电的物体。\
    #h(1em)\(a) 现在每块金属块上带什么电？\
    #h(1em)\(b) 通过描述负粒子的运动，解释金属块是如何获得这些电荷的。

  + 你有两个装在绝缘支架上的同样大小的金属球、一条塑料带和一块棉布。请描述你会怎样做，使两个球带上 (a) 同号的等量电荷，(b) 异号的等量电荷。

  + (a) 描述你将采取哪些步骤，用感应方法使验电器带正电。\
    #h(1em)\(b) 用带标注的草图描述充电过程中负电粒子的运动。

  + 我们认为地球带有少量电荷。你会怎样着手检验这一点？

  + 怎样用验电器判断电池哪一端是正极？

  + #short-problem("26-8")[如果图 26-15 中的电阻丝保留在原处，而把电池断开，验电器的金箔会发生什么变化？（§26-8）]

  + #short-problem("26-9")[为什么验电器在真空室中放电会比在空气中慢？（§26-9）]

  + #short-problem("26-11")[如果你想给浸在银溶液中的勺子镀上一层银，你会把电池的哪一极接到勺子上？（§26-11）]

  + 我们已经看到，电荷会流过某些溶液，例如硫酸铜水溶液。在这种情况下，负极上会沉积出一层铜。回想 §26-11 中给出的解释，想一想这个过程如何用作测量电流的装置。准备好在课堂上讨论你的想法。

  + #short-problem("26-12")[假设把图 26-22 中整个电池 _B_ 电路换成一台带正电的验电器，其旋钮接到玻璃泡内的金属圆筒上。灯丝加热时会发生什么？（§26-12）]

  + 假设我们有大量相同的粒子。其中任意两个相距 10 cm 时，以 $3 times 10^(-10)$ 牛顿的力相互排斥。\
    #h(1em)\(a) 如果其中一个粒子与一组 _n_ 个其他粒子相距 10 cm，你预期它受到的排斥力有多大？\
    #h(1em)\(b) 假设你测得排斥力为 $6 times 10^(-6)$ 牛顿：这组中有多少个粒子？

  + 假设我们有大量正、负电粒子，它们除符号外完全相同。这意味着其中任意一对粒子，根据符号不同要么相吸要么相斥，但只要间距相同，力的大小就相同。例如，其中任意两个相距 10 cm 时的力为 $3 times 10^(-10)$ 牛顿。

    一个正粒子与一组含有 _P_ 个正粒子和 _N_ 个负粒子的粒子组相距 10 cm。\
    #h(1em)\(a) 它受到的排斥力有多大？\
    #h(1em)\(b) 你无法数出粒子个数，但测得力为 $6 times 10^(-6)$ 牛顿。这告诉你关于 _P_ 和 _N_ 的什么信息？

  + #short-problem("26-13")[在图 26-26 中，你应在离你最近的水平偏转板上加什么电荷，才能使电子束移向管面的左侧？（§26-13）]
]

=== 延伸阅读

这些推荐书目并不详尽，仅限于那些被认为特别有用、同时又容易找到的著作。

博伊斯（BOYS, C. V.），_《肥皂泡》（Soap Bubbles）_。Doubleday Anchor，1959 年：Science Study Series。这里特别有意思的是那些展示电荷对细水流影响的演示。（第 III 讲）

芬克（FINK, DONALD G.）与拉蒂恩斯（LUTYENS, DAVID M.），_《电视的物理学》（The Physics of Television）_。Doubleday Anchor，1960 年：Science Study Series。这本通俗读物讲述了亚原子物理，展示了电子在电视中的基本作用。（第 2、3 章）

霍尔顿（HOLTON, G.）与罗勒（ROLLER, D. H. D.），_《现代物理科学基础》（Foundations of Modern Physical Science）_。Addison-Wesley，1958 年。对吉尔伯特、格雷、迪费、富兰克林的贡献以及随后库仑的工作作了极具可读性的概述。（第 26 章）

韦斯科普夫（WEISSKOPF, VICTOR F.），_《知识与惊奇》（Knowledge and Wonder）_。Doubleday Anchor，1963 年：Science Study Series。
