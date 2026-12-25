"""Two radial polynomials, with the second kernel shifted by half a period."""
from math import comb, factorial, ceil
from fractions import Fraction as Q
from radial import transform


def translate(p,a):
    return [sum(comb(j,i)*p[j]*a**(j-i) for j in range(i,len(p)))
            for i in range(len(p))]


def at(p,x):
    n=0
    for a in reversed(p):
        n=n*x+a
    return n


def verify(data,high=False):
    assert set(data)=={"end","coeff"}
    end=data["end"]
    assert end==(295 if high else 234) and len(data["coeff"])==2
    d=51 if high else 39
    def expand(row):
        assert len(row)==d+1
        return [(-1)**i*(factorial(d)//factorial(i))*sum(
                comb(j+5,j-i)*row[j] for j in range(i,d+1)) for i in range(d+1)]
    p,a=map(expand,data["coeff"])
    q,r=transform(p),transform(a)
    for f,g,row in zip((p,a),(q,r),data["coeff"],strict=True):
        assert transform(g)==f
        assert g==expand([(-1)**j*x for j,x in enumerate(row)])
    def cover(v,level=0):
        if min(v)>0:
            return 1,level
        assert level<24 and v[0]>0 and v[-1]>0
        left,right=[],[]
        while v:
            left.append(v[0]<<(len(v)-1))
            right.append(v[-1]<<(len(v)-1))
            v=[x+y for x,y in zip(v,v[1:])]
        l,u=cover(left,level+1)
        h,w=cover(right[::-1],level+1)
        return l+h,max(u,w)
    tests=[]
    for f in (q,r):
        v=[sum(f[i]*end**i*comb(d-i,j-i) for i in range(j+1))
                          *factorial(j)*factorial(d-j) for j in range(d+1)]
        assert (v[0],v[-1])==(factorial(d)*f[0],factorial(d)*at(f,end))
        tests.append(list(cover(v)))
    for m in range(16,end):
        assert at(p,m)+(-1)**m*at(a,m)<0
    tails=[translate(z,end) for z in (q,r,[-x-y for x,y in zip(p,a)],
                                             [-x+y for x,y in zip(p,a)])]
    assert all(min(z)>0 for z in tails)
    def atan(n,h):
        return sum(Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(h))
    low=16*atan(5,12)-4*atan(239,5)
    pi_upper=16*atan(5,13)-4*atan(239,6)
    origin=p[0]+a[0]
    assert min(origin,q[0])>0
    lo=(2*low)**6*q[0]/origin
    hi=(2*pi_upper)**6*q[0]/origin
    assert 0<lo<hi<ceil(lo) and int(1000*lo)==int(1000*hi)
    extra={}
    if high:
        # Include the signed coefficient sums so the complete expansion is checked.
        extra=dict(checks=[sum((i+1)*x for i,x in enumerate(row)) for row in data["coeff"]],
                   tail_min=[min(row) for row in tails],
                   shell_margin=min(-at(p,m)-(-1)**m*at(a,m) for m in range(16,end)))
    return dict(**extra,degree=d,end=end,shells=end-16,tails=len(tails),certificates=tests,
                origin=origin,dual=q[0],floor_milli=int(1000*lo),lower=ceil(lo))
