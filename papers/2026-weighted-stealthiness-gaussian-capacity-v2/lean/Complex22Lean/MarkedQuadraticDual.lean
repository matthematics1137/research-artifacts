import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Exact algebraic core of the diagonal-canceling quadratic-mark-cost three-point dual
and the verified rational bounds for dimensions 3 through 7.
-/

namespace Complex22MarkedQuadraticDual

/-- Decomposition of the mass-Palm quadratic cost Q_u = a - 2u + u^2 / W. -/
theorem Q_u_expand {a u W : ℝ} (hW : W ≠ 0) :
    a - 2 * u + u ^ 2 / W = (a - W) + (W - u) ^ 2 / W := by
  field_simp [hW]
  ring

/-- Nonnegativity of Q_u whenever a >= W > 0 (Cauchy-Schwarz on site-Palm marks). -/
theorem Q_u_nonneg {a u W : ℝ} (hW : 0 < W) (haW : W ≤ a) :
    0 ≤ a - 2 * u + u ^ 2 / W := by
  rw [Q_u_expand hW.ne']
  exact add_nonneg (by linarith) (div_nonneg (sq_nonneg _) hW.le)

/-- Exact cancellation of the unknown diagonal second moment a = E^* w_0. -/
theorem a_cancellation_identity (a u W H0 C p0 V F0 : ℝ) :
    (V * F0 - a * H0) + (u * C ^ 2 * p0 + H0 * (a - 2 * u + u ^ 2 / W)) =
    V * F0 + u * C ^ 2 * p0 - H0 * (2 * u - u ^ 2 / W) := by
  ring

/-- Uniform upper bound on W for every positive score W > 0, with no W >= u assumption
    and no exceptional-atom deletion. -/
theorem marked_dual_bound {a u W H0 C p0 V F0 DH : ℝ}
    (hu : 0 < u) (hW : 0 < W)
    (hspec : a * H0 + DH ≤ V * F0)
    (hdual : -u * C ^ 2 * p0 - H0 * (a - 2 * u + u ^ 2 / W) ≤ DH)
    (hden : 0 < u * H0 + (u * (H0 - C ^ 2 * p0) - V * F0)) :
    W ≤ u ^ 2 * H0 / (u * H0 + (u * (H0 - C ^ 2 * p0) - V * F0)) := by
  set s0 := u * (H0 - C ^ 2 * p0) - V * F0 with hs0_def
  have hcancel : H0 * (2 * u - u ^ 2 / W) - u * C ^ 2 * p0 ≤ V * F0 := by
    have h1 : a * H0 - u * C ^ 2 * p0 - H0 * (a - 2 * u + u ^ 2 / W) ≤ V * F0 := by linarith
    linarith
  have hkey : u * H0 + s0 ≤ u ^ 2 * H0 / W := by
    rw [hs0_def]
    linarith [show H0 * (u ^ 2 / W) = u ^ 2 * H0 / W by ring]
  have hmul : W * (u * H0 + s0) ≤ u ^ 2 * H0 := by
    have h := mul_le_mul_of_nonneg_left hkey hW.le
    have hW_cancel : W * (u ^ 2 * H0 / W) = u ^ 2 * H0 := by field_simp [hW.ne']
    linarith
  rw [le_div_iff₀ hden]
  exact hmul

/-- Positive slack s0 > 0 forces the uniform upper bound strictly below u. -/
theorem marked_dual_beats_u {u H0 s0 : ℝ}
    (hu : 0 < u) (hH0 : 0 < H0) (hs0 : 0 < s0) :
    u ^ 2 * H0 / (u * H0 + s0) < u := by
  have hden : 0 < u * H0 + s0 := by positivity
  rw [div_lt_iff₀ hden]
  nlinarith

/-- Exact rational arithmetic for the five certified gaps (D = 3..7), the 3D gap ratio
    against 2.4e-8, and the margin below the two-point obstruction 0.779510069. -/
theorem t90_exact_gaps_and_ratios :
    (779746500 : ℚ) / 10 ^ 9 - 779294788 / 10 ^ 9 = 451712 / 10 ^ 9 ∧
    (779510069 : ℚ) / 10 ^ 9 - 779294788 / 10 ^ 9 = 215281 / 10 ^ 9 ∧
    (451712 : ℚ) / 24 > 18800 ∧
    (647700000 : ℚ) / 10 ^ 9 - 647260186 / 10 ^ 9 = 439814 / 10 ^ 9 ∧
    (524979000 : ℚ) / 10 ^ 9 - 524297909 / 10 ^ 9 = 681091 / 10 ^ 9 ∧
    (417673000 : ℚ) / 10 ^ 9 - 417506518 / 10 ^ 9 = 166482 / 10 ^ 9 ∧
    (327455000 : ℚ) / 10 ^ 9 - 327378418 / 10 ^ 9 = 76582 / 10 ^ 9 := by
  norm_num

end Complex22MarkedQuadraticDual
