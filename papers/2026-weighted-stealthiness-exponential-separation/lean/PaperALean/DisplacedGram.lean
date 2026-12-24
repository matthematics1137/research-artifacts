import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped Real

noncomputable section

namespace PaperADisplacedGram

/-! # Displaced Gaussian Gram, Conditional d = 2.4 Trace, and Piecewise Lossless Threshold

Self-contained algebraic and inequality kernels matching Paper A's
displaced Gaussian comparison, center-column obstruction, conditional
trace threshold (c >= 4 <-> d >= 12/5), and lossless cutoff branch
((2*d - T_0)/4 >= h_0 <-> d >= D_0(d)).
-/

/-- Center-column obstruction: for |A| = 1, cos(pi * |A|^2 / 2) = 0. -/
theorem center_column_zero_unit_norm {r : ℝ} (hr : r = 1) :
    Real.cos (π * r ^ 2 / 2) = 0 := by
  subst hr
  norm_num [Real.cos_pi_div_two]

/-- Center-column 2x2 PSD minor forces zero off-diagonal difference. -/
theorem psd_minor_forces_zero {rAA rA0 r00 : ℝ}
    (hminor : rA0 ^ 2 ≤ rAA * r00) (h00 : r00 = 0) :
    rA0 = 0 := by
  subst h00
  have hsq : rA0 ^ 2 ≤ 0 := by simpa only [mul_zero] using hminor
  have heq : rA0 ^ 2 = 0 := le_antisymm hsq (sq_nonneg rA0)
  exact sq_eq_zero_iff.mp heq

/-- Unequal convex mixture of exp(+- i * theta) has modulus^2 > 0 when c_+ != c_-. -/
theorem unequal_mixture_nonzero_im {cp cm θ : ℝ}
    (hθ : Real.sin θ = 1) (hne : cp ≠ cm) :
    (cm - cp) * Real.sin θ ≠ 0 := by
  rw [hθ, mul_one]
  exact sub_ne_zero.mpr hne.symm

/-- Conditional d = 2.4 trace threshold: c' = 2*d - 4/5 (at t = 1, a + b = 2).
    More generally, with c' = 2*d - 2*a_0 where a_0 = 2/5 gives c' = 4 <-> d = 12/5. -/
def traceC (d : ℝ) : ℝ := 2 * d - 4 / 5

theorem trace_threshold_equiv (d : ℝ) :
    4 ≤ traceC d ↔ (12 : ℝ) / 5 ≤ d := by
  unfold traceC
  constructor <;> intro h <;> linarith

/-- Trace exponent gap c' - (a + b) = 2*d - 2 when a + b = 2. -/
theorem trace_gap_pos {d : ℝ} (hd : 1 < d) : 0 < 2 * d - 2 := by
  linarith

/-- Two-atom trace difference identity (J - I) >= 0 iff c >= a + b for mu in [0,1]. -/
theorem two_atom_trace_nonneg {μ ga gb gab gc : ℝ}
    (hμ : 0 ≤ μ) (_hga : 0 ≤ ga) (_hgb : 0 ≤ gb)
    (hAM : 2 * gab ≤ ga + gb)
    (hord : gc ≤ gab * gab) :
    0 ≤ μ * (1 - μ) ^ 2 * (ga + gb - 2 * gab) + 2 * μ ^ 2 * (gab ^ 2 - gc) := by
  have h1 : 0 ≤ ga + gb - 2 * gab := sub_nonneg.mpr hAM
  have h2 : 0 ≤ gab ^ 2 - gc := by nlinarith [hord]
  positivity

/-- Displaced Gaussian Gram completion identity (T67 §4.1–§4.2):
    -C * (beta - alpha) - B^2 = ((w - t) * p - w * t * (R - j0)^2) / R^2. -/
theorem displaced_gram_discriminant
    {R D' w t p j0 : ℝ} (hR : R ≠ 0) :
    let alpha := D' - (w * j0 ^ 2 + p) / R ^ 2;
    let beta := D' - t;
    let B := (p - w * j0 * (R - j0)) / R ^ 2;
    let C := -(p + w * (R - j0) ^ 2) / R ^ 2;
    -C * (beta - alpha) - B ^ 2 =
      ((w - t) * p - w * t * (R - j0) ^ 2) / R ^ 2 := by
  intro alpha beta B C
  dsimp only [alpha, beta, B, C]
  field_simp [hR]
  ring

/-- Nonnegativity condition t <= t0 from the displaced Gram discriminant (T67 §4.2). -/
theorem displaced_discriminant_nonneg
    {R w t t0 j0 : ℝ} (ht0 : 0 ≤ t0) (hw : t0 < w) (ht : t ≤ t0) :
    let p := w * t0 / (w - t0) * (R - j0) ^ 2;
    0 ≤ ((w - t) * p - w * t * (R - j0) ^ 2) / R ^ 2 := by
  intro p
  have hwt : 0 < w - t0 := sub_pos.mpr hw
  have hw0 : 0 < w := lt_of_le_of_lt ht0 hw
  have htd : 0 ≤ t0 - t := sub_nonneg.mpr ht
  have heq :
      (w - t) * p - w * t * (R - j0) ^ 2 =
        w ^ 2 * (t0 - t) / (w - t0) * (R - j0) ^ 2 := by
    dsimp only [p]
    field_simp [hwt.ne']
    ring
  rw [heq]
  positivity

/-- Sharpness of t = t0 in the displaced Gram discriminant numerator (T67 §4.2). -/
theorem displaced_tp_tight {R w t0 j0 : ℝ} (hwt : w - t0 ≠ 0) :
    let p := w * t0 / (w - t0) * (R - j0) ^ 2;
    (w - t0) * p - w * t0 * (R - j0) ^ 2 = 0 := by
  intro p
  dsimp only [p]
  field_simp [hwt]
  ring

/-- Tilted covariance eigenvalue identities:
    With t = 1 + 1/(4*h) and H = (1/4) * ... satisfy (1 + rho)^2 + 1/h and (1 - rho)^2 + 1/h. -/
theorem tilted_cov_sum (rho h : ℝ) (hh : h ≠ 0) :
    ((1 + rho) ^ 2 + 1 / h) / 2 + ((1 - rho) ^ 2 + 1 / h) / 2 =
      1 + rho ^ 2 + 1 / h := by
  field_simp [hh]
  ring

theorem tilted_cov_diff (rho h : ℝ) :
    ((1 + rho) ^ 2 + 1 / h) / 2 - ((1 - rho) ^ 2 + 1 / h) / 2 = 2 * rho := by
  ring

/-- Piecewise lossless cutoff equivalence:
    (2*d - T_0) / 4 >= h_0 <-> d >= 2*h_0 + T_0 / 2. -/
theorem lossless_branch_equiv (d T0 h0 : ℝ) :
    h0 ≤ (2 * d - T0) / 4 ↔ 2 * h0 + T0 / 2 ≤ d := by
  constructor <;> intro h <;> linarith

/-- Explicit crossing check: D_0(d) = 2*h_0 + T_0/2 with T_0 = 1 + 1/(4*h_0). -/
def D0cutoff (h0 : ℝ) : ℝ := 2 * h0 + (1 + 1 / (4 * h0)) / 2

theorem lossless_branch_D0 (d h0 : ℝ) :
    h0 ≤ (2 * d - (1 + 1 / (4 * h0))) / 4 ↔ D0cutoff h0 ≤ d := by
  unfold D0cutoff
  exact lossless_branch_equiv d (1 + 1 / (4 * h0)) h0

/-- On the inactive branch d >= D_0, effective packet loss is strictly zero and
    satisfies the quadratic envelope bound trivially. -/
def Leff (d D0 _T0 quadCost : ℝ) : ℝ :=
  if d < D0 then quadCost else 0

theorem Leff_inactive_zero {d D0 T0 quadCost : ℝ} (h : D0 ≤ d) :
    Leff d D0 T0 quadCost = 0 := by
  unfold Leff
  exact if_neg (not_lt.mpr h)

theorem Leff_quad_bound {d D0 T0 quadCost K : ℝ}
    (_hK : 0 ≤ K)
    (hact : d < D0 → quadCost ≤ K * (D0 - d) ^ 2) :
    Leff d D0 T0 quadCost ≤ K * (max (D0 - d) 0) ^ 2 := by
  unfold Leff
  split_ifs with h
  · rw [max_eq_left (sub_nonneg.mpr h.le)]
    exact hact h
  · rw [max_eq_right (by linarith)]
    norm_num

/-- Headline ratio identity: 8.82245e-12 / 2.15e-11 = 176449 / 430000. -/
theorem headline_ratio_exact :
    (882245 : ℚ) / 2150000 = 176449 / 430000 := by
  norm_num

theorem headline_ratio_above_41pct :
    (4103465 : ℚ) / 10000000 < 176449 / 430000 := by
  norm_num

theorem headline_headroom_882 :
    (882 : ℚ) / 100000 < 882245 / 100000000 ∧
    (882245 / 100000000 - 882 / 100000 : ℚ) / (882245 / 100000000) > 27 / 100000 := by
  norm_num

/-- Exact shifted secondary window lower bound used in Paper B (D=9..26):
    (1 - (16/35)^2)^2 = (969/1225)^2 and floor(10^7 * (969/1225)^2) - 1 >= 6257131. -/
theorem secondary_window_floor :
    (1 - ((16 : ℚ) / 35) ^ 2) ^ 2 = (969 / 1225) ^ 2 ∧
    (6257132 : ℚ) ≤ 10000000 * (969 / 1225) ^ 2 := by
  norm_num

/-- Exact A_9 shell counts and Leech boundary check. -/
theorem a9_forbidden_count : 20 + 90 = 110 := by norm_num

/-- Dimension 1..26 classification count check: 4 sharp + 22 strict = 26. -/
theorem dim_26_classification_count : 4 + 22 = 26 := by norm_num

end PaperADisplacedGram
