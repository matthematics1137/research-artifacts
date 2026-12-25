-- Stealth2D10Cert.lean
-- DRAFT — UNCOMPILED pending desktop lake build.

import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.List.OfFn
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real Finset
open scoped BigOperators

namespace Complex22StealthCert

/- Shared integer sums and binary Krawtchouk polynomials. -/

def isum (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n + 1 => isum f n + f n

theorem isum_eq (f : ℕ → ℤ) (n : ℕ) :
    isum f n = ∑ j ∈ Finset.range n, f j := by
  induction n with
  | zero => simp [isum]
  | succ n ih =>
    rw [isum, ih, Finset.sum_range_succ]

def K (n r j : ℕ) : ℤ :=
  isum (fun i =>
    (-1 : ℤ) ^ i *
      (Nat.fast_choose j i : ℤ) *
      (Nat.fast_choose (n - j) (r - i) : ℤ)) (r + 1)

theorem K_eq (n r j : ℕ) :
    K n r j =
      ∑ i ∈ Finset.range (r + 1),
        (-1 : ℤ) ^ i * (j.choose i : ℤ) *
          ((n - j).choose (r - i) : ℤ) := by
  unfold K
  rw [isum_eq, Nat.choose_eq_fast_choose]

/- Bernoulli interpolation.
   The offset j counts failures that have already occurred. -/

def bern (V : ℕ → ℤ) : List ℝ → ℕ → ℝ
  | [], j => (V j : ℝ)
  | x :: xs, j =>
      x * bern V xs j + (1 - x) * bern V xs (j + 1)

def Cube (l : List ℝ) : Prop :=
  ∀ x ∈ l, x ∈ Set.Icc (0 : ℝ) 1

theorem cube_cons (x : ℝ) (l : List ℝ) :
    Cube (x :: l) ↔ x ∈ Set.Icc (0 : ℝ) 1 ∧ Cube l := by
  exact List.forall_mem_cons

theorem bern_perm (V : ℕ → ℤ) {l r : List ℝ}
    (h : l.Perm r) (j : ℕ) :
    bern V l j = bern V r j := by
  induction h generalizing j with
  | nil => rfl
  | cons a h ih =>
    simp only [bern, ih]
  | swap a b l =>
    simp only [bern]
    ring
  | trans h₁ h₂ ih₁ ih₂ =>
    exact (ih₁ j).trans (ih₂ j)

theorem bern_ones (V : ℕ → ℤ) (m : ℕ)
    (l : List ℝ) (j : ℕ) :
    bern V (List.replicate m 1 ++ l) j = bern V l j := by
  induction m with
  | zero => simp
  | succ m ih =>
    simp [List.replicate_succ, bern, ih]

theorem bern_all_ones (V : ℕ → ℤ) (m j : ℕ) :
    bern V (List.replicate m 1) j = (V j : ℝ) := by
  simpa [bern] using bern_ones V m [] j

theorem bern_bounds (V : ℕ → ℤ) (l : List ℝ)
    (j : ℕ) (lo hi : ℝ) (hc : Cube l)
    (hv : ∀ i, j ≤ i → i ≤ j + l.length →
      lo ≤ (V i : ℝ) ∧ (V i : ℝ) ≤ hi) :
    lo ≤ bern V l j ∧ bern V l j ≤ hi := by
  induction l generalizing j with
  | nil =>
    simpa [bern] using hv j le_rfl (by simp)
  | cons x l ih =>
    obtain ⟨hx, hl⟩ := (cube_cons x l).mp hc
    have h₀ := ih j hl (fun i h₁ h₂ =>
      hv i h₁ (by simp only [List.length_cons]; omega))
    have h₁ := ih (j + 1) hl (fun i h₁ h₂ =>
      hv i (by omega) (by simp only [List.length_cons]; omega))
    rw [bern]
    constructor
    · nlinarith [mul_le_mul_of_nonneg_left h₀.1 hx.1,
        mul_le_mul_of_nonneg_left h₁.1 (sub_nonneg.mpr hx.2)]
    · nlinarith [mul_le_mul_of_nonneg_left h₀.2 hx.1,
        mul_le_mul_of_nonneg_left h₁.2 (sub_nonneg.mpr hx.2)]

/- Continuity on a finite cube. -/

theorem continuous_bern (V : ℕ → ℤ) (n j : ℕ) :
    Continuous (fun x : Fin n → ℝ => bern V (List.ofFn x) j) := by
  induction n generalizing j with
  | zero =>
    simp only [List.ofFn_zero, bern]
    exact continuous_const
  | succ n ih =>
    have ht : Continuous
        (fun x : Fin (n + 1) → ℝ => fun i : Fin n => x i.succ) :=
      continuous_pi fun i => continuous_apply i.succ
    simp only [List.ofFn_succ, bern]
    exact ((continuous_apply 0).mul ((ih j).comp ht)).add
      ((continuous_const.sub (continuous_apply 0)).mul
        ((ih (j + 1)).comp ht))

theorem continuous_list_prod (n : ℕ) :
    Continuous (fun x : Fin n → ℝ => (List.ofFn x).prod) := by
  simp only [List.prod_ofFn]
  exact continuous_finset_prod _ fun i _ => continuous_apply i

theorem continuous_list_sum (n : ℕ) :
    Continuous (fun x : Fin n → ℝ => (List.ofFn x).sum) := by
  simp only [List.sum_ofFn]
  exact continuous_finset_sum _ fun i _ => continuous_apply i

/- Pick a fixed-product minimizer maximizing the coordinate sum. -/

def Best (J : List ℝ → ℝ) (l : List ℝ) : Prop :=
  ∀ r : List ℝ, Cube r → r.length = l.length → r.prod = l.prod →
    J l ≤ J r ∧ (J r ≤ J l → r.sum ≤ l.sum)

theorem pick_best (J : List ℝ → ℝ)
    (hJ : ∀ n : ℕ,
      Continuous (fun x : Fin n → ℝ => J (List.ofFn x)))
    (l : List ℝ) (hl : Cube l) :
    ∃ r : List ℝ, Cube r ∧ r.length = l.length ∧
      r.prod = l.prod ∧ Best J r := by
  let S : Set (Fin l.length → ℝ) :=
    Set.Icc 0 1 ∩ {x | (List.ofFn x).prod = l.prod}
  have hS : IsCompact S :=
    isCompact_Icc.inter_right
      (isClosed_eq (continuous_list_prod l.length) continuous_const)
  have hc (x : Fin l.length → ℝ) :
      Cube (List.ofFn x) ↔ x ∈ Set.Icc (0 : Fin l.length → ℝ) 1 := by
    unfold Cube
    rw [List.forall_mem_ofFn_iff]
    constructor
    · intro h
      exact ⟨fun i => (h i).1, fun i => (h i).2⟩
    · intro h i
      exact ⟨h.1 i, h.2 i⟩
  have hne : S.Nonempty := by
    refine ⟨l.get, (hc _).mp ?_, ?_⟩
    · simpa using hl
    · simp
  obtain ⟨x, hx, hmin⟩ :=
    hS.exists_isMinOn hne (hJ l.length).continuousOn
  let T : Set (Fin l.length → ℝ) :=
    S ∩ {z | J (List.ofFn z) = J (List.ofFn x)}
  have hT : IsCompact T :=
    hS.inter_right (isClosed_eq (hJ l.length) continuous_const)
  obtain ⟨y, hy, hmax⟩ :=
    hT.exists_isMaxOn ⟨x, hx, rfl⟩
      (continuous_list_sum l.length).continuousOn
  have hyJ : J (List.ofFn y) = J (List.ofFn x) := hy.2
  have hyp : (List.ofFn y).prod = l.prod := hy.1.2
  refine ⟨List.ofFn y, (hc y).mpr hy.1.1, by simp, hyp, ?_⟩
  intro r hr hlen hp
  have he : r.length = l.length := by simpa using hlen
  have hex : ∃ z : Fin l.length → ℝ, List.ofFn z = r := by
    rw [← he]
    exact ⟨r.get, List.ofFn_get r⟩
  obtain ⟨z, rfl⟩ := hex
  have hz : z ∈ S :=
    ⟨(hc z).mp hr, hp.trans hyp⟩
  have hlow : J (List.ofFn x) ≤ J (List.ofFn z) :=
    isMinOn_iff.mp hmin z hz
  refine ⟨hyJ.le.trans hlow, ?_⟩
  intro h
  have hzT : z ∈ T :=
    ⟨hz, le_antisymm (h.trans hyJ.le) hlow⟩
  exact isMaxOn_iff.mp hmax z hzT

/- General objective. Taking U = 0 gives the linear certificate.
   Taking U > 0 gives the companion-kernel certificate. -/

def obj (V W : ℕ → ℤ) (L U c d : ℝ)
    (l : List ℝ) : ℝ :=
  L * (bern V l 0 - c) - U * (bern W l 0 - d) ^ 2

theorem obj_perm (V W : ℕ → ℤ) (L U c d : ℝ)
    {l r : List ℝ} (h : l.Perm r) :
    obj V W L U c d l = obj V W L U c d r := by
  unfold obj
  rw [bern_perm V h, bern_perm W h]

theorem bern_pair (V : ℕ → ℤ) (l : List ℝ)
    (a b x y : ℝ) (h : x * y = a * b) :
    bern V (x :: y :: l) 0 =
      bern V (a :: b :: l) 0 +
      (bern V l 1 - bern V l 2) * (x + y - (a + b)) := by
  simp only [bern, zero_add, Nat.reduceAdd]
  linear_combination
    (bern V l 0 - 2 * bern V l 1 + bern V l 2) * h

-- At fixed product the objective lies below its tangent in x+y.
theorem obj_pair (V W : ℕ → ℤ) (L U c d : ℝ)
    (hU : 0 ≤ U) (l : List ℝ) (a b : ℝ) :
    ∃ D : ℝ, ∀ x y : ℝ, x * y = a * b →
      obj V W L U c d (x :: y :: l) ≤
        obj V W L U c d (a :: b :: l) +
          D * (x + y - (a + b)) := by
  let A := bern V l 1 - bern V l 2
  let B := bern W l 1 - bern W l 2
  let G := bern W (a :: b :: l) 0 - d
  refine ⟨L * A - 2 * U * G * B, ?_⟩
  intro x y hp
  have he :
      obj V W L U c d (x :: y :: l) =
        obj V W L U c d (a :: b :: l) +
          (L * A - 2 * U * G * B) * (x + y - (a + b)) -
            U * (B * (x + y - (a + b))) ^ 2 := by
    unfold obj
    rw [bern_pair V l a b x y hp, bern_pair W l a b x y hp]
    dsimp [A, B, G]
    ring
  rw [he]
  exact sub_le_self _ (mul_nonneg hU (sq_nonneg _))

/- The endpoint argument works even when a*b = 0. -/

theorem best_pair_equal (V W : ℕ → ℤ) (L U c d : ℝ)
    (hU : 0 ≤ U) (l : List ℝ) (a b : ℝ)
    (ha : a ∈ Set.Icc (0 : ℝ) 1)
    (hb : b ∈ Set.Icc (0 : ℝ) 1)
    (ha1 : a ≠ 1) (hb1 : b ≠ 1)
    (ht : ∀ x y : ℝ,
      x ∈ Set.Icc (0 : ℝ) 1 →
      y ∈ Set.Icc (0 : ℝ) 1 →
      x * y = a * b →
      obj V W L U c d (a :: b :: l) ≤
        obj V W L U c d (x :: y :: l) ∧
      (obj V W L U c d (x :: y :: l) ≤
        obj V W L U c d (a :: b :: l) → x + y ≤ a + b)) :
    a = b := by
  by_contra hab
  have hp : 0 ≤ a * b := mul_nonneg ha.1 hb.1
  have hp1 : a * b ≤ 1 := by
    exact (mul_le_mul ha.2 hb.2 hb.1 zero_le_one).trans
      (by norm_num)
  obtain ⟨D, hD⟩ := obj_pair V W L U c d hU l a b
  rcases lt_or_ge 0 D with hpos | hneg
  · let r := Real.sqrt (a * b)
    have hr : 0 ≤ r := Real.sqrt_nonneg _
    have hr1 : r ≤ 1 :=
      (Real.sqrt_le_iff).mpr ⟨zero_le_one, by simpa using hp1⟩
    have hrs : r ^ 2 = a * b := Real.sq_sqrt hp
    have hrp : r * r = a * b := by simpa [sq] using hrs
    have hlt : r + r < a + b := by
      apply lt_of_not_ge
      intro h
      have hsq := pow_le_pow_left₀ (add_nonneg ha.1 hb.1) h 2
      nlinarith only [hsq, hrs, sq_pos_of_ne_zero (sub_ne_zero.mpr hab)]
    have hlow := (ht r r ⟨hr, hr1⟩ ⟨hr, hr1⟩ hrp).1
    have hhigh := hD r r hrp
    have hstrict := mul_neg_of_pos_of_neg hpos (sub_neg.mpr hlt)
    linarith
  · have haa : 0 < 1 - a := sub_pos.mpr (lt_of_le_of_ne ha.2 ha1)
    have hbb : 0 < 1 - b := sub_pos.mpr (lt_of_le_of_ne hb.2 hb1)
    have hlt : a + b < 1 + a * b := by
      nlinarith [mul_pos haa hbb]
    have he : (1 : ℝ) * (a * b) = a * b := one_mul _
    have hhigh := hD 1 (a * b) he
    have hstep := mul_nonpos_of_nonpos_of_nonneg hneg
      (sub_nonneg.mpr hlt.le)
    have hcost :
        obj V W L U c d (1 :: (a * b) :: l) ≤
          obj V W L U c d (a :: b :: l) := by
      linarith
    have hsum := (ht 1 (a * b) ⟨zero_le_one, le_rfl⟩
      ⟨hp, hp1⟩ he).2 hcost
    exact (not_le_of_gt hlt) hsum

theorem two_value_shape (l : List ℝ) (a : ℝ)
    (h : ∀ z ∈ l, z = a ∨ z = 1) :
    ∃ k m : ℕ,
      l.Perm (List.replicate m 1 ++ List.replicate k a) := by
  induction l with
  | nil => exact ⟨0, 0, List.Perm.refl _⟩
  | cons z l ih =>
    obtain ⟨k, m, hp⟩ := ih (fun t ht => h t (List.mem_cons_of_mem _ ht))
    rcases h z (by simp) with e | e
    · subst z
      refine ⟨k + 1, m, ?_⟩
      rw [List.replicate_succ]
      exact (hp.cons a).trans List.perm_middle.symm
    · subst z
      refine ⟨k, m + 1, ?_⟩
      rw [List.replicate_succ, List.cons_append]
      exact hp.cons 1

set_option maxHeartbeats 1000000 in
theorem fixed_product_smoothing
    (V W : ℕ → ℤ) (L U c d : ℝ) (hU : 0 ≤ U)
    (l : List ℝ) (hl : Cube l) :
    ∃ k m : ℕ, ∃ y : ℝ,
      0 ≤ y ∧ y ≤ 1 ∧ k + m = l.length ∧
      (y ^ k) ^ 2 = l.prod ∧
      (∀ r : List ℝ, Cube r → r.length = l.length →
        r.prod = l.prod →
        obj V W L U c d (List.replicate k (y ^ 2)) ≤
          obj V W L U c d r) := by
  classical
  let J := obj V W L U c d
  have hJ : ∀ n : ℕ,
      Continuous (fun x : Fin n → ℝ => J (List.ofFn x)) := by
    intro n
    exact (continuous_const.mul
      ((continuous_bern V n 0).sub continuous_const)).sub
      (continuous_const.mul
        (((continuous_bern W n 0).sub continuous_const).pow 2))
  obtain ⟨r, hr, hlen, hprod, hbest⟩ := pick_best J hJ l hl
  have hu : ∀ a ∈ r, ∀ b ∈ r, a ≠ 1 → b ≠ 1 → a = b := by
    intro a ha b hb ha1 hb1
    by_cases hab : a = b
    · exact hab
    have p₁ := List.perm_cons_erase ha
    have hber : b ∈ r.erase a := by
      have ht := p₁.mem_iff.mp hb
      exact (List.mem_cons.mp ht).resolve_left (Ne.symm hab)
    have p₂ := List.perm_cons_erase hber
    let t := (r.erase a).erase b
    have p : r.Perm (a :: b :: t) := p₁.trans (p₂.cons a)
    have htc : Cube t := by
      intro z hz
      exact hr z (p.mem_iff.mpr (by simp [hz]))
    have hjp : J r = J (a :: b :: t) :=
      obj_perm V W L U c d p
    have hsp : r.sum = (a :: b :: t).sum := p.sum_eq
    apply best_pair_equal V W L U c d hU t a b
      (hr a ha) (hr b hb) ha1 hb1
    intro x y hx hy hxy
    have hc : Cube (x :: y :: t) :=
      (cube_cons _ _).mpr ⟨hx, (cube_cons _ _).mpr ⟨hy, htc⟩⟩
    have he : (x :: y :: t).length = r.length := by
      rw [p.length_eq]
      rfl
    have he' : (x :: y :: t).prod = r.prod := by
      rw [p.prod_eq]
      simp only [List.prod_cons, ← mul_assoc, hxy]
    have h := hbest _ hc he he'
    rw [hjp, hsp] at h
    refine ⟨h.1, ?_⟩
    intro hlow
    have hs := h.2 hlow
    simp only [List.sum_cons] at hs
    linarith
  have hex : ∃ a : ℝ, a ∈ Set.Icc (0 : ℝ) 1 ∧
      ∀ z ∈ r, z = a ∨ z = 1 := by
    by_cases h : ∃ a ∈ r, a ≠ 1
    · obtain ⟨a, ha, ha1⟩ := h
      refine ⟨a, hr a ha, ?_⟩
      intro z hz
      by_cases hz1 : z = 1
      · exact Or.inr hz1
      · exact Or.inl (hu z hz a ha hz1 ha1)
    · refine ⟨1, ⟨zero_le_one, le_rfl⟩, ?_⟩
      intro z hz
      right
      by_contra hn
      exact h ⟨z, hz, hn⟩
  obtain ⟨a, ha, ha'⟩ := hex
  obtain ⟨k, m, hp⟩ := two_value_shape r a ha'
  let y := Real.sqrt a
  have hy : 0 ≤ y := Real.sqrt_nonneg _
  have hy1 : y ≤ 1 :=
    Real.sqrt_le_iff.mpr ⟨zero_le_one, by simpa using ha.2⟩
  have hys : y ^ 2 = a := Real.sq_sqrt ha.1
  refine ⟨k, m, y, hy, hy1, ?_, ?_, ?_⟩
  · have he := hp.length_eq
    simp only [List.length_append, List.length_replicate] at he
    omega
  · rw [← hprod, hp.prod_eq, List.prod_append,
      List.prod_replicate, List.prod_replicate, one_pow, one_mul]
    rw [← pow_mul, Nat.mul_comm, pow_mul, hys]
  · intro s hs hslen hsprod
    have hlow := (hbest s hs (hslen.trans hlen.symm)
      (hsprod.trans hprod.symm)).1
    change obj V W L U c d r ≤ obj V W L U c d s at hlow
    rw [obj_perm V W L U c d hp] at hlow
    rw [hys]
    simpa only [obj, bern_ones] using hlow

/- Explicit binomial evaluation at equal coordinates. -/

def term (V : ℕ → ℤ) (x : ℝ) (k t i : ℕ) : ℝ :=
  (k.choose i : ℝ) * (V (t + i) : ℝ) *
    (1 - x) ^ i * x ^ (k - i)

set_option maxHeartbeats 600000 in
theorem bern_replicate (V : ℕ → ℤ) (x : ℝ) (k t : ℕ) :
    bern V (List.replicate k x) t =
      ∑ i ∈ Finset.range (k + 1), term V x k t i := by
  induction k generalizing t with
  | zero => simp [bern, term]
  | succ k ih =>
    have hm :
        ∀ i ∈ Finset.range (k + 1),
          term V x (k + 1) t (i + 1) =
            (1 - x) * term V x k (t + 1) i +
              x * term V x k t (i + 1) := by
      intro i hi
      have hik := Finset.mem_range.mp hi
      unfold term
      rw [Nat.choose_succ_succ, Nat.cast_add]
      rw [show t + (i + 1) = t + 1 + i by omega]
      rw [show k + 1 - (i + 1) = k - i by omega]
      by_cases h : i = k
      · subst i
        simp only [Nat.choose_succ_self, Nat.cast_zero,
          Nat.sub_self, pow_zero, pow_succ]
        ring
      · rw [show k - i = k - (i + 1) + 1 by omega]
        rw [pow_succ x, pow_succ (1 - x)]
        ring
    have hlast : term V x k t (k + 1) = 0 := by
      simp [term, Nat.choose_succ_self]
    have he :
        (∑ i ∈ Finset.range (k + 1), term V x k t i) =
          (∑ i ∈ Finset.range (k + 1),
            term V x k t (i + 1)) + term V x k t 0 := by
      have h := Finset.sum_range_succ' (term V x k t) (k + 1)
      rw [Finset.sum_range_succ (term V x k t) (k + 1),
        hlast, add_zero] at h
      exact h
    rw [List.replicate_succ, bern, ih, ih]
    rw [Finset.sum_range_succ' (term V x (k + 1) t) (k + 1)]
    rw [Finset.sum_congr rfl hm, Finset.sum_add_distrib,
      ← Finset.mul_sum, ← Finset.mul_sum]
    rw [he]
    have hzero : term V x (k + 1) t 0 = x * term V x k t 0 := by
      simp [term, pow_succ]
      ring
    rw [hzero]
    ring

/- Integer coefficient lists in ascending degree order. -/

abbrev Coeff := List ℤ

def ev (v : ℝ) : Coeff → ℝ
  | [] => 0
  | a :: p => (a : ℝ) + v * ev v p

def plus : Coeff → Coeff → Coeff
  | [], q => q
  | a :: p, [] => a :: p
  | a :: p, b :: q => (a + b) :: plus p q

def scale (a : ℤ) (p : Coeff) : Coeff :=
  p.map (fun x => a * x)

def times : Coeff → Coeff → Coeff
  | [], _ => []
  | a :: p, q => plus (scale a q) (0 :: times p q)

def ppow (p : Coeff) : ℕ → Coeff
  | 0 => [1]
  | n + 1 => times p (ppow p n)

def psum (f : ℕ → Coeff) : ℕ → Coeff
  | 0 => []
  | n + 1 => plus (psum f n) (f n)

def good (p : Coeff) : Bool :=
  p.all (fun a => decide (0 ≤ a))

theorem ev_good (v : ℝ) (hv : 0 ≤ v) (p : Coeff)
    (h : good p = true) : 0 ≤ ev v p := by
  induction p with
  | nil => simp [ev]
  | cons a p ih =>
    have ha : 0 ≤ a ∧ good p = true := by
      simpa [good] using h
    rw [ev]
    exact add_nonneg (Int.cast_nonneg.mpr ha.1)
      (mul_nonneg hv (ih ha.2))

theorem ev_plus (v : ℝ) (p q : Coeff) :
    ev v (plus p q) = ev v p + ev v q := by
  induction p generalizing q with
  | nil => simp [plus, ev]
  | cons a p ih =>
    cases q with
    | nil => simp [plus, ev]
    | cons b q =>
      simp only [plus, ev, Int.cast_add, ih]
      ring

theorem ev_scale (v : ℝ) (a : ℤ) (p : Coeff) :
    ev v (scale a p) = (a : ℝ) * ev v p := by
  induction p with
  | nil => simp [scale, ev]
  | cons b p ih =>
    change ev v (a * b :: scale a p) = _
    rw [ev, ev, ih, Int.cast_mul]
    ring

theorem ev_times (v : ℝ) (p q : Coeff) :
    ev v (times p q) = ev v p * ev v q := by
  induction p with
  | nil => simp [times, ev]
  | cons a p ih =>
    rw [times, ev_plus, ev_scale, ev, ev, ih]
    push_cast
    ring

theorem ev_ppow (v : ℝ) (p : Coeff) (k : ℕ) :
    ev v (ppow p k) = ev v p ^ k := by
  induction k with
  | zero => simp [ppow, ev]
  | succ k ih =>
    rw [ppow, ev_times, ih, pow_succ']
    
theorem ev_psum (v : ℝ) (f : ℕ → Coeff) (k : ℕ) :
    ev v (psum f k) =
      ∑ i ∈ Finset.range k, ev v (f i) := by
  induction k with
  | zero => simp [psum, ev]
  | succ k ih =>
    rw [psum, ev_plus, ih, Finset.sum_range_succ]

/- Homogenized Bernoulli polynomial.
   A and B are the numerator and denominator polynomials. -/

def part (V : ℕ → ℤ) (k : ℕ) (A B : Coeff) (j : ℕ) : Coeff :=
  scale ((Nat.fast_choose k j : ℤ) * V j)
    (times
      (ppow (plus (times B B) (scale (-1) (times A A))) j)
      (ppow (times A A) (k - j)))

def gap (V : ℕ → ℤ) (k : ℕ) (A B : Coeff) : Coeff :=
  plus (psum (part V k A B) (k + 1))
    (scale (-V 0) (ppow (times A B) k))

def P (V : ℕ → ℤ) (k : ℕ) (y : ℝ) : ℝ :=
  bern V (List.replicate k (y ^ 2)) 0 - (V 0 : ℝ) * y ^ k

theorem P_eq (V : ℕ → ℤ) (k : ℕ) (y : ℝ) :
    P V k y =
      (∑ j ∈ Finset.range (k + 1),
        (k.choose j : ℝ) * (V j : ℝ) *
          (1 - y ^ 2) ^ j * (y ^ 2) ^ (k - j)) -
        (V 0 : ℝ) * y ^ k := by
  simp only [P, bern_replicate, term, Nat.zero_add]

theorem P_one (V : ℕ → ℤ) (k : ℕ) :
    P V k 1 = 0 := by
  simp [P, bern_all_ones]

set_option maxHeartbeats 600000 in
theorem ev_gap (V : ℕ → ℤ) (k : ℕ) (A B : Coeff)
    (v y d : ℝ) (ha : ev v A = y * d) (hb : ev v B = d) :
    ev v (gap V k A B) = (d ^ 2) ^ k * P V k y := by
  have haa : ev v (times A A) = d ^ 2 * y ^ 2 := by
    rw [ev_times, ha]
    ring
  have hbb :
      ev v (plus (times B B) (scale (-1) (times A A))) =
        d ^ 2 * (1 - y ^ 2) := by
    rw [ev_plus, ev_times, ev_scale, haa, hb]
    push_cast
    ring
  have hab : ev v (times A B) = d ^ 2 * y := by
    rw [ev_times, ha, hb]
    ring
  have hterm (j : ℕ) (hj : j ∈ Finset.range (k + 1)) :
      ev v (part V k A B j) =
        (d ^ 2) ^ k * term V (y ^ 2) k 0 j := by
    have hle : j ≤ k := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
    have he : (d ^ 2) ^ k =
        (d ^ 2) ^ j * (d ^ 2) ^ (k - j) := by
      rw [← pow_add, Nat.add_sub_of_le hle]
    unfold part term
    rw [ev_scale, ev_times, ev_ppow, ev_ppow, hbb, haa]
    rw [← Nat.choose_eq_fast_choose]
    simp only [Int.cast_mul, Int.cast_natCast, Nat.zero_add, mul_pow]
    rw [he]
    ring
  unfold gap P
  rw [ev_plus, ev_psum, Finset.sum_congr rfl hterm,
    ← Finset.mul_sum, ev_scale, ev_ppow, hab, bern_replicate]
  rw [Int.cast_neg, mul_pow]
  ring

/- Weighted pair averages and the diagonal argument. -/

section Average

variable {ι : Type*} [Fintype ι]

def av (w : ι → ℝ) (f : ι → ι → ℝ) : ℝ :=
  ∑ i, ∑ j, w i * w j * f i j

theorem av_add (w : ι → ℝ) (f g : ι → ι → ℝ) :
    av w (fun i j => f i j + g i j) = av w f + av w g := by
  simp only [av, mul_add, Finset.sum_add_distrib]

theorem av_sub (w : ι → ℝ) (f g : ι → ι → ℝ) :
    av w (fun i j => f i j - g i j) = av w f - av w g := by
  simp only [av, mul_sub, Finset.sum_sub_distrib]

theorem av_mul (w : ι → ℝ) (a : ℝ) (f : ι → ι → ℝ) :
    av w (fun i j => a * f i j) = a * av w f := by
  unfold av
  simp only [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => by ring

theorem av_const (w : ι → ℝ) (hw : ∑ i, w i = 1) (a : ℝ) :
    av w (fun _ _ => a) = a := by
  unfold av
  simp only [← Finset.sum_mul, ← Finset.mul_sum, hw, one_mul, mul_one]

theorem av_mono (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (f g : ι → ι → ℝ) (h : ∀ i j, f i j ≤ g i j) :
    av w f ≤ av w g := by
  exact Finset.sum_le_sum fun i _ =>
    Finset.sum_le_sum fun j _ =>
      mul_le_mul_of_nonneg_left (h i j) (mul_nonneg (hw i) (hw j))

theorem diagonal_bound (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (f : ι → ι → ℝ) (a : ℝ)
    (hf : ∀ i j, 0 ≤ f i j) (hd : ∀ i, f i i = a) :
    a * ∑ i, w i ^ 2 ≤ av w f := by
  classical
  unfold av
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  have h := Finset.single_le_sum
    (s := Finset.univ) (f := fun j => w i * w j * f i j)
    (fun j _ => mul_nonneg (mul_nonneg (hw i) (hw j)) (hf i j))
    (Finset.mem_univ i)
  dsimp only at h
  rw [hd i] at h
  calc
    a * w i ^ 2 = w i * w i * a := by ring
    _ ≤ _ := h

theorem support_bound (w : ι → ℝ) (hw : ∑ i, w i = 1)
    (m : ℕ) (hm : 0 < (m : ℝ))
    (hs : ∑ i, w i ^ 2 ≤ 1 / (m : ℝ)) :
    m ≤ Fintype.card ι := by
  have h := (sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := w)).trans
    (mul_le_mul_of_nonneg_left hs (Nat.cast_nonneg _))
  rw [hw, one_pow, Finset.card_univ, ← mul_div_assoc, mul_one,
    le_div_iff₀ hm, one_mul] at h
  exact_mod_cast h

end Average

/- The trigonometric realization shared by the two certificates. -/

def coords {n : ℕ} (z : Fin n → ℝ) : List ℝ :=
  List.ofFn fun i => Real.cos (Real.pi * z i / 2) ^ 2

def half {n : ℕ} (z : Fin n → ℝ) : ℝ :=
  ∏ i, Real.cos (Real.pi * z i / 2)

theorem coords_length {n : ℕ} (z : Fin n → ℝ) :
    (coords z).length = n := by
  simp [coords]

theorem coords_cube {n : ℕ} (z : Fin n → ℝ) :
    Cube (coords z) := by
  unfold Cube coords
  rw [List.forall_mem_ofFn_iff]
  intro i
  exact ⟨sq_nonneg _, Real.cos_sq_le_one _⟩

theorem coords_prod {n : ℕ} (z : Fin n → ℝ) :
    (coords z).prod = half z ^ 2 := by
  unfold coords half
  rw [List.prod_ofFn, Finset.prod_pow]

theorem coords_cos {n : ℕ} (z : Fin n → ℝ) (i : Fin n) :
    Real.cos (Real.pi * z i / 2) ^ 2 =
      (1 + Real.cos (Real.pi * z i)) / 2 := by
  rw [Real.cos_sq]
  ring_nf

theorem coords_zero (n : ℕ) :
    coords (0 : Fin n → ℝ) = List.replicate n 1 := by
  simp [coords]

theorem half_zero (n : ℕ) :
    half (0 : Fin n → ℝ) = 1 := by
  simp [half]

theorem coords_neg {n : ℕ} (z : Fin n → ℝ) :
    coords (-z) = coords z := by
  simp [coords, mul_neg, neg_div, Real.cos_neg]

theorem half_neg {n : ℕ} (z : Fin n → ℝ) :
    half (-z) = half z := by
  simp [half, mul_neg, neg_div, Real.cos_neg]

def moment {ι : Type*} [Fintype ι] {n : ℕ}
    (w : ι → ℝ) (x : ι → Fin n → ℝ) (r : ℕ) : ℝ :=
  av w (fun i j => bern (K n r) (coords (x i - x j)) 0)

end Complex22StealthCert

namespace Complex22Stealth2D10

open Complex22StealthCert

def b : Fin 11 → ℤ :=
  ![960, 560, 256, 104, 0, 0, 0, 56, 64, 80, 0]

def V (j : ℕ) : ℤ :=
  if h : j < 11 then b ⟨j, h⟩ else 0

theorem V_zero : V 0 = 960 := by decide

set_option maxHeartbeats 500000 in
theorem vertex (j : Fin 11) :
    b j = 40 + 12 * K 10 1 j + 10 * K 10 2 j +
      3 * K 10 3 j - 10 * K 10 10 j := by
  fin_cases j <;> decide +kernel

theorem vertex_nonneg (j : Fin 11) : 0 ≤ b j := by
  fin_cases j <;> decide

theorem vertex_nat (j : ℕ) (hj : j ≤ 10) :
    V j = 40 + 12 * K 10 1 j + 10 * K 10 2 j +
      3 * K 10 3 j - 10 * K 10 10 j := by
  have h : j < 11 := by omega
  rw [V, dif_pos h]
  exact vertex ⟨j, h⟩

/- Each R k i is the complete ascending integer coefficient list.
   The allowed inputs are k = 1,...,10 and i = 0,1.
   k = 0 is also checked to cover the all-ones fiber uniformly. -/

def R (k i : ℕ) : Coeff :=
  gap V k [(i : ℤ), (i : ℤ) + 1] [2, 2]

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem R_checked (k : Fin 11) (i : Fin 2) :
    (R k i).length = 2 * k.val + 1 ∧ good (R k i) = true := by
  fin_cases k <;> fin_cases i <;> decide +kernel

theorem R_coeff_nonneg (k : Fin 11) (i : Fin 2) :
    ∀ a ∈ R k i, 0 ≤ a := by
  have h := (R_checked k i).2
  simpa [good] using h

theorem R_eval (k i : ℕ) (v y : ℝ)
    (he : (i : ℝ) + ((i : ℝ) + 1) * v =
      y * (2 * (1 + v))) :
    ev v (R k i) =
      (2 * (1 + v)) ^ (2 * k) * P V k y := by
  have ha : ev v [(i : ℤ), (i : ℤ) + 1] =
      y * (2 * (1 + v)) := by
    simp only [ev, Int.cast_add, Int.cast_natCast, Int.cast_one,
      mul_zero, add_zero]
    linarith
  have hb : ev v [2, 2] = 2 * (1 + v) := by
    norm_num [ev]
    ring
  unfold R
  rw [ev_gap V k _ _ v y (2 * (1 + v)) ha hb, pow_mul]

theorem R_eval_fraction (k i : ℕ) (v : ℝ) (hv : 0 ≤ v) :
    ev v (R k i) =
      (2 * (1 + v)) ^ (2 * k) *
        P V k (((i : ℝ) + ((i : ℝ) + 1) * v) /
          (2 * (1 + v))) := by
  apply R_eval
  have h : 2 * (1 + v) ≠ 0 := by positivity
  exact (div_mul_cancel₀ _ h).symm

theorem P_nonneg (k : ℕ) (hk : k ≤ 10)
    (y : ℝ) (hy : 0 ≤ y) (hy1 : y ≤ 1) :
    0 ≤ P V k y := by
  have chart (i : Fin 2) (v : ℝ) (hv : 0 ≤ v)
      (he : (i.val : ℝ) + ((i.val : ℝ) + 1) * v =
        y * (2 * (1 + v))) :
      0 ≤ P V k y := by
    have hc := (R_checked ⟨k, by omega⟩ i).2
    have h := ev_good v hv (R k i) hc
    rw [R_eval k i v y he] at h
    exact nonneg_of_mul_nonneg_right h (by positivity)
  by_cases h1 : y = 1
  · subst y
    rw [P_one]
  have hylt : y < 1 := lt_of_le_of_ne hy1 h1
  by_cases hlo : y < 1 / 2
  · have hd : 0 < 1 - 2 * y := by linarith
    refine chart 0 (2 * y / (1 - 2 * y)) (by positivity) ?_
    norm_num
    field_simp [hd.ne']; ring
  · have hd : 0 < 2 - 2 * y := by linarith
    have hd1 : 1 - y ≠ 0 := by linarith
    have hn : 0 ≤ 2 * y - 1 := by linarith
    refine chart 1 ((2 * y - 1) / (2 - 2 * y)) (by positivity) ?_
    norm_num
    field_simp [hd.ne', hd1]; ring

theorem cube_majorant (l : List ℝ) (hl : Cube l)
    (hn : l.length ≤ 10) (h : ℝ) (hh : h ^ 2 = l.prod) :
    960 * |h| ≤ bern V l 0 := by
  obtain ⟨k, m, y, hy, hy1, hlen, hp, hmin⟩ :=
    fixed_product_smoothing V V 1 0 (960 * |h|) 0
      (by norm_num) l hl
  have he : y ^ k = |h| := by
    apply (sq_eq_sq₀ (pow_nonneg hy _) (abs_nonneg h)).mp
    rw [sq_abs, hp, hh]
  have hk : k ≤ 10 := by omega
  have hP := P_nonneg k hk y hy hy1
  unfold P at hP
  rw [V_zero, he] at hP
  push_cast at hP
  have hm := hmin l hl rfl rfl
  simp only [obj, one_mul, zero_mul, sub_zero] at hm
  linarith

def Q (z : Fin 10 → ℝ) : ℝ :=
  bern V (coords z) 0

def F (z : Fin 10 → ℝ) : ℝ :=
  Q z + 960 * half z

theorem Q_majorant (z : Fin 10 → ℝ) :
    960 * |half z| ≤ Q z := by
  exact cube_majorant (coords z) (coords_cube z)
    (coords_length z).le (half z) (coords_prod z).symm

theorem F_nonneg (z : Fin 10 → ℝ) : 0 ≤ F z := by
  unfold F
  linarith [Q_majorant z, neg_le_abs (half z)]

theorem F_zero : F 0 = 1920 := by
  unfold F Q
  rw [coords_zero, half_zero, bern_all_ones, V_zero]
  norm_num

/- The interpolation of the vertex identity gives its moment expansion. -/

set_option maxHeartbeats 600000 in
theorem bern_expansion (l : List ℝ) (j : ℕ)
    (hj : j + l.length ≤ 10) :
    bern V l j =
      40 + 12 * bern (K 10 1) l j +
        10 * bern (K 10 2) l j +
        3 * bern (K 10 3) l j -
        10 * bern (K 10 10) l j := by
  induction l generalizing j with
  | nil =>
    simp only [bern]
    have h := congrArg (fun z : ℤ => (z : ℝ))
      (vertex_nat j (by simpa using hj))
    push_cast at h
    exact h
  | cons x l ih =>
    simp only [List.length_cons] at hj
    have h₀ := ih j (by omega)
    have h₁ := ih (j + 1) (by omega)
    simp only [bern]
    rw [h₀, h₁]
    ring

section Support

variable {ι : Type*} [Fintype ι]

theorem averaged_F (w : ι → ℝ) (x : ι → Fin 10 → ℝ)
    (hw : ∑ i, w i = 1)
    (h1 : moment w x 1 = 0)
    (h2 : moment w x 2 = 0)
    (h3 : moment w x 3 = 0)
    (h10 : 0 ≤ moment w x 10)
    (hh : av w (fun i j => half (x i - x j)) = 0) :
    av w (fun i j => F (x i - x j)) ≤ 40 := by
  have he (i j : ι) :
      F (x i - x j) =
        40 + 12 * bern (K 10 1) (coords (x i - x j)) 0 +
          10 * bern (K 10 2) (coords (x i - x j)) 0 +
          3 * bern (K 10 3) (coords (x i - x j)) 0 -
          10 * bern (K 10 10) (coords (x i - x j)) 0 +
          960 * half (x i - x j) := by
    unfold F Q
    rw [bern_expansion _ _ (by simp [coords_length])]
  have e := congrArg (av w) (funext fun i => funext fun j => he i j)
  simp only [av_add, av_sub, av_mul, av_const w hw] at e
  unfold moment at h1 h2 h3 h10
  linarith only [e, h1, h2, h3, h10, hh]

theorem support48 (w : ι → ℝ) (x : ι → Fin 10 → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (h1 : moment w x 1 = 0)
    (h2 : moment w x 2 = 0)
    (h3 : moment w x 3 = 0)
    (h10 : 0 ≤ moment w x 10)
    (hh : av w (fun i j => half (x i - x j)) = 0) :
    (∑ i, w i ^ 2) ≤ 1 / 48 ∧ 48 ≤ Fintype.card ι := by
  have hlow := diagonal_bound w hw
    (fun i j => F (x i - x j)) 1920
    (fun i j => F_nonneg _) (fun i => by dsimp only; rw [sub_self, F_zero])
  have hhigh := averaged_F w x hs h1 h2 h3 h10 hh
  have h : (∑ i, w i ^ 2) ≤ 1 / 48 := by
    linarith
  exact ⟨h, support_bound w hs 48 (by norm_num) (by norm_num; exact h)⟩

end Support

end Complex22Stealth2D10
