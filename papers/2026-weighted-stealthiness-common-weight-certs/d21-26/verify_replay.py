"""Pure replay verifier for D = 21, 22, 23, 25, 26 and the D = 24 Leech control.

Loads only the saved exact JSON files in certificates/ (zero LP solver calls).
Replicates the exact rational/integer verification logic of original_t59/, and
adds the explicit degenerate zero-side and collapsed-triangle checks matching
d27-32, d33-38, and d39-44.

Usage:
  python3 -Bu verify_replay.py                # primal + dual + bessel (21-23, 25-26) + 24 control
  python3 -Bu verify_replay.py --bessel-only  # bessel (21-23, 25-26) + 24 control
  python3 -Bu verify_replay.py 21 22          # selected dimensions (bessel + primal + dual unless 24)
"""
from __future__ import annotations

import json
import math
import sys
from fractions import Fraction as F
from functools import cache
from math import comb, factorial as fac, isqrt
from pathlib import Path

import numpy as np

if not __debug__:
    raise RuntimeError("assertions required")

ROOT = Path(__file__).resolve().parent
CERTS = ROOT / "certificates"

DIMS = [21, 22, 23, 25, 26]
ALL_BESSEL = [21, 22, 23, 24, 25, 26]

BESSEL_CFG = {
    21: (193900, 359, 61000, 191, 51),
    22: (268440, 371, 90000, 194, 55),
    23: (372560, 386, 133000, 197, 59),
    24: (518250, 400, 196560, 200, 87),
    25: (722480, 412, 286816, 203, 79),
    26: (1009120, 422, 417389, 206, 75),
}

EXPECTED_B = {
    21: F(193900, 1000),
    22: F(268440, 1000),
    23: F(372560, 1000),
    25: F(722480, 1000),
    26: F(1009120, 1000),
}

EXPECTED_C = {
    21: F(193817, 1000),
    22: F(268397, 1000),
    23: F(372549, 1000),
    25: F(722465, 1000),
    26: F(1009078, 1000),
}

DUAL_CS = [
    2200000, 9000000, 38000000, 165000000, 730000000, 3330000000,
    15600000000, 76000000000, 383000000000, 2000000000000,
    11000000000000, 55000000000000,
]


def atan(q: int, m: int) -> F:
    return sum(F((-1) ** i, (2 * i + 1) * q ** (2 * i + 1)) for i in range(m))


def verify_primal(d: int) -> None:
    rec = json.loads((CERTS / f"primal{d}.json").read_text())
    assert rec["d"] == d
    D = int(rec["D"])
    N = int(rec["N"])
    R = int(rec["R"])
    P = [int(v) for v in rec["P"]]
    Q = [int(v) for v in rec["Q"]]
    assert D == 10**11 and R > 0 and len(P) == N + 1 and len(Q) == N + 1
    assert P[0] < 0 < Q[0]

    pil = 16 * atan(5, 20) - 4 * atan(239, 7)
    pih = 16 * atan(5, 21) - 4 * atan(239, 8)
    assert fac(12) * 10**15 / pih**12 > 518249022660814911
    assert fac(12) * 10**15 / pil**12 < 518249022660814912

    def prove(b, h=0):
        if min(b) >= 0:
            return 1
        assert h < 48 and min(b[0], b[-1]) >= 0
        lo, hi = [], []
        for i in range(N, -1, -1):
            lo.append(b[0] << i)
            hi.append(b[-1] << i)
            b = [v + w for v, w in zip(b, b[1:])]
        return prove(lo, h + 1) + prove(hi[::-1], h + 1)

    def check(p, rval):
        a = [v * D ** (N - i) for i, v in enumerate(p)]
        for i in range(N):
            for k in range(N - 1, i - 1, -1):
                a[k] += 2 * rval * a[k + 1]
        return prove([v * (128 * D) ** i * (fac(N) // comb(N, i)) for i, v in enumerate(a)])

    l, r = check(P, R), check(Q, 0)
    G = pil * F(fac(d), 2**d * fac(d // 2)) ** 2 if d % 2 else fac(d // 2) ** 2
    U = F(R, 8 * D) ** d * F(D * P[0], Q[0]) ** 2 / G
    lp_upper_int = isqrt(U.numerator // U.denominator) + 1
    assert F(10**11, lp_upper_int) < EXPECTED_C[d]
    print(f"PRIMAL PASS {d} leaves=({l},{r}) lp_upper_int={lp_upper_int} lp_lower_inv={float(F(10**11, lp_upper_int)):.6f}")


def verify_dual(d: int) -> None:
    rec = json.loads((CERTS / f"dual{d}.json").read_text())
    assert rec["d"] == d
    C = F(rec["C"])
    assert C == EXPECTED_C[d]
    R = F(rec["R"])
    T = F(rec["T"])
    U = (2 * R) ** d
    A = [(F(xv), F(av)) for xv, av in rec["A"]]
    B = [(F(wv), F(bv)) for wv, bv in rec["B"]]
    assert all(1 <= x <= R and a > 0 for x, a in A)
    assert all(16 <= w <= 70 and b > 0 for w, b in B)
    assert sum(a for _, a in A) + U * (1 + sum(b for _, b in B)) < 10**34

    Q = 1 << 200

    @cache
    def o(z: F, m: int = d) -> int:
        y = z * z
        r = y.denominator.bit_length() - 1
        assert 1 << r == y.denominator
        y = y.numerator
        n = 80 + int(7 * z / 5)
        P = 1 << (224 + int(3 * z / 2))
        v = P
        for k in range(2 * n, 0, -2):
            v = P - ((v * y // (k * (m + k - 2))) >> r)
        return v * Q // P

    # Normalization identity S(0) >= 0 (same slack check as original_t59/verify_dual.py)
    s_at_zero = C + sum(a for _, a in A) - U * (1 + sum(b * o(w * R, d + 2) for w, b in B) / Q)
    assert s_at_zero > 0

    def bound(z: F, m: int = d) -> F:
        return F(DUAL_CS[m - 17] * 10**8, isqrt(10**16 * z ** (m - 1) // 1))

    for m in (d, d + 2):
        p = F(m - 1, 2)
        a = F(o(F(16), m), Q)
        b = p * a - F(256, m) * o(F(16), m + 2) / Q
        assert a * a + b * b / (256 - p * (p - 1)) + F(1, 10**30) < bound(F(16), m) ** 2

    s, g = bound(T * R), bound(T * R, d + 2)
    s0 = C - sum(a * bound(x * T) for x, a in A) - U * (
        g + sum(b * (T * T * g * bound(w * R) + w * w * s * bound(w * R, d + 2)) / (T * T - w * w) for w, b in B)
    )
    g0 = 1 - sum(b * bound(w * R) for w, b in B)
    assert min(s0, g0) > 0

    @cache
    def S(t: F) -> int:
        u, v = o(t * R), o(t * R, d + 2)

        def I(w: F) -> int:
            h = t * t - w * w
            assert h and (t * t + w * w) < 10**7 * abs(h)
            return int((t * t * v * o(w * R) - w * w * u * o(w * R, d + 2)) / (Q * h))

        return int(C * Q + sum(a * o(x * t) for x, a in A) - U * (v + sum(b * I(w) for w, b in B)))

    m = 15
    rows = [[] for _ in range(m + 1)]
    for i in range(m + 1):
        poly = [1]
        for j in range(m + 1):
            if i != j:
                poly = [(m - j) * l - j * r for l, r in zip([0] + poly, poly + [0])]
        for j, v in enumerate(poly):
            rows[j].append(v * (-1) ** (m - i) * comb(m, i) * fac(m) // comb(m, j))
    scale = fac(m) ** 2
    assert max(sum(map(abs, row)) for row in rows) < 10**6 * scale

    def check(func, l: F, r: F, M: F) -> int:
        h = (r - l) / m
        assert h > F(1, 10**6)
        loss = M * h**16 / 16 + F(1, 10**9)
        if loss < 10:
            vals = [func(l + i * h) for i in range(m + 1)]
            if min(sum(u * v for u, v in zip(row, vals)) for row in rows) > Q * scale * loss:
                return 1
        c = (l + r) / 2
        return check(func, l, c, M) + check(func, c, r, M)

    moment = F(1)
    for i in range(0, 16, 2):
        moment *= F(i + 1, d + i)
    Ms = moment * (
        sum(a * x**16 for x, a in A)
        + U * R**16 * (1 + sum(b * ((16 / (w * R)) ** (d + 16) + 2 * bound(w * R)) for w, b in B))
    )
    leaves = check(S, F(0), F(T), Ms)
    print(f"DUAL PASS {d} C={C} |A|={len(A)} |B|={len(B)} s0={int(1000*s0)} g0={int(1000*g0)} leaves={leaves}")


def verify_bessel(d: int) -> None:
    target, h, C, s_int, n = BESSEL_CFG[d]
    b = F(target, 1000)
    s = F(s_int, 100)
    raw = json.loads((CERTS / f"bessel{d}.json").read_text())
    f = [F(v) for v in raw[0]]
    p = [F(v) for v in raw[1]]
    assert len(f) == n + 1 and len(p) == 17

    D = 10**100
    pi_lo = F(int(D * (16 * atan(5, 80) - 4 * atan(239, 25))), D)
    pi_hi = pi_lo + F(2, D)
    assert pi_lo < 16 * atan(5, 80) - 4 * atan(239, 26)
    assert pi_hi > 16 * atan(5, 81) - 4 * atan(239, 25)
    A, Ah = pi_lo / s**2, pi_hi / s**2
    a = F(d, 2)

    def Lcoef(i: int, k: int) -> F:
        v = F((-2) ** k, fac(k))
        for j in range(k, i):
            v *= (a + j) / (j + 1 - k)
        return v

    def lag(sign: int) -> list[F]:
        return [sum(f[i] * sign**i * Lcoef(i, k) for i in range(k, n + 1)) for k in range(n + 1)]

    U = lag(1)
    V = [x / s**d for x in lag(-1)]

    def prove(y, j=0):
        if min(y) >= 0:
            return 1
        assert j < 50 and min(y[0], y[-1]) >= 0
        u, v = [], []
        for k in range(len(y) - 1, -1, -1):
            u.append(y[0] << k)
            v.append(y[-1] << k)
            y = [x1 + x2 for x1, x2 in zip(y, y[1:])]
        return prove(u, j + 1) + prove(v[::-1], j + 1)

    def half(c, z):
        t = F(int(z * 10**14), 10**14)
        y = [sum(comb(i, k) * c[i] * t ** (i - k) for i in range(k, n + 1)) * 32**k / comb(n, k) for k in range(n + 1)]
        den = math.lcm(*(w.denominator for w in y))
        return prove([int(w * den) for w in y])

    vol = (pi_hi / 4) ** (d // 2) / fac(d // 2) if d % 2 == 0 else pi_hi ** (d // 2) * fac(d // 2) / fac(d)
    gap = V[0] - p[0] - vol * b * U[0]
    assert min(p) >= 0 and U[0] > 0

    if d == 24:
        assert b == F(518250, 1000)
        a24 = fac(12) * (V[0] - p[0]) * (4 / pi_lo) ** 12 / U[0]
        assert 0 < a24 < F(518248, 1000) and gap < 0
        print("control upper", math.ceil(10**9 * a24))
        print("origin", d, math.floor(10**9 * gap), "leaves", half([-x for x in U], pi_lo * s * s), half(V, A * F(h + 35, 100) ** 2))
        print("CONTROL PASS, origin FAIL")
        return

    assert b == EXPECTED_B[d] and gap > 0
    print("origin", d, math.floor(10**9 * gap), "leaves", half([-x for x in U], pi_lo * s * s), half(V, A * F(h + 35, 100) ** 2))

    norm = sum(f[i] ** 2 * Lcoef(i, 0) for i in range(n + 1))
    r = math.ceil(float(norm**2 / (2 * s * s) ** d) ** 0.25) + 1
    assert norm**2 < r**4 * (2 * s * s) ** d
    assert (2 * (2 * pi_hi) ** 4 * r) ** 2 * vol * 2**d * 105 < 496**2 * math.prod(d + i for i in (2, 4, 6, 8))
    assert abs(12 * Ah**2 * (2 * V[2] - 2 * V[1] + V[0])) < 4
    assert sum(abs(v) * (100 * Ah) ** i for i, v in enumerate(V)) < 10**54
    assert sum(p) < 5000 and b > 2 and 100 * Ah < 128

    G, L, B = 3200, 16000, 1000
    mid = h * G // 100
    q = 35 * G // 100
    top, low = mid + q, mid - q
    Q = 10**92

    def hor(c):
        z = [round(Q * x) for x in c[::-1]]

        def ev(i, m):
            t = 0
            for x in z:
                t = t * i // m + x
            return t

        return ev

    R = hor([v * (100 * A) ** i for i, v in enumerate(V)])
    E = hor([(-100 * A / 128) ** i / fac(i) for i in range(67)])

    c = [F(1)]
    for j in range(1, 61):
        c.append(-c[-1] * 16 * pi_lo * pi_lo / (j * (a + j)))
    ball = hor(c[:-1])

    def H(i, gstep=G):
        e = E(i * i, 100 * gstep * gstep)
        for _ in range(7):
            e = e * e // Q
        return e * R(i * i, 100 * gstep * gstep) // Q

    end = 2 * top + 512
    assert end + 1 < 10 * G and min(1, 10**7 * (2 * q - 1) ** 2 // q**4) == 1

    Y = [H(i) for i in range(-1, end + 2)]
    pw, ps = round(2 * Q * p[0]), round(Q * sum(p))
    W, N, D_arr, A2 = [], [], [], []
    for i in range(end + 1):
        w = Q * max(0, q * q - (i - mid) ** 2) ** 2 // q**4
        W.append(w)
        N.append(Y[i + 1] + w * (pw - w * ps // (C * Q)) // (C * Q))
        D_arr.append(round(b * Q) - 2 * ball(i * i, 256 * G * G) ** 2 // Q)
        A2.append(abs(Y[i] + Y[i + 2] - 2 * Y[i + 1]) * G * G)

    M = []
    for i in range(end):
        z = max(A2[i:i + 2]) + Q // 90000
        if low <= i < top:
            z += 66 * (pw * C + ps) // C**2
        v = min(N[i:i + 2]) - z // (8 * G**2) - Q // 10**20
        if i < top and v <= 0:
            def sample(j):
                w = Q * max(0, (64 * q) ** 2 - (j - 64 * mid) ** 2) ** 2 // (64 * q) ** 4
                return H(j, 64 * G) + w * (pw - w * ps // (C * Q)) // (C * Q)
            assert min(sample(64 * i + l) for l in range(65)) > z // (8 * (64 * G) ** 2) + Q // 10**20
        y = max(D_arr[i:i + 2]) + Q // (4 * G**2) + Q // 10**20
        M.append(min(10**15, max(0, 10**6 * C * C * v // y)))

    M = np.array(M)
    W = np.array([10**7 * w // Q for w in W])

    Z = [F(0)] * len(p)
    v_poly, u_poly = [F(0)] * len(p), [F(1)] + [F(0)] * (len(p) - 1)
    for i, t in enumerate(p):
        Z = [x + t * y for x, y in zip(Z, u_poly)]
        v_poly, u_poly = u_poly, [((2 * i + d - 2) * x - i * y) / (i + d - 2) for x, y in zip([F(0)] + u_poly, v_poly)]

    pol = hor(Z)
    P = np.array([pol(i, L) * 10**8 // Q for i in range(-L, L + 1)])
    K = np.array([ball(i, 64 * B) ** 2 * 10**14 // Q**2 for i in range(56 * B + 1)])

    p4 = sum(x * math.prod(F((i - j) * (i + d - 2 + j), d - 1 + 2 * j) for j in range(4)) for i, x in enumerate(p))
    assert p4 < 10**9

    def fix(y, Hstep, Den, M4):
        z = np.abs(np.diff(y, n=2))
        v = np.maximum(np.r_[z[0], z], np.r_[z, z[-1]])
        return np.maximum(np.r_[v[0], v], np.r_[v, v[-1]]) // 8 + 4 + M4 * Den // (4 * Hstep**4)

    left, right = mid - G * 16 // 100, mid + G * 16 // 100
    i, j = left, right
    y = N[i:j + 1]
    g = b - 2
    n2 = (F(max(A2[i:j + 1]), Q) + F(1, 90000)) * C * C + 66 * (2 * p[0] * C + sum(p))
    m0 = (F(max(map(abs, y)) * C * C, Q) + n2 / (8 * G**2) + 1) / g
    m1 = (F(max(abs(v1 - v2) for v1, v2 in zip(y, y[1:])) * G * C * C, Q) + n2 / G + 1 + 2 * m0) / g
    m2 = (n2 + 4 * m1 + 2 * m0) / g

    def norms(y_arr, hstep, Den):
        a0v, b0v, c0v = [int(max(abs(np.diff(y_arr, n=k)))) for k in range(3)]
        return [F((v + 2**k) * hstep**k, Den) for k, v in enumerate([a0v, b0v, c0v])]

    x_lo, y_hi = F(i, G), F(j, G)
    t_val = y_hi / x_lo**2
    assert 1 - y_hi * y_hi / (2 * x_lo * x_lo) >= F(38, 100) and 1 - x_lo * x_lo / (2 * y_hi * y_hi) <= F(60, 100)

    k0, k1, k2 = norms(K[int((x_lo * x_lo - y_hi * y_hi / 4) * B):int((y_hi * y_hi - x_lo * x_lo / 4) * B) + 2], B, 10**14)
    k0 += F(1, 900)
    k1 += F(1, 900)
    k2 += F(1, 400)
    K = K // 10**5

    a0, a1, a2 = norms(P[138 * L // 100 - 1:160 * L // 100 + 2], L, 10**8)
    a2 += 2
    a1 += a2 / L
    a0 += a1 / L

    val = 3 * (
        k0 * m2 + y_hi * k1 * m1
        + m0 * (F(9, 4) * y_hi * y_hi * k2 + F(5, 2) * k1)
        + 132 * a0 + 18 * a1 * t_val + 3 * (a2 * t_val * t_val + a1 / x_lo**2)
    )
    curv = int(val) + 1
    P = P + fix(P, L, 10**8, 10**9)
    P[[0, 1, -2, -1]] += 600
    K = K - fix(K, B, 10**9, 1)

    assert max(abs(np.diff(P))) < 10**9
    assert max(abs(P)) < 5001 * 10**8
    assert max(abs(K)) <= 10**9

    def query(y_arr, func):
        arr = [y_arr]
        k = 1
        while k * 2 <= len(y_arr):
            arr.append(func(arr[-1][:-k], arr[-1][k:]))
            k *= 2
        mat = np.zeros((len(arr), len(y_arr)), np.int64)
        for jj, vv in enumerate(arr):
            mat[jj, :len(vv)] = vv
        I_arr = np.array([ii.bit_length() - 1 for ii in range(len(y_arr) + 1)])

        def get(l, r):
            assert np.all((0 <= l) & (l <= r) & (r < len(y_arr)))
            jj = I_arr[r - l + 1]
            return func(mat[jj, l], mat[jj, r + 1 - (1 << jj)])

        return get

    kernel = query(np.maximum(0, K), np.minimum)
    angular = query(P, np.maximum)

    def tri(u, k):
        assert u.dtype == np.int64 and u.min() >= 0 and u.max() + k <= end
        hi = u + k
        m, w_l, v_h = mi[u], wl[u], wh[u]
        bound = 0
        for idx in (0, 1, 2):
            jj, ll = idx - 1, idx - 2
            aa, cc, tt = u[jj], u[ll], u[idx]
            AA, BB, TT = hi[jj], hi[ll], hi[idx]
            yy = aa * aa + cc * cc
            YY = AA * AA + BB * BB
            e = np.maximum(0, (2 * yy - TT * TT) * B // (4 * G * G))
            ff = -((tt * tt - 2 * YY) * B // (4 * G * G))
            jl = np.minimum(kernel(e, ff), 10**18 // (1 + m[idx] // 1000))
            yy = yy - TT * TT
            YY = YY - tt * tt
            ac, ab = np.maximum(1, 2 * aa * cc), 2 * AA * BB
            e = np.clip(yy * L // np.where(yy < 0, ac, ab), -L, L) + L
            ff = np.clip(-((-YY) * L // np.where(YY < 0, ab, ac)), -L, L) + L
            zz = angular(e, ff)
            b1 = np.where(zz > 0, v_h[jj], w_l[jj])
            b2 = np.where(zz > 0, v_h[ll], w_l[ll])
            bound = bound + m[idx] * (jl // 1000) + (m[idx] // 1000) * (jl % 1000) + (-zz * b1 // 10**7) * b2 // 10**3
        return bound

    VM = np.array([min(10**15, max(0, 10**6 * C * C * (vv - Q // 10**20) // (yy + Q // 10**20))) for vv, yy in zip(N, D_arr)])
    assert max(VM[left:right + 1]) < 5 * 10**9

    # Explicit degenerate zero-side (0, r, r) and collapsed-triangle (0, 0, 0) checks
    # matching d27-32, d33-38, and d39-44.
    jlo = int(min(K[low**2 * B // G**2:-(-top**2 * B // G**2) + 1]))
    zero = F(int(VM[0]) * max(0, jlo), 10**15) - sum(p)
    assert zero > 0 and V[0] > 0
    print("zero side lower on support", math.floor(zero), "collapsed positive")

    def vertex(u):
        m, w = VM[u], W[u]
        total = 0
        for idx in range(3):
            aa, cc, tt = u[idx - 1], u[idx - 2], u[idx]
            yy = aa * aa + cc * cc
            e, rem = np.divmod((2 * yy - tt * tt) * B, 4 * G * G)
            assert np.all((e >= 0) & (e + 1 < len(K)))
            jl = np.maximum(0, K[e] + (K[e + 1] - K[e]) * rem // (4 * G * G))
            ac = 2 * aa * cc
            e, rem = np.divmod((yy - tt * tt) * L, ac)
            e += L
            assert np.all((e >= 0) & (e + 1 < len(P)))
            zz = P[e] - ((P[e] - P[e + 1]) * rem // ac)
            b1 = w[idx - 1] + np.where(zz > 0, 2, -1)
            b2 = w[idx - 2] + np.where(zz > 0, 2, -1)
            total = total + m[idx] * jl // 1000 + (-zz * b1 // 10**7) * b2 // 10**3
        return total

    def batch(t_arr, k):
        z = t_arr[:, tri(t_arr, k) < 0]
        use = (z[0] >= left) & (z[2] + k <= right)
        if use.any() and k <= 16:
            aa = z[:, use]
            bb, ind = np.unique(((aa[:, None, :] + k * dx) * np.array([1, 65536, 65536**2])[:, None, None]).sum(0), return_inverse=True)
            pts = np.array([bb % 65536, (bb >> 16) % 65536, bb >> 32])
            ok = vertex(pts) > curv * k * k * 10**12 // (8 * G * G)
            use[use] = ok[ind].reshape(8, -1).all(0)
            z = z[:, ~use]
        return z

    dx = np.indices((2, 2, 2)).reshape(3, 8, 1)

    def sel(u, k):
        xv, yv, zv = u
        return u[:, (xv <= yv) & (yv <= zv) & (yv < top) & (yv + k > low) & ((xv + k > low) | (zv < top)) & (zv <= xv + yv + 2 * k)]

    k = 512
    u = sel(np.array([(xv, yv, zv) for xv in range(0, top, k) for yv in range(xv, top, k) for zv in range(yv, 2 * top, k)]).T, k)

    def tab(v_arr, func, kstep):
        jstep = 1
        while jstep < kstep:
            v_arr = func(v_arr[:-jstep], v_arr[jstep:])
            jstep *= 2
        return v_arr

    trace = []
    while k:
        mi = tab(M, np.minimum, k)
        wl = tab(np.maximum(0, np.minimum(W[:-1], W[1:]) - 1), np.minimum, k)
        wh = tab(np.where(np.maximum(W[:-1], W[1:]) > 0, np.minimum(10**7, np.maximum(W[:-1], W[1:]) + 2), 0), np.maximum, k)
        q_arr = np.hstack([batch(t_arr, k) for t_arr in np.array_split(u, u.shape[1] // 18000 + 1, axis=1)])
        trace.append(q_arr.shape[1])
        if q_arr.shape[1] == 0:
            break
        assert k > 1 and q_arr.shape[1] < 65000
        k //= 2
        u = sel((q_arr[:, None, :] + k * dx).reshape(3, -1), k)

    assert trace[-1] == 0
    print("passed", d, b, curv, trace)
    print("BESSEL PASS", d, b)


def main() -> None:
    args = sys.argv[1:]
    bessel_only = "--bessel-only" in args
    selected = [int(a) for a in args if a.isdigit()]
    if selected:
        primal_dual_dims = [d for d in selected if d in DIMS]
        bessel_dims = [d for d in selected if d in ALL_BESSEL]
    else:
        primal_dual_dims = list(DIMS)
        bessel_dims = list(ALL_BESSEL)

    if not bessel_only:
        for d in primal_dual_dims:
            verify_primal(d)
        for d in primal_dual_dims:
            verify_dual(d)
    for d in bessel_dims:
        verify_bessel(d)
    print("D21-26 REPLAY PASS")


if __name__ == "__main__":
    main()
