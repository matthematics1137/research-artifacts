"""SYNTHETIC mathematical checks for Alphabet size and peak power near
Gaussian channel capacity. Python 3.11+, NumPy and SciPy, one CPU.
Run python3 -B analysis/designs.py, without -O. No data files or network.
The assertions on rational bounds are exact. Numerical quadrature and
matrix computations are diagnostic, not rigorous bounds or optimizations.
"""
from decimal import Decimal as D, ROUND_CEILING, localcontext
from fractions import Fraction as F
from math import ceil, exp, factorial, floor, isqrt, log, pi, sqrt
import os
for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"
import numpy as np
from scipy.linalg import eigvalsh_tridiagonal
from scipy.special import logsumexp
from peak import diagnostic

if not __debug__:
    raise SystemExit("Assertions are needed. Run without -O.")


def root_upper(x):
    x = F(x)
    den = 10**24
    a = isqrt(x.numerator * den**2 // x.denominator)
    assert F(a, den)**2 <= x < F(a + 1, den)**2
    return F(a + 1, den)


def exp_lower(x, n):
    return sum(F(x)**k / factorial(k) for k in range(n))


def exp_upper(x):
    assert 0 < x <= 1
    return exp_lower(x, 24) + F(x)**24 / factorial(24) / (1 - F(x)/25)


def constants():
    # Row sum using pi > 3 and j^2 >= j. All endpoints are rational.
    u = 1 / exp_lower(16, 21)
    assert 2*u / (1-u) < F(".0001")
    assert F("10.001") * exp_upper(F(1, 2)) * root_upper(F(17, 16)) < F("17.1")
    assert F("17.1") * exp_upper(F(".1")) < 19
    err = root_upper(19) * root_upper(root_upper(8)) / exp_lower(8, 38)
    assert err < F(".0025")
    assert 8 * root_upper(2) * err * exp_upper(1) / 2 / F(".9975") < F(".038")
    assert F(19) / F(".9975")**2 < 20
    assert F(1, 20) - F(1, 6400) > F(".038")
    assert F(1, 2) - (root_upper(2) - 1) / 12 > F(".46")
    for i in range(1, 257):
        r = F(i, 257)
        t = (1-r)/(1+r)
        beta = 2*r/(1+r*r)
        d = (1-r*r)/(1+r*r)
        power = beta/(1-beta)
        assert d*d == 1-beta**2 and t*t*(1+2*power) == 1
        assert (1-r)**2/(8*t*(1-r*r)) == F(1, 8)
        assert (1+r)**2/(8*t*(1-r*r)) == 1/(8*t*t)
        assert F(1, 2)/(1-beta) - F(1, 4) == 1/(4*t*t)
        assert 2/(1+t*t) == 1+beta and beta/r == 1+d
        assert (1+r*r)/(1-r*r) == 1/d and 2*r/(1-r*r) == beta/d
        assert (1-r*r)/(1-r)**2 == 1/t
    print("Rational bounds and 256 changes of parameter verified.")


def count(sigma, L, prec):
    with localcontext() as ctx:
        ctx.prec = prec
        P, L = D(sigma)**2, D(L)
        d = (1+2*P).sqrt()/(1+P)
        E = ((1+d)/(1-d)).ln()
        def up(x):
            return int(x.to_integral_value(rounding=ROUND_CEILING))
        lo = up((L + D(".46").ln())/E)
        hi = up((L + L.ln()/2 + D(20).ln())/E)
        # Round the squared peak ratio exactly, including at perfect squares.
        numer, denom = 16*hi**2*(1+2*sigma**2), (1+sigma**2)**2
        n = isqrt(numer//denom)
        peak = 4+n+int(n*n*denom != numer)
        assert (peak-5)**2*denom < numer <= (peak-4)**2*denom
        assert 8 <= hi*d <= L
        assert (D(".46").ln() - (lo-1)*E) > -L
        assert D(20).ln() + (hi*d).ln()/2 - hi*E <= -L
        return lo, hi, peak


def parameters(sigma):
    p = sigma*sigma
    d = sqrt(1+2*p)/(1+p)
    E = 4*np.arcsinh(1/(sqrt(2)*sigma))
    return d, E


def constellation(sigma, m):
    # Solve the Jacobi problem for the nodes only. Compute weights separately.
    d, E = parameters(sigma)
    M = m*d
    assert M >= 8-1e-12
    b = sigma*exp(1/(40*M))
    db, Eb = parameters(b)
    z = eigvalsh_tridiagonal(np.zeros(m), np.sqrt(np.arange(1,m)), lapack_driver="sterf")
    z = (z-z[::-1])/2
    assert np.max(abs(z)) <= 2*sqrt(m)
    assert np.min(np.diff(z)) >= pi/sqrt(m+0.5)-1e-12
    # Scaled polynomial recurrence helps avoid underflow at the outer nodes.
    left, right = np.zeros(m), np.ones(m)
    scales = np.zeros(m)
    for i in range(1,m):
        left, right = right, (z*right - sqrt(i-1)*left)/sqrt(i)
        big = np.maximum(abs(left), abs(right)) > 1e75
        left[big] *= 1e-75
        right[big] *= 1e-75
        scales[big] += 75*log(10)
    logw = -log(m)-2*(np.log(abs(right))+scales)
    assert abs(logsumexp(logw)) < 3e-12
    omega = np.exp(logw+z**2/2+log(2*pi)/2)
    pot = m+.5-z**2/4
    assert (omega**2).sum() < 8*pi and (1/pot).sum() < 2
    assert np.max(omega**2*pot) <= 4*pi
    X = sqrt(db)*z
    logmass = .5*log(db)+logw+(1-db)*z**2/2
    H = exp(logsumexp(logmass))
    logprob = logmass-logsumexp(logmass)
    v = np.dot(np.exp(logprob), X**2)
    assert abs(H-1) < .0025 and M*abs(v-1) < .038
    assert b*b*v >= sigma*sigma
    assert m*(E-Eb) <= .1+1e-12
    X = sigma*X/sqrt(v)
    assert abs(np.dot(np.exp(logprob), X**2)/sigma**2-1) < 1e-12
    peak = max(X**2)/sigma**2
    assert peak <= 4*(M+1)
    return X, logprob, peak


def divergence(sigma, X, logprob, density):
    # Integrate q*(u log u-u+1) for u=p/q, on a normalized [-13,13].
    # Two resolutions are compared. This does not certify the discarded tail.
    sd = sqrt(1+sigma**2)
    n = 2*ceil(13*sd*density)
    h = 26/n
    total = 0.
    for i in range(0, n, 128):
        y = -13+(np.arange(i,min(i+128,n))+.5)*h
        lr = log(sd)+.5*y*y+logsumexp(logprob-.5*(sd*y[:,None]-X)**2,axis=1)
        psi = np.exp(lr)*lr-np.expm1(lr)
        small = abs(lr)<.001
        a = lr[small]
        psi[small] = a*a*(.5+a*(1/3+a*(1/8+a*(1/30+a/144))))
        assert np.all(psi >= 0)
        total += np.dot(psi,np.exp(-.5*y*y))
    return h*total/sqrt(2*pi)


def test_design(sigma,m,cap=None):
    X, logprob, peak = constellation(sigma,m)
    one = divergence(sigma,X,logprob,8)
    two = divergence(sigma,X,logprob,16)
    assert abs(one/two-1) < 3e-6, (one,two)
    d, E = parameters(sigma)
    lower = -np.log1p(-.46*exp(-m*E))
    upper = 20*sqrt(m*d)*exp(-m*E)
    assert lower <= two <= upper, (lower,two,upper)
    if cap is not None:
        assert peak <= cap
        # Equation (9) at the permitted peak, independently of the alphabet.
        assert diagnostic(sigma**2, sqrt(cap)) <= two
    print(f"{sigma:10.5f} {m:4d}  {m*d:8.4f}  {peak:9.4f}  {lower:.5e}  {two:.5e}  {upper:.5e}")
    return two


def main():
    print("SYNTHETIC arithmetic and deterministic integration, no channel samples")
    constants()
    table = {(2,16):(11,15,40), (8,16):(44,58,45),
             (64,16):(345,462,45), (64,32):(707,832,78)}
    for s in (2,8,64,4096,10**9,10**24):
        for L in (16,32,64,256):
            counts = count(s,L,84)
            assert counts == count(s,L,130)
            if (s,L) in table:
                assert counts == table[s,L]
    print("24 count and peak calculations at two precisions, including Table 1.")
    print("     sigma    m        md  peak ratio    KL lower      KL eval       KL upper")
    for (s,L), (_,m,cap) in table.items():
        assert test_design(s,m,cap) <= exp(-L)
    for m in [9,10,17,32,61]:
        beta = sqrt(1-(8/m)**2)
        test_design(sqrt(beta/(1-beta)),m)
    for s, m, cap in [(8,180,40),(16,415,56),(64,800,64),(32,350,100)]:
        d,E = parameters(s)
        k = min(m,floor((cap/4-1)/d))
        W = min(m*d,cap/4)
        assert W-2 <= k*d <= W and 4*(k*d+1) <= cap
        test_design(s,k,cap)
    print("Four table designs, five boundary cases, four joint designs verified.")
    print("KL eval is an estimate for the explicit input, not the optimal loss.")


if __name__ == "__main__":
    main()
