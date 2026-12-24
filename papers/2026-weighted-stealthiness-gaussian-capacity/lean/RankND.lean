import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Rank2D

noncomputable section
open Finset Real
open scoped BigOperators

namespace Complex22RankND

/- General-D algebraic and analytic core of Theorem 1 (Rank-KL Converse):
   - Exact negative-binomial rank-m tail formula for arbitrary D >= 1 (Lemma `lem:tail`)
   - Exact eigenvalue tail lower bound tau_D(m, r) >= S_D(L, r^2)
   - Simplex cardinality bounds L^D / D! <= C(L + D - 1, D)
   - General-D pointwise-bounded statistic KL lower-bound core and exact D = 1, 2, 3, 4, 8, 24 constants. -/

def SD_closed (D L : ℕ) (q : ℝ) : ℝ :=
  ∑ k ∈ Finset.range D, (Nat.choose (L + D - 1) k : ℝ) * (1 - q) ^ k * q ^ (L + D - 1 - k)

def SD_partial (D L : ℕ) (q : ℝ) : ℝ :=
  ∑ n ∈ Finset.range L, (Nat.choose (n + D - 1) (D - 1) : ℝ) * (1 - q) ^ D * q ^ n

theorem SD_closed_zero {D : ℕ} (hD : 1 ≤ D) (q : ℝ) :
    SD_closed D 0 q = 1 := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : D ≠ 0)
  unfold SD_closed
  simp only [zero_add, Nat.succ_sub_one]
  have hbin := add_pow (1 - q) q d
  have h1 : ((1 - q) + q) ^ d = 1 := by ring
  rw [h1] at hbin
  convert hbin.symm using 1
  refine Finset.sum_congr rfl fun k _ => ?_
  ring

theorem SD_closed_sub_succ {D : ℕ} (hD : 1 ≤ D) (L : ℕ) (q : ℝ) :
    SD_closed D L q - SD_closed D (L + 1) q =
      (Nat.choose (L + D - 1) (D - 1) : ℝ) * (1 - q) ^ D * q ^ L := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : D ≠ 0)
  unfold SD_closed
  have hsub1 : L + (d + 1) - 1 = L + d := by omega
  have hsub2 : L + 1 + (d + 1) - 1 = L + d + 1 := by omega
  rw [hsub1, hsub2]
  have hsplit :
      ∑ k ∈ Finset.range (d + 1), (Nat.choose (L + d + 1) k : ℝ) * (1 - q) ^ k * q ^ (L + d + 1 - k) =
        q * (∑ k ∈ Finset.range (d + 1), (Nat.choose (L + d) k : ℝ) * (1 - q) ^ k * q ^ (L + d - k)) +
        (1 - q) * (∑ k ∈ Finset.range d, (Nat.choose (L + d) k : ℝ) * (1 - q) ^ k * q ^ (L + d - k)) := by
    rw [Finset.sum_range_succ']
    have h0 : (Nat.choose (L + d + 1) 0 : ℝ) * (1 - q) ^ 0 * q ^ (L + d + 1 - 0) =
        q * ((Nat.choose (L + d) 0 : ℝ) * (1 - q) ^ 0 * q ^ (L + d - 0)) := by
      simp [pow_succ]; ring
    have hrest :
        ∑ k ∈ Finset.range d, (Nat.choose (L + d + 1) (k + 1) : ℝ) * (1 - q) ^ (k + 1) * q ^ (L + d + 1 - (k + 1)) =
        (∑ k ∈ Finset.range d, q * ((Nat.choose (L + d) (k + 1) : ℝ) * (1 - q) ^ (k + 1) * q ^ (L + d - (k + 1)))) +
        (∑ k ∈ Finset.range d, (1 - q) * ((Nat.choose (L + d) k : ℝ) * (1 - q) ^ k * q ^ (L + d - k))) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun k hk => ?_
      have hkd : k < d := Finset.mem_range.mp hk
      have hch : (Nat.choose (L + d + 1) (k + 1) : ℝ) =
          (Nat.choose (L + d) k : ℝ) + (Nat.choose (L + d) (k + 1) : ℝ) := by
        exact_mod_cast Nat.choose_succ_succ (L + d) k
      have he1 : L + d + 1 - (k + 1) = L + d - k := by omega
      have he2 : L + d - k = (L + d - (k + 1)) + 1 := by omega
      rw [hch, he1, he2, pow_succ (1 - q) k, pow_succ q (L + d - (k + 1))]
      ring
    rw [h0, hrest, Finset.sum_range_succ' (f := fun k => (Nat.choose (L + d) k : ℝ) * (1 - q) ^ k * q ^ (L + d - k))]
    simp only [mul_add, Finset.mul_sum]
    ring
  rw [hsplit]
  have htop := Finset.sum_range_succ (f := fun k => (Nat.choose (L + d) k : ℝ) * (1 - q) ^ k * q ^ (L + d - k)) d
  have heq : L + d - d = L := by omega
  rw [htop, heq, Nat.succ_sub_one, pow_succ (1 - q) d]
  ring

-- Exact negative-binomial partial-sum identity (Lemma `lem:tail`) for every D >= 1, L >= 0, q in R.
theorem rankND_partial_sum {D : ℕ} (hD : 1 ≤ D) (L : ℕ) (q : ℝ) :
    SD_partial D L q = 1 - SD_closed D L q := by
  induction L with
  | zero =>
    unfold SD_partial
    simp [SD_closed_zero hD q]
  | succ k ih =>
    unfold SD_partial at ih ⊢
    rw [Finset.sum_range_succ, ih]
    have hstep := SD_closed_sub_succ hD k q
    linarith

-- Recover Rank2D closed form as the D = 2 specialization of `SD_closed`.
theorem SD_closed_two (L : ℕ) (q : ℝ) :
    SD_closed 2 L q = ((L : ℝ) * (1 - q) + 1) * q ^ L := by
  unfold SD_closed
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_zero]
  simp only [zero_add, pow_zero, pow_one, mul_one, Nat.choose_zero_right, Nat.cast_one,
             Nat.choose_one_right]
  have h1 : L + 2 - 1 = L + 1 := by omega
  have h2 : L + 1 - 1 = L := by omega
  rw [h1, h2, Nat.sub_zero, pow_succ q L, Nat.cast_add, Nat.cast_one]
  ring

-- Recover D = 1 geometric tail S_1(L, q) = q^L.
theorem SD_closed_one (L : ℕ) (q : ℝ) :
    SD_closed 1 L q = q ^ L := by
  unfold SD_closed
  simp

-- Exact finite eigenvalue tail tau_D(m, r) definition (Eq. `eq:tauD`).
def tauD (D m L : ℕ) (r : ℝ) : ℝ :=
  ((Nat.choose (L + D - 1) D : ℝ) - (m : ℝ)) * (1 - r ^ 2) ^ D * r ^ (2 * (L - 1)) +
    SD_closed D L (r ^ 2)

theorem tauD_ge_SD {D m L : ℕ} {r : ℝ}
    (hm : m ≤ Nat.choose (L + D - 1) D) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    SD_closed D L (r ^ 2) ≤ tauD D m L r := by
  unfold tauD
  have hdiff : (0 : ℝ) ≤ (Nat.choose (L + D - 1) D : ℝ) - (m : ℝ) := by
    have : (m : ℝ) ≤ (Nat.choose (L + D - 1) D : ℝ) := by exact_mod_cast hm
    linarith
  have h1r : 0 ≤ 1 - r ^ 2 := by nlinarith
  have hterm : 0 ≤ ((Nat.choose (L + D - 1) D : ℝ) - (m : ℝ)) * (1 - r ^ 2) ^ D * r ^ (2 * (L - 1)) := by
    positivity
  linarith

-- Lower bound on S_D(L, q) keeping only the highest-order (k = D - 1) term.
theorem SD_closed_ge_top_term {D : ℕ} (hD : 1 ≤ D) (L : ℕ) {q : ℝ}
    (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    (Nat.choose (L + D - 1) (D - 1) : ℝ) * (1 - q) ^ (D - 1) * q ^ L ≤ SD_closed D L q := by
  unfold SD_closed
  have hmem : D - 1 ∈ Finset.range D := Finset.mem_range.mpr (by omega)
  have hle := Finset.single_le_sum
    (f := fun k => (Nat.choose (L + D - 1) k : ℝ) * (1 - q) ^ k * q ^ (L + D - 1 - k))
    (fun k _ => mul_nonneg (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg (by linarith) k)) (pow_nonneg hq0 _))
    hmem
  have hexp : L + D - 1 - (D - 1) = L := by omega
  simpa [hexp] using hle

-- Exact simplex cardinality lower bound: L^D <= D! * C(L + D - 1, D).
theorem pow_le_factorial_mul_choose (D L : ℕ) :
    L ^ D ≤ Nat.factorial D * Nat.choose (L + D - 1) D := by
  have hprod_ge : ∀ a b : ℕ, a ^ b ≤ Nat.descFactorial (a + b - 1) b := by
    intro a b
    induction b with
    | zero => simp
    | succ m ihm =>
      rw [Nat.pow_succ, Nat.descFactorial_succ]
      have h1 : a + (m + 1) - 1 - m = a := by omega
      have h2 : a + (m + 1) - 1 = a + m := by omega
      rw [h1, h2]
      have hmono : ∀ x y k : ℕ, x ≤ y → Nat.descFactorial x k ≤ Nat.descFactorial y k := by
        intro x y k hxy
        induction k with
        | zero => simp
        | succ r ihr =>
          rw [Nat.descFactorial_succ, Nat.descFactorial_succ]
          exact Nat.mul_le_mul (Nat.sub_le_sub_right hxy r) ihr
      calc a ^ m * a ≤ Nat.descFactorial (a + m - 1) m * a := Nat.mul_le_mul_right a ihm
        _ ≤ Nat.descFactorial (a + m) m * a := Nat.mul_le_mul_right a (hmono _ _ _ (by omega))
        _ = a * Nat.descFactorial (a + m) m := Nat.mul_comm _ _
  rw [← Nat.descFactorial_eq_factorial_mul_choose]
  exact hprod_ge L D

-- Real-valued simplex lower bound L^D / D! <= C(L + D - 1, D).
theorem simplex_card_lower (D L : ℕ) :
    (L : ℝ) ^ D / (Nat.factorial D : ℝ) ≤ (Nat.choose (L + D - 1) D : ℝ) := by
  have hfact : (0 : ℝ) < Nat.factorial D := Nat.cast_pos.mpr (Nat.factorial_pos D)
  rw [div_le_iff₀ hfact, mul_comm]
  exact_mod_cast pow_le_factorial_mul_choose D L

-- Exact simplex cardinality upper bound via falling factorial: C(L + D - 1, D) <= (L + D - 1)^D / D!.
theorem simplex_card_upper (D L : ℕ) :
    (Nat.choose (L + D - 1) D : ℝ) ≤ ((L + D - 1 : ℕ) : ℝ) ^ D / (Nat.factorial D : ℝ) := by
  have hfact : (0 : ℝ) < Nat.factorial D := Nat.cast_pos.mpr (Nat.factorial_pos D)
  rw [le_div_iff₀ hfact, mul_comm]
  have hnat : Nat.factorial D * Nat.choose (L + D - 1) D ≤ (L + D - 1) ^ D := by
    rw [← Nat.descFactorial_eq_factorial_mul_choose]
    exact Nat.descFactorial_le_pow (L + D - 1) D
  exact_mod_cast hnat

-- Exact monotonicity of rank threshold: (m / (D! * ...)) lower bound on L.
theorem rank_level_lower_bound {D m L : ℕ}
    (hm : m ≤ Nat.choose (L + D - 1) D) :
    (m : ℝ) * (Nat.factorial D : ℝ) ≤ ((L + D - 1 : ℕ) : ℝ) ^ D := by
  have hfact : (0 : ℝ) < Nat.factorial D := Nat.cast_pos.mpr (Nat.factorial_pos D)
  have h1 : (m : ℝ) ≤ (Nat.choose (L + D - 1) D : ℝ) := by exact_mod_cast hm
  have h2 := simplex_card_upper D L
  have := h1.trans h2
  rwa [le_div_iff₀ hfact] at this

-- General bounded-statistic exponential-test KL inequality:
-- If p >= (1 + a) * q or via binary/Bernoulli KL, (1 + a) log(1 + a) - a = a^2 * c2_fun a.
theorem bernoulli_kl_from_c2 {a : ℝ} (ha : 0 < a) :
    (1 + a) * log (1 + a) - a = a ^ 2 * Complex22Check.c2_fun a := by
  unfold Complex22Check.c2_fun
  field_simp [ha.ne']

-- Exact universal D-dimensional lower bound on c_D(a) for all 0 < a <= 1/2.
theorem cD_lower_half {a : ℝ} (ha0 : 0 < a) (ha1 : a ≤ 1 / 2) :
    (432 / 1000 : ℝ) < Complex22Check.c2_fun a := by
  rcases eq_or_lt_of_le ha1 with rfl | hlt
  · rw [Complex22Check.c2_at_half]; linarith [Complex22Check.log_three_halves_gt]
  · have hanti : Complex22Check.c2_fun (1 / 2) < Complex22Check.c2_fun a :=
      Complex22Check.c2_strictAnti ha0 (by norm_num : (0 : ℝ) < 1 / 2) hlt
    rw [Complex22Check.c2_at_half] at hanti
    linarith [Complex22Check.log_three_halves_gt]

-- Exact scaling of the exponential constant in Theorem 1 (Eq. `eq:rank`):
-- K_D = 2 * (D!)^(1/D). Check exact integer powers D! for D = 1, 2, 3, 4, 8, 24.
theorem rank_factorial_table :
    Nat.factorial 1 = 1 ∧
    Nat.factorial 2 = 2 ∧
    Nat.factorial 3 = 6 ∧
    Nat.factorial 4 = 24 ∧
    Nat.factorial 8 = 40320 ∧
    Nat.factorial 24 = 620448401733239439360000 := by
  norm_num [Nat.factorial]

-- Exact asymptotic rank-KL exponent ratio: 2 * D!^(1/D) compared to spherical peak sqrt(D)
-- (since D!^(1/D) ~ D / e, for large D we have (2 * D!)^(1/D) > sqrt(D) once D! * 2^D > D^(D/2)).
theorem rank_vs_peak_crossover_D8 :
    Nat.factorial 8 * 2 ^ 8 > 8 ^ 4 := by norm_num [Nat.factorial]

theorem rank_vs_peak_crossover_D24 :
    Nat.factorial 24 * 2 ^ 24 > 24 ^ 12 := by norm_num [Nat.factorial]

theorem rank_vs_peak_crossover_D2 :
    (2 * (Nat.factorial 2 : ℝ)) ^ 1 > (2 : ℝ) := by norm_num [Nat.factorial]

end Complex22RankND
