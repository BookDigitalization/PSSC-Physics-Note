# ch13 插图批次报告（补写）— Refraction，32 张图

> 本报告由主会话复核补写（插图 agent 回报已写但文件未落地），依据 `chapters/ch13.typ` 的 `#fig` 调用、`// FIG` 与 `// 图来源` 注释、`figures/ch13-figures.typ` 与 `figures/fig13-*.png` 产物、`build/agents/fig-ch13/` 产物及 agent 回报，如实标注来源。
>
> **特别说明**：ch13 插图 agent 报 400 超时，无逐图看图回报落地。本次补写已交叉核查根目录 `notes/`（agent 报告实际错放处），其中**无 ch13 报告文件**，与超时回报一致。本笔记对类型／印刷页／内容仅依据章源码注释与已落地产物如实记录，**不虚构 agent 逐图看图过程**。正文侧改动已完整落地（todofig=0、`#fig` 调用 32 处、单章编译 rc=0）。本次补写未改任何 `.typ` 源码，未执行 git add/commit/push；Python 调用一律经 `uv`（本次仅以 `uv run --with pillow` 读取 PNG 元数据）。

- 章标题：Refraction
- 插图规模：32 张 = **CeTZ 矢量重绘 21 张** + **灰度位图裁剪 11 张**
- 扫描页范围：印刷页 p.220–p.240
- CeTZ 导出函数（见 `figures/ch13-figures.typ`）：`fig-13-3/4/5/6/8/10/12/17/20/21/22/23/24/25/26/27/28/29/30/31/32`

## ① 逐图清单（图号 / 类型 / 印刷页 / 内容简述）

内容简述取自 `// FIG N-M:` 注释，印刷页取自 `// 图来源：` 行。

| 图号 | 类型 | 印刷页 | 内容简述 |
|---|---|---|---|
| 13-1 | 灰度位图裁剪 | p.220 | 水槽中光束折射，圆形刻度盘；图注（照片上方）：Light passing from air into water |
| 13-2 | 灰度位图裁剪 | p.221 | 四幅：光进入玻璃的折射，量角器刻度盘；不同入射角 |
| 13-3 | CeTZ 重绘 | p.223 | 曲线图 $r$ 对 $i$：air 直线、water 虚线、glass 实线带实验点；顶部通栏 |
| 13-4 | CeTZ 重绘 | p.224 | 曲线图 $i/r$ 对 $i$：air to glass 实线、air to water 虚线；顶部通栏 |
| 13-5 | CeTZ 重绘 | p.225 | 折射几何：圆、法线、入射线与折射线，标注 B / A / C / P / r / F / D / air / glass；Snell 定律来源 |
| 13-6 | CeTZ 重绘 | p.225 | 直角三角形，顶点 A / B / C，边 a / b / c，直角在 C；sin A = a/c |
| 13-7 | 灰度位图裁剪 | p.226 | 光通过平行面玻璃砖 |
| 13-8 | CeTZ 重绘 | p.226 | 光通过平行面玻璃砖的光路，标注 θ_air / θ_glass / θ_glass / θ_air |
| 13-9 | 灰度位图裁剪 | p.228 | 潜水员与栈桥上持卡片的人互视，标注 (c) / θ_air / θ_water；光路可逆（`height: 16cm`） |
| 13-10 | CeTZ 重绘 | p.228 | 光经空气层从玻璃进入水：分层 glass / air / water，角度 θ_glass / θ_air / θ_air / θ_water |
| 13-11 | 灰度位图裁剪 | p.229 | 多束光进入玻璃棱镜，靠下两束在玻璃—空气水平面全反射，其余四束部分反射部分折射 |
| 13-12 | CeTZ 重绘 | p.230 | 鱼看岸上树与水中人的虚像光路；树的虚像在天空高处、地面被压缩到很小角度；底部通栏 |
| 13-13 | 灰度位图裁剪 | p.231 | 四幅：光通过非平行面玻璃块后的偏折 |
| 13-14 | 灰度位图裁剪 | p.231 | 白光束经棱镜后发散，标注 incident beam / refracted beam（发散被夸大） |
| 13-15 | 灰度位图裁剪 | p.231 | (a) Aperture—棱镜—Screen，屏上光谱 VIOLET/BLUE/GREEN/YELLOW/ORANGE/RED；(b) white 经棱镜分出 violet/green/red 三束 |
| 13-16 | 灰度位图裁剪 | p.232 | 三组棱镜实验 (a)(b)(c)：单色光再分析仍同色、相同棱镜偏折角相同、各色重新会聚成 white；底部通栏 |
| 13-17 | CeTZ 重绘 | p.233 | 三组 (a)(b)(c)：平行光经中央平板与上下两棱镜后交叉会聚，(c) 为曲面透镜极限情形，画出阴影会聚区 |
| 13-18 | 灰度位图裁剪 | p.234 | 三幅：平行光经不同透镜会聚，13-17 图示的实验装置与光路 |
| 13-19 | 灰度位图裁剪 | p.234 | 柱面透镜把光会聚成一条线（焦点沿一条线） |
| 13-20 | CeTZ 重绘 | p.234 | 两球面半径不等的透镜（右侧半径较大），标焦距 f |
| 13-21 | CeTZ 重绘 | p.235 | (a) 小半径面朝左、(b) 大半径面朝左的薄透镜，平行光会聚于焦点；标 axis 与 f，薄透镜两侧焦距相同 |
| 13-22 | CeTZ 重绘 | p.235 | (a) R=9、R=6；(b) R=6、R=3，标焦距 f，(b) 焦距更短：半径越短焦距越短 |
| 13-23 | CeTZ 重绘 | p.236 | 会聚透镜成实像光路：物高 H_o、两焦点 F₂ 与 F₁、物距 S_o、焦距 f、像距 S_i、像高 H_i，阴影为相似三角形；顶部通栏 |
| 13-24 | CeTZ 重绘 | p.237 | 题图：界面 surface 与法线，上下各两条射线，标 1/2/3/4，交点处直角记号；For Problem 1 |
| 13-25 | CeTZ 重绘 | p.237 | 题图：一条折射线在界面处偏折，标 surface；For Problem 4 |
| 13-26 | CeTZ 重绘 | p.237 | 题图：substance X 与 air 界面，射线与法线间标 45°/45°/30°/60°；For Problem 7 |
| 13-27 | CeTZ 重绘 | p.238 | 题图：分界两侧标 A、B，折线穿过界面后斜率变大；For Problem 16 |
| 13-28 | CeTZ 重绘 | p.238 | 题图：水／玻璃／空气三层，水—玻璃界面标 60°，玻璃层斜线阴影；For Problem 22 |
| 13-29 | CeTZ 重绘 | p.239 | 题图：(a)–(d) 四个方框与出射光束，(b) 光从上下两面射出，(c)(d) 出射光偏折／分成两束；顶部通栏；For Problem 26 |
| 13-30 | CeTZ 重绘 | p.239 | 题图：玻璃块与两个 30°-60°-90° 棱镜拼合，左侧三段各标 5 cm；For Problem 27 |
| 13-31 | CeTZ 重绘 | p.239 | 题图：四条平行射线射入一个 45° 棱镜的竖直面；For Problem 28 |
| 13-32 | CeTZ 重绘 | p.240 | 题图：(a)–(d) 四个方框与出射光束，(a) 会聚后再发散、(b) 大幅发散、(c)(d) 平行射出；顶部通栏；For Problem 34 |

核对：`#fig` 调用 32 处（13-1…13-32），与批次报数 32 一致；`todofig` 残留 0。CeTZ 图函数 21 个、位图 11 张，与清单一致。

## ② 位图 rect 与裁剪坐标

11 张位图均位于 `figures/fig13-*.png`。章源码 `// 图来源：` 行只写印刷页（如"扫描裁剪 p.220"），**未记录裁剪 rect**；`build/agents/fig-ch13/` 下 `detect.py`、`findblocks.py`、`photos.py`、`photobox.py`、`zoom.py` 均为探测／放大辅助脚本，未保存任何针对具体图号的 `--rect` 值，PNG 元数据亦无坐标字段。

**具体 rect 未落地，如需重裁请据源图重新核定。** 已落地产物尺寸（200 dpi，`uv run --with pillow` 读取，供重裁参考）：

| 文件 | 尺寸(px) | 文件 | 尺寸(px) |
|---|---|---|---|
| fig13-1.png | 644×606 | fig13-14.png | 639×340 |
| fig13-2.png | 1392×1297 | fig13-15.png | 639×605 |
| fig13-7.png | 612×463 | fig13-16.png | 958×775 |
| fig13-9.png | 629×874 | fig13-18.png | 636×500 |
| fig13-11.png | 626×595 | fig13-19.png | 634×393 |
| fig13-13.png | 630×424 | | |

注：13-2 为四幅拼版（宽约 1390 px）；13-9 为竖幅（`height: 16cm`）；13-16 为三组拼版（宽约 958 px）。

## ③ 存疑 / TODO

`grep -n -E '#unclear|TODO' books/pssc-physics-2e/chapters/ch13.typ` 结果照录：

```
(none)
```

即章文件内无 `#unclear`、无 TODO 标记。agent 报 400 超时、无看图回报落地，故无来自 agent 的额外存疑清单可照录。

## ④ 编译复核（主会话亲自跑）

- 入口：`build/agents/fig-ch13/main.typ`（`#import "/common/series.typ": *`、`#show: series`、`#counter(heading).update(12)`、`#include "/books/pssc-physics-2e/chapters/ch13.typ"`）。
- 命令：`typst compile build/agents/fig-ch13/main.typ build/agents/fig-ch13/verify.pdf --root . --font-path fonts --ignore-system-fonts`
- 结果：**rc=0，stdout/stderr 全空——无错误、无警告**。产物 `verify.pdf` 共 **40 页**。
- 同目录另有 agent 留下的 `out.pdf`、`recheck.pdf`、`chk-*.png`、`f13-*.png`、`z-13-*.png`、`zz-fig1.png` 等产物，可交叉印证其看图／核对过程。

## ⑤ 文本层验证

ch13 agent 报 400 超时，无 citable 的 `pdftotext` 命中结果落地；`build/agents/fig-ch13/` 下 `detect.py`、`findblocks.py`、`photos.py`、`photobox.py`、`zoom.py`、`rowprofile.py` 为位图探测／核对脚本，但无文字层命中记录文件。主会话按要求未重跑 `pdftotext`。21 张 CeTZ 图的图中文字依 `figures/ch13-figures.typ` 头部声明"图中文字、字母、数字一律真文字"，本次以源码声明与编译通过为据，不虚构具体命中行号。

## ⑥ 未完成事项

**无**（就 32 处 `#fig` 而言：全部落地、todofig=0、编译通过）。位图 rect 未随源码落地，已按实标注。
