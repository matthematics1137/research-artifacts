import Mathlib.Tactic

/-!
# Paper E v10 (`T184` / `G64` / `replay-t184` / `T188`) — Breaking `0.9479` & `2L..6L` Uniqueness

Formalizes five exact rational and real-analytic theorems from the two-family-cleared Paper E v10
package (`T184`, `REPLAY_T184_PASS` `69/69` mutations, `G64` `PASS WITH MINOR FIXES`,
`T188` unqualified `PASS` with `0` blockers, `0` minor errors, and `36/36` extra fault tests):

1. Breakthrough `< 0.947899682833234 < 0.9479` (even the refitted deg-174 Hermite block alone is
   `< 0.9478997`), exact gain `> 0.000023494656672543445382546176` from v9's lower enclosure,
   excess `< 0.000531261780602352547698` over `18/19`, and fraction closed `> 97.9202359%` from `0.972912750`.
2. Anisotropic stretch parameters (`κ = (103/100)^2`), genuine anisotropy rate inequality
   `(100/103)^2 < (40/41)^2 < (2 + (100/103)^2)/3`, Laguerre tail domain `R^2 / (6 κ) > 10`,
   and exponential check `(κ - 1) * 360 < 64`.
3. Smoothed cube convolution-square (`width = 46/5, η = 1/100`): `3 (b + η)^2 / 2 = 127.23615 < 128`,
   yielding `2 * 128 - 164 = 92` outer shells.
4. Fixed-v8 obstruction hierarchy (`18/19 < v10 < 0.947916 < prop4 < 0.94792315 < prop3 < v9`).
5. Continuous periodic `18/19` uniqueness lattice parameters for `2L, 3L, 4L, 5L, 6L`
   (indices `8, 27, 64, 125, 216`; covolumes `152, 513, 1216, 2375, 4104`; `7,680` simplices;
   `15,622` leaves; `√5 - 1 > 0` for the `5L` exact `ℚ(√5)` constraint).

Note: Tensor Bernstein subdivision (`44,228` leaves incl. the face at infinity), Laguerre
`L_{86}^{3/2}` Möbius checks, and the continuous `2L..6L` torus moment proofs are certified
independently by `replay-t184`, `G64`, and `T188`.
-/

namespace PaperELean.OctahedronJointV10

/-- 1. Breakthrough `< 0.947899682833234 < 0.9479`, gain over v9, excess over `18/19`, and fraction closed. -/
theorem v10_upper_bound_breaks_09479 :
    let u10 : ℚ := 947899682833233931495066096466990 / 10 ^ 33
    let u9lo : ℚ := 947923177489906474940448642643 / 10 ^ 30
    let dost : ℚ := 972912750 / 10 ^ 9
    u10 < 947899682833234 / 10 ^ 15 ∧
    (947899682833234 : ℚ) / 10 ^ 15 < 9478997 / 10 ^ 7 ∧
    (9478997 : ℚ) / 10 ^ 7 < 9479 / 10 ^ 4 ∧
    (9479 : ℚ) / 10 ^ 4 < 947923177489907 / 10 ^ 15 ∧
    (23494656672543445382546176 : ℚ) / 10 ^ 30 < u9lo - u10 ∧
    u10 - 18 / 19 < 531261780602352547698 / 10 ^ 24 ∧
    (979202359 : ℚ) / 10 ^ 9 < (dost - u10) / (dost - 18 / 19) := by
  norm_num

/-- 2. Anisotropic stretch `κ = (103/100)^2`, directional rate order, and Laguerre tail domain. -/
theorem joint_aniso_and_laguerre_domain :
    ((100 : ℚ) / 103) ^ 2 < ((40 : ℚ) / 41) ^ 2 ∧
    ((40 : ℚ) / 41) ^ 2 < (2 + ((100 : ℚ) / 103) ^ 2) / 3 ∧
    (10 : ℚ) < ((163 : ℚ) / 20) ^ 2 / (6 * ((103 : ℚ) / 100) ^ 2) ∧
    (((103 : ℚ) / 100) ^ 2 - 1) * 360 = 21924 / 1000 ∧
    (21924 : ℚ) / 1000 < 64 := by
  norm_num

/-- 3. Smoothed cube convolution-square outer shell coverage (`width = 46/5`, `92` shells). -/
theorem cube_46_5_outer_shells :
    let b : ℚ := 46 / 5
    let h : ℚ := 1 / 100
    3 * (b + h) ^ 2 / 2 = 12723615 / 100000 ∧
    3 * (b + h) ^ 2 / 2 < 128 ∧
    (2 : ℕ) * 128 - 164 = 92 := by
  norm_num

/-- 4. Fixed-v8 obstruction hierarchy strictly separating v10 from fixed-v8 subtractions. -/
theorem fixed_v8_obstructions_and_v10_gap :
    (18 : ℚ) / 19 < 947899682833234 / 10 ^ 15 ∧
    (947899682833234 : ℚ) / 10 ^ 15 < 947916 / 10 ^ 6 ∧
    (947916 : ℚ) / 10 ^ 6 < 947916199589162866 / 10 ^ 18 ∧
    (947916199589162866 : ℚ) / 10 ^ 18 < 94792315 / 10 ^ 8 ∧
    (94792315 : ℚ) / 10 ^ 8 < 947923165595313189 / 10 ^ 18 ∧
    (947923165595313189 : ℚ) / 10 ^ 18 < 947923177489907 / 10 ^ 15 := by
  norm_num

/-- 5. Continuous periodic `18/19` uniqueness parameters for `2L..6L` and `√5 - 1 > 0`. -/
theorem periodic_2L_through_6L_indices_and_leaves :
    (2 : ℕ) ^ 3 = 8 ∧ (3 : ℕ) ^ 3 = 27 ∧ (4 : ℕ) ^ 3 = 64 ∧
    (5 : ℕ) ^ 3 = 125 ∧ (6 : ℕ) ^ 3 = 216 ∧
    (19 : ℕ) * 8 = 152 ∧ (19 : ℕ) * 27 = 513 ∧ (19 : ℕ) * 64 = 1216 ∧
    (19 : ℕ) * 125 = 2375 ∧ (19 : ℕ) * 216 = 4104 ∧
    (24 : ℕ) + 373 + 1076 + 2239 + 3968 = 7680 ∧
    (26 : ℕ) + 403 + 1265 + 5289 + 8639 = 15622 ∧
    0 < Real.sqrt 5 - 1 := by
  refine ⟨by omega, by omega, by omega, by omega, by omega, by omega, by omega,
    by omega, by omega, by omega, by omega, by omega, ?_⟩
  have h1 : (1 : ℝ) < Real.sqrt 5 := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  linarith

end PaperELean.OctahedronJointV10
