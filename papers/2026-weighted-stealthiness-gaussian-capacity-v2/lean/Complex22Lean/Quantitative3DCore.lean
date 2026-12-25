import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Exact exceptional-mark stability inequality for quantitative weighted 3D separation. -/

namespace Complex22Quant3D

/-- Pointwise quadratic mark-loss identity: (t - c)^2 / t = t - 2c + c^2 / t. -/
theorem mark_loss_expand {t c : ℝ} (ht : t ≠ 0) :
    (t - c) ^ 2 / t = t - 2 * c + c ^ 2 / t := by
  field_simp [ht]
  ring

/-- Nonnegativity of the pointwise quadratic mark loss for t > 0. -/
theorem mark_loss_nonneg {t c : ℝ} (ht : 0 < t) :
    0 ≤ (t - c) ^ 2 / t :=
  div_nonneg (sq_nonneg _) ht.le

/-- Key exceptional-mark ratio bound: for 0 < h < c and t >= 0 outside (c - h, c + h),
    t / (t - c)^2 <= (c + h) / h^2. -/
theorem exceptional_ratio_upper {t c h : ℝ} (hh : 0 < h) (hc : h < c)
    (_ht : 0 ≤ t) (hout : t ≤ c - h ∨ c + h ≤ t) :
    t / (t - c) ^ 2 ≤ (c + h) / h ^ 2 := by
  have hdiff_ne : t - c ≠ 0 := by
    rcases hout with hlo | hhi <;> linarith
  have hsq_pos : 0 < (t - c) ^ 2 := sq_pos_of_ne_zero hdiff_ne
  have hh2_pos : 0 < h ^ 2 := sq_pos_of_pos hh
  rw [div_le_div_iff₀ hsq_pos hh2_pos]
  rcases hout with hlo | hhi
  · set v := c - h - t with hv_def
    have hv : 0 ≤ v := by linarith
    have ht_eq : t = c - h - v := by linarith
    rw [ht_eq]
    nlinarith [sq_nonneg v, sq_nonneg h, mul_nonneg hh.le hv, mul_nonneg (by linarith : 0 ≤ c) hv]
  · set u := t - c - h with hu_def
    have hu : 0 ≤ u := by linarith
    have ht_eq : t = c + h + u := by linarith
    rw [ht_eq]
    nlinarith [sq_nonneg u, mul_nonneg hh.le hu, mul_nonneg (by linarith : 0 ≤ c) hu]

/-- Pointwise Markov bound for an exceptional mark: 1 <= ((c + h) / h^2) * ((t - c)^2 / t). -/
theorem exceptional_mark_indicator {t c h : ℝ} (hh : 0 < h) (hc : h < c)
    (ht : 0 < t) (hout : t ≤ c - h ∨ c + h ≤ t) :
    1 ≤ (c + h) / h ^ 2 * ((t - c) ^ 2 / t) := by
  have hdiff_ne : t - c ≠ 0 := by
    rcases hout with hlo | hhi <;> linarith
  have hrat := exceptional_ratio_upper hh hc ht.le hout
  have hloss_pos : 0 < (t - c) ^ 2 / t := div_pos (sq_pos_of_ne_zero hdiff_ne) ht
  have hprod : t / (t - c) ^ 2 * ((t - c) ^ 2 / t) = 1 := by
    field_simp [ht.ne', hdiff_ne]
  calc
    1 = t / (t - c) ^ 2 * ((t - c) ^ 2 / t) := hprod.symm
    _ ≤ (c + h) / h ^ 2 * ((t - c) ^ 2 / t) := mul_le_mul_of_nonneg_right hrat hloss_pos.le

/-- Exact numerical sanity check for the 3D mark window c = 0.779746918122, h = 0.00187:
    L = c - h >= 0.77773 > 1 / 1.28580. -/
theorem quant3d_window_lower :
    (77773 : ℚ) / 100000 > 100000 / 128580 ∧
    (7796 : ℚ) / 10000 - 187 / 100000 = 77773 / 100000 := by
  norm_num

end Complex22Quant3D
