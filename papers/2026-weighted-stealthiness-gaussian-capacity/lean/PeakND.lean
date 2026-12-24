import Mathlib.InformationTheory.KullbackLeibler.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.MeasureTheory.Integral.IntegrableOn
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Peak2D

noncomputable section
open MeasureTheory ProbabilityTheory InformationTheory Set Real
open scoped ENNReal NNReal RealInnerProductSpace

namespace Complex22PeakND

/- General-D formalization of Theorem 2 (Exact Finite Spherical Peak-Power Converse)
   for arbitrary D >= 2 in EuclideanSpace R (Fin D):
   - Exact triangle-inequality radial tail inclusion ||X + Z|| > s*u, ||X|| <= A => ||Z|| > s*u - A
   - Exact chi_D^2 density, shifted-ratio monotonicity (Eq. `752`-`755`), and tail-ratio integral bound
   - Exact quadratic threshold u(D, P, B) solving (s*u - A)^2 - u^2 = 2*D*log s and giving p/q <= s^(-2)
   - Arbitrary-dimension KL converse via `Complex22Check.event_kl`
   - Exact chi_D^2 tail lower bound (Eq. `806`) matching asymptotic exponent D*B^2 / 2. -/

abbrev ED (D : ℕ) := EuclideanSpace ℝ (Fin D)

def outsideBall (D : ℕ) (r : ℝ) : Set (ED D) := {y | r < ‖y‖}

theorem measurable_outsideBall (D : ℕ) (r : ℝ) : MeasurableSet (outsideBall D r) :=
  measurableSet_lt measurable_const continuous_norm.measurable

theorem radial_tail_inclusion {D : ℕ} {x z : ED D} {A s u : ℝ}
    (hx : ‖x‖ ≤ A) (hy : s * u < ‖x + z‖) :
    s * u - A < ‖z‖ := by
  have htri : ‖x + z‖ ≤ ‖x‖ + ‖z‖ := norm_add_le x z
  linarith

-- Exact chi_D^2 density on (0, inf) (Eq. `748`).
def chiSqDensity (D : ℕ) (t : ℝ) : ℝ :=
  t ^ ((D : ℝ) / 2 - 1) * rexp (-t / 2) / (2 ^ ((D : ℝ) / 2) * Real.Gamma ((D : ℝ) / 2))

lemma chiSq_const_pos {D : ℕ} (hD : 2 ≤ D) :
    0 < 2 ^ ((D : ℝ) / 2) * Real.Gamma ((D : ℝ) / 2) := by
  have hDpos : (0 : ℝ) < (D : ℝ) / 2 := by positivity
  exact mul_pos (Real.rpow_pos_of_pos (by norm_num) _) (Real.Gamma_pos_of_pos hDpos)

lemma chiSqDensity_nonneg {D : ℕ} (hD : 2 ≤ D) {t : ℝ} (ht : 0 ≤ t) :
    0 ≤ chiSqDensity D t := by
  unfold chiSqDensity
  exact div_nonneg (mul_nonneg (Real.rpow_nonneg ht _) (Real.exp_pos _).le) (chiSq_const_pos hD).le

-- Exact pointwise shifted-density ratio bound (Eq. `752`-`755`).
theorem chiSq_ratio_le {D : ℕ} (hD : 2 ≤ D) {u v t : ℝ}
    (hu : 0 < u) (huv : u ≤ v) (ht : u ^ 2 ≤ t) :
    chiSqDensity D (t + (v ^ 2 - u ^ 2)) ≤
      (v / u) ^ (D - 2) * rexp (-(v ^ 2 - u ^ 2) / 2) * chiSqDensity D t := by
  set δ := v ^ 2 - u ^ 2
  have hδ : 0 ≤ δ := by dsimp [δ]; nlinarith
  have htpos : 0 < t := lt_of_lt_of_le (pow_pos hu 2) ht
  have htd : 0 ≤ t + δ := by linarith
  have hα : 0 ≤ (D : ℝ) / 2 - 1 := by
    have : (2 : ℝ) ≤ D := by exact_mod_cast hD
    linarith
  have hbase : (t + δ) / t ≤ (v / u) ^ 2 := by
    have h1 : (t + δ) / t = 1 + δ / t := by field_simp [htpos.ne']
    have h2 : (v / u) ^ 2 = 1 + δ / u ^ 2 := by
      dsimp [δ]; field_simp [hu.ne']; ring
    rw [h1, h2]
    gcongr
  have hrpow : ((t + δ) / t) ^ ((D : ℝ) / 2 - 1) ≤ (v / u) ^ (D - 2) := by
    have hstep := Real.rpow_le_rpow (div_nonneg htd htpos.le) hbase hα
    have heq : ((v / u) ^ 2) ^ ((D : ℝ) / 2 - 1) = (v / u) ^ (D - 2) := by
      rw [← Real.rpow_natCast (v / u) 2, ← Real.rpow_mul (div_nonneg (hu.le.trans huv) hu.le)]
      have hcast : ((2 : ℕ) : ℝ) * ((D : ℝ) / 2 - 1) = ((D - 2 : ℕ) : ℝ) := by
        rw [Nat.cast_sub hD]; push_cast; ring
      rw [hcast, Real.rpow_natCast]
    rwa [heq] at hstep
  have hnum : (t + δ) ^ ((D : ℝ) / 2 - 1) ≤ (v / u) ^ (D - 2) * t ^ ((D : ℝ) / 2 - 1) := by
    have hmul := mul_le_mul_of_nonneg_right hrpow (Real.rpow_nonneg htpos.le ((D : ℝ) / 2 - 1))
    rw [Real.div_rpow htd htpos.le, div_mul_cancel₀ _ (Real.rpow_pos_of_pos htpos _).ne'] at hmul
    exact hmul
  have hexp : rexp (-(t + δ) / 2) = rexp (-δ / 2) * rexp (-t / 2) := by
    rw [← Real.exp_add]; congr 1; ring
  unfold chiSqDensity
  rw [hexp]
  have hC := chiSq_const_pos hD
  calc (t + δ) ^ ((D : ℝ) / 2 - 1) * (rexp (-δ / 2) * rexp (-t / 2)) /
          (2 ^ ((D : ℝ) / 2) * Real.Gamma ((D : ℝ) / 2))
      ≤ ((v / u) ^ (D - 2) * t ^ ((D : ℝ) / 2 - 1)) * (rexp (-δ / 2) * rexp (-t / 2)) /
          (2 ^ ((D : ℝ) / 2) * Real.Gamma ((D : ℝ) / 2)) := by
        gcongr
    _ = (v / u) ^ (D - 2) * rexp (-δ / 2) *
          (t ^ ((D : ℝ) / 2 - 1) * rexp (-t / 2) /
            (2 ^ ((D : ℝ) / 2) * Real.Gamma ((D : ℝ) / 2))) := by ring

-- Integrability of chi_D^2 density on (a, inf) for any a > 0.
lemma integrableOn_chiSqDensity_Ioi {D : ℕ} (hD : 2 ≤ D) {a : ℝ} (ha : 0 < a) :
    IntegrableOn (chiSqDensity D) (Set.Ioi a) volume := by
  have hs : (0 : ℝ) < (D : ℝ) / 2 := by
    have : (0 : ℝ) < D := Nat.cast_pos.mpr (by omega); positivity
  have hgam_ind : Integrable
      ((Set.Ioi (0 : ℝ)).indicator fun x : ℝ => rexp (-x) * x ^ ((D : ℝ) / 2 - 1)) volume :=
    (integrable_indicator_iff measurableSet_Ioi).mpr (Real.GammaIntegral_convergent hs)
  have hcomp := hgam_ind.comp_mul_left' (by norm_num : (1 / 2 : ℝ) ≠ 0)
  have hscale : IntegrableOn (fun t : ℝ => rexp (-(t / 2)) * (t / 2) ^ ((D : ℝ) / 2 - 1))
      (Set.Ioi 0) volume := by
    rw [← integrable_indicator_iff measurableSet_Ioi]
    refine hcomp.congr (ae_of_all _ fun t => ?_)
    dsimp only
    have hiff : (1 / 2 : ℝ) * t ∈ Set.Ioi (0 : ℝ) ↔ t ∈ Set.Ioi (0 : ℝ) := by
      simp only [Set.mem_Ioi]; constructor <;> intro h <;> linarith
    by_cases ht : t ∈ Set.Ioi (0 : ℝ)
    · rw [Set.indicator_of_mem (hiff.mpr ht), Set.indicator_of_mem ht]
      rw [show (1 / 2 : ℝ) * t = t / 2 by ring]
    · rw [Set.indicator_of_notMem (mt hiff.mp ht), Set.indicator_of_notMem ht]
  have hbase : IntegrableOn (fun t : ℝ => t ^ ((D : ℝ) / 2 - 1) * rexp (-t / 2))
      (Set.Ioi 0) volume := by
    refine IntegrableOn.congr_fun (hscale.const_mul (2 ^ ((D : ℝ) / 2 - 1))) (fun t ht => ?_) measurableSet_Ioi
    have ht0 : 0 < t := ht
    have hrp : (t / 2) ^ ((D : ℝ) / 2 - 1) = t ^ ((D : ℝ) / 2 - 1) / 2 ^ ((D : ℝ) / 2 - 1) :=
      Real.div_rpow ht0.le (by norm_num) _
    rw [hrp]
    have h2 : (2 : ℝ) ^ ((D : ℝ) / 2 - 1) ≠ 0 := (Real.rpow_pos_of_pos (by norm_num) _).ne'
    have he : rexp (-(t / 2)) = rexp (-t / 2) := by congr 1; ring
    rw [he]; field_simp [h2]
  have hsub := hbase.mono_set (Set.Ioi_subset_Ioi ha.le)
  unfold chiSqDensity
  exact hsub.div_const _

-- Exact integrated chi_D^2 tail ratio bound (Eq. `762`-`764`).
theorem chiSq_tail_ratio_le {D : ℕ} (hD : 2 ≤ D) {u v : ℝ} (hu : 0 < u) (huv : u ≤ v) :
    (∫ t in Set.Ioi (v ^ 2), chiSqDensity D t) ≤
      (v / u) ^ (D - 2) * rexp (-(v ^ 2 - u ^ 2) / 2) *
        (∫ t in Set.Ioi (u ^ 2), chiSqDensity D t) := by
  set δ := v ^ 2 - u ^ 2
  have hshift_fn : ∀ t : ℝ,
      (Set.Ioi (v ^ 2)).indicator (chiSqDensity D) (t + δ) =
      (Set.Ioi (u ^ 2)).indicator (fun s => chiSqDensity D (s + δ)) t := by
    intro t
    have hiff : t + δ ∈ Set.Ioi (v ^ 2) ↔ t ∈ Set.Ioi (u ^ 2) := by
      simp only [Set.mem_Ioi, δ]; constructor <;> intro h <;> linarith
    by_cases ht : t ∈ Set.Ioi (u ^ 2)
    · rw [Set.indicator_of_mem (hiff.mpr ht), Set.indicator_of_mem ht]
    · rw [Set.indicator_of_notMem (mt hiff.mp ht), Set.indicator_of_notMem ht]
  have hshift : (∫ t in Set.Ioi (v ^ 2), chiSqDensity D t) =
      ∫ t in Set.Ioi (u ^ 2), chiSqDensity D (t + δ) := by
    rw [← MeasureTheory.integral_indicator measurableSet_Ioi,
        ← MeasureTheory.integral_indicator measurableSet_Ioi,
        ← MeasureTheory.integral_add_right_eq_self _ δ]
    congr 1; funext t; exact hshift_fn t
  rw [hshift]
  have hint_u : IntegrableOn (chiSqDensity D) (Set.Ioi (u ^ 2)) volume :=
    integrableOn_chiSqDensity_Ioi hD (pow_pos hu 2)
  have hint_shift : IntegrableOn (fun t => chiSqDensity D (t + δ)) (Set.Ioi (u ^ 2)) volume := by
    rw [← integrable_indicator_iff measurableSet_Ioi]
    have hint_v : Integrable ((Set.Ioi (v ^ 2)).indicator (chiSqDensity D)) volume :=
      (integrable_indicator_iff measurableSet_Ioi).mpr
        (integrableOn_chiSqDensity_Ioi hD (pow_pos (lt_of_lt_of_le hu huv) 2))
    exact (hint_v.comp_add_right δ).congr (ae_of_all _ hshift_fn)
  rw [← MeasureTheory.integral_const_mul]
  refine setIntegral_mono_on hint_shift (hint_u.const_mul _) measurableSet_Ioi fun t ht => ?_
  exact chiSq_ratio_le hD hu huv (le_of_lt ht)

-- Exact quadratic peak threshold u(D, P, B) (Eq. `771`-`772`).
def peakU (D : ℕ) (P B : ℝ) : ℝ :=
  (sqrt (1 + P) * B * sqrt D + sqrt (D * B ^ 2 + 2 * D * log (sqrt (1 + P)))) / sqrt P

def peakV (D : ℕ) (P B : ℝ) : ℝ :=
  sqrt (1 + P) * peakU D P B - B * sqrt (D * P)

theorem peakV_sq_sub_peakU_sq {D : ℕ} (hD : 1 ≤ D) {P B : ℝ} (hP : 0 < P) (hB : 0 < B) :
    (peakV D P B) ^ 2 - (peakU D P B) ^ 2 = 2 * (D : ℝ) * log (sqrt (1 + P)) := by
  have hs_pos : 0 < sqrt (1 + P) := Real.sqrt_pos.mpr (by linarith)
  have hσ_pos : 0 < sqrt P := Real.sqrt_pos.mpr hP
  have hs2 : sqrt (1 + P) ^ 2 = 1 + P := Real.sq_sqrt (by linarith)
  have hσ2 : sqrt P ^ 2 = P := Real.sq_sqrt hP.le
  have hDnn : (0 : ℝ) ≤ D := Nat.cast_nonneg D
  have hs_ge1 : 1 ≤ sqrt (1 + P) := by
    calc (1 : ℝ) = sqrt 1 := Real.sqrt_one.symm
      _ ≤ sqrt (1 + P) := Real.sqrt_le_sqrt (by linarith)
  have hlog_nn : 0 ≤ log (sqrt (1 + P)) := Real.log_nonneg hs_ge1
  have hrad_nn : 0 ≤ (D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log (sqrt (1 + P)) := by positivity
  have hR2 : sqrt ((D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log (sqrt (1 + P))) ^ 2 =
      (D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log (sqrt (1 + P)) := Real.sq_sqrt hrad_nn
  have hDP : sqrt ((D : ℝ) * P) = sqrt D * sqrt P := Real.sqrt_mul hDnn P
  have hD2 : sqrt D ^ 2 = (D : ℝ) := Real.sq_sqrt hDnn
  unfold peakV peakU
  rw [hDP]
  set s := sqrt (1 + P)
  set R := sqrt ((D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log s)
  field_simp [hσ_pos.ne']
  rw [hσ2]
  have hstep1 : s * (s * B * sqrt D + R) - B * sqrt D * P = B * sqrt D + s * R := by
    linear_combination B * sqrt D * hs2
  rw [hstep1]
  have hstep2 : (B * sqrt D + s * R) ^ 2 - (s * B * sqrt D + R) ^ 2 =
      (s ^ 2 - 1) * (R ^ 2 - B ^ 2 * sqrt D ^ 2) := by ring
  rw [hstep2, hs2, hR2, hD2]
  ring

theorem peakV_gt_peakU {D : ℕ} (hD : 1 ≤ D) {P B : ℝ} (hP : 0 < P) (hB : 0 < B) :
    0 < peakU D P B ∧ peakU D P B < peakV D P B ∧ peakV D P B < sqrt (1 + P) * peakU D P B := by
  have hDpos : (0 : ℝ) < D := Nat.cast_pos.mpr (by omega)
  have hσ_pos : 0 < sqrt P := Real.sqrt_pos.mpr hP
  have hs_gt1 : 1 < sqrt (1 + P) := by
    calc (1 : ℝ) = sqrt 1 := Real.sqrt_one.symm
      _ < sqrt (1 + P) := Real.sqrt_lt_sqrt (by norm_num) (by linarith)
  have hlog_pos : 0 < log (sqrt (1 + P)) := Real.log_pos hs_gt1
  have hu_pos : 0 < peakU D P B := by
    unfold peakU
    exact div_pos (by positivity) hσ_pos
  have hv_lt : peakV D P B < sqrt (1 + P) * peakU D P B := by
    unfold peakV
    have hDpos : (0 : ℝ) < D := Nat.cast_pos.mpr (by omega)
    have : 0 < B * sqrt ((D : ℝ) * P) := by positivity
    linarith
  have hv_sq : peakU D P B ^ 2 < peakV D P B ^ 2 := by
    have heq := peakV_sq_sub_peakU_sq hD hP hB
    nlinarith
  have hv_nn : 0 ≤ peakV D P B := by
    unfold peakV peakU
    have hDP : sqrt ((D : ℝ) * P) = sqrt D * sqrt P := Real.sqrt_mul (Nat.cast_nonneg D) P
    rw [hDP]
    have hnum : sqrt (1 + P) * (sqrt (1 + P) * B * sqrt D +
        sqrt ((D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log (sqrt (1 + P)))) -
        B * sqrt D * P ≥ 0 := by
      have hs2 : sqrt (1 + P) ^ 2 = 1 + P := Real.sq_sqrt (by linarith)
      have hterm1 : 0 ≤ B * sqrt D := by positivity
      have hterm2 : 0 ≤ sqrt (1 + P) * sqrt ((D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log (sqrt (1 + P))) := by
        positivity
      nlinarith
    have hrew : sqrt (1 + P) * ((sqrt (1 + P) * B * sqrt D +
        sqrt ((D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log (sqrt (1 + P)))) / sqrt P) -
        B * (sqrt D * sqrt P) =
        (sqrt (1 + P) * (sqrt (1 + P) * B * sqrt D +
          sqrt ((D : ℝ) * B ^ 2 + 2 * (D : ℝ) * log (sqrt (1 + P)))) -
          B * sqrt D * P) / sqrt P := by
      field_simp [hσ_pos.ne']
      rw [Real.sq_sqrt hP.le]; ring
    rw [hrew]
    exact div_nonneg hnum hσ_pos.le
  refine ⟨hu_pos, ?_, hv_lt⟩
  nlinarith

-- Exact chi_D^2 tail probability ratio <= s^(-2) at the optimal threshold (Eq. `778`).
theorem peakND_chiSq_tail_ratio {D : ℕ} (hD : 2 ≤ D) {P B : ℝ} (hP : 0 < P) (hB : 0 < B) :
    let s := sqrt (1 + P)
    (∫ t in Set.Ioi ((peakV D P B) ^ 2), chiSqDensity D t) ≤
      s ^ (-(2 : ℤ)) * (∫ t in Set.Ioi ((peakU D P B) ^ 2), chiSqDensity D t) := by
  intro s
  have hD1 : 1 ≤ D := by omega
  obtain ⟨hu_pos, huv, hv_lt⟩ := peakV_gt_peakU hD1 hP hB
  have hs_pos : 0 < s := Real.sqrt_pos.mpr (by linarith)
  have hrat := chiSq_tail_ratio_le hD hu_pos huv.le
  have hvu_le : (peakV D P B / peakU D P B) ^ (D - 2) ≤ s ^ (D - 2) :=
    pow_le_pow_left₀ (div_nonneg (hu_pos.le.trans huv.le) hu_pos.le) ((div_le_iff₀ hu_pos).mpr hv_lt.le) (D - 2)
  have hdiff := peakV_sq_sub_peakU_sq hD1 hP hB
  have hexp_eq : rexp (-((peakV D P B) ^ 2 - (peakU D P B) ^ 2) / 2) = (s ^ D)⁻¹ := by
    rw [hdiff, show -(2 * (D : ℝ) * log s) / 2 = -((D : ℝ) * log s) by ring, Real.exp_neg,
        show (D : ℝ) * log s = log (s ^ D) by rw [Real.log_pow], Real.exp_log (pow_pos hs_pos D)]
  have hs_simp : s ^ (D - 2) * (s ^ D)⁻¹ = s ^ (-(2 : ℤ)) := by
    have hsplit : s ^ D = s ^ (D - 2) * s ^ 2 := by
      rw [← pow_add, Nat.sub_add_cancel hD]
    rw [hsplit, mul_inv, zpow_neg, zpow_two]
    field_simp [hs_pos.ne']
  have hq_nn : 0 ≤ ∫ t in Set.Ioi ((peakU D P B) ^ 2), chiSqDensity D t :=
    setIntegral_nonneg measurableSet_Ioi fun t ht => chiSqDensity_nonneg hD (le_trans (sq_nonneg _) ht.le)
  calc (∫ t in Set.Ioi ((peakV D P B) ^ 2), chiSqDensity D t)
      ≤ (peakV D P B / peakU D P B) ^ (D - 2) * rexp (-((peakV D P B) ^ 2 - (peakU D P B) ^ 2) / 2) *
          (∫ t in Set.Ioi ((peakU D P B) ^ 2), chiSqDensity D t) := hrat
    _ ≤ s ^ (D - 2) * (s ^ D)⁻¹ * (∫ t in Set.Ioi ((peakU D P B) ^ 2), chiSqDensity D t) := by
        rw [hexp_eq]; gcongr
    _ = s ^ (-(2 : ℤ)) * (∫ t in Set.Ioi ((peakU D P B) ^ 2), chiSqDensity D t) := by
        rw [hs_simp]

-- General-D KL converse from any radial event with tail ratio <= s^(-2) (Eq. `783`-`790`).
theorem peakND_kl_from_tail_ratio {Ω : Type*} [MeasurableSpace Ω]
    {μ ν : Measure Ω} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    {E : Set Ω} {P : ℝ} (hP : 0 < P)
    (hm : μ.real E ≤ (1 + P)⁻¹ * ν.real E) :
    ENNReal.ofReal (ν.real E * (1 - (1 + log (1 + P)) / (1 + P))) ≤ klDiv μ ν := by
  have h1P : 0 < 1 + P := by linarith
  have hc0 : 0 < (1 + P)⁻¹ := inv_pos.mpr h1P
  have hc1 : (1 + P)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith)
  have hkl := Complex22Check.event_kl hc0 hc1 hm
  have heq : klFun (1 + P)⁻¹ = 1 - (1 + log (1 + P)) / (1 + P) := by
    rw [klFun_apply, Real.log_inv]
    field_simp [h1P.ne']
    ring
  simpa [heq] using hkl

-- Exact chi_D^2 tail lower bound (Eq. `806`) giving asymptotic exponent D * B^2 / 2.
theorem chiSq_tail_ge {D : ℕ} (hD : 2 ≤ D) {u : ℝ} (hu : 0 < u) :
    u ^ (D - 2) * rexp (-u ^ 2 / 2) / (2 ^ ((D : ℝ) / 2 - 1) * Real.Gamma ((D : ℝ) / 2)) ≤
      ∫ t in Set.Ioi (u ^ 2), chiSqDensity D t := by
  have hC := chiSq_const_pos hD
  have hα : 0 ≤ (D : ℝ) / 2 - 1 := by
    have : (2 : ℝ) ≤ D := by exact_mod_cast hD
    linarith
  have hint_exp : IntegrableOn (fun t : ℝ => rexp (-(1 / 2) * t)) (Set.Ioi (u ^ 2)) volume :=
    integrableOn_exp_mul_Ioi (by norm_num : -(1 / 2 : ℝ) < 0) (u ^ 2)
  have hval_exp : ∫ t in Set.Ioi (u ^ 2), rexp (-(1 / 2) * t) = 2 * rexp (-u ^ 2 / 2) := by
    rw [integral_exp_mul_Ioi (by norm_num : -(1 / 2 : ℝ) < 0) (u ^ 2)]
    ring_nf
  have hlow_int : IntegrableOn
      (fun t : ℝ => u ^ (D - 2) * rexp (-(1 / 2) * t) / (2 ^ ((D : ℝ) / 2) * Real.Gamma ((D : ℝ) / 2)))
      (Set.Ioi (u ^ 2)) volume :=
    (hint_exp.const_mul (u ^ (D - 2))).div_const _
  have hmono := setIntegral_mono_on hlow_int (integrableOn_chiSqDensity_Ioi hD (pow_pos hu 2))
    measurableSet_Ioi fun t ht => by
      have ht_ge : u ^ 2 ≤ t := le_of_lt ht
      have hpow_le : u ^ (D - 2) ≤ t ^ ((D : ℝ) / 2 - 1) := by
        have hstep := Real.rpow_le_rpow (sq_nonneg u) ht_ge hα
        have heq : (u ^ 2) ^ ((D : ℝ) / 2 - 1) = u ^ (D - 2) := by
          rw [← Real.rpow_natCast u 2, ← Real.rpow_mul hu.le]
          have hcast : ((2 : ℕ) : ℝ) * ((D : ℝ) / 2 - 1) = ((D - 2 : ℕ) : ℝ) := by
            rw [Nat.cast_sub hD]; push_cast; ring
          rw [hcast, Real.rpow_natCast]
        rwa [heq] at hstep
      have hexp_eq : rexp (-(1 / 2) * t) = rexp (-t / 2) := by congr 1; ring
      unfold chiSqDensity
      rw [hexp_eq]
      gcongr
  have hcalc : ∫ t in Set.Ioi (u ^ 2),
      u ^ (D - 2) * rexp (-(1 / 2) * t) / (2 ^ ((D : ℝ) / 2) * Real.Gamma ((D : ℝ) / 2)) =
      u ^ (D - 2) * rexp (-u ^ 2 / 2) / (2 ^ ((D : ℝ) / 2 - 1) * Real.Gamma ((D : ℝ) / 2)) := by
    rw [MeasureTheory.integral_div, MeasureTheory.integral_const_mul, hval_exp]
    have h2 : (2 : ℝ) ^ ((D : ℝ) / 2) = 2 * 2 ^ ((D : ℝ) / 2 - 1) := by
      have harg : (D : ℝ) / 2 = 1 + ((D : ℝ) / 2 - 1) := by ring
      conv_lhs => rw [harg]
      rw [Real.rpow_add (by norm_num : (0 : ℝ) < 2), Real.rpow_one]
    rw [h2]
    have hpos1 : (2 : ℝ) ^ ((D : ℝ) / 2 - 1) ≠ 0 := (Real.rpow_pos_of_pos (by norm_num) _).ne'
    have hpos2 : Real.Gamma ((D : ℝ) / 2) ≠ 0 := (Real.Gamma_pos_of_pos (by positivity)).ne'
    field_simp [hpos1, hpos2]
  rwa [hcalc] at hmono

-- Note exact factor-2 match between circular peak (DB^2/2) and square/1D peak (B^2/2) at D=2.
theorem spherical_vs_square_peak_separation {D : ℕ} (hD : 2 ≤ D) {B : ℝ} (hB : 0 < B) :
    B ^ 2 / 2 < (D : ℝ) * B ^ 2 / 2 ∧
    ((D : ℝ) * B ^ 2 / 2) / (B ^ 2 / 2) = (D : ℝ) := by
  have hD2 : (2 : ℝ) ≤ D := by exact_mod_cast hD
  refine ⟨by nlinarith, by field_simp [hB.ne']⟩

end Complex22PeakND
