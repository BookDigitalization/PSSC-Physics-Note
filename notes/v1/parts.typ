// 各 Part 扉页与开篇图页、人物图版 —— 原书 PDF 23、208–209、340–341、486–487、595、635
// Part 扉页标题用不带编号的一级标题（进目录，不影响章号计数）。图片全是扫描页裁出的灰度 PNG。
// 人物图版（PDF 595 / 635）位于第 31 章前 / 第 33 章前，原书不印页码。
#import "lib.typ": *

#let _part(roman, zh, en, img, cap-en, cap-zh, w: 78%) = {
  pagebreak(weak: true)
  align(center)[
    #text(font: sans, size: 14pt, weight: "bold", fill: accent)[PART #roman]
    #v(0.3em)
    #heading(level: 1, numbering: none, outlined: true)[第#roman 部分　#zh]
    #text(font: sans, size: 18pt, weight: "bold")[#en]
  ]
  v(0.6cm)
  figure(image(img, width: w, height: 15cm, fit: "contain"), kind: "srcfig", supplement: none, numbering: none,
    caption: [#cap-zh])
}

#let part-1() = _part("I", "宇宙", "The Universe", "figures/part-1.png", "",
  [星系的核心。这张照片是用威尔逊山的 100 英寸望远镜拍的，显示仙女座大星系的中心区域；它是我们自己的银河系的姊妹星系。如果我们能把这样一个星系里发生的一切都观察清楚，并且一级一级地缩小尺度，直到能看见亚原子粒子，我们就会发现，物理学的全部原理都在其中得到了体现。],
  w: 80%)

#let part-2() = _part("II", "光学与波", "Optics and Waves", "figures/part-2.png", "",
  [水波的反射。水波打到障碍物上被反射回来，很像光被镜子反射。这种相似性提示我们：用波的模型来描述光也许是有用的。我们在研究波的行为时，也要用到绳和弹簧上的波。而且我们将发现，学到的这些东西，是理解原子结构的一把主要钥匙。])

#let part-3() = _part("III", "力学", "Mechanics", "figures/part-3.png", "",
  [一个弹跳小球的多次闪光照片。在力学的学习中，我们要研究大小从巨大的太阳和行星，经过像这个球一样的日常尺寸的物体，直到原子里的微小粒子的各种物体的运动。在这整个范围内，我们将发现少数几个基本观念，例如动量和能量，它们能使我们在任何尺度上都理解得更清楚。],
  w: 80%)

#let part-4() = _part("IV", "电学与原子结构", "Electricity and Atomic Structure", "figures/part-4.png", "",
  [带电导电板周围的电场，由绝缘液体中的草籽勾画出来。对电力场的研究，将帮助我们理解光的本性和把原子束缚在一起的力。],
  w: 80%)

// 人物图版：每人一幅像，图下为姓名；说明文字依原书顺序排在图版中。
#let _pic(path, name) = figure(image(path, width: 88%), kind: "srcfig", supplement: none, numbering: none,
  caption: text(font: sans, weight: "bold")[#name])
#let _para(body) = block(width: 100%, above: 0.6em, below: 0.6em)[#set par(first-line-indent: 0pt); #body]
#let _src(body) = block(width: 100%)[#set text(size: 8.5pt, fill: ink-soft); #set par(first-line-indent: 0pt); #body]

#let plates-4a() = {
  pagebreak(weak: true)
  set text(size: 9pt)
  set par(leading: 0.7em)
  grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 6pt,
    [
      #_pic("figures/plate-faraday.png", "迈克尔·法拉第（Michael Faraday）")
      #_para[*迈克尔·法拉第*（1791–1867）是电学的伟大开拓者之一。他的发现包括电磁感应和电解定律。他强调了电场与磁场这些观念的重要意义。]
      #_para[*詹姆斯·克拉克·麦克斯韦*（1831–1879）在法拉第工作的基础上建立了正式的电磁理论。他提出了这样的观念：变化的电通量产生的磁场，等价于电流产生的磁场。他的理论表明，电磁波的行为应当与光相似。]
      #_para[*海因里希·赫兹*（1857–1894）证实了今天称为无线电波的那种波的存在，这距麦克斯韦预言它们已有十七年。他用电火花产生这些波，并通过形成驻波显示了它们的波动性质。]
      #_para[*J. J. 汤姆孙*（1856–1940）对电磁理论作出了进一步的贡献，例如引入了电磁动量的观念。他确立了电子的存在，并指出它必定是一种带负电荷的粒子，其质量与最轻的原子相比也小得多。他指出，电子是一切原子的组成部分之一。]
      #_para[*欧内斯特·卢瑟福*（1871–1937）和他的学生所做的实验，确定了 α 粒子的本性。他随后用这些粒子探测原子的结构，建立了原子的核模型。]
    ],
    [
      #_pic("figures/plate-hertz.png", "海因里希·赫兹（Heinrich Hertz）")
      #_pic("figures/plate-thomson.png", "J. J. 汤姆孙（J. J. Thomson）")
    ],
    [
      #_pic("figures/plate-maxwell.png", "詹姆斯·克拉克·麦克斯韦（James Clerk Maxwell）")
    ],
    [
      #_pic("figures/plate-rutherford.png", "欧内斯特·卢瑟福（Ernest Rutherford）")
    ])
  _src[（法拉第、麦克斯韦和汤姆孙的像由英国新闻局提供。卢瑟福的像取自 _British Scientists of the Twentieth Century_，1952，Routledge & Kegan Paul Limited。赫兹的像由《化学教育杂志》（_Journal of Chemical Education_）提供。）]
}

#let plates-4b() = {
  pagebreak(weak: true)
  set text(size: 9pt)
  set par(leading: 0.7em)
  grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 6pt,
    [
      #_pic("figures/plate-compton.png", "阿瑟·H. 康普顿（Arthur H. Compton）")
      #_para[1900 年，*马克斯·普朗克*（1858–1947）提出：原子发射或吸收光时，它的能量状态按一个分立的量改变，这个量叫作能量子，与光的频率成正比。这一提议对二十世纪物理学的发展产生了深远的影响。]
      #_para[*阿尔伯特·爱因斯坦*（1879–1955）在这里是 26 岁，当时他在瑞士专利局当职员。正是在这个时期前后，他发表了一些最伟大的工作，例如他对光电效应的解释。]
      #_para[*尼尔斯·玻尔*（1885–1962）把光子和能量状态的观念用来理解原子的结构。他和他的学生处在现代量子观念发展的中心。]
      #_para[光被电子散射的康普顿效应，是 1923 年由*阿瑟·H. 康普顿*（1892–1962）预言的。他自己用 X 射线散射的测量证实了它。康普顿效应和爱因斯坦对光电效应的解释，为光的粒子本性提供了令人信服的证据。]
      #_para[*路易·德布罗意*（1892–#h(2.5em)）在 1923 年提出，电子有时表现出波的性质，波长与它们的动量成反比。不久之后，戴维孙和革末的实验证实了这个假设：他们用电子形成了衍射图样。]
    ],
    [
      #_pic("figures/plate-planck.png", "马克斯·普朗克（Max Planck）")
      #_pic("figures/plate-einstein.png", "阿尔伯特·爱因斯坦（Albert Einstein）")
    ],
    [
      #_pic("figures/plate-debroglie.png", "路易·德布罗意（Louis de Broglie）")
    ],
    [
      #_pic("figures/plate-bohr.png", "尼尔斯·玻尔（Niels Bohr）")
    ])
  _src[（爱因斯坦的像由洛特·雅各比（Lotte Jacobi）提供。普朗克和德布罗意的像：Wide World Photos。玻尔的像由丹麦皇家外交部提供。康普顿的像由华盛顿大学新闻局提供。）]
}
