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

---

# ch24 录入报告（续录批次：p.434–443，全章完）

录入员：cont-ch24（第 24 章续录员·收尾）。日期 2026-11-16。

## ① 完成范围与逐页看图清单

- 续录 `books/pssc-physics-2e/chapters/ch24.typ` 末尾：p.434–443，补齐 §24-4 末尾、§24-5 Escape Energy and Binding Energy（含 p.435 整页证明方框）、§24-6 Total Mechanical Energy、FOR HOME, DESK, AND LAB 栏目（题 1–33）与 FURTHER READING。**全章（p.422–443）至此录完。**
- 断点衔接：p.433/434 跨页句按 p.434 扫描续完，行内拼接 `satellite $m$/* p.434 */ is $G M m\/r^2$, where...`（续文以扫描为准：斜杠式 GMm/r²）；另有两处跨页拼接：题 4(c) `the 3-kg mass is/* p.439 */ placed in contact...`、题 20 `from a point/* p.442 */ 20.60 meters...`。源码末尾过时停点注释已删改。
- 改动文件：仅 `chapters/ch24.typ`（末尾续写 + 顶部补行内分式行框 show 规则）、本笔记、`build/agents/cont-ch24/` 临时文件。未动其它文件，未 git。
- **逐页看图清单（11/11 全部看过整页图）**：p0433（只核断点）、p0434、p0435、p0436、p0437、p0438、p0439、p0440、p0441、p0442、p0443（200 dpi，`build/agents/cont-ch24/pages/`）。
- 另做放大裁剪核对（400–500 dpi，`build/agents/cont-ch24/z*.png`）：
  - p.434：续句 GMm/r² 斜杠式；三组 U_r/U_∞ 公式；E = E_K + U_r 公式；(where r = r_e) 下标。
  - p.435：方框标题小型大写；U_P′ − U_P 下标撇号；ΔE_K = −(−GMm/(r+Δr) + GMm/r) 项序；"loses kinetic energy; when" 分号；or 链式公式与分母 r(r+Δr)；F_av 下标；底部 E_K = +GMm/r_e 与 6.24 × 10⁷。
  - p.436：6.24 × 10¹⁰；E_K = GMm/r_e = ½mv_e²；½v_e² = GM/r_e = 6.24 × 10⁷ joules/kg；"1(m/sec)²"（数字版写作 $1 ("m/sec")^2$ = 1 joule/kg）；√(12.48 × 10⁷) = 1.12 × 10⁴；any 斜体；mv²/r_e 与 GMm/r_e²；E = E_K + U 两行；binding energy = + ½GMm/r_e；3.12 × 10¹⁰；total energy 斜体。
  - p.437：−GMm/r_e 拼接、6.24 × 10¹⁰（just twice...）、4 or 5 × 10⁹、GM_sun m_earth / 2r_o 下标、2 × 10³³、E = ½mv² − GMm/r、−E = GMm/r − ½mv²（"binding energy of:" 冒号）、图 24-15 图题全文。
  - p.438：题 1–5 全文（4.0 kg、3.0 m/sec、120 newtons、F = 100x、x = 0.40 m、0.10 m、3-kg mass）；图 24-16。
  - p.439：题 5(c)–10（1.0 kg、10 m/sec、0.20 m、8.0 m/sec、0.2 m、20 newtons、9.* 星号）；图 24-17（整宽框图，扫描左缘裁切致图号印作 "-17"，按序列还原）、24-18。
  - p.440：整页两图 24-19、24-20，无正文。
  - p.441：题 11–20（F = 200x、0.100 meter、0.500-kg、m₁ = 3 kg、m₂ = 1 kg、17.*、40 newton/m、0.80-kg、0.15 m、0.200-kg）；图 24-21（同上裁切，"-21"）。
  - p.442：题 20 续–30（10r_e、**10³-kg rocket**（整页图上曾疑 10⁴，放大确认为 10³）、0.50 × 10⁻¹⁰、F = 2.3 × 10⁻²⁸/r²）；题 22 括号分式 (1/r′ − 1/r)；图 24-22、24-23。
  - p.443：题 31–33（0.10 m、6.0 m、12-newton、v_0）；FURTHER READING 四条书目标点逐字核对。

## ② #unclear 与 #todofig 清单

- **#unclear：无**。全部文字、数字、公式均已在整页图或放大图上确认。
- **#todofig 新增 10 处**（24-14…24-23，均占位待插图批次；已有 24-1…24-13 未动）：
  - 24-14（p.434 右栏上部）Force–Separation 曲线（r′、r，深灰阴影 r→∞）；
  - 24-15（p.437 右栏下部）灰度半色调照片：玩具旋转木马装置（标 M 重物）；
  - 24-16（p.438 右栏下部）For Problem 5 坐标图；
  - 24-17（p.439 底部整宽框图）For Problem 7 三幅 (a)(b)(c)（原书印于题 10 之后，照录阅读顺序）；
  - 24-18（p.439 右栏）For Problem 10 溜冰鞋装置线条画；
  - 24-19（p.440 上）For Problem 13 弹簧枪剖面；
  - 24-20（p.440 下）For Problem 16 Displacement–Time 网格图；
  - 24-21（p.441 顶部整宽框图）For Problem 18 轨道侧视图；
  - 24-22（p.442 右栏上部）For Problem 21 落球压簧；
  - 24-23（p.442 右栏下部）For Problem 30 地球轨道图。
  - 24-17、24-19、24-20、24-21 的 `#todofig` 缩进并入题 10 列表项内（p.440 为整页插图页、24-21 在题 11 前），避免 `#sidebar` 有序列表编号重启（ch23 坑）；`// FIG` 注释均已登记类型与印刷页。

## ③ 疑似原书错误

- 无新增。数字自洽抽验：逃逸动能 6.24 × 10⁷ J/kg（v_e² = 12.48 × 10⁷ → v_e ≈ 1.117 × 10⁴ ≈ 1.12 × 10⁴ m/sec ✓）；轨道结合能 3.12 × 10¹⁰ = 6.24 × 10¹⁰ 之半 ✓；上批 p.433 脚注 "More accurately. his" 标点问题仍待负责人定夺（未改）。

## ④ 新发现的表外写法

- **多字母斜体下标 `F_av`**：Typst 数学里 `F_(av)` 报 unknown variable，本批用 `F_("av")`（正体下标）呈现；原书下标 av 疑为斜体，如需严格复刻可在插图/统一批次再议。
- 词语下标 `M_sun`、`m_earth` 用 `M_("sun")`、`m_("earth")`（正体词下标），`r_o` 用 `r_o`。
- 单字下标照旧：`U_r`、`U_oo`（∞ 下标）、`v_e`、`r_e`、`m_1`、`m_2`、`v_0`。
- 行内分式行框 show 规则已按 ch06 先例补进章文件顶部（TERMINOLOGY 待定项，未动 common/）。

## ⑤ 单章编译结果

- `typst compile build/agents/new-ch24a/main.typ build/agents/cont-ch24/out.pdf --root . --font-path fonts --ignore-system-fonts`：**无错误、无警告**（首轮 `F_(av)` 报 unknown variable，改为 `F_("av")` 后通过）。
- 输出 22 页（front matter 4 + 正文 18）。已导出 `c-9…c-22` PNG 逐页核对：断点续句通顺、∞ 下标、根式、or 链式公式、证明方框（smallcaps 标题 + 行内数学）、FOR HOME 列表编号 1–33 连续不重启、8 处 `#short-problem` 星号框（题 1、2、9、17、24、25、26、31）、10 处新 todofig、FURTHER READING 书目均正常。

## ⑥ 障碍

- 无阻塞。两点待统一批次定夺：④ 的 `F_("av")` 正体呈现；FOR HOME 栏目内 `/* p.439 */` 页界标在题 4(c) 拼接处（p.439 首行），题 5(c) 同页未再标。

## ⑦ 停点

- **全章（p.422–443）已录完**，无遗留页。后续工作：插图批次（24-1…24-23 共 23 张 todofig）、逐章核对、`F_("av")` 等呈现方式统一。
