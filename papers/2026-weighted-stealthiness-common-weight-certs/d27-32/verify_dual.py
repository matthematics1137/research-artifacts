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
assert 27<=d<=32

R=F(5,2)
U=(2*R)**d
cs=dict(enumerate((83*10**11,43*10**12,225*10**12,121*10**13,
                   66*10**14,365*10**14,206*10**15,118*10**16),27))
if reuse:
    A,B=[[(F(x),F(y)) for x,y in pairs] for pairs in load("dual",d)]
else:
    x=np.linspace(1,float(R),70)
    w=np.linspace((30 if d==31 else d-2) if d>27 else d+.3,2*d+18,93)
    t=np.linspace(0,85,340) if d>27 else np.linspace(0,73,295)

    def O(z,j=0):
        return hyp0f1(d/2+j,-z*z/4)

    def refine(x,a,cut=True):
        i=np.flatnonzero(a)
        j=np.union1d(i[i<len(x)-1],i[i>0]-1)
        return np.union1d(
            x[np.union1d(j,j+1)] if k>=1 and cut else x,
            (x[j]+x[j+1])/2
        )

    tol=1e-7

    for k in range(9):
        z,w0=float(R)*t[:,None],float(R)*w
        q=z*z-w0*w0
        a,b=O(z),O(z,1)
        I=(z*z*b*O(w0)-w0*w0*a*O(w0,1))/np.where(q==0,1,q)
        I=np.where(abs(q)<1e-7,
                   (d*a*a-(d-2)*a*b+z*z*b*b/d)/2,I)

        M=np.c_[np.ones_like(z),O(t[:,None]*x),-float(U)*I]
        y=float(U)*b[:,0]+1e-5+(.1 if d==27 else .01)*np.minimum(t/40,1)**12

        if d in (29,30,31): y+=(20 if d==31 else 60)*np.minimum(t/75,1.03)**32
        E=cs[d]*w0**(-(d-1)/2)
        M-=a*M[0]
        y+=(1e-14 if d==31 else 1e-13)*float(U)*t**2*np.exp(-.12*t*t)-a[:,0]*float(U)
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
        assert s.success,s.message
        u=sc*(J@(c+s.x))
        print(k,u[0],len(x),len(w),len(t))
        a,b=u[1:1+len(x)],u[1+len(x):]
        a[a<1e-8*sc[1:1+len(x)]]=0
        b[b<1e-8*sc[1+len(x):]]=0
        if k==({27:6,28:7,29:7,30:7,31:7}.get(d,8)):break
        x,w=refine(x,a),refine(w,b)
        v=s.ineqlin.marginals
        t=refine(t,v[:len(t)],False)

    A,B=[[(F(float(u)),F(float(v)))
          for u,v in zip(X,Y) if v>0]
         for X,Y in ((x,a),(w,b))]

Q=1<<256

@cache
def o(z,m=d):
    y=z*z
    r=y.denominator.bit_length()-1
    assert 1<<r==y.denominator
    y=y.numerator
    n=110+int(7*z/5)
    P=1<<(280+int(3*z/2))
    v=P
    for k in range(2*n,0,-2):
        v=P-((v*y//(k*(m+k-2)))>>r)
    return v*Q//P

C=F(config[d][0],1000)
if not reuse:
    X,Y=A[-1]
    A[-1]=(X,Y-C-sum(a for x,a in A)+U*(1+sum(b*o(w*R,d+2) for w,b in B)/Q)+F(1,1000))

    if d==30:
        for i,v in {5:-72406,11:-191532,18:-15480101,23:29711570}.items():
            X,Y=A[i]; A[i]=X,Y+v
    if d==31:A.append((F(1),F(100)))
    if d==28:A.append((F(1),F(46)))
    if d==32:A.append((F(1),F(350)))
    save("dual",d,[A,B])
assert 0<C<F(config[d][1],1000)
assert all(1<=x<=R and a>0 for x,a in A)
assert all(16<=w<=84 and b>0 for w,b in B)
assert sum(a for x,a in A)+U*(1+sum(b for w,b in B))<10**44

def bound(z,m=d):
    return F(cs[m]*10**8,
             isqrt(10**16*z**(m-1)//1))

for m in (d,d+2):
    p=F(m-1,2)
    a=F(o(F(32),m),Q)
    b=p*a-F(1024,m)*o(F(32),m+2)/Q
    assert (a*a+b*b/(1024-p*(p-1))+F(1,10**30)
            <F(cs[m]**2,32**(m-1)))

T=F(23*255,64)
assert T>84 and all(w*R>=32 for w,b in B)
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
assert 10**12*(10**44*(10**7*(2*eps+eps**2)+F(1,Q))+F(1,Q))<F(1,10**9)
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

print("DUAL PASS",d,C,len(A),len(B),int(1000*s0),int(1000*g0),
      check(S,F(0),F(T),Ms))
