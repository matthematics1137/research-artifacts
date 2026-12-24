/- DRAFT — UNCOMPILED pending desktop lake build -/

import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.FunProp

noncomputable section

open Real

namespace Complex22Barrier

/- Elementary Route 2 barrier and perturbation certificates.

   T07 uses k = 4, s = 116.
   T15 uses k = 6, s = 52.

   The maximum-principle estimate and the analytic estimates for
   the five contour regions enter through explicit inequalities.
   All small rational constants are represented exactly. -/

def tiny (j : ℕ) : ℝ := (1 / 10 : ℝ) ^ j

def barrier (k X x y : ℝ) : ℝ :=
  (Real.exp (k * (12 - x)) + Real.exp (k * (x - 2 * X))) *
    Real.sin (k * y)

def loss (x y : ℝ) : ℝ :=
  Real.log (1 + (y / x) ^ 2) / 2

def signedBarrier (k X x y : ℝ) : ℝ :=
  barrier k X x y - loss x y

def zRe (x y : ℝ) : ℝ := x / (x ^ 2 + y ^ 2)

def zIm (x y : ℝ) : ℝ := 1 - y / (x ^ 2 + y ^ 2)

-- The inversion z = i + 1/w.
theorem inversion_coordinates (w : ℂ) :
    (Complex.I + w⁻¹).re = zRe w.re w.im ∧
    (Complex.I + w⁻¹).im = zIm w.re w.im := by
  constructor
  · simp [zRe, Complex.inv_re, Complex.normSq_apply, sq]
  · simp [zIm, Complex.inv_im, Complex.normSq_apply, sq,
      sub_eq_add_neg, neg_div]

theorem bottom_coordinates {x : ℝ} (hx : 0 < x) :
    zRe x 0 = 1 / x ∧ zIm x 0 = 1 := by
  unfold zRe zIm
  constructor
  · field_simp [hx.ne']; ring
  · simp

theorem top_coordinates {x : ℝ} (hx : 12 ≤ x) :
    zRe x (1 / 2) ^ 2 + zIm x (1 / 2) ^ 2 = 1 ∧
    2 * (1 - zIm x (1 / 2)) = 1 / (x ^ 2 + (1 / 2) ^ 2) ∧
    zIm x (1 / 2) / zRe x (1 / 2) = x - 1 / (4 * x) ∧
    10 < zIm x (1 / 2) / zRe x (1 / 2) := by
  have hx0 : 0 < x := by linarith
  have hD : 0 < x ^ 2 + (1 / 2 : ℝ) ^ 2 := by positivity
  have he : zIm x (1 / 2) / zRe x (1 / 2) =
      x - 1 / (4 * x) := by
    unfold zRe zIm
    field_simp [hx0.ne', hD.ne']; ring
  refine ⟨?_, ?_, he, ?_⟩
  · unfold zRe zIm
    field_simp [hD.ne']; ring
  · unfold zIm
    field_simp [hD.ne']; ring
  · rw [he]
    have hh : 1 / (4 * x) ≤ (1 : ℝ) / 48 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]
      linarith
    linarith

-- Exact logarithmic excess from the vertical boundary calculation.
theorem vertical_log_identity {x : ℝ} (hx : 0 < x) (y : ℝ) :
    Real.log (Real.sqrt (x ^ 2 + y ^ 2) / x) = loss x y := by
  have hD : 0 < x ^ 2 + y ^ 2 := by positivity
  have hs : 0 < Real.sqrt (x ^ 2 + y ^ 2) :=
    Real.sqrt_pos.mpr hD
  have he : (Real.sqrt (x ^ 2 + y ^ 2) / x) ^ 2 =
      1 + (y / x) ^ 2 := by
    rw [div_pow, Real.sq_sqrt hD.le, div_pow]
    field_simp [hx.ne']
  unfold loss
  rw [← he, Real.log_pow]
  norm_num

theorem vertical_log_reciprocal {x : ℝ} (hx : 0 < x) (y : ℝ) :
    Real.log (x / Real.sqrt (x ^ 2 + y ^ 2)) = -loss x y := by
  have hs : 0 < Real.sqrt (x ^ 2 + y ^ 2) := by positivity
  rw [← vertical_log_identity hx y,
      Real.log_div hx.ne' hs.ne',
      Real.log_div hs.ne' hx.ne']
  ring

theorem vertical_loss_bound {x y : ℝ}
    (hx : 12 ≤ x) (hy : 0 ≤ y) (hy' : y ≤ 1 / 2) :
    loss x y ≤ y ^ 2 / (2 * x ^ 2) ∧
    y ^ 2 / (2 * x ^ 2) ≤ y / 576 := by
  have hx0 : 0 < x := by linarith
  have hx2 : 144 ≤ x ^ 2 := by nlinarith
  have hlog := Real.log_le_sub_one_of_pos
    (show 0 < 1 + (y / x) ^ 2 by positivity)
  constructor
  · unfold loss
    calc
      Real.log (1 + (y / x) ^ 2) / 2
          ≤ (y / x) ^ 2 / 2 := by linarith
      _ = y ^ 2 / (2 * x ^ 2) := by
        rw [div_pow]
        ring
  · rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have hy2 : y ^ 2 ≤ y / 2 := by
      nlinarith [mul_nonneg hy (sub_nonneg.mpr hy')]
    have hm := mul_le_mul_of_nonneg_right hx2 hy
    nlinarith

-- The two exponential summands arise from an entire function.
def barrierExtension (k X : ℝ) (w : ℂ) : ℂ :=
  Complex.I *
    (Complex.exp ((k : ℂ) * (12 - w)) -
     Complex.exp ((k : ℂ) * (w - 2 * (X : ℂ))))

theorem barrierExtension_differentiable (k X : ℝ) :
    Differentiable ℂ (barrierExtension k X) := by
  unfold barrierExtension
  fun_prop

theorem barrierExtension_real_part (k X : ℝ) (w : ℂ) :
    (barrierExtension k X w).re = barrier k X w.re w.im := by
  simp [barrierExtension, barrier, Complex.exp_im,
    Complex.mul_re, Complex.mul_im, Real.sin_neg]; ring

theorem barrier_bottom (k X x : ℝ) :
    barrier k X x 0 = 0 := by
  simp [barrier]

theorem barrier_nonnegative {k X x y : ℝ}
    (hk : 0 ≤ k) (hy : 0 ≤ y) (hky : k * y ≤ Real.pi) :
    0 ≤ barrier k X x y := by
  have hs := Real.sin_nonneg_of_nonneg_of_le_pi
    (mul_nonneg hk hy) hky
  exact mul_nonneg
    (add_nonneg (Real.exp_pos _).le (Real.exp_pos _).le) hs

-- One exponential summand equals one on either vertical side.
theorem barrier_vertical_side {k X x y : ℝ}
    (hedge : x = 12 ∨ x = 2 * X)
    (hs : 0 ≤ Real.sin (k * y)) :
    Real.sin (k * y) ≤ barrier k X x y := by
  have he :
      1 ≤ Real.exp (k * (12 - x)) +
        Real.exp (k * (x - 2 * X)) := by
    rcases hedge with hx | hx
    · rw [hx, sub_self, mul_zero, Real.exp_zero]
      linarith [Real.exp_pos (k * (12 - 2 * X))]
    · rw [hx, sub_self, mul_zero, Real.exp_zero]
      linarith [Real.exp_pos (k * (12 - 2 * X))]
  unfold barrier
  simpa only [one_mul] using mul_le_mul_of_nonneg_right he hs

-- A global cubic lower bound obtained from the quadratic cosine bound.
-- Desktop check: monotone_of_hasDerivAt_nonneg and hasDerivAt_pow.
theorem sin_cubic_lower {t : ℝ} (ht : 0 ≤ t) :
    t - t ^ 3 / 6 ≤ Real.sin t := by
  let F : ℝ → ℝ := fun x => Real.sin x - x + x ^ 3 / 6
  let D : ℝ → ℝ := fun x => Real.cos x - 1 + 3 * x ^ 2 / 6
  have hd : ∀ x, HasDerivAt F (D x) x := by
    intro x
    have h := ((Real.hasDerivAt_sin x).sub (hasDerivAt_id x)).add
      ((hasDerivAt_pow 3 x).div_const 6)
    simpa [F, D] using h
  have hp : 0 ≤ D := by
    intro x
    change 0 ≤ Real.cos x - 1 + 3 * x ^ 2 / 6
    linarith [Real.one_sub_sq_div_two_le_cos (x := x)]
  have hm := monotone_of_hasDerivAt_nonneg hd hp
  have h := hm ht
  simp [F] at h
  linarith

theorem sin_four_lower {y : ℝ} (hy : 0 ≤ y) (hy' : y ≤ 1 / 2) :
    (4 : ℝ) / 3 * y ≤ Real.sin (4 * y) := by
  have hs := sin_cubic_lower (show 0 ≤ 4 * y by positivity)
  have hy2 : 0 ≤ 1 - 4 * y ^ 2 := by nlinarith
  have hm := mul_nonneg hy hy2
  nlinarith

theorem sin_three_lower :
    (1 : ℝ) / 8 ≤ Real.sin 3 := by
  have hlo : (0.14 : ℝ) ≤ Real.pi - 3 := by
    linarith [Real.pi_gt_d2]
  have hhi : Real.pi - 3 ≤ (0.15 : ℝ) := by
    linarith [Real.pi_lt_d2]
  have h0 : 0 ≤ Real.pi - 3 := by linarith
  have hs := sin_cubic_lower h0
  rw [Real.sin_pi_sub] at hs
  have hc := pow_le_pow_left₀ h0 hhi 3
  linarith

-- T15's exact concavity chord on [0,3].
theorem sin_six_chord {y : ℝ} (hy : 0 ≤ y) (hy' : y ≤ 1 / 2) :
    2 * y * Real.sin 3 ≤ Real.sin (6 * y) := by
  have hπ : (3 : ℝ) ≤ Real.pi := by linarith [Real.pi_gt_d2]
  have h := strictConcaveOn_sin_Icc.concaveOn.2
    (show (0 : ℝ) ∈ Set.Icc 0 Real.pi from
      ⟨le_rfl, Real.pi_pos.le⟩)
    (show (3 : ℝ) ∈ Set.Icc 0 Real.pi from
      ⟨by norm_num, hπ⟩)
    (show 0 ≤ 1 - 2 * y by linarith)
    (show 0 ≤ 2 * y by linarith)
    (show 1 - 2 * y + 2 * y = 1 by ring)
  simpa [smul_eq_mul, show 2 * y * 3 = 6 * y by ring] using h

theorem sin_six_lower {y : ℝ} (hy : 0 ≤ y) (hy' : y ≤ 1 / 2) :
    y / 4 ≤ Real.sin (6 * y) := by
  have hm := mul_le_mul_of_nonneg_left sin_three_lower
    (show 0 ≤ 2 * y by linarith)
  linarith [sin_six_chord hy hy']

theorem rectangle_boundary_four {X x y : ℝ}
    (hx : 12 ≤ x) (hy : 0 ≤ y) (hy' : y ≤ 1 / 2)
    (hedge : x = 12 ∨ x = 2 * X) :
    loss x y ≤ barrier 4 X x y := by
  obtain ⟨h1, h2⟩ := vertical_loss_bound hx hy hy'
  have hs := sin_four_lower hy hy'
  have hs0 : 0 ≤ Real.sin (4 * y) := by linarith
  exact (show loss x y ≤ Real.sin (4 * y) by linarith).trans
    (barrier_vertical_side hedge hs0)

theorem rectangle_boundary_six {X x y : ℝ}
    (hx : 12 ≤ x) (hy : 0 ≤ y) (hy' : y ≤ 1 / 2)
    (hedge : x = 12 ∨ x = 2 * X) :
    loss x y ≤ barrier 6 X x y := by
  obtain ⟨h1, h2⟩ := vertical_loss_bound hx hy hy'
  have hs := sin_six_lower hy hy'
  have hs0 : 0 ≤ Real.sin (6 * y) := by linarith
  exact (show loss x y ≤ Real.sin (6 * y) by linarith).trans
    (barrier_vertical_side hedge hs0)

-- The scalar factor that converts the maximum-principle estimate to (41).
theorem barrier_rescale {m K H k X x y : ℝ}
    (hx : 0 < x)
    (hH : H ≤ K * Real.exp (m * barrier k X x y)) :
    (x / Real.sqrt (x ^ 2 + y ^ 2)) ^ m * H ≤
      K * Real.exp (m * signedBarrier k X x y) := by
  have hp : 0 < x / Real.sqrt (x ^ 2 + y ^ 2) := by positivity
  have he :
      (x / Real.sqrt (x ^ 2 + y ^ 2)) ^ m =
        Real.exp (-loss x y * m) := by
    rw [Real.rpow_def_of_pos hp, vertical_log_reciprocal hx y]
  rw [he]
  calc
    Real.exp (-loss x y * m) * H
        ≤ Real.exp (-loss x y * m) *
          (K * Real.exp (m * barrier k X x y)) :=
      mul_le_mul_of_nonneg_left hH (Real.exp_pos _).le
    _ = K * Real.exp (m * signedBarrier k X x y) := by
      unfold signedBarrier
      rw [show m * (barrier k X x y - loss x y) =
        -loss x y * m + m * barrier k X x y by ring,
        Real.exp_add]
      ring

/- Exact exponential enclosures.

   The base is exp(1)^a * 2^b and the residual exponent is small.
   The tangent inequality exp(t) >= 1+t controls both directions. -/

theorem exp_base (a b : ℕ) :
    Real.exp 1 ^ a * (2 : ℝ) ^ b =
      Real.exp ((a : ℝ) + (b : ℝ) * Real.log 2) := by
  rw [Real.exp_add, Real.exp_nat_mul (Real.log 2) b,
      Real.exp_log (by norm_num : (0 : ℝ) < 2),
      ← Real.exp_nat_mul 1 a, mul_one]

theorem exp_upper (a b : ℕ) {r d H : ℝ}
    (hd : d ≤ -r - (a : ℝ) - (b : ℝ) * Real.log 2)
    (hd0 : 0 ≤ 1 + d) (hH : 0 ≤ H)
    (hc : 1 ≤ H *
      (((2.7182818283 : ℝ) ^ a * 2 ^ b) * (1 + d))) :
    Real.exp r ≤ H := by
  have hbase :
      (2.7182818283 : ℝ) ^ a * 2 ^ b ≤
        Real.exp 1 ^ a * 2 ^ b :=
    mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le a)
      (by positivity)
  have ht : 1 + d ≤
      Real.exp (-r - (a : ℝ) - (b : ℝ) * Real.log 2) := by
    linarith [Real.add_one_le_exp
      (-r - (a : ℝ) - (b : ℝ) * Real.log 2)]
  have he :
      ((2.7182818283 : ℝ) ^ a * 2 ^ b) * (1 + d) ≤
        Real.exp (-r) := by
    calc
      _ ≤ (Real.exp 1 ^ a * 2 ^ b) *
          Real.exp (-r - (a : ℝ) - (b : ℝ) * Real.log 2) :=
        mul_le_mul hbase ht hd0 (by positivity)
      _ = Real.exp (-r) := by
        rw [exp_base, ← Real.exp_add]
        congr 1
        ring
  calc
    Real.exp r = 1 / Real.exp (-r) := by
      rw [Real.exp_neg, one_div, inv_inv]
    _ ≤ H := (div_le_iff₀ (Real.exp_pos _)).mpr
      (hc.trans (mul_le_mul_of_nonneg_left he hH))

theorem exp_lower (a b : ℕ) {r d L : ℝ}
    (hd : -r - (a : ℝ) - (b : ℝ) * Real.log 2 ≤ d)
    (hL : 0 ≤ L)
    (hc : L * ((2.7182818286 : ℝ) ^ a * 2 ^ b) ≤ 1 - d) :
    L ≤ Real.exp r := by
  have hbase :
      Real.exp 1 ^ a * 2 ^ b ≤
        (2.7182818286 : ℝ) ^ a * 2 ^ b :=
    mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le a)
      (by positivity)
  have ht : 1 - d ≤
      Real.exp (r + ((a : ℝ) + (b : ℝ) * Real.log 2)) := by
    linarith [Real.add_one_le_exp
      (r + ((a : ℝ) + (b : ℝ) * Real.log 2))]
  have hm :
      L * (Real.exp 1 ^ a * 2 ^ b) ≤
        Real.exp r * (Real.exp 1 ^ a * 2 ^ b) := by
    calc
      _ ≤ L * ((2.7182818286 : ℝ) ^ a * 2 ^ b) :=
        mul_le_mul_of_nonneg_left hbase hL
      _ ≤ 1 - d := hc
      _ ≤ Real.exp (r + ((a : ℝ) + (b : ℝ) * Real.log 2)) := ht
      _ = Real.exp r * (Real.exp 1 ^ a * 2 ^ b) := by
        rw [Real.exp_add, exp_base]
  exact le_of_mul_le_mul_right hm (by positivity)

-- Stable contour coordinates, avoiding 1 - tanh(t) numerically.
def contourU (s : ℝ) : ℝ := Real.exp (-(s / 2 * Real.pi))

def slope (s u : ℝ) : ℝ := s * u / (1 - u)

def stableX (s u : ℝ) : ℝ :=
  (s / 2) * (1 + u) / ((1 - u) * (1 + slope s u ^ 2))

def stableW (s u : ℝ) : ℂ :=
  ⟨stableX s u, stableX s u * slope s u⟩

def centerW (s : ℝ) : ℂ := stableW s (contourU s)

def centerZ (s : ℝ) : ℂ := Complex.I + (centerW s)⁻¹

theorem stable_tanh (t : ℝ) :
    Real.tanh t =
      (1 - Real.exp (-(2 * t))) / (1 + Real.exp (-(2 * t))) := by
  have hp := Real.exp_pos t
  have hm := Real.exp_pos (-t)
  have hs : 0 < Real.exp t + Real.exp (-t) := by positivity
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq,
      show -(2 * t) = -t - t by ring, Real.exp_sub]
  field_simp [hp.ne', hm.ne', hs.ne']

theorem stable_inverse {s u : ℝ}
    (hs : 0 < s) (hu : 0 ≤ u) (hu' : u < 1) :
    (Complex.I + (stableW s u)⁻¹).re =
        2 * ((1 - u) / (1 + u)) / s ∧
    (Complex.I + (stableW s u)⁻¹).im =
        (1 - u) / (1 + u) := by
  let b := (1 - u) / (1 + u)
  let a := 2 * b / s
  let v := slope s u
  let X := stableX s u
  have hp : 0 < 1 + u := by linarith
  have hm : 0 < 1 - u := by linarith
  have hv : 0 < 1 + v ^ 2 := by positivity
  have hb : b - 1 = -a * v := by
    dsimp [a, b, v, slope]
    field_simp [hs.ne', hp.ne', hm.ne']; ring
  have ha : a * X * (1 + v ^ 2) = 1 := by
    change 2 * ((1 - u) / (1 + u)) / s *
      ((s / 2) * (1 + u) / ((1 - u) * (1 + v ^ 2))) *
        (1 + v ^ 2) = 1
    field_simp [hs.ne', hp.ne', hm.ne', hv.ne']
  have hi : (⟨a, b - 1⟩ : ℂ) * stableW s u = 1 := by
    apply Complex.ext
    · change a * X - (b - 1) * (X * v) = 1
      rw [hb]
      linarith only [ha]
    · change a * (X * v) + (b - 1) * X = 0
      rw [hb]
      ring
  have hinv : (⟨a, b - 1⟩ : ℂ) = (stableW s u)⁻¹ :=
    eq_inv_of_mul_eq_one_left hi
  rw [← hinv]
  constructor
  · change 0 + a = a
    ring
  · change 1 + (b - 1) = b
    ring

theorem contour_coordinates {s : ℝ} (hs : 0 < s) :
    (centerZ s).re = 2 * Real.tanh (Real.pi * s / 4) / s ∧
    (centerZ s).im = Real.tanh (Real.pi * s / 4) := by
  have hu : 0 ≤ contourU s := (Real.exp_pos _).le
  have hu' : contourU s < 1 := by
    unfold contourU
    apply Real.exp_lt_one_iff.mpr
    have := Real.pi_pos
    exact neg_neg_of_pos (by positivity)
  have ht : Real.tanh (Real.pi * s / 4) =
      (1 - contourU s) / (1 + contourU s) := by
    rw [stable_tanh]
    unfold contourU
    rw [show 2 * (Real.pi * s / 4) = s / 2 * Real.pi by ring]
  rw [ht]
  exact stable_inverse hs hu hu'

-- Rational enclosures of exp(-58*pi) and exp(-26*pi).
set_option maxHeartbeats 800000 in
theorem contourU_116 :
    7.347 / (10 : ℝ) ^ 80 ≤ contourU 116 ∧
    contourU 116 ≤ 7.349 / (10 : ℝ) ^ 80 := by
  unfold contourU
  constructor
  · apply exp_lower 11 247 (d := 0.00505)
    · norm_num
      linarith [Real.pi_lt_d6, Real.log_two_gt_d9]
    · positivity
    · norm_num
  · apply exp_upper 11 247 (d := 0.00498)
    · norm_num
      linarith [Real.pi_gt_d6, Real.log_two_lt_d9]
    · norm_num
    · positivity
    · norm_num

set_option maxHeartbeats 800000 in
theorem contourU_52 :
    3.358 / (10 : ℝ) ^ 36 ≤ contourU 52 ∧
    contourU 52 ≤ 3.36 / (10 : ℝ) ^ 36 := by
  unfold contourU
  constructor
  · apply exp_lower 20 89 (d := -0.00868)
    · norm_num
      linarith [Real.pi_lt_d6, Real.log_two_gt_d9]
    · positivity
    · norm_num
  · apply exp_upper 20 89 (d := -0.00871)
    · norm_num
      linarith [Real.pi_gt_d6, Real.log_two_lt_d9]
    · norm_num
    · positivity
    · norm_num

-- Uniform scalar coordinate enclosure for both centers.
theorem stable_coordinate_box {s u l h : ℝ}
    (hs : 2 ≤ s) (hs' : s ≤ 116)
    (hl : 0 ≤ l) (hlu : l ≤ u) (huh : u ≤ h)
    (hh : h ≤ 1 / 10 ^ 10) :
    s / 2 - 0.0001 ≤ (stableW s u).re ∧
    (stableW s u).re ≤ s / 2 + 0.0001 ∧
    (s / 2 - 0.0001) * (s * l) ≤ (stableW s u).im ∧
    (stableW s u).im ≤
      (s / 2 + 0.0001) * (s * h / (1 - h)) ∧
    ‖stableW s u‖ ≤ 60 := by
  have hs0 : 0 < s := by linarith
  have hu : 0 ≤ u := hl.trans hlu
  have hh0 : 0 ≤ h := hu.trans huh
  have hu' : u ≤ 1 / 10 ^ 10 := huh.trans hh
  have hm : 0 < 1 - u := by linarith
  have hmh : 0 < 1 - h := by linarith
  let v := slope s u
  let X := stableX s u
  have hv0 : 0 ≤ v := by
    dsimp [v, slope]
    positivity
  have hv1 : v ≤ 1 / 10 ^ 6 := by
    change s * u / (1 - u) ≤ 1 / 10 ^ 6
    rw [div_le_iff₀ hm]
    have hm' := mul_le_mul hs' hu' hu (by norm_num)
    linarith
  have hvlo : s * l ≤ v := by
    change s * l ≤ s * u / (1 - u)
    rw [le_div_iff₀ hm]
    have hsl := mul_le_mul_of_nonneg_left hlu hs0.le
    have hsu := mul_nonneg (mul_nonneg hs0.le hl) hu
    nlinarith
  have hvhi : v ≤ s * h / (1 - h) := by
    change s * u / (1 - u) ≤ s * h / (1 - h)
    rw [div_le_div_iff₀ hm hmh]
    nlinarith [mul_le_mul_of_nonneg_left huh hs0.le]
  let D := (1 - u) * (1 + v ^ 2)
  have hD : 0 < D := by
    dsimp [D]
    positivity
  have hDl : 0.9999999 ≤ D := by
    have h := mul_nonneg hm.le (sq_nonneg v)
    dsimp [D]
    nlinarith
  have hDu : D ≤ 1.0000001 := by
    have hsq := pow_le_pow_left₀ hv0 hv1 2
    have hprod := mul_nonneg hu
      (show 0 ≤ 1 + v ^ 2 by positivity)
    dsimp [D]
    nlinarith
  have hXl : s / 2 - 0.0001 ≤ X := by
    change s / 2 - 0.0001 ≤ (s / 2) * (1 + u) / D
    rw [le_div_iff₀ hD]
    have hm' := mul_le_mul_of_nonneg_left hDu
      (show 0 ≤ s / 2 - 0.0001 by linarith)
    have hsu := mul_nonneg hs0.le hu
    nlinarith
  have hXu : X ≤ s / 2 + 0.0001 := by
    change (s / 2) * (1 + u) / D ≤ s / 2 + 0.0001
    rw [div_le_iff₀ hD]
    have hm' := mul_le_mul_of_nonneg_left hDl
      (show 0 ≤ s / 2 + 0.0001 by linarith)
    have hsu := mul_le_mul_of_nonneg_left hu' hs0.le
    nlinarith
  have hX0 : 0 ≤ X := by linarith
  have hYl : (s / 2 - 0.0001) * (s * l) ≤ X * v :=
    mul_le_mul hXl hvlo (mul_nonneg hs0.le hl) hX0
  have hYu : X * v ≤ (s / 2 + 0.0001) * (s * h / (1 - h)) :=
    mul_le_mul hXu hvhi hv0 (by positivity)
  refine ⟨hXl, hXu, hYl, hYu, ?_⟩
  have hnorm := Complex.norm_le_abs_re_add_abs_im (stableW s u)
  change ‖stableW s u‖ ≤ |X| + |X * v| at hnorm
  rw [abs_of_nonneg hX0, abs_of_nonneg (mul_nonneg hX0 hv0)] at hnorm
  have hX60 : X ≤ 59 := by linarith
  have hY1 := mul_le_mul hX60 hv1 hv0 (by norm_num)
  linarith

-- Perturbing z by delta moves its inverse coordinate by at most 7200 delta.
theorem inverse_disk_bound {p W : ℂ} {δ : ℝ}
    (hW : W ≠ 0) (hW60 : ‖W‖ ≤ 60)
    (_hδ : 0 ≤ δ) (hδ' : δ ≤ 1 / 120)
    (hz : ‖p - W⁻¹‖ ≤ δ) :
    ‖p⁻¹ - W‖ ≤ 7200 * δ := by
  have hp : p ≠ 0 := by
    intro hp0
    rw [hp0, zero_sub, norm_neg] at hz
    have hm := mul_le_mul hW60 hz (norm_nonneg _) (by norm_num)
    rw [← norm_mul, mul_inv_cancel₀ hW, norm_one] at hm
    linarith
  have he : p⁻¹ - W = (p⁻¹ * W) * (W⁻¹ - p) := by
    field_simp [hp, hW]
  have htri : ‖p⁻¹‖ ≤ ‖p⁻¹ - W‖ + 60 := by
    calc
      ‖p⁻¹‖ = ‖p⁻¹ - W + W‖ := by rw [sub_add_cancel]
      _ ≤ ‖p⁻¹ - W‖ + ‖W‖ := norm_add_le _ _
      _ ≤ ‖p⁻¹ - W‖ + 60 := by linarith
  have hprod : ‖p⁻¹ - W‖ ≤
      ((‖p⁻¹ - W‖ + 60) * 60) * δ := by
    calc
      ‖p⁻¹ - W‖ = ‖(p⁻¹ * W) * (W⁻¹ - p)‖ :=
        congrArg norm he
      _ = ‖p⁻¹‖ * ‖W‖ * ‖p - W⁻¹‖ := by
        rw [norm_mul, norm_mul, norm_sub_rev]
      _ ≤ ((‖p⁻¹ - W‖ + 60) * 60) * δ :=
        mul_le_mul
          (mul_le_mul htri hW60 (norm_nonneg _) (by positivity))
          hz (norm_nonneg _) (by positivity)
  have hm := mul_le_mul_of_nonneg_left hδ' (norm_nonneg (p⁻¹ - W))
  nlinarith

-- A generic disk-to-coordinate-box transfer.
theorem contour_disk_box {s l h δ yl yh : ℝ} {z : ℂ}
    (hs : 2 ≤ s) (hs' : s ≤ 116)
    (hl : 0 ≤ l)
    (hu : l ≤ contourU s ∧ contourU s ≤ h)
    (hh : h ≤ 1 / 10 ^ 10)
    (hd : 0 ≤ δ) (hd' : δ ≤ 1 / 120)
    (hdx : 7200 * δ ≤ 0.0009)
    (hyl : yl + 7200 * δ ≤ (s / 2 - 0.0001) * (s * l))
    (hyh : (s / 2 + 0.0001) * (s * h / (1 - h)) +
      7200 * δ ≤ yh)
    (hz : ‖z - centerZ s‖ ≤ δ) :
    s / 2 - 0.001 ≤ ((z - Complex.I)⁻¹).re ∧
    ((z - Complex.I)⁻¹).re ≤ s / 2 + 0.001 ∧
    yl ≤ ((z - Complex.I)⁻¹).im ∧
    ((z - Complex.I)⁻¹).im ≤ yh ∧
    s / 2 - 0.001 ≤ (centerW s).re := by
  obtain ⟨hXl, hXu, hYl, hYu, hnorm⟩ :=
    stable_coordinate_box hs hs' hl hu.1 hu.2 hh
  change s / 2 - 0.0001 ≤ (centerW s).re at hXl
  change (centerW s).re ≤ s / 2 + 0.0001 at hXu
  change (s / 2 - 0.0001) * (s * l) ≤ (centerW s).im at hYl
  change (centerW s).im ≤
    (s / 2 + 0.0001) * (s * h / (1 - h)) at hYu
  change ‖centerW s‖ ≤ 60 at hnorm
  have hW : centerW s ≠ 0 := by
    intro hzero
    rw [hzero] at hXl
    simp at hXl
    linarith
  have hz' : ‖(z - Complex.I) - (centerW s)⁻¹‖ ≤ δ := by
    rw [sub_sub]
    exact hz
  have hclose := inverse_disk_bound hW hnorm hd hd' hz'
  have hre := (Complex.abs_re_le_norm
    ((z - Complex.I)⁻¹ - centerW s)).trans hclose
  have him := (Complex.abs_im_le_norm
    ((z - Complex.I)⁻¹ - centerW s)).trans hclose
  rw [Complex.sub_re, abs_le] at hre
  rw [Complex.sub_im, abs_le] at him
  obtain ⟨hr1, hr2⟩ := hre
  obtain ⟨hi1, hi2⟩ := him
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/- The following four exact rational certificates control the
   exponential summands on the two coordinate boxes. -/

set_option exponentiation.threshold 264 in
set_option maxHeartbeats 800000 in
theorem exp_four_left {x : ℝ} (hx : 57.999 ≤ x) :
    Real.exp (4 * (12 - x)) ≤ 1.235 / 10 ^ 80 := by
  apply exp_upper 1 264 (d := 0.005)
  · norm_num
    linarith [Real.log_two_lt_d9]
  · norm_num
  · positivity
  · norm_num

set_option exponentiation.threshold 326 in
set_option maxHeartbeats 800000 in
theorem exp_four_right {X x : ℝ}
    (hX : 57.999 ≤ X) (hx : x ≤ 58.001) :
    Real.exp (4 * (x - 2 * X)) ≤ 2 / 10 ^ 101 := by
  apply exp_upper 6 326 (d := 0)
  · norm_num
    linarith [Real.log_two_lt_d9]
  · norm_num
  · positivity
  · norm_num

set_option maxHeartbeats 800000 in
theorem exp_six_left {x : ℝ} (hx : 25.999 ≤ x) :
    Real.exp (6 * (12 - x)) ≤ 3.327 / 10 ^ 37 := by
  apply exp_upper 14 101 (d := -0.014)
  · norm_num
    linarith [Real.log_two_lt_d9]
  · norm_num
  · positivity
  · norm_num

set_option maxHeartbeats 800000 in
theorem exp_six_right {X x : ℝ}
    (hX : 25.999 ≤ X) (hx : x ≤ 26.001) :
    Real.exp (6 * (x - 2 * X)) ≤ 2 / 10 ^ 68 := by
  apply exp_upper 0 225 (d := 0)
  · norm_num
    linarith [Real.log_two_lt_d9]
  · norm_num
  · positivity
  · norm_num

-- A rational logarithm enclosure with no transcendental evaluation.
theorem loss_lower {x y l H : ℝ}
    (hx : 0 < x) (hx' : x ≤ H)
    (hl : 0 ≤ l) (hy : l ≤ y) :
    (1 - (1 + (l / H) ^ 2)⁻¹) / 2 ≤ loss x y := by
  have hH : 0 < H := lt_of_lt_of_le hx hx'
  have hratio : l / H ≤ y / x := by
    rw [div_le_div_iff₀ hH hx]
    exact (mul_le_mul_of_nonneg_left hx' hl).trans
      (mul_le_mul_of_nonneg_right hy hH.le)
  have hsq := pow_le_pow_left₀
    (show 0 ≤ l / H by positivity) hratio 2
  have hlog := Real.log_le_log
    (show 0 < 1 + (l / H) ^ 2 by positivity)
    (add_le_add_left hsq 1)
  have hinv := Real.one_sub_inv_le_log_of_pos
    (show 0 < 1 + (l / H) ^ 2 by positivity)
  unfold loss
  linarith

theorem barrier_upper {k X x y E₁ E₂ Y : ℝ}
    (hk : 0 ≤ k) (hy : 0 ≤ y) (hy' : y ≤ Y)
    (h1 : Real.exp (k * (12 - x)) ≤ E₁)
    (h2 : Real.exp (k * (x - 2 * X)) ≤ E₂) :
    barrier k X x y ≤ (E₁ + E₂) * (k * Y) := by
  have hs := Real.sin_le (mul_nonneg hk hy)
  have hsy := mul_le_mul_of_nonneg_left hy' hk
  have hsum := add_le_add h1 h2
  have hpos : 0 ≤ Real.exp (k * (12 - x)) +
      Real.exp (k * (x - 2 * X)) := by positivity
  have hY : 0 ≤ Y := hy.trans hy'
  unfold barrier
  calc
    _ ≤ (Real.exp (k * (12 - x)) + Real.exp (k * (x - 2 * X))) *
          (k * Y) :=
      mul_le_mul_of_nonneg_left (hs.trans hsy) hpos
    _ ≤ (E₁ + E₂) * (k * Y) :=
      mul_le_mul_of_nonneg_right hsum (mul_nonneg hk hY)

set_option maxHeartbeats 800000 in
theorem barrier_four_box {X x y : ℝ}
    (hX : 57.999 ≤ X)
    (hx : 57.999 ≤ x) (hx' : x ≤ 58.001)
    (hy : 4.94 / 10 ^ 76 ≤ y)
    (hy' : y ≤ 4.95 / 10 ^ 76) :
    barrier 4 X x y ≤ 2.45 / 10 ^ 155 ∧
    3.61 / 10 ^ 155 ≤ loss x y ∧
    signedBarrier 4 X x y ≤ -(10 * tiny 156) := by
  have hy0 : 0 ≤ y :=
    le_trans (by positivity : (0 : ℝ) ≤ 4.94 / 10 ^ 76) hy
  have hg := barrier_upper (by norm_num : (0 : ℝ) ≤ 4)
    hy0 hy' (exp_four_left hx) (exp_four_right hX hx')
  have hl := loss_lower (show 0 < x by linarith) hx'
    (by positivity : (0 : ℝ) ≤ 4.94 / 10 ^ 76) hy
  have hg' : barrier 4 X x y ≤ 2.45 / 10 ^ 155 :=
    hg.trans (by norm_num)
  have hl' : (3.61 : ℝ) / 10 ^ 155 ≤ loss x y :=
    le_trans (by norm_num) hl
  refine ⟨hg', hl', ?_⟩
  unfold signedBarrier
  calc
    _ ≤ 2.45 / 10 ^ 155 - 3.61 / 10 ^ 155 :=
      sub_le_sub hg' hl'
    _ ≤ -(10 * tiny 156) := by norm_num [tiny]

set_option maxHeartbeats 800000 in
theorem barrier_six_box {X x y : ℝ}
    (hX : 25.999 ≤ X)
    (hx : 25.999 ≤ x) (hx' : x ≤ 26.001)
    (hy : 4.53 / 10 ^ 33 ≤ y)
    (hy' : y ≤ 4.55 / 10 ^ 33) :
    barrier 6 X x y ≤ 9.1 / 10 ^ 69 ∧
    15.17 / 10 ^ 69 ≤ loss x y ∧
    signedBarrier 6 X x y ≤ -(6 * tiny 69) := by
  have hy0 : 0 ≤ y :=
    le_trans (by positivity : (0 : ℝ) ≤ 4.53 / 10 ^ 33) hy
  have hg := barrier_upper (by norm_num : (0 : ℝ) ≤ 6)
    hy0 hy' (exp_six_left hx) (exp_six_right hX hx')
  have hl := loss_lower (show 0 < x by linarith) hx'
    (by positivity : (0 : ℝ) ≤ 4.53 / 10 ^ 33) hy
  have hg' : barrier 6 X x y ≤ 9.1 / 10 ^ 69 :=
    hg.trans (by norm_num)
  have hl' : (15.17 : ℝ) / 10 ^ 69 ≤ loss x y :=
    le_trans (by norm_num) hl
  refine ⟨hg', hl', ?_⟩
  unfold signedBarrier
  calc
    _ ≤ 9.1 / 10 ^ 69 - 15.17 / 10 ^ 69 :=
      sub_le_sub hg' hl'
    _ ≤ -(6 * tiny 69) := by norm_num [tiny]

-- Closed-disk certificates at the actual contour centers.
set_option maxHeartbeats 1000000 in
theorem contour_disk_116 {z : ℂ}
    (hz : ‖z - centerZ 116‖ ≤ tiny 90) :
    signedBarrier 4 (centerW 116).re
      ((z - Complex.I)⁻¹).re ((z - Complex.I)⁻¹).im ≤
        -(10 * tiny 156) := by
  obtain ⟨hx, hx', hy, hy', hX⟩ :=
    contour_disk_box
      (s := 116) (δ := tiny 90)
      (l := 7.347 / 10 ^ 80) (h := 7.349 / 10 ^ 80)
      (yl := 4.94 / 10 ^ 76) (yh := 4.95 / 10 ^ 76)
      (by norm_num) (by norm_num) (by positivity)
      contourU_116 (by norm_num)
      (by unfold tiny; positivity)
      (by norm_num [tiny]) (by norm_num [tiny])
      (by norm_num [tiny]) (by norm_num [tiny]) hz
  exact (barrier_four_box
    (show 57.999 ≤ (centerW 116).re by linarith)
    (show 57.999 ≤ ((z - Complex.I)⁻¹).re by linarith)
    (show ((z - Complex.I)⁻¹).re ≤ 58.001 by linarith)
    hy hy').2.2

set_option maxHeartbeats 1000000 in
theorem contour_disk_52 {z : ℂ}
    (hz : ‖z - centerZ 52‖ ≤ tiny 41) :
    signedBarrier 6 (centerW 52).re
      ((z - Complex.I)⁻¹).re ((z - Complex.I)⁻¹).im ≤
        -(6 * tiny 69) := by
  obtain ⟨hx, hx', hy, hy', hX⟩ :=
    contour_disk_box
      (s := 52) (δ := tiny 41)
      (l := 3.358 / 10 ^ 36) (h := 3.36 / 10 ^ 36)
      (yl := 4.53 / 10 ^ 33) (yh := 4.55 / 10 ^ 33)
      (by norm_num) (by norm_num) (by positivity)
      contourU_52 (by norm_num)
      (by unfold tiny; positivity)
      (by norm_num [tiny]) (by norm_num [tiny])
      (by norm_num [tiny]) (by norm_num [tiny]) hz
  exact (barrier_six_box
    (show 25.999 ≤ (centerW 52).re by linarith)
    (show 25.999 ≤ ((z - Complex.I)⁻¹).re by linarith)
    (show ((z - Complex.I)⁻¹).re ≤ 26.001 by linarith)
    hy hy').2.2

/- Perturbation denominator estimates. -/

def deficit (s : ℝ) : ℝ :=
  1 - Real.tanh (Real.pi * s / 4) ^ 2

theorem deficit_identity (s : ℝ) :
    deficit s = 4 * contourU s / (1 + contourU s) ^ 2 := by
  have hu : 0 < contourU s := Real.exp_pos _
  have hp : 0 < 1 + contourU s := by positivity
  have ht : Real.tanh (Real.pi * s / 4) =
      (1 - contourU s) / (1 + contourU s) := by
    rw [stable_tanh]
    unfold contourU
    rw [show 2 * (Real.pi * s / 4) = s / 2 * Real.pi by ring]
  unfold deficit
  rw [ht]
  field_simp [hp.ne']; ring

theorem deficit_lower {s l h d : ℝ}
    (hd : 0 ≤ d)
    (hu : l ≤ contourU s ∧ contourU s ≤ h)
    (hc : d * (1 + h) ^ 2 ≤ 4 * l) :
    d ≤ deficit s := by
  have hu0 : 0 < contourU s := Real.exp_pos _
  have hsq := pow_le_pow_left₀
    (show 0 ≤ 1 + contourU s by positivity)
    (show 1 + contourU s ≤ 1 + h by linarith [hu.2]) 2
  rw [deficit_identity, le_div_iff₀ (by positivity)]
  calc
    d * (1 + contourU s) ^ 2 ≤ d * (1 + h) ^ 2 :=
      mul_le_mul_of_nonneg_left hsq hd
    _ ≤ 4 * l := hc
    _ ≤ 4 * contourU s := by linarith [hu.1]

theorem deficit_116 : tiny 80 ≤ deficit 116 := by
  exact deficit_lower (by unfold tiny; positivity)
    contourU_116 (by norm_num [tiny])

theorem deficit_52 : tiny 35 ≤ deficit 52 := by
  exact deficit_lower (by unfold tiny; positivity)
    contourU_52 (by norm_num [tiny])

-- E is an upper bound for the inverse detuning.
-- C is a global upper bound for A/(kappa*delta).
def PerturbationBounds (D δ E C : ℝ) : Prop :=
  2 / D * δ * E ^ 2 ≤ 1 / 2 ∧
  8 * (2 / D) * δ ≤ D ^ 4 ∧
  (2 / D) / ((Real.pi / 4) * δ) ≤ C

theorem perturbation_bounds_of_lower {D d δ E C : ℝ}
    (hd : 0 < d) (hD : d ≤ D) (hδ : 0 < δ) (hC : 0 ≤ C)
    (h1 : 2 / d * δ * E ^ 2 ≤ 1 / 2)
    (h2 : 8 * (2 / d) * δ ≤ d ^ 4)
    (h3 : 2 / d ≤ C * ((3 / 4) * δ)) :
    PerturbationBounds D δ E C := by
  have hD0 : 0 < D := hd.trans_le hD
  have hA : 2 / D ≤ 2 / d := by
    rw [div_le_div_iff₀ hD0 hd]
    linarith
  have hπ : (3 : ℝ) / 4 ≤ Real.pi / 4 := by
    linarith [Real.pi_gt_d2]
  unfold PerturbationBounds
  refine ⟨?_, ?_, ?_⟩
  · exact le_trans
      (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right hA hδ.le) (sq_nonneg E)) h1
  · calc
      8 * (2 / D) * δ ≤ 8 * (2 / d) * δ := by gcongr
      _ ≤ d ^ 4 := h2
      _ ≤ D ^ 4 := pow_le_pow_left₀ hd.le hD 4
  · have hpi : 0 < Real.pi := Real.pi_pos
    rw [div_le_iff₀ (by positivity : 0 < Real.pi / 4 * δ)]
    exact hA.trans (h3.trans
      (mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_right hπ hδ.le) hC))

set_option exponentiation.threshold 683 in
set_option maxHeartbeats 1000000 in
theorem perturbation_116 :
    PerturbationBounds (deficit 116) (tiny 600) (10 ^ 178) (10 ^ 683) := by
  apply perturbation_bounds_of_lower
    (d := tiny 80) (by unfold tiny; positivity)
    deficit_116 (by unfold tiny; positivity) (by positivity)
  · norm_num [tiny]
  · norm_num [tiny]
  · norm_num [tiny]

set_option maxHeartbeats 1000000 in
theorem perturbation_52 :
    PerturbationBounds (deficit 52) (tiny 200) (10 ^ 80) (10 ^ 236) := by
  apply perturbation_bounds_of_lower
    (d := tiny 35) (by unfold tiny; positivity)
    deficit_52 (by unfold tiny; positivity) (by positivity)
  · norm_num [tiny]
  · norm_num [tiny]
  · norm_num [tiny]

/- Near-zero logarithmic Gaussian loss.

   For 0 <= x <= 1/8 and u >= 1+x, use T = (1+x/3)^3.
   Then T-1-x >= x^2/3 and T <= 4/3.
   This gives the required quadratic loss without numerical calculus. -/

theorem gaussian_log_loss {x u : ℝ}
    (hx : 0 ≤ x) (hx' : x ≤ 1 / 8) (hu : 1 + x ≤ u) :
    x ^ 2 / 4 ≤ u - 1 - Real.log u := by
  let T := (1 + x / 3) ^ 3
  have hu0 : 0 < u := by linarith
  have hb : 0 < 1 + x / 3 := by linarith
  have hT : 0 < T := pow_pos hb _
  have hT1 : 1 + x + x ^ 2 / 3 ≤ T := by
    dsimp [T]
    nlinarith [pow_nonneg hx 3]
  have hT2 : T ≤ 4 / 3 := by
    have he := pow_le_pow_left₀ hb.le
      (show 1 + x / 3 ≤ (25 : ℝ) / 24 by linarith) 3
    dsimp [T]
    linarith
  have hT3 : 1 ≤ T := by
    linarith [sq_nonneg x]
  have hprod := mul_nonneg
    (sub_nonneg.mpr hu) (sub_nonneg.mpr hT3)
  have hsq := mul_le_mul_of_nonneg_left hT2 (sq_nonneg x)
  have hrat : u / T ≤ u - x - x ^ 2 / 4 := by
    rw [div_le_iff₀ hT]
    nlinarith
  have hlog1 := Real.log_le_sub_one_of_pos hb
  have hlog2 := Real.log_le_sub_one_of_pos (div_pos hu0 hT)
  rw [Real.log_div hu0.ne' hT.ne'] at hlog2
  have hlogT : Real.log T = 3 * Real.log (1 + x / 3) := by
    dsimp [T]
    rw [Real.log_pow]
    norm_num
  linarith

theorem gaussian_tau_rate {τ u : ℝ}
    (hτ : 0 ≤ τ) (hτ' : τ ≤ 1)
    (hu : 1 + τ / 8 ≤ u) :
    τ ^ 2 / 512 ≤ (u - 1 - Real.log u) / 2 := by
  have h := gaussian_log_loss
    (show 0 ≤ τ / 8 by positivity)
    (show τ / 8 ≤ 1 / 8 by linarith) hu
  nlinarith

theorem gaussian_dilation_lower {τ : ℝ}
    (hτ : 0 ≤ τ) (hτ' : τ ≤ 1) :
    1 + τ / 8 ≤
      Real.exp (τ / 2) * (1 - Real.pi ^ 2 * τ / 48) := by
  have hπ2 : Real.pi ^ 2 ≤ 12 := by
    have h := pow_le_pow_left₀ Real.pi_pos.le Real.pi_lt_d2.le 2
    linarith
  have hfac : 1 - τ / 4 ≤ 1 - Real.pi ^ 2 * τ / 48 := by
    nlinarith [mul_le_mul_of_nonneg_right hπ2 hτ]
  have he : 1 + τ / 2 ≤ Real.exp (τ / 2) := by
    linarith [Real.add_one_le_exp (τ / 2)]
  calc
    1 + τ / 8 ≤ (1 + τ / 2) * (1 - τ / 4) := by
      nlinarith [mul_nonneg hτ (sub_nonneg.mpr hτ')]
    _ ≤ Real.exp (τ / 2) * (1 - Real.pi ^ 2 * τ / 48) :=
      mul_le_mul he hfac (by linarith) (Real.exp_pos _).le

/- Explicit absorption chain.

   The five rates are the diagonal rate, the two exceptional interval
   rates, the near-zero Gaussian rate and the complementary tail rate. -/

def eta (τ : ℝ) : ℝ := τ ^ 2 / 4096

def regionRate (c0 h0 τ Q : ℝ) : ℝ :=
  min (τ / 4)
    (min (c0 - τ * Q / 2)
      (min (h0 - τ * Q / 2)
        (min (τ ^ 2 / 512) (τ ^ 2 / 8))))

theorem tiny_pos (j : ℕ) : 0 < tiny j := by
  unfold tiny
  positivity

theorem tiny_antitone {i j : ℕ} (h : i ≤ j) :
    tiny j ≤ tiny i := by
  unfold tiny
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) h

theorem tiny_le_one (j : ℕ) : tiny j ≤ 1 := by
  have h := tiny_antitone (Nat.zero_le j)
  simpa [tiny] using h

theorem tiny_add (i j : ℕ) :
    tiny (i + j) = tiny i * tiny j := by
  unfold tiny
  exact pow_add _ _ _

theorem tiny_cancel_decimal (i j : ℕ) :
    tiny (i + j) * (10 : ℝ) ^ j = tiny i := by
  rw [tiny_add, mul_assoc]
  have h : tiny j * (10 : ℝ) ^ j = 1 := by
    unfold tiny
    rw [← mul_pow]
    norm_num
  rw [h, mul_one]

theorem eta_pos {τ : ℝ} (hτ : 0 < τ) :
    0 < eta τ := by
  unfold eta
  positivity

theorem eta_decimal (k : ℕ) :
    eta (tiny k) = tiny (k * 2) / 4096 := by
  unfold eta tiny
  rw [pow_mul]

theorem eta_rate_identity (τ : ℝ) :
    8 * eta τ = τ ^ 2 / 512 := by
  unfold eta
  ring

-- The budget for K_n in the local disk estimate is exp(2*c0*n).
theorem absorb_barrier_prefactor {n c0 B K : ℝ}
    (hn : 0 ≤ n)
    (hB : B ≤ -(6 * c0))
    (hK : K ≤ Real.exp (2 * c0 * n)) :
    K * Real.exp (n / 2 * B) ≤ Real.exp (-c0 * n) := by
  calc
    K * Real.exp (n / 2 * B)
        ≤ Real.exp (2 * c0 * n) * Real.exp (n / 2 * B) :=
      mul_le_mul_of_nonneg_right hK (Real.exp_pos _).le
    _ = Real.exp (2 * c0 * n + n / 2 * B) :=
      (Real.exp_add _ _).symm
    _ ≤ Real.exp (-c0 * n) := by
      apply Real.exp_le_exp.mpr
      nlinarith [mul_le_mul_of_nonneg_left hB hn]

theorem region_rate_lower {c0 h0 τ Q : ℝ}
    (hτ : 0 ≤ τ) (hτ1 : τ ≤ 1)
    (hτc : τ ≤ c0) (hch : c0 ≤ h0)
    (hQ : τ * Q ≤ c0) :
    8 * eta τ ≤ regionRate c0 h0 τ Q := by
  have hτ2 : τ ^ 2 ≤ τ := by
    nlinarith [mul_nonneg hτ (sub_nonneg.mpr hτ1)]
  rw [eta_rate_identity]
  unfold regionRate
  refine le_min ?_ (le_min ?_ (le_min ?_ (le_min ?_ ?_)))
  · linarith
  · linarith
  · linarith
  · exact le_rfl
  · linarith [sq_nonneg τ]

-- A bound for each regional exponential at arbitrary nonnegative n.
theorem regional_exponential_bound {n τ r : ℝ}
    (hn : 0 ≤ n) (hr : 8 * eta τ ≤ r) :
    Real.exp (-r * n) ≤ Real.exp (-(8 * eta τ) * n) := by
  apply Real.exp_le_exp.mpr
  nlinarith [mul_le_mul_of_nonneg_right hr hn]

-- K includes all five regional prefactors and their finite sum.
theorem absorb_region_prefactor {n τ r K : ℝ}
    (hn : 0 ≤ n) (hr : 8 * eta τ ≤ r)
    (hK : K ≤ Real.exp (7 * eta τ * n)) :
    K * Real.exp (-r * n) ≤ Real.exp (-eta τ * n) := by
  calc
    K * Real.exp (-r * n)
        ≤ Real.exp (7 * eta τ * n) * Real.exp (-r * n) :=
      mul_le_mul_of_nonneg_right hK (Real.exp_pos _).le
    _ = Real.exp (7 * eta τ * n + -r * n) :=
      (Real.exp_add _ _).symm
    _ ≤ Real.exp (-eta τ * n) := by
      apply Real.exp_le_exp.mpr
      nlinarith [mul_le_mul_of_nonneg_right hr hn]

-- The second prefactor L can include the polynomial and LP errors.
theorem absorb_final_prefactor {n τ c L : ℝ}
    (hn : 0 ≤ n) (hc : 2 * c ≤ eta τ)
    (hL : L ≤ Real.exp (eta τ * n / 2)) :
    L * Real.exp (-eta τ * n) ≤ Real.exp (-c * n) := by
  calc
    L * Real.exp (-eta τ * n)
        ≤ Real.exp (eta τ * n / 2) * Real.exp (-eta τ * n) :=
      mul_le_mul_of_nonneg_right hL (Real.exp_pos _).le
    _ = Real.exp (eta τ * n / 2 + -eta τ * n) :=
      (Real.exp_add _ _).symm
    _ ≤ Real.exp (-c * n) := by
      apply Real.exp_le_exp.mpr
      nlinarith [mul_le_mul_of_nonneg_right hc hn]

-- Avoid expanding several thousand decimal digits in the kernel.
theorem explicit_c_below_eta (k j : ℕ)
    (hj : 2 * tiny j < 1 / 4096) :
    2 * tiny (k * 2 + j) < eta (tiny k) := by
  rw [eta_decimal, tiny_add]
  have hm := mul_lt_mul_of_pos_left hj (tiny_pos (k * 2))
  linarith

theorem t07_perturbation_absorption {Q : ℝ}
    (hQ : Q ≤ (10 : ℝ) ^ 683) :
    tiny 2000 * Q ≤ tiny 1317 ∧
    tiny 2000 * Q ≤ tiny 156 ∧
    tiny 156 ≤ tiny 94 := by
  have h1 : tiny 2000 * Q ≤ tiny 1317 := by
    calc
      tiny 2000 * Q ≤ tiny 2000 * (10 : ℝ) ^ 683 :=
        mul_le_mul_of_nonneg_left hQ (tiny_pos _).le
      _ = tiny 1317 := tiny_cancel_decimal 1317 683
  exact ⟨h1, h1.trans (tiny_antitone (by norm_num)),
    tiny_antitone (by norm_num)⟩

theorem t15_perturbation_absorption {Q : ℝ}
    (hQ : Q ≤ (10 : ℝ) ^ 236) :
    tiny 650 * Q ≤ tiny 414 ∧
    tiny 650 * Q ≤ tiny 69 ∧
    tiny 69 ≤ tiny 44 := by
  have h1 : tiny 650 * Q ≤ tiny 414 := by
    calc
      tiny 650 * Q ≤ tiny 650 * (10 : ℝ) ^ 236 :=
        mul_le_mul_of_nonneg_left hQ (tiny_pos _).le
      _ = tiny 414 := tiny_cancel_decimal 414 236
  exact ⟨h1, h1.trans (tiny_antitone (by norm_num)),
    tiny_antitone (by norm_num)⟩

theorem t07_eta_certificate {Q : ℝ}
    (hQ : Q ≤ (10 : ℝ) ^ 683) :
    8 * eta (tiny 2000) ≤
      regionRate (tiny 156) (tiny 94) (tiny 2000) Q ∧
    2 * tiny 4006 < eta (tiny 2000) ∧
    eta (tiny 2000) = tiny 4000 / 4096 := by
  obtain ⟨_, hQ0, hch⟩ := t07_perturbation_absorption hQ
  refine ⟨region_rate_lower (tiny_pos _).le (tiny_le_one _)
    (tiny_antitone (by norm_num)) hch hQ0, ?_, ?_⟩
  · exact explicit_c_below_eta 2000 6 (by norm_num [tiny])
  · exact eta_decimal 2000

theorem t15_eta_certificate {Q : ℝ}
    (hQ : Q ≤ (10 : ℝ) ^ 236) :
    8 * eta (tiny 650) ≤
      regionRate (tiny 69) (tiny 44) (tiny 650) Q ∧
    2 * tiny 1304 < eta (tiny 650) ∧
    eta (tiny 650) = tiny 1300 / 4096 := by
  obtain ⟨_, hQ0, hch⟩ := t15_perturbation_absorption hQ
  refine ⟨region_rate_lower (tiny_pos _).le (tiny_le_one _)
    (tiny_antitone (by norm_num)) hch hQ0, ?_, ?_⟩
  · exact explicit_c_below_eta 650 4 (by norm_num [tiny])
  · exact eta_decimal 650

-- Complete scalar absorption, including the final comparison quantity.
theorem absorption_chain {n τ c r K L W Δ : ℝ}
    (hn : 0 ≤ n) (hΔ : 0 ≤ Δ) (hL0 : 0 ≤ L)
    (hr : 8 * eta τ ≤ r)
    (hc : 2 * c ≤ eta τ)
    (hK : K ≤ Real.exp (7 * eta τ * n))
    (hL : L ≤ Real.exp (eta τ * n / 2))
    (hW : W ≤ L * (K * Real.exp (-r * n)) * Δ) :
    W ≤ Real.exp (-c * n) * Δ := by
  have h1 := absorb_region_prefactor hn hr hK
  have h2 := absorb_final_prefactor hn hc hL
  calc
    W ≤ L * (K * Real.exp (-r * n)) * Δ := hW
    _ ≤ L * Real.exp (-eta τ * n) * Δ :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left h1 hL0) hΔ
    _ ≤ Real.exp (-c * n) * Δ :=
      mul_le_mul_of_nonneg_right h2 hΔ

-- T07 baseline c = 10^(-4006).
theorem route2_baseline {n Q K L W Δ : ℝ}
    (hn : 0 ≤ n) (hΔ : 0 ≤ Δ) (hL0 : 0 ≤ L)
    (hQ : Q ≤ (10 : ℝ) ^ 683)
    (hK : K ≤ Real.exp (7 * eta (tiny 2000) * n))
    (hL : L ≤ Real.exp (eta (tiny 2000) * n / 2))
    (hW : W ≤ L * (K *
      Real.exp (-(regionRate (tiny 156) (tiny 94)
        (tiny 2000) Q) * n)) * Δ) :
    W ≤ Real.exp (-tiny 4006 * n) * Δ := by
  obtain ⟨hr, hc, _⟩ := t07_eta_certificate hQ
  exact absorption_chain hn hΔ hL0 hr hc.le hK hL hW

-- T15 improved c = 10^(-1304).
theorem route2_improved {n Q K L W Δ : ℝ}
    (hn : 0 ≤ n) (hΔ : 0 ≤ Δ) (hL0 : 0 ≤ L)
    (hQ : Q ≤ (10 : ℝ) ^ 236)
    (hK : K ≤ Real.exp (7 * eta (tiny 650) * n))
    (hL : L ≤ Real.exp (eta (tiny 650) * n / 2))
    (hW : W ≤ L * (K *
      Real.exp (-(regionRate (tiny 69) (tiny 44)
        (tiny 650) Q) * n)) * Δ) :
    W ≤ Real.exp (-tiny 1304 * n) * Δ := by
  obtain ⟨hr, hc, _⟩ := t15_eta_certificate hQ
  exact absorption_chain hn hΔ hL0 hr hc.le hK hL hW

end Complex22Barrier
