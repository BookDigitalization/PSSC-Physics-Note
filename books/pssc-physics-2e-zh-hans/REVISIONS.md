# REVISIONS — PSSC Physics, Second Edition（简体中文数字版）

> 相对英文数字版 `books/pssc-physics-2e/` 的翻译层改动记录。原书事实、数值、结论、编号与英文版一致；用词与译法以 `common/TERMINOLOGY-zh.md` 为准。
> 原书本身的问题订正见英文版 `books/pssc-physics-2e/REVISIONS.md`；本分册注释中“见英文版 REVISIONS.md 第 X 节”均指该文件。

## 一、翻译体例（相对英文底本的约定性改动）

| 项 | 处理 | 范围 |
|---|---|---|
| 节引用 | 底本 `Section N.` / `(Section N.)` 译为 `§章号-节号`（如 `§2-3`），不写“第…节” | 全书；2026-12-21 补齐 30 章 315 处裸写及 ch15 一处无括号引用 |
| 图号 / 图版前缀 | 由 `#fig` / `#plate` 组件输出“图 N-M” / “图版 18-X” | 全书 |
| 图内标注 | 坐标、字母/数字标注、公式符号保留英文；图题与栏目框译中文 | 全书 |
| 单位名称 | 正文用中文译名（牛顿、伏特、焦耳、安培、库仑、欧姆、瓦特；米、厘米、毫米、克、千克、秒、分钟、小时、英寸、英尺、英里、开尔文、卡路里等）；公式内单位符号与 `cm/sec`、`Å`、`cgs` 等符号保留英文 | 全书；2026-12-21 统一 |
| 人名 / 机构名 | 首次出现译名加括号注英文原名，后续按术语表统一 | 全书 |
| 数字版注 | 前缀保留英文 `Digital edition note:`，正文译中文 | `back-matter/index.typ` |

## 二、2026-12-21 逐章复核修订

复核范围：34 章正文与书末 Appendix / Index / Answers（只读复核报告与脚本见 `build/audit/`，不入库）。确认并修订以下问题：

| 位置 | 问题 | 处理 |
|---|---|---|
| `chapters/ch01.typ:19` | 漏译两句（“Before the time of Galileo there were no astronomical telescopes.” 及小行星一句） | 补译为“在伽利略之前，还没有天文望远镜。……借助望远镜，人们又发现了新的天体，例如在木星与火星轨道之间运行的许多被称为小行星的微小行星。” |
| `chapters/ch02.typ`–`ch34.typ`（30 章，315 处） | 节引用裸写 `（§N）`/`（§N。）`，缺章号前缀 | 按章补全为 `（§章号-N）`；`ch15.typ:165` 无括号“本章§1”一并改为“本章§15-1” |
| `chapters/ch05.typ:238` | 读音说明残留英文 `"vee equals delta ex over delta tee"` | 改为中文音译“维等于德尔塔艾克斯除以德尔塔提”，与 ch22 “撇”的处理方式一致 |
| `back-matter/index.typ:9` | 数字版注整句英文 | 正文译为“本索引中的页码指原书页码，而非本数字版的页码。”，前缀保留英文 |
| `back-matter/answers.typ:206/250/299/336` | 图 AN-1…AN-4 图注英文 | 译为中文：AN-1“第一位测量员 / 塔的实际位置 / 镜子 / 第二位测量员 / 塔的视位置”；AN-2“空气 / 玻璃”；AN-3、AN-4“入射脉冲与反射脉冲（原图无文字标注）” |
| `chapters/ch34.typ:188/224` | “驻定波”与全书“驻波”不一致 | 改为“驻波” |
| `chapters/ch34.typ:272/328`、`back-matter/answers.typ:611/613/625/627/629` | “基本电荷”与全书“元电荷”不一致 | 改为“元电荷” |
| `chapters/ch02.typ:238`、`chapters/ch18.typ:410` | “音调”与索引及 ch18 正文“音高”不一致 | 统一为“音高” |
| `chapters/ch02.typ:303` | “抛射体”与全书“抛体”不一致 | 改为“抛体” |
| `chapters/ch29.typ:78`、`back-matter/index.typ:1306` | “电位差计”“电位计”与全书“电势”体系不一致 | 改为“电势差计” |
| `chapters/ch04.typ:377` | 表头 `_atmospheres_` 未译 | 改为“大气压” |
| 全书正文 | 英文单位名称与中文译名混用（newton/volt/joule/ampere/coulomb/ohm/watt，及 meter/millimeter/gram/inch/foot/mile/Kelvin/calorie/second/minute/hour、meters per second、cycles per second、microsecond、microampere 等） | 正文统一为中文译名，复合单位按已有写法（牛顿/安·米、牛顿·秒、焦耳/元电荷、米/秒、周/秒 等）；公式内单位符号不动 |
| `README.md`、`CHECKLIST.md` | 状态仍写“骨架阶段”、分支名与实际不符 | 校正状态、分支（`master`）与目录说明；新增本文件；修正注释对英文版 `notes/` 与 `REVISIONS.md` 的引用 |

## 三、存疑照录与保留项

| 位置 | 原文/处理 | 说明 |
|---|---|---|
| `chapters/ch02.typ:124` | 脚注保留 `minute`、`second minute`、`second` | 词源说明，英文词是解释对象 |
| `chapters/ch03.typ:48/373/375` | 保留 `_megohm_`、`_microfarad_`、`_millisecond_`、`millifarad`、`microfarad`、`kilobuck`、`megacent` | 讲述英语单位前缀的示例与文字游戏，保留原词 |
| `chapters/ch14.typ:145`、`chapters/ch25.typ:292` | 保留 `foot-candle`、`calorie`、`Calorie`、`kilocalorie` | 术语命名说明 |
| `chapters/ch30.typ:569`、`chapters/ch31.typ:520`、`back-matter/index.typ:853` | 保留 `Faraday, Maxwell and Kelvin`、`Lord Kelvin` | 书名与人名 |
| 图内标注、公式内单位符号 | 保留英文（如 `"newton"`、`"joule"`、`"amp-m"`、`cm/sec`、`Å`、`cgs`） | 与术语表“保留英文（不译）”一致 |
