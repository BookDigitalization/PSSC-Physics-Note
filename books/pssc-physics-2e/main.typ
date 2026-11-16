// PSSC Physics, Second Edition — 数字重排版主文件
// 模板与共用样式集中在 /common/series.typ；此处只组织内容。
#import "/common/series.typ": *

#show: series

// 第一批（2026-11-12）：Part I 的 ch01–ch06 开头页段。
// 各章文件自带 `#import "/common/series.typ": *`（#include 不继承外层 import）。
#part("Part I — The Universe")

#include "/books/pssc-physics-2e/chapters/ch01.typ"
#include "/books/pssc-physics-2e/chapters/ch02.typ"
#include "/books/pssc-physics-2e/chapters/ch03.typ"
#include "/books/pssc-physics-2e/chapters/ch04.typ"
#include "/books/pssc-physics-2e/chapters/ch05.typ"
#include "/books/pssc-physics-2e/chapters/ch06.typ"
#include "/books/pssc-physics-2e/chapters/ch07.typ"
#include "/books/pssc-physics-2e/chapters/ch08.typ"
#include "/books/pssc-physics-2e/chapters/ch09.typ"
#include "/books/pssc-physics-2e/chapters/ch10.typ"

#part("Part II — Optics and Waves")

#include "/books/pssc-physics-2e/chapters/ch11.typ"
#include "/books/pssc-physics-2e/chapters/ch12.typ"
#include "/books/pssc-physics-2e/chapters/ch13.typ"
#include "/books/pssc-physics-2e/chapters/ch14.typ"
#include "/books/pssc-physics-2e/chapters/ch15.typ"
#include "/books/pssc-physics-2e/chapters/ch16.typ"
#include "/books/pssc-physics-2e/chapters/ch17.typ"
#include "/books/pssc-physics-2e/chapters/ch18.typ"

#part("Part III — Mechanics")

#include "/books/pssc-physics-2e/chapters/ch19.typ"
#include "/books/pssc-physics-2e/chapters/ch20.typ"
#include "/books/pssc-physics-2e/chapters/ch21.typ"
#include "/books/pssc-physics-2e/chapters/ch22.typ"
#include "/books/pssc-physics-2e/chapters/ch23.typ"

// 后续批次：ch22 p.391–401（p.391 顶部是 Fig. 22-18 整幅图，从其图注接续）、
// ch23 p.415–421（p.414 末句 "but observation shows" 断句，p.415 起续）、ch24–ch25、
// #part("Part IV — Electricity and Atomic Structure")、
// #part("Part IV — Electricity and Atomic Structure")、
// ch26–ch34，最后 back matter（Appendix / Index / Answers to Short Problems）。
// back matter 的一级标题不编号，照原书写全称。
