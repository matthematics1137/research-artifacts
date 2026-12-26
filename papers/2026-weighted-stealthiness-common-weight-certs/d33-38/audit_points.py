"""Additional rational regression test via the Laguerre recurrence."""
from common import load
from params import config
from fractions import Fraction as F
from functools import cache
from math import floor,ceil

# Outward rational intervals at fixed scale. No Horner tables.
from pathlib import Path
import sys,itertools
Q=10**180

class I:
    def __init__(self,l,h=None):
        self.l=floor(l*Q)
        self.h=ceil((l if h is None else h)*Q)
        assert self.l<=self.h
    @staticmethod
    def raw(l,h):
        assert l<=h
        y=I.__new__(I)
        y.l,y.h=l,h
        return y
    def __add__(self,v):
        if not isinstance(v,I):v=I(v)
        return I.raw(self.l+v.l,self.h+v.h)
    __radd__=__add__
    def __neg__(self):
        return I.raw(-self.h,-self.l)
    def __sub__(self,v):
        return self+(-v)
    def __rsub__(self,v):
        return -self+v
    def __mul__(self,v):
        if not isinstance(v,I):v=I(v)
        z=[a*b for a in (self.l,self.h) for b in (v.l,v.h)]
        return I.raw(min(z)//Q,-(-max(z)//Q))
    __rmul__=__mul__
    def __truediv__(self,v):
        if not isinstance(v,I):v=I(v)
        assert v.l>0
        return self*I.raw(Q**2//v.h,-(-Q**2//v.l))

def atan(q,n):
    return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(n))
pi=4*sum(I(atan(q,320),atan(q,321)) for q in (2,3))

def alternating(f,n):
    term=total=I(1)
    for i in range(1,n+1):
        term=term*f(i)
        total=total+term
    nxt=f(n+1)
    assert -Q<nxt.l<=nxt.h<=0
    tail=term*nxt
    return total+I.raw(min(0,tail.l),max(0,tail.h))

@cache
def J(d,x):
    assert 0<=x<=100
    w=-pi*pi*x
    k=alternating(lambda i:w/(2*i*(d+2*i)),128)
    return k*k

def window(r):
    return max(0,1-((100*r-h)/35)**2)**2

@cache
def M(d,r):
    y=pi*r*r/(s*s)
    e=alternating(lambda i:-y/i,420)
    l,u=I(0),I(1)
    val=I(0)
    for i,c in enumerate(f):
        val+=(-1)**i*c*u
        l,u=u,((4*i+d-4*y)*u-(2*i+d-2)*l)/(2*i+2)
    H=val*e/(s**d)
    w=window(r)
    return (C*C*H+2*C*p[0]*w-sum(p)*w*w)/(b-2*J(d,r*r/4))

def P(x):
    v,u=F(0),F(1)
    ans=F(0)
    for i,c in enumerate(p):
        ans+=c*u
        v,u=u,((2*i+d-2)*x*u-i*v)/(i+d-2)
    return ans

folder=Path(sys.argv[1])
for d in range(33,39):
    _,t,h,C,s,n=config[d]
    s,b=F(s,100),F(t,1000)
    f,p=[[F(c) for c in group] for group in load("bessel",d)]
    assert P(F(1))==sum(p)
    G=6800 if d==38 else 5200 if d==37 else 4800 if d in (34,36) else 3200
    pts=[("collapse",(0,0,0)),("axis",(0,2*G*h//100,2*G*h//100))]
    keys=set()
    for line in (folder/f"bessel{d}.stdout").read_text().splitlines():
        if not line.startswith("hard "):continue
        _,label,slack,k,*sides=line.split()
        keys.add(label)
        k=int(k)
        for delta in [(1,1,1),*itertools.product((0,2),repeat=3)]:
            pts.append((label,tuple(2*int(i)+k*j for i,j in zip(sides,delta))))
    assert {"vertex","secondary","direct"}<=keys
    for tag,sides in pts:
        total=I(0)
        for i in range(3):
            a,c,r=[F(sides[j],2*G) for j in (i-1,i-2,i)]
            assert abs(a-c)<=r<=a+c
            total+=M(d,r)*J(d,(a*a+c*c)/2-r*r/4)
            if a*c:
                total-=window(a)*window(c)*P((a*a+c*c-r*r)/(2*a*c))
        lo,hi=total.l*10**24//Q,-(-total.h*10**24//Q)
        assert lo>0 and hi-lo==1
        print(d,tag,sides,"/",2*G,"Ts x1e24",lo,hi)
    print("POINTS PASS",d,len(pts),len(set(x for tag,x in pts)))
