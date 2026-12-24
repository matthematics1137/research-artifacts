"""Fourier measure checks for dimensions 9 through 20."""
import sys
from fractions import Fraction as F
from math import comb,factorial,isqrt
from functools import cache
from pathlib import Path
from ast import literal_eval
if not __debug__: raise RuntimeError
d=int(sys.argv[1])
assert 9<=d<=20
scale=10**(17 if d<17 else 40)
A,B=[[(F(x,scale),F(y,scale)) for x,y in arr] for arr in literal_eval(Path(f"dual{d}.txt").read_text())]
R=F(5,2)
U=(2*R)**d
cs=[110,320,980,3200,11000,39000,
    150000,600000,2450000,11000000]
if d>=17:cs[8:]=[2200000,9000000,38000000,165000000,730000000,3330000000]
Q=1<<216

@cache
def o(z,m=d):
    y=int(z*z*Q)
    n=90+int(7*z/5)
    P=1<<(244+int(3*z/2))
    v=P
    for k in range(2*n,0,-2):
        v=P-((v*y//(k*(m+k-2)))>>216)
    return v*Q//P

from endpoints import cost
C=cost[d]

assert all(1<=x<=R and a>0 for x,a in A)
assert all(10<=w<=65 and b>0 for w,b in B)
assert sum(a for x,a in A)+U*(1+sum(b for w,b in B))<10**34

def bound(z,m=d):
    return F(cs[m-9]*10**8,
             isqrt(10**16*z**(m-1)//1))

for m in (d,d+2):
    p=F(m-1,2)
    a=F(o(F(16),m),Q)
    b=p*a-F(256,m)*o(F(16),m+2)/Q
    assert (a*a+b*b/(256-p*(p-1))+F(1,10**30)
            <bound(F(16),m)**2)

T=67 if d<17 else F(4815,64) if d==17 else 75
s,g=bound(T*R),bound(T*R,d+2)

s0=C-sum(a*bound(x*T) for x,a in A)-U*(
    g+sum(b*(T*T*g*bound(w*R)+w*w*s*bound(w*R,d+2))
          /(T*T-w*w) for w,b in B)
)
g0=1-sum(b*bound(w*R) for w,b in B)
assert min(s0,g0)>0

@cache
def S(t):
    u,v=o(t*R),o(t*R,d+2)
    def I(w):
        h=t*t-w*w
        assert h and (t*t+w*w)<10**9*abs(h)
        return int((t*t*v*o(w*R)-w*w*u*o(w*R,d+2))/(Q*h))
    return int(C*Q+sum(a*o(x*t) for x,a in A)
               -U*(v+sum(b*I(w) for w,b in B)))

m=15
rows=[[] for j in range(m+1)]

for i in range(m+1):
    a=[1]
    for j in range(m+1):
        if i!=j:
            a=[(m-j)*l-j*r
               for l,r in zip([0]+a,a+[0])]
    for j,v in enumerate(a):
        rows[j].append(
            v*(-1)**(m-i)*comb(m,i)*factorial(m)//comb(m,j)
        )

scale=factorial(m)**2
assert max(sum(map(abs,row)) for row in rows)<10**6*scale

def check(f,l,r,M):
    h=(r-l)/m
    assert h>F(1,10**6)
    loss=M*h**16/16+F(1,10**9)
    if loss<10:
        a=[f(l+i*h) for i in range(m+1)]
        if min(sum(u*v for u,v in zip(row,a))
               for row in rows)>Q*scale*loss:
            return 1
    c=(l+r)/2
    return check(f,l,c,M)+check(f,c,r,M)

moment=F(1)
for i in range(0,16,2):
    moment*=F(i+1,d+i)

Ms=moment*(
    sum(a*x**16 for x,a in A)
    +U*R**16*(
        1+sum(b*((16/(w*R))**(d+16)+2*bound(w*R))
              for w,b in B)
    )
)

print(d,C,len(A),len(B),int(1000*s0),int(1000*g0),
      check(S,F(0),F(T),Ms))
