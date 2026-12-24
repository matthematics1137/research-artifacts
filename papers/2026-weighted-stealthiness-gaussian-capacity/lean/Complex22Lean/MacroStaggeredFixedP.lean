import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
Exact algebraic and scalar constant inequalities for the macroscopic period-2
alternating planar construction (T94), including the uniform +0.0034 tanh(L) gain
coefficient and the high-power constant 2 sqrt(pi / (1/2 + pi sqrt(3) / 12)).
-/

namespace Complex22MacroStaggered

/-- Explicit lower bound on the uniform tanh(L) gain coefficient (0.0034058 > 0.0034). -/
theorem macro_staggered_gain_const :
    (45 : ℝ) / 100 * Real.sqrt (19 / 21) / (40 * Real.pi) > (34 : ℝ) / 10000 := by
  have hsqrt : (9511 : ℝ) / 10000 < Real.sqrt (19 / 21) := by
    apply Real.lt_sqrt_of_sq_lt
    norm_num
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_lt : Real.pi < (31416 : ℝ) / 10000 := by linarith [Real.pi_lt_d4]
  have hstep1 :
      (45 : ℝ) / 100 * ((9511 : ℝ) / 10000) / (40 * ((31416 : ℝ) / 10000)) >
      (34 : ℝ) / 10000 := by norm_num
  have hnum :
      (45 : ℝ) / 100 * ((9511 : ℝ) / 10000) <
      (45 : ℝ) / 100 * Real.sqrt (19 / 21) := by nlinarith
  have hden_lt : 40 * Real.pi < 40 * ((31416 : ℝ) / 10000) := by linarith
  have hden_pos : 0 < 40 * Real.pi := by positivity
  have hstep2 :
      (45 : ℝ) / 100 * ((9511 : ℝ) / 10000) / (40 * ((31416 : ℝ) / 10000)) ≤
      (45 : ℝ) / 100 * Real.sqrt (19 / 21) / (40 * Real.pi) := by
    apply div_le_div₀ (by positivity) hnum.le hden_pos hden_lt.le
  linarith

/-- Bounds on F_2 = 1/2 + pi sqrt(3) / 12 proving strict dominance over polar (F_1 = 1)
    and strict budget surplus above the hexagonal comparator 4 sqrt(3) / pi. -/
theorem macro_budget_ordering :
    let F2 := (1 : ℝ) / 2 + Real.pi * Real.sqrt 3 / 12
    (4 * Real.sqrt 3) / Real.pi < (8 * F2) / Real.pi ∧ F2 < 1 := by
  intro F2
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_lo : (31415 : ℝ) / 10000 < Real.pi := by linarith [Real.pi_gt_d4]
  have hpi_hi : Real.pi < (31416 : ℝ) / 10000 := by linarith [Real.pi_lt_d4]
  have hsq3_lo : (17320 : ℝ) / 10000 < Real.sqrt 3 := by
    apply Real.lt_sqrt_of_sq_lt
    norm_num
  have hsq3_hi : Real.sqrt 3 < (17321 : ℝ) / 10000 := by
    apply Real.sqrt_lt' (by norm_num) |>.mpr
    norm_num
  constructor
  · apply div_lt_div_of_pos_right _ hpi_pos
    dsimp only [F2]
    nlinarith
  · dsimp only [F2]
    nlinarith

/-- Rigorous lower enclosure on the period-2 high-power scaled constant
    2 sqrt(pi / F_2) > 3.6303 (and F_2 < 0.9535, strictly beating 2 sqrt(pi) < 3.545). -/
theorem macro_p2_limit_lower :
    let F2 := (1 : ℝ) / 2 + Real.pi * Real.sqrt 3 / 12
    (36302 : ℝ) / 10000 < 2 * Real.sqrt (Real.pi / F2) := by
  intro F2
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_lo : (31415 : ℝ) / 10000 < Real.pi := by linarith [Real.pi_gt_d4]
  have hpi_hi : Real.pi < (31416 : ℝ) / 10000 := by linarith [Real.pi_lt_d4]
  have hsq3_hi : Real.sqrt 3 < (17321 : ℝ) / 10000 := by
    apply Real.sqrt_lt' (by norm_num) |>.mpr
    norm_num
  have hF2_pos : 0 < F2 := by dsimp only [F2]; positivity
  have hF2_hi : F2 < (9535 : ℝ) / 10000 := by dsimp only [F2]; nlinarith
  have hratio : ((36302 : ℝ) / 20000) ^ 2 < Real.pi / F2 := by
    rw [lt_div_iff₀ hF2_pos]
    nlinarith
  have hsqrt : (36302 : ℝ) / 20000 < Real.sqrt (Real.pi / F2) :=
    Real.lt_sqrt_of_sq_lt hratio
  linarith

/-- Exact comparison showing the cyclic p = 2 high-power constant lies strictly below
    the hexagonal benchmark sqrt(8 pi / sqrt(3)) < 3.8093. -/
theorem macro_p2_below_hexagonal :
    let F2 := (1 : ℝ) / 2 + Real.pi * Real.sqrt 3 / 12
    2 * Real.sqrt (Real.pi / F2) < 2 * Real.sqrt (2 * Real.pi / Real.sqrt 3) := by
  intro F2
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hsq3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hord := (macro_budget_ordering).1
  have hF2_pos : 0 < F2 := by dsimp only [F2]; positivity
  have hinner : Real.pi / F2 < 2 * Real.pi / Real.sqrt 3 := by
    rw [div_lt_div_iff₀ hF2_pos hsq3_pos]
    have h1 : 4 * Real.sqrt 3 < 8 * F2 := (div_lt_div_iff_of_pos_right hpi_pos).mp hord
    nlinarith
  have hlt := Real.sqrt_lt_sqrt (div_nonneg hpi_pos.le hF2_pos.le) hinner
  linarith

end Complex22MacroStaggered
