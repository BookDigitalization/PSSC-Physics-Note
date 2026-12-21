// 第 1 章 — 物理学导论（简体中文翻译）
// 底本：books/pssc-physics-2e/chapters/ch01.typ
// 英文原名：An Introduction to Physics
#import "/common/series-zh.typ": *

= 物理学导论

// p.2
当一道闪电划破黑暗，收音机噼啪作响，你的眼睛会被强光刺得眩晕好几秒。片刻之后，你听到隆隆的雷声，一块松动的窗玻璃格格作响。在三个州之外的一座风暴定位中心，无线电定位仪能精确测定这次闪击的位置；而在市中心，天气预报员听到远处传来的闷雷，点了点头，仿佛他早已料到这场风暴。

这里有一连串事件，一桩桩各不相同的事件，发生在不同的地点、不同的时刻。它们彼此关联。它们是怎样联系在一起的？眼睛、耳朵、收音机以及空气本身，究竟发生了什么？

再看另一串事件。在钢铁厂的试验车间里，你可以看到一根新型合金的细棒，两端被一台房子般巨大的试验机强有力的钳口拉伸，而驱动这台机器的，是一台只有足球大小、飞速旋转的电动机。坚固的金属棒慢慢屈服于拉力。它像太妃糖一样被拉长，片刻之后随着叮当一声断裂。这一切是怎么发生的？是什么把金属棒维系在一起？它为什么最终断裂？顺便问一句，为什么钢比玻璃更结实？为什么它比铝更密？为什么它会生锈？

从前，人们害怕“太阳之病”——太阳消失了，大地一片漆黑。后来我们弄清了月球复杂的运动。日食变得比明天的天气还容易预报。早在第一只恐龙在地球上行走之前很久，月球就一直绕着我们的行星运行。人造卫星无需螺旋桨、喷气发动机或机翼，就能长时间环绕地球——一轮微小的人造月亮。卫星是怎样运动的？我们怎样才能设计出自己的卫星？我们怎样才能登上月球？

物理学使我们能够回答这类问题。它赋予我们预测与设计、理解与探索未知的力量。依据在物理学中学到的知识，新的事物被创造出来。随着物理学不断给出新的答案，新的问题也总是随之涌现。倘若物理学本身从未被加以运用，这些问题中有许多根本不会被提出。

在伽利略之前，还没有天文望远镜。伽利略把两片透镜组合起来制成天文望远镜、并发现四颗绕木星运行的卫星之后，人们又设计制造出更多更好的 /* p.3 */望远镜。借助望远镜，人们又发现了新的天体，例如在木星与火星轨道之间运行的许多被称为小行星的微小行星。

新的问题随之产生。这些卫星和小行星的复杂运动该如何解释？为了回答这类问题，物理学中一个专门运用数学的分支——_力学_——发展了起来。从十八世纪开始，这门研究物体在复杂力作用下如何运动的知识取得了迅速进展。新的力学知识带来了更精良的机器设计。可见，若没有望远镜，力学的发展会缓慢得多。

更近一些，大约五十年前，人类对原子理解的初步进展，使人们明白了如何制造出比以前好得多的抽气泵。有了这些新型抽气泵，良好的真空很容易获得；而有了良好的真空，原先不可能做到的实验便开始引导研究者深入探究电子与原子的本性。这种制造高真空的能力以及它带来的知识，促成了无线电与电视显像管、浓缩橙汁以及原子能等各式各样的实际成就。这项原子研究还澄清了化学的根基，使人们得以确定是什么把两个原子维系在一起，又是什么使它们彼此分开。

于是，这门学科不断成长。它像一座正在施工中的大厦，而不是一座已经竣工、你只需跟着导游走一圈的建筑。虽然有些部分相当完整，既有用又美观，另一些却只完成了一半，还有一些才刚刚在规划之中。新的部分将由你们这一代男女去动工和完成，也许就由你或你的同学来完成。偶尔，这座名为物理学的大厦里某个已经建成的房间会被发现不够安全，或已容纳不下新的发现，于是被弃置或重建。但宏伟的地基打得很牢，立在相当坚实的基础上。尽管上层不断变化，这些根基依然如故。本书的意图，就是让你看到这座大厦的蓝图，向你展示建造者已经做了什么，看看他们眼下正在施工的某些部分，并时不时提醒你哪里设计得还不完整。

#fig("1-1", image("/books/pssc-physics-2e/figures/fig1-1.png", width: 100%))[约 100 年前伦敦皇家研究院迈克尔·法拉第（Michael Faraday）实验室的雕版版画。右下角是他研究电学时使用的一部分仪器。（摘自 B. 琼斯博士《法拉第的生平与书信》，朗曼格林出版公司 Longmans, Green。）]
// FIG 1-1: 写实雕版版画（engraving，按半色调位图处理，非线条示意图）、印刷页 p.3、图题全文：An engraving of the laboratory of Michael Faraday at the Royal Institution in London about 100 years ago. In the lower right-hand corner is some of the apparatus he used in his work on electricity. (From “Life and Letters of Faraday,” by Dr. B. Jones, Longmans, Green.)
// 图来源：扫描裁剪 p.3

#fig("1-2", image("/books/pssc-physics-2e/figures/fig1-2.png", width: 100%))[一座典型的现代美国物理实验室。请与图 1-1 中法拉第的实验室作比较。]
// FIG 1-2: 照片、印刷页 p.3、图题全文：A typical modern American physics laboratory. Compare it with Faraday’s lab shown in Fig. 1-1.
// 图来源：扫描裁剪 p.3

// p.4
#fig("1-3", image("/books/pssc-physics-2e/figures/fig1-3.png", width: 100%))[1896 年，法国物理化学家亨利·贝克勒尔（Henri Becquerel）通过让一张照相底片接触铀盐，发现了放射性。这张照相底片用黑纸包着，上面放着醋酸铀晶体。]
// FIG 1-3: 照片、印刷页 p.4、图题全文：In 1896 the French physical chemist Henri Becquerel discovered radioactivity by exposing a photographic plate to a uranium salt. The photographic plate was wrapped in black paper, and crystals of uranium acetate were laid on top.
// 图来源：扫描裁剪 p.4

#fig("1-4", image("/books/pssc-physics-2e/figures/fig1-4.png", width: 100%))[由此产生的曝光——就像这里复制的这一张——只可能来自盐中某种肉眼看不见却具有穿透力的辐射，因为光线从未被允许照到照相底片上。这里就是一个用简单手段取得重要基本成果的例子。]
// FIG 1-4: 照片、印刷页 p.4、图题全文：The resulting exposure, like the one reproduced here, could only result from some invisible yet penetrating emanations from the salt, since light was never permitted to strike the photographic plate. Here is an example of a simple means used to obtain an important fundamental result.
// 图来源：扫描裁剪 p.4

== 物理学的工具

物理学需要工具——各种各样的工具。和人类几乎所有活动一样，物理学家最关键的工具是他的头脑。其次，他需要语言，来向自己和他人说清楚他在想什么、做了什么，以及想做什么。数学可以被看作一种特殊的、极其清晰而灵活的、关于关系与数量的国际语言，也是他工具箱里的重要工具——而他自己的眼睛、耳朵和手，确实非常重要。他把这些视为收集世界事件信息的第一批仪器，而他正试图理解并驾驭这个世界。接着，为了辅助感官，并创造出他有时想要研究的特殊条件，他必须借助种类繁多的其他工具、仪器、机械或装置。

有时候，物理学的工具可以很简单。1896 年，亨利·贝克勒尔发现铀具有奇特的放射性，由此开创了被称为_核物理学_的分支，而他所用的设备只不过是一张用黑纸包住的照相底片和几颗特殊化学盐的晶体。1934 年，费米（Fermi）和他的同事在罗马发现了原子能的慢中子基础。他们使用的装置很简单——医院里的一份镭、一个大理石喷水盆里的水、几块银和镉，以及一台由装在小型显微镜上的薄金属箔片制成的仪器。沿着费米的工作继续前进，五年之后哈恩和斯特拉斯曼发现了铀的裂变。他们用的只是简单的化学设备和一个普通的盖革计数器。下一个谁会用简单的工具和一个真正出色的想法，开创一门科学分支？我们不知道，但这必定会发生。

有时候，物理学的工具又会变得异常复杂。装满仪器的卫星和空间探测器，是那些想要理解从外层空间落到地球上的粒子之雨、或理解那空间本身性质的物理学家的工具。位于加利福尼亚州伯克利的巨大 Bevatron 加速器（图 1-5），以及与之配套的液氢气泡室（图 1-6），是那些有兴趣研究以某种方式构成原子的微小粒子（图 1-7）的物理学家的工具。

// p.5
#fig("1-5", image("/books/pssc-physics-2e/figures/fig1-5.png", width: 100%))[加州大学劳伦斯辐射实验室的 Bevatron 加速器，是一件庞大而复杂工具的实例。右下角的人让人得以想见这台巨型加速器的尺寸。巨大的环形磁铁重量相当于一艘轮船，消耗的电力相当于一座小城。这件大型工具被用来获取有关某些粒子行为的证据，这些粒子太小，人类迄今制造出的任何设备都无法看到它们。（图片由加州大学劳伦斯辐射实验室提供。）]
// FIG 1-5: 照片、印刷页 p.5、图题全文：The bevatron at the University of California Lawrence Radiation Laboratory is an example of a large and complex tool. The man in the lower right gives an idea of the dimensions of this giant accelerator. The huge ring-shaped magnet weighs as much as a ship and requires as much power as a small town. This large tool is used in obtaining evidence of the behavior of particles too small to be seen with any device so far developed by man. (Courtesy: University of California Lawrence Radiation Laboratory.)
// 图来源：扫描裁剪 p.5

#fig("1-6", image("/books/pssc-physics-2e/figures/fig1-6.png", width: 100%))[这又是一件用来延伸我们感官的非常复杂的仪器。这台液氢气泡室用于使来自 Bevatron 加速器（图 1-5）的微小亚原子粒子所留下的径迹（图 1-7）变得可见。]
// FIG 1-6: 照片、印刷页 p.5、图题全文：Here again is a very complex instrument to extend our senses. This liquid-hydrogen bubble chamber is used to make visible trails (Fig. 1-7) of the tiny subatomic particles coming from the bevatron (Fig. 1-5).
// 图来源：扫描裁剪 p.5

#fig("1-7", image("/books/pssc-physics-2e/figures/fig1-7.png", width: 100%))[尽管用来产生这幅图像的仪器异常复杂（图 1-5 和图 1-6），最终的数据却是显示在照相底片上，其方式与贝克勒尔当年得到数据的情形（图 1-4）极为相似。]
// FIG 1-7: 照片、印刷页 p.5、图题全文：Even though the instruments used to produce this picture are wonderfully complex (Fig. 1-5 and 1-6), the final data appear on a photographic film in much the same way that Becquerel’s data appeared (Fig. 1-4).
// 图来源：扫描裁剪 p.5

// p.6
== 物理学的人物

设计和使用你刚才读到的那类设备的人，就是物理学家。当他们的本领主要体现在设计和实施实验上时，被称为实验物理学家；另一方面，当他们的专长主要在于运用数学解决物理问题时，则被称为理论物理学家。本杰明·富兰克林和玛丽·居里夫人是实验物理学家。艾萨克·牛顿和阿尔伯特·爱因斯坦是理论物理学家——或许是最伟大的理论物理学家。

在早期，无论是实验工具还是数学工具都很简单，以至于一个人就能熟练运用这两类工具。艾萨克·牛顿不仅做了用棱镜把阳光分解成各种颜色的激动人心的实验，而且实际上还为自己发明了一种最有用的数学形式——微积分。富兰克林除了发明并做了许多关键实验之外，还对电学理论作出了贡献。如今有些工具非常复杂，几乎没有物理学家能够多才多艺到精通所有工具。不过无论是理论家还是实验家，构筑物理学的人都是物理学家。

不过，大多数学习物理学基础的人并不会继续成为物理学家。许多人进入相关领域，如工程或其他科学，许多人则会完全离开科学。但无论你是否继续下去，你都能从物理学家讲述的自然故事中找到大量内容，帮助你理解我们所生活的这个不断变化、激动人心的世界。因为物理学就在新闻头条的背后，在创造新岗位的各种小玩意背后，也在每位公民必须面对的新问题背后。在学习这门不断成长的学科——人类历史上最重要的学科之一——的过程中，你将有机会滋养那份对世界的好奇心，正是它把我们人类与其他动物鲜明地区分开来；还有那种奇妙的_求知欲_，它能成为贯穿一生的深切满足。

=== 延伸阅读

这些推荐书目并不详尽，仅限于那些被认为特别有用、同时又容易找到的著作。

安德拉德（ANDRADE, E. N. DA C.），_《艾萨克·牛顿爵士》（Sir Isaac Newton）_。Doubleday Anchor，1958 年；Science Study Series，1965 年。一本简短、可读而权威的传记。

比特（BITTER, FRANCIS），_《磁体——一位物理学家的成长》（Magnets—The Education of a Physicist）_。Doubleday Anchor，1959 年；Science Study Series。一位现代科学家简短而有趣的自传。

费米（FERMI, LAURA），_《家庭中的原子》（Atoms in the Family）_。芝加哥大学出版社，1954 年。对恩里科·费米生平与工作的可读而有趣的叙述。

费米（FERMI, LAURA）与贝尔纳迪尼（BERNARDINI, GILBERTO），_《伽利略与科学革命》（Galileo and the Scientific Revolution）_。Basic Books，1961 年。一本非常可读的小传记。

泰勒（TAYLOR, F. SHERWOOD），_《科学与科学思想简史》（A Short History of Science and Scientific Thought）_。Norton，1949 年。本书提供了从古埃及人到今天，人类对周围物质世界观念的一般背景。
