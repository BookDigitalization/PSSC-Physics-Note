# PSSC Physics 数字版构建配方
# 所有 Python 调用一律 uv run；禁止裸 python / pip

book     := "pssc-physics-2e"
book-zh  := "pssc-physics-2e-zh-hans"
book-adapted := "pssc-physics-2e-adapted"
pdf      := "original/Physics, 2nd Edition.pdf"
out      := "build/" + book + ".pdf"
out-zh   := "build/" + book-zh + ".pdf"
out-adapted := "build/" + book-adapted + ".pdf"

# 编译整书并检查成书 PDF；typst 有任何警告输出即失败
check:
    typst compile books/{{book}}/main.typ {{out}} --root . --font-path fonts --ignore-system-fonts
    uv run python scripts/audit-pdf.py {{out}}

# 列出遗留的 #unclear / TODO（有遗留时退出码非 0）
todo:
    uv run python scripts/todo.py

# 编译简体中文数字版并检查成书 PDF；typst 有任何警告输出即失败
check-zh:
    typst compile books/{{book-zh}}/main.typ {{out-zh}} --root . --font-path fonts --ignore-system-fonts
    uv run python scripts/audit-pdf.py {{out-zh}}

# 编译中文改编版（自学教材，独立子项目）；字体需放在 books/{{book-adapted}}/fonts
check-adapted:
    typst compile books/{{book-adapted}}/notes/v1/main.typ {{out-adapted}} --root books/{{book-adapted}} --font-path books/{{book-adapted}}/fonts --ignore-system-fonts

# 按印刷页码渲染原书扫描页
pages range dpi="150":
    uv run python scripts/render-pages.py "{{pdf}}" {{range}} --dpi {{dpi}}

# 本地打 tag（不推送）；推送仍需项目负责人明确同意
tag version:
    just check
    just todo
    git tag -a {{book}}-v{{version}} -m "{{book}} v{{version}}"
