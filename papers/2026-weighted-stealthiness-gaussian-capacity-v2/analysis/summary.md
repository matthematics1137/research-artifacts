# Paper B v3.9 · T187

**$W_3<0.75899727375$**. The reduction from v3.8 is $0.00094417668$. This clears $0.7590$ by $0.00000272625$. The independently certified separation $\Delta_{\rm LP,3}-W_3$ exceeds $0.02074936425$.

**Four new unconditional strict gaps** extend the direct high-dimensional tests through 54. Dimension 50 gains 64 units of $10^{-15}$ in the rounded comparison. The even rows 52 and 54 give the bosonic cases $k=26,27$ under $d=2k$.

## Executive comparison

In the table $U$ is a strict upper endpoint for $W_d$. The margin $L-U$ is a strict lower bound on $\Delta_{\rm LP,d}-W_d$. The high-dimensional margins use units of $10^{-15}$.

| Quantity | v3.8 · T166 | v3.9 · T187 |
|---|---:|---:|
| $W_3$ upper endpoint | 0.75994145043 | **0.75899727375** |
| Dimension 3 margin | 0.01980518757 | **0.02074936425** |
| Dimension 3 triangle nodes | 40,919,092 | 33,886,919 |
| Dimension 49 upper endpoint and margin | 0.000000315796275 and 101 | 0.000000315796275 and 101 |
| Dimension 50 upper endpoint and margin | 0.000000220039262 and 4 | **0.000000220039198 and 68** |
| Dimension 51 upper endpoint and margin | — | 0.000000153213575 and 43 |
| Dimension 52 upper endpoint and margin | — | 0.000000106612314 and 22 |
| Dimension 53 upper endpoint and margin | — | 0.000000074137664 and 6 |
| Dimension 54 upper endpoint and margin | — | 0.000000051522850 and 1 |
| Direct strict rows | 13 | 17 |

## Scope of the classification

This package directly proves strict gaps **only for $d\in\{3,4,5,6,7\}\cup\{43,\ldots,54\}$**. The broader classification through 54 combines these rows with two separate prior results.

* **Sharp equality** $W_d=\Delta_{\rm LP,d}$ holds in dimensions $1,2,8,24$ by the earlier Paper B equality proofs for $1,2$ and for $8,24$.
* **Earlier strict comparisons** cover the remaining dimensions in $9$ through $42$, namely $9$–$23$ and $25$–$42$, by the earlier Paper B gap proofs. Dimension 24 belongs to the equality cases.

These citations refer to the prior arguments carried forward in Paper B v3.8 (T166, opening scope discussion in its summary, dimensions 1–2 and 8–42). Those proofs are outside this replay. Every row below has its own upper certificate and LP lower measure and uses no prior gap.

## Direct strict comparisons

The [marked argument](marked_v7.md) and [continuous verification](verification.md) give $W_d<U_d$. The [ordinary LP proof](lp.md) gives $L_d\le\Delta_{\rm LP,d}$ separately. All displayed endpoints are exact terminating rationals. Node counts include internal nodes after geometric rejection.

| $d$ | $U_d$ | $L_d$ | $L_d-U_d$ | Triangle nodes | Unresolved |
|---:|---:|---:|---:|---:|---:|
| 3 | 0.75899727375 | 0.77974663800 | 0.02074936425 | 33,886,919 | 0 |
| 4 | 0.63901409178 | 0.64770484400 | 0.00869075222 | 1,828,811 | 0 |
| 5 | 0.51555751044 | 0.52497990000 | 0.00942238956 | 6,564,096 | 0 |
| 6 | 0.41337513143 | 0.41767333300 | 0.00429820157 | 590,487 | 0 |
| 7 | 0.32410599272 | 0.32745541500 | 0.00334942228 | 712,171 | 0 |
| 43 | 0.000002716903404 | 0.000002716905694 | 0.000000000002290 | 380,841 | 0 |
| 44 | 0.000001901767865 | 0.000001901769978 | 0.000000000002113 | 388,547 | 0 |
| 45 | 0.000001330088916 | 0.000001330089378 | 0.000000000000462 | 280,878 | 0 |
| 46 | 0.000000929513887 | 0.000000929515006 | 0.000000000001119 | 274,149 | 0 |
| 47 | 0.000000649074934 | 0.000000649075685 | 0.000000000000751 | 277,290 | 0 |
| 48 | 0.000000452906358 | 0.000000452906672 | 0.000000000000314 | 290,123 | 0 |
| 49 | 0.000000315796275 | 0.000000315796376 | 0.000000000000101 | 400,611 | 0 |
| 50 | 0.000000220039198 | 0.000000220039266 | 0.000000000000068 | 106,321 | 0 |
| 51 | 0.000000153213575 | 0.000000153213618 | 0.000000000000043 | 53,729 | 0 |
| 52 | 0.000000106612314 | 0.000000106612336 | 0.000000000000022 | 101,760 | 0 |
| 53 | 0.000000074137664 | 0.000000074137670 | 0.000000000000006 | 119,267 | 0 |
| 54 | 0.000000051522850 | 0.000000051522851 | 0.000000000000001 | 39,348 | 0 |

The traversal tests **46,295,348 nodes with zero unresolved boxes** across 182 level counts. The input pairs for 4–7 and 43–49 and the LP data for 3 and 50 are byte-identical to T166. All thirteen inherited LP endpoints agree with v3.8.

## Construction and rounding

| $d$ | Fourier scale $s$ | $h$ | $q$ | $C$ | $u$ | $\alpha$ | $\tau$ | $n$ | $m$ | Profiles |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1.10 | 1.62 | 0.71 | 12.90 | 0.760000 | 0.56 | 0.00 | 119 | 30 | 12 |
| 4 | 1.15 | 1.67 | 0.68 | 24.50 | 0.639000 | 0.68 | 0.42 | 41 | 18 | 5 |
| 5 | 1.22 | 1.79 | 0.65 | 48.00 | 0.517000 | 0.71 | 0.32 | 41 | 18 | 5 |
| 6 | 1.28 | 1.79 | 0.45 | 84.00 | 0.413000 | 0.74 | 0.33 | 39 | 18 | 4 |
| 7 | 1.35 | 1.91 | 0.44 | 143.00 | 0.324300 | 0.77 | 0.34 | 41 | 18 | 4 |
| 43 | 2.49 | 6.22 | 0.35 | 183402911.00 | 0.000002716905 | 0.92 | 0.70 | 179 | 21 | 1 |
| 44 | 2.52 | 6.33 | 0.35 | 259063553.00 | 0.000001901769 | 0.92 | 0.70 | 179 | 21 | 1 |
| 45 | 2.54 | 6.45 | 0.35 | 365553666.00 | 0.000001330091 | 0.92 | 0.70 | 179 | 21 | 1 |
| 46 | 2.56 | 6.56 | 0.35 | 515296690.00 | 0.000000929515 | 0.92 | 0.70 | 179 | 21 | 1 |
| 47 | 2.58 | 6.68 | 0.35 | 725672444.00 | 0.000000649076 | 0.92 | 0.70 | 179 | 21 | 1 |
| 48 | 2.61 | 6.79 | 0.35 | 1020976586.00 | 0.000000452907 | 0.92 | 0.70 | 179 | 21 | 1 |
| 49 | 2.63 | 6.90 | 0.35 | 1435148323.00 | 0.000000315796 | 0.92 | 0.70 | 179 | 21 | 1 |
| 50 | 2.649220 | 7.02 | 0.35 | 2015564623.00 | 0.000000220039 | 0.92 | 0.70 | 239 | 22 | 1 |
| 51 | 2.670540 | 7.13 | 0.35 | 2828318984.00 | 0.000000153214 | 0.92 | 0.70 | 239 | 22 | 1 |
| 52 | 2.691665 | 7.25 | 0.35 | 3965550889.00 | 0.000000106612 | 0.92 | 0.70 | 239 | 22 | 1 |
| 53 | 2.712600 | 7.36 | 0.35 | 5555631264.00 | 0.000000074138 | 0.92 | 0.70 | 239 | 22 | 1 |
| 54 | 2.733351 | 7.47 | 0.35 | 7777298212.00 | 0.000000051523 | 0.92 | 0.70 | 239 | 22 | 1 |

### Dimension three

The [dimension-three certificate](cert3.txt) raises the Laguerre degree from 79 to 119. The joint fit varied the Fourier coefficients, positive semidefinite blocks and two center rows, adding constraints at radial and triangle minima. The final taper has $\tau=0$. A $14\times14$ augmented block and thirty $12\times12$ blocks pass rational Schur pivot tests. The radial proof uses 56 mark intervals. The spatial proof uses local Legendre expansions in three variables, with separate rigorous estimates for every omitted term and first partial. The full replay needs no numerical optimization.

For the conservative margin $s_0$ and the constant $M$ used by [fixed.py](fixed.py), the floors at scale $10^{21}$ are $624160934790975874$ and $621642676484513303310$ respectively. The floor of $10^{21}u^2M/(uM+s_0)$ is $758997273747429929296$. Rounding strictly up at scale $10^{11}$ gives the displayed $U_3$.

### Dimensions 49 through 54

Dimension 49 is retained as a control. For 50 through 54 the search used Laguerre degree 239, a single window and center coefficient $\theta=0.12$. Solving moment equations supplied trial double zeros, followed by a linear refit and nonnegative angular optimization. The four new lower measures use separate shell grids and positive masses. [dual_high.py](dual_high.py) verifies their two compact intervals and both infinite tails. The cost $c$ is the origin mass before normalization. With $B$ the rational upper estimate, the two integer floors below show exactly where the outward rounding occurs.

| $d$ | $\lfloor10^{21}B\rfloor$ | $\lfloor10^{21}/c\rfloor$ | $10^{15}(L_d-U_d)$ |
|---:|---:|---:|---:|
| 49 | 315796274634540 | 315796376727071 | 101 |
| 50 | 220039197762680 | 220039266737679 | 68 |
| 51 | 153213574495825 | 153213618610972 | 43 |
| 52 | 106612313789574 | 106612336053595 | 22 |
| 53 | 74137663991586 | 74137670598049 | 6 |
| 54 | 51522849965109 | 51522851405291 | 1 |

In dimension 54 the rounded integers are $51522849+1$ and $51522851$. This leaves one full unit, so precision matters. The angular table uses $10^9$ there and converts upper ordinates to $10^8$ with a ceiling. The high-dimensional squared-median table now reaches 144. The largest required index is $550372$ out of $576000$ by $Y_t\le 9(h+q)^2/4$.

## Reproduction

Run in this directory on 64-bit Linux with Python 3.11 or later, assertions enabled, NumPy, GNU coreutils and g++ with C++20 and signed-overflow sanitizer support. Use an executable temporary filesystem. The copy isolates new build products from the release files.

```sh
(
  set -eu
  here=$(pwd -P)
  fresh=$(mktemp -d)
  export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
  export NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1
  cp "$here"/* "$fresh"/
  cd "$fresh"
  sha256sum --strict -c SHA256SUMS
  python3 -B -u audit.py
  test ! -s stderr.txt
)
```

[Audit](audit.py) checks the exact filename set, hashes, case-insensitive byte scan and empty [stderr.txt](stderr.txt). It then runs [replay.py](replay.py) and [mutation.py](mutation.py) in an isolated directory and requires byte equality for [replay.log](replay.log), [mutation.log](mutation.log) and the empty error stream. The timing receipt is temporary. The expected audit result includes `pattern hits 0`, `RC=0`, `stderr_bytes=0` and all three byte matches. The optional `--files-only` check covers integrity and hygiene alone.

[Replay](replay.py) checks [expected.txt](expected.txt) and [levels.txt](levels.txt) for all 17 dimensions sequentially, ending with dimension three. The sole cover build for this traversal uses

```sh
g++ -O3 -DNDEBUG -std=c++20 -fsanitize=signed-integer-overflow -fno-sanitize-recover=all cover.cpp -o cover
```

[Native checks](cover.cpp) reject range violations independently of C++ assertions. The [mutations](mutation.py) include 8,281 four-corner products and 8,281 quotients, negative fractional center products, malformed angular grids, dimension-three command-line checks, and full scalar control and damaged tables for 50 through 54. Each damaged table yields ten open boxes and status one. The guard tests separately perturb the angular abscissa, $D^{-3}$ displacement, kernel curvature and two unit allowances, $P_3$, auxiliary mean value estimate and retained increment. [SHA256SUMS](SHA256SUMS) covers every other release file.

T187_DONE
