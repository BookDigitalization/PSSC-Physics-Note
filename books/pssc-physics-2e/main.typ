// PSSC Physics, Second Edition — 数字重排版主文件
// 模板与共用样式集中在 /common/series.typ；此处只组织内容。
#import "/common/series.typ": *

#show: series

// front matter 与目录由 orange-book 生成。
// Part 分隔页与章文件按录入进度逐章加入，例如：
//   #part[Part I — The Universe]
//   #include "/books/pssc-physics-2e/chapters/ch02.typ"
// back matter（Appendix / Index / Answers to Short Problems）放 back-matter/ 下，
// 整书拼好后再加入，这些一级标题不编号，照原书写全称。
#include "/books/pssc-physics-2e/chapters/ch01.typ"
