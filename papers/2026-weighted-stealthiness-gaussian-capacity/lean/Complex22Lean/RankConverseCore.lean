-- RankConverseCore.lean
-- DRAFT — UNCOMPILED pending desktop lake build.

import Mathlib.Algebra.BigOperators.Field
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.Arsinh
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real Finset Filter
open scoped BigOperators Topology

namespace Complex22RankConverse

section Rank

variable {ι E : Type*} [Fintype ι]
variable [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable [FiniteDimensional ℝ E]

/- Parseval in V and E computes the trace of the orthogonal projection. -/

theorem projection_mass (b : OrthonormalBasis ι ℝ E) (V : Submodule ℝ E) :
    (∑ i, ‖V.orthogonalProjection (b i)‖ ^ 2) =
      (Module.finrank ℝ V : ℝ) := by
  let u := stdOrthonormalBasis ℝ V
  calc
    _ = ∑ i, ∑ k, ‖inner ℝ (u k : E) (b i)‖ ^ 2 := by
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← u.sum_sq_norm_inner_right]
      simp only [Submodule.inner_orthogonalProjection_eq_of_mem_left]
    _ = ∑ k, ‖(u k : E)‖ ^ 2 := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun k _ =>
        b.sum_sq_norm_inner_left (u k : E)
    _ = _ := by simp only [Submodule.norm_coe, u.orthonormal.1, one_pow, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]

/- Finite-dimensional Eckart–Young inequality.
   The cutoff m is the first omitted index. Its value is the rank budget. -/

set_option maxHeartbeats 1000000 in
theorem eckart_young {n : ℕ} (m : Fin n)
    (b : OrthonormalBasis (Fin n) ℝ E) (d : Fin n → ℝ)
    (hd : ∀ i, 0 ≤ d i) (hsort : Antitone d)
    (A : Fin n → E) (hr : (Set.range A).finrank ℝ ≤ m.val) :
    (∑ i ∈ (Finset.Iio m)ᶜ, d i ^ 2) ≤
      ∑ i, ‖d i • b i - A i‖ ^ 2 := by
  let s := Finset.Iio m
  let V := Submodule.span ℝ (Set.range A)
  let p := fun i => ‖V.orthogonalProjection (b i)‖ ^ 2
  have hp (i : Fin n) :
      1 = p i + ‖Vᗮ.orthogonalProjection (b i)‖ ^ 2 := by
    simpa only [b.norm_eq_one, one_pow, p] using
      Submodule.norm_sq_eq_add_norm_sq_projection (b i) V
  have hsum : (∑ i, p i) ≤ (s.card : ℝ) := by
    have hv : Module.finrank ℝ V ≤ s.card := by
      rw [show s.card = m.val from Fin.card_Iio m]
      exact hr
    exact (projection_mass b V).le.trans (Nat.cast_le.mpr hv)
  have hmass : (∑ i ∈ sᶜ, p i) ≤ ∑ i ∈ s, (1 - p i) := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, mul_one]
    linarith only [hsum, Finset.sum_add_sum_compl s p]
  have htransfer :
      (∑ i ∈ sᶜ, d i ^ 2 * p i) ≤ ∑ i ∈ s, d i ^ 2 * (1 - p i) := by
    calc
      _ ≤ ∑ i ∈ sᶜ, d m ^ 2 * p i := by
        refine Finset.sum_le_sum fun i hi => ?_
        have hmi : m ≤ i := le_of_not_gt fun h =>
          (Finset.mem_compl.mp hi) (Finset.mem_Iio.mpr h)
        exact mul_le_mul_of_nonneg_right
          (pow_le_pow_left₀ (hd i) (hsort hmi) 2) (sq_nonneg _)
      _ = d m ^ 2 * ∑ i ∈ sᶜ, p i := (Finset.mul_sum _ _ _).symm
      _ ≤ d m ^ 2 * ∑ i ∈ s, (1 - p i) :=
        mul_le_mul_of_nonneg_left hmass (sq_nonneg _)
      _ = ∑ i ∈ s, d m ^ 2 * (1 - p i) := Finset.mul_sum _ _ _
      _ ≤ _ := by
        refine Finset.sum_le_sum fun i hi => ?_
        have him : i < m := Finset.mem_Iio.mp hi
        have hnp : 0 ≤ 1 - p i := by
          linarith only [hp i, sq_nonneg ‖Vᗮ.orthogonalProjection (b i)‖]
        exact mul_le_mul_of_nonneg_right
          (pow_le_pow_left₀ (hd m) (hsort him.le) 2) hnp
  have hcol (i : Fin n) :
      d i ^ 2 * (1 - p i) ≤ ‖d i • b i - A i‖ ^ 2 := by
    have ha : A i ∈ V := Submodule.subset_span ⟨i, rfl⟩
    have hz : Vᗮ.orthogonalProjection (d i • b i - A i) =
        d i • Vᗮ.orthogonalProjection (b i) := by
      rw [map_sub, map_smul,
        Submodule.orthogonalProjection_orthogonal_apply_eq_zero ha, sub_zero]
    have he := Submodule.norm_sq_eq_add_norm_sq_projection (d i • b i - A i) V
    rw [hz, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs] at he
    rw [show 1 - p i = ‖Vᗮ.orthogonalProjection (b i)‖ ^ 2 by
      linarith only [hp i]]
    exact (le_add_of_nonneg_left (sq_nonneg _)).trans he.symm.le
  calc
    (∑ i ∈ sᶜ, d i ^ 2) =
        (∑ i ∈ sᶜ, d i ^ 2 * p i) +
          ∑ i ∈ sᶜ, d i ^ 2 * (1 - p i) := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun i _ => by ring
    _ ≤ (∑ i ∈ s, d i ^ 2 * (1 - p i)) +
          ∑ i ∈ sᶜ, d i ^ 2 * (1 - p i) :=
      add_le_add htransfer le_rfl
    _ = ∑ i, d i ^ 2 * (1 - p i) := Finset.sum_add_sum_compl s _
    _ ≤ _ := Finset.sum_le_sum fun i _ => hcol i

/- Diagonal truncation attains the tail error.
   Taking s = univ also handles rank budgets at least the dimension. -/

theorem diagonal_truncation [DecidableEq ι]
    (s : Finset ι) (b : OrthonormalBasis ι ℝ E) (d : ι → ℝ) :
    ∃ A : ι → E, (Set.range A).finrank ℝ ≤ s.card ∧
      (∑ i, ‖d i • b i - A i‖ ^ 2) = ∑ i ∈ sᶜ, d i ^ 2 := by
  let A := fun i => if i ∈ s then d i • b i else 0
  let v : ↥s → E := fun i => b i
  let V := Submodule.span ℝ (Set.range v)
  refine ⟨A, ?_, ?_⟩
  · have hsub : Submodule.span ℝ (Set.range A) ≤ V := by
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨i, rfl⟩
      by_cases hi : i ∈ s
      · have hb : b i ∈ V := Submodule.subset_span ⟨⟨i, hi⟩, rfl⟩
        simpa only [A, if_pos hi] using V.smul_mem (d i) hb
      · simpa only [A, if_neg hi] using V.zero_mem
    have hv : Module.finrank ℝ V ≤ s.card := by
      exact (finrank_range_le_card (R := ℝ) v).trans_eq (Fintype.card_coe s)
    exact (Submodule.finrank_mono hsub).trans hv
  · rw [← Finset.sum_add_sum_compl s]
    have hz : (∑ i ∈ s, ‖d i • b i - A i‖ ^ 2) = 0 := by
      exact Finset.sum_eq_zero fun i hi => by simp [A, hi]
    rw [hz, zero_add]
    refine Finset.sum_congr rfl fun i hi => ?_
    have h : i ∉ s := Finset.mem_compl.mp hi
    simp only [A, if_neg h, sub_zero, norm_smul, b.norm_eq_one, mul_one,
      Real.norm_eq_abs, sq_abs]

theorem best_rank_error {n : ℕ} (m : Fin n)
    (b : OrthonormalBasis (Fin n) ℝ E) (d : Fin n → ℝ)
    (hd : ∀ i, 0 ≤ d i) (hsort : Antitone d) :
    (∀ A : Fin n → E, (Set.range A).finrank ℝ ≤ m.val →
      (∑ i ∈ (Finset.Iio m)ᶜ, d i ^ 2) ≤
        ∑ i, ‖d i • b i - A i‖ ^ 2) ∧
    (∃ A : Fin n → E, (Set.range A).finrank ℝ ≤ m.val ∧
      (∑ i, ‖d i • b i - A i‖ ^ 2) =
        ∑ i ∈ (Finset.Iio m)ᶜ, d i ^ 2) := by
  constructor
  · exact fun A hr => eckart_young m b d hd hsort A hr
  · obtain ⟨A, ha, he⟩ := diagonal_truncation (Finset.Iio m) b d
    rw [Fin.card_Iio] at ha
    exact ⟨A, ha, he⟩

end Rank

/- W5 (2) per eigenvalue of total degree j, before counting multiplicities. -/

theorem shell_scale {ρ q : ℝ} (h : ρ * (1 - q) = 1 + q) (D j : ℕ) :
    ρ ^ D * ((1 - q) ^ D * q ^ j) ^ 2 =
      (1 - q ^ 2) ^ D * q ^ (2 * j) := by
  have hρ : ρ * (1 - q) ^ 2 = 1 - q ^ 2 := by
    rw [sq, ← mul_assoc, h]
    ring
  rw [mul_pow, ← pow_mul (1 - q) D 2, Nat.mul_comm D 2,
    pow_mul (1 - q) 2 D, ← mul_assoc, ← mul_pow, hρ,
    ← pow_mul q j 2, Nat.mul_comm j 2]

theorem finite_shell_scale (s : Finset ℕ) (mult : ℕ → ℕ)
    {ρ q : ℝ} (h : ρ * (1 - q) = 1 + q) (D : ℕ) :
    ρ ^ D * (∑ j ∈ s, (mult j : ℝ) * ((1 - q) ^ D * q ^ j) ^ 2) =
      (1 - q ^ 2) ^ D *
        ∑ j ∈ s, (mult j : ℝ) * q ^ (2 * j) := by
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  calc
    _ = (mult j : ℝ) * (ρ ^ D * ((1 - q) ^ D * q ^ j) ^ 2) := by ring
    _ = _ := by rw [shell_scale h D j]; ring

/- Exact inverse hyperbolic sine identity. -/

theorem exponent_identity {S : ℝ} (hS : 0 < S) :
    4 * Real.arsinh (1 / √(2 * S)) =
      2 * Real.log ((√(1 + 2 * S) + 1) / (√(1 + 2 * S) - 1)) := by
  let r := √(1 + 2 * S)
  have hr : 1 < r := Real.lt_sqrt_of_sq_lt (by linarith)
  have hm : (r + 1) * (r - 1) = 2 * S := by
    have hsq : r ^ 2 = 1 + 2 * S := Real.sq_sqrt (by positivity)
    nlinarith only [hsq]
  have hs : √(1 + (1 / √(2 * S)) ^ 2) = r / √(2 * S) := by
    dsimp [r]
    rw [← Real.sqrt_div (by positivity : (0 : ℝ) ≤ 1 + 2 * S),
      div_pow, one_pow, Real.sq_sqrt (by positivity)]
    congr 1
    field_simp; ring
  have hq : (r + 1) / (r - 1) = (1 / √(2 * S) + r / √(2 * S)) ^ 2 := by
    rw [← add_div, div_pow, Real.sq_sqrt (by positivity),
      div_eq_div_iff (sub_ne_zero.mpr hr.ne') (by positivity)]
    calc
      (r + 1) * (2 * S) = (r + 1) * ((r + 1) * (r - 1)) := by rw [hm]
      _ = _ := by ring
  change 4 * Real.arsinh (1 / √(2 * S)) =
    2 * Real.log ((r + 1) / (r - 1))
  rw [Real.arsinh, hs, hq, Real.log_pow, Nat.cast_ofNat]
  ring

/- The derivative at zero gives arsinh(t)/t → 1 from the right. -/

theorem exponent_limit :
    Tendsto (fun S : ℝ => √S * 4 * Real.arsinh (1 / √(2 * S)))
      atTop (𝓝 (2 * √2)) := by
  have hd : Tendsto (fun x : ℝ => x⁻¹ * Real.arsinh x)
      (𝓝[>] 0) (𝓝 1) := by
    simpa [smul_eq_mul] using
      (Real.hasDerivAt_arsinh 0).tendsto_slope_zero_right
  have ht : Tendsto (fun S : ℝ => √(2 * S)) atTop atTop := by
    refine tendsto_atTop.2 fun a => ?_
    filter_upwards [eventually_ge_atTop (a ^ 2)] with S hS
    exact Real.le_sqrt_of_sq_le (by linarith [sq_nonneg a])
  have hi : Tendsto (fun S : ℝ => (√(2 * S))⁻¹) atTop (𝓝[>] 0) :=
    tendsto_inv_atTop_nhdsGT_zero.comp ht
  have hl : Tendsto (fun S : ℝ =>
      2 * √2 * (√(2 * S) * Real.arsinh ((√(2 * S))⁻¹)))
      atTop (𝓝 (2 * √2)) := by
    simpa only [Function.comp_def, inv_inv, mul_one] using
      (hd.comp hi).const_mul (2 * √2)
  refine hl.congr' (Eventually.of_forall fun S => ?_)
  have hscale : 2 * √2 * √(2 * S) = √S * 4 := by
    rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)]
    calc
      _ = 2 * (√2) ^ 2 * √S := by ring
      _ = _ := by
        rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
        ring
  simp only [← mul_assoc, hscale, one_div]

/- Finite expectation algebra for the Gaussian capacity gap.
   The index runs over joint outcomes.
   lf is the output log density.
   c is the unit-noise log normalizer.
   x2, z2, y2 are the input, noise and output squared norms.
   hz and hy encode unit noise variance and the zero mean cross term. -/

theorem capacity_gap {ι : Type*} (s : Finset ι)
    (w lf x2 z2 y2 : ι → ℝ) (c D S : ℝ) (hS : 0 < S)
    (hw : ∑ i ∈ s, w i = 1)
    (hz : ∑ i ∈ s, w i * z2 i = D)
    (hy : ∑ i ∈ s, w i * y2 i = (∑ i ∈ s, w i * x2 i) + D) :
    let T := 1 + S
    let kl := ∑ i ∈ s, w i *
      (lf i - (c - D / 2 * Real.log T - y2 i / (2 * T)))
    let info := ∑ i ∈ s, w i * (c - z2 i / 2 - lf i)
    kl + (D * S - (∑ i ∈ s, w i * x2 i)) / (2 * T) =
      D / 2 * Real.log T - info := by
  intro T kl info
  have h : kl + info = D / 2 * Real.log T -
      (D * S - (∑ i ∈ s, w i * x2 i)) / (2 * T) := by
    dsimp only [kl, info]
    rw [← Finset.sum_add_distrib]
    calc
      _ = ∑ i ∈ s, (w i * (D / 2 * Real.log T) +
            w i * y2 i / (2 * T) - w i * z2 i / 2) := by
        exact Finset.sum_congr rfl fun i _ => by ring
      _ = _ := by
        rw [Finset.sum_sub_distrib, Finset.sum_add_distrib,
          ← Finset.sum_mul, ← Finset.sum_div, ← Finset.sum_div, hw, hy, hz]
        dsimp [T]
        have ht : 0 < 1 + S := by positivity
        field_simp [ht.ne']; ring
  linarith only [h]

end Complex22RankConverse
