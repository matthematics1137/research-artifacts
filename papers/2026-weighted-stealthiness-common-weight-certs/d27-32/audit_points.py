"""Additional rational regression test via the Laguerre recurrence."""
from common import load
from params import config
from fractions import Fraction as F
from functools import cache
from math import floor,ceil

# Outward rational intervals at fixed scale. No Horner tables.
Q=10**140

class I:
    def __init__(self,l,h=None):
        self.l=F(floor(l*Q),Q)
        self.h=F(ceil((l if h is None else h)*Q),Q)
        assert self.l<=self.h
    def __add__(self,v):
        if not isinstance(v,I): v=I(v)
        return I(self.l+v.l,self.h+v.h)
    __radd__=__add__
    def __neg__(self):
        return I(-self.h,-self.l)
    def __sub__(self,v):
        return self+(-v)
    def __rsub__(self,v):
        return -self+v
    def __mul__(self,v):
        if not isinstance(v,I): v=I(v)
        z=[a*b for a in (self.l,self.h) for b in (v.l,v.h)]
        return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,v):
        if not isinstance(v,I): v=I(v)
        assert v.l>0
        return self*I(1/v.h,1/v.l)

def atan(q,n):
    return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(n))
pi=4*sum(I(atan(q,244),atan(q,245)) for q in (2,3))

def alternating(f,n):
    term=total=I(1)
    for i in range(1,n+1):
        term=term*f(i)
        total=total+term
    nxt=f(n+1)
    assert -1<nxt.l<=nxt.h<=0
    tail=term*nxt
    return total+I(min(0,tail.l),max(0,tail.h))

@cache
def J(d,x):
    assert 0<=x<=81
    w=-pi*pi*x
    k=alternating(lambda i:w/(2*i*(d+2*i)),96)
    return k*k

def window(r):
    return max(0,1-((100*r-h)/35)**2)**2

@cache
def M(d,r):
    y=pi*r*r/(s*s)
    e=alternating(lambda i:-y/i,220)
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

points={28:[(4539,4539,4410)],30:[(4655,4763,4763),(4713,4713,5619)],
        29:[(4594,4594,4594)],32:[(4880,5000,5000),(4885,5003,5003)]}
for d in range(27,33):
    _,t,h,C,s,n=config[d]
    s,b=F(s,100),F(t,1000)
    f,p=[[F(c) for c in group] for group in load("bessel",d)]
    assert P(F(1))==sum(p)
    for sides in [(0,0,0),(0,10*h,10*h),*points.get(d,[])]:
        total=I(0)
        for i in range(3):
            a,c,r=[F(sides[j],1000) for j in (i-1,i-2,i)]
            total+=M(d,r)*J(d,(a*a+c*c)/2-r*r/4)
            if a*c:
                total-=window(a)*window(c)*P((a*a+c*c-r*r)/(2*a*c))
        lo,hi=floor(total.l*10**24),ceil(total.h*10**24)
        assert lo>0 and hi-lo==1
        print(d,sides,"Ts x1e24",lo,hi)
