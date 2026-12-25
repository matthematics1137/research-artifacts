import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Real.Archimedean
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open Finset
open scoped BigOperators

namespace Complex22Dn

/- Integer polynomials in ascending coefficient order. -/

def addCoeffs : List ℤ → List ℤ → List ℤ
  | [], q => q
  | a :: p, [] => a :: p
  | a :: p, b :: q => (a + b) :: addCoeffs p q

def linearStep (a b : ℤ) : ℤ → List ℤ → List ℤ
  | c, [] => [c]
  | c, x :: p => (a * x + c) :: linearStep a b (b * x) p

def linearPow (a b : ℤ) : ℕ → List ℤ → List ℤ
  | 0, p => p
  | r + 1, p => linearStep a b 0 (linearPow a b r p)

def good : List ℤ → Bool
  | [] => true
  | a :: p => decide (0 ≤ a) && good p

def topC (n : ℕ) : ℤ :=
  (n : ℤ) * ((n : ℤ) ^ 2 - ((n % 2 : ℕ) : ℤ))

def firstC (n : ℕ) : ℤ :=
  ((n % 2 : ℕ) : ℤ) - 5 * (n : ℤ) ^ 2 + 8 * (n : ℤ) - 4

def secondC (n : ℕ) : ℤ :=
  8 * (n : ℤ) - 12

def cuts (n : ℕ) : ℕ :=
  if n = 9 then 8 else 2

def mono (n d i t : ℕ) (c : ℤ) : List ℤ :=
  linearPow (i : ℤ) ((i : ℤ) + 1) t
    (linearPow (d : ℤ) (d : ℤ) (n - t) [c])

def certificate (n k d i : ℕ) : List ℤ :=
  let F := topC n
  let T := firstC n * (k : ℤ)
  let U := secondC n * (k : ℤ) * ((k : ℤ) - 1)
  let V := -4 * (k : ℤ) * ((k : ℤ) - 1) * ((k : ℤ) - 2)
  addCoeffs (mono n d i 0 (F + T + U + V))
    (addCoeffs (mono n d i 2 (-T - 2 * U - 3 * V))
      (addCoeffs (mono n d i 4 (U + 3 * V))
        (addCoeffs (mono n d i 6 (-V))
          (mono n d i k (-F)))))

/- Each closed branch checks one integer coefficient list. -/

set_option maxHeartbeats 8000000 in
theorem certificate_checked
    (n k i : ℕ)
    (hn : 9 ≤ n) (hn' : n ≤ 15)
    (hk : k ≤ n) (hi : i < cuts n) :
    good (certificate n k (cuts n) i) = true := by
  interval_cases n <;>
    interval_cases k <;>
    norm_num [cuts] at hi <;>
    interval_cases i <;>
    decide +kernel

noncomputable section

def eval (v : ℝ) : List ℤ → ℝ
  | [] => 0
  | a :: p => (a : ℝ) + v * eval v p

theorem eval_addCoeffs (v : ℝ) (p q : List ℤ) :
    eval v (addCoeffs p q) = eval v p + eval v q := by
  induction p generalizing q with
  | nil =>
    simp [addCoeffs, eval]
  | cons a p ih =>
    cases q with
    | nil =>
      simp [addCoeffs, eval]
    | cons b q =>
      simp only [addCoeffs, eval, ih, Int.cast_add]
      ring

theorem eval_linearStep
    (v : ℝ) (a b c : ℤ) (p : List ℤ) :
    eval v (linearStep a b c p) =
      (a + (b : ℝ) * v) * eval v p + (c : ℝ) := by
  induction p generalizing c with
  | nil =>
    simp [linearStep, eval]
  | cons x p ih =>
    simp only [linearStep, eval, ih, Int.cast_add, Int.cast_mul]
    ring

theorem eval_linearPow
    (v : ℝ) (a b : ℤ) (r : ℕ) (p : List ℤ) :
    eval v (linearPow a b r p) =
      ((a : ℝ) + (b : ℝ) * v) ^ r * eval v p := by
  induction r with
  | zero =>
    simp [linearPow]
  | succ r ih =>
    rw [linearPow, eval_linearStep, ih, pow_succ]
    push_cast
    ring

theorem eval_nonneg
    {v : ℝ} (hv : 0 ≤ v) (p : List ℤ)
    (h : good p = true) :
    0 ≤ eval v p := by
  induction p with
  | nil =>
    exact le_rfl
  | cons a p ih =>
    simp only [good, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [eval]
    exact add_nonneg (by exact_mod_cast h.1)
      (mul_nonneg hv (ih h.2))

theorem eval_mono
    {n d i : ℕ} {v y : ℝ}
    (h : (i : ℝ) + ((i : ℝ) + 1) * v =
      y * ((d : ℝ) * (1 + v)))
    (t : ℕ) (ht : t ≤ n) (c : ℤ) :
    eval v (mono n d i t c) =
      ((d : ℝ) * (1 + v)) ^ n * (c : ℝ) * y ^ t := by
  have hp :
      ((d : ℝ) * (1 + v)) ^ n =
        ((d : ℝ) * (1 + v)) ^ t *
          ((d : ℝ) * (1 + v)) ^ (n - t) := by
    rw [← pow_add, Nat.add_sub_of_le ht]
  simp only [mono, eval_linearPow, eval, Int.cast_natCast,
    Int.cast_add, Int.cast_one, mul_zero, add_zero]
  rw [h, show (d : ℝ) + (d : ℝ) * v =
      (d : ℝ) * (1 + v) by ring, mul_pow, hp]
  ring

/- Unnormalized cubic in the first three failure power sums. -/

def cubic (n : ℕ) (s r t : ℝ) : ℝ :=
  (topC n : ℝ) + (firstC n : ℝ) * s +
    (secondC n : ℝ) * (s ^ 2 - r) -
    4 * (s ^ 3 - 3 * s * r + 2 * t)

def polynomial (n k : ℕ) (y : ℝ) : ℝ :=
  cubic n
    ((k : ℝ) * (1 - y ^ 2))
    ((k : ℝ) * (1 - y ^ 2) ^ 2)
    ((k : ℝ) * (1 - y ^ 2) ^ 3) -
    (topC n : ℝ) * y ^ k

theorem eval_certificate
    {n k d i : ℕ} {v y : ℝ}
    (hn : 9 ≤ n) (hk : k ≤ n)
    (h : (i : ℝ) + ((i : ℝ) + 1) * v =
      y * ((d : ℝ) * (1 + v))) :
    eval v (certificate n k d i) =
      ((d : ℝ) * (1 + v)) ^ n * polynomial n k y := by
  simp only [certificate, eval_addCoeffs]
  rw [eval_mono h 0 (Nat.zero_le n),
    eval_mono h 2 (by omega : 2 ≤ n),
    eval_mono h 4 (by omega : 4 ≤ n),
    eval_mono h 6 (by omega : 6 ≤ n),
    eval_mono h k hk]
  unfold polynomial cubic
  push_cast
  ring

theorem transformed_nonneg
    (n k i : ℕ)
    (hn : 9 ≤ n) (hn' : n ≤ 15)
    (hk : k ≤ n) (hi : i < cuts n)
    {v : ℝ} (hv : 0 ≤ v) :
    0 ≤ eval v (certificate n k (cuts n) i) :=
  eval_nonneg hv _ (certificate_checked n k i hn hn' hk hi)

theorem polynomial_nonneg
    (n k : ℕ)
    (hn : 9 ≤ n) (hn' : n ≤ 15)
    (hk : k ≤ n)
    {y : ℝ} (hy : 0 ≤ y) (hy' : y ≤ 1) :
    0 ≤ polynomial n k y := by
  rcases hy'.eq_or_lt with he | hlt
  · subst y
    simp [polynomial, cubic]

  have hd : 0 < (cuts n : ℝ) := by
    unfold cuts
    split <;> norm_num

  let z := (cuts n : ℝ) * y
  let i := ⌊z⌋₊

  have hz : 0 ≤ z := mul_nonneg hd.le hy
  have hzd : z < (cuts n : ℝ) := by
    simpa only [mul_one] using mul_lt_mul_of_pos_left hlt hd
  have hi : i < cuts n := (Nat.floor_lt hz).mpr hzd
  have hl : (i : ℝ) ≤ z := Nat.floor_le hz
  have hu : z < (i : ℝ) + 1 := Nat.lt_floor_add_one z

  let v := (z - (i : ℝ)) / ((i : ℝ) + 1 - z)
  have hden : 0 < (i : ℝ) + 1 - z := sub_pos.mpr hu
  have hv : 0 ≤ v := div_nonneg (sub_nonneg.mpr hl) hden.le

  have hmul :
      v * ((i : ℝ) + 1 - z) = z - (i : ℝ) :=
    div_mul_cancel₀ _ hden.ne'

  have hmap :
      (i : ℝ) + ((i : ℝ) + 1) * v =
        y * ((cuts n : ℝ) * (1 + v)) := by
    dsimp only [z] at hmul
    linarith only [hmul]

  have hp := transformed_nonneg n k i hn hn' hk hi hv
  rw [eval_certificate hn hk hmap] at hp
  have hscale : 0 < ((cuts n : ℝ) * (1 + v)) ^ n :=
    pow_pos (mul_pos hd (by linarith)) _
  apply le_of_mul_le_mul_left _ hscale
  rw [mul_zero]
  exact hp

/- Compact fixed-product reduction. -/

variable {n : ℕ}

def Q (x : Fin n → ℝ) : ℝ :=
  cubic n
    (∑ i, (1 - x i))
    (∑ i, (1 - x i) ^ 2)
    (∑ i, (1 - x i) ^ 3)

def putTwo (x : Fin n → ℝ) (i j : Fin n) (a b : ℝ) :
    Fin n → ℝ :=
  Function.update (Function.update x j b) i a

theorem sum_putTwo (x : Fin n → ℝ)
    {i j : Fin n} (h : i ≠ j)
    (f : ℝ → ℝ) (a b : ℝ) :
    (∑ k, f (putTwo x i j a b k)) =
      (f a + f b) +
        ∑ k ∈ ((univ \ {i}) \ {j}), f (x k) := by
  have hj : j ∈ (univ \ {i} : Finset (Fin n)) := by
    simp [h.symm]
  change (∑ k, (f ∘ Function.update
    (Function.update x j b) i a) k) = _
  rw [Function.comp_update, Function.comp_update,
    sum_update_of_mem (mem_univ i), sum_update_of_mem hj]
  simp only [Function.comp_apply, add_assoc]

theorem prod_putTwo (x : Fin n → ℝ)
    {i j : Fin n} (h : i ≠ j) (a b : ℝ) :
    (∏ k, putTwo x i j a b k) =
      (a * b) * ∏ k ∈ ((univ \ {i}) \ {j}), x k := by
  have hj : j ∈ (univ \ {i} : Finset (Fin n)) := by
    simp [h.symm]
  unfold putTwo
  rw [prod_update_of_mem (mem_univ i),
    prod_update_of_mem hj, mul_assoc]

theorem Q_pair_affine
    (x : Fin n → ℝ) (i j : Fin n) (h : i ≠ j) (p : ℝ) :
    ∃ A B : ℝ, ∀ a b : ℝ, a * b = p →
      Q (putTwo x i j a b) = A + B * (a + b) := by
  let s := (univ \ {i}) \ {j}
  let s₁ := ∑ k ∈ s, (1 - x k)
  let s₂ := ∑ k ∈ s, (1 - x k) ^ 2
  let s₃ := ∑ k ∈ s, (1 - x k) ^ 3
  let C := (firstC n : ℝ) + 2 * (secondC n : ℝ) * s₁ -
    4 * (3 * s₁ ^ 2 - 3 * s₂)
  let L := 2 * (secondC n : ℝ) - 24 * s₁
  refine ⟨cubic n s₁ s₂ s₃ + 2 * C + L * (1 + p),
    -C - L, ?_⟩
  intro a b hab
  subst p
  unfold Q
  rw [sum_putTwo x h (fun z => 1 - z),
    sum_putTwo x h (fun z => (1 - z) ^ 2),
    sum_putTwo x h (fun z => (1 - z) ^ 3)]
  dsimp only [C, L, s₁, s₂, s₃, s]
  unfold cubic
  ring

theorem Q_continuous :
    Continuous (fun x : Fin n → ℝ => Q x) := by
  unfold Q cubic
  fun_prop

theorem fixed_product_minimum
    (t : Fin n → ℝ)
    (ht : t ∈ Set.Icc (0 : Fin n → ℝ) 1) :
    ∃ x ∈ Set.Icc (0 : Fin n → ℝ) 1,
      (∏ k, x k) = (∏ k, t k) ∧ Q x ≤ Q t ∧
      ∀ i j, x i < 1 → x j < 1 → x i = x j := by
  let S := Set.Icc (0 : Fin n → ℝ) 1 ∩
    {x : Fin n → ℝ | (∏ k, x k) = (∏ k, t k)}
  have htS : t ∈ S := ⟨ht, rfl⟩

  have hprod : Continuous (fun x : Fin n → ℝ => ∏ k, x k) :=
    continuous_finset_prod
      (f := fun i (x : Fin n → ℝ) => x i)
      univ (fun i _ => continuous_apply i)

  have hsum : Continuous (fun x : Fin n → ℝ => ∑ k, x k) :=
    continuous_finset_sum
      (f := fun i (x : Fin n → ℝ) => x i)
      univ (fun i _ => continuous_apply i)

  have hS : IsCompact S :=
    isCompact_Icc.inter_right (isClosed_eq hprod continuous_const)

  obtain ⟨u, hu, hmin⟩ :=
    hS.exists_isMinOn ⟨t, htS⟩ Q_continuous.continuousOn

  have hM : IsCompact (S ∩ {x | Q x = Q u}) :=
    hS.inter_right (isClosed_eq Q_continuous continuous_const)

  obtain ⟨x, ⟨hx, hxQ⟩, hsmall⟩ :=
    hM.exists_isMinOn ⟨u, hu, rfl⟩ hsum.continuousOn

  change Q x = Q u at hxQ

  have hbest : ∀ z ∈ S, Q x ≤ Q z :=
    fun z hz => hxQ.le.trans (isMinOn_iff.mp hmin z hz)

  refine ⟨x, hx.1, hx.2, hbest t htS, ?_⟩
  intro i j hi hj
  by_contra hne

  have hij : i ≠ j := fun e => hne (congrArg x e)
  have hi0 : 0 ≤ x i := hx.1.1 i
  have hj0 : 0 ≤ x j := hx.1.1 j

  let p := x i * x j
  have hp0 : 0 ≤ p := mul_nonneg hi0 hj0
  have hp1 : p ≤ 1 := mul_le_one₀ hi.le hj0 hj.le

  obtain ⟨A, B, hAB⟩ := Q_pair_affine x i j hij p

  have hself : putTwo x i j (x i) (x j) = x := by
    simp [putTwo]

  have hQ : Q x = A + B * (x i + x j) := by
    simpa only [hself] using hAB (x i) (x j) rfl

  have hmem :
      ∀ a b : ℝ, a ∈ Set.Icc (0 : ℝ) 1 →
        b ∈ Set.Icc (0 : ℝ) 1 → a * b = p →
        putTwo x i j a b ∈ S := by
    intro a b ha hb hab
    have hbox (k : Fin n) :
        putTwo x i j a b k ∈ Set.Icc (0 : ℝ) 1 := by
      by_cases hki : k = i
      · subst hki; simpa [putTwo, hij] using ha
      by_cases hkj : k = j
      · subst hkj; simpa [putTwo, hij.symm] using hb
      simpa [putTwo, hki, hkj] using
        (show x k ∈ Set.Icc (0 : ℝ) 1 from
          ⟨hx.1.1 k, hx.1.2 k⟩)
    refine ⟨⟨fun k => (hbox k).1, fun k => (hbox k).2⟩, ?_⟩
    calc
      (∏ k, putTwo x i j a b k) =
          ∏ k, putTwo x i j (x i) (x j) k := by
        rw [prod_putTwo x hij, prod_putTwo x hij, hab]
      _ = ∏ k, t k := by
        rw [hself]
        exact hx.2

  rcases lt_or_ge B 0 with hn | hn
  · have hs : x i + x j < 1 + p := by
      dsimp only [p]
      nlinarith only [mul_pos (sub_pos.mpr hi) (sub_pos.mpr hj)]
    have he := hbest _
      (hmem 1 p ⟨zero_le_one, le_rfl⟩ ⟨hp0, hp1⟩ (one_mul p))
    rw [hQ, hAB 1 p (one_mul p)] at he
    linarith only [he, mul_lt_mul_of_neg_left hs hn]
  · let r := Real.sqrt p
    have hr0 : 0 ≤ r := Real.sqrt_nonneg p
    have hr1 : r ≤ 1 := by
      simpa [r] using Real.sqrt_le_sqrt hp1
    have hrr : r * r = p := Real.mul_self_sqrt hp0

    have hs : r + r < x i + x j := by
      apply (sq_lt_sq₀ (add_nonneg hr0 hr0)
        (add_nonneg hi0 hj0)).mp
      have he : r * r = x i * x j := hrr
      nlinarith only [he, sq_pos_of_ne_zero (sub_ne_zero.mpr hne)]

    have hrS := hmem r r ⟨hr0, hr1⟩ ⟨hr0, hr1⟩ hrr
    have he : Q (putTwo x i j r r) ≤ Q x := by
      rw [hAB r r hrr, hQ]
      exact add_le_add_left (mul_le_mul_of_nonneg_left hs.le hn) A

    have heq := (le_antisymm he (hbest _ hrS)).trans hxQ
    have hle : (∑ k, x k) ≤ ∑ k, putTwo x i j r r k :=
      isMinOn_iff.mp hsmall _ ⟨hrS, heq⟩

    have hs₁ := sum_putTwo x hij id (x i) (x j)
    rw [hself] at hs₁
    have hs₂ := sum_putTwo x hij id r r
    simp only [id_eq] at hs₁ hs₂
    linarith only [hle, hs, hs₁, hs₂]

theorem diagonal_shape
    (x : Fin n → ℝ)
    (hx : x ∈ Set.Icc (0 : Fin n → ℝ) 1)
    (hs : ∀ i j, x i < 1 → x j < 1 → x i = x j) :
    ∃ s : Finset (Fin n), ∃ y ∈ Set.Icc (0 : ℝ) 1,
      x = fun k => if k ∈ s then y ^ 2 else 1 := by
  by_cases he : ∃ i, x i < 1
  · obtain ⟨i, hi⟩ := he
    have hi0 : 0 ≤ x i := hx.1 i
    refine ⟨univ.filter (fun k => x k < 1), Real.sqrt (x i),
      ⟨Real.sqrt_nonneg _,
        by simpa using Real.sqrt_le_sqrt hi.le⟩, ?_⟩
    funext k
    simp only [mem_filter, mem_univ, true_and, Real.sq_sqrt hi0]
    split_ifs with hk
    · exact hs k i hk hi
    · exact le_antisymm (hx.2 k) (le_of_not_gt hk)
  · refine ⟨∅, 0, ⟨le_rfl, zero_le_one⟩, ?_⟩
    funext k
    simpa using
      (show x k = 1 from
        le_antisymm (hx.2 k) (le_of_not_gt (fun h => he ⟨k, h⟩)))

theorem diagonal_sum
    (s : Finset (Fin n)) (y : ℝ)
    (r : ℕ) (hr : 0 < r) :
    (∑ i, (1 - (if i ∈ s then y ^ 2 else (1 : ℝ))) ^ r) =
      (s.card : ℝ) * (1 - y ^ 2) ^ r := by
  calc
    _ = ∑ i, if i ∈ s then (1 - y ^ 2) ^ r else 0 := by
      refine sum_congr rfl ?_
      intro i _
      by_cases hi : i ∈ s
      · simp [hi]
      · simp [hi, zero_pow hr.ne']
    _ = _ := by
      rw [Fintype.sum_ite_mem s (fun _ => (1 - y ^ 2) ^ r),
        sum_const, nsmul_eq_mul]

theorem diagonal_product
    (s : Finset (Fin n)) (y : ℝ) (hy : 0 ≤ y) :
    Real.sqrt (∏ i, if i ∈ s then y ^ 2 else (1 : ℝ)) =
      y ^ s.card := by
  rw [Fintype.prod_ite_mem s (fun _ => y ^ 2),
    prod_const, ← pow_mul, Nat.mul_comm 2, pow_mul,
    Real.sqrt_sq (pow_nonneg hy _)]

theorem Q_majorizes_product
    (hn : 9 ≤ n) (hn' : n ≤ 15)
    (t : Fin n → ℝ)
    (ht : t ∈ Set.Icc (0 : Fin n → ℝ) 1) :
    (topC n : ℝ) * Real.sqrt (∏ i, t i) ≤ Q t := by
  obtain ⟨x, hx, hp, hq, hs⟩ := fixed_product_minimum t ht
  obtain ⟨s, y, hy, he⟩ := diagonal_shape x hx hs

  have hk : s.card ≤ n := by
    simpa only [Fintype.card_fin] using s.card_le_univ

  have hu := polynomial_nonneg n s.card hn hn' hk hy.1 hy.2
  have hd := sub_nonneg.mp hu

  rw [← hp]
  refine le_trans ?_ hq
  rw [he, diagonal_product s y hy.1]

  have h1 := diagonal_sum s y 1 (by norm_num)
  simp only [pow_one] at h1

  unfold Q
  rw [h1, diagonal_sum s y 2 (by norm_num),
    diagonal_sum s y 3 (by norm_num)]
  exact hd

/- Ordered distinct-coordinate moment sums. -/

def pairs (s : Finset (Fin n)) (x : Fin n → ℝ) : ℝ :=
  ∑ i ∈ s, ∑ j ∈ s.erase i, x i * x j

def triples (x : Fin n → ℝ) : ℝ :=
  ∑ i, ∑ j ∈ univ.erase i,
    ∑ k ∈ (univ.erase i).erase j, x i * (x j * x k)

theorem pairs_identity (s : Finset (Fin n)) (x : Fin n → ℝ) :
    pairs s x = (∑ i ∈ s, x i) ^ 2 - ∑ i ∈ s, x i ^ 2 := by
  unfold pairs
  calc
    _ = ∑ i ∈ s,
        (x i * (∑ j ∈ s, x j) - x i ^ 2) := by
      refine sum_congr rfl ?_
      intro i hi
      rw [← mul_sum, ← add_sum_erase s x hi]
      ring
    _ = _ := by
      rw [sum_sub_distrib, ← sum_mul]
      ring

theorem triples_identity (x : Fin n → ℝ) :
    triples x =
      (∑ i, x i) ^ 3 -
        3 * (∑ i, x i) * (∑ i, x i ^ 2) +
        2 * ∑ i, x i ^ 3 := by
  have ht : triples x = ∑ i, x i * pairs (univ.erase i) x := by
    unfold triples pairs
    simp only [mul_sum]

  rw [ht]
  calc
    _ = ∑ i, (x i * ((∑ j, x j) ^ 2 - ∑ j, x j ^ 2) -
        x i ^ 2 * (2 * ∑ j, x j) + 2 * x i ^ 3) := by
      refine sum_congr rfl ?_
      intro i _
      rw [pairs_identity,
        ← add_sum_erase univ x (mem_univ i),
        ← add_sum_erase univ (fun j => x j ^ 2) (mem_univ i)]
      ring
    _ = _ := by
      rw [sum_add_distrib, sum_sub_distrib,
        ← sum_mul, ← sum_mul, ← mul_sum]
      ring

theorem Q_expansion (t : Fin n → ℝ) :
    Q t =
      (topC n : ℝ) +
        (firstC n : ℝ) * (∑ i, (1 - t i)) +
        (secondC n : ℝ) * pairs univ (fun i => 1 - t i) -
        4 * triples (fun i => 1 - t i) := by
  simp only [Q, cubic, pairs_identity, triples_identity]

variable {N : ℕ}

structure CubicMoments
    (w : Fin N → ℝ)
    (t : Fin N → Fin n → ℝ) : Prop where
  first : ∀ i, ∑ m, w m * (1 - t m i) = 1 / 2
  second : ∀ i j, i ≠ j →
    ∑ m, w m * ((1 - t m i) * (1 - t m j)) =
      (1 / 2) * (1 / 2)
  third : ∀ i j k, i ≠ j → i ≠ k → j ≠ k →
    ∑ m, w m * ((1 - t m i) *
      ((1 - t m j) * (1 - t m k))) =
      (1 / 2) * ((1 / 2) * (1 / 2))

theorem Q_fair_value :
    Q (fun _ : Fin n => (1 : ℝ) / 2) =
      (n : ℝ) * ((n : ℝ) - ((n % 2 : ℕ) : ℝ)) / 2 := by
  have hm : ((n : ℤ) % 2 : ℤ) = ((n % 2 : ℕ) : ℤ) := by omega
  have hmr : (((n : ℤ) % 2 : ℤ) : ℝ) = ((n % 2 : ℕ) : ℝ) := by
    have := congrArg (Int.cast : ℤ → ℝ) hm
    simpa only [Int.cast_natCast] using this
  simp only [Q, cubic, topC, firstC, secondC, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  push_cast
  rw [hmr]
  ring

theorem Q_mean
    (w : Fin N → ℝ) (t : Fin N → Fin n → ℝ)
    (hw : ∑ m, w m = 1) (hm : CubicMoments w t) :
    ∑ m, w m * Q (t m) =
      (n : ℝ) * ((n : ℝ) - ((n % 2 : ℕ) : ℝ)) / 2 := by
  let x := fun m i => 1 - t m i
  let c := fun _ : Fin n => (1 : ℝ) / 2

  have h1 :
      (∑ m, w m * (∑ i, x m i)) = ∑ i, c i := by
    simp only [mul_sum]
    rw [sum_comm]
    refine sum_congr rfl ?_
    intro i _
    exact hm.first i

  have h2 :
      (∑ m, w m * pairs univ (x m)) = pairs univ c := by
    unfold pairs
    simp only [mul_sum]
    rw [sum_comm]
    refine sum_congr rfl ?_
    intro i _
    rw [sum_comm]
    refine sum_congr rfl ?_
    intro j hj
    exact hm.second i j (mem_erase.mp hj).1.symm

  have h3 :
      (∑ m, w m * triples (x m)) = triples c := by
    unfold triples
    simp only [mul_sum]
    rw [sum_comm]
    refine sum_congr rfl ?_
    intro i _
    rw [sum_comm]
    refine sum_congr rfl ?_
    intro j hj
    rw [sum_comm]
    refine sum_congr rfl ?_
    intro k hk
    have hij : i ≠ j := (mem_erase.mp hj).1.symm
    have hjk : j ≠ k := (mem_erase.mp hk).1.symm
    have hik : i ≠ k :=
      (mem_erase.mp (mem_erase.mp hk).2).1.symm
    exact hm.third i j k hij hik hjk

  have hq (m : Fin N) :
      w m * Q (t m) =
        w m * (topC n : ℝ) +
        (firstC n : ℝ) * (w m * ∑ i, x m i) +
        (secondC n : ℝ) * (w m * pairs univ (x m)) -
        4 * (w m * triples (x m)) := by
    rw [Q_expansion]
    dsimp only [x]
    ring

  have he : (∑ m, w m * Q (t m)) = Q c := by
    simp only [hq, sum_sub_distrib, sum_add_distrib]
    rw [← sum_mul, ← mul_sum, ← mul_sum, ← mul_sum,
      hw, h1, h2, h3, Q_expansion]
    have hc : (fun i => 1 - c i) = c := by
      funext i
      norm_num [c]
    rw [hc, one_mul]

  rw [he]
  exact Q_fair_value

theorem topC_positive (hn : 9 ≤ n) :
    0 < (topC n : ℝ) := by
  have h1 : (0 : ℝ) < n := by
    exact_mod_cast (show 0 < n by omega)
  have h2 : ((n % 2 : ℕ) : ℝ) < (n : ℝ) := by
    exact_mod_cast (show n % 2 < n by omega)
  have h3 : (1 : ℝ) ≤ n := by
    exact_mod_cast (show 1 ≤ n by omega)
  unfold topC
  push_cast
  exact mul_pos h1
    (sub_pos.mpr (lt_of_lt_of_le h2
      (by nlinarith only [h3])))

theorem normalization_identity (n : ℕ) :
    (4 * ((n : ℝ) + ((n % 2 : ℕ) : ℝ))) *
      ((n : ℝ) * ((n : ℝ) - ((n % 2 : ℕ) : ℝ)) / 2) =
        2 * (topC n : ℝ) := by
  have ha : n % 2 = 0 ∨ n % 2 = 1 := by omega
  rcases ha with h | h <;> simp [topC, h] <;> ring

structure MotifData
    (w : Fin N → ℝ)
    (t : Fin N → Fin N → Fin n → ℝ)
    (H : Fin N → Fin N → ℝ) : Prop where
  positive : ∀ m, 0 < w m
  total : ∑ m, w m = 1
  box : ∀ j m, t j m ∈ Set.Icc (0 : Fin n → ℝ) 1
  diagonal : ∀ j, t j j = 1
  halfDiagonal : ∀ j, H j j = 1
  halfSquare : ∀ j m, H j m ^ 2 = ∏ i, t j m i
  halfMean : ∀ j, ∑ m, w m * H j m = 0
  moments : ∀ j, CubicMoments w (t j)

theorem motif_atom_bound
    (hn : 9 ≤ n) (hn' : n ≤ 15)
    {w : Fin N → ℝ}
    {t : Fin N → Fin N → Fin n → ℝ}
    {H : Fin N → Fin N → ℝ}
    (h : MotifData w t H) (j : Fin N) :
    (4 * ((n : ℝ) + ((n % 2 : ℕ) : ℝ))) * w j ≤ 1 := by
  have hF := topC_positive hn

  have hnonneg (m : Fin N) :
      0 ≤ w m * (Q (t j m) + (topC n : ℝ) * H j m) := by
    have hq := Q_majorizes_product hn hn' (t j m) (h.box j m)
    rw [← h.halfSquare j m, Real.sqrt_sq_eq_abs] at hq
    have ha := mul_le_mul_of_nonneg_left
      (neg_le_abs (H j m)) hF.le
    apply mul_nonneg (h.positive m).le
    linarith only [hq, ha]

  have hb :
      w j * (Q (t j j) + (topC n : ℝ) * H j j) ≤
        ∑ m, w m * (Q (t j m) + (topC n : ℝ) * H j m) :=
    single_le_sum
      (f := fun m => w m * (Q (t j m) + (topC n : ℝ) * H j m))
      (fun m _ => hnonneg m) (mem_univ j)

  have hdiag : Q (t j j) = (topC n : ℝ) := by
    rw [h.diagonal]
    simp [Q, cubic]

  have he :
      (∑ m, w m * (Q (t j m) + (topC n : ℝ) * H j m)) =
        (n : ℝ) * ((n : ℝ) - ((n % 2 : ℕ) : ℝ)) / 2 := by
    have hr (m : Fin N) :
        w m * (Q (t j m) + (topC n : ℝ) * H j m) =
          w m * Q (t j m) + (topC n : ℝ) * (w m * H j m) := by
      ring
    simp only [hr, sum_add_distrib]
    rw [← mul_sum, h.halfMean,
      Q_mean w (t j) h.total (h.moments j)]
    ring

  rw [he, hdiag, h.halfDiagonal, mul_one] at hb

  have hn0 : (0 : ℝ) < n := by
    exact_mod_cast (show 0 < n by omega)
  have ha : ((n % 2 : ℕ) : ℝ) < (n : ℝ) := by
    exact_mod_cast (show n % 2 < n by omega)
  have hm :
      0 < (n : ℝ) * ((n : ℝ) - ((n % 2 : ℕ) : ℝ)) / 2 :=
    div_pos (mul_pos hn0 (sub_pos.mpr ha)) (by norm_num)

  apply le_of_mul_le_mul_right _ hm
  rw [mul_right_comm, normalization_identity, one_mul]
  linarith only [hb]

theorem support_bound
    (hn : 9 ≤ n) (hn' : n ≤ 15)
    {w : Fin N → ℝ}
    {t : Fin N → Fin N → Fin n → ℝ}
    {H : Fin N → Fin N → ℝ}
    (h : MotifData w t H) :
    4 * (n + n % 2) ≤ N := by
  have hs :
      (∑ j, (4 * ((n : ℝ) + ((n % 2 : ℕ) : ℝ))) * w j) ≤
        ∑ _j : Fin N, (1 : ℝ) := by
    refine sum_le_sum ?_
    intro j _
    exact motif_atom_bound hn hn' h j
  rw [← mul_sum, h.total, mul_one, sum_const,
    Finset.card_fin, nsmul_eq_mul, mul_one] at hs
  exact_mod_cast hs

end

end Complex22Dn
