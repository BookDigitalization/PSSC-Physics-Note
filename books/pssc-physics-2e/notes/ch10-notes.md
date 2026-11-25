# ch10 录入报告（第 10 章 Measurement）

录入员：子 agent（new-ch10），2026-11-12

## ① 完成范围与看图清单

- 新建 `books/pssc-physics-2e/chapters/ch10.typ`，录入章 10 全章（印刷页 p.178–185）。
- 逐页 ViewImage 看图（`build/agents/new-ch10/pages/p0178…p0186.png`，200 dpi）：**p.178、p.179、p.180、p.181、p.182、p.183、p.184、p.185 全部看图**；p.186 也已看。
- **p.186 是 Part II 扉页**（装饰页 "part II"，无章内容），按约定 `#part(...)` 由主会话写在 `main.typ`，章文件不含。故章内容实际为 p.178–185，共 8 页正文（CHAPTERS.md 记 p.178–186 为 9 页，含此扉页）。
- 放大核对（clip 300–400 dpi，存 `build/agents/new-ch10/`）：p.178 正文全文、p.181 右下 Decimal/Binary/Scaler 灯泡表（逐行逐圆点）与 Fig. 10-3 图注、p.182 右栏上半、p.183 右栏下部、p.184 右栏上半（10-5 Interaction 起）、p.185 左栏（FOR HOME 三题 + FURTHER READING 四条）与右栏（Fig. 10-6/10-7 图注）。
- 同时新建本报告文件。未改其它文件，未 git。

## ② todofig / unclear 清单

`#unclear`：**无**（全部看清；PageBound 疑难处均放大确认）。

`#todofig` 7 处（均附 `// FIG 10-N` 注释记录类型、页码、图题全文）：

| 图号 | 类型 | 印刷页 | 位置 |
|---|---|---|---|
| 10-1 | 照片（半调网点 + 局部放大） | p.179 上半页 | 10-1 节首段后 |
| 10-2 | 线条图（(a)–(d) 米尺决策四幅） | p.179 下半页 | 同上 |
| 10-3 | 照片拼版 + Decimal/Binary/Scaler 灯泡表 | p.181 整页 | 10-2 节末 |
| 10-4 | 照片拼版（三幅，"Black Boxes."） | p.183 | 10-4 节中部 |
| 10-5 | 照片（石英丝微量天平） | p.184 左栏下部 | 10-4 节末 |
| 10-6 | 照片（衍射光栅电镜照） | p.185 右栏上部 | 10-5 节末 |
| 10-7 | 照片（自行车胎气压） | p.185 右栏下部 | 同上 |

Fig. 10-3 内嵌表的数据已在图注旁以注释记录（0→●●●●，1→o●●●，2→●o●●，3→oo●●，4→●●o●，5→o●o●，9→o●●o，13→o●oo；o=on，●=off，灯列标 1 2 4 8），重绘插图批次可直接用。

## ③ 疑似原书错误／观察

- 未发现疑似原书错误，照录。
- 观察：Fig. 10-3 图注末词为 "electronic **scalar**"，而表头作 "**Scaler**"——扫描如此，两者均照录（图注与表头用词不一致，可能是原书排印差异），未改动。
- 本章 FOR HOME 三题均无 `*`（非 short problems），无独立 Problems 标题，故全部并入 `#sidebar`，未用 `#exercise`/`#short-problem`（书末答案不涉及本章）。

## ④ 表外写法

无新词条。斜体一律 `_…_`（black/white、yes/no、calibration、off 等），与待定表的统一方向一致。本页脚注无（未用 `#set footnote`）。

## ⑤ 编译结果

- `build/agents/new-ch10/main.typ`（`#counter(heading).update(9)` + include ch10.typ），`typst compile … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**。
- 导出 c-4…c-9.png（110 ppi）逐页目测：标题、6 个节号（10-1…10-6）、7 个 todofig 框、sidebar、FURTHER READING 均正常渲染，无溢出、无乱码。

## ⑥ 障碍

无。页界落句中的三处（p.179、p.180、p.183）均按规范用行内 `/* p.N */` 标注，未断行。

## ⑦ 本段之外的遗留

- 本章无未录入页（p.186 为 Part II 扉页，归 main.typ）。
- 7 张 todofig 待插图批次（照片 5 张 + 线条图 1 张 + 照片拼版 1 张；10-2 为四幅线图可 CeTZ 重绘，其余照片裁剪位图）。

## ⑦ 终校记录（2026-11-24）

- 核对范围：原书印刷页 p.178–185，扫描路径 `build/agents/ch10-proof/scan/p0178.png`–`p0185.png`，另查看多处 600 dpi 局部证据；p.186 Part II 扉页不计入本章。
- 发现 7 处正文录入差异：p.180 `measurements` 应为 `measurement`；`ours` 应为 `yours`；`particles of silver` 应为 `patterns of silver`；漏 `to`；漏 `may`；p.182 漏冠词 `a`；p.184 分号误为冒号。
- Fig. 10-3 图题发现 `top left` 应为 `top, left`，`scalar` 应为 `scaler`；历史 notes 的 `scalar` 结论已被 600 dpi 扫描否定。
- Fig. 10-2 内容性重绘不一致：扫描 (d) 为 `1 meter` + `1/4 meter` 两段，当前多出 `1/2 meter`；(b)/(c) 的尺长与桌边关系也需按扫描恢复。另有多处源码页界注释定位错误，待统一登记。
- 其余正文、数字/单位、图号图题/出处/引用、栏目三题、FURTHER READING 与跨页衔接未发现问题。本轮只核对内容，版面后置。


## 终校（2026-11-25，Part I–IV 独立复核与成书页面通读）

- **范围**：原书 p.178–185；成书 PDF 页 245–256（整书 951 页）。
- **内容**：子 agent 对照 200 dpi 扫描逐页复核（文字、标点、页界、数字、公式、图题、习题与带 * 的 short problems），订正见 `REVISIONS.md` 第十三、十四、十六节；OCR 文字层只作定位。
- **题图**：7 个图位（CeTZ 函数 1 个，其中相对复核前改动 1 个）；图类订正见第十五节。带 * 题 0 个，与书末答案逐题对应（第十节）。
- **成书页面**：两轮通读（第一轮 12 组、第二轮 7 组）逐页看过全部成书页，发现的版面问题已修（第六至九节）；留白多由大图推页造成，已接受。
- **本章要点**：无章内特殊订正。
- **局限**：多数 CeTZ 图为单图渲染对照；立体写实插画为示意画法；`_…_` 斜体未逐词与扫描核对（口径见 `common/TERMINOLOGY.md`）。
