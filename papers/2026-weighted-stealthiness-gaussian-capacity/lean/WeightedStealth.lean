import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real Finset
open scoped BigOperators

namespace Complex22WeightedStealth

/- Core exact algebraic, convexity, and geometric identities for the COMPLEX22 v2
   weighted-stealthiness equivalence (W_D), exact D = 2 closure (A_2), D = 20
   non-lattice ratio (V_20^* vs Lambda_20^*), 2D phase-space volume identity,
   and Henry Cohn's Theorem 3 (log E_b) / E_b exponent-error correction. -/

def omegaD (D : ℕ) : ℝ :=
  Real.pi ^ ((D : ℝ) / 2) / Real.Gamma ((D : ℝ) / 2 + 1)

def expCoeff (D : ℕ) (W : ℝ) : ℝ :=
  2 * Real.sqrt 2 * ((Nat.factorial D : ℝ) * W) ^ (1 / (D : ℝ))

-- Finite-sum Cauchy-Schwarz: (sum w_i)^2 <= card(s) * sum w_i^2 (weighted stealthiness LP step).
theorem cauchy_schwarz_weights {ι : Type*} (s : Finset ι) (w : ι → ℝ) :
    (∑ i ∈ s, w i) ^ 2 ≤ (s.card : ℝ) * ∑ i ∈ s, (w i) ^ 2 := by
  have hnn : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, (w i - w j) ^ 2 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _
  have hexp : ∑ i ∈ s, ∑ j ∈ s, (w i - w j) ^ 2 =
      2 * ((s.card : ℝ) * ∑ i ∈ s, (w i) ^ 2 - (∑ i ∈ s, w i) ^ 2) := by
    have h1 : ∀ i : ι, ∑ j ∈ s, (w i - w j) ^ 2 =
        (s.card : ℝ) * (w i) ^ 2 - 2 * w i * (∑ j ∈ s, w j) + ∑ j ∈ s, (w j) ^ 2 := by
      intro i
      have : ∀ j ∈ s, (w i - w j) ^ 2 = (w i) ^ 2 - 2 * w i * w j + (w j) ^ 2 := fun j _ => by ring
      rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_sub_distrib,
          Finset.sum_const, nsmul_eq_mul, ← Finset.mul_sum]
    rw [Finset.sum_congr rfl (fun i _ => h1 i), Finset.sum_add_distrib, Finset.sum_sub_distrib,
        ← Finset.mul_sum, ← Finset.sum_mul, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
    ring
  linarith

-- Finite-sum weighted stealthiness origin-atom lower bound: lambda^2 / rho <= gamma_0.
theorem weighted_origin_atom_lb {lam rho gamma0 : ℝ} (hrho : 0 < rho)
    (hcs : lam ^ 2 ≤ rho * gamma0) :
    lam ^ 2 / rho ≤ gamma0 := by
  exact (div_le_iff₀ hrho).mpr (by linarith)

-- Weighted stealthiness LP upper bound: W = omega_D * (R/2)^D / rho <= Delta(f_1).
theorem weighted_stealth_lp_bound (D : ℕ) {omega R rho f0 fhat0 r0 gamma0 : ℝ}
    (homega : 0 < omega) (hR : 0 < R) (hrho : 0 < rho)
    (hfhat0 : 0 < fhat0) (hr0 : 0 < r0) (hgamma : 1 / rho ≤ gamma0)
    (hparseval : (R / r0) ^ D * fhat0 * gamma0 ≤ f0) :
    omega * (R / 2) ^ D / rho ≤ omega * (r0 / 2) ^ D * (f0 / fhat0) := by
  have hscale : (R / r0) ^ D * fhat0 / rho ≤ f0 := by
    calc (R / r0) ^ D * fhat0 / rho
        = (R / r0) ^ D * fhat0 * (1 / rho) := by ring
      _ ≤ (R / r0) ^ D * fhat0 * gamma0 := by gcongr
      _ ≤ f0 := hparseval
  have hrhs_pos : 0 < (r0 / 2) ^ D * fhat0 := by positivity
  have hrew : (R / 2) ^ D = (R / r0) ^ D * (r0 / 2) ^ D := by
    rw [← mul_pow]
    congr 1
    field_simp [hr0.ne']
  rw [hrew]
  calc omega * ((R / r0) ^ D * (r0 / 2) ^ D) / rho
      = omega * (r0 / 2) ^ D * (((R / r0) ^ D * fhat0 / rho) / fhat0) := by
          field_simp [hfhat0.ne', hrho.ne']
    _ ≤ omega * (r0 / 2) ^ D * (f0 / fhat0) := by gcongr

-- Four-link hierarchy: Delta_lat <= C_stealth <= W_D <= Delta_LP.
theorem stealth_hierarchy_chain {dLat cSt wD dLP : ℝ}
    (h1 : dLat ≤ cSt) (h2 : cSt ≤ wD) (h3 : wD ≤ dLP) :
    dLat ≤ cSt ∧ cSt ≤ wD ∧ wD ≤ dLP ∧ dLat ≤ dLP :=
  ⟨h1, h2, h3, le_trans h1 (le_trans h2 h3)⟩

-- Exact collapse when Delta_lat = Delta_LP (covers D = 1, 2, 8, 24).
theorem stealth_hierarchy_collapse {dLat cSt wD dLP : ℝ}
    (h1 : dLat ≤ cSt) (h2 : cSt ≤ wD) (h3 : wD ≤ dLP) (heq : dLat = dLP) :
    cSt = dLat ∧ wD = dLat ∧ dLP = dLat := by
  exact ⟨by linarith, by linarith, heq.symm⟩

-- Exact D = 2 OpenAI (23 Sep 2026) sharp certificate gives Delta_LP,2 <= pi/(2*sqrt(3)) = Delta(A_2).
theorem planar_openai_cert_density :
    (Real.pi * (1 / 2 : ℝ) ^ 2) * (2 / Real.sqrt 3) = Real.pi / (2 * Real.sqrt 3) := by
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  field_simp [hs3.ne']

-- Exact D = 2 optimal exponent coefficient: 2*sqrt(2)*sqrt(2 * pi/(2*sqrt(3))) = sqrt(8*pi/sqrt(3)).
theorem exact_D2_exponent_coeff :
    expCoeff 2 (Real.pi / (2 * Real.sqrt 3)) = Real.sqrt (8 * Real.pi / Real.sqrt 3) := by
  unfold expCoeff
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  rw [show (Nat.factorial 2 : ℝ) = 2 by norm_num, show (1 : ℝ) / ((2 : ℕ) : ℝ) = (2 : ℝ)⁻¹ by norm_num]
  rw [show (2 : ℝ)⁻¹ = 1 / 2 by norm_num, ← Real.sqrt_eq_rpow]
  have h8 : 2 * Real.sqrt 2 = Real.sqrt 8 := by
    have h1 : (2 * Real.sqrt 2) ^ 2 = 8 := by
      have := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
      nlinarith
    have h2 : 0 ≤ 2 * Real.sqrt 2 := by positivity
    rw [← Real.sqrt_sq h2, h1]
  rw [h8, ← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 8)]
  congr 1
  field_simp [hs3.ne']

-- Exact D = 2 Parseval frame redundancy: (pi/(2*sqrt(3)))^{-1} = 2*sqrt(3)/pi > 11/10.
theorem D2_parseval_redundancy_gt :
    (11 : ℝ) / 10 < (Real.pi / (2 * Real.sqrt 3))⁻¹ := by
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  rw [inv_div]
  rw [div_lt_div_iff₀ (by norm_num : (0 : ℝ) < 10) hpi]
  have hpi_ub : Real.pi < 3.1416 := Real.pi_lt_d4
  have hs3_lb : (1.732 : ℝ) < Real.sqrt 3 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  nlinarith

-- Exact D = 20 non-lattice formal dual V_20^* strictly exceeds Lambda_20^*.
-- Ratio of stealthiness densities W(V_20^*) / Delta(Lambda_20) = 7^10 / 2^28 > 105/100.
theorem D20_nonlattice_ratio_exact :
    ((2 : ℝ) ^ (-(1 : ℝ) / 20) * Real.sqrt (7 / 2) / (2 : ℝ) ^ ((17 : ℝ) / 20)) ^ 20 =
      (7 : ℝ) ^ 10 / (2 : ℝ) ^ 28 := by
  have h2pos : (0 : ℝ) < 2 := by norm_num
  rw [div_pow, mul_pow]
  have h1 : ((2 : ℝ) ^ (-(1 : ℝ) / 20)) ^ (20 : ℕ) = (2 : ℝ) ^ (-1 : ℝ) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul h2pos.le]
    norm_num
  have h2 : (Real.sqrt (7 / 2)) ^ (20 : ℕ) = ((7 : ℝ) / 2) ^ (10 : ℕ) := by
    have : (Real.sqrt (7 / 2)) ^ (20 : ℕ) = ((Real.sqrt (7 / 2)) ^ 2) ^ 10 := by ring
    rw [this, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 7 / 2)]
  have h3 : ((2 : ℝ) ^ ((17 : ℝ) / 20)) ^ (20 : ℕ) = (2 : ℝ) ^ (17 : ℝ) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul h2pos.le]
    norm_num
  rw [h1, h2, h3]
  have h1' : (2 : ℝ) ^ (-1 : ℝ) = (2 : ℝ)⁻¹ := by rw [Real.rpow_neg_one]
  have h3' : (2 : ℝ) ^ (17 : ℝ) = (2 : ℝ) ^ (17 : ℕ) := by
    exact_mod_cast Real.rpow_natCast (2 : ℝ) 17
  rw [h1', h3']
  norm_num

theorem D20_nonlattice_strictly_beats_lambda20 :
    (105 : ℝ) / 100 < (7 : ℝ) ^ 10 / (2 : ℝ) ^ 28 := by
  norm_num

-- 2D-dimensional phase-space volume identity (Zator / Ian p. 3 remark):
-- vol_{2D}(Omega_E) / (2^D * Delta) = (1 / (D! * Delta)) * (E * sqrt(P) / (2 * sqrt(2)))^D,
-- where vol_{2D}(Omega_E) = (pi^D / D!) * (2 * P * E)^(D/2) * (E / (4 * pi^2))^(D/2).
theorem phase_space_volume_identity (D : ℕ) {E P Delta : ℝ}
    (hE : 0 < E) (hP : 0 < P) (hDelta : 0 < Delta) :
    ((Real.pi ^ D / (Nat.factorial D : ℝ)) * (2 * P * E) ^ ((D : ℝ) / 2) *
        (E / (4 * Real.pi ^ 2)) ^ ((D : ℝ) / 2)) / ((2 : ℝ) ^ D * Delta) =
      (1 / ((Nat.factorial D : ℝ) * Delta)) * (E * Real.sqrt P / (2 * Real.sqrt 2)) ^ D := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hfD : (0 : ℝ) < Nat.factorial D := Nat.cast_pos.mpr (Nat.factorial_pos D)
  have hprod : (2 * P * E) ^ ((D : ℝ) / 2) * (E / (4 * Real.pi ^ 2)) ^ ((D : ℝ) / 2) =
      (P * E ^ 2 / (2 * Real.pi ^ 2)) ^ ((D : ℝ) / 2) := by
    rw [← Real.mul_rpow (by positivity) (by positivity)]
    congr 1; field_simp [hpi.ne']; ring
  have hhalf : (P * E ^ 2 / (2 * Real.pi ^ 2)) ^ ((D : ℝ) / 2) =
      (E * Real.sqrt P / (Real.sqrt 2 * Real.pi)) ^ D := by
    have hsq : (E * Real.sqrt P / (Real.sqrt 2 * Real.pi)) ^ 2 = P * E ^ 2 / (2 * Real.pi ^ 2) := by
      have hp : Real.sqrt P ^ 2 = P := Real.sq_sqrt hP.le
      have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
      field_simp [hpi.ne', (Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 2)).ne']
      nlinarith
    rw [← hsq, ← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
    have hexp : ((2 : ℕ) : ℝ) * ((D : ℝ) / 2) = (D : ℝ) := by push_cast; ring
    rw [hexp, Real.rpow_natCast]
  rw [mul_assoc, hprod, hhalf]
  have hpi_cancel : Real.pi ^ D * (E * Real.sqrt P / (Real.sqrt 2 * Real.pi)) ^ D / (2 : ℝ) ^ D =
      (E * Real.sqrt P / (2 * Real.sqrt 2)) ^ D := by
    rw [← mul_pow, ← div_pow]
    congr 1
    have hs2 : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
    field_simp [hpi.ne', hs2]
  calc ((Real.pi ^ D / (Nat.factorial D : ℝ)) * (E * Real.sqrt P / (Real.sqrt 2 * Real.pi)) ^ D) /
          ((2 : ℝ) ^ D * Delta)
      = (1 / ((Nat.factorial D : ℝ) * Delta)) *
          (Real.pi ^ D * (E * Real.sqrt P / (Real.sqrt 2 * Real.pi)) ^ D / (2 : ℝ) ^ D) := by
          field_simp [hfD.ne', hDelta.ne']
    _ = (1 / ((Nat.factorial D : ℝ) * Delta)) * (E * Real.sqrt P / (2 * Real.sqrt 2)) ^ D := by
          rw [hpi_cancel]

-- Henry Cohn's Theorem 3 (log E_b) / E_b exponent-error identity (Eqs. 29 -> 30).
theorem thm3_log_eb_exponent_error (D : ℕ) {Eb C1 H : ℝ}
    (hEb : 1 < Eb) (hC1 : 0 < C1) (hH : 0 < H) :
    -Real.log (((C1 * Eb ^ ((D : ℝ) / 4 + 1) * Real.exp (-Eb / 2)) / H) ^ 2) =
      Eb * (1 - ((D : ℝ) / 2 + 2) * (Real.log Eb / Eb) - 2 * Real.log (C1 / H) / Eb) := by
  have hpos_pow : 0 < Eb ^ ((D : ℝ) / 4 + 1) := Real.rpow_pos_of_pos (by linarith) _
  have hpos_in : 0 < (C1 * Eb ^ ((D : ℝ) / 4 + 1) * Real.exp (-Eb / 2)) / H := by positivity
  rw [Real.log_pow, Nat.cast_ofNat]
  rw [show (C1 * Eb ^ ((D : ℝ) / 4 + 1) * Real.exp (-Eb / 2)) / H =
        (C1 / H) * Eb ^ ((D : ℝ) / 4 + 1) * Real.exp (-Eb / 2) by ring]
  rw [Real.log_mul (by positivity) (Real.exp_pos _).ne',
      Real.log_mul (by positivity) hpos_pow.ne',
      Real.log_rpow (by linarith),
      Real.log_exp]
  have hEbne : Eb ≠ 0 := by linarith
  field_simp [hEbne]
  ring

end Complex22WeightedStealth
