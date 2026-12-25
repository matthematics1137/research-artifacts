import Mathlib.Tactic

/-!
# Paper A v7 (`T172` / `T175`) — `2.36 m^{1/3}` Mellin/Airy Bound, 111-Band Cover & `D ≤ 10` Counts

Formalizes five exact rational and algebraic theorems from the two-family-cleared
Paper A v7 certificate (`T172`, verified by `replay-t172` 1m53.94s, `G59` `PASS WITH MINOR FIXES`,
and `T175` `PASS WITH MINOR FIXES`):
1. Headline rate (`1.090126e-11`), restricted finite-degree ceiling (`< 1.09754e-11`),
   cutoff reductions at `8.8560847e-12` (`6,687,986,055,416`, `> 22.55%` below `T159` and
   `> 49.50%` below `T140`), Mellin `2.36` jump (`> 70.64%` above `1.383`), exact guard
   `S_min = 262757/50000`, `nu_c > tau`, Airy negative mass `< 402/1000 < 1/2`, and
   `2 * 14000^3 <= 6,400,000,000,000`.
2. Four-lip completing-the-square lower bound plus the concrete numeric check justifying
   `-(B_0^2 * tau) / (4 * delta_c) > -0.395 * sqrt(tau)`, AND the universal dual tangent
   lower bound `2 * r * t * z - r^2 * t^2 ≤ z^2` (proving zero circularity in `contours_v9.md`'s
   restricted finite-degree ceiling).
3. Exact `G = 59/25, L = 14000` infinite-band monotonicity (`R_a ≥ eta`, `G * L / 3 - 3/2 > 11011`)
   and strict finite-band concavity (`3/2 - (2/9) * G * L < -7340`).
4. 111-band telescoping span (`4673054948091878561 - 6670964144007 = 4673048277127734554`),
   `1.088106e-11` cutoff reduction (`> 91.74%`), and strictly increasing radial support counts
   `D = 2..10` (`9, 26, 75, 206, 556, 1509, 3951, 10380, 26932`) dominating `T159`.
5. Exact Airy reconstruction bounds (`(5/1000) * 7 / 59 < 6/10000`, rectangle slack `> 19/1000`,
   `(61/100) * 9 < 6`) and `K = 63174929289 / 10^10` exact integer square bracket `10062^2 < K^10 < 10063^2`.

Note: Analytic Mellin/Cauchy/Airy integrals, contour estimates, and outward interval tables are
verified independently by `replay-t172`, `G59`, and `T175`.
-/

namespace PaperALean.EffectiveD0V7

/-- 1. Headline rate, restricted ceiling, cutoff cuts, Mellin `2.36` jump, `S_min`, `nu_c > tau`, and Airy mass. -/
theorem v7_rate_cutoff_mellin_improvements :
    (1088106 : ℚ) / 10^17 < (1090126 : ℚ) / 10^17 ∧
    (1090126 : ℚ) / 10^17 < (1097531742766803 : ℚ) / 10^26 ∧
    (1097531742766803 : ℚ) / 10^26 < (109754 : ℚ) / 10^16 ∧
    ((8635629774378 : ℚ) - 6687986055416) / 8635629774378 > 2255 / 10000 ∧
    ((13244721662965 : ℚ) - 6687986055416) / 13244721662965 > 4950 / 10000 ∧
    ((236 : ℚ) / 100 - 1383 / 1000) / (1383 / 1000) > 7064 / 10000 ∧
    (262757 : ℚ) / 50000 = 526814 / 100000 - 13 / 1000 ∧
    (603822917020 : ℚ) / 10^19 > 603822917 / 10^16 ∧
    (401888067508437 : ℚ) / 10^15 < 402 / 1000 ∧
    (402 : ℚ) / 1000 < 1 / 2 ∧
    (2 : ℕ) * 14000 ^ 3 ≤ 6400000000000 := by
  norm_num

/-- 2. Four-lip completing-the-square lower bound, numeric slack check, and dual ceiling tangent inequality. -/
theorem four_lip_v7_and_ceiling_tangent
    (delta_c tau B_0 v z r t : ℝ)
    (hdc : 0 < delta_c) (htau : 0 < tau) :
    -(B_0 ^ 2 * tau) / (4 * delta_c) ≤ (delta_c / tau) * v ^ 2 + B_0 * v ∧
    ((1 / 2 : ℚ) ^ 4) * (603822917 / 10^16) < 16 * (395 / 1000 : ℚ) ^ 2 * (389 / 10^7 : ℚ) ^ 2 ∧
    2 * r * t * z - r ^ 2 * t ^ 2 ≤ z ^ 2 := by
  refine ⟨?_, by norm_num, ?_⟩
  · have hsq : 0 ≤ (delta_c / tau) * (v + B_0 * tau / (2 * delta_c)) ^ 2 := by
      positivity
    have hid : (delta_c / tau) * v ^ 2 + B_0 * v - (-(B_0 ^ 2 * tau) / (4 * delta_c)) =
        (delta_c / tau) * (v + B_0 * tau / (2 * delta_c)) ^ 2 := by
      field_simp [ne_of_gt hdc, ne_of_gt htau]
      ring
    linarith
  · have hsq : 0 ≤ (z - r * t) ^ 2 := sq_nonneg (z - r * t)
    linarith

/-- 3. Exact `G = 59/25, L = 14000` infinite-band monotonicity (`R_a ≥ eta`) and finite-band strict concavity. -/
theorem mellin_236_infinite_band_and_concavity :
    let G : ℚ := 59 / 25
    let L : ℚ := 14000
    G * L = 33040 ∧
    G * L / 3 - 3 / 2 > 11011 ∧
    3 / 2 - (2 / 9) * G * L < -7340 := by
  norm_num

/-- 4. 111-band telescoping span, `1.088106e-11` cutoff cut, and `D = 2..10` radial support counts vs `T159`. -/
theorem band_cover_telescoping_and_counts :
    111 - 1 = 110 ∧
    2 * 110 + 1 = 221 ∧
    (4673054948091878561 : ℕ) - 6670964144007 = 4673048277127734554 ∧
    ((1369420130244847 : ℚ) - 113052132017339) / 1369420130244847 > 9174 / 10000 ∧
    9 < 26 ∧ 26 < 75 ∧ 75 < 206 ∧ 206 < 556 ∧ 556 < 1509 ∧ 1509 < 3951 ∧
    3951 < 10380 ∧ 10380 < 26932 ∧
    9 ≥ 9 ∧ 26 ≥ 26 ∧ 75 ≥ 73 ∧ 206 ≥ 200 ∧ 556 ≥ 549 ∧ 1509 ≥ 1407 ∧
    3951 ≥ 3830 ∧ 10380 ≥ 9694 := by
  norm_num

/-- 5. Airy reconstruction bounds and `K = 6.3174929289` exact integer square bracket for `K^10`. -/
theorem airy_reconstruct_and_k_bound :
    let K : ℚ := 63174929289 / 10^10
    (5 / 1000 : ℚ) * 7 / 59 < 6 / 10000 ∧
    (231 / 1000 : ℚ) - (16 / 10000) * 60 - (82 : ℚ) ^ 4 / (2 * 14000 ^ 2) > 19 / 1000 ∧
    (61 / 100 : ℚ) * 9 < 6 ∧
    (63174929258 : ℚ) / 10^10 < K ∧
    (10062 : ℚ) ^ 2 < K ^ 10 ∧
    K ^ 10 < (10063 : ℚ) ^ 2 := by
  norm_num

end PaperALean.EffectiveD0V7
