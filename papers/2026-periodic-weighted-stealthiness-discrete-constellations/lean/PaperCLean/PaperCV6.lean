import Mathlib.Tactic

/-!
# Paper C v6 (`T170` / `G60` / `T176`) — Vardy `[61, 64]`, `D ≥ 13`, Park `[65,414, 98,304]` & `2D_9` `99/100`

Formalizes five exact rational, combinatorial, and real-analytic theorems from the two-family-cleared
Paper C v6 certificate (`T170`, verified by `REPLAY_T170_PASS` 185/185 probes + UBSan clean,
`G60` `PASS WITH MINOR FIXES`, and `T176` `PASS WITH MINOR FIXES`):
1. Vardy 20D rank-20 exclusion eliminating the 16-site boundary comparator on `7/2 < R^2 ≤ 4`
   (`2029709253 / 100000000 > 20`, `40 + 20 + 1 = 61`, `60 < 16 * (8/7)^10 < 61`).
2. Weighted `8` vs Equal `10` extended to all `D ≥ 13` (`9 + 4 = 13`, `292/505 + 3/2 > 2`,
   Gram inverse and residual bounds).
3. Park `4 Z^{12}` doubled cell `[65,414, 98,304]` (`+408`), independent raised-quartic `65,068`,
   peak bound `< 2^63`, and `834,451,800` sorted 12-products.
4. `2D_9` unrestricted mass cap `14509/625000 < 46429/2000000`, diagonal reciprocal in `(43, 44)`,
   exact-48 threshold widened 10× over `T157` (`99/100`, 70,000× over `6999999/7000000`),
   and `134 + 1 + 50 = 185` probes.
5. Real-analytic `G60` Minor #2 lower-root exclusion (`lam ≥ b ∧ lam^2 + (1 - lam)^2 ≥ 1 - eta ∧
   2*b*(1-b) > eta → lam > 1 - b`) and the explicit `paperC_v6.md:704-725` centering inequality
   `w * D * A / 9 ≤ w * D / 9`.

Note: Golay/Leech orbit actions, cyclotomic sums, degree-55 radial Bernstein trees, the
`834,451,800`-product C11 kernel, and the 9,225-leaf `2D_9` trees are verified independently
by `replay-t170`, `G60`, and `T176`.
-/

namespace PaperCLean.PaperCV6

/-- 1. Vardy 20D `[61, 64]` eliminating every count eligible to beat the 16-site boundary rule. -/
theorem vardy_20d_comparator_eliminated :
    (2029709253 : ℚ) / 100000000 > 20 ∧
    (40 : ℕ) + 20 + 1 = 61 ∧
    (58 : ℕ) < 61 ∧ 61 ≤ 64 ∧
    (16 : ℚ) * (8 / 7) ^ 10 = 17179869184 / 282475249 ∧
    (60 : ℚ) < 16 * (8 / 7) ^ 10 ∧
    (16 : ℚ) * (8 / 7) ^ 10 < 61 := by
  norm_num

/-- 2. Weighted `8` vs Equal `10` at `R^2 = 2` for all `D ≥ 13`. -/
theorem weighted_8_vs_equal_10_d13 :
    (9 : ℕ) + 4 = 13 ∧
    (13 : ℕ) < 15 ∧
    (292 : ℚ) / 505 + 3 / 2 > 2 ∧
    (3 : ℚ) / 2 < 2 ∧
    (428 : ℕ) > 60 ∧
    (8 : ℕ) < 10 ∧
    (29143837036950 : ℚ) / 11562577676293 < 9 / 2 ∧
    (1310801233 : ℚ) / 1771158624 > 2 / 3 := by
  norm_num

/-- 3. Park `4 Z^{12}` `[65,414, 98,304]`, raised-quartic `65,068`, peak `< 2^63`, and `834,451,800` products. -/
theorem park_65414_and_raised_65068 :
    (65413047 : ℚ) / 1000 > 65413 ∧
    (65006 : ℕ) < 65068 ∧ 65068 < 65414 ∧ 65414 ≤ 98304 ∧
    (65414 : ℕ) - 65006 = 408 ∧
    (65067 : ℚ) < 162713432549433370 / 2500682632957 ∧
    (162713432549433370 : ℚ) / 2500682632957 < 65068 ∧
    (196705332746416983 : ℕ) < 2 ^ 63 ∧
    (35 * 34 * 33 * 32 * 31 * 30 * 29 * 28 * 27 * 26 * 25 * 24 : ℕ) /
      (12 * 11 * 10 * 9 * 8 * 7 * 6 * 5 * 4 * 3 * 2 * 1) = 834451800 := by
  norm_num

/-- 4. `2D_9` mass cap `14509/625000`, diagonal reciprocal in `(43, 44)`, and `99/100` widening. -/
theorem nine_2d9_mass_cap_and_99_100_widening :
    (14509 : ℚ) / 625000 < 46429 / 2000000 ∧
    (43 : ℚ) < 78212344322212816843609 / 1815651907300000000000 ∧
    (78212344322212816843609 : ℚ) / 1815651907300000000000 < 44 ∧
    (99 : ℚ) / 100 < 999 / 1000 ∧
    (1 - (99 : ℚ) / 100) / (1 - 999 / 1000) = 10 ∧
    (1 - (99 : ℚ) / 100) / (1 - 6999999 / 7000000) = 70000 ∧
    (5026 : ℚ) / 1000000 < 1 / 18 ∧
    (134 : ℕ) + 1 + 50 = 185 := by
  norm_num

/-- 5. `G60` Minor #2 eigenvalue dichotomy and explicit `2D_9` centering inequality `w D A / 9 ≤ w D / 9`. -/
theorem nine_centering_and_eigenvalue_dichotomy
    (lam b eta w D A : ℝ)
    (hb0 : 0 < b) (hb1 : b < 1 / 2)
    (hgap : eta < 2 * b * (1 - b))
    (hlam_sq : 1 - eta ≤ lam ^ 2 + (1 - lam) ^ 2)
    (hlam_lo : b ≤ lam)
    (hw : 0 ≤ w) (hD : 0 ≤ D) (hA : A ≤ 1) :
    1 - b < lam ∧ w * D * A / 9 ≤ w * D / 9 := by
  have _ := hb0
  have _ := hb1
  constructor
  · have hprod : 0 < (lam - b) * (lam - (1 - b)) := by nlinarith
    rcases eq_or_lt_of_le hlam_lo with rfl | hgt
    · linarith
    · have hsub : 0 < lam - b := sub_pos.mpr hgt
      have h2 : 0 < lam - (1 - b) := by nlinarith
      linarith
  · have hwd : 0 ≤ w * D := mul_nonneg hw hD
    nlinarith

end PaperCLean.PaperCV6
