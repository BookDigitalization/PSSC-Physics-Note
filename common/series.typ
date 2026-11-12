// 全项目共用样式：orange-book 彩色现代教材模板 + 自定义组件。
// 各书 main.typ 用 `#import "/common/series.typ": *` 后 `#show: series`，
// 不得直接 import 模板，也不得在章文件里硬编码颜色。
#import "@preview/orange-book:0.7.1": book

// 配色集中在此。
#let main-color = rgb("#E8622C")
#let accent-color = rgb("#1F6F8B")
#let note-color = rgb("#FFE58F")

#let series(doc) = {
  show: book.with(
    title: "Physics",
    subtitle: "Second Edition — Physical Science Study Committee",
    author: "Physical Science Study Committee",
    lang: "en",
    main-color: main-color,
    supplement-chapter: "Chapter",
    supplement-part: "Part",
    part-style: 0,
    lowercase-references: false,
    copyright: [
      Unofficial digital reset of PSSC Physics, Second Edition (D. C. Heath and Company, 1965).
      Not an official edition of the original publisher.
    ],
  )
  doc
}

// 编号插图；no 写原书图号（如 "2-1"）。
#let fig(no, body, caption) = {
  figure(body, caption: caption, supplement: [Fig. #no], numbering: none)
}

// 彩色图版插页（18-A … 18-G），不占原书印刷页码。
#let plate(no, body, caption) = {
  figure(body, caption: caption, supplement: [Plate #no], numbering: none)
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
  footnote[数字版注：#body]
}

// px-canvas（CeTZ 像素坐标画布）在首次重绘插图时接入 cetz 后实现。
// 接口：#px-canvas(w, h, origin: …, width: …, (p, u) => { import cetz.draw: *; … })
