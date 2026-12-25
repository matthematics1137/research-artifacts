"""Paper D v7.1, T200. Directed integer interval replay of T192."""
from bisect import bisect_right
from fractions import Fraction as Fr
from functools import lru_cache
from math import comb, factorial, isqrt
from pathlib import Path
import hashlib
import os

from params import cuts, angles, plans, history

THREAD_KEYS = ('OMP_NUM_THREADS', 'OPENBLAS_NUM_THREADS', 'MKL_NUM_THREADS',
               'NUMEXPR_NUM_THREADS', 'BLIS_NUM_THREADS', 'VECLIB_MAXIMUM_THREADS')
for key in THREAD_KEYS:
    os.environ[key] = '1'

# Every endpoint is an integer divided by Q. // and >> are floor, even
# for negative operands. Negating the floor of the negative gives ceil.
BITS = 224
Q = 1 << BITS


def bounds(lo, hi):
    assert type(lo) is type(hi) is int and lo <= hi
    z = object.__new__(I)
    z.lo, z.hi = lo, hi
    return z


class I:
    __slots__ = ('lo', 'hi')

    def __new__(cls, x):
        if type(x) is int:
            return bounds(x*Q, x*Q)
        assert type(x) in (str, Fr)
        v = Fr(x)
        n, d = v.numerator*Q, v.denominator
        return bounds(n//d, -(-n//d))

    @property
    def a(self):
        return bounds(self.lo, self.lo)

    @property
    def b(self):
        return bounds(self.hi, self.hi)

    # A comparison certifies separation of the entire intervals.
    def __lt__(self, y):
        return self.hi < (y*Q if type(y) is int else y.lo)

    def __le__(self, y):
        return self.hi <= (y*Q if type(y) is int else y.lo)

    def __gt__(self, y):
        return self.lo > (y*Q if type(y) is int else y.hi)

    def __ge__(self, y):
        return self.lo >= (y*Q if type(y) is int else y.hi)

    def __neg__(self):
        return bounds(-self.hi, -self.lo)

    def __abs__(self):
        if self.lo >= 0:
            return self
        if self.hi <= 0:
            return -self
        return bounds(0, max(-self.lo, self.hi))

    def __add__(self, y):
        if type(y) is int:
            return bounds(self.lo+y*Q, self.hi+y*Q)
        return bounds(self.lo+y.lo, self.hi+y.hi)

    __radd__ = __add__

    def __sub__(self, y):
        if type(y) is int:
            return bounds(self.lo-y*Q, self.hi-y*Q)
        return bounds(self.lo-y.hi, self.hi-y.lo)

    def __rsub__(self, y):
        return y+(-self)

    def __mul__(self, y):
        a, b = self.lo, self.hi
        if type(y) is int:
            return bounds(a*y, b*y) if y >= 0 else bounds(b*y, a*y)
        c, d = y.lo, y.hi
        if a >= 0 and c >= 0:
            return bounds(a*c >> BITS, -(-b*d >> BITS))
        products = (a*c, a*d, b*c, b*d)
        return bounds(min(products) >> BITS, -(-max(products) >> BITS))

    __rmul__ = __mul__

    def __truediv__(self, y):
        a, b = self.lo, self.hi
        if type(y) is int:
            assert y != 0
            if y < 0:
                a, b, y = -b, -a, -y
            return bounds(a//y, -(-b//y))
        c, d = y.lo, y.hi
        if d < 0:
            a, b, c, d = -b, -a, -d, -c
        assert c > 0
        return bounds((a*Q)//(d if a >= 0 else c),
                      -((-b*Q)//(c if b >= 0 else d)))

    def __rtruediv__(self, y):
        return I(y)/self

    def __pow__(self, n):
        assert type(n) is int and n >= 0
        if n == 0:
            return one
        x = self if n % 2 else abs(self)
        shift = (n-1)*BITS
        return bounds(x.lo**n >> shift, -(-(x.hi**n) >> shift))


def hull(l, h):
    return bounds(l.lo, h.hi)


def mn(x, y):
    return bounds(min(x.lo, y.lo), min(x.hi, y.hi))


def mx(x, y):
    return bounds(max(x.lo, y.lo), max(x.hi, y.hi))


def floorint(x):
    return x.lo >> BITS


def ceilint(x):
    return -(-x.hi >> BITS)


def S(x):
    if type(x) is int:
        x = I(x)
    assert x.lo >= 0
    a = isqrt(x.lo*Q)
    b = isqrt(x.hi*Q)
    return bounds(a, b + (b*b < x.hi*Q))


def nth_root(x, n):
    assert x.lo >= 0 and type(n) is int and n > 1
    def lower(t):
        t <<= BITS*(n-1)
        a, b = 0, 1 << ((t.bit_length()+n-1)//n)
        while b-a > 1:
            m = (a+b)//2
            if m**n <= t:
                a = m
            else:
                b = m
        assert a**n <= t < b**n
        return a
    return bounds(lower(x.lo), lower(x.hi)+1)


def atan_bounds(b, terms=60):
    assert b > 1 and terms > 0 and terms % 2 == 0
    a = sum(Fr((-1)**i, (2*i+1)*b**(2*i+1)) for i in range(terms))
    m = 2*terms+1
    return a, a+Fr(1, m*b**m)


def machin(terms):
    a, b = atan_bounds(5, terms)
    c, d = atan_bounds(239, terms)
    return 16*a-4*d, 16*b-4*c


one = I(1)
pi = hull(*map(I, machin(60)))
half_pi = pi/2
g = S(3)/2


@lru_cache(512)
def exp_range(a, b):
    # Reduce the nonnegative magnitude to [0,1/256]. The tail after the
    # last included term is bounded by that term (ratios below 1/2).
    if a < 0 < b:
        return hull(exp_range(a, a), exp_range(b, b))
    inverse = b <= 0
    if inverse:
        a, b = -b, -a
    k = max(0, b.bit_length()-BITS+8)
    a, b = a >> k, -(-b >> k)
    assert 0 <= a <= b <= Q//256
    p = q = lo = hi = Q
    j = 0
    while q > 1:
        j += 1
        p = (p*a)//(j*Q)
        q = -((-q*b)//(j*Q))
        lo += p
        hi += q
    hi += q
    if inverse:
        lo, hi = Q**2//hi, -(-(Q**2)//lo)
    for _ in range(k):
        lo, hi = lo*lo >> BITS, -(-hi*hi >> BITS)
    return bounds(lo, hi)


def exp(x):
    return exp_range(x.lo, x.hi)


def odd_series(x, alternating):
    # atan or atanh. The next term ratio is at most 1/4 in magnitude.
    assert 0 <= x.lo <= x.hi <= Q//2
    square = x**2
    a, b = square.lo, square.hi
    p = lo = x.lo
    q = hi = x.hi
    j = 1
    while q > 1:
        p = p*a >> BITS
        q = -(-q*b >> BITS)
        j += 2
        if alternating and j % 4 == 3:
            lo -= -(-q//j)
            hi -= p//j
        else:
            lo += p//j
            hi += -(-q//j)
    # q bounds the last power in units of 1/Q, hence the entire tail.
    return bounds(lo-q, hi+q)


def log_ratio(a, b, c):
    # log([a,b]/c) = 2 atanh(([a,b]-c)/([a,b]+c)).
    return 2*odd_series(bounds((a-c)*Q//(a+c), -(-(b-c)*Q//(b+c))), False)


LOG2 = log_ratio(2, 2, 1)
LOG_TABLE = tuple(log_ratio(j, j, 32) for j in range(32, 64))


def log(x):
    a, b = x.lo, x.hi
    assert a > 0
    # Factor out a power of two and a six-bit mantissa from the lower
    # endpoint. When the residual ratio would exceed two, use monotonicity.
    s = max(0, a.bit_length()-6)
    m = a >> s
    c = m << s
    if b > 2*c:
        return hull(log(x.a), log(x.b))
    base = LOG_TABLE[m-32] if m >= 32 else log_ratio(m, m, 1 << (m.bit_length()-1))
    return (c.bit_length()-1-BITS)*LOG2 + base + log_ratio(a, b, c)


def atan_unit(x):
    assert 0 <= x.lo <= x.hi <= Q
    if x.hi <= Q//2:
        return odd_series(x, True)
    if x.lo >= Q//2:
        return pi/4 - odd_series((1-x)/(1+x), True)
    return hull(atan_unit(x.a), atan_unit(x.b))


def atan(x):
    if x.lo < 0:
        return -atan(-x) if x.hi <= 0 else hull(atan(x.a), atan(x.b))
    if x.hi <= Q:
        return atan_unit(x)
    if x.lo >= Q:
        return half_pi - atan_unit(1/x)
    return hull(atan(x.a), atan(x.b))


def atan2(y, x):
    # Only the open upper half-plane occurs, including either sign of x.
    assert y > 0
    return half_pi - atan(x/y)


@lru_cache(8192)
def trig_point(t, phase):
    # sin(t/Q + phase*pi/2). Reduce to |r| <= 1 and expand cos(r)
    # or sin(r)/r. The term magnitudes use only nonnegative factors.
    h = half_pi.lo
    n = (2*t+h)//(2*h)
    r = bounds(t, t) - n*half_pi
    assert abs(r) <= 1
    phase = (phase+n) % 4
    sinc = phase % 2 == 0
    square = r**2
    a, b = square.lo, square.hi
    p = q = lo = hi = Q
    j = 0
    while q > 1:
        j += 1
        d = 2*j*(2*j+1 if sinc else 2*j-1)*Q
        p = p*a//d
        q = -(-q*b//d)
        if j % 2:
            lo -= q
            hi -= p
        else:
            lo += p
            hi += q
    # Alternating remainder no larger than the last included term.
    v = bounds(lo-q, hi+q)
    if sinc:
        v = r*v
    return -v if phase >= 2 else v


def trig(x, phase):
    a = trig_point(x.lo, phase)
    b = trig_point(x.hi, phase)
    lo, hi = min(a.lo, b.lo), max(a.hi, b.hi)
    # Cover all possible extrema, with an extra grid unit at +/-1.
    t = x/half_pi + phase
    i, j = -(-t.lo//Q), t.hi//Q
    if i+(1-i)%4 <= j:
        hi = max(hi, Q+1)
    if i+(3-i)%4 <= j:
        lo = min(lo, -Q-1)
    return bounds(lo, hi)


def sin(x):
    return trig(x, 0)


def cos(x):
    return trig(x, 1)


def asinh(x):
    return log(x+S(1+x*x))


def atanh(x):
    assert -1 < x < 1
    return log((1+x)/(1-x))/2


powers=('.1','.5','1','10','100','1000','1000000')


def down(x,n=6):
    u=floorint(x*10**n)
    assert I(u)/10**n < x
    return f'{u//10**n}.{u%10**n:0{n}d}'


def out(x,n=10):
    k=10**n
    u=floorint(x*k)-1
    v=ceilint(x*k)+1
    assert 0<=u and I(u)/k<x and x<I(v)/k
    return '['+','.join(f'{i//k}.{i%k:0{n}d}' for i in (u,v))+']'
unit=10**24
def geometry():
    # Explicit parameters of the binary code used for D=24.
    gen=sum(1<<k for k in (0,1,5,6,7,9,11))
    dist={}
    for m in range(4096):
        v=0
        for i in range(12):
            if m>>i&1:v^=gen<<i
        n=v.bit_count()
        n+=n%2
        dist[n]=1+dist.get(n,0)
    assert dist=={0:1,8:759,12:2576,16:759,24:1}
    print('length 24 weight distribution',dist)
    def mul(x,y):
        v=(x if y&1 else 0)^((x<<1) if y&2 else 0)
        return v^7 if v&4 else v
    for code in range(1,64):
        a,b,c=code//16,code//4%4,code%4
        assert sum(z!=0 for z in [a,b,c,a^b^c,a^mul(2,b)^mul(3,c),a^mul(3,b)^mul(2,c)])>=4
    words=[sum(((m&j).bit_count()%2) << j for j in range(16)) for m in range(16)]
    words+= [65535-x for x in words]
    assert len(set(words))==32 and all(w.bit_count() in (0,8,16) for w in words)
    assert all((u&v).bit_count()%2==0 for u in words for v in words)
    print('hexacode and affine binary code passed')


def density(D):
    return {3:pi/(3*S(2)),4:pi**2/16,8:pi**4/384,12:pi**6/(720*27),
            16:pi**8/(40320*16),24:pi**12/factorial(12)}[D]


def benchmark(D):
    return 2*S(2)*nth_root(factorial(D)*density(D),D)
dims=(3,4,8,12,16,24)


KC,DC=map(I,('.78','.645'))
def cosh(x):
    e=exp(x)
    return (e+1/e)/2


ideal=2*S(pi/g)
def Jball(D):
    return 3*pi/32 if D==3 else one/comb(D,D//2)


def shell_rate(P,D,price):
    return benchmark(D)*nth_root(Jball(D)/price,D)/S(1+one/(2*I(P)))


def tanh(x):
    v=exp(2*x)
    return (v-1)/(v+1)




def ray(co,a,tail):
    assert type(tail) is int and tail>8 and type(a) is Fr and 0<=a<8, 'ray parameters'
    assert all(type(x) is int for x in co), 'integer polynomial'
    n=len(co)-1
    fac=factorial(n)
    v=[0]*(n+1)
    prev,p=[0],[1]
    for j,c in enumerate(co):
        f=c*(fac//factorial(j))
        for i,b in enumerate(p):v[i]+=b*f
        q=[(2*j+1)*b for b in p]+[0]
        for i,b in enumerate(p): q[i+1]-=b
        for i,b in enumerate(prev): q[i]-=j*j*b
        prev,p=p,q
    def shift(v,m):
        w=v[:]
        for j in range(n-1,-1,-1):
            for k in range(j,n):w[k]+=m*w[k+1]
        return w
    assert min(shift(v,tail))>=0,'tail'
    def box(p,q,r):
        y=shift([u*r**(n-k) for k,u in enumerate(v)],p)
        w=[u*(q-p)**i*(fac//comb(n,i)) for i,u in enumerate(y)]
        for i in range(n):
            for k in range(n,i,-1):w[k]+=w[k-1]
        return w
    if a:
        sub=box(a.numerator,8*a.denominator,a.denominator)
        assert min(sub)>=0,'initial'
    from itertools import accumulate
    def check(w,x,y,d):
        if min(accumulate(w))>=0:return 1,d
        assert w[0]>0 and sum(w)>0 and d<100,'split endpoints'
        m=len(w)-1
        # Scale and compress in the direction of a lower bound
        s=max(w[0].bit_length()-190,0)
        w=[t>>s for t in w]
        while m>3 and abs(w[m])<=65536:
            w[m-1]+=min(0,w[m])
            w.pop()
            m-=1
        l=[t<<(m-k) for k,t in enumerate(w)]
        r=l[:]
        for j in range(m-1,-1,-1):
            for k in range(j,m):r[k]+=r[k+1]
        mid=(x+y)//2
        i,j=check(l,x,mid,d+1)
        u,z=check(r,mid,y,d+1)
        return i+u,max(j,z)
    start=8 if a else 0
    initial=[u*(tail-start)**k for k,u in enumerate(shift(v,start))]
    return check(initial,start<<100,tail<<100,0)

cut=Fr('7.25519745693687140237631303056862292913626499237096230227954')
upper=Fr('3.809251227455829383335241705026227603292289264520')
gap_bound=Fr('8.504447214129e-41')
face_bound=Fr('1.76589017241')


def fixed(x,n):
    a=x*10**n
    assert a>0 and a.denominator==1
    return f'{int(a)//10**n}.{int(a)%10**n:0{n}d}'


def root_bounds(x):
    M=10**74
    u=isqrt(x.numerator*M**2//x.denominator)
    return Fr(u,M),Fr(u+1,M)


def constants():
    lo,hi=machin(60)
    u,v=root_bounds(Fr(3))
    assert lo>Fr('3.14159265')
    return root_bounds(8*lo/v)[0],root_bounds(8*hi/u)[1]


def verify_gap(z,endpoint,tolerance):
    z0,z1=root_bounds(z)
    cmin,cmax=constants()
    assert z<endpoint**2 and z1<endpoint, 'coefficient bound'
    assert z0>cmax and z1-cmin<tolerance, 'gap bound'
    return z0,z1,z0-cmax,z1-cmin


def check_vector(c):
    assert len(c)==600 and all(type(x) is int for x in c), 'degree or integrality'
    assert c[-1]>0, 'leading sign'
    q=[a*(-1)**j for j,a in enumerate(c)]
    assert min(sum(c),sum(q))>0, 'origin'
    return q


def limits(c):
    global lp
    z6=2*Fr(7255197456927240,10**15)*931626115282800411168561595168/931626115281563625479512484206
    _,_,l,h=verify_gap(z6,Fr('3.8092512274558294561503'),Fr('7.2814909e-17'))
    assert Fr('7.2814908e-17')<l<h<Fr('7.2814909e-17')<Fr('7.282e-17')
    print('v6 degree 239 origin arithmetic only, gap in (7.2814908,7.2814909) * 10^-17')
    q=check_vector(c)
    z=2*cut*sum(c)/sum(q)
    lo,hi,l,h=verify_gap(z,upper,gap_bound)
    assert Fr('8.504447214128e-41')<l<h<Fr('8.504447214129e-41')<Fr('1e-24')
    assert hi<Fr('3.809251227455829383335241705026227603292289264520')
    assert lo>upper-Fr(1,10**48)
    print('degree 599 integer ray checks (leaves, deepest split level), tail 3600')
    for label,p,a,counts in [('-P',[-i for i in c],cut,(5878,77)),('Q',q,Fr(0),(6020,81))]:
        stats=ray(p,a,3600)
        assert stats==counts
        print(label,stats)
    print('P(0)',sum(c),'Q(0)',sum(q))
    print('coefficient in ('+fixed(upper-Fr(1,10**48),48)+','+fixed(upper,48)+')')
    print('gap in (8.504447214128,8.504447214129) * 10^-41')
    lp=S(I(z.numerator)/z.denominator)
    assert lp>ideal


def cube_up(x):
    scale=10**19
    low,high=0,scale*1000
    t=x.numerator*scale**3
    assert 0<t<high**3*x.denominator
    while high-low>1:
        mid=(high+low)//2
        if mid**3*x.denominator>t:high=mid
        else:low=mid
    return Fr(high,scale)


def regional(D):
    assert D in dims
    d=Fr(D,2)
    a=Fr(D*(D-1),36)
    c=Fr(D-1,9)
    b=2*D*face_bound
    alpha=d-Fr(1,3)
    if D==3:
        # Shift the exponent before applying log convexity to I_{7/6}.
        r=Fr(2,5)*32/(3*Fr('3.14159265'))
        s=t=Fr(1)
        for i in range(128):
            r*=Fr(i+2)/(i+2+d)
            s*=(i+1+d)/(i+1+2*d)
            t*=(i+1+alpha+d)/(i+1+alpha)
        v=(1+alpha)/(1+alpha+d)
        return cube_up(Fr(3,2*D)**3*b*b*r*r*s*t**3*(c+(a-c)*v))
    J=Fr(1,comb(D,D//2))
    m=D//2
    def integral(x,k):
        # v=x^3. Integral from v=0 to v=x^3.
        return sum(Fr(m*3*comb(m-1,i)*(-1)**i,3*(m+i+k)+2)*x**(3*(m+i+k)+2)
                   for i in range(m))
    R=Fr(0)
    mass=moment=Fr(0)
    for i in range(1,129):
        x=Fr(i,128)
        u,v=integral(x,0),integral(x,1)
        w=u-mass
        z=(v-moment)/w
        assert w>0 and Fr(i-1,128)**3<z<x**3
        R+=w*cube_up(b*b*(c+(a-c)*z))
        mass,moment=u,v
    assert moment/mass==(1+alpha)/(1+alpha+d)
    return 3*R/(2*D*J)



KLOG,COMP,BFACE=map(I,('1.45','.423','1.14076'))
mix=(18955,1219,3449,3600,3310,3243,2766,2524,1911,1556,606)
offsets=[(i,w) for i,w in zip((0,*range(2,12)),mix)]
delta=sum(mix)*one/100000
def profile(x):
    return sum(w*(tanh(KLOG*(x+i*one*2/25))+tanh(KLOG*(x-i*one*2/25))) for i,w in offsets)/200000
def profile_test():
    assert BFACE>=1 and 1-one/BFACE**2>one/49
    assert 0<KC<pi/4 and DC>0
    def central(x,y,l,h,level):
        if (1-l)*(cosh(y*S(h))+cos(x)) < 4*DC*KC*sin(y)/y:return 1
        assert level<26
        if level%2:
            u=(l+h)/2
            return central(x,y,l,u,level+1)+central(x,y,u,h,level+1)
        u=(x+y)/2
        return central(x,u,l,h,level+1)+central(u,y,l,h,level+1)
    print('central tanh boxes',central(I(0),2*KC,I(0),one,0))

    scale=10**18
    M=1<<17
    k=KLOG
    check_mix(mix,k)
    @lru_cache(None)
    def c(j):return ceilint(scale*cos(2*k*j/M))
    @lru_cache(None)
    def h(j):return ceilint(scale*cosh(2*k*j/(25*M)))
    @lru_cache(None)
    def s(j):return floorint(scale*sin(2*k*j/M)*M/j)
    def visit(a,b,u,v,d):
        den=c(u)
        total=0
        for i,w in offsets:
            t=i*2*M
            p=h(25*b+t)+den
            q=h(max(abs(25*a-t),abs(25*b-t)))+den
            assert p>0 and q>0
            total+=w*(scale**2//p+scale**2//q)
        if s(v)*total*v*v>100000*(v*v-a*a)*scale**2:return 1
        assert d<17,(a,b,u,v)
        x=(a+b)//2
        y=(u+v)//2
        return sum(visit(l,r,i,j,d+1) for l,r in [(a,x),(x,b)] for i,j in [(u,y),(y,v)] if l<j)
    print('profile boxes',visit(0,M,0,M,0),'k','1.45')
    for j in range(1024):
        u=hull(I(j),I(j+1))/1024
        t=2*k*u
        if cos(t)>0:continue
        check_oblique(u,t,COMP)
    bracket=BFACE+(delta+profile(BFACE))/BFACE**2
    check_face(bracket,face_bound)
    print('oblique boxes 1024, face',out(bracket,11))


def radial(P,D,row):
    K=S(1+2*I(P))
    params=list(map(I,row))
    b=params.pop()
    n=len(params)
    assert b>1 and n>0, 'band width'
    w=[one]
    low=[I(0)]
    high=[]
    a=[None]
    pivots=[I(0)]
    for j,t in enumerate(params):
        assert 0<t<pi/2, 'band angle'
        r,z=sin(t),cos(t)
        mid=r+b*z/K
        end=S((mid+b*z/K)**2+(w[-1]/K)**2)
        assert low[-1]<r and z<w[-1] and K*z>b*r and r>z/K, 'band order'
        if j:assert a[-1]<mid and high[-1]<end
        assert end<1 and mid>one/K
        a.append(mid)
        pivot=r+(b-1)*z/K
        assert r<pivot<1
        y=S(1-pivot**2)
        assert y<z and K*z>b**2*pivot
        w.append(y)
        pivots.append(pivot)
        low.append(r)
        high.append(end)
    high.append(one)
    price=I(0)
    for i,y in enumerate(w):
        bend=fee=I(0)
        if i:
            l,H=pivots[i],high[i]
            assert H>l
            root=S(low[i]**2-(y/K)**2)
            assert root>0
            assert K*root>COMP*y
            boost=one/(1-COMP*y/(K*root))
            fee=(l-root)**2/root
            bend=mn(l/(2*y),y*(1-one/b**2)/(4*(H-l)))*I('.999999')
            assert bend>0 and 2*bend*(H-l)<y
            assert 4*y*bend*(H-l)<y*y*(1-one/b**2) and 2*y*bend<l
        def F(r):
            if not i:
                return r+DC/(K*b*b)*(tanh(KC*K*(r-a[1]))+tanh(KC*K*(r+a[1])))
            return y*r+bend*(fee*r-(r-l)**2)+boost*y*y/(K*b*b)*sum(delta+profile(K*(r-a[j])/y)
                                                     for j in (i,i+1) if j<=n)
        u=F(low[i]) if i else I(0)
        v=F(high[i])
        assert 0<=u<v and (not i or u>0)
        price+=v**D-u**D
    return price


def first_grid(P,D,row):
    # Cubic on the initial band of a retuned angular list.
    c=one/(2*I(P))
    data=list(map(I,row))
    tau=data.pop()
    assert 0<tau<1, 'translation'
    n=len(data)//2
    assert n>0 and len(data)==2*n
    w=[one]
    low=[I(0)]
    high=[]
    for t,h in zip(data[:n],data[n:]):
        assert 0<h<t and t+h<pi/2, 'window'
        z=cos(t)*S((1+c/sin(h)**2)/(1+c))
        l=sin(t-h)
        r=sin(t+h)
        assert 0<z<w[-1] and l>low[-1] and (not high or r>high[-1])
        w.append(z)
        low.append(l)
        high.append(r)
    high.append(one)
    t,h=data[0],data[n]
    W=(1+c/sin(h)**2)/(1+c)
    gain=2*tau-W*tau*tau
    r=(1-gain)/sin(t)**2
    A=r*cos(h)**2/(1-r*sin(h)**2)
    beta=I('.99999999')*mn(one/6,(1-A)/(6*tau))
    B=1-6*beta*tau
    assert 0<gain<1 and 0<tau<1 and 0<beta<one/6 and B>0
    assert B*sin(t)**2/(cos(h)**2+B*sin(h)**2)+gain>1
    old=sum(z**D*(v**D-u**D) for z,u,v in zip(w,low,high))
    price=old-high[0]**D+(high[0]-beta*high[0]**3)**D
    assert 0<price<old
    print('first cubic',D,'parameter',out(beta,9),'same list linear price',out(old,14))
    return price


def arc_price(P,D):
    K=S(1+2*I(P))
    t=1+1/(3*K*K)
    u=t/K
    mean=(S(1+u*u)+asinh(u)/u)/2
    scale=(1+t*t)/(2*t*mean)*(1+one/10**32)
    check_arc(t,scale,mean)
    return (pi*scale/4)**D

def shells(P):
    results={}
    for D in dims:
        price=arc_price(P,D)
        name='scaled-arc'
        if (D,P) in cuts:
            price=first_grid(P,D,cuts[D,P])
            name='cubic'
        if (P,D) in angles:
            row=angles[P,D]
            price=radial(P,D,row)
            name='mixture-'+str(len(row))
        val=shell_rate(P,D,price)
        print('direct',P,D,name,out(val,11),down(val),'price',out(price,15))
        results[D]=val
    return results

@lru_cache(None)
def polar_nodes(K, step):
    t = I(step)
    nodes = [(one, I(0))]
    for j in range(1, K+1):
        q = exp(-j*t)
        nodes.append((q, atan2(S(1-q), S(q))))
    return nodes


def loggrid(K,step):
    # Convex interpolation on the logarithmic scale.
    t=I(step)
    nodes=polar_nodes(K,step)
    w=[I(0)]*(K+1)
    u=H=I(0)
    for i,(q,v) in enumerate(nodes[1:]):
        G=(v+S(q*(1-q)))/2
        assert v>u and G>H
        p=(v-u)*2/pi
        a=log((G-H)/((v-u)*q))/t
        assert 0<a<1
        w[i]+=p*a
        w[i+1]+=p*(1-a)
        u,H=v,G
    w[K]+=1-u*2/pi
    row=[ceilint(a*unit) for a in w]
    assert unit<=sum(row)<=unit+len(w) and min(row)>0
    tails=[sum(row[K-j+1:]) for j in range(K+1)]
    check_kernel(row,tails)
    return [ceilint(x*BTR) for x,_ in nodes],pack(row),tails,sum(row)


# A single radix multiplication evaluates all clipped transition sums.
BYTES=24
def pack(values):
    return int.from_bytes(b''.join(x.to_bytes(BYTES,'little') for x in values),'little')


def step_counts(g0,zvals,kernel,tails,total):
    n=len(g0)
    assert len(zvals)==len(tails)==n
    assert min(g0)>0 and max(g0)*total<1<<(8*BYTES), 'radix bound'
    raw=(pack(g0[::-1])*kernel).to_bytes(2*n*BYTES,'little')
    def value(j):
        k=(n-1-j)*BYTES
        return int.from_bytes(raw[k:k+BYTES],'little')+tails[j]*g0[-1]
    scale=2*unit**2
    return [(a*value(j)+scale-1)//scale for j,a in enumerate(zvals)]


# Integer proposals only. No bound depends on their accuracy.
# B is the common denominator. Approximate exp, then v sinh(v)-cosh(v)+1.
BTR=10**40


def guess_exp(t):
    term=y=BTR
    for j in range(1,15):
        term=term*t//(j*512*BTR)
        y+=term
    for _ in range(9):
        y=y*y//BTR
    return y


def guesses():
    vs,hs=[],[]
    u=BTR//10**10
    while u<100*BTR:
        e=guess_exp(u)
        r=BTR**2//e
        vs.append(u)
        hs.append(BTR+(u*(e-r)//BTR-e-r)//2)
        u+=u//1000
    assert all(x<y for x,y in zip(hs,hs[1:]))
    return vs,hs


def trial(h,refine=False):
    t=floorint(h*BTR)
    j=bisect_right(hs,t)
    assert 0<j<len(hs)
    u=vs[j-1]+(vs[j]-vs[j-1])*(t-hs[j-1])//(hs[j]-hs[j-1])
    if refine:
        for _ in range(2):
            e=guess_exp(u)
            r=BTR**2//e
            u-=(2*(BTR-t)+u*(e-r)//BTR-e-r)*BTR**2//(u*(e+r))
    return u


def quotient_up(a,b):
    assert a>=0 and b>0
    return (a+b-1)//b


def order_bound(G,v):
    # G and v are upper bounds in units of 1/BTR. Select t/BTR > 0.
    assert G>0 and v>0, 'variational input'
    z=G*BTR//v
    j=bisect_right(hs,z)
    assert 0<j<len(hs)
    t=vs[j-1]+(vs[j]-vs[j-1])*(z-hs[j-1])//(hs[j]-hs[j-1])
    assert 0<t<100*BTR
    # Bound exp(t/(512 BTR)) above, using 2 times the term at index 18 for the tail.
    w=r=BTR
    for i in range(1,19):
        w=quotient_up(w*t,512*i*BTR)
        r+=w
    r+=w
    for _ in range(9):
        r=quotient_up(r*r,BTR)
    # For y = r/BTR >= exp(t/BTR), cosh(t/BTR)-1 <= (y-1)^2/(2 y).
    den=2*r*BTR
    return quotient_up(unit*(G*den+v*(r-BTR)**2),den*t)


def spheres(P,grid,M):
    f,kernel,tails,total=grid
    ch=1+1/I(P)
    sh=S(ch*ch-1)
    L=log(ch+sh)
    b=1/sh
    diff=sh/(ch+1)
    scale=S(I(P))*4*L
    maxdim=24 if P=='.1' else 16 if P in ('.5','1') else 8
    budgets={D:0 for D in dims if D<=maxdim}
    x=F=J=I(0)
    for i in range(1,M+1):
        u=pi*i/M
        X=2-2*cos(u)
        F1=(u+sin(u))/pi
        J1=(u-sin(u)*cos(u))/pi
        mass=F1-F
        r=(J1-J)/mass
        assert F1>F and x<r<X
        right=(r-x)/(X-x)
        G=4*L-2*diff*r
        left_slope=-2*diff/G
        right_slope=one/(2*r)
        edge=i<=3 or i>M-3
        if edge:
            r=X
            G=4*L-2*diff*x
        assert G>0
        g_up=ceilint(G*BTR)
        r_up=ceilint(2*b*r*BTR)
        zvals=[order_bound(g_up,quotient_up(q*r_up,BTR)) for q in f]
        g0=zvals
        for d in range(3,maxdim+1):
            g0=step_counts(g0,zvals,kernel,tails,total)
            if d in budgets:
                def chord(s):
                    l=1+s*(x-r)
                    t=1+s*(X-r)
                    assert l>0 and t>0
                    return (1-right)*l**(d-1)+right*t**(d-1)
                fac=one if edge else mx(chord(left_slope),chord(right_slope))
                budgets[d]+=ceilint(unit*mass*fac)*g0[0]
        x,F,J=X,F1,J1
    results={}
    for d,B in budgets.items():
        budget=I(B)
        assert budget.lo==B*Q==budget.hi
        cost=budget/unit**2
        rate=scale/nth_root(cost,d)
        print('spherical',P,d,out(rate,10),down(rate),'count',out(cost,10))
        results[d]=rate
    return results

wall_coeff=list(map(I,('.287080','.098723','-.052542','-.052315','-.048795','-.023986','-.004026','.001434')))


def curved_wall():
    c=wall_coeff
    # Wall map G(Z)=Z+sum c_k (1-exp(-k*pi*Z)).
    assert sum(c)<I('.20558') and sum(map(abs,c))<one
    def check(lo,hi,depth):
        s=hull(lo,hi)
        cs=[cos(j*pi*s) for j in range(1,len(c)+1)]
        dx=sum(a*(1-b) for a,b in zip(c,cs))
        dv=1+pi*sum(j*a*b for j,(a,b) in enumerate(zip(c,cs),1))
        if dv>0 and dx>-I('.20') and dx<I('.44'):
            return 1
        assert depth<18
        m=(lo+hi)/2
        return check(lo,m,depth+1)+check(m,hi,depth+1)
    boxes=check(I(0),one,0)
    # Integrate the first Fourier coefficient by product-to-sum.
    alpha=pi/2
    def cs(n):
        return sin(n*alpha)/(n*alpha)
    def sn(n):
        return (1-cs(n))/(n*alpha)
    coeff=4*(1-cs(1))/alpha**2
    for j,a in enumerate(c,1):
        coeff-=2*a*(sn(2*j+1)+sn(2*j-1))
        for k,b in enumerate(c,1):
            coeff+=a*b*(cs(2*j-2*k+1)+cs(2*j-2*k-1)
                       -cs(2*j+2*k+1)-cs(2*j+2*k-1))/2
    assert 0<coeff<I('.373311')
    # For T>=2 on the real axis the exponential sum is positive.
    assert c[0]>exp(-2*pi)*sum(map(abs,c[1:]))
    print('curved wall boxes',boxes,'first coefficient',out(coeff,12))


@lru_cache(None)
def trim_grid():
    alpha=pi/2
    data=[]
    for i in range(1,161):
        t=(I(i)/160)**3
        y=t+sum(b*sin(j*pi*t) for j,b in enumerate(wall_coeff,1))
        val=(1-y)**2 if i<160 else I(0)
        data.append((sin(alpha*t),val))
    grid=[]
    for k in range(40):
        r=one/4*(one*4/5)**k
        a=r+sum(b*(1-exp(-j*pi*r)) for j,b in enumerate(wall_coeff,1))
        e=exp(alpha*r)
        u=(e-1/e)/2
        last=credit=I(0)
        for z,w in data:
            cum=checked_argument(z,u)/alpha
            assert cum>last
            credit+=(cum-last)*w
            last=cum
        check_trim(a,credit)
        grid.append((a,1-credit))
    return grid


def pin(m,trimmed,simultaneous):
    assert m==trimmed==1589, 'switch or trim count'
    assert simultaneous==11, 'simultaneous count'


@lru_cache(None)
def mass_grid(N):
    assert type(N) is int and N>0
    grid=[]
    m=9*N//11
    for j in range(-m,m+1):
        z=I(2)*j/(N-abs(j))
        e=exp(pi/2*z)
        angle=atan2(e,one)
        grid.append((z,2*angle/pi,e,angle))
    return grid


def table(P):
    ch=1+1/I(P)
    sh=S(ch*ch-1)
    L=log(ch+sh)
    d=sh/ch
    a,b=ch/sh,1/sh
    def root(x):
        # Enclose the ordinary order by two strict signs.
        v=2*b*x
        u=trial((4*L-2*(a-b)*x)/v,True)
        w=guess_exp(u)
        t=v*(w-BTR**2//w)/(2*BTR)
        def val(t):
            return 2*a*x-S(t*t+v*v)+t*asinh(t/v)-4*L
        e=I('1e-15')
        while True:
            l,h=t-e,t+e
            if l>0 and val(l)<0 and val(h)>0:
                return hull(l,h)
            e*=10
            assert e<I('0.01')
    v=atanh(d/2)
    Y=4*(L-v/2)/asinh(g*sh)
    def H(r,q):
        return 2*a*r-S(q*q+(2*b*r)**2)+q*asinh(q/(2*b*r))-4*L
    def angle(q,side):
        lo,hi=I('.00001'),pi/2
        for i in range(105):
            mid=(lo+hi)/2
            val=H(2-2*side*cos(mid),q)
            if val>0: lo=mid
            else:
                assert val<0
                hi=mid
        assert H(2-2*side*cos(lo),q)>0>H(2-2*side*cos(hi),q)
        return hull(lo,hi)
    scale=S(I(P))*4*L
    assert 2<Y<4
    def prefix(side,first,u0,N):
        # Directed chord and conditional mean bounds on the uncapped profile.
        total=I(0)
        x=I(0 if side==1 else 4)
        z=I(0) if side==1 else root(x)
        F=J=I(0)
        for j in range(1,N+1):
            u=u0*(I(j)/N)**(3 if side==1 else 1)
            X=2-2*side*cos(u)
            F1=(u+side*sin(u))/pi
            J1=(u-sin(u)*cos(u))/pi
            mean=(J1-J)/(F1-F)
            t=(mean-x)/(X-x)
            y=first if j==N else root(X)
            assert F1>F and 0<t<1
            total+=(F1-F)*hull((1-t)*z+t*y,root(mean))
            x,z,F,J=X,y,F1,J1
        return total
    def lens(side,rows):
        F=lambda w:(w+side*sin(w))/pi
        x=lambda w:2-2*side*cos(w)
        def D(r,u,y):
            e=exp(u)
            C,T=(e+1/e)/2,(e-1/e)/2
            return (H(r,y)+(2*a*(C-1)-T)*r+2*u-4*a*T*T+2*C*T)/(2*L)
        def arcmin(l,h,q):
            rho=q/(2*g)
            if h<rho:return D(h,v,q)
            if l>rho:return D(l,v,q)
            return (q*asinh(g*sh)+2*v-4*L)/(2*L)
        ev=exp(v)
        rmin=ev+1/ev-2
        data=[list(map(I,row[:-1])) for row in rows]
        def check(q,y,R,U,t,k,beta,N):
            A=k*pi/2
            height=beta*v
            check_lens(A,height,v)
            co,si=cos(A),sin(A)
            B=exp(-A*(U-R)/height)
            # real part extrema at positive roots
            c=-co
            h=(1+B+S((1+B)**2-4*B*c*c))/(2*c)
            def value(p):
                e=I(1)+co*p
                f=I(1)+co*B*p
                m=p*si
                u=R+height/(2*A)*log((e*e+m*m)/(f*f+(B*m)**2))
                j=height/A*checked_argument((1-B)*m,1+(1+B)*co*p+B*p*p)
                return u,j
            crit=[(p,value(p)) for p in (1/h,1/S(B),h/B)]
            # Each cell contributes a certified height and exact mass enclosure.
            ll=I(0)
            p0=I(0)
            u0,v0=R,I(0)
            lvals=[]
            def box(p1,u1,v1,rr):
                nonlocal ll,p0,u0,v0
                us=[u0,u1];vs=[v0,v1]
                for p,(uc,vc) in crit:
                    if not p<p0 and (p1 is None or not p>p1):
                        us.append(uc);vs.append(vc)
                u=hull(min(z.a for z in us),max(z.b for z in us))
                lo=min(z.a for z in vs)
                hi=max(z.b for z in vs)
                assert u>0 and u<pi and lo>=0 and hi<v
                ev0,ev1=exp(lo),exp(hi)
                xu=x(u)
                r0=xu.a+ev0+1/ev0-2
                r1=xu.b+ev1+1/ev1-2
                assert r0>rmin and r1<4
                der=2*a*(ev0+1/ev0)/2-(ev0-1/ev0)/2
                if der*r1<S(q*q+(2*b*r1)**2): low=D(r1,lo,q)
                elif der*r0>S(q*q+(2*b*r0)**2): low=D(r0,lo,q)
                else: low=D(q/S(der**2-4*b*b),lo,q)
                assert rr>ll
                # A finite Fourier cutoff improves the majorant.
                if P in ('.1','.5','1','10'):
                    for j in range(1,12):
                        t0=q+j*(y-q)
                        if t0>4:break
                        rstar=t0/S(der**2-4*b*b)
                        bnd=D(mx(r0,mn(r1,rstar)),lo,t0)/(j+1)
                        low=mn(low,bnd)
                    else:raise AssertionError('order cutoff')
                else:
                    low=mn(low,(H(r1,y)-H(r1,q))/(2*L))
                lvals.append((low.a,rr-ll,r0,r1))
                ll,p0,u0,v0=rr,p1,u1,v1
            # Cluster around the Poisson center, with infinite tail cells
            for z,prob,_,_ in mass_grid(N):
                p=exp(A*(t+z))
                box(p,*value(p),prob)
            box(None,U,I(0),one)
            peak=max(range(len(lvals)),key=lambda j:lvals[j][0])
            tot=I(0)
            for indices in (range(peak,-1,-1),range(peak+1,len(lvals))):
                cap=lvals[peak][0]
                for j in indices:
                    cap=min(cap,lvals[j][0])
                    tot+=cap*lvals[j][1]
            return tot,lvals[peak][2:]
        first=data[0][0] if data else Y
        prev=angle(first,side)
        price=prefix(side,first,prev,1408)
        last=prev
        if not data:
            assert x(prev)>rmin and x(prev)<4
            return price+Y*(F(pi/2)-F(prev))
        prev_r=x(prev)
        assert prev_r>rmin and prev_r<4
        for i,(q,R,U,t,k,beta) in enumerate(data):
            y=data[i+1][0] if i+1<len(data) else Y
            assert (prev<R or (i>0 and rows[i-1][2]==rows[i][1])) and R<U and q<y<2*q and R<pi/2
            if not U<pi/2:
                assert side==1 and (P,-1) not in plans and U<pi-angle(Y,-1) and 2*q>4
            assert 2*q>4 or H(x(U),2*q)>0
            price+=q*(F(R)-F(last))
            last=R
            N=rows[i][-1]
            total,(r0,r1)=check(q,y,R,U,t,k,beta,N)
            check_average(total)
            print('lens',P,side,i,N,'minorant',out(total,10),flush=True)
            assert prev_r>rmin and prev_r<4
            assert side*(q/(2*g)-prev_r)>0 and side*(q/(2*g)-(r1 if side==1 else r0))>0
            assert D(prev_r,v,q)>0 and arcmin(r0,r1,q)>0
            prev_r=r1 if side==1 else r0
            prev=U

        return price+Y*(F(pi/2)-F(last))
    def overlap(side):
        F=lambda u:(u+side*sin(u))/pi
        x=lambda u:2-2*side*cos(u)
        ev=exp(v)
        shv=(ev-1/ev)/2
        rmin=ev+1/ev-2
        der=a*(ev+1/ev)-shv
        def arc(r,y):
            return (H(r,y)+(der-2*a)*r+2*v)/(2*L)
        def minH(rl,rh,z):
            return H(mx(rl,mn(rh,z/2)),z)/(2*L)
        R=[];U=[];q=[];lag=[]
        curve,near=map(I,('.269','.036') if side==1 else ('.208','.032'))
        for i in range(1589):
            u=I('.0195')+I('1.36')*i*v
            d0=((I('4.515') if side==1 else I('4.512'))+I('.006')*exp(-100*(u-I('.858'))**2)
                +curve*exp(-4*u)+2/pi*log(sin(u)/cos(u))
                +near/u+I('.0061')/(pi/2-u))
            width=d0+I('6.22')+I('1.35')*(u/I('1.56'))**6
            R.append(u)
            U.append(u+width*v)
            q.append(S(12)*sin(u+v*d0))
            lag.append(d0-I('.735'))
        bulge=I('.20')*v
        lip=I('.44')*v
        m=len(R)
        q.append(Y)
        assert U[-1]+lip<pi/2 and R[0]>bulge
        for i in range(m):
            assert R[i]<U[i] and 0<q[i]<q[i+1]
            if i:assert R[i-1]<R[i]<U[i-1]<U[i]
        # A[i] is the earliest transition intersecting the i-th one.
        A=[];C=[];unscaled=[];j=0
        for i in range(m):
            while U[j]<R[i]:j+=1
            assert U[j]>R[i]
            A.append(j)
            rl=x(R[i]-bulge if side==1 else U[i]+lip)
            rh=x(U[i]+lip if side==1 else R[i]-bulge)+rmin
            assert rl>rmin and rh<4
            assert minH(rl,rh,2*q[j])>0
            slope=asinh(q[i]/(2*b*rh))/(2*L)
            unscaled.append(slope*(q[i+1]-q[i]))
            C.append(I('.49999')*unscaled[i])
        caps=[C[0]]+[mn(C[i-1],C[i]) for i in range(1,m)]+[I(0)]
        minimum=one
        grid=trim_grid()
        credit=split=I(0)
        trimmed=0
        alpha=pi/2
        for i in range(m):
            u,w,z,j,c,t=R[i],U[i],q[i],A[i],caps[i],lag[i]
            check_cap(c,caps[i+1],unscaled[i])
            r0=x(u+lip)+rmin
            assert side*(z/(2*g)-x(w+lip)-rmin)>0 and arc(r0,z)>c
            def wall(point,distance,index,left):
                lo=x(point-bulge if side==1 else point+lip)
                hi=x(point+lip if side==1 else point-bulge)+rmin
                f=mn(I(0),minH(lo,hi,q[index])-caps[index])
                gain=mn(-f,(4-hi)*v*v/(4*L*shv))
                assert gain>=0 and f<=0 and distance>0
                if left:
                    assert distance>2+I('.20558')+exp(-2*pi)
                    e=exp(-alpha*(distance-I('.20558')))
                    return ((c-f-gain)*4/pi+I('.373311')*gain)*e+2*(c-f)*e**3/(1-e*e),f
                assert distance>I('.20')
                e=exp(-alpha*(distance-I('.20')))
                return (c-f)*4/pi*e/(1-e*e)
            left,f=wall(u,t,j,True)
            correction=left+wall(w,(w-u)/v-t,i,False)
            # Straight strip bound at the entire right wall
            span=(w-u-bulge-lip)/v
            emax=exp(-alpha*span)
            assert span>0 and (c-f)*4/pi*emax/(1-emax**2)<c
            # Real coefficient differences first occur at Q_i.
            x0,x1=x(u),x(u+v*I('.32'))
            allowed=mn(I(0),minH(mn(x0,x1),mx(x0,x1),z))
            for shift,loss in grid:
                if f+(c-f)*loss<allowed:
                    h=v*shift
                    assert u+h<w and (i==m-1 or u+h<R[i+1])
                    dq=q[i+1]-z
                    credit+=dq*(F(u+h)-F(u))
                    split+=dq*(F(u+h)-F(u+h/4))
                    trimmed+=1
                    break
            center=u+t*v
            r=x(center)+rmin
            M=-side*(der-S((z/r)**2+4*b*b))/(2*L)
            assert M>0
            B=2*M*v*sin(center)
            mu=arc(r,z)
            e=exp(-alpha*abs(c-mu)/B)
            tail=sum((-1)**k*e**(2*k+1)/(2*k+1)**2 for k in range(7))
            average=mn(c,mu)-B/alpha**2*tail-M*v**2-correction
            check_average(average)
            minimum=mn(minimum,average/c)
        u0=angle(q[0],side)
        assert u0<R[0] and x(u0)>rmin and arc(x(u0)+rmin,q[0])>0
        # Raise the exterior cut at fixed radius, then follow the common top.
        assert arc(x(u0),q[0])>0 and side*(q[0]/(2*g)-x(u0))>0
        assert minH(mn(x(u0),x(R[0])),mx(x(u0),x(R[0])),2*q[0])>0
        initial=prefix(side,q[0],u0,512)
        part=initial+q[0]*(F(R[0])-F(u0))
        for i,u in enumerate(R):
            part+=q[i+1]*(F(R[i+1] if i+1<m else pi/2)-F(u))
        pin(m,trimmed,max(i-j+1 for i,j in enumerate(A)))
        assert 0<split<credit<part
        print('overlap',P,side,'switches',m,'max simultaneous',max(i-j+1 for i,j in enumerate(A)),
              'min relative integral',out(minimum),'untrimmed',out(part,11),'trims',trimmed,
              'nonmonotone saving',out(split,13),'full saving',out(credit,13),flush=True)
        return part,part-split,part-credit
    if P=='1000000':
        raw,partial,C=map(sum,zip(overlap(1),overlap(-1)))
        assert C<partial<raw
        print('plane trials untrimmed',out(scale/S(raw),11),
              'nonmonotone',out(scale/S(partial),11),'full trim',out(scale/S(C),11))
        assert scale/S(C)>I('3.802600')
    else:
        C=sum(lens(s,plans.get((P,s),[])) for s in (1,-1))
    assert C>0
    factor=S(I(P))*L/S(2)
    val=scale/S(C)
    assert val<ideal*factor and lp>0
    print('plane',P,'price',out(C,10),'rate',out(val,10),down(val),
          'upper',out(lp*factor,26),'cartesian',out(scale/2,10),flush=True)
    return val,factor



def check_face(bracket,limit):
    assert 0<bracket<I(limit.numerator)/limit.denominator, 'face price'


def check_mix(weights,k):
    assert len(weights)==11 and all(type(w) is int and w>0 for w in weights) and 0<k<pi/2, 'phase data'


def check_oblique(u,t,sigma):
    assert u>0 and -(1-u*u)*cos(t)<sigma*u*sin(t), 'oblique bound'


def check_arc(t,scale,mean):
    assert 0<t<2*scale and 0<scale<1 and 2*t*mean*scale>1+t*t, 'arc height'


def check_kernel(row,tails):
    n=len(row)
    assert len(tails)==n and min(row)>0 and unit<=sum(row)<=unit+n, 'kernel mass'
    assert all(tails[j]==sum(row[n-j:]) for j in range(n)), 'clipped tail'


def check_lens(A,h,v):
    assert pi/2<A<pi and 0<h<v, 'lens shape'


def check_trim(a,credit):
    assert 0<a<I('.32') and 0<credit<1, 'real trim'


def check_cap(c,d,bound):
    assert c>0 and d>=0 and c+d<bound, 'unscaled cap bound'


def check_average(x):
    assert x>0, 'harmonic average'


def check_ceiling(value,target,old):
    assert 0<value<target<old, 'regional ceiling'


def check_floor(x,claim,old):
    assert I(old)<I(claim)<x, 'floor'


def check_upper(x,claim,old):
    assert x<I(claim)<I(old), 'fixed power ceiling'


def check_targets(plane,leech):
    assert plane>I('3.8026') and leech>I('21.055'), 'million targets'


def plus_unit(s,increment):
    n=len(s.split('.')[1])
    return fixed(Fr(s)+Fr(increment,10**n),n)


def reject(name,reason,fn,*args):
    global rejected
    try:
        fn(*args)
    except AssertionError as err:
        if err.args!=(reason,):
            raise
    else:
        raise AssertionError('accepted mutation '+name)
    rejected+=1
    print('REJECT',rejected,name,'/',reason)


def attacks(c):
    q=check_vector(c)
    z=2*cut*sum(c)/sum(q)
    reject('drop highest degree','degree or integrality',check_vector,c[:-1])
    reject('rational in integer array','degree or integrality',check_vector,[Fr(c[0])]+c[1:])
    reject('flip leading term','leading sign',check_vector,c[:-1]+[-c[-1]])
    reject('erase origin','origin',check_vector,[-sum(map(abs,c))]+c[1:])
    reject('tighten coefficient by one unit','coefficient bound',verify_gap,z,upper-Fr(1,10**48),gap_bound)
    reject('tighten excess by one unit','gap bound',verify_gap,z,upper,Fr('8.504447214128e-41'))
    reject('reduce squared coefficient','gap bound',verify_gap,z-Fr(1,10**38),upper,gap_bound)
    reject('move cutoff outward','coefficient bound',verify_gap,z*(cut+Fr(1,10**35))/cut,upper,gap_bound)
    reject('scale the constant Laguerre term','gap bound',verify_gap,2*cut*(sum(c)+c[0])/(sum(q)+c[0]),upper,Fr('1e-41'))
    reject('sign reversed on terminal ray','tail',ray,[0,1],Fr(0),3600)
    reject('zero at unresolved endpoint','split endpoints',ray,[3,-11,14,-6],Fr(0),3600)
    reject('negative interior of a ray','split endpoints',ray,[0,-2,2],Fr(0),3600)
    reject('negative cutoff value','initial',ray,[-7,-1],cut,3600)
    reject('cutoff past first box','ray parameters',ray,[1,-1],Fr(9),3600)
    assert ray([1,-1],Fr(0),3600)==(1,0)
    reject('zero mixture atom','phase data',check_mix,(0,)+mix[1:],KLOG)
    reject('pole enters strip','phase data',check_mix,mix,I('1.58'))
    reject('underpay oblique growth','oblique bound',check_oblique,I('.805'),I('.805')*2*KLOG,I('.40'))
    reject('cheaper face','face price',check_face,BFACE+(delta+profile(BFACE))/BFACE**2,Fr('1.76589'))
    reject('insufficient arc amplitude','arc height',check_arc,one,I('.99'),one)
    row=angles['1000000',24]
    reject('narrow Leech window','band width',radial,'1000000',24,row[:-1]+['.95'])
    reject('outside radial angle','band angle',radial,'1000000',24,['1.58']+row[1:])
    reject('reverse Leech interfaces','band order',radial,'1000000',24,[row[1],row[0]]+row[2:])
    data=cuts[16,'100']
    reject('perturb first radius','window',first_grid,'100',16,['.01']+data[1:])
    reject('bad cubic height','translation',first_grid,'100',16,data[:-1]+['1.1'])
    reject('negative budget','variational input',order_bound,-1,unit)
    reject('carry into next state','radix bound',step_counts,[1<<(8*BYTES)],[1],1,[0],1)
    reject('lose unit of probability','kernel mass',check_kernel,[unit-1],[0])
    reject('lose final clipped state','clipped tail',check_kernel,[unit-1,1],[0,0])
    reject('lens past strip','lens shape',check_lens,I(2),I('.31'),I('.30'))
    reject('lens folded','lens shape',check_lens,I('3.15'),I('.1'),one)
    reject('zero harmonic margin','harmonic average',check_average,I(0))
    reject('trim extended too far','real trim',check_trim,I('.32'),I('.25'))
    reject('excess harmonic credit','real trim',check_trim,I('.15'),I('1.001'))
    reject('missing switch','switch or trim count',pin,1588,1588,11)
    reject('one trim omitted','switch or trim count',pin,1589,1588,11)
    reject('one extra switch','switch or trim count',pin,1590,1589,11)
    reject('unreported overlap','simultaneous count',pin,1589,1589,12)
    reject('replace cap factor with .51','unscaled cap bound',check_cap,I('.51'),I('.51'),one)
    reject('miss plane threshold','million targets',check_targets,I('3.8026'),I(22))
    reject('miss Leech threshold','million targets',check_targets,I(4),I('21.055'))


# Independent sign tests. They use a different pi identity, a finer grid
# and fixed Taylor polynomials. No inverse angle is used as a reference.
AUDIT_BITS = 320
R = 1 << AUDIT_BITS


def audit_pi():
    # pi/4 = atan(1/2) + atan(1/3), by the addition formula.
    a, b = atan_bounds(2, 176)
    c, d = atan_bounds(3, 176)
    return (4*R*(a+c))//1, -((-4*R*(b+d))//1)


PI_LO, PI_HI = audit_pi()
assert PI_HI == PI_LO+1
DEG = 110
assert 2*4**(DEG+1)*R < factorial(DEG+1)
EXP_COEF = tuple(R//factorial(k) for k in range(DEG+1))
TRIG_COEF = tuple((-1)**(k//2)*4**k*R//factorial(k) for k in range(DEG+1))
SIN_COEF, COS_COEF = TRIG_COEF[1::2], TRIG_COEF[::2]
# At |variable| <= 1 each coefficient floor and product floor costs
# less than one unit of 1/R. Allow one more for the tail and one for
# the final multiplication in the sine series.
ERR = 2*(DEG+1)+2


def horner(coefs, t, shift):
    assert abs(t) <= 1 << shift
    a = 0
    for c in reversed(coefs):
        a = c + (a*t >> shift)
    return a


def audit_exp(lo, hi, den):
    # Argument in [lo,hi]/den. On [-1,1] the derivative is below 3.
    assert den > 0
    a, b = lo*R//(32*den), -(-hi*R//(32*den))
    assert -R <= a <= b <= R
    t = horner(EXP_COEF, a, AUDIT_BITS)
    err = ERR + 3*(b-a)
    assert t > err
    return (t-err)**32 >> (31*AUDIT_BITS), -(-((t+err)**32) >> (31*AUDIT_BITS))


def audit_trig(t, bits=BITS):
    # Evaluate at y = t / (4 * 2**bits), using exact y^2 as variable.
    shift = bits+2
    z = t*t
    s = horner(SIN_COEF, z, 2*shift)*t >> shift
    c = horner(COS_COEF, z, 2*shift)
    return s, c


def strict_pair(x, low, high, scale=R):
    assert low <= high and scale > 0
    assert x.lo*scale < low*Q, 'directed lower'
    assert x.hi*scale > high*Q, 'directed upper'


def strict_argument(angle, yl, yh, xl, xh):
    # For every point of the rectangle, y cos(t) - x sin(t) has the
    # sign of arg(x+iy)-t on (0,pi). Check both extremal residuals.
    assert 0 < angle < pi and 0 < yl <= yh and xl <= xh
    s, c = audit_trig(angle.lo)
    assert s > ERR
    assert min(yl*(c-ERR), yh*(c-ERR)) > max(xh*(s-ERR), xh*(s+ERR)), 'directed lower'
    s, c = audit_trig(angle.hi)
    assert s > ERR
    assert max(yl*(c+ERR), yh*(c+ERR)) < min(xl*(s-ERR), xl*(s+ERR)), 'directed upper'


def checked_argument(y, x):
    angle = atan2(y, x)
    strict_argument(angle, y.lo, y.hi, x.lo, x.hi)
    return angle


def strict_acos(angle, lo, hi):
    assert 0 < angle < half_pi and 0 < lo <= hi < R
    assert audit_trig(angle.lo)[1]-ERR > hi, 'directed lower'
    assert audit_trig(angle.hi)[1]+ERR < lo, 'directed upper'


def self_test():
    strict_pair(pi, PI_LO, PI_HI)
    grids = sorted({row[-1] for rows in plans.values() for row in rows})
    assert grids == [1282, 1949, 2058, 2160, 3037]
    cases = []
    count = 0
    for N in grids:
        nodes = mass_grid(N)
        m = 9*N//11
        assert len(nodes) == 2*m+1
        for j, (z, prob, e, angle) in enumerate(nodes, -m):
            d = N-abs(j)
            assert z.lo*d <= 2*j*Q <= z.hi*d
            if not j:
                assert e.lo == e.hi == Q and prob.lo*2 <= Q <= prob.hi*2
                continue
            a, b = sorted((PI_LO*j, PI_HI*j))
            strict_pair(pi/2*z, a, b, R*d)
            lo, hi = audit_exp(a, b, R*d)
            strict_pair(e, lo, hi)
            args = (lo, hi, R, R)
            strict_argument(angle, *args)
            # Check the normalized mass as well as the raw angle.
            assert prob.lo*PI_HI < 2*angle.lo*R
            assert prob.hi*PI_LO > 2*angle.hi*R
            if (j, d) == (1234, 715):
                cases.append(('atan(exp(1234*pi/715))', strict_argument, angle, args))
            count += 1
    assert count == 17152 and len(cases) == 1
    print('STRICT lens grids', *grids, 'nonzero positions', count, 'exp, angle and mass')

    polar = polar_nodes(288, '.069')
    assert len(polar) == 289
    for j, (q, angle) in enumerate(polar[1:], 1):
        k = -69*j
        strict_pair(q, *audit_exp(k, k, 1000))
        args = audit_exp(k, k, 2000)
        strict_pair(S(q), *args)
        strict_acos(angle, *args)
        if j == 149:
            cases.append(('acos(exp(-149*0.069/2))', strict_acos, angle, args))
    # The radial grid uses sin and cos at pi*i/240. The reference
    # argument differs from that real angle by at most 2/R.
    for i in range(1, 241):
        t = pi*i/240
        ref = audit_trig(PI_LO*i//240, AUDIT_BITS)
        for x, y in zip((sin(t), cos(t)), ref):
            strict_pair(x, y-ERR-2, y+ERR+2)
    print('STRICT spherical angles 288/288, radial sine and cosine 240/240')

    # Exact rational partial sums for the two elementary regressions.
    x = Fr(46370753115549804823892379534584027873175093151, 2**159)
    assert 0 < x < 1
    low = sum(x**i/factorial(i) for i in range(48))
    high = low + 2*x**48/factorial(48)
    cases.append((f'exp({x.numerator}/2^159)', strict_pair, exp(I(x)), (low, high, 1)))
    y = Fr(22852562249402817201097683114455328913595914441, 2**154)
    v = (y-1)/(y+1)
    assert 0 < v < Fr(1, 2)
    low = 2*sum(v**(2*i+1)/(2*i+1) for i in range(16))
    high = low + 2*v**33/(33*(1-v*v))
    cases.append((f'log({y.numerator}/2^154)', strict_pair, log(I(y)), (low, high, 1)))
    assert len(cases) == 4
    for name, test, x, args in cases:
        test(x, *args)
        print('STRICT', name, out(x, 52))
    return cases


def rounding_mutations(cases):
    # Move one endpoint inward by about 10^-49. Move the opposite
    # endpoint outward so each candidate remains a valid interval.
    step = Q//10**49
    for name, test, x, args in cases:
        assert 0 < x.hi-x.lo < step
        reject(name+' upper rounded down', 'directed upper', test,
               bounds(x.lo-2*step, x.hi-step), *args)
        reject(name+' lower rounded up', 'directed lower', test,
               bounds(x.lo+step, x.hi+2*step), *args)


def exact_checks():
    import ast
    root=Path(__file__).resolve().parent
    for path in ('replay.py','params.py'):
        tree=ast.parse((root/path).read_bytes())
        for t in ast.walk(tree):
            assert not (isinstance(t,ast.Constant) and type(t.value) not in (int,str,bytes,bool,type(None)))
            assert not (isinstance(t,ast.Name) and t.id=='float')
            if isinstance(t,ast.FunctionDef) and t.name=='ray':
                assert not any(isinstance(q,ast.Div) for q in ast.walk(t))
    for path,tag in [('laguerre.txt','860072b28a13587fe01e0472ca5bfa4a3f8aee6f268e0d011b5ffcfd7c2b9bd6'),('params.py','0a01ecf100aab1ab7ab8873b4900c3e00b2bb963f4e69dfddbe32959e682a47c')]:
        raw=(root/path).read_bytes()
        assert hashlib.sha256(raw).hexdigest()==tag, path
        print(path,'SHA256',tag)
    print('AST checks passed, integer-only ray arithmetic')
    return list(map(int,(root/'laguerre.txt').read_text('ascii').splitlines()))


def main():
    global vs,hs,rejected
    if not __debug__:raise RuntimeError('Enable assertions')
    rejected=0
    print('Paper D v7.1 T200 / directed dyadic interval fractional bits',BITS)
    print('threads',*[os.environ[k] for k in THREAD_KEYS])
    print('historical comparison v6 replay.log SHA256 95c02ddfba8988a6ff2efdda13b155878b4439967504f2aa45712c09d5ee2f1c')
    c=exact_checks()
    limits(c)
    attacks(c)
    geometry()
    profile_test()
    ends=('1.686549','1.864810','2.292442','2.572635','2.795635','3.152881')
    past=('1.811895','1.964000','2.377704','2.655975','2.878898','3.237319')
    assert len(ends)==len(past)==len(dims)==6
    for D,limit,old in zip(dims,ends,past):
        u=regional(D)
        check_ceiling(u,Fr(limit),Fr(old))
        print('HD11',D,'upper',limit,'v6',old)
        reject('lower regional D='+str(D),'regional ceiling',check_ceiling,u,Fr(limit)-Fr(1,10**6),Fr(old))
    curved_wall()
    vs,hs=guesses()
    grid=loggrid(288,'.069')
    nrows=nmax=0
    assert len(powers)==len(history)==7
    for i,p in enumerate(powers):
        plane,factor=table(p)
        sh=shells(p)
        sp=spheres(p,grid,240)
        a,b,c,old=history[i]
        assert tuple(sh)==dims and tuple(sp)==dims[:len(c)]
        upperp=out(lp*factor,26)[1:-1].split(',')[1]
        check_upper(lp*factor,upperp,old)
        reject('decrease converse P='+p,'fixed power ceiling',check_upper,lp*factor,plus_unit(upperp,-3),old)
        for name,row,prior in (('plane',{2:plane},a),('direct',sh,b),('sphere',sp,c)):
            assert len(row)==len(prior)
            for (D,x),y in zip(row.items(),prior):
                claim=down(x)
                check_floor(x,claim,y)
                reject(f'raise {name} P={p} D={D}','floor',check_floor,x,plus_unit(claim,1),y)
                nrows+=1
        best={d:mx(sh[d],sp.get(d,I(0))) for d in dims}
        for j,d in enumerate(dims):
            check_floor(best[d],down(best[d]),b[j])
            if j<len(c):
                check_floor(best[d],down(best[d]),c[j])
            nmax+=1
        if i==6:
            check_targets(plane,sh[24])
        print('summary',p,'2 3 4 8 12 16 24',down(plane),*[down(best[d]) for d in dims],flush=True)
    assert nrows==77 and nmax==42 and rejected==130
    print('PASS 77/77 floors, 42/42 maxima, 7/7 planar ceilings, 6/6 regional ceilings')
    print('STRICT lens boundary and real trim angles by endpoint signs')
    rounding_mutations(self_test())
    assert rejected==138
    print('Adversarial changes rejected',rejected)

if __name__=='__main__':
    main()
