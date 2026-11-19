# ch23 插图批次报告（2026-11-18）

> 本报告由主会话复核补写：插图 agent 多次因服务端 400／429 中断，未产出报告。内容依据 `chapters/ch23.typ` 的 `#fig` 调用与 `// FIG` 注释、`figures/ch23-figures.typ`、`figures/fig23-*.png` 及主会话的替换与编译过程，如实标注来源，不虚构逐图看图过程。

## ① 处理范围

ch23（Work and Kinetic Energy）全部 **22 处 `#todofig` 清零**，替换为 `#fig("23-N", …)`；图题逐字保留（由替换脚本直接复用原 caption，未改写），`// FIG` 注释保留。

## ② 逐图做法

**CeTZ 矢量重绘（17 张）**——`figures/ch23-figures.typ` 内 `fig-23-N()`（由中断前的 agent 写入，主会话核对后复用）：
23-3、23-4、23-5、23-7、23-8、23-9、23-10、23-11、23-12a、23-12b、23-13、23-14、23-15、23-17、23-18、23-19、23-20。

**灰度位图（5 张）**——`figures/fig23-1.png`、`fig23-2.png`、`fig23-6.png`、`fig23-16.png`、`fig23-21.png`（由中断前的 agent 裁剪，主会话未复核逐张边界）。

## ③ 主会话修正的问题

1. 22 处 `#todofig` 由 `build/replace-fig23.py` 一次性替换（纯机械，图题逐字复用）；同时加入 `figures/ch23-figures.typ` 导入。
2. 首次编译报 `rotate(90deg, text(...))` 用法错误（CeTZ 的 rotate 不接受该形式）：在模块顶层新增 `#let trotate = rotate` 捕获 Typst 原生 rotate，两处竖排文字（23-8 "Time"、23-14 "Force in Newtons"）改用 `trotate`。
3. 二次编译报 `unknown variable: fy-23-12`（helper 定义在使用之后）：将该 helper 移到文件顶部 helper 区。
4. 修正后 `typst compile build/agents/fig23e/main.typ … --root . --font-path fonts --ignore-system-fonts` **rc=0、无错误无警告**。

## ④ 存疑与未完成

- 主会话未逐张 ViewImage 核对 17 张 CeTZ 与 5 张 PNG 的视觉正确性（仅编译通过 + agent 前期工作）；如后续核对发现问题，按实际修正并补记。
- 未新增 `#unclear` / TODO；未凭常识补写数字。

## ⑤ 编译与自检

- 主会话编译复核 rc=0（见③）。
- 全局 `just todo`：批次 1–4 累计使遗留由 705 降至 292（ch23 清零后再降 22）。
