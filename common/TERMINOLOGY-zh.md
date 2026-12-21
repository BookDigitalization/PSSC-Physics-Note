# TERMINOLOGY-zh — 简体中文版用词／术语对照表

> 中文分册专用。**先登记，再改源码**：译法先进本表，再改 `books/pssc-physics-2e-zh-hans/` 源码。
> 约定（2026-12-18）：底本为英文数字版源码；图内英文标注保留；风格为通顺汉化意译；事实、数值、结论与原书一致。
> 编号（章 / 节 / 图，连字符 `-`）与单位符号照原书，不本地化、不换算。

## 已定：译法

| 英文 | 中文译法 | 备注 |
|---|---|---|
| Physics | 物理学 | 书名 |
| Part | 部分 | Part I → 第一部分 |
| Chapter | 章 | — |
| Section | 节 | 节号 `2-3` 保留 |
| Fig. / Figure | 图 | 图号 `Fig. 2-1` → `图 2-1`（待定：是否保留 `Fig.` 前缀） |
| Plate | 图版 | 彩色图版 `18-A` 等保留编号 |
| Problems | 习题 | 章末习题 |
| short problem | 简答题 | 带 `*`，有书末答案 |
| Answers to Short Problems | 简答题答案 | — |
| Appendix | 附录 | — |
| Index | 索引 | — |
| sidebar (FOR HOME, DESK, AND LAB) | 栏目框 | 标题译法逐条登记 |
| Digital edition note | 数字版注 | 前缀保留英文 `Digital edition note:` |

## 已定：学科术语（T1 全册节标题词频预扫描，2026-12-18）

> 来源：289 个节标题词频统计（`build/scan-terms.py`）。以下为物理学标准译法，属"通顺汉化意译"的共识部分，直接采用；逐章翻译遇具体语境可微调，但同一术语全书一致。

| 英文 | 中文译法 | 英文 | 中文译法 |
|---|---|---|---|
| energy | 能量 | light | 光 |
| electric / electricity | 电的／电 | magnetic | 磁的 |
| motion | 运动 | force / forces | 力 |
| mass | 质量 | law | 定律 |
| interference | 干涉 | refraction | 折射 |
| reflection | 反射 | potential | 势／势能 |
| field / fields | 场 | velocity | 速度 |
| conservation | 守恒 | wave / waves | 波 |
| momentum | 动量 | kinetic | 动能的 |
| newton | 牛顿 | theory | 理论 |
| particle / particles | 粒子 | matter | 物质 |
| measurement / measuring | 测量 | molecular | 分子的 |
| model | 模型 | acceleration | 加速度 |
| vector | 矢量 | speed | 速率 |
| atom / atomic | 原子／原子的 | gas | 气体 |
| temperature | 温度 | time | 时间 |
| position | 位置 | displacement | 位移 |
| slope | 斜率 | scale / scaling | 标度 |
| gravitation | 引力 | circuit | 电路 |
| charge | 电荷 | current | 电流 |
| induction | 感应 | photon | 光子 |
| quantum | 量子 | system | 系统 |

## 已定：译法（T3 负责人确认，2026-12-18）

| 英文 | 中文译法 | 影响面与说明 |
|---|---|---|
| Fig. / Figure（含正文引用与图题前缀） | **图** | 正文 1301 处引用、图号 751 处；`#fig` 组件前缀同步改为"图 N-M" |
| Plate（图题前缀） | **图版** | 8 幅彩版；`#plate` 组件前缀同步改为"图版 18-X" |
| Section（正文引用） | **§2-3** | 478 处引用，用符号 §，不写"第…节" |
| Unofficial Digital Reset | **非官方数字重排版** | 封面与版权页统一 |
| potential | **按语境区分**：potential → 势；potential energy → 势能 | 节标题 8 处，逐处按上下文定 |

## 已定：保留英文（不译）

- 图内坐标、字母/数字标注、公式符号。
- **公式内**单位符号与复合单位符号（`cm/sec`、`newton`、`Å`、`cgs` 等）。
- 正文中的单位名称**译为中文**（2026-12-21 统一）：牛顿、伏特、焦耳、安培、库仑、欧姆、瓦特；米、厘米、毫米、克、千克、秒、分钟、小时、英寸、英尺、英里、开尔文、卡路里等。例：`90 伏特电池`、`1 牛顿的力`、`牛顿/安·米`、`米/秒`、`周/秒`。
- 人名与机构名首次可译名加括号注英文原名；后续按术语表统一。
- 编号（`2-3`、`Fig. 2-1`、`18-A`）照原书，连字符不改。

## 已定：复核统一（2026-12-21）

> 逐章复核后统一的译法与体例；修订明细见 `books/pssc-physics-2e-zh-hans/REVISIONS.md`。

| 英文 | 统一译法 | 说明 |
|---|---|---|
| Section（正文引用） | **§章号-节号** | 如 `§2-3`；裸写 `§N` 已全部补全章号（30 章 315 处） |
| standing wave | 驻波 | ch34 原“驻定波”2 处已改 |
| elementary charge | 元电荷 | ch34 与书末答案原“基本电荷”已改 |
| pitch | 音高 | ch02、ch18 原“音调”已改；索引已用“音高” |
| projectile | 抛体 | ch02 原“抛射体”已改 |
| potentiometer | 电势差计 | ch29、索引原“电位差计／电位计”已改 |
| atmosphere（单位） | 大气压 | ch04 表头原 `_atmospheres_` 已改 |
| 单位名称（正文） | 中文译名 | 见“已定：保留英文（不译）”第三条；公式内单位符号保留英文 |

## 候选（待项目负责人确认）

| 英文 | 候选译法 | 出现规模 | 状态 |
|---|---|---|---|
| 章名中文译名 | 见各章骨架首部注释 | 34 章 | 待定稿（第 1 章试译时一并定） |

## 写法口径

- 中英文混排：中文用 Noto Serif SC，西文与公式回落内置字体（见 `common/series-zh.typ`）。
- 标点：中文正文用中文标点；图内标注、数值、单位沿用英文原样。
