# ch12 插图批次报告（补写）— Reflection and Images，33 张图

> 本报告由主会话复核补写（插图 agent 回报已写但文件未落地），依据 `chapters/ch12.typ` 的 `#fig` 调用、`// FIG` 与 `// 图来源` 注释、`figures/ch12-figures.typ` 与 `figures/fig12-*.png` 产物、`build/agents/fig-ch12/` 产物及 agent 回报，如实标注来源。
>
> 正文侧改动已完整落地（todofig=0、`#fig` 调用 33 处、单章编译 rc=0）。本次补写未改任何 `.typ` 源码，未执行 git add/commit/push；Python 调用一律经 `uv`（本次仅以 `uv run --with pillow` 读取 PNG 元数据）。
>
> **来源补记**：补写中发现 agent 报告实际落在根目录 `notes/ch12-figures-notes.md`（错放目录，故主会话按 `books/pssc-physics-2e/notes/` 验收时未见）。本报告 §② 的 rect 同时见于章源码 `// 图来源：` 行与 agent 报告（两处一致）；§③／§⑤ 的存疑与文本层结论引自该 agent 报告。

- 章标题：Reflection and Images
- 插图规模：33 张 = **CeTZ 矢量重绘 21 张** + **灰度位图裁剪 12 张**（12-7 分 a/b 两图，故 12-1…12-32 共 33 处 `#fig`）
- 扫描页范围：印刷页 p.200–p.218
- CeTZ 导出函数（见 `figures/ch12-figures.typ`）：`fig-12-2/5/6/9/10/13/16/17/18/19/20/23/24/25/26/27/28/29/30/31/32`

## ① 逐图清单（图号 / 类型 / 印刷页 / 内容简述）

内容简述取自 `// FIG N-M:` 注释，印刷页与 rect 取自 `// 图来源：` 行。

| 图号 | 类型 | 印刷页 | 内容简述 |
|---|---|---|---|
| 12-1 | 灰度位图裁剪 | p.200 | 两幅影子照片：上为扩展光源所成影、下为点光源所成影，锐利度不同 |
| 12-2 | CeTZ 重绘 | p.201 | 扩展光源成影截面图：light source / screen / obstacle / a / b / c / d |
| 12-3 | 灰度位图裁剪 | p.201 | 两幅：小孔形成的锥形光束、双孔形成的细光笔；原书图号印作 "2-3"（见 ③） |
| 12-4 | 灰度位图裁剪 | p.202 | 两束光交叉穿过同一小孔的实验 |
| 12-5 | CeTZ 重绘 | p.202 | 素描：男孩用手中铁丝去触另一根铁丝，测单眼判断距离（见 ③ 简化笔触） |
| 12-6 | CeTZ 重绘 | p.203 | 素描：双目视觉，两眼视线会聚于铁丝端点（见 ③ 简化笔触） |
| 12-7a | 灰度位图裁剪 | p.204 | 光束射向抛光金属面产生清晰反射束，标注 I / R / P；specular reflection |
| 12-7b | 灰度位图裁剪 | p.204 | 光束射向白纸发生漫反射；diffuse reflection |
| 12-8 | 灰度位图裁剪 | p.204 | 照片叠加光路：入射束 I、反射束 R、法线、两侧 50° 角、板 P；验证反射第一、第二定律 |
| 12-9 | CeTZ 重绘 | p.205 | 箭 HT 在平面镜内成像：实线光线与虚线延长线，标注 Mirror / H / H′ / T / T′ |
| 12-10 | CeTZ 重绘 | p.205 | 单条光线平面镜反射几何：镜、法线、角 i 与 r、角 1 与 2，点 H / H′ / L / M |
| 12-11 | 灰度位图裁剪 | p.206 | 平面镜垂直桌面，镜前物与镜后相同物重合成像；验证虚像位置计算 |
| 12-12 | 灰度位图裁剪 | p.206 | 一支蜡烛在成直角的两面镜中产生三个反射像 |
| 12-13 | CeTZ 重绘 | p.207 | 两面成直角的镜子经两次反射成像，标注 candle 与眼 |
| 12-14 | 灰度位图裁剪 | p.207 | 25 块小平面镜把平行光会聚到一个小区域（近似抛物面镜） |
| 12-15 | 灰度位图裁剪 | p.208 | (a) 五块平面镜会聚光；(b) 十块镜会聚到更小区域（`height: 13cm`） |
| 12-16 | CeTZ 重绘 | p.208 | 曲线镜将平行光会聚于焦点 F 的截面图，箭头表示光线 |
| 12-17 | CeTZ 重绘 | p.209 | 抛物面镜探照灯：黑射线平行反射、白射线散开，小灰球面镜把它们折回；标注 A / B / F |
| 12-18 | CeTZ 重绘 | p.210 | 星光与镜轴成角 α 入射抛物面镜，反射线聚于焦点附近小区域 I；标注 to star / axis / α / F / I |
| 12-19 | CeTZ 重绘 | p.210 | 12-18 的简化版：两条特殊光线定像点 I，标注 axis / α / F / I |
| 12-20 | CeTZ 重绘 | p.210 | 素描：(a) 星空所见星形排列；(b) 望远镜底片上的星像排列；两侧标 stars as seen / stars as photographed（见 ③ 简化笔触） |
| 12-21 | 灰度位图裁剪 | p.211 | Hale 望远镜内部，箭头（下方中部）指向主镜；通栏 |
| 12-22 | 灰度位图裁剪 | p.212 | 抛物面镜所成实像：灯泡像旁立厘米刻度尺，可量像的大小 |
| 12-23 | CeTZ 重绘 | p.213 | 双光线定像位置与大小：H_o / axis / F / H_i / S_i / f / S_o；顶部通栏 |
| 12-24 | CeTZ 重绘 | p.213 | 相似三角形求像物大小比：H_i / H_o / axis / F / S_o / f，斜线阴影三角形 |
| 12-25 | CeTZ 重绘 | p.214 | 过焦点平行轴光线构成的相似三角形：H_o / H_i / F / small distance / S_i / f |
| 12-26 | CeTZ 重绘 | p.215 | 球与抛物面关系：C、F、两段 f，曲线标 sphere 与 paraboloid |
| 12-27 | CeTZ 重绘 | p.215 | 素描：凹面镜成放大虚像，object / image / 两小段镜面反射标注、左下角眼睛（见 ③ 简化笔触） |
| 12-28 | CeTZ 重绘 | p.216 | 凹面镜虚像的双光线光路：H_o / F / S_o / f / H_i / axis of revolution / S_i |
| 12-29 | CeTZ 重绘 | p.217 | 两名测量员经平面镜看塔的光路折线：first surveyor / tower / second surveyor / mirror；For Problem 5 |
| 12-30 | CeTZ 重绘 | p.217 | 入射线与镜面反射线，四角标 1/2/3/4，镜点处直角记号；For Problem 6 |
| 12-31 | CeTZ 重绘 | p.218 | 后视镜题图：8′-0″、3′-0″、2′-0″、30°，标 mirror 与 window；For Problem 12 |
| 12-32 | CeTZ 重绘 | p.218 | 潜望镜题图：管内两块 45° 镜，标 mirror / 45° / 4′-0″，左下眼睛；The periscope of Problem 13 |

核对：`#fig` 调用 33 处（12-1…12-32，含 12-7a/b），与批次报数 33 一致；`todofig` 残留 0。

## ② 位图 rect 与裁剪坐标

12 张位图（12-1、12-3、12-4、12-7a、12-7b、12-8、12-11、12-12、12-14、12-15、12-21、12-22）的裁剪 rect **明确记录在章文件 `// 图来源：` 行中**（200 dpi 整页网格像素坐标，`--dpi 200`，灰度 PNG），照录如下：

| 图号 | 印刷页 | `--rect`（@200 dpi） | 输出 | 落地产物尺寸(px) |
|---|---|---|---|---|
| 12-1 | p.200 | `1005,850,1632,1868` | fig12-1.png | 627×1018 |
| 12-3 | p.201 | `281,1128,1608,1948` | fig12-3.png | 1327×820 |
| 12-4 | p.202 | `248,851,897,1948` | fig12-4.png | 649×1097 |
| 12-7a | p.204 | `195,198,935,650` | fig12-7a.png | 740×452 |
| 12-7b | p.204 | `195,772,935,1270` | fig12-7b.png | 740×498 |
| 12-8 | p.204 | `195,1405,935,1900` | fig12-8.png | 740×495 |
| 12-11 | p.206 | `195,190,935,820` | fig12-11.png | 740×630 |
| 12-12 | p.206 | `195,990,935,1775` | fig12-12.png | 740×785 |
| 12-14 | p.207 | `945,1255,1625,1918` | fig12-14.png | 680×663 |
| 12-15 | p.208 | `978,560,1610,1310` | fig12-15.png | 632×750 |
| 12-21 | p.211 | `254,940,1640,2032` | fig12-21.png | 1386×1092 |
| 12-22 | p.212 | `253,1292,895,1932` | fig12-22.png | 642×640 |

落地产物尺寸由 PNG 元数据读出，与 rect 宽高一致，可交叉印证。章源码中这些 `#fig` 分别用 `height: 16cm`（12-1）、`width: 100%`（12-3 等）、`height: 15cm`（12-4）、`height: 13cm`（12-15）控制呈现尺寸。

## ③ 存疑 / TODO

`grep -n -E '#unclear|TODO' books/pssc-physics-2e/chapters/ch12.typ` 结果照录：

```
(none)
```

即章文件内无 `#unclear`、无 TODO 标记。但据源码注释与已登记的改动，有下列已知存疑／简化项，如实记录：

1. **12-3 原书图号印作 "2-3"**：`ch12.typ:22-23` 的 `// FIG 12-3` 与紧邻注释记录"原书图号印作 '2-3'（应为 12-3，疑似原书漏印 1）"。`REVISIONS.md:25` 已登记：p.201 Fig. 12-3 图注原书编号印作 `2-3`（放大两次确认），数字版按图序取 `12-3`。图题正文照录用 "Beams and pencils of light."，编号前缀由 `#fig` 组件输出 `Fig. 12-3`。
2. **12-5 / 12-6 / 12-20 / 12-27 简化人物笔触**：这四张 `// FIG` 注释分别写"素描线条图／素描示意图"，按规则"线条图／示意图一律 CeTZ"处理。**agent 报告（`notes/ch12-figures-notes.md`）第三节明确记录："人物与眼睛以简化线条表示（不追求素描笔触），图中/图注中的文字一律真文字。12-27 的两段长英文标注按原书逐字录入。"** 属呈现层差异、非内容改动，照录如上；几何关系、标注文字与图题均按 `// FIG` 注释与扫描页照录。
   - agent 报告另记：全部字母、角度（50°、30°、45°）、尺寸（8′-0″、3′-0″、2′-0″、4′-0″）均按扫描放大读取，无黄底猜测、无相关 TODO；CeTZ 图中尺寸标注在 PDF 文本层呈现为排版 prime（`′`/`″`），源文件保留原书的 `'` 与 `"` 写法，属字体排版差异非内容改动；12-31 的 `30 degree`、12-32 的 `45 degree` 以 `$30 degree$`／`$45 degree$` 数学形式录入渲染为 30°／45°，可检索。

## ④ 编译复核（主会话亲自跑）

- 入口：`build/agents/fig-ch12/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(11)`、`#include "/books/pssc-physics-2e/chapters/ch12.typ"`）。
- 命令：`typst compile build/agents/fig-ch12/main.typ build/agents/fig-ch12/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**rc=0，stdout/stderr 全空——无错误、无警告**。产物 `verify.pdf` 共 **34 页**。
- 同目录另有 agent 留下的 `out.pdf`、`recheck.pdf`、`figtest.pdf`、`out.txt`（全文文本层）、`blocks.txt`、`crop_grid.py`、`find_photo.py` 及大量 `z-*`、`ft-*`、`pg-*.png` 对照图，可交叉印证。

## ⑤ 文本层验证

**来源：agent 报告 `notes/ch12-figures-notes.md` 开头"编译与自检结果"节**（主会话按要求未整体重跑 `pdftotext`）。agent 以 `pdftotext -layout` 检查，报告 `Light source`、`obstacle`、`Mirror`、`candle`、`paraboloid`、`stars as photographed`、`axis of revolution`、`first surveyor`、`second surveyor`、`mirror`、`small distance`、`30°`、`45°` 均可检索；尺寸标注以排版 prime 形式出现（`8′−0″`、`4′−0″`、`2′−0″`、`3′−0″`），数学符号 `𝐻`、`𝐹`、`𝑆`、`𝑖`、`𝑟`、`𝛼` 亦可检索——图中文字确为真文字。

主会话另对已落地的 `build/agents/fig-ch12/out.txt`（`pdftotext -layout` 全文）做抽样 grep 交叉印证：`Fig. 12-1` … `Fig. 12-32` 各图题均以真文字出现（如第 39 行 `Fig. 12-1 Shadows cast by an extended source of light…`、第 80 行 `Fig. 12-2 Formation of a shadow from an extended light source…`、第 266 行 `Fig. 12-9 The formation of an image in a plane mirror.` 等）；`obstacle`（第 74 行）、`light source`（第 81 行）等图中标注亦命中。未验证的部分不虚构行号。

## ⑥ 未完成事项

**无**。33 张图全部落地，todofig=0，编译 rc=0 无警告；12 张位图的 rect 在源码注释中完整可查。③ 中两项为已登记的存疑／呈现层简化，不属于未完成项。
