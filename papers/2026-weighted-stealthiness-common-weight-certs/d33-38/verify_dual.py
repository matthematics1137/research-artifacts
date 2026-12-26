from common import load,save,reuse
import sys, warnings
import numpy as np
from scipy.linalg import qr,solve_triangular
from scipy.special import hyp0f1
from scipy.optimize import linprog, OptimizeWarning
from fractions import Fraction as F
from math import comb,factorial,isqrt
from functools import cache

warnings.filterwarnings("ignore",category=OptimizeWarning)
d=int(sys.argv[1])
from params import config
assert 33<=d<=38

R=F(39,16) if d==37 else F(5,2)
U=(2*R)**d
cs=dict(enumerate((206*10**15,118*10**16,685*10**16,404*10**17,
                   242*10**18,147*10**19,91*10**20,571*10**20),33))
def frequencies():
 import scipy.special as sp
 pi,n=np.pi,95
 ix=np.arange(n+1)
 N=(n+1)//4
 t=np.arange(1,N+1)/N
 x=N*(4*pi*t+(3.4-7*N**(-2/3))*np.maximum(2*t-1,0)**4.2)+9.6
 for j in range(20,d+1) if d>=20 else [d]:
    if j<20:x+=.8*(j-20)
    if j>20:x+=.8
    for _ in range(9):
        y=np.r_[x,0][:,None]
        A=sp.eval_genlaguerre(ix,j/2-1,y)*np.exp(-y/2)
        B=-np.cumsum(A,1)+A/2
        mass,r=np.linalg.solve(np.r_[A[:-1],B[:-1]][:,1::2].T,-A[-1,1::2]).reshape(2,N)
        x+=r/mass

 return (x*x[0])**.5

if reuse:
    A,B=[[(F(x),F(y)) for x,y in pairs] for pairs in load("dual",d)]
else:
    extra=d in (33,34,37,38)
    if extra:
        roots=frequencies()
        x=np.linspace(1,float(R),68 if d>=37 else 55)
        w=np.linspace(d-4,2*d+18,97 if d>=37 else 80)
        t=np.linspace(0,96,388 if d>=37 else 369)
        for i,root in enumerate(roots[:8]):
            x=np.union1d(x,np.maximum(1,root/roots[0]+np.arange(-1,2)*.0003*(i+1)))
            w=np.union1d(w,root+np.arange(-1,2)*.01*(i+1))
            t=np.union1d(t,root+np.arange(-1,2)*.013*(i+1))
        g=np.linspace(float(R),3.25,155)
    else:
        x=np.linspace(1,float(R),70)
        w=np.linspace(d-4,2*d+18,97)
        t=np.linspace(0,96,384)

    def O(z,j=0):
        return hyp0f1(d/2+j,-z*z/4)

    def refine(x,a,cut=True):
        i=np.flatnonzero(a)
        j=np.union1d(i[i<len(x)-1],i[i>0]-1)
        return np.union1d(
            x[np.union1d(j,j+1)] if k>=1 and cut else x,
            (x[j]+x[j+1])/2
        )

    tol=1e-8 if d==37 else 1e-7

    for k in range(9):
        z,w0=float(R)*t[:,None],float(R)*w
        q=z*z-w0*w0
        a,b=O(z),O(z,1)
        I=(z*z*b*O(w0)-w0*w0*a*O(w0,1))/np.where(q==0,1,q)
        I=np.where(abs(q)<1e-7,
                   (d*a*a-(d-2)*a*b+z*z*b*b/d)/2,I)

        M=np.c_[np.ones_like(z),O(t[:,None]*x),-float(U)*I]
        y=float(U)*b[:,0]+1e-5+.01*np.minimum(t/40,1)**12

        amplitude=2000 if d==38 else 30 if d in (33,34) else 100
        y+=amplitude*np.minimum(t/(2*d+(9 if d==38 else 14)),1.05)**48
        E=cs[d]*w0**(-(d-1)/2)
        M-=a*M[0]
        y+=1e-16*float(U)*t**2*np.exp(-.12*t*t)-a[:,0]*float(U)
        M[0]=0
        y[0]=0
        M=np.vstack([M,np.r_[np.zeros(1+len(x)),-100*E]])
        if extra:
            y=np.r_[y,-100*(12 if d>=37 else 40)]
            M=np.vstack([M,np.c_[np.zeros((len(g),1+len(x))),100*O(w*g[:,None])]])
            y=np.r_[y,np.full(len(g),-99.5)]
        else:
            y=np.r_[y,-99]
        M=np.vstack([M,np.r_[-1,-np.ones_like(x),float(U)*O(w0,1)]])
        y=np.r_[y,-float(U)]
        sc=np.r_[100,2**d*x**(d-1),1e5*(w/(d+2))**(d-1)]
        M*=sc
        fac=np.maximum(1,np.max(abs(M),axis=1)*(1e-8 if extra else 1e-9))
        y/=fac
        M/=fac[:,None]
        MM=np.r_[M,np.eye(sc.size)*100]
        yy=np.r_[y,np.zeros_like(sc)]
        L,H,p=qr(MM,mode='economic',pivoting=True)
        c=L.T@yy
        J=solve_triangular(H,np.eye(sc.size))[np.argsort(p)]
        s=linprog(J[0]*1e3,-1e3*L,(L@c-yy) if d>=37 else 1e3*(L@c-yy),bounds=(None,None),method='highs-ds',
            options={'threads':1,
                     'dual_feasibility_tolerance':tol,
                     'primal_feasibility_tolerance':tol}
        )
        assert s.success,s.message
        u=sc*(J@(c+1e3*s.x if d>=37 else c+s.x))
        print(k,u[0],len(x),len(w),len(t))
        a,b=u[1:1+len(x)],u[1+len(x):]
        cutoff=1e-8 if d==37 else 1e-10
        a[a<cutoff*sc[1:1+len(x)]]=0
        b[b<cutoff*sc[1+len(x):]]=0
        if k==(3 if d==37 else 5 if extra else 8):break
        x,w=refine(x,a),refine(w,b)
        v=s.ineqlin.marginals
        if extra:g=refine(g,v[len(t)+1:len(t)+1+len(g)],False)
        t=refine(t,v[:len(t)],False)

    A,B=[[(F(float(u)),F(float(v)))
          for u,v in zip(X,Y) if v>0]
         for X,Y in ((x,a),(w,b))]



import ctypes as ct
from pathlib import Path
Q=1<<320
lib=ct.CDLL(str(Path(__file__).resolve().with_name("series.so")))
buf=ct.create_string_buffer(512)
lib.series.restype=None

@cache
def o(z,m=d):
    y=z*z
    r=y.denominator.bit_length()-1
    assert 1<<r==y.denominator
    y=y.numerator
    n=140+int(7*z/5)
    l=344+int(3*z/2)
    assert 0<=z<=340 and r>=0
    lib.series(buf,str(y).encode(),r,m,n,l,320)
    result=int(buf.value)
    assert abs(result)<=Q+3
    return result

C=F(config[d][0],1000)
if not reuse:
    X,Y=A[-1]
    A[-1]=(X,Y-C-sum(a for x,a in A)+U*(1+sum(b*o(w*R,d+2) for w,b in B)/Q)+F(1,1000))

def bound(z,m=d):
    return F(cs[m]*10**8,
             isqrt(10**16*z**(m-1)//1))

for m in range(33,41):
    p=F(m-1,2)
    assert 1024-p*(p-1)>=F(2653,4)
    if m==39: assert 1024-p*(p-1)==682
    a=F(o(F(32),m),Q)
    b=p*a-F(1024,m)*o(F(32),m+2)/Q
    assert (a*a+b*b/(1024-p*(p-1))+F(1,10**30)
            <F(cs[m]**2,32**(m-1)))

T=F(23*(301 if d>=37 else 300),64)
assert T>96 and all(w*R>=32 for w,b in B)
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


if not reuse:
    x=np.array([float(x) for x,a in A])
    t=np.r_[0,np.arange(9.,46.,.125)+.0001373291015625]
    scale=x**((d-1)/2)*100000
    mat=hyp0f1(d/2,-(t[:,None]*x)**2/4)*scale
    val=np.array([S(F(float(v)))/Q for v in t])
    floor=np.maximum(.001, .005*(27/np.maximum(t,11))**18)
    if d==33:floor=np.maximum(.001,.001*(26/np.maximum(t,11))**16)
    if d==38:floor=np.maximum(.001,.02*(28/np.maximum(t,11))**20)
    floor[0]=10.
    wt=1/np.maximum(1,np.max(abs(mat),axis=1)*1e-5)
    res=linprog(np.ones(2*len(x)),np.c_[-mat,mat]*wt[:,None],(val-floor)*wt,method='highs-ds',options={'threads':1})
    assert res.success,res.message
    print('repair',res.fun)
    u=scale*(res.x[:len(x)]-res.x[len(x):])
    A=[(x,a+F(float(v))) for (x,a),v in zip(A,u)]
    S.cache_clear()

if not reuse:save("dual",d,[A,B])
end=R+F(23,32) if d in (33,34,37,38) else R
assert 0<C<F(config[d][1],1000)
assert all(1<=x<=R and a>0 for x,a in A)
assert all(16<=w<=96 and b>0 for w,b in B)
assert sum(a for x,a in A)+U*(1+sum(b for w,b in B))<10**54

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
assert 10**12*(10**54*(10**9*(2*eps+eps**2)+F(1,Q))+F(1,Q))<F(1,10**9)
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
print("DUAL PASS",d,C,len(A),len(B),int(1000*s0),int(1000*g0),
      ns)
