# 书末 Answers 插图重绘笔记（AN-1 … AN-4）

## 处理图号与做法

| 图号 | 答案题号 | 印刷页 | 类型 | 做法 |
|---|---|---|---|---|
| AN-1 | 12-5 | p.680 | 线条示意图 | CeTZ 重绘：外框、first surveyor / second surveyor 观测点、real / apparent position of tower、镜面双短线；三支实线视线箭头（箭头填实）、两条虚线延长线、apparent 处短箭头；全部文字为真文字 |
| AN-2 | 13-12 | p.681 | 光路示意图 | CeTZ 重绘：外框、水平界面、air / glass 文字；光自玻璃右下入射，界面处一支反射回玻璃左下、一支折射入空气左上；三支箭首都落在光线中段并填实 |
| AN-3 | 15-12 | p.681 | 脉冲波形图 | CeTZ 重绘：外框、水平基线、单个波谷（缓降陡升）；下方一支向左空心箭头 |
| AN-4 | 17-1 | p.682 | 脉冲波形图 | CeTZ 重绘：外框、水平基线、先小波谷后大波峰的脉冲；上方一支向左空心箭头 |

- 4 张图原书均无图号、无图题；`#fig` 的 caption 逐字照录原占位 `[]` 内的描述性文字。
- 新文件：`figures/answers-figures.typ`（4 个函数 `fig-AN-1()` … `fig-AN-4()`）；`back-matter/answers.typ` 顶部加 import，4 处 `#todofig` 全部替换。
- 波谷/波峰用项目已验证的 Catmull-Rom 采样 `smooth-path` 生成折线，避免多段 bezier 打结。

## 存疑处

1. **AN-2 的法线**：占位注释写“另有入射、反射、折射光线与法线”，但 200/500 dpi 放大核查原书扫描（p.681）交点处**没有画法线**（只有水平界面与三条光线）。按“忠实原书”原则未补法线，保留原注释作为来源记录。
2. **AN-2 的入射方向**：原书三支箭头的箭首均在光线中段，方向为“玻璃右下射向界面 → 反射回玻璃左下 + 折射入空气左上”；已按此重绘。图中无入射角/折射角数值标注。
3. **AN-3 与 AN-4 的波形**：原图为手绘曲线，无刻度与数值；波谷/波峰的相对幅度按扫描图目测重绘（AN-3 单波谷；AN-4 小波谷后接明显更高的波峰），属近似。
4. **AN-1 镜面**：原书镜面为两道平行短线构成的细长平行四边形，重绘按此拓扑近似，角度为目测。

## 编译结果

最终整书编译命令（在项目根目录执行）：

```
typst compile books/pssc-physics-2e/main.typ build/agents/figanswers/out.pdf --root . --font-path fonts --ignore-system-fonts
```

结果：**退出码 0，stdout/stderr 为空——无错误、无警告**（日志见 `build/agents/figanswers/compile-final.log`）。
输出 929 页，`Fig. AN-1/2/3/4` 分别落在 PDF 第 920、921、922、922 页；三页均已导出 150 dpi PNG（`build/agents/figanswers/finalpage-*.png`）并逐图 ViewImage 核对，无出界、重叠、打结、空白框或文字粘连。

过程中曾短暂被并行 agent 正在编辑的 `figures/ch31-figures.typ` 语法错误阻断（误写 `$\\Delta ...$`、未命名 `range` 步长）。未改动其源文件；在自己 `build/agents/figanswers/shadow/` 临时镜像中跳过 ch31 先行验证 4 图，待对方修复后真实整书编译通过。

## 文本层验证

`pdftotext -f 920 -l 922 build/agents/figanswers/out.pdf` 结果：4 个图号文本全部可搜（`Fig. AN-1` … `Fig. AN-4`）；AN-1 图中 5 处文字标注、AN-2 的 `air` / `glass` 均为真文字、可检索（结果见 `build/agents/figanswers/final-text.txt`）。AN-3/AN-4 原书无文字标注，图中仅线条与空心箭头。

## 核对修订记录

- 首轮 AN-1 的 `second surveyor` 标签贴近外框左边（有裁切风险）→ 标签右移；末轮确认完整位于框内。
- 首轮 AN-2 箭头为空心且入射箭首落在交点被遮 → 改为箭首置于光线中段并填实三角箭头；末轮确认三支箭头均清晰可见、方向正确。
