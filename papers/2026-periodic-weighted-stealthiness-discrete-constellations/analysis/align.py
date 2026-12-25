"""Signs from a principal direction of the second harmonics."""
from fractions import Fraction as Q
from math import ceil, isqrt, comb
from itertools import product


def up(q):
    scale = 10**8
    n = isqrt(q.numerator*scale**2//q.denominator)
    v = Q(n,scale)
    if v*v < q:
        v += Q(1,scale)
    assert v >= 0 and v*v >= q
    return v


def check(data,n):
    assert n == 48
    eta,loss,e = [Q(*data[k]) for k in ("eta","loss","energy")]
    assert 0 < loss < eta < Q(1,2) and 2*loss*(1-loss) > eta
    spread = 9*(1-(1-loss)**2)
    assert 1-spread > Q(995,1000)**2 and spread <= 2*(1+Q(995,1000))*e
    # Average the sign polynomial over all distinguished indices.
    co = {}
    for s in product((-1,1),repeat=9):
        vals = [(1+x)*((1+sum(s)-x)**2-1) for x in s]
        co[s.count(-1)] = Q(sum(vals),9*160)
        assert min(vals) >= 0
    assert co[0]==1 and co[1]==Q(8,15)
    linear = Q(8+2*8,160)
    quad = Q(2*(comb(8,2)+8),160)
    cube = Q(2*comb(8,2),160)
    assert (linear,quad,cube)==(Q(3,20),Q(9,20),Q(7,20))
    def cap(m,other):
        return m/20+linear*up(other*e/9)+(linear+2*quad+3*cube)*e/9
    # A deficient cell for every triple. Use a distinguished index in
    # the triple. The linear coefficients there partially cancel.
    inside = Q(8+2*2,160)
    assert max(Q(8,160),Q(2,160))*2 < Q(1,8)
    leak = Q(3,8)+2*linear-4*inside
    assert leak==Q(3,8)
    cost=(Q(3+3*2+3,8)+2*(linear+2*quad+3*cube))
    cut=Q(27,100)
    margin=cut/40-leak*up((1-cut)*e/9)-cost*e/9
    assert margin>0
    # Middle mass range. Bound all large-layer single lifts together.
    assert 22**2 <= 512
    # 2(1-cos(t/2)) <= (3/5) sin^2(t) for |t|<=pi/2.
    assert 2*Q(141,200)**2 <= 1 and 2*Q(141,200)**2*(1+Q(141,200))*Q(3,5) >= 1
    middle=[]
    for i in range(40,270):
        a,b=Q(i,1000),Q(i+1,1000)
        small=ceil(a/cap(b,1-a))
        r=n-1-small
        assert r>=0
        estimates=[]
        for j in range(r//2+1):
            count=r-2*j
            estimates.append(j*cap(1-a,b)+count*b/22+up(count*e*Q(3,5)))
        middle.append(1-b-max(estimates))
    assert min(middle)>0
    # Small layer below 1/25. A single coefficient of the odd tensor.
    tiny=Q(1,25)
    near=cap(Q(1),tiny)/co[1]
    assert near < Q(1,10)
    assert sum(comb(5,j) for j in range(2,6)) == 26
    # Bound the opposite layer by a fifth power.
    single=up(near*e/2)+e/2+(tiny+Q(5,3)*up(tiny*e)+Q(26,9)*e)/22
    margins=[]
    for j in range(3):
        slack=(Q(1,8)-Q(j,20))*(1-tiny)
        slack-=Q(3,8)*up(tiny*e/9)+Q(12,8)*e/9
        slack-=j*(cap(Q(1),tiny)-Q(1,20))+(5-2*j)*single
        margins.append(slack)
    assert min(margins)>0
    return dict(threshold=str(1-eta),energy=str(e),balanced_margin=str(margin),
                middle_bins=len(middle),middle_margin=str(min(middle)),
                neighbor=str(near),single=str(single),tiny_margins=list(map(str,margins)),minimum=n)

