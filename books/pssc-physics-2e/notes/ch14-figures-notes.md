# ch14 插图批次报告 — The Particle Model of Light，11 张图

> 本报告由 ch14 插图 agent 落地。依据 `chapters/ch14.typ` 的 11 处 `#fig` 调用与 `// FIG`／`// 图来源` 注释、`figures/ch14-figures.typ`、`figures/fig14-*.png`、`build/agents/fig-ch14b/` 产物如实记录。Python 调用一律经 `uv run`；未执行 git add/commit/push。

- 章标题：The Particle Model of Light
- 插图规模：**11 张 = CeTZ 矢量重绘 8 张 + 灰度位图裁剪 3 张**
- 扫描页范围：印刷页 p.242–p.252
- CeTZ 导出函数（`figures/ch14-figures.typ`）：`fig-14-2/5/6/7/8/9/10/11`
- 灰度位图：`fig14-1.png`、`fig14-3.png`、`fig14-4.png`

## ① 逐图清单（图号 / 类型 / 印刷页 / 做法 / 内容）

| 图号 | 类型 | 印刷页 | 做法 | 内容简述 |
|---|---|---|---|---|
| 14-1 | 照片 | p.242 左栏 | 灰度位图裁剪 | 小球从钢板反弹的长时间曝光照片（V 形光迹 + 钢板） |
| 14-2 | 线条/示意 | p.242 右栏 | CeTZ 重绘 | 粒子在粗糙（波浪）表面的漫反射：入射平行粒子 + 四散反射箭头 |
| 14-3 | 照片 | p.243 右栏 | 灰度位图裁剪 | 小球从高台滚落到低台的长时间曝光照片（跨台阶光迹） |
| 14-4 | 照片 | p.244 右栏 | 灰度位图裁剪 | 两幅小球滚下斜坡的频闪照片（上下两幅连拍） |
| 14-5 | 线条/矢量 | p.245 左上 | CeTZ 重绘 | 速度矢量图：界面、法线、上下两速度三角形，标 v_u/v_l/θ_u/θ_l/v_u sinθ_u/v_l sinθ_l、upper/lower surface |
| 14-6 | 坐标图 | p.246 下方通栏 | CeTZ 重绘 | 两幅并排：左 I 对 r 反平方曲线（实验点方块 + 计算点圆圈，图例 I=k/r²）；右 I 对 1/r² 直线；轴标注、刻度照原书 |
| 14-7 | 线条/示意 | p.247 左上 | CeTZ 重绘 | 点光源向各方向辐射直线 + 两个同心圆，内标 r、外标 2r |
| 14-8 | 线条/装置 | p.250 上部通栏 | CeTZ 重绘 | Fizeau 频闪盘测光速装置：光源、玻璃片、频闪盘、远处平面镜、观察者、往返光路；标 light source/glass plate/strobe disc/distant mirror |
| 14-9 | 线条/装置 | p.250 中部通栏 | CeTZ 重绘 | Michelson 八面转镜测光速装置：光源、八面转镜、远镜、观察者；标 octagonal mirror / distant mirror / 22 miles |
| 14-10 | 线条/示意 | p.251 下方通栏 | CeTZ 重绘 | For Problem 2：内壁为不规则波浪反射面的盒子、会聚透镜、点光源与镜内多次反射光路；标 light source |
| 14-11 | 线条/示意 | p.252 右栏 | CeTZ 重绘 | For Problem 14：点光源、水平线、A/B 两点，光源到 A 标 `?`、A 到 B 标 `6m` |

图题（`#fig(...)[...]`）逐字照原书录入，含数学者用 Typst 真公式（如 `$v_u sin theta_u$`、`$1 \/ r^2$`、`$4 pi r^2$`）；紧跟 `// FIG` 注释保留并各补一行 `// 图来源：…`。

## ② 照片裁剪页码与 rect（200 dpi，整页像素坐标 x0,y0,x1,y1）

| 图号 | 印刷页（PDF 页） | rect @200dpi | 输出尺寸 | 输出文件 |
|---|---|---|---|---|
| 14-1 | p.242（PDF 264） | `250,1325,825,1965` | 575×640 | `fig14-1.png` |
| 14-3 | p.243（PDF 265） | `980,898,1622,1881` | 642×983 | `fig14-3.png` |
| 14-4 | p.244（PDF 266） | `980,195,1613,1831` | 633×1636 | `fig14-4.png` |

三张 PNG 均为前两次未落地 agent 已缓存于 `figures/` 的产物。本次用 FFT 灰度互相关在 200 dpi 扫描页上反查其精确裁剪位置（MAE=0.000，确认为同页同 DPI 的精确裁剪），并 ViewImage 逐张核对：边界完整、无正文/页眉/相邻图/图注混入、不切主体、保留灰度层次（未二值化）。据此**直接复用缓存图，未重新裁剪**。图注 `// 图来源` 已按上述 rect 写入章文件。

## ③ 图中看不清／存疑处

- 无。所有图中标注字母、数字、刻度均能在 200 dpi 放大扫描页上读清，未凭常识补写，故无标黄／`TODO`。
- 说明性取舍（非存疑）：14-8/14-9 的观察者以简化侧脸轮廓示意（原书为头像素描），仅保留装置语义；14-6 反平方曲线用本章 Table 1 的实验点数据拟合绘制，刻度与图例照原书。装置图的光学元件（玻璃片、透镜、转镜）用 CeTZ 图元示意，未追求照片级写实。

## ④ 单章编译结果

- 编译命令：`typst compile build/agents/fig-ch14b/main.typ build/agents/fig-ch14b/ch14.pdf --root . --font-path fonts --ignore-system-fonts`
- `build/agents/fig-ch14b/main.typ` 含 `#counter(heading).update(13)`。
- 结果：**rc=0，标准输出与错误输出均为空——无错误、无警告**。
- 导出 `ch14-{p}.png`（第 5–20 页，110 ppi）逐图核对：11 张图全部完整显示，比例正常、无裁切、无变形、无溢出、无文字重叠；图题编号正确（Fig. 14-1 … 14-11）；14-10/14-11 位于 `#sidebar` 有序列表中，列表编号 1–20 连续未错乱。
- 照片所在页（按嵌入位图核对）：p.6（14-1）、p.8（14-3）、p.10（14-4）；CeTZ 图所在页：p.7（14-2）、p.11（14-5）、p.13（14-6/14-7）、p.16（14-8）、p.17（14-9）、p.18（14-10）、p.19（14-11）。

## ⑤ 文本层验证（"真文字"硬检查）

对成书 PDF 文本层检索图中英文标注，全部命中（证明 CeTZ 图中文字为真文字而非位图）：
`upper surface`、`lower surface`、`incident particles`、`reflected particles`、`experimental points`、`Distance from source`、`strobe disc`、`glass plate`、`distant mirror`、`light source`、`octagonal mirror`、`22 miles`、`For Problem 2`、`For Problem 14` 均为 `OK`。

## ⑥ 未完成／障碍

- 无。11 处 `#todofig` 已全部替换（章文件内 `todofig` 计数为 0，`#fig("14-N", …)` 调用 11 处），单章编译干净，逐图核对通过。
- 未改：`common/`、`main.typ`、`CHAPTERS.md`、`REVISIONS.md`、`CHECKLIST.md`、`TERMINOLOGY.md`、其它章文件、`original/`。未执行任何 git 操作。
