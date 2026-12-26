from common import load,save,reuse
import sys, warnings
import numpy as np
from scipy.optimize import linprog, OptimizeWarning
from fractions import Fraction as F
from math import comb,factorial,isqrt
from functools import cache

warnings.filterwarnings("ignore",category=OptimizeWarning)
d=int(sys.argv[1])
from params import config
from params import cs
assert 39<=d<=44
from params import settings
radius,amp,offset,mesh=settings[d]
R=F(radius,16)
U=(2*R)**d
import ctypes as ct
from pathlib import Path
Q=1<<384
lib=ct.CDLL(str(Path(__file__).resolve().with_name("series.so")))
buf=ct.create_string_buffer(512)
lib.series.argtypes=[ct.c_char_p,ct.c_char_p,ct.c_uint,ct.c_int,ct.c_int,ct.c_int,ct.c_int]
lib.series.restype=None
calls=checks=0

@cache
def o(z,m=d):
    y=z*z
    r=y.denominator.bit_length()-1
    assert 1<<r==y.denominator
    y=y.numerator
    n=160+int(7*z/5)
    l=408+int(3*z/2)
    assert 0<=z<=480 and 0<=r<=4096 and 39<=m<=48 and 1<=n<=900 and 384<=l<=1200
    lib.series(buf,str(y).encode(),r,m,n,l,384)
    result=int(buf.value)
    assert abs(result)<=Q+3
    global calls,checks
    calls+=1
    if calls<=5 or z==32 or calls%499==0:
        v=1<<l
        for k in range(2*n,0,-2):
            v=(1<<l)-v*y//((1<<r)*k*(m+k-2))
        assert v>>(l-384)==result
        checks+=1
    return result

def basis(mat,sc):
    # columns = variables, last column constant term. All entries at scale H.
    H=1<<128
    rows=[[round(H*x*y) for x,y in zip(r,sc)] for r in mat]
    n=len(sc)-1
    offset=H//1000000
    for r in rows:r[-1]+=sum(r[:-1])*offset//H
    ids=list(range(len(rows)))
    basic=list(range(len(mat),len(mat)+n))
    for _ in range(n):
        p=max(range(len(rows)),key=lambda i:max(map(abs,rows[i][:-1])))
        v=rows[p]
        j=max(range(n),key=lambda j:abs(v[j]))
        if abs(v[j])<=H:break
        ids[p],basic[j]=basic[j],ids[p]
        t=v[j]
        rows[p]=[0]*(n+1)
        rows[p][j]=H
        v[j]=-H
        v=[(x<<128)//t for x in v]
        for r in rows:
            a=r[j]
            if a:
                r[j]=0
                r[:]=[x-((y*a)>>128) for x,y in zip(r,v)]
    m=np.asarray(rows,float)/H
    idx=ids.index(len(mat)) if len(mat) in ids else None
    c=m[idx,:-1] if idx is not None else np.eye(n)[basic.index(len(mat))]
    sol=linprog(c*1e4,-1e6*m[:,:-1],m[:,-1],method='highs-ds',options={'threads':1,'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-8})
    assert sol.success,sol.message
    sol.x*=1e6
    sl=[0]*(n+len(mat))
    for i,r in zip(ids,rows):
        sl[i]=r[-1]+sum(x*round(y*H)//H for x,y in zip(r,sol.x))
    for j,i in enumerate(basic):sl[i]=round(sol.x[j]*H)
    return [F(x+offset,H)*a for x,a in zip(sl[len(mat):],sc)]

def entry(t,w):
    z=t*t-w*w
    if not z: return ((d*o(t*R)-(d-2)*o(t*R,d+2))*o(t*R)+int((t*R)**2*o(t*R,d+2)**2/d))//(2*Q)
    return int((t*t*o(t*R,d+2)*o(w*R)-w*w*o(t*R)*o(w*R,d+2))/(Q*z))
def discover():
    import json
    seed=json.loads(Path("grids",str(d)+".json").read_text())
    X,W,T,G=[[F(v) for v in a] for a in seed]
    # Positive mass floors, a safety margin at every grid point.
    sc=[1]+[round(2.**d*float(y)**(d-1)*.0001) for y in X]+[max(1,round(1e3*(float(y)/float(W[0]))**(d-1))) for y in W]+[1]
    def sr(a):
        wt=F(float(min(1,(max(float(a),12)/d)**((d-1)/2))))
        floor=F(1,10000)/wt+F(float(amp*min(float(a)/(2*d+offset),1.06)**48))
        if d==43 and a<19:floor+=(F(10) if a<4 else F(1,1000))/wt
        return [wt]+[wt*F(o(v*a),Q) for v in X]+[-wt*U*entry(a,y)/Q for y in W]+[-wt*(U*o(a*R,d+2)/Q+floor)]
    def gr(a):
        return [0]*(len(X)+1)+[F(o(v*a)*10**5,Q) for v in W]+[99500]
    mat=[sr(t) for t in T]+[gr(g) for g in G]
    mat.append([0]*(len(X)+1)+[-F(10**4*cs[d]*10**8,isqrt(10**16*(y*R)**(d-1)//1)) for y in W]+[12*10**4])
    u=basis(mat,sc)
    A,B=u[1:1+len(X)],u[1+len(X):]
    print('fit',float(u[0]),len(X),len(W),len(T),len(G),float(min(A+B)))
    return [list(zip(ii,jj)) for ii,jj in ((X,A),(W,B))]

C=F(config[d][0],1000)
if reuse:A,B=[[(F(x),F(y)) for x,y in pairs] for pairs in load("dual",d)]
else:A,B=discover()
save("dual",d,[A,B])
o.cache_clear()
calls=checks=0
def bound(z,m=d):
    return F(cs[m]*10**8,
             isqrt(10**16*z**(m-1)//1))

for m in range(39,47):
    p=F(m-1,2)
    assert 1024-p*(p-1)>=F(2161,4)>0
    if m==46: assert p==F(45,2) and p*(p-1)==F(1935,4)
    a=F(o(F(32),m),Q)
    b=p*a-F(1024,m)*o(F(32),m+2)/Q
    assert (a*a+b*b/(1024-p*(p-1))+F(1,10**30)
            <F(cs[m]**2,32**(m-1)))

T=F(23*mesh,64)
assert T>(127 if d>=43 else 120) and all(w*R>=32 for w,b in B)
s,g=bound(T*R),bound(T*R,d+2)

@cache
def S(t):
    u,v=o(t*R),o(t*R,d+2)
    def I(w):
        h=t*t-w*w
        assert h and (t*t+w*w)<10**9*abs(h)
        return int((t*t*v*o(w*R)-w*w*u*o(w*R,d+2))/(Q*h))
    return int(C*Q+sum(a*o(x*t) for x,a in A)
               -U*(v+sum(b*I(w) for w,b in B)))



end=R+F(23,32)
assert 0<C<F(config[d][1],1000)
assert all(1<=x<=R and a>0 for x,a in A)
assert all(16<=w<=(127 if d>=43 else 120) and b>0 for w,b in B)
assert sum(a for x,a in A)+U*(1+sum(b for w,b in B))<10**68

s0=C-sum(a*bound(x*T) for x,a in A)-U*(
    g+sum(b*(T*T*g*bound(w*R)+w*w*s*bound(w*R,d+2))
          /(T*T-w*w) for w,b in B)
)
g0=1-sum(b*bound(w*end) for w,b in B)


assert min(s0,g0)>0


m=23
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
assert max(sum(map(abs,row)) for row in rows)<10**12*scale

eps=F(3,Q)
assert 10**12*(10**68*(10**9*(2*eps+eps**2)+F(1,Q))+F(1,Q))<F(1,10**9)
def check(f,l,r,M):
    h=(r-l)/m
    if h<=F(1,10**6): print("failure",float(l),float(f(l)/Q))
    assert h>F(1,10**6)
    loss=M*h**24/24+F(1,10**9)
    if loss<10:
        a=[f(l+i*h) for i in range(m+1)]
        if min(sum(u*v for u,v in zip(row,a))
               for row in rows)>Q*scale*loss:
            return 1
    c=(l+r)/2
    return check(f,l,c,M)+check(f,c,r,M)

moment=F(1)
for i in range(0,24,2):
    moment*=F(i+1,d+i)

Ms=moment*(
    sum(a*x**24 for x,a in A)
    +U*R**24*(
        1+sum(b*((32/(w*R))**(d+24)+2*bound(w*R))
              for w,b in B)
    )
)

def G(r):
    return int(Q+sum(b*o(w*r) for w,b in B))
Mg=moment*sum(b*w**24 for w,b in B)
ng=check(G,R,end,Mg) if end>R else 0
ns=check(S,F(0),F(T),Ms)
print("compact leaves G S",ng,ns,"nodes S",S.cache_info().currsize)
print("series tests and calls",checks,calls)
print("DUAL PASS",d,C,len(A),len(B),int(1000*s0),int(1000*g0),
      ns)
