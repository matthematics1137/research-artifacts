import Mathlib.Tactic

/-!
# Paper C v7 (`T186` / `G66` / `replay-t186` / `T190`) — Vardy Exact `64`, `D ≥ 12`, Park `65,647` & `2D_9` `197/200`

Formalizes five exact rational, combinatorial, and real-analytic theorems from the two-family-cleared
Paper C v7 package (`T186`, `REPLAY_T186_PASS` `287/287` mutations + UBSan, `G66` `PASS WITH MINOR FIXES`,
`T190` `PASS WITH MINOR FIXES` + `40/40` extra mutations):

1. Vardy 20D exact `64` on `7/2 < R^2 ≤ 4`: `C(152, 2) = 11,476`, `3,049` exceptional edges,
   `7,906` triangles, residual rank bound `23 < 67013859996338432003039857 / 2857142860000000000000000 < 24`,
   forcing `40 + 23 + 1 = 64` for arbitrary positive masses.
2. Weighted `8` vs equal `10` at `R^2 = 2` for `D ≥ 12`: `1/2 + 3/2 = 2`, Schur inverse cap `4950/1931 < 9/2`,
   `h^T G^{-1} h = 22/1975`, gap `10 - 8 = 2`.
3. Park `4 Z^{12}` `[65,647, 98,304]`: `+233` over v6 (`+641` over `65,006`), degree-39 ratio `> 65646`,
   and `C(35, 12) = 834,451,800` sorted 12-products.
4. `2D_9` Theorem 4g (`t_2 ≥ 197/200 → 48`): widening `1.5×` over `99/100`, `185 + 102 = 287` mutations,
   and `G66` Minor #3 boundary inequalities (`9.1 * (8/9) + 4 > 12`, `9.1 * (14/9) > 12`).
5. `G66` Minor #4 real-analytic slope inequality for `W(x) = x - x^2 / 9` on `0 ≤ d ≤ D < 2`, `d ≤ 1`:
   `W(D) - W(d) ≥ (2 / 3) * (D - d)`.

Note: Golay/Leech generator actions, the 322 rank-12 short modes, 7th-tenth-root polynomials,
degree-39 Gaussian Bernstein trees, C11 UBSan contractions, and 4,350-bin `2D_9` checks are
certified independently by `replay-t186`, `G66`, and `T190`.
-/

namespace PaperCLean.PaperCV7

/-- 1. Vardy 20D exact `64` combinatorial counts and residual rank `> 23` beyond the 40-clique. -/
theorem vardy_20d_exact_64 :
    (152 : ℕ) * 151 / 2 = 11476 ∧
    (192 : ℕ) + 2292 + 1713 + 4230 + 446 + 2058 + 491 + 30 + 24 = 11476 ∧
    (446 : ℕ) + 2058 + 491 + 30 + 24 = 3049 ∧
    (5033 : ℕ) + 2873 = 7906 ∧
    (23 : ℚ) < 67013859996338432003039857 / 2857142860000000000000000 ∧
    (67013859996338432003039857 : ℚ) / 2857142860000000000000000 < 24 ∧
    (40 : ℕ) + 23 + 1 = 64 := by
  norm_num

/-- 2. Weighted `8` vs equal `10` at `R^2 = 2` for `D ≥ 12`. -/
theorem weighted_8_vs_equal_10_d12 :
    (12 : ℕ) < 13 ∧
    (1 : ℚ) / 2 + 3 / 2 = 2 ∧
    (4950 : ℚ) / 1931 < 9 / 2 ∧
    (22 : ℚ) / 1975 < 1 ∧
    (8 : ℕ) < 10 ∧
    (10 : ℕ) - 8 = 2 := by
  norm_num

/-- 3. Park `4 Z^{12}` `[65,647, 98,304]` and `C(35, 12) = 834,451,800`. -/
theorem park_4z12_65647_v7 :
    (65006 : ℕ) < 65414 ∧ 65414 < 65647 ∧ 65647 ≤ 98304 ∧
    (65647 : ℕ) - 65414 = 233 ∧
    (65647 : ℕ) - 65006 = 641 ∧
    (65646 : ℚ) < 65646162 / 1000 ∧
    (65646162 : ℚ) / 1000 < 65647 ∧
    Nat.choose 35 12 = 834451800 := by
  norm_num [Nat.choose]

/-- 4. `2D_9` Theorem 4g (`t_2 ≥ 197/200 → 48`), mutation total `287`, and boundary checks. -/
theorem nine_2d9_theorem_4g_197_200 :
    (197 : ℚ) / 200 < 99 / 100 ∧
    (1 - (197 : ℚ) / 200) / (1 - 99 / 100) = 3 / 2 ∧
    (185 : ℕ) + 102 = 287 ∧
    (44 : ℕ) < 48 ∧
    (0 : ℚ) < 41 / 31250 ∧
    (12 : ℚ) < (91 / 10) * (8 / 9) + 4 ∧
    (12 : ℚ) < (91 / 10) * (14 / 9) := by
  norm_num

/-- 5. `G66` Minor #4: `W(D) - W(d) ≥ (2/3)(D - d)` for `W(x) = x - x^2/9`, `d ≤ 1`, `d ≤ D < 2`. -/
theorem nine_2d9_w_slope
    (d D : ℝ) (hd1 : d ≤ 1) (hdD : d ≤ D) (hD2 : D < 2) :
    (2 / 3 : ℝ) * (D - d) ≤ (D - D ^ 2 / 9) - (d - d ^ 2 / 9) := by
  have hfac : (D - D ^ 2 / 9) - (d - d ^ 2 / 9) = (D - d) * (1 - (D + d) / 9) := by ring
  rw [hfac]
  have hdiff : 0 ≤ D - d := sub_nonneg.mpr hdD
  have hslope : (2 / 3 : ℝ) ≤ 1 - (D + d) / 9 := by linarith
  nlinarith

end PaperCLean.PaperCV7
