"""Integer certificates for Exponential Separation Between Weighted
Stealthiness and the Cohn--Elkies Bound. Run with python3 -B.
Intervals are closed, with endpoints on the 2**(-192) grid.
"""
import os
for name in ('OMP_NUM_THREADS', 'OPENBLAS_NUM_THREADS', 'MKL_NUM_THREADS'):
    os.environ[name] = '1'

from fractions import Fraction
from functools import lru_cache
from math import comb, factorial, isqrt
from itertools import product


if not __debug__:
    raise RuntimeError('assertions required')
B = 1 << 192


def box(lo, hi):
    assert type(lo) is type(hi) is int and lo <= hi
    z = object.__new__(I)
    z.l, z.h = lo, hi
    return z


@lru_cache(2048)
def constant(x):
    return I(x)


def Ival(x):
    return x if isinstance(x, I) else constant(x)


class I:
    """Closed interval. Both stored integers have implicit denominator B.

    Comparisons certify strict separation for < and >. A comparison can
    therefore fail in both directions. No floating-point inputs are used.
    """
    __slots__ = 'l', 'h'
    def __init__(self, x, y = None):
        assert type(x) in (str, int, Fraction)
        a = B*Fraction(x)
        b = a if y is None else B*Fraction(y)
        assert a <= b
        self.l, self.h = int(a // 1), int(-(-b // 1))
    def __add__(self, t):
        t = Ival(t)
        return box(self.l + t.l, self.h + t.h)
    __radd__ = __add__
    def __neg__(self):
        return box(-self.h, -self.l)
    def __sub__(self, t):
        return self + (-Ival(t))
    def __rsub__(self, t):
        return -self + t
    def __mul__(self, t):
        t = Ival(t)
        a, b, c, d = self.l, self.h, t.l, t.h
        m = a*c, a*d, b*c, b*d
        return box(min(m) // B, -(-max(m) // B))
    __rmul__ = __mul__
    def inv(self):
        assert self.h*self.l > 0
        return box(B*B // self.h, -(-B*B // self.l))
    def __truediv__(self, t):
        return self*Ival(t).inv()
    def __rtruediv__(self, t):
        return t*self.inv()
    def __pow__(self, k):
        assert type(k) is int and k >= 0
        if k == 0:
            return I(1)
        a, b = self.l**k, self.h**k
        f = B**(k - 1)
        lo = 0 if k%2 == 0 and self.l <= 0 <= self.h else min(a, b)
        return box(lo // f, -(-max(a, b) // f))
    def __ge__(self, t):
        return self.l >= Ival(t).h
    def __lt__(self, t):
        return self.h < Ival(t).l
    def __gt__(self, t):
        return self.l > Ival(t).h
    def __abs__(self):
        return self if self.l >= 0 else -self if self.h <= 0 else box(0, max(-self.l, self.h))
    def __repr__(self):
        n = 27
        def fixed(z):
            s = str(abs(z)).zfill(n + 1)
            return ('-' if z < 0 else '') + s[:-n] + '.' + s[-n:]
        return '[' + fixed(self.l*10**n // B) + ', ' + fixed(-(-self.h*10**n // B)) + ']'


def sqrt(x):
    x = Ival(x)
    return box(isqrt(x.l*B), isqrt(x.h*B) + 1)


def exp(x):
    def end(a):
        n = max(0, abs(a).bit_length() - 189)
        # |a/B/2^n| <= 1/8. Horner to degree 32, remainder <= 2/8^33/33! < 2^-192.
        y = box(a, a)/(1 << n)
        s = I(1)
        for j in range(32, 0, -1):
            s = 1 + s*y/j
        s += box(-1, 1)
        return s**(1 << n) if n < 4 else square(s, n)
    def square(s, n):
        for _ in range(n):
            s = s**2
        return s
    x = Ival(x)
    a = end(x.l)
    return a if x.l == x.h else box(a.l, end(x.h).h)


def atan_inv(n):
    # Alternating to degree 89, next term below one grid unit for n >= 5.
    assert n >= 5
    return sum(I(Fraction((-1)**i, (2*i + 1)*n**(2*i + 1))) for i in range(45)) + box(-1, 1)

pi = 16*atan_inv(5) - 4*atan_inv(239)


def ch(x):
    return (exp(x) + exp(-x))/2


def sh(x):
    return (exp(x) - exp(-x))/2


def nums(s):
    return tuple(I(x) for x in s.split())


I.a = property(lambda x: box(x.l, x.l))
I.b = property(lambda x: box(x.h, x.h))


def val(x):
    if isinstance(x, (list, tuple)):
        a, b = map(Ival, x)
        return box(a.l, b.h)
    return Ival(x)


def trig(x, odd):
    assert abs(x) < 4
    # Terms through degree 80 or 81. Absolute tail <= 2*4^82/82! < 2^-192.
    u = -x**2
    s = I(1)
    for n in range(80 + odd, 1, -2):
        s = 1 + u*s/(n*(n - 1))
    return (x*s if odd else s) + box(-1, 1)


def series(x, sign):
    # atanh or atan, 64 terms, |tail| <= 2*.333334^129/129
    assert abs(x) < I('.333334')
    z = sign*x**2
    s = I(0)
    for n in range(127, 0, -2):
        s = s*z + I(1)/n
    return x*s + box(-1, 1)
ln2 = 2*series(I(1)/3, 1)


def log(x):
    def single(a):
        assert a > 0
        n = a.bit_length() - B.bit_length()
        h = B << n if n >= 0 else B >> (-n)
        assert 0 < h <= a < 2*h
        return n*ln2 + 2*series(I(Fraction(a - h, a + h)), 1)
    x = Ival(x)
    return box(single(x.l).l, single(x.h).h)


def sin(x):
    return trig(x, 1)


def cos(x):
    return trig(x, 0)


def atan2(y, x):
    assert x > 0
    return series(y/x, -1)


def show(label, *values):
    print(label, *values)


# Gaussian packets and Abel quadrature
r, E, S, L, P = val, exp, sqrt, log, pi
k = P/2
# Function value, first derivative and second derivative.


class Jet:
    def __init__(s, x, d = 0, a = 0):
        s.x, s.d, s.a = map(r, (x, d, a))
    def __add__(s, o):
        o = jet(o)
        return Jet(s.x + o.x, s.d + o.d, s.a + o.a)
    __radd__ = __add__
    def __neg__(s):
        return Jet(-s.x, -s.d, -s.a)
    def __sub__(s, o):
        return s + -o
    def __rsub__(s, o):
        return -s + o
    def __mul__(s, o):
        o = jet(o)
        return Jet(s.x*o.x, s.x*o.d + s.d*o.x, s.a*o.x + 2*s.d*o.d + s.x*o.a)
    __rmul__ = __mul__
    def fun(s, v, d, a):
        return Jet(v, d*s.d, d*s.a + a*s.d*s.d)
    def inv(s):
        return s.fun(1/s.x, -1/s.x**2, 2/s.x**3)
    def __truediv__(s, o):
        return s*jet(o).inv()
    def __rtruediv__(s, o):
        return s.inv()*o
    def __pow__(s, n):
        assert n == 2
        return s*s


def jet(x):
    return x if isinstance(x, Jet) else Jet(x)


def ex(x):
    if not isinstance(x, Jet):
        return E(x)
    u = E(x.x)
    return x.fun(u, u, u)


def root(x):
    if not isinstance(x, Jet):
        return S(x)
    u = S(x.x)
    return x.fun(u, 1/(2*u), -1/(4*u**3))


def jet_log(x):
    if not isinstance(x, Jet):
        return L(x)
    return x.fun(L(x.x), 1/x.x, -1/x.x**2)


def delta(s):
    h = (ex(s*k) - ex(-s*k))/2
    v = (s - 1/s)/2
    return (v + 1/h)/(1 - v/h)


def radial(d, rho):
    """Return deficit and regularized coefficient in (14) as derivative triples."""
    l = 1/(d + root(1 + d*d))
    def ht(x):
        return 1 - x/4 + x/(4*(2 - x))
    f0 = rho*l
    h = h0 = ht(f0)
    T = 1 + 1/(4*h)
    z = 2*h/rho + rho*T/2 - d
    a = jet('.00500826') - z*r('.00564') + z*z*r('.00155')
    b = jet('.042734') + z*r('.0125') - z*z*r('.014')
    c = jet('.237572') + z*r('.407') - z*z*r('.07')
    t0 = T - c*z + c*c*z*z/4
    w = d/rho - a*z
    j = d/w
    R = rho - b*z
    p = t0*w/(w - t0)*(b + rho*a/w)**2
    g = j*rho*a + p*z
    f = f0 - z*g
    h = ht(f)
    H = h/(1 + h*(c*z)**2)
    t = 1 - c*z + 1/(4*H)
    V = 2*H - t*R**2/2
    n = g*(1 - 2/((2 - f)*(2 - f0)))/4 - H*h*c*c*z
    U = rho + 2*n + ((-c - n/(4*H*h0))*rho**2 + t*(-2*b*rho + b*b*z))/2 - g
    C = rho*l*a*a/w + (l/rho)*p + a*g
    assert 0 < f.x < 1 and 0 < (l/rho + a*z).x < 1 and R.x > 0
    assert w.x > t0.x > 0 and t.x > 0 and g.x > 0
    assert f0.x < r('.5') and f.x < r('.5') and V.x > abs(U.x*z.x)
    # log(1+z^2 coeff)/4
    D = C/l**2
    F = (U/V)**2
    coeff = (h*c*c + D + F - D*F*z**2)/((1 - D*z**2)*(1 - F*z**2))
    return z, coeff


def packet(d):
    z, F = radial(d, Jet(1))
    return z, jet_log(1 + z*z*F)/4, F


def fixed_packet(d):
    cast = jet if isinstance(d, Jet) else r
    l = 1/(d + root(1 + d*d))
    def ht(x):
        return 1 - x/4 + x/(4*(2 - x))
    h = h0 = ht(l)
    T = 1 + 1/(4*h)
    z = 2*h + T/2 - d
    a, b, c, t0 = map(cast, '.005 .043 .238 1.2554'.split())
    w = d - a*z
    j = d/w
    R = 1 - b*z
    p = t0*w/(w - t0)*(b + a/w)**2
    g = j*a + p*z
    f = l - z*g
    h = ht(f)
    H = h/(1 + h*(c*z)**2)
    t = 1 - c*z + 1/(4*H)
    V = 2*H - t*R**2/2
    n = g*(1 - 2/((2 - f)*(2 - l)))/4 - H*h*c*c*z
    U = (1 + 2*n + (-c - n/(4*H*h0) + t*(-2*b + b*b*z))/2 - j*a - p*z)*z
    C = j*(1 + l/d)*a*a + (l + a*z)*p
    if cast is jet:
        assert f.x > 0 and 0 < (l + a*z).x < 1 and R.x > 0
        assert w.x > t0.x > t.x > 0 and V.x > abs(U.x)
    return z, jet_log((1 + h*(c*z)**2)/((1 - C*(z/l)**2)*(1 - (U/V)**2)))/4, z + d - T


def xc(s):
    return 1/ch(k*s)


def sx(x):
    return L((1 + S(1 - x*x))/x)/k
sa, sb = nums('5.35163021285096 5.35163021285097')
assert packet(delta(Jet(sa)))[0].x > 0 > packet(delta(Jet(sb)))[0].x
x0 = xc(sa)
h = x0*x0*r('1.0987338')
a = S(h)
theta = atan2(S(h - x0*x0), x0)


def geom(x):
    s = sx(x)
    u = E(-k*s)
    p = x - 2*k*(sum((-1)**i*u**(2*i + 1)*(s/(2*i + 1) + 1/(k*(2*i + 1)**2))
        for i in range(7)) + L(1 - s*u) - L(1 + u*u)/2) + r([-1, 1])*r('1e-45')
    v = Jet(u, 1)
    t = Jet(s, -1/(k*u))
    z = (((1 + t*t)*k - t)*v - 3*v*v + ((1 + t*t)*k + t)*v*v*v - v*v*v*v)/((1 - t*v)*(1 - v*v))
    return p, z.x, z.d*(1 + u*u)**2/(2*(1 - u*u))


def pk(x):
    y = sx(x)
    _, l, _ = packet(delta(Jet(y, 1)))
    t = S(1 - x*x)
    return 2*k*l.x, -2*l.d/(x*t), 2*k*(l.a/(k*x*t)**2 + l.d*(1 - 2*x*x)/(k*x*x*t**3))


def piece(f, b, n, pad, a = a):
    """Moment and mass integrals. The final geometric cell uses monotonicity."""
    g = b/n
    j, m = r(0), r(0)
    for i in range(n - pad):
        l, h = i*g, (i + 1)*g
        t = (l + h)/2
        x = a*cos(t)
        p, d, _ = f(x)
        _, _, dd = f(r([(a*cos(h)).a, (a*cos(l)).b]))
        u = sin(h) - sin(l)
        v = g/2 + (sin(2*h) - sin(2*l))/4
        w = u - (sin(h)**3 - sin(l)**3)/3
        j += p*u + d*(a*v - x*u) + dd*(a*a*w - 2*x*a*v + x*x*u)/2
        m += d*g + dd*(a*(sin(t) - sin(l)) - x*g/2) + dd*(a*(sin(h) - sin(t)) - x*g/2)
    if pad:
        p, d, _ = f(a*sin(g))
        j += r([0, 1])*p*g*sin(g)
        m += r([0, 1])*d*g
    return j, m


def abel():
    """Integrate both parts of the deficit and verify the double zero."""
    lo, hi = nums('5.277 5.35163022')
    for i in range(128):
        s = lo + (hi - lo)*r([i, i + 1])/128
        z, y, _ = packet(delta(Jet(s, 1)))
        assert r('.057') < y.a < r('.060') and - z.d > r('.5065')
    for i in range(120):
        d = r('2.4') + r('.186')*r([i, i + 1])/120
        z, y, _ = packet(Jet(d, 1))
        assert y.a > 0
    oldloss = fixed_packet(Jet('2.48'))[1].x
    assert r('.006425') < 1 - packet(Jet('2.48'))[1].x/oldloss < r('.006435')
    assert k/sqrt(r('.0986993')) < 6
    u = exp(-k*r('5.32'))
    assert 2*k*u**15*(r('5.32')/15 + 1/(225*k))/(1 - u**2) < r('1e-45')
    u510 = exp(-k*r('5.10'))
    assert 2*k*u510**15*(r('5.10')/15 + 1/(225*k))/(1 - u510**2) < r('1e-45')
    assert r('.060')*r('1e-14')*2/(r('.000446')*r('.99')) < 20
    assert a < xc(r('5.277'))
    jg, mg = piece(geom, k, 256, 1)
    jl, ml = piece(pk, theta, 128, 0)
    F = 2/P*(mg + ml) + r([0, '1e-10'])
    R = h/4 - a/P*(jg + jl) + r(['-1e-22', 0])
    show('Abel mass, slope, leading', F, R, R*S(R)/(3*S(P**2/48)))
    show('A,s', a, sx(a))
    assert r('.99999117') < F < r('.99999821') and r('5.25733050e-8') < R < r('5.25733055e-8')
    assert r('.000464') < a < r('.000469') and sx(a) > r('5.32')
    mass = F
    # Bound the original cost/z^2 and compare the two profiles by Taylor differences.
    def old_coeff(d):
        z, _, _ = packet(d)
        l = 1/(d + root(1 + d*d))
        h0 = 1 - l/4 + l/(4*(2 - l))
        a, b, c, t0 = map(jet, '.005 .043 .238 1.2554'.split())
        w = d - a*z
        j = d/w
        R = 1 - b*z
        p = t0*w/(w - t0)*(b + a/w)**2
        g = j*a + p*z
        f = l - z*g
        h = 1 - f/4 + f/(4*(2 - f))
        H = h/(1 + h*(c*z)**2)
        t = 1 - c*z + 1/(4*H)
        V = 2*H - t*R**2/2
        n = g*(1 - 2/((2 - f)*(2 - l)))/4 - H*h*c*c*z
        U = 1 + 2*n + (-c - n/(4*H*h0) + t*(-2*b + b*b*z))/2 - j*a - p*z
        D = (j*(1 + l/d)*a*a + (l + a*z)*p)/l**2
        F = (U/V)**2
        return (h*c*c + D + F - D*F*z**2)/((1 - D*z**2)*(1 - F*z**2)), t
    for i in range(200):
        g = r('.186')/200
        d = r('2.4') + g*r([i, i + 1])
        z, y, F = packet(Jet(d, 1))
        G, t = old_coeff(Jet(d, 1))
        assert G.x < r('.49') and abs(z.x) < r('.184')
        assert t.x < r('1.2554')
        c = Jet(r('2.4') + g*(2*i + 1)/2, 1)
        gap = old_coeff(c)[0] - packet(c)[2]
        assert gap.x > r('1e-6') + g*abs(gap.d)/2 + g*g*abs(G.a - F.a)/8
    return R, mass


tip_radius = a


def lips(abel_slope):
    """Compare the packet costs and pay for displacement on either lip."""
    eps, scale, a0, tau, fee = nums('.00134 1.000246 .000444 5.258629e-8 .000234')
    # homotopy from the rescaled unit-circle packet to the displaced packet
    for i in range(120):
        D = val('2.568') + val('.026')*val([i, i + 1])/120
        R = val([1, '1.000093'])
        z, F = radial(Jet(D, 1), Jet(R, 0))
        zz, FF = radial(Jet(D, 0), Jet(R, 1))
        z.d = z.d*val(['-.0000837', '.000001']) + zz.d*val(['.00006345', '.000093'])
        F.d = F.d*val(['-.0000837', '.000001']) + FF.d*val(['.00006345', '.000093'])
        if not i:
            show('homotopy', z.x, z.d, F.x, F.d)
        assert z.d < 0 and F.x > 0 and 2*z.d*F.x + val([0, '.019'])*F.d < 0
        assert z.x < val('.019') and F.x < val('.6')
    assert val('.019')**2*val('.6')/4 < val('.000055')
    # inactive branch for physical s >=5.354
    assert delta(val('5.354')) > val('2.587')

    disp, tip = eps, a0
    sof, xof, dmid = sx, xc, delta
    cosh, sinh = ch, sh
    A = tip_radius
    def h(x):
        return 1 - x/4 + x/(4*(2 - x))
    def T(x):
        return 1 + 1/(4*h(x))

    s, end, rr = nums('5.32144 5.354 1.000093')
    b = scale*A
    e = disp
    x = xof(s)
    assert sof(b) > s and sof(tip) > I('5.3554') > end + e
    assert 100*e < 1 and b > tip
    m = tip/(x + sqrt(x*x - tip**2))
    assert m > I('.7178')
    W = 1 + s*s
    u = exp(-k*s)
    dv2 = 2/s**2 + k*k*cosh(k*s)/sinh(k*s)**2
    assert b < scale*I('.00046845')
    assert W*dv2 < I('2.15') and I('2.15')/W < I('.074')
    assert dv2 < I('.071784') < I('.073')
    assert 2 + I('2.15')*e < I('2.003')
    assert I("2.15")/(1 + sof(b)**2) > I(".073")
    print("separate bounds, raw at left vs coarse at tip", dv2, I("2.15")/(1 + sof(b)**2))
    assert 2/W > k/sinh(k*s)
    assert k*x*W < I('.023')
    assert 2/(1 + end**2) - k*x - dv2*e > I('.066')
    assert I('.066')*m*e > I('.00006345')
    assert 2/W + dv2*e < I('.069') and exp(I('.069')*e) < rr
    assert 2 + W*dv2*e < I('2.003')
    dt = log(scale)/(k*sqrt(1 - x*x))
    assert dt < I('.0001567')
    assert I('2.569') < dmid(s) and dmid(end + dt) < I('2.592')
    assert (1 + I('2.60')**2)*2/W < I('.53')
    ang = dv2*e*e/2
    assert ang*(1 + I('2.61')**2) < I('6e-7')
    assert I('.53')*dt + I('6e-7') < I('.0000837')
    assert I('2.569') - I('.0000837') > I('2.568') and I('2.592001') < I('2.594')
    assert I('.019')**2*I('.6')/4 < I('.000055') and xof(end) > I('.00044')
    # Monotonicity of theta through all large s and the switching threshold
    assert I('2.15')*e**2/2 < I('.000002')
    assert (s + 1/s)/sinh(k*s) < 1
    L = I('.185')
    assert 1/(I('2.60') + sqrt(1 + I('2.60')**2)) > L
    assert T(I('.19')) < I('1.256') and rr/(2*I('2.568')) < I('.20')
    assert T(I('.20')) < I('1.256')
    limit = 2*h(L) + rr*I('1.256')/2
    assert dmid(end) - I('.000002') > I('2.58703') > I('2.586523') > limit and I('2.568')/rr > I('1.256')
    assert 2*rr/(8*2*I('2.60')**2) < 1
    print('tips, minimum m1, shift, tail d lower and threshold', sof(b), sof(tip), m, dt, dmid(end) - I('.000002'), limit)
    # Remainder after subtracting the first harmonic on the Cauchy disk
    r = s - I('.4')
    v = exp(-k*r)
    assert ((1 + 1/r**2)/(1 - I('1.04')*r*v) + 1/(r**2*(1 - v)))/2 + v*((r + 2)/3 + 1/(9*k))/(r**2*(1 - v*v)) < I('.58')
    cy = k*u + 4*I('.58')*r*r*v*v/I('.4')**2
    assert cy < I('.0011')
    assert 4*(1 - s*u)**2/(1 + u*u) - I('.000004') > I('3.97')
    assert 4/W + I('.000004')/W < 1
    assert cosh(I('2.003')*e/W) < I('1.001')
    P = I('1.001')*I('2.003')**2/(2*I('3.97')*W)
    assert P < I('.0174')
    pg = (k*W + s)*u*(1 + u*u)/((1 - s*u)*(1 - u*u))
    assert pg < I('.013') and (scale - 1)*pg < I('.0000033')
    assert 2*u*u < I('.000001')
    horizontal = k*e*exp(k*e)*(I('.013') + k*e + I('.000002'))
    assert horizontal < I('.000033')
    vert = I('.01795')*e*e*2*k/tip
    debit = I('.0000033') + sqrt(vert**2 + I('.000033')**2)
    assert debit < I('.000233731') < fee
    assert (I('.987')*exp(-k*e) - vert)*I('.00044')/(2*k) > I('.000055')
    print('Cyy P pg horizontal vertical total', cy, P, pg, horizontal, vert, debit)
    R0 = abel_slope
    R = scale**2*R0 - fee*b**2/4
    mu = e*tip*k/2
    hc = e*tip**3*k/16
    nu = (R - hc)/(1 + mu)
    star = (R + hc)/(nu*(1 - mu))
    assert nu > I('5.2586294e-8') > tau and 1 < star < I('1.000002')
    assert I('.000468558') < b/(1 + mu) < b/(1 - mu) < I('.000468560')
    weight = (scale**2*R0 + fee*b*b/4)/nu
    assert weight < I('1.001')
    print('R mu hc nu star abs weight', R, mu, hc, nu, star, weight)
    q = I('.61')
    assert e*q/(1 + sqrt(1 - q*q)) < I('.001')
    for width, bound in [(5, 1900), (4, 760), (1, 3)]:
        y = k*(width + I('.001'))
        z = sinh(y) if width == 1 else cosh(y)
        assert b*z < q
        norm = z*(2*weight/k + I('.501')*b/(k*sqrt(1 - q*q)) + e*tip**3*cosh(y)/(4*nu))
        print('width, U bound', width, norm)
        assert norm < bound
        if width == 1:
            coarse = z*(I('2.002')/k + I('.501')*I('.00046845')*scale/(k*sqrt(1 - q*q))
                      + e*tip**3*cosh(y)/(4*tau))
            assert norm < coarse < I('2.9385') < 3
            print('unit disk majorant', coarse)
    inverse = I('1.001')*e*tip*k**3/12
    assert inverse < I('.000002') and weight + I('.501')*b + hc/nu < I('1.001')
    assert (weight + I('.501')*b)*k**2/6 + e*tip**3*cosh(k)*sinh(k)/(4*nu) + inverse < I('.414')
    assert (I('.000014') - fee)*b*tau/(nu*2*k) - 2*tau*I('.50062')/pi < 0


def central():
    """Use the preceding enclosures for A+, A-, and the opposite slope.

    The root signs use the even remainder only. The bound for the lower
    edge retains the constant term when estimating the diagonal in (40).
    """
    t, j, v, g, a, alpha, eps, goal = nums('5.258629e-8 .9995723 2.2046 .50062 2.00000001 .0000965 .000605 1.468801')
    B = I('.49997922', '.49997942')
    A = I('.000468558', '.000468560')
    k = pi/2
    b = k**2/12
    q2 = exp(j*t)
    U = (q2 - 1)/t
    l = sqrt(t)
    V = v*l
    x = 2*V
    def C(z):
        return (I(1, '1.000002') + z - g*A - 7*alpha/2)*(a - 2)**2
    def phase(z, ap = A):
        beta = 1 - z - g*ap + C(z)/a**2
        # In degree d divide the coefficient by i^d. All entries now real.
        co = [0, beta + U/2, -l*(b*U - alpha - C(z)/a**3), b/6, -l*b**2/2]
        # Mode h divided by i^h, from binomial substitution.
        modes = [sum((-1)**((d - h) // 2)*comb(d, (d - h) // 2)*co[d]*v**d
                   for d in range(h, 5, 2)) for h in range(5)]
        # At -i the negative modes have value (-1)^h times these entries.
        jet = -sum(h*(-1)**h*modes[h] for h in range(1, 5))/(2*v) - beta
        return modes, jet

    def E(y):
        return (I('.32')*b**2*y**5 + I(".008")*y**6 + 40*y**7/(1 - y)**2 +
                t*y**3*(I('.6') + (5 + 4*U/k)*y/(1 - y)))/l**3
    e = E(x)
    assert 0 < U < I('1.001') and I('.414') + b*U/2 + I('.001') < I('.6')
    assert 0 < C(B) < I('.001') and 3 + B + alpha + C(B)*(1/(a - 1) + 1/a) < 5
    assert 13*b**3/15 < I('.008')
    ee = (I('.008')*x**6 + 40*x**7/(1 - x)**2 + t*(5 + 4*U/k)*x**4/(1 - x))/l**3
    signs = [s*phase(I(z))[1] - 4*ee/(2*v) for z, s in [(".49997922", -1), (".49997942", 1)]]
    print("even remainder, signs", ee, *signs)
    assert all(h > I('1.33e-8') for h in signs)
    assert e < I('3.929e-6') and ee < I('3.873e-8')
    f, _ = phase(B)
    F, M, f2, N, f4 = f[0], f[1], -f[2], f[3], f[4]
    D = sum((-1)**h*f[h] for h in range(1, 5))
    assert M > 3*N > 0 and f2 < 0 and f4 < 0
    assert sum(map(abs, f[1:])) + e < I('1.5')
    ext = -D + f2 + f4 - e - ee
    r0 = x/(4 - x)
    assert r0 < x/2
    opposite = D + e*(1 + r0)/2 + M*V*(1 + r0**2)/2 + (abs(f2) + N*r0 + abs(f4)*r0**2)*r0**2
    Jr = 2*B - 4*alpha - 2*C(B)/(a*(a - 2))
    assert ext > I('1.4688048') > goal and opposite < I('-1.46887')
    assert Jr + I('1.46887')*l - j > I('1.4694')*l and B + g - j - 3*l > I('1.47816')*l
    assert Jr - j < goal*l and Jr + 3*l < 2
    print('Taylor remainder', e)
    print('exterior loss', ext, 'lower edge G upper bound', opposite)
    print('normalized diagonal, before and after', (Jr - j)/l, (Jr - j)/l + I('1.46887'))
    print('normalized slit margin', (B + g - j)/l - 3)

    # z majorants, homotopy and small-radius chord
    L, H, cut = nums('.40 .20585 .45')
    for rad, limit in [(I('.84'), L), (I('.011'), I('.21')), (I('.0014'), H)]:
        y = k*rad/2
        assert ch(y) < 2 and (ch(y) - sh(y)/y)*(1 + rad/2)/(2 - ch(y)) < rad**2*limit
    assert V*(1 + 1/eps) < I('.84')
    assert V*(cut + 1/cut) < I('.0014') and V*I('20.05') < I('.011')
    for r, h in [(I('.05'), L), (cut, I('.21'))]:
        assert eps*(1 - r**2)/2 > h*V*(1 + r**2)**2
    assert V*eps/2 > H*V**2
    def penalty(u, y):
        assert y > 1 - I('3.10')*t and M - 3*N*u > 0
        deficit = 1 - y
        debt = box(0, max(0, deficit.h))**2/(2*box(min(y.l, I(1).l), I(1).h)*l**3)
        return (M - 3*N*u)*eps + f2*u + f4*u**2 + debt
    inner = [(M*eps, 0)]
    for i in range(4500, 10000):
        low, high = I(i)/10000, I(i + 1)/10000
        y = q2*(1 + V*eps*(1/high**2 - 1)/2 - H*V**2*(3 + 1/high**2))
        inner.append((penalty(low**2 - eps**2, y), i))
    worst, cell = max(inner, key = lambda rec: rec[0].h)
    print('chord debit enclosure, cell index', worst, cell)
    assert worst < I('.00069049')
    # The frozen normalization contributes at least j^2 lambda / 2.
    loss = (-D - F - I('.00069049') - N*eps**3 + (f2 + 6*f4)*eps**2
          - e - ee + j**2*l/2)
    print('disk loss', loss)
    assert loss > I('1.4688016') > goal
    eta = goal*l**3/2
    print('eta', eta, 'excess', eta - I('8.8560847e-12'))

    # Continuation, strip, saddle and tail
    assert 3*sh(k/2)/(2 - ch(k/2)) < 4 and k*ch(k/2)/(2*(k - sh(k/2))) < I('1.6')
    assert 3/v + sqrt((3/v)**2 + 4) < 4
    assert I('1.5') + sum(abs(f[h])*2**h for h in range(1, 5)) + E(2*x) < 8
    assert 3*l*x/(2 - x)**2 < I('.000002') and 6*l*x/(1 - x)**3 < I('.000013')
    K = I('.000052')
    X = 1 + 2*K*t
    assert 2*alpha - K*b*4 > I('.00015') and I('.00009') > 2*K*b
    assert 1 - 8*X/pi**2 > I('.1') and b < I('.25')
    assert I('.9')/1664 > 5700*t and I('.9')/370 > 11400*t + 6*l
    assert k > exp(X + 2*t - I('.55')) and 2 > exp(I('.66') + 2*sqrt(5)*k/sh(4*k))
    assert t*(760 + 3*l + 5*B + 25*alpha + 2*C(B)/(a - 2)) < I('.001')
    print('strip and Fourier scalar bounds pass')
    dz = 3*l*x/(2 - x)**2
    assert I('.000048') < alpha/2 - dz < alpha/2 + dz < K
    assert alpha - 3*l*x/(1 - x)**3 > I('.00009')
    print('K in', alpha/2 + I(-1, 1)*dz)
    assert I('8.856084710940e-12') < eta < I('8.856084710941e-12')
    assert worst < I('.00069049')
    assert 7 + 2*x/(1 - x) < 8
    assert q2 > 1 and t < I('5.26e-8') and x < I('.00102')

    assert I('.000048') < alpha/2 + I(-1, 1)*dz < I('.000052')
    assert eta > I('8.8560847e-12')
    print('percent of reference', eta*100/I('2.15e-11'))

# Auxiliary comparisons


def curvature():
    def parts(d):
        l = 1/(d + sqrt(1 + d*d))
        h = 1 - l/4 + l/(4*(2 - l))
        t = 1 + 1/(4*h)
        return l, h, t, 2*h + t/2 - d
    lo, hi = r('2.58'), r('2.59')
    for _ in range(135):
        m = (lo + hi)/2
        if parts(m)[3] > 0:
            lo = m
        else:
            assert parts(m)[3] < 0
            hi = m
    assert parts(lo)[3] > 0 > parts(hi)[3]
    assert hi < I('2.585816746720')
    d = r([lo.a, hi.b])
    l, h, t, z = parts(d)
    v = d - t
    g = (2 - 1/(8*h*h))*(1 - 2/(2 - l)**2)/4
    mu = 1 - g*l/sqrt(1 + d*d)
    A = (1 + l/d)/l**2
    B = t*d/(d - t)/l
    X = 1 - g - t/d
    den = v*v + X*X/A + t*t/B + 1/(4*h)
    a = X/A/den
    b = t/B/den - a/d
    c = 1/(2*h*den)
    def second(a, b, c, u):
        return mu**2/2*(A*a*a + u*d/(d - u)/l*(b + a/d)**2 + h*c*c +
                        ((1 - (1 - g)*a - t*b - c/2)/v)**2)
    old = second(*map(r, '.005 .043 .238 1.2554'.split()))
    new = second(*map(r, '.00500826 .042734 .237572'.split()), t)
    best = mu**2/(2*den)
    show("root and parameters", d, l, h, t, mu)
    show("optimal directions", a, b, c)
    show("curvatures", old, new, best, 1 - best/old, 1/(4*den))
    assert old > new > best and 0 < new - best < r('1e-12')
    assert abs(second(a, b, c, t) - best) < r('1e-36')
    assert 1 - best/old < r('7.632e-6') and new/best - 1 < r('3.14e-13')
    # Scalar comparison at finite distance
    q = r('.092')
    assert r('.49')*r('.184')**2/2 < q*q
    assert exp(q*q) < r('1.01')
    assert sqrt(r('1.01')/r('.95')) < r('1.04')
    assert r('.2')*(1 + r('1.01')*q) < r('.22')
    assert r('.97')/r('1.01') > r('.96')
    assert 1 - r('1.04')*q + 1/r(4) > r('1.15')
    assert 1 + r('1.04')*q + 1/(4*r('.96')) < r('1.36')
    J = r('1.01')
    w = r('2.38')
    P = r('.2')/(1 - q)
    B = sqrt(P/r('1.15'))
    R = 1 + q*(B + r('.2')/w)
    V = 2 - r('1.15')*(2 - R)**2/2
    x = r('.2')*(J + r('1.36')*(R + 1)/(2*w))
    p = B*r('1.36')*(R + 1)/2 + q*P
    K = sqrt(V**2 + x**2 + p**2 + (r('.52') + 2*r('1.01')*q)**2)
    show("norm", K, 1/(4*K*K))
    assert K < r('1.785') and r('.49')*K*K < 2


def crossings():
    b = P**2/48
    def d(s):
        t = (s - 1/s)/2
        u = 2/(E(k*s) - E(-k*s))
        return (t + u)/(1 - t*u)
    def slope(s):
        a = 2/(E(k*s) + E(-k*s))
        # exact cosine moments, global bound p'' <= 3s(x)^2
        n = 160
        dt = k/n
        J = r(0)
        def pg(x):
            v = L((1 + S(1 - x*x))/x)/k
            u = E(-k*v)
            y = sum((-1)**i*u**(2*i + 1)*(v/(2*i + 1) + 1/(k*(2*i + 1)**2))
                  for i in range(8))
            y += L(1 - v*u) - L(1 + u*u)/2 + r([-1, 1])*r('1e-50')
            z = ((k*(1 + v*v) - v)*u - 3*u*u + (k*(1 + v*v) + v)*u**3 - u**4)/((1 - v*u)*(1 - u*u))
            return x - 2*k*y, z, v
        u49 = E(-k*r('4.9'))
        assert u49**17*(r('4.9')/17 + 1/(289*k))/(1 - u49**2) < r('1e-50')
        for i in range(n - 1):
            l, h = dt*i, dt*(i + 1)
            x = a*cos((l + h)/2)
            p, z, _ = pg(x)
            _, _, v = pg(a*cos(h))
            t = sin(h) - sin(l)
            j = dt/2 + (sin(2*h) - sin(2*l))/4
            w = t - (sin(h)**3 - sin(l)**3)/3
            J += p*t + z*(a*j - x*t) + r([0, 3])*v*v*(a*a*w - 2*a*x*j + x*x*t)/2
        J += r([0, 1])*pg(a*sin(dt))[0]*(1 - cos(dt))
        return a*a/4 - a/P*J
    def lead(R):
        return R*S(R)/(3*S(b))

    for v, x in zip(('1', '1.2', '1.5', '2.15'),
                   ('5.30802056', '5.26925663', '5.22180871', '5.14524832')):
        lo, hi = r(x) - r('0.00000008'), r(x) + r('0.00000008')
        u, w = lead(slope(lo)), lead(slope(hi))
        show(v, lo, hi, d(lo), d(hi), u, w)
        assert u > r(v)*r('1e-11') > w
    assert r('2.47985897') < d(lo) < d(hi) < r('2.47985906')
    pack = r('2.15e-11')
    target = E(2*L(3*S(b)*pack)/3)
    R0 = r(['5.25726226e-8', '5.257262268e-8'])
    show('target', target, target/R0)
    show('base and log', S(E(1)/(2*P)), -L(1 - r('1.41415e-11')/S(E(1)/(2*P))))
    assert d(r('4.988')) < r('2.4') < d(r('4.990'))
    for s in map(r, ['4.9', '4.988', '4.990', '5.10', '5.14', '5.15', '5.3216686', '5.3216693']):
        R = slope(s)
        show('s,d,R,leading', s, d(s), R, lead(R))
        if s > r('5.32'):
            assert r('9.37818e-12') < lead(R) < r('9.37822e-12')
        if s < r('5.145'):
            assert R > target
        else: assert R < target


def harmonic():
    D = val
    P = pi
    def arr(s):
        return tuple(map(D, s.split()))
    A, B, C, h = arr('.06 .027 .01 .3')
    def gap(x, y):
        r = exp(P*(1 - x))
        s = sin(P*y)
        c = cos(P*y)
        p = h*r*r
        t = D('.5') - y
        v = r*s*(A - B*(1 + p)/((1 - p)**2 + 4*p*s*s)) - C*r*r*((x*x - t*t)*(1 - 2*s*s) - 4*x*t*s*c)
        return log(1 + (y/x)**2)/2 - v
    def verify(a, b, c, d, j = 0):
        x = D([a, b])
        y = D([c, d])
        if x.b*x.b + y.b*y.b < x.b:
            return 0
        if j >= 5 and gap(x, y) > 0:
            return 1
        assert j < 36
        if b - a >= 2*(d - c):
            t = (a + b)/2
            return verify(a, t, c, d, j + 1) + verify(t, b, c, d, j + 1)
        t = (c + d)/2
        return verify(a, b, c, t, j + 1) + verify(a, b, t, d, j + 1)
    rectangles = verify(Fraction(1, 2), Fraction(13, 8), Fraction(0), Fraction(1, 2))
    assert rectangles == 1990
    print('harmonic rectangles', rectangles)
    x = D('1.625')
    r = exp(P*(1 - x))
    assert P**2*(A - B/(1 + h*r*r) + 2*C*x*r)**2 < D('.0141')
    assert 4*C*((x*x - D('.25'))/(2*x*x + D('.25')) - 2*P**2*C*x**4*r*r) > D('.016')
    S = arr('.01 .1 .3')
    c = arr('-.00172 .03294921 .0084848')
    d = arr('-.01284696 -.02281249 .01829318')
    T = D('.16')
    x0 = 1/(1 + T*T)
    eta = T/x0*exp(P*(x0 - 1))
    def f(v, flag):
        if flag:
            x = 1/(1 + v*v)
            y = v*x
            X = -2*x*y
            Y = x + v*X
        else:
            x = v
            X = 1
            y = eta*x*x*exp(P*(1 - x))
            Y = y*(2/x - P)
        r = exp(P*(1 - x))
        dr = -P*r*X
        s = sin(P*y)
        ds = P*cos(P*y)*Y
        g = -log(1 + (y/x)**2)/2
        dg = -(Y - X*y/x)*y/(x*x + y*y)
        for a, b, e in zip(S, c, d):
            p = a*r*r
            dp = 2*a*r*dr
            den = (1 - p)**2 + 4*p*s*s
            dd = 2*(p - 1 + 2*s*s)*dp + 8*p*s*ds
            h = b*r*s*(1 + p) + e*r*r*(1 - 2*s*s - p)
            dh = b*((dr*s + r*ds)*(1 + p) + r*s*dp) + e*r*(2*dr*(1 - 2*s*s - p) - r*(4*s*ds + dp))
            g += h/den
            dg += (dh - h*dd/den)/den
        return g, dg
    def test(a, b, flag):
        t = (a + b)/2
        u = D([a.a, b.b])
        if b - a > D('.02'):
            return test(a, t, flag) + test(t, b, flag)
        g, dg = f(u, flag)
        if g > 0 or f(t, flag)[0] > (b - a)*abs(dg)/2:
            return 1
        assert b - a > D('1e-8')
        return test(a, t, flag) + test(t, b, flag)
    print('harmonic boundary arcs', test(T, D(1), True), test(x0, D(3), False))
    assert exp(-2*P) < D('.0019')
    assert D('.151') < eta < D('.152')
    assert D('.0395')*D('.9999')*P*eta - D('.0541')/9 > eta**2/2
    rows = [
        ('5.10', '.000209724674', '.000301625764'),
        ('5.12', '.000203272469', '.000292365275'),
        ('5.14', '.000197018017', '.000283387825'),
        ('5.322', '.000148226170', '.000213324415'),
    ]
    for sv, gv, hv in rows:
        v, g, hcost = D(sv), D(gv), D(hv)
        u = exp(-P*v/2)
        l = (1 - v*u)/(v + u)
        r = exp(P*(1 - 1/(2*l)))
        y = sum((b*r - e*r*r)/(1 + a*r*r) for a, b, e in zip(S, c, d))
        assert abs(y - hcost) < D('5e-13')
        x = xc(v)
        assert abs((x - geom(x)[0])/(2*k) - g) < D('5e-13')
        if sv == '5.10':
            ach = 4*l*l/(1 + l*l)*exp(-2*y)
            req = 4*l*l/(1 + l*l)*exp(-2*g)
            assert abs(ach - D('.147503538548')) < D('5e-13')
            assert abs(req - D('.147530652512')) < D('5e-13')
            assert abs(100*(req/ach - 1) - D('.0183819')) < D('5e-7')
            assert abs(100*(1 - ach/req) - D('.0183785')) < D('5e-7')
            show('harmonic cost and coefficient', y, ach)
            show('harmonic 5.10 required and pct', req, 100*(req/ach - 1), 100*(1 - ach/req))
    assert D('.033')*k*exp(P*(1 - D('.0065'))) > D('1.175')


def ceilings():
    lo, mid, hi = nums('4.9 5.277 5.35163022')
    assert k*(1 + lo*lo) < 2*ch(k*lo) and k*sh(k*lo)/ch(k*lo) > 2/lo
    assert fixed_packet(delta(hi))[0] < 0 < fixed_packet(delta(r('5.35163')))[0]
    for a, b, N in [(lo, mid, 256), (mid, hi, 160)]:
        for i in range(N):
            s = a + (b - a)*r([i, i + 1])/N
            d = delta(Jet(s, 1))
            h, y, v = fixed_packet(d)
            if a < mid:
                assert 0 < h.x < v.x
                assert y.x > E(-k*s)/k and (h.x/v.x)**2/4 > E(-k*s)/k
            else:
                assert r('.057') < y.a < r('.060') and - h.d > r('.5065')
                assert 1/(4*v.x**2) > r('.13')
    print('fixed packet bounds pass')
    h = x0*x0*r('1.0986993')
    a = S(h)
    assert a < xc(mid)
    theta = atan2(S(h - x0*x0), x0)
    def pk(x):
        y = sx(x)
        _, l, _ = fixed_packet(delta(Jet(y, 1)))
        t = S(1 - x*x)
        return 2*k*l.x, -2*l.d/(x*t), 2*k*(l.a/(k*x*t)**2 + l.d*(1 - 2*x*x)/(k*x*x*t**3))
    jg, mg = piece(geom, k, 256, 1, a)
    jl, ml = piece(pk, theta, 128, 0, a)
    F = 2/P*(mg + ml) + r([0, '1e-10'])
    R = h/4 - a/P*(jg + jl) + r(['-1e-22', 0])
    cap = R + x0*x0*(1 - F)**2/40
    model = cap*S(cap)/(3*S(P**2/48))
    show('abel', F, R, cap, model)
    assert 1 < F < r('1.000011')
    assert 2*r('.049')*S(1 - 1/r('1.08'))/(k*P*h*S(h)) > 5/(x0*x0)
    assert cap < r('5.257262268e-8') and model < r('8.86112690e-12')
    t = r('5.25726226e-8')
    assert R > t
    assert r('5.3216686') < sx(a) and sx(S(h - x0*x0*(F - 1)/5)) < r('5.3216693')
    D = r('.9995723')*t
    show('cubic with frozen constant', model + (E(D) - 1 - D)/2)
    A = r(['.000464', '.000469'])
    assert A.a < x0*S(r('1.08')) < a < A.b and A*ch(5*k) < r('.61')
    assert r('1.1')*2*ch(5*k)/k < 1900 and r('1.1')*2*ch(4*k)/k < 760
    for i in range(180):
        d = r('2.32') + r('.265817')*r([i, i + 1])/180
        z0, y, v0 = fixed_packet(Jet(d, 1))
        assert abs(y.d) < r('.055') and abs(jet_log(1 - (z0/v0)**2).d)/4 < r('.077')
    assert delta(lo) > r('2.353') and delta(r('5.38')) > r('2.60')
    assert r('.0004469') < xc(sb) < xc(sa) < r('.000447')
    assert r('.501')*(r('.000503') + r('.000503')*S(r('.000503'))*
                       (4*P + 190000*S(r('.000058')))) < r('.009')
    assert r('.225')/(1 + (r('5.38')/2 + r('.02'))**2) > r('.0269')
    assert r('.348')*k*xc(lo)/r('.98') < r('.00051')
    b = P**2/48
    for T, D, y, lim in [nums('1e-7 2e-7 .0014 9.032e-12'),
                      nums('5.26e-8 5.26e-8 .00102 8.91e-12')]:
        z1 = cap + 3*T*S(T)/r('.9') + D**2*E(D)/4
        err = r('.32')*b*b*y**5 + 20*y**6/(1 - y)**2 + (5*T + 4*D*E(D)/k)*y**3/(1 - y)
        bound = z1*S(z1)/(3*S(b)) + (D**2*E(D)/2 + 3*b*b*(y/2)**4/2 + 5*T*(y/2)**2 + 2*err)/2
        show('finite cap', bound)
        assert bound < lim

        z2 = z1 + r('.00051')*D
        show('inside dilation', bound + (z2*S(z2) - z1*S(z1))/(3*S(b)))


def verify_band():
    Q = r
    lo, mid = nums('4.9 5.277')
    # Error in 1/(z+i), w derivative bound. Use |w(2-iw)| <= s^2+2.
    s = Q(4)
    u = exp(-k*s)
    poly = s*s + 2
    R = Q('1.04')*s
    den = 1 - R*u
    assert sqrt(s**2 + 1) < R
    assert poly*u/(2*den) < Q('.02')
    assert (2*R + k*poly)*u/(2*den) + poly*u**2*(1 + k*R)/(2*den**2) < Q('.05')
    assert ((1 + 1/s**2)/den + 1/(s**2*(1 - u)))/2 + u*((s + 2)/3 + 1/(9*k))/(s**2*(1 - u*u)) < Q('.58')
    s = lo
    u = exp(-k*s)
    X = s/2 - Q('.02')
    ds = Q('.05')*(1 + 1/(4*X**2)) + Q('.11')*Q('.55')/X
    assert ds < Q('.078')
    assert delta(s) > Q('2.353') and delta(Q('5.38')) > Q('2.60')
    assert Q('.225')/(1 + (Q('5.38')/2 + Q('.02'))**2) > Q('.0269')
    assert u + 8*Q('.58')*(s - Q('.25'))**2*u**2*exp(k/2) < Q('.0006')
    assert Q('.0006') + ds*Q('.077') < Q('.007')
    assert cos(pi*Q('.055')) > Q('.98')
    assert Q('.033')*Q('.98')*exp(pi*(1 - Q('.02') - Q('.003025')/X)) > Q('.66')
    assert 1/k + Q('.58')*s*s*u < Q('.66')
    s = mid
    u = exp(-k*s)
    assert 1/sh(k*s) < Q('.000503') and ch(k*s)/sh(k*s) < Q('1.002')
    # Pg' numerator N and denominator H satisfy N<=2s^2u,
    # N'<=2s^2, H>.998, |H'|<=2s for derivatives in u.
    C = k*(1 + 1/s**2) + 1/s
    assert C*(1 + u*u) < 2
    assert C*(1 + 3*u*u) < 2
    assert (1 - s*u)*(1 - u*u) > Q('.998') and s + 2*u < 2*s
    assert (2/Q('.998') + 4*s*u/Q('.998')**2)*(1 + u*u)**2/(2*(1 - u*u)) < 3
    assert 3*s**2*sqrt(1/ch(k*s)) < 2 and k*sh(k*s)/ch(k*s) > 4/s
    assert 860000/pi*sqrt(1 - (Q(446)/475)**2) < 95000
    radius = Q('.000503')
    dy = Q('.501')*(radius + radius*sqrt(radius)*(4*pi + 190000*sqrt(Q('.000058'))))
    assert dy < Q('.009')
    assert Q('.016')/Q('.0538') < Q('.298')
    expense = Q('.348')*k/(Q('.98')*ch(k*lo))
    assert expense < Q('.00051')
    show('band d_y, H_y, extra/D majorants', ds, dy, expense)


def blocks():
    """Check the normalized trace estimates for blocks of size 2 or 3."""
    q = r('.097')
    s = r('.169')
    l = r('.2')
    d = r('2.4')
    assert S(r('.49')*r('.56'))*r('.184') < q and q*S(3) < s
    W = d - l*s
    j = d/W
    p = l/(1 - s)
    upper = l*(1 + s*j)
    h = 1 - upper/4 + upper/(4*(2 - upper))
    assert h > r('.97') and upper < r('.24')
    assert (E(s*s) - 1)/(s*s*h) < r('1.03')**2
    H = h*E(-s*s)
    assert H > r('.94')
    t = 1 - r('1.03')*s + r('.25')
    T = 1 + r('1.03')*s + 1/(4*r('.94'))
    R = 1 + s*S(p/t + (l/W)**2)
    assert R < r('1.09')
    K = [l*j + T*(1 + R)*l/(2*W), q*p + T*(1 + R)*S(p/t)/2,
       r('1.03')/2 + 2*q, 2 - t*(2 - R)**2/2]
    norm = S(sum(x*x for x in K))
    assert 2*r(".94") - R**2*T/2 > 0
    print('block constants', *K, norm)
    assert norm**2*r('.49')*r('.56') < 1
    print("excluded loss fraction", r(".56"))


def horizontal():
    """Test both horizontal derivative budgets for paths of radius at most 3."""
    k = pi/2
    b = pi**2/48
    for T, D, y in [('5.26e-8', '5.26e-8', '.00102'), ('1e-7', '2e-7', '.0014')]:
        T, D, y = map(r, (T, D, y))
        slope = r('5.257263e-8') + 3*T*S(T)/r('.9') + D**2*E(D)/4
        err = r('.32')*b*b*y**5 + 20*y**6/(1 - y)**2 + (5*T + 4*D*E(D)/k)*y**3/(1 - y)
        cap = slope*S(slope)/(3*S(b)) + (D**2*E(D)/2 + 4*b*b*(y/2)**4 + 10*T*(y/2)**2 + 2*err)/2
        show('endpoint upper term (leading dropped for r<=0)', cap)
        assert cap < (r('8.947e-12') if T < r('1e-7') else r('9.167e-12'))
        # If slope is nonpositive the leading endpoint term can be dropped.
        assert cap - slope*S(slope)/(3*S(b)) < r('.4e-12')
        y3 = 3*y
        err3 = r('.32')*b*b*y3**5 + 20*y3**6/(1 - y3)**2 + (5*T + 4*D*E(D)/k)*y3**3/(1 - y3)
        outer = (D**2*E(D)/2 + (5*T + b*D*E(D))*y3**2 + b*b*y3**4/2 + 2*err3)/2
        show('outer crossing', outer)
        interior = slope*S(slope)/(3*S(b)) + (D**2*E(D)/2 + 3*b*b*(y/2)**4/2 + 5*T*(y/2)**2 + 2*err)/2
        show('inner crossing', interior)
        assert max(outer.b, interior.b) < (r('8.91e-12') if T < r('1e-7') else r('9.032e-12'))


def line_and_holder():
    """Check the ordered four-site cover and the general support bound."""
    B = 10**10
    R = 1885*B // 1000
    A = R - B
    N = 2048
    # grid spacing 1/256
    def gap(i):
        z = (I(i)/256)**2
        return (exp(-z)*1885/1000 - exp(-z/5))*B
    unit = 1 << 192
    F = [gap(i).l // unit for i in range(N + 1)]
    F[-1] = -(exp(-I(64)/5)*B).h // unit
    def low(i, h):
        # sole minimum between indices 428 and 430
        if i >= N:
            return F[N]
        if i + h <= 428 or i >= 430:
            return min(F[i], F[min(N, i + h)])
        return -457*B // 1000
    assert 1885*exp(-I(4)/5*(I(428)/256)**2) > 200
    assert 1885*exp(-I(4)/5*(I(430)/256)**2) < 200
    assert (I(457)/800)**4 > I(200)/1885
    def good(i, j, k, h):
        # cap the favorable entries and test leading principal minors
        p, q, r, s, t, u = [min(A*6 // 10, low(x, b*h)) for x, b in
                     [(i, 1), (i + j, 2), (i + j + k, 3), (j, 1), (j + k, 2), (k, 1)]]
        a = A*A - p*p
        b = A*A - q*q
        c = A*A - r*r
        d = A*s - p*q
        e = A*t - p*r
        f = A*u - q*r
        g = a*b - d*d
        return a > 0 and g > 0 and g*(a*c - e*e) > (a*f - d*e)**2
    def rec(i, j, k, h):
        if i > k:
            return 0
        if good(i, j, k, h):
            return 1
        assert h > 1, (i, j, k)
        h //= 2
        return sum(rec(x, y, z, h) for x in (i, i + h) for y in (j, j + h) for z in (k, k + h))
    count = rec(0, 0, 0, N)
    assert count == 1982
    print('four-site leaves', count)
    # Interpolation over a. log(4/1.885)<.76 and theta=(c-a)/4 clipped at 1.
    assert exp(I('.76'))*I('1.885') > 4
    assert I('1.885')**2*I('.2')*4 < 3*I('.95')
    assert (1/I('.2') + 3)/2 > 5*I('.76')
    assert I('.95') + 3*I('.014') < 1
    # Holder interpolation in every dimension.


    base = I('5.21809')
    t = I('.258')
    h = t*(2 - t)
    gap = log(I('3.75')) - (1 - I('.1')/t)*log(base) + I('.1')/t*log(h)
    assert gap > I('2.26e-7') and log(h*base) < 10*t
    assert 1/(I('2.586') + sqrt(1 + I('2.586')**2)) > I('.186')
    assert base**5 > 3868 and 2*t > I(".2")
    print('all dimensions conditional base, log slack', base, gap)

# Dimension, support size, b, t, six p entries, five h entries, j.
PROFILES = """\
2 7 0.46 0.26 0.47449869 -0.18501188 -0.0150909 -0.06560521 0.1615786 -0.08510827 0.64547844 0.25559255 0.07904839 -0.36441839 0.14824066 0.35479117
3 18 0.46 0.26 0.43264918 -0.16975292 -0.01108083 -0.02286011 0.09520425 -0.05563095 0.67724234 0.27352192 0.16517166 -0.42535081 0.15707389 0.32446173
4 45 0.46 0.26 0.38666718 -0.14701739 -0.00953021 -0.00579929 0.05730819 -0.03477456 0.69723603 0.27445561 0.23902818 -0.48453473 0.17054968 0.30710701
5 110 0.46 0.26 0.34654083 -0.12884879 -0.00800149 0.00545227 0.03097317 -0.02020481 0.72593635 0.26529521 0.34508542 -0.54905056 0.17608616 0.28495756
6 268 0.55 0.26 0.33094552 -0.06310871 -0.00732653 -0.03023898 0.04256427 -0.01597807 0.76680579 0.22947671 0.50479523 -0.65814368 0.21934229 0.2601128
7 632 0.46 0.26 0.28744464 -0.1125966 0.00435416 0.01293799 0.00193597 -0.00400703 0.79170072 0.20294616 0.59061078 -0.68508772 0.19781392 0.24720939
8 1526 0.55 0.26 0.27260273 -0.04920589 -0.01002714 -0.00897205 0.01749945 -0.00655611 0.8532051 0.11389115 0.80303152 -0.80610807 0.23357018 0.22472
9 3518 0.46 0.26 0.259330614 -0.119974341 0.0293322476 0.00085196937 -0.00155439812 -0.00022827239 0.911197297 0.0295719635 0.968125875 -0.864529424 0.229246051 0.207276537
"""


def horner(c, x):
    y = c[-1]
    for v in c[-2:
        :-1]:
        y = y*x + v
    return y


def diff(c):
    return [c[i]*i for i in range(1, len(c))]


def taylor(c, x):
    return [sum(comb(i, j)*c[i]*x**(i - j) for i in range(j, len(c))) for j in range(len(c))]


def transform(c, m):
    out = [I(0)]*len(c)
    for i, y in enumerate(c):
        v = y*(-1)**i/factorial(i)
        for j in range(i, -1, -1):
            out[j] += v
            v = -v*j*(m + j - 1)/(i - j + 1)
    return out


def dec(c):
    return [v/factorial(i) for i, v in enumerate(c)]


def prove(test, x, level = 0):
    mid = (x.l + x.h) // 2
    if test(box(mid, mid), x):
        return 1
    assert level < 24, (test, x)
    return prove(test, box(x.l, mid), level + 1) + prove(test, box(mid, x.h), level + 1)


def radial_profile(row):
    """Check (47) by Fourier comparison with a separate diagonal."""
    n, N, *fields = row.split()
    n, N = int(n), int(N)
    m = I(n)/2
    b, t, *v = map(I, fields)
    p, h, j = v[:6], v[6: 11], v[-1] + I('.00004')
    p[1] -= I('.000015')
    P, H = map(dec, (p, h))
    T, U = transform(p, m), transform(h, m)
    # Scalar inequalities on the half line
    rate = (b - 1)/b
    def minor(mid, x):
        return exp(rate*mid) - horner(P, mid) + (x - mid)*(rate*exp(rate*x) - horner(diff(P), x)) > 0
    def positive(mid, x):
        return horner(T, mid) + (x - mid)*horner(diff(T), x) > I('1e-6')
    c1 = prove(minor, I(0, 30))
    c2 = prove(positive, I(0, 80))
    assert all(z < 0 for z in taylor(P, I(30)))
    assert all(z > 0 for z in taylor(T, I(80)))
    assert 0 < p[0] < 1 and j > 0 and b > 0 and t > 0
    assert all(z > 0 for z in taylor(H, 40*t)) and exp(-I('.093')*40) < j
    dh = [a - z for a, z in zip(diff(H) + [I(0)], H)]
    def envelope(mid, x):
        # The envelope is continuously differentiable across switches.
        a = I('.2') if x < I('2.5')*n else I('.186') if x > I(n)/I('.372') else I('.186', '.2')
        # use exact envelope at mid and its derivative range, by C1 matching
        am = I('.2') if mid < I('2.5')*n else I('.186') if mid > I(n)/I('.372') else m/mid
        left = sqrt(sqrt((5*am)**n))*exp(-am*mid/2)
        val = j + horner(H, t*mid)*exp(-t*mid) - left
        derivative = t*exp(-t*x)*horner(dh, t*x) + a*sqrt(sqrt((5*a)**n))*exp(-a*x/2)/2
        return val + (x - mid)*derivative > 0
    c3 = prove(envelope, I(0, 40))
    # Fourier integral in z, with exp(-z^2), z>=0
    A = 2*b/t - 1
    assert A > 0
    den = [c/A**i for i, c in enumerate(T)]
    num = [c*(b/(t*A))**i for i, c in enumerate(U)]
    def ev(c, z, lo, hi):
        x = z*z
        return horner(c, ((lo + hi)/2)**2) + (x - ((lo + hi)/2)**2)*horner(diff(c), x), 2*z*horner(diff(c), x), 2*horner(diff(c), x) + 4*x*horner(diff(diff(c)), x)
    def cell(lo, hi):
        mid = (lo + hi)/2
        r = (hi - lo)/2
        z = box(lo.l, hi.h)
        a, d, e = ev(num, z, lo, hi)
        f, g, h = ev(den, z, lo, hi)
        if not f > 0:
            return None
        # z^(n-1)*exp(-z^2) times num^2 / den
        l = n - 1
        w = exp(-z**2)
        w0 = z**l*w
        w1 = (l*z**(l - 1) - 2*z**(l + 1))*w
        w2 = (-(4*l + 2)*z**l + 4*z**(l + 2))*w
        if l >= 2:
            w2 += l*(l - 1)*z**(l - 2)*w
        v = a**2/f
        vp = (2*a*d - g*v)/f
        vpp = (2*d**2 + 2*a*e - h*v - 2*g*vp)/f
        second = w2*v + 2*w1*vp + w0*vpp
        if not r**2*abs(second) < I('.0004'):
            return None
        y = mid**2
        return 2*r*mid**l*exp(-y)*horner(num, y)**2/horner(den, y) + r**3*second/3
    def integrate(lo, hi, level = 0):
        s = cell(lo, hi)
        if s is not None:
            return s
        assert level < 22
        m = (lo + hi)/2
        return integrate(lo, m, level + 1) + integrate(m, hi, level + 1)
    # z>=10, |num| <= ||num||_1 z^8, den>=1e-6
    l = n - 1 + 16
    tail = 10**6*sum(map(abs, num))**2*10**l*exp(-100)/(20 - I(l)/10)
    assert tail < I('1e-11')
    gamma = I(1) if n%2 == 0 else sqrt(pi)
    for k in range(2 - n%2, n, 2):
        gamma *= I(k)/2
    integral = 2*sqrt((b*b/(t*t*A))**n)/gamma*(integrate(I(0), I(10)) + I(0, 1)*tail)
    cost = integral + N*j**2/(1 - p[0])
    slack = sqrt(I('3.75')**n) - cost
    print('Y dimension, count, leaves, norm, slack', n, N, c1, c2, c3, integral, slack, flush = True)
    assert slack > I('.015')


def fourier():
    """Positive leading minors after t = u/(1+u), at d = 2.40."""
    # The endpoint sum doubles both couplings to V and Y.
    # Each polynomial is a list of (coefficient, power) pairs.
    a = [(2, 4), (2, 8)]
    b = [(3, 4)]
    def off(h, m):
        return [(-2*m, h), (m, h + 4)]
    x, y, z = off(5, 2), off(21, 2), off(24, 1)
    minors = [[(1, a)], [(1, a, b), (-1, x, x)],
            [(1, a, b, b), (2, x, y, z), (-1, a, z, z), (-1, b, y, y), (-1, b, x, x)]]
    for j, (terms, d) in enumerate(zip(minors, [8, 18, 64]), 1):
        co = [0]*(d + 1)
        for sign, *factors in terms:
            for row in product(*factors):
                e = 0
                c = sign
                for v, h in row:
                    e += h
                    c *= v
                assert e <= d
                for i in range(e, d + 1):
                    co[i] += c*comb(d - e, i - e)
        assert min(co) >= 0 and any(co)
        least = min(v for v in co if v)
        assert least == (2, 6, 18)[j - 1]
        if j == 3:
            assert co[-1] == 0
        print('Fourier minor, degree, minimum positive coefficient', j, d, least)


def lattice():
    """Evaluate the lattice example with rectangular complex intervals."""
    from collections import Counter
    words = [0]
    for j in range(12):
        words += [x ^ (0xae3 << j) for x in words]
    weights = Counter(x.bit_count() + x.bit_count()%2 for x in words)
    assert weights == {0: 1, 8: 759, 12: 2576, 16: 759, 24: 1}
    def mul(z, w):
        x, y = z
        u, v = w
        return (x*u - y*v, x*v + y*u)
    def theta(x, y):
        def series(a, h):
            re = im = I('-1e-44', '1e-44')
            for j in range(-6, 7):
                t = -pi*(a + 4*j)**2/8
                factor = (-1)**((j*h)%2)*exp(x*t)
                angle = y*t
                angle -= 2*pi*((angle.l + pi.l) // (2*pi.l))
                re += factor*cos(angle)
                im += factor*sin(angle)
            return re, im
        re = im = I(0)
        for h in range(2):
            for b in range(2):
                u, v = series(b, h), series(b + 2, h)
                for w, t in weights.items():
                    z = (I(t*(-1)**(b*h)), I(0))
                    for i in range(24):
                        z = mul(z, v if i < w else u)
                    re += z[0]
                    im += z[1]
        return sqrt(re**2 + im**2)/2
    d = I('.714693307139')
    a = 1/sqrt(1 + d*d)
    assert a > I('.8') and 4*exp(-I('.8')*pi*25**2/8) < I('1e-44')
    ratio = (2*(1 - d*a))**6*theta(a, a*d)/theta(I(1), I(0))
    show('lattice ratio', ratio)
    assert ratio > 1 + I('1.77e-12')


if __name__ == '__main__':
    # One-unit tail estimates used by the elementary functions.
    assert 2*B < 8**33*factorial(33)
    assert B < 91*5**91
    assert 2*4**82*B < factorial(82)
    assert 2*Fraction('.333334')**129*B < 129
    slope, mass = abel()
    assert 0 < 1 - mass < I('.000014')
    lips(slope)
    central()
    lattice()
    curvature()
    blocks()
    ceilings()
    horizontal()
    verify_band()
    harmonic()
    crossings()
    line_and_holder()
    assert [tuple(map(int, row.split()[:2])) for row in PROFILES.splitlines()] == list(\
        enumerate([7, 18, 45, 110, 268, 632, 1526, 3518], 2))
    for row in PROFILES.splitlines():
        radial_profile(row)
    fourier()
    print('PASS')
