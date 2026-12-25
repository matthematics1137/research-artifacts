"""Integer power series and Bernstein bounds for the two Fourier densities."""
from fractions import Fraction as F
from math import comb,factorial,isqrt,ceil
from functools import cache
from pathlib import Path
from ast import literal_eval
import sys
from endpoints import cost
if not __debug__:raise RuntimeError
d=int(sys.argv[1])
C=cost[d]
from endpoints import lower,big_unit
assert C>0 and lower[d]==big_unit//C
print('dual',d,'cost',C,'lower',lower[d])
assert 43<=d<=54
sc=10**70
raw=literal_eval(Path(f"dual{d}.txt").read_text())
assert all(type(i) is int for arr in raw for pair in arr for i in pair)
A,B=[[(F(x,sc),F(y,sc)) for x,y in arr] for arr in raw]
R=F(57,20) if d<=45 else F(3) if d<=48 else F(13,4)
assert F(5,2)<=R<=F(13,4)
U=(2*R)**d
T=128 if d<45 else 160 if d<=48 else 176 if d<=50 else 190
L=F(25,8) if d<=45 else F(33,10) if d<=48 else F(73,20) if d<=50 else F(37,10)
assert all(1<=x<=R and a>0 for x,a in A)
assert all(16<=w<T and b>0 for w,b in B)
limit=400 if d<=44 else 480 if d<=48 else 572 if d<=50 else 620
assert T*R<=limit and max(w for w,b in B)*L<=limit and len(A)+len(B)<400
assert sum(a for x,a in A)+U*(1+sum(b for w,b in B))<10**(76 if d<=48 else 80 if d<=50 else 93)
bits=1792 if d<=44 else 2176 if d<=48 else 2688 if d<=50 else 2944
P=1<<bits
Q=1<<384
n=950 if d<=44 else 1150 if d<=48 else 1400 if d<=50 else 1520
def sph(z,m=d):
    assert 0<=z<=limit
    e=z*z
    x,y=e.numerator,e.denominator
    v=[P]
    for k in range(2,2*n+1,2):
        v.append((-v[-1]*x)//(y*k*(m+k-2)))
    return v
def energy(m):
    p=F(m-1,2)
    a=F(sum(sph(F(32),m)),P)
    b=p*a-F(1024,m)*sum(sph(F(32),m+2))/P
    e=(a*a+b*b/(1024-p*(p-1))+F(1,10**100))*32**(m-1)
    return isqrt(e.numerator//e.denominator)+1
cs={m:energy(m) for m in (d,d+2)}
def bound(z,m=d):
    assert z>=32
    return F(cs[m]*10**10,isqrt(10**20*z**(m-1)//1))
s,g=bound(T*R),bound(T*R,d+2)
s0=C-sum(a*bound(x*T) for x,a in A)-U*(g+sum(b*(T*T*g*bound(w*R)+w*w*s*bound(w*R,d+2))/(T*T-w*w) for w,b in B))
g0=1-sum(b*bound(w*L) for w,b in B)
print('tail',d,C,len(A),len(B),int(1000*s0),int(1000*g0),flush=True)
assert min(s0,g0)>0
def coeffs():
    u,v=sph(T*R),sph(T*R,d+2)
    z=[-U.numerator*i//U.denominator for i in v]
    z[0]+=C.numerator*P//C.denominator
    def add(a,X):
        x,y=a.numerator,a.denominator
        for i,r in enumerate(X):z[i]+=x*r//y
    for x,a in A:add(a,sph(T*x))
    for w,b in B:
        e=(w/T)**2
        x,y=e.numerator,e.denominator
        f=sum(sph(w*R));h=sum(sph(w*R,d+2))
        # Divide by X-e, X=t^2/T^2, starting at highest power.
        I=[(v[n]*f)>>bits]
        for i in range(n,0,-1):
            I.append(((v[i-1]*f)>>bits)+(I[-1]-((u[i]*h)>>bits))*x//y)
        add(-U*b,reversed(I))
    return [i>>(bits-384) for i in z[::-1]]
def evaluate(z,t):
    t=t*t
    x,y=t.numerator,t.denominator
    a=0
    for i in z:a=a*x//y+i
    return a
m=23
rows=[[] for j in range(m+1)]
for i in range(m+1):
    a=[1]
    for j in range(m+1):
        if i!=j:a=[(m-j)*l-j*r for l,r in zip([0]+a,a+[0])]
    for j,v in enumerate(a):
        rows[j].append(v*(-1)**(m-i)*comb(m,i)*factorial(m)//comb(m,j))
scale=factorial(m)**2
assert max(sum(map(abs,row)) for row in rows)<10**12*scale
def check(f,l,r,M):
    h=(r-l)/m
    loss=M*h**24/24+F(1,10**15)
    if loss<100:
        a=[f(l+i*h) for i in range(m+1)]
        if min(a)<=0:
            i=a.index(min(a))
            raise ValueError((l+i*h,min(a)))
        if min(sum(u*v for u,v in zip(row,a)) for row in rows)>Q*scale*loss:return 1
    assert h>F(1,10**9)
    c=(l+r)/2
    return check(f,l,c,M)+check(f,c,r,M)
moment=F(1)
for i in range(0,24,2):moment*=F(i+1,d+i)
Ms=moment*(sum(a*x**24 for x,a in A)+U*R**24*(1+sum(b*((32/(w*R))**(d+24)+2*bound(w*R)) for w,b in B)))
if __name__=='__main__':
    z=coeffs()
    while z and z[0]==0:z.pop(0)
    if L>R:
        gpoly=[0]*(n+1)
        gpoly[0]=P
        for w,b in B:
            for i,r in enumerate(sph(w*L)):
                gpoly[i]+=r*b.numerator//b.denominator
        gpoly=[i>>(bits-384) for i in gpoly[::-1]]
        while gpoly and gpoly[0]==0:gpoly.pop(0)
        Mg=moment*sum(b*w**24 for w,b in B)
        print('spatial leaves',check(cache(lambda r:evaluate(gpoly,r/L)),R,L,ceil(Mg)))
    print('spectral leaves' ,check(cache(lambda t:evaluate(z,t/T)),F(0),F(T),ceil(Ms)))
