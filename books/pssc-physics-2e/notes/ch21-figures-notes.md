# Ch.21 插图批次报告（fig21f）

## 一、处理范围与做法

本批 16 张线条图，全部 CeTZ 0.4.2 矢量重绘于 `figures/ch21-figures.typ`（函数 `fig-21-N()`），
章文件 `chapters/ch21.typ` 中对应 `#todofig` 已全部换成 `#fig("21-N", fig-21-N())[图题]`（图题逐字照录原书），
顶部已有 `#import "/books/pssc-physics-2e/figures/ch21-figures.typ": *`。照片 4 张
（21-1、21-7b、21-13、21-16）由主会话处理，未动。

| 图号 | 内容 | 印刷页 | 要点 |
|---|---|---|---|
| 21-2 | 火星视运动星图 | p.359 左栏 | 主弧 + 折返圈，9 个日期点（Feb.1…June 1），恒星名 Aries/Pegasus/Altair/Aquarius/Fomalhaut，Altair 与 Fomalhaut 用星形符号 |
| 21-3a | Eudoxus 同心球 | p.359 左栏 | 外球双环 + 内球，N/S 轴销、两处旋转箭头、Earth |
| 21-3b | 内套球体剖视 | p.359 右栏 | 四层球壳，前方锯齿切口 + 剖面短线，右侧虚线隐藏弧，"Celestial Sphere" 沿上弧逐字排布，earth/planet |
| 21-4 | 托勒密体系 | p.360 右栏 | Earth 居中 6 同心圆 + Saturn 大圆越界弧段，行星"点＋外环"符号 |
| 21-5 | 本轮 | p.360 右栏 | 均轮大圆上 9 个本轮，粗线行星轨迹含中段折返圈，右端箭头 |
| 21-6 | 哥白尼同心圆 | p.361 右栏 | 七重同心圆，弧形拉丁铭文 I–VII（arc-text 逐字上弧），中心 Sol 带光线，Terra 圈顶小月亮轨道 |
| 21-7a | 第谷地心体系 | p.362 右栏 | Sun 居中 5 圆，行星点在各圆顶部，弧形标注；Moon 小轨道绕 Earth、月道大圆 |
| 21-8 | 开普勒五正多面体 | p.363 右栏 | 六幅小图 (a)–(f)：立方体/四面体/十二面体/二十面体/八面体/裸八面体，(a)(b) 带外接圆与弧箭头 |
| 21-9 | 等面积定律 | p.364 右栏 | 椭圆、Sun 偏左，阴影扇形 A（窄）与 B（宽），t1–t4，顶部向左箭头 |
| 21-10 | 行星圆轨道 | p.366 左栏 | 7 同心圆，Pluto 轨道左下段虚线，orbit of … 标注与指向行星点的箭头 |
| 21-11 | 斜视共面 | p.366 下半页 | 平行四边形平面 A–B，8 条扁椭圆轨道，Pluto 轨道倾斜出平面、左下虚线 |
| 21-12 | 视圆面比较 | p.367 左栏 | 外框、左侧太阳边缘大弧（"edge of Sun's disc" 旋转 62°），Mercury…Pluto 列，Jupiter/Saturn/Uranus/Neptune 弧线阴影，Saturn 斜环 |
| 21-14 | 椭圆轨道引力 | p.370 左栏 | 内外两椭圆，F_e/F_M 指向 Sun，R_1/R_2 矢径，上下公式 $arrow(F)_e = 4pi^2 K (m_e/R_1^2)$ 等 |
| 21-15 | 两圆 m1 m2 | p.371 右栏 | 相向等长力矢量 F_(2-1)、F_(1-2)，R 双箭头尺寸线 |
| 21-17 | 卡文迪许扭秤简图 | p.374 左栏 | 斜线天花板、吊钩、悬丝中段扭转标记圈、三角吊带、微倾横杆、空心小球、实心大球对角布置、F 矢量指向大球 |
| 21-18 | 卡文迪许原始装置图 | p.375 上半页 | 雕版摹绘：G 立柱×4、H 顶梁、左上滑轮（原图此角被裁，按可见部分补全）、p/M M/P 绞盘、r–r 桁架、F F/E E/q/m 扭丝架、H–K 调节杆、两端 A/x/S/D/B/C/hh、W 大球（同心弧阴影）与 R 吊钩、L 灯箱（右箱内火焰）与 T 望远镜 |

共用辅助：`arc-text`（逐字符上弧）、`curve-pts`（参数曲线）、`star`（五角星）、
`hatch-rect`/`hatch-up`/`tear-hatch`（剖面线）、`pole-pin`/`spin-arrow`（球轴销与旋转箭头）。
颜色只用 fig-ink 与浅灰 `#E8E8E8`（沿用 ch12 先例），线宽字号取 series.typ 常量。

## 二、看不清／存疑处（均已黄底 + TODO，不凭常识补）

全部在 Fig. 21-6（p.361，原书缩印铭文漫漶）：

1. IV 圈 "IIII. Martis **biennis** revolutio." —— "biennis" 依字形与文义试读，黄底；
2. VI 圈 "VI. Veneris nono **mense reducitur.**" —— 后半漫漶试读，黄底；
3. VII 圈 "VII. Mercurii **diebus reducitur.**" —— 后半漫漶试读，黄底。

其余铭文（I. Stellarum fixarum sphaera immobilis.、II. Saturnus annō xxx revoluitur.、
III. Iovis xii annorum revolutio.、V. Telluris cum orbe lunari annua revolutio.）扫描可辨，照录。

## 三、编译与自检

- 单章编译入口 `build/agents/fig21f/main.typ`（`#counter(heading).update(20)`），
  `typst compile … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（33 页）。
- 导出 `build/agents/fig21f/png/`（150 dpi），逐图与 `build/agents/fig21f/pages/`（200 dpi 扫描）对照：
  16 张构图、标注、箭头方向、明暗（实心/空心）、虚线段位置均与原书一致。
- 文本层硬检查（pymupdf，单章 PDF）：图中所有文字可检索。直排文字整词命中；
  arc-text 逐字符排布的文字（21-3b Celestial/Sphere、21-6 拉丁铭文）以"字符+空白"正则全部命中。

## 四、其他

- 未改 `common/`、`main.typ`、REVISIONS/CHECKLIST/TERMINOLOGY、其它章文件、`original/`；未执行 git 操作。
- 本批 16 处 `#todofig` 清零；照片 4 张的 `#fig`/PNG 未触碰。
