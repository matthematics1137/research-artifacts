# Paper F v5 · Bosonic Gaussian constellations · T195

[Paper and proofs](bosonic_v5.md) · [Standalone replay](replay.py) · [Receipt](receipt.txt) · [Error stream](stderr.txt) · [Manifest](SHA256SUMS)

**The full-mode comparison now covers $k=1,\ldots,27$.** Its 24 strict rows and three externally sharp rows use $D=2k$ real coordinates. At $k=27$ the strict density gap exceeds $10^{-15}$. In large dimensions the strongest effective rate is **1.09024e-11** from **58,273,933,052,588 modes**. At 8.8560847e-12 the sufficient cutoff falls to **3,058,078,656,291 modes**.

## Executive comparison

| Result | Paper F v4 | Paper F v5 |
|---|---|---|
| Full-mode table | 21 strict through $k=24$, $D=48$ | **24 strict through $k=27$, $D=54$** plus equality for $k=1,4,12$ |
| Margins at $D=46,48,50,52,54$ in units of $10^{-15}$ | 1119, 314, then unlisted | **1119, 314, 68, 22, 1** |
| Marked bounds for $W_3,W_4,W_6$ | 0.76040079682, 0.63901409178, 0.41337513143 | **0.75899727375**, 0.63901409178, 0.41337513143 |
| Effective comparison | 111 bands and 44 targets | **39 closed bands and eight targets**, 38 junctions and 77 atom endpoints |
| Largest rate and starting dimension | 1.090126e-11 from 204,203,314,203,922 | **1.09024e-11 from 116,547,866,105,175** |
| Start for 1.090126e-11 | 204,203,314,203,922 | **99,054,085,741,227** or 49,527,042,870,614 modes |
| Start for 8.8560847e-12 | 6,687,986,055,416 | **6,116,157,312,582** or 3,058,078,656,291 modes |
| Mellin gain and start of the LP lemma | $2.36(D/2)^{1/3}$ from $6.4\cdot10^{12}$ | **$2.70(D/2)^{1/3}$** from $4.95\cdot10^{12}$ |
| Restricted contour ceiling | $<1.09754\cdot10^{-11}$ | $<1.09631\cdot10^{-11}$, or $<1.09594\cdot10^{-11}$ for $\gamma\ge.5$, with the new price |
| Conditional support base $K$ | 6.3174929289 | **6.31749292896** |
| Sufficient conditional counts, $D=2,\ldots,10$ | 9, 26, 75, 206, 556, 1509, 3951, 10380, 26932 | **9, 26, 76, 208, 570, 1531, 4086, 10820, 28439** |
| Degree-239 plane and construction checks | Coefficient below 3.8092512274558294561503 and 77/77 improved floors over T152 | Both retained, with 42 classical and 252 quantum finite-power entries reproduced |
| Q3 ratios and binary gaps | One matching construction row per power and two-sided binary bounds | **11** stronger ratio floors, three further product ratios and **14** tighter binary intervals |
| Adversarial replay | 26 rejections | **160 of 160** rejected, including the raw variance, precision and two-tilt changes |

For $S$ received signal photons per mode and $b$ added noise photons, set $P=S/(1+b)$, $X=S/(\sqrt{(S+b)(S+b+1)}-S)$ and $L(p)=\operatorname{arcosh}(1+1/p)$. At the stated finite power and mode count, each Table A construction floor $A$ gives $\sqrt P R_k^{\rm bos}\ge A L(X)/L(P)$. The exponent uses the alphabet scale $m^{1/(2k)}$ at fixed power and mode count.

## Consequences for the channel

* **Q1** keeps the fixed-power pruning and exact energy repair. The optimal coherent exponent lies between the classical exponents at $X$ and $P$. The joint high-power converse uses §7's same-tilt Cauchy–Schwarz factors and the common Gaussian covariance hypothesis.
* **Q2** retains equality of the two exponents for coherent and arbitrary letter-dependent Gaussian inputs when $\eta(2b+1-\eta)>0$. At unit transmissivity a fixed nonzero squeeze in the identity equality range pays a strict penalty at every $b>0$. Under attenuation it already pays one at $b=0$. The Fock optimum uses the rank of the average of pure outputs on the identity channel. The noisy number-state bounds have a separate proof.
* **Q3** takes the best transport from all seven powers. At $P=0.1$, $b=0$ the 12-mode ratio floor rises from 0.259991 to 0.326364. The respective new floors at $k=25,26,27$ are 0.163258539030, 0.152461737575 and 0.140885435755. At $b=0$ equal antipodes maximize the Holevo information of a binary coherent alphabet for every $k$. The exact normalized two-letter gap is $1-h_2((1+e^{-2kS})/2)/(k g(S))$. Section 8's squeezed binary optimum requires a common squeeze.
* **Three active quadratures** use $W_3$ in §8 and give a coefficient below 3.315078507318 in the homodyne converse. Three fully modulated modes use $W_6$.

At $P=10^6$, the following entries are lower bounds on the $\sqrt P$ scale. The last row gives the separate asymptotic HD11 ceilings on the classical relative loss coefficient. The plane has a logarithmic estimate in (8).

| Quantity | 1 mode | 2 | 4 | 6 | 8 | 12 |
|---|---:|---:|---:|---:|---:|---:|
| Classical | 3.802597 | 5.390096 | 8.762950 | 11.414135 | 14.517104 | 21.054943 |
| Quantum $b=0$ | 2.688841 | 3.811373 | 6.196340 | 8.071011 | 10.265141 | 14.888091 |
| Quantum $b=1$ | 3.293145 | 4.667960 | 7.588937 | 9.884930 | 12.572180 | 18.234115 |
| HD11 | — | 1.964000 | 2.377704 | 2.655975 | 2.878898 | 3.237319 |

## Scope and verification

**Paper B.** T187 gives 17 direct comparisons in dimensions 3–7 and 43–54. Together with 16 earlier even rows, these give 24 strict full-mode comparisons and nine odd-dimensional comparisons. The classification through 54 uses prior results for the remaining odd dimensions and equality exactly at $\{1,2,8,24\}$. The replay recomputes the origin and tail checks, all independent LP lower proofs, endpoint rounding and selected spatial guards. Paper B's compact all-mark and triangle covers are inputs throughout, including Table E row 2 and ratios using marked bounds. The native searches are outside this replay. The 50 angular and kernel guard mutations match the five high-degree rows of T187. All 41 T185 mutations are included. The sharp plane, E8 and Leech Fourier results are external. The degree-239 planar bound is independent of sharp equality. Section 9 gives the full boundary.

**Paper A.** Table D converts $W_D\le e^{-aD}\Delta_{\rm LP,D}$ into a coefficient ratio at most $e^{-a}$ and a first mode $\lceil D_0/2\rceil$. All cutoffs are sufficient. The unbounded band requires $R_a\ge\eta$ and passes strictly. The ceilings apply only to the finite-degree lip test with price (4) in Appendix D2, $5.25\le s_1\le5.34$, $0<\tau\le\nu_c$, the coefficient and displacement constraints, and the same short contour, last wing and unbounded-band tests in §5, including $V/\sqrt\tau>2$. Conditional counts concern each law of $Y$ given a positive-probability pair $(X,Z)$ with $V$ unrestricted. They impose no channel alphabet limit.

**Scope of the v4 check.** The four supplied sources do not identify a separate result as `F45c`. The full v4 channel arguments and regression checks are retained. The correspondence of that label to a specific result remains unverified.

## Portable reproduction

Run from the directory containing these six files with Python 3.10 or newer and assertions enabled. The recorded runs used Python 3.14.4. The first run took about 14 minutes on this host. The calculation uses only the standard library. It reads its own source and buffers output through the final checks. A script-only copy exits with status 0, reproduces the receipt byte for byte and leaves the error stream empty.

~~~sh
set -eu
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
export NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1
python3 -B - <<'PY'
import hashlib, re
from pathlib import Path
names = {'summary.md','bosonic_v5.md','replay.py','receipt.txt','stderr.txt'}
assert {p.name for p in Path('.').iterdir()} == names | {'SHA256SUMS'}
bad = re.compile(b'wit' + b'ness', re.I)
for name in names | {'SHA256SUMS'}:
    assert not bad.search(Path(name).read_bytes())
for line in Path('SHA256SUMS').read_text().splitlines():
    digest, name = line.split('  ',1)
    names.remove(name)
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest() == digest
assert not names and Path('stderr.txt').stat().st_size == 0
PY
fresh=$(mktemp -d)
cp replay.py "$fresh/"
(cd "$fresh" && python3 -B replay.py >receipt.txt 2>stderr.txt)
test ! -s "$fresh/stderr.txt"
cmp receipt.txt "$fresh/receipt.txt"
cmp stderr.txt "$fresh/stderr.txt"
test "$(grep -c '^REJECT ' "$fresh/receipt.txt")" -eq 160
grep '^PASS T195 ' "$fresh/receipt.txt"
~~~

T195_DONE
