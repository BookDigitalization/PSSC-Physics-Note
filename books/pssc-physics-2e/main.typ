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
#include "/books/pssc-physics-2e/chapters/ch24.typ"
#include "/books/pssc-physics-2e/chapters/ch25.typ"

#part("Part IV — Electricity and Atomic Structure")

#include "/books/pssc-physics-2e/chapters/ch26.typ"
#include "/books/pssc-physics-2e/chapters/ch27.typ"

// 后续批次：ch24 p.434–443（p.433 末句 "…between the earth M and a satellite m" 断句）、
// ch25 p.456–462（p.456 起新节 25-7 Conservation of Energy）、ch26 p.475–482、
// ch27 p.494–505（p.493 末句 "As we haul the" 断句）、ch28–ch34，
// 图版插页 18-A…18-H，最后 back matter（Appendix / Index / Answers to Short Problems）。
// back matter 的一级标题不编号，照原书写全称。
