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
#include "/books/pssc-physics-2e/chapters/ch28.typ"
#include "/books/pssc-physics-2e/chapters/ch29.typ"
#include "/books/pssc-physics-2e/chapters/ch30.typ"
#include "/books/pssc-physics-2e/chapters/ch31.typ"
#include "/books/pssc-physics-2e/chapters/ch32.typ"
#include "/books/pssc-physics-2e/chapters/ch33.typ"
#include "/books/pssc-physics-2e/chapters/ch34.typ"

#include "/books/pssc-physics-2e/back-matter/appendix.typ"

// 后续批次：ch30–ch33 全章完结；ch34 p.651–662（p.650 末句 "…the standing" 断句，
// p.651 起接 "wave as a pattern of oscillation…"，并补 Fig. 34-8 占位）；
// 图版插页 18-A…18-H，书末 Index（p.669–678）与 Answers to Short Problems（p.679–686）。
// back matter 的一级标题不编号，照原书写全称。
