"""列出源码里遗留的 #unclear / TODO；有遗留时退出码为 1。

一律经 uv 调用：uv run python scripts/todo.py
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATTERNS = (
    (re.compile(r"#unclear\["), "unclear"),
    (re.compile(r"\bTODO\b"), "TODO"),
    (re.compile(r"#todofig\("), "todofig（插图待重绘）"),
)


def main() -> int:
    files = sorted(
        [*ROOT.glob("books/**/*.typ"), *ROOT.glob("common/**/*.typ")]
    )
    hits = []
    for path in files:
        text = path.read_text(encoding="utf-8")
        in_block = False
        for lineno, line in enumerate(text.splitlines(), 1):
            probe = line
            if in_block:
                if "*/" in probe:
                    in_block = False
                continue
            if probe.lstrip().startswith("//"):
                continue
            if "/*" in probe and "*/" not in probe:
                in_block = True
                probe = probe.split("/*", 1)[0]
            for pattern, name in PATTERNS:
                if pattern.search(probe):
                    hits.append((path.relative_to(ROOT).as_posix(), lineno, name, line.strip()[:100]))
    for path, lineno, name, snippet in hits:
        print(f"{path}:{lineno}: {name}: {snippet}")
    if hits:
        print(f"\n共 {len(hits)} 处遗留")
        return 1
    print("没有遗留的 #unclear / TODO")
    return 0


if __name__ == "__main__":
    sys.exit(main())
