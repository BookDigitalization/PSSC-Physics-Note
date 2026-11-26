# 三角函数表逐格转录简报（只读，不看源码）

任务：把原书 Appendix 1 的一页三角函数表**逐格转录**，由脚本与源码比对。**不要打开 `books/pssc-physics-2e/back-matter/appendix.typ`**（避免被源码"带偏"，这是独立视读）。

## 环境
- `export LD_LIBRARY_PATH=/nix/store/dqj57l1prad38vjrad4bs9d977i4q5zm-gcc-15.3.0-lib/lib`；Python 一律 `uv run python`，禁止裸 python/pip。
- 渲染：`uv run python scripts/render-pages.py "original/Physics, 2nd Edition.pdf" <印刷页> --dpi 200 --grid 100 --out build/recheck/trig/<代号>/pg` 看整页版面与坐标；再用 `uv run python scripts/crop-figure.py "original/Physics, 2nd Edition.pdf" --page <印刷页> --rect X0,Y0,X1,Y1 --dpi 400 --out build/recheck/trig/<代号>/bandNN.png`（--rect 是 400 dpi 整页像素坐标；也可把 200 dpi 网格坐标乘 2）切成**每片 5–6 行**的条带，用 Read 看。每个条带务必看清每个数字；位数多的列（如 .9965、1.003、573.0）别凭印象。
- 单位印刷页：p.663 sin（0°–44° 行，页底有 cos read up 提示），p.664 sin（45°–89°），p.665 tan（0°–44°），p.666 tan（45°–89°）。每页 45 行，每行：左侧度数 D、11 个数值、右侧度数 D2（D+D2=89）。表头 .0–.9（第 1–10 列），页底 .9–.0 对应第 2–11 列。
- **11 个数值**：第 1–10 列对应 D°+.0 … D°+.9，第 11 列是下一度的起点值（与下一行第 1 列相同）。按印刷的字样抄，不推导、不"纠正"：印刷是 `.0017` 就抄 `.0017`；`1.003`、`573.0`、`∞` 同理。**即使你觉得某格印错也照抄**，疑点另记。

## 转录格式
写到 `build/recheck/trig/<代号>.txt`，每行：`D | v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 | D2`，例如 `12 | .2079 .2096 ... .2250 | 77`。只写数据行，另用 `#` 开头行记备注（如疑点、看不清处写 `?`）。看不清的格子写 `?`，不要猜。

## 比对
写完后运行 `uv run python build/recheck/trig/diff.py <印刷页> build/recheck/trig/<代号>.txt`，它与源码逐格比对并列出不一致。对每个不一致格**再放大到 600–700 dpi 重看**，判定是你转录错还是源码错/原书印刷错，并按结果更正你的转录再跑一次，直到只剩"确认的真实差异"。**不要改源码**；真实差异（源码≠扫描）写进报告，附 600 dpi 证据图路径。

## 交付
报告 `build/recheck/trig/<代号>-report.md`：已转录行数；比对结果（最终不一致清单，逐格：位置、扫描值、源码值、放大图路径、判断：源码录入错/原书印刷错）；另外核对该页的表头、页底提示行、页码标号、表题与源码一致与否（这部分可以读源码对照）。回复 ≤200 字摘要。
