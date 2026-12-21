// 第 33 章 — 光子与物质波（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch33.typ
// 英文原名：Photons and Matter Waves
#import "/common/series-zh.typ": *
#import "/books/pssc-physics-2e/figures/ch33-figures.typ": *

= 光子与物质波

// p.612
有了卢瑟福模型，经典物理学对原子的理解已经走到了极限。上一章末尾讨论的种种困难清楚地表明，只有关于物理学原理的根本性新思想，才能带我们继续前进。然而，卢瑟福模型暴露出的困难，既不是物理学需要根本变革的唯一迹象，也不是最早的迹象。在上个世纪末，经典光波动理论的成功也被一些困难冲淡，这些困难与卢瑟福模型在动力学定律上所遭遇的颇为相似。随着一系列新发现——包括光电效应、X 射线和放射性——的出现，新物理学开始了。尽管这门新物理学后来将使动力学发生革命性的变革，但引导这一变革的最初线索，却来自光的辐射及其与物质的相互作用。

我们现在要考察那些促使人们认真重新审视光波动理论的实验证据。稍后我们将看到，由这项研究产生的思想最终如何导致了牛顿动力学的扩展。到那时你就会看到，新物理学的这些论断是何等真正具有革命性/* p.613 */，同时也会看到，这门新物理学是怎样建立在过去物理学的重大成果之上、并成功地将它们保留下来的。

== 光的颗粒性

波动理论在描述各种形式的电磁辐射方面取得了令人信服的成功，从以千米计的无线电波，一直到在我们的显微镜下让我们得以看见最小细胞的光波。下面我们要叙述一些实验，其中有些是实际做过的，有些只是用来说明可以怎样去做；在这些实验中，光的波动图像受到了一种全新的检验。

这种检验就是要看看光对物质的原子结构会产生什么作用。在 §27-5 中出于完全不同的目的讨论过的密立根（Millikan）实验里，X 射线——即高频光——把单个电子从微小的物质微粒中逐出。人们多次尝试过一个与之相关的实验：一种密立根式实验，让弧光灯发出的 X 射线或紫外光照射到大量漂浮在一对带电平行板之间的物质微粒上（图 33-1）。我们要问，光的波动图像对这些微粒中电子的逐出作出了怎样的预言，然后把预言与实际发生的情况加以比较。

当光——也就是电磁辐射——照射到一个物质微粒上时，光波中的电场会推动原子中的电子。如果一个电子被从原子中逐出，那么这种逐出必定是电场作用的结果，是电场迫使它脱离在原子中的正常运动。（你不妨想一想，为什么_磁场_对电子的逐出并不重要。）

诚然，电场随时间迅速变化，但在给定的某一瞬间，沿电磁波的波前各处，它的强度都是相同的。因此，当这样的波遇到一个原子时，它就开始摇动电子。由于波动在很大的空间范围内看起来都一样，它几乎在完全相同的时刻、以同样的方式摇动极板之间整个区域内微粒中的电子。如果光很弱，光波就要花相当长的时间才能把电子摇松。于是，由于相同的原子中有许多电子受到光波电场同样方式的推动，就应当有大批电子几乎在同一时刻被逐出。因此，对于相当弱的光，我们预期会看到这样一段时间：其间什么也没有发生。然后，在整个光束波前上的同一时刻，一个个微粒应当开始失去电子。光越强，这种失去电子就来得越早；光越弱，就来得越晚。

实际结果却迥然不同，令人惊讶。

// FIG 33-1: 线条图（arc lamp 弧灯照射两块带电平行板之间的金属微粒，微粒带 + 向上箭头漂移，下方电池盒标 +、−），印刷页 p.612 右栏下部；原书图题全文：33-1 The light from the arc lamp illuminates a large number of droplets or specks of metal. These specks have been allowed to charge, and are floating between charged parallel plates; they are nothing but a large crowd of "Millikan oil drops." As the light strikes the specks, they may lose electrons. Each time an electron is lost, the speck will begin to drift upward toward the negative plate, for it is now positively charged by more than enough to balance its weight. Here and there, at random over the whole lighted region, a speck will suddenly start upward.
// 图来源：CeTZ 重绘
#fig("33-1", fig-33-1())[弧光灯发出的光照亮了大量金属液滴或微粒。这些微粒事先已带电，正漂浮在一对带电平行板之间；它们不过是一大群"密立根油滴"（"Millikan oil drops"）而已。当光照射到这些微粒上时，它们可能失去电子。每当失去一个电子，微粒就开始向上朝负极板漂移，因为它此时所带的正电荷已足以超过平衡其重力之所需。在整个照亮区域内，这里那里，随机地会有某个微粒突然开始向上运动。]

// FIG 33-2: 坐标图（(a) weak light 与 (b) strong light 两幅阶梯直方图；纵轴 Number of trials in which a first jump occurred within each time interval，横轴 Time interval during which first spark jumped），印刷页 p.613 下部跨栏；原书图题全文：33-2 In the apparatus of Fig. 33-1, we turn the light on suddenly and watch for the first speck to start upward. This time is then recorded. The graphs show the results of many such time-lag measurements. In (a) the experiment was done with weak light; in (b) with much stronger light. Everything else remained unchanged. The total number of trials in each group of experiments was the same. On the average, the strong light ejects electrons more quickly than the weak light, but even in weak light some electrons are ejected with no appreciable lag. Experiments of more advanced sort have pushed this minimum lag time below 10^-8 second.
// 图来源：CeTZ 重绘
#fig("33-2", fig-33-2())[在图 33-1 的装置中，我们突然把灯打开，观察第一个开始向上运动的微粒，并记下这段时间。图中曲线给出了许多次这种时间延迟测量的结果。(a) 中用弱光做实验，(b) 中用强得多的光做实验，其他一切条件保持不变。每组实验的总次数相同。平均而言，强光逐出电子比弱光更快，但即使在弱光下，有些电子也会在几乎没有可察觉延迟的情况下被逐出。更精密的实验已把这一最短延迟时间压低到 $10^(-8)$ 秒以下。]

// p.614
人们发现，并不是经过一段确定的等待之后所有微粒才开始失去电子，而可能有一两个微粒立刻就跳起来。这些跳动表明，这些微粒已经失去了电子，现在正像密立根小球那样在两极板间电场的作用下运动。最先跳动的微粒可能出现在光束中的任何地方。随后其他微粒也会跳动——这里一个，那里一个，并没有什么特别的规律。过一会儿，大多数微粒都会失去电子，但其方式完全随机。有的可能失去了好几个电子，有的却一个也没有失去。

把光调弱，等待时间有时并不变长；把光调强，等待时间有时也并不缩短。我们可以让微粒尽可能彼此相似，用我们最精制的完全相同的球体，然而各个微粒的表现仍各不相同（图 33-2）。似乎只有平均行为才符合我们的预期。平均而言，微粒在均匀光束的这一部分和另一部分失去电子的机会是一样的。平均而言，强光每秒逐出的电子比弱光多；但这只是对许多微粒、许多次试验的平均值而言。在任何一次具体情形中，第一个微粒要多久才有反应，似乎完全是碰运气的事。偶尔，即使最弱的光也会立即使一个电子逸出；偶尔，即使最强的光束，你也要等相当长时间才能看到第一个电子被逐出。这一结果的整个性质似乎都否定了我们那个看似有充分依据的图像：平滑振荡的波前处处均匀、同相推进，通过变化电场的累积作用使每个微粒中的电子发生位移。

我们这幅电磁波图像所作的预言与事实不符，但我们知道还有一个早已被抛弃的简单模型，现在可以把它重新请出来。假设不用平滑的平面波前，而把光束看成一群高速运动的小粒子，就像一阵齐射的子弹或气流喷出的沙粒（图 33-3）。在这样的光束中，某个微粒要恰好被一个光粒子正中，完全靠碰运气。命中会这里一个、那里一个，分布在整个光束中。第一个微粒被击中的时刻也同样是偶然的。即使/* p.615 */光束很弱——每秒只有几个粒子穿过某一给定面积——也可能在光束刚打开的瞬间就有一个光粒子击中某个微粒。另一方面，在强光束中，密集的粒子之雨也可能在一段明显长的时间里没有一次直接命中。只有平均而言，在强光束中第一次命中来得较早，随后其他命中接踵而至。这幅图像对光怎样真正地把电子从微小的物质微粒中逐出，给出了精确而

// FIG 33-3: 照片（两幅半色调照片 (a) 与 (b)：随机散布的小椭圆靶与弹着点分布，(a) 稀疏 (b) 密集），印刷页 p.614 右栏中部；原书图题全文：33-3 The close analogy between bullets fired in a random volley at a set of targets, and a light beam ejecting electrons. If the volley comes from only a few guns (a), the "beam" of bullets is weak. Most of the time, you would wait a long time to see a direct hit. But occasionally a lucky hit would immediately follow the start of firing. With many rifles firing (b), the "beam" is intense. Hits become frequent, and on the average you wait less time for the first one. But the first hit might come no sooner, or even later, than an early first hit in a weak beam. Just which target would be hit next, of course, is a matter of chance.
// 图来源：扫描裁剪 p.614
#fig("33-3", stack(dir: ttb, image("/books/pssc-physics-2e/figures/fig33-3a.png", width: 100%), image("/books/pssc-physics-2e/figures/fig33-3b.png", width: 100%)))[向一组靶子随机齐射的子弹与光束逐出电子之间的贴切类比。如果齐射只来自几支枪 (a)，子弹的"光束"就很弱。大多数时候，你要等很久才能看到一次直接命中。但偶尔，一次幸运的命中会紧接在射击开始之后到来。当许多步枪一齐射击时 (b)，"光束"就很强。命中变得频繁，平均而言你等待第一次命中的时间更短。但第一次命中未必更早到来，甚至可能比弱光束中较早的第一次命中还要晚。当然，下一个会击中哪个靶子，完全是碰运气。]

令人信服的描述。

按照这幅图像，光是一粒一粒地到来的。它以小包的形式到来，我们把这些小包称为_光子_。光子就是光的子弹或粒子；当它们击中一个物质微粒时，可能逐出一个电子。

我们这个直接探测光束逐出电子的实验，并不是显示光束颗粒性的唯一途径。照相底片上涂有一层极小的晶体，其中每一颗都能在光的撞击下变成一种能被显影液染黑的形式。影像并不是平滑地形成的，而是由变黑的颗粒随机堆积而成的。这个过程太复杂，单靠它我们无法解释光的本性——例如胶片颗粒的原子组成各不相同——但它为电子逐出实验提供了佐证。利用其他基于电子逐出的装置——光电管、电视摄像机的摄像管——人们可以看到影像由光一点一点地形成。在极弱的光下，接连的"命中"非常缓慢，眼睛可以轻易地跟踪它们。无论是什么影像，它都是由随机命中逐渐累积而慢慢画成的：光照强的地方命中多，光照弱的地方命中少。只有当极多的光粒子打到每一个小区域之后——在强光束中很快，在弱光束中则要经过足够长的时间——累积才变得足够致密，以至于颗粒结构的所有痕迹都消失了。

== 偶然性的秩序

你很容易相信：一个个偶然发生、但各自概率并不相同的事件累积起来，最终会形成规则而平滑的图样。没有什么能代替亲自做一个实验，在实验中你会看到意义从一系列看似完全无意义、零星杂乱的事件中浮现出来。要模拟形成一张精美照片的无数光粒子并不现实，但我们可以改而考察由较少粒子形成的粗略图样。

假设一束光照射到某个接收板上，形成了图 33-4(a) 所示的条形图样。最终落到照相底片上变暗区域的"光粒"必定比落到较亮区域的更多。我们可以用图 33-4(b) 的曲线来表示这一图样，曲线的高度正比于图 33-4(a) 中同一区域被命中的总次数。现在我们准备一组卡片，分别标上 _L_、_C_、_R_，对应图样的左、中、右三条。卡片的数量与预期命中总数成比例；比如 3 张标 _L_、1/* p.616 */

// FIG 33-4: 线条图与照片组合（方框内三部分：(a) with photons 明暗条形花样照片；(b) 同花样曲线图，顶部虚线标 L、C、R；(c) with cards 三幅直方图 after 10 draws 标 0、2、8，after 100 draws 标 43、6、51，after 1000 draws 标 275、107、618），印刷页 p.615 右栏下部；原书图题全文：33-4 The growth of pattern out of chance. In (a) we see a bar pattern of light and dark, representing some sort of interference fringes. In (b) the same pattern has been graphed, showing how the light intensity varies with position. In (c) we see plots of an analogous experiment in which a similar pattern is built up by random chance draws from a collection of cards whose probability of draw has been correctly adjusted. The patterns made with more and more individual draws come closer and closer to the expected pattern, beginning with an apparently disorderly arrangement showing no resemblance to the final result. The ordinary light source presents us images which are painted out by some 10^12 or even many more photons per second.
// 图来源：CeTZ 重绘
#fig("33-4", fig-33-4())[从偶然中生长出图样。在 (a) 中我们看到明暗相间的条形图样，它表示某种干涉条纹。在 (b) 中，同一图样被画成曲线，显示光强如何随位置变化。在 (c) 中我们看到一项类似实验的结果：从一组抽取概率已被正确调好的卡片中随机抽签，逐步建立起相似的图样。随着单独抽取次数的增加，所得图样越来越接近预期的图样，它始于一个看似杂乱、与最终结果毫无相似之处的排列。普通光源每秒向我们呈现由约 $10^(12)$ 个、甚至更多光子画出的影像。]

// p.616
张标 _C_，6 张标 _R_。这相当好地表示了我们所区分的三个位置各自的预期命中概率。现在从充分洗混的卡片中盲目抽出一张。看清上面的字母，然后放回去，重新洗牌，再抽一次。如此反复进行。每次抽签后记下卡片上的字母，并在按图 33-4(b) 样式画出的图上，把相应竖条的高度增加一格，以此记录每次的结果。起初，除了极偶尔的奇妙巧合之外，看不出图样的清晰迹象。之后图样开始显现；如果你有耐心抽上几千次，这样随机建立起来的图样几乎必定会和你刻意画出的任何曲线一样规则。图 33-4(c) 画出了这样一次实验的结果；你自己动手做一遍，会更清楚地了解这类图样是如何产生的。当然，光的颗粒并不是卡片；我们实际上并不是在用光做实验，而是在研究偶然性与概率的规律。但许多实验已经证明，光形成影像的过程在定量细节上完全遵循洗乱卡片随机抽取所服从的规律。

借助这个模型，我们既得到了最终的规则图样，也得到了实际上可以观察到的、图样建立过程中那种不规则的起伏。

正因为如此，电视摄像机或照相机所拍摄的精细影像，只有在光足够强时才能形成。所需光量不可再低的极小值/* p.617 */，是由光的颗粒性决定的。无论光的接收器多么灵敏，如果没有足够多的光包来准确地构成影像，影像就无法形成。令人惊奇的是，已经证明光的固有颗粒性对眼睛产生的效应，恰好出现在人眼所能看见的最暗的光强附近。在具有相同口径透镜、相同响应时间和相同波段的情况下，我们的眼睛几乎已经进化到了任何光接收器可能达到的极限。它们已非常接近这一自然极限。

== 颗粒性与干涉

在弱光中，我们能发现颗粒的单个效应。一小包一小包的光随机地到来，这里一包那里一包；光强的地方来得多，光弱的地方来得少。这幅光的颗粒图像与我们平常的波动观念大不相同。它似乎与干涉和衍射毫无关系。会不会是这样：干涉实验中如此清楚地表现出来的波动性质只适用于强光——在强光中，许多单个"光粒"以某种方式相互作用，从而产生出波动的结果？还是说，弱光逐步建立起来的图样也会显示干涉？五十年前，剑桥大学一位年轻学生杰弗里·泰勒（Geoffrey Taylor）直接检验了这个问题；他后来因一生在物理学上的成功工作而成为杰弗里爵士。

// FIG 33-5: 线条装置图（长条形箱体透视图，从左到右标注 small lamp、smoked glass、slit、needle、photographic plate），印刷页 p.616 下部跨栏；原书图题全文：33-5 G. I. Taylor's experiment, proving that the interference pattern was correctly given even if only one photon was present in the apparatus at a time. He found good, sharp fringes in the shadow of a needle cast by light from a slit, even when that light came from a dim gas flame through such absorbers that an exposure of three months was needed.
// 图来源：CeTZ 重绘
#fig("33-5", fig-33-5())[G. I. 泰勒的实验证明，即使装置中每次只有一个光子，干涉图样也能正确地给出。他发现，在狭缝所投下的一根针的影子中，条纹清晰锐利，即使这些光来自一个暗淡的煤气火焰，并经过了这样的吸收片，以致需要曝光三个月之久。]

// p.617
泰勒在一个不透光的箱子里放了一盏小灯，把一根针的影子投到照相底片上（图 33-5）。他选择好各部分的尺寸，使针影周围的衍射条纹清晰可见。然后他降低光的强度。为了得到曝光充分的底片，所需的曝光时间越来越长。最后，他做了一次长达数月的曝光（据说这段时间他去航海了）。即使在这张底片上，衍射条纹也完全清晰，而他能够证明，对于如此微弱的光，他的箱子里每次只有一个光子——一个光包。因此，即使对单个光粒子，干涉也会发生。它对每一个光子都成立。#footnote[泰勒之所以知道他的箱子里每次只有一个（而且常常一个也没有）光子，是因为根据一个光子的能量和光强，他可以算出任意给定长度的光束中有多少个光子。他发现光子的平均间距必定大于箱子的长度。所以通常箱子里连一个光子都没有。学完下一节后，你就能自己做这种计算。]

指向这一结论的并不只有泰勒的实验。这样的实验有很多。如今，与放大器相连的光电管可以让光子的到来变得可以听见。听到那些咔嗒声很有意思，它们标志着双缝衍射图样正由一个个光子逐步画出来。当你一边看一边听时，图样正由接踵而至的光子一个一个地形成。所有干涉实验都是这样进行的：光子一次来一个。因此，直接的实验证据迫使我们相信，波动行为适用于单个光子。

单个光子的波动行为是什么意思呢？对于这个绝不简单的问题，我们以后还要多讲一些。眼下我们只需说：电磁波必定以某种方式决定了光子出现的概率。波中场强的地方，我们很可能会发现光子；场弱的地方，光子出现的概率小；场为零的地方，根本不会出现光子。当它与照相乳胶或光电管相互作用时，任何一个光子都不会铺展到整个干涉图样上。光子总是打在一个确定的位置上。但对每个光子而言，它到达干涉图样最强处的概率最高。到达强度只有其一半的区域的概率也只有一半，依此类推。每个光子的到达概率图样恰好就是干涉条纹（明暗相间的干涉条带）的强度图样。所以，当许多光子到来之后，干涉图像就由它们的累积效应画了出来。

== 光电效应

光子打在哪里、何时到来，都是概率问题。另一方面，光子的行为_每一次_——而不只是在平均意义上——都像一个具有确定能量和动量的粒子。

这一点可以通过观察光子逐出电子的过程直接看出来，这里被逐出电子的不是物质微粒，而是单个原子。在图 33-6 中，一束从左边射来的光子打到云室中的气体上。当这束光/* p.618 */

// FIG 33-6: 照片（云室照片，黑底白色径迹，光子自左进入被氩原子吸收打出光电子短径迹），印刷页 p.617 顶部跨栏；原书图题全文：33-6 The cloud chamber shows the absorption of photons, one by one, and the weakening of the beam as photons are removed. The photons enter from the left, and are absorbed by the argon atoms of the gas. They eject photoelectrons, whose tracks acquire little fog droplets, which show white in the photograph. Notice the similarity of all the short photoelectron tracks. The "light" is actually an X-ray beam of wavelength about 0.2 angstrom. (W. Gentner, H. Maier-Leibnitz and W. Bothe, "Atlas Typischer Nebelkammerbilder," Springer Verlag, Berlin, 1940.)
// 图来源：扫描裁剪 p.617
#fig("33-6", image("/books/pssc-physics-2e/figures/fig33-6.png", width: 100%))[云室显示出光子一个接一个地被吸收，以及随着光子被移去光束逐渐变弱。光子从左边进入，被气体中的氩原子吸收。它们逐出光电子，光电子的径迹上凝结出小雾滴，在照片中呈白色。注意所有短光电子径迹彼此相似。这里的"光"实际上是一束波长约 0.2 埃的 X 射线。（W. Gentner、H. Maier-Leibnitz 与 W. Bothe，《典型云室图像图集》，Springer Verlag，柏林，1940 年。）]

// p.618
向前穿透时，这里那里会有光子从气体原子中逐出一个电子。小水滴簇就形成在电子逸出的地方。过一会儿，光子束明显变弱；事实上，每产生一个电子，就从光束中移去了一个光子。这一点可以通过观察光子深入气体、直至原来的光束几乎全部被吸收来验证。光束的能量已经转移到了气体中。事实上，其中大部分能量表现为被逐出电子的动能。

无论电子从哪里出发，它留下的径迹长度都大致相等。因此每个发射出的电子必定具有几乎相同的能量。从这个角度看，所有事件都是一样的。尤其，引起每一次事件的光子也都是一样的。较弱的光束意味着光子较少，而不是光子的能量不同。当我们更仔细地考察能量收支时，发现在每一次单独的事件中能量都是守恒的，从而再次验证了较弱的光束只意味着光子较少。

用可见光的光子无法做这样的云室研究。图 33-6 所示的实验使用的是 X 射线，形成的电磁辐射束波长只有零点几埃。在这样的波长下，单个过程就变得明显可见。用波长更短的 X 射线时，光电子被更猛烈地敲出，各个事件彼此相同的性质就更容易看出来。

使用紫外光束可以对光逐出电子的过程作更细致（虽不那么直接）的研究。这个过程称为光电效应。它可以发生在金属表面、液体中，或气体的单个原子中。

为研究光电效应，我们可以使用一个简单的装置（虽然做起来并不容易）。它是一个抽成高真空的玻璃泡，里面装有两块很小且非常洁净的铜板（图 33-7），并有两根引线用于与极板作电气连接。我们在两极板之间加上几伏的电势差，并让光照射其中一块极板的内表面。如果我们照射正极板，真空中不会有可测量的电流流过/* p.619 */。但如果我们改为照射负极板，就会有电流流过。显然，电子正在穿过真空流动。如果把光切断，电流就停止。如果再把光束打开，电流立即重新开始——直接测量表明，光电子发射的延迟肯定短于 $10^(-8)$ 秒。电流不大，但很容易测量；面积几平方厘米的铜板在直射阳光下会产生微安级的光电流。在很宽的范围内，电流随光强成比例地增减。类似的电子管在实际中应用广泛，从自动开门到读取电影胶片上的声音都有。

我们这个简单的光电管证实了我们已知的事实：光照射时，电子会从物质表面释放出来。光越强，逐出的电子越多。逐出的电子数与光子数成正比。这一切都说得通，但当我们改变所用光的波长时，就会遇到意想不到的事。这个铜光电管即使用最强的红光或绿光照射，也不会产生电-

// FIG 33-7: 线条装置图（玻璃泡内两块铜极板，UV light 照射负极板，外接 micro-ammeter 圆形表与可调电阻滑动触点，标 + 与 −），印刷页 p.618 右栏上部；原书图题全文：33-7 The photoelectric cell. Two copper electrodes are mounted in a well-evacuated glass bulb, and leads are brought out as shown. The circuit allows for adjustment of the potential difference between the plates; the moving contact is connected to the unilluminated plate, and can be arranged to make it either positive or negative in potential compared to the illuminated plate.
// 图来源：CeTZ 重绘
#fig("33-7", fig-33-7())[光电管。两块铜电极装在一个抽得很干净的玻璃泡内，引线按图所示引出。电路可以调节两极板间的电势差；滑动触点与未被照射的极板相连，可以把它调成相对被照射极板为正或为负。]

// p.619
流；只有紫外光或波长更短的光才起作用。

也许这种效应只在铜中发生。我们换一种物质试试。我们接着用极板表面涂钾的管子做实验。这时可见的蓝光会产生光电流，红光则不会。所谓的"阈值"出现在绿光处。（在铜中，阈值位于可见光与紫外光之间。）波长略长于阈值的光，即使大量涌到表面上也不会产生光电流；而波长短于阈值的光，即使光束极弱，也会有电流流过。

所有物质都有光电阈。阈值波长取决于物质的性质。但有一个共同点：对长波，光电效应不发生；对短波——即频率足够高的光——则会发生。任何单纯波动的图像都不足以解释这些结果，但它们与光子的概念十分吻合。每个电子都是由某一个特定的光子逐出的。光束的强弱决定光子的数目。因此电流与光强成正比。但每一次光子碰撞的性质，即它逐出电子的能力，完全不取决于还有多少其他光子存在。它是每一个光子自身的属性，必定以某种方式取决于光的波长。短波长的光似乎比长波长的光更有效。任何表面在受到足够蓝的光的光子轰击时都会放出电子；少数表面连红光的光子也能使电子逸出——当然，波长更短的光的光子更不在话下。有些巧妙的复合表面，例如在银表面中掺入氧的碱金属铯，其阈值落在红外区；但像铂这样的金属对任何透过玻璃的光都没有反应；只有使用远紫外光才能在它们身上产生光电流。

== 爱因斯坦对光电效应的解释

我们已对光电效应的机制有了一些了解。我们知道它涉及光电表面的某些细节。我们还知道，它总是需要高频而非低频的光。这提示我们，光子在某种程度上因频率而异。红光的光子不同于蓝光的光子，这是很合理的。光子必定以某种方式携带着这样的信息：当光波发生干涉时，它表现为波长。要弄清频率是以什么方式包含在光子中的，我们必须做一件新的事情。我们必须查明光电子被逐出时的猛烈程度。

在图 33-7 的装置中，我们可以调节所加电势的大小。对于任何选定的表面和给定的光照，只要让接收极板相对发射极板稍正一些，就能得到最大电流。再增大电压电流也不再增加；显然我们已把逐出的光电子全部收集起来了（图 33-8）。现在我们可以把电压调低并反转电势，使发射极板变为正极。这时电子刚要离开极板就被吸回去；但光电流并未消失。显然，光逐出光电子的过程使一部分电子获得了足够的能量，可以克服两极板间的阻滞/* p.620 */电势差。最后，随着阻滞电势增大，在某一特定的阻滞电势差下，电流停止了。即使光更强（只要波长不变），也不会使光电流恢复。没有一个光电子具有足够的能量，能够逆着这个阻滞电势差穿过两极板之间。我们把它称为截止电势。（见图 33-8。）

// FIG 33-8: 坐标图（纵轴 Current I，横轴 Voltage of receiving plate measured from emitting plate，刻度 −3、−V_c、−2、−1、0；电流在负电压区为 0，经 S 形上升后趋平），印刷页 p.619 左栏下部；原书图题全文：33-8 Current of photoelectrons vs. potential difference between the plates for a given kind of light. Note that the current does not stop until the receiving plate is a volt or so negative. This value is the cutoff potential V_c.
// 图来源：CeTZ 重绘
#fig("33-8", fig-33-8())[对给定种类的光，光电子电流与两极板间电势差的关系。注意，直到接收极板电势为负约一伏时电流才停止。这个值就是截止电势 $V_c$。]

截止电势 $V_c$ 是研究每一次电子逐出事件中所传递能量的一种手段。截止电势差乘以每个电子的一个元电荷，告诉我们必须从最快的电子那里夺走多少能量，才能使它们无法从一极板一直走到另一极板。因此它告诉我们这些光电子发射时所具有的最大动能 $E_"el"$：

$ E_"el" = (1 "elementary charge") times V_c. $

以截止电势为工具，我们可以在一系列用不同颜色光束做的实验中测量被逐出光电子的最大动能。当我们在某一波长下达到截止电势差时，发现只要改用更短波长的光，总能使光电流重新出现。这一观察告诉我们，所用光的波长越短，光子能给被逐出电子的能量就越多。通过测量越来越短波长下的截止电势，我们可以准确测出究竟多了多少。

如果把一系列用不同颜色光束所做的实验结果画成图，就会显现出一个简单而基本的关系。它显示在图 33-9 中：图中把光电子的最大动能对光的频率 $nu$（而不是波长）作图。#footnote[在现代物理学中，频率几乎总是用希腊字母 $nu$（读作 nu）而不是字母 $f$ 来表示。本书余下部分将遵循这一惯例。当你阅读其他现代物理书籍时，这些符号对你就不陌生了。例如，光速、频率与波长之间的关系写作：$c = nu lambda$，其含义与你在第二部分中用过的 $c = f lambda$ 完全相同。]对任何特定物质，最大动能对频率的曲线都是一条直线，其斜率我们称为 $h$。而这个斜率 $h$ 对所有材料都相同。只有截距 $B$ 随材料不同而变化。因此，所有物质的图线都可以用下式描述：

$ E_"el" = (1 "elem. charge") times V_c = -B + h nu, $

其中 $h$ 始终相同，$B$ 在任何特定实验中为常量，$nu$ 是随光谱颜色变化的光的频率。

这里我们清楚地看到，实验信息把光的作用与光电表面的作用区分开来了。表面只由 $-B$ 这一项代表，它是图 33-9 左侧标出的光电曲线的截距。这一项与光无关，因为我们可以任意改变频率 $nu$ 而不影响它。因此它只包含关于表面性质的信息。另一方面，光由 $h nu$ 这一项描述，对于相同频率的光，它总是相同的。（由于斜率 $h$ 对所有物质都相同，这一项与光电表面的性质无关。）这一项告诉我们，光子是以什么方式携带关于光的频率的信息的。每个光子能够给予发射出的光电子的能量与频率成正比；也就是说，$E_"el"$ 随 $nu$ 增大。

在光子图像中，我们可以完全解释最后一个方程。每个光子携带（或许光子本身_就是_）能量 $h nu$。当光子撞击表面时，它消失了，能量 $h nu$ 被传递出去。其中一部分能量用于把光电子带出表面。这就成为阈值 $B$。能量低于该值的光子不能逐出电子。但如果光子的能量高于阈值，多余的部分就表现为发射电子的动能。并非所有电子都直接从金属表面出来；有些深入到金属内部，根本出不来。另一些沿间接路径出来，在出来的途中因原子碰撞而损失了部分能量。少数电子几乎直接射出，带着光子给予的全部剩余动能；当阻滞电势差略小于截止值时，仍然流动的就是这些电子。

// p.621
// FIG 33-9: 坐标图（纵轴 Maximum kinetic energy E_el in 10^(-19) joule，刻度 4、3、2、1、0、−1、−2；横轴 Frequency ν in 10^14 cycles/sec，刻度 1–9；实线正斜率直线上扬并带三个圆点数据标记，虚线向左下延伸至横轴下方 −2 处的截距，纵轴 0 与 −2 之间标 B 竖线段），印刷页 p.621 顶部跨栏；原书图题全文：33-9 The results of experiments with the apparatus of Fig. 33-7, augmented by the use of various light sources and filters of different color. The maximum kinetic energy E_el is plotted against the frequency ν of the light used.
// 图来源：CeTZ 重绘
#fig("33-9", fig-33-9())[用图 33-7 的装置，再加上各种不同颜色的光源和滤光片所做实验的结果。图中把最大动能 $E_"el"$ 对所用光的频率 $nu$ 作图。]

光电效应的光子解释最早由爱因斯坦（Einstein）于 1905 年提出；我们得到的这个表示光电过程中能量守恒的方程，称为爱因斯坦光电方程。但我们用来确立这一关系的实验证据，在爱因斯坦当时是不具备的。他依据少得多的证据构想出了整套图像，并预言了我们所用的这些实验结果。在这项工作中，爱因斯坦建立在普朗克（Planck）取得的一项成果之上。1900 年，普朗克解释了恒温绝热空腔内的光频谱。#footnote[壁上开有小孔的绝热空腔通常称为"黑体"，因为它通过小孔几乎完全吸收辐射。早先关于黑体中辐射能量频率分布的理论，与实验事实严重不符。]他的解释意味着，光的发射和吸收都是以大小为 $h nu$ 的能量包进行的。爱因斯坦随后指出了若干证据，说明这些能量包是真实存在的。他把它们变成了光的粒子，即光子；同时用它们奠定了光化学理论的基础，并预言了后来光电实验的结果。

== 光子的力学；光子动量

光电效应已经用光子图像解释清楚了。在频率为 $nu$ 的任意光束中，每个光子携带的能量为

$ E = h nu. $

这就是著名的爱因斯坦—普朗克关系。光束的强弱取决于单位时间内光子数目的多少；但对于确定的频率或波长，每个光子的能量——即量子能量——总是相同的。

爱因斯坦—普朗克关系是理解光子的关键。比例常数 $h$ 称为普朗克常量，以这位伟大的德国物理学家命名；他在/* p.622 */ 1900 年首次提出这一关系，几年之后爱因斯坦才指出它将澄清光电效应。这个常量可以直接由上述实验测出：因为如上一节所见，$h$ 是所有光电曲线的斜率。其结果为

$ h = 6.62 times 10^(-34) "joule-sec". $

由 $h$ 的数值，我们可以很快求出普通光子的能量。可见光的波长约为 5000 A，即 $5 times 10^(-7)$ m。（记住，A 表示埃。每个 A 为 $10^(-10)$ m，所以这就是 $5 times 10^(-7)$ m。）它的频率为

$ nu = c / lambda = (3 times 10^8 "m/sec") / (5 times 10^(-7) "m") approx 6 times 10^14 "cycles/sec". $

因此，一个普通可见光光子携带的能量 $E = h nu$ 为

$ (6.62 times 10^(-34) "joule-sec")(6 times 10^14 "cycles/sec") = 4 times 10^(-19) "joule". $

当我们用普通单位写出这个数值时，其中巨大的十的负幂次立刻表明：与日常力学系统的能量相比，单个光子的能量是何等微小。这清楚地说明有必要采用适合电子能量的单位，即第 28 章中的电子伏特。由于每电子伏特合 $1.6 times 10^(-19)$ 焦耳，我们这个可见光光子的能量约为 2.5 电子伏特。（波长与光子能量之间的关系在栏目框中作了推导。）可见光光子的整个能量范围，从红光的大约两电子伏特一直到蓝光略高于三电子伏特。

这种每个光子几个电子伏特的能量，恰好落在能够引起重要化学变化的最低能量范围内；大概——正如我们将在下一章看到的——是因为这些能量已足以扰乱原子内的电子，甚至把它们逐出。因此，照相化学材料、光电表面以及眼睛的视网膜本身只对这样的能量敏感，对更低的能量则不敏感。这些装置的"可见"范围彼此有别，这很有意思，但实际上差别相当小。已知的任何光敏表面都不会对波长比人眼响应极限还长十倍的红外光作出反应。

// BOX：原书 p.622 右栏上部带框栏目，标题为小型大写字母；数字版用 #sidebar 呈现，置于正文首次引用处（"worked out in the box"）所在段落之后。
#sidebar[
  #align(center)[#smallcaps[光子能量与光的波长之间的关系]]

  光子能量与相应光的波长之间的关系可推导如下：

  $ lambda = c / nu = (h c)/(h nu) = (h c)/E_"photon" $

  $ h c = (6.62 times 10^(-34) "joule-sec")(3.0 times 10^8 "m/sec") = 1.99 times 10^(-25) "joule-meter". $

  另外，每米有 $10^10$ 埃，每焦耳有 $6.25 times 10^18$ ev。因此，

  $ h c = (1.99 times 10^(-25) "joule-m")(10^10 "A/m") times (6.25 times 10^18 "ev/joule") = 1.24 times 10^4 "ev-angstroms" $

  这意味着以埃为单位的波长为

  $ lambda = (1.24 times 10^4 "ev-angstroms") / E, $

  其中 $E$ 是以电子伏特为单位的光子能量。精确地说，波长为 $lambda$（以埃为单位）的单个光子所具有的能量（以电子伏特为单位）由下式给出：

  $ lambda E = 12,397 "electron volt-angstroms". $
]

由单个光子的能量值，对于已知总能量率的任何辐射光束，我们都能求出其中流过的光子数目。于是，把打到光电表面上的光子总数与被逐出的光电子数加以比较，是很有意思的。即使对非常好的表面，也只有百分之几的光子能逐出电子。其余的光子把电子送到表面更深处，或以其他方式白白消耗掉。当然，能量低于阈值的光子根本不能逐出电子。

当光子与原子碰撞时，从光转移给物质的并不只有能量。密集撞击表面的光子之雨也传递动量。从光子/* p.623 */的观点看，我们必须像气体动理论中理解气体压强那样来理解光压。看似平滑连续的压力，是无数次微小碰撞的结果，每次碰撞都把动量传给表面。于是，通过测量单一"频率"光子产生的光压，并把相应的动量平均分给各个光子，我们发现每个光子沿其运动方向携带动量 $h nu \/ c$。

尽管麦克斯韦的电磁理论中并没有光子，但它与光子动量是一致的。按照电磁理论，沿某一方向传播的任何辐射能 $E$ 都应沿同一方向携带动量 $E \/ c$。能量为 $h nu$、动量为 $h nu \/ c$ 的光子"遵守"这一关系。因此，大量光子可以产生与假想连续光波相同的效应。

当单个光子与电子碰撞时，我们可以直接验证光子的动量。做这个实验需要观察电子的运动，而这可以在云室中做到。电子由气体原子或放在云室中的薄物质片提供。它们并非以自由形式出现，必须由光子把它们从原子中敲出来。因此光子的能量必须远高于电子与原子其余部分结合的能量。

即使光子能量足以把电子从原子中移出，我们也未必能得到想研究的那种碰撞。除非使用 X 射线光子——即能量非常高的光子——否则我们看到的是普通光电效应：光子的能量由电子剩余的动能和把电子从原子中挣脱出来所需的能量 $B$ 分担，正是 $B$ 决定了光电阈。在光电效应中，动量也有一部分传给了原子，动量守恒并不只是在电子与光子之间成立。但如果我们使用能量高得多的光子，比如高压 X 射线光子或核 γ 射线光子，原子结合能相比之下就变得很小。这时电子被敲出时几乎带走了光子损失的全部能量和全部动量。这一新过程称为康普顿效应，以美国物理学家 A. H. 康普顿（A. H. Compton）命名。

在康普顿碰撞中，光子并没有被吸收。碰撞后它沿某个新方向散射出去，能量和动量都已减小。电子从碰撞中反冲，也带走一部分能量和动量。在每一次这样的碰撞中，原光子带来的能量都由反冲电子的能量和散射光子的能量分担。动量也守恒。原光子的动量变成反冲电子与散射光子的总动量。图 33-10 给出了两张反冲电子的照片，这些电子在被光子击中时获得了动量。我们直接看到光子带来了动量。此外，我们还可以像图 33-10 中的图那样把动量矢量相加，从而检验动量守恒。每一次这样的碰撞都验证了动量守恒，而每次我们都使用光子动量 $p = h nu \/ c$。结果我们令人信服地验证了

$ p = (h nu)/c = h/lambda $

就是光子的动量。

我们对于缓慢运动粒子所学的关系式

$ p = m v " and " E_K = (m v^2)/2 = (p v)/2 $

在这里_并不_适用。取而代之的是，由 $p = h nu \/ c$ 和 $E = h nu$ 得到 $E = p c$。这_并非_光子独有的特性；它是对相对论的验证，相对论修正了接近光速运动时的力学定律。光子确实以光速运动；描述其力学行为不能用牛顿的方程，而要用爱因斯坦稍作修正的运动方程。相对论不在我们当前的主题之内；我们只能顺带指出，在原子领域，相对论/* p.624 */力学定律已得到充分验证。当然，当它们用于运动速度远小于光速的物体时，必须与牛顿力学一致，事实也确实如此。

// FIG 33-10: 照片与矢量图组合（(a)(b) 两组：左为云室照片，中为 γ 光子与电子径迹示意图，右为动量矢量图），印刷页 p.624 顶部跨栏；原书图题全文：33-10 The Compton effect. To the left are cloud-chamber photographs; next are diagrams showing the paths of gamma-ray photons and electrons; to the right are vector diagrams showing the momentum changes. In both sets of pictures a gamma-ray beam, with energy of around 2 Mev, enters the cloud chamber from below. A gamma ray strikes the mica foil, and occasionally a Compton recoil electron is ejected, mostly near the forward direction. The reemitted photon, having lost energy and momentum, goes off in another direction, and ejects a photoelectron from the lead strips put into the cloud chamber. This reveals its path, and the measurement of the curvature of the electron tracks in the known applied magnetic field makes possible the check on the conservation of energy and momentum. (Photographs from: Crane, Gaerttner, and Turin, "A Cloud-Chamber Study of the Compton Effect," Physical Review, Vol. 50, 1936.)
// 图来源：CeTZ 重绘
#fig("33-10", fig-33-10())[康普顿效应。左边是云室照片，紧接着是显示 γ 光子与电子路径的示意图，右边是显示动量变化的矢量图。两组图像中，能量约 2 Mev 的 γ 射线束从下方射入云室。一个 γ 射线击中云母箔，偶尔会有一个康普顿反冲电子射出，大多沿向前方向。重新发射的光子失去了能量和动量，沿另一个方向飞出，并从放入云室的铅条中逐出一个光电子，从而显示出它的径迹。在已知的外加磁场中测量电子径迹的曲率，就可以检验能量和动量守恒。（照片取自：Crane、Gaerttner 与 Turin，《康普顿效应的云室研究》，_Physical Review_，第 50 卷，1936 年。）]

== 光子与电磁波

在这所有一切中，波动图像在哪里呢？它似乎与我们刚才讨论的东西毫无关系，但我们不能忘记第二部分中讨论的所有支持光波的证据，也不能忘记 §31-9 中各种电磁波的证据。光子和电磁波必定以某种方式彼此契合；我们已经注意到，对于涉及大量光子的平均效应，这是可能的。在 §33-3 中我们看到，干涉图样——一种典型的波动效应——是由光子一个接一个落在许多不同位置而画出来的。这里我们将再次考察波与光子之间的关系。

首先我们必须确认，光子与我们对波长从毫米到英里的电磁波的全部认识是相容的。我们产生和探测这些波，不是用单个电子或原子，而是用无线电电子管和天线，电流在其中来回流动。我们有大量证据表明，波动图像与无线电传输的事实相符。

在这个范围内，频率相对于原子尺度而言很小。几千周的频率代表无线电技术的低频极限，而一百万兆周的频率已超出最先进的雷达和微波技术，位于远红外的边缘。然而即使这些最高的无线电频率，乘以微小的原子常量 $h$，得到的光子能量也确实非常小。

例如，在一兆周时，无线电波中的光子具有能量

$ h nu = (6.62 times 10^(-34) "joule-sec")(10^6 "cycles/sec") = 6.62 times 10^(-28) "joule". $

由于每焦耳合 $6.25 times 10^18$ 电子伏特，这就是

$ h nu = 4 times 10^(-9) "electron volt". $

// p.625
如此小的光子能量意味着，无线电信号必须含有极多的光子才能被探测到。一台良好通信接收机的下限约为 $10^10$ 光子/秒。在如此多的光子中，只有平均行为是可以探测的。其结果就是波动理论所预期的、能量从波到物质的平滑转移。光子数量之多保证了通常不会显现出颗粒性，除非我们非常努力地去探测它。

我们甚至可能怀疑长波长的光中根本没有光子。但我们现在有了原子和分子吸收与发射"射频"光子的实验证据（见 §34-3）。因此我们知道，光子描述和波动描述都适用。

随着频率升高，我们进入可见光区域。在这里，任何在我们眼中显得明亮的光束中，光子数目都很大。例如，阳光相当于每平方厘米每秒约 $10^17$ 个光子的光子雨。在这样一阵暴流中，单个光子的到来不易被察觉。然而在另一个极端，我们仍能辨认出一个微弱光源的辉光：它每秒向已经适应黑暗的眼睛的瞳孔面积上送达一百个光子。因此对于可见光，波动式观察和光子式观察都是可能的。

照相底片和光电管与眼睛一样，既能对强光束或中等强度光束的平滑流动作出响应，也能对每秒几个光子的起伏不定、带有偶然性的到来作出响应。正因为如此，光子的概念最早是在可见光的研究中、而不是在电磁波谱长波部分的研究中被提出并被认为令人满意的。

随着光的频率升高、光子能量和动量增大，光子描述显得越来越占主导。X 射线区域的光子能量足够大，单个光子很容易被探测到。单个 γ 光子的到来——它对应更高的频率和相应更短的波长——在能量上是一个相当可观的事件。它能在各种各样的"计数器"中以很高的概率被记录下来。在高空大气中已发现能量高达 $10^14$ 电子伏特的 γ 光子。它们在那里由宇宙射线粒子与空气原子相互作用而产生。这样一个光子能产生数千万个反冲电子。

另一方面，随着频率升高、波长相应变短，波动效应变得不那么明显。例如，干涉和衍射变得更难演示。X 射线的波长不再大于原子的尺度。对于它们，我们几乎无法制作足够窄的狭缝，以显示具有可探测宽度的干涉极大。尽管 X 射线干涉应用广泛，但其关键的衍射装置很少是人造的。我们利用的是晶体中规则的原子排列。对于 γ 射线，连晶体也不能充当衍射障碍物；只能利用单个原子的原子核，而且实验方法已变得非常间接。

我们别无选择：每一种电磁辐射都必须从两种观点来理解。如果我们想考察它在空间或时间中形成的整体图样，可以用第 31 章所述的电磁波理论。我们可以设计天线、透镜和光栅。它们的功能都恰如波动理论所预言。但我们必须承认，我们无法准确说出能量将在何时何地传递给探测器，或反冲动量将在何时何地传给屏或电子。波动理论只给出找到光子的概率。它只告诉我们，在给定时间内光子把能量和动量转移给某一物体的概率。在这里我们受制于偶然性的规律。任何波动预言都无法精确确定某个光子。在干涉实验中，某个光子可能出现在任何一条亮纹里，我们无法追踪它通过装置狭缝的路径。但无论它在何时何地发生相互作用，我们都可以确信，在那时那地能量和动量是精确守恒的。

在旧的力学和经典物理学中，我们以为可以同时知道一个粒子的能量和动量，并说出它将在何时何地击中目标。那是天真的；而对光子的研究正是物理学家变得对世界之道更为老练的/* p.626 */严酷学校。至少对光子而言，当我们知道能量和动量时，我们所能做的只是为到来的时间和地点指定概率。这些概率来自与光子相伴随的光的波动性质。因此，我们只能沿用以前与粒子及其运动相联系的一部分观念，同时必须加入来自波动图像和概率解释的新观念，才能补全对实际发生过程的描述。

有时只需要旧的图像中的一种。当许多光子参与任何可探测的变化时，只需波动图像。在另一个极端，当单个光子能量高到很容易观察，同时波长又短到几乎无法做干涉研究时，光子图像就足够了。但光的真实本性更为微妙。它同时表现出波动和光子两种行为。因此我们被迫建立一种新的光的图像，它把我们以前理解的波动行为的某些方面与光子（或粒子）行为的某些方面结合起来。这个新图像是现实强加给我们的，因为世界就是如此。光子绝不意味着牛顿的光的微粒说东山再起。它并不比那种能量与动量连续分布的纯电磁波图像更正确。只有用我们试图勾勒的那种全新框架，才能充分理解光。

== 物质波

到 1923 年，光子带来的教益已被充分领会。在随后几年里，人们又在一个新的、意想不到的联系中重新学到了它。大约在同一时期，法国物理学家路易·德布罗意（Louis de Broglie）提出了这样一个问题。既然我们原以为是连续波的光也具有光子本性，那么物质粒子是否也可能具有与之相伴随的波动性质呢？德布罗意的提议几乎只是纯粹的猜想。但他能从中得出一些结论。特别是，他可以为自己假想的物质波指定一个波长。动量为 $p$ 的粒子所伴随的波长，应与动量相同的光子相同。$lambda$ 的值应为

$ lambda = h / p. $

几年之内，他提出的问题就由各种各样的实验所解决。答案是肯定的——确实有波与运动的物质粒子相伴随。

物质波的思想与另一些改变牛顿力学的理论思想同时出现，这些思想扩展并精炼了牛顿力学，使之符合原子世界的事实。不久人们发现，所有这些思想彼此契合。它们共同构成了我们最有力的理论——量子力学；这一理论自诞生起不到十年，就把自己的适用领域扩展到了整个物理学。

今天，这一理论是我们认识物质与辐射的基础。尽管借助玻尔（Bohr）、海森伯（Heisenberg）以及哥本哈根学派其他成员对牛顿动力学所作的改进，可以更有效地研究量子力学的思想，这里我们却要沿着德布罗意的波动思想稍作深入。

物质波最直接的证据，是观察到粒子束会发生衍射。电子能形成优美的衍射和干涉图样（图 33-11 和图 33-12）。它们很容易控制，因此容易获得动量几乎完全相同的电子束。用这样的电子束，强度图样看起来就像单一波长光的衍射和干涉的光学图样——就像我们从任何单一波长的波所得到的图样一样。此外，改变动量就能改变表观波长。于是我们发现波长与动量成反比。其关系为

$ lambda = h / p, $

其中 $h$ 仍是普朗克常量。正如德布罗意所预言的，这与光子动量和相应光波波长之间的关系相同。

这条德布罗意关系对所有东西都成立。用什么样的粒子并不重要。早期的一项研究使用的是氦原子/* p.627 */。图 33-13(c) 显示了它们从氟化锂晶体表面天然形成的分子光栅上反射时所形成的美丽图样。这里电子束并非具有单一确定的动量。它由从一个温热的氦气盒中出来的原子组成。#footnote[氦原子束来自温度约为室温的气体样品；并非所有原子速度相同，它们会聚集在某个中心值附近，这个值决定了在衍射束中观察到极大的角度。由衍射装置中测得的 11.8° 角以及 2.85 埃的晶格间距，算得德布罗意波长约为 0.57 埃。对室温速度下的氦，由 $lambda = h / (m v)$ 算出的德布罗意波长也是 0.57 埃。]尽管如此，干涉极大仍清晰可见，在由原子热能及相应动量所预期的波长附近隆起。

// p.627（p.627–629 整页为插图，无正文；按印刷页插入图占位）
// FIG 33-11: 装置图＋曲线图＋照片组合（(a) light source、obstacle、screen 及 region of shadows / region of light 示意图；(b) light-intensity pattern 曲线；(c)(d) 两幅明暗条纹照片），印刷页 p.627 整页；原书图题全文：33-11 Electron diffraction compared with the corresponding fringes made by visible light in the shadow of an edge. (a) Diagram of the setup used with visible light. An ordinary carefully made straightedge will serve; the fringes are closely spaced and must be studied a meter or so behind the obstacle. The small graph (b) shows the expected pattern of light intensity on the screen. (c) The pattern painted by light. (From: Valasek, "Introduction to Theoretical and Experimental Optics," John Wiley & Sons, New York, 1949.) (d) The pattern painted by electrons. For the electrons, the straightedge is a small cubical crystal of MgO, much smaller than a micron, and the fringes have been photographed with the aid of an electron microscope. (From: H. Raether, "Elektroninterferenzen," Handbuch der Physik, Volume XXXII, Springer Verlag, Berlin, 1957.)
// 图来源：CeTZ 重绘
#fig("33-11", fig-33-11())[电子衍射与可见光在边缘阴影中形成的相应条纹的比较。(a) 用可见光时的装置图。用一把普通精制的直尺即可；条纹间距很小，须在障碍物后约一米处观察。小图 (b) 显示屏幕上预期的光强图样。(c) 由光画出的图样。（摘自 Valasek，《理论与应用光学导论》，John Wiley & Sons，纽约，1949 年。）(d) 由电子画出的图样。对电子而言，那把直尺是一颗极小的立方 MgO 晶体，远小于一微米，条纹是借助电子显微镜拍摄的。（摘自 H. Raether，《电子干涉》，_Handbuch der Physik_，第 XXXII 卷，Springer Verlag，柏林，1957 年。）]

// p.628
// FIG 33-12: 装置图＋照片组合（(a) 玻璃双棱镜 visible light 双缝干涉示意与 region of overlap；(b) 20,000-volt 电子枪＋银石英丝静电双棱镜示意；右侧两幅干涉条纹照片及其出处），印刷页 p.628 整页；原书图题全文：33-12 Two analogous experiments showing the interference of waves. Both show interference fringes from a biprism—a device that takes waves from a single slit as the source and produces the effect of waves from two slits. The likeness of the patterns obtained with light and with electrons is striking. The bending would happen in just the same way if electrons behaved simply as charged particles; but the peculiarity is that where the two streams of electrons overlap there are bright and dark bands just like those of light waves, though on a very small scale. (a) With visible light, a glass biprism (two wedges of glass pointing opposite ways) bends the two halves of the beam of light from the original slit so that they overlap on a remote photographic film. The light passing through the upper half is bent down and the lower half bent up so that in the region of overlap on the photographic film light appears to come from two slits $S_1$ and $S_2$. Interference is observed in this region of overlap. At some places on the photographic plate, crests that seem to come from $S_1$ arrive along with troughs that seem to come from $S_2$, making a dark fringe. At other places crests arrive together, making a bright fringe. (Above) The interference pattern painted by light. (Valasek, op. cit.) (b) The electron source is a 20,000-volt gun which provides electrons with a de Broglie wavelength of 0.086 angstrom. The electric field "biprism" is made by a fine silvered quartz thread, a few microns in diameter, suspended in a wide slit in a metal screen. The thread is kept about 6 volts positive with respect to the slit. The diagrams show the electrostatic biprism and its electric field lines. The electric field bends the streams of electrons that pass each side of the wire. They overlap on the photographic film, arriving there as if they came from two sources. (Above) The interference pattern painted by electrons. It has been hugely magnified by an electron microscope. (From: H. Düker, "Lichtstarke Interferenzen mit einem Biprisma für Elektronenwellen," Zeitschrift für Naturforschung, Volume 10A, 1955.)
// 图来源：CeTZ 重绘
#fig("33-12", fig-33-12())[两个展示波的干涉的类似实验。两者都显示由双棱镜产生的干涉条纹——双棱镜是一种把单缝发出的波作为源、并产生出仿佛来自双缝的效应的装置。用光和用电子得到的图样极为相似，令人注目。如果电子只是简单的带电粒子，偏折会以完全相同的方式发生；但奇特之处在于，两束电子重叠的地方会出现像光波那样的明暗条纹，尽管尺度非常小。(a) 对可见光，玻璃双棱镜（两块方向相反放置的玻璃楔）把原来狭缝光束的两半偏折，使它们在远处的照相底片上重叠。通过上半部的光向下偏折，下半部的光向上偏折，于是在底片的重叠区域，光看起来仿佛来自 $S_1$ 和 $S_2$ 两条狭缝。在这一重叠区域观察到干涉。在底片的某些地方，似乎来自 $S_1$ 的波峰与似乎来自 $S_2$ 的波谷同时到达，形成暗纹；在另一些地方波峰与波峰同时到达，形成亮纹。（上图）由光画出的干涉图样。（Valasek，前引书。）(b) 电子源是一台 20,000 伏特电子枪，提供德布罗意波长为 0.086 埃的电子。电场"双棱镜"由一根直径几微米、悬挂在金属屏宽缝中的细镀银石英丝构成。石英丝保持比狭缝高约 6 伏的电势。图中画出了静电双棱镜及其电场线。电场使从丝两侧通过的电子束偏折。它们在照相底片上重叠，仿佛来自两个源。（上图）由电子画出的干涉图样，已用电子显微镜大大放大。（摘自 H. Düker，《用双棱镜获得电子波强干涉》，_Zeitschrift für Naturforschung_，第 10A 卷，1955 年。）]

// p.629
// FIG 33-13a: 线条装置图（氦原子束射向晶体光栅，标 sin θ = λ/d，反射束到探测器），印刷页 p.629 上部；原书图题全文：33-13a The general idea of an atomic beam experiment for observing the interference of helium matter waves reflected from a grating spectroscope. A beam of helium is directed at the surface of a crystal which acts as the grating because of the natural repeated spacing of its molecules. The source of the beam is a slightly warmed box fed with a very small amount of gas. Because of the regular vertical "rulings" made by the atomic spacing, the reflected waves show constructive interference at angles that depend on the wavelength. When used this way, the crystal acts for helium waves in the same way that a ruled optical grating does for light. You can measure the wavelength of the matter waves from the angles of constructive interference just as you can measure the wavelength of light with a reflection grating. See Fig. 33-13(b) and 33-13(c).
// 图来源：CeTZ 重绘
#fig("33-13a", fig-33-13a())[原子束实验观察氦物质波从光谱光栅上反射时的干涉的总体思路。一束氦射向晶体表面，由于晶体分子天然的重复间距，该晶体起着光栅的作用。束源是一个稍微加热、通入极少量气体的盒子。由于原子间距形成的规则竖直"刻线"，反射波在取决于波长的角度上显示相长干涉。这样使用时，晶体对氦波的作用就像刻线光栅对光的作用一样。你可以像用反射光栅测量光的波长那样，从相长干涉的角度测出物质波的波长。见图 33-13(b) 和 33-13(c)。]

// FIG 33-13b: 线条装置图（高真空腔、氦束低掠角入射晶体，标 A、B 与 sin θ = λ/d，沿 AB 测强度），印刷页 p.629 下部；原书图题全文：33-13b In the actual experiment the whole apparatus is in a highly evacuated chamber, constantly being pumped. The helium beam strikes the crystal at a low grazing angle to increase the amount of reflection. The beam deviated upward comes from first-order constructive interference of the waves scattered from atomic rulings perpendicular to those producing the beams deviated toward A and B. The intensity is measured along the line AB.
// 图来源：CeTZ 重绘
#fig("33-13b", fig-33-13b())[在实际实验中，整套装置放在不断抽气的高真空室内。氦束以低掠角射到晶体上，以增加反射量。向上偏折的束来自与产生射向 A 和 B 方向偏折束的原子刻线相垂直的那些原子刻线所散射波的一级相长干涉。沿 AB 线测量强度。]

// p.630
// FIG 33-13c: 坐标图（纵轴 Intensity，横轴 Angle in units of λ/d（原书标 Beugung von Atomen am LiF, 290° K），单一高耸峰与两侧小峰），印刷页 p.630 左上；原书图题全文：33-13c The graph shows the result of an experiment with a beam of helium directly at a freshly cut surface of a lithium fluoride crystal. The existence of interference shows the wave nature and the angle measures the wavelength. (From "Beugung von Molekularstrahlen," I. Estermann and O. Stern, Zeitschrift für Physik, Volume 61, p. 107, Springer Verlag, Berlin, 1930.)
// 图来源：CeTZ 重绘
#fig("33-13c", fig-33-13c())[图中曲线显示氦束直接射到新切开的氟化锂晶体表面上所得实验的结果。干涉的存在显示了波动性，而角度则给出了波长。（摘自 I. Estermann 与 O. Stern，《分子束的衍射》，_Zeitschrift für Physik_，第 61 卷，第 107 页，Springer Verlag，柏林，1930 年。）]

自那项实验以来，各种各样的粒子都试过了。近年来，利用核反应堆产生的强中子束，连中子也受到了检验。用高速机械速度选择器——飞速旋转的轮子，它把通过通道的中子中除预先选定速度以外的全部"吃掉"——可以产生动量几乎单一的中子束。另一种方法（往往更实用）是把中子束射向一个干涉光栅的表面，其狭缝或反射区的间距是已知的。这样，沿给定方向从光栅出来的中子波就具有确定的波长——即在该角度上波扰动取极大值的那个波长。用第二个干涉光栅考察这束特定的中子束，我们很容易确认这一方法的成功。然后就可以用这束中子去做新的衍射和干涉实验。结果如此之好，以至于我们现在用中子干涉图样来进一步弄清晶体光栅中原子的位置。例如氢原子，其规则间距在 X 射线干涉中显示得不好，但在中子看来却是光栅中有效得多的一部分。确定它们在晶体中规则重复排列的位置，只是中子凭借其波动性以及与其他物质粒子相互作用的独特方式所能完成的工作之一。图 33-14 显示了中子束的干涉极大。

// p.631（p.631 整页为插图，无正文）
// FIG 33-14a: 线条装置图（三幅：中子束射向可绕竖直轴转动的盐晶体，标 θ 与反射闪光），印刷页 p.631 上部；原书图题全文：33-14a An interference experiment to show the wave properties of neutrons. A neutron beam is directed at a salt crystal mounted so it can be rotated about an axis. At most angles of incidence the beam will go right through. However, if we rotate the crystal (keeping the beam direction constant) there will be an angle at which a reflected beam will suddenly flash out. If we rotate the crystal further, reflection will cease and the neutrons will again go through. The reflection flashes out when the path differences between the regularly spaced layers of the crystal give constructive interference for the neutron waves. This is analogous to the thin-film interference described in Chapter 18. See Fig. 33-14(b) and 33-14(c).
// 图来源：CeTZ 重绘
#fig("33-14a", fig-33-14a())[显示中子波动性的干涉实验。一束中子射向安装成可绕轴转动的盐晶体。在大多数入射角下，光束会直接穿过。然而，如果我们转动晶体（保持束流方向不变），就会有一个角度使反射束突然闪现。再继续转动晶体，反射消失，中子又穿过去。当晶体规则排列的原子层之间的路程差对中子波给出相长干涉时，反射就会闪现。这与第 18 章所述的薄膜干涉类似。见图 33-14(b) 和 33-14(c)。]

// FIG 33-14b: 线条示意图（两层原子面反射，虚线为额外路程差，标 θ、d sin θ），印刷页 p.631 中部；原书图题全文：33-14b The line shown dotted is the extra distance traveled by a neutron wave that reflects from the second layer of the crystal instead of the first. If the beams from each layer are to interfere to give a maximum reflection, this dotted distance must be a whole number of wavelengths. The dotted distance is also $2 d sin theta$, where $d$ is the spacing between the reflecting layers of atoms. Therefore the first flash-out should occur when $2 d sin theta = lambda$.
// 图来源：CeTZ 重绘
#fig("33-14b", fig-33-14b())[虚线所示是一个中子波从晶体第二层原子面而非第一层反射时多走的距离。若两层反射的束要干涉给出最大反射，这段虚线距离必须是波长的整数倍。这段虚线距离也就是 $2 d sin theta$，其中 $d$ 是反射原子面之间的间距。因此第一次闪现应发生在 $2 d sin theta = lambda$ 时。]

// FIG 33-14c: 线条装置图＋坐标图（左：中子源、晶体、neutron detector 接 counter；右：纵轴 Neutrons / 20 Sec 刻度 1000–5000、横轴 Glancing Angle θ 刻度 9°–11°，尖峰在 10.01°），印刷页 p.631 下部；原书图题全文：33-14c The experimental arrangement. A beam of neutrons selected to have speed 4.04 × 10⁴ meters per second (or a de Broglie wavelength 0.98 angstrom unit) falls on the crystal from the left. When the beam is reflected, the detector responds by sending a signal to the counter for each neutron caught. We plot the neutron count against crystal angle, as measured by the pointer on the crystal mounting. The flash-out angle is θ = 10.01°. The spacing d for a salt crystal is 2.815 angstrom units. Compute the wavelength. Is it the expected de Broglie wavelength? (Experiment by Prof. Clifford G. Shull.)
// 图来源：CeTZ 重绘
#fig("33-14c", fig-33-14c())[实验装置。一束选定速度为 $4.04 times 10^4$ 米/秒（即德布罗意波长 0.98 埃）的中子从左边射到晶体上。束被反射时，探测器每捕获一个中子就向计数器发出一个信号。我们把中子计数对晶体角度作图，角度由晶体座上的指针读出。闪现角为 $theta = 10.01 degree$。盐晶体的间距 $d$ 为 2.815 埃。试计算波长。它是预期的德布罗意波长吗？（克利福德·G·舒尔教授的实验。）]

// p.632
中子在空气中能走很远，但用原子和电子做的实验必须在真空中进行。否则空气分子会使束散射和扩散，使其完全无法用于精确测量。此外，当晶体用作光栅时，粒子在失去能量之前只能稍微穿入固体物质。只有那些在穿出靶材之前能量损失极少的少数粒子，才能产生清晰的衍射图样。当使用原子束时，从晶体表面返回的大多数原子实际上已在晶体内部的碰撞中/* p.632 */受到某种内部扰动，或者把各自不同份额的动能传给了晶体。这些原子不能清楚地显示波动行为。在衍射波中能找到的，只有那些在整个过程中始终表现为简单无结构质量、内部状态丝毫未变的原子。所有衍射到某一确定方向的粒子都具有相同的速度：这一点已得到直接检验。每个运动粒子，只要它作为一个整体行事，内部状态和动能均不改变，其衍射就仿佛具有由德布罗意关系给出的单一波长：

$ lambda = h / p. $

德布罗意波长适用于整个"粒子"质心的运动。

== 物质的波动性何时重要？

看一看物质波有多么短。如果我们取一个微生物的质量，约 $10^(-15)$ kg，再取一个适合懒洋洋爬行的蜗牛的速度，比如每天约 10 厘米，则所得德布罗意波长为

$ lambda = (6.62 times 10^(-34) "joule-sec") / ((10^(-15) "kg")(10^(-6) "m/sec")) = 6 times 10^(-13) "m" = 6 times 10^(-3) "A". $

参与这种运动的粒子，大概已是我们在原子物理学之外所能期待找到的最小的力学系统，而它的波长短得与能量为几百万电子伏特的光子的波长相当。这样的光子就是核 γ 射线，其波长是可见光的百万分之一。即使对可见光，波动性质通常也不重要。要知道它将走向何处、投下怎样的影子，光线近似通常就足够了。核 γ 射线则更像射线。几乎不可能通过衍射或干涉发现它的波动性质。同样，具有同一波长的运动微生物向我们显示的只有普通的粒子性质。我们无法探测到它的波动性。它的物理行为完全可以用牛顿力学描述。像棒球这样的普通物体，质量约为它的 $10^14$ 倍。根本别想看到它的波动性质，于是我们就能理解，为什么物质的波动性过了这么久才被发现。

要观察到显示物质波动性的效应，我们必须有长得多的德布罗意波长。怎样才能加长德布罗意波长呢？我们可以试着降低速度，但这并不现实。热运动本身就限制了实际上能达到的运动有多慢。剩下唯一能改变的因素就是质量；我们_可以_取更小的质量。最小的质量就是构成物质的粒子：分子、原子、电子以及原子核内的粒子。如我们所见，它们的波长可以足够长，使我们能看到它们的衍射图样。

由于电子的质量只有 $10^(-30)$ kg，在适当的速度下它的波长可与原子尺度相当。如我们在 §28-1 中所知，动能为 90 电子伏特的电子，其速度为 $5.6 times 10^6$ 米/秒。因此它的动量为

$ (0.91 times 10^(-30) "kg") times (5.6 times 10^6 "m/sec") = 5.0 times 10^(-24) "kg-m/sec". $

因而它的德布罗意波长约为 $1.3 times 10^(-10)$ 米，处在原子尺度范围内。一个相当慢的电子，动能为 一电子伏特，速度约为上述的十分之一，波长约为 10 个原子尺度。对这样的电子来说，原子是小小的障碍物。与之相伴随的波很容易绕过它们发生衍射（图 33-15）。这些例子表明，只要动能很小的电子在原子内或原子附近运动，波动行为就是必不可少的。对这类运动，我们对牛顿粒子力学的日常经验不足以作为向导。

// FIG 33-15: 照片（两幅 ripple tank 涟漪水槽照片：左为小障碍物波纹绕射，右为大障碍物反射与 "shadow" 区），印刷页 p.633 右栏；原书图题全文：33-15 Ripple-tank photographs of waves meeting obstacles. On the left a small object is located where the waves seem to bend together. Notice that this small barrier disturbs the waves very little. On the right there is a large obstacle in the ripple tank. The waves are strongly reflected and there is a definite "shadow" region.
// 图来源：扫描裁剪 p.633
#fig("33-15", stack(dir: ttb, image("/books/pssc-physics-2e/figures/fig33-15a.png", width: 90%), image("/books/pssc-physics-2e/figures/fig33-15b.png", width: 90%)))[涟漪水槽中波遇到障碍物的照片。左边是一个小物体，波在它所在处似乎汇合在一起。注意这个小障碍对波的扰动非常小。右边是水槽中的一个大障碍物。波被强烈反射，并有一个明确的"影子"区。]

对于质子和中子，就原子核的大小而言情形也是如此。动能为 100 电子伏特的质子或中子，其波长约为 $3 times 10^(-12)$ 米。这个波长与/* p.633 */原子核的尺度相比很大，后者为 $10^(-14)$ 米或更小。因此，这样的中子从外部接近原子核时，会发现原子核是个小障碍物，可以绕过它发生衍射。能量为一千万电子伏特的中子波长为 $10^(-14)$ 米，与原子核大小相当。因此，这种能量的中子刚好能进入原子核。一个停留在原子核内、成为其一部分而几乎不可能在外面被发现的中子，其波长必须等于或小于这个尺度。因此，我们预期核内的中子和质子的动能约为一千万电子伏特或更高。即使在这样的能量下，它们在核内运动时波动性仍然重要。

从原子核发射出的 α 粒子具有类似的动能，其波长也在同一数量级。当我们用它们做散射实验时，一种波动效应解释了为什么在 α 粒子接近某些原子核的能量下，整个 α 粒子散射图样会被改变。这时 α 粒子波可能绕过原子核发生衍射，使许多角度上的散射不同于库仑散射；而按普通牛顿力学，只有后向散射才会被改变。这一效应正确地消除了我们在 §32-5 讨论原子的行星模型时提到的一处表面困难。

我们再一次发现，原子世界无法用旧物理学的简单模型充分描述。这些小粒子在原子内飞来飞去时，不能像许多子弹那样被追踪：它们遵守的毋宁是波所遵守的规律。波决定粒子可能出现的位置，波列的运动决定粒子可能的运动。波幅大的地方，粒子很可能出现；波幅小的地方，很少会发现它。但我们所能知道的只是一种概率。我们无法准确预言原子中电子会在何处被发现。在原子内部，我们必须准备使用一种新的力学，它把牛顿粒子力学的一部分与物质波动性的效应结合起来。

// p.634
== 光与物质

圆圈闭合了。光波被发现描述的是某些粒子性光子出现的概率；而物质粒子结果却受一个波动性的量支配。普朗克常量控制着这两种情形中所涉及的量值。我们无法追踪粒子通过衍射光栅狭缝的路径，正如我们无法追踪光子的路径一样。与之相伴的波发生衍射，由这些波我们可以算出粒子的可能位置和可能的到达数目。但是，正如在光子图像中一样，粒子在每一次单独碰撞中传递能量和动量的方式，都与牛顿力学所预期的一样。波动性完全不改变这一点。因此，只要波长相对于狭缝或障碍物的尺寸很小，相对于原子或测量仪器的尺寸很小，我们得到的结果就与普通力学的预言完全相同。的确，正因为如此，我们才能使用普通测量仪器；也正因为如此，普通测量只能让我们测到牛顿力学所处理的那些量。

对于日常尺度的一切物体，或像行星那样的物体，牛顿力学没有任何重要误差；但如果观察得非常精细，或者提出原子尺度的问题，就会发现经典物理学（1900 年以前的物理学常这样称呼）有所不足。它仍是物理学的基础，因为我们赖以测量的仪器装置本身都可以用经典术语很好地理解，但它无力解释原子。只有量子理论才能做到这一点，它以普朗克常量所宣示的数量级，以及对原子世界更为精微的图像来做到这一点。在时空中受概率电磁波支配的光子，以及受概率物质波支配的粒子——都带有德布罗意波长——就是我们打算借以进入原子内部的钥匙。

在我们所说的这一切中，光与物质行为之间的类比一直十分惊人。光既表现为波，又表现为粒子——光子。物质既表现为粒子，又表现为波。但相似之处有其限度。在光子与我们通常所想的那种粒子之间，在光子与一小块物质之间，有一个鲜明的区别。光子的数目并不守恒；它们很容易产生，也很容易消失。打开灯就成群地产生光子；它们冲向墙壁。有些被反射，但最终全部消亡，把能量交给它们所撞击的原子。能量是守恒的，因为热或化学变化会显示出光子的能量含量，但"粒子"的数目并不守恒。这种行为与电子和原子的行为截然不同。那些粒子不能产生或消灭（至少不能以任何通常的方式）。它们是永恒的，而光子不是。在这个意义上，光子与物质的小颗粒或小子弹大不相同。

在今天的物理学中，我们把波粒关系视为原子尺度上每一个研究对象的根本属性；光与物质的主要区别在于粒子的永恒性与光子易于产生或吸收。

== 波动的是什么

在涟漪水槽中，很显然那些"波"是水波。水在运动，水面的形状在改变，图样的有序性归根到底是小小水质团的有序行为。但在电磁波中，没有任何物质在改变其形状、运动或密度。最空的真空传播光或无线电波的能力，与充满任何已知物质的区域一样好——事实上还要更好。这些波是在空间中形成的电场和磁场的图样。上个世纪曾一度流行这样的想法：空的空间中充满了某种奇异的物质——"发光"的或承载光的以太——而光波就是这种奇妙物质的运动。物理学家逐渐感到，说空间充满了以太并没有增加多少内容。我们现在把电磁扰动能在空间中传播，看作空间本身的一种属性。

// p.635
"空"的空间没有原子，没有任何物质东西，但这已不再意味着我们要把它想成没有属性的空无。空间的属性之一就是能够以电磁形式携带能量，并承载我们所发现的构成无线电或光的电场与磁场之波。

对德布罗意波也持同样的观点。德布罗意波并不是它们所描述的位置概率所在的电子的形状或运动的变化。它们只是概率的图样，在大多数方面类似于我们在涟漪水槽中研究的波。没有理由说有什么物质在来回波动。我们已经能够表明，世界的基本性质类似于我们可以在实验室中建立的某些简单模型。但我们无需把它推到极端：就我们目前所知，电磁波和物质波都不是任何物质的波。

奇妙的是，这些东西与我们能在涟漪水槽中看到的波非常相像；坚持要求把水槽中的每一个特征都在原子或光子中找到，是没有意义的。

亲历现代物理学发展的二十世纪初的物理学家，发现那是一个奇妙却又令人惶惑的时代。它似乎充满悖论：事物既是波又是粒子，是根本没有任何实体的波，是没有确定空间轨迹的粒子。把这些观念结合成一个新的、自洽图像的创新之举，常常被误认为不可能。但我们已经认识到，基于我们对大致与自身尺度相当的物质经验的旧模型，并不完全适合原子尺度的世界。新图像要好得多。令人惊讶的是，我们可以把日常经验中的很大一部分作为探索原子的向导。量子理论——波与粒子的结合——是最伟大的胜利。对于一门愿意直面事实、既不被新奇事物吓倒也不为其眩目的物理学来说，它开辟了一个全新的领域。它如何揭示原子的内部，是下一章的主题。

// p.635 章末栏目：FOR HOME, DESK, AND LAB（p.635–637，题 1–25；章末无独立 Problems 标题，习题全部并入本栏目）
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[家庭、书桌与实验室]]]

  + #short-problem("33-1")[如果按照光的波动模型逐出电子，图 33-2 中的两幅曲线会是什么样子？（§33-1）]

  + 在黄昏时，某台相机透过镜头的光线很暗，以至于在 $1/100$ 秒内，平均只有一个光子落到底片的 $10 "mm"^2$ 面积上。如果你想拍一张细节丰富、清晰锐利的照片，应该怎么办？

  + #short-problem("33-4")[某表面受绿光照射时会逐出电子，受黄光照射时则不会。你认为当该表面受到 \(a) 红光照射时，\(b) 蓝光照射时，会有电子逐出吗？（§33-4）]

  + 某些照相材料在红光下可以安全操作，但白光一开就立即损坏。你如何解释这一点？

  + #short-problem("33-5")[在图 33-9 中，曲线上哪些点是用紫光得到的？（§33-5）]

  + #short-problem("33-5")[光子要从图 33-9 所用的光电表面逐出电子，所需的最小能量是多少电子伏特？（§33-5）]

  + 在 §33-3 所述的三个月实验中，G. I. 泰勒估计了到达其照相底片的光能。他发现它是每秒 $5 times 10^(-13)$ 焦耳。（他是通过把底片的平均黑度与 2 码外一支蜡烛在 10 秒内产生的黑度相比较而得到这个数值的，中间没有任何烟熏玻璃吸收屏。）根据这一估计，计算光子之间的平均距离，步骤如下：\
    #h(1em)\(a) 假设所用光的有效波长约为 5000 埃。每个光子携带多少能量？\
    #h(1em)\(b) 根据给定的能流，计算相继两个光子到达之间的平均时间。\
    #h(1em)\(c) 由平均时间计算光束中相继两个光子之间的平均距离。\
    #h(1em)\(d) 如果有人问你："在任意一个选定的瞬间，箱子里有多少个光子？"你大多数时候只能回答"没有"，但如果你反复反复再反复地观察，应该预期大约每这么多次中会有一次"看到"箱子里有一个光子。多少次？假设箱子长 1.2 米。

  + 用你喜欢的任意标度，粗略临摹图 33-9。再用同样的标度为另一种光电表面画一条曲线，例如一种需要两三倍能量才能移出电子的金属。

  // p.636
  + 一面好镜子大约反射照到它上面的光的 80%。你如何确定是有 20% 的光子没有被反射，还是所有光子都被反射了、但每个光子的能量减少了 20%？

  + 红光的波长约为 6500 埃。\
    #h(1em)\(a) 估计它的频率。\
    #h(1em)\(b) 估计一个红光光子的能量（以焦耳为单位）。\
    #h(1em)\(c) 估计这样一个光子的能量（以电子伏特为单位）。\
    #h(1em)\(d) 大致查出你能看见的最长和最短波长，并计算相应光子的能量。

  + 波长 5000 埃的光照射某表面。若光电子与该表面的结合能为 2.0 电子伏特，需要多大电压才能阻止表面发射的所有光电子？

  + 一座典型的调频广播电台以 3 米的波长广播。估计：\
    #h(1em)\(a) 这种辐射中一个光子的能量。\
    #h(1em)\(b) 若辐射功率为 10 千瓦，每秒广播的光子数。\
    #h(1em)\(c) 若接收机距电台 100 km，在音频信号中字母"s"的一次振动期间，接收机大致收到的光子数。（作如下简化假设：\
    #h(2em)\(i) 辐射沿从源出发的径向向各个方向均匀传播，因而能流服从平方反比定律——这对任何普通天线都不成立。\
    #h(2em)\(ii) 接收天线从垂直于波传播方向的 $1 "meter"^2$ 面积上收集辐射。\
    #h(2em)\(iii) 字母"s"的声音涉及频率约 4000 周/秒的空气振动。）\
    #h(1em)\(d) 在接收字母"s"时，你通常会注意到单个光子吗？

  + \(a) 波长约 5000 埃的"平均"可见光光子携带多少能量？多少动量？\
    #h(1em)\(b) 估计一只 100 瓦灯泡（将其功率的 1% 以可见光形式发出）每秒发出的可见光光子数。\
    #h(1em)\(c) 当该灯泡发出的光子正面撞击 2 米外的黑体时，产生的光压是多少？

  + 在某 X 射线管中，电子经 20,000 伏电势差加速后撞击靶。当它们在靶中减速直至停止时，其中少数会发射 X 射线光子。\
    #h(1em)\(a) 为什么从该管观察到的光子有一个确定的最小波长？（这个极限称为杜安—亨特极限。）\
    #h(1em)\(b) 计算这个最小波长。

  + 波长 $lambda = 1.00 "A"$ 的光子撞击一个"静止"电子。光子沿与其原路径成直角的方向弹开。\
    #h(1em)\(a) 画出碰撞前光子动量以及碰撞后光子与电子动量的矢量图。\
    #h(1em)    (_注：_ 对这样的碰撞，能量损失的比例很小：$nu'$ 几乎等于 $nu$，因此在画动量矢量图、确定电子反冲方向时，可以认为碰撞后光子的动量大小与碰撞前几乎相同。取由该假设给出的电子反冲，再用动量守恒和能量守恒计算所要求的答案。）\
    #h(1em)\(b) 计算碰撞后光子的动量。\
    #h(1em)\(c) 计算碰撞后电子的动能。\
    #h(1em)\(d) 计算碰撞后光子的能量。\
    #h(1em)\(e) $nu'$ 与 $nu$ 相差很大吗？

  + 频率为 $nu$ 的光垂直照射平面镜表面。镜面单位时间、单位面积受到 $N$ 个光子的撞击。\
    #h(1em)\(a) 单个光子被镜面反射时动量变化是多少？\
    #h(1em)\(b) 镜面上的光压是多少？\
    #h(1em)\(c) 用单位时间、单位面积落到镜面上的总能量 $E$ 表示光压。如果光不是单色的，而是分布在一个很宽的频率范围内，会有不同吗？\
    #h(1em)\(d) 假设光照强度为 $10^3 "joules" / ("m"^2 "-sec")$，这个压强的值是多少？（这个强度大致相当于夏日正午的直射阳光。）

  + 已知（由密度和阿伏伽德罗数）晶体中原子层相距几个埃，比如 $3 times 10^(-10)$ m。人们发现，普通商用 X 射线管发出的 X 射线被这种充当干涉光栅的晶体以相当大的角度（如 $10 degree$）衍射。试粗略估计这种 X 射线中光子的能量。

  + #short-problem("33-8")[速度为 $1.0 times 10^7$ m/sec 的电子的波长是多少？（§33-8）]

  // p.637
  + #short-problem("33-8")[随着图 33-14(b) 中的角度 $theta$ 增大，束流会再次强烈地从晶体中反射出来。在这个角度上 $2 d sin theta$ 必须等于多少？（§33-8）]

  + 一束很细的 100-ev 电子射向两条靠得很近的平行狭缝。估计两缝间距为 10 埃。穿过狭缝的电子到达 3 米外的屏，形成干涉条纹图样。\
    \[在任何由原子（其直径本身就有 1 埃或更大）构成的真实物质片上，几乎都不可能做出这样一对狭缝；由于光的波长有数千埃，测量它们的间距更加不可能。然而，这对狭缝的等效装置是可以做出来的——已经做成并使用过了。它就是图 33-12(b) 中的"双棱镜"。\] \
    #h(1em)\(a) 估计相邻亮纹之间的距离。\
    #h(1em)\(b) 亮纹会在对 100-ev 电子轰击足够灵敏而发光的荧光屏上表现为亮痕（或在照相底片上表现为暗痕，或在与电子收集器相连的仪表上表现为较大的指针读数）。亮纹处的电子与到达暗纹处的电子之间本质的区别是什么：它们更大吗？质量更大吗？品质更好吗？电荷更多，还是别的什么？

  + 通过双缝的电子（如上一题所述，看似异想天开但确实可行）在远处的屏上形成干涉图样。如果用来为初始电子束提供动能的电子枪电压从 50 伏改为 5000 伏，条纹间距会怎样变化？

  + 用 α 粒子很难测量原子核的大小，因为我们必须在与库仑散射的微小差别中寻找线索。人们常改用中子。\
    #h(1em)\(a) 动能为 $10^4$ 电子伏特、$10^6$ 电子伏特、$10^8$ 电子伏特的中子，其德布罗意波长各是多少？\
    #h(1em)\(b) 把这些波长与金原子核的直径（$15 times 10^(-15)$ m）作比较。\
    #h(1em)\(c) 回看图 33-15，看看波遇到障碍物时如何表现。假设我们把一束中子射向一个小小的金靶。对于 (a) 中的哪些中子波，你预期会发现 \
    #h(2em)\(i) 大多数中子不受扰动地经过原子核，而有些被吸收、有些被弹回，全都像牛顿力学中的小球？\
    #h(2em)\(ii) 大多数中子看似不受扰动地经过原子核，其余的则从金靶向各方向均匀射出，与原子核的形状无关？\
    #h(1em)\(d) 你更愿意用哪种能量的中子来尝试测量核的大小？

  + \(a) 光子各携带 40,000 电子伏特能量的 X 射线，其波长是多少？\
    #h(1em)\(b) 电子在什么能量下具有与 40,000 伏特 X 射线相等的德布罗意波长？（答案用电子伏特表示。）\
    #h(1em)\(c) 棒球要在什么能量下？\
    #h(1em)\(d) 以 10 米/秒运动的棒球的波长是多少？

  + 第 622 页栏目框中给出了以电子伏特为单位的光子能量与以埃为单位的光的波长之间的关系。\
    #h(1em)\(a) 推导出粒子的动能与其德布罗意波长之间的类似关系。\
    #h(1em)\(b) 若粒子是电子，且其动能由通过电势差加速而产生，试把以伏特为单位的电势差与以埃为单位的电子德布罗意波长联系起来。\
    #h(1em)\(c) 波长与黄光相同的电子，其能量是多少？

  + 图 8-2 显示了一张蛋白质分子的电子显微照片。\
    #h(1em)\(a) 由那张照片计算分子的大小。\
    #h(1em)\(b) 求分子直径与可见光波长之比。为什么用可见光看不到分子？\
    #h(1em)\(c) 为什么用电子代替光就能拍摄蛋白质分子？
]

=== 延伸阅读

这些推荐书目并不详尽，仅限于那些被认为特别有用、同时又容易找到的著作。

芬克（FINK, DONALD G.）与卢蒂恩斯（LUTYENS, DAVID M.），_《电视物理学》（The Physics of Television）_。Doubleday Anchor，1960 年；Science Study Series。（第 2 章）

霍夫曼（HOFFMANN, BANESH），_《量子的奇异故事》（Strange Story of the Quantum）_。Dover，1959 年。

霍尔顿（HOLTON, G.）与罗勒（ROLLER, D. H. D.），_《现代物理科学基础》（Foundations of Modern Physical Science）_。Addison-Wesley，1958 年。（第 31、32 章）

休斯（HUGHES, DONALD J.），_《中子的故事》（The Neutron Story）_。Doubleday Anchor，1959 年；Science Study Series。（第 3、5 章）

魏斯科普夫（WEISSKOPF, VICTOR F.），_《知识与惊奇》（Knowledge and Wonder）_。Doubleday Anchor，1963 年；Science Study Series。

威尔逊（WILSON, ROBERT R.）与利陶尔（LITTAUER, RAPHAEL），_《加速器》（Accelerators）_。Doubleday Anchor，1960 年；Science Study Series。（第 3 章）

// 全章 p.612–637 至此录完（p.637 右栏下半为 延伸阅读，本章末）。
