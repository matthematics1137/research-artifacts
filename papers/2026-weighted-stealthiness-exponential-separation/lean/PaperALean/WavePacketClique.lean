-- WavePacketClique.lean
-- DRAFT — UNCOMPILED pending desktop lake build.

import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

noncomputable section
open Real Finset
open scoped BigOperators InnerProductSpace

namespace Complex22WavePacketClique

variable {ι E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/- W6 (27). Nonnegative weights suffice.
   For the empty set the conclusion requires M ≥ 0. -/

set_option maxHeartbeats 800000 in
theorem gaussian_center_bound (s : Finset ι) (w : ι → ℝ) (x : ι → E)
    (p : E) {c M : ℝ} (hc : 2 ≤ c) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hM : s.Nonempty ∨ 0 ≤ M)
    (hrow : ∀ i ∈ s,
      (∑ j ∈ s, w j * exp (-π * (c / 2) * ‖x i - x j‖ ^ 2)) ≤ M) :
    (∑ i ∈ s, w i * exp (-π * c * ‖x i - p‖ ^ 2)) ≤ M := by
  let g (i : ι) := exp (-π * c * ‖x i - p‖ ^ 2)
  let u (i : ι) := exp (-π * (c / 2) * ‖x i - p‖ ^ 2)
  let K (i j : ι) := exp (-π * (c / 2) * ‖x i - x j‖ ^ 2)
  let A (i : ι) := w i * g i
  let v (i : ι) := A i • (x i - p)
  let B (i j : ι) := A i * (w j * K i j)
  have hM0 : 0 ≤ M := by
    rcases hM with ⟨i, hi⟩ | h
    · exact le_trans (sum_nonneg fun j hj =>
        mul_nonneg (hw j hj) (exp_pos _).le) (hrow i hi)
    · exact h
  have hu (i : ι) : u i ^ 2 = g i := by
    dsimp only [u, g]
    rw [sq, ← Real.exp_add]
    congr 1
    ring
  have he (i j : ι) :
      g i * g j * exp (π * c * ⟪x i - p, x j - p⟫_ℝ) =
        u i * u j * K i j := by
    dsimp only [g, u, K]
    simp only [← Real.exp_add]
    congr 1
    rw [← sub_sub_sub_cancel_right (x i) (x j) p,
      norm_sub_sq_real (x i - p) (x j - p)]
    ring
  have hp (i : ι) (hi : i ∈ s) (j : ι) (hj : j ∈ s) :
      2 * (A i * A j + π * c * ⟪v i, v j⟫_ℝ) ≤ B i j + B j i := by
    have ht := mul_le_mul_of_nonneg_left
      (Real.add_one_le_exp (π * c * ⟪x i - p, x j - p⟫_ℝ))
      (show 0 ≤ g i * g j from mul_nonneg (exp_pos _).le (exp_pos _).le)
    rw [he i j] at ht
    have hq := mul_nonneg (sq_nonneg (u i - u j))
      (show 0 ≤ K i j from (exp_pos _).le)
    rw [sub_sq, hu i, hu j] at hq
    have hpair :
        2 * (g i * g j + π * c * ⟪x i - p, x j - p⟫_ℝ * g i * g j) ≤
          g i * K i j + g j * K i j := by
      linarith only [ht, hq]
    have hm := mul_le_mul_of_nonneg_left hpair (mul_nonneg (hw i hi) (hw j hj))
    have hk : K j i = K i j := by
      dsimp only [K]
      rw [norm_sub_rev (x j) (x i)]
    simp only [B, v, A, real_inner_smul_left, real_inner_smul_right, hk]
    linarith only [hm]
  have hs := Finset.sum_le_sum (s := s) fun i hi =>
    Finset.sum_le_sum (s := s) (hp i hi)
  have ht : (∑ i ∈ s, ∑ j ∈ s, B j i) = ∑ i ∈ s, ∑ j ∈ s, B i j :=
    Finset.sum_comm
  simp only [sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul,
    ← inner_sum, ← sum_inner] at hs
  rw [ht] at hs
  have hlin : 0 ≤ π * c * ⟪∑ i ∈ s, v i, ∑ i ∈ s, v i⟫_ℝ :=
    mul_nonneg (mul_nonneg Real.pi_pos.le (by linarith)) real_inner_self_nonneg
  have hub : (∑ i ∈ s, ∑ j ∈ s, B i j) ≤ (∑ i ∈ s, A i) * M := by
    rw [Finset.sum_mul]
    refine sum_le_sum fun i hi => ?_
    dsimp only [B]
    rw [← Finset.mul_sum]
    exact mul_le_mul_of_nonneg_left (hrow i hi)
      (mul_nonneg (hw i hi) (exp_pos _).le)
  change (∑ i ∈ s, A i) ≤ M
  by_contra h
  have hlt : M < ∑ i ∈ s, A i := lt_of_not_ge h
  have hm := mul_lt_mul_of_pos_left hlt (lt_of_le_of_lt hM0 hlt)
  linarith only [hs, hlin, hub, hm]

theorem gaussian_center_bound_nonempty
    (s : Finset ι) (hs : s.Nonempty)
    (w : ι → ℝ) (x : ι → E) (p : E)
    {c M : ℝ} (hc : 2 ≤ c) (hw : ∀ i ∈ s, 0 < w i)
    (hrow : ∀ i ∈ s,
      (∑ j ∈ s, w j * exp (-π * (c / 2) * ‖x i - x j‖ ^ 2)) ≤ M) :
    (∑ i ∈ s, w i * exp (-π * c * ‖x i - p‖ ^ 2)) ≤ M :=
  gaussian_center_bound s w x p hc
    (fun i hi => (hw i hi).le) (Or.inl hs) hrow

theorem displacement_identity (x y p : E) :
    ‖x - p‖ ^ 2 + ‖y - p‖ ^ 2 + ‖x - y‖ ^ 2 =
      2 * ‖x - p‖ ^ 2 + 2 * ‖y - p‖ ^ 2 -
        2 * ⟪x - p, y - p⟫_ℝ := by
  rw [← sub_sub_sub_cancel_right x y p,
    norm_sub_sq_real (x - p) (y - p)]
  ring

/- W6 (28) and the prefactor in (31). -/

theorem packet_parameters {a b : ℝ} (ha : 0 < a) (hc : a ^ 2 + b ^ 2 = 1) :
    (1 - b) / a + b / a = 1 / a ∧
    a * (b / a) ^ 2 - 1 / a = -a ∧
    2 * a * ((1 - b) / a) = 2 * (1 - b) := by
  refine ⟨?_, ?_, ?_⟩
  · ring
  · field_simp [ha.ne']
    linarith only [hc]
  · field_simp [ha.ne']

theorem packet_real_exponent {a b : ℝ}
    (ha : 0 < a) (hc : a ^ 2 + b ^ 2 = 1) :
    ((1 - b) / a) / 2 + b * (1 - b) / (2 * a) = a / 2 := by
  field_simp [ha.ne']
  nlinarith only [hc]

theorem packet_ell {a b : ℝ} (ha : 0 < a)
    (hb : 0 ≤ b) (hc : a ^ 2 + b ^ 2 = 1) :
    (1 - b) / a = a / (1 + b) := by
  have hp : 0 < 1 + b := by linarith
  rw [div_eq_div_iff ha.ne' hp.ne']
  nlinarith only [hc]

-- The exponent is divided by π/2.
-- Here u = x - y' and v = y - y'.
theorem packet_exponent {a b : ℝ} (ha : 0 < a) (hc : a ^ 2 + b ^ 2 = 1)
    (u v : E) :
    (((a * (b / a) ^ 2 - 1 / a) * ‖u - v‖ ^ 2 -
      a * ‖u + v‖ ^ 2 : ℝ) : ℂ) +
      Complex.I * ((2 * (a * (b / a)) * ⟪u - v, u + v⟫_ℝ : ℝ) : ℂ) =
    -2 * (((a : ℂ) - Complex.I * b) * ((‖u‖ ^ 2 : ℝ) : ℂ) +
          ((a : ℂ) + Complex.I * b) * ((‖v‖ ^ 2 : ℝ) : ℂ)) := by
  have hr : (a * (b / a) ^ 2 - 1 / a) * ‖u - v‖ ^ 2 -
      a * ‖u + v‖ ^ 2 = -2 * a * (‖u‖ ^ 2 + ‖v‖ ^ 2) := by
    rw [(packet_parameters ha hc).2.1, norm_sub_sq_real, norm_add_sq_real]
    ring
  have hp : ⟪u - v, u + v⟫_ℝ = ‖u‖ ^ 2 - ‖v‖ ^ 2 := by
    simp only [inner_sub_left, inner_add_right, real_inner_self_eq_norm_sq]
    rw [real_inner_comm u v]
    ring
  have hd : a * (b / a) = b := by field_simp [ha.ne']
  rw [hr, hp, hd]
  push_cast
  ring

/- W6 (31). The dyadic exponents allow arbitrary real level indices. -/

theorem dyadic_levels (i j Ni Nj : ℝ) (hi : 0 ≤ Ni) (hj : 0 ≤ Nj) :
    let Mi := (2 : ℝ) ^ (i + 1)
    let Mj := (2 : ℝ) ^ (j + 1)
    Mi ^ (3 / 4 : ℝ) * Ni ^ (1 / 4 : ℝ) *
      Mj ^ (1 / 4 : ℝ) * Nj ^ (3 / 4 : ℝ) =
      (2 : ℝ) ^ (-(j - i) / 2) * (Mi * Ni) ^ (1 / 4 : ℝ) *
        (Mj * Nj) ^ (3 / 4 : ℝ) := by
  intro Mi Mj
  have ht : (0 : ℝ) < 2 := by norm_num
  have hm : Mi ^ (3 / 4 : ℝ) * Mj ^ (1 / 4 : ℝ) =
      (2 : ℝ) ^ (-(j - i) / 2) * Mi ^ (1 / 4 : ℝ) * Mj ^ (3 / 4 : ℝ) := by
    dsimp only [Mi, Mj]
    simp only [← Real.rpow_mul ht.le, ← Real.rpow_add ht]
    congr 1
    ring
  rw [Real.mul_rpow (show 0 ≤ Mi from Real.rpow_nonneg ht.le _) hi,
      Real.mul_rpow (show 0 ≤ Mj from Real.rpow_nonneg ht.le _) hj]
  calc
    _ = (Mi ^ (3 / 4 : ℝ) * Mj ^ (1 / 4 : ℝ)) *
        (Ni ^ (1 / 4 : ℝ) * Nj ^ (3 / 4 : ℝ)) := by ring
    _ = _ := by rw [hm]; ring

theorem dyadic_constant :
    2 * (1 + 2 / (Real.sqrt 2 - 1)) = 6 + 4 * Real.sqrt 2 := by
  have hs := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  have hn : Real.sqrt 2 - 1 ≠ 0 := by
    intro h
    have : Real.sqrt 2 = 1 := by linarith
    rw [this] at hs
    norm_num at hs
  field_simp [hn]
  linarith only [hs]

/- W6 (55). Adj describes the edges of a simple graph.
   The ordered nonedge sum includes every diagonal entry. -/

set_option maxHeartbeats 1200000 in
theorem weighted_clique (s : Finset ι) (Adj : ι → ι → Prop)
    [DecidableRel Adj] (hsym : ∀ i j, Adj i j ↔ Adj j i)
    (hirr : ∀ i, ¬ Adj i i) (ω : ℕ)
    (hω : ∀ t : Finset ι, t ⊆ s →
      (∀ i ∈ t, ∀ j ∈ t, i ≠ j → Adj i j) → t.card ≤ ω)
    (w : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) :
    (∑ i ∈ s, w i) ^ 2 / (ω : ℝ) ≤
      ∑ i ∈ s, ∑ j ∈ s, if Adj i j then 0 else w i * w j := by
  classical
  let K (i j : ι) : ℝ := if Adj i j then 0 else 1
  let R (v : ι → ℝ) (i : ι) := ∑ j ∈ s, v j * K i j
  let Q (u v : ι → ℝ) := ∑ i ∈ s, u i * R v i
  let bad (v : ι → ℝ) := (s ×ˢ s).filter fun p =>
    0 < v p.1 ∧ 0 < v p.2 ∧ p.1 ≠ p.2 ∧ ¬ Adj p.1 p.2
  have hK (i j : ι) : K i j = K j i := by
    dsimp only [K]
    simp only [hsym i j]
  have hK0 (i j : ι) : 0 ≤ K i j := by
    dsimp only [K]
    split <;> norm_num
  have hQ (u v : ι → ℝ) : Q u v = Q v u := by
    simp only [Q, R, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [hK j i]
    ring
  have hdiag (v : ι → ℝ) (hv : ∀ i ∈ s, 0 ≤ v i) :
      (∑ i ∈ s, v i ^ 2) ≤ Q v v := by
    refine sum_le_sum fun i hi => ?_
    have h := Finset.single_le_sum (f := fun j => v j * K i j)
      (fun j hj => mul_nonneg (hv j hj) (hK0 i j)) hi
    have hr : v i ≤ R v i := by simpa [R, K, hirr] using h
    rw [sq]
    exact mul_le_mul_of_nonneg_left hr (hv i hi)
  have hform : (∑ i ∈ s, ∑ j ∈ s, if Adj i j then 0 else w i * w j) =
      Q w w := by
    simp only [Q, R, K, Finset.mul_sum, mul_ite, mul_zero, mul_one]
  rw [hform]
  suffices main : ∀ n : ℕ, ∀ v : ι → ℝ, (∀ i ∈ s, 0 ≤ v i) →
      (bad v).card = n → (∑ i ∈ s, v i) ^ 2 ≤ (ω : ℝ) * Q v v by
    by_cases hz : ω = 0
    · rw [hz, Nat.cast_zero, div_zero]
      exact le_trans (sum_nonneg fun _ _ => sq_nonneg _) (hdiag w hw)
    · exact (div_le_iff₀' (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hz))).mpr
        (main _ w hw rfl)
  intro n
  induction n using Nat.strong_induction_on with | _ n ih
  intro v hv hn
  let t := s.filter fun i => 0 < v i
  have ht : t ⊆ s := filter_subset _ _
  by_cases hcl : ∀ i ∈ t, ∀ j ∈ t, i ≠ j → Adj i j
  · have hmass : (∑ i ∈ t, v i) = ∑ i ∈ s, v i := by
      refine Finset.sum_subset ht fun i hi hn' => ?_
      exact le_antisymm (le_of_not_gt fun hp =>
        hn' (mem_filter.mpr ⟨hi, hp⟩)) (hv i hi)
    have hsq : (∑ i ∈ t, v i ^ 2) ≤ ∑ i ∈ s, v i ^ 2 :=
      sum_le_sum_of_subset_of_nonneg ht fun i _ _ => sq_nonneg _
    rw [← hmass]
    exact le_trans (sq_sum_le_card_mul_sum_sq (s := t) (f := v))
      (mul_le_mul (Nat.cast_le.mpr (hω t ht hcl)) (hsq.trans (hdiag v hv))
        (sum_nonneg fun _ _ => sq_nonneg _) (Nat.cast_nonneg _))
  obtain ⟨a, b, hat, hbt, hab, hne, hle⟩ :
      ∃ a b, a ∈ t ∧ b ∈ t ∧ a ≠ b ∧ ¬ Adj a b ∧ R v a ≤ R v b := by
    push_neg at hcl
    obtain ⟨i, hi, j, hj, hij, h⟩ := hcl
    rcases le_total (R v i) (R v j) with h' | h'
    · exact ⟨i, j, hi, hj, hij, h, h'⟩
    · exact ⟨j, i, hj, hi, Ne.symm hij, fun e => h ((hsym j i).mp e), h'⟩
  obtain ⟨ha, hpa⟩ := mem_filter.mp hat
  obtain ⟨hb, hpb⟩ := mem_filter.mp hbt
  let u (i : ι) := v i + (if i = a then v b else 0) -
    (if i = b then v b else 0)
  have hub : u b = 0 := by simp [u, Ne.symm hab]
  have hu : ∀ i ∈ s, 0 ≤ u i := by
    intro i hi
    by_cases hib : i = b
    · rw [hib, hub]
    by_cases hia : i = a
    · simpa [u, hia, hab] using add_nonneg hpa.le hpb.le
    · simpa [u, hia, hib] using hv i hi
  have hpos : ∀ i, 0 < u i → 0 < v i := by
    intro i hi
    by_cases hia : i = a
    · exact hia.symm ▸ hpa
    by_cases hib : i = b
    · rw [hib, hub] at hi
      exact (lt_irrefl _ hi).elim
    · simpa [u, hia, hib] using hi
  have hlt : (bad u).card < n := by
    rw [← hn]
    apply Finset.card_lt_card
    refine ⟨?_, ?_⟩
    · intro p hp
      obtain ⟨hm, hx, hy, hd, he⟩ := mem_filter.mp hp
      exact mem_filter.mpr ⟨hm, hpos _ hx, hpos _ hy, hd, he⟩
    · intro h
      have hp : (a, b) ∈ bad v := mem_filter.mpr
        ⟨mk_mem_product ha hb, hpa, hpb, hab, hne⟩
      have hbu : 0 < u b := (mem_filter.mp (h hp)).2.2.1
      rw [hub] at hbu
      exact lt_irrefl _ hbu
  have hshift (f : ι → ℝ) :
      (∑ i ∈ s, u i * f i) =
        (∑ i ∈ s, v i * f i) + v b * (f a - f b) := by
    simp only [u, sub_mul, add_mul, ite_mul, zero_mul,
      sum_sub_distrib, sum_add_distrib, sum_ite_eq', if_pos ha, if_pos hb]
    ring
  have hmass : (∑ i ∈ s, u i) = ∑ i ∈ s, v i := by
    simpa using hshift (fun _ => 1)
  have hrev : ¬ Adj b a := fun e => hne ((hsym b a).mp e)
  have hra : R u a = R v a := by
    simpa [R, K, hirr, hne] using hshift (K a)
  have hrb : R u b = R v b := by
    simpa [R, K, hirr, hrev] using hshift (K b)
  have hstep (z : ι → ℝ) :
      Q u z = Q v z + v b * (R z a - R z b) := hshift (R z)
  have hcost : Q u u ≤ Q v v := by
    rw [hstep, hQ v u, hstep, hra, hrb]
    linarith only [mul_nonpos_of_nonneg_of_nonpos hpb.le (sub_nonpos.mpr hle)]
  rw [← hmass]
  exact (ih _ hlt u hu rfl).trans
    (mul_le_mul_of_nonneg_left hcost (Nat.cast_nonneg _))

end Complex22WavePacketClique
