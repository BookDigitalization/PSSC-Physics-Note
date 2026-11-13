# PSSC Physics 数字版构建配方
# 所有 Python 调用一律 uv run；禁止裸 python / pip

book := "pssc-physics-2e-zh"
pdf  := "original/Physics, 2nd Edition (PSSC (Physical Science Study Commitee)).pdf"
out  := "build/" + book + ".pdf"

# 编译整书并检查成书 PDF；typst 有任何警告输出即失败
check:
    typst compile books/{{book}}/main.typ {{out}} --root . --font-path fonts --ignore-system-fonts
    uv run python scripts/audit-pdf.py {{out}}

# 列出遗留的 #unclear / TODO（有遗留时退出码非 0）
todo:
    uv run python scripts/todo.py

# 按印刷页码渲染原书扫描页
pages range dpi="150":
    uv run python scripts/render-pages.py "{{pdf}}" {{range}} --dpi {{dpi}}

# 本地打 tag（不推送）；推送仍需项目负责人明确同意
tag version:
    just check
    just todo
    git tag -a {{book}}-v{{version}} -m "{{book}} v{{version}}"
