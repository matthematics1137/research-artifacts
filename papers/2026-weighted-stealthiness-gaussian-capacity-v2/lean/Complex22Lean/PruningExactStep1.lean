import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section

namespace Complex22Step1

def spikeConstant : ℝ :=
  Real.log 2 - 1 / 2

theorem log_two_minus_half_pos :
    0 < Real.log 2 - 1 / 2 := by
  linarith only [Real.log_two_gt_d9]

theorem spike_constant_positive :
    0 < spikeConstant :=
  log_two_minus_half_pos

theorem spike_kl_exact {t : ℝ} (ht : 2 ≤ t) :
    (Real.log 2 - 1 / 2) * t ≤ t * Real.log t - t + 1 := by
  have ht0 : 0 < t := by linarith
  have h2 : (0 : ℝ) < 2 := by norm_num
  have h := Real.log_le_sub_one_of_pos (div_pos h2 ht0)
  rw [Real.log_div h2.ne' ht0.ne'] at h
  have hm := mul_le_mul_of_nonneg_right h ht0.le
  rw [sub_mul, sub_mul, div_mul_cancel₀ _ ht0.ne'] at hm
  linarith only [hm, ht]

theorem tail_exponent_exact {P : ℝ} (hP : 1 ≤ P) :
    P / 8 ≤ P ^ 2 / (4 * (1 + P)) := by
  have hP0 : 0 < P := by linarith
  have hd : 0 < 4 * (1 + P) := by positivity
  apply (le_div_iff₀ hd).mpr
  nlinarith only [mul_nonneg hP0.le (sub_nonneg.mpr hP)]

theorem gaussian_mgf_exact (D : ℕ) {P : ℝ} (hP : 0 < P) :
    (1 - 2 * (1 / (4 * (1 + P))) * (1 + P)) ^
      (-(D : ℝ) / 2) =
        (2 : ℝ) ^ ((D : ℝ) / 2) := by
  have hd : 0 < 4 * (1 + P) := by positivity
  have hc :
      1 / (4 * (1 + P)) * (4 * (1 + P)) = 1 :=
    div_mul_cancel₀ 1 hd.ne'
  have hb :
      1 - 2 * (1 / (4 * (1 + P))) * (1 + P) = (2 : ℝ)⁻¹ := by
    rw [← one_div]
    linarith only [hc]
  rw [hb, neg_div, ← Real.rpow_neg_eq_inv_rpow, neg_neg]

theorem rpow_shift_two (D : ℕ) :
    (2 : ℝ) ^ ((D : ℝ) / 2 + 2) =
      4 * (2 : ℝ) ^ ((D : ℝ) / 2) := by
  rw [Real.rpow_add (by norm_num : (0 : ℝ) < 2), Real.rpow_two]
  ring

def discardK (D : ℕ) (c bD : ℝ) : ℝ :=
  max ((2 + 1 / bD) / c) ((2 : ℝ) ^ ((D : ℝ) / 2 + 2))

theorem discardK_positive
    (D : ℕ) {c bD : ℝ} (hc : 0 < c) (hb : 0 < bD) :
    0 < discardK D c bD := by
  unfold discardK
  exact lt_of_lt_of_le
    (show 0 < (2 + 1 / bD) / c by positivity)
    (le_max_left _ _)

theorem discarded_mass_exact
    (D : ℕ) {P d c bD pS a : ℝ}
    (hb : 0 < bD)
    (hp : pS ≤ d / c)
    (ha : a ≤ 2 * pS +
      4 * (2 : ℝ) ^ ((D : ℝ) / 2) * Real.exp (-P / 8) +
      pS / bD) :
    a ≤ ((2 + 1 / bD) / c) * d +
      (2 : ℝ) ^ ((D : ℝ) / 2 + 2) * Real.exp (-P / 8) := by
  have hf : 0 ≤ 2 + 1 / bD := by positivity
  calc
    a ≤ 2 * pS +
        4 * (2 : ℝ) ^ ((D : ℝ) / 2) * Real.exp (-P / 8) +
        pS / bD := ha
    _ = (2 + 1 / bD) * pS +
        (2 : ℝ) ^ ((D : ℝ) / 2 + 2) * Real.exp (-P / 8) := by
      rw [rpow_shift_two]
      ring
    _ ≤ (2 + 1 / bD) * (d / c) +
        (2 : ℝ) ^ ((D : ℝ) / 2 + 2) * Real.exp (-P / 8) := by
      exact add_le_add (mul_le_mul_of_nonneg_left hp hf) le_rfl
    _ = _ := by ring

theorem discarded_mass_control
    (D : ℕ) {P d c bD pS a : ℝ}
    (hd : 0 ≤ d) (hb : 0 < bD)
    (hp : pS ≤ d / c)
    (ha : a ≤ 2 * pS +
      4 * (2 : ℝ) ^ ((D : ℝ) / 2) * Real.exp (-P / 8) +
      pS / bD) :
    a ≤ discardK D c bD * (d + Real.exp (-P / 8)) := by
  have hmain := discarded_mass_exact D hb hp ha
  have hleft : (2 + 1 / bD) / c ≤ discardK D c bD :=
    le_max_left _ _
  have hright :
      (2 : ℝ) ^ ((D : ℝ) / 2 + 2) ≤ discardK D c bD :=
    le_max_right _ _
  have he : 0 ≤ Real.exp (-P / 8) := (Real.exp_pos _).le
  calc
    a ≤ ((2 + 1 / bD) / c) * d +
        (2 : ℝ) ^ ((D : ℝ) / 2 + 2) * Real.exp (-P / 8) :=
      hmain
    _ ≤ discardK D c bD * d +
        discardK D c bD * Real.exp (-P / 8) :=
      add_le_add (mul_le_mul_of_nonneg_right hleft hd)
        (mul_le_mul_of_nonneg_right hright he)
    _ = _ := by ring

theorem discarded_mass_half
    (D : ℕ) {P d c bD pS a : ℝ}
    (hd : 0 ≤ d) (hc : 0 < c) (hb : 0 < bD)
    (hp : pS ≤ d / c)
    (ha : a ≤ 2 * pS +
      4 * (2 : ℝ) ^ ((D : ℝ) / 2) * Real.exp (-P / 8) +
      pS / bD)
    (hsmall : d + Real.exp (-P / 8) ≤
      1 / (2 * discardK D c bD)) :
    a ≤ 1 / 2 := by
  have hk := discardK_positive D hc hb
  have hden : 0 < 2 * discardK D c bD := by positivity
  have hs := (le_div_iff₀ hden).mp hsmall
  have hm := discarded_mass_control D hd hb hp ha
  linarith only [hs, hm]

theorem discarded_mass_half_log_two
    (D : ℕ) {P d bD pS a : ℝ}
    (hd : 0 ≤ d) (hb : 0 < bD)
    (hp : pS ≤ d / (Real.log 2 - 1 / 2))
    (ha : a ≤ 2 * pS +
      4 * (2 : ℝ) ^ ((D : ℝ) / 2) * Real.exp (-P / 8) +
      pS / bD)
    (hsmall : d + Real.exp (-P / 8) ≤
      1 / (2 * discardK D spikeConstant bD)) :
    a ≤ 1 / 2 :=
  discarded_mass_half D hd spike_constant_positive hb hp ha hsmall

end Complex22Step1
