# ch24 录入报告（前半：p.422–433）

录入员：new-ch24a（第 24 章录入员·前半）。日期 2026-11-16。

## ① 完成范围与逐页看图清单

- 新建 `books/pssc-physics-2e/chapters/ch24.typ`：Chapter 24 Potential Energy，p.422–433（§24-1 至 §24-4 开头两句）。p.434–443 未录，留给后续批次。
- 改动文件：仅 `chapters/ch24.typ`（新建）、本笔记、`build/agents/new-ch24a/` 临时文件（渲染页、放大 clip、solo main.typ、out.pdf、PNG）。未动其它文件，未 git。
- **逐页看图清单（12/12 全部看过整页图）**：p0422、p0423、p0424、p0425、p0426、p0427、p0428、p0429、p0430、p0431、p0432、p0433（200 dpi，`build/agents/new-ch24a/pages/`）。
- 另做放大裁剪核对（300–1200 dpi，`build/agents/new-ch24a/clips/`）：
  - p.422 动量/动能守恒式（确认 Δp 带矢量箭头、ΔE_K 下标 1/2）；
  - p.425 U = ½(altitude)(base) 公式两行；
  - p.426 左栏起始段（"…at any stage of the motion (Fig. 24-6). For example, if the spring exerts a linear restoring force…"）与周期算式单位 `2 nt/m`；
  - p.427 "spring bumper—where we could have stored… latch" 句；
  - p.429 Δs⃗_A、Δs⃗_B 矢量记号；
  - p.430 E_Ke/E_Km 下标层级（E 下标 K，K 再带下标 e/m，用 `$E_(K_e)$` 嵌套）；
  - p.432 图 24-12 图题全文（U₀、h_max）；
  - p.433 脚注全文及 "More accurately" 后标点（1200 dpi）。

## ② #unclear 与 #todofig 清单

- **#unclear：无**。全部文字、数字、公式均已在整页图或放大图上确认，无凭记忆/OCR 补写。
- **#todofig：13 处**（均为占位，待插图批次）：
  - 24-1（p.423）线条画序列，7 幅小图（m 与弹簧 bumper 碰撞各阶段，标注 v₀、x = 0、v、v = 0、x、s）；
  - 24-2（p.424）Force–Compression 曲线；
  - 24-3（p.424）曲线下阴影三角形（0、x）；
  - 24-4（p.425）Potential energy–Compression 曲线；
  - 24-5（p.425）F = kx 直线三角形阴影；
  - 24-6（p.426）U 抛物线 + ½mv² 虚线 + 水平虚线 E（E = ½mv² + U、mv₀²/2、½mv²、U、x₁、x₂、Expansion、Compression）；
  - 24-7（p.427）两质量轻笼相互作用序列（m_A、m_B、d、interaction starts、minimum separation — equal velocities、cage put on、cage removed）；
  - 24-8（p.428）货车碰撞 (a)(b)(c)；
  - 24-10（p.429 右栏上部）弹性相互作用矢量图（F_B→A、Δs_A、F_A→B、v_B、s、s + Δs_A + Δs_B）；
  - 24-9（p.429 左栏下部）Force–Separation 曲线阴影；
  - 24-11（p.431）楼房斜视图（多处 h、U₀ = 0?）；
  - 24-12（p.432）Energy–Height 三线图（E = U + E_K、U = U₀ + mgh、E_K、E_Kmax、U₀、h_max）；
  - 24-13（p.433）Edgerton 跳水照片（灰度半色调，裁剪候选）。
  - 注意：p.429 上图是 24-10、下图是 24-9（原书如此，编号不按出现顺序）；各 `// FIG` 注释已登记类型与印刷页。

## ③ 疑似原书错误

1. **p.433 脚注第 3 行**："More accurately. his standard is 746 joules/sec"——"accurately" 后印的是句点，但按语法与上下文应为逗号。1200 dpi 放大后该记号仍呈圆点、无可见尾钩，与同行 "engines." 后句点形状一致。**照录句点**，未改动；请负责人定夺是否按原书错误登记订正。
2. 无其它疑似错误；数字（29.4 / 0.500 / 29.9 / 19.6 / 10.3 joules、4.54 m/sec、746 joules/sec、(9.8)(10) = 98）均与扫描一致，算式自洽（E = 29.9 J，U′ = 19.6 J，E′_K = 10.3 J，v′ = √(2×10.3/1.00) ≈ 4.54 m/sec ✓）。

## ④ 新发现的表外写法

- 单位缩写 **`nt`**（newton 的旧式缩写，p.426 周期算式 `2 nt/m`）：TERMINOLOGY 未登记，已照录；建议登记。
- 动能符号下标层级：p.430 起 `E_Ke`/`E_Km` 为**嵌套下标**（K 下再标 e/m），与 ch23 的 `E_K`、p.422 的 `E_(K 1)` 并存；源码用 `$E_(K_e)$`/`$E_(K_m)$`/`$E'_(K_m)$`。
- p.431 公式组以 "then"/"and" 作行首连接词排版（两处），照录用 `"then"`/`"and"` 置于行首。

## ⑤ 单章编译结果

- `typst compile build/agents/new-ch24a/main.typ … --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**，输出 9 页正文（模板 front matter 4 页 + 正文 5–13 页）。
- 已导出 `build/agents/new-ch24a/c-5.png … c-13.png` 并与扫描逐段核对：文字、公式（含嵌套下标、矢量箭头、`nt/m`、负指数无）、图题、脚注均与原书一致；节号自动呈现 24-1…24-4。

## ⑥ 障碍

- 无阻塞。唯一存疑点是③-1 的标点（已照录并登记）。

## ⑦ 停点（下一批接续）

- 本批止于 **p.433 右栏末句**："As we know from Chapter 21, the force of attraction between the earth $M$ and a satellite $m$"——句子未完，**下一批从 p.434 该句的续文接起**（p.434 顶部应直接续写 "…" 的宾语部分，按扫描补全）。
- p.434–443（含章末 Problems）全部未录。
