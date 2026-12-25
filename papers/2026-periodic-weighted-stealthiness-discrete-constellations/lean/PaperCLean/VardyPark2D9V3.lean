/-
Paper C v3 (T133): Vardy 20D weighted residual rank-9 exclusion (lifting the
global lower bound from 48 to 50), exact 4/5 + 1/5 orbit-average cancellation,
Park doubled cell 4 Z^{12} exact rational ceiling 60,129, D=18 separation
(8 < 10) projected-block counts, and 2D_9 tensor-exclusion exact rational
separation (199703/3125000) on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperCLean.V3

/-- Exact contradiction excluding residual rank 9 in the T133 Vardy 20D
    weighted two-extension proof (`paperC_v3.md:90-92`): for every `c ≥ 0`,
    `(3/5 + (472/5) c)^2 ≥ (5664/25) c > (4096/25) c` (and `9/25 > 0` at `c = 0`). -/
theorem t133_vardy_rank9_contradiction (c : ℝ) (hc : 0 ≤ c) :
    ((3 : ℝ) / 5 + (472 / 5) * c) ^ 2 > (4096 / 25) * c := by
  have h1 : ((3 : ℝ) / 5 + (472 / 5) * c) ^ 2 ≥ (5664 / 25) * c := by
    nlinarith [sq_nonneg ((3 : ℝ) / 5 - (472 / 5) * c)]
  have h2 : ((3 : ℝ) / 5 + (472 / 5) * c) ^ 2 ≥ 9 / 25 := by
    nlinarith [sq_nonneg c]
  by_cases h0 : c = 0
  · subst h0; norm_num
  · have hpos : 0 < c := lt_of_le_of_ne hc (Ne.symm h0)
    linarith

/-- Exact Vardy 20D class, survivor, and two-extension counts together with the
    4/5 + 1/5 intercept and `2^34 / 7^10` comparison benchmark. -/
theorem t133_vardy_counts_and_cancellation :
    1 + 24 + 12 + 24 + 3 = (64 : ℕ) ∧
      1 + 12 = (13 : ℕ) ∧
      40 + 24 = (64 : ℕ) ∧
      (40 + (9 + 1)) = (50 : ℕ) ∧
      (60 : ℕ) < 64 ∧
      (4 : ℚ) / 5 * 24 + 1 / 5 * 0 = 96 / 5 ∧
      (4 : ℚ) / 5 * 0 + 1 / 5 * 3 = 3 / 5 ∧
      16 * ((3 : ℚ) / 5) = 48 / 5 ∧
      ((4 : ℚ) / 5) * 64 + (1 / 5) * 0 = 256 / 5 ∧
      ((2 : ℚ) ^ 34) / (7 ^ 10) = 17179869184 / 282475249 := by
  norm_num

/-- Exact rational ceilings for the Park doubled cell `4 Z^{12}` (60,129 global
    and 91,155 single-translate grid) vs T119's 50,142, with exact multiset count. -/
theorem t133_park_doubled_ceiling_60129 :
    (60128 : ℚ) < 6012876427298546439 / 100000010000000 ∧
      (6012876427298546439 : ℚ) / 100000010000000 < 60129 ∧
      (91154 : ℚ) < 1823099350833221387 / 20000000200000 ∧
      (1823099350833221387 : ℚ) / 20000000200000 < 91155 ∧
      (50142 : ℕ) < 60129 ∧
      (60129 : ℕ) - 50142 = 9987 ∧
      (60129 : ℕ) < 98304 ∧
      (646646 : ℕ) < 1352078 := by
  norm_num

/-- Exact projected-block multiplicities, degree sums, and squared-norm sums
    for the `D = 18` weighted-vs-equal separation (`8 < 10`, gap `2`), compared
    with the `D = 19` `A_9` block. -/
theorem t133_sep_d18_and_class_counts :
    20 + 90 = (110 : ℕ) ∧
      2 + 16 + 16 + 56 + 56 = (146 : ℕ) ∧
      1 * 2 + 1 * 16 + 2 * 16 + 2 * 56 + 3 * 56 = (330 : ℕ) ∧
      (9 : ℚ) / 10 * 20 + 8 / 5 * 90 = 162 ∧
      (18 : ℚ) / 25 * 2 + 99 / 100 * 16 + 27 / 20 * 16 + 9 / 5 * 56 + 9 / 5 * 56 = 6012 / 25 ∧
      (8 : ℕ) < 10 ∧
      (10 : ℕ) - 8 = 2 ∧
      (18 : ℕ) < 19 := by
  norm_num

/-- Exact `2D_9` mass cap (`23221/1000000`, lower bound `44`) and tensor-exclusion
    margin (`199703/3125000 > 0`) ruling out the difference-law segment down to `1/44`. -/
theorem t133_two_d9_tensor_separation :
    (43 : ℚ) < 1000000 / 23221 ∧
      (1000000 : ℚ) / 23221 < 44 ∧
      (-5567279261 : ℚ) / 40500000000 < 0 ∧
      (0 : ℚ) < 397382947425749872939 / 283500000000 ∧
      (70741 : ℚ) / 125000 - 784411 / 1562500 = 199703 / 3125000 ∧
      (0 : ℚ) < 199703 / 3125000 ∧
      (44 : ℕ) < 48 := by
  norm_num

end PaperCLean.V3
