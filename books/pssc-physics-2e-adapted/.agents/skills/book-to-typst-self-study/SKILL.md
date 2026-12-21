---
name: book-to-typst-self-study
description: Turn a local technical book or PDF into a standalone Chinese or requested-language Typst self-study textbook with chapter mapping, first-principles derivations of complex formulas, preserved source equation numbers, explanatory figures, exercises, and compile/render QA. Use when the user wants to learn a book without repeatedly consulting the original, expand lecture notes into a new book, or convert technical source material into detailed derivation-first notes.
---

# Book to Typst Self-Study

> **本项目（PSSC Physics 自学教材）使用须知**：本 skill 是本仓库的主工作流，开始前先读仓库根的 `AGENTS.md`（约定、页码映射、工作流）与 `notes/v1/AGENTS.md`（讲义体例）。
> - 源书：`original/` 下的 PSSC《Physics, Second Edition》扫描 PDF（715 页）。页码映射、OCR 文字层不可靠等情况见 `AGENTS.md`；该 PDF 是扫描图 + OCR，**公式、数据、图中标注必须看渲染出的页面图**，OCR 只用于检索。
> - 输出：讲义放 `notes/<版本>/`，不改动 `original/`；已有版本不覆盖。
> - 目标语言为中文，保留原书章节、图号与有编号的公式；补充推导不编号。
> - 排版用 **Typst**（本机已有 `typst` 0.15.1，无需 TeX Live）。包用固定版本，本机缓存已有 `cetz`、`orange-book`、`showybox` 等；缓存里没有的包首次使用要联网（代理见 `AGENTS.local.md`）。
> - 渲染页面：本机没有 `pdftoppm`，原书页用 `tools/render.py`、裁图用 `tools/crop.py`（均经 `uv run --with pypdfium2 --with pillow python -I`）；成品页可直接 `typst compile --format png --ppi 150`。Python 一律经 `uv`，禁止直接 `python`/`pip`。
> - **字体**：系统没有中文字体，用项目 `fonts/` 里的开源字体（Noto Serif/Sans SC、LXGW WenKai，Typst 族名 `霞鶩文楷`），编译带 `--font-path fonts --ignore-system-fonts`；不得用 SimSun 等商业字体。
> - 按章分批推进；每批完成后向用户汇报并等确认，再做下一批。具体的分章并行流程、栏目框规则、图的处理见 `AGENTS.md` 的 “WORKFLOW” 与 `notes/v1/AGENTS.md` 的 “CONVENTIONS”。

## Objective

Create a self-contained Typst textbook from a local technical book, with enough prerequisite teaching that the reader can follow the argument without opening the source book. Treat the source as a map and verification reference; paraphrase and teach its content instead of copying it wholesale.

Use a derivation-first order: introduce assumptions and governing laws, derive intermediate relations line by line, then place each source-numbered formula at the point where it has just been obtained. Explain every symbol, approximation, sign convention, limiting case, and practical meaning.

## Workflow

### 1. Inventory the source and workspace

1. Locate the source book/PDF and determine its chapter structure, notation, formula numbering, figures, appendices, and bibliography.
2. Inspect the existing workspace before editing. Preserve user changes and do not overwrite an existing version.
3. If a previous lecture-note version exists, copy it to a new version directory and work only there. Keep the old version untouched unless the user explicitly requests in-place editing.
4. Build a chapter/formula map. Record, for every source chapter:
   - concepts and prerequisite knowledge;
   - numbered equations and where they are used later;
   - derivations that the source omits but a beginner needs;
   - figures worth redrawing or selectively cropping;
   - examples, limitations, and exercises.
5. When the source or deliverable is a PDF, use the PDF tooling available on the machine: text extraction for searching, rendered pages for visual decisions. On this machine PyMuPDF is unavailable - render pages with pypdfium2 through `tools/render.py`. For scanned books, OCR text is only a search aid; read the rendered page images before transcribing anything.

### 2. Establish the Typst contract

Use a stable multi-file Typst project unless the user requests another format.

- Put the template, notation helpers, boxes, figure helpers, and equation helpers in `lib.typ`; each chapter is its own `chNN.typ` included from `main.typ`. Pin package versions (`@preview/cetz:0.4.2`).
- Declare units, notation, normalization, coordinate orientation, and time/sign conventions once. Keep them consistent throughout the project.
- Chinese text: set `#set text(lang: "zh", font: (...))` with a Latin font first and an installed CJK font after it; formulas use New Computer Modern Math.
- Make intermediate equations unnumbered by default: `#set math.equation(numbering: none)`.
- Preserve source equation numbers with a helper that displays the source tag and registers a label (verified to compile on Typst 0.15.1):

  ```typst
  #let srceq(tag, lbl, body) = [#math.equation(block: true, numbering: _ => [(#tag)], body)#label(lbl)]
  #srceq("3-8", "eq:book-3-8", $ F = m a $)   // reference with @eq:book-3-8
  ```

  Do not create a second competing numbering scheme for these formulas. Keep the source's hyphenated style (`3-8`, `Fig. 2-1`) when the source uses it.
- Avoid duplicate labels. Use stable semantic labels such as `eq:book-3-8` or `eq:derived-boundary-condition`.

### 3. Write each chapter as a teachable unit

For every chapter, follow this order:

1. State the chapter question and learning route.
2. Supply missing prerequisites before using them. Define symbols, spaces, coordinates, units, and conventions.
3. Introduce the relevant basic law, definition, conservation statement, differential equation, algebraic relation, or geometric rule.
4. Derive the result in small algebraic steps. Do not put a complicated conclusion first and hide the derivation later.
5. Place the source-numbered equation immediately after the derivation and identify its source number.
6. Explain what changes when each parameter or assumption changes.
7. Check dimensions, signs, limiting cases, continuity, positivity/passivity when applicable, and conservation or balance laws.
8. Add a worked numerical or symbolic example and exercises that force the reader to reproduce the derivation.

For every complex formula, explicitly answer:

- What assumptions were used?
- Which basic equations were substituted?
- Which components, cases, or boundary conditions were selected?
- Which unknowns were eliminated and how?
- Where did every factor, sign, root, and approximation enter?
- What changes when the idealization is relaxed?

### 4. Use reusable derivation patterns

Read references/derivation-patterns.md when a chapter contains a formula of the corresponding type. Use the shortest pattern that still leaves no hidden conceptual jump.

Use generic patterns rather than domain-specific templates:

- derive a governing differential equation from the stated local laws, then insert a suitable trial function;
- solve separated coordinate equations and retain only solutions allowed by regularity, decay, symmetry, or endpoint conditions;
- translate interface or endpoint conditions into a linear system, solve it explicitly, and substitute back;
- derive an averaged or effective quantity from a clearly stated averaging and self-consistency rule;
- derive a recurrence, transfer relation, or matrix from endpoint states before solving for observables;
- derive a response model from the underlying balance, storage, dissipation, and driving terms;
- formulate spectral, eigenvalue, or mode problems as a matrix/operator equation and show the characteristic equation;
- derive a transform or coordinate-map rule from invariance of a scalar integral, measure, flux, or geometric quantity;
- use decomposition into components or modes only after explaining completeness, orthogonality, and the physical meaning of the components.

### 5. Handle figures and source attribution

Prefer clean CeTZ (`@preview/cetz`) or other vector redraws for conceptual diagrams. Use cropped source figures only when they materially help and when the use is appropriate; add a caption identifying the source chapter/page or publication.

For CeTZ:

- wrap each figure in a function (`#let fig-2-1() = canvas({...})`) with fixed coordinates and one shared stroke/label style, so figures stay consistent;
- labels must be real text, placed outside arrows and long paths when possible;
- split dense diagrams into smaller figures;
- photographs and halftones are cropped from the rendered scan as grayscale PNG (record the source page), not auto-traced to vector;
- compile and render the page before considering the figure finished.

Never let a figure substitute for a derivation. Explain what the reader should observe and connect each visual element to a symbol, assumption, or equation.

### 6. Preserve correctness and scope

- Distinguish definitions, exact identities, approximations, empirical fits, and source claims.
- State whether a result is local or averaged, static or dynamic, lossless or dissipative, finite or asymptotic, and scalar or tensorial when those distinctions apply.
- Track normalization of measured quantities, amplitudes, fields, coefficients, and boundary data. Re-derive relations if the normalization changes.
- Check all branch choices and orientation conventions against the required regularity, decay, outgoing condition, or balance law.
- Do not claim that one observed signal proves a unique mechanism; list plausible alternatives and the tests that distinguish them.
- Keep the notes independent of the source book while retaining enough source metadata for verification.

### 7. Compile and validate proportionally

After meaningful edits:

1. Compile: `typst compile --root . notes/<version>/main.typ output/main.pdf` (add `--font-path fonts` when using local fonts). Use `typst watch` while writing. Typst resolves cross-references in one run; no repeat passes are needed.
2. Treat every warning as a defect: unresolved or duplicate labels, missing images, font fallback, missing glyphs.
3. Render representative pages to PNG (`typst compile --format png --ppi 150 --pages 5-8 main.typ 'tmp/p{p}.png'`) and look at them.
4. Visually inspect:
   - title page and table of contents;
   - the first page of each chapter;
   - pages containing the longest derivations and source-numbered formulas;
   - pages with CeTZ or cropped figures;
   - chapter endings and appendices.
5. Check for clipped equations, detached or wrong formula tags, bad line breaks, unreadable captions, missing glyphs, overlapping labels, blank pages, and broken links.
6. Put the final PDF under `output/` and keep temporary renders in `tmp/` (both uncommitted).

### 8. Deliver the result

Report:

- the new version directory and final PDF path;
- which chapters and derivation families were expanded;
- the notation, unit, and equation-numbering conventions;
- compilation and visual-QA results;
- whether the previous version was preserved.

Include a concise README in the project describing how to compile, the directory layout, the source-numbering rule, and the independent-study route. Do not add unrelated auxiliary documentation to the skill itself.

## Stop conditions and clarification

Ask the user before proceeding when the requested output would require a materially different document type, an unavailable source, a missing choice that changes the mathematical convention, or use of source figures beyond what is appropriate. Otherwise make conservative assumptions, record them in the lecture notes, and continue.

