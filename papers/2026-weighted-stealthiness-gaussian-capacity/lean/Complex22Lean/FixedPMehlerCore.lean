import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Exact algebraic and hyperbolic parameter identities for the fixed-P Mehler kernel. -/

namespace Complex22FixedPMehler

/-- For P > 0 and t = sqrt(1 + 2P), r = (t - 1) / (t + 1) lies strictly in (0, 1). -/
theorem mehler_r_bounds {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    0 < r ∧ r < 1 := by
  intro t r
  have ht_sq : t ^ 2 = 1 + 2 * P := Real.sq_sqrt (by linarith)
  have ht_gt : 1 < t := by
    have ht_nn : 0 ≤ t := Real.sqrt_nonneg _
    nlinarith
  constructor
  · exact div_pos (by linarith) (by linarith)
  · rw [div_lt_one (by linarith)]
    linarith

/-- (1 + r^2) / (2r) = 1 + 1 / P. -/
theorem mehler_cosh_identity {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    (1 + r ^ 2) / (2 * r) = 1 + 1 / P := by
  intro t r
  have ht_sq : t ^ 2 = 1 + 2 * P := Real.sq_sqrt (by linarith)
  have ht_gt : 1 < t := by
    have ht_nn : 0 ≤ t := Real.sqrt_nonneg _
    nlinarith
  have ht1 : t + 1 ≠ 0 := by linarith
  have htm1 : t - 1 ≠ 0 := by linarith
  dsimp only [r]
  field_simp [hP.ne', ht1, htm1]
  nlinarith [ht_sq]

/-- (1 - r)^2 / (4r) = 1 / (2P), yielding L = 2 arsinh(1 / sqrt(2P)). -/
theorem mehler_half_sinh_sq {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    (1 - r) ^ 2 / (4 * r) = 1 / (2 * P) := by
  intro t r
  have ht_sq : t ^ 2 = 1 + 2 * P := Real.sq_sqrt (by linarith)
  have ht_gt : 1 < t := by
    have ht_nn : 0 ≤ t := Real.sqrt_nonneg _
    nlinarith
  have ht1 : t + 1 ≠ 0 := by linarith
  have htm1 : t - 1 ≠ 0 := by linarith
  dsimp only [r]
  field_simp [hP.ne', ht1, htm1]
  nlinarith [ht_sq]

/-- beta = 2r / (1 + r^2) = P / (P + 1). -/
theorem mehler_beta_eq {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    (2 * r) / (1 + r ^ 2) = P / (P + 1) := by
  intro t r
  have ht_sq : t ^ 2 = 1 + 2 * P := Real.sq_sqrt (by linarith)
  have ht_gt : 1 < t := by
    have ht_nn : 0 ≤ t := Real.sqrt_nonneg _
    nlinarith
  have ht1 : t + 1 ≠ 0 := by linarith
  have hP1 : P + 1 ≠ 0 := by linarith
  dsimp only [r]
  field_simp [ht1, hP1]
  nlinarith [ht_sq]

/-- d = (1 - r^2) / (1 + r^2) = sqrt(1 + 2P) / (P + 1). -/
theorem mehler_d_eq {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    (1 - r ^ 2) / (1 + r ^ 2) = t / (P + 1) := by
  intro t r
  have ht_sq : t ^ 2 = 1 + 2 * P := Real.sq_sqrt (by linarith)
  have ht_gt : 1 < t := by
    have ht_nn : 0 ≤ t := Real.sqrt_nonneg _
    nlinarith
  have ht1 : t + 1 ≠ 0 := by linarith
  have hP1 : P + 1 ≠ 0 := by linarith
  dsimp only [r]
  field_simp [ht1, hP1]
  nlinarith [ht_sq]

/-- Pythagorean identity beta^2 + d^2 = 1 for the Mehler parameters. -/
theorem mehler_beta_d_pythag {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    ((2 * r) / (1 + r ^ 2)) ^ 2 + ((1 - r ^ 2) / (1 + r ^ 2)) ^ 2 = 1 := by
  intro t r
  rw [mehler_beta_eq hP, mehler_d_eq hP]
  have ht_sq : t ^ 2 = 1 + 2 * P := Real.sq_sqrt (by linarith)
  have hP1 : P + 1 ≠ 0 := by linarith
  field_simp [hP1]
  rw [Real.sq_sqrt (by linarith)]
  ring

/-- With L = log(1 / r), cosh(L) = 1 + 1 / P. -/
theorem mehler_cosh_log_inv {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    Real.cosh (Real.log (1 / r)) = 1 + 1 / P := by
  intro t r
  have hr : 0 < r := (mehler_r_bounds hP).1
  rw [Real.cosh_eq, Real.exp_log (div_pos one_pos hr),
      Real.exp_neg, Real.exp_log (div_pos one_pos hr)]
  have hinv : (1 / r)⁻¹ = r := by field_simp [hr.ne']
  rw [hinv]
  have heq : (1 / r + r) / 2 = (1 + r ^ 2) / (2 * r) := by
    field_simp [hr.ne']
  rw [heq]
  exact mehler_cosh_identity hP

/-- With L = log(1 / r), (sinh(L / 2))^2 = 1 / (2P). -/
theorem mehler_sinh_half_log_inv_sq {P : ℝ} (hP : 0 < P) :
    let t := Real.sqrt (1 + 2 * P)
    let r := (t - 1) / (t + 1)
    (Real.sinh (Real.log (1 / r) / 2)) ^ 2 = 1 / (2 * P) := by
  intro t r
  have hcosh := mehler_cosh_log_inv hP
  have hdouble : (Real.sinh (Real.log (1 / r) / 2)) ^ 2 =
      (Real.cosh (Real.log (1 / r)) - 1) / 2 := by
    have h2 := Real.cosh_two_mul (Real.log (1 / r) / 2)
    have hmul : 2 * (Real.log (1 / r) / 2) = Real.log (1 / r) := by ring
    rw [hmul] at h2
    have hpyth := Real.cosh_sq_sub_sinh_sq (Real.log (1 / r) / 2)
    linarith
  rw [hdouble, hcosh]
  field_simp [hP.ne']
  ring

end Complex22FixedPMehler
