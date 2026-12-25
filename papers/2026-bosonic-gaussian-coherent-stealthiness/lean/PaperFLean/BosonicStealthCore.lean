/-
Paper F (Finite Coherent Alphabets on the k-Mode Bosonic Gaussian Channel):
core algebraic, heterodyne-comparison, order-two Mehler, and scaling-ratio
identities formalized on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperFLean

/-- Thermal photon-number multiplier bound: `1 / (B + 1) <= log (1 + 1 / B)` for `B > 0`. -/
theorem thermal_multiplier_ge_het {B : ℝ} (hB : 0 < B) :
    1 / (B + 1) ≤ Real.log (1 + 1 / B) := by
  have hB1 : 0 < B + 1 := by linarith
  have hpos : 0 < B / (B + 1) := div_pos hB hB1
  have hlog := Real.log_le_sub_one_of_pos hpos
  have hinv : Real.log (B / (B + 1)) = -Real.log (1 + 1 / B) := by
    have heq : 1 + 1 / B = (B / (B + 1))⁻¹ := by
      field_simp [hB.ne', hB1.ne']
    rw [heq, Real.log_inv, neg_neg]
  have hsub : B / (B + 1) - 1 = -(1 / (B + 1)) := by
    field_simp [hB1.ne']
    ring
  linarith

/-- Heterodyne slack direction: nonnegative power slack gives `het <= q` penalty. -/
theorem heterodyne_slack_le_quantum {B slack : ℝ} (hB : 0 < B) (hslack : 0 ≤ slack) :
    slack / (B + 1) ≤ Real.log (1 + 1 / B) * slack := by
  have hmul := mul_le_mul_of_nonneg_right (thermal_multiplier_ge_het hB) hslack
  calc slack / (B + 1)
      = 1 / (B + 1) * slack := by ring
    _ ≤ Real.log (1 + 1 / B) * slack := hmul

/-- Effective noise variance `v = sqrt(B*(B+1)) - S` with `B = S + b`. -/
noncomputable def effNoise (S b : ℝ) : ℝ :=
  Real.sqrt ((S + b) * (S + b + 1)) - S

/-- Alternative form `v = b + 1 / (1 + sqrt(1 + 1/B))`. -/
theorem effNoise_eq_alt {S b : ℝ} (hS : 0 < S) (hb : 0 ≤ b) :
    effNoise S b = b + 1 / (1 + Real.sqrt (1 + 1 / (S + b))) := by
  unfold effNoise
  set B : ℝ := S + b
  have hB : 0 < B := by linarith
  have hrad1 : 0 < Real.sqrt (1 + 1 / B) := Real.sqrt_pos.mpr (by positivity)
  have hden : 0 < 1 + Real.sqrt (1 + 1 / B) := by linarith
  have hscale : Real.sqrt (B * (B + 1)) = B * Real.sqrt (1 + 1 / B) := by
    have hmul : B * (B + 1) = B ^ 2 * (1 + 1 / B) := by
      field_simp [hB.ne']
    rw [hmul, Real.sqrt_mul (sq_nonneg B), Real.sqrt_sq hB.le]
  have hsq : Real.sqrt (1 + 1 / B) ^ 2 = 1 + 1 / B := Real.sq_sqrt (by positivity)
  have hsub : B * (Real.sqrt (1 + 1 / B) - 1) = 1 / (1 + Real.sqrt (1 + 1 / B)) := by
    rw [eq_div_iff hden.ne']
    have hdiff : (Real.sqrt (1 + 1 / B) - 1) * (1 + Real.sqrt (1 + 1 / B)) = 1 / B := by
      nlinarith [hsq]
    calc B * (Real.sqrt (1 + 1 / B) - 1) * (1 + Real.sqrt (1 + 1 / B))
        = B * ((Real.sqrt (1 + 1 / B) - 1) * (1 + Real.sqrt (1 + 1 / B))) := by ring
      _ = B * (1 / B) := by rw [hdiff]
      _ = 1 := by field_simp [hB.ne']
  have : B - S = b := by ring
  linarith [hscale, hsub]

/-- Strict positivity of effective noise `v > 0` for `S > 0, b >= 0`. -/
theorem effNoise_pos {S b : ℝ} (hS : 0 < S) (hb : 0 ≤ b) : 0 < effNoise S b := by
  rw [effNoise_eq_alt hS hb]
  have hB : 0 < S + b := by linarith
  have : 0 < 1 / (1 + Real.sqrt (1 + 1 / (S + b))) := by positivity
  linarith

/-- Strict upper bound `v < b + 1` (yielding `L < L_h`). -/
theorem effNoise_lt_het {S b : ℝ} (hS : 0 < S) (hb : 0 ≤ b) : effNoise S b < b + 1 := by
  rw [effNoise_eq_alt hS hb]
  have hB : 0 < S + b := by linarith
  have hgt : (1 : ℝ) < 1 + 1 / (S + b) := by
    have : 0 < 1 / (S + b) := by positivity
    linarith
  have hsgt : (1 : ℝ) < Real.sqrt (1 + 1 / (S + b)) :=
    lt_of_eq_of_lt Real.sqrt_one.symm (Real.sqrt_lt_sqrt (by norm_num) hgt)
  have hfrac : 1 / (1 + Real.sqrt (1 + 1 / (S + b))) < 1 := by
    rw [div_lt_one (by linarith)]
    linarith
  linarith

/-- Order-two variance identity: `v * (2 * S + v) = B * (1 + 2 * b - b^2 / B)`. -/
theorem effNoise_h_identity {S b : ℝ} (hS : 0 < S) (hb : 0 ≤ b) :
    effNoise S b * (2 * S + effNoise S b) =
      (S + b) * (1 + 2 * b - b ^ 2 / (S + b)) := by
  unfold effNoise
  set B : ℝ := S + b
  have hB : 0 < B := by linarith
  have hsq : Real.sqrt (B * (B + 1)) ^ 2 = B * (B + 1) :=
    Real.sq_sqrt (by positivity)
  have hLHS :
      (Real.sqrt (B * (B + 1)) - S) * (2 * S + (Real.sqrt (B * (B + 1)) - S)) =
        Real.sqrt (B * (B + 1)) ^ 2 - S ^ 2 := by ring
  rw [hLHS, hsq]
  have hS_eq : S = B - b := by ring
  rw [hS_eq]
  field_simp [hB.ne']
  ring

/-- Classical effective SNR `P = S / v` satisfies `1 + 1/P = sqrt(B*(B+1)) / S`. -/
theorem effSNR_cosh_eq {S b : ℝ} (hS : 0 < S) (hb : 0 ≤ b) :
    1 + 1 / (S / effNoise S b) = Real.sqrt ((S + b) * (S + b + 1)) / S := by
  have hv : 0 < effNoise S b := effNoise_pos hS hb
  unfold effNoise at *
  field_simp [hS.ne', hv.ne']
  ring

/-- Pure-loss specialization (`b = 0`): `1 + 1/P = sqrt(1 + 1/S)`. -/
theorem pure_loss_cosh_eq {S : ℝ} (hS : 0 < S) :
    1 + 1 / (S / effNoise S 0) = Real.sqrt (1 + 1 / S) := by
  rw [effSNR_cosh_eq hS le_rfl]
  simp only [add_zero]
  have hmul : S * (S + 1) = S ^ 2 * (1 + 1 / S) := by field_simp [hS.ne']
  rw [hmul, Real.sqrt_mul (sq_nonneg S), Real.sqrt_sq hS.le]
  field_simp [hS.ne']

/-- Pure-loss `L = arsinh(1 / sqrt S)`: `cosh L = sqrt(1 + 1/S)` gives `sinh L ^ 2 = 1 / S`. -/
theorem pure_loss_sinh_sq {S L : ℝ} (hS : 0 < S)
    (hcosh : Real.cosh L = Real.sqrt (1 + 1 / S)) :
    Real.sinh L ^ 2 = 1 / S := by
  have hpyth := Real.cosh_sq_sub_sinh_sq L
  have hsq : Real.sqrt (1 + 1 / S) ^ 2 = 1 + 1 / S := Real.sq_sqrt (by positivity)
  rw [hcosh, hsq] at hpyth
  linarith

/-- Mehler parameter relation: with `l = sqrt(1 + 2P)` and `z0 = (l-1)/(l+1)`, `2*z0/(1-z0)^2 = P`. -/
theorem mehler_z0_relation {P : ℝ} (hP : 0 < P) :
    let l := Real.sqrt (1 + 2 * P)
    let z0 := (l - 1) / (l + 1)
    2 * z0 / (1 - z0) ^ 2 = P := by
  dsimp only
  set l := Real.sqrt (1 + 2 * P)
  have hl_pos : 0 < l := Real.sqrt_pos.mpr (by positivity)
  have hl_sq : l ^ 2 = 1 + 2 * P := Real.sq_sqrt (by positivity)
  have hden1 : l + 1 ≠ 0 := by linarith
  have hden2 : 1 - (l - 1) / (l + 1) = 2 / (l + 1) := by
    field_simp [hden1]; ring
  rw [hden2]
  field_simp [hden1]
  nlinarith [hl_sq]

/-- Quantum-to-heterodyne exponent ratio `sqrt((b + 1/2)/(b + 1))` is strictly `< 1` for all `b >= 0`. -/
theorem quantum_het_ratio_lt_one {b : ℝ} (hb : 0 ≤ b) :
    Real.sqrt ((b + 1 / 2) / (b + 1)) < 1 := by
  have h1 : (1 : ℝ) = Real.sqrt 1 := Real.sqrt_one.symm
  rw [h1]
  apply Real.sqrt_lt_sqrt (by positivity)
  rw [div_lt_one (by linarith)]
  linarith

/-- Pure-loss ratio specialization (`b = 0`): `sqrt((0 + 1/2)/(0 + 1)) = 1 / sqrt 2`. -/
theorem pure_loss_ratio_eq :
    Real.sqrt (((0 : ℝ) + 1 / 2) / (0 + 1)) = 1 / Real.sqrt 2 := by
  have hLHS : 0 ≤ Real.sqrt (((0 : ℝ) + 1 / 2) / (0 + 1)) := by positivity
  have hRHS : 0 ≤ 1 / Real.sqrt 2 := by positivity
  rw [← Real.sqrt_sq hLHS, ← Real.sqrt_sq hRHS]
  congr 1
  rw [Real.sq_sqrt (by norm_num), div_pow, one_pow, Real.sq_sqrt (by norm_num)]
  norm_num

/-- Ordering of `cosh` values implying `L < L_h`: `1 + 1/P < 1 + (b+1)/S`. -/
theorem fixed_power_L_lt_Lh {S b : ℝ} (hS : 0 < S) (hb : 0 ≤ b) :
    1 + 1 / (S / effNoise S b) < 1 + (b + 1) / S := by
  have hv_lt : effNoise S b < b + 1 := effNoise_lt_het hS hb
  have hv_pos : 0 < effNoise S b := effNoise_pos hS hb
  have hrew : 1 / (S / effNoise S b) = effNoise S b / S := by field_simp [hS.ne', hv_pos.ne']
  rw [hrew]
  linarith [div_lt_div_of_pos_right hv_lt hS]

end PaperFLean
