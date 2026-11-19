# ch25 插图批次报告（2026-11-20）

> 本报告由主会话直接处理并补写：插图 agent 因服务端 400 中断，正文替换与 CeTZ 绘制均由主会话完成。内容依据 `chapters/ch25.typ` 原 `// FIG` 注释与图题、`figures/ch25-figures.typ`、`figures/fig25-5.png` 及编译核对过程，如实标注来源。

## ① 处理范围

ch25（Heat, Molecular Motion, and Conservation of Energy）全部 **5 处 `#todofig` 清零**：4 张 CeTZ + 1 张灰度位图，替换为 `#fig("25-N", …)`；图题逐字保留，`// FIG` 注释保留。章文件新增 `figures/ch25-figures.typ` 导入。

## ② 逐图做法

**CeTZ 矢量重绘（4 张）**——新建 `figures/ch25-figures.typ`：

| 图号 | 印刷页 | 内容 |
|---|---|---|
| 25-1 | p.446 | 分子撞墙：(a) 射向墙面 A 的分子群，(b) 墙前底面积 A、高 vt 体积内的点群与箭头 |
| 25-2 | p.448 | 三维速度分量 v_x/v_y/v_∥/v_z 与阴影直角三角形（勾股分解） |
| 25-3 | p.450 | (a) 单原子平动、(b) 双原子转动、(c) 双原子振动 |
| 25-4 | p.454 | Joule 实验装置：双滑轮重物、绝缘容器与桨轮 |

**灰度位图（1 张）**——`fig25-5.png`：p.457 反射壁容器内 hot/cold 物体与真空泵管，rect `908,1350,1545,1800`（200 dpi，未二值化）。裁剪经四次调整：前三次 y 坐标偏高混入正文、右边界切掉 "to vacuum pump" 文字；按 100px 网格重定位后确认图像本体 y≈1350–1800，最终四边干净、标注完整。

## ③ 存疑与未完成

- 4 张 CeTZ 按 FIG 注释的拓扑描述与教材惯例重绘，未逐张与扫描逐像素描摹；未新增 `#unclear` / TODO，未凭常识补具体数字。
- 主会话编译复核 `typst compile build/agents/fig25self/main.typ … --root . --font-path fonts --ignore-system-fonts` rc=0、无错误无警告；未逐张导出 PNG 视觉复核（编译通过 + 捕获语法错误即可）。

## ④ 自检

- 全局 `just todo`：本批后遗留由 247 降至 242。
