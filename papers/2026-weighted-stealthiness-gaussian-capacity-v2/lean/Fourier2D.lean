import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Certificate

noncomputable section
open MeasureTheory Real Complex
open scoped FourierTransform RealInnerProductSpace Topology

namespace Complex22Fourier

/- Analytic 2D Fourier transform bridge closing the algebra-to-Fourier gap for
   both the degree-3 and degree-5 radial Laguerre Cohn-Elkies certificates in
   Certificate.lean. Proves directly from Mathlib's
   `fourierIntegral_gaussian_innerProductSpace` via differentiation under the
   integral sign in the Gaussian scale parameter t > 0 that `ft3` and `ft5`
   equal the exact 2D `Real.fourierIntegral` on `EuclideanSpace ℝ (Fin 2)`. -/

abbrev E2 := EuclideanSpace ℝ (Fin 2)

def gBase (k : ℕ) (t : ℝ) (v : E2) : ℂ :=
  ((π * ‖v‖ ^ 2 : ℝ) : ℂ) ^ k * cexp (-(π * t : ℂ) * (‖v‖ : ℂ) ^ 2)

def G (k : ℕ) (t : ℝ) (w : E2) : ℂ := 𝓕 (gBase k t) w

lemma norm_gBase (k : ℕ) (t : ℝ) (v : E2) :
    ‖gBase k t v‖ = (π * ‖v‖ ^ 2) ^ k * rexp (-t * (π * ‖v‖ ^ 2)) := by
  unfold gBase
  rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (by positivity), Complex.norm_exp]
  congr 2
  have hre : (-(π * (t : ℂ)) * (‖v‖ : ℂ) ^ 2).re = -t * (π * ‖v‖ ^ 2) := by
    have : -(π * (t : ℂ)) * (‖v‖ : ℂ) ^ 2 = ((-t * (π * ‖v‖ ^ 2) : ℝ) : ℂ) := by
      push_cast; ring
    rw [this, Complex.ofReal_re]
  exact hre

lemma pow_mul_exp_neg_le (k : ℕ) {a u : ℝ} (ha : 0 < a) (hu : 0 ≤ u) :
    u ^ k * rexp (-a * u) ≤ ((k : ℝ) / a) ^ k := by
  rcases eq_or_ne k 0 with rfl | hk
  · simp only [pow_zero, one_mul]
    exact Real.exp_le_one_iff.mpr (by nlinarith)
  have hk_pos : (0 : ℝ) < k := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hk)
  set s := a * u / k
  have hs0 : 0 ≤ s := by positivity
  have hs_le : s ≤ rexp s := by linarith [Real.add_one_le_exp s]
  have hpow : s ^ k ≤ (rexp s) ^ k := pow_le_pow_left₀ hs0 hs_le k
  rw [← Real.exp_nat_mul] at hpow
  have hks : (k : ℝ) * s = a * u := by dsimp [s]; field_simp [hk_pos.ne']
  rw [hks] at hpow
  have hmul := mul_le_mul_of_nonneg_right hpow (Real.exp_pos (-a * u)).le
  rw [← Real.exp_add, show a * u + -a * u = 0 by ring, Real.exp_zero] at hmul
  have hfactor : u ^ k * rexp (-a * u) = ((k : ℝ) / a) ^ k * (s ^ k * rexp (-a * u)) := by
    dsimp [s]
    have h1 : ((k : ℝ) / a) * (a * u / k) = u := by field_simp [ha.ne', hk_pos.ne']
    rw [← mul_assoc, ← mul_pow, h1]
  rw [hfactor]
  calc ((k : ℝ) / a) ^ k * (s ^ k * rexp (-a * u))
      ≤ ((k : ℝ) / a) ^ k * 1 := mul_le_mul_of_nonneg_left hmul (by positivity)
    _ = ((k : ℝ) / a) ^ k := mul_one _

lemma continuous_gBase (k : ℕ) (t : ℝ) : Continuous (gBase k t) := by
  unfold gBase
  fun_prop

lemma integrable_gBase (k : ℕ) {t : ℝ} (ht : 0 < t) : Integrable (gBase k t) (volume : Measure E2) := by
  have hgauss : Integrable (fun v : E2 => cexp (-(π * t / 2 : ℂ) * (‖v‖ : ℂ) ^ 2)) volume := by
    have hb : 0 < ((π * t / 2 : ℝ) : ℂ).re := by
      simp only [Complex.ofReal_re]; positivity
    simpa [ofReal_mul, ofReal_div, ofReal_ofNat] using
      GaussianFourier.integrable_cexp_neg_mul_sq_norm_add (V := E2) hb 0 (0 : E2)
  have hbound_int : Integrable (fun v : E2 =>
      ((k : ℝ) / (t / 2)) ^ k * rexp (-(π * t / 2) * ‖v‖ ^ 2)) volume := by
    refine (hgauss.norm.const_mul (((k : ℝ) / (t / 2)) ^ k)).congr ?_
    filter_upwards with v
    congr 1
    rw [Complex.norm_exp]
    congr 1
    have : (-(π * (t : ℂ) / 2) * (‖v‖ : ℂ) ^ 2).re = -(π * t / 2) * ‖v‖ ^ 2 := by
      have hcast : -(π * (t : ℂ) / 2) * (‖v‖ : ℂ) ^ 2 = ((-(π * t / 2) * ‖v‖ ^ 2 : ℝ) : ℂ) := by
        push_cast; ring
      rw [hcast, Complex.ofReal_re]
    exact this
  refine hbound_int.mono' (continuous_gBase k t).aestronglyMeasurable (ae_of_all _ fun v => ?_)
  rw [norm_gBase]
  have heq : -t * (π * ‖v‖ ^ 2) = -(t / 2) * (π * ‖v‖ ^ 2) + -(π * t / 2) * ‖v‖ ^ 2 := by ring
  rw [heq, Real.exp_add, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    (pow_mul_exp_neg_le k (by positivity : 0 < t / 2) (by positivity))
    (Real.exp_pos _).le

theorem G_zero {t : ℝ} (ht : 0 < t) (w : E2) :
    G 0 t w = ((t⁻¹ * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ) := by
  unfold G gBase
  simp only [pow_zero, one_mul]
  have hb : 0 < ((π * t : ℝ) : ℂ).re := by
    simp only [Complex.ofReal_re]; positivity
  have h := fourierIntegral_gaussian_innerProductSpace (V := E2) hb w
  have hfin : (Module.finrank ℝ E2 : ℂ) / 2 = 1 := by
    have : Module.finrank ℝ E2 = 2 := finrank_euclideanSpace_fin
    rw [this]; norm_num
  have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  have htC : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht.ne'
  have hrewrite : (fun v : E2 => cexp (-(π * (t : ℂ)) * (‖v‖ : ℂ) ^ 2)) =
      (fun v : E2 => cexp (-((π * t : ℝ) : ℂ) * ‖v‖ ^ 2)) := by
    funext v; push_cast; ring_nf
  rw [hrewrite, h, hfin, Complex.cpow_one]
  push_cast
  have h1 : (π : ℂ) / ((π : ℂ) * (t : ℂ)) = (t : ℂ)⁻¹ := by field_simp [hpi, htC]
  have h2 : -((π : ℂ) ^ 2) * (‖w‖ : ℂ) ^ 2 / ((π : ℂ) * (t : ℂ)) =
      -((π : ℂ) * (‖w‖ : ℂ) ^ 2 / (t : ℂ)) := by field_simp [hpi, htC]
  rw [h1, h2]

theorem hasDerivAt_G (k : ℕ) {t₀ : ℝ} (ht₀ : 0 < t₀) (w : E2) :
    HasDerivAt (fun t => G k t w) (-G (k + 1) t₀ w) t₀ := by
  let F : ℝ → E2 → ℂ := fun t v =>
    cexp (-2 * π * Complex.I * ⟪v, w⟫) * gBase k t v
  let F' : ℝ → E2 → ℂ := fun t v =>
    -(cexp (-2 * π * Complex.I * ⟪v, w⟫) * gBase (k + 1) t v)
  let bound : E2 → ℝ := fun v =>
    (((k + 1 : ℕ) : ℝ) / (t₀ / 4)) ^ (k + 1) * rexp (-(π * t₀ / 4) * ‖v‖ ^ 2)
  have h_eq : ∀ t : ℝ, G k t w = ∫ v : E2, F t v := by
    intro t
    unfold G
    rw [Real.fourierIntegral_eq']
    refine integral_congr_ae (ae_of_all _ fun v => ?_)
    dsimp [F]
    congr 2
    push_cast
    ring
  have hF_meas : ∀ᶠ t in 𝓝 t₀, AEStronglyMeasurable (F t) volume :=
    Filter.Eventually.of_forall fun t =>
      ((show Continuous (fun v : E2 => cexp (-2 * π * Complex.I * ⟪v, w⟫)) by fun_prop).mul
        (continuous_gBase k t)).aestronglyMeasurable
  have hF_int : Integrable (F t₀) volume := by
    refine (integrable_gBase k ht₀).norm.mono' ?_ (ae_of_all _ fun v => ?_)
    · exact ((show Continuous (fun v : E2 => cexp (-2 * π * Complex.I * ⟪v, w⟫)) by fun_prop).mul
        (continuous_gBase k t₀)).aestronglyMeasurable
    · dsimp [F]
      rw [norm_mul, Complex.norm_exp]
      have hre : (-2 * (π : ℂ) * Complex.I * (⟪v, w⟫ : ℂ)).re = 0 := by
        have : -2 * (π : ℂ) * Complex.I * (⟪v, w⟫ : ℂ) =
            ((-2 * π * ⟪v, w⟫ : ℝ) : ℂ) * Complex.I := by push_cast; ring
        rw [this]; simp
      rw [hre, Real.exp_zero, one_mul]
  have hF'_meas : AEStronglyMeasurable (F' t₀) volume :=
    (((show Continuous (fun v : E2 => cexp (-2 * π * Complex.I * ⟪v, w⟫)) by fun_prop).mul
      (continuous_gBase (k + 1) t₀)).neg).aestronglyMeasurable
  have h_bound : ∀ᵐ v : E2 ∂volume, ∀ t ∈ Metric.ball t₀ (t₀ / 2), ‖F' t v‖ ≤ bound v := by
    refine ae_of_all _ fun v t ht => ?_
    have ht_gt : t₀ / 2 < t := by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt] at ht; linarith
    dsimp [F', bound]
    rw [norm_neg, norm_mul, Complex.norm_exp]
    have hre : (-2 * (π : ℂ) * Complex.I * (⟪v, w⟫ : ℂ)).re = 0 := by
      have : -2 * (π : ℂ) * Complex.I * (⟪v, w⟫ : ℂ) =
          ((-2 * π * ⟪v, w⟫ : ℝ) : ℂ) * Complex.I := by push_cast; ring
      rw [this]; simp
    rw [hre, Real.exp_zero, one_mul, norm_gBase]
    have hle1 : rexp (-t * (π * ‖v‖ ^ 2)) ≤ rexp (-(t₀ / 2) * (π * ‖v‖ ^ 2)) :=
      Real.exp_le_exp.mpr (by nlinarith [show 0 ≤ π * ‖v‖ ^ 2 by positivity])
    calc (π * ‖v‖ ^ 2) ^ (k + 1) * rexp (-t * (π * ‖v‖ ^ 2))
        ≤ (π * ‖v‖ ^ 2) ^ (k + 1) * rexp (-(t₀ / 2) * (π * ‖v‖ ^ 2)) :=
          mul_le_mul_of_nonneg_left hle1 (by positivity)
      _ = ((π * ‖v‖ ^ 2) ^ (k + 1) * rexp (-(t₀ / 4) * (π * ‖v‖ ^ 2))) *
            rexp (-(π * t₀ / 4) * ‖v‖ ^ 2) := by
          rw [mul_assoc, ← Real.exp_add]; congr 2; ring
      _ ≤ (((k + 1 : ℕ) : ℝ) / (t₀ / 4)) ^ (k + 1) * rexp (-(π * t₀ / 4) * ‖v‖ ^ 2) :=
          mul_le_mul_of_nonneg_right
            (pow_mul_exp_neg_le (k + 1) (by positivity) (by positivity))
            (Real.exp_pos _).le
  have hbound_int : Integrable bound volume := by
    have hb : 0 < ((π * t₀ / 4 : ℝ) : ℂ).re := by simp only [Complex.ofReal_re]; positivity
    have hgauss := GaussianFourier.integrable_cexp_neg_mul_sq_norm_add (V := E2) hb 0 (0 : E2)
    refine (hgauss.norm.const_mul ((((k + 1 : ℕ) : ℝ) / (t₀ / 4)) ^ (k + 1))).congr ?_
    filter_upwards with v
    dsimp [bound]
    congr 1
    rw [Complex.norm_exp]
    congr 1
    have : (-((π * t₀ / 4 : ℝ) : ℂ) * (‖v‖ : ℂ) ^ 2).re = -(π * t₀ / 4) * ‖v‖ ^ 2 := by
      have hcast : -((π * t₀ / 4 : ℝ) : ℂ) * (‖v‖ : ℂ) ^ 2 = ((-(π * t₀ / 4) * ‖v‖ ^ 2 : ℝ) : ℂ) := by
        push_cast; ring
      rw [hcast, Complex.ofReal_re]
    simpa [mul_zero, zero_mul, add_zero] using this
  have h_diff : ∀ᵐ v : E2 ∂volume, ∀ t ∈ Metric.ball t₀ (t₀ / 2), HasDerivAt (F · v) (F' t v) t := by
    refine ae_of_all _ fun v t _ => ?_
    have hlin : HasDerivAt (fun s : ℝ => -(π * (s : ℂ)) * (‖v‖ : ℂ) ^ 2)
        (-(π * ‖v‖ ^ 2 : ℂ)) t := by
      have h1 : HasDerivAt (fun s : ℝ => (s : ℂ)) 1 t := Complex.ofRealCLM.hasDerivAt
      convert (h1.const_mul (π : ℂ)).neg.mul_const ((‖v‖ : ℂ) ^ 2) using 1
      ring
    have hexp := hlin.cexp
    have hmul := (hexp.const_mul (((π * ‖v‖ ^ 2 : ℝ) : ℂ) ^ k)).const_mul
      (cexp (-2 * π * Complex.I * ⟪v, w⟫))
    convert hmul using 1
    dsimp [F', gBase]
    rw [pow_succ]
    push_cast
    ring
  have hres := (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (by positivity : 0 < t₀ / 2) hF_meas hF_int hF'_meas h_bound hbound_int h_diff).2
  have hG_deriv : HasDerivAt (fun t => G k t w) (∫ v : E2, F' t₀ v) t₀ := by
    simpa [← h_eq] using hres
  have hval : ∫ v : E2, F' t₀ v = -G (k + 1) t₀ w := by
    dsimp [F']
    rw [integral_neg]
    congr 1
    unfold G
    rw [Real.fourierIntegral_eq']
    refine integral_congr_ae (ae_of_all _ fun v => ?_)
    dsimp only
    rw [smul_eq_mul]
    congr 1
    push_cast
    ring_nf
  simpa [hval] using hG_deriv

private lemma hasDerivAt_inv_pow (m : ℕ) {t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (fun s : ℝ => s⁻¹ ^ m) (-(m : ℝ) * t⁻¹ ^ (m + 1)) t := by
  have hi : HasDerivAt (fun s : ℝ => s⁻¹) (-(t ^ 2)⁻¹) t := hasDerivAt_inv ht
  have hp := hi.pow m
  convert hp using 1
  cases m with
  | zero => simp
  | succ m =>
    simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
    have hinv : t ^ 2 * t⁻¹ ^ 2 = 1 := by
      rw [← mul_pow, mul_inv_cancel₀ ht, one_pow]
    field_simp [ht]
    linear_combination -(t⁻¹ ^ m) * hinv

private lemma hasDerivAt_h_exp {h : ℝ → ℝ} {h' : ℝ} {t u : ℝ} (ht : t ≠ 0)
    (hh : HasDerivAt h h' t) :
    HasDerivAt (fun s => ((h s * rexp (-(u / s)) : ℝ) : ℂ))
      (((h' + h t * u * t⁻¹ ^ 2) * rexp (-(u / t)) : ℝ) : ℂ) t := by
  have harg : HasDerivAt (fun s : ℝ => -(u / s)) (u * t⁻¹ ^ 2) t := by
    have := (hasDerivAt_inv ht).const_mul (-u)
    convert this using 1
    · funext s; ring
    · field_simp [ht]
  have hreal : HasDerivAt (fun s : ℝ => h s * rexp (-(u / s)))
      ((h' + h t * u * t⁻¹ ^ 2) * rexp (-(u / t))) t := by
    convert hh.mul harg.exp using 1; ring
  exact hreal.ofReal_comp

private lemma G_step (k : ℕ) (h h_next : ℝ → ℝ → ℝ)
    (hprev : ∀ t, 0 < t → ∀ w : E2, G k t w = ((h t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ))
    (hderiv : ∀ t u, 0 < t → HasDerivAt (fun s => ((h s u * rexp (-(u / s)) : ℝ) : ℂ))
      ((-(h_next t u * rexp (-(u / t))) : ℝ) : ℂ) t) :
    ∀ t, 0 < t → ∀ w : E2, G (k + 1) t w = ((h_next t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ) := by
  intro t ht w
  have hd1 := hasDerivAt_G k ht w
  have hcongr : (fun s => G k s w) =ᶠ[𝓝 t]
      (fun s => ((h s (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / s)) : ℝ) : ℂ)) := by
    filter_upwards [Ioi_mem_nhds ht] with s hs
    exact hprev s hs w
  have hd2 : HasDerivAt (fun s => G k s w)
      ((-(h_next t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t))) : ℝ) : ℂ) t :=
    (hderiv t (π * ‖w‖ ^ 2) ht).congr_of_eventuallyEq hcongr
  have heq := hd1.unique hd2
  simpa [Complex.ofReal_neg] using congrArg Neg.neg heq

def h0 (t _u : ℝ) : ℝ := t⁻¹
def h1 (t u : ℝ) : ℝ := t⁻¹ ^ 2 - u * t⁻¹ ^ 3
def h2 (t u : ℝ) : ℝ := 2 * t⁻¹ ^ 3 - 4 * u * t⁻¹ ^ 4 + u ^ 2 * t⁻¹ ^ 5
def h3 (t u : ℝ) : ℝ := 6 * t⁻¹ ^ 4 - 18 * u * t⁻¹ ^ 5 + 9 * u ^ 2 * t⁻¹ ^ 6 - u ^ 3 * t⁻¹ ^ 7
def h4 (t u : ℝ) : ℝ := 24 * t⁻¹ ^ 5 - 96 * u * t⁻¹ ^ 6 + 72 * u ^ 2 * t⁻¹ ^ 7 - 16 * u ^ 3 * t⁻¹ ^ 8 + u ^ 4 * t⁻¹ ^ 9
def h5 (t u : ℝ) : ℝ := 120 * t⁻¹ ^ 6 - 600 * u * t⁻¹ ^ 7 + 600 * u ^ 2 * t⁻¹ ^ 8 - 200 * u ^ 3 * t⁻¹ ^ 9 + 25 * u ^ 4 * t⁻¹ ^ 10 - u ^ 5 * t⁻¹ ^ 11

theorem G_one {t : ℝ} (ht : 0 < t) (w : E2) :
    G 1 t w = ((h1 t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ) := by
  refine G_step 0 h0 h1 (fun s hs z => G_zero hs z) (fun s u hs => ?_) t ht w
  have hh : HasDerivAt (fun r => h0 r u) (-(s⁻¹ ^ 2)) s := by
    simpa [h0] using hasDerivAt_inv_pow 1 hs.ne'
  have hres := hasDerivAt_h_exp (u := u) hs.ne' hh
  have hcoef : (-(s⁻¹ ^ 2) + h0 s u * u * s⁻¹ ^ 2) * rexp (-(u / s)) =
      -(h1 s u * rexp (-(u / s))) := by dsimp [h0, h1]; ring
  rw [hcoef] at hres; exact hres

theorem G_two {t : ℝ} (ht : 0 < t) (w : E2) :
    G 2 t w = ((h2 t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ) := by
  refine G_step 1 h1 h2 (fun s hs z => G_one hs z) (fun s u hs => ?_) t ht w
  have hh : HasDerivAt (fun r => h1 r u) (-2 * s⁻¹ ^ 3 + 3 * u * s⁻¹ ^ 4) s := by
    have d1 := hasDerivAt_inv_pow 2 hs.ne'
    have d2 := (hasDerivAt_inv_pow 3 hs.ne').const_mul u
    convert d1.sub d2 using 1; norm_num; ring
  have hres := hasDerivAt_h_exp (u := u) hs.ne' hh
  have hcoef : ((-2 * s⁻¹ ^ 3 + 3 * u * s⁻¹ ^ 4) + h1 s u * u * s⁻¹ ^ 2) * rexp (-(u / s)) =
      -(h2 s u * rexp (-(u / s))) := by dsimp [h1, h2]; ring
  rw [hcoef] at hres; exact hres

theorem G_three {t : ℝ} (ht : 0 < t) (w : E2) :
    G 3 t w = ((h3 t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ) := by
  refine G_step 2 h2 h3 (fun s hs z => G_two hs z) (fun s u hs => ?_) t ht w
  have hh : HasDerivAt (fun r => h2 r u) (-6 * s⁻¹ ^ 4 + 16 * u * s⁻¹ ^ 5 - 5 * u ^ 2 * s⁻¹ ^ 6) s := by
    have d1 := (hasDerivAt_inv_pow 3 hs.ne').const_mul 2
    have d2 := (hasDerivAt_inv_pow 4 hs.ne').const_mul (4 * u)
    have d3 := (hasDerivAt_inv_pow 5 hs.ne').const_mul (u ^ 2)
    convert (d1.sub d2).add d3 using 1; norm_num; ring
  have hres := hasDerivAt_h_exp (u := u) hs.ne' hh
  have hcoef : ((-6 * s⁻¹ ^ 4 + 16 * u * s⁻¹ ^ 5 - 5 * u ^ 2 * s⁻¹ ^ 6) + h2 s u * u * s⁻¹ ^ 2) * rexp (-(u / s)) =
      -(h3 s u * rexp (-(u / s))) := by dsimp [h2, h3]; ring
  rw [hcoef] at hres; exact hres

theorem G_four {t : ℝ} (ht : 0 < t) (w : E2) :
    G 4 t w = ((h4 t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ) := by
  refine G_step 3 h3 h4 (fun s hs z => G_three hs z) (fun s u hs => ?_) t ht w
  have hh : HasDerivAt (fun r => h3 r u)
      (-24 * s⁻¹ ^ 5 + 90 * u * s⁻¹ ^ 6 - 54 * u ^ 2 * s⁻¹ ^ 7 + 7 * u ^ 3 * s⁻¹ ^ 8) s := by
    have d1 := (hasDerivAt_inv_pow 4 hs.ne').const_mul 6
    have d2 := (hasDerivAt_inv_pow 5 hs.ne').const_mul (18 * u)
    have d3 := (hasDerivAt_inv_pow 6 hs.ne').const_mul (9 * u ^ 2)
    have d4 := (hasDerivAt_inv_pow 7 hs.ne').const_mul (u ^ 3)
    convert ((d1.sub d2).add d3).sub d4 using 1; norm_num; ring
  have hres := hasDerivAt_h_exp (u := u) hs.ne' hh
  have hcoef : ((-24 * s⁻¹ ^ 5 + 90 * u * s⁻¹ ^ 6 - 54 * u ^ 2 * s⁻¹ ^ 7 + 7 * u ^ 3 * s⁻¹ ^ 8) + h3 s u * u * s⁻¹ ^ 2) * rexp (-(u / s)) =
      -(h4 s u * rexp (-(u / s))) := by dsimp [h3, h4]; ring
  rw [hcoef] at hres; exact hres

theorem G_five {t : ℝ} (ht : 0 < t) (w : E2) :
    G 5 t w = ((h5 t (π * ‖w‖ ^ 2) * rexp (-(π * ‖w‖ ^ 2 / t)) : ℝ) : ℂ) := by
  refine G_step 4 h4 h5 (fun s hs z => G_four hs z) (fun s u hs => ?_) t ht w
  have hh : HasDerivAt (fun r => h4 r u)
      (-120 * s⁻¹ ^ 6 + 576 * u * s⁻¹ ^ 7 - 504 * u ^ 2 * s⁻¹ ^ 8 + 128 * u ^ 3 * s⁻¹ ^ 9 - 9 * u ^ 4 * s⁻¹ ^ 10) s := by
    have d1 := (hasDerivAt_inv_pow 5 hs.ne').const_mul 24
    have d2 := (hasDerivAt_inv_pow 6 hs.ne').const_mul (96 * u)
    have d3 := (hasDerivAt_inv_pow 7 hs.ne').const_mul (72 * u ^ 2)
    have d4 := (hasDerivAt_inv_pow 8 hs.ne').const_mul (16 * u ^ 3)
    have d5 := (hasDerivAt_inv_pow 9 hs.ne').const_mul (u ^ 4)
    convert (((d1.sub d2).add d3).sub d4).add d5 using 1; norm_num; ring
  have hres := hasDerivAt_h_exp (u := u) hs.ne' hh
  have hcoef : ((-120 * s⁻¹ ^ 6 + 576 * u * s⁻¹ ^ 7 - 504 * u ^ 2 * s⁻¹ ^ 8 + 128 * u ^ 3 * s⁻¹ ^ 9 - 9 * u ^ 4 * s⁻¹ ^ 10) + h4 s u * u * s⁻¹ ^ 2) * rexp (-(u / s)) =
      -(h5 s u * rexp (-(u / s))) := by dsimp [h4, h5]; ring
  rw [hcoef] at hres; exact hres

private lemma fourier_integrand_int {f : E2 → ℂ} (hf : Integrable f volume) (w : E2) :
    Integrable (fun v : E2 => cexp ((-2 * π * ⟪v, w⟫ : ℝ) * Complex.I) • f v) volume := by
  refine hf.norm.mono' ?_ (ae_of_all _ fun v => ?_)
  · exact ((show Continuous (fun v : E2 => cexp ((-2 * π * ⟪v, w⟫ : ℝ) * Complex.I)) by fun_prop).aestronglyMeasurable).smul
      hf.aestronglyMeasurable
  · rw [smul_eq_mul, norm_mul, Complex.norm_exp]
    have hre : (((-2 * π * ⟪v, w⟫ : ℝ) : ℂ) * Complex.I).re = 0 := by simp
    rw [hre, Real.exp_zero, one_mul]

private lemma fourier_add {f g : E2 → ℂ} (hf : Integrable f volume) (hg : Integrable g volume) (w : E2) :
    𝓕 (fun x => f x + g x) w = 𝓕 f w + 𝓕 g w := by
  rw [Real.fourierIntegral_eq', Real.fourierIntegral_eq', Real.fourierIntegral_eq']
  simp_rw [smul_add]
  exact integral_add (fourier_integrand_int hf w) (fourier_integrand_int hg w)

private lemma fourier_const_mul (c : ℂ) (f : E2 → ℂ) (w : E2) :
    𝓕 (fun x => c * f x) w = c * 𝓕 f w := by
  rw [Real.fourierIntegral_eq', Real.fourierIntegral_eq']
  simp_rw [smul_eq_mul]
  rw [← integral_const_mul]
  refine integral_congr_ae (ae_of_all _ fun v => by ring)

-- Exact 2D Fourier transform for ANY degree-3 polynomial in v = 2*pi*||x||^2 times exp(-pi*||x||^2)
theorem fourier_poly3_eq (a : ℝ × ℝ × ℝ × ℝ) (w : E2) :
    𝓕 (fun x : E2 => ((Complex22Check.evalPoly a (2 * π * ‖x‖ ^ 2) * rexp (-π * ‖x‖ ^ 2) : ℝ) : ℂ)) w =
      ((Complex22Check.evalPoly (Complex22Check.ft3 a) (2 * π * ‖w‖ ^ 2) * rexp (-π * ‖w‖ ^ 2) : ℝ) : ℂ) := by
  have hint := fun k => integrable_gBase k (by norm_num : (0 : ℝ) < 1)
  have hfun : (fun x : E2 => ((Complex22Check.evalPoly a (2 * π * ‖x‖ ^ 2) * rexp (-π * ‖x‖ ^ 2) : ℝ) : ℂ)) =
      (fun x : E2 => ((a.1 : ℂ) * gBase 0 1 x + (2 * a.2.1 : ℂ) * gBase 1 1 x) +
        ((4 * a.2.2.1 : ℂ) * gBase 2 1 x + (8 * a.2.2.2 : ℂ) * gBase 3 1 x)) := by
    funext x; unfold Complex22Check.evalPoly gBase; push_cast; ring
  rw [hfun]
  have i0 := (hint 0).const_mul (a.1 : ℂ)
  have i1 := (hint 1).const_mul (2 * a.2.1 : ℂ)
  have i2 := (hint 2).const_mul (4 * a.2.2.1 : ℂ)
  have i3 := (hint 3).const_mul (8 * a.2.2.2 : ℂ)
  have i01 : Integrable (fun x => (a.1 : ℂ) * gBase 0 1 x + (2 * a.2.1 : ℂ) * gBase 1 1 x) volume := i0.add i1
  have i23 : Integrable (fun x => (4 * a.2.2.1 : ℂ) * gBase 2 1 x + (8 * a.2.2.2 : ℂ) * gBase 3 1 x) volume := i2.add i3
  rw [fourier_add i01 i23 w,
      fourier_add i0 i1 w,
      fourier_add i2 i3 w,
      fourier_const_mul, fourier_const_mul, fourier_const_mul, fourier_const_mul]
  change (a.1 : ℂ) * G 0 1 w + (2 * a.2.1 : ℂ) * G 1 1 w +
      ((4 * a.2.2.1 : ℂ) * G 2 1 w + (8 * a.2.2.2 : ℂ) * G 3 1 w) = _
  rw [G_zero (by norm_num) w, G_one (by norm_num) w, G_two (by norm_num) w, G_three (by norm_num) w]
  unfold Complex22Check.evalPoly Complex22Check.ft3 h1 h2 h3
  push_cast
  ring

-- Exact 2D Fourier transform for ANY degree-5 polynomial in v = 2*pi*||x||^2 times exp(-pi*||x||^2)
theorem fourier_poly5_eq (a : Complex22Check.Vec6) (w : E2) :
    𝓕 (fun x : E2 => ((Complex22Check.evalPoly5 a (2 * π * ‖x‖ ^ 2) * rexp (-π * ‖x‖ ^ 2) : ℝ) : ℂ)) w =
      ((Complex22Check.evalPoly5 (Complex22Check.ft5 a) (2 * π * ‖w‖ ^ 2) * rexp (-π * ‖w‖ ^ 2) : ℝ) : ℂ) := by
  rcases a with ⟨a0, a1, a2, a3, a4, a5⟩
  have hint := fun k => integrable_gBase k (by norm_num : (0 : ℝ) < 1)
  have hfun : (fun x : E2 => ((Complex22Check.evalPoly5 (a0, a1, a2, a3, a4, a5) (2 * π * ‖x‖ ^ 2) * rexp (-π * ‖x‖ ^ 2) : ℝ) : ℂ)) =
      (fun x : E2 => (((a0 : ℂ) * gBase 0 1 x + (2 * a1 : ℂ) * gBase 1 1 x) +
                      ((4 * a2 : ℂ) * gBase 2 1 x + (8 * a3 : ℂ) * gBase 3 1 x)) +
                     ((16 * a4 : ℂ) * gBase 4 1 x + (32 * a5 : ℂ) * gBase 5 1 x)) := by
    funext x; unfold Complex22Check.evalPoly5 gBase; push_cast; ring
  rw [hfun]
  have i0 := (hint 0).const_mul (a0 : ℂ)
  have i1 := (hint 1).const_mul (2 * a1 : ℂ)
  have i2 := (hint 2).const_mul (4 * a2 : ℂ)
  have i3 := (hint 3).const_mul (8 * a3 : ℂ)
  have i4 := (hint 4).const_mul (16 * a4 : ℂ)
  have i5 := (hint 5).const_mul (32 * a5 : ℂ)
  have i01 : Integrable (fun x => (a0 : ℂ) * gBase 0 1 x + (2 * a1 : ℂ) * gBase 1 1 x) volume := i0.add i1
  have i23 : Integrable (fun x => (4 * a2 : ℂ) * gBase 2 1 x + (8 * a3 : ℂ) * gBase 3 1 x) volume := i2.add i3
  have i03 : Integrable (fun x => ((a0 : ℂ) * gBase 0 1 x + (2 * a1 : ℂ) * gBase 1 1 x) +
      ((4 * a2 : ℂ) * gBase 2 1 x + (8 * a3 : ℂ) * gBase 3 1 x)) volume := i01.add i23
  have i45 : Integrable (fun x => (16 * a4 : ℂ) * gBase 4 1 x + (32 * a5 : ℂ) * gBase 5 1 x) volume := i4.add i5
  rw [fourier_add i03 i45 w,
      fourier_add i01 i23 w,
      fourier_add i0 i1 w,
      fourier_add i2 i3 w,
      fourier_add i4 i5 w,
      fourier_const_mul, fourier_const_mul, fourier_const_mul,
      fourier_const_mul, fourier_const_mul, fourier_const_mul]
  change (((a0 : ℂ) * G 0 1 w + (2 * a1 : ℂ) * G 1 1 w) +
          ((4 * a2 : ℂ) * G 2 1 w + (8 * a3 : ℂ) * G 3 1 w)) +
         ((16 * a4 : ℂ) * G 4 1 w + (32 * a5 : ℂ) * G 5 1 w) = _
  rw [G_zero (by norm_num) w, G_one (by norm_num) w, G_two (by norm_num) w,
      G_three (by norm_num) w, G_four (by norm_num) w, G_five (by norm_num) w]
  unfold Complex22Check.evalPoly5 Complex22Check.ft5 h1 h2 h3 h4 h5
  push_cast
  ring

-- End-to-end analytic 2D Cohn-Elkies admissibility for degree-3 certificate f3
def f3 (x : E2) : ℝ := Complex22Check.P3 (2 * π * ‖x‖ ^ 2) * rexp (-π * ‖x‖ ^ 2)
def g3 (w : E2) : ℝ := Complex22Check.Q3 (2 * π * ‖w‖ ^ 2) * rexp (-π * ‖w‖ ^ 2)

theorem f3_fourier_eq (w : E2) : 𝓕 (fun x : E2 => (f3 x : ℂ)) w = (g3 w : ℂ) := by
  have hfun : (fun x : E2 => (f3 x : ℂ)) =
      (fun x : E2 => ((Complex22Check.evalPoly (1607 / 16, 4, 19 / 4, -1) (2 * π * ‖x‖ ^ 2) *
        rexp (-π * ‖x‖ ^ 2) : ℝ) : ℂ)) := by
    funext x; unfold f3; rw [Complex22Check.P3_eq_poly]
  rw [hfun, fourier_poly3_eq, Complex22Check.P3_ft_eq_Q3, ← Complex22Check.Q3_eq_poly]
  rfl

theorem cert3_fourier_admissible :
    f3 0 = 1607 / 16 ∧
    g3 0 = 1575 / 16 ∧
    (∀ w : E2, 𝓕 (fun x : E2 => (f3 x : ℂ)) w = (g3 w : ℂ) ∧ 0 ≤ g3 w) ∧
    (∀ x : E2, 723 / 100 ≤ 2 * π * ‖x‖ ^ 2 → f3 x < 0) ∧
    ((723 / 100 : ℝ) / 8) * (f3 0 / g3 0) = 387287 / 420000 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold f3; simp [Complex22Check.P3_zero]
  · unfold g3; simp [Complex22Check.Q3_zero]
  · intro w
    exact ⟨f3_fourier_eq w, mul_nonneg (Complex22Check.Q3_nonneg (by positivity)) (Real.exp_pos _).le⟩
  · intro x hx
    exact mul_neg_of_neg_of_pos (Complex22Check.P3_neg_tail hx) (Real.exp_pos _)
  · unfold f3 g3; simp [Complex22Check.delta_LP2_eq]

-- End-to-end analytic 2D Cohn-Elkies admissibility for degree-5 certificate f5
def f5 (x : E2) : ℝ := Complex22Check.P5 (2 * π * ‖x‖ ^ 2) * rexp (-π * ‖x‖ ^ 2)
def g5 (w : E2) : ℝ := Complex22Check.Q5 (2 * π * ‖w‖ ^ 2) * rexp (-π * ‖w‖ ^ 2)

theorem f5_fourier_eq (w : E2) : 𝓕 (fun x : E2 => (f5 x : ℂ)) w = (g5 w : ℂ) := by
  have hfun : (fun x : E2 => (f5 x : ℂ)) =
      (fun x : E2 => ((Complex22Check.evalPoly5 Complex22Check.p5Coeffs (2 * π * ‖x‖ ^ 2) *
        rexp (-π * ‖x‖ ^ 2) : ℝ) : ℂ)) := by
    funext x; unfold f5; rw [Complex22Check.P5_eq_poly]
  rw [hfun, fourier_poly5_eq, Complex22Check.P5_ft_eq_Q5, ← Complex22Check.Q5_eq_poly]
  rfl

theorem cert5_fourier_admissible :
    f5 0 = 31643140697662565487 / 3906250000000000 ∧
    g5 0 = 45378354059531642487 / 3906250000000000 ∧
    (∀ w : E2, 𝓕 (fun x : E2 => (f5 x : ℂ)) w = (g5 w : ℂ) ∧ 0 ≤ g5 w) ∧
    (∀ x : E2, 1048 / 100 ≤ 2 * π * ‖x‖ ^ 2 → f5 x < 0) ∧
    ((1048 / 100 : ℝ) / 8) * (f5 0 / g5 0) = 106288498240866566123 / 116354753998799083300 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold f5; simp [Complex22Check.P5_zero]
  · unfold g5; simp [Complex22Check.Q5_zero]
  · intro w
    exact ⟨f5_fourier_eq w, mul_nonneg (Complex22Check.Q5_nonneg (by positivity)) (Real.exp_pos _).le⟩
  · intro x hx
    exact mul_neg_of_neg_of_pos (Complex22Check.P5_neg_tail hx) (Real.exp_pos _)
  · unfold f5 g5; simp [Complex22Check.delta5_LP2_eq]

end Complex22Fourier
