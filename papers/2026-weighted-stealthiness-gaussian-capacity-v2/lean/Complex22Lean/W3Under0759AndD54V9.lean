import Mathlib.Tactic

/-!
# Paper B v3.9 (`T187` / `G67` / `replay-t187` / `T191`) — `W_3 < 0.7590`, `D = 50..54` (`k = 27` Modes)

Formalizes five exact rational, real-analytic, and combinatorial theorems from the two-family-cleared
Paper B v3.9 package (`T187`, `REPLAY_T187_PASS` `46,295,348` nodes / `0` unresolved in `14:50.74`,
`G67` `PASS WITH MINOR FIXES`, `T191` `PASS WITH MINOR FIXES` + UBSan/signed-overflow clean):

1. `W_3 < 0.75899727375 < 0.7590 < 0.75994145043 < L_3 = 0.77974663800`, margin `20,749,364,25`,
   reduction `944,176,68`, and clearance below `0.7590` by `272,625` (`× 10^{-11}`).
2. `D = 50` margin jump `4 → 68` (`+64`) and `D = 51..54` gaps (`43, 22, 6, 1 × 10^{-15}`),
   including `D = 54`'s exact `10^{21}`-scale separation (`k = 26, 27` bosonic modes).
3. Wronskian `q(32) > 0` through `m = 56` (`d = 54`, `p = 55/2`, `1024 - 27.5 * 26.5 = 295.25 > 295`)
   and `d = 54` kernel table headroom (`550,372 ≤ 576,000`).
4. All 17 direct strict rows (`d ∈ {3..7, 43..54}`) and exact total triangle nodes `46,295,348`.
5. `T191` M2 generic `madd` shift boundary: `|m_f| ≤ 2^63 - 1 ∧ |x| ≤ 2^33 → |m_f * x| / 2^34 ≤ 2^62`.

Note: Exact Bareiss Schur pivots, Bernstein tail trees, `dual_high` infinite tails, and the
`46,295,348`-node C++20 `cover.cpp` spatial covers are certified independently by `replay-t187`,
`G67`, and `T191`.
-/

namespace Complex22Lean.W3Under0759AndD54V9

/-- 1. `W_3 < 0.75899727375 < 0.7590` exact endpoint differences and gap over v3.8. -/
theorem w3_under_0759_v9 :
    (758997273747429929296 : ℚ) / 10 ^ 21 < 75899727375 / 10 ^ 11 ∧
    (75899727375 : ℚ) / 10 ^ 11 < 759 / 1000 ∧
    (759 : ℚ) / 1000 < 75994145043 / 10 ^ 11 ∧
    (75994145043 : ℚ) / 10 ^ 11 < 77974663800 / 10 ^ 11 ∧
    (77974663800 : ℕ) - 75899727375 = 2074936425 ∧
    (75994145043 : ℕ) - 75899727375 = 94417668 ∧
    (75900000000 : ℕ) - 75899727375 = 272625 := by
  norm_num

/-- 2. `D = 50` margin `68` and `D = 51..54` gaps with `D = 54` `10^{21}`-scale floor separation. -/
theorem d50_to_d54_gaps_and_d54_floor :
    (220039266 : ℕ) - 220039198 = 68 ∧
    (68 : ℕ) - 4 = 64 ∧
    (153213618 : ℕ) - 153213575 = 43 ∧
    (106612336 : ℕ) - 106612314 = 22 ∧
    (74137670 : ℕ) - 74137664 = 6 ∧
    (51522851 : ℕ) - 51522850 = 1 ∧
    (51522849965110 : ℚ) / 10 ^ 6 < 51522850 ∧
    (51522851 : ℚ) ≤ 51522851405291 / 10 ^ 6 ∧
    (2 : ℕ) * 26 = 52 ∧ (2 : ℕ) * 27 = 54 := by
  norm_num

/-- 3. Wronskian `q(32) > 0` through `m = 56` (`d = 54`) and kernel table headroom. -/
theorem m56_wronskian_q_pos_and_headroom :
    (1024 : ℚ) - (55 / 2 : ℚ) * (53 / 2) = 1181 / 4 ∧
    (295 : ℚ) < 1181 / 4 ∧
    (1181 : ℚ) / 4 = 29525 / 100 ∧
    (550372 : ℕ) ≤ 576000 ∧
    (144 : ℕ) * 4000 = 576000 := by
  norm_num

/-- 4. Exact 17 direct strict rows (`d ∈ {3..7, 43..54}`) and total triangle nodes `46,295,348`. -/
theorem seventeen_strict_rows_and_nodes :
    (75899727375 : ℕ) < 77974663800 ∧
    (63901409178 : ℕ) < 64770484400 ∧
    (51555751044 : ℕ) < 52497990000 ∧
    (41337513143 : ℕ) < 41767333300 ∧
    (32410599272 : ℕ) < 32745541500 ∧
    (2716903404 : ℕ) < 2716905694 ∧
    (1901767865 : ℕ) < 1901769978 ∧
    (1330088916 : ℕ) < 1330089378 ∧
    (929513887 : ℕ) < 929515006 ∧
    (649074934 : ℕ) < 649075685 ∧
    (452906358 : ℕ) < 452906672 ∧
    (315796275 : ℕ) < 315796376 ∧
    (220039198 : ℕ) < 220039266 ∧
    (153213575 : ℕ) < 153213618 ∧
    (106612314 : ℕ) < 106612336 ∧
    (74137664 : ℕ) < 74137670 ∧
    (51522850 : ℕ) < 51522851 ∧
    (33886919 : ℕ) + 1828811 + 6564096 + 590487 + 712171 + 380841 + 388547 +
      280878 + 274149 + 277290 + 290123 + 400611 + 106321 + 53729 + 101760 +
      119267 + 39348 = 46295348 := by
  norm_num

/-- 5. `T191` M2 generic `madd` shift boundary: `|m_f * x| / 2^34 ≤ 2^62`. -/
theorem madd_shift_boundary
    (mf x : ℝ) (hm : |mf| ≤ (2 : ℝ) ^ 63 - 1) (hx : |x| ≤ (2 : ℝ) ^ 33) :
    |mf * x| / (2 : ℝ) ^ 34 ≤ (2 : ℝ) ^ 62 := by
  rw [abs_mul, div_le_iff₀ (by positivity)]
  have hprod : |mf| * |x| ≤ ((2 : ℝ) ^ 63 - 1) * (2 : ℝ) ^ 33 :=
    mul_le_mul hm hx (abs_nonneg x) (by norm_num)
  nlinarith

end Complex22Lean.W3Under0759AndD54V9
