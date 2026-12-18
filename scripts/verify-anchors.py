"""锚点核对（翻译版的 RED-GREEN 测试）。

对每章比对英文底本与简体中文分册的三类结构锚点：
  1. 节标题数量（^== ...）
  2. 图号序列（#fig("N-M") / #plate("18-X")，含顺序）
  3. 简答题数量（#short-problem(）

全对齐退出 0；任一不符退出 1。一律经 uv 调用：
  uv run python scripts/verify-anchors.py          # 全书 34 章
  uv run python scripts/verify-anchors.py 1 2 3    # 指定章
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EN = ROOT / "books/pssc-physics-2e/chapters"
ZH = ROOT / "books/pssc-physics-2e-zh-hans/chapters"

SECTION = re.compile(r"^==\s+", re.M)
FIG = re.compile(r'#(?:fig|plate)\("([^"]+)"')
SHORT = re.compile(r"#short-problem\(")


def anchors(path: Path) -> tuple[int, list[str], int]:
    text = path.read_text(encoding="utf-8")
    sections = len(SECTION.findall(text))
    figs = [f for f in FIG.findall(text) if not f.startswith("todo")]
    shorts = len(SHORT.findall(text))
    return sections, figs, shorts


def main(argv: list[str]) -> int:
    if argv:
        chapters = []
        for arg in argv:
            n = int(arg)
            if not 1 <= n <= 34:
                print(f"章号超范围：{arg}（应为 1-34）")
                return 2
            chapters.append(n)
    else:
        chapters = list(range(1, 35))

    failed: list[int] = []
    for n in chapters:
        en_path = EN / f"ch{n:02d}.typ"
        zh_path = ZH / f"ch{n:02d}.typ"
        if not en_path.exists() or not zh_path.exists():
            print(f"ch{n:02d}: 缺少源文件（底本或译本不存在）")
            failed.append(n)
            continue
        en_s, en_f, en_q = anchors(en_path)
        zh_s, zh_f, zh_q = anchors(zh_path)
        problems = []
        if zh_s != en_s:
            problems.append(f"节标题数 {zh_s} != 底本 {en_s}")
        if zh_f != en_f:
            problems.append(f"图号序列不符：译本 {len(zh_f)} 个 / 底本 {len(en_f)} 个")
            if zh_f and en_f:
                for i, (a, b) in enumerate(zip(en_f, zh_f)):
                    if a != b:
                        problems.append(f"  第 {i+1} 个图号：译本 {b!r} != 底本 {a!r}")
                        break
        if zh_q != en_q:
            problems.append(f"简答题数 {zh_q} != 底本 {en_q}")
        if problems:
            failed.append(n)
            print(f"ch{n:02d}: RED")
            for p in problems:
                print(f"  - {p}")
        else:
            print(f"ch{n:02d}: GREEN（节 {en_s} / 图 {len(en_f)} / 简答 {en_q}）")

    print(f"\n结果：{len(chapters) - len(failed)}/{len(chapters)} 章 GREEN")
    if failed:
        print("未通过章：" + ", ".join(f"{n:02d}" for n in failed))
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
