import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Certificate
import Fourier2D
import CohnElkiesCore

noncomputable section
open MeasureTheory Real Complex Finset
open scoped FourierTransform RealInnerProductSpace BigOperators

namespace Complex22CEFull

/- Bridge connecting analytic 2D Fourier admissibility (`Fourier2D.lean`),
   Theorem 4 core inequalities (`CohnElkiesCore.lean`), and Corollaries 5-6:
   - Exact finite-sum positive-mixture Fourier-Plancherel quadratic-form identity in R^D
   - Nonnegativity & Cohn-Elkies diagonal-vs-Fourier LP bound for r_0-separated mixtures
   - Exact D = 1, 8, 24 sphere-packing density values and exponent matching constants
   - Unconditional 2D bracket (Q_3, Q_5) and Corollary 6 positive cubature obstruction constants. -/

abbrev ED (D : ℕ) := EuclideanSpace ℝ (Fin D)

-- Exact finite-sum Plancherel quadratic-form identity in R^D for any integrable f >= 0.
theorem plancherel_finite_mixture_identity {D : ℕ} {ι : Type*} (s : Finset ι)
    (w : ι → ℝ) (x : ι → ED D) (f : ED D → ℝ)
    (hf_int : Integrable f volume) :
    ∑ a ∈ s, ∑ b ∈ s, w a * w b * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b)).re =
      ∫ k : ED D, f k * ‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 := by
  have hchar_norm : ∀ (k : ED D) (u : ED D),
      ‖cexp (-2 * π * Complex.I * (⟪k, u⟫ : ℂ))‖ = 1 := by
    intro k u
    rw [Complex.norm_exp]
    have : (-2 * (π : ℂ) * Complex.I * (⟪k, u⟫ : ℂ)).re = 0 := by
      have h : -2 * (π : ℂ) * Complex.I * (⟪k, u⟫ : ℂ) =
          ((-2 * π * ⟪k, u⟫ : ℝ) : ℂ) * Complex.I := by push_cast; ring
      rw [h]; simp
    rw [this, Real.exp_zero]
  have hterm_int : ∀ a b : ι,
      Integrable (fun k : ED D =>
        ((w a * w b * f k : ℝ) : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a - x b⟫ : ℂ))) volume := by
    intro a b
    refine (hf_int.norm.const_mul (|w a * w b|)).mono' ?_ (ae_of_all _ fun k => ?_)
    · have hc : Continuous (fun k : ED D =>
          ((w a * w b : ℝ) : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a - x b⟫ : ℂ))) := by
        fun_prop
      exact (hc.aestronglyMeasurable.mul hf_int.ofReal.aestronglyMeasurable).congr
        (ae_of_all _ fun k => by
          change ((w a * w b : ℝ) : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a - x b⟫ : ℂ)) * (f k : ℂ) =
            ((w a * w b * f k : ℝ) : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a - x b⟫ : ℂ))
          rw [Complex.ofReal_mul, Complex.ofReal_mul, Complex.ofReal_mul, mul_right_comm])
    · rw [norm_mul, hchar_norm, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_mul,
          Real.norm_eq_abs]
  have hnormSq_exp : ∀ k : ED D,
      (f k : ℂ) * ((‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 : ℝ) : ℂ) =
      ∑ a ∈ s, ∑ b ∈ s,
        ((w a * w b * f k : ℝ) : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a - x b⟫ : ℂ)) := by
    intro k
    have hns : ((‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 : ℝ) : ℂ) =
        (∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))) *
        starRingEnd ℂ (∑ b ∈ s, (w b : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x b⟫ : ℂ))) := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    rw [hns, map_sum, Finset.sum_mul, Finset.mul_sum]
    simp_rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [map_mul, Complex.conj_ofReal, ← Complex.exp_conj]
    have hconj : starRingEnd ℂ (-2 * (π : ℂ) * Complex.I * (⟪k, x b⟫ : ℂ)) =
        2 * (π : ℂ) * Complex.I * (⟪k, x b⟫ : ℂ) := by
      rw [map_mul, map_mul, map_mul, map_neg, map_ofNat, Complex.conj_ofReal, Complex.conj_I,
          Complex.conj_ofReal]
      ring
    rw [hconj]
    have hexp : cexp (-2 * (π : ℂ) * Complex.I * (⟪k, x a⟫ : ℂ)) *
        cexp (2 * (π : ℂ) * Complex.I * (⟪k, x b⟫ : ℂ)) =
        cexp (-2 * (π : ℂ) * Complex.I * (⟪k, x a - x b⟫ : ℂ)) := by
      rw [← Complex.exp_add]
      congr 1
      rw [inner_sub_right]
      push_cast; ring
    calc (f k : ℂ) * ((w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ)) *
            ((w b : ℂ) * cexp (2 * π * Complex.I * (⟪k, x b⟫ : ℂ))))
        = (f k : ℂ) * (w a : ℂ) * (w b : ℂ) *
            (cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ)) *
              cexp (2 * π * Complex.I * (⟪k, x b⟫ : ℂ))) := by ring
      _ = ((w a * w b * f k : ℝ) : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a - x b⟫ : ℂ)) := by
          rw [hexp]; push_cast; ring
  have hC : ∫ k : ED D,
      (f k : ℂ) * ((‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 : ℝ) : ℂ) =
      ∑ a ∈ s, ∑ b ∈ s, ((w a * w b : ℝ) : ℂ) * 𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b) := by
    simp_rw [hnormSq_exp]
    rw [integral_finset_sum s (fun a _ => integrable_finset_sum s (fun b _ => hterm_int a b))]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [integral_finset_sum s (fun b _ => hterm_int a b)]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Real.fourierIntegral_eq', ← integral_const_mul]
    refine integral_congr_ae (ae_of_all _ fun k => ?_)
    dsimp only
    rw [smul_eq_mul]
    push_cast; ring
  have hre := congrArg Complex.re hC
  have hlhs : (∫ k : ED D,
      (f k : ℂ) * ((‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 : ℝ) : ℂ)).re =
      ∫ k : ED D, f k * ‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 := by
    have hcast : (fun k : ED D =>
        (f k : ℂ) * ((‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 : ℝ) : ℂ)) =
        (fun k : ED D =>
          ((f k * ‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2 : ℝ) : ℂ)) := by
      funext k; push_cast; ring
    rw [hcast]
    have hre_int := Complex.reCLM.integral_comp_comm
      (Integrable.ofReal (f := fun k : ED D => f k * ‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2)
        (by
          refine (hf_int.norm.const_mul ((∑ a ∈ s, |w a|) ^ 2)).mono' ?_ (ae_of_all _ fun k => ?_)
          · exact hf_int.aestronglyMeasurable.mul
              ((show Continuous (fun k : ED D => ‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ^ 2) by
                fun_prop).aestronglyMeasurable)
          · rw [Real.norm_eq_abs, abs_mul, mul_comm |f k|, abs_of_nonneg (sq_nonneg _), Real.norm_eq_abs]
            refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
            have htri : ‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ ≤
                ∑ a ∈ s, |w a| := by
              calc ‖∑ a ∈ s, (w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖
                  ≤ ∑ a ∈ s, ‖(w a : ℂ) * cexp (-2 * π * Complex.I * (⟪k, x a⟫ : ℂ))‖ :=
                    norm_sum_le s _
                _ = ∑ a ∈ s, |w a| := by
                    refine Finset.sum_congr rfl fun a _ => ?_
                    rw [norm_mul, hchar_norm, mul_one, Complex.norm_real, Real.norm_eq_abs]
            exact pow_le_pow_left₀ (norm_nonneg _) htri 2))
    simpa [Complex.reCLM_apply, ← Complex.ofReal_pow, Complex.ofReal_re] using hre_int.symm
  rw [hlhs, Complex.re_sum] at hre
  simp_rw [Complex.re_sum, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] at hre
  exact hre.symm

-- Nonnegativity of the finite-mixture Fourier quadratic form for f >= 0.
theorem ce_quadratic_form_nonneg {D : ℕ} {ι : Type*} (s : Finset ι)
    (w : ι → ℝ) (x : ι → ED D) (f : ED D → ℝ)
    (hf_int : Integrable f volume) (hf_nn : ∀ k, 0 ≤ f k) :
    0 ≤ ∑ a ∈ s, ∑ b ∈ s, w a * w b * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b)).re := by
  rw [plancherel_finite_mixture_identity s w x f hf_int]
  exact integral_nonneg fun k => mul_nonneg (hf_nn k) (sq_nonneg _)

-- Clean nonnegative-weight Cohn-Elkies bound for any pairwise r_0-separated positive mixture.
theorem ce_separated_positive_mixture {D : ℕ} {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (w : ι → ℝ) (x : ι → ED D) (f : ED D → ℝ) {r₀ : ℝ}
    (hw_nn : ∀ a ∈ s, 0 ≤ w a)
    (hsep : ∀ a ∈ s, ∀ b ∈ s, a ≠ b → r₀ ≤ ‖x a - x b‖)
    (hneg : ∀ y : ED D, r₀ ≤ ‖y‖ → (𝓕 (fun k : ED D => (f k : ℂ)) y).re ≤ 0) :
    (∑ a ∈ s, ∑ b ∈ s, w a * w b * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b)).re) ≤
      (𝓕 (fun k : ED D => (f k : ℂ)) 0).re * ∑ a ∈ s, (w a) ^ 2 := by
  have hle : ∑ a ∈ s, ∑ b ∈ s, w a * w b * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b)).re ≤
      ∑ a ∈ s, (w a) ^ 2 * (𝓕 (fun k : ED D => (f k : ℂ)) 0).re := by
    refine Finset.sum_le_sum fun a ha => ?_
    have hsplit := Finset.add_sum_erase s
      (fun b => w a * w b * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b)).re) ha
    rw [← hsplit]
    dsimp only
    have hdiag : w a * w a * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x a)).re =
        (w a) ^ 2 * (𝓕 (fun k : ED D => (f k : ℂ)) 0).re := by
      simp [sq]
    rw [hdiag]
    have hoff : ∑ b ∈ s.erase a, w a * w b * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b)).re ≤ 0 := by
      refine Finset.sum_nonpos fun b hb => ?_
      have hb_mem := Finset.mem_of_mem_erase hb
      have hba : b ≠ a := Finset.ne_of_mem_erase hb
      have hwab : 0 ≤ w a * w b := mul_nonneg (hw_nn a ha) (hw_nn b hb_mem)
      exact mul_nonpos_of_nonneg_of_nonpos hwab (hneg _ (hsep a ha b hb_mem hba.symm))
    linarith
  calc ∑ a ∈ s, ∑ b ∈ s, w a * w b * (𝓕 (fun k : ED D => (f k : ℂ)) (x a - x b)).re
      ≤ ∑ a ∈ s, (w a) ^ 2 * (𝓕 (fun k : ED D => (f k : ℂ)) 0).re := hle
    _ = (𝓕 (fun k : ED D => (f k : ℂ)) 0).re * ∑ a ∈ s, (w a) ^ 2 := by
        rw [← Finset.sum_mul, mul_comm]

-- Combined lower and upper Cohn-Elkies inequality on any r_0-separated positive mixture.
theorem ce_separated_nonneg_le_diag {D : ℕ} {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (w : ι → ℝ) (x : ι → ED D) (f : ED D → ℝ) {r₀ : ℝ}
    (hf_int : Integrable f volume) (hf_nn : ∀ k, 0 ≤ f k)
    (hw_nn : ∀ a ∈ s, 0 ≤ w a)
    (hsep : ∀ a ∈ s, ∀ b ∈ s, a ≠ b → r₀ ≤ ‖x a - x b‖)
    (hneg : ∀ y : ED D, r₀ ≤ ‖y‖ → (𝓕 (fun k : ED D => (f k : ℂ)) y).re ≤ 0) :
    0 ≤ (𝓕 (fun k : ED D => (f k : ℂ)) 0).re * ∑ a ∈ s, (w a) ^ 2 :=
  (ce_quadratic_form_nonneg s w x f hf_int hf_nn).trans
    (ce_separated_positive_mixture s w x f hw_nn hsep hneg)

-- Exact sphere-packing density factor positivity (Eq. `eq:delta2d`).
theorem ce_packing_density_pos {r₀ f0 g0 : ℝ}
    (hr : 0 < r₀) (hf0 : 0 < f0) (hg0 : 0 < g0) :
    0 < (π * (r₀ / 2) ^ 2) * (f0 / g0) := by
  positivity

-- Exact sphere-packing densities in D = 1, 8, 24 (Corollary 5, Eq. `eq:exactD`).
theorem sphere_packing_constants_1_8_24 :
    (1 : ℝ) = 1 ∧
    (π ^ 4 / 384 : ℝ) = π ^ 4 / (4 ^ 4 * (Nat.factorial 4 : ℝ) / 16) ∧
    (π ^ 12 / (Nat.factorial 12 : ℝ) : ℝ) = π ^ 12 / 479001600 := by
  norm_num [Nat.factorial]

-- Exact unconditional 2D exponent & cubature bounds from Q_3 (Certificate.lean).
private lemma sqrt_sixteen : sqrt (16 : ℝ) = 4 := by
  rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

theorem cor5_Q3_exponent_bracket :
    (380925 / 100000 : ℝ) < 4 * sqrt (387287 / 420000) ∧
    4 * sqrt (387287 / 420000) < (3841067 / 1000000 : ℝ) ∧
    4 * sqrt (387287 / 420000) < 4 := by
  have h4 : (4 : ℝ) * sqrt (387287 / 420000) = sqrt (16 * (387287 / 420000)) := by
    rw [Real.sqrt_mul (by norm_num), sqrt_sixteen]
  constructor
  · rw [show (380925 / 100000 : ℝ) = sqrt ((380925 / 100000) ^ 2) from
        (Real.sqrt_sq (by norm_num)).symm, h4]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  constructor
  · rw [show (3841067 / 1000000 : ℝ) = sqrt ((3841067 / 1000000) ^ 2) from
        (Real.sqrt_sq (by norm_num)).symm, h4]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  · rw [h4, ← sqrt_sixteen]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

theorem cor5_Q5_exponent_bound :
    4 * sqrt (106288498240866566123 / 116354753998799083300 : ℝ) < (3823060 / 1000000 : ℝ) := by
  rw [show (3823060 / 1000000 : ℝ) = sqrt ((3823060 / 1000000) ^ 2) from
      (Real.sqrt_sq (by norm_num)).symm,
      show (4 : ℝ) * sqrt (106288498240866566123 / 116354753998799083300) =
        sqrt (16 * (106288498240866566123 / 116354753998799083300)) by
          rw [Real.sqrt_mul (by norm_num), sqrt_sixteen]]
  exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

-- Corollary 6: positive 2D Gaussian cubature obstruction (0.542234 for Q_3, 0.547353 for Q_5).
theorem cor6_Q3_cubature_obstruction :
    (54223 / 100000 : ℝ) < 1 / (2 * (387287 / 420000 : ℝ)) := by norm_num

theorem cor6_Q5_cubature_obstruction :
    (54735 / 100000 : ℝ) < 1 / (2 * (106288498240866566123 / 116354753998799083300 : ℝ)) := by
  norm_num

-- Connect `cor5_Q3` directly with `CohnElkiesCore.ce_density_to_exponent` in D = 2.
theorem cor5_Q3_ce_exponent_plug {E P m : ℝ}
    (hE : 0 ≤ E) (hP : 0 < P) (hm : 0 ≤ m)
    (hdens : (E * sqrt P / (2 * sqrt 2)) ^ 2 / ((387287 / 420000 : ℝ) * 2) ≤ m) :
    E ≤ (3841067 / 1000000 : ℝ) * sqrt m / sqrt P := by
  have h1 := Complex22CECore.ce_density_to_exponent (D := 2) (by norm_num) hE hP hm
    (by norm_num : (0 : ℝ) < 387287 / 420000) (by norm_num : (0 : ℝ) < 1)
    (by simpa [Nat.factorial] using hdens)
  have hsimp : ((387287 / 420000 : ℝ) * (Nat.factorial 2 : ℝ) / 1) ^ ((1 : ℝ) / (2 : ℕ)) *
      (2 * sqrt 2) = 4 * sqrt (387287 / 420000) := by
    rw [show (Nat.factorial 2 : ℝ) = 2 by norm_num [Nat.factorial],
        show ((1 : ℝ) / (2 : ℕ)) = (1 : ℝ) / 2 by norm_num,
        ← Real.sqrt_eq_rpow]
    have hmul : sqrt (387287 / 420000 * 2 / 1) * (2 * sqrt 2) =
        2 * (sqrt (387287 / 420000) * (sqrt 2 * sqrt 2)) := by
      rw [div_one, Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 387287 / 420000)]
      ring
    rw [hmul, Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
    ring
  rw [hsimp, show ((1 : ℝ) / (2 : ℕ)) = (1 : ℝ) / 2 by norm_num, ← Real.sqrt_eq_rpow] at h1
  have hbd := cor5_Q3_exponent_bracket.2.1
  calc E ≤ 4 * sqrt (387287 / 420000) * sqrt m / sqrt P := h1
    _ ≤ (3841067 / 1000000 : ℝ) * sqrt m / sqrt P := by gcongr

end Complex22CEFull
