"""Generate the results and the parameter tables from paired receipts."""
from pathlib import Path
from decimal import Decimal
from fractions import Fraction as F
from hashlib import sha256
from math import ceil
from common import load
from params import config,grids,settings
folders=['receipts','replayed']
def log(folder,name):
    return Path(folder,name+'.stdout').read_text().splitlines()
def timing(folder,name):
    return Decimal(Path(folder,name+'.time').read_text().split()[0])
def line(*values):
    return '|'+ '|'.join(map(str,values))+'|\n'
def row(name,prefix):
    a,=[v for v in log('receipts',name+str(d)) if v.startswith(prefix)]
    return a.split()
rows=[[s.split(' | ') for s in log(folder,'summary')[1:-1]] for folder in folders]
assert all(len(r)==len(settings) for r in rows)
for a,b in zip(*rows):assert a[:7]==b[:7]
s=r"""# T79 continuum certificates

Under the stationary attainment and rigidity assumptions in [the proof](proof.md), each passing row gives $W_d<\Delta_{\rm LP,d}$. The gap $b-C_d$ bounds $r_{u,d}-f_d$ from below. The LP columns satisfy $\text{lower}\le1/C_d\le\Delta_{\rm LP,d}<\text{upper}$.

| d | C_d | b | gap | LP lower | LP upper | boxes | fresh s | peak KiB | status |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---|
"""
for v in rows[0]:
    s+=line(*v,'PASS')
s+="""
| d | primal leaves | spatial / frequency entries | G / S compact leaves | S nodes | radial leaves | origin margin floor at 10⁹ | secondary boxes | unresolved |
|---:|:---|:---|:---|---:|:---|---:|---:|---:|
"""
hards=''
from ast import literal_eval
cross=[]
params="""### Exact angular and interpolation checks

Each row uses L = 32000, B = 1000, angular search degree 20 and primal degree 79. The angular degree is the highest nonzero Gegenbauer index. For F9 #1 the exact third derivative majorant is below 150000000. The cost ceiling rounds up its product with 10⁸/(8L³) in angular ordinate units. The endpoint pad covers this cost. The left endpoint uses the indicated first-cell bound and an exact ceiling at −1. The final columns give the base correction budget before endpoint adjustments. The correction for a node with adjacent second difference maximum z is the displayed integer plus floor(z/8).

| d | radial degree | angular degree | exact third derivative majorant | fourth majorant ceiling | cost ceiling | endpoint pad | first cell | angular fix | kernel fix |
|---:|---:|---:|:---|---:|---:|---:|:---|---:|---:|
"""
tot=[0]*12
for d in settings:
    l=row("primal","PRIMAL PASS")
    a=row("dual","DUAL PASS")
    t=row("dual","compact leaves")
    r=row("bessel","origin ")
    z=row("bessel","triangle boxes")
    assert z[-1]=='0]'
    s+=line(d,' / '.join(l[3:5]),' / '.join(a[4:6]),' / '.join(t[4:6]),t[-1],' / '.join(r[4:6]),r[2],z[4],0)
    w=row("dual","series tests")
    counts=literal_eval(" ".join(row("bessel","horner tests and calls")[4:]))
    limits=row("bessel","signed angular and curvature")[-2:]
    assert len(counts)==4 and all(0<n<=v for n,v in counts)
    cross.append([d,int(w[-2]),int(w[-1]),sum(n for n,v in counts),sum(v for n,v in counts),*limits])
    fields=l[3:5]+a[4:6]+t[4:6]+[t[-1]]+r[4:6]+[z[2],z[4],w[-2]]
    tot=[u+int(v) for u,v in zip(tot,fields)]
    a=row("bessel","hard secondary")
    v=row("bessel","hard vertex")
    pts=[int(y.split()[-2]) for y in log("receipts","points") if y.startswith(str(d)+' ')]
    assert len(pts)==38
    factor=F(10**12,8*grids[d]**2).denominator
    hards+=line(d,', '.join(a[4:]),a[3],F(int(a[2]),factor),v[2],min(pts))
    p=load('bessel',d)[1]
    j=max(i for i,x in enumerate(p) if F(x))
    fix=row('bessel','fix ')
    audit,=[v.split() for v in log('receipts','bounds') if v.startswith(f'd {d} ')]
    f9,=[v.split() for v in log('receipts','bounds') if v.startswith(f'F9 {d} ')]
    p3=F(row('bessel','p3 exact')[-1])
    assert int(audit[-5])==ceil(p3) and p3==F(f9[4])<150000000
    cost=F(fix[-1])
    assert cost==F(f9[7])==p3*10**8/(8*32000**3)<int(fix[4])
    branch={'True':'convex','False':'Taylor'}[f9[-1]]
    params+=line(d,config[d][-1],j,p3,audit[-4],ceil(cost),fix[4],branch,fix[1],fix[2])
s+=f"""
Each pass covered **{tot[9]:,} boxes** with **{tot[10]:,} secondary acceptances** and **zero unresolved**. The totals are {tot[0]:,} / {tot[1]:,} primal leaves, {tot[7]:,} / {tot[8]:,} radial leaves, {tot[2]} spatial entries, {tot[3]} frequency entries, {tot[4]} compact G leaves, {tot[5]} compact S leaves and {tot[6]:,} S nodes. The control is separate.

## Independent point checks

The [outward recurrence audit](receipts/points.stdout) passed {len(settings)*38} checks per pass. Each dimension includes collapse, (0,h,h) and the centers and eight corners of four boxes chosen by exhaustive traversal. The indices below describe the box with the smallest strictly positive secondary excess, in units of 1/G. The last two columns give minima over all secondary acceptances and over all audited points, respectively.

| d | lower indices | k | least excess × 10¹² | least vertex bound × 10¹² | audit minimum lower × 10²⁴ |
|---:|:---|---:|---:|---:|---:|
"""+hards
s+="""
## Replay and resource use

| pass | main stages s | peak KiB | control s | points s | bounds s | total proof and audit s |
|:---|---:|---:|---:|---:|---:|---:|
"""
for folder,r in zip(folders,rows):
    seconds=sum(Decimal(v[7]) for v in r)
    rss=max(int(p.read_text().split()[2]) for p in Path(folder).glob('*.time'))
    t,u,v=[timing(folder,k) for k in ('bessel24','points','bounds')]
    s+=line(f'[{folder}]({folder}/summary.stdout)',seconds,rss,t,u,v,seconds+t+u+v)
s+=f"""
Times sum the recorded hundredths of seconds from GNU time. Main stages include primal, dual and radial/triangle verification, with discovery in the fresh run. Compilation, environment capture, comparison, reporting and packaging are excluded from the time totals. Peak KiB is the greatest recorded process RSS.

The [comparison](receipts/comparison.stdout) checks all {1+len(settings)*3} proof outputs after discovery prefixes, the full point and bounds logs, and resource limits. The [negative control](receipts/bessel24.stdout) fails at 518.250 as required. Its upper ceiling is {log('receipts','bessel24')[-3].split()[-1]} in units of 10⁻⁹. See [reproduction instructions](README.md).

## SHA-256 of exact coefficients

"""
hashes=Path('receipts/coefficients.sha256').read_text()
assert hashes==Path('replayed/coefficients.sha256').read_text()
for a in hashes.splitlines():
    h,p=a.split()
    assert sha256(Path(p).read_bytes()).hexdigest()==h
totals=[sum(row[k] for row in cross) for k in range(1,5)]
s+='~~~\n'+hashes+'~~~\n'
Path('results.md').write_text(s)
template=Path('proof-template.md').read_text()
Path('proof.md').write_text(template.replace('@DERIV@',params+'\nSee [the coefficient SHA-256 table](results.md#sha-256-of-exact-coefficients) and [the exact endpoint and energy audit](receipts/bounds.stdout).'))
details='\n'+Path('checks-template.md').read_text()
details+=''.join(line(*r) for r in cross)
details+=line('total',*totals,'','')
details+='\nThe signed upper bounds are strictly below 9223372036854775807. See [independent rational checks](receipts/bounds.stdout) for the seed energies, F9 endpoint calculations and the remaining signed limits.\n'
s+=details+'\n'+params
Path('results.md').write_text(s)
sproof=Path('proof.md').read_text()+'\n## Archived coefficient hashes\n\nSHA-256 values common to discovery and replay follow.\n\n~~~\n'+hashes+'~~~\n'
Path('proof.md').write_text(sproof)
