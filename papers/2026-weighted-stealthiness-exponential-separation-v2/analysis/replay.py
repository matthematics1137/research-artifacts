"""Paper A v8, effective packet and contour checks. Run python3 -B replay.py.
Intervals are closed, with endpoints on the 2**(-192) grid.
"""
def instrument():
    import ast
    from pathlib import Path
    source=Path(__file__).read_text(encoding='utf8')
    tree=ast.parse(source)
    for node in ast.walk(tree):
        if isinstance(node,ast.Constant):
            assert not isinstance(node.value,(float,complex))
        if isinstance(node,ast.Call) and isinstance(node.func,ast.Name):
            assert node.func.id not in ('float','complex')
        assert not isinstance(node,ast.AugAssign) or not isinstance(node.op,(ast.Div,ast.Pow))
        if isinstance(node,ast.BinOp) and isinstance(node.op,ast.Pow):
            assert not isinstance(node.right,ast.UnaryOp)
    class Guard(ast.NodeTransformer):
        def visit_FunctionDef(self,node):
            return node if node.name in ('checked_div','checked_power') else self.generic_visit(node)
        def visit_BinOp(self,node):
            self.generic_visit(node)
            if isinstance(node.op,ast.Pow):
                return ast.copy_location(ast.Call(ast.Name('checked_power',ast.Load()),[node.left,node.right],[]),node)
            if isinstance(node.op,ast.Div):
                return ast.copy_location(ast.Call(ast.Name('checked_div',ast.Load()),[node.left,node.right],[]),node)
            return node
    module=ast.fix_missing_locations(Guard().visit(tree))
    scope={'__name__':'checked','__file__':__file__}
    exec(compile(module,__file__,'exec'),scope)
    scope['run']()

if __name__=='__main__':
    instrument()
    raise SystemExit(0)

import os
for name in ('OMP_NUM_THREADS', 'OPENBLAS_NUM_THREADS', 'MKL_NUM_THREADS', 'NUMEXPR_NUM_THREADS','BLIS_NUM_THREADS'):
    os.environ[name] = '1'

from fractions import Fraction
from functools import lru_cache
from hashlib import sha256
from math import comb, factorial, isqrt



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
        assert y is None or type(y) in (str, int, Fraction)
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
        if a>=0:
            if c>=0: return box(a*c//B,-(-b*d//B))
            if d<=0: return box(b*c//B,-(-a*d//B))
            return box(b*c//B,-(-b*d//B))
        if b<=0:
            if c>=0: return box(a*d//B,-(-b*c//B))
            if d<=0: return box(b*d//B,-(-a*c//B))
            return box(a*d//B,-(-a*c//B))
        if c>=0: return box(a*d//B,-(-b*d//B))
        if d<=0: return box(b*c//B,-(-a*c//B))
        return box(min(a*d,b*c)//B,-(-max(a*c,b*d)//B))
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


def checked_div(x,y):
    assert not (isinstance(x,int) and isinstance(y,int))
    assert isinstance(x,(int,I,Fraction)) and isinstance(y,(int,I,Fraction))
    z=x/y
    assert isinstance(z,(I,Fraction))
    return z

def checked_power(x,y):
    assert type(y) is int and y>=0 and isinstance(x,(int,I,Fraction))
    return x**y

def sqrt(x):
    x = Ival(x)
    assert x.l>=0
    return box(isqrt(x.l*B), isqrt(x.h*B) + 1)


def exp(x):
    def end(a):
        n = max(0, abs(a).bit_length() - 189)
        # |a/B/2^n| <= 1/8. Horner to degree 32, remainder <= 2/8^33/33! < 2^-192.
        # One integer division per endpoint per term, including the scale.
        lo=hi=B
        step=B<<n
        for j in range(32,0,-1):
            d=step*j
            if a<0: lo,hi=hi,lo
            lo,hi=B+(lo*a)//d,B-((-hi*a)//d)
        s=box(lo-1,hi+1)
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


def atan2(y, x):
    assert x > 0
    return series(y/x, -1)


# Gaussian packets and Abel quadrature
k = pi/2
def height(f):
    u,du = f,I(1)
    h,dh = 1-f/4,I(-1)/4
    for i in range(1,25):
        du = du*2/(2-u)**2
        u = u/(2-u)
        weight = I(2 if i==24 else 1)/(4*2**i)
        h += u*weight
        dh += du*weight
    return h,dh

def ell(d):
    return 1/(sqrt(1+d*d)+d)

def defect(d):
    h,_ = height(ell(d))
    return 2*h+I(1)/2+1/(8*h)-d

def crossing(s):
    u=exp(-k*s)
    f=(1-s*u)/(s+u)
    return (1/f-f)/2

def profile(d,z,rho):
    l=ell(d)
    aa,bb,cc,t0=nums('.0037 .0442 .249 1.258')
    x=aa*z
    w=d/rho-x
    j=d/w
    R=rho-bb*z
    p2=t0*w/(w-t0)*(bb+rho*aa/w)**2
    g1=j*rho*aa+z*p2
    f=rho*l-z*g1
    h0=height(rho*l)[0]
    h=height(f)[0]
    H=h/(1+h*(cc*z)**2)
    t=1-cc*z+1/(4*H)
    # divided difference of h(f)-h(f_0), where rho*l = f_0
    r,f1,f2=I(1),rho*l,f
    v=I(1)/4
    for i in range(1,25):
        r=r*2/((2-f1)*(2-f2))
        f1,f2=f1/(2-f1),f2/(2-f2)
        v-=r*I(2 if i==24 else 1)/(4*2**i)
    nh=g1*v-H*h*cc**2*z
    A=rho-g1+(2-rho**2/(8*H*h0))*nh-(cc*rho**2+bb*t*(R+rho))/2
    den=2*H-t*R**2/2
    assert 0<f<1 and 0<l/rho+x<1 and R>0 and w>t0>t>0 and den>abs(z*A)
    fp=(A/den)**2
    cp=(rho*(1+l/d)*j*aa**2+(l/rho+x)*p2)/l**2
    assert z*z*cp<1
    assert (h*cc**2/(1+h*(cc*z)**2)+fp+cp)/4>I(".08")
    return (h*cc**2+fp/(1-z*z*fp)+cp/(1-z*z*cp))/4

def transport():
    q,t,b=nums('.92551654 .07448346 .952465346476')
    s=1-q/4
    h,_=height(q)
    assert h<b and b>s and t<4*b
    A=1/t-1/(4*b)
    B0=(1/s-1/b)/4
    assert A>0 and B0>0
    assert Fraction('.92551654')+Fraction('.07448346')==1
    coeff=b/(q*t*s*(sqrt(A)+sqrt(B0))**2)
    assert coeff<I('1.194876')
    p,a=nums('.21371696 .2')
    K=Fraction('6.31749292896')
    assert K==Fraction(631749292896,10**11), 'transport base K'
    base=I(K)
    assert 0<a/(2*p)<1
    assert 1/a-log(base*p*(2-p))/(2*p)>0
    slack=-log(coeff*a)-(1-a/(2*p))*log(base)+a/(2*p)*log(p*(2-p))
    assert slack>I("3e-13") and 4003<base**4*sqrt(base)<4004
    print('transport h C log-slack at 6.31749292896',h,coeff,slack)
    # Comparison of triangle coefficients
    assert height(I('.2'))[0]<1-I('.2')/4+I('.2')/(4*I('1.8'))
    # Two equally weighted sites still rule out a lossless isolated narrow factor
    assert 1+I(1)/4+2*sqrt(sqrt(I(1)/4))**5>(1+I(1)/4)**2

    return coeff

PROFILES = """\
2 7 0.46 0.26 0.47449869 -0.18501188 -0.0150909 -0.06560521 0.1615786 -0.08510827 6824900541/10000000000 2938441707/10000000000 926704231/10000000000 -1012360239/5000000000 -743368501/10000000000 949879581/10000000000 158891249/500000000
3 18 0.46 0.26 0.43264918 -0.16975292 -0.01108083 -0.02286011 0.09520425 -0.05563095 7311439207/10000000000 640924019/2000000000 499267867/2500000000 -102838477/500000000 -1481470883/10000000000 229739897/2000000000 2722623331/10000000000
4 1 0.36 0.26 0.467814267547 -0.412154028986 0.211328661108 -0.043784033485 0.079077831259 -0.212610586370 0.204563907879 -0.072454846900 0.783003347027 0.404333458941 0.112786607209 0.208328407235 -0.379195583968 -0.259200975832 0.620100591805 -0.302214383972 0.216997652973
5 1 0.7 0.26 0.43166029981753 0.00300360358892 -0.01409806667388 -0.03436837947189 0.00974128898726 0.01099608776117 0.00076524873496 -0.00476722760753 0.80316597025102 0.43516583742566 0.07165467245134 0.39953262647578 -0.60946854540494 -0.00798001872191 0.38061620007796 -0.17653223838697 0.19683503871964
6 1 0.45 0.26 0.401747721090 -0.212717605238 0.062402381782 -0.045931505616 0.115658373418 -0.140772684409 0.083508845080 -0.020476385653 0.824747230798 0.477124833961 0.006284785637 0.583780520727 -0.683234562145 -0.045525807997 0.399200025760 -0.175984237940 0.175253769198
7 1 0.55 0.26 0.38166891566513 -0.11745768900039 0.04856966716542 -0.10962419148649 0.15596903188769 -0.11933348260884 0.04949391488396 -0.00892693488067 0.84301138055751 0.52798641642305 -0.09656415021489 0.81203659097157 -0.82281429849321 0.01742022963194 0.33777391218485 -0.13995680862723 0.15698963494756
8 1 0.55 0.26 0.35377396891234 -0.10758560661834 0.04178995267541 -0.08707353890995 0.12075643923996 -0.09066739880217 0.03704342248269 -0.00660339179741 0.85728902086248 0.58780251781970 -0.22764291370222 1.03642099055804 -0.91498124162380 0.00511731202113 0.34027581041248 -0.13310226288107 0.14271200435412
9 1 0.55 0.26 0.32826338178582 -0.09766702692283 0.03333949129257 -0.06531022071188 0.08973965294159 -0.06635350634974 0.02664683790854 -0.00467003874275 0.87080598451883 0.66752887810810 -0.39866757823056 1.27597745381960 -0.97520736156565 -0.04525652243941 0.36177740177523 -0.13082966430850 0.12919505411126
10 1 0.55 0.26 0.30234540050396 -0.08769115628528 0.02702629100403 -0.05010728913488 0.06785055423665 -0.04915933665970 0.01930891315781 -0.00330969767499 0.88247495536480 0.76368418224308 -0.59437945644545 1.50003495100412 -0.98468274493031 -0.14053290345894 0.40616380375273 -0.13461575071355 0.11752610464602
"""

def horner(c, x):
    y = c[-1]
    for v in c[-2::-1]:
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


def radial_profile(row,coeff):
    """Check proof.md, finite supports by Fourier comparison with a separate diagonal."""
    n, N, *fields = row.split()
    n, N = int(n), int(N)
    m = I(n)/2
    b, t, *v = map(I, fields)
    d=(len(v)-1)//2
    assert d in (6,8) and 2*d+1==len(v)
    p,h,j=v[:d],v[d:2*d],v[-1]+I('.000003' if n<=3 else '.0000002')
    if n<=3: p[1] -= I('.000015')
    P, H = map(dec, (p, h))
    T, U = transform(p, m), transform(h, m)
    # Scalar inequalities on the half line
    rate = (b - 1)/b
    def minor(mid, x):
        return exp(rate*mid) - horner(P, mid) + (x - mid)*(rate*exp(rate*x) - horner(diff(P), x)) > 0
    def positive(mid, x):
        return horner(T, mid) + (x - mid)*horner(diff(T), x) > I('1e-6')
    c1 = prove(minor, I(0, 45))
    c2 = prove(positive, I(0, 100))
    assert all(z < 0 for z in taylor(P, I(45)))
    assert all(z > 0 for z in taylor(T, I(100)))
    assert 0 < p[0] < 1 and j > 0 and b > 0 and t > 0
    assert 100*t>d
    assert exp(-I('.093')*100)+exp(-100*t)*horner(list(map(abs,H)),100*t)<j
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
    c3 = prove(envelope, I(0, 100))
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
        a, d, second_num = ev(num, z, lo, hi)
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
        vpp = (2*d**2 + 2*a*second_num - h*v - 2*g*vp)/f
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
    # z>=12, |num| <= ||num||_1 z^(2d-2), den>=1e-6
    l = n - 1 + 4*(d-1)
    tail = 10**6*sum(map(abs, num))**2*12**l*exp(-144)/(24 - I(l)/12)
    assert tail < I('1e-7')
    gamma = I(1) if n%2 == 0 else sqrt(pi)
    for k in range(2 - n%2, n, 2):
        gamma *= I(k)/2
    integral = 2*sqrt((b*b/(t*t*A))**n)/gamma*(integrate(I(0), I(12)) + I(0, 1)*tail)
    cost = integral + N*j**2/(1 - p[0])
    slack = sqrt((5/coeff)**n) - cost
    print('Y dimension, initial count, leaves, norm, slack', n, N, c1, c2, c3, integral, slack, flush = True)
    bonus=int((slack*(1-p[0])/j**2).l//B)
    assert bonus>0 and cost+bonus*j**2/(1-p[0])<sqrt((5/coeff)**n)
    return N+bonus



FLOOR=4950000000000
tau=I('6.03868e-8')
lam=sqrt(tau)
alpha=I('.00000041')
b=k**2/12

correction=nums('0 0 .5204 -.1229 -.485 -.229 .0416 .0181 -.067 -.0426 -.0002')

# The same displacement bounds and quadratic price enter (4) and the slit rate.
LIP_S1_Q,SHIFT_Q=map(Fraction,'5.26814 .013'.split())
S_MIN=Fraction('5.25514')
assert S_MIN==LIP_S1_Q-SHIFT_Q==Fraction(262757,50000), 'exact S_min'
LIP_S1,SHIFT,TILDE_ERR=I(LIP_S1_Q),I(SHIFT_Q),I('6e-9')
LIP_PRICE,SWITCH,B_NEAR,B_FAR=nums('.01757 5.4 1.984 2.001')
G_CAP=Fraction('2.3')
SQUARE_CAP=Fraction('.8')
DIFF_C_MIN=Fraction('3.89e-5')

def c_act(S,coef):
    return I('.0005')/2+I('1.001')*coef**2/(8*I('.998')**2*(1+S**2))

def slit_loss(B0):
    """Bound the cost in units of lam on both sides of each cut."""
    assert 0<B0<I('.5'), 'slit B0 bracket'
    assert B0**2<I('.25')
    G_bound=sqrt(I('1.76')**2+I('.9')**2+4*I('.45')*I('1.34')/27)+I('.004')+I('1.6')*lam
    assert G_CAP==Fraction(23,10), 'exterior G cap'
    assert G_bound<I('2.01')<I(G_CAP)
    S_min=I(S_MIN)
    assert I('5.255')<S_min<SWITCH
    assert DIFF_C_MIN==Fraction(389,10**7), 'slit quadratic floor'
    diff_c_min=I(DIFF_C_MIN)
    # Rounding the coordinate to 5.255 would lose the claimed margin.
    assert I('3.886695e-5')<LIP_PRICE-c_act(I('5.255'),B_NEAR)<I('3.886696e-5')<diff_c_min
    # On each branch diff_c' = [1.001 b^2/(4*.998^2)] S/(1+S^2)^2.
    # Check the coefficient and the positive lower limit, including the open ray.
    for start,coef,upper in ((S_min,B_NEAR,I('.017530245')),(SWITCH,B_FAR,I('.016928073'))):
        assert start>0 and I('1.001')*coef**2/(4*I('.998')**2)>0
        assert c_act(start,coef)<upper<LIP_PRICE-diff_c_min, 'slit branch endpoint'
    # At 5.4 the margin jumps down. Its right limit still exceeds the floor.
    assert c_act(SWITCH,B_NEAR)<c_act(SWITCH,B_FAR)<LIP_PRICE-diff_c_min
    assert I('.25')*tau/(4*diff_c_min)<I('.40')*lam<I(SQUARE_CAP)*lam
    assert G_CAP+SQUARE_CAP==Fraction('3.1')
    if not getattr(slit_loss, 'reported', False):
        print('exterior |G| bound, square cost / lambda',G_bound,I('.25')*lam/(4*diff_c_min))
        slit_loss.reported=True
    return I(G_CAP+SQUARE_CAP)

@lru_cache(2048)
def grid_values(i,grid):
    coeff=correction
    low,high=I(i)/grid,I(i+1)/grid
    center=(low+high)/2
    x0=(1-center**2)/(1+center**2)
    # Real and imaginary parts of successive powers of D at the midpoint
    y0=-2*center/(1+center**2)
    re,im=I(1),I(0)
    lift,reverse,dx,dy,dr=[I(0)]*5
    for j,c in enumerate(coeff[1:],1):
        re,im=x0*re-y0*im,y0*re+x0*im
        lift+=c*re
        reverse+=(-1)**j*c*re
        dx+=j*c*im
        dy-=j*c*re
        dr+=(-1)**j*j*c*im
    eps=I('.000324')
    step=I(1)/(2*grid)
    K=2/(1+center**2)
    wing=reverse+abs(dr)*K*step+54*step**2
    # from the radius to x, and vertical Taylor displacement
    h=eps if i==0 else eps**2/(low+sqrt(low**2-eps**2))
    chord=lift+K*abs(dx)*(step+h)+54*((step+h)**2+eps**2)
    dw=I(4)/((1+low**2)*grid)
    dc=4*(sqrt(high**2-eps**2)-(sqrt(low**2-eps**2) if i else I(0)))/(1+low**2)
    if i==grid-1:dc+=2*pi*eps  # Add 2 pi eps (covering the actual arc bound pi eps).
    high2=high**2
    u=low**2-eps**2
    y1,y2=1/high2-1,2+high2+1/high2
    return high2,high2**2,u,u**2,chord,lam*wing,dy*K,dw,dc,y1,y2

@lru_cache(128)
def central(A,j,P):
    v=sqrt(j/b)*I('.9996')
    gamma=I('.50112')+I('1.6')*(j-I('.99972'))
    width=2*sqrt(P)
    a=2+width
    C=width*P/tau
    t,l=tau,lam
    eps=I('.000324')
    q2=exp(j*t)
    U=(q2-1)/t
    V=v*l
    x=2*V
    assert alpha>I('.00000028') and j>0
    assert 0<C<I('.001') and I('.9')<U<I('1.125') and I('.5')<gamma<I('.71')
    assert 0<a<10 and (1+I('.031'))**2<2  # Pole and depth bounds on the lips.
    assert 3+1+alpha+2*C<5 and I('.414')+b*U/2+C<I('.6')
    assert 13*b**3/15<I('.008')
    def E(y):
        return (I('.32')*b**2*y**5+I('.008')*y**6+40*y**7/(1-y)**2+
                t*y**3*(I('.6')+(5+4*U/k)*y/(1-y)))/l**3
    err=E(x)
    ee=(I('.008')*x**6+40*x**7/(1-x)**2+t*(5+4*U/k)*x**4/(1-x))/l**3
    assert err<I('8e-6') and ee<I('8e-8') and 7+2*x/(1-x)<8
    f4=-l*b*b*v**4/2
    f2=4*f4+l*(b*U-alpha-C/a**3)*v**2
    F=2*f2-2*f4
    center=1-gamma*A+C/a**2-U/2-(2*f2-4*f4)/v
    B0=center+I(-1,1)*5*ee/v
    assert ee>0
    slit_cost=slit_loss(B0)
    beta=1-B0-gamma*A+C/a**2
    N=b*v**3/6
    M=(beta+U/2)*v-3*N
    D=-M-N-f2+f4
    assert M>3*N>0 and f2<0 and f4<0
    assert -f2-f4+err<I('.002') and D<0 and D+err<0 and v>2
    assert M+N-f2-f4+err+I('1.6')*l<I('1.76')
    assert M-N<I('.9') and M<I('1.34') and N<I('.45')
    r0=x/(4-x)
    opposite=D+I('1.6')*l+err*(1+r0)/2+M*V*(1+r0**2)/2+(-f2+N*r0-f4*r0**2)*r0**2
    Jr=2*B0-4*alpha-2*C/(a*width)
    assert Jr+4*l<2 and Jr-4*l>0
    atom=(Jr-j-l*opposite)*t/2
    slit=(B0+gamma-j-slit_cost*l-2*alpha)*t/2
    assert 3*sh(k/2)/(2-ch(k/2))<4 and k*ch(k/2)/(2*(k-sh(k/2)))<I('1.6')
    assert I('1.76')+I('.1')<3 and 2*Fraction('.002')==Fraction('.004')
    assert 3/v+sqrt((3/v)**2+4)<4
    assert I('3.0')*l*(2*x)/(2-2*x)**2<I('.000002') and 6*l*(2*x)/(1-2*x)**3<I('.000013')
    gap=I('1.96')-2*x  # x = Y = 2V, exterior Cauchy circle of radius 2Y
    assert gap>0 and 3*l*(2*x)/gap**2<6*l*(2*x)/gap**3<I('.00000056')
    # Rational correction on the lifted half plane. Re (H) on the real axis
    coeff=correction
    assert sum(abs(a) for a in coeff)<I('1.6')
    assert l*I('1.6')*(3**5+1)<I('.1')
    assert sum(i*abs(a) for i,a in enumerate(coeff))*2<14
    assert 4*sum(i*i*abs(a) for i,a in enumerate(coeff))<108
    assert I('1.76')+2*M-4*f2+8*N-16*f4+E(2*x)+I('1.6')*l<8
    assert V<I('.00058') and V>I('.00054') and 2*V<I('.00116')
    assert V*(1+1/eps)<I('1.81')
    cut=I('.15')
    assert eps*(1-cut**2)>V*(1+cut**2)**2/2
    r=I('.00396')
    assert V*(cut+1/cut)<r
    H=I('.2061')
    y=k*r/2
    assert ch(y)<2 and (ch(y)-sh(y)/y)*(1+r/2)/(2-ch(y))<r**2*H
    assert V*eps/2>H*V**2 and f2-2*f4*eps**2<0
    debits=[]
    weights=[]
    wings=[]
    # uniform partition in radius on the chord and in inverse radius on the wings
    # Complex Taylor bound from the first derivative and |C second derivative| <= 108.
    grid=2000
    vhalf=V/2
    squareV=H*V**2
    divider=(2*I('.99999')*l**3).inv()
    threeN=3*N
    for i in range(grid):
        h2,h4,u,u2,lift,reverse,dy,dw,dc,y1,y2=grid_values(i,grid)
        weights.append((dw,dc))
        wings.append(-f2*h2-f4*h4+reverse)
        # latter part of chord and circular ends
        # Cell i=1999, ht=0 covers the zero-height endpoint of the arc.
        heights=(eps,) if i<grid-1 else (I(0),eps)
        for ht in heights:
            debt=I(0)
            if 100*i>=15*grid:
                y=q2*(1+vhalf*ht*y1-squareV*y2)
                assert y>I('.99999')
                debt=box(max(0,(1-y).l),max(0,(1-y).h))**2*divider
            debits.append((M-threeN*u)*ht+f2*u+f4*u2+debt+l*(lift+ht*dy))
    debit=max(debits,key=lambda z:z.h)
    wing=max(wings,key=lambda z:z.h)
    ext=-D-wing-err-ee
    chord=-D-F-debit-N*eps**3+(f2+6*f4)*eps**2-err-ee+j*j*l/2
    raw=box(min(chord.l,ext.l),min(chord.h,ext.h))*l**3/2
    print('j, B0, chord, exterior',j,B0,chord,ext)
    print('raw, atom, slit',raw,atom,slit)
    Kt=P/width+t*(4*alpha-1-B0+gamma*A+I('-.000165','.000165'))
    # Normalize each ordinate by its own local rate
    debits[-2]=max(debits[-2:],key=lambda z:z.h)
    debits.pop()
    assert len(debits)==len(wings)==len(weights)==grid
    intervals=[]
    base_e=-D-err-ee
    base_c=-D-F-N*eps**3+(f2+6*f4)*eps**2-err-ee+j*j*l/2
    scale=l**3
    for (dw,dc),cw,cc in zip(weights,wings,debits):
        rw=(base_e-cw)*scale/2
        rc=(base_c-cc)*scale/2
        intervals.extend(((rw,dw),(rc,dc)))
    length=sum(w for _,w in intervals)*8/I('1.999')
    print('amplitude norm in V', length)
    assert length<I('25.17') and length>25
    # Retain a dyadic lower bound for each gain above the weakest cell
    groups={}
    base=min(r.l for r,w in intervals)
    assert raw.l==base and max(r.h for r,w in intervals)<I('1.32e-11').l
    for r,w in intervals:
        d=r.l-base
        g=0 if not d else 1 << (d.bit_length()-1)
        assert g<=d and w>0
        groups[g]=groups.get(g,I(0))+w
    groups=[(box(g,g),cost) for g,cost in sorted(groups.items())]
    return raw.a,atom,slit,Kt,groups,V
def axis():
    # Power series in y=iw, and u=2-y at the bottom.
    N=80
    def even(scale,sine):
        return [(-1)**(i//2)*scale**i/factorial(i+sine) if i%2==0 else I(0) for i in range(N+1)]
    def div(p,q):
        ans=[]
        for i in range(N+1):
            ans.append((p[i]-sum(q[j]*ans[i-j] for j in range(1,i+1)))/q[0])
        return ans
    one=[I(1)]+[I(0)]*N
    inv=div(one,even(k,1))
    top=div(even(k/2,1),even(k/2,0))
    bot=div(even(k/2,0),even(k/2,1))
    Z=[top[0]]+[top[i]-top[i-1]/2 for i in range(1,N+1)]
    Zb=[]
    for val in bot:
        Zb.append(val/k**2+(Zb[-1]/2 if Zb else 0))
    H=[I(0)]+[(inv[i]-inv[i-1]/2)/i for i in range(1,N+1)]
    # Hbottom=Htop-log z; derivative = -inv/2+1/(2-u)
    Hb=[I(0)]+[(I(1)/2**i-inv[i-1]/2)/i for i in range(1,N+1)]
    X=I('1.000024')
    # majorant past degree 80, each coefficient <= 100/1.5^i
    R=I('1.5')
    assert 100*comb(81,3)*(I('1.01')/R)**81/(1-I('1.01')/R*82/79)<I('1e-6')
    for h,z in [(H,Z),(Hb,Zb)]:
        for xx in [0,I(1),X]:
            f=[a-xx*c for a,c in zip(h,z)]
            lower=[];upper=[];errs=[]
            for i in range(100):
                if h is H and i<4:continue
                y=I(i,i+1)/100
                curv=horner([f[j]*comb(j,2) for j in range(2,N+1)],y)
                third=horner([abs(f[j])*comb(j,3) for j in range(3,N+1)],y+I('.001'))
                lower.append(curv)
                upper.append(curv)
                errs.append(third)
            print('axis',min(lower,key=lambda z:z.l),max(upper,key=lambda z:z.h),max(errs,key=lambda z:z.h))
            if h is H:
                r=I('.11')
                odd=sum(i*(i-1)*(i-2)*abs(f[i])*r**(i-3) for i in range(5,N+1,2))
                evenrest=sum(i*(i-1)*abs(f[i])*r**(i-4) for i in range(6,N+1,2))
                assert odd<I('.0101') and evenrest<I('.0028')
                assert horner([abs(f[j])*comb(j,3) for j in range(3,N+1)],I('.041'))<I('.08')
                assert horner([abs(f[j])*comb(j,4) for j in range(4,N+1)],I('.041'))<I('.08')
                if xx:
                    assert 6*f[3]+12*f[4]*I('.04')-I('.0102')-I('.0029')*I('.04')>I('.18')
                    assert -4*f[4]-I('.0029')>I('.08')
                else:
                    assert 2*f[2]-6*abs(f[3])*r-12*abs(f[4])*r**2-I('.01')>I('.1')
            assert all(a>I('.00386') and a<I('.201') for a in lower)
            assert all(a<I('.993') for a in errs)

def globals_check():
    # Cauchy for the two expansions
    R=I('1.5')
    assert ch(k*R/2)<6 and k*R<5
    assert sqrt(I(1)/2)>I('.7') and sqrt(2-sqrt(2))/2>I('.38') and sqrt(2+sqrt(2))/2>I('.9')
    assert I('1.17')<k*R/2<I('1.18')
    assert I('1.75')*6/(I('.38')*I('1.17'))<24 and 4*I('1.18')*6/(I('.9')*k**2)<14
    assert 100*81**4*Fraction(11,150)**81/Fraction('.11')**4*2<Fraction('1e-60')
    assert 16*I('.000012')**3/I('.04')**4<I('.000001')
    assert I('.8')-I('.412')*I('.000012')*1600>I('.3')
    assert exp(I('.001'))<I('1.01') and 1900*tau*16/I('.998')<I('.002')
    assert 2*exp(1)*sqrt(pi)/2*(sqrt(pi/I('.015'))+k/(2*I('.015')))<400
    assert 2*b+I('.00000028')*tau/I('1e-7')<I('.412')
    assert 2*b*I('.000012')<I(1)/20 and 2*tau+2*I('.000012')**2<ln2
    assert I('.1')*I('.08')/sqrt(I('1.000024'))>I('.001')
    assert I('.019')*(I('.001')-4*I('.000012'))*I('.001')**2>I('1.5e-11')
    X=I('1.000024')
    assert 1-8*X/pi**2>I('.18') and 4*b*I('.000012')<I('.00001')
    assert I('1.6')*4/36<I('.18')
    assert tau*I('.000013')/2<I('1e-12')
    assert I('.6')*2*I('.04')/((I('.01')+36)*(16+I('.01')))>I('.00001')
    assert I('.08')*I('.01')-I('.00001')>2*I('.04')/12**2
    # top derivative is positive from s=.1
    assert 2*sh(k/20)/(I('.1')*k*ch(k/20))*X<1
    assert 1/I(1664)>5700*tau and I('.09')-5700*tau>I('.088')
    assert (I('1.6')/1664-5700*tau)*I('.04')-I('.00000501')>I('.000018')
    assert I('.000018')*I('.001')**2>I('1.5e-11')
    assert (I('1.6')/1664-5700*tau-I('.00000501'))*I('.001')**2-I(7)*lam**3>I('1.5e-11')
    assert alpha>I('.00000056')/2 and I('.1')**2+I('.04')**2<I('.11')**2
    assert k>exp(X+2*tau-I('.55')) and 2>exp(I('.66')+2*sqrt(5)*k/sh(4*k))
    assert tau*(760+4*lam+5+25*alpha+2)<I('.001')
    # Local chart away from top
    assert I('.0038')-4*lam>I('.00278')
    assert I('.00386')-I('1e-6')-4*tau>I('.00385')
    assert I('.09')*I('.001')**2/I('6e-6')+I('.51')<I('.6')
    assert I('.00385')-I('.001')-7*lam>I('.001')
    assert I('.00278')-4*lam/2>I('.4')*I('.00278')
    # At the top
    assert I('.019')*I('.1')**4-I('.412')*I('.000012')*I('.01')>I('1e-6')
    for lo,hi in [(0,1),(1,3),(3,6)]:
        assert 16*I(16)/((4+hi)*17)-(I('.412')-I('.088')*lo)**2/(4*I('.019'))>I('.3')
    assert 16*I(1)/1000/17>I('.412')*I('.000012')+I('.0009')
    n=I(FLOOR)
    m=n/2
    # Compact frequency competitor, Chebyshev extrapolation
    lo,hi,j=nums('1.24 1.60 .0132')
    assert I(1024)/1023*(1+I(2048)/n)**2<I('.9999')*I('1.001')**2
    assert (log(20000)/n+log(I('1.002')*exp(1)/2))<I('.309')
    assert j*n+2<I('.01321')*n
    assert I('.309')*n+j*n*log((hi+lo)*exp(1)/(2*j*n))<-ln2
    L=(sqrt(hi)+sqrt(lo))/(sqrt(hi)-sqrt(lo))
    loss=log(4)/n+I('.01321')*log(L)
    drop=I(0)
    u=exp(I(570)/1000)
    e=exp(I('.001'))
    for i in range(570,1600):
        x=I(i)/1000
        y=I(i+1)/1000
        debit=max(u/x,u*e/y,key=lambda z:z.h)/(4*I('1.56'))
        assert debit<I('.499999')<(m-1)/n
        if i<1240:drop+=(I('.499999')-debit)/(1000*y)
        u*=e
    print('Newton drop vs loss',drop,loss)
    assert drop>I('.0365')>I('.0364')>loss
    assert I('.6')**2/(m-hi)<I('.000001')
    assert exp(I('.000001'))<I('1.00001')
    assert I('.5')/(1-4/sqrt(m))<I('.5001')
    assert sqrt(pi/I('.5001'))-exp(-I('.5001')*16)/(4*I('.5001'))>I('2.506')
    assert I('1.56')*I('1.00001')*sqrt(2)/I('2.506')<I('.881')
    # Shifted contours and rational amplitude
    assert m*tau*alpha>I('.059') and sqrt(pi/I('.059'))+I('.5')<8
    assert m*(alpha-I('.00000028'))*tau>I('.015')
    assert 4*lam+I('.00001')<I('.001')
    assert 4*125/sqrt(m*I('.12')**3)<I('.009')
    assert 4*27/sqrt(m*I('.12')**3)<I('.0017')
    assert 5/sqrt(m*I('.12'))<lam/2
    assert m*I('.00278')**3>16**2*16 and m*I('.00278')*(lam/2)**2>100
    assert I('.001')*m*(lam/2)**2>36>log(10**8*sqrt(m))
    assert m*I('1.5e-11')>log(10**8*sqrt(m))
    assert I('.1')*m>log(10**16*sqrt(m))
    # At small y only the regular quartic can lower the real exponent.
    # The phase bound also controls both components on the large-y chart.
    for u,limit in ((I(1),I('.19')),(I('1.8'),I(1))):
        amp=I('.275')*u/6
        a_small=amp+I('.001')*u**3/7
        phase=amp+u**3/7
        assert 0<a_small<phase<limit and 1<pi/2
        assert 1-phase**2/2>0
    vmin,vmax=nums('.00054 .00058')
    assert (4/(sqrt(4+(2/vmin)**2)+2))**2/2>I('5e-7')
    assert (4/(sqrt(4+(2/vmax)**2)+2))**2<I('1.35e-6')
    assert 6/sqrt(m*I('.00278'))<vmin*I(".14")
    assert 1-I('.999')*I('.07')**2>I('.995')
    assert (2+2/I('.995'))/sqrt(I('3.98'))<I('2.04')
    assert (2+2/I('.995'))/I('1.96')<I('2.1')
    assert 2*vmax/I('1.96')<I('.05')
    for h,ct in [(I('6e-6'),I('2.1')),(I('.00278'),I('2.04')/vmin)]:
        assert ct*6/sqrt(m*h)<I('.275')
    assert exp(I('.275'))<I('1.32')
    def tail(t):
        return exp(-I('.4')*t*t)/(I('.4')*t)
    assert (I(4)/3*exp(I('-.19'))*(1-I('.19')**2/2)-I('1.32')*tail(I('1.8'))-8000*tail(6)-I('.01'))>I('.1')
    assert 8*8000/I(10**8)+20*4000/(I('5e-7')*10**16)<I('.001')
    assert 5/sqrt(m*I('.12'))<I('.018')*vmin and I('.018')/(2+sqrt(4-I('.018')**2))<I('.008')
    assert 3*I('.008')**2/(1-I('.008')**2)<I('.0002')
    origin=((sqrt(pi)-exp(-9)/3)*exp(I('-.0019'))*(1-I('.0019')**2/2)-I('1.32')*tail(5)-8000*tail(6)-I('.001'))/sqrt(I('.126'))
    print('origin lower bound',origin)
    assert origin>I('4.97') and I('1.999')/I('.995')<3
    # Window and atom/slit constants
    assert 4*2*exp(1)*sqrt(pi)/2*(sqrt(pi/I('.015'))+k/(2*I('.015')))<1600
    assert 2*pi*I('1.35e-6')*3<I('.000026')
    assert 4*8*4000*(I(2)/sqrt(n)+I('.881'))<115000
    assert I('.000026')*sqrt(n/2)*(n+1)/I('4.97')<I('.000004')*n*sqrt(n)
    assert 115000*sqrt(n/2)*(n+1)/I('4.97')<17000*n*sqrt(n)
    assert I('.9999')+I('.000004')+I('.000017')<1
    assert (I('.09')-5700*tau)>I('.088')
    assert I('.019')*I('.1')**4-I('.412')*I('.000012')*I('.01')-I('.00000028')*tau*16>I('1e-6')
    print('mass, saddle, origin, tail and amplitude constants passed')
def saddle_tests(p,n):
    m=n/2
    left=I(0)
    right=p/10
    margins=[[],[],[],[]]
    while left.l<I('.04').h:
        y=box(left.l,right.h)
        d=4*p+y
        cp=16*(p/d)**3
        c=cp+I('.087')*y-I('.412')*p
        for group,val in zip(margins,[c,m*c*d**2,m*c**3/(I('.09')+cp/d)**2,
                                      m*c*I('.001')**2]):
            group.append(val)
        assert I('.02')*cp+I('1.02')*(I('.087')*y-I('.412')*p)>0
        left=right
        right=right*I('1.02')
    vals=[min(group,key=lambda x:x.l) for group in margins]
    print('curvature and saddle checks',*vals)
    assert all(x>y for x,y in zip(vals,[I('6e-6'),60,49,60]))
    assert vals[1]/2>log(10**8*sqrt(m))
    assert m*p*p>188
    assert m*p*p*I('.3')>log(10**8*sqrt(m))

SHAPE=tuple(I(t)/10**6 for t in [2495, 10940, 2123, 10682, 1481, 6517, 796, 3032, 236, 258, -100, -1046, -209, -1227, -159, -634, -48, 50, 42, 480, 70, 472, 45, 198, -1, -126, -35, -282, -40, -229, -21, -44, 4, 130, 19, 183, 16, 115, 4, -21, -10, -108, -13, -121, -10, -36, 1, 42, 7, 103, 9, 62, 3, 13, -1, -72, -6, -54, -2, -48, -1, 70, 7])
def shaped():
    hh,dheight=height(I(0,'.20001'))
    assert hh>I('.94') and I('-.25')<dheight<0 and I('.5')*I('.20001')/I('2.4')<1
    assert ell(I('2.586'))>I('.186')
    assert Fraction('.2')**2+2*Fraction('2.4')*Fraction('.2')==1
    s0,L,T=nums('5.32082269 5.25 5.34')
    s1=LIP_S1
    A=1/ch(k*s1)
    assert I('.000509')<A<I('.000510')
    u=exp(-k*L)
    g=I('.00577')
    assert 2/L<(1-I('.757'))*k and 1+L**2<2*ch(k*L)/k
    assert ((k*L+1)*u*u+k*u/2*(L*L/(1-L*u)+1))*exp(-I('.757')*k*I('.99999')*(s1-L))<g
    assert sh(k*L)/ch(k*L)>I('.9999997')
    # Cauchy bound for the analytic budget on the shifted lips
    l=I('4.85')
    v=exp(-k*l)
    assert Fraction('5.25')-Fraction('.4')==Fraction('4.85') and sqrt(l*l+1)/l<I('1.09')
    assert ((1+1/l**2)/(1-I('1.09')*l*v)+1/l**2/(1-v))/2+v*((l+2)/3+1/(9*k))/l**2/(1-v**2)<I('.58')
    assert 4*I('.58')*l**2*v**2/I('.4')**2+k*exp(-k*L)<I('.0005')
    e=I('.031')
    assert 4*L*(1-e)/(L*L+(1+e)**2)**2>k**2/sh(k*L) and k>3/L
    sec=2/L**2+k*k*ch(k*L)/sh(k*L)**2
    assert (1+L**2)*sec<I('2.2')
    assert sqrt(1+L**2)*(1/sh(k*L)+I('1.1')*e**2/(1+L**2))/2<I('.002')
    assert k*(1+L**2)/ch(k*L)<I('.03')
    assert 2*e/(1+L**2)<I('.0022') and 1/(1-I('.0022')**2)<I('1.00001')
    assert I('2.00002')-(1+L**2)*k*(1-(k*e)**2/6)/ch(k*SWITCH)<B_NEAR
    assert B_FAR>I('2.00002')
    assert exp(I('.0022'))<I('1.00221') and ch(I('.0022'))-1<I('1.001')*I('.0022')**2/2
    for S,c in [(L,B_NEAR),(SWITCH,B_FAR)]:
        assert c_act(S,c)<LIP_PRICE
    assert B_FAR*e/(1+L**2)<I('.0022')
    assert 2/I('.99779')**2+I('.2')*I('.25')*2/I('.99779')<I('2.2')
    assert I('1.35')*(2/(1+T**2+e**2)-k*I('1.001')/ch(k*L))*I('.9977')>I('.0901')
    assert I('1.38')*B_NEAR*I('1.00221')/(1+L**2)<I('.0961')
    assert crossing(L)>I('2.53') and crossing(T)<I('2.58')
    assert ell(I('2.53'))*I('1.00221')<I('.2')
    assert defect(crossing(s0))<0 and defect(crossing(T))+I('2.2')*I('.00221')<0
    # Rebate based on the actual S. Use the right end for the atanh
    # subtraction and left end in the denominator and Cauchy estimate.
    assert sqrt(1+L**2)*(1/sh(k*L)+I('1.1')*e**2/(1+L**2))/2<I('.0015')
    assert ch(I('.0022'))-1<I('1.000001')*I('.0022')**2/2
    assert 1+L**2>2*L/k and k*sh(k*L)/ch(k*L)>2/L
    margins=[]
    for i in range(1024):
        low=I(S_MIN)+(6-I(S_MIN))*i/1024
        high=I(S_MIN)+(6-I(S_MIN))*(i+1)/1024
        t=low-I('.4')
        ce=k*exp(-k*low)+4*I('.58')*t*t*exp(-2*k*t)/I('.4')**2
        br=I('2.00002')-k*(1+high**2)*(1-(k*e)**2/6)/ch(k*high)
        act=ce/2+I('1.000001')*br**2/(8*I('.9985')**2*(1+low**2))
        margins.append(I('.01743')-I('.00495')*(high-I(S_MIN)+TILDE_ERR)-act)
    assert I('.030')+SHIFT+1/k<6-I(S_MIN)
    margins.append(I('.01743')-I('.00495')*(6-I(S_MIN))-ce/2-I('1.000001')*B_FAR**2/(8*I('.9985')**2*37))
    print('exact S_min',S_MIN,'refined price minus actual cost',min(margins,key=lambda z:z.l))
    assert I('.01743')-I('.00495')*(6-I(S_MIN))>0
    assert I('.01743')+I('.00495')*TILDE_ERR<LIP_PRICE
    assert all(v>I('6.3e-5') for v in margins)
    assert all(v>I(DIFF_C_MIN) for v in margins), 'refined quadratic floor'
    # The true angle gain also lowers the signed deficit.
    d2=4*T*(1-e)/(T**2+(1+e)**2)**2-k**2/sh(k*L)
    assert 4*T**2>T**2+(1+e)**2 and d2*(1+I('2.53')**2)/2>I('.078')
    assert 1-2*I('1.003')*I('.25')*I('.2')/sqrt(1+I('2.53')**2)>I('.96')
    assert I('.96')*I('.078')>I('.074')
    assert (I('.5041')+I('.0961')+I('.074')*(2*e+TILDE_ERR))*TILDE_ERR<I('1e-8')
    rat=[]
    r=I('.99779','1.00221')
    for i in range(512):
        s=L+(T-L)*I(i,i+1)/512
        d=crossing(s)
        f=ell(d)
        h,dh=height(f)
        dd=(1+d*d)*(2/(1+s*s)-k/ch(k*s))
        assert I('.5036')<dd*(1+(2-1/(8*h**2))*dh*f/sqrt(1+d*d))<I('.50398')
        vrlo=2/(1+s**2+e**2)-I('1.001')*k/ch(k*s)
        vrhi=I('2.00002')/(1+s**2)-k*(1-(k*e)**2/6)/ch(k*s)
        for j in range(4):
            r=I('.99779')+I('.00442')*I(j,j+1)/4
            h,dh=height(r*f)
            zt=2*h/r**2-(1+1/(4*h))/2-f*dh*(2/r-r/(8*h**2))
            assert I('1.35')<zt<I('1.38')
            assert zt*r*vrlo>I('.09045') and zt*r*vrhi<I('.09505')
            zz=defect(d)-I('1.35','1.38')*(r-1)
            if zz.h>0 and zz.l<I('.014').h:
                zz=box(max(0,zz.l),min(zz.h,I('.014').h))
                rat.append(profile(d,zz,r)+I('.04')*zz)
    print('two-lip divided price',max(rat,key=lambda z:z.h))
    assert all(z<I('.11991') for z in rat)
    # Analytic shape and the finite Fourier data for its real traces
    assert sum(map(abs,SHAPE))<I('.046')
    assert sum(i*abs(x) for i,x in enumerate(SHAPE,1))<I('.315')
    assert sum(i*i*abs(x) for i,x in enumerate(SHAPE,1))<I('5.5')
    assert I('.046')*A**2/(1+sqrt(1-A**2))<TILDE_ERR
    assert I('.315')*k<I('.50')
    assert sqrt(pi/I('.059'))+I('.315')*pi/2+I('.046')*A**2<8
    assert I('.5')**2/(2*k)+I('.5')**4/(4*k)>s0-s1+SHIFT+I('.004')/I('.50398')
    assert I('.0031')*sqrt(e*e+I('.002')**2)+I('.0931')*e+I('.0000074')<I('.004')
    assert I('.00038')*(T-s0)+I('1e-8')<I('.0000074')
    # Polynomial boundary majorant and midpoint error
    co=Fraction(1)
    pol=[I(1)]
    for i in range(1,81):
        co*= (i-1-Fraction('.757'))/i
        pol.append(I(co))
    print('P derivative sums',sum(i*abs(x) for i,x in enumerate(pol)),sum(i*i*abs(x) for i,x in enumerate(pol)))
    assert sum(i*abs(x) for i,x in enumerate(pol))<4
    assert sum(i*i*abs(x) for i,x in enumerate(pol))<60
    # Bounds on the smooth bracket, its derivatives and the b2 integrand.
    bracket=Fraction('.9999998')
    reserve=Fraction('.9999999')-bracket
    assert reserve==Fraction('1e-7')
    assert I(bracket)-k*I('.030')-g*I('1.088')>I('.946')
    assert 1+k*SHIFT+I('.48')*(k*I('.030'))**2<I('1.022')
    assert I('1.004')+I('1.757')*k*I('.030')<I('1.088')
    assert I('1.05')*I('.50')+g*(4*I('1.088')+I('1.757')*I('.50'))<I('.6')
    assert I('1.05')*I('8.65')+I('.50')**2+g*(64*I('1.088')+I('1.757')*(8*I('.50')+I('8.65')))<11
    assert I('1.022')+I('.6')+4*k/A*(LIP_PRICE*e*I('.315')+I('.11991')*I('.014')*I('.39'))+I('.05')<13
    assert I('.245')+I('.61')*I('.051')*4/pi*I('.05')<I('.26')
    assert I('.946')-I('.55')>1-I('.61') and I('.946')-I('.19')>1-I('.245')
    assert I('.245')+I('.61')*I('.051')*4/pi*I('.05')<I('.27')*I('.99999')
    assert 1/sqrt(1-A*A)<I('1.00001') and 13*I('1.00001')+I('.000002')+2*I('1.022')/I('.99999')<16
    b=I('.030')
    assert k*I('.315')<I('.50') and I('5.5')*k<I('8.65')
    log_error=k*b*I('3e-7')+k*TILDE_ERR*2
    assert log_error*exp(k*b+log_error)<I('1e-7')
    assert exp(-k*b)>I('.94') and k*b*exp(k*b)/6<I('.02')
    assert (I('1.757')*k*b)**2*exp(I('1.757')*k*b)/2+I('1e-6')<I('.004')
    # This separately funds the replacement of v^2 by tilde_v^2 at full price.
    assert 2*k*LIP_PRICE*(2*e+TILDE_ERR)*TILDE_ERR/A<I(reserve)
    assert I('.315')**2*I('.05')*2*k*LIP_PRICE/A<I('.55')
    # Derivative bounds on the clipped packet price
    assert I('.5041')*(I('.315')+1/(k*sqrt(3)))+I('.102')*I('.315')<I('.39')
    assert I('.5041')*(I('5.5')+4/(3*k))+I('.102')*I('5.5')+I('1.76')*I('.315')**2<I('4.1')
    assert I('.00495')*(I('.315')+1/k)<I('.005')
    assert I('.00495')*(I('5.5')+1/k)<I('.031')
    assert 2*k/A*(I('.031')*e**2+2*I('.005')*(2*e*I('.315')+e**2))<2
    assert 2*k/A*I('.005')*e**2<I('.05')
    assert 2*k/A*(I('.11991')*(2*I('.39')**2+2*I('.014')*I('4.1')+4*I('.014')*I('.39')+I('.014')**2)+LIP_PRICE*(2*I('.315')**2+2*e*I('5.5')+4*e*I('.315')+e*e))<500
    # Cosine and sine of the half step from repeated positive half angles
    c=I(0)
    for _ in range(13):
        c=sqrt((1+c)/2)
    sn=sqrt(1-c*c)
    cc,ss=c*c-sn*sn,2*sn*c
    step=pi/(2*4096)
    rad=step/2
    # Any degree, additionally require z_b<=.014 in the restricted model.
    # First treat a reference lip start and then vary the starting coordinate.
    # The dual coefficients define a trial trigonometric polynomial only.
    dual=[I(Fraction(int(z),10**6)) for z in
          """-4602 1994108 -11746 2203327 -13747 1440227 -10079 690955 -2906 124186 4182 -177667 8094 -233961 7739 -137314 4329 -2054 415 85738 -1691 94925 -1153 45698 1150 -16437 3403 -51826 4090 -46627 2885 -14002""".split()]
    assert len(dual)==32 and sum(j*abs(gj) for j,gj in enumerate(dual,1))<46
    scale=2*k/A
    az,bz,pz=nums('.50398 .09275 .11935')
    assert Fraction('.11991')-Fraction('.04')*Fraction('.014')==Fraction('.11935')
    assert I('.0023')>I('.074')*e and I('.48')*k**2<I('.0002')*scale
    assert I('1.004')-I('1.757')*k*I('.030')>0
    assert I('.00495')/k<I('.00316')
    assert Fraction('.01743')-Fraction('.00495')*Fraction('.043')==Fraction('.01721715')
    assert I('1.757')*k*I('.00577')*3+2*k<4
    assert az/(k*sqrt(3))<I('.19')
    err=rad**2*sum(j*j*abs(t) for j,t in enumerate(dual,1))/2
    dual_sum=dual_ratio=dual_shift=I(0)
    acc=moment=I(0)
    for i in range(4096):
        re,im=c,sn
        a=b1=d=f1=I(0)
        ha=va=hb=vb=I(0)
        dha=dva=dhb=dvb=I(0)
        for j,t in enumerate(SHAPE,1):
            if j<=len(dual):
                y0=dual[j-1]
                if j%2:
                    ha+=y0*im; va+=y0*re
                    dha+=j*y0*re; dva-=j*y0*im
                else:
                    hb+=y0*re; vb-=y0*im
                    dhb-=j*y0*im; dvb-=j*y0*re
            if j%2:a+=t*im; b1+=t*re
            else:d+=t*re; f1-=t*im
            re,im=c*re-sn*im,sn*re+im*c
        P=horner(pol,1-c)
        U=s0-s1-sum(sn**(2*j)/(2*j*k) for j in range(1,9))
        for sign in [-1,1]:
            h=d+sign*a
            v=b1+sign*f1
            assert abs(h)+rad*I('.315')<I('.030') and h-rad*I('.315')-TILDE_ERR>-SHIFT
            assert abs(v)+rad*I('.315')<e-TILDE_ERR
            z=-I('.074')*v**2+I('.50398')*(U-h)-I('.09275')*v+I('.0023')*sqrt(v*v+I('.002')**2)+I('.0000074')
            z=box(max(0,z.l),max(0,z.h))
            assert z+I('.39')*rad<I('.014')
            # Nonnegative constant for the tangent bound on this entire cell.
            tz=box(z.h,z.h) if sn<I('.49') else I(0)
            cb=c+I(-1,1)*rad
            dp=hb+sign*ha+I('.712508')
            dv=va+sign*vb
            zc=az*U+I('-.19','.19')*rad+I('.0000074')
            if tz.h:
                assert sn+rad<I('.5')
            dual0=scale*pz*cb*(tz**2-2*tz*zc)
            dualh=abs(-k*c*c*(1-g*I('1.757')*c)-dp+2*scale*pz*az*cb*tz)+err+(4+abs(dha+sign*dhb))*rad
            dualv=abs(dv+2*scale*pz*bz*cb*tz)+err+abs(dvb+sign*dva)*rad
            cv=e*dualv
            cv_ratio=I(0)
            if cb>0:
                q0=I('.01721715')-I('.00316')*(1-cb)-I('.0002')*cb
                alt=dualv**2/(4*scale*cb*q0)
                if alt.h<cv.h:cv=cv_ratio=alt
            dual_sum+=dual0+I('.030')*dualh+cv
            dual_ratio+=scale*pz*cb*tz**2+cv_ratio
            dual_shift+=2*scale*pz*cb*az*tz
            Q=I('.01743')-I('.00495')*(h+SHIFT+(1-c)/k)
            price=2*k/A*(Q*v*v+(I('.11991')-I('.04')*z)*z*z)
            if not c+rad<I('.05'):
                assert 2*k/A*(LIP_PRICE*(abs(v)+I('.315')*rad)**2+I('.11991')*(z+I('.39')*rad)**2)<I('.19')*(c-rad)
            val=c*(I(bracket)-k*h+I('.48')*(k*h)**2-g*P*(I('1.004')-I('1.757')*k*h))-price
            acc+=val*c
            moment-=sign*val*c*sn/sqrt(1-A*A*c*c)
        c,sn=c*cc-sn*ss,c*ss+sn*cc
    # Lower bound on P(c) costs a refinement of the linear term in h if used
    # without the established sign of 1.004-1.757kh. Pay for that at worst h.
    minmul=I('1.004')-I('1.757')*k*I('.030')
    savings=I('.0000002')+g*((I('.004'))*8/(3*pi)+minmul*I('.243')*(8/(3*pi)-I(3)/4))
    upper=1-g*8/(3*pi)+dual_sum/4096-savings
    print('Price (4), any finite degree, a1 ceiling at 5.26814',upper,flush=True)
    assert savings>0 and upper<I('.93305') and len(SHAPE)>=len(dual)
    print('dual ratio and shift coefficients',dual_ratio/4096,dual_shift/4096)
    assert I('.05802')<dual_ratio/4096<I('.05806')
    assert I('2.976')<dual_shift/4096<I('2.979')
    assert I('.48')*k**2<I('.0002')*(2*k)*ch(I('5.25')*k)
    candidates=[]
    for i in range(9000):
        coord=I('5.25')+I('.00001')*I(i,i+1)
        aa=1/ch(k*coord)
        assert 1-I('.046')*k*(aa/2+aa**2/4)>I('.99998')
        a1=upper+dual_ratio/4096*(aa/A-1)+dual_shift/4096*(coord-s1)
        candidates.append((aa**2*a1/4+I('.02')*aa**3/8)/(1-I('.046')*k*(aa/2+aa**2/4)))
    cap_tau=max(candidates,key=lambda r:r.h)
    print('Price (4), any finite degree, 0 < tau <= nu_c, tau ceiling on [5.25,5.34]',cap_tau)
    assert 0<cap_tau<I('6.057e-8')
    assert Fraction('1.762')==2*Fraction('.881')
    assert I('1.125')**2*cap_tau*exp(I('1.125')*cap_tau)/4<I('.0000001')
    lmax=sqrt(cap_tau)
    # The last wing cell keeps twice the negative second mode.
    bbase=k**2/12
    assert 4*bbase*(8*bbase-I('1.125'))>I('.42')
    assert Fraction('1.6')-2*Fraction('.42')==Fraction('.76')
    assert 1/ch(k*I('5.25'))<I('.00054')
    A_min=1/ch(k*I('5.34'))/(1+I('.046')*k*(I('.00054')/2+I('.00054')**2/4))
    for mult,limit in [('0','1.09631e-11'),('.5','1.09594e-11')]:
        dmax=1+I('.881')*lmax+I('.0000001')-I(mult)*A_min
        cap_rate=lmax**3*(2*sqrt(dmax**3)/sqrt(bbase)/3+I('.76')*lmax)/2
        print('Price (4), 0 < tau <= nu_c, v > 2, gamma >=',mult,'infinite-band rate ceiling',cap_rate)
        assert cap_rate<I(limit)<I('1.10e-11')
    R=A*A/pi*(step*acc/2+I(-1,1)*550*step**2*pi/48)
    mu=A*k/2*SHAPE[0]
    omega=A*A*k/4*SHAPE[1]
    b2=4/pi*step*moment+I(-1,1)*32*rad
    print("second sine coefficient",b2)
    assert abs(b2)<I(".02")
    hc=b2*A**3/8
    nu=(R-hc)/(1+mu-omega)
    print('two-lip budget, derivative shifts, slope',R,mu,omega,nu)
    assert nu>I('6.03868341e-8')
    assert 0<omega<mu<I('.000001')
    assert I('.71')*A*2*mu/((1-omega)**2-mu**2)<I('.000001')
    assert I('.99984')<(R+hc)/((1-mu-omega)*nu)<I('1.00016')
    assert I('.9')<4*R/A**2<1
    assert nu>tau>0
    assert A*ch(k*I('5.006'))<I('.67')
    t=I('.67')/(1+sqrt(1-I('.67')**2))
    assert sum(abs(val)*t**j for j,val in enumerate(SHAPE,1))<I('.006')
    for wd,M in [(5,1900),(4,760),(1,3),(1,4)]:
        y=ch(k*(wd+I('.006')))
        z=sh(k*I('1.006')) if M==3 else y
        r=A*z/(1+sqrt(1-(A*z)**2))
        rc=A*y/(1+sqrt(1-(A*z)**2))
        v=A*r/(2*k*nu)*(1+I('.27')*(r*r+rc)/(1-r*r))+I('.71')*A*z/(k*sqrt(1-(A*z)**2))
        print('U bound',wd,M,v)
        assert v<M
    u=A*k/2
    r3=k**2/6+u**2
    assert I('.0025')*u*r3+I('.046')*(u**2/k*(2*r3+k**2/3+u*u)+u**3)<I('.000002')
    assert A*u/(2*k*nu)*(4*R/A**2*r3+I('.27')*(u**2+u/k*(2*r3+k**2/3+u**2)))+I('.71')*A*k**2/6+2*I('.000002')<I('.414')
    return A/(1+mu-omega),nu

AIR_COEFF="""
1000000 0 0 0
1047869 -68092 29864 -24760
1088246 -135073 58662 -46720
1121303 -200447 86219 -65962
1147268 -263756 112381 -82589
1166413 -324583 137017 -96717
1179054 -382554 160019 -108482
1185540 -437338 181298 -118027
1186245 -488655 200790 -125505
1181566 -536267 218449 -131072
1171755 -579889 234188 -134730
1157157 -619332 247972 -136564
1138390 -654613 259883 -136925
1115885 -685683 269952 -135979
1090072 -712533 278220 -133887
1061371 -735192 284746 -130803
1030192 -753723 289596 -126878
996927 -768223 292847 -122250
961918 -778795 294571 -117016
925090 -785325 294694 -110865
887269 -788286 293501 -104402
853896 -787652 290861 -98953
826235 -783908 285579 -95846
797661 -777228 279443 -92432
767912 -767845 272731 -88546
738497 -755975 265084 -84881
708981 -741863 256803 -81204
679391 -725744 248050 -77480
649801 -707855 238925 -73726
619879 -688446 229639 -69783
586916 -668190 221098 -64639
557343 -646677 211697 -60999
528568 -624194 202145 -57556
500730 -600933 192497 -54351
473512 -577129 182894 -51210
446728 -552997 173439 -48026
420562 -528679 164152 -44868
395636 -504246 154977 -41996
371642 -479880 146005 -39267
348519 -455720 137280 -36643
325211 -431939 128839 -33502
304326 -408295 120454 -31064
282595 -385633 112661 -28094
262685 -363422 105130 -25693
244498 -341621 97862 -23763
227227 -320524 90936 -21944
210851 -300179 84356 -20229
195218 -280666 78130 -18557
180395 -261983 72250 -16960
166457 -244120 66702 -15479
153372 -227085 61480 -14105
141116 -210885 56576 -12835
129706 -195499 51981 -11681
119168 -180903 47684 -10660
109330 -167128 43676 -9713
100164 -154159 39946 -8837
91583 -141993 36482 -8009
83420 -130655 33271 -7173
75764 -120093 30302 -6381
68930 -110145 27573 -5754
62630 -100872 25054 -5181
56832 -92244 22734 -4660
51505 -84232 20601 -4186
46617 -76806 18642 -3756
42140 -69937 16847 -3365
38045 -63593 15205 -3012
34305 -57744 13705 -2692
30895 -52363 12337 -2404
27790 -47418 11092 -2143
24993 -42871 9963 -1919
22450 -38710 8937 -1716
20142 -34906 8008 -1533
18049 -31436 7166 -1368
16154 -28275 6405 -1219
14398 -25419 5712 -1069
12804 -22830 5084 -931
11426 -20454 4527 -827
10182 -18303 4025 -733
9064 -16358 3575 -649
8059 -14603 3172 -574
7163 -13017 2812 -509
6333 -11604 2486 -442
5588 -10334 2195 -382
4936 -9187 1937 -334
4359 -8156 1709 -293
3845 -7232 1506 -256
3388 -6406 1326 -224
2983 -5668 1166 -196
2623 -5009 1024 -171
2304 -4421 899 -149
2022 -3899 788 -130
1772 -3434 690 -113
1552 -3021 604 -98
1357 -2655 527 -85
1186 -2331 460 -74
1036 -2045 402 -64
903 -1791 350 -56
787 -1568 304 -48
685 -1371 265 -42
596 -1197 230 -36
517 -1044 200 -31
449 -910 173 -27
389 -792 150 -23
336 -690 129 -19
291 -600 112 -17
251 -521 96 -14
215 -450 83 -11
185 -390 72 -10
160 -337 62 -8
137 -292 53 -7
118 -252 46 -6
102 -217 39 -5
88 -187 34 -5
75 -162 29 -4
65 -139 25 -3
55 -120 21 -3
47 -103 18 -2
41 -88 15 -2
35 -76 13 -2
30 -65 11 -1
25 -55 10 -1
21 -47 8 -1
18 -40 7 -1
16 -34 6 -1
13 -29 5 -1
11 -25 4 -1
10 -21 4 0
8 -18 3 0
7 -15 3 0
6 -13 2 0
5 -11 2 0
4 -9 2 0
3 -8 1 0
3 -7 1 0
2 -6 1 0
2 -5 1 0
2 -4 1 0
1 -3 1 0
1 -3 0 0
1 -2 0 0
1 -2 0 0
1 -2 0 0
1 -1 0 0
0 -1 0 0
0 -1 0 0
""".split()
GAIN=Fraction('2.7')
BK=Fraction('.274155677808')
AIR_LINE=GAIN+Fraction('.20')

def airy_check():
    C=I(AIR_LINE)
    assert AIR_LINE==Fraction(29,10)
    eps=I('.0011')
    l=I(13500)
    R,Y=I(68),I(98)
    b=I(BK)
    g=3*b
    assert abs(pi**2/12-g)<I('1e-11') and I('.82')<g<I('.823')
    assert 2*13500**3<=FLOOR
    assert R/l<I('.006')
    assert 2*6/(120*(1-I('.006'))**4)<I('.11')
    assert 4/l+I('1e-11')*(R**2+Y**2)<I('.001')
    m=FLOOR//2
    assert 1/(1-(pi*I('.015'))**2/4)<I('1.001')
    assert I('1.001')*pi/4<1 and I('1.001')*2/pi<1
    assert log(2/pi)+I(GAIN)/l**2<0 and I(3)/2*2+log(2)<4
    assert 1+(1+I(2)/m)*(2+log(2))<6
    assert sum(I((-1)**(i-1))/i**2 for i in range(1,122))/3+((1/(1-I('.015'))**2+1/(1+I('.015'))**2)/2-1)/3<I('.2744')
    assert sum(I((-1)**(i-1))/i**2 for i in range(1,161))-I('.08')**2/2>I('.819')
    eta4=sum(I((-1)**(i-1))/i**4 for i in range(1,21))
    # Leave slack on the mixed term and charge the sixth-order loss to y^4.
    assert eta4*(1-(R/l)**2/I('.5')/eta4)>I('.92')
    assert I('.48')-I(5)/3*(R/l)**2>sum(I((-1)**(i-1))/i**4 for i in range(1,20))/2
    # finite rectangle on all L>=13500
    def logA(x,y):
        fourth=I('.11')*x**4+I('.48')*y**4-I('.92')*x**2*y**2
        return -I('.199')*x+x*box(0,max(fourth.h,0))/l**2+eps*(x**2-y**2)
    S=I(0)
    for i in range(1024):
        cell=I(i,i+1)/1024
        S+=2*R*exp(logA(R*cell,Y))+2*Y*exp(logA(R,Y*cell))
    S=(S/1024+exp(-eps*Y**2)/(eps*Y))/(2*pi)
    print('Airy side cost',S)
    assert S<I('.005')
    assert C+eps**2/g+b<I('3.2') and g-eps>I('.819')
    assert I(GAIN)+4/l+I('.2744')<I('3.2')
    assert sqrt(pi/eps)/(2*pi)<9 and Y-10>R-1
    assert I('.08')*l>10
    assert exp(I('3.2'))/(2*sqrt(pi*I('.819')))<8
    assert 10*exp(I('3.2')-I('.819')*100)/(2*I('.819')*10*pi)<I('1e-28')
    assert log(l)+14-I('.819')*I('.0064')*l**2<-1000
    assert log(l)+10-4*l**2<-1000
    assert exp(-1000)<I('1e-30')
    assert I('.005')*8/67+I('1e-27')<I('.0006')
    assert 8*exp(-9)<I('.001')
    # Independent Airy initial values by integrating on rays t(1 +/- i sqrt(3)).
    T=Fraction(31,10)
    D=8*BK*T**3
    assert 65<D<66 and I(T**2*D**301/factorial(301))<I('1e-42')
    assert 24*b*I(T)**2>60
    assert 2*exp(-I(D))*(I(T)/60+I(1)/3600)<I('1e-29')
    def moment(j):
        term=Fraction(1)
        tot=Fraction(0)
        for i in range(301):
            tot+=term/(3*i+1+j)
            term*=-D/(i+1)
        return I(tot*T**(j+1))+I('-1e-29','1e-29')
    a0=sqrt(3)/pi*moment(0)
    a1=-2*sqrt(3)/pi*moment(1)
    print('Airy initial data',a0,a1)
    def series_at(x):
        # A''(x) = x A(x)/g in the shifted coordinate x.
        t=x**3/g
        p,q=a0,a1
        dp,dq=I(0),a1
        v,z=p,dq
        value=p+x*q
        for i in range(3,361,3):
            factor=t/((i-1)*i)
            p=p*factor
            q=q*t/(i*(i+1))
            dp=dp*factor+v*x**2/g*3/((i-1)*i)
            v=p
            dq=(i+1)*q
            z+=dp+dq
            value+=p+x*q
        assert abs(t)<2500 and abs(p)+abs(x*q)+abs(dp)+abs(dq)<I('1e-34')
        err=I('-1e-34','1e-34')
        return value+err,z+err
    # ODE propagation to the negative tail. Validate each local series by a geometric bound.
    J=64
    grid={i:series_at(I(i)/J-C) for i in range(-8*J,9*J+1)}
    # 30 terms in one step, local tail bounded by an analytic majorant
    def prev(i):
        x=I(i)/J-C
        y,z=grid[i]
        # step=-1/J
        coef=[y.a,-z.a/J]
        for t in range(2,30):
            coef.append((x*coef[t-2]-(coef[t-3]/J if t>=3 else 0))/(g*J**2*t*(t-1)))
        assert (abs(x)+I(1)/J)/(g*J**2)<I('.01')
        assert all(abs(s)<I('1e-47') for s in coef[-3:])
        return sum(coef)+I('-1e-46','1e-46'),-J*sum(j*v for j,v in enumerate(coef))+I('-1e-42','1e-42')
    for i in range(-8*J,-23*J,-1):
        if i==-8*J:
            assert all(v.h-v.l<I('1e-14').l for v in grid[i])
        y,z=prev(i)
        assert max(y.h-y.l,z.h-z.l)<I('1e-35').l
        grid[i-1]=y.a,z.a
    for i in range(-23*J,-8*J):
        y,z=grid[i]
        grid[i]=y+I('-1e-12','1e-12'),z+I('-1e-12','1e-12')
    a,z=grid[-21*J]
    assert a*a+g*z*z/(21+C)<I('.27')**2
    for p,q in grid.values():
        assert abs(p)<I('.58') and abs(q)<I('1.8')
    assert (23+C)/g<32
    assert (I('.58')+I('1.8')/(2*J))/(1-I(32)/(8*J**2))<I('.60')
    assert exp(b)/(2*sqrt(pi*g))<I('.42') and eps/g<I('.00135')
    assert I('.42')*exp(C-4)<I('.14')
    assert 4*I('.60')+I('.14')<I('2.55')
    assert (4*C*I('.60')+I('.14')*(5-C))/g<9
    assert I('.60')*9<6 and I('2.55')*20<52
    assert I('.42')*exp(C+I('1.5')-9+I('.00135')*9)<I('.0045')
    assert I('.42')*exp(C-9+I('.00135')*9)<I('.001')
    a0,z0=grid[0]
    def kernel(i,j):
        y,z=grid[i]
        p,q=grid[j]
        if i==j:return g*z*z-(I(i)/J-C)*y*y
        return (y*q-z*p)*(g*J)/(i-j)
    js=range(-21*J,9*J+1)
    datum=[kernel(0,j) for j in js]
    pos=[0]*len(js)
    neg=[0]*len(js)
    th=ch=ext=far=I(0)
    assert len(AIR_COEFF)==4*(9*16+1)
    for i in range(0,9*J+1,2):
        idx=i//4*4
        theta,*chi=[I(int(q))/10**6 if i%4==0 else I(int(q)+int(AIR_COEFF[j+4]))/(2*10**6)
             for j,q in enumerate(AIR_COEFF[idx:idx+4],idx)]
        assert theta.l>=0
        y,z=grid[i]
        u=I(i)/J
        times=1 if i in (0,9*J) else 2
        w=I(times)/64
        cost=sum(map(abs,chi))
        th+=w*theta
        ch+=w*cost
        ext+=w*I('.27')*(cost+sqrt((g*(abs(z-theta*z0)+u*abs(z)/21)/21)**2+
                           g*(21+C)*(abs(y-theta*a0)+u*abs(y)/21)**2/21**2))
        far+=w*(I('.001')*I('.60')*(1+theta)+I('.0045')*cost)
        for col,j in enumerate(js):
            t=kernel(i,j)-theta*datum[col]+chi[0]*grid[j][0]+chi[1]*grid[j-48][0]+chi[2]*grid[j-96][0]
            neg[col]+=times*max(0,-t.l)
            if j>=0:pos[col]+=times*max(0,t.h)
    pos=box(max(pos),max(pos))/64
    neg=box(max(neg),max(neg))/64
    err=I(9)*6/(8*32**2)+(52*(9+th)+20*ch)/(8*J**2)
    assert exp(I('.00135')*9)<I('1.013')
    assert exp((C+I('1.5'))*eps/g+b*(eps/g)**3)*I('.005')<I('.0051')
    mass=I('1.013')*(max([pos,far],key=lambda x:x.h)+max([neg,far,ext],key=lambda x:x.h)+2*err)/2+I('.0006')*(1+th)+I('.0051')*ch+I('.001')
    print('Airy averaged positive/negative parts, exterior, far, interpolation, coefficients, mass',pos,neg,ext,far,err,th,ch,mass)
    assert mass<I('.486') and th<I('2.357') and ch<I('2.684')
    assert pos<I('.00018') and neg<I('.84587') and ext<I('.85472') and far<I('.01890') and err<I('.02626')

def trial(A,j,eta,ratio,prev,nn):
    P=tau*ratio
    p=sqrt(P)/2
    raw,atom,slit,Kt,groups,V=central(A,j,P)
    assert Kt>I('.65')*p and Kt<p<I('.000012') and p>I('1e-7')
    assert P/tau<1
    print('p Ktau',p,Kt)
    assert I('.65')*2/(1+2*p)>I('1.29')
    assert 16*I(1)/6**3-I('.412')*p>I('.07')
    assert I('.32')*I('1.29')-I('.4')**2/2-I('.4')**2/(8*I('.14'))>I('.18')
    assert I('1.29')>I('.4')
    assert raw>eta and slit>eta
    def envelope(n):
        return sum(w*exp(-d*n) for d,w in groups)*8/I('1.999')
    fac=V*I('.881')/(sqrt(2)*I('4.97')*I('.9999'))
    def works(n):
        return (raw-eta)*n>log(fac*n*envelope(n)) and (slit-eta)*n>log(10**9*n**2)
    n=I(nn)
    assert works(n) and n>=FLOOR

    assert (slit-eta)*(n-1)>log(10**9*(n-1)**2)
    assert (raw-eta)*n>1 and (slit-eta)*n>2
    print('local length factor, group count',envelope(n),len(groups))
    print('target, cutoff, log slacks',eta,nn,(raw-eta)*n-log(fac*n*envelope(n)),(slit-eta)*n-log(10**9*n**2))
    m=n/2
    def atomcheck(end):
        margin=atom_margin(end,eta,atom,GAIN)
        print('atom endpoint and cubic test margin',end,margin)
        assert margin>0
    atomcheck(nn)
    if prev is None:
        atom_infinite(atom,eta)
    else:
        assert prev>nn
        atomcheck(prev)
    bonus=Kt>I('.95')*p
    factor=I('.36') if bonus else I('.18')
    assert I('.95')*2/(1+2*p)>I('1.89')
    assert I('.32')*I('1.89')-I('.4')**2/2-I('.4')**2/(8*I('.14'))>I('.36')
    print('window, mp2',m*factor*p**2-log(1600*sqrt(m)/(I('.001')*p)),m*p*p)
    assert m*factor*p**2>log(1600*sqrt(m)/(I('.001')*p))
    saddle_tests(p,n)
    print("PROVED",nn,eta,"upper endpoint",prev or "infinity")
    return raw,atom,slit

ROWS="""\
1.09024e-11 99974119367 4510 1234500690934142505
1.09024e-11 99977201390 4510 54192001372810163
1.09024e-11 99998618063 9857 7178780768168014
1.09024e-11 100067716519 38546 1849741880031909
1.09024e-11 100204810747 97371 732540245051688
1.09024e-11 100401501925 184036 387390695726566
1.09024e-11 100627297473 285506 249581772515795
1.09024e-11 100849434668 386758 184156635472794
1.09024e-11 101045820607 477182 149202031349376
1.09024e-11 101207056816 551950 128952613011177
1.09024e-11 101332805010 610560 116547866105175
1.090126e-11 101427300005 658034 108126002747674
1.090126e-11 101501724520 692942 102665858836076
1.090126e-11 101555355458 718145 99054085741227
1.088106e-11 101602024814 566551 89128476133600
1.088106e-11 101720771488 606395 83252697569731
1.088106e-11 101802029091 633728 79649796401632
1.08e-11 101848611947 817704 61822866094562
1.08e-11 102194990723 935936 53976159641761
1.08e-11 102406040661 1008325 50081526977054
1.05e-11 102500820505 1663528 30147184346245
1.05e-11 103550364982 1676001 24657908401943
1.05e-11 104067343733 1826346 22610669664440
1e-11 104269110130 2783703 14868880127665
1e-11 105676448654 3203630 12898401761775
1e-11 106250234889 3376003 12231838805122
9.2268e-12 106445280208 4139180 8516766992039
9.2268e-12 108262566806 4214662 7625822123333
9.2268e-12 108904028932 4369015 7352081646405
8.8560847e-12 109100785129 4956704 6485267995924
8.8560847e-12 109907988258 5152817 6234172082144
8.8560847e-12 110176338370 5218187 6154682485670
8.8560847e-12 110265076776 5239823 6128811758060
8.8560847e-12 110294370629 5246968 6120316263187
8.8560847e-12 110304035214 5249325 6117517770048
8.8560847e-12 110307223693 5250103 6116595030862
8.8560847e-12 110308275586 5250359 6116290747515
8.8560847e-12 110308622489 5250444 6116190404335
8.8560847e-12 110308736895 5250472 6116157312582
"""
ROW_DIGEST="36a313c33ebca28a04ff8f8f47d1603a8130a50b22f7f68ee3ce5fd090570284"
AIR_DIGEST="f965cb5b7f868c61aee311ce06e85ca3abcd24fdffc4562db403783c9c9843a2"
COUNTS=(9,26,76,208,570,1531,4086,10820,28439)

def read_bands(rows):
    data=[]
    for line in rows.splitlines():
        eta,j,ratio,lo=line.split()
        data.append((Fraction(eta),Fraction(int(j),10**11),Fraction(int(ratio),10**9),int(lo)))
    return data

def geometry(rows,highs):
    assert len(rows)==len(highs)==39
    assert highs[0] is None
    total=0
    for i,((target,j,r,n),end) in enumerate(zip(rows,highs)):
        assert type(n) is int and n>=FLOOR
        assert target>0 and j>0 and 0<r<1
        if i:
            assert end==rows[i-1][3] and end>n
            assert rows[i-1][0]>=target
            total+=end-n
    assert rows[0][3]-rows[-1][3]==total
    return total

def atom_margin(n,target,ra,gain):
    assert n>=FLOOR and gain>0
    x=I(n)
    debt=I('1.5')*log(x)+(Ival(target)-ra)*x
    margin=I(gain)**3*x/2-debt**3
    assert margin>0
    return margin

def atom_infinite(ra,eta):
    # R_a >= eta suffices. Demand strict separation in this certificate.
    assert ra>Ival(eta)

def ceiling_inputs(t,nu,j,u):
    assert t>0 and nu>=t and j>0 and u<I('1.125')

def pin(digest,rows):
    assert sha256(rows.encode('ascii')).hexdigest()==digest

def check_counts(counts,certified):
    assert len(counts)==len(certified)==9
    assert all(0<k<=c for k,c in zip(counts,certified))

def mutate(rows,highs,results,nu,certified):
    rejected=[]
    def bad(label,fn,*args):
        try:fn(*args)
        except AssertionError:
            rejected.append(label)
            print('REJECT',label)
        else:raise AssertionError(('accepted alteration',label))
    bad('infinity removed',geometry,rows,[rows[0][3]]+highs[1:])
    for loc in [1,11,29,38]:
        end=list(highs)
        end[loc]-=2
        bad('integer omitted at '+str(loc),geometry,rows,end)
    bad('band removed',geometry,rows[:-1],highs[:-1])
    bad('reversed cover',geometry,rows[::-1],highs)
    for idx,value,label in [(0,0,'zero rate'),(1,0,'zero j'),(2,0,'zero pole'),(2,1,'excess pole'),(3,FLOOR-1,'small n')]:
        test=[list(r) for r in rows]
        test[-1][idx]=value
        bad(label,geometry,test,highs)
    bad('rate increases',geometry,rows[:1]+[(2*rows[0][0],*rows[1][1:])]+rows[2:],highs)
    j,u=I(1),I('1.0001')
    bad('tau zero',ceiling_inputs,I(0),nu,j,u)
    bad('tau negative',ceiling_inputs,-tau,nu,j,u)
    bad('tau above slope',ceiling_inputs,2*nu,nu,j,u)
    bad('j negative',ceiling_inputs,tau,nu,-j,u)
    bad('U out of range',ceiling_inputs,tau,nu,j,I('1.125'))
    bad('atom too small on ray',atom_infinite,results[1][1],rows[0][0])
    bad('non-strict atom claim',atom_infinite,I(rows[0][0]),rows[0][0])
    bad('finite coefficient reverted',atom_margin,highs[-1],rows[-1][0],results[-1][1],Fraction('2.36'))
    bad('stretched finite band',atom_margin,highs[-1]*2,rows[-1][0],results[-1][1],GAIN)
    bad('lower B0 endpoint',slit_loss,I(0))
    bad('upper B0 endpoint',slit_loss,I('.5'))
    bad('inverted interval',box,1,0)
    bad('inverse spanning zero',I(-1,1).inv)
    bad('invalid square root',sqrt,I(-1))
    bad('invalid log',log,I(0))
    bad('binary division',checked_div,1,2)
    bad('negative integer power',checked_power,2,-1)
    bad('band digit',pin,ROW_DIGEST,ROWS.replace('4510','4511',1))
    bad('Airy translation coefficient',pin,AIR_DIGEST,' '.join(AIR_COEFF[:-1]+['-999999']))
    for i in range(9):
        k=list(COUNTS)
        k[i]+=1
        bad('overstated certified count D='+str(i+2),check_counts,k,certified)
    assert len(set(rejected))==len(rejected)==41
    print('Adversarial mutations rejected',len(rejected),'accepted',0)

def run():
    print('Paper A v8 / T185')
    print('One thread per engine. Exact rational inputs and outward dyadic intervals.')
    print('Grid exponent',B.bit_length()-1,'binary floating point literals 0','all divisions and powers guarded')
    pin(ROW_DIGEST,ROWS)
    pin(AIR_DIGEST,' '.join(AIR_COEFF))
    assert GAIN==Fraction(27,10) and tau.l==I('6.03868e-8').l and tau.h==I('6.03868e-8').h
    assert FLOOR==4950000000000 and I(GAIN)**3*FLOOR/2>9**3
    rows=read_bands(ROWS)
    highs=[None]+[r[3] for r in rows[:-1]]
    length=geometry(rows,highs)
    print('Band SHA256',ROW_DIGEST,'Airy SHA256',AIR_DIGEST)
    globals_check()
    axis()
    A,nu=shaped()
    print('Verified 0 < tau <= nu_c (strict)',tau,nu)
    airy_check()
    print('Mellin lower bound coefficient',GAIN)
    coeff=transport()
    counts=[]
    for i,row in enumerate(PROFILES.splitlines(),2):
        assert int(row.split()[0])==i
        counts.append(radial_profile(row,coeff))
    check_counts(COUNTS,counts)
    assert tuple(counts)==COUNTS
    print('Conditional support counts',counts)
    results=[]
    for i,((eta,j,w,n),end) in enumerate(zip(rows,highs)):
        ceiling_inputs(tau,nu,I(j),(exp(I(j)*tau)-1)/tau)
        vals=trial(A,I(j),I(eta),I(w),end,n)
        results.append(vals)
        print('BAND',i+1,eta,n,end or 'infinity','floors*1e20',*[x.l*10**20//B for x in vals])
        if i+1==len(rows) or rows[i+1][0]!=eta:
            print('ALL LARGER',eta,n)
    print('R_a >= eta on infinite band verified strictly',results[0][1],I(rows[0][0]))
    print('Closed bands',len(rows),'atom endpoints',2*len(rows)-1,'junctions',len(rows)-1)
    print('Sum of finite spans',length,'uncovered integers',0,'from',rows[-1][3],'to infinity')
    mutate(rows,highs,results,nu,counts)
    assert rows[0][0]==rows[10][0]==Fraction('1.09024e-11')>rows[11][0]
    assert rows[-1][0]==Fraction('8.8560847e-12')
    print('Largest rate 1.09024e-11 from',rows[10][3])
    print('8.8560847e-12 from',rows[-1][3])
    print('PASS')

# The verified run guards division and exponentiation, including in the mutations.
