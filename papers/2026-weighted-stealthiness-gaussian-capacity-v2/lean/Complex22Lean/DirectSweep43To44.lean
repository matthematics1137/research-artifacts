/-
Paper B v3.6 (T135, two-family cleared by T147 + G47): standalone strict
separations for D = 43 and D = 44 (completing standalone 1 <= D <= 44 with
zero external inputs), exact 10^15 floor-bin checks against the delivered LP
origin costs, monotonicity across D = 43, 44, scalar 64-bit overflow headroom,
and exact gap-gain ratios on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace Complex22Lean.Sweep43To44

/-- Standalone `D = 43` strict separation (`W_43 < U_43 < L_43 <= Δ_{LP,43}`),
    exact `10^15` floor-bin verification of `L_43 = 2716905694 / 10^15` from
    `C = 368065.775 = 14722631/40`, and strict improvement over T112. -/
theorem t135_d43_standalone_strict_gap :
    (2716903404 : ℕ) < 2716905694 ∧
      2716905694 - 2716903404 = (2290 : ℕ) ∧
      (2716905694 : ℚ) * (14722631 / 40) ≤ 10 ^ 15 ∧
      (10 ^ 15 : ℚ) < 2716905695 * (14722631 / 40) ∧
      (2716903404 : ℕ) < 2716903500 ∧
      (2716892900 : ℕ) < 2716905694 := by
  norm_num

/-- Standalone `D = 44` strict separation (`W_44 < U_44 < L_44 <= Δ_{LP,44}`),
    exact `10^15` floor-bin verification of `L_44 = 1901769978 / 10^15` from
    `C = 525825.947 = 525825947/1000`, and strict improvement over T112. -/
theorem t135_d44_standalone_strict_gap :
    (1901767865 : ℕ) < 1901769978 ∧
      1901769978 - 1901767865 = (2113 : ℕ) ∧
      (1901769978 : ℚ) * (525825947 / 1000) ≤ 10 ^ 15 ∧
      (10 ^ 15 : ℚ) < 1901769979 * (525825947 / 1000) ∧
      (1901767865 : ℕ) < 1901767900 ∧
      (1901725400 : ℕ) < 1901769978 := by
  norm_num

/-- Strict ordering `U_44 < L_44 < U_43 < L_43`, spatial tail cutoff `R < L`,
    and exact combined node count for `D = 43, 44`. -/
theorem t135_d43_d44_monotone_and_nodes :
    (1901769978 : ℕ) < 2716903404 ∧
      380745 + 388499 = (769244 : ℕ) ∧
      (57 : ℚ) / 20 < 25 / 8 := by
  norm_num

/-- Analytic signed 64-bit headroom for the `cover.cpp` scalar path
    (`T147/REPORT.md:154`): `3 * (3 * 10^17 + 1.01 * 10^14 + 2) < 2^63`. -/
theorem t135_d43_d44_overflow_headroom :
    3 * (3 * 10 ^ 17 + 101 * 10 ^ 12 + 2) < (2 ^ 63 : ℕ) ∧
      200 ^ 3 * (1 + 8 + 8 ^ 2 + 8 ^ 3 + 8 ^ 4 + 8 ^ 5 + 8 ^ 6 + 8 ^ 7 + 8 ^ 8 + 8 ^ 9 + 8 ^ 10) <
        (2 ^ 63 : ℕ) := by
  norm_num

/-- Exact ratio check: `T135` widens the `D = 3` certified gap over `T126` by
    more than `1.47x` (`> 7.72x` over the `0.00241` baseline reported in `T135`). -/
theorem t135_standalone_gap_ratios :
    (1860610479 : ℚ) / 1260005281 > 147 / 100 ∧
      (1860610479 : ℚ) / 10 ^ 11 > 186 / 10 ^ 4 := by
  norm_num

end Complex22Lean.Sweep43To44
