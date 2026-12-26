from pathlib import Path
from decimal import Decimal
from fractions import Fraction as F
folders=['receipts','replayed']
def log(folder,name):
    return Path(folder,name+'.stdout').read_text().splitlines()
def time(folder,name):
    return Decimal(Path(folder,name+'.time').read_text().split()[0])
rows=[]
for folder in folders:
    r=[s.split(" | ") for s in log(folder,'summary')[1:7]]
    assert len(r)==6
    rows.append(r)
    assert all(len(v)==9 for v in r)
for a,b in zip(*rows):assert a[:7]==b[:7]
assert sum(int(v[6]) for v in rows[0])==4377332
def tableline(values):
    return '|'+ '|'.join(map(str,values))+'|'
s="""# T77 verification results

The six certificates give $W_d<\\Delta_{\\rm LP,d}$ for d=33 through 38 under the stationary attainment and rigidity assumptions in [the proof](proof.md). The numerical gap bounds $r_{u,d}-f_d$ from below. The LP columns satisfy lower $\\le 1/C_d\\le\\Delta_{\\rm LP,d}<$ upper.

| d | C_d | b | gap | LP lower | LP upper | boxes | fresh s | peak KiB | status |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---|
"""
for v in rows[0]:
    s+=tableline(v+['PASS'])+'\n'
s+="""
| d | primal leaves | spatial / frequency entries | G / S compact leaves | S nodes | radial leaves | origin margin floor at 10⁹ | secondary boxes | unresolved |
|---:|:---|:---|:---|---:|:---|---:|---:|---:|
"""
def row(name,prefix):
    a,=[v for v in log('receipts',name+str(d)) if v.startswith(prefix)]
    return a.split()
hards=[]
for d in range(33,39):
    l=row("primal","PRIMAL PASS")
    a=row("dual","DUAL PASS")
    t=row("dual","compact leaves")
    r=row("bessel","origin ")
    z=row("bessel","triangle boxes")
    assert z[-1]=='0]'
    s+=tableline([d,' / '.join(l[3:5]),' / '.join(a[4:6]),' / '.join(t[4:6]),t[-1],' / '.join(r[4:6]),r[2],z[4],0])+'\n'
    a=row("bessel","hard secondary")
    v=row("bessel","hard vertex")
    pts=log("receipts","points")
    pts=[int(v.split()[-2]) for v in pts if v.startswith(str(d)+' ')]
    assert len(pts)==38
    factor={33:128,34:288,35:128,36:288,37:169,38:289}[d]
    hards.append(tableline([d,', '.join(a[4:]),a[3],F(int(a[2]),factor),v[2],min(pts)]))
s+="""
Each pass covered **4,377,332 boxes** with **3,393,683 secondary acceptances** and **zero unresolved**. The totals are 2,042 / 2,184 primal leaves, 1,121 / 1,093 radial leaves, 246 spatial entries, 196 frequency entries, 51 compact G leaves, 481 compact S leaves and 11,069 S nodes. The control is separate.

## Adversarial point audit

The independent [direct recurrence audit](receipts/points.stdout) passed 228 evaluations. For each dimension these include two degeneracies and the centers and eight corners of four boxes selected by the exact traversal. The table gives the box with smallest strict secondary excess, using grid indices in units of 1/G. The last two columns refer respectively to the least accepted secondary vertex value over the whole traversal and the lowest outward endpoint among the 38 audited evaluations.

| d | lower indices | k | least excess × 10¹² | least vertex bound × 10¹² | audit minimum lower × 10²⁴ |
|---:|:---|---:|---:|---:|---:|
"""
s+='\n'.join(hards)+'\n'
s+="""
## Replay and resource use

| pass | main stages s | peak KiB | control s | point audit s | total proof and audit s |
|:---|---:|---:|---:|---:|---:|
"""
for folder,r in zip(folders,rows):
    seconds=sum(Decimal(v[7]) for v in r)
    rss=max(int(v[8]) for v in r)
    t,u=time(folder,'bessel24'),time(folder,'points')
    s+=tableline([f'[{folder}]({folder}/summary.stdout)',seconds,rss,t,u,seconds+t+u])+'\n'
s+="""
Times sum the recorded hundredths of seconds from GNU time. The main-stage column covers the three verification stages for each of the six dimensions. Peak KiB is the largest recorded process RSS. Environment capture, compilation, reporting, packaging and the auxiliary bounds check are excluded from the time totals.

The [comparison](receipts/comparison.stdout) checks all 19 proof outputs after discovery prefixes and the full point logs. The [d=24 negative control](receipts/bessel24.stdout) at 518.250 fails its origin condition as required. Its outward ceiling is 518.247837996, the scaled margin floor is −4172 and the half-line tests have 148 / 149 leaves. See [auxiliary rational checks](receipts/bounds.stdout) and [reproduction instructions](README.md).
"""
Path('results.md').write_text(s)
