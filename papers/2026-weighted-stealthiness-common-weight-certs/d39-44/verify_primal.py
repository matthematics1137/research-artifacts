from common import load,save,reuse
import sys,math
from fractions import Fraction as F
from math import comb,factorial,isqrt,pi
import numpy as np

D=10**11

def prove(b,h=0):
    if min(b)>=0:return 1
    assert h<48 and min(b[0],b[-1])>=0
    lo,hi=[],[]
    for i in range(N,-1,-1):
        lo.append(b[0]<<i)
        hi.append(b[-1]<<i)
        b=[v+w for v,w in zip(b,b[1:])]
    return prove(lo,h+1)+prove(hi[::-1],h+1)

def check(p,R):
    a=[v*D**(N-i) for i,v in enumerate(p)]
    for i in range(N):
        for k in range(N-1,i-1,-1):
            a[k]+=2*R*a[k+1]
    return prove([v*(128*D)**i*(factorial(N)//comb(N,i))
                  for i,v in enumerate(a)])

def atan(q,m):
    return sum(F((-1)**i,(2*i+1)*q**(2*i+1))
               for i in range(m))

pil=16*atan(5,20)-4*atan(239,7)
pih=16*atan(5,21)-4*atan(239,8)
assert factorial(12)*10**15/pih**12>518249022660814911
assert factorial(12)*10**15/pil**12<518249022660814912
scan="scan" in sys.argv
for d in [int(sys.argv[1])]:
    n=34 if scan else 20
    N=4*n-1
    assert 39<=d<=44
    if reuse:
        R,c=load("primal",d)
    else:
        j=np.arange(N+1)
        s=(-1)**j
        t=np.arange(1,n+1)/n
        x=n*(4*pi*t+(3.4-7*n**(-2/3))
             *np.maximum(2*t-1,0)**4.2)+.82*24
        for dim in range(32,d+1):
          if dim>32:x+=.8
          for _ in range(10):
            y=np.r_[x,0].astype(np.longdouble)
            L=[np.exp(-y/2)]
            B=[-L[0]/2]
            for i in range(N):
                L.append(((4*i+dim-2*y)*L[-1]-(2*i+dim-2)*(L[i-1] if i else 0))/(2*i+2))
                B.append(B[-1]-L[-1]/2-L[i]/2)
            A,B=np.array(L).T,np.array(B).T
            M=np.r_[A[:-1],B[:-1],-A[-1:]][:,1::2].T.copy()
            for i in range(2*n):
                k=i+abs(M[i:,i]).argmax()
                M[[i,k]]=M[[k,i]]
                M[i]/=M[i,i]
                M[i+1:]-=M[i+1:,i,None]*M[i]
            for i in reversed(range(2*n)):M[:i,-1]-=M[:i,i]*M[i,-1]
            w,v=M[:,-1].reshape(2,n)
            x+=v/w
        assert max(abs(v/w))<.001 and min(w)>0

        if scan:
            delta=(x[0]/8)**(d/2)/math.gamma(1+d/2)
            if d==24:delta=float(pil**12/factorial(12))
            print(d,delta,1/delta)
            continue

        C=np.r_[A[1:-1],B[1:-1],-s*A[:-1],-s*B[:-1],A[-1:],s*A[-1:]]
        eps=-(1e-13 if d==44 else 1e-15)*(13/x)**((d-1)/2)
        M=np.c_[C,np.r_[eps[1:],np.zeros(n-1),eps,np.zeros(n),1,1]]
        M/=np.max(abs(M),axis=1)[:,None]
        for i in range(N+1):
            k=i+abs(M[i:,i]).argmax()
            M[[i,k]]=M[[k,i]]
            M[i]/=M[i,i]
            M[i+1:]-=M[i+1:,i,None]*M[i]
        for i in reversed(range(N+1)):M[:i,-1]-=M[:i,i]*M[i,-1]
        c=M[:,-1]
        R=int(x[0]*D)+(300000 if d>=28 else 3000)
        c=[int(z*1e60) for z in c]
        save("primal",d,[R,c])
    assert len(c)==N+1 and all(type(z) is int for z in [R]+c)
    assert R>0
    g,h=[0],[1]
    P,Q=[0]*(N+1),[0]*(N+1)
    scale=2**N*factorial(N)

    for i,z in enumerate(c):
        m=z*scale
        for k,v in enumerate(h):
            P[k]-=v*m
            Q[k]+=v*m*(-1)**i
        g,h=h,[(4*i+d)*v-w-2*i*(2*i+d-2)*y
               for v,w,y in zip(h+[0],[0]+h,g+[0,0])]
        scale//=2*i+2

    assert P[0]<0<Q[0]
    l,r=check(P,R),check(Q,0)
    G=(pil*F(factorial(d),2**d*factorial(d//2))**2
       if d%2 else factorial(d//2)**2)
    U=F(R,8*D)**d*F(D*P[0],Q[0])**2/G
    upper=isqrt(U.numerator//U.denominator)+1
    assert upper**2>U
    print("PRIMAL PASS",d,l,r,upper)
