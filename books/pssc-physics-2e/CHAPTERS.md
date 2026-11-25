# CHAPTERS — 原书结构与页码表

> 数据来源：原书 PDF 自带的 47 条书签（2026-11-12 用 `uv run --with pymupdf python` 提取），
> 印刷页码按 `scripts/render-pages.py` 的 `SEGMENTS` 换算。**书签标题是机器生成的，含大小写、
> 双空格等错误，只用于定位；正式章标题、节标题一律以扫描章首页／目录页逐字看图为准。**

- **说明（2026-11-25）**：本表是**原书**的印刷页码，用于对照扫描；数字版（成书 PDF）页码不同，最终成书页码以目录和书签为准（整书 951 页，第 1 章起于 PDF 第 15 页）。
- 印刷页 p.2–302 → PDF 页 = 印刷页 + 22；p.303–686 → PDF 页 = 印刷页 + 24。
- PDF 325–326 是不占印刷页码的彩色图版插页（18-A … 18-H），夹在 p.302 与 p.303 之间，属第 18 章。
- 印刷页 p.1 / 187 / 317 / 463 是 Part 扉页（对应 PDF 23 / 209 / 341 / 487）；上一章在前一页结束。
- 前置页（PDF 1–21，罗马页码 i–xvii）用 `--raw` 按 PDF 页序渲染。

## Part I — The Universe（扉页 p.1）

| 章 | 标题（书签，待扫描核对） | 印刷页范围 | 页数 |
|---|---|---|---|
| 1 | An Introduction to Physics | p.2–6 | 5 |
| 2 | Time and Measurement | p.7–21 | 15 |
| 3 | Space and Its Measures | p.22–39 | 18 |
| 4 | Functions and Scaling | p.40–53 | 14 |
| 5 | Motion Along a Straight-Line Path | p.54–81 | 28 |
| 6 | Motion in Space | p.82–104 | 23 |
| 7 | Mass and the Elements | p.105–124 | 20 |
| 8 | Atoms and Molecules | p.125–159 | 35 |
| 9 | The Nature of a Gas | p.160–177 | 18 |
| 10 | Measurement | p.178–186 | 9 |

## Part II — Optics and Waves（扉页 p.187）

| 章 | 标题（书签，待扫描核对） | 印刷页范围 | 页数 |
|---|---|---|---|
| 11 | How Light Behaves | p.188–199 | 12 |
| 12 | Reflection and Images | p.200–219 | 20 |
| 13 | Refraction | p.220–240 | 21 |
| 14 | The Particle Model of Light | p.241–253 | 13 |
| 15 | Introduction to Waves | p.254–267 | 14 |
| 16 | Waves and Light | p.268–281 | 14 |
| 17 | Interference | p.282–294 | 13 |
| 18 | Light Waves | p.295–316 | 22（含图版 18-A…18-H） |

## Part III — Mechanics（扉页 p.317）

| 章 | 标题（书签，待扫描核对） | 印刷页范围 | 页数 |
|---|---|---|---|
| 19 | Newton's Law of Motion | p.318–334 | 17 |
| 20 | Motion at the Earth's Surface | p.335–357 | 23 |
| 21 | Universal Gravitation and the Solar System | p.358–377 | 20 |
| 22 | Momentum and the Conservation of Momentum | p.378–401 | 24 |
| 23 | Work and Kinetic Energy | p.402–421 | 20 |
| 24 | Potential Energy | p.422–443 | 22 |
| 25 | Heat, Molecular Motion, and Conservation of Energy | p.444–462 | 19 |

## Part IV — Electricity and Atomic Structure（扉页 p.463）

| 章 | 标题（书签，待扫描核对） | 印刷页范围 | 页数 |
|---|---|---|---|
| 26 | Some Qualitative Facts About Electricity | p.464–482 | 19 |
| 27 | Coulomb's Law and the Elementary Electric Charge | p.483–505 | 23 |
| 28 | Energy and Motion of Charges in Electric Fields | p.506–527 | 22 |
| 29 | Electric Circuits | p.528–545 | 18 |
| 30 | The Magnetic Field | p.546–571 | 26 |
| 31 | Electromagnetic Induction and Electromagnetic Waves | p.572–593 | 22 |
| 32 | Exploring the Atom | p.594–611 | 18 |
| 33 | Photons and Matter Waves | p.612–637 | 26 |
| 34 | Quantum Systems and the Structure of Atoms | p.638–662 | 25 |

## 书末

| 部分 | 印刷页范围 |
|---|---|
| Appendix（Table of Trigonometric Functions / Physical Constants and Conversion Factors / Table of the Elements） | p.663–668 |
| Index | p.669–678 |
| Answers to Short Problems（只覆盖带 `*` 的 short problems） | p.679–686 |

## 分批录入进度

| 批次 | 范围 | 状态 |
|---|---|---|
| 第一批正文（6 个并行子 agent） | ch01 p.2–6（全章）、ch02 p.7–12、ch03 p.22–27、ch04 p.40–45、ch05 p.54–59、ch06 p.82–87（共 35 印刷页） | **已完成并接入整书**；逐章明细见 `CHECKLIST.md` |
| 第一批插图（6 个并行子 agent） | ch01–ch06 共 46 张：29 张 CeTZ 重绘 + 17 张灰度裁剪位图 | **已完成**，`#todofig` 清零；1 处 p.84 存疑标注待确认，见 `REVISIONS.md` 第五节 |
| 第二批正文（5 个并行子 agent） | ch02 p.13–21（补完整章）、ch03 p.28–39（补完整章）、ch04 p.46–53（补完整章）、ch05 p.60–70、ch06 p.88–99 | **已完成**，整书 105 页编译通过；新增 59 处 `#todofig` 待插图批次 |
| 第三批正文（6 个并行子 agent） | ch05 p.71–81（补完整章）、ch06 p.100–104（补完整章）、ch07 p.105–114、ch08 p.125–134、ch09 p.160–170、ch10 p.178–185（全章） | **已完成**，整书 151 页编译通过；负指数写法全库统一 `$10^(-N)$` |
| 第四批正文（6 个并行子 agent） | ch07 p.115–124（补完整章）、ch09 p.171–177（补完整章）、ch08 p.135–145、ch11 p.188–199（全章）、ch12 p.200–210、ch13 p.220–230 | **已完成**，整书 206 页编译通过 |
| 第五批正文（6 个并行子 agent；ch08 两次重派、笔记 1 次补写） | ch08 p.146–159（补完整章）、ch12 p.211–219（补完整章）、ch13 p.231–240（补完整章）、ch14 p.241–253（全章）、ch15 p.254–267（全章）、ch16 p.268–278 | **已完成**，整书 263 页编译通过；`notes/ch12-notes.md` 追加续录小节、`notes/ch14-notes.md` 由主会话复核补写 |
| 第六批正文（6 个并行子 agent） | ch16 p.279–281（补完整章）、ch17 p.282–294（全章）、ch18 p.295–305、ch19 p.318–327、ch20 p.335–347、ch21 p.358–367（共 60 印刷页） | **已完成并接入整书**；新增 `#part("Part III — Mechanics")`；彩色图版编号订正为 18-A…18-H |
| 第七批正文（6 个并行子 agent；ch22/ch19/ch21 因服务端错误重派或笔记补写） | ch18 p.306–314（补完整章；p.315 空白、p.316 扉页）、ch19 p.328–334（补完整章）、ch20 p.348–357（补完整章）、ch21 p.368–377（补完整章）、ch22 p.378–390、ch23 p.402–414（共 66 印刷页） | **已完成并接入整书**，373 页编译通过；扫描 PDF 重命名后全库引用已同步；ch19/ch21 笔记由主会话复核补写 |
| 第八批正文（6 个并行子 agent） | ch22 p.391–401（补完整章）、ch23 p.415–421（补完整章）、ch24 p.422–433、ch25 p.444–455、ch26 p.464–474、ch27 p.483–493（共 60 印刷页） | **已完成并接入整书**，427 页编译通过；新增 `#part("Part IV — Electricity and Atomic Structure")` |
| 第九批正文（6 个并行子 agent；ch26/ch27 服务端 500 但正文完整落地、笔记补写） | ch24 p.434–443（补完整章）、ch25 p.456–460（补完整章；p.461 空白、p.462 扉页）、ch26 p.475–482（补完整章）、ch27 p.494–505（补完整章）、ch28 p.506–517、ch29 p.528–537（共 58 印刷页） | **已完成并接入整书**，476 页编译通过；ch27 缺失的 Fig. 27-20/21 占位由主会话补建 |
| 第十批正文（6 个并行子 agent，全部一次成功） | ch28 p.518–527（补完整章）、ch29 p.538–545（补完整章）、ch30 p.546–558、ch31 p.572–583、ch32 p.594–603、ch33 p.612–623（共 65 印刷页） | **已完成并接入整书**，530 页编译通过 |
| 第十一批正文（6 个并行子 agent，全部一次成功；含书末附录） | ch30 p.559–571（补完整章）、ch31 p.584–593（补完整章）、ch32 p.604–611（补完整章）、ch33 p.624–637（补完整章）、ch34 p.638–650、Appendix p.663–668（共 73 印刷页） | **已完成并接入整书**，580 页编译通过；ch01–ch33 正文全章完结；附录 1,980 个三角值与 103 行元素表核对 0 不符 |
| 第十二批正文与书末（4 个并行子 agent；index 400 超时后续录、answers 400 超时后重派） | ch34 p.651–659（补完整章；p.660/662 空白、p.661 分隔页）、书末 Index p.669–678、Answers p.679–686、彩色图版 18-A…18-H（共 27 印刷页 + 8 图版） | **已完成并接入整书**，624 页编译通过；**全书 34 章正文与书末文字录入齐全**，仅余插图批次 |
| 后续（插图批次） | 704 处 `#todofig` 占位；p.611 五幅无编号肖像、answers 4 幅无编号图待确认编号方案 | 未开始 |

> 每批只录入指定印刷页段；未录入的页在 `CHECKLIST.md` 里明确登记，不得跳页补写。
