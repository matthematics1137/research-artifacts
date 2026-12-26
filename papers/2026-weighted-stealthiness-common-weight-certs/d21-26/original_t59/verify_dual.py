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
assert 17<=d<=26 and d!=24

R=F(5,2)
U=(2*R)**d
cs=[2200000,9000000,38000000,165000000,730000000,3330000000,15600000000,
    76000000000,383000000000,2000000000000,11000000000000,55000000000000]

x=np.linspace(1,float(R),70)
w=np.linspace(d+(1 if d<24 else .3),2*d+18,93)
t=np.linspace(0,73,295)

def O(z,j=0):
    return hyp0f1(d/2+j,-z*z/4)

def refine(x,a,cut=True):
    i=np.flatnonzero(a)
    j=np.union1d(i[i<len(x)-1],i[i>0]-1)
    return np.union1d(
        x[np.union1d(j,j+1)] if k>=1 and cut else x,
        (x[j]+x[j+1])/2
    )

tol=1e-8

for k in range(7):
    z,w0=float(R)*t[:,None],float(R)*w
    q=z*z-w0*w0
    a,b=O(z),O(z,1)
    I=(z*z*b*O(w0)-w0*w0*a*O(w0,1))/np.where(q==0,1,q)
    I=np.where(abs(q)<1e-7,
               (d*a*a-(d-2)*a*b+z*z*b*b/d)/2,I)

    M=np.c_[np.ones_like(z),O(t[:,None]*x),-float(U)*I]
    y=float(U)*b[:,0]+1e-5+.1*np.minimum(t/40,1)**12

    E=cs[d-17]*w0**(-(d-1)/2)
    M-=a*M[0]
    y+=1e-13*float(U)*t**2*np.exp(-.12*t*t)-a[:,0]*float(U)
    M[0]=0
    y[0]=0
    M=np.vstack([M,np.r_[np.zeros(1+len(x)),-100*E]])
    y=np.r_[y,-99]
    M=np.vstack([M,np.r_[-1,-np.ones_like(x),float(U)*O(w0,1)]])
    y=np.r_[y,-float(U)]
    sc=np.r_[100,2**d*x**(d-1),1e5*(w/(d+2))**(d-1)]
    M*=sc
    fac=np.maximum(1,np.max(abs(M),axis=1)*1e-9)
    y/=fac
    M/=fac[:,None]
    MM=np.r_[M,np.eye(sc.size)*100]
    yy=np.r_[y,np.zeros_like(sc)]
    L,H,p=qr(MM,mode='economic',pivoting=True)
    c=L.T@yy
    J=solve_triangular(H,np.eye(sc.size))[np.argsort(p)]
    s=linprog(J[0]*1e3,-1e3*L,1e3*(L@c-yy),bounds=(None,None),method='highs-ds',
        options={'threads':1,
                 'dual_feasibility_tolerance':tol,
                 'primal_feasibility_tolerance':tol}
    )
    assert s.success
    u=sc*(J@(c+s.x))
    a,b=u[1:1+len(x)],u[1+len(x):]
    a[a<1e-8*sc[1:1+len(x)]]=0
    b[b<1e-8*sc[1+len(x):]]=0
    if k==(5 if d==17 else 6):break
    x,w=refine(x,a),refine(w,b)
    v=s.ineqlin.marginals
    t=refine(t,v[:len(t)],False)

A,B=[[(F(float(u)),F(float(v)))
      for u,v in zip(X,Y) if v>0]
     for X,Y in ((x,a),(w,b))]

Q=1<<200

@cache
def o(z,m=d):
    y=z*z
    r=y.denominator.bit_length()-1
    assert 1<<r==y.denominator
    y=y.numerator
    n=80+int(7*z/5)
    P=1<<(224+int(3*z/2))
    v=P
    for k in range(2*n,0,-2):
        v=P-((v*y//(k*(m+k-2)))>>r)
    return v*Q//P

C=F((54162,74158,101858,140315,193817,268397,372549,0,
     722465,1009078)[d-17],1000)
X,Y=A[-1]
A[-1]=(X,Y-C-sum(a for x,a in A)+U*(1+sum(b*o(w*R,d+2) for w,b in B)/Q)+F(1,1000))

assert all(1<=x<=R and a>0 for x,a in A)
assert all(16<=w<=70 and b>0 for w,b in B)
assert sum(a for x,a in A)+U*(1+sum(b for w,b in B))<10**34

def bound(z,m=d):
    return F(cs[m-17]*10**8,
             isqrt(10**16*z**(m-1)//1))

for m in (d,d+2):
    p=F(m-1,2)
    a=F(o(F(16),m),Q)
    b=p*a-F(256,m)*o(F(16),m+2)/Q
    assert (a*a+b*b/(256-p*(p-1))+F(1,10**30)
            <bound(F(16),m)**2)

T=F(4815,64) if d==17 else 75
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
        assert h and (t*t+w*w)<10**7*abs(h)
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
