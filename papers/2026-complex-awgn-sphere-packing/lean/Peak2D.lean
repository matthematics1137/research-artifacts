import Mathlib.InformationTheory.KullbackLeibler.Basic
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

noncomputable section
open MeasureTheory ProbabilityTheory InformationTheory Set Filter
open scoped ENNReal NNReal Topology
open Real (exp log sqrt)
namespace Complex22Check

/- Unconditional finite 2D circular peak-power KL converse for Y = X + Z in R x R,
   Z ~ N(0, I_2), ||X||_2^2 <= 2 * B^2 * sigma^2 a.s., matching exponent B^2
   (twice the 1D / square-peak exponent B^2 / 2). No density, moment, finite-alphabet,
   or independence hypothesis on X is required. -/

theorem kl_tangent {z c : ℝ} (hz : 0 ≤ z) (hc : 0 < c) :
    log c * z + (1 - c) ≤ klFun z := by
  by_cases h : z = 0
  · subst z; rw [klFun_zero]; linarith
  have hpos := lt_of_le_of_ne hz (Ne.symm h)
  have ht := Real.log_le_sub_one_of_pos (div_pos hc hpos)
  rw [Real.log_div hc.ne' h] at ht
  have hh := mul_le_mul_of_nonneg_right ht hz
  rw [sub_mul, sub_mul, div_mul_cancel₀ _ h] at hh
  rw [klFun_apply]
  nlinarith

theorem event_kl {Ω : Type*} [MeasurableSpace Ω]
    {μ ν : Measure Ω} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    {E : Set Ω} {c : ℝ} (hc : 0 < c) (hc' : c ≤ 1) (hm : μ.real E ≤ c * ν.real E) :
    ENNReal.ofReal (ν.real E * klFun c) ≤ klDiv μ ν := by
  by_cases ht : klDiv μ ν = ⊤
  · rw [ht]; exact le_top
  obtain ⟨hac, hint⟩ := klDiv_ne_top_iff.mp ht
  have hi := (integrable_klFun_rnDeriv_iff hac).mpr hint
  let f := fun x => (μ.rnDeriv ν x).toReal
  have hf : Integrable f ν := Measure.integrable_toReal_rnDeriv
  have h0 : ∀ x, 0 ≤ f x := fun _ => ENNReal.toReal_nonneg
  rw [ENNReal.ofReal_le_iff_le_toReal ht, toReal_klDiv_eq_integral_klFun hac]
  calc
    _ ≤ log c * μ.real E + ν.real E * (1 - c) := by
      rw [klFun_apply]
      nlinarith [mul_le_mul_of_nonpos_left hm (Real.log_nonpos hc.le hc')]
    _ = ∫ x in E, (log c * f x + (1 - c)) ∂ν := by
      rw [integral_add ((hf.const_mul _).restrict) (integrable_const _),
          integral_const_mul, show (∫ x in E, f x ∂ν) = μ.real E from
            Measure.setIntegral_toReal_rnDeriv hac E, setIntegral_const, smul_eq_mul]
    _ ≤ ∫ x in E, klFun (f x) ∂ν :=
        integral_mono (((hf.const_mul _).restrict).add (integrable_const _)) hi.restrict
          (fun x => kl_tangent (h0 x) hc)
    _ ≤ _ := setIntegral_le_integral hi (ae_of_all _ fun x => klFun_nonneg (h0 x))

def noise2D : Measure (ℝ × ℝ) := (gaussianReal 0 1).prod (gaussianReal 0 1)

def target2D (s : ℝ) : Measure (ℝ × ℝ) :=
  (gaussianReal 0 ⟨s ^ 2, sq_nonneg _⟩).prod (gaussianReal 0 ⟨s ^ 2, sq_nonneg _⟩)

instance : IsProbabilityMeasure noise2D := by
  unfold noise2D; infer_instance

instance (s : ℝ) : IsProbabilityMeasure (target2D s) := by
  unfold target2D; infer_instance

def normSq (z : ℝ × ℝ) : ℝ := z.1 ^ 2 + z.2 ^ 2

def outside2D (r : ℝ) : Set (ℝ × ℝ) := {z | r ^ 2 < normSq z}

def cutoff2D (σ s B : ℝ) : ℝ := (sqrt 2 * s * B + sqrt (2 * B ^ 2 + 4 * log s)) / σ

theorem measurable_outside2D (r : ℝ) : MeasurableSet (outside2D r) := by
  unfold outside2D normSq
  exact measurableSet_lt measurable_const ((measurable_fst.pow_const 2).add (measurable_snd.pow_const 2))

theorem normSq_add_le {x z : ℝ × ℝ} {A r : ℝ} (hA : 0 ≤ A) (hr : 0 ≤ r)
    (hx : normSq x ≤ A ^ 2) (hz : normSq z ≤ r ^ 2) :
    normSq (x + z) ≤ (A + r) ^ 2 := by
  have hcs : (x.1 * z.1 + x.2 * z.2) ^ 2 ≤ normSq x * normSq z := by
    unfold normSq
    nlinarith [sq_nonneg (x.1 * z.2 - x.2 * z.1)]
  have hprod : normSq x * normSq z ≤ (A * r) ^ 2 := by
    calc normSq x * normSq z ≤ A ^ 2 * r ^ 2 :=
          mul_le_mul hx hz (by unfold normSq; positivity) (sq_nonneg A)
      _ = (A * r) ^ 2 := by ring
  have hdot : x.1 * z.1 + x.2 * z.2 ≤ A * r := by
    nlinarith [mul_nonneg hA hr, hcs.trans hprod]
  change (x.1 + z.1) ^ 2 + (x.2 + z.2) ^ 2 ≤ (A + r) ^ 2
  unfold normSq at hx hz
  nlinarith

private lemma gaussian2D_density_eq (p : ℝ × ℝ) :
    gaussianPDFReal 0 1 p.1 * gaussianPDFReal 0 1 p.2 =
      (2 * Real.pi)⁻¹ * exp (-normSq p / 2) := by
  simp only [gaussianPDFReal, NNReal.coe_one, mul_one, sub_zero, normSq]
  have hpi : (sqrt (2 * Real.pi))⁻¹ * (sqrt (2 * Real.pi))⁻¹ = (2 * Real.pi)⁻¹ := by
    rw [← mul_inv, Real.mul_self_sqrt (by positivity)]
  calc (sqrt (2 * Real.pi))⁻¹ * exp (-p.1 ^ 2 / 2) *
          ((sqrt (2 * Real.pi))⁻¹ * exp (-p.2 ^ 2 / 2))
      = ((sqrt (2 * Real.pi))⁻¹ * (sqrt (2 * Real.pi))⁻¹) *
          (exp (-p.1 ^ 2 / 2) * exp (-p.2 ^ 2 / 2)) := by ring
    _ = (2 * Real.pi)⁻¹ * exp (-(p.1 ^ 2 + p.2 ^ 2) / 2) := by
        rw [hpi, ← Real.exp_add]; congr 2; ring

private lemma noise2D_apply_eq_lintegral (S : Set (ℝ × ℝ)) (hS : MeasurableSet S) :
    noise2D S = ∫⁻ p in S, ENNReal.ofReal ((2 * Real.pi)⁻¹ * exp (-normSq p / 2)) ∂volume := by
  have hcongr : ∀ p : ℝ × ℝ, S.indicator (fun _ => (1 : ℝ≥0∞)) p *
      (gaussianPDF 0 1 p.1 * gaussianPDF 0 1 p.2) =
      S.indicator (fun q => ENNReal.ofReal ((2 * Real.pi)⁻¹ * exp (-normSq q / 2))) p := by
    intro p
    by_cases hp : p ∈ S
    · rw [indicator_of_mem hp, indicator_of_mem hp, one_mul]
      simp only [gaussianPDF]
      rw [← ENNReal.ofReal_mul (gaussianPDFReal_nonneg 0 1 p.1), gaussian2D_density_eq]
    · rw [indicator_of_notMem hp, indicator_of_notMem hp, zero_mul]
  calc noise2D S
      = ∫⁻ p, S.indicator (fun _ => (1 : ℝ≥0∞)) p ∂noise2D := by
          rw [lintegral_indicator hS, setLIntegral_one]
    _ = ∫⁻ x, ∫⁻ y, S.indicator (fun _ => (1 : ℝ≥0∞)) (x, y) ∂(gaussianReal 0 1) ∂(gaussianReal 0 1) := by
          unfold noise2D
          exact lintegral_prod _ (measurable_const.indicator hS).aemeasurable
    _ = ∫⁻ x, gaussianPDF 0 1 x *
          ∫⁻ y, gaussianPDF 0 1 y * S.indicator (fun _ => (1 : ℝ≥0∞)) (x, y) ∂volume ∂volume := by
          have hg : Measurable (gaussianPDF 0 1) := measurable_gaussianPDF 0 1
          have hgr : gaussianReal 0 1 = volume.withDensity (gaussianPDF 0 1) :=
            gaussianReal_of_var_ne_zero 0 one_ne_zero
          rw [hgr]
          have hinner_meas : Measurable (fun x : ℝ => ∫⁻ y, S.indicator (fun _ => (1 : ℝ≥0∞)) (x, y)
              ∂(volume.withDensity (gaussianPDF 0 1))) :=
            Measurable.lintegral_prod_right' (measurable_const.indicator hS)
          rw [lintegral_withDensity_eq_lintegral_mul _ hg hinner_meas]
          refine lintegral_congr fun x => ?_
          simp only [Pi.mul_apply]
          congr 1
          have hm_slice : Measurable (fun y : ℝ => S.indicator (fun _ => (1 : ℝ≥0∞)) (x, y)) :=
            (measurable_const.indicator hS).comp (measurable_const.prodMk measurable_id)
          simpa only [Pi.mul_apply] using lintegral_withDensity_eq_lintegral_mul _ hg hm_slice
    _ = ∫⁻ x, ∫⁻ y, S.indicator (fun _ => (1 : ℝ≥0∞)) (x, y) *
          (gaussianPDF 0 1 x * gaussianPDF 0 1 y) ∂volume ∂volume := by
          refine lintegral_congr fun x => ?_
          have hm_prod : Measurable (fun y : ℝ => gaussianPDF 0 1 y * S.indicator (fun _ => (1 : ℝ≥0∞)) (x, y)) :=
            (measurable_gaussianPDF 0 1).mul
              ((measurable_const.indicator hS).comp (measurable_const.prodMk measurable_id))
          rw [← lintegral_const_mul _ hm_prod]
          refine lintegral_congr fun y => by ring
    _ = ∫⁻ p, S.indicator (fun _ => (1 : ℝ≥0∞)) p *
          (gaussianPDF 0 1 p.1 * gaussianPDF 0 1 p.2) ∂(volume.prod volume) := by
          symm
          exact lintegral_prod _ ((measurable_const.indicator hS).mul
            (((measurable_gaussianPDF 0 1).comp measurable_fst).mul
             ((measurable_gaussianPDF 0 1).comp measurable_snd))).aemeasurable
    _ = ∫⁻ p in S, ENNReal.ofReal ((2 * Real.pi)⁻¹ * exp (-normSq p / 2)) ∂volume := by
          simp_rw [hcongr]
          exact lintegral_indicator hS _

private lemma lintegral_radial_exp {r : ℝ} (hr : 0 ≤ r) :
    ∫⁻ ρ in Ioi r, ENNReal.ofReal (ρ * exp (-ρ ^ 2 / 2)) = ENNReal.ofReal (exp (-r ^ 2 / 2)) := by
  have hderiv : ∀ x ∈ Ioi r, HasDerivAt (fun t : ℝ => -exp (-t ^ 2 / 2)) (x * exp (-x ^ 2 / 2)) x := by
    intro x _
    have h1 : HasDerivAt (fun t : ℝ => -t ^ 2 / 2) (-x) x := by
      convert ((hasDerivAt_pow 2 x).neg.div_const 2) using 1; ring
    convert (h1.exp.neg) using 1; ring
  have hlim : Tendsto (fun t : ℝ => -exp (-t ^ 2 / 2)) atTop (𝓝 0) := by
    rw [show (0 : ℝ) = -0 by ring]
    refine Filter.Tendsto.neg ?_
    refine Real.tendsto_exp_atBot.comp ?_
    have hsq : Tendsto (fun t : ℝ => t ^ 2) atTop atTop :=
      tendsto_pow_atTop (by norm_num : 2 ≠ 0)
    have hdiv : Tendsto (fun t : ℝ => t ^ 2 / 2) atTop atTop :=
      hsq.atTop_div_const (by norm_num : (0 : ℝ) < 2)
    have hneg : Tendsto (fun t : ℝ => -(t ^ 2 / 2)) atTop atBot :=
      tendsto_neg_atTop_atBot.comp hdiv
    exact hneg.congr fun t => by ring
  have hnonneg : ∀ x ∈ Ioi r, 0 ≤ x * exp (-x ^ 2 / 2) := fun x hx =>
    mul_nonneg (hr.trans (le_of_lt hx)) (Real.exp_pos _).le
  have hcont : ContinuousWithinAt (fun t : ℝ => -exp (-t ^ 2 / 2)) (Ici r) r :=
    (show Continuous (fun t : ℝ => -exp (-t ^ 2 / 2)) by fun_prop).continuousWithinAt
  have hint : IntegrableOn (fun x : ℝ => x * exp (-x ^ 2 / 2)) (Ioi r) volume :=
    integrableOn_Ioi_deriv_of_nonneg hcont hderiv hnonneg hlim
  have heval : ∫ x in Ioi r, x * exp (-x ^ 2 / 2) = exp (-r ^ 2 / 2) := by
    simpa [sub_neg_eq_add] using integral_Ioi_of_hasDerivAt_of_tendsto hcont hderiv hint hlim
  rw [← ofReal_integral_eq_lintegral_ofReal hint
        ((ae_restrict_iff' measurableSet_Ioi).mpr (ae_of_all _ hnonneg)), heval]

theorem noise2D_outside {r : ℝ} (hr : 0 ≤ r) :
    noise2D.real (outside2D r) = exp (-r ^ 2 / 2) := by
  have hS : MeasurableSet (outside2D r) := measurable_outside2D r
  have hval : noise2D (outside2D r) = ENNReal.ofReal (exp (-r ^ 2 / 2)) := by
    rw [noise2D_apply_eq_lintegral _ hS, ← lintegral_indicator hS,
        ← lintegral_comp_polarCoord_symm]
    have hcongr : ∀ q ∈ polarCoord.target,
        ENNReal.ofReal q.1 •
          (outside2D r).indicator (fun p => ENNReal.ofReal ((2 * Real.pi)⁻¹ * exp (-normSq p / 2)))
            (polarCoord.symm q) =
        (Ioi r).indicator (fun ρ => ENNReal.ofReal (ρ * exp (-ρ ^ 2 / 2))) q.1 *
          ENNReal.ofReal (2 * Real.pi)⁻¹ := by
      intro q hq
      have hρ : 0 < q.1 := hq.1
      have hnorm : normSq (polarCoord.symm q) = q.1 ^ 2 := by
        change (q.1 * Real.cos q.2) ^ 2 + (q.1 * Real.sin q.2) ^ 2 = q.1 ^ 2
        calc (q.1 * Real.cos q.2) ^ 2 + (q.1 * Real.sin q.2) ^ 2
            = q.1 ^ 2 * (Real.cos q.2 ^ 2 + Real.sin q.2 ^ 2) := by ring
          _ = q.1 ^ 2 := by rw [Real.cos_sq_add_sin_sq]; ring
      have hmem : polarCoord.symm q ∈ outside2D r ↔ q.1 ∈ Ioi r := by
        change r ^ 2 < normSq (polarCoord.symm q) ↔ r < q.1
        rw [hnorm]
        exact ⟨fun h => (sq_lt_sq₀ hr hρ.le).mp h, fun h => (sq_lt_sq₀ hr hρ.le).mpr h⟩
      by_cases hqr : q.1 ∈ Ioi r
      · rw [indicator_of_mem (hmem.mpr hqr), indicator_of_mem hqr, hnorm, smul_eq_mul,
            ← ENNReal.ofReal_mul hρ.le, ← ENNReal.ofReal_mul (mul_nonneg hρ.le (Real.exp_pos _).le)]
        congr 1; ring
      · rw [indicator_of_notMem (mt hmem.mp hqr), indicator_of_notMem hqr]
        simp
    rw [setLIntegral_congr_fun polarCoord.open_target.measurableSet hcongr]
    have hprod_eq : ∫⁻ q in Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi,
        (Ioi r).indicator (fun ρ => ENNReal.ofReal (ρ * exp (-ρ ^ 2 / 2))) q.1 *
          ENNReal.ofReal (2 * Real.pi)⁻¹ ∂(volume.prod volume) =
        (∫⁻ ρ in Ioi (0 : ℝ), (Ioi r).indicator (fun ρ => ENNReal.ofReal (ρ * exp (-ρ ^ 2 / 2))) ρ) *
          (∫⁻ _θ in Ioo (-Real.pi) Real.pi, ENNReal.ofReal (2 * Real.pi)⁻¹) := by
      have hm1 : Measurable (fun ρ : ℝ => (Ioi r).indicator (fun ρ => ENNReal.ofReal (ρ * exp (-ρ ^ 2 / 2))) ρ) :=
        (ENNReal.measurable_ofReal.comp (measurable_id.mul (Real.measurable_exp.comp
          ((measurable_id.pow_const 2).neg.div_const 2)))).indicator measurableSet_Ioi
      have hm_pair : Measurable (fun q : ℝ × ℝ =>
          (Ioi r).indicator (fun ρ => ENNReal.ofReal (ρ * exp (-ρ ^ 2 / 2))) q.1 *
            ENNReal.ofReal (2 * Real.pi)⁻¹) :=
        (hm1.comp measurable_fst).mul measurable_const
      rw [setLIntegral_prod _ hm_pair.aemeasurable]
      simp_rw [lintegral_const_mul _ measurable_const]
      rw [lintegral_mul_const _ hm1]
    change ∫⁻ q in Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi,
        (Ioi r).indicator (fun ρ => ENNReal.ofReal (ρ * exp (-ρ ^ 2 / 2))) q.1 *
          ENNReal.ofReal (2 * Real.pi)⁻¹ ∂(volume.prod volume) = _
    rw [hprod_eq]
    have hθ : ∫⁻ _θ in Ioo (-Real.pi) Real.pi, ENNReal.ofReal (2 * Real.pi)⁻¹ = 1 := by
      rw [setLIntegral_const, Real.volume_Ioo,
          show Real.pi - -Real.pi = 2 * Real.pi by ring,
          ← ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ (2 * Real.pi)⁻¹),
          inv_mul_cancel₀ (by positivity : (2 * Real.pi) ≠ 0), ENNReal.ofReal_one]
    have hsub : Ioi r ⊆ Ioi (0 : ℝ) := fun x hx => lt_of_le_of_lt hr hx
    rw [hθ, mul_one, lintegral_indicator measurableSet_Ioi, Measure.restrict_restrict measurableSet_Ioi,
        inter_eq_self_of_subset_left hsub, lintegral_radial_exp hr]
  rw [Measure.real_def, hval, ENNReal.toReal_ofReal (Real.exp_pos _).le]

theorem target2D_outside {u s : ℝ} (hs : 0 < s) (hu : 0 ≤ u) :
    (target2D s).real (outside2D (s * u)) = exp (-u ^ 2 / 2) := by
  have he : target2D s = noise2D.map (fun z : ℝ × ℝ => (s * z.1, s * z.2)) := by
    unfold target2D noise2D
    have h1 : gaussianReal 0 ⟨s ^ 2, sq_nonneg _⟩ = (gaussianReal 0 1).map (fun x : ℝ => s * x) := by
      rw [gaussianReal_map_const_mul, mul_zero, mul_one]
    rw [h1, Measure.map_prod_map (gaussianReal 0 1) (gaussianReal 0 1)
          (by fun_prop) (by fun_prop)]
    rfl
  have hpre : (fun z : ℝ × ℝ => (s * z.1, s * z.2)) ⁻¹' outside2D (s * u) = outside2D u := by
    ext z
    simp only [mem_preimage, outside2D, normSq, mem_setOf_eq]
    have hs2 : 0 < s ^ 2 := sq_pos_of_pos hs
    have hmul : (s * z.1) ^ 2 + (s * z.2) ^ 2 = s ^ 2 * (z.1 ^ 2 + z.2 ^ 2) := by ring
    have hmul2 : (s * u) ^ 2 = s ^ 2 * u ^ 2 := by ring
    rw [hmul, hmul2, mul_lt_mul_iff_right₀ hs2]
  rw [he, Measure.real_def, Measure.map_apply (by fun_prop) (measurable_outside2D _), hpre,
      ← Measure.real_def, noise2D_outside hu]

theorem output2D_outside {Ω : Type*} [MeasurableSpace Ω]
    {ρ : Measure Ω} [IsProbabilityMeasure ρ] {X Z : Ω → ℝ × ℝ}
    (hx : Measurable X) (hz : Measurable Z) (hn : ρ.map Z = noise2D)
    {A w : ℝ} (hA : 0 ≤ A) (ha : ∀ᵐ ω ∂ρ, normSq (X ω) ≤ A ^ 2) (hw : A ≤ w) :
    (ρ.map (fun ω => X ω + Z ω)).real (outside2D w) ≤ exp (-(w - A) ^ 2 / 2) := by
  have hr : 0 ≤ w - A := sub_nonneg.mpr hw
  rw [← noise2D_outside hr, ← hn, Measure.real_def, Measure.real_def,
      Measure.map_apply (hx.add hz) (measurable_outside2D _),
      Measure.map_apply hz (measurable_outside2D _)]
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [ha] with ω hω
  change w ^ 2 < normSq (X ω + Z ω) → (w - A) ^ 2 < normSq (Z ω)
  intro hlt
  by_contra hle
  push_neg at hle
  have hbound := normSq_add_le hA hr hω hle
  have hsum : A + (w - A) = w := by ring
  rw [hsum] at hbound
  linarith

theorem cutoff2D_spec {σ s B : ℝ} (hσ : 0 < σ) (hs : 1 < s)
    (he : s ^ 2 = 1 + σ ^ 2) (hb : 0 ≤ B) :
    let u := cutoff2D σ s B
    0 < u ∧ u < s * u - sqrt 2 * B * σ ∧ (s * u - sqrt 2 * B * σ) ^ 2 - u ^ 2 = 4 * log s := by
  have hlog : 0 < log s := Real.log_pos hs
  have hs0 : 0 < s := by linarith
  let A := sqrt 2 * B
  have hA : 0 ≤ A := by unfold A; positivity
  let T := sqrt (2 * B ^ 2 + 4 * log s)
  have hA2 : A ^ 2 = 2 * B ^ 2 := by
    unfold A; rw [mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  have hT : T ^ 2 = A ^ 2 + 4 * log s := by
    rw [hA2]; unfold T; exact Real.sq_sqrt (by positivity)
  have ht : 0 < T := by unfold T; positivity
  have hu : 0 < cutoff2D σ s B := by
    unfold cutoff2D
    have : 0 ≤ sqrt 2 * s * B := by positivity
    positivity
  have hcu : cutoff2D σ s B = (s * A + T) / σ := by
    unfold cutoff2D A T; ring
  have hv : s * cutoff2D σ s B - A * σ = (A + s * T) / σ := by
    rw [hcu]
    field_simp
    linear_combination A * he
  have hdiff : (s * cutoff2D σ s B - A * σ) ^ 2 - (cutoff2D σ s B) ^ 2 = 4 * log s := by
    rw [hv, hcu]
    field_simp
    linear_combination (T ^ 2 - A ^ 2) * he + σ ^ 2 * hT
  have hvpos : 0 < s * cutoff2D σ s B - A * σ := by rw [hv]; positivity
  refine ⟨hu, ?_, ?_⟩
  · change cutoff2D σ s B < s * cutoff2D σ s B - A * σ
    exact (sq_lt_sq₀ hu.le hvpos.le).mp (by linarith)
  · change (s * cutoff2D σ s B - A * σ) ^ 2 - (cutoff2D σ s B) ^ 2 = 4 * log s
    exact hdiff

theorem peak2D_coeff_pos {s : ℝ} (hs : 1 < s) :
    0 < 1 - (1 + 2 * log s) / s ^ 2 := by
  have hp : 1 < s ^ 2 := by nlinarith
  have hl := Real.log_lt_sub_one_of_pos (by linarith : 0 < s ^ 2) hp.ne'
  rw [Real.log_pow] at hl
  norm_num at hl
  exact sub_pos.mpr ((div_lt_iff₀ (by linarith : 0 < s ^ 2)).mpr (by linarith))

/-- Unconditional finite 2D circular peak-power KL converse. Matches exponent B^2
    (double the 1D / square-peak exponent B^2 / 2). -/
theorem peak2D_converse {Ω : Type*} [MeasurableSpace Ω]
    {ρ : Measure Ω} [IsProbabilityMeasure ρ] {X Z : Ω → ℝ × ℝ}
    (hx : Measurable X) (hz : Measurable Z) (hn : ρ.map Z = noise2D)
    {σ s B : ℝ} (hσ : 0 < σ) (hs0 : 0 < s) (he : s ^ 2 = 1 + σ ^ 2)
    (hb : 0 ≤ B) (ha : ∀ᵐ ω ∂ρ, normSq (X ω) ≤ 2 * B ^ 2 * σ ^ 2) :
    ENNReal.ofReal ((1 - (1 + 2 * log s) / s ^ 2) * exp (-(cutoff2D σ s B) ^ 2 / 2)) ≤
      klDiv (ρ.map (fun ω => X ω + Z ω)) (target2D s) := by
  have hs : 1 < s := by nlinarith
  obtain ⟨hu, hv, hsq⟩ := cutoff2D_spec hσ hs he hb
  let u := cutoff2D σ s B
  let A := sqrt 2 * B * σ
  have hA : 0 ≤ A := by unfold A; positivity
  have hAsq : A ^ 2 = 2 * B ^ 2 * σ ^ 2 := by
    unfold A; rw [mul_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  have ha' : ∀ᵐ ω ∂ρ, normSq (X ω) ≤ A ^ 2 := by rw [hAsq]; exact ha
  have ho := output2D_outside hx hz hn hA ha' (show A ≤ s * u by dsimp [u, A]; linarith)
  have htg := target2D_outside hs0 hu.le
  have hexp : exp (-(s * u - A) ^ 2 / 2) = (s ^ 2)⁻¹ * exp (-u ^ 2 / 2) := by
    have hsum : -(s * u - A) ^ 2 / 2 = -log (s ^ 2) + -u ^ 2 / 2 := by
      rw [Real.log_pow]
      have hsq' : (s * u - A) ^ 2 - u ^ 2 = 4 * log s := hsq
      norm_num
      linarith
    rw [hsum, Real.exp_add, Real.exp_neg, Real.exp_log (sq_pos_of_pos hs0)]
  have hp : 1 < s ^ 2 := by nlinarith
  have hr : (s ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hp.le
  have hm : (ρ.map (fun ω => X ω + Z ω)).real (outside2D (s * u)) ≤
      (s ^ 2)⁻¹ * (target2D s).real (outside2D (s * u)) := by
    rw [htg, ← hexp]
    exact ho
  have hc := event_kl (by positivity : 0 < (s ^ 2)⁻¹) hr hm
  rw [htg, klFun_apply, Real.log_inv, Real.log_pow] at hc
  convert hc using 2
  norm_num
  ring

end Complex22Check
