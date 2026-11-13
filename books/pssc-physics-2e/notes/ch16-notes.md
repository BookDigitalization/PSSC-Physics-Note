# ch16 录入报告（第一批：p.268–278）

录入员：ch16 前半批次 agent（代号 new-ch16a），2026-11-13。

## ① 完成页范围与看图清单

- 范围：**p.268–278**（Ch.16 "Waves and Light" 共 14 页的前 11 页；p.279–281 留给后续批次，未写）。
- 新建文件：`books/pssc-physics-2e/chapters/ch16.typ`、本报告；临时文件在 `build/agents/new-ch16a/`（pages、clips、main.typ、clip*.py）。未改其它文件，未 git。
- **逐页看图清单（11/11 全看）**：p0268、p0269、p0270、p0271、p0272、p0273、p0274、p0275、p0276、p0277、p0278（均 200 dpi 整页 + 存疑处 clip 放大 300–400 dpi）。
- 放大核对点：p.268 converging/diverging（正体）；p.269 `_normal_` 斜体；p.270 Fig 16-7 图内标注（`a + i = 90°`、`a + i' = 90°`、`∴ i = i'`，小写斜体 a）与 `labelled` 双写；p.272 `_periodic_/_period_/_frequency_` 斜体与 `wavelength λ (lambda)`；p.273 Fig 16-12 标注（A、B 与 A、B′）、`_both_` 斜体；p.274 脚注全文；p.275 Newton(1669)/Huygens(1677)/1862/1883/1.33；p.276 `_dispersion_`、`(i.e., decreased…)`、`_dispersive_ medium`、脚注全文；p.277 "wave lengths"（两词，原书如此）；p.278 习题 1–7 与 Fig 16-21 角度（20°/50°）、Section 11-7。

## ② unclear / todofig 清单

- `#unclear`：**0 处**（所有存疑处均已放大确认，无需黄底标注）。
- `#todofig`：**21 处**（Fig. 16-1 … 16-21，均附 `// FIG 16-N` 注释，含类型、印刷页、图注全文与图中标注）：
  - 线条图（可 CeTZ 重绘）：16-1（波形剖面 crests/troughs）、16-4（扩展圆脉冲）、16-5（圆脉冲小段）、16-7（入射斜挡板几何，含公式 a + i = 90° 等）、16-8（直波反射几何）、16-12（频闪快门两图 A/B 与 A/B′）、16-15（折射几何，含 sin i/sin r = λ₁/λ₂ = constant）、16-18（波纹槽布置）、16-21（For Problem 3，角度 20°/50°）。
  - 照片（裁剪位图）：16-2（波纹槽装置）、16-3（直脉冲两时刻）、16-6（斜挡板反射）、16-9（圆脉冲反射上下两幅）、16-10（周期直波）、16-11（周期圆波）、16-13（深浅水折射）、16-14（边界折射）、16-16（低频折射）、16-17（高频折射）、16-19（开口衍射）、16-20（三幅不同波长，λ/w = 7/10、5/10、3/10）。

## ③ 疑似原书错误 / 表外写法

- 无数字类原书错误发现。两处原书自身的不一致，**照录**：
  1. p.277 "diffraction of water waves of different **wave lengths**"（两词），同段稍后用 "wavelengths"（一词）——原书如此。
  2. p.270–271 "labelled"（英式双写），本批其余处用 "labeled" 类词未出现，无需处理。
- Fig 16-7 图内公式用小写斜体 `a`（不是 α），放大确认；绘图批次照此重绘。

## ④ 单章编译结果

- `build/agents/new-ch16a/main.typ`（`#counter(heading).update(15)` + include ch16.typ）编译：**无错误、无警告**（两轮均通过）。
- 导出 PNG（正文 c-5…c-13，共 9 页）与原书 p.268–278 逐段核对：文字、公式（v = l/t、v = λ/T、v = fλ、sin i = λ₁/AB、(sin i)/(sin r) = λ₁/λ₂ = constant、n₁₂ = λ₁/λ₂ = v₁/v₂）、两处 `*` 脚注（均按原书星号编号）、习题 1–7、图题全部一致。
- 过程中修正两处：`deg` 在 Typst 数学中渲染为字面字母 → 改用 `°` 字符（题 2、题 4）；跨页断段 6 处改为行内 `/* p.N */` 连接（"but in practice / it is rather difficult"、"the wave- / length"（还原 wavelength）、"shorter than λ₁, / the wavelength in the deep part"、"call the / constant"、"we see the re- / fraction"（还原 refraction）、"the amount of bend- / ing"（还原 bending））。

## ⑤ 障碍

- 无实质障碍。Git Bash 偶发 `add_item` 崩溃，改用 PowerShell 执行编译；MuPDF 报 `unknown keyword: 'Qq'` 噪音不影响渲染输出。

## ⑥ 停点

- 停在 **p.278 末 / p.279 首**：FOR HOME, DESK, AND LAB 第 7 题只录到原书 p.278 页末断词 "…the circular pulse originat-"，行内标 `/* p.279 */`，源码尾有注释说明。p.279–281（第 7 题续完、可能的更多习题 / FURTHER READING 等）待后续批次。
