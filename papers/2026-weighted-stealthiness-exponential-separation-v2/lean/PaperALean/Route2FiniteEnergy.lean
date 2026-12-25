/- DRAFT — UNCOMPILED pending desktop lake build -/

import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

noncomputable section
open Real Finset
open scoped BigOperators

namespace Complex22Route2Finite

/- W6 §3.2, equations (25)–(31).
   Gaussian parameters here include the factor π when used for W6.
   The ambient coordinate space is Fin d → ℝ. -/

variable {d m : ℕ}

def distSq (x y : Fin d → ℝ) : ℝ :=
  ∑ k, (x k - y k) ^ 2

def G (a : ℝ) (x y : Fin d → ℝ) : ℝ :=
  Real.exp (-a * distSq x y)

def midpointVec (x y : Fin d → ℝ) : Fin d → ℝ :=
  fun k => (x k + y k) / 2

def centeredDot (x y p : Fin d → ℝ) : ℝ :=
  ∑ k, (x k - p k) * (y k - p k)

def energy (a : ℝ) (x : Fin m → Fin d → ℝ)
    (w : Fin m → ℝ) : ℝ :=
  ∑ i, ∑ j, w i * w j * G a (x i) (x j)

theorem distSq_nonneg (x y : Fin d → ℝ) :
    0 ≤ distSq x y :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem distSq_symm (x y : Fin d → ℝ) :
    distSq x y = distSq y x := by
  unfold distSq
  apply Finset.sum_congr rfl
  intro k _
  ring

theorem G_pos (a : ℝ) (x y : Fin d → ℝ) :
    0 < G a x y :=
  Real.exp_pos _

theorem G_symm (a : ℝ) (x y : Fin d → ℝ) :
    G a x y = G a y x := by
  unfold G
  rw [distSq_symm x y]

theorem G_antitone {a b : ℝ} (hab : a ≤ b)
    (x y : Fin d → ℝ) :
    G b x y ≤ G a x y := by
  unfold G
  apply Real.exp_le_exp.mpr
  exact mul_le_mul_of_nonneg_right (neg_le_neg hab)
    (distSq_nonneg x y)

-- This theorem actually holds for every real a.
theorem energy_nonneg (a : ℝ) (x : Fin m → Fin d → ℝ)
    (w : Fin m → ℝ) (hw : ∀ i, 0 ≤ w i) :
    0 ≤ energy a x w := by
  unfold energy
  exact Finset.sum_nonneg fun i _ =>
    Finset.sum_nonneg fun j _ =>
      mul_nonneg (mul_nonneg (hw i) (hw j)) (G_pos a (x i) (x j)).le

theorem weighted_gaussian_energy_nonneg {a : ℝ} (_ha : 0 < a)
    (x : Fin m → Fin d → ℝ) (w : Fin m → ℝ)
    (hw : ∀ i, 0 ≤ w i) :
    0 ≤ ∑ i, ∑ j, w i * w j *
      Real.exp (-a * ∑ k, (x i k - x j k) ^ 2) :=
  energy_nonneg a x w hw

-- Gaussian packet completion, first in one coordinate.

theorem packet_square_coord (t x y : ℝ) :
    (t - x) ^ 2 + (t - y) ^ 2 =
      2 * (t - (x + y) / 2) ^ 2 + (x - y) ^ 2 / 2 := by
  ring

theorem packet_square (t x y : Fin d → ℝ) :
    distSq t x + distSq t y =
      2 * distSq t (midpointVec x y) + distSq x y / 2 := by
  unfold distSq midpointVec
  rw [← Finset.sum_add_distrib]
  have h := Finset.sum_congr
    (s₁ := (Finset.univ : Finset (Fin d))) rfl
    (fun k _ => packet_square_coord (t k) (x k) (y k))
  rw [h, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp only [div_eq_mul_inv, Finset.sum_mul]

-- Exact product identity for two packets with exponent -2a.
theorem packet_product (a : ℝ) (t x y : Fin d → ℝ) :
    G (2 * a) t x * G (2 * a) t y =
      G (4 * a) t (midpointVec x y) * G a x y := by
  unfold G
  rw [← Real.exp_add, ← Real.exp_add]
  congr 1
  have h := packet_square t x y
  linear_combination -2 * a * h

-- The real and phase parts of the W6 mixed overlap, coordinatewise.
theorem mixed_packet_square {a b : ℝ} (ha : 0 < a)
    (hcircle : a ^ 2 + b ^ 2 = 1) (w x y : ℝ) :
    ((1 - b) / a) * (x - y) ^ 2 +
        (b / a) * (w - (x - y)) ^ 2 +
        ((1 - b) / a) * w ^ 2 =
      (w - b * (x - y)) ^ 2 / a + a * (x - y) ^ 2 := by
  field_simp [ha.ne']
  linear_combination -(x - y) ^ 2 * hcircle

theorem mixed_packet_phase (b w x y r : ℝ) :
    (x + y - 2 * r) * w =
      (x + y - 2 * r) * (w - b * (x - y)) +
        b * ((x - r) ^ 2 - (y - r) ^ 2) := by
  ring

theorem mixed_packet_distance (x y r : ℝ) :
    (x - y) ^ 2 + (x + y - 2 * r) ^ 2 =
      2 * ((x - r) ^ 2 + (y - r) ^ 2) := by
  ring

-- The H-packet overlap used in W6 (30).
theorem overlap_exponent_coord (D p q : ℝ) :
    D / 4 * (p - q) ^ 2 +
        (1 / D) * ((p + q) / 2) ^ 2 =
      (D - 1 / D) / 4 * (p - q) ^ 2 +
        (1 / D) / 2 * p ^ 2 + (1 / D) / 2 * q ^ 2 := by
  ring

theorem overlap_exponent (D : ℝ) (p q : Fin d → ℝ) :
    D / 4 * distSq p q +
        (1 / D) * distSq (midpointVec p q) 0 =
      (D - 1 / D) / 4 * distSq p q +
        (1 / D) / 2 * distSq p 0 +
        (1 / D) / 2 * distSq q 0 := by
  unfold distSq midpointVec
  simp only [Pi.zero_apply, sub_zero, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  exact overlap_exponent_coord D (p k) (q k)

theorem packet_overlap (D : ℝ) (p q : Fin d → ℝ) :
    G (D / 4) p q * G (1 / D) (midpointVec p q) 0 =
      G ((D - 1 / D) / 4) p q *
        (G ((1 / D) / 2) p 0 * G ((1 / D) / 2) q 0) := by
  unfold G
  simp only [← Real.exp_add]
  congr 1
  linear_combination -overlap_exponent D p q

theorem G_half_square (a : ℝ) (x y : Fin d → ℝ) :
    G (a / 2) x y ^ 2 = G a x y := by
  unfold G
  rw [sq, ← Real.exp_add]
  congr 1
  ring

theorem packet_overlap_le (D : ℝ) (p q : Fin d → ℝ) :
    G (D / 4) p q * G (1 / D) (midpointVec p q) 0 ≤
      G ((D - 1 / D) / 4) p q *
        ((G (1 / D) p 0 + G (1 / D) q 0) / 2) := by
  rw [packet_overlap]
  apply mul_le_mul_of_nonneg_left _ (G_pos _ _ _).le
  have h := sq_nonneg
    (G ((1 / D) / 2) p 0 - G ((1 / D) / 2) q 0)
  have hp := G_half_square (1 / D) p 0
  have hq := G_half_square (1 / D) q 0
  nlinarith

-- Weighted finite Schur test with separate row and column bounds.

section Schur

variable {ι : Type*} [Fintype ι]

def weightedNormSq (w f : ι → ℝ) : ℝ :=
  ∑ i, w i * f i ^ 2

def weightedForm (K : ι → ι → ℝ) (w f g : ι → ℝ) : ℝ :=
  ∑ i, ∑ j, w i * w j * K i j * (f i * g j)

theorem weightedNormSq_nonneg (w f : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) :
    0 ≤ weightedNormSq w f :=
  Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (sq_nonneg _)

theorem schur_row {M : ℝ} (K : ι → ι → ℝ)
    (w f : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hrow : ∀ i, ∑ j, w j * K i j ≤ M) :
    (∑ i, ∑ j, w i * w j * K i j * f i ^ 2) ≤
      M * weightedNormSq w f := by
  unfold weightedNormSq
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  calc
    (∑ j, w i * w j * K i j * f i ^ 2) =
        (w i * f i ^ 2) * ∑ j, w j * K i j := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro j _
          ring
    _ ≤ (w i * f i ^ 2) * M :=
      mul_le_mul_of_nonneg_left (hrow i)
        (mul_nonneg (hw i) (sq_nonneg _))
    _ = M * (w i * f i ^ 2) := by ring

theorem schur_column {M : ℝ} (K : ι → ι → ℝ)
    (w g : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hcol : ∀ j, ∑ i, w i * K i j ≤ M) :
    (∑ i, ∑ j, w i * w j * K i j * g j ^ 2) ≤
      M * weightedNormSq w g := by
  rw [Finset.sum_comm]
  calc
    _ = ∑ j, ∑ i, w j * w i * K i j * g j ^ 2 := by
      apply Finset.sum_congr rfl
      intro j _
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ ≤ M * weightedNormSq w g :=
      schur_row (fun j i => K i j) w g hw hcol

-- Squared bilinear form of Schur's inequality.
theorem weighted_schur_sq {M : ℝ} (hM : 0 ≤ M)
    (K : ι → ι → ℝ) (w f g : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hK : ∀ i j, 0 ≤ K i j)
    (hrow : ∀ i, ∑ j, w j * K i j ≤ M)
    (hcol : ∀ j, ∑ i, w i * K i j ≤ M) :
    weightedForm K w f g ^ 2 ≤
      (M * weightedNormSq w f) * (M * weightedNormSq w g) := by
  classical
  let C : ι × ι → ℝ := fun z => w z.1 * w z.2 * K z.1 z.2
  let R : ι × ι → ℝ := fun z => C z * (f z.1 * g z.2)
  let A : ι × ι → ℝ := fun z => C z * f z.1 ^ 2
  let B : ι × ι → ℝ := fun z => C z * g z.2 ^ 2
  let S := (Finset.univ : Finset ι) ×ˢ (Finset.univ : Finset ι)
  have hC : ∀ z, 0 ≤ C z := by
    intro z
    exact mul_nonneg (mul_nonneg (hw _) (hw _)) (hK _ _)
  have hA : ∀ z ∈ S, 0 ≤ A z :=
    fun z _ => mul_nonneg (hC z) (sq_nonneg _)
  have hB : ∀ z ∈ S, 0 ≤ B z :=
    fun z _ => mul_nonneg (hC z) (sq_nonneg _)
  have hR : ∀ z ∈ S, R z ^ 2 = A z * B z := by
    intro z _
    unfold R A B
    ring
  have hcs := Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul
    S hA hB hR
  have hr : (∑ z ∈ S, A z) ≤ M * weightedNormSq w f := by
    simpa only [S, Finset.sum_product, A, C] using
      schur_row K w f hw hrow
  have hc : (∑ z ∈ S, B z) ≤ M * weightedNormSq w g := by
    simpa only [S, Finset.sum_product, B, C] using
      schur_column K w g hw hcol
  have hnn : 0 ≤ ∑ z ∈ S, B z := Finset.sum_nonneg hB
  have hmf := mul_nonneg hM (weightedNormSq_nonneg w f hw)
  have h := le_trans hcs (mul_le_mul hr hc hnn hmf)
  simpa only [S, Finset.sum_product, R, C, weightedForm] using h

theorem weighted_schur {M : ℝ} (hM : 0 ≤ M)
    (K : ι → ι → ℝ) (w f : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hK : ∀ i j, 0 ≤ K i j)
    (hrow : ∀ i, ∑ j, w j * K i j ≤ M)
    (hcol : ∀ j, ∑ i, w i * K i j ≤ M) :
    weightedForm K w f f ≤ M * weightedNormSq w f := by
  have h := weighted_schur_sq hM K w f f hw hK hrow hcol
  have hp := mul_nonneg hM (weightedNormSq_nonneg w f hw)
  rw [← sq] at h
  have hs := Real.sqrt_le_sqrt h
  rw [Real.sqrt_sq_eq_abs, Real.sqrt_sq hp] at hs
  exact le_trans (le_abs_self _) hs

theorem weighted_schur_symmetric {M : ℝ} (hM : 0 ≤ M)
    (K : ι → ι → ℝ) (w f : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hK : ∀ i j, 0 ≤ K i j)
    (hsym : ∀ i j, K i j = K j i)
    (hrow : ∀ i, ∑ j, w j * K i j ≤ M) :
    weightedForm K w f f ≤ M * weightedNormSq w f := by
  apply weighted_schur hM K w f hw hK hrow
  intro j
  calc
    (∑ i, w i * K i j) = ∑ i, w i * K j i := by
      apply Finset.sum_congr rfl
      intro i _
      rw [hsym i j]
    _ ≤ M := hrow j

end Schur

-- Squared-moment positivity used in the shifted mass proof.

theorem centered_moment_identity
    (x : Fin m → Fin d → ℝ) (p : Fin d → ℝ) (r : Fin m → ℝ) :
    (∑ i, ∑ j, r i * r j * centeredDot (x i) (x j) p) =
      ∑ k, (∑ i, r i * (x i k - p k)) ^ 2 := by
  calc
    _ = ∑ i, ∑ k, ∑ j,
        r i * r j * ((x i k - p k) * (x j k - p k)) := by
          apply Finset.sum_congr rfl
          intro i _
          unfold centeredDot
          simp only [Finset.mul_sum]
          rw [Finset.sum_comm]
    _ = ∑ k, ∑ i, ∑ j,
        r i * r j * ((x i k - p k) * (x j k - p k)) := by
          rw [Finset.sum_comm]
    _ = _ := by
      apply Finset.sum_congr rfl
      intro k _
      rw [sq, Finset.sum_mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      ring

theorem centered_moment_nonneg
    (x : Fin m → Fin d → ℝ) (p : Fin d → ℝ) (r : Fin m → ℝ) :
    0 ≤ ∑ i, ∑ j, r i * r j * centeredDot (x i) (x j) p := by
  rw [centered_moment_identity]
  exact Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem exponential_moment_lower {c : ℝ} (hc : 0 ≤ c)
    (x : Fin m → Fin d → ℝ) (p : Fin d → ℝ)
    (r : Fin m → ℝ) (hr : ∀ i, 0 ≤ r i) :
    (∑ i, r i) ^ 2 ≤
      ∑ i, ∑ j, r i * r j *
        Real.exp (c * centeredDot (x i) (x j) p) := by
  have hlin := mul_nonneg hc (centered_moment_nonneg x p r)
  calc
    (∑ i, r i) ^ 2 ≤ (∑ i, r i) ^ 2 +
        c * (∑ i, ∑ j, r i * r j * centeredDot (x i) (x j) p) :=
      le_add_of_nonneg_right hlin
    _ = ∑ i, ∑ j, r i * r j *
        (c * centeredDot (x i) (x j) p + 1) := by
          rw [sq, Finset.sum_mul_sum]
          simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
          apply Finset.sum_congr rfl
          intro i _
          apply Finset.sum_congr rfl
          intro j _
          ring
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro i _
      apply Finset.sum_le_sum
      intro j _
      exact mul_le_mul_of_nonneg_left (Real.add_one_le_exp _)
        (mul_nonneg (hr i) (hr j))

theorem centered_distance_identity (x y p : Fin d → ℝ) :
    distSq x y = distSq x p + distSq y p - 2 * centeredDot x y p := by
  unfold distSq centeredDot
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro k _
  ring

theorem centered_packet_identity (c : ℝ) (x y p : Fin d → ℝ) :
    G c x p * G c y p * Real.exp (c * centeredDot x y p) =
      G (c / 2) x y * (G (c / 2) x p * G (c / 2) y p) := by
  unfold G
  simp only [← Real.exp_add]
  congr 1
  rw [centered_distance_identity x y p]
  ring

-- W6 (27), for an arbitrary base Gaussian parameter A.
theorem shifted_gaussian_mass {A c M : ℝ}
    (hc : 0 ≤ c) (hAc : A ≤ c / 2) (hM : 0 ≤ M)
    (x : Fin m → Fin d → ℝ) (w : Fin m → ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (hrow : ∀ i, ∑ j, w j * G A (x i) (x j) ≤ M)
    (p : Fin d → ℝ) :
    (∑ i, w i * G c (x i) p) ≤ M := by
  let K : Fin m → Fin m → ℝ :=
    fun i j => G (c / 2) (x i) (x j)
  let f : Fin m → ℝ := fun i => G (c / 2) (x i) p
  let r : Fin m → ℝ := fun i => w i * G c (x i) p
  let S : ℝ := ∑ i, r i
  have hr : ∀ i, 0 ≤ r i :=
    fun i => mul_nonneg (hw i) (G_pos _ _ _).le
  have hS : 0 ≤ S := Finset.sum_nonneg fun i _ => hr i
  have hK : ∀ i j, 0 ≤ K i j := fun _ _ => (G_pos _ _ _).le
  have hsym : ∀ i j, K i j = K j i := by
    intro i j
    exact G_symm _ _ _
  have hrowK : ∀ i, ∑ j, w j * K i j ≤ M := by
    intro i
    apply le_trans _ (hrow i)
    apply Finset.sum_le_sum
    intro j _
    exact mul_le_mul_of_nonneg_left
      (G_antitone hAc (x i) (x j)) (hw j)
  have hnorm : weightedNormSq w f = S := by
    unfold weightedNormSq S r f
    apply Finset.sum_congr rfl
    intro i _
    rw [G_half_square]
  have hupper := weighted_schur_symmetric hM K w f hw hK hsym hrowK
  rw [hnorm] at hupper
  have hlower : S ^ 2 ≤ weightedForm K w f f := by
    apply le_trans (exponential_moment_lower hc x p r hr)
    apply le_of_eq
    unfold weightedForm
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    unfold r K f
    calc
      _ = w i * w j *
          (G c (x i) p * G c (x j) p *
            Real.exp (c * centeredDot (x i) (x j) p)) := by ring
      _ = _ := by
        rw [centered_packet_identity]
        ring
  have hsq : S ^ 2 ≤ M * S := le_trans hlower hupper
  change S ≤ M
  rcases hS.eq_or_lt with hz | hp
  · rw [← hz]
    exact hM
  · apply le_of_mul_le_mul_right _ hp
    simpa only [sq] using hsq

-- W6 notation, with G_c(x) = exp(-π c |x|²).
theorem shifted_gaussian_mass_pi {c M : ℝ}
    (hc : 2 ≤ c) (hM : 0 ≤ M)
    (x : Fin m → Fin d → ℝ) (w : Fin m → ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (hrow : ∀ i, ∑ j, w j * G Real.pi (x i) (x j) ≤ M)
    (p : Fin d → ℝ) :
    (∑ i, w i * G (Real.pi * c) (x i) p) ≤ M := by
  have hc0 : 0 ≤ c := by linarith
  have hp := Real.pi_pos
  have hscale : Real.pi ≤ Real.pi * c / 2 := by
    nlinarith [mul_le_mul_of_nonneg_left hc hp.le]
  exact shifted_gaussian_mass (mul_nonneg hp.le hc0)
    hscale hM x w hw hrow p

-- Finite dyadic Hölder collapse.
-- quarter x represents x^(1/4) on the nonnegative reals.

def quarter (x : ℝ) : ℝ :=
  Real.sqrt (Real.sqrt x)

theorem quarter_pow_four {x : ℝ} (hx : 0 ≤ x) :
    quarter x ^ 4 = x := by
  unfold quarter
  rw [show Real.sqrt (Real.sqrt x) ^ 4 =
      (Real.sqrt (Real.sqrt x) ^ 2) ^ 2 by ring,
    Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt hx]

theorem young_four (x y : ℝ) :
    4 * (x * y ^ 3) ≤ x ^ 4 + 3 * y ^ 4 := by
  have h : 0 ≤ (x - y) ^ 2 * ((x + y) ^ 2 + 2 * y ^ 2) :=
    by positivity
  have he :
      x ^ 4 + 3 * y ^ 4 - 4 * (x * y ^ 3) =
        (x - y) ^ 2 * ((x + y) ^ 2 + 2 * y ^ 2) := by ring
  linarith

theorem young_quarter {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    4 * (quarter x * quarter y ^ 3) ≤ x + 3 * y := by
  have h := young_four (quarter x) (quarter y)
  rwa [quarter_pow_four hx, quarter_pow_four hy] at h

def shiftSet (S : Finset ℤ) (k : ℕ) : Finset ℤ :=
  S.filter (fun i => i + (k : ℤ) ∈ S)

def shiftedLevelSum (S : Finset ℤ) (D : ℤ → ℝ) (k : ℕ) : ℝ :=
  ∑ i ∈ shiftSet S k, quarter (D i) * quarter (D (i + (k : ℤ))) ^ 3

theorem shiftSet_subset (S : Finset ℤ) (k : ℕ) :
    shiftSet S k ⊆ S :=
  Finset.filter_subset _ _

theorem shifted_sum_le (S : Finset ℤ) (D : ℤ → ℝ)
    (hD : ∀ i, 0 ≤ D i) (k : ℕ) :
    (∑ i ∈ shiftSet S k, D (i + (k : ℤ))) ≤ ∑ i ∈ S, D i := by
  let f : ℤ → ℤ := fun i => i + (k : ℤ)
  have hinj : Set.InjOn f (↑(shiftSet S k) : Set ℤ) := by
    intro i _ j _ h
    exact add_right_cancel h
  have hsub : (shiftSet S k).image f ⊆ S := by
    intro j hj
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hj
    exact (Finset.mem_filter.mp hi).2
  calc
    (∑ i ∈ shiftSet S k, D (i + (k : ℤ))) =
        ∑ j ∈ (shiftSet S k).image f, D j := by
          rw [Finset.sum_image hinj]
    _ ≤ ∑ i ∈ S, D i :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub
        (fun i _ _ => hD i)

theorem dyadic_holder_shift (S : Finset ℤ) (D : ℤ → ℝ)
    (hD : ∀ i, 0 ≤ D i) (k : ℕ) :
    shiftedLevelSum S D k ≤ ∑ i ∈ S, D i := by
  have hleft : (∑ i ∈ shiftSet S k, D i) ≤ ∑ i ∈ S, D i :=
    Finset.sum_le_sum_of_subset_of_nonneg (shiftSet_subset S k)
      (fun i _ _ => hD i)
  have hright := shifted_sum_le S D hD k
  have hy :
      4 * shiftedLevelSum S D k ≤
        (∑ i ∈ shiftSet S k, D i) +
          3 * (∑ i ∈ shiftSet S k, D (i + (k : ℤ))) := by
    unfold shiftedLevelSum
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    exact young_quarter (hD i) (hD _)
  linarith

def dyadicRatio : ℝ := Real.sqrt 2 / 2

theorem dyadicRatio_pos : 0 < dyadicRatio := by
  unfold dyadicRatio
  positivity

theorem dyadicRatio_sq : dyadicRatio ^ 2 = 1 / 2 := by
  unfold dyadicRatio
  rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  norm_num

theorem dyadicRatio_eq : dyadicRatio = 1 / Real.sqrt 2 := by
  have hp : 0 < Real.sqrt 2 := by positivity
  unfold dyadicRatio
  rw [eq_div_iff hp.ne']
  nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]

theorem dyadic_ratio_identity :
    (1 + Real.sqrt 2) * dyadicRatio + dyadicRatio =
      1 + Real.sqrt 2 := by
  unfold dyadicRatio
  nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]

-- Exact finite geometric sum over positive differences.
theorem dyadic_geom_exact (N : ℕ) :
    (∑ k ∈ Finset.range N, dyadicRatio ^ (k + 1)) =
      (1 + Real.sqrt 2) * (1 - dyadicRatio ^ N) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ih, pow_succ]
    have h := congrArg (fun z : ℝ => z * dyadicRatio ^ N)
      dyadic_ratio_identity
    dsimp at h
    nlinarith

theorem dyadic_geom_le (N : ℕ) :
    (∑ k ∈ Finset.range N, dyadicRatio ^ (k + 1)) ≤
      1 + Real.sqrt 2 := by
  rw [dyadic_geom_exact]
  have h := mul_nonneg
    (show 0 ≤ 1 + Real.sqrt 2 by positivity)
    (pow_nonneg dyadicRatio_pos.le N)
  linarith

theorem dyadic_constant :
    2 * (1 + 2 * (1 + Real.sqrt 2)) = 6 + 4 * Real.sqrt 2 ∧
    (2 + Real.sqrt 2) ^ 2 = 6 + 4 * Real.sqrt 2 := by
  constructor
  · ring
  · nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]

-- Each finite matrix of levels is covered by taking N at least
-- the diameter of the occupied integer levels.
def dyadicTotal (S : Finset ℤ) (D : ℤ → ℝ) (N : ℕ) : ℝ :=
  (∑ i ∈ S, D i) +
    2 * ∑ k ∈ Finset.range N,
      dyadicRatio ^ (k + 1) * shiftedLevelSum S D (k + 1)

theorem dyadic_holder_total (S : Finset ℤ) (D : ℤ → ℝ)
    (hD : ∀ i, 0 ≤ D i) (N : ℕ) :
    dyadicTotal S D N ≤ (3 + 2 * Real.sqrt 2) * ∑ i ∈ S, D i := by
  let W := ∑ i ∈ S, D i
  have hW : 0 ≤ W := Finset.sum_nonneg fun i _ => hD i
  have hs :
      (∑ k ∈ Finset.range N,
        dyadicRatio ^ (k + 1) * shiftedLevelSum S D (k + 1)) ≤
        (1 + Real.sqrt 2) * W := by
    calc
      _ ≤ ∑ k ∈ Finset.range N, dyadicRatio ^ (k + 1) * W := by
        apply Finset.sum_le_sum
        intro k _
        exact mul_le_mul_of_nonneg_left
          (dyadic_holder_shift S D hD (k + 1))
          (pow_nonneg dyadicRatio_pos.le _)
      _ = (∑ k ∈ Finset.range N, dyadicRatio ^ (k + 1)) * W := by
        rw [Finset.sum_mul]
      _ ≤ (1 + Real.sqrt 2) * W :=
        mul_le_mul_of_nonneg_right (dyadic_geom_le N) hW
  unfold dyadicTotal
  change W + 2 * _ ≤ (3 + 2 * Real.sqrt 2) * W
  linarith

-- Final W6 scalar collapse once the level budget is supplied.
theorem dyadic_holder_energy {E : ℝ}
    (S : Finset ℤ) (D : ℤ → ℝ)
    (hD : ∀ i, 0 ≤ D i) (N : ℕ)
    (hbudget : (∑ i ∈ S, D i) ≤ 2 * E) :
    dyadicTotal S D N ≤ (6 + 4 * Real.sqrt 2) * E := by
  calc
    dyadicTotal S D N ≤
        (3 + 2 * Real.sqrt 2) * ∑ i ∈ S, D i :=
      dyadic_holder_total S D hD N
    _ ≤ (3 + 2 * Real.sqrt 2) * (2 * E) :=
      mul_le_mul_of_nonneg_left hbudget (by positivity)
    _ = (6 + 4 * Real.sqrt 2) * E := by ring

-- The elementary level budget from M_i ≤ 2p(x) on each level.
theorem dyadic_level_budget {ι : Type*} (S : Finset ι)
    (M N E : ι → ℝ)
    (hlevel : ∀ i ∈ S, M i * N i ≤ 2 * E i) :
    (∑ i ∈ S, M i * N i) ≤ 2 * ∑ i ∈ S, E i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum hlevel

end Complex22Route2Finite
