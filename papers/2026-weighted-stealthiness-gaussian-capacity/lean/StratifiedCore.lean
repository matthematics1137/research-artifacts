import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real

namespace Complex22Stratified

/- Core exact algebraic identities of Theorem 3 (Radially Stratified Dual-Packing
   Lattice Achievability):
   - Exact Beta-integral shell cardinality factor I_D = Gamma(D/2 + 1)^2 / D!
   - Exact constellation cardinality ratios I_D^{-1} = 2, 70, 2704156 for D = 2, 8, 24
   - Uniform-in-k relative buffer width b / Delta r_k <= 2 * K * eta / sqrt(P_b)
   - Exact chi^2 / L^2 normalization & attenuation variance-matching algebra
   - Exact cancellation of Gamma(D/2 + 1) in Eq. `eq:Mtot`. -/

def ID (D : ℕ) : ℝ :=
  Real.Gamma ((D : ℝ) / 2 + 1) ^ 2 / (Nat.factorial D : ℝ)

theorem ID_even (m : ℕ) :
    ID (2 * m) = 1 / (Nat.choose (2 * m) m : ℝ) := by
  unfold ID
  have harg : ((2 * m : ℕ) : ℝ) / 2 + 1 = (m : ℝ) + 1 := by push_cast; ring
  rw [harg, Real.Gamma_nat_eq_factorial]
  have hch : (Nat.choose (2 * m) m : ℝ) * (Nat.factorial m : ℝ) * (Nat.factorial m : ℝ) =
      (Nat.factorial (2 * m) : ℝ) := by
    have hnat : Nat.choose (2 * m) m * Nat.factorial m * Nat.factorial m = Nat.factorial (2 * m) := by
      have h1 := Nat.choose_mul_factorial_mul_factorial (show m ≤ 2 * m by omega)
      have h2 : 2 * m - m = m := by omega
      rwa [h2] at h1
    exact_mod_cast hnat
  have hfm : (0 : ℝ) < Nat.factorial m := Nat.cast_pos.mpr (Nat.factorial_pos m)
  have hf2m : (0 : ℝ) < Nat.factorial (2 * m) := Nat.cast_pos.mpr (Nat.factorial_pos (2 * m))
  have hcm : (0 : ℝ) < Nat.choose (2 * m) m := Nat.cast_pos.mpr (Nat.choose_pos (by omega))
  field_simp [hf2m.ne', hcm.ne']
  nlinarith [hch]

-- Exact constellation cardinality ratios I_D^{-1} for D = 2, 8, 24 (Eq. `1077`).
theorem ID_inv_2_8_24 :
    (ID 2)⁻¹ = 2 ∧ (ID 8)⁻¹ = 70 ∧ (ID 24)⁻¹ = 2704156 := by
  have h2 := ID_even 1
  have h8 := ID_even 4
  have h24 := ID_even 12
  simp only [show 2 * 1 = 2 by rfl, show 2 * 4 = 8 by rfl, show 2 * 12 = 24 by rfl] at h2 h8 h24
  rw [h2, h8, h24]
  norm_num [Nat.choose]

-- Exact square-root shell gap lower bound: sqrt(k) - sqrt(k - 1) >= 1 / (2 * sqrt(K)).
theorem sqrt_gap_lower {k K : ℕ} (hk1 : 1 ≤ k) (hkK : k ≤ K) :
    1 / (2 * sqrt K) ≤ sqrt k - sqrt ((k - 1 : ℕ) : ℝ) := by
  have hKpos : (0 : ℝ) < K := Nat.cast_pos.mpr (by omega)
  have hk_nn : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hkm_nn : (0 : ℝ) ≤ (k - 1 : ℕ) := Nat.cast_nonneg (k - 1)
  have hsum_pos : 0 < sqrt k + sqrt ((k - 1 : ℕ) : ℝ) := by
    have : 0 < sqrt k := Real.sqrt_pos.mpr (Nat.cast_pos.mpr (by omega))
    linarith [Real.sqrt_nonneg ((k - 1 : ℕ) : ℝ)]
  have hprod : (sqrt k - sqrt ((k - 1 : ℕ) : ℝ)) * (sqrt k + sqrt ((k - 1 : ℕ) : ℝ)) = 1 := by
    have h1 : sqrt k ^ 2 = (k : ℝ) := Real.sq_sqrt hk_nn
    have h2 : sqrt ((k - 1 : ℕ) : ℝ) ^ 2 = ((k - 1 : ℕ) : ℝ) := Real.sq_sqrt hkm_nn
    have h3 : (k : ℝ) - ((k - 1 : ℕ) : ℝ) = 1 := by rw [Nat.cast_sub hk1]; push_cast; ring
    nlinarith
  have hsum_le : sqrt k + sqrt ((k - 1 : ℕ) : ℝ) ≤ 2 * sqrt K := by
    have h1 : sqrt k ≤ sqrt K := Real.sqrt_le_sqrt (by exact_mod_cast hkK)
    have h2 : sqrt ((k - 1 : ℕ) : ℝ) ≤ sqrt K := Real.sqrt_le_sqrt (by exact_mod_cast (by omega : k - 1 ≤ K))
    linarith
  calc 1 / (2 * sqrt K)
      ≤ 1 / (sqrt k + sqrt ((k - 1 : ℕ) : ℝ)) := by gcongr
    _ = sqrt k - sqrt ((k - 1 : ℕ) : ℝ) := by field_simp [hsum_pos.ne']; linarith

-- Uniform-in-k relative buffer width bound (Eq. `1055`-`1058`): sqrt(E_b) cancels identically!
theorem buffer_over_shell_width_le {k K : ℕ} (hk1 : 1 ≤ k) (hkK : k ≤ K)
    {Eb Pb η : ℝ} (hEb : 0 < Eb) (hPb : 0 < Pb) (hη : 0 ≤ η) :
    let b := sqrt (2 * Eb) * η
    let R := sqrt (2 * (Pb + η ^ 2) * Eb)
    let Δr := R * (sqrt ((k : ℝ) / K) - sqrt (((k - 1 : ℕ) : ℝ) / K))
    b / Δr ≤ 2 * (K : ℝ) * η / sqrt Pb := by
  intro b R Δr
  have hKpos : (0 : ℝ) < K := Nat.cast_pos.mpr (by omega)
  have hgap := sqrt_gap_lower hk1 hkK
  have hgap_scaled : sqrt ((k : ℝ) / K) - sqrt (((k - 1 : ℕ) : ℝ) / K) =
      (sqrt k - sqrt ((k - 1 : ℕ) : ℝ)) / sqrt K := by
    rw [Real.sqrt_div (Nat.cast_nonneg k), Real.sqrt_div (Nat.cast_nonneg (k - 1))]
    ring
  have hΔr_ge : R / (2 * (K : ℝ)) ≤ Δr := by
    dsimp [Δr]
    rw [hgap_scaled]
    have hRnn : 0 ≤ R := Real.sqrt_nonneg _
    have hsqK : sqrt K * sqrt K = (K : ℝ) := Real.mul_self_sqrt hKpos.le
    calc R / (2 * (K : ℝ)) = R * ((1 / (2 * sqrt K)) / sqrt K) := by
          field_simp [(Real.sqrt_pos.mpr hKpos).ne']; nlinarith
      _ ≤ R * ((sqrt k - sqrt ((k - 1 : ℕ) : ℝ)) / sqrt K) := by gcongr
  have hR_ge : sqrt (2 * Eb) * sqrt Pb ≤ R := by
    dsimp [R]
    rw [← Real.sqrt_mul (by positivity : 0 ≤ 2 * Eb)]
    exact Real.sqrt_le_sqrt (by nlinarith [sq_nonneg η])
  have hΔr_pos : 0 < Δr :=
    lt_of_lt_of_le (div_pos (lt_of_lt_of_le (by positivity) hR_ge) (by positivity)) hΔr_ge
  have hden_ge : sqrt (2 * Eb) * sqrt Pb / (2 * (K : ℝ)) ≤ Δr := by
    calc sqrt (2 * Eb) * sqrt Pb / (2 * (K : ℝ)) ≤ R / (2 * (K : ℝ)) := by gcongr
      _ ≤ Δr := hΔr_ge
  calc b / Δr
      ≤ (sqrt (2 * Eb) * η) / (sqrt (2 * Eb) * sqrt Pb / (2 * (K : ℝ))) := by
        dsimp [b]; gcongr
    _ = 2 * (K : ℝ) * η / sqrt Pb := by
        have h1 : sqrt (2 * Eb) ≠ 0 := (Real.sqrt_pos.mpr (by positivity)).ne'
        have h2 : sqrt Pb ≠ 0 := (Real.sqrt_pos.mpr hPb).ne'
        field_simp [h1, h2, hKpos.ne']

-- Exact normalized chi-squared identity: (E^2 - (H - 1)^2) / H^2 <= E^2 / H^2 (Eq. `1014`).
theorem chi2_normalized_le_L2 {E H : ℝ} (hH : 0 < H) :
    (E ^ 2 - (H - 1) ^ 2) / H ^ 2 ≤ E ^ 2 / H ^ 2 := by
  have : 0 ≤ (H - 1) ^ 2 := sq_nonneg _
  gcongr
  linarith

-- Exact attenuation power-matching and spherical peak preservation (Eq. `1012`, `1030`-`1032`).
theorem attenuation_power_match {D : ℕ} {P Pb v Rb xnormSq : ℝ}
    (hP : 0 < P) (hPb : 0 < Pb) (hv : 0 < v) (hge : P ≤ Pb * v)
    (hRb : 0 ≤ Rb) (hx : xnormSq ≤ Rb) :
    let α := sqrt (P / (Pb * v))
    0 < α ∧ α ≤ 1 ∧ α ^ 2 * ((D : ℝ) * Pb * v) = (D : ℝ) * P ∧ α ^ 2 * xnormSq ≤ Rb := by
  intro α
  have hPbv : 0 < Pb * v := mul_pos hPb hv
  have hα_pos : 0 < α := Real.sqrt_pos.mpr (div_pos hP hPbv)
  have hα_le : α ≤ 1 := by
    calc α = sqrt (P / (Pb * v)) := rfl
      _ ≤ sqrt 1 := Real.sqrt_le_sqrt ((div_le_one hPbv).mpr hge)
      _ = 1 := Real.sqrt_one
  have hα_sq : α ^ 2 = P / (Pb * v) := Real.sq_sqrt (div_pos hP hPbv).le
  refine ⟨hα_pos, hα_le, ?_, ?_⟩
  · rw [hα_sq]; field_simp [hPbv.ne']
  · have hα_sq_le : α ^ 2 ≤ 1 := by nlinarith
    have hα_sq_nn : 0 ≤ α ^ 2 := sq_nonneg α
    nlinarith

-- Exact Gamma(D/2 + 1) cancellation producing Eq. `eq:Mtot` cardinality coefficient!
theorem Mtot_exponent_match {D : ℕ} {Eb P lam0 : ℝ}
    (hEb : 0 < Eb) (hP : 0 < P) (hlam : 0 < lam0) :
    let R := sqrt (2 * P * Eb)
    let ωD := π ^ ((D : ℝ) / 2) / Real.Gamma ((D : ℝ) / 2 + 1)
    let Δstar := ωD * (lam0 / 2) ^ D
    ωD * (R * sqrt Eb / (2 * π * lam0)) ^ D * ID D =
      (1 / (Δstar * (Nat.factorial D : ℝ))) * (Eb * sqrt P / (2 * sqrt 2)) ^ D := by
  intro R ωD Δstar
  have hGpos : 0 < Real.Gamma ((D : ℝ) / 2 + 1) := Real.Gamma_pos_of_pos (by positivity)
  have hωpos : 0 < ωD := div_pos (Real.rpow_pos_of_pos Real.pi_pos _) hGpos
  have hΔpos : 0 < Δstar := mul_pos hωpos (pow_pos (by positivity) D)
  have hfact_pos : (0 : ℝ) < Nat.factorial D := Nat.cast_pos.mpr (Nat.factorial_pos D)
  have hpi_split : (π ^ ((D : ℝ) / 2)) ^ 2 = π ^ D := by
    rw [← Real.rpow_natCast _ 2, ← Real.rpow_mul Real.pi_pos.le]
    have : (D : ℝ) / 2 * (2 : ℕ) = (D : ℝ) := by push_cast; ring
    rw [this, Real.rpow_natCast]
  have hRsqrt : R * sqrt Eb = sqrt 2 * Eb * sqrt P := by
    dsimp [R]
    calc sqrt (2 * P * Eb) * sqrt Eb
        = sqrt (2 * P * Eb * Eb) := (Real.sqrt_mul (by positivity) Eb).symm
      _ = sqrt (2 * P * Eb ^ 2) := by congr 1; ring
      _ = sqrt (2 * P) * sqrt (Eb ^ 2) := Real.sqrt_mul (by positivity) _
      _ = (sqrt 2 * sqrt P) * Eb := by
          rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), Real.sqrt_sq hEb.le]
      _ = sqrt 2 * Eb * sqrt P := by ring
  have hratio : (R * sqrt Eb / (2 * π * lam0)) =
      (Eb * sqrt P / (2 * sqrt 2)) / (π * (lam0 / 2)) := by
    rw [hRsqrt]
    have hs2 : sqrt 2 * sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    field_simp [Real.pi_ne_zero, hlam.ne', (Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 2)).ne']
    nlinarith [hs2]
  unfold ID
  rw [hratio, div_pow]
  have hπD : (π ^ ((D : ℝ) / 2)) ^ 2 = π ^ D := hpi_split
  dsimp [Δstar, ωD]
  rw [mul_pow π (lam0 / 2) D]
  have hG2 : Real.Gamma ((D : ℝ) / 2 + 1) ^ 2 ≠ 0 := pow_ne_zero 2 hGpos.ne'
  have hπp : π ^ D ≠ 0 := pow_ne_zero D Real.pi_ne_zero
  have hlam2p : (lam0 / 2) ^ D ≠ 0 := pow_ne_zero D (by positivity)
  have hπhalf : π ^ ((D : ℝ) / 2) ≠ 0 := (Real.rpow_pos_of_pos Real.pi_pos _).ne'
  field_simp [hG2, hπp, hlam2p, hπhalf, hfact_pos.ne']
  rw [hπD]

end Complex22Stratified
