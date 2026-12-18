// 简体中文数字版共用样式：复用英文版 series.typ 的组件与配色，
// 只把 book.with 的语言、标题、版权改为中文，并指定 Noto CJK 字体。
// 各中文分册 main.typ 用 `#import "/common/series-zh.typ": *` 后 `#show: series-zh`。
// 组件（plainfig / exercise / short-problem / answers / sidebar / unclear /
// dnote / fig-canvas / part / chapter）复用英文版；fig / plate / todofig 因图题
// 前缀需译为中文（T3 决策）而在本文件末尾覆写。
#import "/common/series.typ": *
#import "@preview/orange-book:0.7.1": book, part, chapter

// 中文正文衬线、标题无衬线；西文与公式回落到 Typst 内置字体。
#let zh-serif = "Noto Serif SC"
#let zh-sans = "Noto Sans SC"
#let western-serif = "New Computer Modern"
#let math-font = "New Computer Modern Math"

// 中文版封装：与英文版 series() 同构，仅语言/文案/字体不同。
#let series-zh(doc) = {
  show: book.with(
    title: "物理学",
    subtitle: "第二版 — 非官方数字重排版",
    author: "物理科学研究委员会",
    lang: "zh",
    main-color: main-color,
    supplement-chapter: "章",
    supplement-part: "部分",
    part-style: 0,
    outline-depth: 2,
    outline-small-depth: 1,
    lowercase-references: false,
    copyright: [
      PSSC《物理学》第二版（D. C. Heath and Company, 1965）非官方数字重排版的简体中文翻译。
      非原出版社官方版本。原书扫描件不随本版发布。
    ],
  )
  // PDF 元数据：明确这是非官方数字重排版（AGENTS.md「质量要求」）
  set document(title: "物理学（第二版）— PSSC 物理学非官方数字重排版简体中文版", author: "Physical Science Study Committee (original); 数字重排版与翻译")
  // 与英文版一致：每页脚注计数器清零、行间公式不编号、三级标题不编号不进目录。
  set page(background: counter(footnote).update(0))
  show heading.where(level: 2): set heading(numbering: section-numbering)
  show heading.where(level: 3): set heading(numbering: none, outlined: false)
  show heading.where(level: 4): set heading(numbering: none, outlined: false)
  show math.equation.where(block: true): set math.equation(numbering: none)
  // 中文字体与公式字体：正文中文用 Noto Serif SC，西文/数学回落到内置字体。
  set text(font: (zh-serif, western-serif), lang: "zh", region: "CN")
  show heading: set text(font: (zh-sans, western-serif), lang: "zh", region: "CN")
  show math.equation: set text(font: math-font)
  doc
}

// 中文版覆写图题前缀（英文版 series.typ 为 Fig./Plate）。
// 图号仍照原书（连字符不改），只把 supplement 与 caption 前缀译为中文（T3 负责人确认）。
#let fig(no, body, caption) = {
  figure(
    body,
    caption: [#text(weight: "bold")[图 #no]  #caption],
    supplement: [图 #no],
    numbering: none,
    outlined: false,
  )
}
#let plate(no, body, caption) = {
  figure(
    body,
    caption: [#text(weight: "bold")[图版 #no]  #caption],
    supplement: [图版 #no],
    numbering: none,
    outlined: false,
  )
}
#let todofig(no, caption) = {
  figure(
    block(
      fill: note-color.lighten(55%),
      width: 100%,
      inset: 12pt,
      radius: 3pt,
      stroke: 1pt + accent-color,
    )[#text(fill: accent-color, weight: "bold")[图 #no] — 插图待重绘],
    caption: caption,
    supplement: [图 #no],
    numbering: none,
    outlined: false,
  )
}
