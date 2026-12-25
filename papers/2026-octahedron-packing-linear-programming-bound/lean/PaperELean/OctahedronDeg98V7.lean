import Mathlib.Tactic

/-!
# Paper E v7 (`T165` / `T168`) — Degree-98 Regular Octahedron `< 0.947973791172280` & Period-152 `18/19`

Formalizes five exact rational and integer theorems from the two-family-cleared
Paper E v7 certificate (`T165`, verified by `replay-t165` 86.57s, `G56` `PASS WITH MINOR FIXES`,
and `T168` `PASS WITH MINOR FIXES` 88.30s):
1. Strict ordering `18/19 < U98_exact < U98 < U62 < U155 < U144 < U136 < Dostert 2017`,
   exact gaps (`U98_exact - 18/19 < 605370119647817650 / 10^21`, `U98 - 18/19 < 605370119648422 / 10^18`),
   `> 38.5898%` cut from `T158`, and `> 97.6301%` cut from Dostert 2017.
2. Exact unrestricted period-152 grid accounting: `4 * 38 = 152`, `8 * 152 = 1216`,
   `(6^3 / 6) * 4 / 152 = 18/19`, `78683 + 396 = 79079`, and `24 = 4 * 6`.
3. Exact Poisson `A + D` decomposition accounting at `U98` (`D` share `> 68.5869%`,
   `A` share `> 31.4130%`, residual `< 10^-9`).
4. Auxiliary scale-improvement caps for the three supplementary degree-18 checklists
   (`U98 - s_1 < 435 / 10^9`, `U98 - s_2 < 347 / 10^9`, `U98 - s_3 < 1017 / 10^9`).
5. Exact integer rank-65 determinant nonvanishing modulo `101`: `(-1063145 : ℤ) % 101 ≠ 0`
   with `1063145 = 101 * 10526 + 19`, plus `19 * U98 - 18 < 11502033 / 10^9`.

Note: The 411,700-control Bernstein trees (18,282 leaves), exact DFT orbits, and rank-65
modular elimination are verified independently by `replay-t165`, `G56`, and `T168`.
-/

namespace PaperELean.OctahedronDeg98V7

/-- 1. Degree-98 strict ordering, exact gaps over `18/19`, and cuts from `T158` and Dostert 2017. -/
theorem deg98_ratio_gap_and_cuts :
    let L : ℚ := 18 / 19
    let U98e : ℚ := 94797379117227939659696000299905 / 10^32
    let U98 : ℚ := 947973791172280 / 10^15
    let U62 : ℚ := 948354202465249 / 10^15
    let U155 : ℚ := 949207132012229 / 10^15
    let U144 : ℚ := 48600472940918532 / 50971283867782445
    let U136 : ℚ := 21600267205174272 / 22538921703728321
    let Dos : ℚ := 3891651 / 4000000
    L < U98e ∧ U98e < U98 ∧ U98 < U62 ∧ U62 < U155 ∧ U155 < U144 ∧ U144 < U136 ∧ U136 < Dos ∧
    U98e - L < 605370119647817650 / 10^21 ∧
    U98 - L < 605370119648422 / 10^18 ∧
    100 * (U62 - U98) / (U62 - L) > (385898 : ℚ) / 10000 ∧
    100 * (Dos - U98) / (Dos - L) > (976301 : ℚ) / 10000 := by
  norm_num

/-- 2. Exact unrestricted period-152 grid counts and base score `18/19`. -/
theorem period152_grid_accounting :
    4 * 38 = (152 : ℕ) ∧
    8 * 152 = (1216 : ℕ) ∧
    ((6 : ℚ)^3 / 6) * 4 / 152 = 18 / 19 ∧
    78683 + 396 = (79079 : ℕ) ∧
    (24 : ℕ) = 4 * 6 := by
  norm_num

/-- 3. Poisson `A + D` decomposition accounting at `U98` (`D > 68.5869%`, `A > 31.4130%`). -/
theorem poisson_ad_accounting_deg98 :
    let L : ℚ := 18 / 19
    let U98 : ℚ := 947973791172280 / 10^15
    let A_lo : ℚ := 200601586354008655949524 / 10^27
    let D_lo : ℚ := 437992144068862398977908 / 10^27
    let err_hi : ℚ := 229 / 10^30
    1 - L / U98 < A_lo + D_lo + (1 : ℚ) / 10^9 ∧
    err_hi < (23 : ℚ) / 10^29 ∧
    D_lo / (A_lo + D_lo) > (685869 : ℚ) / 10^6 ∧
    A_lo / (A_lo + D_lo) > (314130 : ℚ) / 10^6 := by
  norm_num

/-- 4. Auxiliary scale-improvement caps below the degree-98 certified upper ceiling. -/
theorem auxiliary_scale_improvement_caps :
    let U98 : ℚ := 947973791172280 / 10^15
    let s1 : ℚ := 947973356655117120 / 10^18
    let s2 : ℚ := 947973444765014890 / 10^18
    let s3 : ℚ := 947972774563996791 / 10^18
    U98 - s1 < (435 : ℚ) / 10^9 ∧
    U98 - s2 < (347 : ℚ) / 10^9 ∧
    U98 - s3 < (1017 : ℚ) / 10^9 := by
  norm_num

/-- 5. Exact rank-65 determinant nonvanishing modulo `101` and scaled excess over `18`. -/
theorem rigidity_det_nonzero_mod101 :
    (1063145 : ℤ) = 101 * 10526 + 19 ∧
    ((-1063145 : ℤ) % 101) ≠ 0 ∧
    (18 : ℚ) / 19 < (947973791172280 : ℚ) / 10^15 ∧
    19 * ((947973791172280 : ℚ) / 10^15) - 18 < (11502033 : ℚ) / 10^9 := by
  norm_num

end PaperELean.OctahedronDeg98V7
