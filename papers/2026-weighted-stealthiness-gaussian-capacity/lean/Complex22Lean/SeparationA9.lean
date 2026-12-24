import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Lattice
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Choose
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Finset ComplexConjugate

namespace Complex22SepA9

abbrev I10 := Fin 10
abbrev Y := I10 → ℤ

def D (y : Y) : ℤ := 10 * (∑ i, y i ^ 2) - (∑ i, y i) ^ 2
def Q (y : Y) : ℝ := (∑ i, (y i : ℝ) ^ 2) - (∑ i, (y i : ℝ)) ^ 2 / 10
def forbidden (y : Y) := 0 < D y ∧ D y < 20

theorem scale (y : Y) : 10 * Q y = (D y : ℝ) := by
  unfold Q D
  push_cast
  ring

theorem radius (y : Y) : forbidden y ↔ 0 < Q y ∧ Q y < Real.sqrt 2 ^ 2 := by
  rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  have h : forbidden y ↔ (0 : ℝ) < D y ∧ (D y : ℝ) < 20 := by
    unfold forbidden
    norm_cast
  rw [h, ← scale]
  constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith

theorem pairs (y : Y) : D y = ∑ i, ∑ j with i < j, (y i - y j)^2 := by
  let f (i j : I10) := if i < j then (y i - y j)^2 else 0
  have h (i j : I10) : (y i - y j)^2 = f i j + f j i := by
    rcases lt_trichotomy i j with a | a | a
    · simp [f, a, not_lt.mpr a.le]
    · subst j
      simp [f]
    · simp [f, a, not_lt.mpr a.le, sub_sq_comm (y i) (y j)]
  have h₁ : (∑ i, ∑ j, (y i - y j)^2) = 2 * D y := by
    simp only [D, sub_sq, sum_add_distrib, sum_sub_distrib, sum_const, card_univ,
      Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat, ← mul_sum, ← sum_mul]
    ring
  have h₂ : (∑ i, ∑ j, f j i) = ∑ i, ∑ j, f i j := sum_comm
  simp only [h, sum_add_distrib] at h₁
  rw [h₂] at h₁
  simp only [sum_filter]
  change D y = ∑ i, ∑ j, f i j
  linarith

theorem range_bound (y : Y) (a b : I10) (hab : 2 ≤ y b - y a) : 20 ≤ D y := by
  let s := ∑ i, y i
  have e : (∑ i, (10 * y i - s)^2) = 10 * D y := by
    simp only [sub_sq, mul_pow, sum_add_distrib, sum_sub_distrib, sum_const,
      card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat, ← mul_sum, ← sum_mul]
    unfold s D
    ring
  have ne : a ≠ b := by rintro rfl; omega
  have t : (∑ i ∈ ({a,b} : Finset I10), (10 * y i - s)^2) ≤
      ∑ i, (10 * y i - s)^2 := sum_le_univ_sum_of_nonneg fun _ => sq_nonneg _
  rw [sum_pair ne, e] at t
  nlinarith only [t, sq_nonneg (10*y a + 10*y b - 2*s),
    mul_self_le_mul_self (by norm_num : (0 : ℤ) ≤ 2) hab]

def bits (s : Finset I10) (i : I10) : ℤ := if i ∈ s then 1 else 0

theorem bitSum (s : Finset I10) : (∑ i, bits s i) = (s.card : ℤ) := by
  unfold bits
  rw [Fintype.sum_ite_mem s (fun _ => (1 : ℤ))]
  simp

theorem bitCost (s : Finset I10) (c : ℤ) :
    D (fun i => bits s i + c) = (s.card : ℤ) * (10 - (s.card : ℤ)) := by
  have e (i : I10) : bits s i ^ 2 = bits s i := by
    unfold bits
    split <;> norm_num
  simp only [D, add_sq, e, sum_add_distrib, sum_const, card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_ofNat, ← sum_mul, ← mul_sum, bitSum]
  ring

def layer (k : ℕ) := powersetCard k (univ : Finset I10)
def shell := (layer 1 ∪ layer 9) ∪ (layer 2 ∪ layer 8)

theorem layers {s : Finset I10} {k : ℕ} : s ∈ layer k ↔ s.card = k := by
  simp [layer]

theorem weights {s : Finset I10} :
    s ∈ shell ↔ (s.card = 1 ∨ s.card = 9) ∨ (s.card = 2 ∨ s.card = 8) := by
  simp only [shell, mem_union, layers]

theorem count : (layer 1 ∪ layer 9).card = 20 ∧
    (layer 2 ∪ layer 8).card = 90 ∧ shell.card = 110 := by
  have d (i j : ℕ) (h : i ≠ j) : Disjoint (layer i) (layer j) :=
    Finset.disjoint_left.mpr fun _ a b => h ((layers.mp a).symm.trans (layers.mp b))
  have a : (layer 1 ∪ layer 9).card = 20 := by
    rw [card_union_of_disjoint (d 1 9 (by decide))]
    simp only [layer, card_powersetCard, card_univ, Fintype.card_fin]
    decide
  have b : (layer 2 ∪ layer 8).card = 90 := by
    rw [card_union_of_disjoint (d 2 8 (by decide))]
    simp only [layer, card_powersetCard, card_univ, Fintype.card_fin]
    decide
  have e : Disjoint (layer 1 ∪ layer 9) (layer 2 ∪ layer 8) := by
    simp only [Finset.disjoint_left, mem_union, layers]
    intro s a b
    omega
  exact ⟨a, b, by rw [shell, card_union_of_disjoint e, a, b]⟩

theorem shortBits (s : Finset I10) (c : ℤ) :
    forbidden (fun i => bits s i + c) ↔ s ∈ shell := by
  rw [forbidden, bitCost, weights]
  have h : s.card ≤ 10 := by simpa [I10] using card_le_univ s
  interval_cases s.card <;> norm_num

theorem classify (y : Y) :
    forbidden y ↔ ∃! s, s ∈ shell ∧ ∃ c : ℤ, y = fun i => bits s i + c := by
  constructor
  · intro hy
    obtain ⟨a, _, ha⟩ := exists_min_image univ y univ_nonempty
    let s := univ.filter fun i => y a < y i
    have e : y = fun i => bits s i + y a := by
      funext i
      have lo := ha i (mem_univ i)
      have hi : y i - y a < 2 := lt_of_not_ge fun h => hy.2.not_ge (range_bound y a i h)
      simp only [bits, s, mem_filter, mem_univ, true_and]
      split <;> omega
    have hs := (shortBits s (y a)).mp ((congrArg forbidden e).mp hy)
    refine ⟨s, ⟨hs, y a, e⟩, ?_⟩
    rintro t ⟨ht, c, he⟩
    have eq := he.symm.trans e
    have sums := congrArg (fun v : Y => ∑ i, v i) eq
    simp only [sum_add_distrib, bitSum, sum_const, card_univ, Fintype.card_fin,
      nsmul_eq_mul, Nat.cast_ofNat] at sums
    rw [weights] at ht hs
    have ec : c = y a := by omega
    ext i
    have h := congrFun eq i
    simp only [bits, ec, add_left_inj] at h
    by_cases u : i ∈ t <;> by_cases v : i ∈ s <;> simp [u, v] at h ⊢
  · rintro ⟨s, ⟨hs, c, rfl⟩, _⟩
    exact (shortBits s c).mpr hs

def root (a b : I10) : Y := fun i => bits {a} i - bits {b} i

theorem rootCost {a b : I10} (h : a ≠ b) : D (root a b) = 20 := by
  have e (i : I10) : root a b i ^ 2 = bits {a} i + bits {b} i := by
    by_cases u : i = a
    · subst i
      simp [root, bits, h]
    · by_cases v : i = b
      · subst i
        simp [root, bits, h.symm]
      · simp [root, bits, u, v]
  unfold D
  simp only [e]
  rw [sum_add_distrib]
  unfold root
  rw [sum_sub_distrib]
  norm_num [bitSum]

abbrev V := I10 → ℝ

def center (y : Y) (i : I10) : ℝ := (y i : ℝ) - (∑ j, (y j : ℝ)) / 10
def lenSq (x : V) := ∑ i, x i ^ 2
def dual (x : V) : Prop :=
  (∑ i, x i) = 0 ∧ ∀ a : Y, (∑ i, a i) = 0 →
    ∃ n : ℤ, (∑ i, (a i : ℝ) * x i) = (n : ℝ)

theorem centerLen (y : Y) : lenSq (center y) = Q y := by
  simp only [lenSq, center, sub_sq, sum_add_distrib, sum_sub_distrib,
    sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat,
    ← sum_mul, ← mul_sum, Q]
  ring

theorem dual_iff (x : V) : dual x ↔ ∃ y : Y, center y = x := by
  constructor
  · rintro ⟨hx, hd⟩
    have dif (j : I10) : ∃ n : ℤ, x j - x 0 = (n : ℝ) := by
      have e : ∑ i, root j 0 i = 0 := by
        unfold root
        rw [sum_sub_distrib, bitSum, bitSum, card_singleton, card_singleton, sub_self]
      obtain ⟨n, hn⟩ := hd _ e
      refine ⟨n, ?_⟩
      have bit (a i : I10) : (bits {a} i : ℝ) = if i = a then 1 else 0 := by
        by_cases h : i = a <;> simp [bits, h]
      simpa [root, bit, sub_mul, sum_sub_distrib, ite_mul] using hn
    choose y hy using dif
    have s : (∑ i, (y i : ℝ)) = -10 * x 0 := by
      simp only [← hy, sum_sub_distrib, hx, sum_const, card_univ, Fintype.card_fin,
        nsmul_eq_mul, Nat.cast_ofNat]
      ring
    refine ⟨y, ?_⟩
    funext j
    rw [center, s, ← hy]
    ring
  · rintro ⟨y, rfl⟩
    constructor
    · simp only [center, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin,
        nsmul_eq_mul, Nat.cast_ofNat]
      ring
    · intro a ha
      refine ⟨∑ i, a i * y i, ?_⟩
      have e : ∑ i, (a i : ℝ) = 0 := by exact_mod_cast ha
      unfold center
      simp only [mul_sub, sum_sub_distrib, ← sum_mul, e, zero_mul, sub_zero]
      simp only [Int.cast_sum, Int.cast_mul]

theorem sameCenter (y w : Y) :
    center y = center w ↔ ∃ c : ℤ, y = fun i => w i + c := by
  constructor
  · intro h
    refine ⟨y 0 - w 0, ?_⟩
    funext i
    have a := congrFun h i
    have b := congrFun h 0
    unfold center at a b
    have e : (y i : ℝ) = (w i : ℝ) + ((y 0 : ℝ) - w 0) := by linarith
    exact_mod_cast e
  · rintro ⟨c, rfl⟩
    funext i
    simp only [center, Int.cast_add, sum_add_distrib, sum_const, card_univ,
      Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat]
    ring

theorem shellBijection : Set.BijOn (fun s => center (bits s)) (↑shell : Set (Finset I10))
    {x | dual x ∧ 0 < lenSq x ∧ lenSq x < Real.sqrt 2 ^ 2} := by
  have f {s : Finset I10} (hs : s ∈ shell) : forbidden (bits s) := by
    simpa using (shortBits s 0).mpr hs
  refine ⟨?_, ?_, ?_⟩
  · intro s hs
    exact ⟨(dual_iff _).mpr ⟨_, rfl⟩, by rw [centerLen]; exact (radius _).mp (f hs)⟩
  · intro s hs t ht eq
    obtain ⟨c, hc⟩ := (sameCenter (bits s) (bits t)).mp eq
    exact ((classify _).mp (f hs)).unique ⟨hs, 0, by simp⟩ ⟨ht, c, hc⟩
  · rintro x ⟨hx, h⟩
    obtain ⟨y, rfl⟩ := (dual_iff x).mp hx
    rw [centerLen] at h
    obtain ⟨s, ⟨hs, c, e⟩, _⟩ := (classify y).mp ((radius y).mpr h)
    exact ⟨s, hs, ((sameCenter y _).mpr ⟨c, e⟩).symm⟩

variable {N : ℕ} {p : Fin N → ℝ} {v : Fin N → ℂ}

theorem unitNe {x : ℂ} (hx : ‖x‖ = 1) : x ≠ 0 := by
  intro h
  simp [h] at hx

theorem unitInv {x : ℂ} (hx : ‖x‖ = 1) : x⁻¹ = conj x := by
  rw [Complex.inv_def, ← Complex.sq_norm, hx]
  simp

def E (p : Fin N → ℝ) (v : Fin N → ℂ) : ℂ := ∑ r, (p r : ℂ) * v r
def B (p : Fin N → ℝ) (v w : Fin N → ℂ) := E p (v * w)

theorem Econst (hp : ∑ r, p r = 1) (x : ℂ) : E p (fun _ => x) = x := by
  rw [E, ← sum_mul, ← Complex.ofReal_sum, hp, Complex.ofReal_one, one_mul]

theorem Econj (h : E p v = 0) : E p (fun r => conj (v r)) = 0 := by
  simpa [E, map_sum] using congrArg (starRingEnd ℂ) h

def avg (p : Fin N → ℝ) : (Fin N → ℂ) →ₗ[ℂ] ℂ where
  toFun := E p
  map_add' x y := by simp [E, mul_add, sum_add_distrib]
  map_smul' c x := by
    change E p (c • x) = c * E p x
    simp only [E, Pi.smul_apply, smul_eq_mul, mul_sum]
    exact sum_congr rfl fun _ _ => mul_left_comm _ _ _

def form (p : Fin N → ℝ) (v : Fin N → ℂ) : (Fin N → ℂ) →ₗ[ℂ] ℂ where
  toFun := B p v
  map_add' x y := by
    change avg p (v * (x + y)) = avg p (v * x) + avg p (v * y)
    rw [mul_add, map_add]
  map_smul' c x := by
    change avg p (v * (c • x)) = c • avg p (v * x)
    rw [mul_smul_comm, map_smul]

def H (p : Fin N → ℝ) := LinearMap.ker (avg p)

theorem memH : v ∈ H p ↔ E p v = 0 := Iff.rfl

theorem dimH (hp : ∑ r, p r = 1) : Module.finrank ℂ (H p) = N - 1 := by
  have onto : Function.Surjective (avg p) := fun x => ⟨fun _ => x, Econst hp x⟩
  have d := (avg p).finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr onto, finrank_top, Module.finrank_self,
    Module.finrank_pi, Fintype.card_fin] at d
  unfold H
  omega

theorem conjH (hv : v ∈ H p) : (fun r => conj (v r)) ∈ H p := Econj (memH.mp hv)

theorem Bself (hp : ∑ r, p r = 1) (hu : ∀ r, ‖v r‖ = 1) :
    B p v (fun r => conj (v r)) = 1 := by
  have e : v * (fun r => conj (v r)) = fun _ => (1 : ℂ) := by
    funext r
    simp [Complex.mul_conj, ← Complex.sq_norm, hu]
  rw [B, e, Econst hp]

theorem radical (hpos : ∀ r, 0 < p r) (hv : v ∈ H p)
    (h : ∀ w ∈ H p, B p v w = 0) : v = 0 := by
  have e := h _ (conjH hv)
  have t : ∑ r, p r * Complex.normSq (v r) = 0 := by
    apply Complex.ofReal_injective
    simpa only [B, E, Pi.mul_apply, Complex.mul_conj, Complex.ofReal_sum,
      Complex.ofReal_mul, Complex.ofReal_zero] using e
  funext r
  have hz := (sum_eq_zero_iff_of_nonneg
    (fun i _ => mul_nonneg (hpos i).le (Complex.normSq_nonneg (v i)))).mp t r (mem_univ r)
  exact Complex.normSq_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left (hpos r).ne')

variable {z : I10 → Fin N → ℂ}

theorem isotropic (hN : N ≤ 4) (ho : ∀ i j, i ≠ j → B p (z i) (z j) = 0) :
    ∃ i, B p (z i) (z i) = 0 := by
  have hdep : ¬ LinearIndependent ℂ z := by
    intro h
    have hd := h.fintype_card_le_finrank
    simp only [Module.finrank_pi, I10, Fintype.card_fin] at hd
    omega
  obtain ⟨c, hs, i, hci⟩ := Fintype.not_linearIndependent_iff.mp hdep
  let f := form p (z i)
  have he := congrArg f hs
  rw [map_sum, map_zero, sum_eq_single_of_mem (f := fun j => f (c j • z j)) i (mem_univ _) (by
    intro j _ hji
    dsimp only
    rw [map_smul, show f (z j) = 0 from ho i j hji.symm, smul_zero]),
    map_smul, smul_eq_mul] at he
  exact ⟨i, (mul_eq_zero.mp he).resolve_left hci⟩

set_option maxHeartbeats 800000 in
theorem line (hN : N ≤ 4) (hpos : ∀ r, 0 < p r) (hp : ∑ r, p r = 1)
    (hu : ∀ i r, ‖z i r‖ = 1) (hm : ∀ i, z i ∈ H p)
    (ho : ∀ i j, i ≠ j → B p (z i) (z j) = 0)
    (i : I10) (hi : B p (z i) (z i) = 0) :
    ∃ k, i ≠ k ∧ ∀ j, j ≠ k ∨ B p (z j) (z j) = 0 → ∃ c : ℂ, z j = c • z i := by
  have symmF (x y : Fin N → ℂ) : form p x y = form p y x := by
    change E p (x * y) = E p (y * x)
    rw [mul_comm]
  by_cases hall : ∀ j, ∃ a : ℂ, z j = a • z i
  · obtain ⟨k, hk⟩ := exists_ne i
    exact ⟨k, hk.symm, fun j _ => hall j⟩
  obtain ⟨k, hk⟩ := not_forall.mp hall
  have hik : i ≠ k := fun e => hk ⟨1, by rw [e, one_smul]⟩
  let f := form p (z i)
  let u := fun r => conj (z i r)
  have huH : u ∈ H p := conjH (hm i)
  have hfu : f u = 1 := Bself hp (hu i)
  have hn : z i ≠ 0 := by
    intro h
    have he : form p u (z i) = 1 := (symmF u (z i)).trans hfu
    rw [h, map_zero] at he
    exact zero_ne_one he
  let A := H p ⊓ LinearMap.ker f
  have hA : A < H p := by
    apply inf_lt_left.mpr
    intro h
    have he : f u = 0 := h huH
    exact one_ne_zero (hfu.symm.trans he)
  let g := form p (z k)
  let C := A ⊓ LinearMap.ker g
  have hC : C < A := by
    apply inf_lt_left.mpr
    intro h
    apply hk
    refine ⟨g u, sub_eq_zero.mp ?_⟩
    refine radical hpos ((H p).sub_mem (hm k) ((H p).smul_mem _ (hm i))) ?_
    intro w hw
    have ht : w - f w • u ∈ A := by
      refine ⟨(H p).sub_mem hw ((H p).smul_mem _ huH), ?_⟩
      change f (w - f w • u) = 0
      rw [map_sub, map_smul, smul_eq_mul, hfu, mul_one, sub_self]
    have he : g (w - f w • u) = 0 := h ht
    rw [map_sub, map_smul, smul_eq_mul, mul_comm (f w)] at he
    change form p (z k - g u • z i) w = 0
    rw [symmF, map_sub, map_smul, smul_eq_mul, symmF w (z k), symmF w (z i)]
    exact he
  have hline : Submodule.span ℂ {z i} = C := by
    apply Submodule.eq_of_le_of_finrank_le
    · exact (Submodule.span_singleton_le_iff_mem _ _).mpr
        ⟨⟨hm i, hi⟩, ho k i hik.symm⟩
    · rw [finrank_span_singleton hn]
      have da := Submodule.finrank_lt_finrank_of_lt hA
      have dc := Submodule.finrank_lt_finrank_of_lt hC
      rw [dimH hp] at da
      omega
  refine ⟨k, hik, ?_⟩
  intro j hj
  have hjC : z j ∈ C := by
    refine ⟨⟨hm j, ?_⟩, ?_⟩
    · by_cases e : i = j
      · subst j
        exact hi
      · exact ho i j e
    · by_cases e : j = k
      · subst j
        exact hj.resolve_left (not_not.mpr rfl)
      · exact ho k j (Ne.symm e)
  rw [← hline] at hjC
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp hjC
  exact ⟨a, ha.symm⟩

def Moments (p : Fin N → ℝ) (v : Fin N → ℂ) : Prop :=
  (∀ r, ‖v r‖ = 1) ∧ E p v = 0 ∧ E p (v * v) = 0 ∧
    E p (fun r => (v r ^ 9)⁻¹) = 0 ∧ E p (fun r => (v r ^ 8)⁻¹) = 0

theorem Escale (c : ℂ) (hv : E p v = 0) : E p (c • v) = 0 := by
  change avg p (c • v) = 0
  rw [map_smul, show avg p v = 0 from hv, smul_zero]

set_option maxHeartbeats 600000 in
theorem collapse (hN : N ≤ 4) (hpos : ∀ r, 0 < p r) (hp : ∑ r, p r = 1)
    (hu : ∀ i r, ‖z i r‖ = 1) (hz : ∀ r, ∏ i, z i r = 1)
    (hm : ∀ i, E p (z i) = 0) (ho : ∀ i j, i ≠ j → B p (z i) (z j) = 0) :
    (∃ k, ∀ j, j ≠ k → B p (z j) (z j) = 0) ∧ ∃ v, Moments p v := by
  obtain ⟨i, hi⟩ := isotropic hN ho
  obtain ⟨k, hik, hl⟩ := line hN hpos hp hu (fun j => memH.mpr (hm j)) ho i hi
  have pick : ∀ j, ∃ c : ℂ, j ≠ k → z j = c • z i := by
    intro j
    by_cases e : j = k
    · exact ⟨1, fun h => (h e).elim⟩
    obtain ⟨c, hc⟩ := hl j (.inl e)
    exact ⟨c, fun _ => hc⟩
  choose c hc using pick
  constructor
  · refine ⟨k, fun j hj => ?_⟩
    rw [hc j hj, B, smul_mul_assoc, mul_smul_comm]
    exact Escale (c j) (Escale (c j) (show E p (z i * z i) = 0 from hi))
  let S := univ.erase k
  let C := ∏ j ∈ S, c j
  have prod (r : Fin N) : C * z i r ^ 9 * z k r = 1 := by
    have cardS : S.card = 9 := by simp [S, I10]
    have e : (∏ j ∈ S, z j r) = ∏ j ∈ S, c j * z i r := by
      refine prod_congr rfl fun j hj => ?_
      rw [hc j (mem_erase.mp hj).1, Pi.smul_apply, smul_eq_mul]
    rw [prod_mul_distrib, prod_const, cardS] at e
    change (∏ j ∈ S, z j r) = C * z i r ^ 9 at e
    rw [← e]
    unfold S
    rw [prod_erase_mul univ (fun j => z j r) (mem_univ k), hz]
  refine ⟨z i, hu i, hm i, hi, ?_, ?_⟩
  · have e : (fun r => (z i r ^ 9)⁻¹) = C • z k := by
      funext r
      change (z i r ^ 9)⁻¹ = C * z k r
      symm
      apply eq_inv_of_mul_eq_one_left
      linear_combination prod r
    rw [e]
    exact Escale C (hm k)
  · have e : (fun r => (z i r ^ 8)⁻¹) = C • (z i * z k) := by
      funext r
      change (z i r ^ 8)⁻¹ = C * (z i r * z k r)
      symm
      apply eq_inv_of_mul_eq_one_left
      linear_combination prod r
    rw [e]
    exact Escale C (show E p (z i * z k) = 0 from ho i k hik)

theorem meanCoeff (hp : ∑ r, p r = 1) {x y w : Fin N → ℂ}
    (hx : E p x = 0) (hy : E p y = 0) (hw : E p w = 0)
    (a b d : ℂ) (h : ∀ r, x r - a * y r - b * w r = d) : d = 0 := by
  have eq : x - a • y - b • w = fun _ => d := by funext r; exact h r
  have e := congrArg (avg p) eq
  rw [map_sub, map_sub] at e
  change E p x - E p (a • y) - E p (b • w) = E p (fun _ => d) at e
  rw [hx, Escale a hy, Escale b hw, Econst hp, sub_zero, sub_zero] at e
  exact e.symm

set_option maxHeartbeats 800000 in
theorem noThree (hN : N ≤ 3) (hp : ∑ r, p r = 1) (h : Moments p v) : False := by
  obtain ⟨hu, h₁, h₂, h₉, _⟩ := h
  let w (n : ℕ) := if e : n < N then v ⟨n, e⟩ else 1
  have nw (n : ℕ) : w n ≠ 0 := by
    unfold w
    split
    · exact unitNe (hu _)
    · exact one_ne_zero
  let a := w 0 + w 1 + w 2
  let b := w 0 * w 1 + w 0 * w 2 + w 1 * w 2
  let d := w 0 * w 1 * w 2
  have nd : d ≠ 0 := mul_ne_zero (mul_ne_zero (nw 0) (nw 1)) (nw 2)
  have poly (r : Fin N) : v r ^ 3 - a * v r ^ 2 + b * v r - d = 0 := by
    have e : v r = w r.val := by simp [w, r.isLt]
    rw [e]
    unfold a b d
    rcases (show r.val = 0 ∨ r.val = 1 ∨ r.val = 2 by omega) with u | u | u <;>
      rw [u] <;> ring
  let u := fun r => conj (v r)
  have inv (r : Fin N) : v r * u r = 1 := by
    rw [show u r = (v r)⁻¹ from (unitInv (hu r)).symm, mul_inv_cancel₀ (unitNe (hu r))]
  have m : E p u = 0 := Econj h₁
  have m₂ : E p (u * u) = 0 := by
    have e : u * u = fun r => conj ((v * v) r) := by
      funext r
      simp [u]
    rw [e]
    exact Econj h₂
  have step (r : Fin N) : v r * v r - a * v r - d * u r = -b := by
    linear_combination u r * poly r - (v r ^ 2 - a * v r + b) * inv r
  have hb : b = 0 := neg_eq_zero.mp (meanCoeff hp h₂ h₁ m a d (-b) step)
  have ha : a = 0 := by
    refine meanCoeff hp h₁ m m₂ (-b) d a ?_
    intro r
    rw [Pi.mul_apply]
    linear_combination u r * step r - (v r - a) * inv r
  have cube (r : Fin N) : v r ^ 3 = d := by
    simpa [ha, hb, sub_eq_zero] using poly r
  have e : (fun r => (v r ^ 9)⁻¹) = fun _ => (d ^ 3)⁻¹ := by
    funext r
    rw [show 9 = 3 * 3 by rfl, pow_mul, cube]
  rw [e, Econst hp] at h₉
  exact inv_ne_zero (pow_ne_zero 3 nd) h₉

def uniform (p : Fin N → ℝ) := ∀ r, p r = 1 / (N : ℝ)

theorem unweighted {p : Fin 4 → ℝ} {v : Fin 4 → ℂ}
    (he : uniform p) (h : E p v = 0) : ∑ r, v r = 0 := by
  unfold uniform at he
  unfold E at h
  simp only [he, ← mul_sum] at h
  exact (mul_eq_zero.mp h).resolve_left (by norm_num)

set_option maxHeartbeats 900000 in
theorem noFour {p : Fin 4 → ℝ} {v : Fin 4 → ℂ}
    (hp : ∑ r, p r = 1) (he : uniform p) (h : Moments p v) : False := by
  obtain ⟨hu, h₁, h₂, _, h₈⟩ := h
  let a := v 0
  let b := v 1
  let c := v 2
  let d := v 3
  let e₄ := a*b*c*d
  have ne : e₄ ≠ 0 := mul_ne_zero
    (mul_ne_zero (mul_ne_zero (unitNe (hu 0)) (unitNe (hu 1))) (unitNe (hu 2))) (unitNe (hu 3))
  have e₁ : a+b+c+d = 0 := (Fin.sum_univ_four v).symm.trans (unweighted he h₁)
  have s₂ : a*a+b*b+c*c+d*d = 0 :=
    (Fin.sum_univ_four (v * v)).symm.trans (unweighted he h₂)
  have e₂ : a*b+a*c+a*d+b*c+b*d+c*d = 0 := by
    linear_combination ((a+b+c+d) * e₁ - s₂) / 2
  have t : a⁻¹+b⁻¹+c⁻¹+d⁻¹ = 0 := by
    have e := unweighted he (Econj h₁)
    rw [Fin.sum_univ_four] at e
    simpa only [a, b, c, d, unitInv (hu 0), unitInv (hu 1), unitInv (hu 2), unitInv (hu 3)] using e
  have e₃ : a*b*c+a*b*d+a*c*d+b*c*d = 0 := by
    have nz (r : Fin 4) := unitNe (hu r)
    have na : a ≠ 0 := nz 0
    have nb : b ≠ 0 := nz 1
    have nc : c ≠ 0 := nz 2
    have nd : d ≠ 0 := nz 3
    linear_combination (a*b*c*d) * t - (b*c*d) * (mul_inv_cancel₀ na) -
      (a*c*d) * (mul_inv_cancel₀ nb) - (a*b*d) * (mul_inv_cancel₀ nc) -
      (a*b*c) * (mul_inv_cancel₀ nd)
  have quartic (x : ℂ) : (x-a)*(x-b)*(x-c)*(x-d) = x^4 + e₄ := by
    unfold e₄
    linear_combination -x^3 * e₁ + x^2 * e₂ - x * e₃
  have fourth (r : Fin 4) : v r ^ 4 = -e₄ := by
    apply eq_neg_of_add_eq_zero_left
    rw [← quartic]
    fin_cases r <;> simp [a, b, c, d]
  have e : (fun r => (v r ^ 8)⁻¹) = fun _ => (e₄ ^ 2)⁻¹ := by
    funext r
    rw [show 8 = 4 * 2 by rfl, pow_mul, fourth, neg_sq]
  rw [e, Econst hp] at h₈
  exact inv_ne_zero (pow_ne_zero 2 ne) h₈

def phase (z : I10 → Fin N → ℂ) (y : Y) (r : Fin N) : ℂ := ∏ i, z i r ^ y i

structure Rule (p : Fin N → ℝ) (z : I10 → Fin N → ℂ) : Prop where
  pos : ∀ r, 0 < p r
  mass : ∑ r, p r = 1
  unit : ∀ i r, ‖z i r‖ = 1
  rel : ∀ r, ∏ i, z i r = 1
  kill : ∀ y, forbidden y → E p (phase z y) = 0

theorem phaseBits (z : I10 → Fin N → ℂ) (s : Finset I10) (r : Fin N) :
    phase z (bits s) r = ∏ i ∈ s, z i r := by
  unfold phase
  rw [← Fintype.prod_ite_mem s (fun i => z i r)]
  exact prod_congr rfl fun i _ => by by_cases h : i ∈ s <;> simp [bits, h]

theorem phaseShift (hu : ∀ i r, ‖z i r‖ = 1) (hz : ∀ r, ∏ i, z i r = 1)
    (y : Y) (c : ℤ) : phase z (fun i => y i + c) = phase z y := by
  funext r
  unfold phase
  have e (i : I10) := zpow_add₀ (unitNe (hu i r)) (y i) c
  simp only [e, prod_mul_distrib, prod_zpow, hz, one_zpow, mul_one]

theorem reduceRule (h : Rule p z) (hn : N ≤ 4) : ∃ v, Moments p v := by
  have bitsKill (s : Finset I10) (hs : s ∈ shell) : E p (phase z (bits s)) = 0 := by
    apply h.kill
    simpa using (shortBits s 0).mpr hs
  have m (i : I10) : E p (z i) = 0 := by
    have e : phase z (bits {i}) = z i := by funext r; rw [phaseBits, prod_singleton]
    rw [← e]
    exact bitsKill _ (weights.mpr (.inl (.inl (card_singleton i))))
  have o (i j : I10) (hij : i ≠ j) : B p (z i) (z j) = 0 := by
    have e : phase z (bits {i,j}) = z i * z j := by
      funext r
      rw [phaseBits, prod_pair hij, Pi.mul_apply]
    rw [B, ← e]
    exact bitsKill _ (weights.mpr (.inr (.inl (card_pair hij))))
  exact (collapse hn h.pos h.mass h.unit h.rel m o).2

def common (v : Fin N → ℂ) : I10 → Fin N → ℂ := fun _ => v

theorem survive (hp : ∑ r, p r = 1) (hu : ∀ r, ‖v r‖ = 1) (a b : I10) :
    E p (phase (common v) (root a b)) = 1 := by
  have e : phase (common v) (root a b) = fun _ => 1 := by
    funext r
    have d : phase (common v) (root a b) r =
        phase (common v) (bits {a}) r / phase (common v) (bits {b}) r := by
      unfold phase root common
      simp only [zpow_sub₀ (unitNe (hu r)), prod_div_distrib]
    rw [d, phaseBits, phaseBits, prod_singleton, prod_singleton]
    exact div_self (unitNe (hu r))
  rw [e, Econst hp]

theorem powerKill (hu : ∀ r, ‖v r‖ = 1) (ht : ∀ r, v r ^ 10 = 1)
    (h₁ : E p v = 0) (h₂ : E p (v * v) = 0) {s : Finset I10} (hs : s ∈ shell) :
    E p (fun r => v r ^ s.card) = 0 := by
  rcases weights.mp hs with (a | a) | (a | a) <;> rw [a]
  · simpa using h₁
  · have e (r : Fin N) : v r ^ 9 = conj (v r) := by
      rw [← unitInv (hu r)]
      apply eq_inv_of_mul_eq_one_left
      rw [← pow_succ]
      exact ht r
    simp only [e]
    exact Econj h₁
  · simp only [sq]
    exact h₂
  · have e (r : Fin N) : v r ^ 8 = conj (v r * v r) := by
      rw [← unitInv (show ‖v r * v r‖ = 1 by rw [norm_mul, hu, one_mul]), ← sq]
      apply eq_inv_of_mul_eq_one_left
      rw [← pow_add]
      exact ht r
    simp only [e]
    exact Econj h₂

theorem commonRule (hpos : ∀ r, 0 < p r) (hp : ∑ r, p r = 1)
    (hu : ∀ r, ‖v r‖ = 1) (ht : ∀ r, v r ^ 10 = 1)
    (h₁ : E p v = 0) (h₂ : E p (v * v) = 0) : Rule p (common v) := by
  have rel (r : Fin N) : ∏ i, common v i r = 1 := by simp [common, I10, ht]
  refine ⟨hpos, hp, fun _ => hu, rel, ?_⟩
  intro y hy
  obtain ⟨s, ⟨hs, c, rfl⟩, _⟩ := (classify y).mp hy
  rw [phaseShift (z := common v) (fun _ => hu) rel]
  have e : phase (common v) (bits s) = fun r => v r ^ s.card := by
    funext r
    rw [phaseBits]
    simp [common]
  rw [e]
  exact powerKill hu ht h₁ h₂ hs

def wave (x : ℝ) := Complex.exp (((x * (2 * Real.pi) : ℝ) : ℂ) * Complex.I)

theorem waveSum (x : V) : wave (∑ i, x i) = ∏ i, wave (x i) := by
  unfold wave
  rw [sum_mul, Complex.ofReal_sum, sum_mul, Complex.exp_sum]

theorem liftRow (u : I10 → ℂ) (hu : ∀ i, ‖u i‖ = 1) (hp : ∏ i, u i = 1) :
    ∃ x : V, (∑ i, x i) = 0 ∧ ∀ i, wave (x i) = u i := by
  have pre (i : I10) : ∃ t : ℝ, wave t = u i := by
    obtain ⟨a, ha⟩ := (Complex.norm_eq_one_iff _).mp (hu i)
    refine ⟨a / (2 * Real.pi), ?_⟩
    rw [wave, div_mul_cancel₀ a (by positivity : 2 * Real.pi ≠ 0)]
    exact ha
  choose t ht using pre
  have h : wave (∑ i, t i) = 1 := by simp only [waveSum, ht, hp]
  refine ⟨fun i => t i - if i = 0 then ∑ j, t j else 0, ?_, ?_⟩
  · simp [sum_sub_distrib]
  · intro i
    by_cases e : i = 0
    · dsimp only
      rw [if_pos e]
      unfold wave at h ⊢
      rw [sub_mul, Complex.ofReal_sub, sub_mul, Complex.exp_sub, h, div_one]
      exact ht i
    · dsimp only
      rw [if_neg e, sub_zero, ht]

def coords (x : Fin N → V) (i : I10) (r : Fin N) := wave (x r i)
def fourier (x : Fin N → V) (w : V) (r : Fin N) := wave (∑ i, w i * x r i)

theorem evalCenter (x : Fin N → V) (hx : ∀ r, ∑ i, x r i = 0) (y : Y) :
    fourier x (center y) = phase (coords x) y := by
  funext r
  unfold fourier center
  rw [show (∑ i, ((y i : ℝ) - (∑ j, (y j : ℝ)) / 10) * x r i) =
      ∑ i, (y i : ℝ) * x r i by
    simp only [sub_mul, sum_sub_distrib, ← mul_sum, hx, mul_zero, sub_zero]]
  rw [waveSum]
  unfold phase
  refine prod_congr rfl fun i _ => ?_
  unfold coords wave
  rw [← Complex.exp_int_mul]
  apply congrArg Complex.exp
  push_cast
  ring

def valid (p : Fin N → ℝ) (x : Fin N → V) : Prop :=
  (∀ r, 0 < p r) ∧ (∑ r, p r) = 1 ∧ (∀ r, ∑ i, x r i = 0) ∧
    ∀ w, dual w → 0 < lenSq w → lenSq w < Real.sqrt 2 ^ 2 → E p (fourier x w) = 0

theorem toRule {x : Fin N → V} (h : valid p x) : Rule p (coords x) := by
  obtain ⟨hpos, hp, hx, kill⟩ := h
  refine ⟨hpos, hp, fun i r => Complex.norm_exp_ofReal_mul_I (x r i * (2 * Real.pi)), ?_, ?_⟩
  · intro r
    change (∏ i, wave (x r i)) = 1
    rw [← waveSum, hx]
    simp [wave]
  · intro y hy
    rw [← evalCenter x hx]
    have t := (radius y).mp hy
    apply kill (center y) ((dual_iff _).mpr ⟨y, rfl⟩)
    · rw [centerLen]; exact t.1
    · rw [centerLen]; exact t.2

theorem realize (h : Rule p z) : ∃ x, valid p x ∧ coords x = z := by
  have rows (r : Fin N) := liftRow (fun i => z i r) (fun i => h.unit i r) (h.rel r)
  choose x hx ex using rows
  have eq : coords x = z := by funext i r; exact ex r i
  refine ⟨x, ⟨h.pos, h.mass, hx, ?_⟩, eq⟩
  intro w hw lo hi
  obtain ⟨y, rfl⟩ := (dual_iff w).mp hw
  rw [centerLen] at lo hi
  rw [evalCenter x hx, eq]
  exact h.kill y ((radius y).mpr ⟨lo, hi⟩)

def supported (p : Fin N → ℝ) : Prop :=
  ∃ x, valid p x ∧ Function.Injective (fun r i => coords x i r)

theorem distinctSites (h : Rule p (common v)) (hi : Function.Injective v) : supported p := by
  obtain ⟨x, hx, e⟩ := realize h
  refine ⟨x, hx, ?_⟩
  rw [e]
  intro r s hrs
  exact hi (congrFun hrs 0)

def zeta5 : ℂ := Complex.exp (((2 * (Real.pi / 5) : ℝ) : ℂ) * Complex.I)

lemma zeta5_pow : zeta5 ^ 5 = 1 := by
  unfold zeta5
  rw [← Complex.exp_nat_mul]
  refine (congrArg Complex.exp ?_).trans Complex.exp_two_pi_mul_I
  push_cast
  ring

lemma zeta5_tenth : zeta5 ^ 10 = 1 := by
  rw [show 10 = 5 * 2 by rfl, pow_mul, zeta5_pow, one_pow]

lemma expPair5 (x : ℝ) :
    Complex.exp ((x : ℂ) * Complex.I) +
      (Complex.exp ((x : ℂ) * Complex.I))⁻¹ = 2 * (Real.cos x : ℂ) := by
  rw [← Complex.exp_neg, ← neg_mul, ← Complex.two_cos, ← Complex.ofReal_cos]

lemma zeta5_pair : zeta5 + zeta5⁻¹ = ((Real.sqrt 5 : ℂ) - 1) / 2 := by
  have h : Real.cos (2 * (Real.pi / 5)) = (Real.sqrt 5 - 1) / 4 := by
    rw [Real.cos_two_mul, Real.cos_pi_div_five]
    linear_combination Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 5) / 8
  unfold zeta5
  rw [expPair5, h]
  push_cast
  ring

lemma zeta5_pair_sq : zeta5 ^ 2 + (zeta5 ^ 2)⁻¹ = -(1 + (Real.sqrt 5 : ℂ)) / 2 := by
  have h : zeta5 ^ 2 =
      Complex.exp (((Real.pi - Real.pi / 5 : ℝ) : ℂ) * Complex.I) := by
    unfold zeta5
    rw [← Complex.exp_nat_mul]
    apply congrArg Complex.exp
    push_cast
    ring
  rw [h, expPair5, Real.cos_pi_sub, Real.cos_pi_div_five]
  push_cast
  ring

def p4 (r : Fin 4) : ℝ := ![1, Real.sqrt 5, 2, 2] r / (5 + Real.sqrt 5)
def v4 : Fin 4 → ℂ := ![1, -1, zeta5, zeta5⁻¹]

lemma p4_pos : ∀ r, 0 < p4 r := by
  intro r
  fin_cases r <;> norm_num [p4] <;> positivity

lemma p4_sum : ∑ r, p4 r = 1 := by
  simp only [Fin.sum_univ_four, p4, Matrix.cons_val, ← add_div]
  apply (div_eq_iff (by positivity : 5 + Real.sqrt 5 ≠ 0)).2
  ring

lemma v4_tenth : ∀ r, v4 r ^ 10 = 1 := by
  intro r
  fin_cases r <;> norm_num [v4, inv_pow, zeta5_tenth]

lemma v4_unit : ∀ r, ‖v4 r‖ = 1 :=
  fun r => Complex.norm_eq_one_of_pow_eq_one (v4_tenth r) (by decide)

lemma E4_first : E p4 v4 = 0 := by
  simp only [E, Fin.sum_univ_four, p4, v4, Matrix.cons_val]
  push_cast
  linear_combination (2 / (5 + (Real.sqrt 5 : ℂ))) * zeta5_pair

lemma E4_second : E p4 (v4 * v4) = 0 := by
  simp only [E, Fin.sum_univ_four, p4, v4, Pi.mul_apply, Matrix.cons_val, ← sq, inv_pow]
  push_cast
  linear_combination (2 / (5 + (Real.sqrt 5 : ℂ))) * zeta5_pair_sq

def p5 (_ : Fin 5) : ℝ := 1 / 5
def v5 : Fin 5 → ℂ := ![1, zeta5, zeta5 ^ 2, (zeta5 ^ 2)⁻¹, zeta5⁻¹]

lemma p5_pos : ∀ r, 0 < p5 r := by
  intro r
  norm_num [p5]

lemma p5_sum : ∑ r, p5 r = 1 := by
  norm_num [Fin.sum_univ_five, p5]

lemma v5_tenth : ∀ r, v5 r ^ 10 = 1 := by
  have h : (zeta5 ^ 2) ^ 10 = 1 := by
    rw [pow_right_comm, zeta5_tenth, one_pow]
  intro r
  fin_cases r <;> simp [v5, inv_pow, h, zeta5_tenth]

lemma v5_unit : ∀ r, ‖v5 r‖ = 1 :=
  fun r => Complex.norm_eq_one_of_pow_eq_one (v5_tenth r) (by decide)

lemma E5_first : E p5 v5 = 0 := by
  simp only [E, Fin.sum_univ_five, p5, v5, Matrix.cons_val]
  push_cast
  linear_combination (zeta5_pair + zeta5_pair_sq) / 5

lemma E5_second : E p5 (v5 * v5) = 0 := by
  have h : (zeta5 ^ 2) ^ 2 = zeta5⁻¹ := by
    apply eq_inv_of_mul_eq_one_left
    linear_combination zeta5_pow
  simp only [E, Fin.sum_univ_five, p5, v5, Pi.mul_apply, Matrix.cons_val,
    ← sq, inv_pow, h, inv_inv]
  push_cast
  linear_combination (zeta5_pair + zeta5_pair_sq) / 5

theorem v5_order (r : Fin 5) : v5 r = zeta5 ^ r.val := by
  fin_cases r
  · exact (pow_zero _).symm
  · exact (pow_one _).symm
  · rfl
  · change (zeta5 ^ 2)⁻¹ = zeta5 ^ 3
    symm
    apply eq_inv_of_mul_eq_one_left
    linear_combination zeta5_pow
  · change zeta5⁻¹ = zeta5 ^ 4
    symm
    apply eq_inv_of_mul_eq_one_left
    linear_combination zeta5_pow

theorem v5_inj : Function.Injective v5 := by
  have ne : zeta5 ≠ 1 := by
    intro e
    have h : 1 + zeta5 + zeta5⁻¹ + zeta5 ^ 2 + (zeta5 ^ 2)⁻¹ = 0 := by
      linear_combination zeta5_pair + zeta5_pair_sq
    norm_num [e] at h
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  have ord : orderOf zeta5 = 5 := orderOf_eq_prime zeta5_pow ne
  have bound (i : Fin 5) : i.val ∈ Set.Iio (orderOf zeta5) := by
    rw [ord]
    exact i.isLt
  intro i j h
  rw [v5_order, v5_order] at h
  exact Fin.ext (pow_injOn_Iio_orderOf (bound i) (bound j) h)

theorem v4_inj : Function.Injective v4 := by
  let f : Fin 4 → Fin 5 := ![0, 2, 1, 4]
  have hf : ∀ i j, f i = f j → i = j := by unfold f; decide
  have neq (i : Fin 5) : v5 i ≠ -1 := by
    have h : v5 i ^ 5 = 1 := by rw [v5_order, pow_right_comm, zeta5_pow, one_pow]
    intro e
    norm_num [e] at h
  have code (i : Fin 4) : v4 i = if i = 1 then -1 else v5 (f i) := by
    fin_cases i <;> simp [f, v4, v5]
  intro i j h
  rw [code, code] at h
  by_cases a : i = 1 <;> by_cases b : j = 1
  · exact a.trans b.symm
  · rw [if_pos a, if_neg b] at h
    exact (neq _ h.symm).elim
  · rw [if_neg a, if_pos b] at h
    exact (neq _ h).elim
  · rw [if_neg a, if_neg b] at h
    exact hf i j (v5_inj h)

theorem four : Rule p4 (common v4) :=
  commonRule p4_pos p4_sum v4_unit v4_tenth E4_first E4_second

theorem five : Rule p5 (common v5) :=
  commonRule p5_pos p5_sum v5_unit v5_tenth E5_first E5_second

theorem boundary {a b : I10} (h : a ≠ b) :
    lenSq (center (root a b)) = Real.sqrt 2 ^ 2 ∧
    E p4 (phase (common v4) (root a b)) = 1 ∧
    E p5 (phase (common v5) (root a b)) = 1 := by
  refine ⟨?_, survive p4_sum v4_unit a b, survive p5_sum v5_unit a b⟩
  rw [centerLen, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  have e := scale (root a b)
  rw [rootCost h] at e
  norm_num at e
  linarith

theorem lowerW {x : Fin N → V} (h : valid p x) : 4 ≤ N := by
  by_contra hn
  have hz := toRule h
  obtain ⟨v, hv⟩ := reduceRule hz (by omega)
  exact noThree (by omega) hz.mass hv

theorem lowerU {x : Fin N → V} (h : valid p x) (he : uniform p) : 5 ≤ N := by
  by_contra hn
  have := lowerW h
  have e : N = 4 := by omega
  subst N
  have hz := toRule h
  obtain ⟨v, hv⟩ := reduceRule hz le_rfl
  exact noFour hz.mass he hv

def Mw : ℕ := sInf {n : ℕ | ∃ p : Fin n → ℝ, supported p}
def Mu : ℕ := sInf {n : ℕ | ∃ p : Fin n → ℝ, supported p ∧ uniform p}

theorem separationA9 : Mw = 4 ∧ 4 < 5 ∧ Mu = 5 := by
  have hw : 4 ∈ {n : ℕ | ∃ p : Fin n → ℝ, supported p} :=
    ⟨p4, distinctSites four v4_inj⟩
  have hu : 5 ∈ {n : ℕ | ∃ p : Fin n → ℝ, supported p ∧ uniform p} :=
    ⟨p5, distinctSites five v5_inj, by intro r; norm_num [p5]⟩
  refine ⟨le_antisymm (Nat.sInf_le hw) ?_, by decide, le_antisymm (Nat.sInf_le hu) ?_⟩
  · obtain ⟨p, x, h, _⟩ := Nat.sInf_mem (Set.nonempty_of_mem hw)
    exact lowerW h
  · obtain ⟨p, ⟨x, h, _⟩, he⟩ := Nat.sInf_mem (Set.nonempty_of_mem hu)
    exact lowerU h he

end Complex22SepA9
