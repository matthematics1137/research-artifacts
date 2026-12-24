"""Enclose one exact coordinate of the first character for each band."""
import math
from mpmath import mp, iv
from scipy.linalg import eigvalsh_tridiagonal
import numpy as np

def exact(n,m,k):
    # n! 2^(nk) L_n(m/2^k), and the preceding scaled value
    v,w=1,(1<<k)-m
    for j in range(1,n):
        v,w=w,(((2*j+1)<<k)-m)*w-((j*j*v)<<(2*k))
    return w,v

def refine(n,guess):
    x=mp.mpf(float(guess))
    for _ in range(3):
        v,w=mp.mpf(1),1-x
        for j in range(1,n):
            v,w=w,((2*j+1-x)*w-j*v)/(j+1)
        x-=x*w/(n*(w-v))
    return x

def check():
    I=iv.mpf
    iv.dps=65
    mp.dps=85
    a0=1+I(1)/100
    sh=iv.sqrt(a0*a0-1)
    a,b,L=a0/sh,1/sh,iv.log(a0+sh)
    def cap(p):
        m=I(1)/p
        v=iv.log((a+m)/(a-m))/2
        t=iv.sqrt(1-m*m)*sh
        return 4*(L-m*v)/iv.log(t+iv.sqrt(1+t*t))
    def deficit(s,y):
        t=2*b*s
        h=2*a*s-iv.sqrt(t*t+y*y)+y*iv.log((y+iv.sqrt(t*t+y*y))/t)
        assert h>4*L or h<4*L
        return h<4*L
    for n in (200,500):
        x=eigvalsh_tridiagonal(2.*np.arange(n)+1,np.arange(1.,n))
        groups={2:[],3:[]}
        denom=math.factorial(n)
        last=0
        for i,guess in enumerate(x,1):
            k=27
            z=round(float(guess)*(1<<k))
            assert last<z-1
            last=z+1
            sign=(-1)**i
            assert exact(n,z-1,k)[0]*sign<0<exact(n,z+1,k)[0]*sign
            s=I([z-1,z+1])/(1<<k)/n
            use=[p for p in groups if deficit(s,cap(p))]
            if not use:
                continue
            k2=162
            r=int(mp.floor(refine(n,guess)*(1<<k2)))
            assert ((z-1)<<(k2-k)) < r < r+1 < ((z+1)<<(k2-k))
            w,v=exact(n,r,k2)
            assert sign*w<0<sign*exact(n,r+1,k2)[0]
            left=I(r)/(1<<k2)
            u=I([r,r+1])/(1<<k2)
            assert u>n/2
            F=I(w)/denom/(1<<(n*k2))
            prev=I(v)/math.factorial(n-1)/(1<<((n-1)*k2))
            der=n*(F-prev)/left
            # (L,L') system infinity norm <= 4 here
            error=8*(abs(F)+abs(der))/(1<<k2)
            der+=I([-1,1])*error
            assert abs(der)>0
            for p in use:
                groups[p].append((i,u,1/(u*der**2)))
        for p,group in groups.items():
            y=cap(p)
            q=math.ceil(float((n*y).a))
            assert q-1<n*y and n*y<q
            R=y/(2*iv.sqrt(1-I(1)/(p*p)))
            j=int(float((n*(iv.sqrt(y*y+4*b*b*R*R)-y)/2).a))
            norm=iv.sqrt(I(math.factorial(j))*math.factorial(j+q))
            vals=[I(0) for _ in range(p)]
            for i,u,v in group:
                w=v*iv.exp((1-a)*u)*(b*u)**j*iv.sqrt((b*u)**q)/norm
                vals[i%p]+=w
            if p==2:
                size=abs(vals[0]-vals[1])
            else:
                size=iv.sqrt((vals[0]-(vals[1]+vals[2])/2)**2+
                             3*((vals[1]-vals[2])/2)**2)
            ratio=size/sum(vals)
            assert ratio>0 and ratio<1 and ratio.delta<ratio*I('1e-15')
            print('P 100 n',n,'p',p,'rings',len(group),'q',q,'j',j,
                  'character/aligned',str(ratio),flush=True)
