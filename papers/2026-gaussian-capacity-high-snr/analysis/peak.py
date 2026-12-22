"""Check the peak-power argument in Section 2 of the high-SNR preprint.

Python standard library only. The cutoff certificate uses rational arithmetic.
The grid is a numerical diagnostic. Neither part uses channel samples.
"""
from fractions import Fraction as F
from math import erfc, exp, factorial, hypot, isclose, log, sqrt


def exp_lower(x):
    return sum(F(x) ** k / factorial(k) for k in range(9))


def cutoff():
    # P = 4096, B² = 27. Every constant below is rounded outward.
    s_hi, b_hi, r_hi = map(F, ("64.01", "5.197", "6.62"))
    assert 64**2 < 4097 < s_hi**2 and 27 < b_hi**2
    assert exp_lower("4.2") > s_hi
    assert 27 + 4 * F("4.2") < r_hi**2
    u_hi, f_lo = F("5.302"), F("0.997")
    assert (s_hi * b_hi + r_hi) / 64 < u_hi
    assert 1 - (1 + 2 * F("4.2")) / 4097 > f_lo
    assert 16 - u_hi**2 / 2 > F("1.94")
    assert exp_lower("1.94") > F("6.95")
    assert 2 * F(22, 7) < F("2.51") ** 2
    # Apply monotonicity of Q before its lower bound at u_hi.
    ratio = 2 * f_lo * u_hi * F("6.95") / (F("2.51") * (1 + u_hi**2))
    assert ratio > 1
    print("Exact lower certificate for gap / exp(-16) at P=4096, B²=27")
    print("ratio >", ratio, "> 1")


def tail(z):
    return erfc(z / sqrt(2)) / 2


def diagnostic(power, b):
    sigma, s = sqrt(power), sqrt(power + 1)
    root = sqrt(b*b + 4*log(s))
    u, v = (s*b + root) / sigma, (b + s*root) / sigma
    assert isclose(v, s*u - b*sigma, rel_tol=1e-12)
    assert v > u > 0 and isclose((v-u)*(v+u), 4*log(s), rel_tol=1e-12)
    p, q = tail(v), tail(u)
    assert 0 < p < q/(1+power) < q
    bound = 2*q*(1 - (1+2*log(s))/(s*s))
    # The exact three-cell divergence if both tails attain the upper bound.
    cells = 2*p*log(p/q) + (1-2*p)*log((1-2*p)/(1-2*q)) if q > 1e-5 else None
    assert 0 < bound <= 2*(q - p + p*log(p/q))
    if cells is not None:
        assert cells >= bound
    x = b*(s+1)/sigma
    old_u = hypot(x, sqrt(4*log(s)/(s-1)))
    assert u <= old_u and bound >= 2*(1-1/s)**2*tail(old_u)
    return bound


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so all inequalities are checked.")
    cutoff()
    for P in (0.25, 1, 2, 3, 4, 16, 64, 256, 4096):
        for B in (0.25, 1, 2, 4, 6):
            diagnostic(P, B)
    print("45 deterministic pairs checked. Sample lower bounds in nats per use")
    for P, cap in ((1, 4), (16, 16), (4096, 16), (4096, 27)):
        result = diagnostic(P, sqrt(cap))
        print(f"P={P}, B²={cap}, bound={result:.12g}")
    assert diagnostic(4096, sqrt(27)) > exp(-16)
