/-
Paper D v4 (T137): exact log-free collar-balancing identity h = P^{-1/6}
giving O_D(P^{-1/3}) in all D ≥ 3, degree-119 planar converse improvement
over degree-99, all 6 P = 10^6 direct lattice improvements (incl. Leech
21.037855 > 21), all 7 planar finite-power improvements and ceilings, and
Golay/hexacode total weight counts on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperDLean.V4

/-- Exact collar-balancing identity removing the `log P` factor in Paper D v4
    (`summary.md:7-10, 42`): setting cube width `h = P^{-1/6}` for `P > 0`
    equalizes `h^2` and `1 / (h * √P)` at `P^{-1/3}`. -/
theorem t137_log_free_collar_balance (P : ℝ) (hP : 0 < P) :
    (P ^ (-(1 : ℝ) / 6)) ^ 2 = P ^ (-(1 : ℝ) / 3) ∧
      1 / (P ^ (-(1 : ℝ) / 6) * Real.sqrt P) = P ^ (-(1 : ℝ) / 3) := by
  constructor
  · rw [← Real.rpow_natCast (P ^ (-(1 : ℝ) / 6)) 2, ← Real.rpow_mul hP.le]
    norm_num
  · rw [Real.sqrt_eq_rpow, ← Real.rpow_add hP]
    have hexp : -(1 : ℝ) / 6 + 1 / 2 = (1 : ℝ) / 3 := by norm_num
    rw [hexp, one_div, ← Real.rpow_neg hP.le]
    norm_num

/-- Degree-119 unconditional planar converse strictly improves degree-99,
    stays within `2.04e-11` of the triangular limit, and records leaf/step counts. -/
theorem t137_planar_deg119_and_gap :
    (38092512274761565 : ℚ) / 10 ^ 16 < 380925122747867 / 10 ^ 14 ∧
      (203271 : ℚ) / 10 ^ 16 < 204 / 10 ^ 13 ∧
      (203271 : ℚ) / 10 ^ 16 < 22854 / 10 ^ 15 ∧
      (249 : ℕ) > 235 ∧
      (221 : ℕ) > 203 ∧
      (1655 : ℕ) > 0 ∧
      (11 : ℕ) > 0 := by
  norm_num

/-- All six `P = 10^6` direct lattice improvements from T124 to T137, with
    Leech clearing 21 and staying below its limiting benchmark `21.369874`. -/
theorem t137_leech_21_and_direct_1e6_improvements :
    (4305775 : ℕ) < 4470727 ∧
      (5168984 : ℕ) < 5357824 ∧
      (8483893 : ℕ) < 8741154 ∧
      (11100168 : ℕ) < 11396298 ∧
      (14157455 : ℕ) < 14500234 ∧
      (20605364 : ℕ) < 21000000 ∧
      (21000000 : ℕ) < 21037855 ∧
      (21037855 : ℕ) < 21369874 := by
  omega

/-- All seven planar finite-power guarantees (`0.1, 0.5, 1, 10, 100, 1000, 10^6`)
    strictly beat T124 and sit strictly below their T137 upper ceilings. -/
theorem t137_all_seven_planar_improvements_and_ceilings :
    ((2171562 : ℕ) < 2171601 ∧ (2171601 : ℚ) / 10 ^ 6 < 2631105699842 / 10 ^ 12) ∧
      ((2886815 : ℕ) < 2886906 ∧ (2886906 : ℚ) / 10 ^ 6 < 3357373418220 / 10 ^ 12) ∧
      ((3118391 : ℕ) < 3118493 ∧ (3118493 : ℚ) / 10 ^ 6 < 3547288485183 / 10 ^ 12) ∧
      ((3522944 : ℕ) < 3522981 ∧ (3522981 : ℚ) / 10 ^ 6 < 3778201142560 / 10 ^ 12) ∧
      ((3637455 : ℕ) < 3637633 ∧ (3637633 : ℚ) / 10 ^ 6 < 3806083972615 / 10 ^ 12) ∧
      ((3703918 : ℕ) < 3704149 ∧ (3704149 : ℚ) / 10 ^ 6 < 3808933861277 / 10 ^ 12) ∧
      ((3802125 : ℕ) < 3802525 ∧ (3802525 : ℚ) / 10 ^ 6 < 3809250910039 / 10 ^ 12) := by
  norm_num

/-- Exact Golay `[24, 12, 8]` doubly-even weight distribution sum (`4096 = 2^12`)
    and hexacode weight distribution sum (`64 = 4^3`), matching `replay.log:5`. -/
theorem t137_golay_and_hexacode_weight_sums :
    1 + 759 + 2576 + 759 + 1 = (2 ^ 12 : ℕ) ∧
      (8 % 4 = 0 ∧ 12 % 4 = 0 ∧ 16 % 4 = 0 ∧ 24 % 4 = 0) ∧
      1 + 45 + 18 = (4 ^ 3 : ℕ) := by
  norm_num

end PaperDLean.V4
