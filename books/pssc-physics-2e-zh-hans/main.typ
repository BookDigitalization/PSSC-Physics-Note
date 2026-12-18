// PSSC《物理学》第二版 — 简体中文数字重排版主文件
// 中文共用样式集中在 /common/series-zh.typ；此处只组织内容。
// 翻译约定：底本为英文数字版 books/pssc-physics-2e/ 对应章；
// 图内英文标注保留，正文/图题/栏目框译为中文；风格为通顺汉化意译。
// 各章文件自带 `#import "/common/series-zh.typ": *`（#include 不继承外层 import）。
#import "/common/series-zh.typ": *

#show: series-zh

#part("第一部分 — 宇宙")

#include "/books/pssc-physics-2e-zh-hans/chapters/ch01.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch02.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch03.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch04.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch05.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch06.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch07.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch08.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch09.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch10.typ"

#part("第二部分 — 光学与波")

#include "/books/pssc-physics-2e-zh-hans/chapters/ch11.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch12.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch13.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch14.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch15.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch16.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch17.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch18.typ"

#part("第三部分 — 力学")

#include "/books/pssc-physics-2e-zh-hans/chapters/ch19.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch20.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch21.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch22.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch23.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch24.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch25.typ"

#part("第四部分 — 电学与原子结构")

#include "/books/pssc-physics-2e-zh-hans/chapters/ch26.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch27.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch28.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch29.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch30.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch31.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch32.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch33.typ"
#include "/books/pssc-physics-2e-zh-hans/chapters/ch34.typ"

// 后置部分：标题计数器清零并改用书末页眉（与英文版一致）。
#counter(heading).update(0)
#set page(header: back-header)

#include "/books/pssc-physics-2e-zh-hans/back-matter/appendix.typ"
#include "/books/pssc-physics-2e-zh-hans/back-matter/index.typ"
#include "/books/pssc-physics-2e-zh-hans/back-matter/answers.typ"
