"""用法: uv run python build/recheck/trig/diff.py PAGE transcription.txt
PAGE ∈ 663/664/665/666。转录文件每行：`D | v0 v1 ... v10 | D2`（D 为左侧度数，D2 为右侧度数，v 为 11 个数值，原样抄印刷字样，如 .0017 / 1.003 / 573.0 / ∞）。
把转录逐格与 appendix.typ 源码比对，打印所有不一致处。"""
import re, sys
page, tf = int(sys.argv[1]), sys.argv[2]
src = open('books/pssc-physics-2e/back-matter/appendix.typ').read().splitlines()
rows = {}
tab = 'sin'
for ln in src:
    if 'tan (read down)' in ln: tab = 'tan'
    m = re.match(r'\s*\[(\d+)°\],((?:\s*\[[^\]]*\],?){11})\s*\[(\d+)°\],?', ln)
    if m:
        rows[(tab, int(m.group(1)))] = (re.findall(r'\[([^\]]*)\]', m.group(2)), int(m.group(3)))
tab = {663: 'sin', 664: 'sin', 665: 'tan', 666: 'tan'}[page]
lo = 0 if page in (663, 665) else 45
want = range(lo, lo + 45)
got = {}
for ln in open(tf):
    ln = ln.strip()
    m = re.match(r'(\d+)°?\s*\|\s*(.*?)\s*\|\s*(\d+)°?\s*$', ln)
    if not m: continue
    vals = m.group(2).split()
    got[int(m.group(1))] = (vals, int(m.group(3)))
bad = 0
for d in want:
    if d not in got: print('MISSING row', d); bad += 1; continue
    gv, gr = got[d]; sv, sr = rows[(tab, d)]
    if gr != sr: print(f'{d}° right label: scan {gr} source {sr}'); bad += 1
    if len(gv) != 11: print(f'{d}° has {len(gv)} values'); bad += 1; continue
    for k, (a, b) in enumerate(zip(gv, sv)):
        if a != b: print(f'{d}° col{k}: scan {a} source {b}'); bad += 1
print(f'page {page}: {len(want)} rows, {bad} differences')
