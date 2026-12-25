# Paper E v11 · The regular octahedron LP below 0.94785

\[
 \boxed{\displaystyle\frac{18}{19}\le\Delta_{\rm LP}<0.947849951725291.}
\]

This also bounds the density of translative packings of the regular octahedron. The second result extends **continuous periodic uniqueness** to \(7L\) and \(8L\). The two proofs are independent.

| Quantity | v10 · T184 | v11 · T193 |
|---|---:|---:|
| Displayed strict upper bound, rounded outward | 0.947899682833234 | **0.947849951725291** |
| Excess over \(18/19\) using the unrounded upper rational | < 0.000531261780602352547698 | **< 0.0004815306726584832951960** |
| Gap closed from 0.972912750 using the unrounded upper rational | > 97.9202359% | **> 98.11492142%** |
| Refitted Hermite degree | 174 | 234 |
| Hermite symmetry classes | 20,580 | 48,590 |
| Additional radial scales | 0 | 2 |
| Anisotropic orbits | Vertex and face | Vertex, edge and face |
| Filter degree | 172 | 216 |
| Smoothed cube width | \(46/5\) | \(203/20\) |
| Periods with continuous uniqueness | \(2L\) through \(6L\) | **\(2L\) through \(8L\)** |
| Indices in \(L\) | 8, 27, 64, 125, 216 | 8, 27, 64, 125, 216, **343, 512** |

## Precision of the comparison

The [proof](proof.md) and [replay](replay.py) give the following outward-rounded interval for the new feasible score.
\[
 0.947849951725290062242564350911324 < U(F) < 0.947849951725290062242564350911325.
\]
Let \(u\) be the **unrounded rational upper enclosure** for this score and \(l\) the corresponding unrounded lower enclosure for v10. The interval and table display shorter decimals. Replay checks the inequalities on the rational values before formatting.

* The gain \(l-u\) exceeds **0.0000497311079438692525017455556642549023**.
* Starting at the published v10 lower enclosure \(l_{10}=0.947899682833233931495066096466989\) gives \(l_{10}-u>0.000049731107943869252501745555664\).
* Using the **displayed** v11 upper bound gives the exact decimal difference \(l_{10}-0.947849951725291=0.000049731107942931495066096466989\).
* With Dostert's supplied 2017 comparison value \(D=0.972912750\), the certified fraction \((D-u)/(D-18/19)\) exceeds \(0.9811492142286990621386811\). Even the shorter upper bound closes more than 98%.

## What changes in the proofs

The [integer coefficients](coeff.json) alone give a strict upper bound of \(0.94784996000000902491149806416421\). We used degree 234 to pass the primary target after testing degree 218. We matched two radial Gaussian scales and three orbits of stretched Gaussians with degree-216 polynomials, and optimized the combined filter amplitude and the compact convolution square amplitude under explicit sign bounds. The resulting gain over this Hermite block exceeds \(0.0000000082747189626\). The five filter rows have fixed relative weights. No optimality is claimed for this parameter choice.

Section 4 proves obstructions for two fixed vectors. Using the [v10 block](gauss174.json), the specified filtered subtractions through order 108 with the old cube have score above \(0.947899516093176648\). Arbitrary centered plain Gaussian subtractions alone have score above \(0.947888967237112531\). With the [v8 block](gauss150.json) the respective thresholds under the v8 conditions are \(0.947923165595313189\) and \(0.947916199589162866\).

At exclusion six, Minkowski’s 1904 lattice is
\[
 L=\{x\in\mathbb Z^3:x_1+11x_2+7x_3\equiv0\pmod{38}\}.
\]
The [7L weights](period7.json) use \(\mathbb Q(2\cos(2\pi/7))\) and the [8L weights](period8.json) use \(\mathbb Q(\sqrt2)\). Exact first moments and upper bounds on 6,385 and 9,596 closed simplices respectively force the unique optimal measure to be the comb of \(L\). This covers all positive Borel measures with positive Fourier transform satisfying the gap and period conditions, including singular, diffuse, off-grid and asymmetric inputs. No support discretization is assumed.

The stretch target \(<0.94780\) and the unrestricted LP optimum remain open here. No dual strictly above \(18/19\) is established.

## Reproduction

Use Python 3.10 or newer with assertions enabled, GNU C++20 on x86-64 with 128-bit integers and UBSan, and GMP with its C++ headers and libraries. Start in the delivered directory. Replay uses the Python standard library and builds [bernstein.cpp](bernstein.cpp) and [torus.cpp](torus.cpp) in a temporary directory. Both use fatal signed-overflow and undefined-behavior checks. No optimization software is required.

~~~sh
set -eu
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
export NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
sha256sum --strict -c SHA256SUMS
python3 -B audit.py
run=$(mktemp -d)
mkdir "$run/package"
cp *.py *.cpp *.json *.md receipt.txt stderr.txt SHA256SUMS "$run/package/"
export TMPDIR="$run"
(cd "$run/package" && python3 -B replay.py) >"$run/receipt" 2>"$run/stderr"
test ! -s "$run/stderr"
cmp receipt.txt "$run/receipt"
cmp stderr.txt "$run/stderr"
(cd "$run/package" && sha256sum --strict -c SHA256SUMS && python3 -B audit.py)
~~~

The [receipt](receipt.txt) records 120,429 tensor Bernstein leaves including the face at infinity, five finite Laguerre intervals and one infinite tail, 180 outer shells for the compact term, seven continuous torus proofs and 125 rejected mutations. The [error log](stderr.txt) is empty. The [audit](audit.py) checks the exact file set, [manifest](SHA256SUMS), local links, byte pattern and completion markers.

T193_DONE
