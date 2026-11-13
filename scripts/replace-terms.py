"""按 tsv 批量替换章文件里的文字（先试运行，--apply 才写入）。

一律经 uv 调用：
  uv run python scripts/replace-terms.py --book pssc-physics-2e-zh --map terms.tsv
  uv run python scripts/replace-terms.py --book pssc-physics-2e-zh --map terms.tsv --apply

terms.tsv 每行：旧词<TAB>新词；以 "re:" 开头的旧词按正则处理。
跳过 // 与 /* */ 注释、跳过 Typst 标题行；替换前逐处检查命中数。
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def read_map(path: Path) -> list[tuple[re.Pattern, str, str]]:
    rules = []
    for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        parts = line.split("\t")
        if len(parts) != 2:
            raise SystemExit(f"{path}:{lineno}: 需要 '旧词<TAB>新词' 两列")
        old, new = parts
        is_re = old.startswith("re:")
        pattern = re.compile(old[3:] if is_re else re.escape(old))
        rules.append((pattern, new, old))
    return rules


def comment_mask(text: str) -> str:
    """把注释字符替换为空格（保持长度与换行），非注释部分保持原样。"""
    masked = list(text)
    for m in re.finditer(r"/\*.*?\*/", text, re.S):
        for i in range(m.start(), m.end()):
            if text[i] != "\n":
                masked[i] = " "
    for m in re.finditer(r"//[^\n]*", text):
        for i in range(m.start(), m.end()):
            masked[i] = " "
    return "".join(masked)


def replace_text(text: str, rules) -> tuple[str, list[str]]:
    report = []
    for pattern, new, label in rules:
        count = skipped = 0
        while True:
            mask = comment_mask(text)
            target = None
            for m in pattern.finditer(text):
                if mask[m.start():m.end()] != m.group():
                    continue  # 落在注释里
                line_start = text.rfind("\n", 0, m.start()) + 1
                if text[line_start:].lstrip().startswith(("= ", "== ", "=== ")):
                    skipped += 1
                    continue
                target = m
                break
            if target is None:
                break
            text = text[: target.start()] + new + text[target.end():]
            count += 1
            if new == "" or new in label:
                break  # 防止替换串再次命中同一规则造成死循环
        report.append(f"{label!r} -> {new!r}: 替换 {count} 处，跳过标题行 {skipped} 处")
    return text, report


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--book", default="pssc-physics-2e-zh")
    ap.add_argument("--map", required=True)
    ap.add_argument("--apply", action="store_true")
    args = ap.parse_args()

    rules = read_map(Path(args.map))
    files = sorted((ROOT / "books" / args.book).rglob("*.typ"))
    if not files:
        raise SystemExit(f"没有找到 {args.book} 的 .typ 文件")
    total = 0
    for path in files:
        text = path.read_text(encoding="utf-8")
        updated, report = replace_text(text, rules)
        changed = [line for line in report if "替换 0 处" not in line]
        if not changed:
            continue
        print(path.relative_to(ROOT).as_posix() + ":")
        for line in changed:
            print("  " + line)
        total += sum(int(re.search(r"替换 (\d+) 处", line).group(1)) for line in changed)
        if args.apply and updated != text:
            path.write_text(updated, encoding="utf-8", newline="")
    print(f"合计 {total} 处；{'已写入' if args.apply else '试运行，未写入（加 --apply 生效）'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
