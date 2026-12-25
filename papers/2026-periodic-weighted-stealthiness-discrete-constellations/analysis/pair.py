"""Difference law, scalar checks, and an independent necessary tensor test."""
from collections import defaultdict
from fractions import Fraction as Q
from math import ceil, comb, isqrt
from sympy import Matrix, Rational


def row(negative, zero):
    table = {(0,0):1}
    for value in [-1]*negative+[0]*zero+[1]*(9-negative-zero):
        new = defaultdict(int)
        for (i,j),entry in table.items():
            new[i,j] += entry
            new[i+1,j] += value*entry
            new[i,j+1] += (2*value*value-1)*entry
        table = new
    return table


def nonnegative(rational, radical):
    if rational >= 0 and radical >= 0:
        return True
    if rational <= 0 and radical <= 0:
        return False
    return rational*(rational**2-2*radical**2) >= 0


def positive(rational, radical):
    return nonnegative(rational,radical) and (rational != 0 or radical != 0)


def less_than_root(left,square):
    assert square > 0 and (left < 0 or left**2 < square)


def root_floor(value, den):
    assert value >= 0 and den > 0
    result = Q(isqrt(int(value*den**2)),den)
    assert result**2 <= value < (result+Q(1,den))**2
    return result


def tensor_test(mean, origin, threshold):
    # Test every mixture with the uniform half grid from the stated diagonal up.
    x,y = origin
    uniform = Q(1,2*4**9)
    tau = Q(99,100)
    assert uniform < threshold and positive(threshold-(1-tau)*uniform-tau*x,-tau*y)
    d = mean(0,1)/9
    t2 = mean(0,2)/comb(9,2)
    t8 = mean(0,8)/9
    t9 = mean(0,9)
    assert all(0 <= u <= 1 for u in (d,t2,t8,t9))
    mean_low = root_floor(tau*d-Q(4,9)*(1-tau*t2),10000)
    root_high = root_floor(t9,10000)+Q(1,10000)
    assert 0 <= mean_low <= 1 and root_high**2 > t9
    rhs = (1+root_high)**2+d-2*(1+root_high)*mean_low
    lhs = tau*t8
    assert lhs > rhs
    return dict(moments=list(map(str,(d,t2,t8,t9))), mixture_floor=str(tau),
                mean_floor=str(mean_low), root_ceiling=str(root_high),
                lhs_floor=str(lhs), rhs_ceiling=str(rhs), separation=str(lhs-rhs))


def prove(z,f,cap):
    types = [(9,0),(8,1),(8,0),(5,0),(4,2),(4,1),(4,0),(3,0),(0,0),(0,9),(0,8)]
    tables = [row(*item) for item in types]
    def vec(i,j=0):
        return [table[i,j] for table in tables]
    matrix = [vec(i) for i in (0,1,2,3,9)]+[vec(0,1),vec(1,1)]
    target = [1,0,0,0,0,Rational(9,4),0]
    for idx,num in [(2,35),(4,7636),(9,30818),(10,3240)]:
        matrix.append([int(h==idx) for h in range(len(tables))])
        target.append(Rational(num,100000))
    solution = Matrix(matrix).inv()*Matrix(target)
    assert Matrix(matrix)*solution == Matrix(target)
    masses = [Q(v) for v in solution]
    assert min(masses)>0 and sum(masses)==1
    def mean(i,j=0):
        return sum(p*b for p,b in zip(masses,vec(i,j),strict=True))
    assert all(mean(i,j)>=0 for i in range(10) for j in range(10-i))
    assert all(mean(i)==0 for i in (1,2,3))
    x = (masses[8]+masses[10]/16)/2
    y = masses[9]/64
    threshold = Q(1,ceil(1/cap))
    assert positive(x-threshold,y) and positive(masses[8]-x,-y)
    assert positive(cap-x,-y)
    for num in range(10):
        parity = (-1)**num
        rat = 2*x-masses[8]-parity*(9-2*num)*masses[10]/144
        rad = 2*y-parity*masses[9]/32
        assert nonnegative(rat,rad)
        if num == 0:
            assert rat == rad == 0
    mass9, mass8 = mean(9),mean(8)
    gap = 1-mass8-mass9
    second, overlap = mean(0,1),mean(8,1)
    s_val = mass9+8*mass8/9
    u_val = (mass8+2*mean(7))/9
    assert mass9 == mean(1,1) == 0 and s_val+u_val <= 1 and gap > 0 and u_val < 1
    assert second == Q(9,4)
    less_than_root(overlap+mass8/4-3*gap/4,overlap*mass8)
    less_than_root(2*s_val**2/(1-u_val)-s_val-(second-overlap)/9-gap,
                   2*mean(2,1)/9*Q(56,81)*mass8**2)
    less_than_root(3*s_val+2*u_val-2-second/20,4*(s_val+second/40)*(second/40+mean(2,1)/18))
    # Absolute H is twice the positive origin atom in expectation.
    moments = ([mean(i) for i in range(10)]+[mean(i,1) for i in range(10)]
               +[mean(0,j) for j in range(10)]+[2*x])
    def evaluate(poly):
        return sum(a*b for a,b in zip(poly,moments,strict=True)), 2*y*poly[30]
    ez,ez_rad = evaluate(z)
    ef,ef_rad = evaluate(f)
    assert ez_rad == 0 and ez <= 0
    assert nonnegative(ef,ef_rad)
    return dict(masses=list(map(str,masses)), origin=[str(x),str(y)],
                comparison=str(threshold), EZ=str(ez), Ef=[str(ef),str(ef_rad)],
                exclusion=tensor_test(mean,(x,y),threshold))
