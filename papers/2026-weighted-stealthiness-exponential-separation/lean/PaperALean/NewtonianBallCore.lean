/- DRAFT — UNCOMPILED pending desktop lake build -/

import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr

noncomputable section

open Real MeasureTheory

namespace Complex22Newtonian

/- Elementary Newtonian-potential identities and scalar ball-bound
   certificates for Route 2, T07 section 4.2 and T15 sections 1–2.

   All dimension-dependent negative powers use integer exponents.
   The spherical-mean statement and positive-measure pairing are
   separate analytic inputs. -/

-- The polar-coordinate cancellation is valid even at t = 0.
theorem radial_power_cancel (n : ℕ) (hn : 3 ≤ n) (t : ℝ) :
    t ^ (2 - (n : ℤ)) * t ^ (n - 1) = t := by
  have he : 2 - (n : ℤ) + ((n - 1 : ℕ) : ℤ) = 1 := by
    omega
  have hz := zpow_add' (a := t) (m := 2 - (n : ℤ))
    (n := ((n - 1 : ℕ) : ℤ))
    (Or.inr (Or.inl (by omega)))
  simpa only [he, zpow_one, zpow_natCast] using hz.symm

theorem radial_power_cancel_sq (n : ℕ) (t : ℝ) :
    t ^ (2 - (n : ℤ)) * t ^ n = t ^ 2 := by
  have he : 2 - (n : ℤ) + (n : ℤ) = 2 := by omega
  have hz := zpow_add' (a := t) (m := 2 - (n : ℤ))
    (n := (n : ℤ))
    (Or.inr (Or.inl (by omega)))
  simpa only [he, zpow_ofNat, zpow_natCast] using hz.symm

theorem radial_power_quotient (n : ℕ) {t : ℝ} (ht : 0 < t) :
    t ^ (2 - (n : ℤ)) = t ^ 2 / t ^ n := by
  exact (eq_div_iff (pow_ne_zero n ht.ne')).mpr
    (radial_power_cancel_sq n t)

theorem truncated_integrand_eq (n : ℕ) (hn : 3 ≤ n) (R t : ℝ) :
    (t ^ (2 - (n : ℤ)) - R ^ (2 - (n : ℤ))) * t ^ (n - 1) =
      t - R ^ (2 - (n : ℤ)) * t ^ (n - 1) := by
  rw [sub_mul, radial_power_cancel n hn t]

theorem truncated_integrand_intervalIntegrable
    (n : ℕ) (hn : 3 ≤ n) (R : ℝ) :
    IntervalIntegrable
      (fun t : ℝ =>
        (t ^ (2 - (n : ℤ)) - R ^ (2 - (n : ℤ))) *
          t ^ (n - 1))
      volume 0 R := by
  have he :
      (fun t : ℝ =>
        (t ^ (2 - (n : ℤ)) - R ^ (2 - (n : ℤ))) *
          t ^ (n - 1)) =
      (fun t : ℝ => t - R ^ (2 - (n : ℤ)) * t ^ (n - 1)) := by
    funext t
    exact truncated_integrand_eq n hn R t
  rw [he]
  have hc : Continuous
      (fun t : ℝ => t - R ^ (2 - (n : ℤ)) * t ^ (n - 1)) :=
    continuous_id.sub (continuous_const.mul (continuous_id.pow _))
  exact hc.intervalIntegrable _ _

-- Exact first equality in the polar integration calculation.
theorem truncated_integral_cancel (n : ℕ) (hn : 3 ≤ n) (R : ℝ) :
    (∫ t in (0 : ℝ)..R,
      (t ^ (2 - (n : ℤ)) - R ^ (2 - (n : ℤ))) *
        t ^ (n - 1)) =
    ∫ t in (0 : ℝ)..R,
      (t - R ^ (2 - (n : ℤ)) * t ^ (n - 1)) := by
  apply intervalIntegral.integral_congr
  intro t _
  exact truncated_integrand_eq n hn R t

-- Desktop check: integral_id and integral_pow are root declarations.
theorem truncated_integral_polynomial
    (n : ℕ) (hn : 3 ≤ n) (R : ℝ) :
    (∫ t in (0 : ℝ)..R,
      (t - R ^ (2 - (n : ℤ)) * t ^ (n - 1))) =
      R ^ 2 / 2 - R ^ 2 / (n : ℝ) := by
  have hs : n - 1 + 1 = n := by omega
  have hd : ((n - 1 : ℕ) : ℝ) + 1 = (n : ℝ) := by
    rw [← Nat.cast_add_one, hs]
  have hn0 : n ≠ 0 := by omega
  have hi : IntervalIntegrable (fun t : ℝ => t) volume 0 R :=
    continuous_id.intervalIntegrable _ _
  have hc : Continuous
      (fun t : ℝ => R ^ (2 - (n : ℤ)) * t ^ (n - 1)) :=
    continuous_const.mul (continuous_id.pow _)
  have hj : IntervalIntegrable
      (fun t : ℝ => R ^ (2 - (n : ℤ)) * t ^ (n - 1))
      volume 0 R :=
    hc.intervalIntegrable _ _
  rw [intervalIntegral.integral_sub hi hj,
      integral_id, intervalIntegral.integral_const_mul,
      integral_pow, hd, hs, zero_pow hn0, sub_zero,
      ← mul_div_assoc, radial_power_cancel_sq]
  norm_num

theorem truncated_potential_integral
    (n : ℕ) (hn : 3 ≤ n) (R : ℝ) :
    (∫ t in (0 : ℝ)..R,
      (t ^ (2 - (n : ℤ)) - R ^ (2 - (n : ℤ))) *
        t ^ (n - 1)) =
      R ^ 2 / 2 - R ^ 2 / (n : ℝ) := by
  rw [truncated_integral_cancel n hn,
      truncated_integral_polynomial n hn]

theorem truncated_potential_mass_algebra
    (n : ℕ) (hn : 3 ≤ n) {R : ℝ} (hR : 0 < R) :
    2 * (n : ℝ) / (((n : ℝ) - 2) * R ^ 2) *
      (R ^ 2 / 2 - R ^ 2 / (n : ℝ)) = 1 := by
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by linarith
  have hn2 : 0 < (n : ℝ) - 2 := by linarith
  field_simp [hn0.ne', hn2.ne', hR.ne']

theorem truncated_potential_mass
    (n : ℕ) (hn : 3 ≤ n) {R : ℝ} (hR : 0 < R) :
    2 * (n : ℝ) / (((n : ℝ) - 2) * R ^ 2) *
      (∫ t in (0 : ℝ)..R,
        (t ^ (2 - (n : ℤ)) - R ^ (2 - (n : ℤ))) *
          t ^ (n - 1)) = 1 := by
  rw [truncated_potential_integral n hn]
  exact truncated_potential_mass_algebra n hn hR

-- Bernoulli's inequality in the form needed for the overlap argument.
theorem bernoulli_sub (k : ℕ) {q : ℝ} (hq : q ≤ 1) :
    1 - (k : ℝ) * q ≤ (1 - q) ^ k := by
  induction k with
  | zero =>
      simp
  | succ k ih =>
      have hbase : 0 ≤ 1 - q := by linarith
      have hk : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
      have hm := mul_le_mul_of_nonneg_right ih hbase
      have herr := mul_nonneg hk (sq_nonneg q)
      rw [pow_succ, Nat.cast_succ]
      nlinarith

theorem overlap_bernoulli (n : ℕ) (hn : 1 ≤ n) :
    (1 : ℝ) / 2 ≤ (1 - 1 / (2 * (n : ℝ))) ^ n := by
  have hn1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by linarith
  have hq : (1 : ℝ) / (2 * (n : ℝ)) ≤ 1 := by
    rw [div_le_one (by positivity)]
    linarith
  have he : 1 - (n : ℝ) * (1 / (2 * (n : ℝ))) = 1 / 2 := by
    field_simp [hn0.ne']; ring
  exact he ▸ bernoulli_sub n hq

-- The improved overlap bound at R = 6*d*r.
theorem overlap_slice_third {d r x : ℝ}
    (hd : 0 < d) (hr : 0 < r) (hx : x ≤ r) :
    (1 : ℝ) / 3 ≤ 1 - 4 * d * x / (6 * d * r) := by
  have hp : 0 < 6 * d * r := by positivity
  have hq : 4 * d * x / (6 * d * r) ≤ 2 / 3 := by
    rw [div_le_iff₀ hp]
    nlinarith [mul_le_mul_of_nonneg_left hx hd.le]
  linarith

theorem improved_radius_half {d r : ℝ}
    (hd : 1 / 2 ≤ d) (hr : 0 ≤ r) :
    r ≤ (6 * d * r) / 2 := by
  nlinarith [mul_le_mul_of_nonneg_right hd hr]

-- Pointwise sign reversal, including the boundary b = a.
theorem radial_sign_reversal {a b P f M w : ℝ}
    (hw : 0 ≤ w)
    (hin : b < a → M = P)
    (hout : a ≤ b → f ≤ 0 ∧ M ≤ P) :
    P * (f * w) ≤ f * M * w := by
  rcases lt_or_ge b a with hb | hb
  · rw [hin hb]
    exact le_of_eq (by ring)
  · obtain ⟨hf, hM⟩ := hout hb
    have hm : f * P ≤ f * M :=
      mul_le_mul_of_nonpos_left hM hf
    calc
      P * (f * w) = f * P * w := by ring
      _ ≤ f * M * w := mul_le_mul_of_nonneg_right hm hw

-- Use volume.restrict (Set.Ici 0) for polar integration.
-- The normalized radial density can include the factor n*v_n.
theorem radial_convolution_lower_bound
    (μ : Measure ℝ) (f M w : ℝ → ℝ) {a P : ℝ}
    (hf : Integrable (fun b => f b * w b) μ)
    (hG : Integrable (fun b => f b * M b * w b) μ)
    (hmass : (∫ b, f b * w b ∂μ) = 1)
    (hw : ∀ b, 0 ≤ w b)
    (hin : ∀ b, b < a → M b = P)
    (hout : ∀ b, a ≤ b → f b ≤ 0 ∧ M b ≤ P) :
    P ≤ ∫ b, f b * M b * w b ∂μ := by
  have hleft : Integrable (fun b => P * (f b * w b)) μ :=
    hf.const_mul P
  have hpoint :
      (fun b => P * (f b * w b)) ≤
      (fun b => f b * M b * w b) := by
    intro b
    exact radial_sign_reversal (hw b) (hin b) (hout b)
  calc
    P = P * (∫ b, f b * w b ∂μ) := by rw [hmass, mul_one]
    _ = ∫ b, P * (f b * w b) ∂μ := by
      rw [MeasureTheory.integral_const_mul]
    _ ≤ ∫ b, f b * M b * w b ∂μ :=
      MeasureTheory.integral_mono hleft hG hpoint

-- Dimension estimate shared by both prefactor bounds.
theorem three_pow_sub_two (n : ℕ) (hn : 3 ≤ n) :
    (n : ℝ) ≤ (3 : ℝ) ^ (n - 2) := by
  have h : ∀ k : ℕ, (k : ℝ) + 3 ≤ (3 : ℝ) ^ (k + 1) := by
    intro k
    induction k with
    | zero => norm_num
    | succ k ih =>
        rw [pow_succ, Nat.cast_succ]
        have hk : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
        linarith
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hn
  subst n
  rw [show 3 + k - 2 = k + 1 by omega]
  push_cast
  linarith [h k]

theorem dimension_product_bound (x : ℝ) :
    (x - 2) * (x + 1) ≤ x * (x - 1) := by
  nlinarith

theorem negative_power_upper (n : ℕ) (hn : 3 ≤ n)
    {x : ℝ} (hx : 3 ≤ x) :
    x ^ (2 - (n : ℤ)) ≤ 1 / (n : ℝ) := by
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by linarith
  have he : 2 - (n : ℤ) = -((n - 2 : ℕ) : ℤ) := by omega
  have hp : (n : ℝ) ≤ x ^ (n - 2) :=
    (three_pow_sub_two n hn).trans
      (pow_le_pow_left₀ (by norm_num) hx (n - 2))
  have hxpow : 0 < x ^ (n - 2) := lt_of_lt_of_le hn0 hp
  rw [he, zpow_neg_coe_of_pos x (by omega : 0 < n - 2),
      ← one_div]
  rw [div_le_div_iff₀ hxpow hn0]
  simpa using hp

theorem potential_denominator_bounds (n : ℕ) (hn : 3 ≤ n)
    {x : ℝ} (hx : 3 ≤ x) :
    1 - 1 / (n : ℝ) ≤ 1 - x ^ (2 - (n : ℤ)) ∧
    (1 : ℝ) / 2 ≤ 1 - x ^ (2 - (n : ℤ)) := by
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by linarith
  have hp := negative_power_upper n hn hx
  have hhalf : (1 : ℝ) / (n : ℝ) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ hn0 (by norm_num)]
    linarith
  constructor <;> linarith

-- T07's original cubic prefactor.
theorem original_prefactor (n : ℕ) (hn : 3 ≤ n) :
    32 * ((n : ℝ) - 2) * (n : ℝ) ^ 2 /
      (1 - (4 * (n : ℝ)) ^ (2 - (n : ℤ))) ≤
      64 * (n : ℝ) ^ 3 := by
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by linarith
  have hd := (potential_denominator_bounds n hn
    (show (3 : ℝ) ≤ 4 * (n : ℝ) by linarith)).2
  have hd0 : 0 < 1 - (4 * (n : ℝ)) ^ (2 - (n : ℤ)) := by
    linarith
  rw [div_le_iff₀ hd0]
  calc
    32 * ((n : ℝ) - 2) * (n : ℝ) ^ 2
        ≤ 64 * (n : ℝ) ^ 3 * (1 / 2) := by
          nlinarith [sq_nonneg (n : ℝ)]
    _ ≤ 64 * (n : ℝ) ^ 3 *
        (1 - (4 * (n : ℝ)) ^ (2 - (n : ℤ))) :=
      mul_le_mul_of_nonneg_left hd (by positivity)

-- T15's quadratic prefactor (A++).
theorem improved_prefactor (n : ℕ) (hn : 3 ≤ n)
    {d : ℝ} (hd : 1 / 2 ≤ d)
    (hd2 : d ^ 2 ≤ ((n : ℝ) + 1) / (2 * Real.pi)) :
    54 * ((n : ℝ) - 2) * d ^ 2 /
      (1 - (6 * d) ^ (2 - (n : ℤ))) ≤
      (27 / Real.pi) * (n : ℝ) ^ 2 := by
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by linarith
  have hn2 : 0 < (n : ℝ) - 2 := by linarith
  have hpi : 0 < Real.pi := Real.pi_pos
  obtain ⟨hden, hhalf⟩ :=
    potential_denominator_bounds n hn
      (show (3 : ℝ) ≤ 6 * d by linarith)
  have hpos : 0 < 1 - (6 * d) ^ (2 - (n : ℤ)) := by
    linarith
  rw [div_le_iff₀ hpos]
  calc
    54 * ((n : ℝ) - 2) * d ^ 2
        ≤ 54 * ((n : ℝ) - 2) *
          (((n : ℝ) + 1) / (2 * Real.pi)) :=
      mul_le_mul_of_nonneg_left hd2 (by positivity)
    _ = (27 / Real.pi) *
          (((n : ℝ) - 2) * ((n : ℝ) + 1)) := by
      field_simp [hpi.ne']; ring
    _ ≤ (27 / Real.pi) * ((n : ℝ) * ((n : ℝ) - 1)) :=
      mul_le_mul_of_nonneg_left
        (dimension_product_bound (n : ℝ)) (by positivity)
    _ = (27 / Real.pi) * (n : ℝ) ^ 2 *
          (1 - 1 / (n : ℝ)) := by
      field_simp [hpi.ne', hn0.ne']
    _ ≤ (27 / Real.pi) * (n : ℝ) ^ 2 *
          (1 - (6 * d) ^ (2 - (n : ℤ))) :=
      mul_le_mul_of_nonneg_left hden (by positivity)

-- The interior branch of P_R(r). Its applications below have R > r.
def potentialAt (n : ℕ) (v R r : ℝ) : ℝ :=
  2 / (v * ((n : ℝ) - 2) * R ^ 2) *
    (r ^ (2 - (n : ℤ)) - R ^ (2 - (n : ℤ)))

theorem potential_at_scale (n : ℕ) (hn : 3 ≤ n)
    {v r q : ℝ} (hv : 0 < v) (hr : 0 < r) (hq : 0 < q) :
    potentialAt n v (q * r) r =
      2 * (1 - q ^ (2 - (n : ℤ))) /
        (v * ((n : ℝ) - 2) * q ^ 2 * r ^ n) := by
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn2 : 0 < (n : ℝ) - 2 := by linarith
  unfold potentialAt
  rw [radial_power_quotient n hr,
      radial_power_quotient n (mul_pos hq hr),
      radial_power_quotient n hq, mul_pow q r n]
  field_simp [hv.ne', hr.ne', hq.ne', hn2.ne']

theorem potential_at_scale_pos (n : ℕ) (hn : 3 ≤ n)
    {v r q : ℝ} (hv : 0 < v) (hr : 0 < r) (hq : 3 ≤ q) :
    0 < potentialAt n v (q * r) r := by
  have hq0 : 0 < q := by linarith
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn2 : 0 < (n : ℝ) - 2 := by linarith
  have hb := (potential_denominator_bounds n hn hq).2
  have hd : 0 < 1 - q ^ (2 - (n : ℤ)) := by linarith
  rw [potential_at_scale n hn hv hr hq0]
  positivity

-- General exact rearrangement with diagonal/overlap cost k.
theorem potential_cost_identity (n : ℕ) (hn : 3 ≤ n)
    {v r q : ℝ} (hv : 0 < v) (hr : 0 < r) (hq : 3 ≤ q)
    (k f0 : ℝ) :
    k * f0 / potentialAt n v (q * r) r =
      (k / 2 * ((n : ℝ) - 2) * q ^ 2 /
        (1 - q ^ (2 - (n : ℤ)))) * (v * f0) * r ^ n := by
  have hq0 : 0 < q := by linarith
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn2 : 0 < (n : ℝ) - 2 := by linarith
  have hb := (potential_denominator_bounds n hn hq).2
  have hd : 0 < 1 - q ^ (2 - (n : ℤ)) := by linarith
  rw [potential_at_scale n hn hv hr hq0]
  field_simp [hv.ne', hr.ne', hq0.ne', hn2.ne', hd.ne']

theorem improved_origin_bound {h0 f0 G0 : ℝ}
    (hh : h0 = 1) (hG : 0 ≤ G0)
    (horigin : 0 ≤ h0 * (f0 - G0)) :
    0 ≤ f0 ∧ h0 * (f0 - G0) ≤ f0 := by
  subst h0
  constructor <;> linarith

theorem ball_bound_rearrange {A f0 P : ℝ}
    (hP : 0 < P)
    (hpair : 0 ≤ f0 - (1 / 3) * P * A) :
    A ≤ 3 * f0 / P := by
  rw [le_div_iff₀ hP]
  linarith

theorem ball_bound_from_pairing {A f0 G0 h0 hmin P : ℝ}
    (hh0 : h0 = 1) (hhmin : hmin = 1 / 3)
    (hG : 0 ≤ G0) (horigin : 0 ≤ h0 * (f0 - G0))
    (hP : 0 < P)
    (hpair : 0 ≤ h0 * (f0 - G0) - hmin * P * A) :
    0 ≤ f0 ∧ A ≤ 3 * f0 / P := by
  obtain ⟨hf, hu⟩ := improved_origin_bound hh0 hG horigin
  subst hmin
  exact ⟨hf, ball_bound_rearrange hP (by linarith)⟩

theorem original_ball_bound (n : ℕ) (hn : 3 ≤ n)
    {v r f0 A : ℝ} (hv : 0 < v) (hr : 0 < r)
    (hf : 0 ≤ f0)
    (hpair : 0 ≤ 2 * f0 -
      (1 / 2) * potentialAt n v (4 * (n : ℝ) * r) r * A) :
    A ≤ 64 * (n : ℝ) ^ 3 * (v * f0) * r ^ n := by
  have hn3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hq : (3 : ℝ) ≤ 4 * (n : ℝ) := by linarith
  have hP := potential_at_scale_pos n hn hv hr hq
  calc
    A ≤ 4 * f0 / potentialAt n v (4 * (n : ℝ) * r) r := by
      rw [le_div_iff₀ hP]
      linarith
    _ = (32 * ((n : ℝ) - 2) * (n : ℝ) ^ 2 /
          (1 - (4 * (n : ℝ)) ^ (2 - (n : ℤ)))) *
          (v * f0) * r ^ n := by
      rw [potential_cost_identity n hn hv hr hq 4 f0]
      ring
    _ ≤ 64 * (n : ℝ) ^ 3 * (v * f0) * r ^ n :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (original_prefactor n hn)
          (mul_nonneg hv.le hf))
        (pow_nonneg hr.le n)

-- The requested scalar form of (A++) with an explicit potential value.
theorem improved_ball_bound_explicit (n : ℕ) (hn : 3 ≤ n)
    {v r d f0 A P : ℝ} (hv : 0 < v) (hr : 0 < r)
    (hd : 1 / 2 ≤ d)
    (hd2 : d ^ 2 ≤ ((n : ℝ) + 1) / (2 * Real.pi))
    (hf : 0 ≤ f0) (hP : 0 < P)
    (hPeq : P = potentialAt n v (6 * d * r) r)
    (hpair : 0 ≤ f0 - (1 / 3) * P * A) :
    A ≤ 3 * f0 / P ∧
    A ≤ (27 / Real.pi) * (n : ℝ) ^ 2 * (v * f0) * r ^ n := by
  have hrw := ball_bound_rearrange hP hpair
  have hq : (3 : ℝ) ≤ 6 * d := by linarith
  refine ⟨hrw, ?_⟩
  calc
    A ≤ 3 * f0 / P := hrw
    _ = (54 * ((n : ℝ) - 2) * d ^ 2 /
          (1 - (6 * d) ^ (2 - (n : ℤ)))) *
          (v * f0) * r ^ n := by
      rw [hPeq, potential_cost_identity n hn hv hr hq 3 f0]
      ring
    _ ≤ (27 / Real.pi) * (n : ℝ) ^ 2 * (v * f0) * r ^ n :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (improved_prefactor n hn hd hd2)
          (mul_nonneg hv.le hf))
        (pow_nonneg hr.le n)

-- Final scalar interface for the positive-measure pairing.
theorem gap_measure_ball_bound (n : ℕ) (hn : 3 ≤ n)
    {v r d f0 G0 h0 hmin A : ℝ}
    (hv : 0 < v) (hr : 0 < r)
    (hd : 1 / 2 ≤ d)
    (hd2 : d ^ 2 ≤ ((n : ℝ) + 1) / (2 * Real.pi))
    (hh0 : h0 = 1) (hhmin : hmin = 1 / 3)
    (hG : 0 ≤ G0)
    (horigin : 0 ≤ h0 * (f0 - G0))
    (hpair : 0 ≤ h0 * (f0 - G0) -
      hmin * potentialAt n v (6 * d * r) r * A) :
    A ≤ (27 / Real.pi) * (n : ℝ) ^ 2 * (v * f0) * r ^ n := by
  have hq : (3 : ℝ) ≤ 6 * d := by linarith
  have hP := potential_at_scale_pos n hn hv hr hq
  obtain ⟨hf, hu⟩ := improved_origin_bound hh0 hG horigin
  subst hmin
  have hs : 0 ≤ f0 -
      (1 / 3) * potentialAt n v (6 * d * r) r * A := by
    linarith
  exact (improved_ball_bound_explicit n hn hv hr hd hd2
    hf hP rfl hs).2

end Complex22Newtonian
