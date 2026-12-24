import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Pure Paper A rational/algebraic checks for the retained Laurent diagonal constant,
raised exponent parameter j = 0.99945, and refined eventual rate 8.85242e-12.
-/

namespace PaperAContourRefinement

/-- Exact constant-term extraction from the symmetric Laurent expansion
    (F2 - 4 F4) (z + z^{-1})^2 + F4 (z + z^{-1})^4. -/
theorem laurent_diagonal_coeff {z F2 F4 : ℝ} (hz : z ≠ 0) :
    (F2 - 4 * F4) * (z + z⁻¹) ^ 2 + F4 * (z + z⁻¹) ^ 4 =
    (2 * F2 - 2 * F4) + F2 * (z ^ 2 + z⁻¹ ^ 2) + F4 * (z ^ 4 + z⁻¹ ^ 4) := by
  field_simp [hz]
  ring

/-- Exact squared rational enclosure placing (1.46839 / 2) * (5.25816e-8)^(3/2)
    strictly inside (8.85242e-12, 8.8524222e-12). -/
theorem eventual_exponent_sq_enclosure :
    ((885242 : ℚ) / 10 ^ 17) ^ 2 <
      ((146839 : ℚ) / 200000) ^ 2 * ((525816 : ℚ) / 10 ^ 13) ^ 3 ∧
    ((146839 : ℚ) / 200000) ^ 2 * ((525816 : ℚ) / 10 ^ 13) ^ 3 <
      ((88524222 : ℚ) / 10 ^ 19) ^ 2 := by
  norm_num

/-- Real square-root consequence of the exact rational enclosure. -/
theorem eventual_exponent_real_lower :
    (885242 : ℝ) / 10 ^ 17 <
      ((146839 : ℝ) / 200000) * Real.sqrt (((525816 : ℝ) / 10 ^ 13) ^ 3) := by
  have hsq : ((885242 : ℝ) / 10 ^ 17) ^ 2 <
      (((146839 : ℝ) / 200000) * Real.sqrt (((525816 : ℝ) / 10 ^ 13) ^ 3)) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (by norm_num)]
    norm_num
  nlinarith [show (0 : ℝ) < (885242 : ℝ) / 10 ^ 17 by norm_num,
             show (0 : ℝ) ≤ ((146839 : ℝ) / 200000) * Real.sqrt (((525816 : ℝ) / 10 ^ 13) ^ 3) by
               positivity]

/-- Improvement over the locked 8.84655e-12 rate, original-disk preference over +-1.005,
    and noncommuting 0.56 block-floor scalar inequality. -/
theorem contour_and_block_comparisons :
    (885242 : ℚ) / 10 ^ 17 > 884655 / 10 ^ 17 ∧
    (146840693468 : ℚ) / 10 ^ 11 > 146840678417 / 10 ^ 11 ∧
    (146840693468 : ℚ) / 10 ^ 11 > 146839 / 10 ^ 5 ∧
    (353684 : ℚ) / 10 ^ 5 * (49 / 100) * (56 / 100) < 1 := by
  norm_num

end PaperAContourRefinement
