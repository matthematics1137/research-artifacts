import Mathlib.Algebra.Group.AddChar
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Analysis.InnerProductSpace.Orthonormal
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section

open Finset
open scoped BigOperators ComplexConjugate

namespace Complex22Variance

variable {N : ℕ}

def variance (w : Fin N → ℝ) : ℝ :=
  (∑ j, (w j - 1) ^ 2) / (N : ℝ)

theorem variance_nonneg (w : Fin N → ℝ) :
    0 ≤ variance w := by
  unfold variance
  exact div_nonneg
    (sum_nonneg fun _ _ => sq_nonneg _)
    (Nat.cast_nonneg _)

theorem variance_identity
    (w : Fin N → ℝ) (hN : 0 < N)
    (hw : ∑ j, w j = (N : ℝ)) :
    (∑ j, w j ^ 2) / (N : ℝ) = 1 + variance w := by
  have hN' : 0 < (N : ℝ) := by exact_mod_cast hN
  have he :
      ∑ j, (w j - 1) ^ 2 =
        (∑ j, w j ^ 2) - (N : ℝ) := by
    calc
      _ = ∑ j, (w j ^ 2 - 2 * w j + 1) := by
        refine sum_congr rfl ?_
        intro j _
        ring
      _ = _ := by
        rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, hw,
          sum_const, Finset.card_fin, nsmul_eq_mul]
        ring
  unfold variance
  rw [he, sub_div, div_self hN'.ne']
  ring

theorem variance_zero_iff
    (w : Fin N → ℝ) (hN : 0 < N) :
    variance w = 0 ↔ ∀ j, w j = 1 := by
  have hN' : 0 < (N : ℝ) := by exact_mod_cast hN
  constructor
  · intro h
    unfold variance at h
    have hs : ∑ j, (w j - 1) ^ 2 = 0 :=
      (div_eq_zero_iff.mp h).resolve_right hN'.ne'
    intro j
    have hj : (w j - 1) ^ 2 = 0 :=
      (sum_eq_zero_iff_of_nonneg
        (fun i _ => sq_nonneg (w i - 1))).mp hs j (mem_univ j)
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp hj)
  · intro h
    simp [variance, h]

theorem mean_square_ge_one
    (w : Fin N → ℝ) (hN : 0 < N)
    (hw : ∑ j, w j = (N : ℝ)) :
    1 ≤ (∑ j, w j ^ 2) / (N : ℝ) := by
  rw [variance_identity w hN hw]
  linarith only [variance_nonneg w]

theorem mean_square_eq_one_iff
    (w : Fin N → ℝ) (hN : 0 < N)
    (hw : ∑ j, w j = (N : ℝ)) :
    (∑ j, w j ^ 2) / (N : ℝ) = 1 ↔ ∀ j, w j = 1 := by
  rw [variance_identity w hN hw, ← variance_zero_iff w hN]
  constructor
  · intro h
    linarith
  · intro h
    linarith

theorem variance_upper_bound
    (w : Fin N → ℝ) {W Δ : ℝ}
    (hW : 0 < W)
    (h : (1 + variance w) * W ≤ Δ) :
    variance w ≤ Δ / W - 1 := by
  have ht := (le_div_iff₀ hW).mpr h
  linarith only [ht]

theorem variance_bound_equality_iff
    (w : Fin N → ℝ) {W Δ : ℝ}
    (hW : 0 < W) :
    variance w = Δ / W - 1 ↔ (1 + variance w) * W = Δ := by
  rw [eq_sub_iff_add_eq, eq_div_iff hW.ne',
    add_comm (variance w) 1]

theorem weighted_crystallization
    (w : Fin N → ℝ) (hN : 0 < N)
    {W Δ : ℝ} (hW : 0 < W) (he : W = Δ)
    (hb : W ≤ Δ / (1 + variance w)) :
    ∀ j, w j = 1 := by
  have hv := variance_nonneg w
  have hp : 0 < 1 + variance w := by linarith
  have hm := (le_div_iff₀ hp).mp hb
  rw [← he] at hm
  have hzero : variance w = 0 := by
    apply le_antisymm _ hv
    apply le_of_mul_le_mul_left _ hW
    nlinarith only [hm]
  exact (variance_zero_iff w hN).mp hzero

section Periodicity

variable {G : Type*} [AddCommGroup G]

def annihilator (L : AddSubgroup G) :
    AddSubgroup (AddChar G ℂ) where
  carrier := {χ | ∀ x ∈ L, χ x = 1}
  zero_mem' := by
    intro x _
    exact AddChar.zero_apply x
  add_mem' := by
    intro χ ψ hχ hψ x hx
    change ∀ y ∈ L, χ y = 1 at hχ
    change ∀ y ∈ L, ψ y = 1 at hψ
    rw [AddChar.add_apply, hχ x hx, hψ x hx, one_mul]
  neg_mem' := by
    intro χ hχ x hx
    change ∀ y ∈ L, χ y = 1 at hχ
    rw [AddChar.neg_apply, hχ (-x) (L.neg_mem hx)]

variable [Fintype G]

def finiteFourier (p : G → ℝ) (χ : AddChar G ℂ) : ℂ :=
  ∑ x, (p x : ℂ) * χ x

theorem finite_fourier_zero (p : G → ℝ) :
    finiteFourier p 0 = ((∑ x, p x : ℝ) : ℂ) := by
  simp only [finiteFourier, AddChar.zero_apply, mul_one,
    Complex.ofReal_sum]

theorem finite_fourier_periodic
    (L : AddSubgroup G) (p : G → ℝ)
    (hs : ∀ x, x ∉ L → p x = 0)
    (χ η : AddChar G ℂ)
    (hη : η ∈ annihilator L) :
    finiteFourier p (χ + η) = finiteFourier p χ := by
  change ∀ x ∈ L, η x = 1 at hη
  unfold finiteFourier
  refine sum_congr rfl ?_
  intro x _
  by_cases hx : x ∈ L
  · rw [AddChar.add_apply, hη x hx, mul_one]
  · simp [hs x hx]

theorem finite_fourier_annihilator
    (L : AddSubgroup G) (p : G → ℝ)
    (hs : ∀ x, x ∉ L → p x = 0)
    (ht : 0 < ∑ x, p x)
    (η : AddChar G ℂ)
    (hη : η ∈ annihilator L) :
    finiteFourier p η = finiteFourier p 0 ∧
      0 < (finiteFourier p η).re ∧
      finiteFourier p η ≠ 0 := by
  have he := finite_fourier_periodic L p hs 0 η hη
  rw [zero_add] at he
  have hr : 0 < (finiteFourier p η).re := by
    rw [he, finite_fourier_zero, Complex.ofReal_re]
    exact ht
  refine ⟨he, hr, ?_⟩
  intro hz
  rw [hz, Complex.zero_re] at hr
  exact (lt_irrefl (0 : ℝ)) hr

end Periodicity

section Bessel

theorem scaled_bessel
    {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℂ E]
    {k : ℕ} (u : E) (e : Fin k → E)
    {L : ℝ} (hL : 0 < L)
    (hG : ∀ i j, inner ℂ (e i) (e j) =
      if i = j then (L : ℂ) else 0) :
    (∑ i, ‖inner ℂ u (e i)‖ ^ 2) ≤ L * ‖u‖ ^ 2 := by
  let a : ℝ := (Real.sqrt L)⁻¹
  have ha : 0 ≤ a := inv_nonneg.mpr (Real.sqrt_nonneg L)
  have hs : a ^ 2 * L = 1 := by
    dsimp only [a]
    rw [inv_pow, Real.sq_sqrt hL.le, inv_mul_cancel₀ hL.ne']

  let v : Fin k → E := fun i => (a : ℂ) • e i

  have hv : Orthonormal ℂ v := by
    apply orthonormal_iff_ite.mpr
    intro i j
    dsimp only [v]
    rw [inner_smul_left, inner_smul_right, Complex.conj_ofReal, hG]
    by_cases hij : i = j
    · rw [if_pos hij, if_pos hij, ← mul_assoc, ← pow_two,
        ← Complex.ofReal_pow, ← Complex.ofReal_mul, hs,
        Complex.ofReal_one]
    · simp only [if_neg hij, mul_zero]

  calc
    _ = L * ∑ i, ‖inner ℂ (v i) u‖ ^ 2 := by
      rw [mul_sum]
      refine sum_congr rfl ?_
      intro i _
      rw [norm_inner_symm (𝕜 := ℂ) (v i) u]
      dsimp only [v]
      rw [inner_smul_right, norm_mul, mul_pow,
        Complex.norm_of_nonneg ha, ← mul_assoc,
        mul_comm L, hs, one_mul]
    _ ≤ _ :=
      mul_le_mul_of_nonneg_left
        (hv.sum_inner_products_le u (s := univ)) hL.le

end Bessel

section PeriodicMotif

variable {X : Type*} [NormedAddCommGroup X]
  [InnerProductSpace ℝ X]
variable {n k : ℕ}

def phase (x ξ : X) : ℂ :=
  Complex.exp (((-2 * Real.pi * inner ℝ ξ x : ℝ) : ℂ) * Complex.I)

theorem phase_diff (x ξ η : X) :
    phase x η * conj (phase x ξ) = phase x (η - ξ) := by
  unfold phase
  rw [← Complex.exp_conj, map_mul, Complex.conj_ofReal,
    Complex.conj_I, ← Complex.exp_add, inner_sub_left,
    mul_sub, Complex.ofReal_sub, sub_mul, mul_neg, sub_eq_add_neg]

def coeff (w : Fin n → ℝ) (x : Fin n → X) (ξ : X) : ℂ :=
  ∑ i, (w i : ℂ) * phase (x i) ξ

def site (w : Fin n → ℝ) (x : Fin n → X) (ξ : X) :
    EuclideanSpace ℂ (Fin n) :=
  WithLp.toLp 2 fun i => (Real.sqrt (w i) : ℂ) * phase (x i) ξ

theorem site_gram
    {w : Fin n → ℝ} (hw : ∀ i, 0 ≤ w i)
    (x : Fin n → X) (ξ η : X) :
    inner ℂ (site w x ξ) (site w x η) = coeff w x (η - ξ) := by
  rw [PiLp.inner_apply]
  unfold coeff
  refine sum_congr rfl ?_
  intro i _
  rw [RCLike.inner_apply]
  simp only [site, PiLp.toLp_apply, map_mul, Complex.conj_ofReal]
  rw [mul_mul_mul_comm, ← pow_two, ← Complex.ofReal_pow,
    Real.sq_sqrt (hw i), phase_diff]

theorem coeff_zero (w : Fin n → ℝ) (x : Fin n → X) :
    coeff w x 0 = ((∑ i, w i : ℝ) : ℂ) := by
  simp only [coeff, phase, inner_zero_left, mul_zero,
    Complex.ofReal_zero, zero_mul, Complex.exp_zero, mul_one,
    Complex.ofReal_sum]

theorem finite_cluster
    {w : Fin n → ℝ} (hw : ∀ i, 0 ≤ w i)
    (hL : 0 < ∑ i, w i)
    (x : Fin n → X) (ξ : Fin k → X)
    (hz : ∀ i j, i ≠ j → coeff w x (ξ j - ξ i) = 0) :
    (∑ j, ‖coeff w x (ξ j)‖ ^ 2) ≤ ‖coeff w x 0‖ ^ 2 := by
  have hu : ‖site w x 0‖ ^ 2 = ∑ i, w i := by
    rw [norm_sq_eq_re_inner (𝕜 := ℂ), inner_self_re_eq_norm,
      site_gram hw, sub_self, coeff_zero,
      Complex.norm_of_nonneg hL.le]

  have hG : ∀ i j,
      inner ℂ (site w x (ξ i)) (site w x (ξ j)) =
        if i = j then ((∑ a, w a : ℝ) : ℂ) else 0 := by
    intro i j
    rw [site_gram hw]
    by_cases hij : i = j
    · rw [if_pos hij, hij, sub_self, coeff_zero]
    · rw [if_neg hij, hz i j hij]

  have h := scaled_bessel (site w x 0)
    (fun j => site w x (ξ j)) hL hG
  simp only [site_gram hw, sub_zero, hu] at h
  rw [coeff_zero, Complex.norm_of_nonneg hL.le,
    pow_two (∑ i, w i)]
  exact h

theorem stealth_cluster
    {w : Fin n → ℝ} (hw : ∀ i, 0 ≤ w i)
    (hL : 0 < ∑ i, w i)
    (x : Fin n → X) (ξ : Fin k → X)
    (D : AddSubgroup X) (R : ℝ)
    (hin : ∀ j, ξ j ∈ D)
    (hinj : Function.Injective ξ)
    (hd : ∀ i j, i ≠ j → dist (ξ i) (ξ j) < R)
    (hgap : ∀ z ∈ D, z ≠ 0 → ‖z‖ < R → coeff w x z = 0) :
    (∑ j, ‖coeff w x (ξ j)‖ ^ 2) ≤ ‖coeff w x 0‖ ^ 2 := by
  apply finite_cluster hw hL x ξ
  intro i j hij
  apply hgap _ (D.sub_mem (hin j) (hin i))
  · exact sub_ne_zero.mpr (fun e => hij (hinj e.symm))
  · rw [← dist_eq_norm]
    exact hd j i hij.symm

end PeriodicMotif

end Complex22Variance
