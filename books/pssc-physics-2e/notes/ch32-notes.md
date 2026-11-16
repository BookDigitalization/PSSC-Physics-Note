# ch32 录入笔记 —— 第一批（前半）

录入员：ch32 录入员（前半）
日期：2026-11-16
状态：p.594–603 已录入并编译通过；p.604–611 未录入，留给后续批次。

## 1. 完成页范围与逐页看图清单

- 范围：第 32 章 Exploring the Atom，印刷页 **p.594–603**（Part IV；p.593 是 ch31 末页，p.604 起未录入）。
- 改动文件：新建 `books/pssc-physics-2e/chapters/ch32.typ`、本笔记；临时文件在 `build/agents/new-ch32a/`（main.typ、渲染页、放大图、编译 PNG）。未 git。
- 逐页看图清单（全部真实看过）：
  - p.594 章首页（左半装饰大章号/章名，右半引言两段 + 第三段首行）
  - p.595（Fig. 32-1、§32-1 起始）
  - p.596（三个分式公式、Fig. 32-2 底部跨栏）
  - p.597（Fig. 32-3）
  - p.598（Fig. 32-4、Fig. 32-5）
  - p.599（Fig. 32-6、Fig. 32-7 底部跨栏）
  - p.600（Fig. 32-8、栏目框 CONIC SECTIONS AND INVERSE-SQUARE FORCE FIELDS 全框含 Fig. 32-9）
  - p.601（Fig. 32-11、Fig. 32-10 底部跨栏、§32-3 起始）
  - p.602（Fig. 32-12、Fig. 32-13）
  - p.603（Fig. 32-14、Fig. 32-15）
- 另做局部放大核对：p.596 三个公式区（指数正负号、16 × 10⁻³⁰、2.5 × 10⁻¹⁰）；p.595 "Section 30-8" 与 "1.6 × 10⁷ meters per second"；p.597 左栏末句 "In 1911 Rutherford invented an atomic model which incorporated …"（放大 450 dpi 确认是 which，不是 in which）。

## 2. #unclear / 不确定处

- 无 `#unclear`。全部文字均能看清确认。

## 3. #todofig 清单（15 处，全部待插图批次）

| 图号 | 类型 | 印刷页 |
|---|---|---|
| 32-1 | 线条图（干草捆与子弹路径） | p.595 左栏上部 |
| 32-2 | 照片（散射实验装置） | p.596 底部跨栏 |
| 32-3 | 照片（云室径迹，142° 折返） | p.597 右栏上部 |
| 32-4 | 线条图（卢瑟福氢原子模型） | p.598 左栏上部 |
| 32-5 | 半色调印刷图（计算轨迹） | p.598 左栏中部 |
| 32-6 | 立体线描图（势能山，标 h = k/r） | p.599 右栏上部 |
| 32-7 | 照片（山模型球路径） | p.599 底部跨栏 |
| 32-8 | 线条图（b、θ 示意） | p.600 右栏上部 |
| 32-9 | 线条图（圆锥截线，栏目框内） | p.600 栏目框内右栏 |
| 32-10 | 照片（山模型多路径） | p.601 底部跨栏 |
| 32-11 | 坐标图（b vs θ，0°–180°） | p.601 右栏上部 |
| 32-12 | 线条图（b 减小 θ 增大） | p.602 左栏下部 |
| 32-13 | 线条图（球面帽 145°/75°/5°） | p.602 右栏 |
| 32-14 | 线条图（均匀喷洒靶区） | p.603 右栏上部 |
| 32-15 | 坐标图（N_θ vs θ，含小角度放大插图） | p.603 右栏 |

Fig. 32-16 在 p.604 起，不在本批。

## 4. 疑似原书错误

- 未发现。p.597 "an atomic model which incorporated" 语法正常（首次整页看图误读为 "in which"，450 dpi 放大确认为 which，照录）。

## 5. 新发现的表外写法

- 无新词条。沿用既有惯例：章首 small caps 首词全大写（同 ch17）；原书斜体用 `_…_`（increase、decreases、期刊名 Proceedings of the Royal Society）；图注编号前缀已去掉（`fig`/`todofig` 自动加 Fig. N-M）；公式中指数后接单位串用 `thin` 空格（同 ch05：`10^(-3) thin "kg/m"^2`）。
- 版式说明：p.600 的栏目框在原书占该页下部并跨双栏，框内文字流里含 Fig. 32-9；录入为 `#sidebar` 内嵌 `#todofig("32-9")`，编译正常（框跨了数字版两页，属正常重排）。
- p.600→601 页界落在 "The angle θ be-/tween" 一词中间，断字还原后在词界放行内注释 `The angle $theta$/* p.601 */ between…`。

## 6. 单章编译结果

- `typst compile build/agents/new-ch32a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（两次全空输出）。
- 输出 11 页（模板 front matter 4 页 + 正文 7 页）；导出 c-5…c-11 PNG 逐页核对：章标题、三个分式公式、单位空格、栏目框、15 个 todofig、正文结束句均与原书一致。

## 7. 障碍

- 无。渲染、放大、编译一次通过（本轮未遇 Git Bash add_item 崩溃）。

## 8. 停点（下一批接续）

- 本批正文止于 p.603 左栏末：`…This curve shown in Fig. 32-16 is different from the curve that results from a Coulomb force, so different that we`
- **下一批从 p.604 顶部接续，句子后半**（p.604 首行应接 "we" 之后的内容，接续时先看 p.604 图确认开头几个词，再把 `so different that we` 后续写进 §32-3 末段；Fig. 32-16 占位也属下一批）。
