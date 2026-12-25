/-
Paper D (Fixed-Power Changing Angular Order): core algebraic, scaling, and
geometric inequalities formalized on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperDLean

/-- Rationalized difference between improved budget `C` and baseline `C2`. -/
theorem budget_rate_improvement {L C C2 : ℝ} (hL : 0 < L) (hC : 0 < C) (hC2 : 0 < C2) :
    4 * L / Real.sqrt C - 4 * L / Real.sqrt C2 =
      4 * L * (C2 - C) / (Real.sqrt C * Real.sqrt C2 * (Real.sqrt C + Real.sqrt C2)) := by
  have hsC : 0 < Real.sqrt C := Real.sqrt_pos.mpr hC
  have hsC2 : 0 < Real.sqrt C2 := Real.sqrt_pos.mpr hC2
  have hsum : 0 < Real.sqrt C + Real.sqrt C2 := add_pos hsC hsC2
  have hsqC : Real.sqrt C * Real.sqrt C = C := Real.mul_self_sqrt hC.le
  have hsqC2 : Real.sqrt C2 * Real.sqrt C2 = C2 := Real.mul_self_sqrt hC2.le
  field_simp [hsC.ne', hsC2.ne', hsum.ne']
  nlinarith [hsqC, hsqC2]

/-- Strict rate gain whenever the budget drops (`0 < C < C2`, `L > 0`). -/
theorem budget_rate_strict_gain {L C C2 : ℝ} (hL : 0 < L) (hC : 0 < C) (hlt : C < C2) :
    4 * L / Real.sqrt C2 < 4 * L / Real.sqrt C := by
  have hC2 : 0 < C2 := lt_trans hC hlt
  have hdiff := budget_rate_improvement hL hC hC2
  have hnum : 0 < 4 * L * (C2 - C) := mul_pos (by positivity) (sub_pos.mpr hlt)
  have hden : 0 < Real.sqrt C * Real.sqrt C2 * (Real.sqrt C + Real.sqrt C2) := by positivity
  linarith [div_pos hnum hden]

/-- Uniform budget decrement `10^{-25} d / L` is strictly beaten by `0.05 * eps * delta / 20`. -/
theorem uniform_decrement_margin {d L : ℝ} (hd : 0 < d) (hL : 0 < L) :
    (1 : ℝ) / 10 ^ 25 * d / L <
      (5 / 100 : ℝ) * (1 / 10 ^ 11) * ((1 / 10 ^ 11) * d / L) / 20 := by
  have hq : 0 < d / L := div_pos hd hL
  have hnum : (1 : ℝ) / 10 ^ 25 < (5 / 100 : ℝ) * (1 / 10 ^ 11) * (1 / 10 ^ 11) / 20 := by
    norm_num
  calc (1 : ℝ) / 10 ^ 25 * d / L
      = (1 / 10 ^ 25) * (d / L) := by ring
    _ < ((5 / 100 : ℝ) * (1 / 10 ^ 11) * (1 / 10 ^ 11) / 20) * (d / L) :=
        mul_lt_mul_of_pos_right hnum hq
    _ = (5 / 100 : ℝ) * (1 / 10 ^ 11) * ((1 / 10 ^ 11) * d / L) / 20 := by ring

/-- Sign check for the contour derivative `D_v = (cosh v - 2 a sinh v)(4 cosh v - r)`. -/
theorem contour_dv_nonneg {a r v : ℝ} (h1 : 2 * a * Real.sinh v ≤ Real.cosh v)
    (h2 : r ≤ 4 * Real.cosh v) :
    0 ≤ (Real.cosh v - 2 * a * Real.sinh v) * (4 * Real.cosh v - r) :=
  mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)

/-- Combined transition charge `h_f = min(h_b + max(h_a, 0), 2 * max(h_a, 0))` satisfies both bounds. -/
theorem hf_le_both (ha hb : ℝ) :
    min (hb + max ha 0) (2 * max ha 0) ≤ hb + max ha 0 ∧
      min (hb + max ha 0) (2 * max ha 0) ≤ 2 * max ha 0 :=
  ⟨min_le_left _ _, min_le_right _ _⟩

/-- Planar high-power limit identity: `2 * sqrt(pi / g) = sqrt(8 * pi / sqrt 3)` for `g = sqrt 3 / 2`. -/
theorem planar_limit_eq :
    2 * Real.sqrt (Real.pi / (Real.sqrt 3 / 2)) =
      Real.sqrt (8 * Real.pi / Real.sqrt 3) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hs3 : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hLHS : 0 ≤ 2 * Real.sqrt (Real.pi / (Real.sqrt 3 / 2)) := by positivity
  have hRHS : 0 ≤ Real.sqrt (8 * Real.pi / Real.sqrt 3) := by positivity
  rw [← Real.sqrt_sq hLHS, ← Real.sqrt_sq hRHS]
  congr 1
  have h1 : (Real.sqrt (Real.pi / (Real.sqrt 3 / 2))) ^ 2 = Real.pi / (Real.sqrt 3 / 2) :=
    Real.sq_sqrt (by positivity)
  have h2 : (Real.sqrt (8 * Real.pi / Real.sqrt 3)) ^ 2 = 8 * Real.pi / Real.sqrt 3 :=
    Real.sq_sqrt (by positivity)
  calc (2 * Real.sqrt (Real.pi / (Real.sqrt 3 / 2))) ^ 2
      = 4 * (Real.sqrt (Real.pi / (Real.sqrt 3 / 2))) ^ 2 := by ring
    _ = 4 * (Real.pi / (Real.sqrt 3 / 2)) := by rw [h1]
    _ = 8 * Real.pi / Real.sqrt 3 := by field_simp [hs3.ne']; ring
    _ = (Real.sqrt (8 * Real.pi / Real.sqrt 3)) ^ 2 := h2.symm

/-- Numerical enclosure of the planar `A_2` limit squared: `3.8092512^2 < 8 pi / sqrt 3 < 3.8092513^2`. -/
theorem planar_limit_sq_enclosure :
    (38092512 / 10000000 : ℝ) ^ 2 < 8 * Real.pi / Real.sqrt 3 ∧
      8 * Real.pi / Real.sqrt 3 < (38092513 / 10000000 : ℝ) ^ 2 := by
  have hpi_lo : (314159265 / 100000000 : ℝ) < Real.pi := by
    have := Real.pi_gt_d20; linarith
  have hpi_hi : Real.pi < (314159266 / 100000000 : ℝ) := by
    have := Real.pi_lt_d20; linarith
  have hs3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs3_sq : (Real.sqrt 3) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs3_lo : (173205080 / 100000000 : ℝ) < Real.sqrt 3 := by
    nlinarith [hs3_pos, hs3_sq]
  have hs3_hi : Real.sqrt 3 < (173205081 / 100000000 : ℝ) := by
    nlinarith [hs3_pos, hs3_sq]
  constructor
  · rw [lt_div_iff₀ hs3_pos]; nlinarith [hpi_lo, hs3_hi]
  · rw [div_lt_iff₀ hs3_pos]; nlinarith [hpi_hi, hs3_lo]

/-- Three-dimensional Hermite slice factor `M(alpha) = 1 - alpha/2 + alpha^2/8`. -/
noncomputable def sliceM (α : ℝ) : ℝ := 1 - α / 2 + α ^ 2 / 8

/-- `M(alpha) < 1` on `(0, 4)`, giving strict gain over equal-order products. -/
theorem sliceM_lt_one {α : ℝ} (h0 : 0 < α) (h4 : α < 4) : sliceM α < 1 := by
  unfold sliceM; nlinarith

/-- Global lower bound `M(alpha) >= 1/2`, attained at `alpha = 2`. -/
theorem sliceM_ge_half (α : ℝ) : (1 / 2 : ℝ) ≤ sliceM α := by
  unfold sliceM; nlinarith [sq_nonneg (α - 2)]

/-- Limiting slice value at `alpha = 1`: `M(1) = 5/8`. -/
theorem sliceM_one : sliceM 1 = 5 / 8 := by
  unfold sliceM; norm_num

/-- Cubed 3D slice limiting constant equals `128 * sqrt 2 * pi / (5 * sqrt 3)`. -/
theorem slice_3d_limit_cubed_eq :
    (4 * Real.sqrt 2) ^ 3 / (10 * (Real.sqrt 3 / 2) / Real.pi) =
      128 * Real.sqrt 2 * Real.pi / (5 * Real.sqrt 3) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hs3 : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  field_simp [hpi.ne', hs3.ne']
  rw [Real.sq_sqrt (by norm_num)]
  norm_num

/-- Numerical enclosure of the 3D Hermite slice limit cubed: `4.0344227^3 < 128 sqrt 2 pi / (5 sqrt 3) < 4.0344228^3`. -/
theorem slice_3d_limit_cubed_enclosure :
    (40344227 / 10000000 : ℝ) ^ 3 < 128 * Real.sqrt 2 * Real.pi / (5 * Real.sqrt 3) ∧
      128 * Real.sqrt 2 * Real.pi / (5 * Real.sqrt 3) < (40344228 / 10000000 : ℝ) ^ 3 := by
  have hpi_lo : (314159265 / 100000000 : ℝ) < Real.pi := by
    have := Real.pi_gt_d20; linarith
  have hpi_hi : Real.pi < (314159266 / 100000000 : ℝ) := by
    have := Real.pi_lt_d20; linarith
  have hs2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hs2_sq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs2_lo : (141421356 / 100000000 : ℝ) < Real.sqrt 2 := by
    nlinarith [hs2_pos, hs2_sq]
  have hs2_hi : Real.sqrt 2 < (141421357 / 100000000 : ℝ) := by
    nlinarith [hs2_pos, hs2_sq]
  have hs3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs3_sq : (Real.sqrt 3) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs3_lo : (173205080 / 100000000 : ℝ) < Real.sqrt 3 := by
    nlinarith [hs3_pos, hs3_sq]
  have hs3_hi : Real.sqrt 3 < (173205081 / 100000000 : ℝ) := by
    nlinarith [hs3_pos, hs3_sq]
  have hden : 0 < 5 * Real.sqrt 3 := by positivity
  constructor
  · rw [lt_div_iff₀ hden]
    have hprod : (141421356 / 100000000 : ℝ) * (314159265 / 100000000) < Real.sqrt 2 * Real.pi := by
      nlinarith [hs2_lo, hpi_lo, hs2_pos, Real.pi_pos]
    nlinarith [hprod, hs3_hi]
  · rw [div_lt_iff₀ hden]
    have hprod : Real.sqrt 2 * Real.pi < (141421357 / 100000000 : ℝ) * (314159266 / 100000000) := by
      nlinarith [hs2_hi, hpi_hi, hs2_pos, Real.pi_pos]
    nlinarith [hprod, hs3_lo]

/-- Restricted radial converse annulus step: `0 <= fs <= ft` implies `(ft - fs)^2 <= ft^2 - fs^2`. -/
theorem annulus_sq_gap {fs ft : ℝ} (h0 : 0 ≤ fs) (hle : fs ≤ ft) :
    (ft - fs) ^ 2 ≤ ft ^ 2 - fs ^ 2 := by
  nlinarith

/-- Restricted radial converse ratio: `(pi / (4 lam^2)) / (2 / (pi lam^2)) = pi^2 / 8`. -/
theorem radial_converse_ratio {lam : ℝ} (hlam : lam ≠ 0) :
    (Real.pi / (4 * lam ^ 2)) / (2 / (Real.pi * lam ^ 2)) = Real.pi ^ 2 / 8 := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp [hlam, hpi]
  ring

/-- Local triangular density constant: `Delta = pi * lam^2 / 4` implies `2 / (pi * lam^2) = 1 / (2 * Delta)`. -/
theorem radial_converse_local_density {lam : ℝ} (hlam : lam ≠ 0) :
    2 / (Real.pi * lam ^ 2) = 1 / (2 * (Real.pi * lam ^ 2 / 4)) := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp [hlam, hpi]
  ring

/-- Exact rational scaling check for `P = 1000` decimal plans (fixing float ceiling overshoot). -/
theorem exact_decimal_ceilings_P1000 :
    (245 : ℚ) / 100 * 100 = 245 ∧
      (245 : ℚ) / 100 * 180 = 441 ∧
      (27 : ℚ) / 10 * 180 = 486 := by
  norm_num

/-- Unconditional `P -> 0` barrier: `1 + 1/P = cosh L` implies `P * (L / 2)^2 <= 1 / 2`. -/
theorem small_power_barrier {P L : ℝ} (hP : 0 < P) (hL : 0 ≤ L)
    (hcosh : Real.cosh L = 1 + 1 / P) :
    P * (L / 2) ^ 2 ≤ 1 / 2 := by
  have hdouble : (Real.sinh (L / 2)) ^ 2 = (Real.cosh L - 1) / 2 := by
    have h2 := Real.cosh_two_mul (L / 2)
    have hpyth := Real.cosh_sq_sub_sinh_sq (L / 2)
    have harg : 2 * (L / 2) = L := by ring
    rw [harg] at h2
    linarith
  have hsinh_ge : L / 2 ≤ Real.sinh (L / 2) := by
    have hx : 0 ≤ L / 2 := by linarith
    have hsq : ∀ t : ℝ, 0 ≤ t → 0 ≤ Real.sinh t - t := by
      intro t ht
      have hderiv : ∀ x : ℝ, HasDerivAt (fun s => Real.sinh s - s) (Real.cosh x - 1) x := by
        intro x
        exact (Real.hasDerivAt_sinh x).sub (hasDerivAt_id x)
      have hmono : MonotoneOn (fun s => Real.sinh s - s) (Set.Ici 0) := by
        apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
        · exact (Real.continuous_sinh.sub continuous_id).continuousOn
        · intro x _; exact (hderiv x).differentiableAt.differentiableWithinAt
        · intro x _
          rw [(hderiv x).deriv]
          have := Real.one_le_cosh x
          linarith
      have := hmono (Set.left_mem_Ici) ht ht
      simpa using this
    linarith [hsq (L / 2) hx]
  have hsq_le : (L / 2) ^ 2 ≤ (Real.sinh (L / 2)) ^ 2 := by
    nlinarith [hsinh_ge]
  rw [hdouble, hcosh] at hsq_le
  have hPsq : P * (L / 2) ^ 2 ≤ P * ((1 + 1 / P - 1) / 2) :=
    mul_le_mul_of_nonneg_left hsq_le hP.le
  have hrhs : P * ((1 + 1 / P - 1) / 2) = 1 / 2 := by
    field_simp [hP.ne']
    ring
  linarith

end PaperDLean
