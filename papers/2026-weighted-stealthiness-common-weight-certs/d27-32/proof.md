# Continuum certificates for dimensions 27 through 32

The analytic framework is T59 §§4, 6, 8 and 9 with the corrections in T64. The changes to the proof and the verifier are given below. All proof inputs after discovery are ordinary integers or exact fractions. Binary64 values are converted exactly. The numerical trial, search objectives and mesh slack are diagnostics only. The scripts require assertions. Each final run starts with new coefficients and saves them as rational strings or integers for independent replay.

## Density comparisons

The degree-79 primal certificate uses the T59 Laguerre recurrence and integer Bernstein bisection after compactifying both half-lines. Its integer output is a strict density upper endpoint in units of 10^-11. In odd dimension the lower Machin bound is used in the squared gamma denominator. The dual supplies the lower endpoint by rounding 1/C_d down in the same units. The exact equality in dimension 24 comes from Leech sharpness. The primal script also verifies the rational bounds 518.249022660814911 and 518.249022660814912 for 12! divided by pi^12.

## Dual measure

Keep R = 5/2, U = (2R)^d, the T59 spherical probability measures and O_m(z) = 0F1(;m/2;-z²/4). The spatial density outside the shells is the indicator of r ≥ R times G(r)/V_d. We require G(r) ≥ 0 only for r ≥ R. Here G = 1 + sum b_j O_d(w_j r). The ordinary Fourier density S(t) is checked for all t ≥ 0, including all resonances by continuity of the integral representation in T59 §6.1. All noncentral shell weights are positive and spatial radii are at least one. The distributional pairing in that section gives f_d ≤ C_d.

We use the decreasing energy of z^p O_m(z) from T59 §6.2 with p = (m-1)/2, starting at 32. For 27 ≤ m ≤ 34 we have 1024 - p(p-1) > 0. The energy comparison uses the exact square c_m²/32^(m-1) with padding 10^-30. The integer square root in subsequent envelope denominators rounds down. Thus each envelope is valid on z ≥ 32. All Rw_j ≥ 32. The exterior margin g0 and the Fourier tail margin s0 at T = 23·255/64 > 84 ≥ w_j follow by the same monotonicity as T59 §6.3. Both are checked as exact fractions.

For each dyadic argument the fixed-point series uses Q = 2^256, P = 2^(280+floor(3z/2)), n = 110+floor(7z/5). The first omitted term is at most exp(ez-2n-2) ≤ exp(-220). Subsequent terms decrease. Horner floors cost at most exp(z)/P and the final floor less than 1/Q. The error is below 3/Q. This also more than suffices for the energy test by |O_m| ≤ 1. The integral quotient amplification at all sampled points is checked below 10^7, and the total coefficient bound is 10^44. With ε = 3/Q, the code verifies

    10^12 [10^44 (10^7 (2ε+ε²) + 1/Q) + 1/Q] < 10^-9.

For compact verification use degree 23. The normalized moment is the product of (i+1)/(d+i) for even i from 0 to 22. The integrated derivative bound uses (32/(Rw))^(d+24) + 2 bound(Rw), since d/(d+24-p) ≤ 2. The equally spaced interpolation product in grid units is bounded by (k+1)!(23-k)! ≤ 23! on the kth interval. The interpolation loss is therefore at most Ms h^24/24. The integer Bernstein matrix scaled by (23!)² has absolute row sums below 10^12 times that scale. The additional allowance 10^-9 covers propagated ordinate errors. Successful leaves cover the full closed interval [0,T]. Adjustments to the discovered spatial weights happen before all checks.

## Radial proof

Use the notation of T59 §8.1. The divisor C of w = W/C is independent of C_d. The checks give F ≤ 0 on radius ≥ 1 and H ≥ 0 above the window by two half-line Bernstein proofs starting at downward-rounded arguments. The two signs refer to the Fourier pair of the midpoint argument. In particular, on and below the window we test N = H + 2p₀w − P(1)w². We have D = b − 2J(r²/4) ≥ b − 2 > 0 and M_s = C² N/D. The origin check uses an upper bound on the volume for H(0) − p₀ − V_d b F(0). The control additionally checks the opposite sign using an upper bound on the origin ceiling with the lower Machin bound.

The exact Machin bracket has width 2·10^-125. Use Q = 10^112 for radial, kernel and angular evaluation. The largest stencil radius is below 11. Normalize the radial polynomial by r²/121. Its absolute coefficient sum is below 10^68 and its degree at most 111. Rounding coefficients and flooring Horner products cost below 225/Q before multiplication by the exponential. The reduced exponential argument has magnitude below 1. The degree-77 Taylor error and seven squarings give

    [3^7 (1/78! + 200/Q) + 3^7/Q] · 10^68 < 10^-35.

The change in the radial polynomial due to pi is bounded by 111 times the relative bracket width times 10^68. The exponential change costs at most 121 times the absolute width times 10^68, since s ≥ 1. Together with the product floor this gives error below 10^-34. The ball series now uses x/81 for 0 ≤ x ≤ 81 and degree 71. Its decreasing alternating tail is bounded by the first omitted term at 81, verified below 10^-40 at the chosen lower pi. The characteristic-function derivative bound adds at most 9 times the bracket width. Since the ball function has absolute value at most one, J is accurate within 10^-38 after squaring. All generated angular polynomials have degree 16 and the corresponding power evaluation has error below 40/Q. The 10^-20 allowances on the radial tables cover these errors and the intervening integer divisions, including the window floors. Separate regression probes use 10^-25 for H and 10^-35 for J, exact rational W and P, and an upper bound for D from the lower J bound.

The fourth derivative argument of T59 §8.6 applies unchanged. The norm bound uses two integer square roots followed by an exact strict test. On the G = 3200 grid the sum of the centered-difference and linear interpolation allowances for H″ is at most 500(1/12+1/8)/G² < 1/90000, including spare room for the negligible ordinate errors. Add the window curvature bound 66(2p₀/C + P(1)/C²). Each cell preceding the upper support endpoint is proved positive by subtracting the curvature loss divided by 8G² or by testing all 64 subcells with the loss divided by 8(64G)². For later cells the polynomial tail suffices. This proves N ≥ 0 everywhere and permits clipping coarse negative lower bounds to zero. The denominator upper bound uses |D″| < 2 as in T59 §8.8.

## Triangle proof

Order the sides. With fewer than two active windows all terms are nonnegative. Otherwise the middle side lies in the open window and the largest side is less than twice its upper endpoint. The initial grid, ordering, triangle equality and relevance filters are those of T59 §8.10. Canonical rounding down preserves ordering and selects a child of the selected parent. Direct bounds use the two median and signed cosine interval formulas and overlapping range extrema of §§8.11–8.12. Every query checks its indices. Kernel values use the expanded [0,81] squared-argument domain. Signed window products use upper windows for positive angular upper bounds and lower windows for nonpositive upper bounds.

For one zero side the full expression is

    M_s(0) J(r²) + 2 M_s(r) J(r²/4) − W(r)² P(1).

On the closed support the verifier proves the first term alone exceeds P(1), by taking the minimum of the corrected kernel table over the outward-rounded range. Off the support both midpoint terms are nonnegative. At the fully collapsed triangle the value is 3 M_s(0) > 0. Zero adjacent sides are also included by subdivision. A box touching zero has zero window on that side, so the artificial denominator used there is harmless.

The table corrections use T59 §8.9 with angular grid L = 16000, kernel grid B = 1000 and fourth derivatives bounded by 10^9 and 1 respectively. One improvement is the left endpoint. If L P″(−1) > 150000000, the bound |P‴| ≤ 5000·31³ < 150000000 gives convexity on the first cell. The chord between upper endpoints is then an upper bound, so the ordinate at −1 can be replaced by the exact ceiling of 10^8 P(−1). This reduces excess subdivision near collinear triangles. In all other cases the original padded endpoint is retained.

On the secondary cube [h−0.16,h+0.16]³ all sides are positive. With endpoints u,v, the ratio v/u is at most 4.52/4.20. The exact cosine limits in T59 §8.12 follow from the monotone adjacent-side derivatives and decreasing opposite-side derivative. We use the corresponding angular slice with an additional node on each end. The unscaled window satisfies

    W(r) ≥ (1 − (16/35)²)² = (969/1225)².

The verifier checks all downward-adjusted vertex weights are at least 6257131 in units of 10^-7. Outside this cube the direct test clamps downward-adjusted lower endpoints to zero.

The bounds m₀,m₁,m₂ are obtained from C²N = M_s D with D ≥ b−2 and |D′|, |D″| ≤ 2. The angular finite-difference padding uses the fourth-derivative estimate 5·10^9/(24L²) < 1, padded by 2. For J the derivative bound (π²/(d+2))³ < 0.041 gives transport over two kernel cells below 0.000082, covered by 1/10000. This bounds the distance from J″ to a neighboring triangular average, on the full grid slice from floor of the lower argument through ceil of the upper. Transport of J′ from its cell average and J from a node then costs at most k₂/B and k₁/B. The raw table has scale 10^14, with 2^j units included for rounding in order j and further 10^-12 padding at orders 0 and 1. The local angular transport follows the same argument with the extra centered stencils.

For t = v/u² the sum of separate pure second derivative suprema is bounded above by

    3 [ k₀m₂ + vk₁m₁ + m₀(9v²k₂/4+5k₁/2)
        + 132a₀ + 18a₁t + 3(a₂t²+a₁/u²) ].

This uses the product rule in each coordinate, |W′| ≤ 4.5, |W″| ≤ 66, and first and pure second cosine derivatives bounded by t and 1/u². The code takes the floor plus one. At all eight vertices the integer lower bound must strictly exceed floor(curv k² 10^12/(8G²)), sufficient for successive linear interpolation. Direct and secondary successes exhaust all selected boxes when the last unresolved count equals zero.

## Integer ranges

All tables are constructed from arbitrary precision integers before conversion to signed 64-bit values. Before differencing, raw angular entries are bounded by 5001·10^8 and raw kernel entries by 2·10^14. The verifier checks the corrected ranges, adjacent differences, coordinate products, packing, interpolation numerators and both signed window products. With end below 65536 the packed triple fits in 48 bits. The direct contribution for nonnegative multiplier m and kernel j is computed as

    m floor(j/1000) + floor(m/1000) (j mod 1000) ≤ mj/1000 ≤ 10^18

by limiting j to floor(10^18/(1+floor(m/1000))). The signed contribution after both divisions has magnitude below 5.1·10^15. Their three-term sum fits. For vertices the pre-division midpoint product is at most 5·10^18, with the same signed bounds. The product checks are themselves in Python integers.

## Conclusion

Use the finite ordered-triple argument of T59 §§8.1–8.3 with both midpoint endpoints removed and the diagonal retained in the autocorrelation. This yields r_u ≥ b. In the stationary attainment and rigidity convention of T59 §9 and T64 §8, coincident positive masses are merged and centered diffraction includes the origin. Equality r_w = f_d forces zero variance of the scaled site masses and hence common mass almost surely. The exact chain f_d ≤ C_d < b ≤ r_u rules this out. Consequently W_d < Δ_LP,d. The tabulated b−C_d bounds the common-mass obstruction gap r_u−f_d. The weighted conclusion is qualitative. The earlier classification through 26 and the sharp lattice cases are inputs.
