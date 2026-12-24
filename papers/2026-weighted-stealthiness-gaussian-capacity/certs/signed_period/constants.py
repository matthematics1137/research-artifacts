"""Directed intervals for planar arc geometry and exact higher dimensional gaps."""
from fractions import Fraction as Q
from math import factorial as fac
from mpmath import iv as m

m.dps=45

def arcs(offset):
    p=m.mpf(offset)
    a=m.pi/8
    t=m.tan(a)
    e=p/m.sqrt(2)
    w=m.sqrt((e+1)**2+(e-t)**2)
    r=(w*w+3)/(2*w)
    h=m.sqrt(4-r*r)
    x=-1+(r*(e+1)-h*(e-t))/w
    y=t+(r*(e-t)+h*(e+1))/w
    u=m.atan2(y-t,x+1)
    v=m.atan2(x-y,x+y-2*e)
    z=p*m.sin(a)
    beta=a-m.atan2(z,m.sqrt(1-z*z))
    assert 0<u<a and 0<v<a and x>y>t and x>e
    assert t*x<y and p<m.mpf('.14')
    assert (1-e)**2+(t-e)**2<1
    assert (1+1/m.sqrt(2)+e)**2+(1/m.sqrt(2)+e-t)**2<4
    # Slopes of shifted unit ray and clipping circle on [0,a].
    assert p+p**2/m.sqrt(1-p*p)<m.mpf('.17')
    assert (1/m.sqrt(2))*(1-1/m.sqrt(3))>m.mpf('.29')
    K=8*(4*u-(y-t)-t*(x-1)+v+p*m.sin(v))
    C=8*(beta-p*m.sin(beta))
    return 4/m.sqrt((K+C)/(2*m.pi))

old=arcs('0.13262566')
new=arcs('0.132625641472932324')
assert new<m.mpf('3.978712491169972591')<old
assert old-new>m.mpf('1.27e-15')
print("Planar Gaussian upper",new)
print("Reduction from offset 0.13262566",old-new)
stationary=1/(1+(2/m.sqrt(3)-1)**2)
assert stationary<m.mpf('0.976627109438972')
print("Planar stationary, previous exact bound",stationary)

# The beta series, 100 terms plus a first omitted term bound.
def lower(s,D):
    c=[Q(1)]
    for a,k in ([(s,1)]+[(Q(1),1)]*(D-2)+[(s,3)]):
        c=[2*x-a*y for x,y in zip(c+[Q(0)]*k,[Q(0)]*k+c)]
    C=0
    for k,z in enumerate(c):
        v=T=z
        for l in range(100):
            v*=-(s-1)*Q(k+2*l,D+2+2*l)
            T+=v
        C+=T-abs(v)
    return (C+s)/2

def ceiling_root(n,d,p):
    lo,hi=0,1
    while hi**p*d<n:
        hi*=2
    while hi-lo>1:
        v=(hi+lo)//2
        if v**p*d<n:
            lo=v
        else:
            hi=v
    return hi

s=Q(11715728752538099,10**16)
assert (4-s)**2>8 and s>1
scale=10**12
def decimal(v):
    return f"{v//scale}.{v%scale:012d}"

for D in [3,4,8,24]:
    F=lower(s,D)
    G=lower(Q(4,3),D)
    assert F>1 and G>1
    rhs=8**D*fac(D)**2
    c=ceiling_root(rhs*scale**(2*D)*F.denominator**2,F.numerator**2,2*D)
    w=ceiling_root(scale*G.denominator,G.numerator,1)
    assert Q(c,scale)**(2*D)*F**2>=rhs>Q(c,scale)**(2*D)
    assert Q(w,scale)*G>=1 and w<scale
    print("D, stationary upper, Gaussian upper",D,decimal(w),decimal(c))
