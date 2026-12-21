#import "lib.typ": *
#import "parts.typ": *

#show: book.with(
  title: "物理学（PSSC 第二版）自学教材",
  subtitle: "第 1–34 章，附录、索引与短题答案",
)

#part-1()
#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#part-2()
#include "ch11.typ"
#include "ch12.typ"
#include "ch13.typ"
#include "ch14.typ"
#include "ch15.typ"
#include "ch16.typ"
#include "ch17.typ"
#include "ch18.typ"
#part-3()
#include "ch19.typ"
#include "ch20.typ"
#include "ch21.typ"
#include "ch22.typ"
#include "ch23.typ"
#include "ch24.typ"
#include "ch25.typ"
#part-4()
#include "ch26.typ"
#include "ch27.typ"
#include "ch28.typ"
#include "ch29.typ"
#include "ch30.typ"
#plates-4a()
#include "ch31.typ"
#include "ch32.typ"
#plates-4b()
#include "ch33.typ"
#include "ch34.typ"

#include "appendix.typ"

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[索引]
#[
  #set text(size: 8.5pt)
  #columns(3, gutter: 1em)[
    #include "index-1.typ"
    #include "index-2.typ"
  ]
]

#include "answers.typ"
