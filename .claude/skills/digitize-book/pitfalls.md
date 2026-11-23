# 踩过的坑

## PowerShell / uv

- **没有 heredoc**：多行 Python 写成 scratchpad 里的脚本文件，再用 `uv run python <脚本>` 运行；提交信息写到文件，用 `git commit -F <文件>`。
- **所有 Python 一律 `uv run`**：`uv run python scripts/...`、`uv run --with pymupdf python ...`；不要 `python -I`（隔离模式看不到依赖）、不要 `pip install`、不要全局装包。
- 命令参数里不要放弯引号和中文标点；`2>$null` 会让提交失败。
- `Set-Location`/`cd` 会一直保留，之后的相对路径全变了；尽量用绝对路径。
- `render-pages.py` 的页码参数是一个字符串，范围写 `9-13,20`，不能用空格分隔多个页。
- 下载 `@preview` 包（orange-book、cetz）报代理错误时，在**同一条命令里**设 `$env:HTTPS_PROXY`（见 `CLAUDE.local.md`）；缓存后离线可编译。
- 终端里中文路径、中文输出偶尔乱码，不影响文件内容。

## Typst / orange-book

- **负指数必须加括号**：`$10^-11$` 在 Typst 0.15.1 会把负号单独排成上标（渲染成 `10⁻ 11`，正文基线跟着数字 11），必须写 `$10^(-11)$`。已全库统一替换并以此为新写法。
- 数字与单位串之间的空格会被吞：`$1.5 "m/sec"^2$` 渲染成 `1.5m/sec²`，需在数字后加 `thin` 空格（ch05 已用）。
- `//` 行注释会吃掉同一行后面的 `]`；注释另起一行，或改用 `/* */`。
- 页界注释写在行内：`……measurement and/* p.9 */ calculation……`；单独一行的注释会让前后换行变成多余空格。
- 行内公式里有分式时行框不会自动撑高 → `#show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")`，不要只调 `leading`。
- 标题块要加 `sticky: true`，否则会孤立在页底。
- `#set` 写在被 `#include` 的文件顶部，只影响该文件的内容。
- 编译警告不会让 `typst compile` 失败，所以用 `just check`（有任何输出就失败）。
- 模板包 `@preview/orange-book:0.7.1` 首次编译需联网下载；`--ignore-system-fonts` 下字体必须来自 `fonts/` 或包内，缺字体时先从 OFL 字体项目获取并放入 `fonts/`。
- 颜色、字体只在 `common/series.typ` 里设；章文件硬编码颜色会让配色失控。

## 数据与文字

- OCR 文字层不可信：`o f`、`EOITION`、`'/so`、断字、上下标丢失、双栏串行。**逐页看图**，不要复制粘贴 OCR。
- 单位混杂（cgs/mks、cm/sec、Å），不要按现代 SI 重算或改写。
- 页码映射**分段**：p.302 之后多了 2 页彩色图版插页（PDF 325–326），offset 由 22 变 24；用脚本换算，别手算。
- Python 读写 `.typ` 一律 `encoding='utf-8', newline=''`，按原有换行（LF/CRLF）拼回，否则整文件 diff。
- 替换前 `assert text.count(旧) == 1`，防止多处命中或一处都没命中。
- git 提示 "LF will be replaced by CRLF" 是无害警告。
- 并行 agent 都不要编译（共用 `build/` 会冲突）；子 agent 的页码与结论要抽查，从源码标记取。
- 提交说明里不要出现弯引号（PowerShell 会当成引号），用文件 + `git commit -F`。
- **Git Bash 偶发 `add_item` 崩溃**：并行 agent 用 `uv run` 批量渲染整页时 Git Bash 会话偶发崩溃（第六批 ch16/ch17/ch19/ch20 均遇到）；改用 PowerShell 跑同一条 `uv run` / `typst compile` 即可，文件不受影响。
- **MuPDF `unknown keyword: 'Qq'` 警告**：扫描 PDF 内容流里有杂物，渲染时打印该警告但图像与编译均正常，可忽略。
- **ViewImage 同路径去重**：对同一路径重复看图可能被去重而不返回新结果；需要重看时换一个新的 clip 文件名。
- **`#table` 单元格里斜体用 `#emph[...]`**：ch19 表注写 `_[...]_` 会渲染出字面方括号（表格内容模式下记号解析不同），改用 `#emph[...]` 正常。
- **带括号组下标后接撇号要撇号在前**：`arrow(bold(p))_(2a)'` 会把括号渲染进下标；须写 `arrow(bold(p))'_(2a)`（ch22 修正 6 处，含上批误判"渲染正确"的 4 处）。
- **`#todofig` 不要放在 `#sidebar` 有序列表项之间**：会使列表编号重启；把图占位缩进并入所属列表项（ch23）。
- **读网格图必须用标注数字，不要用缩略显示位置**：`render-pages.py --grid 100` 输出的网格标注是 200 dpi 真实像素；ViewImage 会把页面缩到约一半显示，按画面位置估横坐标会少一半，裁出主体碎片（ch27 六幅 27-9 首轮全部作废重裁）。
- **CeTZ 函数体内 `import cetz.draw: *` 会遮蔽标准库 `rotate`**：`rotate(90deg)[...]` 会被解析成 `cetz.draw.rotate` 而报 "Rotate takes a single z-angle"；要么用全限定标准库写法，要么避免旋转文字，改为标题式说明（ch27-20/21）。
- **CeTZ `polygon()` 只画正多边形**：任意四边形用 `line(p1, p2, p3, p4, close: true, fill: ..., stroke: ...)`；`range(a, b, step: n)` 的步长必须命名传入（ch27-12/27-7）。
- **CeTZ 画椭圆不要用 bezier 手凑控制点**：控制点顺序写反会渲染成 X 形交叉（ch28-9a/b、28-11 首轮全部作废）。用项目已验证的 49 点参数折线：`for i in range(49) { let a = i * 360deg / 48; pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a))) }`，再 `cetz.draw.line(..pts, stroke: ...)`（见 `ch03-figures.typ`）。
- **多段 bezier 首尾拼接容易打结**：控制点没衔接好会画出错乱交叉的线（ch29-3 导线环、ch29-12 螺旋线首轮作废）。闭合/回环曲线用 Catmull-Rom 样条一次采样成平滑折线（`ch29-figures.typ` 的 `smooth-path`），螺旋用参数化正弦折线（`coil-down`），不要手接 bezier。
- **半色调照片裁剪可用 numpy 灰度检测辅助定位**：在 ROI 内迭代求灰像素（灰度 165~248）占比最高的连续行/列区间，比目测网格更准（见 `build/agents/fig29self/refine.py`）；但**白底描线的图**（如 29-8/29-9）灰占比不足会失效，仍须按网格图人工放宽并逐张 ViewImage 确认。左栏照片右界要注意别被相邻右栏图误导（ch29-1 曾裁断平行板）。
- **CeTZ 坐标图最右刻度与横轴标签易重叠**：`axes()` 的 xlabel 固定在 `(ex-4, oy-4)`，最右刻度若也在 `oy-4` 会叠字（如 `600otential difference`）；把最右刻度上移到轴线上方（ch29-10b/11/22a/b）。
- **CeTZ 里局部变量名不要与数学符号同名**：`let theta = ...` 会遮蔽后续 `$theta$`，导致点数组被当作内容转储成十几行红色浮点（ch32-8）；变量改名（如 `tharc`）即可。
