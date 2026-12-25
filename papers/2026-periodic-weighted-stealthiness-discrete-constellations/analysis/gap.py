"""Projected blocks, exact constructions, low-rank exclusions."""
from itertools import product, combinations
from collections import Counter
from fractions import Fraction as Q
from math import isqrt
import sympy as sp
from seven import exclude


def block(relation, factor):
    # Relation has final entry one. Gauge that coordinate of the lift to zero.
    assert relation[len(relation)-1] == 1 and factor > 0
    length = len(relation)
    modulus = sum(relation)
    den = sum(g*g for g in relation)
    def cost(v):
        return factor * Q(den*sum(x*x for x in v)
                          - sum(x*g for x,g in zip(v,relation,strict=True))**2, den)
    intervals = []
    for g in relation[:length-1]:
        # Cauchy against e_i - g_i e_last.
        bound = 2*(1+g*g)/factor
        radius = isqrt((bound.numerator-1)//bound.denominator)
        intervals.append(range(-radius,radius+1))
    modes = set()
    histogram = Counter()
    for entries in product(*intervals):
        value = cost((*entries,0))
        assert value >= 0 and (value > 0 or not any(entries))
        if value < 2:
            modes.add((value,sum(entries)%modulus))
            if value:
                residue = sum(entries)%modulus
                histogram[value,min(residue,modulus-residue)] += 1
    for n in (1,2):
        for positions in combinations(range(length),n):
            val = cost(tuple(int(i in positions) for i in range(length)))
            assert 0 < val < (1 if n == 1 else 2)
            assert (val,n) in modes and (val,modulus-n) in modes
    assert all(0 < exponent <= 3 for _,exponent in histogram)
    return modes, sum(histogram.values()), [[str(cost_key),exponent,number]
           for (cost_key,exponent),number in sorted(histogram.items())]


def star(data,first):
    # Special generator, seven ordinary generators, one sign axis, padding.
    rel = data["relation"]
    assert rel == [3]+[1]*7
    d,s,h,pad = (Q(n,data["den"]) for n in data["lengths"])
    c = (s-9*d/7)/6
    assert d > 0 and s+c > 0 and 4*d < 2
    assert d+s-6*d/7 < 2 and max(d,s)+max(h,Q(9,10)) < 2
    assert 0 < h < 1 <= pad < 2 and h+pad >= 2 and 4*h >= 2
    # Gauge the last ordinary coordinate to zero. Differences of any two
    # ordinary coordinates have square at most twice the centered sum.
    assert 4/(s+c) <= 4 and 2/d < 9
    hist = Counter()
    for tail in product((-1,0,1),repeat=6):
        v = sum(tail)
        spread = (s+c)*(sum(x*x for x in tail)-Q(v*v,7))
        assert spread >= 0
        for a in range(-5,6):
            cost = d*(a-Q(3*v,7))**2+spread
            assert (cost == 0) == (a == 0 and not any(tail))
            if cost < 2:
                hist[cost,(a+v)%10] += 1
    assert hist[0,0] == 1
    for length in (d,s,4*d,d+s-6*d/7):
        assert any(u == length for u,j in hist)
    assert all(hist[u,(-j)%10] == n for (u,j),n in hist.items())
    tests = {(i,j,k) for (u,i),(v,j),k in product(first,hist,(-1,0,1))
             if 0 < u+v+h*k*k < 2}
    # Padding cannot meet another axis. Its required modes are a subset.
    assert all((i,j,k) in tests for (u,i),(v,j),k in product(first,hist,(-1,1))
               if u+v+pad < 2)
    rows = [[str(u),j,n*(2 if j not in (0,5) else 1)]
            for (u,j),n in sorted(hist.items()) if u and j <= 5]
    return tests, [9+len(rel)-1+1, sum(n for u,j,n in rows),len(tests),rows]


def sizes(tests, modulus, raw):
    var = sp.Symbol('t')
    phi = sp.cyclotomic_poly(modulus,var)
    root5 = 1+2*(var**2+var**8)
    assert sp.rem(root5**2-5, phi, var) == 0
    # 1+4*cos(2*pi/5) is positive.
    weighted = [(a,(a+h)%modulus,h,u+v*root5)
                for a,u,v in raw for h in (0,modulus//2)]
    equal = [(a,(2*a)%modulus,h,1)
             for a in range(0,modulus,2) for h in (0,modulus//2)]
    assert all(0 <= a < modulus and u >= 0 and v >= 0 and u+v > 0 for a,u,v in raw)
    def size(rule):
        sites = {entry[:3] for entry in rule}
        assert len(sites) == len(rule)
        for i,j,k in sorted(tests):
            value = sum(mass*var**((a*i+b*j+h*k)%modulus) for a,b,h,mass in rule)
            assert sp.rem(value,phi,var) == 0
        return len(sites)
    return size(weighted),size(equal)


def newton(n):
    x = sp.Symbol('x')
    def sums(coeff,rel=None):
        assert len(coeff) == n+1
        power = [sp.Integer(n)]
        for idx in range(1,19):
            val = -sum(coeff[k]*power[idx-k] for k in range(1,min(n+1,idx)))
            if idx <= n:
                val -= idx*coeff[idx]
            power.append(sp.expand(val) if rel is None else sp.rem(val,rel,x,domain=sp.QQ))
        return power
    a,b,A,B = sp.symbols('a b A B')
    assert n in (8,9)
    formal = sums([1,0,0,a,b]+([B] if n==9 else [])+[A,0,0,1])
    if n == 8:
        assert formal[8] == 8*a*A+4*b**2-8 and formal[9] == 9*b*A-3*a**3
    else:
        assert formal[8] == 4*b**2+8*a*B and formal[9] == 9*(a*A+b*B-1)-3*a**3
    cases = []
    for branch in (0,1):
        if n == 8:
            u,v,rel = ((0,x,x*x-2) if branch == 0 else
                       (x,x*x/3,x**4+18*x*x-18))
        else:
            u,v = x,-2*branch*x
            rel = x**3-3*(1+4*branch)*x**2+3
        p = sums([1,0,0,u,v]+([v] if n==9 else [])+[u,0,0,1],rel)
        assert p[8] == p[9] == 0
        det = (n*n-p[10]**2)**2-n*n*p[18]**2
        divisor = sp.gcd(det,rel,x,domain=sp.QQ)
        assert divisor == 1
        cases.append([n,branch,int(divisor)])
    return cases


def prove(directions, params):
    left = [1]*10
    compressed = params["relation"]
    scale = Q(*params["scale"])
    modulus = sum(left)
    assert sum(compressed) == modulus and all(g > 0 for g in compressed)
    first, nfirst, hfirst = block(left,Q(1))
    tests = set()
    records = []
    for rel,othercost in [(left,Q(1)), (compressed,scale)]:
        second, nsecond, hsecond = (first,nfirst,hfirst) if rel == left else block(rel,othercost)
        modes = {(i,j,k) for (u,i),(v,j),k in product(first,second,(-1,0,1))
                 if 0 < u+v+k*k < 2}
        assert all((i,j,k) in modes for i,j,k in product((0,1,modulus-1),
                   (0,1,modulus-1),(-1,0,1)) if 1 <= bool(i)+bool(j)+bool(k) <= 2)
        tests.update(modes)
        records.append([len(left)+len(rel)-2+1,nfirst,nsecond,len(modes),hsecond])
    extra,record = star(params["star"],first)
    tests.update(extra)
    nw,nu = sizes(tests,modulus,params["raw"])
    frame = 1+2*2+1
    # Ranks are at most N - (constant + other pair + axis).
    assert nu-1-4 < min(len(left),len(compressed))
    assert modulus == 10 and sp.Poly(sp.cyclotomic_poly(5)).is_irreducible
    assert all(n%5 for n in range(frame,nu))
    cases = []
    for n in range(frame,nu):
        # Once both ranks exceed two, one is three. The two standard
        # periods and the replacement use the same first block at both sizes.
        axis_rank = 1 if n%2 == 0 else 2
        if n >= 1+2*3+axis_rank:
            assert n < 1+2*4+axis_rank
            assert n < 1+4+3+axis_rank
            cases.extend(newton(n))
    last,marginal,coupled = exclude(directions, frame)
    assert last < 1+2*3+1 and last-1 == frame and last+1 == nw
    assert frame%2 == 0 and modulus%3 != 0 and nu > nw
    return dict(block_checks=records, weighted=nw, equal=nu, gap=nu-nw,
                first_dimension=min([row[0] for row in records]+[record[0]]), star=record, cases=cases,
                excluded_rows=last, marginal=marginal, coupled=coupled)
