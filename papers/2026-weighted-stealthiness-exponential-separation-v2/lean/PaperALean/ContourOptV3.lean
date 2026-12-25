import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Pure Paper A rational/real verification for the T95 upgraded eventual exponent
8.8560847e-12 and entropic-transport base 5.21809.
-/

namespace PaperAContourOptV3

/-- Exact squared rational enclosure placing (1.468801 / 2) * (5.258629e-8)^(3/2)
    strictly inside (8.856084710940e-12, 8.856084710941e-12). -/
theorem t95_exponent_sq_enclosure :
    ((8856084710940 : ℚ) / 10 ^ 24) ^ 2 <
      ((1468801 : ℚ) / 2000000) ^ 2 * ((5258629 : ℚ) / 10 ^ 14) ^ 3 ∧
    ((1468801 : ℚ) / 2000000) ^ 2 * ((5258629 : ℚ) / 10 ^ 14) ^ 3 <
      ((8856084710941 : ℚ) / 10 ^ 24) ^ 2 := by
  norm_num

/-- Real square-root consequence establishing the strict downward rounded rate 8.8560847e-12. -/
theorem t95_exponent_real_lower :
    (88560847 : ℝ) / 10 ^ 19 <
      ((1468801 : ℝ) / 2000000) * Real.sqrt (((5258629 : ℝ) / 10 ^ 14) ^ 3) := by
  have hsq : ((88560847 : ℝ) / 10 ^ 19) ^ 2 <
      (((1468801 : ℝ) / 2000000) * Real.sqrt (((5258629 : ℝ) / 10 ^ 14) ^ 3)) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (by norm_num)]
    norm_num
  nlinarith [show (0 : ℝ) < (88560847 : ℝ) / 10 ^ 19 by norm_num,
             show (0 : ℝ) ≤ ((1468801 : ℝ) / 2000000) *
               Real.sqrt (((5258629 : ℝ) / 10 ^ 14) ^ 3) by positivity]

/-- Strict improvements over locked v2 (8.84655e-12), T88 (8.85242e-12), and the
    previous all-dimension entropic-transport base (3.75 -> 5.21809). -/
theorem t95_beats_prior_and_transport_base :
    (88560847 : ℚ) / 10 ^ 19 > 885242 / 10 ^ 17 ∧
    (88560847 : ℚ) / 10 ^ 19 > 884655 / 10 ^ 17 ∧
    (521809 : ℚ) / 10 ^ 5 > 375 / 10 ^ 2 ∧
    ((521809 : ℚ) / 10 ^ 5) ^ 5 > 3868 := by
  norm_num

end PaperAContourOptV3
