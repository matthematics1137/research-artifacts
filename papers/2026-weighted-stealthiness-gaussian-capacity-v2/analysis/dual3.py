"""Fourier measure check for dimension 3."""
import sys
if sys.argv[1:] not in ([], ["3"]):
    raise SystemExit("usage: dual3.py [3]")
print("dual dimension", 3)
from math import comb, factorial
from fractions import Fraction as F
from functools import lru_cache
if not __debug__: raise RuntimeError("enable assertions")
from pathlib import Path
from ast import literal_eval
from endpoints import lower
X,W,A,B=literal_eval(Path('dual3.txt').read_text())
Q,U,N,P=10**8,10**12,5*2**24,1<<128
D,R=779746638000,18*Q//5
assert all(type(t) is int for t in X+W+A+B)
assert 0<D==10*lower[3]
assert len(X)==len(A)==21 and len(W)==len(B)==37 and min(A+B)>0
assert Q<=min(X)<=max(X)<=R and 8*Q<min(W)<=max(W)<=40*Q
a=[(F(x,Q),F(v,U)) for x,v in zip(X,A)]
b=[(F(w,Q),F(v,U)) for w,v in zip(W,B)]
d,r=F(D,U),F(R,Q)
u,v=sum(y/x for x,y in a),sum(y/w for w,y in b)
m=(sum(y*x**9 for x,y in a)+24*d*r**12/12+v*r**11/11)/10
n=sum(y*w**9 for w,y in b)/10
assert u<123 and v<506 and 24*d>F(506,28)
assert 1-F(123,160)-24*d*r*(1+1/(r*160))/160**2-F(506,160*120)>0
coef=[(P//factorial(k),P//factorial(k+1)) for k in range(32,-1,-2)]
@lru_cache(4096)
def pair(z):
    y=z*z*P//(N*Q*2048)**2
    assert abs(z)<=N*Q*2048
    c=s=0
    for a,b in coef:
        c,s=a-((c*y)>>128),b-((s*y)>>128)
    for _ in range(11):
        c,s=((c*c)>>127)-P,(c*s)>>128
    return c,s
def G(z):
    return (24*D*P+sum(b*pair(w*z)[1] for w,b in zip(W,B)))//U
def S(z):
    if z==0:
        s=P+P*(sum(A)*Q**3-8*D*R**3)//(U*Q**3)
        for w,b in zip(W,B):
            c,t=pair(18*w*(N//5))
            s-=R*Q*b*(t-c)//(U*w*w)
        return s
    c,t=pair(R*z)
    s=P-24*D*R*(t-c)*N*N//(U*Q*z*z)
    s+=sum(a*pair(x*z)[1] for x,a in zip(X,A))//U
    for w,b in zip(W,B):
        u=18*w*(N//5)
        s-=R*b*(pair(abs(R*z-u))[1]-pair(R*z+u)[1])*N//(2*U*z*w)
    return s
C=[]
for i in range(9):
    p=[1]
    for j in range(9):
        if i!=j:
            p=[(8-j)*x-j*y for x,y in zip([0]+p,p+[0])]
    C.append([(-1)**i*comb(8,i)*a for a in p])
L=[factorial(8)*comb(8,k) for k in range(9)]
rows=list(zip(*C))
assert all(sum(map(abs,c))<560*l for c,l in zip(rows,L))
def check(H,lo,hi,M):
    M=int(M)+1
    def rec(l,r,y):
        h=(r-l)//8
        assert h>0 and (H is G or h*100000>=N) and h*8==r-l
        e=(P+10**11-1)//10**11+(M*P*h**9+9*N**9-1)//(9*N**9)
        if all(sum(q*v for q,v in zip(c,y))>k*e for c,k in zip(rows,L)):
            return 1
        assert h%2==0
        a=[H(l+(2*i+1)*(h//2)) for i in range(8)]
        b=[u for z in zip(y,a) for u in z]+[y[-1]]
        return rec(l,l+4*h,b[:9])+rec(l+4*h,r,b[8:])
    return rec(lo,hi,[H(lo+i*((hi-lo)//8)) for i in range(9)])
print("S,G leaves",check(S,0,160*N,m),check(G,18*(N//5),28*N,n))
print("PASSED = True")
