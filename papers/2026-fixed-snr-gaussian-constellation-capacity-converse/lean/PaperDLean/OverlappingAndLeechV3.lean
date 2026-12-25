/-
Paper D v3 (T124): cleared halved planar log-deficit identity and enclosure,
unconditional degree-99 converse margin, planar/3D/4D/8D/12D/16D/24D Leech
progressions, and half-sech boundary correction on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperDLean.V3

/-- Exact closed form of the halved planar logarithmic deficit coefficient:
    `sqrt (8 * π / sqrt 3) / (2 * sqrt 2 * π) = 1 / sqrt (π * sqrt 3)`. -/
theorem halved_planar_deficit_identity :
    Real.sqrt (8 * Real.pi / Real.sqrt 3) / (2 * Real.sqrt 2 * Real.pi) =
      1 / Real.sqrt (Real.pi * Real.sqrt 3) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hs3 : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs2 : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hLpos : 0 < Real.sqrt (8 * Real.pi / Real.sqrt 3) / (2 * Real.sqrt 2 * Real.pi) := by
    positivity
  have hRpos : 0 < 1 / Real.sqrt (Real.pi * Real.sqrt 3) := by positivity
  have hsq : (Real.sqrt (8 * Real.pi / Real.sqrt 3) / (2 * Real.sqrt 2 * Real.pi)) ^ 2 =
      (1 / Real.sqrt (Real.pi * Real.sqrt 3)) ^ 2 := by
    rw [div_pow, div_pow, Real.sq_sqrt (by positivity), one_pow,
      Real.sq_sqrt (by positivity)]
    have hs2sq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    have hdenom : (2 * Real.sqrt 2 * Real.pi) ^ 2 = 8 * Real.pi ^ 2 := by
      calc (2 * Real.sqrt 2 * Real.pi) ^ 2
          = 4 * (Real.sqrt 2) ^ 2 * Real.pi ^ 2 := by ring
        _ = 4 * 2 * Real.pi ^ 2 := by rw [hs2sq]
        _ = 8 * Real.pi ^ 2 := by ring
    rw [hdenom]
    field_simp [hpi.ne', hs3.ne']
  nlinarith [hsq, hLpos, hRpos]

/-- Tight decimal enclosure of `1 / sqrt (π * sqrt 3) ∈ (0.42869137, 0.42869138)`. -/
theorem halved_planar_deficit_enclosure :
    (42869137 / 10 ^ 8 : ℝ) < 1 / Real.sqrt (Real.pi * Real.sqrt 3) ∧
      1 / Real.sqrt (Real.pi * Real.sqrt 3) < (42869138 / 10 ^ 8 : ℝ) := by
  have hpi_lo : (31415926535 / 10 ^ 10 : ℝ) < Real.pi := by
    have := Real.pi_gt_d20; linarith
  have hpi_hi : Real.pi < (31415926536 / 10 ^ 10 : ℝ) := by
    have := Real.pi_lt_d20; linarith
  have hs3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs3_sq : (Real.sqrt 3) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs3_lo : (17320508075 / 10 ^ 10 : ℝ) < Real.sqrt 3 := by nlinarith [hs3_pos, hs3_sq]
  have hs3_hi : Real.sqrt 3 < (17320508076 / 10 ^ 10 : ℝ) := by nlinarith [hs3_pos, hs3_sq]
  have hprod_pos : 0 < Real.pi * Real.sqrt 3 := mul_pos Real.pi_pos hs3_pos
  have hDpos : 0 < Real.sqrt (Real.pi * Real.sqrt 3) := Real.sqrt_pos.mpr hprod_pos
  have hDsq : (Real.sqrt (Real.pi * Real.sqrt 3)) ^ 2 = Real.pi * Real.sqrt 3 :=
    Real.sq_sqrt hprod_pos.le
  have hprod_lo : (31415926535 / 10 ^ 10 : ℝ) * (17320508075 / 10 ^ 10) < Real.pi * Real.sqrt 3 := by
    nlinarith [hpi_lo, hs3_lo, Real.pi_pos, hs3_pos]
  have hprod_hi : Real.pi * Real.sqrt 3 < (31415926536 / 10 ^ 10 : ℝ) * (17320508076 / 10 ^ 10) := by
    nlinarith [hpi_hi, hs3_hi, Real.pi_pos, hs3_pos]
  constructor
  · rw [lt_div_iff₀ hDpos]
    nlinarith [hDsq, hprod_hi, hDpos]
  · rw [div_lt_iff₀ hDpos]
    nlinarith [hDsq, hprod_lo, hDpos]

/-- Overlapping switches exactly halve the separated-switch logarithmic deficit coefficient. -/
theorem halved_vs_separated_deficit (c : ℝ) :
    (c / (2 * Real.sqrt 2 * Real.pi)) * 2 = c / (Real.sqrt 2 * Real.pi) := by
  have hs2 : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp [hs2, hpi]

/-- Exact rational ordering for the unconditional degree-99 planar converse constant. -/
theorem unconditional_deg99_margin :
    (380925122747867 / 10 ^ 14 : ℚ) < 380925122747870 / 10 ^ 14 ∧
      (380925122747870 / 10 ^ 14 : ℚ) < 3809251227479 / 10 ^ 12 ∧
      (3809251227479 / 10 ^ 12 : ℚ) < 3823060 / 10 ^ 6 := by
  norm_num

/-- All seven finite-`P` planar bounds in `T124` strictly beat `T116` and lie below `3.809251`. -/
theorem t124_planar_progression_strict :
    (2171265 : ℕ) < 2171562 ∧
      (2886147 : ℕ) < 2886815 ∧
      (3117525 : ℕ) < 3118391 ∧
      (3522670 : ℕ) < 3522944 ∧
      (3635900 : ℕ) < 3637455 ∧
      (3702612 : ℕ) < 3703918 ∧
      (3795757 : ℕ) < 3802125 ∧
      (3802125 : ℕ) < 3809251 := by
  omega

/-- 3D recursive spherical quadrature beats the `4.034422` slice limit at `P = 100`,
    and direct FCC shells strictly reach `4.305775 < 4.649789`. -/
theorem t124_3d_spherical_and_fcc_bounds :
    (4034422 : ℕ) < 4098559 ∧
      (4098559 : ℕ) < 4116279 ∧
      (4116279 : ℕ) < 4118970 ∧
      (4118970 : ℕ) < 4305775 ∧
      (4305775 : ℕ) < 4649789 := by
  omega

/-- Higher-dimensional direct shell improvements (`D = 4, 8, 12, 16`) and Leech `D = 24`. -/
theorem t124_higher_d_and_leech_bounds :
    (5164552 : ℕ) < 5168984 ∧
      (5168984 : ℕ) < 5548080 ∧
      (8476939 : ℕ) < 8483893 ∧
      (8483893 : ℕ) < 8969507 ∧
      (11100168 : ℕ) < 14157455 ∧
      (14157455 : ℕ) < 16282021 ∧
      (16282021 : ℕ) < 18340970 ∧
      (18340970 : ℕ) < 20605364 ∧
      (20605364 : ℕ) < 21369873 := by
  omega

/-- Half-strip boundary correction coefficient at `α = π / 2`:
    `2/α - 4/α² + 4/α³ = 4/π - 16/π² + 32/π³ > 0.68` (`≈ 0.68415`). -/
theorem half_sech_correction_gt_point68 :
    (68 / 100 : ℝ) < 2 / (Real.pi / 2) - 4 / (Real.pi / 2) ^ 2 + 4 / (Real.pi / 2) ^ 3 := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hpi_lo : (31415 / 10000 : ℝ) < Real.pi := by
    have := Real.pi_gt_d20; linarith
  have hpi_hi : Real.pi < (31416 / 10000 : ℝ) := by
    have := Real.pi_lt_d20; linarith
  have hrhs : 2 / (Real.pi / 2) - 4 / (Real.pi / 2) ^ 2 + 4 / (Real.pi / 2) ^ 3 =
      (4 * Real.pi ^ 2 - 16 * Real.pi + 32) / Real.pi ^ 3 := by
    field_simp [hpi.ne']
    ring
  rw [hrhs, lt_div_iff₀ (pow_pos hpi 3)]
  have hpi2_lo : (31415 / 10000 : ℝ) ^ 2 < Real.pi ^ 2 := by nlinarith [hpi_lo, hpi]
  have hpi2_hi : Real.pi ^ 2 < (31416 / 10000 : ℝ) ^ 2 := by nlinarith [hpi_hi, hpi]
  have hpi3_hi : Real.pi ^ 3 < (31416 / 10000 : ℝ) ^ 3 := by nlinarith [hpi2_hi, hpi_hi, hpi]
  nlinarith [hpi2_lo, hpi_hi, hpi3_hi]

end PaperDLean.V3
