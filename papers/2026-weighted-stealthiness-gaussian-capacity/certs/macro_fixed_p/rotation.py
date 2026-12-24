"""Measure first bulk harmonic only, with squared norm scaled by exp(4Ln)."""
import numpy as np
from scipy.linalg import eigvalsh_tridiagonal
from mpmath import mp
mp.dps=45
ld=np.longdouble
import math

def bulk(n):
    diag=2.*np.arange(n)+1
    off=np.arange(1.,n)
    u=eigvalsh_tridiagonal(diag,off,select='v',select_range=(1.9*n,2.1*n))
    # Neither rational endpoint can be a zero here (n not divisible by 5,
    # the monic Laguerre polynomial is integral).
    u=u.astype(ld)
    u-=evaluate(n,u)[0]
    err,lv=evaluate(n,u)
    assert np.max(abs(err))<1.e-13
    return u,lv

def evaluate(n,u):
    a,b=np.zeros_like(u),np.ones_like(u)
    scale=np.zeros_like(u)
    for k in range(n):
        a,b=b,((2*k+1-u)*b-k*a)/(k+1)
        big=abs(b)>1.e100
        a[big]*=ld("1.e-100")
        b[big]*=ld("1.e-100")
        scale[big]+=1
    assert np.max(abs(b/a))<1.e-9
    lv=u+np.log(u)-2*(np.log(n*abs(a))+scale*(100*np.log(ld(10))))
    assert np.max(abs(lv-math.log(2*math.pi)))<.1
    return u*b/(n*(b-a)),lv

def test(n,P,u,lv):
    L=ld(str(mp.acosh(1+mp.mpf(1)/P)))
    d=np.tanh(L)
    b=1/np.sinh(L)
    q=math.ceil(n*(4-d/(300*L)))
    assert q<4*n
    # Form feature amplitudes before squaring. Use a wide range
    # around each maximum of the positive factorial series.
    peak=np.hypot(b*u,q/2)-q/2
    width=math.ceil(24*math.sqrt(1+peak[-1]))
    total=np.zeros(int(peak[-1])+width+2,dtype=ld)
    alt=np.zeros_like(total)
    selfnorm=0
    for i,(x,v,k) in enumerate(zip(u,lv,peak)):
        start=max(0,int(k)-width)
        j=np.arange(start,int(k)+width+1)
        J=int(k)
        U=mp.mpf(str(x))
        Z=mp.acosh(1+mp.mpf(1)/P)
        center=ld(str(mp.exp(2*Z*n+mp.mpf(str(v))-U/mp.tanh(Z)
                     +(J+q/2)*mp.log(U/mp.sinh(Z))
                     -(mp.loggamma(J+1)+mp.loggamma(J+q+1))/2)))
        series=np.empty(len(j),dtype=ld)
        series[J-start]=center
        ratios=b*x/np.sqrt(j[1:].astype(ld)*(j[1:]+q))
        series[J-start+1:]=center*np.cumprod(ratios[J-start:])
        series[:J-start]=center*np.cumprod(1/ratios[:J-start][::-1])[::-1]
        assert max(series[-1],series[0] if start else 0)<1.e-30*max(series)
        selfnorm+=series@series
        total[j]+=series
        alt[j]+=(-1)**i*series
    aa=alt@alt
    tt=total@total
    assert 0<aa<selfnorm<tt
    print(n,P,len(u),q,4*n-q,*(f'{z:.9g}' for z in (selfnorm,tt,aa,aa/tt)))

if __name__=='__main__':
    print('n P rings q saved_per_vs_4n diagonal aligned alternating alt/aligned')
    for n in (512,2048,8192):
        u,lv=bulk(n)
        for P in (1,10,100):
            test(n,P,u,lv)
