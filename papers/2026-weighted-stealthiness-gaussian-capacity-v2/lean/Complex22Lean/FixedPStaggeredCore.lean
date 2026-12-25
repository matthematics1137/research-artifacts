import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
Exact algebraic and scalar constant inequalities for the alternating fixed-P planar
construction and the refined 2D signed Gaussian bounds.
-/

namespace Complex22FixedPStaggered

/-- Budget saving ratio and endpoint margin from the alternating [1.9, 2.1] band. -/
theorem budget_saving_and_endpoint_margin :
    1 - (117 : ℚ) / 188 * (21 / 19) = 1115 / 3572 ∧
    (1115 : ℚ) / 3572 > 0 ∧
    (43 : ℚ) / 100 - 106 / 300 > 0 := by
  norm_num

/-- Mean-value lower bound on x |-> 4 L / sqrt(x) over 0 < C_alt < C <= 4. -/
theorem rate_gain_from_budget {L Calt C : ℝ}
    (hL : 0 < L) (hCalt : 0 < Calt) (hord : Calt < C) (hC4 : C ≤ 4) :
    (L / 4) * (C - Calt) ≤ 4 * L / Real.sqrt Calt - 4 * L / Real.sqrt C := by
  set a := Real.sqrt Calt with ha_def
  set b := Real.sqrt C with hb_def
  have ha_pos : 0 < a := Real.sqrt_pos.mpr hCalt
  have hb_pos : 0 < b := Real.sqrt_pos.mpr (lt_trans hCalt hord)
  have ha_sq : a ^ 2 = Calt := Real.sq_sqrt hCalt.le
  have hb_sq : b ^ 2 = C := Real.sq_sqrt (lt_trans hCalt hord).le
  have ha_lt_b : a < b := Real.sqrt_lt_sqrt hCalt.le hord
  have hb_le_2 : b ≤ 2 := by nlinarith
  have hdiff : C - Calt = (b - a) * (b + a) := by linarith [ha_sq, hb_sq]
  have hfactor : 4 * L / a - 4 * L / b = 4 * L * (b - a) / (a * b) := by
    field_simp [ha_pos.ne', hb_pos.ne']
  rw [hdiff, hfactor, le_div_iff₀ (mul_pos ha_pos hb_pos)]
  have hprod_pos : 0 ≤ L * (b - a) := mul_nonneg hL.le (by linarith)
  have hcore : (b + a) * (a * b) ≤ 16 := by nlinarith
  nlinarith

/-- Explicit lower bound on the tanh(L) coefficient of the alternating gain. -/
theorem staggered_gain_coeff :
    (1115 : ℝ) / 3572 * Real.sqrt (19 / 21) / (12000 * Real.pi) > (7875 : ℝ) / 10 ^ 9 := by
  have hsqrt : (9511 : ℝ) / 10000 < Real.sqrt (19 / 21) := by
    apply Real.lt_sqrt_of_sq_lt
    norm_num
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_lt : Real.pi < (31416 : ℝ) / 10000 := by linarith [Real.pi_lt_d4]
  have hstep1 :
      (1115 : ℝ) / 3572 * ((9511 : ℝ) / 10000) / (12000 * ((31416 : ℝ) / 10000)) >
      (7875 : ℝ) / 10 ^ 9 := by norm_num
  have hnum :
      (1115 : ℝ) / 3572 * ((9511 : ℝ) / 10000) <
      (1115 : ℝ) / 3572 * Real.sqrt (19 / 21) := by nlinarith
  have hden_lt : 12000 * Real.pi < 12000 * ((31416 : ℝ) / 10000) := by linarith
  have hden_pos : 0 < 12000 * Real.pi := by positivity
  have hstep2 :
      (1115 : ℝ) / 3572 * ((9511 : ℝ) / 10000) / (12000 * ((31416 : ℝ) / 10000)) ≤
      (1115 : ℝ) / 3572 * Real.sqrt (19 / 21) / (12000 * Real.pi) := by
    apply div_le_div₀ (by positivity) hnum.le hden_pos hden_lt.le
  linarith

/-- Exact rational comparison checks for the refined signed Gaussian and stationary bounds. -/
theorem signed_2d_rational_checks :
    (3978712491169972591 : ℚ) / 10 ^ 18 < 4 ∧
    (976627109438972 : ℚ) / 10 ^ 15 < 1 := by
  norm_num

end Complex22FixedPStaggered
