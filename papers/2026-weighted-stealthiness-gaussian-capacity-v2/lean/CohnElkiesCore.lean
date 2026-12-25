import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr

noncomputable section
open Real Finset
open scoped BigOperators RealInnerProductSpace

namespace Complex22CECore

/- Core algebraic and pointwise analytic lemmas of Theorem 4 (Cohn-Elkies LP
   converse for positive Gaussian mixtures in R^D):
   - KL quadratic & linear lower bounds on S^c = {p <= 2 q} and S = {p > 2 q}
   - Exact zero-commutator Gaussian product identity (Lemma `lem:zero-comm`)
   - Exact uniform-z Gaussian product identity (Eq. `eq:unifz`)
   - Cauchy-Schwarz local mass lower bound (Eq. `eq:ce-lb`)
   - Weighted Young splitting inequality (Eq. `eq:ce-ub`)
   - I_2 spike-set exponent cancellation & final density-to-exponent inversion. -/

def gaussD (D : ℕ) (v : ℝ) {E : Type*} [NormedAddCommGroup E] (x : E) : ℝ :=
  (2 * π * v) ^ (-(D : ℝ) / 2) * rexp (-‖x‖ ^ 2 / (2 * v))

-- 1. KL linear lower bound on S = {t > 2}: t / 6 <= t log t - t + 1
theorem kl_linear_lower_bound {t : ℝ} (ht : 2 < t) :
    t / 6 ≤ t * log t - t + 1 := by
  have htpos : 0 < t := by linarith
  have hlog2 : (2 / 3 : ℝ) < log 2 := by linarith [Real.log_two_gt_d9]
  have hineq := Real.log_le_sub_one_of_pos (div_pos (by norm_num : (0 : ℝ) < 2) htpos)
  rw [Real.log_div (by norm_num) htpos.ne'] at hineq
  have hmul := mul_le_mul_of_nonneg_left hineq htpos.le
  rw [mul_sub, mul_sub, mul_div_cancel₀ _ htpos.ne', mul_one] at hmul
  nlinarith

-- 2. KL quadratic lower bound on S^c = (0, 2]: (t - 1)^2 / 4 <= t log t - t + 1
theorem kl_quad_lower_bound {t : ℝ} (ht0 : 0 < t) (ht2 : t ≤ 2) :
    (t - 1) ^ 2 / 4 ≤ t * log t - t + 1 := by
  let g : ℝ → ℝ := fun s => s * log s - s + 1 - (s - 1) ^ 2 / 4
  let g' : ℝ → ℝ := fun s => log s - (s - 1) / 2
  have hg1 : g 1 = 0 := by simp [g]
  have hd_g : ∀ s ∈ Set.Ioo 0 3, HasDerivAt g (g' s) s := by
    intro s hs
    have hlog := Real.hasDerivAt_log hs.1.ne'
    have h1 : HasDerivAt (fun r => r * log r) (1 * log s + s * s⁻¹) s :=
      (hasDerivAt_id s).mul hlog
    have h2 : HasDerivAt (fun r => r - 1) 1 s := (hasDerivAt_id s).sub_const 1
    have h3 : HasDerivAt (fun r => (r - 1) ^ 2 / 4) (2 * (s - 1) / 4) s := by
      convert (h2.pow 2).div_const 4 using 1; ring
    convert ((h1.sub (hasDerivAt_id s)).add_const 1).sub h3 using 1
    dsimp [g']; field_simp [hs.1.ne']; ring
  have hd_g' : ∀ s ∈ Set.Ioo 0 3, HasDerivAt g' (s⁻¹ - 1 / 2) s := by
    intro s hs
    have h1 := Real.hasDerivAt_log hs.1.ne'
    have h2 : HasDerivAt (fun r => (r - 1) / 2) (1 / 2) s := by
      convert ((hasDerivAt_id s).sub_const 1).div_const 2 using 1
    exact h1.sub h2
  have hg'_mono : MonotoneOn g' (Set.Ioc 0 2) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ioc 0 2)
    · intro s hs
      exact (hd_g' s ⟨hs.1, by linarith [hs.2]⟩).continuousAt.continuousWithinAt
    · intro s hs
      rw [interior_Ioc] at hs
      exact (hd_g' s ⟨hs.1, by linarith [hs.2]⟩).differentiableAt.differentiableWithinAt
    · intro s hs
      rw [interior_Ioc] at hs
      rw [(hd_g' s ⟨hs.1, by linarith [hs.2]⟩).deriv]
      have hge : (2 : ℝ)⁻¹ ≤ s⁻¹ := inv_anti₀ hs.1 hs.2.le
      linarith
  have hg'1 : g' 1 = 0 := by simp [g']
  suffices h : 0 ≤ g t by dsimp [g] at h; linarith
  rcases le_total t 1 with ht1 | ht1
  · have hg_anti : AntitoneOn g (Set.Ioc 0 1) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ioc 0 1)
      · intro s hs
        exact (hd_g s ⟨hs.1, by linarith [hs.2]⟩).continuousAt.continuousWithinAt
      · intro s hs
        rw [interior_Ioc] at hs
        exact (hd_g s ⟨hs.1, by linarith [hs.2]⟩).differentiableAt.differentiableWithinAt
      · intro s hs
        rw [interior_Ioc] at hs
        rw [(hd_g s ⟨hs.1, by linarith [hs.2]⟩).deriv, ← hg'1]
        exact hg'_mono ⟨hs.1, by linarith [hs.2]⟩ ⟨by norm_num, by norm_num⟩ hs.2.le
    rw [← hg1]
    exact hg_anti ⟨ht0, ht1⟩ ⟨by norm_num, by norm_num⟩ ht1
  · have hg_mono : MonotoneOn g (Set.Icc 1 2) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc 1 2)
      · intro s hs
        exact (hd_g s ⟨by linarith [hs.1], by linarith [hs.2]⟩).continuousAt.continuousWithinAt
      · intro s hs
        rw [interior_Icc] at hs
        exact (hd_g s ⟨by linarith [hs.1], by linarith [hs.2]⟩).differentiableAt.differentiableWithinAt
      · intro s hs
        rw [interior_Icc] at hs
        rw [(hd_g s ⟨by linarith [hs.1], by linarith [hs.2]⟩).deriv, ← hg'1]
        exact hg'_mono ⟨by norm_num, by norm_num⟩ ⟨by linarith [hs.1], by linarith [hs.2]⟩ hs.1.le
    rw [← hg1]
    exact hg_mono ⟨by norm_num, by norm_num⟩ ⟨ht1, ht2⟩ ht1

-- 3. Exact zero-commutator Gaussian product identity in R^D (Lemma `lem:zero-comm`)
theorem zero_comm_gaussian_product (D : ℕ) {s2 g2 : ℝ} (hs2 : 0 < s2) (hg2 : 0 < g2)
    (hsum : 1 / s2 + 1 / g2 = 1) (x u y : EuclideanSpace ℝ (Fin D)) :
    gaussD D s2 (x - u) * gaussD D g2 (y - x) =
      gaussD D (s2 * g2) (y - u) * gaussD D 1 ((s2⁻¹) • u + (g2⁻¹) • y - x) := by
  have hs2g2 : s2 + g2 = s2 * g2 := by
    field_simp [hs2.ne', hg2.ne'] at hsum; linarith
  unfold gaussD
  have hnorm_pref :
      (2 * π * s2) ^ (-(D : ℝ) / 2) * (2 * π * g2) ^ (-(D : ℝ) / 2) =
      (2 * π * (s2 * g2)) ^ (-(D : ℝ) / 2) * (2 * π * 1) ^ (-(D : ℝ) / 2) := by
    rw [← Real.mul_rpow (by positivity) (by positivity),
        ← Real.mul_rpow (by positivity) (by positivity)]
    congr 1; ring
  have hexp_eq :
      -‖x - u‖ ^ 2 / (2 * s2) + -‖y - x‖ ^ 2 / (2 * g2) =
      -‖y - u‖ ^ 2 / (2 * (s2 * g2)) + -‖(s2⁻¹) • u + (g2⁻¹) • y - x‖ ^ 2 / (2 * 1) := by
    have h1 : ‖x - u‖ ^ 2 = ‖x‖ ^ 2 - 2 * ⟪x, u⟫ + ‖u‖ ^ 2 := norm_sub_sq_real x u
    have h2 : ‖y - x‖ ^ 2 = ‖y‖ ^ 2 - 2 * ⟪y, x⟫ + ‖x‖ ^ 2 := norm_sub_sq_real y x
    have h3 : ‖y - u‖ ^ 2 = ‖y‖ ^ 2 - 2 * ⟪y, u⟫ + ‖u‖ ^ 2 := norm_sub_sq_real y u
    have h4 : ‖(s2⁻¹) • u + (g2⁻¹) • y - x‖ ^ 2 =
        ‖(s2⁻¹) • u + (g2⁻¹) • y‖ ^ 2 - 2 * ⟪(s2⁻¹) • u + (g2⁻¹) • y, x⟫ + ‖x‖ ^ 2 :=
      norm_sub_sq_real _ x
    have h5 : ‖(s2⁻¹) • u + (g2⁻¹) • y‖ ^ 2 =
        s2⁻¹ ^ 2 * ‖u‖ ^ 2 + 2 * (s2⁻¹ * g2⁻¹) * ⟪u, y⟫ + g2⁻¹ ^ 2 * ‖y‖ ^ 2 := by
      rw [norm_add_sq_real, norm_smul, norm_smul, real_inner_smul_left, real_inner_smul_right,
          Real.norm_of_nonneg (inv_nonneg.mpr hs2.le), Real.norm_of_nonneg (inv_nonneg.mpr hg2.le)]
      ring
    have h6 : ⟪(s2⁻¹) • u + (g2⁻¹) • y, x⟫ = s2⁻¹ * ⟪x, u⟫ + g2⁻¹ * ⟪y, x⟫ := by
      rw [inner_add_left, real_inner_smul_left, real_inner_smul_left, real_inner_comm u x]
    have hcomm : ⟪u, y⟫ = ⟪y, u⟫ := real_inner_comm y u
    have hpi : s2⁻¹ + g2⁻¹ = 1 := by simpa [one_div] using hsum
    have hgi : g2⁻¹ = 1 - s2⁻¹ := by linarith
    rw [h1, h2, h3, h4, h5, h6, hcomm]
    simp only [div_eq_mul_inv, mul_inv, hgi]
    ring
  calc (2 * π * s2) ^ (-(D : ℝ) / 2) * rexp (-‖x - u‖ ^ 2 / (2 * s2)) *
          ((2 * π * g2) ^ (-(D : ℝ) / 2) * rexp (-‖y - x‖ ^ 2 / (2 * g2)))
      = ((2 * π * s2) ^ (-(D : ℝ) / 2) * (2 * π * g2) ^ (-(D : ℝ) / 2)) *
          rexp (-‖x - u‖ ^ 2 / (2 * s2) + -‖y - x‖ ^ 2 / (2 * g2)) := by
          rw [Real.exp_add]; ring
    _ = ((2 * π * (s2 * g2)) ^ (-(D : ℝ) / 2) * (2 * π * 1) ^ (-(D : ℝ) / 2)) *
          rexp (-‖y - u‖ ^ 2 / (2 * (s2 * g2)) + -‖(s2⁻¹) • u + (g2⁻¹) • y - x‖ ^ 2 / (2 * 1)) := by
          rw [hnorm_pref, hexp_eq]
    _ = (2 * π * (s2 * g2)) ^ (-(D : ℝ) / 2) * rexp (-‖y - u‖ ^ 2 / (2 * (s2 * g2))) *
          ((2 * π * 1) ^ (-(D : ℝ) / 2) * rexp (-‖(s2⁻¹) • u + (g2⁻¹) • y - x‖ ^ 2 / (2 * 1))) := by
          rw [Real.exp_add]; ring

-- 4. Exact uniform-z Gaussian product identity in R^D (Eq. `eq:unifz`)
theorem unifz_gaussian_product (D : ℕ) {P s2 : ℝ} (hP : 0 < P) (hs2 : 1 < s2)
    (z u : EuclideanSpace ℝ (Fin D)) :
    let v := s2 - 1
    let τ := (1 + P) / (P + s2)
    gaussD D (1 + P) z * gaussD D v (z - u) =
      gaussD D (P + s2) u * gaussD D (τ * v) (z - τ • u) := by
  intro v τ
  have hv : 0 < v := by dsimp [v]; linarith
  have hPs2 : 0 < P + s2 := by linarith
  have hτ : 0 < τ := by dsimp [τ]; positivity
  unfold gaussD
  have hprod : (1 + P) * v = (P + s2) * (τ * v) := by
    dsimp [τ, v]; field_simp [hPs2.ne']
  have hnorm_pref :
      (2 * π * (1 + P)) ^ (-(D : ℝ) / 2) * (2 * π * v) ^ (-(D : ℝ) / 2) =
      (2 * π * (P + s2)) ^ (-(D : ℝ) / 2) * (2 * π * (τ * v)) ^ (-(D : ℝ) / 2) := by
    rw [← Real.mul_rpow (by positivity) (by positivity),
        ← Real.mul_rpow (by positivity) (by positivity)]
    congr 1; linear_combination (2 * π) ^ 2 * hprod
  have hexp_eq :
      -‖z‖ ^ 2 / (2 * (1 + P)) + -‖z - u‖ ^ 2 / (2 * v) =
      -‖u‖ ^ 2 / (2 * (P + s2)) + -‖z - τ • u‖ ^ 2 / (2 * (τ * v)) := by
    have h1 : ‖z - u‖ ^ 2 = ‖z‖ ^ 2 - 2 * ⟪z, u⟫ + ‖u‖ ^ 2 := norm_sub_sq_real z u
    have h2 : ‖z - τ • u‖ ^ 2 = ‖z‖ ^ 2 - 2 * τ * ⟪z, u⟫ + τ ^ 2 * ‖u‖ ^ 2 := by
      rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, Real.norm_of_nonneg hτ.le]; ring
    rw [h1, h2]
    dsimp [τ, v]
    field_simp [hPs2.ne', (show s2 - 1 ≠ 0 by linarith), (show 1 + P ≠ 0 by linarith)]
    ring
  calc (2 * π * (1 + P)) ^ (-(D : ℝ) / 2) * rexp (-‖z‖ ^ 2 / (2 * (1 + P))) *
          ((2 * π * v) ^ (-(D : ℝ) / 2) * rexp (-‖z - u‖ ^ 2 / (2 * v)))
      = ((2 * π * (1 + P)) ^ (-(D : ℝ) / 2) * (2 * π * v) ^ (-(D : ℝ) / 2)) *
          rexp (-‖z‖ ^ 2 / (2 * (1 + P)) + -‖z - u‖ ^ 2 / (2 * v)) := by
          rw [Real.exp_add]; ring
    _ = ((2 * π * (P + s2)) ^ (-(D : ℝ) / 2) * (2 * π * (τ * v)) ^ (-(D : ℝ) / 2)) *
          rexp (-‖u‖ ^ 2 / (2 * (P + s2)) + -‖z - τ • u‖ ^ 2 / (2 * (τ * v))) := by
          rw [hnorm_pref, hexp_eq]
    _ = (2 * π * (P + s2)) ^ (-(D : ℝ) / 2) * rexp (-‖u‖ ^ 2 / (2 * (P + s2))) *
          ((2 * π * (τ * v)) ^ (-(D : ℝ) / 2) * rexp (-‖z - τ • u‖ ^ 2 / (2 * (τ * v)))) := by
          rw [Real.exp_add]; ring

-- 5. Cauchy-Schwarz lower bound for positive weighted sums (Eq. `eq:ce-lb`)
theorem ce_cs_lower_bound {ι : Type*} (s : Finset ι) (w : ι → ℝ) {g0 : ℝ} (hg0 : 0 ≤ g0) :
    g0 * (∑ a ∈ s, w a) ^ 2 ≤ (s.card : ℝ) * (g0 * ∑ a ∈ s, (w a) ^ 2) := by
  have hcs : (∑ a ∈ s, w a) ^ 2 ≤ (s.card : ℝ) * ∑ a ∈ s, (w a) ^ 2 := by
    by_cases hcard : s.card = 0
    · rw [Finset.card_eq_zero.mp hcard]; simp
    have hcp : (0 : ℝ) < s.card := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hcard)
    set μ := (∑ a ∈ s, w a) / s.card
    have hnn : 0 ≤ ∑ a ∈ s, (w a - μ) ^ 2 := Finset.sum_nonneg fun a _ => sq_nonneg _
    have hexp : ∑ a ∈ s, (w a - μ) ^ 2 =
        (∑ a ∈ s, (w a) ^ 2) - 2 * μ * (∑ a ∈ s, w a) + (s.card : ℝ) * μ ^ 2 := by
      have : ∀ a, (w a - μ) ^ 2 = (w a) ^ 2 - 2 * μ * w a + μ ^ 2 := fun a => by ring
      simp_rw [this, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
               Finset.sum_const, nsmul_eq_mul]
    rw [hexp] at hnn
    have hmul := mul_le_mul_of_nonneg_left hnn hcp.le
    dsimp [μ] at hmul
    field_simp [hcp.ne'] at hmul
    linarith
  nlinarith

-- 6. Weighted Young splitting inequality (Eq. `eq:ce-ub`)
theorem ce_young_split {A B δ : ℝ} (hδ : 0 < δ) :
    (A + B) ^ 2 ≤ (1 + δ) * A ^ 2 + (1 + δ⁻¹) * B ^ 2 := by
  have hsq : 0 ≤ (δ * A - B) ^ 2 := sq_nonneg _
  have h1 : δ * (A + B) ^ 2 ≤ δ * ((1 + δ) * A ^ 2 + (1 + δ⁻¹) * B ^ 2) := by
    have : δ * ((1 + δ) * A ^ 2 + (1 + δ⁻¹) * B ^ 2) = δ * A ^ 2 + δ ^ 2 * A ^ 2 + δ * B ^ 2 + B ^ 2 := by
      field_simp [hδ.ne']; ring
    rw [this]; nlinarith
  exact le_of_mul_le_mul_left h1 hδ

-- 7. Spike-set I_2 exponent cancellation in KL regime
theorem ce_i2_ratio_bound {D : ℕ} {P E ε : ℝ} (hP : 1 ≤ P) (hε : 0 < ε)
    (hE : (D : ℝ) / (4 * ε) * log P ≤ E) :
    P ^ ((D : ℝ) / 2) * rexp (-(5 * ε / 2) * E) ≤ rexp (-(ε / 2) * E) := by
  have hPpos : 0 < P := by linarith
  rw [Real.rpow_def_of_pos hPpos, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  have : (D : ℝ) / 2 * log P ≤ 2 * ε * E := by
    have := mul_le_mul_of_nonneg_left hE (by positivity : 0 ≤ 2 * ε)
    have hsimp : 2 * ε * ((D : ℝ) / (4 * ε) * log P) = (D : ℝ) / 2 * log P := by
      field_simp [hε.ne']; ring
    linarith
  linarith

-- 8. Density-to-exponent inversion (Theorem 4 conclusion)
theorem ce_density_to_exponent {D : ℕ} (hD : 1 ≤ D) {E P m Δ c : ℝ}
    (hE : 0 ≤ E) (hP : 0 < P) (hm : 0 ≤ m) (hΔ : 0 < Δ) (hc : 0 < c)
    (hdens : c * (E * sqrt P / (2 * sqrt 2)) ^ D / (Δ * (Nat.factorial D : ℝ)) ≤ m) :
    E ≤ (Δ * (Nat.factorial D : ℝ) / c) ^ ((1 : ℝ) / D) * (2 * sqrt 2) * m ^ ((1 : ℝ) / D) / sqrt P := by
  have hDpos : (0 : ℝ) < D := Nat.cast_pos.mpr (by omega)
  have hfact : (0 : ℝ) < Nat.factorial D := Nat.cast_pos.mpr (Nat.factorial_pos D)
  have hmul : (E * sqrt P / (2 * sqrt 2)) ^ D ≤ (Δ * (Nat.factorial D : ℝ) / c) * m := by
    have h1 := mul_le_mul_of_nonneg_left hdens (by positivity : 0 ≤ Δ * (Nat.factorial D : ℝ) / c)
    have hL : (Δ * (Nat.factorial D : ℝ) / c) * (c * (E * sqrt P / (2 * sqrt 2)) ^ D / (Δ * (Nat.factorial D : ℝ))) =
        (E * sqrt P / (2 * sqrt 2)) ^ D := by
      field_simp [hc.ne', hΔ.ne', hfact.ne']
    linarith
  have hpow := Real.rpow_le_rpow (by positivity) hmul (by positivity : 0 ≤ (1 : ℝ) / D)
  have hL : ((E * sqrt P / (2 * sqrt 2)) ^ D) ^ ((1 : ℝ) / D) = E * sqrt P / (2 * sqrt 2) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
    have : (D : ℝ) * ((1 : ℝ) / D) = 1 := by field_simp [hDpos.ne']
    rw [this, Real.rpow_one]
  rw [hL, Real.mul_rpow (by positivity) hm] at hpow
  have h2 : E * sqrt P ≤ (Δ * (Nat.factorial D : ℝ) / c) ^ ((1 : ℝ) / D) * m ^ ((1 : ℝ) / D) * (2 * sqrt 2) := by
    have := mul_le_mul_of_nonneg_right hpow (by positivity : 0 ≤ 2 * sqrt 2)
    have hsimp : E * sqrt P / (2 * sqrt 2) * (2 * sqrt 2) = E * sqrt P := by field_simp
    linarith
  have hsqrtP : 0 < sqrt P := Real.sqrt_pos.mpr hP
  rw [le_div_iff₀ hsqrtP]
  linarith

end Complex22CECore
