import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section

open Finset
open scoped BigOperators

namespace Complex22Binary

variable {n M : ℕ}

def IsSign (x : ℝ) : Prop :=
  x = 1 ∨ x = -1

structure FrameOn
    (v : Fin M → Fin n → ℝ)
    (w : Fin M → ℝ)
    (s : Finset (Fin M)) : Prop where
  binary : ∀ m i, IsSign (v m i)
  positive : ∀ m, 0 < w m
  total : ∑ m ∈ s, w m = 1
  gram : ∀ i j, ∑ m ∈ s, w m * v m i * v m j =
    if i = j then 1 else 0

abbrev BinaryTightFrame
    (v : Fin M → Fin n → ℝ)
    (w : Fin M → ℝ) : Prop :=
  FrameOn v w univ

structure DegreeThree
    (v : Fin M → Fin n → ℝ)
    (w : Fin M → ℝ) : Prop where
  binary : ∀ m i, IsSign (v m i)
  positive : ∀ m, 0 < w m
  total : ∑ m, w m = 1
  first : ∀ i, ∑ m, w m * v m i = 0
  second : ∀ i j, i ≠ j →
    ∑ m, w m * v m i * v m j = 0
  third : ∀ i j k, i ≠ j → i ≠ k → j ≠ k →
    ∑ m, w m * v m i * v m j * v m k = 0

theorem sign_self {x : ℝ} (hx : IsSign x) :
    x * x = 1 := by
  rcases hx with h | h <;> rw [h] <;> norm_num

theorem sign_product {x y : ℝ}
    (hx : IsSign x) (hy : IsSign y) :
    IsSign (x * y) := by
  rcases hx with h | h <;>
    rcases hy with k | k <;>
    norm_num [IsSign, h, k]

def side (s : Finset (Fin M)) (x : Fin M → ℝ) (r : ℝ) :
    Finset (Fin M) :=
  s.filter fun m => x m = r

theorem side_sum
    (s : Finset (Fin M)) (x g : Fin M → ℝ)
    (hx : ∀ m, IsSign (x m)) {r : ℝ} (hr : IsSign r) :
    2 * (∑ m ∈ side s x r, g m) =
      (∑ m ∈ s, g m) + r * ∑ m ∈ s, g m * x m := by
  unfold side
  rw [sum_filter, mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl ?_
  intro m _
  rcases hr with rfl | rfl <;>
    rcases hx m with hm | hm <;>
    norm_num [hm] <;> ring

theorem side_card_add
    (s : Finset (Fin M)) (x : Fin M → ℝ)
    (hx : ∀ m, IsSign (x m)) :
    (side s x 1).card + (side s x (-1)).card = s.card := by
  have hp := side_sum s x (fun _ => 1) hx
    (show IsSign 1 from Or.inl rfl)
  have hm := side_sum s x (fun _ => 1) hx
    (show IsSign (-1) from Or.inr rfl)
  simp only [sum_const, nsmul_eq_mul, mul_one] at hp hm
  have h :
      ((side s x 1).card : ℝ) +
        ((side s x (-1)).card : ℝ) = (s.card : ℝ) := by
    linarith only [hp, hm]
  exact_mod_cast h

theorem frame_atom_bound
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    {s : Finset (Fin M)}
    (h : FrameOn v w s) (hn : 0 < n)
    (j : Fin M) (hj : j ∈ s) :
    w j ≤ 1 / (n : ℝ) := by
  let f : Fin M → ℝ := fun m => ∑ i, v j i * v m i

  have hd : f j = (n : ℝ) := by
    have hv (i : Fin n) : v j i * v j i = 1 :=
      sign_self (h.binary j i)
    simp [f, hv]

  have hl (i : Fin n) :
      ∑ m ∈ s, w m * v m i * f m = v j i := by
    simp only [f, mul_sum]
    rw [sum_comm]
    calc
      _ = ∑ k, v j k * ∑ m ∈ s, w m * v m i * v m k := by
        refine sum_congr rfl ?_
        intro k _
        rw [mul_sum]
        refine sum_congr rfl ?_
        intro m _
        ring
      _ = v j i := by
        simp only [h.gram, mul_ite, mul_one, mul_zero]
        exact Fintype.sum_ite_eq i (v j)

  have he : ∑ m ∈ s, w m * (f m) ^ 2 = (n : ℝ) := by
    calc
      _ = ∑ m ∈ s, ∑ i, v j i * (w m * v m i * f m) := by
        refine sum_congr rfl ?_
        intro m _
        calc
          _ = (∑ i, v j i * v m i) * (w m * f m) := by
            change w m * (f m) ^ 2 = f m * (w m * f m)
            ring
          _ = _ := by
            rw [sum_mul]
            refine sum_congr rfl ?_
            intro i _
            ring
      _ = ∑ i, v j i * v j i := by
        rw [sum_comm]
        simp only [← mul_sum, hl]
      _ = (n : ℝ) := hd

  have hb : w j * (f j) ^ 2 ≤ ∑ m ∈ s, w m * (f m) ^ 2 :=
    single_le_sum
      (f := fun m => w m * (f m) ^ 2)
      (fun m _ => mul_nonneg (h.positive m).le (sq_nonneg _))
      hj

  rw [hd, he] at hb
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  apply (le_div_iff₀ hn').mpr
  apply le_of_mul_le_mul_right _ hn'
  nlinarith only [hb]

theorem binary_weight_bound
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : BinaryTightFrame v w) (hn : 0 < n) (j : Fin M) :
    w j ≤ 1 / (n : ℝ) :=
  frame_atom_bound h hn j (mem_univ j)

theorem quarter_card
    {w : Fin M → ℝ} {s : Finset (Fin M)}
    (hn : 0 < n)
    (hw : ∀ m ∈ s, w m ≤ 1 / (n : ℝ))
    (hm : ∑ m ∈ s, w m = 1 / 4) :
    (n + 3) / 4 ≤ s.card := by
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  have hle : (n : ℝ) * (1 / 4) ≤ (s.card : ℝ) := by
    calc
      _ = ∑ m ∈ s, w m * (n : ℝ) := by
        rw [← sum_mul, hm]
        ring
      _ ≤ ∑ _m ∈ s, (1 : ℝ) := by
        refine sum_le_sum ?_
        intro m hms
        exact (le_div_iff₀ hn').mp (hw m hms)
      _ = (s.card : ℝ) := by simp
  have hh : (n : ℝ) ≤ 4 * (s.card : ℝ) := by
    linarith only [hle]
  have hnat : n ≤ 4 * s.card := by exact_mod_cast hh
  omega

theorem four_cell_bound
    {w x y : Fin M → ℝ} {s : Finset (Fin M)}
    (hn : 0 < n)
    (hx : ∀ m, IsSign (x m))
    (hy : ∀ m, IsSign (y m))
    (hw : ∀ m ∈ s, w m ≤ 1 / (n : ℝ))
    (ht : ∑ m ∈ s, w m = 1)
    (ex : ∑ m ∈ s, w m * x m = 0)
    (ey : ∑ m ∈ s, w m * y m = 0)
    (exy : ∑ m ∈ s, w m * y m * x m = 0) :
    4 * ((n + 3) / 4) ≤ s.card := by
  have hs (r : ℝ) (hr : IsSign r) :
      2 * ((n + 3) / 4) ≤ (side s x r).card := by
    have hm : 2 * (∑ m ∈ side s x r, w m) = 1 := by
      rw [side_sum s x w hx hr, ht, ex]
      ring

    have hz : ∑ m ∈ side s x r, w m * y m = 0 := by
      have h := side_sum s x (fun m => w m * y m) hx hr
      rw [ey, exy] at h
      linarith only [h]

    have hc (u : ℝ) (hu : IsSign u) :
        (n + 3) / 4 ≤ (side (side s x r) y u).card := by
      apply quarter_card (w := w) hn
      · intro m hms
        apply hw m
        exact (mem_filter.mp (mem_filter.mp hms).1).1
      · have h := side_sum (side s x r) y w hy hu
        rw [hz] at h
        linarith only [h, hm]

    have hp := hc 1 (Or.inl rfl)
    have hneg := hc (-1) (Or.inr rfl)
    have hcard := side_card_add (side s x r) y hy
    omega

  have hp := hs 1 (Or.inl rfl)
  have hm := hs (-1) (Or.inr rfl)
  have hcard := side_card_add s x hx
  omega

theorem frame_card_bound
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    {s : Finset (Fin M)}
    (h : FrameOn v w s) (hn : 3 ≤ n) :
    4 * ((n + 3) / 4) ≤ s.card := by
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  let c : Fin n := ⟨2, by omega⟩

  have hab : a ≠ b := by
    intro e
    have he : (0 : ℕ) = 1 := congrArg Fin.val e
    omega
  have hac : a ≠ c := by
    intro e
    have he : (0 : ℕ) = 2 := congrArg Fin.val e
    omega
  have hbc : b ≠ c := by
    intro e
    have he : (1 : ℕ) = 2 := congrArg Fin.val e
    omega

  let x := fun m => v m a * v m b
  let y := fun m => v m a * v m c

  have hx (m : Fin M) : IsSign (x m) :=
    sign_product (h.binary m a) (h.binary m b)
  have hy (m : Fin M) : IsSign (y m) :=
    sign_product (h.binary m a) (h.binary m c)

  have ex : ∑ m ∈ s, w m * x m = 0 := by
    simp only [x, ← mul_assoc]
    rw [h.gram, if_neg hab]

  have ey : ∑ m ∈ s, w m * y m = 0 := by
    simp only [y, ← mul_assoc]
    rw [h.gram, if_neg hac]

  have exy : ∑ m ∈ s, w m * y m * x m = 0 := by
    calc
      _ = ∑ m ∈ s, w m * v m b * v m c := by
        refine sum_congr rfl ?_
        intro m _
        calc
          _ = (v m a * v m a) * (w m * v m b * v m c) := by
            dsimp only [x, y]
            ring
          _ = _ := by rw [sign_self (h.binary m a), one_mul]
      _ = 0 := by rw [h.gram, if_neg hbc]

  have hn0 : 0 < n := by omega
  exact four_cell_bound hn0 hx hy
    (fun m hm => frame_atom_bound h hn0 m hm)
    h.total ex ey exy

theorem binary_tight_frame_bound
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : BinaryTightFrame v w) (hn : 3 ≤ n) :
    4 * ((n + 3) / 4) ≤ M := by
  simpa only [Finset.card_fin] using frame_card_bound h hn

theorem third_with_repetition
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : DegreeThree v w)
    (i j o : Fin n) (hij : i ≠ j) :
    ∑ m, w m * v m i * v m j * v m o = 0 := by
  by_cases hi : i = o
  · subst i
    calc
      _ = ∑ m, w m * v m j := by
        refine sum_congr rfl ?_
        intro m _
        calc
          _ = (w m * v m j) * (v m o * v m o) := by ring
          _ = _ := by rw [sign_self (h.binary m o), mul_one]
      _ = 0 := h.first j
  by_cases hj : j = o
  · subst j
    calc
      _ = ∑ m, w m * v m i := by
        refine sum_congr rfl ?_
        intro m _
        calc
          _ = (w m * v m i) * (v m o * v m o) := by ring
          _ = _ := by rw [sign_self (h.binary m o), mul_one]
      _ = 0 := h.first i
  exact h.third i j o hij hi hj

theorem conditional_frame
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : DegreeThree v w) (o : Fin n)
    {r : ℝ} (hr : IsSign r) :
    FrameOn v (fun m => 2 * w m)
      (side univ (fun m => v m o) r) := by
  let x := fun m => v m o
  have hx (m : Fin M) : IsSign (x m) := h.binary m o
  have hx0 : ∑ m, w m * x m = 0 := h.first o

  have htotal : ∑ m ∈ side univ x r, 2 * w m = 1 := by
    rw [← mul_sum, side_sum univ x w hx hr, h.total, hx0]
    ring

  refine ⟨h.binary, ?_, htotal, ?_⟩
  · intro m
    exact mul_pos (by norm_num) (h.positive m)
  · intro i j
    by_cases hij : i = j
    · subst j
      rw [if_pos rfl]
      calc
        _ = ∑ m ∈ side univ x r, 2 * w m := by
          refine sum_congr rfl ?_
          intro m _
          rw [mul_assoc (2 * w m), sign_self (h.binary m i), mul_one]
        _ = 1 := htotal
    · rw [if_neg hij]
      calc
        (∑ m ∈ side univ x r, 2 * w m * v m i * v m j) = 2 * ∑ m ∈ side univ x r, w m * v m i * v m j := by
          simp only [mul_sum, mul_assoc]
        _ = 0 := by
          rw [side_sum univ x (fun m => w m * v m i * v m j) hx hr,
            h.second i j hij]
          have h3 :
              ∑ m, w m * v m i * v m j * x m = 0 :=
            third_with_repetition h i j o hij
          rw [h3]
          ring

theorem binary_degree_three_bound
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : DegreeThree v w) (hn : 3 ≤ n) :
    8 * ((n + 3) / 4) ≤ M := by
  let o : Fin n := ⟨0, by omega⟩
  have hp := frame_card_bound
    (conditional_frame h o (show IsSign 1 from Or.inl rfl)) hn
  have hm := frame_card_bound
    (conditional_frame h o (show IsSign (-1) from Or.inr rfl)) hn
  have hc := side_card_add univ (fun m => v m o)
    (fun m => h.binary m o)
  rw [Finset.card_fin] at hc
  omega

theorem binary_degree_three_5_8
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : DegreeThree v w) (hn : 5 ≤ n ∧ n ≤ 8) :
    16 ≤ M := by
  have hb := binary_degree_three_bound h (by omega)
  omega

theorem binary_degree_three_9_12
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : DegreeThree v w) (hn : 9 ≤ n ∧ n ≤ 12) :
    24 ≤ M := by
  have hb := binary_degree_three_bound h (by omega)
  omega

theorem binary_degree_three_13_16
    {v : Fin M → Fin n → ℝ} {w : Fin M → ℝ}
    (h : DegreeThree v w) (hn : 13 ≤ n ∧ n ≤ 16) :
    32 ≤ M := by
  have hb := binary_degree_three_bound h (by omega)
  omega

end Complex22Binary
