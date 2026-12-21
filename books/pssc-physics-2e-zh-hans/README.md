# 简体中文数字版（zh-hans）— 任务说明

> 本分册是 PSSC《Physics, Second Edition》英文数字版的**简体中文翻译**，非官方版本、非原出版社版本。
> 状态（2026-12-21）：**翻译完成**——34 章正文与书末 Appendix / Index / Answers 均已译出并通过编译与锚点核对；逐章复核与术语、单位统一已完成（见 `REVISIONS.md`、`CHECKLIST.md`）。尚未发布，发布须项目负责人明确同意。

## 分册定位

- 底本：英文数字版 `books/pssc-physics-2e/`（已结案，零遗留），逐章对应。
- 源结构：4 个 Part、34 章（`chapters/ch01.typ` … `ch34.typ`）、书末 Appendix / Index / Answers（`back-matter/`）。
- 章名与节名中文译名见各章章标题与 `CHECKLIST.md`；术语与用词以 `common/TERMINOLOGY-zh.md` 为准。章节编号、图号沿用原书（连字符 `-`），不本地化为 `·`。

## 翻译约定（项目负责人 2026-12-18 确认）

| 项 | 约定 |
|---|---|
| 翻译底本 | 英文数字版源码（`books/pssc-physics-2e/`）逐句翻译；必要时回看原书扫描校正疑难处 |
| 图内标注 | **保留英文**：坐标、图内字母/数字标注、公式符号不改；图题与栏目框文字译为中文 |
| 译文风格 | **通顺汉化意译**：按中文物理教材习惯表达，不逐字硬译；事实、数值、结论与原书一致 |
| 插图复用 | 复用英文版 `figures/` 的 CeTZ 源码与位图，不重绘；`#fig` / `#plate` 组件由中文样式模块 re-export |
| 数字版注 | 沿用 `#dnote`，前缀用英文 `Digital edition note:`（与英文版一致） |
| 术语表 | 新建 `common/TERMINOLOGY-zh.md`，先登记译法再改源码；无词条按通顺意译初稿并登记候选 |

## 目录结构

```
books/pssc-physics-2e-zh-hans/
├── main.typ              # 总入口（Part + 34 章 + 书末）
├── chapters/ch01–34.typ  # 逐章译文
├── back-matter/          # appendix / index / answers 译文
├── figures/              # 本分册不单独存放插图；章文件直接引用英文版 figures/ 的 CeTZ 源码与位图
├── REVISIONS.md          # 相对英文底本的翻译层改动与复核修订记录
├── CHECKLIST.md          # 逐章翻译与复核核对记录
└── README.md             # 本文件
```

## 构建与验收

- 编译：`just check-zh`（等价 `typst compile books/pssc-physics-2e-zh-hans/main.typ build/pssc-physics-2e-zh-hans.pdf --root . --font-path fonts --ignore-system-fonts`）。
- 遗留检查：`just todo` 对全库生效，当前零遗留；不要在正文行写 TODO。
- 结构核对：`uv run python scripts/verify-anchors.py`（节数 / 图号序列 / 简答题数，当前 34/34 章 GREEN）。
- 字体：`fonts/` 需含 `NotoSerifSC-VF.ttf`（正文）与 `NotoSansSC-VF.ttf`（标题），均为 OFL；`fonts/` 不入库，换机器须自备。
- 中文样式集中在 `common/series-zh.typ`；英文版 `common/series.typ` 的组件全部复用，不改英文版源码。

## 版权与发布

- 翻译版版权依据与英文版相同（项目负责人提供：翻译版本自 1975-12-31 起开放），仍须标注"非官方数字重排版"。
- 发布同样须项目负责人明确同意；tag 前缀 `pssc-physics-2e-zh-hans-v<版本>`（待发布时确立）。
