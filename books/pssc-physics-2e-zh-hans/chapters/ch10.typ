// 第 10 章 — 测量（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch10.typ
// 英文原名：Measurement
// 中文译名：测量
#import "/common/series-zh.typ": *
#import "/books/pssc-physics-2e/figures/ch10-figures.typ": *

= 测量

// p.178
石英丝微量天平（图 7-3）何等精巧，正说明物理测量的精密方法可以做到多么细致入微。然而，认为测量总是精细而准确的事情，这种想法与物理学格格不入。扫一眼估出一段金属丝的长度，或者把恒星的距离测得极为粗略、误差甚至可能差上几个数量级，这些同样可能是很有价值的测量。测量是我们借以取得进展的手段，也是我们借以检验并改进"世界如何运作"这一观念的手段。通过测量——无论最粗略的估计还是最精密的测定——我们让自己的想法接受一次定量的检验。这种检验必不可少的一课，是几代物理学家在代价最高的学校里学到的，那所学校就叫"艰辛的经验"。

在这简短的一章里，我们把测量本身当作物理学的一个分支来考察。测量是什么？它是如何进行的？它会遇到哪些限制？为什么？这些问题并不容易；随着测量对象和测量方法因技艺与可能性的增长而变化，一代又一代物理学家不断重新思考它们。即便在最近几年里，人们对测量的认识也已得到极大的澄清。

== 判定——测量的单位

对测量的研究发现了一个天然的单位：在两个备选方案之间做出判定，也就是二择一的选择。本书中复制的任何一张照片都呈现某种图案，以深浅不一的灰色出现，从近乎黑色一直到近乎白色。但放大后会发现，印在纸上的不过是白纸上的黑墨，墨色浓度完全均匀一致（图 10-1）。正是无数这样的墨点构成了图像，每平方厘米约有 2700 个。墨点的大小相差很大，但黑色的深浅毫无差别。假如你把这张照片（凡以这种方式复制的都称为网目调图像）用矩形坐标网格划分，网格细到即便最小的印刷网点里也包含好几个小格，那么，只要依次给出各小格的坐标，并逐一说明每格的颜色是_黑_还/* p.180 */是_白_，你就能详尽地描述整幅图像。你开出的那张长长的简单判定清单——非黑即白——就代表了这幅网目调图像。你可以把黑记作_是_（表示有墨），白记作_否_（表示无墨）；或者用 1 表示着墨的小格，用 0 表示空白的小格。按照你这些数字复制出来的图像，足以忠实再现原画。再复杂的场景，也能用这样一系列的二择一、这样简单的选择来表示。

// p.179
// FIG 10-1: 照片（自行车轮辐条半调网点照片 + 右上局部放大网点图），印刷页 p.179 上半页；原书图注全文：10-1 The halftone. The enlargement (at far right) made of a small section (center) of the black-and-white illustration shows that the printed picture consists of black dots. The larger the dots, the more nearly black the picture appears. The smaller the dots, the more nearly white the illustration appears. The actual enlargement shown is about 10 times.
// 图来源：扫描裁剪 p.179（rect=680,176,1630,890 @200 dpi）
#fig("10-1", image("/books/pssc-physics-2e/figures/fig10-1.png", width: 100%))[网目调图像。右侧最远处放大了这幅黑白插图中央的一小块，从放大图可以看出，印出来的图像是由黑点组成的。墨点越大，图像看上去就越接近黑色；墨点越小，图像看上去就越接近白色。图中实际放大倍数约为 10 倍。]

// FIG 10-2: 线条图（四幅 (a)–(d)：米尺逐段量桌面的决策示意图），印刷页 p.179 下半页；原书图注全文：10-2 Decision in measurement. The drawings above illustrate the first few decisions that are made in the simplest measurement. The longer the series, the more accurate will be the measurement that you are making.
// 图来源：CeTZ 重绘（fig-10-2，见 ch10-figures.typ；按 p.179 扫描 300 dpi 放大逐幅核对）
#fig("10-2", fig-10-2())[测量中的判定。上面的几幅图展示了在最简单的测量中所要做的头几个判定。这一串判定越长，你所做的测量就越精确。]

测量也可以如法炮制。比方说，要最初步地测量一张桌子的长度，你只需拿来一根米尺，做一个判定、一次选择。你提出问题："这张桌子比米尺长，还是不比它长？"答案无非是_是_或_否_。这个答案能告诉你的很少；它仅仅是测量的起点。假设答案是_是_。那么你就把两根米尺首尾相接，或者把手中这根量两次，再问下一个问题："桌子比两根米尺加起来还长吗？"设答案是_否_，那么真实长度必定在一米到两米之间。这时你就得把米再细分，拿来半米尺、四分之一米尺，等等。借助一长串这样的问题，你就可以把长度报到很多位有效数字。测量越精密，需要的选择就越多；如果你喜欢算术游戏，可以自己验算一下：每一位有效数字大约需要三到四次选择。如果你要测量的不是一个简单的长度，而是更复杂的量（例如位移矢量），那就得做更多的选择，因为你需要给出更多的数（例如矢量的三个分量）。

即便是计数，你也要做判定。这个物体是不是你要数的那一个？当我们数放射源发射的粒子数目时，我们会查看一张冲洗好的照相底片或云室，判定银粒或水滴的各种图样是否意味着有一个粒子通过。我们必须判定_是_还是_否_。又或许，一台收集闪烁塑料所发光的电计数器会给出_是_的判断——光涨落足够大，意味着有粒子通过；或给出_否_的判断——涨落还不够大。

任何计数、任何测量，都可以归结为这种_是_或_否_的说法。我们可以把所有测量都化约到一个共同的基础上，于是便可以开始测量"测量"本身。说一切测量的单位就是一次判定，而所需判定的次数衡量了测量所包含的内容，这看来是十分合理的。

== 放大与显示

所有测量的最终结果，总得设法传达给我们。有时我们用自己的感官直接进行测量，比如数闪烁次数。有时是自动装置把数字显示在刻度盘上给我们看，我们要做的只是分辨这些数字。有时我们则是对测量仪器本身再做一次某种测量，例如借助放大镜仔细读取标尺上的指针。在所有这些情形下，我们迟早都要做出一些判定。这才是我们在测量中的真正角色。仪器——无论是眼睛、仪表，还是一整排复杂的电子机箱——必须向我们或别的某个观察者显示某种东西，好让我们至少能做出一次判定。

测量结果究竟如何显示，取决于技术水平。从前光靠感官就够了；感官把读数显示在身体内部。如今往往需要某种辅助，最常见的就是放大：让某个微小或微弱的物理事件引起一个大得多的事件，再把这较大的事件最终直接显示给观察者的感官。放大器起到了延伸我们天然仪器的作用。它与感官并没有本质上的不同，区别只在于感官是与生俱来的，而放大器是人造的。在我们看来，研究物理世界的一切手段都处于平等地位：都必须小心使用，都各有局限。一次测量始于某个原始的物理事件，终于观察者的若干判定。它是直接传入眼睛，还是先经过一套复杂的雷达系统，这对它的用途和意义也许至关重要，但并不影响测量的一般概念。

// p.181
// FIG 10-3: 照片拼版（压力表、微米卡尺、雷达屏、穿孔卡机等五幅照片 + 右下 Decimal/Binary/Scaler 灯泡表），印刷页 p.181 整页；原书图注全文：10-3 Display devices. A few of the many ways to display to our senses the information derived from inanimate objects are shown above. A pointer over a scale, as on a pressure gauge (top, left), is used to transmit information to the eye. The micrometer caliper (above, center), developed by C. M. Witcher, has ridges to present information to a blind man through his sense of touch. Information can be amplified and displayed to the sense of hearing by electronic devices and earphones (left). A fluorescent screen, such as the radarscope (also above), is used to transmit to the eye information such as the radar lunar echoes (top, right). Information for use in computers often is displayed on punched cards or tape. Above, center, is a machine for preparing these. Many electronic devices display their results in lights, turned on or _off_ in a binary number system. Shown above are decimal numbers, corresponding binary numbers, and combinations of lights representing those numbers on an electronic scaler.
// 表内容（图中）：Decimal 0/1/2/3/4/5/9/13 对应 Binary 0/1/10/11/100/101/1001/1101，Scaler 四灯（标 1 2 4 8）：
// 0=●●●●，1=o●●●，2=●o●●，3=oo●●，4=●●o●，5=o●o●，9=o●●o，13=o●oo；下方图例：o = on，● = off（已逐点核对 400 dpi 放大）。
// 图来源：扫描裁剪 p.181（rect=280,174,1630,1715 @200 dpi；含 Decimal/Binary/Scaler 灯点表及 o = on/● = off 图例）
#fig("10-3", image("/books/pssc-physics-2e/figures/fig10-3.png", width: 100%))[显示装置。上图展示了把无生命物体所携带的信息呈现给我们感官的诸多方式中的几种。刻度盘上的指针，如压力表（左上）上的那种，用来把信息传递给眼睛。由 C. M. 威切尔（C. M. Witcher）研制的千分卡尺（上中）带有凸棱，可通过触觉把信息传给盲人。信息还可以经电子装置和耳机（左）放大后显示给听觉。荧光屏，如雷达显示屏（同样在上方），用来把诸如雷达月球回波（右上）之类的信息传递给眼睛。供计算机使用的信息常显示在穿孔卡片或纸带上；上图中间就是制备这些卡片、纸带的机器。许多电子设备用灯显示结果，灯按二进制数制点亮或_熄灭_。图中给出了十进制数、相应的二进制数，以及电子定标器上表示这些数的灯的组合。]

// p.182
== 信号与噪声

并非总有可能做出判定。这正是测量的局限和误差的根源。桌子的边缘可能锯得很粗糙，有些木纤维越过刻线，有些没有。标尺上的每一条刻线总是有一定宽度，因此有时你无法判定指针是否已经越过了刻线。假如刻线无限细，那么再做几次判定总能弄清你站在哪一边。但事实并非如此，于是在不细分刻线本身的前提下，你能做的事就有一个限度。最终你会追溯到这样的尺度：在那里，分子的混乱运动——布朗运动——成了限制因素。无线电报务员并不能总是分清点和划；即使在最安静的夜晚，约翰逊噪声（他自身电路中的布朗运动）也会让他困惑。布朗运动在一切测量中制造出"噪声"，带来错误判定的持续危险，尤其在测量灵敏或精细的时候更是如此。判定的真正依据叫做信噪比，它是这样一个量：表示任何测量能做到多精确。如果信号弱于噪声，可靠的测量就不会多。

放大器把信号增强到足以显示给观察者，但它同时也放大了噪声。理想的放大器无法改善信噪比；而任何不理想的放大器——迄今还没有设计出理想的放大器——都会添上一点自身的噪声，从而使测量稍微不那么可靠。

在高保真声音重放中，信号就是音乐；噪声则来自唱片或磁带的纹理、来自放大器，或者来自外面驶过的卡车。显示的对象是听者的耳朵。我们听音乐时每秒做出的选择数以万计。测量与之相似，只不过它通常涉及某种新的东西，而不是对旧有之物的重放。

== 黑箱与校准

设想你察看一台汽车收音机，或者更好的情形，察看一架客机驾驶舱里的无线电设备架。你会看到一只或一组黑色金属盒子。各色电线进出这些盒子，把它们互相连接起来，或通向外部世界——接到天线、地线、电源，或接到扬声器、仪表之类的显示点。如果你掀开盒盖往里瞧，就会看到一团乱麻般的彩色电线和零碎的电子元件。你大概弄不明白每根线的用途；可你照样能转动旋钮，让设备运转起来。

这样的经验给我们留下了一个有用而传神的短语：当我们使用某个物理系统、却不分析它如何运作、也不掀开盖子时，就把它称为"黑箱"。我们终究希望掀开所有黑箱的盖子，只是目前还没有做到。关键在于，使用黑箱同样能取得真正的进展。只要足够谨慎，我们就能成功使用一个我们并不理解其工作原理的仪器。

眼睛就是一个绝好的例子。它是一只真正的黑箱。但通过无数次交叉核对，我们知道如何使用它，如何判断明与暗、大与小、快与慢。我们也知道它的局限。到目前为止，本书一直把显微镜当作一只黑箱。然而，使用显微镜不大可能欺骗我们。要用它测量一根头发的粗细，我们只需把头发放在刻线精细的光栅旁观察。日常观看的经验使我们相信，当看到头发紧挨着标尺时，我们能相当准确地量出它的大小——即使我们是透过显微镜在看这两样东西。我们是把显微镜当作黑箱来用；但正是在使用中，我们对它建立了信心。

一般说来，我们是通过用黑箱去研究已知物体，来弄清该如何使用它的——比如那把小尺子，我们凭先前的经验觉得自己能理解它。举例来说，即便不明白照相机裂像测距器的工作原理，我们也能使用它。在使用中我们学到：当取景器里物体的两半影像合成一体时，测距器标尺上的读数就给出了到物体的距离。如果测距器上没有标尺，我们可以拿它去测已知的距离，从而为它制作一把标尺。之后就可以用它来测量未知距离了。把黑箱用于已知的物理情境，即使我们弄不明白缘由，也能得知它的表现。一旦它的性能/* p.183 */已知，我们就可以用它来做新的测量。在使用的基础上，我们能够判定仪器（无论是否黑箱）的哪种显示对应于我们想测的量的数值。这种通过测量已知之物来摸清仪器性能的过程，就叫做_校准_。我们通常都要校准测量仪器，正如你可能为自己的微量天平或测距器所做的那样。

// FIG 10-4: 照片拼版（电子黑箱机架仪表盘、示波器与记录仪的移动机架、电子管机箱内部，共三幅照片），印刷页 p.183；原书图注全文：10-4 "Black Boxes." The mobile rack (below) uses numerous electronic black boxes. Notice the meters, lights, oscilloscope, and recording graph that display information to the user. The operation of the black box (above) may involve only the use of the meter, controls, and input jacks in the front. The maintenance of it would involve the checking and replacing of tubes, etc. (right) or of the maze of wires, resistors, capacitors, etc., under the chassis. Both use and maintenance can be accomplished without an understanding of why it works as it does.
// 图来源：扫描裁剪 p.183（三幅：上=仪表盘机箱 rect=430,180,1390,600；右=电子管机箱 rect=960,630,1610,1320；下=移动机架 rect=280,960,870,2020，均 @200 dpi）
#fig("10-4", [
  #image("/books/pssc-physics-2e/figures/fig10-4a.png", width: 100%)
  #grid(columns: (1fr, 1fr), gutter: 8pt,
    image("/books/pssc-physics-2e/figures/fig10-4c.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig10-4b.png", width: 100%),
  )
])["黑箱"。下面这台可移动机架用了许多电子黑箱。请注意那些向使用者显示信息的仪表、指示灯、示波器和记录图纸。上面这只黑箱的操作，可能只用到正面的仪表、旋钮和输入插孔。而它的维修则要检查、更换电子管等等（右图），或者处理机箱底下那团乱麻般的电线、电阻器、电容器等等。无论是使用还是维修，都可以在不理解它为何这样工作的情况下完成。]

物理学是人类的一项伟大事业。没有人能通晓它的全部，也没有人能包办它的一切。我们每个人都在使用某些黑箱；而对每个人来说，仪器至/* p.184 */少部分是黑箱。等臂天平的原理很清楚，但为了让横梁不变形而设计出的形状、为了让秤盘垂直悬挂而设计的支撑，以及上千个其他细节，背后凝聚着几代人的设计和实验。除了熟练而经验丰富的天平设计者之外，对任何使用者而言，其中某些部分始终是黑箱。就连设计者本人，大概也会把刀口所搁置的玛瑙轴承当作黑箱。他知道玛瑙坚硬耐用，却不知道为什么。玛瑙的性质取决于它的分子结构；而对设计者来说，这仍是一只黑箱。

尽管我们一直把显微镜当作黑箱来用，但它对任何人都不可能完全是黑箱。大多数人造之物都不可能是完整的黑箱，因为总得有人制造它们。它们之所以部分是黑箱，是因为我们意识到还有太多东西有待理解。

要理解物理学，就需要有打开黑箱的好奇心。但同样需要判断力，知道何时何地可以放心使用黑箱。对黑箱的信心来自校准、使用、交叉核对，最终来自掀开盖子、理清它的运作方式。今天仍是黑箱的东西，不出一代人就会被打开；但打开它很可能又要熟练使用各式各样的黑箱，那些是我们从未见过的黑箱。

// FIG 10-5: 照片（石英丝微量天平整机外形），印刷页 p.184 左栏下部；原书图注全文：10-5 A mechanical-optical black box. The illustration gives us very little idea of what the instrument is, much less how it works. An interior view is given in Fig. 7-3. It is a quartz-fiber microbalance with its cover plate in place. The instrument is shown here as it is used.
// 图来源：扫描裁剪 p.184（rect=240,1290,870,1810 @200 dpi）
#fig("10-5", image("/books/pssc-physics-2e/figures/fig10-5.png", width: 100%))[一台机械—光学黑箱。这张图几乎没告诉我们这件仪器是什么，更不用说它如何工作了。其内部视图见图 7-3。这是一台盖好盖板的石英丝微量天平；图中所示即它使用时的样子。]

== 相互作用

任何测量都离不开与被测物体或被测事件的某种相互作用。你可以在暗室里用米尺量一张桌子，但你必须碰到桌子。如果房间里有光，你可以用瞄准的办法把尺端与桌缘对齐，但光必须先照到桌子上再返回你的眼睛。即便是行星，不扰动它们也无法测量，哪怕扰动极其微小。阳光会把它们稍微推离原本要走的路径。没有阳光，就没有测量。也可以用雷达，但雷达信号同样必须打上去再返回。所有这一切看起来微不足道；可只要想想单个原子就不一样了。任何米尺都会扰动它；就连光也可能推动它，或使它严重变形。

我们必须当心，别让测量不适当地改变了我们想要测量的量。在宏观尺度的物理学中，防止过度扰动是件容易的事，因为我们拥有灵敏的探针，比如光。而在原子物理学中，测量手段与被测对象之间的相互作用问题却成了关注的中心，因为我们没有任何不扰动这些微小结构的探针。我们只能尽最大努力把这种扰动考虑在内。

// FIG 10-6: 照片（电子显微镜下的衍射光栅刻线放大照），印刷页 p.185 右栏上部；原书图注全文：10-6 Calibration. An object with known dimensions can be used to calibrate a black box. The diffraction grating (enlarged above) has been ruled with 15,000 lines to the inch by advancing a screw 1/15,000 inch at a time as the surface is ruled. We can use this grating to calibrate the electron microscope with which this enlarged photograph was made.
// 图来源：扫描裁剪 p.185（rect=880,170,1630,820 @200 dpi）
#fig("10-6", image("/books/pssc-physics-2e/figures/fig10-6.png", width: 100%))[校准。可以用一个尺寸已知的物体来校准黑箱。上面这张放大图中的衍射光栅，是在刻划表面时每次把螺杆推进 1/15,000 英寸、按每英寸 15,000 条刻线刻出来的。我们可以用这块光栅来校准拍摄这张放大照片所用的电子显微镜。]

// FIG 10-7: 照片（手拿气压表测自行车胎气压），印刷页 p.185 右栏下部；原书图注全文：10-7 Interaction. Whatever measurement we attempt, the operation has some interaction with the thing being measured. The smaller the thing being measured, the more noticeable is the effect of interaction. When we check the air pressure in a bicycle tire, the interaction is not negligible. Each time we place the gauge on the valve stem a little air is removed from the tire. After a few times, the pressure of the air in the tire has been lowered quite a bit.
// 图来源：扫描裁剪 p.185（rect=880,1130,1630,1690 @200 dpi）
#fig("10-7", image("/books/pssc-physics-2e/figures/fig10-7.png", width: 100%))[相互作用。无论我们做何种测量，这一操作都会与被测之物发生某种相互作用。被测之物越小，相互作用的影响就越显著。当我们检查自行车轮胎的气压时，这种相互作用不可忽略。每次把气压表接到气门嘴上，都会从轮胎里放掉一点气。几次之后，胎内空气的压力就明显降低了。]

== 光

我们做出的大多数判定、获得的关于世界的大部分信息，都是通过眼睛摄取的。在人的大脑中，接收眼睛信号的区域——视觉皮层——比所有其他感官对应的区域加起来还要大。眼睛是一只黑箱，而我们使用时既大胆又精准。我们人人都是使用它的行家。但在暗室里，眼睛毫无用处；它依赖光信号。

光是什么？我们已在本书这一部分所述的许多/* p.185 */测量中都用过它，并对它的行为做了种种假设。光驱动着我们最重要的仪器。它遍布我们的世界。我们如此依赖它，实在不能让它始终未经审视。

光不是物质，但有时它从物质中发出。它是某种不同于我们迄今所学一切的东西。在本书第二部分中，它将成为核心主题。

// p.185（章末栏目）
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[家庭、书桌与实验室]]]

  + 分析一下：当你发现自己的表是十一点过 37 分 23 秒时，你做出了一连串怎样的判定。如果把表从正常位置转过 90 度，这一串判定会怎样变化？如果你从镜子里读表盘，又要做哪些判定？

  + 下面两项测量，哪一项更复杂？为什么？是把一张约 2.5 英尺长的桌子量到最接近十六分之一英寸，还是在显微镜下把一根头发的直径量到最接近百分之一毫米？讨论各自所需的判定。

  + 列一张表，列出五盏灯的亮灭状态所有可能的组合。用这些组合编一套表示字母表的亮灭编码。
]

=== 延伸阅读

这些建议并非详尽无遗，仅限于那些被认为特别有用、同时又容易找到的著作。

邦迪（BONDI, HERMANN），_《浩瀚的宇宙》（The Universe at Large）_。Doubleday Anchor，1960 年；Science Study Series。探讨在天文学尺度上应用的测量。（第 5 章）

拉斯韦勒（RASSWEILER, MERRILL P.）与哈里斯（HARRIS, J. MERLE），_《数学与测量》（Mathematics and Measurements）_。Row, Peterson，1955 年。（第 1、2、3 章）

罗杰斯（ROGERS, ERIC M.），_《求知之心的物理学》（Physics for the Inquiring Mind）_。Princeton University Press，1960 年。（第 24 章）

威尔逊（WILSON, ROBERT R.）与利陶尔（LITTAUER, RAPHAEL），_《加速器：核物理机器》（Accelerators: Machines of Nuclear Physics）_。Doubleday Anchor，1960 年；Science Study Series。说明为何在亚原子层次进行测量必须使用高能，并指出由此产生的、给测量精度带来限制的问题。（第 1 章）
