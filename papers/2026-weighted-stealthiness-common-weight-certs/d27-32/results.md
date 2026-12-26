# Strict separation in dimensions 27 through 32

All six dimensions passed the full computer-assisted proof. Under the equality-rigidity convention and the previously locked results through 26, this extends the classification to

\[
  1\le D\le32,\qquad
  W_D=\Delta_{\mathrm{LP},D}\quad\Longleftrightarrow\quad D\in\{1,2,8,24\}.
\]

The new certificates give \(f_D\le C_D<b_D\le r_{u,D}\). The gap column is a lower bound on \(r_{u,D}-f_D\). The weighted conclusion is strict inequality in each new dimension.

| D | C_D | b_D | Gap | LP density lower | LP density upper | Boxes tested | Wall s | Peak KiB |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 27 | 1412.030 | 1412.040 | 0.010 | 0.00070820025 | 0.00070824191 | 221268 | 22.43 | 163136 |
| 28 | 1979.260 | 1979.270 | 0.010 | 0.00050523933 | 0.00050526652 | 241713 | 27.25 | 161720 |
| 29 | 2778.960 | 2778.980 | 0.020 | 0.00035984684 | 0.00035986962 | 255786 | 25.97 | 160268 |
| 30 | 3907.860 | 3907.880 | 0.020 | 0.00025589453 | 0.00025591341 | 393314 | 26.45 | 159428 |
| 31 | 5503.570 | 5503.575 | 0.005 | 0.00018170024 | 0.00018171801 | 455234 | 34.05 | 204408 |
| 32 | 7761.600 | 7761.602 | 0.002 | 0.00012883941 | 0.00012885201 | 463071 | 42.01 | 198344 |

Every endpoint is rational. The lower density column rounds 1/C_D downward. The primal verifier gives the strict upper endpoint. Wall time and peak memory refer to each dimension's three sequential fresh processes. The [verbatim summary](receipts/summary.stdout) is generated from the individual receipts. No unresolved boxes remain.

## Repaired triangles

The three T64 points were kept in the active constraint set during discovery. The table gives outward lower endpoints for \(\mathcal T_s\) at those points. The independent [direct recurrence audit](receipts/points.stdout) gives brackets of width \(10^{-24}\).

| D | Rational sides | Certified lower endpoint |
|---:|---|---:|
| 28 | (4.539, 4.539, 4.410) | 0.000159248536 |
| 30 | (4.655, 4.763, 4.763) | 0.000085232619 |
| 30 | (4.713, 4.713, 5.619) | 0.000031873782 |

Additional cuts near (4.594, 4.594, 4.594) in 29 and (4.880, 5.000, 5.000) in 32 helped close the last boxes. The final proof is exhaustive over all triangles. No claim of validity is made for the earlier failed vectors.

## Negative control

At b = 518.250 the reconstructed 24-dimensional candidate has origin ceiling at most 518.247837996. The [control receipt](receipts/bessel24.stdout) records a failed origin comparison and successful half-line tests. The known equality at 24 comes from Leech sharpness.

See the [proof notes](proof.md), `certificates/` and [reproduction guide](README.md).

## Verification totals

The fresh run tested 2,030,386 triangle boxes and took 178.16 seconds across the six dimensions. Maximum process RSS was 204,408 KiB. The control took 6.13 seconds separately. The [replay comparison](receipts/comparison.stdout) confirms identical proof output for all 19 certificates and control checks after removal of discovery prefixes.
