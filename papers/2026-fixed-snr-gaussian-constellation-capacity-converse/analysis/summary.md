# Paper D v7.1 · T200

## Verifier note · v7 → v7.1

**Every published theorem and numerical endpoint from v7 (T192) is preserved verbatim.** The [integer coefficients](laguerre.txt) and [decimal parameters](params.py) are byte-identical. The [receipt](receipt.txt) matches v7 exactly on lines 3–297, from the historical comparison digest through the full PASS line. These 19,998 bytes include every printed numerical result and the original 130 mutation rejections. The two header lines identify the new arithmetic and the six thread settings. The remaining lines document the extra checks and the new total of **138 rejections**.

T196 F1 identified inward rounding at the $10^{-49}$ scale in the elementary functions used by v7 with mpmath 1.3.0. The [replay](replay.py) now uses only the Python standard library. It rounds integer endpoints outwards on a $2^{-224}$ grid, brackets roots by integer comparisons, and bounds the remainder of every series used to certify an inequality. The [proof](proof.md#verification-scope) gives the rounding and remainder arguments. The degree-599 sign and gap tests still use integers and exact fractions. The two prose clarifications from G68 identify $s_w=Y_0(s)$ in the left-wall Fourier expansion and separate the chord bound from Jensen's inequality.

A separate $2^{-320}$ calculation checks strict endpoint signs at all 17,152 nonzero lens positions across five grids and all 288 nonzero spherical angles. It also checks the normalized lens masses, the lens boundary and trim arguments, and sine and cosine at all 240 positive radial nodes. The four individual regressions are
$$
 \arctan(e^{1234\pi/715}),\qquad \arccos(e^{-149\cdot0.069/2}),
$$
$$
 \exp\!\left(\frac{46370753115549804823892379534584027873175093151}{2^{159}}\right),\qquad
 \log\!\left(\frac{22852562249402817201097683114455328913595914441}{2^{154}}\right).
$$
The last two use separate exact rational partial sums. For each expression the replay rejects both an upper endpoint rounded down and a lower endpoint rounded up by about $10^{-49}$. It tests the internal intervals before decimal formatting.

## Results retained from v7

The **unconditional planar converse** uses degree **599**. Its coefficient satisfies
$$
 C_{599}<3.809251227455829383335241705026227603292289264520,\qquad
 C_{599}-\sqrt{8\pi/\sqrt3}<8.504447214129\times10^{-41}.
$$
The comparisons against v6 remain **77/77** construction floors, **42/42** higher-dimensional maxima, **7/7** fixed-power planar ceilings and **6/6** regional HD11 ceilings. Both construction targets at $P=10^6$ are met. The v7 column and all v7 tables below apply unchanged to v7.1.

| Result | v6 · T171 | v7 · T192 |
|---|---:|---:|
| Planar Laguerre degree | 239 | **599** |
| Upper coefficient | 3.8092512274558294561503 | **3.809251227455829383335241705026227603292289264520** |
| Strict excess bound | $7.282\times10^{-17}$ | **$8.504447214129\times10^{-41}$** |
| Planar floor at $P=10^6$ | 3.802597 | **3.802626** |
| Leech floor at $P=10^6$ | 21.054943 | **21.059079** |
| Regional HD11 endpoints, dimensions 3 through 24 listed below | 1.811895 to 3.237319 | **1.686549 to 3.152881** |
| Construction improvements over the preceding revision | 77/77 | **77/77** |
| Higher-dimensional maxima improved | 42/42 | **42/42** |
| Fixed-power planar ceilings improved | 7/7 | **7/7** |

## Scope and proofs

Use unit Gaussian noise, natural logarithms and power $P$ per coordinate. For support size at most $m$, $H_m$ denotes any of the infimal forward KL or Pearson errors against the target Gaussian with variance $1+P$, each free or power constrained, or the constrained capacity loss. Define $R_D(P)=\liminf_m(-\log H_m)/m^{1/D}$, with $R_D^+$ using the limsup. The floors below apply to $\sqrt P R_D(P)$ for all five costs. Each count takes $m\to\infty$ at fixed power first. The computed intervals enclose construction guarantees. Larger rates may be achievable.

## Planar converse and constructions

Put $c_*=\sqrt{8\pi/\sqrt3}$. For $L=\operatorname{arcosh}(1+1/P)$, Part I §§6–7 prove
$$
 \sqrt P R_2^+(P)\le C_{599}\frac{\sqrt P L}{\sqrt2},\qquad
 8.504447214128\cdot10^{-41}<C_{599}-c_*<8.504447214129\cdot10^{-41}.
$$
The proof is independent of sharp planar Fourier bounds. It converts the integer Laguerre series by recurrence, checks a Bernstein box at the rational cutoff, covers the remaining bounded intervals in 5,878 and 6,020 leaves, then proves the two infinite tails by Taylor signs at 3600. Integer square roots and a Machin enclosure compare the gap directly against both advertised rational endpoints. The T173 check on the historical degree-239 gap also enforces $7.2814909\times10^{-17}$ directly. Exact equality with $c_*$ remains open.

| $P$ | v6 floor | v7 floor | v7 upper endpoint for $\sqrt P R_2^+$ |
| --- | ---: | ---: | ---: |
| 0.1 | 2.171629 | **2.171631** | 2.63110569982761787463273225 |
| 0.5 | 2.886948 | **2.886953** | 3.35737341820134152050569734 |
| 1 | 3.118543 | **3.118550** | 3.54728848516376334229209758 |
| 10 | 3.523034 | **3.523048** | 3.77820114253905441132270598 |
| 100 | 3.637898 | **3.637924** | 3.80608397259408620862480153 |
| 1000 | 3.704452 | **3.704481** | 3.80893386125575216067059626 |
| $10^6$ | 3.802597 | **3.802626** | 3.80925091001829851878871760 |

At the first six powers the construction uses retuned angular orders, finer lens integration and 1,408 prefix cells per side. At $10^6$ it shortens the two delays and uses the half-strip Poisson kernel to certify where a lower support charge is safe. The guaranteed rate lies in $[3.80262665881,3.80262666145]$. The T173 checks pin `m==trimmed==1589` and the maximum of eleven simultaneous switches on **each** half. The replay compares adjacent caps against the independently stored unscaled product. See Part I §§2–5.

## Direct lattice rules · 42 floors

Tables show v6 → **v7**. The scaled arc uses a directional derivative identity. At 100, the three largest dimensions use new radial angles and cubic translation heights. At 1000 and $10^6$, the annular rules use optimized individual interfaces and a positive mixture of shifted hyperbolic tangents. The Leech rule at $10^6$ uses 124 bands and gives $[21.05907914459,21.05907914462]$. See Part II §§1–2 and 4.

| $P$ | 3 · FCC | $4$ · $D_4$ | $8$ · $E_8$ | $12$ · $K_{12}$ | $16$ · $BW_{16}$ | 24 · Leech |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 1.702319 → **1.864442** | 1.950618 → **2.136388** | 2.902008 → **3.178386** | 3.626753 → **3.972153** | 4.500645 → **4.929272** | 6.344070 → **6.948258** |
| 0.5 | 2.890428 → **3.038732** | 3.312023 → **3.481960** | 4.927423 → **5.180243** | 6.157993 → **6.473952** | 7.641805 → **8.033898** | 10.771822 → **11.324511** |
| 1 | 3.300202 → **3.405888** | 3.781567 → **3.902669** | 5.625981 → **5.806148** | 7.031008 → **7.256170** | 8.725180 → **9.004597** | 12.298937 → **12.692800** |
| 10 | 3.859407 → **3.874826** | 4.422337 → **4.440006** | 6.579278 → **6.605565** | 8.222380 → **8.255232** | 10.203622 → **10.244389** | 14.382936 → **14.440401** |
| 100 | 3.930826 → **3.932430** | 4.504173 → **4.506011** | 6.701030 → **6.703763** | 8.705781 → **8.716371** | 11.125666 → **11.129924** | 16.284885 → **16.295799** |
| 1000 | 3.938162 → **3.938323** | 4.512580 → **4.512764** | 7.719637 → **7.734062** | 10.192034 → **10.209361** | 13.075695 → **13.096562** | 19.162674 → **19.191203** |
| $10^6$ | 4.510186 → **4.512199** | 5.390096 → **5.392290** | 8.762950 → **8.765695** | 11.414135 → **11.417165** | 14.517104 → **14.520513** | 21.054943 → **21.059079** |

## Recursive spherical quadrature · 28 floors

Part II §5 uses 240 radial cells and 288 logarithmic increments of size 0.069. An exact radix multiplication evaluates the upward-rounded transition sums. These gains refine the bound on the count of the same positive rule. A dash means the case is outside the listed 28.

| $P$ | 3 · FCC | $4$ · $D_4$ | $8$ · $E_8$ | $12$ · $K_{12}$ | $16$ · $BW_{16}$ | 24 · Leech |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 2.372709 → **2.373152** | 2.574209 → **2.574707** | 3.250959 → **3.252177** | 3.792602 → **3.795093** | 4.252912 → **4.257187** | 5.023249 → **5.032617** |
| 0.5 | 3.221085 → **3.221592** | 3.560475 → **3.561117** | 4.681686 → **4.684169** | 5.566835 → **5.572897** | 6.313596 → **6.324983** | — |
| 1 | 3.505682 → **3.506184** | 3.901918 → **3.902616** | 5.200740 → **5.204049** | 6.221363 → **6.229950** | 7.080271 → **7.096920** | — |
| 10 | 4.006672 → **4.007097** | 4.506673 → **4.507508** | 6.110752 → **6.116536** | — | — | — |
| 100 | 4.120838 → **4.121210** | 4.640014 → **4.640893** | 6.296405 → **6.302976** | — | — | — |
| 1000 | 4.138930 → **4.139285** | 4.660308 → **4.661193** | 6.322961 → **6.329661** | — | — | — |
| $10^6$ | 4.141712 → **4.142063** | 4.663341 → **4.664227** | 6.326785 → **6.333505** | — | — | — |

## Larger v7 guarantee in each higher dimension

| $P$ | 3 | 4 | 8 | 12 | 16 | 24 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 2.373152 | 2.574707 | 3.252177 | 3.972153 | 4.929272 | 6.948258 |
| 0.5 | 3.221592 | 3.561117 | 5.180243 | 6.473952 | 8.033898 | 11.324511 |
| 1 | 3.506184 | 3.902669 | 5.806148 | 7.256170 | 9.004597 | 12.692800 |
| 10 | 4.007097 | 4.507508 | 6.605565 | 8.255232 | 10.244389 | 14.440401 |
| 100 | 4.121210 | 4.640893 | 6.703763 | 8.716371 | 11.129924 | 16.295799 |
| 1000 | 4.139285 | 4.661193 | 7.734062 | 10.209361 | 13.096562 | 19.191203 |
| $10^6$ | 4.512199 | 5.392290 | 8.765695 | 11.417165 | 14.520513 | 21.059079 |

## Regional HD11 ceilings

For reciprocal packing density $\Delta$ put $B_D=2\sqrt2(D!\Delta)^{1/D}$. These are upper bounds on the coefficient of **relative** loss
$$
 \limsup_{P\to\infty}P^{1/3}\left(1-\sqrt P R_D(P)/B_D\right).
$$
Part II §3 varies the translation height within each cube. A cubic correction uses the radial component of the resulting slack, reducing the second interior coefficient to $(D-1)/9$. The revised face price is below 1.76589017241. The replay uses rational cell averages and upward cube roots for even dimensions. A shifted beta integral and Hölder give the dimension-three bound. The exponent is still $1/3$.

| $D$ | v6 HD11 | v7 HD11 |
| --- | ---: | ---: |
| 3 | 1.811895 | **1.686549** |
| 4 | 1.964000 | **1.864810** |
| 8 | 2.377704 | **2.292442** |
| 12 | 2.655975 | **2.572635** |
| 16 | 2.878898 | **2.795635** |
| 24 | 3.237319 | **3.152881** |

## Reproduction

A fresh copy with only the three replay inputs ran under Python 3.14.4 with assertions enabled. It returned **RC=0**, reproduced `receipt.txt` byte for byte and left `stderr.txt` at **0 bytes**. The replay and the commands below set all six thread variables to one, including `VECLIB_MAXIMUM_THREADS`. Allow several minutes. All checks run automatically. The original 130 mutations cover 40 changes to inputs or tests, six lowered regional endpoints, seven lowered planar converse endpoints and 77 one-unit floor increases. The eight rounding mutations bring the total to 138. Each rejection must trigger its intended assertion.

The verified T192 manifest has SHA-256 `aaa22b12eded10c8325648c7f4d6f7c0c07241a72aec35cd86c0cbb4f9c134cb`. Its v7 receipt has SHA-256 `f147dcfd29793576041a6ac3efc0064d2d97ceac7ddf5ffebdbbac83b14e338c`. T192 attributes the comparison data to T171 `replay.log` with SHA-256 `95c02ddfba8988a6ff2efdda13b155878b4439967504f2aa45712c09d5ee2f1c`. The T171 manifest digest recorded by T192 is `a8ba49ceafbcdb780a90c12340c4f9be96a48da2b233133a1559c851971c1fb9`.

Run these commands in the directory containing this file. They verify all seven manifest entries, scan all eight files, check the shared v7 receipt bytes by digest, and replay in a new temporary directory. No earlier package is needed.

```bash
set -eu
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
export NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
python3 -B - <<'PY'
from hashlib import sha256
from pathlib import Path
import re
names = {'laguerre.txt', 'params.py', 'proof.md', 'receipt.txt',
         'replay.py', 'stderr.txt', 'summary.md'}
files = {p.name for p in Path('.').iterdir() if p.is_file()}
assert files == names | {'SHA256SUMS'}
manifest = ''.join(sha256(Path(n).read_bytes()).hexdigest()+'  '+n+'\n'
                   for n in sorted(names))
assert Path('SHA256SUMS').read_bytes() == manifest.encode('ascii')
pat = re.compile(b"wit"+b"ness", re.I)
assert all(pat.search(Path(f).read_bytes()) is None for f in files)
lines = Path('receipt.txt').read_bytes().splitlines(keepends=True)
shared = b''.join(lines[2:297])
assert len(shared) == 19998
assert sha256(shared).hexdigest() == '9c947e830172371a6fa7d10b3c5864ae2758dc4b68b5651c583d959cb49ac28b'
assert sum(line.startswith(b'REJECT ') for line in lines) == 138
PY
fresh=$(mktemp -d)
trap 'rm -rf "$fresh"' EXIT
cp replay.py params.py laguerre.txt "$fresh/"
rc=0
(cd "$fresh" && python3 -B replay.py >receipt.txt 2>stderr.txt) || rc=$?
printf 'RC=%d stderr=%d bytes\n' "$rc" "$(wc -c < "$fresh/stderr.txt")"
test "$rc" -eq 0
test ! -s "$fresh/stderr.txt"
cmp receipt.txt "$fresh/receipt.txt"
cmp stderr.txt "$fresh/stderr.txt"
```

T200_DONE
