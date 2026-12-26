# Common-Weight Stealth Radius Certificates (Supplement to Paper B v2)

This supplement provides the exact certificate inputs, verification programs, SHA-256 manifests, and reproduction instructions for the common-weight bounds reported in Tables 6, 7, and 16 of:

> Matthew Schwartz, *Weighted Stealthiness and the Capacity of Finite Gaussian Constellations*, v2 (25 December 2026), DOI [10.5281/zenodo.25639993](https://doi.org/10.5281/zenodo.25639993).

The main Paper B v2 artifact release ([weighted-stealthiness-gaussian-capacity-v2-v2.0.0](https://github.com/matthematics1137/research-artifacts/releases/tag/weighted-stealthiness-gaussian-capacity-v2-v2.0.0)) bundled the 17 new direct-weighted certificates (`D = 3..7, 43..54`) and Lean 4.24.0 modules, omitting the earlier common-weight JSON inputs referenced in Table 16. This standalone supplement supplies:

- All **55 distinct Table 16 JSON files** (`primal`, `dual`, and `bessel` for `D = 27..44`, plus the `D = 24` Leech negative control, repeated identically in each block), matching every SHA-256 digest in Table 16 byte-for-byte.
- Exact verification code, archived receipts, and replay scripts for `d27-32/`, `d33-38/`, and `d39-44/`.
- Reproducible exact rational/integer JSON certificates (`d21-26/certificates/`) and a pure-replay verifier (`d21-26/verify_replay.py`, requiring no LP solver) for the five earlier dimensions (`D = 21, 22, 23, 25, 26`) plus the `D = 24` Leech negative control, together with the untouched original scripts under `d21-26/original_t59/`.

---

## Summary of the 21 Stealth-Radius Bounds (`D = 21..23, 25..42`)

Each certified `b_d` implies the strict inequality `vol(B_{R/2}^d(0)) < 1/b_d` (and hence `<= 1/b_d`) for every stationary, locally square-integrable point process `eta` on `R^d` of intensity `1` with stealth radius `R`, **allowing multiplicities** (see the [proof note on multiplicities](#explicit-proof-note-on-multiplicities) below). Upper bounds on `1/b_d` and `R` are rounded strictly upward.

| `d` | `b_d` | `1/b_d` (upper bound on `vol(B_{R/2})`) | `R` upper bound | Bessel certificate |
|---:|---:|---:|---:|:---|
| 21 | 193.900 | 5.157298e-3 | 1.90744748 | `d21-26/certificates/bessel21.json` |
| 22 | 268.440 | 3.725227e-3 | 1.93892045 | `d21-26/certificates/bessel22.json` |
| 23 | 372.560 | 2.684131e-3 | 1.96975757 | `d21-26/certificates/bessel23.json` |
| 25 | 722.480 | 1.384121e-3 | 2.02967909 | `d21-26/certificates/bessel25.json` |
| 26 | 1009.120 | 9.909624e-4 | 2.05883663 | `d21-26/certificates/bessel26.json` |
| 27 | 1412.040 | 7.081952e-4 | 2.08749859 | `d27-32/certificates/bessel27.json` |
| 28 | 1979.270 | 5.052368e-4 | 2.11568792 | `d27-32/certificates/bessel28.json` |
| 29 | 2778.980 | 3.598443e-4 | 2.14342609 | `d27-32/certificates/bessel29.json` |
| 30 | 3907.880 | 2.558932e-4 | 2.17073599 | `d27-32/certificates/bessel30.json` |
| 31 | 5503.575 | 1.817001e-4 | 2.19763610 | `d27-32/certificates/bessel31.json` |
| 32 | 7761.602 | 1.288394e-4 | 2.22414677 | `d27-32/certificates/bessel32.json` |
| 33 | 10960.760 | 9.123455e-5 | 2.25028330 | `d33-38/certificates/bessel33.json` |
| 34 | 15498.710 | 6.452150e-5 | 2.27605984 | `d33-38/certificates/bessel34.json` |
| 35 | 21942.440 | 4.557378e-5 | 2.30149200 | `d33-38/certificates/bessel35.json` |
| 36 | 31101.720 | 3.215256e-5 | 2.32659356 | `d33-38/certificates/bessel36.json` |
| 37 | 44134.010 | 2.265826e-5 | 2.35137714 | `d33-38/certificates/bessel37.json` |
| 38 | 62694.260 | 1.595042e-5 | 2.37585525 | `d33-38/certificates/bessel38.json` |
| 39 | 89152.110 | 1.121678e-5 | 2.40003866 | `d39-44/certificates/bessel39.json` |
| 40 | 126902.545 | 7.880063e-6 | 2.42393750 | `d39-44/certificates/bessel40.json` |
| 41 | 180811.500 | 5.530622e-6 | 2.44756187 | `d39-44/certificates/bessel41.json` |
| 42 | 257859.100 | 3.878087e-6 | 2.47092125 | `d39-44/certificates/bessel42.json` |

The archive also includes the complete Table 7 and Table 16 certificates for `D = 43` (`b_43 = 368065.865`) and `D = 44` (`b_44 = 525826.260`), although Paper B v2 obtains stronger direct weighted bounds in those dimensions via Table 8 (`T187`). The `D = 24` Leech negative control (`bessel24.json`) tests `b = 518.250 > 12!/pi^12` and must exit with an origin failure (`origin 24 -4172`, upper ceiling at most `518.247837996`).

---

## Reproduction Instructions

### Prerequisites

- **Integrity check (`check_claims.py`):** Python 3.10+ standard library only.
- **Full mathematical replay (`verify_all.sh`):** Linux LP64 (64-bit `long` and signed NumPy `int64`), Python 3.10+, NumPy, GNU `time`, plus a C compiler (`cc`) and GMP development headers (`-lgmp`) for building `series.so` from `series.c` in `d33-38/` and `d39-44/`. SciPy is only needed for optional fresh LP discovery, never for `--replay`. Run with assertions enabled (do not pass `-O`).

### Quick Start

```sh
# 1. Fast stdlib-only SHA-256 and receipt check (<5 s):
python3 -B check_claims.py

# 2. Verify SHA-256 manifests directly:
sha256sum -c TABLE16_SHA256SUMS.txt
sha256sum -c D21_26_SHA256SUMS.txt

# 3. Replay only the 21 stealth-radius Bessel bounds (21-23, 25-42 + D=24 control):
bash verify_all.sh --bessel-only

# 4. Full replay of all 4 blocks (primal + dual + bessel + point/bound audits + D=24 control):
bash verify_all.sh
```

Individual blocks can also be run directly:

- `python3 -Bu d21-26/verify_replay.py` (or `--bessel-only`, or pass specific dimensions such as `21 22`)
- `(cd d27-32 && bash all.sh --replay)` (single dimension: `python3 -Bu verify_bessel.py 30 --replay`)
- `(cd d33-38 && bash all.sh --replay)` (requires building `series.so` first via `cc -O2 -fPIC -shared series.c -lgmp -o series.so` if invoking `verify_bessel.py` directly)
- `(cd d39-44 && bash all.sh --replay)` (also runs `audit_points.py`, `audit_bounds.py`, and `compare.py`)

In `d21-26/original_t59/`, the untouched original scripts (`verify_primal.py`, `verify_dual.py`, `verify_bessel.py`) are preserved verbatim for provenance; `d21-26/generate_certs.py` records the exact rational/integer JSON outputs in `d21-26/certificates/` so `d21-26/verify_replay.py` can verify them independently without any LP solver.

---

## Explicit Proof Note on Multiplicities

**Claim.** For every `d in {21, 22, 23, 25, ..., 42}` (and also `d in {43, 44}`), let `eta` be a stationary, locally square-integrable point process on `R^d` of intensity `1`, **allowing multiplicities**, with stealth radius `R = stealth(eta) = sup{r >= 0 : S_eta(B_r^d(0)) = 0}` in the sense of Cohen, Cohn, and Viazovska (`arXiv:2609.03121`, Definition 2.1, where `B_r^d(0)` includes the origin). Then

```
vol(B_{R/2}^d(0)) < 1 / b_d   (and hence  vol(B_{R/2}^d(0)) <= 1 / b_d).
```

*(Note: in Paper B v2's Section 6.3, the common-weight bound `b_d <= r_{u,d}` was written in terms of the lower Beurling density of a Parseval frame of exponentials on `B = B_{1/2}`. That frame formulation is equivalent to, and directly covers, stationary intensity-1 point processes with arbitrary integer multiplicities.)*

**Proof.**

1. **Rescaling and indexed particles.** If `R = 0`, the claim is immediate. Otherwise `0 < R < infinity` (by the Cohn-Elkies bound or `arXiv:2609.03121`). Following Section 2 of `arXiv:2609.03121`, represent `eta` as a proper counting measure `eta = sum_n delta_{X_n}` where the random locations `X_1, X_2, ...` need not be distinct. Define the rescaled counting measure `nu(A) = eta(R^{-1} A) = sum_n delta_{R X_n}`, again keeping particle indices with multiplicity. Then `nu` is stationary, locally square-integrable, has particle intensity `lambda_0 = R^{-d}`, and satisfies `S_nu(B_1^d(0)) = 0` (including the origin). Let `B = B_{1/2}^d(0)` and `V = vol(B) = omega_d / 2^d`. Then `lambda_0 / V = 1 / vol(B_{R/2}^d(0))`.

2. **Exact Parseval frame identity and uniform local bound.** For every `f in C_c^infty(B)`, the function `psi_f(x) = |f_hat(x)|^2` is Schwartz with Fourier support in `supp(f) - supp(f) subset B_1^d(0)`. Because `S_nu(B_1^d(0)) = 0`, `Var(nu(psi_f)) = 0`, so `sum_n |f_hat(Y_n)|^2 = lambda_0 ||f||_{L^2(B)}^2` almost surely (where `Y_n = R X_n`). Intersecting over a countable `L^2`-dense `Q[i]`-linear subspace and passing to limits gives a single full-measure event on which `{u_{Y_n} = V^{-1/2} e^{2 pi i <Y_n, .>}}_n` is a tight exponential frame for `L^2(B)` with exact frame bound `lambda_0 / V` (counting multiplicity: repeated locations contribute repeated identical vectors to the frame). In particular, choosing a Schwartz bump `phi >= 0` with `phi(0) > 0` and `supp(phi_hat) subset B_1^d(0)` gives `nu(phi(. - y)) = lambda_0 integral phi` for all `y in R^d` simultaneously almost surely, so `sup_{y in R^d} nu(y + [0, 1)^d) <= C_loc(lambda_0, d) < infinity` deterministically.

3. **Suppose for contradiction that `lambda_0 / V <= b_d`.** Fix any finite subset `I` of particle indices in a full-measure realization, and let `X = {Y_n : n in I}` be the corresponding finite indexed multiset.
   - **Midpoint Bessel inequality (including coinciding particles `t = 0`).** For any two distinct particle indices `j != k` in `I`, put `t = |Y_j - Y_k| >= 0` and `m = (Y_j + Y_k)/2`. Testing the Bessel inequality `sum_{n in I} |<u_m, u_{Y_n}>|^2 <= lambda_0 / V <= b_d` on `u_m` and pulling out the two indices `n = j, k` gives
     ```
     sum_{n in I \ {j, k}} J(|Y_n - m|^2) <= d(t) := b_d - 2 J(t^2 / 4),
     ```
     where `J(v) = K_d(sqrt(v))^2 = O_{d+2}(pi sqrt(v))^2` satisfies `J(0) = 1`. Because `b_d > 2` in every certified dimension `d in {21..23, 25..44}` (in fact `b_d >= 193.9`), `d(0) = b_d - 2 > 0` and `d(t) > 0` for all `t >= 0` (verified in each certificate script). Thus coinciding particle pairs (`Y_j = Y_k`, `t = 0`) cause no singularity whatsoever.
   - **Radial, angular, and degenerate-triangle inequalities.** In every dimension `21..23, 25..44`, the script verifies `r_0 = 0` with:
     - `F(r) <= 0` for `r >= 1`, `H = F_hat`, `U[0] = F(0) > 0`, `V[0] = H(0) > 0`;
     - `M(r) >= 0` and `d(r) > 0` for all `r >= 0`, where `M(r) = (H(r) + 2 C p_0 W(r) - P(1) W(r)^2) / d(r)` and `W(r) = (1 - ((r - h_0)/0.35)^2)_+^2`;
     - `P(z) = sum_j p_j Q_j(z)` with `p_j >= 0` (Gegenbauer polynomials normalized by `Q_j(1) = 1`).
     - Notice `W(0) = 0` in every row (since `h_0 - 0.35 >= 3.24 > 0`). Thus any pair of coinciding particles (`a = 0` or `c = 0`) automatically has zero angular term `W(a) W(c) P(...) = 0`, matching the continuous extension.
     - **Degenerate triples:** for `(0, r, r)`, the cyclic triangle sum reduces to `M(0) J(r^2) + 2 M(r) J(r^2/4) - W(r)^2 P(1)`. Every certificate explicitly checks that `M_s(0) * min_{r in supp(W)} J(r^2) - P_s(1) > 0` (`zero side lower on support > 0`), and at `(0, 0, 0)` the sum is `3 M(0) = 3 H(0) / (b_d - 2) > 0` (`collapsed positive`).
     - **Non-degenerate and collinear triples:** all triangles with side lengths `0 < a <= c <= t <= a + c` are covered by the exhaustive interval box traversal (`trace[-1] == 0`, zero unresolved boxes).
     - **Gegenbauer PSD with repeated directions:** for each fixed particle index `i in I`, let `S_i = sum_{j in I \ {i}} W(|Y_i - Y_j|)`. Any neighbor `j != i` with `Y_j = Y_i` contributes `W(0) = 0`. For neighbors with `Y_j != Y_i`, the unit vectors `e_{ij} = (Y_j - Y_i) / |Y_j - Y_i|` may repeat (due to multiplicities), and the spherical addition theorem ensures each `Q_j(<u, v>)` is positive semidefinite on arbitrary finite lists of unit vectors with repetitions allowed. Therefore
       ```
       sum_{j, k in I \ {i}, j != k} W(|Y_i - Y_j|) W(|Y_i - Y_k|) P(<e_{ij}, e_{ik}>) >= p_0 S_i^2 - P(1) sum_{j in I \ {i}} W(|Y_i - Y_j|)^2.
       ```
       Applying `S_i^2 >= 2 C S_i - C^2`, summing over all `i in I`, pairing each unordered triple of distinct particle indices `{i, j, k} subset I` with its contribution to the cyclic sum `T >= 0` (each unordered triple appears twice in the ordered double sum for each choice of root), and bounding the midpoint sums by `sum_{j != k} M(|Y_j - Y_k|) d(|Y_j - Y_k|)` yields exact cancellation:
       ```
       sum_{j, k in I, j != k} H(|Y_j - Y_k|) >= -|I| q_0,   q_0 = C^2 p_0.
       ```

4. **Passing to the infinite stationary process and contradiction.** Apply the finite inequality to the particle indices `I_L = {n : Y_n in Q_L}` in the cube `Q_L = (-L/2, L/2)^d`, take expectations, and divide by `L^d`:
   ```
   L^{-d} E[ sum_{j, k in I_L, j != k} H(|Y_j - Y_k|) ] >= -q_0 L^{-d} E[nu(Q_L)] = -q_0 lambda_0.
   ```
   Because `nu(y + [0, 1)^d) <= C_loc` deterministically and `H` is Schwartz (hence rapidly decaying), the boundary error between the double sum restricted to `Q_L x Q_L` and the integral `integral_{Q_L x R^d} H(|x - y|) d nu^(2)(x, y)` is `O(L^{-1})` as `L -> infinity`. Taking `L -> infinity` gives
   ```
   integral_{R^d} H(|z|) d alpha_{2, nu}^!(z) >= -q_0 lambda_0,
   ```
   where `alpha_{2, nu}^!` is the reduced second factorial moment measure of `nu` (counting ordered pairs of distinct particle indices, including coinciding particles at `z = 0`). Adding the diagonal term `lambda_0 H(0)` and using the reduced covariance identity `kappa_nu = lambda_0 delta_0 + alpha_{2, nu}^! - lambda_0^2 lambda_d` together with `S_nu = kappa_nu_hat`, `F = H_hat <= 0` on `|xi| >= 1`, and `S_nu(B_1^d(0)) = 0` gives
   ```
   lambda_0 (H(0) - q_0) <= integral H d(lambda_0 delta_0 + alpha_{2, nu}^!) = lambda_0^2 F(0) + integral_{|xi| >= 1} F(xi) d S_nu(xi) <= lambda_0^2 F(0).
   ```
   Dividing by `lambda_0 V F(0) > 0` yields `lambda_0 / V >= (H(0) - q_0) / (V F(0)) > b_d` (certified by `origin > 0` in every script), contradicting `lambda_0 / V <= b_d`. Hence `vol(B_{R/2}^d(0)) = V / lambda_0 < 1 / b_d`.

*(Note: in fact the same argument only uses `H(0) - q_0 <= lambda_0 F(0)` and even works if `alpha_{2, nu}^!({0}) > 0`, because `H(0) > 0` enters with the right sign on the left and is cancelled only against the factorial pair sum `sum_{j != k}` — no simplicity assumption is used anywhere.)*
