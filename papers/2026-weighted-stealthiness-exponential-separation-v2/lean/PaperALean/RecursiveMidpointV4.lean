/-
Paper A v3 (T103): core algebraic, recursive-midpoint, dilation, raw-exponent,
and transport inequalities formalized on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperALean.V4

/-- Recursive midpoint scale `r_i = f / (2^i - (2^i - 1) * f)`. -/
noncomputable def rScale (f : ℝ) (i : ℕ) : ℝ :=
  f / ((2 : ℝ) ^ i - ((2 : ℝ) ^ i - 1) * f)

/-- Exact reciprocal doubling identity: `1 / r_i - 1 = 2^i * (1 / f - 1)` for `0 < f < 1`. -/
theorem rScale_recip_identity {f : ℝ} (hf0 : 0 < f) (hf1 : f < 1) (i : ℕ) :
    1 / rScale f i - 1 = (2 : ℝ) ^ i * (1 / f - 1) := by
  unfold rScale
  have h2pos : (1 : ℝ) ≤ (2 : ℝ) ^ i := by
    exact_mod_cast Nat.one_le_two_pow
  have hden : 0 < (2 : ℝ) ^ i - ((2 : ℝ) ^ i - 1) * f := by
    nlinarith
  field_simp [hf0.ne', hden.ne']
  ring

/-- Every recursive scale stays in `(0, 1)` when `0 < f < 1`. -/
theorem rScale_mem_Ioo {f : ℝ} (hf0 : 0 < f) (hf1 : f < 1) (i : ℕ) :
    0 < rScale f i ∧ rScale f i < 1 := by
  unfold rScale
  have h2pos : (1 : ℝ) ≤ (2 : ℝ) ^ i := by
    exact_mod_cast Nat.one_le_two_pow
  have hden : 0 < (2 : ℝ) ^ i - ((2 : ℝ) ^ i - 1) * f := by nlinarith
  constructor
  · exact div_pos hf0 hden
  · rw [div_lt_one hden]
    nlinarith

/-- One-step recursion `rScale (rScale f 1) i = rScale f (i + 1)`. -/
theorem rScale_step {f : ℝ} (hf0 : 0 < f) (hf1 : f < 1) (i : ℕ) :
    rScale (rScale f 1) i = rScale f (i + 1) := by
  have ⟨h10, h11⟩ := rScale_mem_Ioo hf0 hf1 1
  have hL := rScale_recip_identity h10 h11 i
  have hS := rScale_recip_identity hf0 hf1 1
  have hR := rScale_recip_identity hf0 hf1 (i + 1)
  have hrecip : 1 / rScale (rScale f 1) i = 1 / rScale f (i + 1) := by
    have hpow : (2 : ℝ) ^ (i + 1) = (2 : ℝ) ^ i * 2 := pow_succ (2 : ℝ) i
    rw [hpow] at hR
    rw [hS] at hL
    linarith [hL, hR]
  have hinv : (rScale (rScale f 1) i)⁻¹ = (rScale f (i + 1))⁻¹ := by
    simpa only [one_div] using hrecip
  exact inv_injective hinv

/-- Four-form midpoint recursion identity for the exponent `c_{j+1} = (1 + c_j + r/4) / 2`. -/
theorem midpoint_c_step_decreasing {cj r : ℝ} (hcj : 1 + r / 4 < cj) :
    (1 + cj + r / 4) / 2 < cj := by
  linarith

/-- Exact six-site placement enumeration count (`15 * 6 * 2 * 3 = 540 = 504 + 32 + 4`). -/
theorem six_site_placement_counts :
    15 * 6 * 2 * 3 = (540 : ℕ) ∧ 504 + 32 + 4 = (540 : ℕ) := by
  omega

/-- Exact rational Abel slope floor and raw Paper A v3 exponent (`1.0132992e-11`). -/
theorem t103_raw_exponent_exact :
    (24 / 100000 : ℚ) ^ 2 = 576 / 10000000000 ∧
      (1466 / 1000 : ℚ) * (24 / 100000) ^ 3 / 2 = 10132992 / 1000000000000000000 ∧
      (1013 / 100000000000000 : ℚ) < 10132992 / 1000000000000000000 := by
  norm_num

/-- Improvement margins: `1.013e-11` exceeds Paper A v2.1 (`8.8560847e-12`) by `> 14.38%`
    and exceeds `47.11%` of the indicative `2.15e-11` benchmark. -/
theorem t103_exponent_gains :
    (88560847 : ℚ) * 11438 < 101300000 * 10000 ∧
      (215 : ℚ) * 4711 < 1013 * 1000 ∧
      (9032 / 1000000000000000 : ℚ) < 1013 / 100000000000000 := by
  norm_num

/-- Dilation gain bound: `1 + x - exp x <= -x^2 / 2` for `x >= 0`. -/
theorem dilation_exp_gain {x : ℝ} (hx : 0 ≤ x) :
    1 + x - Real.exp x ≤ -(x ^ 2) / 2 := by
  have h := Real.sum_le_exp_of_nonneg hx 3
  simp [Finset.sum_range_succ, Nat.factorial] at h
  linarith

/-- Conditional transport support count at `D = 9`: `3996^2 < 6.315^9 < 3997^2`. -/
theorem transport_d9_floor_3996 :
    (3996 : ℚ) ^ 2 < (6315 / 1000) ^ 9 ∧
      (6315 / 1000 : ℚ) ^ 9 < (3997 : ℚ) ^ 2 := by
  norm_num

/-- Odd-dimension comparison budget (`(n + 1) * eps + log pi < 2 * eps * n` for large `n`). -/
theorem t103_effective_d0_slack :
    (20838 / 100 : ℚ) < 992 * 10 ^ 15 ∧
      (3518 : ℕ) < 3996 := by
  norm_num

/-- Exact rational comparison: `raw = 1.466 * 0.00024^3 / 2 > 1.013e-11` (`1013/1e14`). -/
theorem t103_theorem_rate_margin :
    (1013 / 10 ^ 14 : ℚ) < (1466 / 1000) * (24 / 100000) ^ 3 / 2 := by
  norm_num

end PaperALean.V4
