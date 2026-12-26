import numpy as np
from math import pi
def quadrature(N,d):
    n=(N+1)//4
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

    return x,np.asarray(w,float)
