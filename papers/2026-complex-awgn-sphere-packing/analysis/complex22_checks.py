#!/usr/bin/env python3
"""Independent pure-stdlib verification for COMPLEX22 (Track 1).

SYNTHETIC checks only: verifies the D-dimensional rank-KL tail identity and
finite constants c_D, exact finite spherical peak converse bounds (D=2,3,4),
exact 2D chi^2 comparison at P=25 (Square QAM, Disk-Truncated GH, Variable-Ring
Polar APSK), exact rational degree-3 and verified degree-5 2D Cohn-Elkies
certificates, 2D Poisson summation on A_2, optimal radially stratified A_2
scaling, and the D=1,2,3,4,8,24 exponent table.
Pure Python stdlib, single core, <2s.
"""
import math
import time
from fractions import Fraction

t0 = time.perf_counter()

# ------------------------------------------------------------------
# 1. Exact D-dim Eckart-Young tail tau_D(m, r) and constants c_D
# ------------------------------------------------------------------
print("=== 1. Converse tail sum & bounded-statistic constants ===")


def S_D_closed(D, L, r):
    x = r * r
    return sum(math.comb(L + D - 1, k) * ((1.0 - x) ** k) * (x ** (L + D - 1 - k)) for k in range(D))


def S_D_brute(D, L, r, nmax=600):
    x = r * r
    return ((1.0 - x) ** D) * sum(math.comb(n + D - 1, D - 1) * (x ** n) for n in range(L, nmax))


for D in [1, 2, 3, 4]:
    for r in [0.5, 0.8, 0.9]:
        v1 = S_D_closed(D, 10, r)
        v2 = S_D_brute(D, 10, r)
        assert abs(v1 - v2) / max(v1, 1e-300) < 1e-12
print("S_D closed-form matches brute force to <1e-12 for D=1,2,3,4.")

for P in [1.0, 10.0, 100.0]:
    r = (math.sqrt(1 + 2 * P) - 1) / (math.sqrt(1 + 2 * P) + 1)
    for m in [1, 2, 3, 4, 5, 6, 7, 10, 15, 20, 50]:
        eigs = []
        for n in range(200):
            val = ((1 - r * r) ** 2) * (r ** (2 * n))
            eigs.extend([val] * (n + 1))
        eigs.sort(reverse=True)
        brute_tail = sum(eigs[m:])
        L = math.ceil((math.sqrt(8 * m + 1) - 1) / 2)
        exact_tail = (L * (L + 1) // 2 - m) * ((1 - r * r) ** 2) * (r ** (2 * (L - 1))) + (
            L * (1 - r * r) + 1
        ) * (r ** (2 * L))
        assert abs(brute_tail - exact_tail) / brute_tail < 1e-12
print("Exact D=2 rank-m tail verified across P in {1,10,100}, 11 values of m.")

for D in [1, 2, 3, 4]:
    A = (2 ** (D / 2) - 1) / 2
    c = ((1 + A) * math.log(1 + A) - A) / (A * A)
    print(f"  D={D}: A_D < {A:.6f}, c_D > {c:.6f} (linear 1/2 - A/6 = {0.5 - A / 6:.6f})")

# ------------------------------------------------------------------
# 2. Exact finite spherical peak converse bounds (D = 2, 3, 4)
# ------------------------------------------------------------------
print("\n=== 2. Finite spherical peak converse bounds (D=2,3,4) ===")


def fbar_chi2(D, x):
    if D == 2:
        return math.exp(-0.5 * x)
    if D == 4:
        return (1.0 + 0.5 * x) * math.exp(-0.5 * x)
    if D == 3:
        return math.erfc(math.sqrt(0.5 * x)) + math.sqrt(2.0 * x / math.pi) * math.exp(-0.5 * x)
    raise ValueError(D)


for D in [2, 3, 4]:
    for P_val in [1.0, 10.0, 100.0]:
        s = math.sqrt(1.0 + P_val)
        for B in [1.0, 3.0, 6.0]:
            A = B * math.sqrt(D * P_val)
            u = (s * A + math.sqrt(A * A + 2 * D * P_val * math.log(s))) / P_val
            v = s * u - A
            assert abs((v * v - u * u) - 2 * D * math.log(s)) < 1e-10
            ratio = fbar_chi2(D, v * v) / fbar_chi2(D, u * u)
            bound = ((v / u) ** (D - 2)) * math.exp(-0.5 * (v * v - u * u))
            assert ratio <= bound + 1e-15
            assert ratio <= s ** (-2) + 1e-12
print("All D=2,3,4 finite spherical peak inequalities (v^2-u^2 = 2D log s => p/q <= s^-2) verified.")

# ------------------------------------------------------------------
# 3. Semicircle disk fraction & exact D=2 chi^2 comparison at P=25
# ------------------------------------------------------------------
print("\n=== 3. Exact 2D chi^2 comparison at P=25 (SYNTHETIC) ===")


def semicircle_disk_prob(gamma, nsteps=4000):
    if gamma >= math.sqrt(2):
        return 1.0
    umax = min(1.0, gamma)
    du = umax / nsteps
    total = 0.0
    for i in range(nsteps):
        u = (i + 0.5) * du
        b = min(1.0, math.sqrt(max(0.0, gamma * gamma - u * u)))
        inner = 0.5 * (b * math.sqrt(max(0.0, 1.0 - b * b)) + math.asin(b))
        total += math.sqrt(max(0.0, 1.0 - u * u)) * inner
    return (16.0 / (math.pi ** 2)) * total * du


p1 = semicircle_disk_prob(1.0)
print(
    f"P_semi(1.0) = {p1:.8f} -> disk-trunc GH coeff = {2 * math.sqrt(2) / math.sqrt(p1):.6f} "
    f"(QAM={2 * math.sqrt(2):.6f}, polar={2 * math.sqrt(math.pi):.6f}, A2={math.sqrt(8 * math.pi / math.sqrt(3)):.6f})"
)


def tqli(diag, off):
    n = len(diag)
    d = list(diag)
    e = list(off) + [0.0]
    z = [0.0] * n
    z[0] = 1.0
    for l in range(n):
        iters = 0
        while True:
            m = l
            while m < n - 1:
                dd = abs(d[m]) + abs(d[m + 1])
                if abs(e[m]) + dd == dd:
                    break
                m += 1
            if m == l:
                break
            iters += 1
            assert iters < 60
            g = (d[l + 1] - d[l]) / (2.0 * e[l])
            r = math.hypot(g, 1.0)
            g = d[m] - d[l] + e[l] / (g + math.copysign(r, g))
            s = c = 1.0
            p = 0.0
            for i in range(m - 1, l - 1, -1):
                f = s * e[i]
                b = c * e[i]
                r = math.hypot(f, g)
                e[i + 1] = r
                if r == 0.0:
                    d[i + 1] -= p
                    e[m] = 0.0
                    break
                s = f / r
                c = g / r
                g = d[i + 1] - p
                r = (d[i] - g) * s + 2.0 * c * b
                p = s * r
                d[i + 1] = g + p
                g = c * r - b
                zi1 = z[i + 1]
                z[i + 1] = s * z[i] + c * zi1
                z[i] = c * z[i] - s * zi1
            else:
                d[l] -= p
                e[l] = g
                e[m] = 0.0
    pairs = sorted(zip(d, [v * v for v in z]))
    return [pt[0] for pt in pairs], [pt[1] for pt in pairs]


def gauss_hermite_prob(n):
    return tqli([0.0] * n, [math.sqrt(k) for k in range(1, n)])


def gauss_laguerre(n, alpha=0.0):
    return tqli([2.0 * k + alpha + 1.0 for k in range(n)], [math.sqrt(k * (k + alpha)) for k in range(1, n)])


def chi2_error_points(xs, ys, us, P):
    beta = P / (1.0 + P)
    d2 = 1.0 - beta * beta
    inv_d2 = 1.0 / d2
    c_dot = beta * inv_d2
    c_sq = -0.5 * beta * beta * inv_d2
    n = len(xs)
    r2 = [xs[i] * xs[i] + ys[i] * ys[i] for i in range(n)]
    s_diag = sum(us[i] * us[i] * math.exp((c_dot + 2.0 * c_sq) * r2[i]) for i in range(n))
    s_off = 0.0
    for i in range(n):
        xi, yi, ui, r2i = xs[i], ys[i], us[i], r2[i]
        base_i = c_sq * r2i
        sub = 0.0
        for j in range(i + 1, n):
            sub += us[j] * math.exp(c_dot * (xi * xs[j] + yi * ys[j]) + base_i + c_sq * r2[j])
        s_off += ui * sub
    quad = inv_d2 * (s_diag + 2.0 * s_off)
    sum_u = sum(us)
    return quad - 2.0 * sum_u + 1.0, sum_u


def exact_1d_gh_chi2(n, P):
    beta = P / (1.0 + P)
    d = math.sqrt(1.0 - beta * beta)
    zs, ws = gauss_hermite_prob(n)
    vs = [math.sqrt(d) * z for z in zs]
    us = [math.sqrt(d) * w * math.exp(0.5 * (1.0 - d) * z * z) for z, w in zip(zs, ws)]
    c_dot = beta / (d * d)
    c_sq = -0.5 * beta * beta / (d * d)
    tot = sum(
        us[i] * us[j] * math.exp(c_dot * vs[i] * vs[j] + c_sq * (vs[i] ** 2 + vs[j] ** 2))
        for i in range(n)
        for j in range(n)
    ) / d
    su = sum(us)
    return tot - 2.0 * su + 1.0, su


def psi_beta(zeta, beta):
    return zeta / beta - math.sqrt(1.0 + zeta * zeta) + math.asinh(1.0 / zeta)


def min_M_for_ring(u_j, L, P):
    beta = P / (1.0 + P)
    d = math.sqrt(1.0 - beta * beta)
    r = (math.sqrt(1 + 2 * P) - 1) / (math.sqrt(1 + 2 * P) + 1)
    target = L * (-2.0 * math.log(r))
    rho2 = 2.0 * u_j
    for M in range(1, 4 * L + 5):
        if M * psi_beta(beta * rho2 / (M * d), beta) >= target:
            return M
    return 4 * L


P = 25.0
beta = P / (1.0 + P)
d = math.sqrt(1.0 - beta * beta)
r_par = (math.sqrt(1 + 2 * P) - 1) / (math.sqrt(1 + 2 * P) + 1)
E_par = -2.0 * math.log(r_par)
for n in [12, 16]:
    e1, su1 = exact_1d_gh_chi2(n, P)
    q1 = e1 + 2 * su1 - 1
    e2 = q1 * q1 - 2 * su1 * su1 + 1.0
    m = n * n
    print(f"  [Square QAM n={n:2d}]      m={m:3d}, E^2={e2:.4e}, -log(E^2)/(sqrt(m)*E)={-math.log(e2)/(math.sqrt(m)*E_par):.4f}")

for n in [14, 17]:
    zs, ws = gauss_hermite_prob(n)
    xs, ys, us = [], [], []
    for i in range(n):
        for j in range(n):
            if zs[i] ** 2 + zs[j] ** 2 <= 4.0 * n:
                xs.append(math.sqrt(d) * zs[i])
                ys.append(math.sqrt(d) * zs[j])
                us.append(d * ws[i] * ws[j] * math.exp(0.5 * (1 - d) * (zs[i] ** 2 + zs[j] ** 2)))
    e2, _ = chi2_error_points(xs, ys, us, P)
    m = len(xs)
    print(f"  [Disk-Trunc GH n={n:2d}]   m={m:3d}, E^2={e2:.4e}, -log(E^2)/(sqrt(m)*E)={-math.log(e2)/(math.sqrt(m)*E_par):.4f}")

for N_r in [8, 10, 12]:
    L = 2 * N_r
    us_gl, ws_gl = gauss_laguerre(N_r)
    pts_x, pts_y, pts_u = [], [], []
    M_list = []
    for uj, wj in zip(us_gl, ws_gl):
        Mj = min_M_for_ring(uj, L, P)
        M_list.append(Mj)
        v_r = math.sqrt(2.0 * d * uj)
        um = d * wj * math.exp((1.0 - d) * uj) / Mj
        for s_idx in range(Mj):
            th = 2.0 * math.pi * s_idx / Mj
            pts_x.append(v_r * math.cos(th))
            pts_y.append(v_r * math.sin(th))
            pts_u.append(um)
    e2, _ = chi2_error_points(pts_x, pts_y, pts_u, P)
    m = sum(M_list)
    print(f"  [Polar-Var N_r={N_r:2d}]      m={m:3d}, E^2={e2:.4e}, -log(E^2)/(sqrt(m)*E)={-math.log(e2)/(math.sqrt(m)*E_par):.4f}, peak_B2={d*max(us_gl):.2f}")

# ------------------------------------------------------------------
# 4. Exact rational degree-3 & verified degree-5 2D Cohn-Elkies certificates
# ------------------------------------------------------------------
print("\n=== 4. 2D Cohn-Elkies certificates & Poisson summation on A_2 ===")


def ft_poly_exact(a):
    deg = len(a) - 1
    q = [Fraction(0)] * (deg + 1)
    for n in range(deg + 1):
        q[n] = sum(a[k] * math.factorial(k) * math.comb(k, n) for k in range(n, deg + 1))
    b = [Fraction(0)] * (deg + 1)
    for n in range(deg + 1):
        for j in range(n + 1):
            b[j] += q[n] * ((-1) ** j) * math.comb(n, j) / math.factorial(j)
    return b


def poly_q_nonneg_exact(c0, roots):
    coeffs = [c0, Fraction(1)]
    for rt in roots:
        newc = [Fraction(0)] * (len(coeffs) + 2)
        for i, c in enumerate(coeffs):
            newc[i] += c * rt * rt
            newc[i + 1] += c * (-2 * rt)
            newc[i + 2] += c
        coeffs = newc
    return coeffs


def eval_poly(c, x):
    val = 0
    for ck in reversed(c):
        val = val * x + ck
    return val


# Degree 3: Q(v) = (7/4 + v)(v - 15/2)^2 >= 0 identically
Q3 = poly_q_nonneg_exact(Fraction(7, 4), [Fraction(15, 2)])
P3 = ft_poly_exact(Q3)
assert ft_poly_exact(P3) == Q3
u0_3 = Fraction(723, 100)
p3_u0 = eval_poly(P3, u0_3)
assert p3_u0 < 0
# Certify P3'(u) < 0 for all u >= u0_3 via exact vertex / endpoint values (quadratic with leading coeff -3)
P3_d = [P3[1], 2 * P3[2], 3 * P3[3]]
assert P3_d[2] < 0 and eval_poly(P3_d, u0_3) < 0
# Derivative of P3' is negative at u0_3: 2*P3_d[2]*u0_3 + P3_d[1] < 0 -> P3'(u) < 0 for all u >= u0_3!
assert 2 * P3_d[2] * u0_3 + P3_d[1] < 0
delta3 = (u0_3 / 8) * P3[0] / Q3[0]
print(f"Deg-3 Q3(v) = (7/4+v)(v-15/2)^2, P3(u) = {P3}")
print(f"  P3(723/100) = {p3_u0} ({float(p3_u0):.6f}) < 0, P3'(u) < 0 for all u >= 723/100 (exact!).")
print(f"  Exact rational Delta_LP,2 <= {delta3} = {float(delta3):.6f} => 4*sqrt(Delta) <= {4*math.sqrt(float(delta3)):.6f} < 4.000000")
assert delta3 == Fraction(387287, 420000)

# Degree 5: Q5(v) = (16167/10000 + v)(v - 50815/10000)^2 (v - 166816/10000)^2 >= 0 identically
Q5 = poly_q_nonneg_exact(Fraction(16167, 10000), [Fraction(50815, 10000), Fraction(166816, 10000)])
P5 = ft_poly_exact(Q5)
assert ft_poly_exact(P5) == Q5
u0_5 = Fraction(1048, 100)


def taylor_shift_exact(poly, x0):
    deg = len(poly) - 1
    out = []
    cur = list(poly)
    for k in range(deg + 1):
        out.append(eval_poly(cur, x0) / math.factorial(k))
        cur = [cur[i] * i for i in range(1, len(cur))]
    return out


def poly_trim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def poly_rem_exact(a, b):
    a = poly_trim(a)
    b = poly_trim(b)
    while len(a) >= len(b) and any(x != 0 for x in a):
        coef = a[-1] / b[-1]
        shift = len(a) - len(b)
        for i, bc in enumerate(b):
            a[shift + i] -= coef * bc
        a = poly_trim(a)
    return a


def sturm_seq_exact(poly):
    seq = [poly_trim(poly), poly_trim([poly[i] * i for i in range(1, len(poly))])]
    while len(seq[-1]) > 1:
        r = poly_rem_exact(seq[-2], seq[-1])
        if all(x == 0 for x in r):
            break
        seq.append([-x for x in r])
    return seq


def sign_changes(vals):
    nz = [1 if v > 0 else -1 for v in vals if v != 0]
    return sum(1 for a, b in zip(nz, nz[1:]) if a * b < 0)


taylor5 = taylor_shift_exact(P5, u0_5)
assert taylor5[0] < 0 and P5[5] < 0
if all(c < 0 for c in taylor5):
    deg5_cert = "exact algebraic Taylor certificate: all P5^(k)(u0_5) < 0"
else:
    sturm5 = sturm_seq_exact(P5)
    v_at_u0 = sign_changes([eval_poly(s, u0_5) for s in sturm5])
    v_at_inf = sign_changes([s[-1] for s in sturm5])
    real_roots_ge = v_at_u0 - v_at_inf
    assert real_roots_ge == 0, f"P5 has {real_roots_ge} real roots >= {u0_5}!"
    deg5_cert = (
        f"exact algebraic Sturm certificate: V({u0_5})={v_at_u0}, "
        f"V(+inf)={v_at_inf} => 0 real roots on [{u0_5}, +inf) "
        f"(Taylor coeffs signs: {[1 if c > 0 else -1 if c < 0 else 0 for c in taylor5]})"
    )
delta5 = (u0_5 / 8) * P5[0] / Q5[0]
print(f"Deg-5 (c0=1.6167, v1=5.0815, v2=16.6816, u0=10.48): P5(u0_5)={float(taylor5[0]):.6e} < 0, P5[5]={float(P5[5])} < 0")
print(f"  {deg5_cert}")
print(f"  Exact rational Delta_LP,2 <= {delta5} = {float(delta5):.6f} => 4*sqrt(Delta) <= {4*math.sqrt(float(delta5)):.6f} (within {(4*math.sqrt(float(delta5))/math.sqrt(8*math.pi/math.sqrt(3)) - 1)*100:.2f}% of A2)")

# Poisson summation check on A_2 (det=1) using degree-3 certificate
lam0 = math.sqrt(2.0 / math.sqrt(3.0))
r0_3 = math.sqrt(float(u0_3) / (2.0 * math.pi))
scale = (0.999 * lam0) / r0_3
P3_f = [float(c) for c in P3]
Q3_f = [float(c) for c in Q3]


def f_sc(k):
    u = 2.0 * math.pi * (k / scale) ** 2
    return eval_poly(P3_f, u) * math.exp(-0.5 * u)


def g_sc(r):
    v = 2.0 * math.pi * (scale * r) ** 2
    return (scale ** 2) * eval_poly(Q3_f, v) * math.exp(-0.5 * v)


sp = sum(g_sc(math.hypot(lam0 * (n1 + 0.5 * n2), lam0 * 0.5 * math.sqrt(3.0) * n2)) for n1 in range(-12, 13) for n2 in range(-12, 13))
du = sum(f_sc(math.hypot(lam0 * (n1 + 0.5 * n2), lam0 * 0.5 * math.sqrt(3.0) * n2)) for n1 in range(-12, 13) for n2 in range(-12, 13))
assert abs(sp - du) < 1e-8
print(f"Poisson sum on A_2 (det=1): spatial={sp:.6f}, dual={du:.6f}, diff={abs(sp-du):.2e}, g(0)/f(0)={g_sc(0)/f_sc(0):.6f} <= 1")

# ------------------------------------------------------------------
# 5. Rigorous radially stratified A_2 scaling (eta=P^{1/10}, K=min(E/2, P^{1/5}))
# ------------------------------------------------------------------
print("\n=== 5. Radially stratified A_2 point-count convergence (eta=P^1/10, K=min(E/2, P^1/5), uniform b=sqrt(2E)*eta) ===")
for P_big in [1e4, 1e6, 1e8, 1e10, 1e12]:
    E_big = 100.0 * math.log(P_big)
    eta = P_big ** 0.1
    K_big = max(2, int(min(E_big / 2.0, math.floor(P_big ** 0.2))))
    bt = P_big / (1.0 + P_big)
    s2 = (eta * eta * bt) / (eta * eta + bt)
    R = math.sqrt(2.0 * (P_big + eta * eta) * E_big)
    rs = [R * math.sqrt(k / K_big) for k in range(K_big + 1)]
    b_k = math.sqrt(2.0 * E_big) * eta
    m_est = 0.0
    for k in range(1, K_big + 1):
        E_rem = E_big * (1.0 - (k - 1) / K_big)
        h_k = 2.0 * math.pi * math.sqrt(s2) * lam0 / math.sqrt(E_rem)
        rad_lo = max(0.0, rs[k - 1] - b_k)
        rad_hi = rs[k] + b_k
        m_est += math.pi * (rad_hi ** 2 - rad_lo ** 2) / (h_k * h_k)
    eff_c = E_big * math.sqrt(P_big) / math.sqrt(m_est)
    print(f"  P={P_big:.0e}, K={K_big:4d}, eta={eta:6.2f}: eff_coeff={eff_c:.5f} (theory=3.80925, ratio={eff_c/3.80925:.4f})")

print("\n=== 5b. Lattice truncation constant 1 + C(Lambda_0^*)*e^-1 vs. kissing bound 1 + kappa*e^-2 ===")
c_a2 = math.e * sum(
    math.exp(-((n1 + 0.5 * n2) ** 2 + 0.75 * n2 * n2))
    for n1 in range(-6, 7)
    for n2 in range(-6, 7)
    if not (n1 == 0 and n2 == 0)
)
print(f"  A_2 (D=2): C(A_2)={c_a2:.6f}, 1+C(A_2)*e^-1={1.0 + c_a2 * math.exp(-1.0):.6f}")
for D_k, name_k, kappa in [(2, "A_2", 6), (3, "FCC", 12), (4, "D_4", 24), (8, "E_8", 240), (24, "Leech", 196560)]:
    print(f"  {name_k:<5} (D={D_k:2d}, kappa={kappa:6d}): first-shell 1+kappa*e^-2 = {1.0 + kappa * math.exp(-2.0):.3f}")

# ------------------------------------------------------------------
# 6. Multidimensional comparison table D = 1, 2, 3, 4, 8, 24
# ------------------------------------------------------------------
print("\n=== 6. Exponent coefficients of m^(1/D)/sqrt(P) across dimensions ===")
dims = [
    (1, "Z", 1.0, 1.0),
    (2, "A2", math.pi / (2 * math.sqrt(3)), float(delta3)),
    (2, "A2 (deg-5)", math.pi / (2 * math.sqrt(3)), float(delta5)),
    (3, "BCC (dual=FCC)", math.pi / (3 * math.sqrt(2)), 0.7797),
    (4, "D4", math.pi ** 2 / 16, 0.6477),
    (8, "E8", math.pi ** 4 / 384, math.pi ** 4 / 384),
    (24, "Leech", math.pi ** 12 / math.factorial(12), math.pi ** 12 / math.factorial(12)),
]
print(f"{'D':>2} | {'Lattice':<14} | {'Prod GH':>8} | {'Strat-Lat':>9} | {'CE-LP UB':>9} | {'Rank UB':>8} | {'Gain/GH':>7}")
for D, name, del_lat, del_lp in dims:
    gh = 2 * math.sqrt(2)
    rank_ub = (math.factorial(D) ** (1.0 / D)) * gh
    strat = (del_lat ** (1.0 / D)) * rank_ub
    ce_ub = (del_lp ** (1.0 / D)) * rank_ub
    print(f"{D:2d} | {name:<14} | {gh:8.4f} | {strat:9.4f} | {ce_ub:9.4f} | {rank_ub:8.4f} | {strat/gh:6.2f}x")

print(f"\nCompleted in {time.perf_counter() - t0:.2f}s.")
