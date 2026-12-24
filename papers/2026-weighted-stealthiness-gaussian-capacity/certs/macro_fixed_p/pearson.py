"""Finite all-pairs Pearson computation. Numerical diagnostic."""
import math
from mpmath import mp
from scipy.special import roots_laguerre
from scipy.integrate import quad
from scipy.optimize import brentq

def benchmark(P):
    L=math.acosh(1+1/P)
    d=math.tanh(L)
    b=1/math.sinh(L)
    def order(s):
        def error(y):
            return 2*s/d-math.hypot(y,2*b*s)+y*math.asinh(y/(2*b*s))-4*L
        return brentq(error,0,4.001,xtol=1.e-14)
    def integrand(t):
        th=math.pi/2*math.exp(-t)
        return 4/math.pi*th*math.cos(th)**2*order(4*math.sin(th)**2)
    def integrate(f,x,y):
        return quad(f,x,y,epsabs=2e-13,epsrel=2e-13,limit=200)[0]
    C=integrate(integrand,0,42)
    Y=4-d/(300*L)
    S=integrate(lambda s:(order(s)-Y)*math.sqrt(4/s-1)/(2*math.pi),1.9,2.1)
    return C,S,4*L/math.sqrt(C),4*L/math.sqrt(C-S)

def rule(n):
    def recurrence(x):
        a,b=mp.mpf(0),mp.mpf(1)
        for k in range(n):
            a,b=b,((2*k+1-x)*b-k*a)/(k+1)
        return b,n*(b-a)/x
    for seed in roots_laguerre(n)[0]:
        u=mp.mpf(seed)
        for _ in range(6):
            f,df=recurrence(u)
            u-=f/df
        f,df=recurrence(u)
        assert abs(f/df)<mp.eps*1.e5
        yield u,1/(u*df**2)

def evaluate(P,n,extra=0):
    mp.dps=60+extra+math.ceil(4*n*math.acosh(1+1/P)/math.log(10))
    L=mp.acosh(1+mp.mpf(1)/P)
    d=mp.tanh(L)
    Y=4-d/(300*L)
    rings=[]
    for i,(u,v) in enumerate(rule(n),1):
        inside=19*n<=10*u<=21*n
        # Integer monotone search for least admissible angular order.
        argument=2*u/mp.sinh(L)
        def margin(q):
            return 2*u/d-mp.sqrt(q*q+argument**2)+q*mp.asinh(q/argument)-4*n*L
        lo,hi=0,4*n
        while hi>lo+1:
            mid=(lo+hi)//2
            if margin(mid)<0:
                lo=mid
            else:
                hi=mid
        assert margin(hi)>0>margin(lo)
        q=int(mp.ceil(n*Y)) if inside else hi
        rings.append((mp.sqrt(2*P*d*u),d*v*mp.exp((1-d)*u),q,i if inside else 0))
    M=mp.fsum(w for r,w,q,i in rings)
    power=mp.fsum(w*r*r for r,w,q,i in rings)/M
    assert 0<power<2*P
    # Output product integral by pair distance, independent of the feature proof.
    # Differences of angles are uniform on a rotated lcm grid.
    err=mp.mpf(-1)
    delta=mp.mpf(0)
    trunc=mp.mpf(0)
    for index,(r,w,q,i) in enumerate(rings):
        for j,(s,v,k,l) in enumerate(rings[:index+1]):
            c=(1+P)*r*s/(1+2*P)
            weight=(1+P)**2*w*v/(M**2*(1+2*P))*mp.exp(-P*(r*r+s*s)/(2*(1+2*P)))
            weight*=1+(index!=j)
            err+=weight*mp.besseli(0,c)
            step=math.lcm(q,k)
            parity=i*(step//q)-l*(step//k)
            for h in range(1,10000):
                first=h*step
                t=mp.asinh(first/c)
                tail=2*weight*mp.exp(c*mp.cosh(t)-first*t)
                if tail<mp.power(10,20-mp.dps):
                    trunc+=tail
                    break
                term=2*weight*mp.besseli(first,c)
                sign=(-1)**(parity*h)
                err+=sign*term
                delta+=(1-sign)*term
            else:
                raise ArithmeticError
    count=sum(q for r,w,q,i in rings)
    assert 0<=trunc<err*mp.mpf('1e-28')
    return (count,sum(bool(i) for r,w,q,i in rings),power,2*P-power,err,
            -mp.log(err)/mp.sqrt(count),delta/err)

if __name__=='__main__':
    for P in (1,10,100):
        C,S,old,new=benchmark(P)
        print(f'P={P} C={C:.13g} saving={S:.12g} old={old:.13g} alt={new:.13g}')
        print('n m bulk power slack Pearson rate (aligned/actual)-1')
        for n in (20,40,60):
            row=evaluate(P,n)
            assert row[5] < old
            print(n,*(mp.nstr(z,14) for z in row),flush=True)
            again=evaluate(P,n,22)
            assert all(abs(z-y)<mp.mpf('1e-20')*max(abs(z),mp.mpf('1e-24'))
                       for z,y in zip(row,again))
