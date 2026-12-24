import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real

namespace Complex22Pruning

/- Core algebraic and analytic inequalities of Ian & Zator's Pruning Lemma
   (resolving Open Problem 2 of COMPLEX22 v1: eliminating the log P floor from
   Theorem 4(2) and the exact-optimality corollary across 1 << u << sqrt(P)).
   Note: Step 1 uses provisional reconstructed constants pending verbatim
   comparison against the unclipped bottom of Page 1 of the Zator note. -/

-- Completing the square: Gaussian likelihood ratio exponent identity (Step 2).
-- ||y - x||^2 / 2 - ||y||^2 / (2*(1+P)) = (beta/2) * ||y - z||^2 - ||x||^2 / (2*P)
-- with beta = P / (1 + P) and z = x / beta (scalar coordinate form, sums over d = 1..D).
theorem completing_square_coord {P y x : ℝ} (hP : 0 < P) :
    let beta := P / (1 + P)
    let z := x / beta
    (y - x) ^ 2 / 2 - y ^ 2 / (2 * (1 + P)) = beta * (y - z) ^ 2 / 2 - x ^ 2 / (2 * P) := by
  intro beta z
  have h1P : (0 : ℝ) < 1 + P := by linarith
  dsimp [beta, z]
  field_simp [hP.ne', h1P.ne']
  ring

-- Range of beta = P/(1+P) for P >= 1: 1/2 <= beta < 1.
theorem beta_bounds {P : ℝ} (hP : 1 ≤ P) :
    (1 : ℝ) / 2 ≤ P / (1 + P) ∧ P / (1 + P) < 1 := by
  have h1P : (0 : ℝ) < 1 + P := by linarith
  constructor
  · rw [div_le_div_iff₀ (by norm_num : (0 : ℝ) < 2) h1P]; linarith
  · rw [div_lt_one h1P]; linarith

-- Center shift bound: |x / beta - x| = |x| / P <= 1 when |x| <= P.
theorem shift_distance_eq {P normX : ℝ} (hP : 0 < P) :
    let beta := P / (1 + P)
    normX / beta - normX = normX / P := by
  intro beta
  have h1P : (0 : ℝ) < 1 + P := by linarith
  dsimp [beta]
  field_simp [hP.ne', h1P.ne']
  ring

theorem shift_distance_le_one {P normX : ℝ} (hP : 0 < P) (hx : normX ≤ P) :
    normX / P ≤ 1 := by
  exact (div_le_one hP).mpr hx

-- Local-anchor cube bound: exp(-(2+sqrt D)^2 / 2) * S <= 2 => S <= 2 * exp((2+sqrt D)^2 / 2).
theorem cube_weight_sum_bound {D S : ℝ}
    (hanchor : Real.exp (-(2 + Real.sqrt D) ^ 2 / 2) * S ≤ 2) :
    S ≤ 2 * Real.exp ((2 + Real.sqrt D) ^ 2 / 2) := by
  have hpos : 0 < Real.exp ((2 + Real.sqrt D) ^ 2 / 2) := Real.exp_pos _
  have hmul : Real.exp ((2 + Real.sqrt D) ^ 2 / 2) *
      (Real.exp (-(2 + Real.sqrt D) ^ 2 / 2) * S) ≤
      Real.exp ((2 + Real.sqrt D) ^ 2 / 2) * 2 :=
    mul_le_mul_of_nonneg_left hanchor hpos.le
  rw [← mul_assoc, ← Real.exp_add] at hmul
  have hz : (2 + Real.sqrt D) ^ 2 / 2 + -(2 + Real.sqrt D) ^ 2 / 2 = 0 := by ring
  rw [hz, Real.exp_zero, one_mul] at hmul
  linarith

-- Renormalization cap: r/g <= M_D and a <= 1/2 => (r/(1-a))/g <= 2 * M_D.
theorem renorm_density_ratio_cap {r g MD a : ℝ}
    (hg : 0 < g) (hrg : r / g ≤ MD) (ha : a ≤ 1 / 2) (hMD : 0 ≤ MD) :
    (r / (1 - a)) / g ≤ 2 * MD := by
  have h1a : (1 : ℝ) / 2 ≤ 1 - a := by linarith
  have h1apos : 0 < 1 - a := by linarith
  calc (r / (1 - a)) / g
      = (r / g) / (1 - a) := by field_simp [hg.ne', h1apos.ne']
    _ ≤ MD / (1 - a) := by gcongr
    _ ≤ MD / (1 / 2) := by gcongr
    _ = 2 * MD := by ring

-- Step 1 spike-set KL inequality: log 2 - 1/2 > 1/6.
theorem log2_minus_half_gt_sixth :
    (1 : ℝ) / 6 < Real.log 2 - 1 / 2 := by
  have he : Real.exp 1 < 2.7182818286 := Real.exp_one_lt_d9
  have he2 : Real.exp 2 < 8 := by
    rw [show (2 : ℝ) = 1 + 1 by norm_num, Real.exp_add]
    nlinarith [Real.exp_pos 1]
  have hlog : (2 : ℝ) < Real.log (2 ^ 3) := by
    rw [show (2 : ℝ) ^ 3 = 8 by norm_num, ← Real.log_exp 2]
    exact Real.log_lt_log (Real.exp_pos 2) he2
  rw [Real.log_pow, Nat.cast_ofNat] at hlog
  linarith

-- Step 1 far-center Bernoulli KL bound: if pA >= exp(3/2)*qA and qA > 0, then
-- pA * log(pA/qA) - pA + qA >= pA / 2.
theorem far_tail_kl_lower {pA qA : ℝ} (hq : 0 < qA) (hge : Real.exp (3 / 2) * qA ≤ pA) :
    pA / 2 ≤ pA * Real.log (pA / qA) - pA + qA := by
  have hp : 0 < pA := lt_of_lt_of_le (by positivity) hge
  have hratio : Real.exp (3 / 2) ≤ pA / qA := (le_div_iff₀ hq).mpr hge
  have hlog : (3 : ℝ) / 2 ≤ Real.log (pA / qA) := by
    rw [← Real.log_exp (3 / 2)]
    exact Real.log_le_log (Real.exp_pos _) hratio
  nlinarith

-- Step 3 pointwise KL-to-Hellinger bound: 2 * p * (1 - sqrt(g/p)) <= p * log(p/g) + g - p.
-- Equivalently, (sqrt p - sqrt g)^2 <= p * log(p/g) + g - p for p > 0, g > 0.
theorem pointwise_hellinger_le_kl {p g : ℝ} (hp : 0 < p) (hg : 0 < g) :
    (Real.sqrt p - Real.sqrt g) ^ 2 ≤ p * Real.log (p / g) + g - p := by
  have ht : 0 < Real.sqrt (g / p) := Real.sqrt_pos.mpr (by positivity)
  have hlog_ineq : Real.log (Real.sqrt (g / p)) ≤ Real.sqrt (g / p) - 1 :=
    Real.log_le_sub_one_of_pos ht
  have hlog_sq : Real.log (Real.sqrt (g / p)) = -Real.log (p / g) / 2 := by
    rw [Real.log_sqrt (by positivity), Real.log_div hg.ne' hp.ne', Real.log_div hp.ne' hg.ne']
    ring
  have hmul : 2 * p * (1 - Real.sqrt (g / p)) ≤ p * Real.log (p / g) := by
    have : -Real.log (p / g) / 2 ≤ Real.sqrt (g / p) - 1 := by linarith
    nlinarith
  have hhell : (Real.sqrt p - Real.sqrt g) ^ 2 = 2 * p * (1 - Real.sqrt (g / p)) + g - p := by
    have hsp : Real.sqrt p ^ 2 = p := Real.sq_sqrt hp.le
    have hsg : Real.sqrt g ^ 2 = g := Real.sq_sqrt hg.le
    have hrat : p * Real.sqrt (g / p) = Real.sqrt p * Real.sqrt g := by
      rw [Real.sqrt_div hg.le]
      have hsp_pos : 0 < Real.sqrt p := Real.sqrt_pos.mpr hp
      field_simp [hsp_pos.ne']
      nlinarith [hsp]
    nlinarith [hsp, hsg, hrat]
  linarith

-- Step 3 pointwise Hellinger-to-TV bound: (sqrt p - sqrt q)^2 <= |p - q|.
theorem pointwise_hellinger_le_tv {p q : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) :
    (Real.sqrt p - Real.sqrt q) ^ 2 ≤ |p - q| := by
  have hsp := Real.sqrt_nonneg p
  have hsq := Real.sqrt_nonneg q
  have hdiff : (Real.sqrt p - Real.sqrt q) * (Real.sqrt p + Real.sqrt q) = p - q := by
    nlinarith [Real.sq_sqrt hp, Real.sq_sqrt hq]
  have h1 : |Real.sqrt p - Real.sqrt q| ≤ Real.sqrt p + Real.sqrt q := by
    rw [abs_le]; constructor <;> linarith
  calc (Real.sqrt p - Real.sqrt q) ^ 2
      = |Real.sqrt p - Real.sqrt q| * |Real.sqrt p - Real.sqrt q| := by rw [← sq, sq_abs]
    _ ≤ |Real.sqrt p - Real.sqrt q| * (Real.sqrt p + Real.sqrt q) := by
          exact mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
    _ = |Real.sqrt p - Real.sqrt q| * |Real.sqrt p + Real.sqrt q| := by
          rw [abs_of_nonneg (show 0 ≤ Real.sqrt p + Real.sqrt q by linarith)]
    _ = |p - q| := by rw [← abs_mul, hdiff]

-- Step 3 bounded-ratio pointwise chi^2-to-Hellinger bound:
-- q <= 2*MD*g => (q - g)^2 / g <= (1 + sqrt(2*MD))^2 * (sqrt q - sqrt g)^2.
theorem pointwise_chi2_le_hellinger {q g MD : ℝ}
    (hq : 0 ≤ q) (hg : 0 < g) (hMD : 0 ≤ MD) (hrat : q ≤ 2 * MD * g) :
    (q - g) ^ 2 / g ≤ (1 + Real.sqrt (2 * MD)) ^ 2 * (Real.sqrt q - Real.sqrt g) ^ 2 := by
  have hsq_le : Real.sqrt q ≤ Real.sqrt (2 * MD) * Real.sqrt g := by
    calc Real.sqrt q ≤ Real.sqrt (2 * MD * g) := Real.sqrt_le_sqrt hrat
      _ = Real.sqrt (2 * MD) * Real.sqrt g := Real.sqrt_mul (by linarith) g
  have hsum_le : Real.sqrt q + Real.sqrt g ≤ (1 + Real.sqrt (2 * MD)) * Real.sqrt g := by
    linarith
  have hfac : q - g = (Real.sqrt q - Real.sqrt g) * (Real.sqrt q + Real.sqrt g) := by
    nlinarith [Real.sq_sqrt hq, Real.sq_sqrt hg.le]
  rw [hfac]
  have hsq_sum : (Real.sqrt q + Real.sqrt g) ^ 2 ≤
      (1 + Real.sqrt (2 * MD)) ^ 2 * g := by
    have h1 := pow_le_pow_left₀ (by positivity : 0 ≤ Real.sqrt q + Real.sqrt g) hsum_le 2
    rw [mul_pow, Real.sq_sqrt hg.le] at h1
    exact h1
  rw [mul_pow, div_le_iff₀ hg]
  nlinarith [sq_nonneg (Real.sqrt q - Real.sqrt g)]

-- Step 3 triangle + renormalization combination: H^2(q,g) <= 2*H^2(p,q) + 2*H^2(p,g) <= 4*a + 2*d.
theorem pruning_chi2_final_bound {chi2 Hqg Hpq Hpg MD a d : ℝ}
    (h1 : chi2 ≤ (1 + Real.sqrt (2 * MD)) ^ 2 * Hqg)
    (h2 : Hqg ≤ 2 * Hpq + 2 * Hpg)
    (h3 : Hpq ≤ 2 * a)
    (h4 : Hpg ≤ d) :
    chi2 ≤ (1 + Real.sqrt (2 * MD)) ^ 2 * (4 * a + 2 * d) := by
  have hpos : 0 ≤ (1 + Real.sqrt (2 * MD)) ^ 2 := sq_nonneg _
  nlinarith

-- Asymptotic exponent transfer: Bm <= CD*(Am + exp(-P/8)) and CD*exp(-P/8) <= Bm/2 =>
-- (-log Am) / u <= (-log Bm) / u + log(2*CD) / u.
theorem exponent_transfer_step {Am Bm CD P u : ℝ}
    (hCD : 0 < CD) (hBm : 0 < Bm) (hu : 0 < u)
    (hprune : Bm ≤ CD * (Am + Real.exp (-P / 8)))
    (htail : CD * Real.exp (-P / 8) ≤ Bm / 2) :
    -Real.log Am / u ≤ -Real.log Bm / u + Real.log (2 * CD) / u := by
  have hlb : Bm / (2 * CD) ≤ Am := by
    rw [div_le_iff₀ (by positivity : 0 < 2 * CD)]
    linarith
  have hlog : Real.log (Bm / (2 * CD)) ≤ Real.log Am :=
    Real.log_le_log (by positivity) hlb
  rw [Real.log_div hBm.ne' (by positivity)] at hlog
  have : -Real.log Am ≤ -Real.log Bm + Real.log (2 * CD) := by linarith
  have h := (div_le_div_iff_of_pos_right hu).mpr this
  rwa [add_div] at h

end Complex22Pruning
