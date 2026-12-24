import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped Real

noncomputable section

namespace PaperAAbelCurvedSlit

/-! # Radial Packet Completions, Curved-Slit Crossing Identities, and Scalar Curvature Optimality

Self-contained algebraic and inequality kernels matching the Phase B upgrades
(T71/T80/T83): radial packet width identities, curved-slit quadratic crossing
identities, narrow-factor two-atom counterexample threshold, exact completion
of squares for the matched scalar-packet curvature minimum, and headline ratio checks.
-/

/-- Radial packet product identity: (ell / r) * (r * ell) = ell^2. -/
theorem radial_packet_prod {r ell : ℝ} (hr : r ≠ 0) :
    (ell / r) * (r * ell) = ell ^ 2 := by
  field_simp [hr]

/-- Radial packet sum identity for F width: (F0 + x) + w = 1 / (r * a0). -/
theorem radial_packet_sum_F {r d ell a0 x : ℝ} (hr : r ≠ 0) (ha0 : a0 ≠ 0)
    (hsum : ell + d = 1 / a0) :
    let F0 := ell / r;
    let w := d / r - x;
    (F0 + x) + w = 1 / (r * a0) := by
  intro F0 w
  dsimp only [F0, w]
  calc
    ell / r + x + (d / r - x) = (ell + d) / r := by ring
    _ = (1 / a0) / r := by rw [hsum]
    _ = 1 / (r * a0) := by field_simp [hr, ha0]

/-- Radial packet sum identity for H width: f0 - j * r * x + w * j^2 = r / a0. -/
theorem radial_packet_sum_H {r d ell a0 x w j : ℝ}
    (hr : r ≠ 0) (hw : w = d / r - x) (hj : w * j = d)
    (hsum : ell + d = 1 / a0) :
    let f0 := r * ell;
    f0 - j * r * x + w * j ^ 2 = r / a0 := by
  intro f0
  dsimp only [f0]
  have hrx : r * x = d - r * w := by
    have : r * w = d - r * x := by
      rw [hw]
      field_simp [hr]
    linarith
  have he : r * ell - j * r * x + w * j ^ 2 = r * (ell + d) := by
    calc
      r * ell - j * r * x + w * j ^ 2
          = r * ell - j * (r * x) + (w * j) * j := by ring
      _ = r * ell - j * (d - r * w) + (w * j) * j := by rw [hrx]
      _ = r * ell - j * d + j * (r * w) + d * j := by rw [hj]; ring
      _ = r * ell + r * (w * j) := by ring
      _ = r * (ell + d) := by rw [hj]; ring
  rw [he, hsum]
  ring

/-- Curved-slit quadratic crossing identity:
    |z + i|^2 = (rho - 1)^2 + rho * |z/rho + i|^2 for x^2 + y^2 = rho^2. -/
theorem curved_slit_modulus_sq {x y ρ : ℝ} (hρ : ρ ≠ 0)
    (hnorm : x ^ 2 + y ^ 2 = ρ ^ 2) :
    x ^ 2 + (y + 1) ^ 2 =
      (ρ - 1) ^ 2 + ρ * ((x / ρ) ^ 2 + (y / ρ + 1) ^ 2) := by
  have hunit : (x / ρ) ^ 2 + (y / ρ) ^ 2 = 1 := by
    field_simp [hρ]
    exact hnorm
  calc
    x ^ 2 + (y + 1) ^ 2 = (x ^ 2 + y ^ 2) + 2 * y + 1 := by ring
    _ = ρ ^ 2 + 2 * y + 1 := by rw [hnorm]
    _ = (ρ - 1) ^ 2 + ρ * (1 + 2 * (y / ρ) + 1) := by field_simp [hρ]; ring
    _ = (ρ - 1) ^ 2 + ρ * (((x / ρ) ^ 2 + (y / ρ) ^ 2) + 2 * (y / ρ) + 1) := by rw [hunit]
    _ = (ρ - 1) ^ 2 + ρ * ((x / ρ) ^ 2 + (y / ρ + 1) ^ 2) := by ring

/-- Exact identity cosh(log rho) - 1 = (rho - 1)^2 / (2 * rho) for rho > 0. -/
theorem cosh_log_sub_one {ρ : ℝ} (hρ : 0 < ρ) :
    Real.cosh (Real.log ρ) - 1 = (ρ - 1) ^ 2 / (2 * ρ) := by
  rw [Real.cosh_eq, Real.exp_neg, Real.exp_log hρ]
  field_simp [hρ.ne']
  ring

/-- Nonnegativity of cosh(log rho) - 1 for rho > 0. -/
theorem cosh_log_sub_one_nonneg {ρ : ℝ} (hρ : 0 < ρ) :
    0 ≤ Real.cosh (Real.log ρ) - 1 := by
  rw [cosh_log_sub_one hρ]
  positivity

/-- Two-atom narrow-factor counterexample at g = 1/4: threshold value equals 1 at t = 5/32. -/
theorem two_atom_quarter_eq_one :
    (1 + (1 : ℚ) / 4 + 2 * (5 / 32)) / (1 + 1 / 4) ^ 2 = 1 := by
  norm_num

/-- Two-atom narrow-factor counterexample at g = 1/4: strictly exceeds 1 whenever t > 5/32. -/
theorem two_atom_quarter_gt_one {t : ℝ} (ht : (5 : ℝ) / 32 < t) :
    1 < (1 + (1 : ℝ) / 4 + 2 * t) / (1 + (1 : ℝ) / 4) ^ 2 := by
  norm_num
  linarith

/-- Exact completion-of-squares identity for the matched scalar-packet curvature quadratic. -/
theorem curvature_completion_eq
    {A B h v X T a y c : ℝ} (hA : A ≠ 0) (hB : B ≠ 0) (hh : h ≠ 0) (hv : v ≠ 0) :
    let Dc := v ^ 2 + X ^ 2 / A + T ^ 2 / B + 1 / (4 * h);
    let r := 1 - X * a - T * y - c / 2;
    Dc ≠ 0 →
      (A * a ^ 2 + B * y ^ 2 + h * c ^ 2 + r ^ 2 / v ^ 2) - 1 / Dc =
        A * (a - X / (A * Dc)) ^ 2 +
        B * (y - T / (B * Dc)) ^ 2 +
        h * (c - 1 / (2 * h * Dc)) ^ 2 +
        (r - v ^ 2 / Dc) ^ 2 / v ^ 2 := by
  intro Dc r hDc
  dsimp only [r]
  have hDc_def : v ^ 2 + X ^ 2 / A + T ^ 2 / B + 1 / (4 * h) = Dc := rfl
  have hsum_sq :
      X ^ 2 / A + T ^ 2 / B + 1 / (4 * h) + v ^ 2 = Dc := by
    linarith only [hDc_def]
  have hr_lin :
      X * a + T * y + c / 2 + (1 - X * a - T * y - c / 2) = 1 := by
    ring
  symm
  calc
    A * (a - X / (A * Dc)) ^ 2 +
        B * (y - T / (B * Dc)) ^ 2 +
        h * (c - 1 / (2 * h * Dc)) ^ 2 +
        ((1 - X * a - T * y - c / 2) - v ^ 2 / Dc) ^ 2 / v ^ 2
        = (A * a ^ 2 + B * y ^ 2 + h * c ^ 2 + (1 - X * a - T * y - c / 2) ^ 2 / v ^ 2) -
          (2 / Dc) * (X * a + T * y + c / 2 + (1 - X * a - T * y - c / 2)) +
          (1 / Dc ^ 2) * (X ^ 2 / A + T ^ 2 / B + 1 / (4 * h) + v ^ 2) := by
          field_simp [hA, hB, hh, hv, hDc]
          ring
    _ = (A * a ^ 2 + B * y ^ 2 + h * c ^ 2 + (1 - X * a - T * y - c / 2) ^ 2 / v ^ 2) -
          2 / Dc + 1 / Dc := by
          rw [hr_lin, hsum_sq]
          field_simp [hDc]
    _ = (A * a ^ 2 + B * y ^ 2 + h * c ^ 2 + (1 - X * a - T * y - c / 2) ^ 2 / v ^ 2) -
          1 / Dc := by
          ring

/-- Lower bound 1 / Dc for the matched scalar-packet curvature quadratic (T83). -/
theorem curvature_completion_lower
    {A B h v X T a y c : ℝ} (hA : 0 < A) (hB : 0 < B) (hh : 0 < h) (hv : 0 < v) :
    let Dc := v ^ 2 + X ^ 2 / A + T ^ 2 / B + 1 / (4 * h);
    1 / Dc ≤ A * a ^ 2 + B * y ^ 2 + h * c ^ 2 + (1 - X * a - T * y - c / 2) ^ 2 / v ^ 2 := by
  intro Dc
  have hDc_pos : 0 < Dc := by dsimp only [Dc]; positivity
  have hid := curvature_completion_eq (A := A) (B := B) (h := h) (v := v)
    (X := X) (T := T) (a := a) (y := y) (c := c) hA.ne' hB.ne' hh.ne' hv.ne' hDc_pos.ne'
  have hnn : 0 ≤ A * (a - X / (A * Dc)) ^ 2 +
      B * (y - T / (B * Dc)) ^ 2 +
      h * (c - 1 / (2 * h * Dc)) ^ 2 +
      (1 - X * a - T * y - c / 2 - v ^ 2 / Dc) ^ 2 / v ^ 2 := by
    positivity
  linarith

/-- Attainment of 1 / Dc at (a, y, c) = Dc^{-1} (X/A, T/B, 1/(2h)). -/
theorem curvature_completion_attained
    {A B h v X T : ℝ} (hA : 0 < A) (hB : 0 < B) (hh : 0 < h) (hv : 0 < v) :
    let Dc := v ^ 2 + X ^ 2 / A + T ^ 2 / B + 1 / (4 * h);
    let a := X / (A * Dc);
    let y := T / (B * Dc);
    let c := 1 / (2 * h * Dc);
    A * a ^ 2 + B * y ^ 2 + h * c ^ 2 + (1 - X * a - T * y - c / 2) ^ 2 / v ^ 2 = 1 / Dc := by
  intro Dc a y c
  have hDc_pos : 0 < Dc := by dsimp only [Dc]; positivity
  have hid := curvature_completion_eq (A := A) (B := B) (h := h) (v := v)
    (X := X) (T := T) (a := a) (y := y) (c := c) hA.ne' hB.ne' hh.ne' hv.ne' hDc_pos.ne'
  have hr : 1 - X * a - T * y - c / 2 = v ^ 2 / Dc := by
    dsimp only [a, y, c]
    have hsum : v ^ 2 + X ^ 2 / A + T ^ 2 / B + 1 / (4 * h) = Dc := rfl
    have he : 1 - X * (X / (A * Dc)) - T * (T / (B * Dc)) - 1 / (2 * h * Dc) / 2 =
        1 - (X ^ 2 / A + T ^ 2 / B + 1 / (4 * h)) / Dc := by
      field_simp [hA.ne', hB.ne', hh.ne', hDc_pos.ne']
      ring
    rw [he]
    have hsub : X ^ 2 / A + T ^ 2 / B + 1 / (4 * h) = Dc - v ^ 2 := by
      linarith only [hsum]
    rw [hsub]
    field_simp [hDc_pos.ne']
    ring
  have hr' : 1 - X * a - T * y - c / 2 = v ^ 2 / (v ^ 2 + X ^ 2 / A + T ^ 2 / B + 1 / (4 * h)) := hr
  rw [hr'] at hid
  dsimp only [a, y, c, Dc] at hid ⊢
  field_simp [hA.ne', hB.ne', hh.ne', hv.ne', hDc_pos.ne'] at hid ⊢
  linarith

/-- Exact Phase B exponent progression vs c_pack = 2.15e-11 (in units of 10^{-17}). -/
theorem paperA_progress_strict :
    (882245 : ℚ) < 884117 ∧
    (884117 : ℚ) < 884637 ∧
    (884637 : ℚ) < 884655 ∧
    (884655 : ℚ) < 2150000 := by
  norm_num

/-- Exact ratio bounds for T71, T80, and T83 vs c_pack = 2.15e-11. -/
theorem headline_ratios_exact :
    (411217 : ℚ) / 1000000 < 884117 / 2150000 ∧
    (411459 : ℚ) / 1000000 < 884637 / 2150000 ∧
    (411467 : ℚ) / 1000000 < 884655 / 2150000 := by
  norm_num

/-- Dimension classification counts for D <= 32, 38, 42, 44. -/
theorem dim_classification_counts :
    4 + 28 = 32 ∧ 4 + 34 = 38 ∧ 4 + 38 = 42 ∧ 4 + 40 = 44 := by
  norm_num

/-- Track C 2D_9 lower bound: 4000 / 93 > 43 and 93 / 4000 = 0.02325. -/
theorem trackC_2d9_bound :
    (93 : ℚ) / 4000 = 2325 / 100000 ∧ (43 : ℚ) < 4000 / 93 := by
  norm_num

end PaperAAbelCurvedSlit
