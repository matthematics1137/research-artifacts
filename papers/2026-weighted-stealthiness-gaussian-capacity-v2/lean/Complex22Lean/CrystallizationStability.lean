import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
Exact algebraic core and scalar constant bounds for quantitative crystallization
stability in dimensions 2, 8, and 24.
-/

namespace Complex22CrystStability

/-- Exact deficit allocation identity for W = (1 - eps) * Delta. -/
theorem deficit_allocation_identity {Delta eps W a Bint nuF : ℝ}
    (hD : Delta ≠ 0) (he1 : 1 - eps ≠ 0) (hW : W = (1 - eps) * Delta)
    (hspec : a / Delta + Bint / Delta + nuF = 1) :
    (1 - eps) * (a / W - 1) + Bint / Delta + nuF = eps := by
  rw [hW]
  have h1 : (1 - eps) * (a / ((1 - eps) * Delta) - 1) = a / Delta - (1 - eps) := by
    field_simp [hD, he1]
  linarith

/-- Sharp normalized site-Palm variance bound from nonnegative deficit terms. -/
theorem variance_ratio_sharp_bound {eps v b s : ℝ}
    (he1 : 0 < 1 - eps) (hb : 0 ≤ b) (hs : 0 ≤ s)
    (hid : (1 - eps) * v + b + s = eps) :
    v ≤ eps / (1 - eps) := by
  rw [le_div_iff₀ he1]
  linarith

/-- Uniform factor-2 bound eps / (1 - eps) <= 2 * eps for 0 <= eps <= 1/2. -/
theorem variance_ratio_le_two_eps {eps : ℝ}
    (he0 : 0 ≤ eps) (he_half : eps ≤ 1 / 2) :
    eps / (1 - eps) ≤ 2 * eps := by
  have he1 : 0 < 1 - eps := by linarith
  rw [div_le_iff₀ he1]
  nlinarith

/-- Close-pair mass bound from B(x) >= 1/2 on 0 < |x| <= r_d and Bint / Delta <= eps. -/
theorem close_pair_mass_bound {Delta eps Bint Dclose : ℝ}
    (hD : 0 < Delta) (hB : (1 / 2 : ℝ) * Dclose ≤ Bint)
    (halloc : Bint / Delta ≤ eps) :
    Dclose ≤ 2 * Delta * eps := by
  have hBint : Bint ≤ Delta * eps := by
    rwa [div_le_iff₀ hD, mul_comm] at halloc
  linarith

/-- At r_d = sqrt(H(0)) / 8, the quadratic Fourier loss 2 pi^2 v_d / (64 (d + 2))
    is strictly below 1/2 in dimensions 2, 8, and 24. -/
theorem close_pair_loss_lt_half_2_8_24 :
    2 * Real.pi ^ 2 * Real.pi / (64 * (2 + 2)) < (1 / 2 : ℝ) ∧
    2 * Real.pi ^ 2 * (Real.pi ^ 4 / 24) / (64 * (8 + 2)) < (1 / 2 : ℝ) ∧
    2 * Real.pi ^ 2 * (Real.pi ^ 12 / 479001600) / (64 * (24 + 2)) < (1 / 2 : ℝ) := by
  have hpi_pos : 0 ≤ Real.pi := Real.pi_pos.le
  have hpi_lt : Real.pi ≤ (315 : ℝ) / 100 := by linarith [Real.pi_lt_d2]
  refine ⟨?_, ?_, ?_⟩
  · have h3 : Real.pi ^ 3 ≤ ((315 : ℝ) / 100) ^ 3 := pow_le_pow_left₀ hpi_pos hpi_lt 3
    nlinarith [sq_nonneg Real.pi]
  · have h6 : Real.pi ^ 6 ≤ ((315 : ℝ) / 100) ^ 6 := pow_le_pow_left₀ hpi_pos hpi_lt 6
    have heq : 2 * Real.pi ^ 2 * (Real.pi ^ 4 / 24) / (64 * (8 + 2)) = Real.pi ^ 6 / 7680 := by ring
    rw [heq]
    linarith [show ((315 : ℝ) / 100) ^ 6 / 7680 < (1 / 2 : ℝ) by norm_num]
  · have h14 : Real.pi ^ 14 ≤ ((315 : ℝ) / 100) ^ 14 := pow_le_pow_left₀ hpi_pos hpi_lt 14
    have heq :
        2 * Real.pi ^ 2 * (Real.pi ^ 12 / 479001600) / (64 * (24 + 2)) =
        Real.pi ^ 14 / 398529331200 := by ring
    rw [heq]
    linarith [show ((315 : ℝ) / 100) ^ 14 / 398529331200 < (1 / 2 : ℝ) by norm_num]

/-- Exact algebra of the split-mark displaced lattice union sharpness construction. -/
theorem sharpness_split_mark {Delta p eta : ℝ}
    (hD : Delta ≠ 0) (_hp1 : 1 + p ≠ 0) :
    let W := Delta / (1 + p)
    let a := Delta * (1 - 2 * p * eta * (1 - eta))
    a / W - 1 = p - 2 * p * (1 + p) * eta * (1 - eta) := by
  intro W a
  dsimp only [W, a]
  field_simp [hD]
  ring

/-- Scalar constants used in the explicit diffraction-shell estimates for d = 2, 8, 24. -/
theorem stability_shell_scalar_checks :
    (448 : ℚ) / 100000 / 18 > 1 / 5000 ∧
    (4 : ℚ) * (22 / 7) ^ 2 / 15 < 3 ∧
    (4096 : ℝ) / (60 * Real.pi) > 1 ∧
    (2 : ℝ) ^ 29 / (65520 * Real.pi) > 1 := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_lt : Real.pi < (315 : ℝ) / 100 := by linarith [Real.pi_lt_d2]
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩
  · rw [gt_iff_lt, one_lt_div (by positivity)]
    linarith
  · rw [gt_iff_lt, one_lt_div (by positivity)]
    linarith

end Complex22CrystStability
