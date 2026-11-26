import re, math
src=open('books/pssc-physics-2e/back-matter/appendix.typ').read().splitlines()
rows=[]
for ln in src:
    m=re.match(r'\s*\[(\d+)°\],((?:\s*\[[^\]]*\],?){11})\s*\[(\d+)°\],?',ln)
    if m:
        cells=re.findall(r'\[([^\]]*)\]',m.group(2))
        rows.append((int(m.group(1)),cells,int(m.group(3)),ln))
print(len(rows),'rows')
def fmt(v):
    if v!=v or v==float('inf'): return '∞'
    if v>=100: return f'{v:.1f}'
    if v>=10: return f'{v:.2f}'
    if v>=1: return f'{v:.3f}'
    return f'{v:.4f}'[1:] if v<1 else f'{v:.3f}'
bad=0
for i,(d,cells,rd,ln) in enumerate(rows):
    table='sin' if i<90 else 'tan'
    f=math.sin if table=='sin' else math.tan
    if rd!=89-d: print('LABEL',table,d,rd); bad+=1
    for k,c in enumerate(cells):
        x=d+k/10
        if table=='tan' and x>=89.0 and k==10: exp=None
        v=f(math.radians(x)) if not (table=='tan' and d==89 and k==10) else float('inf')
        if table=='sin' and v>0.99995: e='1.000'
        else: e=fmt(v)
        if c==e: continue
        # numeric tolerance: report diff in last digit
        try:
            cv=float(c.replace('.','0.',1) if c.startswith('.') else c)
            ev=float(e if not e.startswith('.') else '0'+e)
            ulp=10**-(len(c.split('.')[1]) if '.' in c else 0)
            d_ulp=abs(cv-ev)/ulp
        except: d_ulp=999
        print(table,f'{d}° col{k}',c,'expected',e,f'diff {d_ulp:.1f} ulp'); bad+=1
print('mismatches',bad)
