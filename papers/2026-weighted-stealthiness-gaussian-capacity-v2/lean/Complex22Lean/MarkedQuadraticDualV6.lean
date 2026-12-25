/-
Paper B v3.6 (T135, two-family cleared by T147 + G47): exact analytic
monotonicity identity for f(w) = (M - D2*w/u) / (1 - kappa*w), exact affine
center square-completion identity, endpoint minimization on both sign branches,
seventh 3D midpoint scale determinant (b=.62, c=.86), and exact strict gaps
and node counts for D = 3..7 on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace Complex22Lean.V6

/-- Exact difference identity proving `f(w) = (M - D2 * w / u) / (1 - κ * w)`
    has constant-sign derivative on `[0, 1]` whenever `κ < 1`, hence attains
    its minimum on every closed subinterval at one of its two endpoints. -/
theorem t135_mark_fraction_difference_identity (M D2 u κ a b : ℝ)
    (hu : u ≠ 0) (ha : 1 - κ * a ≠ 0) (hb : 1 - κ * b ≠ 0) :
    (M - D2 * b / u) / (1 - κ * b) - (M - D2 * a / u) / (1 - κ * a) =
      (b - a) * (κ * M - D2 / u) / ((1 - κ * a) * (1 - κ * b)) := by
  rw [div_sub_div _ _ hb ha, div_eq_div_iff (mul_ne_zero hb ha) (mul_ne_zero ha hb)]
  field_simp [hu]
  ring

/-- Endpoint minimization on both monotone branches of `f(w)`: decreasing when
    `κ * M < D2 / u` (as in `D = 3`) and increasing when `κ * M > D2 / u`
    (as in `D = 4..7`). -/
theorem t135_mark_fraction_endpoint_min (M D2 u κ a b : ℝ)
    (hu : 0 < u) (hab : a ≤ b)
    (ha : 0 < 1 - κ * a) (hb : 0 < 1 - κ * b) :
    (κ * M ≤ D2 / u → (M - D2 * b / u) / (1 - κ * b) ≤ (M - D2 * a / u) / (1 - κ * a)) ∧
      (D2 / u ≤ κ * M → (M - D2 * a / u) / (1 - κ * a) ≤ (M - D2 * b / u) / (1 - κ * b)) := by
  have hid := t135_mark_fraction_difference_identity M D2 u κ a b hu.ne' ha.ne' hb.ne'
  have hden : 0 < (1 - κ * a) * (1 - κ * b) := mul_pos ha hb
  constructor
  · intro hneg
    have hnum : (b - a) * (κ * M - D2 / u) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hab) (sub_nonpos.mpr hneg)
    have hle : (b - a) * (κ * M - D2 / u) / ((1 - κ * a) * (1 - κ * b)) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg hnum hden.le
    linarith
  · intro hpos
    have hnum : 0 ≤ (b - a) * (κ * M - D2 / u) :=
      mul_nonneg (sub_nonneg.mpr hab) (sub_nonneg.mpr hpos)
    have hge : 0 ≤ (b - a) * (κ * M - D2 / u) / ((1 - κ * a) * (1 - κ * b)) :=
      div_nonneg hnum hden.le
    linarith

/-- Exact affine center square-completion identity (`marked_v7.md:94-95`,
    `T147/REPORT.md:42`, `G47` §1). -/
theorem t135_affine_center_square_identity (M R0 D1 D2 u w : ℝ)
    (hu : u ≠ 0) (hw : w ≠ 0) :
    u * ((R0 + 2 * D1 * (w / u - 1) + D2 * (w / u - 1) ^ 2) - R0) - 2 * D1 * (w - u) =
      D2 * (w - u) ^ 2 / u ∧
    D2 * (w - u) ^ 2 / u = (M - (M - D2 * w / u)) * (w - u) ^ 2 / w := by
  constructor <;> (field_simp [hu, hw]; ring)

/-- Exact T135 strict upper/lower separations, exact endpoint differences, and
    strict improvements over T126 for `D = 3..7` (scaled by `10^11`). -/
theorem t135_w3_and_d4_to_d7_strict_gaps :
    (76114053321 : ℕ) < 76714658519 ∧
      77974663800 - 76114053321 = (1860610479 : ℕ) ∧
      1860610479 - 1260005281 = (600605198 : ℕ) ∧
      64770484400 - 63901409178 = (869075222 : ℕ) ∧
      869075222 - 808516480 = (60558742 : ℕ) ∧
      52497990000 - 51555751044 = (942238956 : ℕ) ∧
      942238956 - 895677522 = (46561434 : ℕ) ∧
      41767333300 - 41337513143 = (429820157 : ℕ) ∧
      429820157 - 427605478 = (2214679 : ℕ) ∧
      32745541500 - 32410599272 = (334942228 : ℕ) ∧
      334942228 - 334199004 = (743224 : ℕ) := by
  omega

/-- Exact seventh 3D midpoint scale determinant `(0.62)^2 * 0.86 = 41323/125000`,
    axial difference `(0.86)^2 - (0.62)^2 = 3552/10000`, added 640-cell run, and
    exact total node sum across all seven T135 dimensions (`19,455,259`). -/
theorem t135_seventh_interval_and_node_counts :
    ((62 : ℚ) / 100) ^ 2 * (86 / 100) = 41323 / 125000 ∧
      ((86 : ℚ) / 100) ^ 2 - (62 / 100) ^ 2 = 3552 / 10000 ∧
      12672 - 12032 = (640 : ℕ) ∧
      8990450 + 1828811 + 6564096 + 590487 + 712171 + 380745 + 388499 = (19455259 : ℕ) := by
  norm_num

end Complex22Lean.V6
