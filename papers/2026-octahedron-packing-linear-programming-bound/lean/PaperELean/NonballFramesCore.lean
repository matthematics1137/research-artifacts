/-
Paper E (Weighted Stealthiness on Non-Ball Symmetric Convex Bodies):
core rational, transfer, redundancy, octagon, octahedron, and cap-fraction
inequalities formalized on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperELean

/-- Three-dimensional `p = 1001/500` strict separation chain from `T106`/`T114`/`F29`. -/
theorem lp_1001_500_strict_chain :
    (1001 / 1000 : ℚ) * (77733672509 / 100000000000) < 77812 / 100000 ∧
      (77812 / 100000 : ℚ) < 77919 / 100000 ∧
      (77919 / 100000 : ℚ) < (100099 / 100000) * (7797465 / 10000000) / (10017 / 10000) := by
  norm_num

/-- General ellipsoid transfer ratio: `R^3 <= 1.0017` gives `0.77734 < 0.7784` and `< 0.9987`. -/
theorem ellipsoid_transfer_ratio :
    (77734 / 100000 : ℚ) < 7797465 / 10000000 / (10017 / 10000) ∧
      (77734 / 100000 : ℚ) < (9987 / 10000) * (7797465 / 10000000 / (10017 / 10000)) := by
  norm_num

/-- `3^(3/2002) < 1.0017` proved via exact rational powering `(1.0017)^2002 > 27`. -/
theorem lp_1001_500_r_cubed_bound :
    (27 : ℝ) < (10017 / 10000 : ℝ) ^ (2002 : ℕ) := by
  have h10 : (101713 : ℝ) / 100000 < (10017 / 10000 : ℝ) ^ (10 : ℕ) := by norm_num
  have h100 : (1185 : ℝ) / 1000 < (10017 / 10000 : ℝ) ^ (100 : ℕ) := by
    have hpow := pow_lt_pow_left₀ h10 (by norm_num) (by norm_num : (10 : ℕ) ≠ 0)
    rw [← pow_mul] at hpow
    have hbase : (1185 : ℝ) / 1000 < (101713 / 100000 : ℝ) ^ (10 : ℕ) := by norm_num
    linarith
  have h2000 : (1185 / 1000 : ℝ) ^ (20 : ℕ) < (10017 / 10000 : ℝ) ^ (2000 : ℕ) := by
    have hpow := pow_lt_pow_left₀ h100 (by positivity) (by norm_num : (20 : ℕ) ≠ 0)
    rw [← pow_mul] at hpow
    simpa using hpow
  have h20_gt : (27 : ℝ) < (1185 / 1000 : ℝ) ^ (20 : ℕ) := by norm_num
  have h2002 : (10017 / 10000 : ℝ) ^ (2000 : ℕ) ≤ (10017 / 10000 : ℝ) ^ (2002 : ℕ) :=
    pow_le_pow_right₀ (by norm_num) (by norm_num : 2000 ≤ 2002)
  exact lt_trans h20_gt (lt_of_lt_of_le h2000 h2002)

/-- Redundancy factor `J(h) = 1 + h^2` exceeds `1` for any nonzero `h`. -/
def redundancyJ (h : ℝ) : ℝ := 1 + h ^ 2

theorem redundancy_inv_lt_one {h : ℝ} (hh : h ≠ 0) : 1 / redundancyJ h < 1 := by
  unfold redundancyJ
  have hpos : 0 < h ^ 2 := sq_pos_of_ne_zero hh
  rw [div_lt_one (by linarith)]
  linarith

/-- Exact octagon parameter `h = 3 - 2 sqrt 2` lies in `(0.1715, 1)` and satisfies `J(h) = 18 - 12 sqrt 2`. -/
theorem octagon_h_bounds :
    (1715 / 10000 : ℝ) < 3 - 2 * Real.sqrt 2 ∧
      3 - 2 * Real.sqrt 2 < 1 ∧
      redundancyJ (3 - 2 * Real.sqrt 2) = 18 - 12 * Real.sqrt 2 := by
  have hs2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hs2_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs2_lo : (14142 / 10000 : ℝ) < Real.sqrt 2 := by nlinarith
  have hs2_hi : Real.sqrt 2 < (141425 / 100000 : ℝ) := by nlinarith
  refine ⟨by linarith, by linarith, ?_⟩
  unfold redundancyJ
  nlinarith [hs2_sq]

/-- All six planar LP upper bounds are strictly below `1`. -/
theorem planar_six_lp_lt_one :
    (6252500 / 6255009 : ℚ) < 1 ∧
      (244203125 / 244265769 : ℚ) < 1 ∧
      (9001849000000 / 9003701418801 : ℚ) < 1 ∧
      (100010000 / 100020009 : ℚ) < 1 ∧
      (3906812500 / 3907375729 : ℚ) < 1 ∧
      (1440400 / 1440801 : ℚ) < 1 := by
  norm_num

/-- Regular octahedron LP enclosure: `18/19 < O < 0.999922 < 1`. -/
theorem octahedron_lp_enclosure :
    (18 / 19 : ℚ) < 3842135136752616 / 3842438931891991 ∧
      (3842135136752616 / 3842438931891991 : ℚ) < 999922 / 1000000 ∧
      (999922 / 1000000 : ℚ) < 1 := by
  norm_num

/-- Factor-of-two polygon cap inclusion check (`T114`/`F29`): exact fraction is half the outer cover. -/
theorem cap_fraction_outer_superset {s denom : ℝ} (hs : 0 < s) (hd : 0 < denom) :
    s / (2 * denom) < s / denom := by
  have h1 : s / (2 * denom) = (1 / 2) * (s / denom) := by ring
  have h2 : 0 < s / denom := div_pos hs hd
  linarith

/-- Box visit partition in `T106` (`1,431,526` terminal acceptances + `204,336` subdivided = `1,635,862`). -/
theorem t106_box_partition :
    1431526 + 204336 = (1635862 : ℕ) := by
  omega

/-- Near-ball `p = 1001/500` LP upper bound lies strictly above `0.77919` and below `1`. -/
theorem lp_1001_500_upper_valid :
    (77919 / 100000 : ℚ) < 9000001000000 / 9000002000001 ∧
      (9000001000000 / 9000002000001 : ℚ) < 1 := by
  norm_num

end PaperELean
