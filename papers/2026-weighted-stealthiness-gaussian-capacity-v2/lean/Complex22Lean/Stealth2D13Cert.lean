-- Stealth2D13Cert.lean
-- DRAFT — UNCOMPILED pending desktop lake build.

import Complex22Lean.Stealth2D10Cert
import Mathlib.Analysis.InnerProductSpace.Orthonormal
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Matrix.Spectrum
import Mathlib.LinearAlgebra.Matrix.Trace

noncomputable section
open Real Finset
open scoped BigOperators

namespace Complex22Stealth2D13

open Complex22StealthCert

/- Exact vertices and Walsh transforms. -/

def A : Fin 14 → ℤ :=
  ![12012, 6006, 5379, 1645, 1404, 0, 0, 0, 0,
    598, 357, 627, 0, 0]

def V (j : ℕ) : ℤ :=
  if h : j < 14 then A ⟨j, h⟩ else 0

def B (j : ℕ) : ℤ :=
  let s : ℤ := 13 - 2 * (j : ℤ)
  (s ^ 2 - 1) * (s ^ 2 - 9) * (s + 11) * (s + 13)

theorem V_zero : V 0 = 12012 := by decide
theorem B_zero : B 0 = 16773120 := by decide

theorem B_vertices (j : Fin 14) :
    0 ≤ B j ∧ B j ≤ 16773120 := by
  fin_cases j <;> decide +kernel

def walNum (W : ℕ → ℤ) (r : ℕ) : ℤ :=
  isum (fun i =>
    isum (fun j =>
      (-1 : ℤ) ^ i *
        (Nat.fast_choose r i : ℤ) *
        (Nat.fast_choose (13 - r) j : ℤ) *
        W (i + j)) (14 - r)) (r + 1)

def wal (W : ℕ → ℤ) (r : ℕ) : ℚ :=
  (walNum W r : ℚ) / (8192 * (W 0 : ℚ))

theorem walNum_eq (W : ℕ → ℤ) (r : ℕ) :
    walNum W r =
      ∑ i ∈ Finset.range (r + 1),
        ∑ j ∈ Finset.range (14 - r),
          (-1 : ℤ) ^ i *
            (r.choose i : ℤ) *
            ((13 - r).choose j : ℤ) * W (i + j) := by
  unfold walNum
  simp only [isum_eq, Nat.choose_eq_fast_choose]

def c : Fin 14 → ℚ :=
  ![5 / 192, 67 / 8736, 1 / 192, 179 / 128128,
    0, -1 / 64064, 0, -1 / 36608, 0, 0, 0,
    1 / 1248, 1 / 192, 1 / 192]

def d : Fin 14 → ℚ :=
  ![1 / 224, 15 / 5824, 19 / 11648, 5 / 5824,
    3 / 7280, 1 / 5824, 1 / 23296, 0, 0, 0, 0, 0, 0, 0]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem walsh_table (r : Fin 14) :
    wal V r = c r ∧ wal B r = d r := by
  fin_cases r <;> decide +kernel

theorem companion_walsh (r : Fin 14) :
    0 ≤ wal B r ∧ (7 ≤ r.val → wal B r = 0) := by
  rw [(walsh_table r).2]
  fin_cases r <;> norm_num [d]

theorem walsh_scale :
    c 0 + c 13 = 1 / 32 ∧
    c 12 = c 13 ∧ 13 * c 11 = 2 * c 13 := by
  decide +kernel

/- The cleared-denominator inverse Walsh identity. -/

set_option maxHeartbeats 2000000 in
theorem vertex_scaled (j : Fin 14) :
    64 * A j =
      20020 + 5896 * K 13 1 j + 4004 * K 13 2 j +
      1074 * K 13 3 j - 12 * K 13 5 j - 21 * K 13 7 j +
      616 * K 13 11 j + 4004 * K 13 12 j +
      4004 * K 13 13 j := by
  fin_cases j <;> decide +kernel

theorem vertex_scaled_nat (j : ℕ) (hj : j ≤ 13) :
    64 * V j =
      20020 + 5896 * K 13 1 j + 4004 * K 13 2 j +
      1074 * K 13 3 j - 12 * K 13 5 j - 21 * K 13 7 j +
      616 * K 13 11 j + 4004 * K 13 12 j +
      4004 * K 13 13 j := by
  have h : j < 14 := by omega
  rw [V, dif_pos h]
  exact vertex_scaled ⟨j, h⟩

set_option maxHeartbeats 1000000 in
theorem bern_scaled (l : List ℝ) (j : ℕ)
    (hj : j + l.length ≤ 13) :
    64 * bern V l j =
      20020 + 5896 * bern (K 13 1) l j +
      4004 * bern (K 13 2) l j +
      1074 * bern (K 13 3) l j -
      12 * bern (K 13 5) l j -
      21 * bern (K 13 7) l j +
      616 * bern (K 13 11) l j +
      4004 * bern (K 13 12) l j +
      4004 * bern (K 13 13) l j := by
  induction l generalizing j with
  | nil =>
    simp only [bern]
    have h := congrArg (fun z : ℤ => (z : ℝ))
      (vertex_scaled_nat j (by simpa using hj))
    push_cast at h
    exact h
  | cons x l ih =>
    simp only [List.length_cons] at hj
    have h₀ := ih j (by omega)
    have h₁ := ih (j + 1) (by omega)
    simp only [bern]
    linear_combination x * h₀ + (1 - x) * h₁

/- Integer certificate for the quadratic majorant.
   Numerator v, denominator 1+v.
   Every list has exactly 4*k+1 entries. -/

def R (k : ℕ) : Coeff :=
  let X : Coeff := [0, 1]
  let Y : Coeff := [1, 1]
  let f := gap V k X Y
  let g := gap B k X Y
  plus
    (scale 562675109068800
      (times (ppow (times Y Y) k) f))
    (scale (-12012) (times g g))

set_option maxRecDepth 18000 in
set_option maxHeartbeats 16000000 in
theorem R_checked (k : Fin 14) :
    (R k).length = 4 * k.val + 1 ∧ good (R k) = true := by
  fin_cases k <;> decide +kernel

theorem R_coeff_nonneg (k : Fin 14) :
    ∀ a ∈ R k, 0 ≤ a := by
  have h := (R_checked k).2
  simpa [good] using h

theorem coefficient_count :
    (∑ k ∈ Finset.range 13, (4 * (k + 1) + 1)) = 377 := by
  decide +kernel

def major (k : ℕ) (y : ℝ) : ℝ :=
  562675109068800 * P V k y - 12012 * P B k y ^ 2

theorem major_scale :
    (562675109068800 : ℤ) = 2 * B 0 ^ 2 := by
  decide +kernel

set_option maxHeartbeats 600000 in
theorem R_eval (k : ℕ) (v y : ℝ)
    (he : v = y * (1 + v)) :
    ev v (R k) = (1 + v) ^ (4 * k) * major k y := by
  have hx : ev v [0, 1] = y * (1 + v) := by
    simpa [ev] using he
  have hy : ev v [1, 1] = 1 + v := by
    simp [ev]
  have hf := ev_gap V k [0, 1] [1, 1] v y (1 + v) hx hy
  have hg := ev_gap B k [0, 1] [1, 1] v y (1 + v) hx hy
  have hpow :
      (1 + v) ^ (4 * k) = (((1 + v) ^ 2) ^ k) ^ 2 := by
    rw [← pow_mul, ← pow_mul]
    congr 1
    omega
  dsimp only [R]
  rw [ev_plus, ev_scale, ev_scale, ev_times,
    ev_ppow, ev_times, hy, hf, ev_times, hg]
  push_cast
  rw [hpow]
  unfold major
  rw [← sq (1 + v)]
  ring

theorem R_eval_fraction (k : ℕ) (v : ℝ) (hv : 0 ≤ v) :
    ev v (R k) =
      (1 + v) ^ (4 * k) * major k (v / (1 + v)) := by
  apply R_eval
  exact (div_mul_cancel₀ _ (by positivity : 1 + v ≠ 0)).symm

theorem major_nonneg (k : ℕ) (hk : k ≤ 13)
    (y : ℝ) (hy : 0 ≤ y) (hy1 : y ≤ 1) :
    0 ≤ major k y := by
  by_cases h : y = 1
  · subst y
    simp [major, P_one]
  have hd : 0 < 1 - y := sub_pos.mpr (lt_of_le_of_ne hy1 h)
  let v := y / (1 - y)
  have hv : 0 ≤ v := div_nonneg hy hd.le
  have he : v = y * (1 + v) := by
    dsimp [v]
    field_simp [hd.ne']
    ring
  have hc := (R_checked ⟨k, by omega⟩).2
  have hp := ev_good v hv (R k) hc
  rw [R_eval k v y he] at hp
  exact nonneg_of_mul_nonneg_right hp (by positivity)

/- Pointwise companion-kernel inequality. -/

def F (z : Fin 13 → ℝ) : ℝ :=
  bern V (coords z) 0 / 12012

def G (z : Fin 13 → ℝ) : ℝ :=
  bern B (coords z) 0 / 16773120

def gram (z : Fin 13 → ℝ) : ℝ :=
  (G z + half z) / 2

theorem G_bounds (z : Fin 13 → ℝ) :
    0 ≤ G z ∧ G z ≤ 1 := by
  have hv : ∀ i, 0 ≤ i → i ≤ 0 + (coords z).length →
      (0 : ℝ) ≤ (B i : ℝ) ∧ (B i : ℝ) ≤ 16773120 := by
    intro i _ hi
    rw [coords_length] at hi
    have h := B_vertices ⟨i, by omega⟩
    exact_mod_cast h
  have h := bern_bounds B (coords z) 0 0 16773120
    (coords_cube z) hv
  unfold G
  constructor
  · exact div_nonneg h.1 (by norm_num)
  · exact (div_le_one (by norm_num : (0 : ℝ) < 16773120)).mpr h.2

set_option maxHeartbeats 1000000 in
theorem quadratic_cube (l : List ℝ)
    (hl : Cube l) (hn : l.length ≤ 13)
    (h : ℝ) (hh : h ^ 2 = l.prod) :
    0 ≤ 562675109068800 * (bern V l 0 - 12012 * |h|) -
      12012 * (bern B l 0 - 16773120 * |h|) ^ 2 := by
  obtain ⟨k, m, y, hy, hy1, hlen, hp, hmin⟩ :=
    fixed_product_smoothing V B
      562675109068800 12012 (12012 * |h|) (16773120 * |h|)
      (by norm_num) l hl
  have he : y ^ k = |h| := by
    apply (sq_eq_sq₀ (pow_nonneg hy _) (abs_nonneg h)).mp
    rw [sq_abs, hp, hh]
  have hk : k ≤ 13 := by omega
  have hP := major_nonneg k hk y hy hy1
  unfold major P at hP
  rw [V_zero, B_zero, he] at hP
  push_cast at hP
  have hm := hmin l hl rfl rfl
  unfold obj at hm
  exact hP.trans hm

theorem quadratic_majorant (z : Fin 13 → ℝ) :
    0 ≤ 2 * (F z - |half z|) - (G z - |half z|) ^ 2 := by
  have h := quadratic_cube (coords z) (coords_cube z)
    (coords_length z).le (half z) (coords_prod z).symm
  unfold F G
  have he :
      562675109068800 * (bern V (coords z) 0 - 12012 * |half z|) -
        12012 * (bern B (coords z) 0 - 16773120 * |half z|) ^ 2 =
      (12012 * (16773120 : ℝ) ^ 2) *
        (2 * (bern V (coords z) 0 / 12012 - |half z|) -
          (bern B (coords z) 0 / 16773120 - |half z|) ^ 2) := by
    ring
  rw [he] at h
  exact nonneg_of_mul_nonneg_right h (by norm_num)

theorem F_majorant (z : Fin 13 → ℝ) :
    |half z| ≤ F z := by
  have h := quadratic_majorant z
  linarith [sq_nonneg (G z - |half z|)]

theorem F_half_nonneg (z : Fin 13 → ℝ) :
    0 ≤ F z + half z := by
  linarith [F_majorant z, neg_le_abs (half z)]

theorem gram_sq (z : Fin 13 → ℝ) :
    gram z ^ 2 ≤ (1 / 2) * (F z + half z) := by
  have h := quadratic_majorant z
  have hg := (G_bounds z).2
  unfold gram
  rcases le_total 0 (half z) with hz | hz
  · rw [abs_of_nonneg hz] at h
    nlinarith [mul_le_mul_of_nonneg_right hg hz]
  · rw [abs_of_nonpos hz] at h
    nlinarith

theorem F_zero : F 0 = 1 := by
  unfold F
  rw [coords_zero, bern_all_ones, V_zero]
  norm_num

theorem G_zero : G 0 = 1 := by
  unfold G
  rw [coords_zero, bern_all_ones, B_zero]
  norm_num

theorem gram_zero : gram 0 = 1 := by
  unfold gram
  rw [G_zero, half_zero]
  norm_num

theorem gram_neg (z : Fin 13 → ℝ) :
    gram (-z) = gram z := by
  simp only [gram, G, coords_neg, half_neg]

/- Z03 (8). The character index records the omitted coordinates.
   The ordered omitted-pair sum counts every pair twice. -/

abbrev Coord13 := Fin 13
abbrev Sign13 := Coord13 → Bool

def omit13 (a : Coord13) :
    Option (Coord13 ⊕ {j : Coord13 // j ≠ a}) → Finset Coord13
  | none => ∅
  | some (.inl i) => {i}
  | some (.inr j) => {a, j.val}

section Bessel

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

def energy13 (χ : Sign13 → Finset Coord13 → E) (x : E)
    (s : Sign13) (u : Finset Coord13) : ℝ :=
  ‖inner ℂ (χ s u) x‖ ^ 2

set_option maxHeartbeats 1000000 in
theorem bessel13 (χ : Sign13 → Finset Coord13 → E) (x : E)
    (hx : ‖x‖ = 1)
    (ho : ∀ s a, Orthonormal ℂ (fun i => χ s (omit13 a i)))
    (M13 M12 M11 : ℝ)
    (h13 : M13 = (∑ s, energy13 χ x s ∅) / 8192)
    (h12 : M12 = (∑ s, ∑ i, energy13 χ x s {i}) / 8192)
    (h11 : M11 = (∑ s, ∑ a, ∑ j : {j : Coord13 // j ≠ a},
      energy13 χ x s {a, j.val}) / 8192 / 2) :
    M13 + M12 + (2 / 13) * M11 ≤ 1 := by
  have per (s : Sign13) (a : Coord13) :
      energy13 χ x s ∅ + ((∑ i, energy13 χ x s {i}) +
        ∑ j : {j : Coord13 // j ≠ a}, energy13 χ x s {a, j.val}) ≤ 1 := by
    simpa only [Fintype.sum_option, Fintype.sum_sum_type, omit13,
      energy13, hx, one_pow] using
        (ho s a).sum_inner_products_le (s := univ) x
  have ht := Finset.sum_le_sum (s := (univ : Finset Sign13)) fun s _ =>
    Finset.sum_le_sum (s := (univ : Finset Coord13)) fun a _ => per s a
  have hs : Fintype.card Sign13 = 8192 := by
    norm_num [Sign13, Coord13, Fintype.card_fun]
  simp only [Finset.sum_add_distrib, Finset.sum_const,
    Finset.card_univ, hs, Fintype.card_fin,
    nsmul_eq_mul, ← Finset.mul_sum] at ht
  push_cast at ht
  rw [h13, h12, h11]
  linarith only [ht]

end Bessel

/- Averaging the pointwise certificate. -/

section Support

variable {ι : Type*} [Fintype ι]

set_option maxHeartbeats 1000000 in
theorem averaged_F (w : ι → ℝ) (x : ι → Fin 13 → ℝ)
    (hw : ∑ i, w i = 1)
    (h1 : moment w x 1 = 0)
    (h2 : moment w x 2 = 0)
    (h3 : moment w x 3 = 0)
    (h5 : 0 ≤ moment w x 5)
    (h7 : 0 ≤ moment w x 7)
    (hb : moment w x 13 + moment w x 12 +
      (2 / 13) * moment w x 11 ≤ 1) :
    av w (fun i j => F (x i - x j)) ≤ 1 / 32 := by
  have he (i j : ι) :
      768768 * F (x i - x j) =
        20020 + 5896 * bern (K 13 1) (coords (x i - x j)) 0 +
        4004 * bern (K 13 2) (coords (x i - x j)) 0 +
        1074 * bern (K 13 3) (coords (x i - x j)) 0 -
        12 * bern (K 13 5) (coords (x i - x j)) 0 -
        21 * bern (K 13 7) (coords (x i - x j)) 0 +
        616 * bern (K 13 11) (coords (x i - x j)) 0 +
        4004 * bern (K 13 12) (coords (x i - x j)) 0 +
        4004 * bern (K 13 13) (coords (x i - x j)) 0 := by
    have h := bern_scaled (coords (x i - x j)) 0
      (by simp [coords_length])
    unfold F
    linarith only [h]
  have e := congrArg (av w) (funext fun i => funext fun j => he i j)
  simp only [av_add, av_sub, av_mul, av_const w hw] at e
  unfold moment at h1 h2 h3 h5 h7 hb
  linarith only [e, h1, h2, h3, h5, h7, hb]

theorem support64 (w : ι → ℝ) (x : ι → Fin 13 → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (hf : av w (fun i j => F (x i - x j)) ≤ 1 / 32)
    (hh : av w (fun i j => half (x i - x j)) = 0) :
    (∑ i, w i ^ 2) ≤ 1 / 64 ∧ 64 ≤ Fintype.card ι := by
  have hd := diagonal_bound w hw
    (fun i j => F (x i - x j) + half (x i - x j)) 2
    (fun i j => F_half_nonneg _)
    (fun i => by dsimp only; rw [sub_self, F_zero, half_zero]; norm_num)
  rw [av_add] at hd
  have h : (∑ i, w i ^ 2) ≤ 1 / 64 := by
    linarith
  exact ⟨h, support_bound w hs 64 (by norm_num) (by norm_num; exact h)⟩

theorem support64_from_moments
    (w : ι → ℝ) (x : ι → Fin 13 → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (h1 : moment w x 1 = 0)
    (h2 : moment w x 2 = 0)
    (h3 : moment w x 3 = 0)
    (h5 : 0 ≤ moment w x 5)
    (h7 : 0 ≤ moment w x 7)
    (hb : moment w x 13 + moment w x 12 +
      (2 / 13) * moment w x 11 ≤ 1)
    (hh : av w (fun i j => half (x i - x j)) = 0) :
    (∑ i, w i ^ 2) ≤ 1 / 64 ∧ 64 ≤ Fintype.card ι :=
  support64 w x hw hs
    (averaged_F w x hs h1 h2 h3 h5 h7 hb) hh

theorem gram_energy (w : ι → ℝ) (x : ι → Fin 13 → ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (hf : av w (fun i j => F (x i - x j)) ≤ 1 / 32)
    (hh : av w (fun i j => half (x i - x j)) = 0) :
    av w (fun i j => gram (x i - x j) ^ 2) ≤ 1 / 64 := by
  have h := av_mono w hw
    (fun i j => gram (x i - x j) ^ 2)
    (fun i j => (1 / 2) * (F (x i - x j) + half (x i - x j)))
    (fun i j => gram_sq _)
  rw [av_mul, av_add] at h
  linarith

end Support

/- Trace-rank inequality, using the nonzero eigenvalues. -/

section TraceRank

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

set_option maxHeartbeats 1000000 in
theorem trace_rank_sq (A : Matrix ι ι ℝ) (h : A.IsHermitian) :
    A.trace ^ 2 ≤ (A.rank : ℝ) * (A * A).trace := by
  let U : Matrix ι ι ℝ := h.eigenvectorUnitary
  have hu : U * star U = 1 :=
    unitary.coe_mul_star_self h.eigenvectorUnitary
  have hd : star U * A * U = Matrix.diagonal h.eigenvalues := by
    simpa only [U, RCLike.ofReal_real_eq_id, Function.id_comp] using
      h.star_mul_self_mul_eq_diagonal
  have ht : A.trace = ∑ i, h.eigenvalues i := by
    simpa only [RCLike.ofReal_real_eq_id, id_eq] using
      h.trace_eq_sum_eigenvalues
  have hsq : (A * A).trace = ∑ i, h.eigenvalues i ^ 2 := by
    calc
      _ = Matrix.trace (star U * (A * (U * star U) * A) * U) := by
        rw [hu, mul_one, Matrix.trace_mul_cycle, hu, one_mul]
      _ = Matrix.trace ((star U * A * U) * (star U * A * U)) := by
        simp only [Matrix.mul_assoc]
      _ = _ := by
        rw [hd, Matrix.diagonal_mul_diagonal, Matrix.trace_diagonal]
        simp only [sq]
  rw [ht, hsq, h.rank_eq_card_non_zero_eigs, Fintype.card_subtype]
  have hc := sq_sum_le_card_mul_sum_sq (f := h.eigenvalues)
    (s := univ.filter fun i => h.eigenvalues i ≠ 0)
  rw [Finset.sum_filter_ne_zero, Finset.sum_filter_of_ne] at hc
  · exact hc
  · intro i _ hn hi
    exact hn (by rw [hi]; norm_num)

theorem trace_rank64 (A : Matrix ι ι ℝ) (h : A.IsHermitian)
    (h1 : A.trace = 1) (h2 : (A * A).trace ≤ 1 / 64) :
    64 ≤ A.trace ^ 2 / (A * A).trace ∧
    A.trace ^ 2 / (A * A).trace ≤ (A.rank : ℝ) ∧
    64 ≤ A.rank := by
  have hc := trace_rank_sq A h
  have hp : 0 < (A * A).trace := by
    apply lt_of_not_ge
    intro hz
    have hn := mul_nonpos_of_nonneg_of_nonpos
      (Nat.cast_nonneg A.rank) hz
    rw [h1] at hc
    linarith only [hc, hn]
  have hl : 64 ≤ A.trace ^ 2 / (A * A).trace := by
    apply (le_div_iff₀ hp).mpr
    rw [h1]
    linarith only [h2]
  have hu : A.trace ^ 2 / (A * A).trace ≤ (A.rank : ℝ) :=
    (div_le_iff₀ hp).mpr hc
  exact ⟨hl, hu, by exact_mod_cast hl.trans hu⟩

def weighted13 (w : ι → ℝ) (K : ι → ι → ℝ) : Matrix ι ι ℝ :=
  Matrix.of fun i j => Real.sqrt (w i * w j) * K i j

theorem weighted_rank64 (w : ι → ℝ) (K : ι → ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (hk : ∀ i j, K j i = K i j) (hd : ∀ i, K i i = 1)
    (hb : (∑ i, ∑ j, w i * w j * K i j ^ 2) ≤ 1 / 64) :
    64 ≤ (weighted13 w K).rank := by
  let A := weighted13 w K
  have sym (i j : ι) : A j i = A i j := by
    change Real.sqrt (w j * w i) * K j i =
      Real.sqrt (w i * w j) * K i j
    rw [mul_comm (w j) (w i), hk i j]
  have herm : A.IsHermitian :=
    Matrix.IsHermitian.ext fun i j => by
      rw [star_trivial, sym i j]
  have ht : A.trace = 1 := by
    rw [Matrix.trace, ← hs]
    refine Finset.sum_congr rfl fun i _ => ?_
    change Real.sqrt (w i * w i) * K i i = w i
    rw [hd i, mul_one, Real.sqrt_mul_self (hw i)]
  have ht2 : (A * A).trace ≤ 1 / 64 := by
    refine le_trans (le_of_eq ?_) hb
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun i _ =>
      Finset.sum_congr rfl fun j _ => ?_
    rw [sym i j, ← sq]
    change (Real.sqrt (w i * w j) * K i j) ^ 2 = _
    rw [mul_pow, Real.sq_sqrt (mul_nonneg (hw i) (hw j))]
  exact (trace_rank64 A herm ht ht2).2.2

theorem certificate_rank64 (w : ι → ℝ)
    (x : ι → Fin 13 → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (hf : av w (fun i j => F (x i - x j)) ≤ 1 / 32)
    (hh : av w (fun i j => half (x i - x j)) = 0) :
    64 ≤ (weighted13 w (fun i j => gram (x i - x j))).rank := by
  apply weighted_rank64 w _ hw hs
  · intro i j
    rw [← neg_sub (x i) (x j), gram_neg]
  · intro i
    rw [sub_self, gram_zero]
  · exact gram_energy w x hw hf hh

end TraceRank

/- Exact density comparison. -/

theorem integer_benchmark :
    (31 : ℕ) ^ 2 < 18 ^ 2 * 3 ∧
      (18 : ℕ) ^ 2 * 3 < 32 ^ 2 := by
  norm_num

theorem density_comparison :
    (1 : ℝ) / 32 < 1 / (18 * Real.sqrt 3) ∧
      (1 : ℝ) / (18 * Real.sqrt 3) < 1 / 31 := by
  have hs := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)
  have hp : 0 < Real.sqrt 3 := by positivity
  have hu : 18 * Real.sqrt 3 < 32 := by
    nlinarith
  have hl : 31 < 18 * Real.sqrt 3 := by
    nlinarith
  constructor
  · rw [div_lt_div_iff₀ (by norm_num : (0 : ℝ) < 32)
      (by positivity : 0 < 18 * Real.sqrt 3)]
    simpa using hu
  · rw [div_lt_div_iff₀ (by positivity : 0 < 18 * Real.sqrt 3)
      (by norm_num : (0 : ℝ) < 31)]
    simpa using hl

end Complex22Stealth2D13
