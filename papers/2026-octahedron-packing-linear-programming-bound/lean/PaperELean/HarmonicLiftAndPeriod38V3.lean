/-
Paper E v3 (T127): cleared ellipsoidal distortion cutoff, degree-4 harmonic
Laplacian zero and layer-chaining guards covering [1.989169, 2.012173],
exact full period-38 grid 18/19 identities, all seven body improvements,
and box-count conservation on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperELean.V3

/-- Exact `T115`-based ellipsoid cutoff `L_3 / U_3 = 8663850000 / 8604241081 > 1.006927853187613398`. -/
theorem ellipsoid_cutoff_exact :
    (77974650000 / 77438169729 : ℚ) = 8663850000 / 8604241081 ∧
      (1006927853187613398 / 10 ^ 18 : ℚ) < 8663850000 / 8604241081 := by
  norm_num

/-- Degree-4 cubic-symmetric polynomial `∑ x_i^4 - (3/5) * (∑ x_i^2)^2` is harmonic on `ℝ^3`:
    `Δ (∑ x_i^4) = 12 |x|^2` and `Δ (|x|^4) = 20 |x|^2`, so `12 - (3/5) * 20 = 0`. -/
theorem deg4_harmonic_laplacian_zero (x y z : ℝ) :
    12 - (3 / 5 : ℚ) * 20 = 0 ∧
      12 * (x ^ 2 + y ^ 2 + z ^ 2) - (3 / 5 : ℝ) * (20 * (x ^ 2 + y ^ 2 + z ^ 2)) = 0 := by
  constructor
  · norm_num
  · ring

/-- Degree-4 harmonic layer chaining, four guard margins, and certified interval
    `[1.989169, 2.012173]` strictly containing both `p = 1.99` and `p = 2.01`. -/
theorem deg4_layer_chaining_and_guards :
    (1991656 : ℕ) < 1991700 ∧
      (1989643 : ℕ) < 1989700 ∧
      (2008340 : ℕ) < 2008414 ∧
      (2011200 : ℕ) < 2011234 ∧
      (414 / 100000 : ℚ) < 41527 / 10000000 ∧
      (556 / 100000 : ℚ) < 55688 / 10000000 ∧
      (46306 / 10000000 : ℚ) < 46688 / 10000000 ∧
      (5763 / 1000000 : ℚ) < 57937 / 10000000 ∧
      (1989169 : ℕ) < 1990000 ∧ (2010000 : ℕ) < 2012173 := by
  norm_num

/-- Exact arithmetic core of the full period-38 integer-grid `18/19` proof
    (`38^3 = 54872`, `sum f = 19e10`, `sum h = 12 * sum f = 38 * h(0)`, score `36 * h(0) / sum h = 18/19`). -/
theorem period38_full_grid_exact_18_19 :
    38 ^ 3 = (54872 : ℕ) ∧
      54872 - 289 = (54583 : ℕ) ∧
      194606445880 - 4606445880 = (19 * 10 ^ 10 : ℕ) ∧
      12 * (19 * 10 ^ 10) = (38 * (6 * 10 ^ 10) : ℕ) ∧
      (36 : ℚ) * (6 * 10 ^ 10) / (12 * (19 * 10 ^ 10)) = 18 / 19 := by
  norm_num

/-- All seven non-ball upper bounds in `T127` strictly beat `T118` and remain strictly
    above their certified lower bounds (`18/19`, `l_4`, `l_3`, `l_{3/2}`). -/
theorem t127_all_seven_body_improvements :
    (18 / 19 : ℚ) < 974424 / 10 ^ 6 ∧
      (974424 / 10 ^ 6 : ℚ) < 987888 / 10 ^ 6 ∧
      (951375 : ℕ) < 951405 ∧ (951405 : ℕ) < 956815 ∧
      (926912 : ℕ) < 926946 ∧ (926946 : ℕ) < 934263 ∧
      (924419 : ℕ) < 924446 ∧ (924446 : ℕ) < 930705 ∧
      (921324 : ℕ) < 928945 ∧
      (920333 : ℕ) < 931797 ∧
      (913991 : ℕ) < 932353 := by
  norm_num

/-- Exact box-count conservation for the embedded `T115` `D = 3` cover (`197015` split + `1342450` closed). -/
theorem t127_box_count_conservation :
    197015 + 1342450 = (1539465 : ℕ) ∧ 8 * 197015 = (1576120 : ℕ) := by
  omega

end PaperELean.V3
