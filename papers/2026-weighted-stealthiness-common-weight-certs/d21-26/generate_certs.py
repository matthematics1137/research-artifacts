"""Generate exact rational/integer JSON certificates for D = 21, 22, 23, 25, 26
and the D = 24 Leech negative control, matching original_t59/.

Runs the exact LP solvers from original_t59/ once (single-threaded) and saves
exact coefficient records under certificates/. Replay (verify_replay.py) loads
only those saved JSON files and never calls scipy.optimize.linprog.
"""
from __future__ import annotations

import json
import math
import sys
import warnings
from fractions import Fraction as F
from math import comb, factorial as fac, isqrt, pi
from pathlib import Path

import numpy as np
import scipy.optimize as op
import scipy.special as sp
from scipy.linalg import qr, solve_triangular

warnings.filterwarnings("ignore", category=op.OptimizeWarning)

ROOT = Path(__file__).resolve().parent
CERTS = ROOT / "certificates"
CERTS.mkdir(exist_ok=True)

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

DUAL_C = {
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


def gen_primal(d: int) -> None:
    D = 10**11
    n = 20
    N = 4 * n - 1
    j = np.arange(N + 1)
    s = (-1) ** j
    t = np.arange(1, n + 1) / n
    x = n * (4 * pi * t + (3.4 - 7 * n ** (-2 / 3)) * np.maximum(2 * t - 1, 0) ** 4.2) + 0.8 * (d - 8)
    for _ in range(10):
        y = np.r_[x, 0].astype(np.longdouble)
        L = [np.exp(-y / 2)]
        B = [-L[0] / 2]
        for i in range(N):
            L.append(((4 * i + d - 2 * y) * L[-1] - (2 * i + d - 2) * (L[i - 1] if i else 0)) / (2 * i + 2))
            B.append(B[-1] - L[-1] / 2 - L[i] / 2)
        A, B = np.array(L).T, np.array(B).T
        M = np.r_[A[:-1], B[:-1], -A[-1:]][:, 1::2].T.copy()
        for i in range(2 * n):
            k = i + abs(M[i:, i]).argmax()
            M[[i, k]] = M[[k, i]]
            M[i] /= M[i, i]
            M[i + 1:] -= M[i + 1:, i, None] * M[i]
        for i in reversed(range(2 * n)):
            M[:i, -1] -= M[:i, i] * M[i, -1]
        w, v = M[:, -1].reshape(2, n)
        x += v / w
    assert max(abs(v / w)) < 0.001 and min(w) > 0

    C = np.r_[A[1:-1], B[1:-1], -s * A[:-1], -s * B[:-1], A[-1:], s * A[-1:]].astype(float)
    eps = -1e-15 * (13 / x) ** ((d - 1) / 2)
    c = np.linalg.solve(C, np.r_[eps[1:], np.zeros(n - 1), eps, np.zeros(n), 1, 1])
    R = int(x[0] * D) + 3000
    assert R > 0
    g, h = [0], [1]
    P, Q = [0] * (N + 1), [0] * (N + 1)
    scale = 2**N * fac(N)
    for i, z in enumerate(c):
        m = round(z * 1e40) * scale
        for k, v in enumerate(h):
            P[k] -= v * m
            Q[k] += v * m * (-1) ** i
        g, h = h, [(4 * i + d) * v - w - 2 * i * (2 * i + d - 2) * y for v, w, y in zip(h + [0], [0] + h, g + [0, 0])]
        scale //= 2 * i + 2
    assert P[0] < 0 < Q[0]
    rec = {"d": d, "D": D, "N": N, "R": R, "P": [str(v) for v in P], "Q": [str(v) for v in Q]}
    (CERTS / f"primal{d}.json").write_text(json.dumps(rec, indent=1) + "\n")
    print(f"saved primal{d}.json (N={N}, R={R})")


def gen_dual(d: int) -> None:
    R = F(5, 2)
    U = (2 * R) ** d
    x = np.linspace(1, float(R), 70)
    w = np.linspace(d + (1 if d < 24 else 0.3), 2 * d + 18, 93)
    t = np.linspace(0, 73, 295)

    def O(z, j=0):
        return sp.hyp0f1(d / 2 + j, -z * z / 4)

    def refine(arr, a, cut=True):
        i = np.flatnonzero(a)
        j = np.union1d(i[i < len(arr) - 1], i[i > 0] - 1)
        return np.union1d(arr[np.union1d(j, j + 1)] if k >= 1 and cut else arr, (arr[j] + arr[j + 1]) / 2)

    tol = 1e-8
    for k in range(7):
        z, w0 = float(R) * t[:, None], float(R) * w
        q = z * z - w0 * w0
        a, b = O(z), O(z, 1)
        I = (z * z * b * O(w0) - w0 * w0 * a * O(w0, 1)) / np.where(q == 0, 1, q)
        I = np.where(abs(q) < 1e-7, (d * a * a - (d - 2) * a * b + z * z * b * b / d) / 2, I)
        M = np.c_[np.ones_like(z), O(t[:, None] * x), -float(U) * I]
        y = float(U) * b[:, 0] + 1e-5 + 0.1 * np.minimum(t / 40, 1) ** 12
        E = DUAL_CS[d - 17] * w0 ** (-(d - 1) / 2)
        M -= a * M[0]
        y += 1e-13 * float(U) * t**2 * np.exp(-0.12 * t * t) - a[:, 0] * float(U)
        M[0] = 0
        y[0] = 0
        M = np.vstack([M, np.r_[np.zeros(1 + len(x)), -100 * E]])
        y = np.r_[y, -99]
        M = np.vstack([M, np.r_[-1, -np.ones_like(x), float(U) * O(w0, 1)]])
        y = np.r_[y, -float(U)]
        sc = np.r_[100, 2**d * x ** (d - 1), 1e5 * (w / (d + 2)) ** (d - 1)]
        M *= sc
        factor = np.maximum(1, np.max(abs(M), axis=1) * 1e-9)
        y /= factor
        M /= factor[:, None]
        MM = np.r_[M, np.eye(sc.size) * 100]
        yy = np.r_[y, np.zeros_like(sc)]
        L, H, p = qr(MM, mode="economic", pivoting=True)
        c = L.T @ yy
        J = solve_triangular(H, np.eye(sc.size))[np.argsort(p)]
        sol = op.linprog(
            J[0] * 1e3, -1e3 * L, 1e3 * (L @ c - yy),
            bounds=(None, None), method="highs-ds",
            options={"threads": 1, "dual_feasibility_tolerance": tol, "primal_feasibility_tolerance": tol},
        )
        assert sol.success
        u = sc * (J @ (c + sol.x))
        a, b = u[1:1 + len(x)], u[1 + len(x):]
        a[a < 1e-8 * sc[1:1 + len(x)]] = 0
        b[b < 1e-8 * sc[1 + len(x):]] = 0
        if k == 6:
            break
        x, w = refine(x, a), refine(w, b)
        v = sol.ineqlin.marginals
        t = refine(t, v[:len(t)], False)

    A, B = [[(F(float(u)), F(float(v))) for u, v in zip(X, Y) if v > 0] for X, Y in ((x, a), (w, b))]

    Q = 1 << 200

    def o(z, m=d):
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

    C = DUAL_C[d]
    X, Y = A[-1]
    A[-1] = (X, Y - C - sum(a for _, a in A) + U * (1 + sum(b * o(w * R, d + 2) for w, b in B) / Q) + F(1, 1000))
    assert all(1 <= xv <= R and av > 0 for xv, av in A)
    assert all(16 <= wv <= 70 and bv > 0 for wv, bv in B)
    rec = {
        "d": d,
        "C": str(C),
        "R": str(R),
        "T": "75",
        "A": [[str(xv), str(av)] for xv, av in A],
        "B": [[str(wv), str(bv)] for wv, bv in B],
    }
    (CERTS / f"dual{d}.json").write_text(json.dumps(rec, indent=1) + "\n")
    print(f"saved dual{d}.json (|A|={len(A)}, |B|={len(B)})")


def gen_bessel(d: int) -> None:
    target, h, C, s, n = BESSEL_CFG[d]
    b = target / 1000
    hf = h / 100
    sf = s / 100
    m, q = 16, 0.35
    ep = 0.018 if d in (23, 26) else 0.01
    V = (pi / 4) ** (d / 2) / sp.gamma(1 + d / 2)
    ix = np.arange(n + 1)
    N = (n + 1) // 4
    t = np.arange(1, N + 1) / N
    x = N * (4 * pi * t + (3.4 - 7 * N ** (-2 / 3)) * np.maximum(2 * t - 1, 0) ** 4.2) + 9.6
    for j in range(20, d + 1):
        if j > 20:
            x += 0.8
        for _ in range(9):
            y = np.r_[x, 0][:, None]
            A = sp.eval_genlaguerre(ix, j / 2 - 1, y) * np.exp(-y / 2)
            B = -np.cumsum(A, 1) + A / 2
            mass, r = np.linalg.solve(np.r_[A[:-1], B[:-1]][:, 1::2].T, -A[-1, 1::2]).reshape(2, N)
            x += r / mass

    M = None

    def L(r, sg=1):
        xv = (pi * sf ** (2 * sg)) * np.asarray(r) ** 2
        A = np.zeros((n + 1,) + xv.shape)
        A[0] = np.exp(-xv) * (sf ** -d if sg < 0 else 1)
        for i in range(n):
            A[i + 1] = ((2 * i + d / 2 - 2 * xv) * A[i] - (i + d / 2 - 1) * A[i - 1]) / (i + 1)
        T = A.T * sg**ix
        return T if M is None else T @ M

    v = np.sqrt(x / (2 * pi))
    G = L(v / sf) / sf**d
    D = -np.cumsum(G, 1) + G / 2
    G *= mass[:, None]
    D *= mass[:, None]
    Y = np.vstack((L(0, -1), -G, G * (-1) ** ix, -D[1:], D * (-1) ** ix))
    B = np.sqrt(sp.binom(ix + d / 2 - 1, ix))
    M = np.linalg.inv(Y / B) / B[:, None]

    def J(xv):
        return sp.hyp0f1(1 + d / 2, -pi * pi / 4 * xv) ** 2

    def w(r):
        return np.maximum(0, 1 - ((r - hf) / q) ** 2) ** 2

    def P(z):
        i = np.arange(m + 1)
        return sp.eval_gegenbauer(i, d / 2 - 1, z[..., None]) / sp.eval_gegenbauer(i, d / 2 - 1, 1)

    u0 = np.eye(m + 1)[0]

    def numer(r):
        a = w(r)[..., None] / C
        return np.concatenate((L(r, -1), a * (2 * u0 - a)), axis=-1)

    def T(X):
        U = np.zeros((len(X), m + n + 2))
        for j in range(3):
            r, a, c = np.roll(X, j, axis=1).T
            e = a * a + c * c
            U += numer(r) * (J(e / 2 - r * r / 4) / (b - 2 * J(r * r / 4)))[:, None]
            U[:, n + 1:] -= (w(a) * w(c) / C**2)[:, None] * P((e - r * r) / (2 * np.maximum(1e-12, a * c)))
        U[:, n + 1] -= ep / C**2 * (w(X) * w(np.roll(X, 1, axis=1))).sum(1)
        return U

    def rad(X):
        xv, r = X
        return np.vstack((np.pad(-L(xv), ((0, 0), (0, m + 1))), numer(r)))

    scale = np.r_[1, np.full(n, 0.001), np.minimum(0.05 * (1.0 + d / 2) ** np.arange(m + 1) / sp.factorial(np.arange(m + 1)), C * 0.01)]
    rx = [np.union1d(np.linspace(1, np.sqrt(4 * n / pi) / sf, 8 * n), np.maximum(1, v / sf)),
          np.union1d(np.linspace(0, np.sqrt(4 * n / pi) * sf, 8 * n), v * sf)]
    R = rad(rx)
    f0 = np.r_[L(0), 0 * u0]
    obj = f0 * V * b + np.r_[np.zeros(n + 1), u0]
    H0 = np.r_[L(0, -1), u0 * 0]
    vv = hf + np.arange(-3, 4) * 0.04
    core = np.array([sorted((a, a, tv)) for a in vv for tv in np.r_[hf * np.sqrt(1 + np.arange(7) / 2), np.arange(0.2, 2 * a, 0.08), 2 * a] if tv <= 2 * a])
    base = core[np.min(abs(core - hf), axis=1) < 1e-8]
    from itertools import combinations_with_replacement
    core = np.vstack((core, list(combinations_with_replacement(hf + 0.04 * np.arange(-4, 5), 3))))
    X = core
    A = T(X)

    def norm(mat):
        return mat / np.max(abs(mat * scale), axis=1)[:, None]

    old = T(base)
    for k in range(14):
        rr = norm(R)
        rr[:, 0] -= 1e-7
        ar = norm(A)
        if k:
            ar = ar[np.argsort(ar @ z)[:200]]
        Z = np.vstack((rr, ar, norm(old)))
        sol = op.linprog(
            obj * scale, -100 * Z * scale, np.zeros(len(Z)),
            H0[None, :] * scale, [1],
            bounds=[(None, None)] * (n + 1) + [(0, None)] * (m + 1),
            method="highs",
            options=dict(threads=1, dual_feasibility_tolerance=1e-10, primal_feasibility_tolerance=1e-10),
        )
        assert sol.success, sol.message
        old = np.vstack((old, ar[sol.ineqlin.marginals[len(Z) - len(old) - len(ar):len(Z) - len(old)] != 0]))
        z = sol.x * scale
        if k == 13:
            full = np.r_[M @ z[:n + 1], z[n + 1:]]
            f = [F(float(a)) for a in full[:n + 1]]
            p = [F(float(a)) for a in full[n + 1:]]
            (CERTS / f"bessel{d}.json").write_text(json.dumps([[str(a) for a in f], [str(a) for a in p]], indent=1) + "\n")
            print(f"saved bessel{d}.json (n={n}, deg={m})")
            return
        for j in (0, 1):
            xx = rx[j]
            yy = (norm(R) @ z)[slice(None, len(rx[0])) if j == 0 else slice(len(rx[0]), None)]
            idx_v = np.flatnonzero((yy <= np.r_[np.inf, yy[:-1]]) & (yy <= np.r_[yy[1:], np.inf]))
            rx[j] = np.unique(np.r_[xx, (xx[idx_v] + xx[np.maximum(0, idx_v - 1)]) / 2, (xx[idx_v] + xx[np.minimum(len(xx) - 1, idx_v + 1)]) / 2])
            R = rad(rx)
        err = A @ z / np.maximum(1e-10, (w(X) * np.roll(w(X), 1, 1)).sum(1))
        ind = np.argsort(err)
        _, idx = np.unique(np.round(X[ind] / (0.08 * 0.78**k)), axis=0, return_index=True)
        near = X[ind[np.sort(idx)[:35]]]
        Y = near[:, None, :] + 0.035 * 2 ** (-max(0, k - 2)) * (np.indices((3, 3, 3)).reshape(1, 3, -1).transpose(0, 2, 1) - 1)
        Y = Y.reshape(-1, 3)
        xv, yv, tv = Y.T
        Y = Y[(xv >= 0) & (yv >= xv) & (yv >= hf - q) & (yv < hf + q) & (tv >= yv) & (tv <= xv + yv)]
        X = np.unique(np.vstack((core, X[ind[:300]], Y)).round(12), axis=0)
        A = T(X)


if __name__ == "__main__":
    assert __debug__, "Run without -O so assertions remain active."
    for d in DIMS:
        gen_primal(d)
    for d in DIMS:
        gen_dual(d)
    for d in ALL_BESSEL:
        gen_bessel(d)
    print("ALL d21-26 CERTIFICATES GENERATED")
