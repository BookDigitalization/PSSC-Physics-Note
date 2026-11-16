# ch30 录入笔记 — 第 30 批次前半（录入员）

批次：ch30 p.546–558（全章 p.546–571 的前 13 页）；p.559–571 留给下一批。
代号：new-ch30a

## 1. 完成页范围与逐页看图记录

新建 `books/pssc-physics-2e/chapters/ch30.typ`（章 `The Magnetic Field`，§30-1 至 §30-7 前半）。逐页以 ViewImage 查看 200 dpi 整页图（`build/agents/new-ch30a/pages/p0546.png…p0558.png`），全部 13 页均确实看过：

| 印刷页 | 内容 | 备注 |
|---|---|---|
| p.546 | 章首导入段 + §30-1 The Magnetic Needle | 脚注 1（north pole "approximately"，450 dpi 放大核对） |
| p.547 | Fig 30-1/30-2/30-3，§30-2 Magnetic Fields of Magnets and Currents | |
| p.548 | Oersted、Rowland 实验，磁感线描述 | "Using neutrons as the compass needles" 经 500 dpi 放大确认系原书原文，照录 |
| p.549 | 整页 Fig 30-5（铁屑照片 a–e） | 图题出处 `[(e) From "Textbook of Physics," …]` 400 dpi 放大核对 |
| p.550 | Fig 30-6/30-7/30-8，§30-3 The Vector Addition of Magnetic Fields | 脚注 2（转动书本反例，450 dpi 放大核对） |
| p.551 | Fig 30-9（通栏）、Fig 30-10 | 角度列表 "30°, 45°, 60°;" 经 450 dpi 放大核对为逗号 |
| p.552 | Fig 30-11（通栏）、Fig 30-12，§30-4 Forces on Currents…（章内长标题带 — 破折号） | |
| p.553 | Fig 30-13（通栏），定则 (i)(ii)，B⊥ 首次出现 | "straight out from the palm of your hand" 斜体与分号经 500 dpi 放大核对 |
| p.554 | Fig 30-14，F = (const.)IlB⊥、F = IlB⊥、单位定义、gauss | 脚注 3（Gauss，2π cm / 10 amperes，450 dpi 放大核对）；单位分式 (1 newton)/((1 ampere)(1 meter)) 放大核对 |
| p.555 | §30-5 Meters and Motors，(a) Moving-Coil Ammeters，Fig 30-15/30-16/30-17 | BIl、−BIl、B⊥Iw 经 450 dpi 放大核对 |
| p.556 | (b) D.C. Motors，§30-6 Forces on Moving Charged Particles in a Magnetic Field，Fig 30-18 | |
| p.557 | F1 推导：I、F1 多行公式，F = nF1 = qvB⊥，Fig 30-19/30-20 | 公式逐字 450 dpi 放大核对 |
| p.558 | 质子动量与半径算例，§30-7 Using Magnetic Fields to Measure the Masses of Charged Particles，Fig 30-21 | mv = 2.2×10⁻²² kg-m/sec（堆叠分式、句号）经 500 dpi 放大核对 |

改动文件：仅 `chapters/ch30.typ`（新建）、本笔记、`build/agents/new-ch30a/`（main.typ、out.pdf、c-5…c-13.png、pages/、zoom/）。

## 2. #unclear / 不确定处

- 无 `#unclear`。13 页正文与公式均能看清并已放大核对关键处。

## 3. todofig 清单（21 处，全部在图出现页就近放置）

30-1（p.547 照片）、30-2（p.547 线条图）、30-3（p.547 照片 a,b）、30-4（p.548 照片）、30-5（p.549 整页照片×5）、30-6（p.550 线条图 a,b）、30-7（p.550 线条图 a,b,c）、30-8（p.550 照片）、30-9（p.551 线条图 a,b 通栏）、30-10（p.551 线条图）、30-11（p.552 线条图 a,b 通栏）、30-12（p.552 照片）、30-13（p.553 照片通栏）、30-14（p.554 线条图）、30-15（p.555 线条图）、30-16（p.555 照片 a,b）、30-17（p.555 照片）、30-18（p.556 照片 a,b）、30-19（p.557 线条图）、30-20（p.557 线条图）、30-21（p.558 线条图通栏）。每处均带 `// FIG 30-N: 类型、印刷页、图题全文` 注释；图题中的斜体量（F、B、B⊥、v、l、t、BIl 等）在 caption 里用 Typst 数学还原。

特别说明：
- Fig 30-12 图题原书为两段（Helmholtz coils 括注 + "Because the current runs…" 一段），todofig caption 内合并为连续文字，`// FIG` 注释里以 `/` 标出原分段位置，插图批次替换时注意保留两段结构。
- Fig 30-5 出处括号原书作 `[(e) From "Textbook of Physics," R. Kronig, Ed., Pergamon Press, Inc., 1959.]`，照录。

## 4. 疑似原书错误 / 存疑表述

- p.548 "Using neutrons as the compass needles, we can explore the inside of a permanent magnet."：以中子作"罗盘针"探测磁铁内部的表述，500 dpi 放大确认为原书原文，照录，不算错误（应指中子散射类手段）。
- p.553 "Then the force on the current is in the direction pointing straight out from the palm of your hand; the force is in the direction in which you would push with your hand (Fig. 30-13)."：同一意思用两个分句重复表述且以分号相连，放大核对为原书原文，照录。
- 其余未见数字、公式、单位异常。

## 5. 表外写法（TERMINOLOGY 未登记的新情况）

- 半角分数 ½°：原书作 63½°（图题与正文各一次），按数学 `$63 1/2 degree$` 录入。
- 负指数全用 `$10^(-N)$` 括号形式（`10^(-4)`、`10^(-21)`、`10^(-22)`、`10^(-27)`、`10^(-2)`）。
- 行内斜杠分式用 `\/` 转义（`t = l\/v`、`N(1 "elem. ch.")\/t`、`r = m v \/ q B_perp`、`1\/2 m v^2`、`"m\/sec"`）；行间堆叠分式用 `/` 与 `frac`。
- 矢量记号沿用 ch29 口径 `$arrow(bold(B))$`，垂直分量下标 `$B_perp$`（原书 B⊥）。
- 单位分式 `("1 newton")/(("1 ampere")("1 meter"))` 中数字带引号写成文本。

## 6. 单章编译结果

`build/agents/new-ch30a/main.typ`（counter 更新 29）+ ch30.typ：
`typst compile … --root . --font-path fonts --ignore-system-fonts` — **无错误、无警告**（exit 0，无输出）。
导出 `--pages 5-13 --ppi 100` PNG 逐页目测：正文、公式、脚注、图占位均正常；`63½°`、`10^(-4)`、堆叠分式、B⊥ 下标渲染正确。已知模板限制（页眉 `30.2` 点号）与本章无关，不处理。

## 7. 障碍

- Git Bash 偶发 `add_item` 崩溃一次，按预案改用 PowerShell 执行 `uv run` / `typst compile`，无影响。
- MuPDF `unknown keyword: 'Qq'` 警告照旧出现，图像正常，忽略。
- p.549 整页图 + p.550/p.552 左栏纯图页在数字版中图占位与正文顺序会有版面重排（内容顺序不变）。

## 8. 停点（下一批接续）

下一批从 **p.559** 接续。p.558 末句止于 §30-7 第三段中部：
"The measurement of momentum by deflecting a beam of particles in a magnetic field is basically the same measurement that we made at the end of the last section. There we used the"
→ p.559 应从该句的后续文字（"…There we used the" 之后的宾语）接起。
