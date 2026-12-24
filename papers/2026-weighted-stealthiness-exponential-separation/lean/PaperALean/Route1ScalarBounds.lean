/- DRAFT — UNCOMPILED pending desktop lake build -/

import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real Set Filter
open scoped Topology

namespace Complex22Route1Scalar

/- T04 §10 and T05 §§2.3, 4.4, 8.1.
   All logarithms are natural logarithms. -/

-- A reusable closed-interval monotonicity certificate.
theorem interval_mono {f : ℝ → ℝ} {a b : ℝ}
    (hc : ContinuousOn f (Icc a b))
    (hd : ∀ x ∈ Ioo a b, ∃ d : ℝ, HasDerivAt f d x ∧ 0 ≤ d) :
    MonotoneOn f (Icc a b) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc a b) hc
  · rw [interior_Icc]
    intro x hx
    obtain ⟨d, h, _⟩ := hd x hx
    exact h.differentiableAt.differentiableWithinAt
  · rw [interior_Icc]
    intro x hx
    obtain ⟨d, h, hd'⟩ := hd x hx
    rw [h.deriv]
    exact hd'

def g (v : ℝ) : ℝ := Real.log v - v + 1

theorem g_nonpos {v : ℝ} (hv : 0 < v) : g v ≤ 0 := by
  unfold g
  linarith [Real.log_le_sub_one_of_pos hv]

-- The positive-side remainder has derivative (v-1)^2/(2v^2).
def entropyUpper (v : ℝ) : ℝ :=
  (v - 1 / v) / 2 - Real.log v

theorem entropyUpper_hasDerivAt {v : ℝ} (hv : 0 < v) :
    HasDerivAt entropyUpper ((v - 1) ^ 2 / (2 * v ^ 2)) v := by
  have hi := hasDerivAt_id' v
  have hr := (hasDerivAt_const v (1 : ℝ)).fun_div hi hv.ne'
  have h := ((hi.fun_sub hr).div_const 2).fun_sub
    (Real.hasDerivAt_log hv.ne')
  unfold entropyUpper
  refine h.congr_deriv ?_
  field_simp [hv.ne']; ring

theorem g_add_nonneg {x : ℝ} (hx : 0 ≤ x) :
    g (1 + x) ≤ -(x ^ 2) / (2 * (1 + x)) := by
  have hx1 : 0 < 1 + x := by linarith
  have hle : (1 : ℝ) ≤ 1 + x := by linarith
  have hm : MonotoneOn entropyUpper (Icc 1 (1 + x)) := by
    apply interval_mono
    · intro v hv
      exact (entropyUpper_hasDerivAt
        (show 0 < v by linarith [hv.1])).continuousAt.continuousWithinAt
    · intro v hv
      have hp : 0 < v := by linarith [hv.1]
      exact ⟨_, entropyUpper_hasDerivAt hp, by positivity⟩
  have hh := hm (left_mem_Icc.mpr hle) (right_mem_Icc.mpr hle) hle
  have hz : entropyUpper 1 = 0 := by
    norm_num [entropyUpper]
  rw [hz] at hh
  have he :
      entropyUpper (1 + x) =
        -(x ^ 2) / (2 * (1 + x)) - g (1 + x) := by
    unfold entropyUpper g
    field_simp [hx1.ne']; ring
  rw [he] at hh
  linarith

-- On the negative side the valid quadratic denominator is 2.
def entropyLower (v : ℝ) : ℝ :=
  g v + (v - 1) * (v - 1) / 2

theorem entropyLower_hasDerivAt {v : ℝ} (hv : 0 < v) :
    HasDerivAt entropyLower ((v - 1) ^ 2 / v) v := by
  have hi := hasDerivAt_id' v
  have hm := hi.sub_const 1
  have hg := ((Real.hasDerivAt_log hv.ne').fun_sub hi).add_const 1
  have h := hg.fun_add ((hm.fun_mul hm).div_const 2)
  unfold entropyLower g
  refine h.congr_deriv ?_
  field_simp [hv.ne']; ring

theorem g_add_nonpos {x : ℝ} (hx : -1 < x) (hx0 : x ≤ 0) :
    g (1 + x) ≤ -(x ^ 2) / 2 := by
  have hx1 : 0 < 1 + x := by linarith
  have hle : 1 + x ≤ 1 := by linarith
  have hm : MonotoneOn entropyLower (Icc (1 + x) 1) := by
    apply interval_mono
    · intro v hv
      exact (entropyLower_hasDerivAt
        (lt_of_lt_of_le hx1 hv.1)).continuousAt.continuousWithinAt
    · intro v hv
      have hp := lt_trans hx1 hv.1
      exact ⟨_, entropyLower_hasDerivAt hp, by positivity⟩
  have h := hm (left_mem_Icc.mpr hle) (right_mem_Icc.mpr hle) hle
  have hz : entropyLower 1 = 0 := by
    norm_num [entropyLower, g]
  rw [hz] at h
  unfold entropyLower at h
  nlinarith

-- Apply the positive-side estimate at v = 1/Y.
theorem neg_log_near_one {Y : ℝ} (hY : 1 / 2 ≤ Y) (h1 : Y ≤ 1) :
    -Real.log Y ≤ (1 - Y) + (1 - Y) ^ 2 := by
  have hp : 0 < Y := by linarith
  have hx : 0 ≤ 1 / Y - 1 := by
    apply sub_nonneg.mpr
    rw [le_div_iff₀ hp]
    linarith
  have h := g_add_nonneg hx
  rw [show 1 + (1 / Y - 1) = 1 / Y by ring] at h
  unfold g at h
  rw [Real.log_div one_ne_zero hp.ne', Real.log_one] at h
  have he :
      1 / Y - 1 - (1 / Y - 1) ^ 2 / (2 * (1 / Y)) =
        (1 - Y) + (1 - Y) ^ 2 / (2 * Y) := by
    field_simp [hp.ne']; ring
  have hq : (1 - Y) ^ 2 / (2 * Y) ≤ (1 - Y) ^ 2 := by
    rw [div_le_iff₀ (by positivity : 0 < 2 * Y)]
    nlinarith [mul_nonneg (sq_nonneg (1 - Y))
      (show 0 ≤ 2 * Y - 1 by linarith)]
  rw [neg_div] at h
  linarith [h, he, hq]

-- Trigonometric monotonicity.

def sinGap (x : ℝ) : ℝ :=
  Real.sin x - x * Real.cos x

theorem sinGap_hasDerivAt (x : ℝ) :
    HasDerivAt sinGap (x * Real.sin x) x := by
  have h := (Real.hasDerivAt_sin x).fun_sub
    ((hasDerivAt_id' x).fun_mul (Real.hasDerivAt_cos x))
  unfold sinGap
  refine h.congr_deriv ?_
  ring

theorem sinGap_nonneg {x : ℝ} (hx : 0 ≤ x) (hxπ : x ≤ Real.pi) :
    0 ≤ sinGap x := by
  have hm : MonotoneOn sinGap (Icc 0 Real.pi) := by
    apply interval_mono
    · intro t _
      exact (sinGap_hasDerivAt t).continuousAt.continuousWithinAt
    · intro t ht
      have hs := Real.sin_pos_of_pos_of_lt_pi ht.1 ht.2
      exact ⟨_, sinGap_hasDerivAt t, mul_nonneg ht.1.le hs.le⟩
  have h := hm (left_mem_Icc.mpr Real.pi_pos.le) ⟨hx, hxπ⟩ hx
  simpa [sinGap] using h

def cotGap (x : ℝ) : ℝ :=
  sinGap x - (x * x / 3) * Real.sin x

theorem cotGap_hasDerivAt (x : ℝ) :
    HasDerivAt cotGap (x * sinGap x / 3) x := by
  have hi := hasDerivAt_id' x
  have h := (sinGap_hasDerivAt x).fun_sub
    (((hi.fun_mul hi).div_const 3).fun_mul (Real.hasDerivAt_sin x))
  unfold cotGap
  refine h.congr_deriv ?_
  unfold sinGap
  ring

theorem cot_upper {χ : ℝ} (hχ : 0 < χ) (hπ : χ < Real.pi) :
    χ * (Real.cos χ / Real.sin χ) ≤ 1 - χ ^ 2 / 3 := by
  have hm : MonotoneOn cotGap (Icc 0 Real.pi) := by
    apply interval_mono
    · intro t _
      exact (cotGap_hasDerivAt t).continuousAt.continuousWithinAt
    · intro t ht
      have hg := sinGap_nonneg ht.1.le ht.2.le
      exact ⟨_, cotGap_hasDerivAt t,
        div_nonneg (mul_nonneg ht.1.le hg) (by norm_num)⟩
  have h := hm (left_mem_Icc.mpr Real.pi_pos.le)
    ⟨hχ.le, hπ.le⟩ hχ.le
  have hz : cotGap 0 = 0 := by simp [cotGap, sinGap]
  rw [hz] at h
  have hs := Real.sin_pos_of_pos_of_lt_pi hχ hπ
  rw [← mul_div_assoc, div_le_iff₀ hs]
  unfold cotGap sinGap at h
  nlinarith

-- Exact removable real-axis parametrization of the T04 envelope.

def T : ℝ := Real.pi / 2

theorem T_gt : (3 : ℝ) / 2 < T := by
  unfold T
  linarith [Real.pi_gt_three]

theorem T_pos : 0 < T := by linarith [T_gt]

theorem T_lt_pi : T < Real.pi := by
  unfold T
  linarith [Real.pi_pos]

def V (t : ℝ) : ℝ :=
  Real.sinc t / (T * Real.sinc (T - t))

theorem sinc_pos_Icc {t : ℝ} (ht : t ∈ Icc 0 T) :
    0 < Real.sinc t := by
  rcases ht.1.eq_or_lt with h | h
  · rw [← h, Real.sinc_zero]
    norm_num
  · rw [Real.sinc_of_ne_zero h.ne']
    exact div_pos (Real.sin_pos_of_pos_of_lt_pi h
      (lt_of_le_of_lt ht.2 T_lt_pi)) h

theorem reflected_mem {t : ℝ} (ht : t ∈ Icc 0 T) :
    T - t ∈ Icc 0 T :=
  ⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩

theorem V_pos {t : ℝ} (ht : t ∈ Icc 0 T) : 0 < V t :=
  div_pos (sinc_pos_Icc ht)
    (mul_pos T_pos (sinc_pos_Icc (reflected_mem ht)))

theorem V_zero : V 0 = 1 := by
  unfold V
  rw [Real.sinc_zero, sub_zero, Real.sinc_of_ne_zero T_pos.ne']
  have hs : Real.sin T = 1 := by
    unfold T
    exact Real.sin_pi_div_two
  rw [hs]
  field_simp [T_pos.ne']

theorem V_continuousAt {t : ℝ} (ht : t ∈ Icc 0 T) :
    ContinuousAt V t := by
  have hr : ContinuousAt (fun x : ℝ => Real.sinc (T - x)) t :=
    Real.continuous_sinc.continuousAt.comp
      (f := fun x : ℝ => T - x)
      (continuousAt_const.sub continuousAt_id)
  have hn : T * Real.sinc (T - t) ≠ 0 :=
    (mul_pos T_pos (sinc_pos_Icc (reflected_mem ht))).ne'
  unfold V
  exact Real.continuous_sinc.continuousAt.div
    (continuousAt_const.mul hr) hn

-- Interior derivative of sinc and its sign.
theorem sinc_derivative_nonpos {t : ℝ} (ht : t ∈ Ioo 0 T) :
    ∃ d : ℝ, HasDerivAt Real.sinc d t ∧ d ≤ 0 := by
  have hp := ht.1
  have h := (Real.hasDerivAt_sin t).fun_div
    (hasDerivAt_id' t) hp.ne'
  have he : HasDerivAt Real.sinc
      ((Real.cos t * t - Real.sin t * 1) / t ^ 2) t := by
    apply h.congr_of_eventuallyEq
    filter_upwards [Ioi_mem_nhds hp] with x hx
    exact Real.sinc_of_ne_zero (ne_of_gt hx)
  refine ⟨_, he, ?_⟩
  have hg := sinGap_nonneg hp.le (le_trans ht.2.le T_lt_pi.le)
  unfold sinGap at hg
  exact div_nonpos_of_nonpos_of_nonneg (by nlinarith) (sq_nonneg _)

theorem V_derivative_nonpos {t : ℝ} (ht : t ∈ Ioo 0 T) :
    ∃ d : ℝ, HasDerivAt V d t ∧ d ≤ 0 := by
  have hc : t ∈ Icc 0 T := ⟨ht.1.le, ht.2.le⟩
  have hr : T - t ∈ Ioo 0 T := by
    exact ⟨sub_pos.mpr ht.2, sub_lt_self _ ht.1⟩
  obtain ⟨d, hd, hd0⟩ := sinc_derivative_nonpos ht
  obtain ⟨e, he, he0⟩ := sinc_derivative_nonpos hr
  have hre : HasDerivAt (fun x : ℝ => Real.sinc (T - x)) (-e) t := by
    have h := he.comp t ((hasDerivAt_id' t).const_sub T)
    simpa [Function.comp_def] using h
  have hs := sinc_pos_Icc hc
  have hsr := sinc_pos_Icc (reflected_mem hc)
  have hp := mul_pos T_pos hsr
  have h := hd.fun_div (hre.const_mul T) hp.ne'
  unfold V
  refine ⟨_, h, ?_⟩
  have h1 := mul_nonpos_of_nonpos_of_nonneg hd0 hp.le
  have h2 := mul_nonneg hs.le
    (mul_nonneg T_pos.le (neg_nonneg.mpr he0))
  exact div_nonpos_of_nonpos_of_nonneg
    (sub_nonpos.mpr (le_trans h1 h2)) (sq_nonneg _)

-- The stationary ratio R(t) = t cot t satisfies R(t)V(t) = 1-t/T.
theorem V_cot_identity {t : ℝ} (ht : t ∈ Ioo 0 T) :
    (t * (Real.cos t / Real.sin t)) * V t = 1 - t / T := by
  have hp := ht.1
  have hT := T_pos
  have hu := sub_pos.mpr ht.2
  have hs := Real.sin_pos_of_pos_of_lt_pi hp (lt_trans ht.2 T_lt_pi)
  have hc : 0 < Real.cos t := by
    apply Real.cos_pos_of_mem_Ioo
    constructor
    · linarith [Real.pi_pos]
    · exact ht.2
  have hsin : Real.sin (T - t) = Real.cos t := by
    unfold T
    exact Real.sin_pi_div_two_sub t
  unfold V
  rw [Real.sinc_of_ne_zero hp.ne',
    Real.sinc_of_ne_zero hu.ne', hsin]
  field_simp [hp.ne', hT.ne', hu.ne', hs.ne', hc.ne']

theorem V_lower {t : ℝ} (ht : t ∈ Icc 0 T) :
    1 - t / T ≤ V t := by
  rcases ht.1.eq_or_lt with h0 | h0
  · rw [← h0, V_zero]
    simp
  rcases ht.2.eq_or_lt with hT | hT
  · rw [hT, div_self T_pos.ne', sub_self]
    exact (V_pos ⟨T_pos.le, le_rfl⟩).le
  have hi : t ∈ Ioo 0 T := ⟨h0, hT⟩
  have hr : t * (Real.cos t / Real.sin t) ≤ 1 := by
    have h := cot_upper h0 (lt_trans hT T_lt_pi)
    nlinarith [sq_nonneg t]
  rw [← V_cot_identity hi]
  simpa using mul_le_mul_of_nonneg_right hr (V_pos ht).le

-- A globally continuous extension for the definite integral.
-- On [0,T] this is exactly log(V(t)).
def clampT (t : ℝ) : ℝ := min (max t 0) T

def logV (t : ℝ) : ℝ := Real.log (V (clampT t))

theorem clampT_mem (t : ℝ) : clampT t ∈ Icc 0 T := by
  unfold clampT
  exact ⟨le_min (le_max_right _ _) T_pos.le, min_le_right _ _⟩

theorem logV_on {t : ℝ} (ht : t ∈ Icc 0 T) :
    logV t = Real.log (V t) := by
  unfold logV clampT
  rw [max_eq_left ht.1, min_eq_left ht.2]

theorem continuous_logV : Continuous logV := by
  have hc : Continuous clampT :=
    (continuous_id.max continuous_const).min continuous_const
  rw [continuous_iff_continuousAt]
  intro t
  have hm := clampT_mem t
  unfold logV
  exact ((V_continuousAt hm).comp (f := clampT) hc.continuousAt).log
    (V_pos hm).ne'

def primitive (t : ℝ) : ℝ :=
  ∫ u in (0 : ℝ)..t, logV u

theorem primitive_hasDerivAt (t : ℝ) :
    HasDerivAt primitive (logV t) t := by
  unfold primitive
  exact (continuous_logV.integral_hasStrictDerivAt 0 t).hasDerivAt

def H (t : ℝ) : ℝ :=
  Real.log T + (1 - t / T) * Real.log (V t) + primitive t / T

def phase (Y t : ℝ) : ℝ :=
  H t - Y * V t

def Phi (Y : ℝ) : ℝ :=
  sInf ((phase Y) '' Icc 0 T)

theorem H_zero : H 0 = Real.log T := by
  simp [H, V_zero, primitive]

theorem phase_zero (Y : ℝ) :
    phase Y 0 = Real.log T - Y := by
  simp [phase, H_zero, V_zero]

theorem phase_continuous (Y : ℝ) : ContinuousOn (phase Y) (Icc 0 T) := by
  intro t ht
  have hv := V_continuousAt ht
  have hl := hv.log (V_pos ht).ne'
  have hi := (primitive_hasDerivAt t).continuousAt
  have hx : ContinuousAt (fun x : ℝ => 1 - x / T) t :=
    continuousAt_const.sub
      (continuousAt_id.div continuousAt_const T_pos.ne')
  have hp : ContinuousAt (fun x : ℝ => primitive x / T) t :=
    hi.div continuousAt_const T_pos.ne'
  have hh : ContinuousAt H t := by
    unfold H
    exact (continuousAt_const.add (hx.mul hl)).add hp
  exact (hh.sub (continuousAt_const.mul hv)).continuousWithinAt

-- This verifies the defining differential equation from T04 §10.
theorem H_hasDerivAt {t d : ℝ} (ht : t ∈ Ioo 0 T)
    (hd : HasDerivAt V d t) :
    HasDerivAt H ((t * (Real.cos t / Real.sin t)) * d) t := by
  have hc : t ∈ Icc 0 T := ⟨ht.1.le, ht.2.le⟩
  have hv := V_pos hc
  have hx := ((hasDerivAt_id' t).div_const T).const_sub 1
  have hl := hd.log hv.ne'
  have hi := (primitive_hasDerivAt t).div_const T
  have h := ((hx.fun_mul hl).const_add (Real.log T)).fun_add hi
  unfold H
  refine h.congr_deriv ?_
  rw [logV_on hc]
  have hR :
      (1 - t / T) / V t = t * (Real.cos t / Real.sin t) :=
    (div_eq_iff hv.ne').mpr (V_cot_identity ht).symm
  calc
    _ = ((1 - t / T) / V t) * d := by ring
    _ = _ := by rw [hR]

theorem phase_hasDerivAt {Y t d : ℝ} (ht : t ∈ Ioo 0 T)
    (hd : HasDerivAt V d t) :
    HasDerivAt (phase Y) ((t * (Real.cos t / Real.sin t) - Y) * d) t := by
  have h := (H_hasDerivAt ht hd).fun_sub (hd.const_mul Y)
  unfold phase
  refine h.congr_deriv ?_
  ring

-- For every cutoff c with 3(1-Y) ≤ c², the phase is increasing
-- throughout [c,T].
theorem phase_mono_tail {Y c : ℝ} (hc : 0 ≤ c)
    (hcut : 3 * (1 - Y) ≤ c ^ 2) :
    MonotoneOn (phase Y) (Icc c T) := by
  apply interval_mono
  · exact (phase_continuous Y).mono
      (fun _ hx => ⟨le_trans hc hx.1, hx.2⟩)
  · intro t ht
    have hi : t ∈ Ioo 0 T :=
      ⟨lt_of_le_of_lt hc ht.1, ht.2⟩
    obtain ⟨d, hd, hd0⟩ := V_derivative_nonpos hi
    have hcot := cot_upper hi.1 (lt_trans hi.2 T_lt_pi)
    have hsq := pow_le_pow_left₀ hc ht.1.le 2
    have hr : t * (Real.cos t / Real.sin t) - Y ≤ 0 := by
      nlinarith
    exact ⟨_, phase_hasDerivAt (Y := Y) hi hd,
      mul_nonneg_of_nonpos_of_nonpos hr hd0⟩

theorem phase_one_lower {t : ℝ} (ht : t ∈ Icc 0 T) :
    Real.log T - 1 ≤ phase 1 t := by
  have hm := phase_mono_tail (Y := 1) (c := 0)
    le_rfl (by norm_num)
  have h := hm (left_mem_Icc.mpr T_pos.le) ht ht.1
  rw [phase_zero] at h
  exact h

-- An elementary cutoff proof without an inverse function for t cot t.
theorem phase_uniform_lower {Y c : ℝ} (hY : Y ≤ 1)
    (hc : c ∈ Icc 0 T) (hcut : 3 * (1 - Y) ≤ c ^ 2)
    {t : ℝ} (ht : t ∈ Icc 0 T) :
    Real.log T - 1 + (1 - Y) * (1 - c / T) ≤ phase Y t := by
  have hnear : ∀ u ∈ Icc 0 T, u ≤ c →
      Real.log T - 1 + (1 - Y) * (1 - c / T) ≤ phase Y u := by
    intro u hu huc
    have hv := V_lower hu
    have hdiv := div_le_div_of_nonneg_right huc T_pos.le
    have hl : 1 - c / T ≤ V u := by linarith
    have hmul := mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr hY)
    have hbase := phase_one_lower hu
    unfold phase at hbase ⊢
    nlinarith
  rcases le_total t c with h | h
  · exact hnear t ht h
  · have hm := phase_mono_tail hc.1 hcut
    exact le_trans (hnear c hc le_rfl)
      (hm (left_mem_Icc.mpr hc.2) ⟨h, ht.2⟩ h)

theorem Phi_bounds_cut {Y c : ℝ} (hY : Y ≤ 1)
    (hc : c ∈ Icc 0 T) (hcut : 3 * (1 - Y) ≤ c ^ 2) :
    Real.log T - 1 + (1 - Y) * (1 - c / T) ≤ Phi Y ∧
    Phi Y ≤ Real.log T - Y := by
  let S := (phase Y) '' Icc 0 T
  let L := Real.log T - 1 + (1 - Y) * (1 - c / T)
  have hzero : phase Y 0 ∈ S :=
    ⟨0, left_mem_Icc.mpr T_pos.le, rfl⟩
  have hlow : ∀ z ∈ S, L ≤ z := by
    intro z hz
    obtain ⟨t, ht, rfl⟩ := hz
    exact phase_uniform_lower hY hc hcut ht
  have hne : S.Nonempty := ⟨_, hzero⟩
  have hbd : BddBelow S := ⟨L, hlow⟩
  change L ≤ sInf S ∧ sInf S ≤ _
  constructor
  · exact le_csInf hne hlow
  · have h := csInf_le hbd hzero
    rw [phase_zero] at h
    exact h

theorem Phi_one : Phi 1 = Real.log (Real.pi / 2) - 1 := by
  have h := Phi_bounds_cut (Y := 1) (c := 0)
    le_rfl ⟨le_rfl, T_pos.le⟩ (by norm_num)
  change Phi 1 = Real.log T - 1
  linarith [h.1, h.2]

theorem matching_log_identity {Y : ℝ} (hY : 0 < Y) :
    Real.log (2 * Real.exp 1 * Y / Real.pi) =
      1 + Real.log Y - Real.log T := by
  have he : 2 * Real.exp 1 * Y / Real.pi = Real.exp 1 * Y / T := by
    unfold T
    field_simp [Real.pi_pos.ne']
  rw [he, Real.log_div (by positivity) T_pos.ne',
      Real.log_mul (Real.exp_pos _).ne' hY.ne', Real.log_exp]

theorem rpow_three_halves {x : ℝ} (hx : 0 ≤ x) :
    x ^ ((3 : ℝ) / 2) = x * Real.sqrt x := by
  rw [show (3 : ℝ) / 2 = 1 + 1 / 2 by norm_num,
      Real.rpow_add_of_nonneg hx (by norm_num) (by norm_num),
      Real.rpow_one, ← Real.sqrt_eq_rpow]

-- T04 (49a), with the stronger constant 2.
theorem matching_two {Y : ℝ} (hY : 1 / 2 ≤ Y) (h1 : Y ≤ 1) :
    0 ≤ -Phi Y - Real.log (2 * Real.exp 1 * Y / Real.pi) ∧
    -Phi Y - Real.log (2 * Real.exp 1 * Y / Real.pi) ≤
      2 * (1 - Y) ^ ((3 : ℝ) / 2) := by
  let u := Real.sqrt (1 - Y)
  let c := 7 * u / 4
  have he : 0 ≤ 1 - Y := sub_nonneg.mpr h1
  have hp : 0 < Y := by linarith
  have hu : 0 ≤ u := Real.sqrt_nonneg _
  have hu2 : u ^ 2 = 1 - Y := Real.sq_sqrt he
  have hub : u ≤ 3 / 4 := by
    nlinarith [sq_nonneg (u - 3 / 4)]
  have hc0 : 0 ≤ c := by
    unfold c
    positivity
  have hcT : c ≤ T := by
    unfold c
    linarith [T_gt]
  have hcut : 3 * (1 - Y) ≤ c ^ 2 := by
    unfold c
    nlinarith
  have hb := Phi_bounds_cut h1 ⟨hc0, hcT⟩ hcut
  have hct : c / T ≤ 7 * u / 6 := by
    rw [div_le_iff₀ T_pos]
    unfold c
    nlinarith [mul_le_mul_of_nonneg_left T_gt.le hu]
  have heu : 1 - Y ≤ 3 * u / 4 := by
    nlinarith [mul_le_mul_of_nonneg_left hub hu]
  have hcoef : c / T + (1 - Y) ≤ 2 * u := by
    linarith
  have hmul := mul_le_mul_of_nonneg_left hcoef he
  have hlog := neg_log_near_one hY h1
  have hlog' := Real.log_le_sub_one_of_pos hp
  rw [matching_log_identity hp, rpow_three_halves he]
  change 0 ≤ -Phi Y - (1 + Real.log Y - Real.log T) ∧
    -Phi Y - (1 + Real.log Y - Real.log T) ≤ 2 * ((1 - Y) * u)
  constructor
  · linarith [hb.2]
  · nlinarith only [hb.1, hlog, hmul]

-- T05 §4.4, in the requested normalization.
theorem matching_three {Y : ℝ} (hY : 1 / 2 ≤ Y) (h1 : Y ≤ 1) :
    -Phi Y - Real.log (2 * Real.exp 1 * Y / Real.pi) ≤
      3 * (1 - Y) ^ ((3 : ℝ) / 2) := by
  have h := (matching_two hY h1).2
  have hp : 0 ≤ (1 - Y) ^ ((3 : ℝ) / 2) :=
    Real.rpow_nonneg (sub_nonneg.mpr h1) _
  linarith

-- Scalar absorption conditions from T05 §2.3.

def omega (a t k : ℝ) : ℝ :=
  (t ^ 2 + (a / k) ^ 2) / (2 * (a / k))

def phaseGap (a t k : ℝ) : ℝ :=
  -(1 / 2 : ℝ) * Real.log (t + a ^ 2 / (k ^ 2 * t))

theorem omega_normalize {a k : ℝ} (t : ℝ)
    (ha : 0 < a) (hk : 0 < k) :
    omega a t k = (t ^ 2 * k ^ 2 + a ^ 2) / (2 * a * k) := by
  unfold omega
  field_simp [ha.ne', hk.ne']

-- Exact necessary-and-sufficient polynomial condition.
theorem omega_absorption_iff {a k : ℝ} (t L : ℝ)
    (ha : 0 < a) (hk : 0 < k) :
    4 + Real.pi / (2 * L ^ 2) < omega a t k ↔
      2 * a * k * (4 + Real.pi / (2 * L ^ 2)) <
        t ^ 2 * k ^ 2 + a ^ 2 := by
  rw [omega_normalize t ha hk, lt_div_iff₀ (by positivity)]
  rw [mul_comm (4 + Real.pi / (2 * L ^ 2)) (2 * a * k)]

theorem omega_absorption {a t k L : ℝ}
    (ha : 0 < a) (hk : 0 < k)
    (h : 2 * a * k * (4 + Real.pi / (2 * L ^ 2)) <
      t ^ 2 * k ^ 2 + a ^ 2) :
    4 + Real.pi / (2 * L ^ 2) < omega a t k :=
  (omega_absorption_iff t L ha hk).mpr h

-- A convenient sufficient large-k condition.
theorem omega_absorption_large_k {a t k L : ℝ}
    (ha : 0 < a) (hk : 0 < k)
    (h : 2 * a * (4 + Real.pi / (2 * L ^ 2)) < t ^ 2 * k) :
    4 + Real.pi / (2 * L ^ 2) < omega a t k := by
  apply omega_absorption ha hk
  have hm := mul_lt_mul_of_pos_right h hk
  nlinarith only [hm, sq_nonneg a]

theorem phaseGap_pos_iff {a t k : ℝ}
    (ht : 0 < t) (hk : 0 < k) :
    0 < phaseGap a t k ↔ a ^ 2 < k ^ 2 * t * (1 - t) := by
  have hd : 0 < k ^ 2 * t := by positivity
  have hp : 0 < t + a ^ 2 / (k ^ 2 * t) := by positivity
  have hlog :
      0 < phaseGap a t k ↔
        Real.log (t + a ^ 2 / (k ^ 2 * t)) < 0 := by
    unfold phaseGap
    constructor <;> intro h <;> linarith
  rw [hlog, Real.log_neg_iff hp]
  rw [← lt_sub_iff_add_lt', div_lt_iff₀ hd]
  constructor <;> intro h <;> nlinarith

theorem phaseGap_threshold_iff {a t k : ℝ}
    (ha : 0 < a) (ht : 0 < t) (ht1 : t < 1) (hk : 0 < k) :
    0 < phaseGap a t k ↔ a / Real.sqrt (t * (1 - t)) < k := by
  have hv : 0 < t * (1 - t) := mul_pos ht (sub_pos.mpr ht1)
  have hs := Real.sqrt_pos.mpr hv
  have hsq : (k * Real.sqrt (t * (1 - t))) ^ 2 =
      k ^ 2 * t * (1 - t) := by
    rw [mul_pow, Real.sq_sqrt hv.le]
    ring
  have hm : 0 < k * Real.sqrt (t * (1 - t)) := mul_pos hk hs
  rw [phaseGap_pos_iff ht hk, div_lt_iff₀ hs, ← hsq]
  constructor
  · intro h
    by_contra hn
    have hle := le_of_not_gt hn
    exact (not_le_of_gt h) (pow_le_pow_left₀ hm.le hle 2)
  · intro h
    have hh := mul_pos (sub_pos.mpr h) (add_pos hm ha)
    nlinarith

theorem phaseGap_positive {a t k : ℝ}
    (ha : 0 < a) (ht : 0 < t) (ht1 : t < 1) (hk : 0 < k)
    (hlarge : a / Real.sqrt (t * (1 - t)) < k) :
    0 < -(1 / 2 : ℝ) *
      Real.log (t + a ^ 2 / (k ^ 2 * t)) :=
  (phaseGap_threshold_iff ha ht ht1 hk).mpr hlarge

end Complex22Route1Scalar
