import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.Complex.Norm
import Mathlib.Data.Complex.BigOperators
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

noncomputable section
open Finset
open scoped BigOperators

namespace Complex22Collision5

def PhaseGap3 {n N : ℕ}
    (p : Fin N → ℝ)
    (z : Fin N → Fin n → ℂ) : Prop :=
  (∀ r, 0 < p r) ∧
  (∑ r, p r) = 1 ∧
  (∀ r j, ‖z r j‖ = 1) ∧
  ∀ S T : Finset (Fin n),
    S ≠ T →
    (S \ T).card + (T \ S).card ≤ 3 →
    (∑ r, (p r : ℂ) *
      (∏ j ∈ S, z r j) *
      star (∏ j ∈ T, z r j)) = 0

def FiveCoordinateCollisionBound : Prop :=
  ∀ (N : ℕ)
    (p : Fin N → ℝ)
    (z : Fin N → Fin 5 → ℂ),
    PhaseGap3 p z →
    (∑ r, (p r)^2) ≤ 1 / 16

abbrev C := Finset (Fin 5)

def dist5 (A B : C) : ℕ :=
  (A \ B).card + (B \ A).card

-- Each coordinate contributes at most two to the perimeter.
lemma perimeter5 (S T U : C) :
    dist5 S T + dist5 S U + dist5 T U ≤ 10 := by
  have h (A B : C) : (A \ B).card =
      ∑ i : Fin 5, if i ∈ A ∧ i ∉ B then (1 : ℕ) else 0 := by
    rw [← sum_filter,
      show (univ : C).filter (fun i => i ∈ A ∧ i ∉ B) =
        A \ B by ext i; simp]
    simp
  simp only [dist5, h, ← sum_add_distrib]
  calc
    _ ≤ ∑ _ : Fin 5, (2 : ℕ) := by
      refine sum_le_sum fun i _ => ?_
      by_cases a : i ∈ S <;> by_cases b : i ∈ T <;>
        by_cases c : i ∈ U <;> norm_num [a,b,c]
    _ = 10 := by norm_num

variable {R I : Type} [Fintype R]

def D (p : R → ℝ) (f g : R → ℂ) : ℂ :=
  ∑ r, (p r : ℂ) * f r * star (g r)

def K [Fintype I] (g : I → R → ℂ) (r s : R) : ℂ :=
  ∑ i, g i r * star (g i s)

lemma csum (f : R → ℂ) :
    star (∑ r, f r) = ∑ r, star (f r) :=
  map_sum (starRingEnd ℂ) f univ

lemma Dstar (p : R → ℝ) (f g : R → ℂ) :
    star (D p f g) = D p g f := by
  unfold D
  rw [csum]
  refine sum_congr rfl fun r _ => ?_
  rw [star_mul, star_mul, star_star,
      show star (p r : ℂ) = (p r : ℂ) by
        rw [Complex.star_def, Complex.conj_ofReal]]
  ring

-- Weighted finite Bessel inequality by residual subtraction.
lemma rowBessel
    (p : R → ℝ) (hp : ∀ r, 0 < p r)
    (g : I → R → ℂ)
    (hd : ∀ i, D p (g i) (g i) = 1)
    (i : I) (t : Finset I)
    (ho : ∀ j ∈ t, ∀ k ∈ t, j ≠ k →
      D p (g j) (g k) = 0) :
    (∑ j ∈ t,
      (D p (g i) (g j) * D p (g j) (g i)).re) ≤ 1 := by
  classical
  let c j := D p (g i) (g j)
  let v (r : R) := g i r - ∑ j ∈ t, c j * g j r
  have hr (u : R → ℂ) :
      D p v u = D p (g i) u - ∑ j ∈ t, c j * D p (g j) u := by
    simp only [D, v, mul_sub, sub_mul, sum_sub_distrib,
      sum_mul, mul_sum]
    congr 1
    rw [sum_comm]
    exact sum_congr rfl fun _ _ =>
      sum_congr rfl fun _ _ => by ring
  have hz (j : I) (hj : j ∈ t) : D p v (g j) = 0 := by
    rw [hr, sum_eq_single_of_mem j hj]
    · simp only [hd, c, mul_one, sub_self]
    · exact fun k hk hkj => by rw [ho k hk j hj hkj, mul_zero]
  have hs : D p v v = D p (g i) v := by
    have h : (∑ j ∈ t, c j * D p (g j) v) = 0 :=
      sum_eq_zero fun j hj => by
        rw [← Dstar p v (g j), hz j hj, star_zero, mul_zero]
    rw [hr v, h, sub_zero]
  have hn : 0 ≤ (D p v v).re := by
    unfold D
    rw [Complex.re_sum]
    refine sum_nonneg fun r _ => ?_
    rw [mul_assoc, Complex.star_def, Complex.mul_conj,
        ← Complex.ofReal_mul, Complex.ofReal_re]
    exact mul_nonneg (hp r).le (Complex.normSq_nonneg _)
  rw [hs, ← Dstar p v (g i), Complex.star_def,
      Complex.conj_re, hr, hd, Complex.sub_re,
      Complex.one_re, Complex.re_sum] at hn
  exact sub_nonneg.mp hn

-- Exchange the two pairs of finite summation indices.
lemma gramEnergy [Fintype I] (p : R → ℝ) (g : I → R → ℂ) :
    (∑ i, ∑ j,
      (D p (g i) (g j) * D p (g j) (g i)).re) =
    ∑ r, ∑ s, p r * p s * (K g r s * K g s r).re := by
  have flip (f : I → I → R → R → ℂ) :
      (∑ i, ∑ j, ∑ r, ∑ s, f i j r s) =
      ∑ r, ∑ s, ∑ i, ∑ j, f i j r s := by
    have e :
        (∑ x : I × I, ∑ y : R × R, f x.1 x.2 y.1 y.2) =
        ∑ y : R × R, ∑ x : I × I, f x.1 x.2 y.1 y.2 :=
      sum_comm
    simpa only [Fintype.sum_prod_type] using e
  have h (r s : R) :
      p r * p s * (K g r s * K g s r).re =
      (((p r : ℂ) * p s) * (K g r s * K g s r)).re := by
    rw [← Complex.ofReal_mul, Complex.re_ofReal_mul]
  simp only [h, ← Complex.re_sum]
  apply congrArg Complex.re
  simp only [D, K, Finset.sum_mul_sum]
  simp only [mul_sum]
  rw [flip]
  refine sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => ?_
  exact sum_congr rfl fun _ _ =>
    sum_congr rfl fun _ _ => by ring

theorem five_coordinate_collision_bound :
    FiveCoordinateCollisionBound := by
  intro N p z H
  unfold PhaseGap3 at H
  rcases H with ⟨hp, ht, hz, gap⟩
  let g (S : C) (r : Fin N) := ∏ i ∈ S, z r i
  have hc : Fintype.card C = 32 := by
    norm_num [C]
  have hu (S : C) (r : Fin N) :
      g S r * star (g S r) = 1 := by
    have hn : ‖g S r‖ = 1 := by simp [g, Complex.norm_prod, hz]
    rw [Complex.star_def, Complex.mul_conj,
        Complex.normSq_eq_norm_sq, hn]
    norm_num
  have hd (S : C) : D p (g S) (g S) = 1 := by
    simp only [D, mul_assoc, hu, mul_one]
    rw [← Complex.ofReal_sum, ht, Complex.ofReal_one]
  let E (S T : C) :=
    (D p (g S) (g T) * D p (g T) (g S)).re
  have row (S : C) : (∑ T, E S T) ≤ 2 := by
    let t := (univ.erase S).filter fun T => 3 < dist5 S T
    have ho : ∀ T ∈ t, ∀ V ∈ t, T ≠ V →
        D p (g T) (g V) = 0 := by
      intro T hT V hV ne
      apply gap T V ne
      change dist5 T V ≤ 3
      have a : 3 < dist5 S T := (mem_filter.mp hT).2
      have b : 3 < dist5 S V := (mem_filter.mp hV).2
      have c := perimeter5 S T V
      omega
    have hb : (∑ T ∈ t, E S T) ≤ 1 :=
      rowBessel p hp g hd S t ho
    have he : (∑ T ∈ univ.erase S, E S T) =
        ∑ T ∈ t, E S T := by
      symm
      refine sum_subset (filter_subset _ _) fun T hT hn => ?_
      have a : dist5 S T ≤ 3 :=
        le_of_not_gt fun q => hn (mem_filter.mpr ⟨hT, q⟩)
      have b : D p (g S) (g T) = 0 :=
        gap S T (mem_erase.mp hT).1.symm a
      simp [E, b]
    have hss : E S S = 1 := by simp [E, hd]
    rw [← add_sum_erase _ _ (mem_univ S), hss, he]
    linarith only [hb]
  have upper : (∑ S, ∑ T, E S T) ≤ 64 := by
    calc
      _ ≤ ∑ _ : C, (2 : ℝ) := sum_le_sum fun S _ => row S
      _ = 64 := by
        rw [sum_const, card_univ, hc, nsmul_eq_mul]
        norm_num
  have lower : (∑ r, p r ^ 2) * 1024 ≤
      ∑ r, ∑ s, p r * p s * (K g r s * K g s r).re := by
    rw [sum_mul]
    refine sum_le_sum fun r _ => ?_
    have hx : (K g r r * K g r r).re = 1024 := by
      have hh : K g r r = ((32 : ℝ) : ℂ) := by
        simp only [K, hu, sum_const, card_univ, hc, nsmul_eq_mul]
        norm_num
      rw [hh, ← Complex.ofReal_mul, Complex.ofReal_re]
      norm_num
    rw [sq, ← hx]
    refine single_le_sum
      (f := fun s => p r * p s * (K g r s * K g s r).re)
      ?_ (mem_univ r)
    intro s _
    have ha : star (K g r s) = K g s r := by
      simp only [K, csum, star_mul, star_star]
    dsimp only
    rw [← ha, Complex.star_def, Complex.mul_conj,
        Complex.ofReal_re]
    exact mul_nonneg (mul_nonneg (hp r).le (hp s).le)
      (Complex.normSq_nonneg _)
  rw [← gramEnergy] at lower
  have h := lower.trans upper
  linarith only [h]

end Complex22Collision5
end
