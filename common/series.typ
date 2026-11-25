// 全项目共用样式：orange-book 彩色现代教材模板 + 自定义组件。
// 各书 main.typ 用 `#import "/common/series.typ": *` 后 `#show: series`，
// 不得直接 import 模板，也不得在章文件里硬编码颜色。
// part / chapter 由本模块 re-export，main.typ 直接用 `#part("...")`。
#import "@preview/orange-book:0.7.1": book, part, chapter

// 配色集中在此。
#let main-color = rgb("#E8622C")
#let accent-color = rgb("#1F6F8B")
#let note-color = rgb("#FFE58F")

// 原书节号是 `2-3`，模板默认编号是 `2.3`。
// 带 heading.where(level: 2) 的 show-set 比模板内部的通用 set 更具体，故能覆盖。
#let section-numbering = (..nums) => numbering("1-1", ..nums.pos())

// 书末 Appendix / Index / Answers 用的页眉：这些一级标题无章号，不能沿用模板按章号取的页眉
// （否则显示上一章残留的 "Chapter 34." / "34.7"）。标题取最近的一级标题；章首页不显示页眉。
#let back-header = context {
  set text(size: 9pt)
  let n = counter(page).at(here()).first()
  if query(heading.where(level: 1)).any(it => it.location().page() == n) { return }
  let before = query(selector(heading.where(level: 1)).before(here()))
  if before == () { return }
  let ttl = before.last().body
  box(width: 100%, inset: (bottom: 5pt), stroke: (bottom: 0.5pt))[
    #set par(justify: false)
    #if calc.odd(n) [#ttl #h(1fr) #n] else [#n #h(1fr) #ttl]
  ]
}

#let series(doc) = {
  show: book.with(
    title: "Physics",
    subtitle: "Second Edition — Unofficial Digital Reset",
    author: "Physical Science Study Committee",
    lang: "en",
    main-color: main-color,
    supplement-chapter: "Chapter",
    supplement-part: "Part",
    part-style: 0,
    outline-depth: 2,
    outline-small-depth: 1,
    lowercase-references: false,
    copyright: [
      Unofficial digital reset of PSSC Physics, Second Edition (D. C. Heath and Company, 1965).
      Not an official edition of the original publisher.
    ],
  )
  // PDF 元数据：明确这是非官方数字重排版（CLAUDE.md「质量要求」）
  set document(title: "Physics, Second Edition — Unofficial Digital Reset of the PSSC Physics (1965)", author: "Physical Science Study Committee (original); digital reset")
  // 原书脚注每页从 * 重新计起；符号序列在序号 >6 时会重复符号（¶¶¶¶），故每页清零脚注计数器。
  set page(background: counter(footnote).update(0))
  // 原书行间公式无编号；模板默认给 block equation 编号 (1.1)，在此关闭。
  // `=== 小标题` 不编号（模板默认会生成 1.2.1）。
  show heading.where(level: 2): set heading(numbering: section-numbering)
  show heading.where(level: 3): set heading(numbering: none, outlined: false)
  show heading.where(level: 4): set heading(numbering: none, outlined: false)
  show math.equation.where(block: true): set math.equation(numbering: none)
  doc
}

// 注意：orange-book 总会生成插图目录，且目录项假设 figure 有 numbering。
// 本项目图号照原书（Fig. 2-1），故 numbering: none，并必须 outlined: false，
// 否则模板的 my-outline-sec 会在 prefix() 上报错。

// 编号插图；no 写原书图号（如 "2-1"）。
// numbering: none 时模板不显示 supplement，所以图号写进 caption，统一成 "Fig. 2-1 图题"。
// 章文件传入的 caption 不要再自带 "2-1 " 之类的编号前缀（原书图注里若有，录入时去掉并登记）。
#let fig(no, body, caption) = {
  figure(
    body,
    caption: [#text(weight: "bold")[Fig. #no]  #caption],
    supplement: [Fig. #no],
    numbering: none,
    outlined: false,
  )
}

// 彩色图版插页（18-A … 18-G），不占原书印刷页码。
#let plate(no, body, caption) = {
  figure(
    body,
    caption: [#text(weight: "bold")[Plate #no]  #caption],
    supplement: [Plate #no],
    numbering: none,
    outlined: false,
  )
}

// 插图待重绘占位：保留原书图号与图题，供专门的插图批次替换。
// 章文件里写 `#todofig("2-1")[Caption]`；just todo 会把 todofig 列为遗留项。
#let todofig(no, caption) = {
  figure(
    block(
      fill: note-color.lighten(55%),
      width: 100%,
      inset: 12pt,
      radius: 3pt,
      stroke: 1pt + accent-color,
    )[#text(fill: accent-color, weight: "bold")[Fig. #no] — illustration pending redraw],
    caption: caption,
    supplement: [Fig. #no],
    numbering: none,
    outlined: false,
  )
}

// 不编号的小图，可多幅并排：#plainfig((图, [(第 4 题)]), …)
#let plainfig(..items) = {
  let cells = items.pos().map(it => {
    let (pic, cap) = it
    align(center)[#block(width: 100%)[#pic \ #cap]]
  })
  grid(columns: range(cells.len()).map(_ => 1fr), ..cells)
}

// 章末习题；带 * 的 short problem 用 short-problem，书末答案用 answers。
#let exercise(chapter, body) = {
  block(fill: main-color.lighten(88%), inset: 10pt, radius: 3pt, width: 100%)[
    *Problems — Chapter #chapter*
    #body
  ]
}

#let short-problem(section, body) = {
  block(fill: accent-color.lighten(88%), inset: 8pt, radius: 3pt, width: 100%)[
    \* #body
  ]
}

#let answers(section, body) = {
  block(inset: 8pt, width: 100%)[
    *Answers to Short Problems — §#section*
    #body
  ]
}

// 现代教材的彩色栏目框（FOR HOME, DESK, AND LAB 等）。
#let sidebar(body) = {
  block(fill: accent-color.lighten(85%), inset: 10pt, radius: 3pt, width: 100%)[#body]
}

// 识别不清的字：黄底标出。
#let unclear(guess) = {
  box(fill: note-color, inset: (x: 2pt, y: 1pt))[#guess]
}

// 数字版注（脚注）。
#let dnote(body) = {
  footnote[Digital edition note: #body]
}

// ---- CeTZ 插图画布（插图批次启用，2026-11-12）----
// 统一版本：@preview/cetz:0.4.2（本机已缓存，Typst 0.15.1 兼容）。
// 图文件只 import 本模块导出的样式常量与 fig-canvas，不得另定颜色／线宽／字号。
#import "@preview/cetz:0.4.2" as cetz

#let fig-ink = black
#let fig-stroke = 0.7pt
#let fig-thin-stroke = 0.35pt
#let fig-font-size = 8pt
#let fig-label = (size: fig-font-size, fill: fig-ink)

// 抽象坐标画布：x ∈ [0, w]，y ∈ [0, h]（y 向上，CeTZ 原生方向）。
// width 可为 ratio（如 100%）或长度；画布按 width/w 自动缩放，图内文字仍是真文字。
// 用法见 .claude/skills/digitize-book/figures.md。
#let fig-canvas(w, h, width: 100%, body) = {
  layout(size => {
    let total = if type(width) == ratio { size.width * width } else { width }
    cetz.canvas(length: total / w, body)
  })
}

// 兼容旧称：px-canvas 现在等价于 fig-canvas（坐标改为抽象单位，不再要求量原书像素）。
#let px-canvas = fig-canvas
