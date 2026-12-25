"""Exact constants for binary projections, two translates and the near-alignment test."""
from fractions import Fraction as Q
from math import isqrt, ceil
from itertools import product


def verify(nine_sites):
    # At a target sign string use (1+s_9)((1+s_1+...+s_8)^2-1).
    # Verify its multilinear expansion and the constant and total coefficients.
    weights = {}
    for m in range(1 << 9):
        j = (m & 255).bit_count()
        weights[m] = 8 if j == 0 else 2 if j <= 2 else 0
    for signs in product((-1,1),repeat=9):
        value = (1+signs[8])*((1+sum(signs[:8]))**2-1)
        poly = [1]
        for t in signs:
            poly += [t*a for a in poly]
        assert value == sum(weights[m]*v for m,v in enumerate(poly))
        assert value >= 0 and (value == sum(weights.values())) == (min(signs)==1)
    peak = sum(weights.values())
    assert all(m.bit_count() <= 3 for m,v in weights.items() if v)
    cap = Q(weights[0],peak)
    triple = Q(1,8)
    strings = ceil(triple/cap)
    assert cap == Q(1,20) and strings == 3
    minimum = strings*8
    assert 2*minimum == nine_sites
    # For seven signs use the analogous six-variable square.
    small_peak = 2*((1+6)**2-1)
    small_cap = Q(6,small_peak)
    assert small_cap == Q(1,16)
    # Integer sparsity bound for the tensor product of nonzero 2 by 2 rotations.
    rows = []
    for k in range(10):
        cells = 1 << min(3,9-k)
        need = nine_sites//cells
        assert need*cells == nine_sites and need//2 == strings*(8//cells)
        trade = isqrt(4*(1 << k)-1)+1
        assert (trade-1)**2 < 4*(1 << k) <= trade**2
        if k == 0:
            reason = "doubling"
        elif k == 1:
            assert trade == 3 and 2*small_cap == triple and cap+small_cap < triple
            assert 3*2 >= need and 3+3 >= need
            reason = "two inactive strings"
        elif k == 2:
            assert trade == 4 and small_cap < triple and trade+2 >= need
            reason = "second inactive string"
        elif k <= 8:
            assert trade >= need
            reason = "tensor support"
        else:
            assert minimum*2 == need
            reason = "two sign arrays"
        rows.append([k,cells,need,trade,reason])
    # Stability after rounding each site to one of two phase patterns.
    eta = Q(1,7000000)
    eps = Q(1,500)
    assert 27*eta <= eps**2
    error = 1-cap
    small = 111*eps
    assert 111*(triple-2*cap) == Q(7,8)+2*error
    assert small < Q(1,2) and 22**2 <= 2**9
    single = eps+small/22
    margins = []
    for pairs in range(3):
        margin = (triple-pairs*cap)*(1-small)-(Q(7,8)+pairs*error)*eps-(5-2*pairs)*single
        assert margin > 0
        margins.append(str(margin))
    return dict(sign_cap=str(cap),seven_cap=str(small_cap),sign_min=minimum,
                two_translate_min=nine_sites,cases=rows,epsilon=str(eps),
                single_cap=str(single),margins=margins,t2_threshold=str(1-eta))
