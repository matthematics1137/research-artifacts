"""Fourier measure checks for dimensions 4 through 7."""
from fractions import Fraction as F
from math import comb,factorial,isqrt
from functools import cache
from ast import literal_eval
from pathlib import Path
import sys
if not __debug__:raise RuntimeError("enable assertions")
d=int(sys.argv[1])
assert 4<=d<=7
D=(64770484400, 52497990000, 41767333300, 32745541500)[d-4]
from endpoints import lower
assert 0<D==lower[d]
R=F(31,10)
U=(2*R)**d
shells=literal_eval(Path(f'dual{d}.txt').read_text())
assert all(type(t) is int for group in shells for pair in group for t in pair)
A,B=[[(F(x,10**11),F(y,10**11)) for x,y in arr] for arr in shells]
Q=1<<128
@cache
def o(z,m=d):
    y=int(z*z*Q)
    n=55+int(7*z/5)
    P=1<<(156+int(3*z/2))
    v=P
    for k in range(2*n,0,-2):v=P-((v*y//(k*(m+k-2)))>>128)
    return v*Q//P
C=F(10**11,D)
assert all(1<=x<=R and a>0 for x,a in A)
assert all(6<=w<=35 and b>0 for w,b in B)
assert sum(a for x,a in A)+U*(1+sum(b for w,b in B))<10**11
def bound(z,m=d):
    return F([2,4,7,16,40,110][m-4]*10**8,isqrt(10**16*z**(m-1)//1))
for m in (d,d+2):
    p=F(m-1,2)
    a=F(o(F(16),m),Q)
    b=p*a-F(256,m)*o(F(16),m+2)/Q
    assert a*a+b*b/(256-p*(p-1))+F(1,10**30)<bound(F(16),m)**2
T,L=90,12 if d==4 else 10
s,g=bound(T*R),bound(T*R,d+2)
s0=C-sum(a*bound(x*T) for x,a in A)-U*(g+sum(b*(T*T*g*bound(w*R)+w*w*s*bound(w*R,d+2))/(T*T-w*w) for w,b in B))
g0=1-sum(b*bound(w*L) for w,b in B)
print('d D shells',d,D,len(A),len(B))
assert min(s0,g0)>0
@cache
def G(r):
    return Q+int(sum(b*o(w*r) for w,b in B))
@cache
def S(t):
    u,v=o(t*R),o(t*R,d+2)
    def I(w):
        h=t*t-w*w
        assert h and (t*t+w*w)<10**10*abs(h)
        return int((t*t*v*o(w*R)-w*w*u*o(w*R,d+2))/(Q*h))
    return int(C*Q+sum(a*o(x*t) for x,a in A)-U*(v+sum(b*I(w) for w,b in B)))
m=15
rows=[[] for j in range(m+1)]
for i in range(m+1):
    a=[1]
    for j in range(m+1):
        if i!=j:a=[(m-j)*l-j*r for l,r in zip([0]+a,a+[0])]
    for j,v in enumerate(a):
        rows[j].append(v*(-1)**(m-i)*comb(m,i)*factorial(m)//comb(m,j))
scale=factorial(m)**2
assert max(sum(map(abs,row)) for row in rows)<10**6*scale
def check(f,l,r,M):
    h=(r-l)/m
    assert h>F(1,10**6)
    loss=M*h**16/16+F(1,10**9)
    if loss<10:
        a=[f(l+i*h) for i in range(m+1)]
        if min(sum(u*v for u,v in zip(row,a)) for row in rows)>Q*scale*loss:return 1
    c=(l+r)/2
    return check(f,l,c,M)+check(f,c,r,M)
moment=F(1)
for i in range(0,16,2):moment*=F(i+1,d+i)
Ms=moment*(sum(a*x**16 for x,a in A)+U*R**16*(1+sum(b for w,b in B)))
Mg=moment*sum(b*w**16 for w,b in B)
print('leaves',check(S,F(0),F(T),Ms),check(G,R,F(L),Mg))
