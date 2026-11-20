// PSSC Physics 自学教材 —— 共用样式与组件
// 字体：fonts/ 下的开源字体；编译需带 --font-path fonts --ignore-system-fonts

#let accent = rgb("#b4500f")      // 主色（橙棕）
#let accent-soft = rgb("#fbf1e8")
#let ink-soft = rgb("#555555")

#let serif = ("Libertinus Serif", "Noto Serif SC")
#let sans = ("Libertinus Serif", "Noto Sans SC")

// 页码、标题编号：章 "第 1 章"，节 "1-1"（连字符照原书）
#let sec-numbering(..nums) = {
  let n = nums.pos()
  if n.len() == 1 { [第 #n.at(0) 章] } else if n.len() == 2 { [#n.at(0)-#n.at(1)] }
}

#let _cjk = "[\\p{Han}\\u{3000}-\\u{303f}\\u{ff00}-\\u{ffef}\\u{2018}-\\u{201d}\\u{2014}]"

#let book(title: "", subtitle: "", cover: true, body) = {
  set document(title: title)
  set page(paper: "a4", margin: (x: 2.4cm, y: 2.4cm), numbering: "1",
    footer: context align(center, text(size: 9pt, fill: ink-soft, counter(page).display())))
  set text(font: serif, size: 11pt, lang: "zh", region: "cn")
  set par(justify: true, leading: 0.85em, first-line-indent: (amount: 2em, all: true), spacing: 0.9em)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  // 中文之间的源码换行不应变成空格（Typst 会把它渲染成可见空格）
  show regex(_cjk + " +" + _cjk): it => { let c = it.text.clusters(); c.first() + c.last() }
  show regex("[，。；：、？！）”] +"): it => it.text.clusters().first()
  set heading(numbering: sec-numbering)
  show heading: set text(font: sans, fill: accent)
  show heading: set par(first-line-indent: 0pt)
  show heading.where(level: 1): it => if it.numbering == none {
    text(size: 24pt, weight: "bold")[#it.body]
    v(0.8cm)
  } else {
    pagebreak(weak: true)
    counter(footnote).update(0)  // 脚注每章从 1 重新编号（原书用 * 号、每页重计，Typst 做不到每页重计）
    v(2cm)
    block(width: 100%, below: 1.2cm)[
      #text(size: 13pt, weight: "bold")[#counter(heading).display(sec-numbering)]
      #v(0.3em)
      #text(size: 24pt, weight: "bold")[#it.body]
      #v(0.4em)
      #line(length: 100%, stroke: 1.2pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.6em, below: 0.9em)[
    #text(size: 14pt, weight: "bold")[#if it.numbering != none [#counter(heading).display(sec-numbering)#h(0.6em)]#it.body]
  ]
  show figure.caption: set text(size: 9.5pt)
  show figure.caption: set par(justify: false, first-line-indent: 0pt)
  show figure: set block(above: 1.4em, below: 1.4em)
  show figure.where(kind: "srctable"): set figure.caption(position: top)

  // 封面
  if cover {
  align(center + horizon)[
    #text(font: sans, size: 28pt, weight: "bold", fill: accent)[#title]
    #v(0.8em)
    #text(font: sans, size: 14pt)[#subtitle]
    #v(2em)
    #text(size: 10pt, fill: ink-soft)[非官方的自学改写本。依据 PSSC《Physics, Second Edition》（D. C. Heath, 1965）整理，\ 与原出版社无关；与原书有出入之处，以原书为准。]
  ]
  pagebreak()
  heading(numbering: none, outlined: false)[目录]
  outline(title: none, depth: 2)
  }
  body
}

// 原书插图：编号照原书（用连字符），图号自动出现在图题前。
// 用法：#fig("1-1", "figures/fig-1-1.png")[图题]
#let fig(tag, path, width: 100%, body) = {
  let content = if type(path) == str { image(path, width: width) } else { path }
  [#figure(content, caption: body, kind: "srcfig",
    supplement: [图], numbering: _ => tag)#label("fig-" + tag)]
}

// 栏目框
#let _box(title, color, body) = block(width: 100%, breakable: true, inset: (x: 12pt, y: 10pt),
  fill: color.lighten(88%), stroke: (left: 3pt + color), radius: (right: 3pt))[
  #set par(first-line-indent: 0pt, justify: true)
  #block(sticky: true, below: 0.2em, text(font: sans, weight: "bold", fill: color, size: 10.5pt)[#title])
  #body
]
#let route(body) = _box("本章路线", accent, body)          // 章首：问题与学习路线
#let keypoints(body) = _box("要点回顾", rgb("#2b6a99"), body)
#let note(title: "补充说明", body) = _box(title, rgb("#5a7d3a"), body)   // 非原书内容的补充，必须用它标明
#let selftest(body) = _box("自测题", rgb("#7a4a8a"), body)

// ---- 以下为第 2 章起新增的组件 ----

// 原书有编号的公式：显示原书编号并登记标签（引用写 @eq:2-3）。补充推导不要用它，直接写 $ ... $（无编号）。
#let srceq(tag, body) = [#math.equation(block: true, numbering: _ => [(#tag)], body)#label("eq:" + tag)]

// 原书表格：编号用 章-序号（原书写 TABLE 1 的，按所在章写成 章-1）。引用写 @tab:2-1
#let tbl(tag, cap, body) = [#figure(body, caption: cap, kind: "srctable", supplement: [表],
  numbering: _ => tag, placement: none)#label("tab:" + tag)]

// 原书 FOR HOME, DESK, AND LAB 栏目
#let labbox(body) = _box("家庭、桌面与实验室活动", rgb("#8a6d1a"), body)
// 例题（原书例题或补充例题；补充的请在 title 里写明"补充"）
#let example(title: "例题", body) = _box(title, rgb("#2f7f7a"), body)
// 补充推导：原书省略的中间步骤，必须用此框，且框内公式不编号
#let derive(title: "补充推导", body) = _box(title, rgb("#9a3b3b"), body)
// 识别不清的内容：黄底标出，并在 TODO 清单里报告
#let unclear(body) = highlight(fill: yellow.lighten(40%), body)

// 章首计数设置：#chapter-start(N) 之后写 = 章名
#let chapter-start(n) = counter(heading).update(n - 1)

// 矢量记号：粗体字母上加箭头（原书用粗体加半箭头）。用法：$vect(F)$、$vect(F)_1$；大小写 $F$ 表示大小。
#let vect(x) = math.bold(math.arrow(x))

// 章末习题条目：编号照原书；star: true 表示原书标 * 的短题
#let prob(n, body, star: false) = block(width: 100%, above: 0.9em, below: 0.9em,
  grid(columns: (2.6em, 1fr), column-gutter: 0.3em,
    align(right)[#n#if star [\*]], [#set par(first-line-indent: 0pt); #body]))

// ---- 由各章局部包装并回 ----

// 不可跨页的补充推导/补充说明框（避免标题孤悬页底）
#let dv(title: "补充推导", body) = block(breakable: false, derive(title: title, body))
#let nt(title: "补充说明", body) = block(breakable: false, note(title: title, body))

// 彩色图版：仿 fig，但前缀为“图版”。用法：#plate("18-A", "figures/plate-18-A.png")[图题]
#let plate(tag, path, body, width: 80%) = {
  [#figure(image(path, width: width), caption: body, kind: "srcplate",
    supplement: [图], numbering: _ => tag)#label("plate-" + tag)]
}

// 原书正文中的方框（非补充内容）。默认左侧灰线；framed: true 为原书的整框（黑边、标题居中）。
// note: 标题后的出处说明（如“原书框，p.510”），不加粗。
#let srcbox(title, body, framed: false, note: none) = block(width: 100%, breakable: true, inset: (x: 12pt, y: 10pt),
  stroke: if framed { 0.8pt + black } else { (left: 2pt + luma(150)) })[
  #set par(first-line-indent: 0pt, justify: framed)
  #let t = [#text(font: sans, weight: "bold")[#title]#if note != none [（#note）]]
  #if framed { align(center, t) } else { t }
  #v(0.3em)
  #body
]
