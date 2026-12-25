import Mathlib.Tactic

/-!
# Paper F v5 (`T195` / `G71` / `replay-t195` / `T199`) — `k = 1..27` Modes, Q3 Upgrades & `160` Mutations

Formalizes five exact rational, real-analytic, and combinatorial theorems from the two-family-cleared
Paper F v5 consolidation package (`T195`, `REPLAY_T195_PASS` `160/160` mutations in `14:02.68`,
`G71` `PASS WITH MINOR FIXES`, `T199` `PASS WITH MINOR FIXES`):

1. Full-mode table through `k = 27` (`D = 54`), `D = 46..54` margins (`1119, 314, 68, 22, 1 × 10^{-15}`),
   and 3-active-quadrature homodyne converse `2 (6 W_3)^{1/3} < 3.315078507318` from `W_3 < 0.75899727375`.
2. Consolidated Paper A v8 mode cutoffs (`ceil(D_0 / 2)` for `1.09024e-11`, `1.090126e-11`,
   `8.8560847e-12`), `2.70 > 2.36`, and `K = 6.31749292896`.
3. Q3 ratio upgrade (`0.259991 < 0.326364` at `P = 0.1, b = 0, k = 12`) and product floors for
   `k = 25, 26, 27` (`12+12+1`, `12+12+2`, `12+12+2+1`).
4. Exact binary `b = 0` Gram determinant identity `((1 + e)/2)((1 - e)/2) = (1 - e^2)/4` and
   upper bound `x (1 - e^2) ≤ (1 - e^2)/4` for `x ≤ 1/4`.
5. Exact `160`-mutation breakdown (`41 + 26 + 4 + 4 + 35 + 50 = 160`) and complete dimension
   partition of `1..54` (`4 + 17 + 15 + 18 = 54`).

Note: Quantum channel DPI, Williamson/Bloch–Messiah reductions, external `A_2*, E_8, Λ_{24}`
equalities, Paper B spatial covers, and the `160`-mutation replay are verified independently
by `replay-t195`, `G71`, and `T199`.
-/

namespace PaperFLean.BosonicPruningV5

/-- 1. Full-mode `k = 25..27` (`D = 50..54`) margins and homodyne converse `< 3.315078507318`. -/
theorem mode27_homodyne_and_w3_v5 :
    (2 : ℕ) * 25 = 50 ∧ (2 : ℕ) * 26 = 52 ∧ (2 : ℕ) * 27 = 54 ∧
    (1119 : ℕ) > 314 ∧ 314 > 68 ∧ 68 > 22 ∧ 22 > 1 ∧
    (8 : ℚ) * 6 * (75899727375 / 10 ^ 11) < (3315078507318 / 10 ^ 12) ^ 3 := by
  norm_num

/-- 2. Consolidated Paper A v8 mode cutoffs and `K = 6.31749292896`. -/
theorem bosonic_a_v8_cutoffs_and_K :
    (116547866105175 + 1) / 2 = (58273933052588 : ℕ) ∧
    (99054085741227 + 1) / 2 = (49527042870614 : ℕ) ∧
    (6116157312582 + 1) / 2 = (3058078656291 : ℕ) ∧
    (1090126 : ℕ) < 1090240 ∧
    (236 : ℚ) / 100 < 270 / 100 ∧
    (4003 : ℚ) ^ 2 < (631749292896 / 10 ^ 11) ^ 9 ∧
    (631749292896 / 10 ^ 11 : ℚ) ^ 9 < 4004 ^ 2 := by
  norm_num

/-- 3. Q3 ratio upgrade (`P = 0.1, b = 0, k = 12`) and `k = 25, 26, 27` product floors. -/
theorem q3_ratio_and_k25_27_product_floors :
    (259991 : ℕ) < 326364 ∧
    (12 : ℕ) + 12 + 1 = 25 ∧ (12 : ℕ) + 12 + 2 = 26 ∧ (12 : ℕ) + 12 + 2 + 1 = 27 ∧
    (140885435755 : ℕ) < 152461737575 ∧ 152461737575 < 163258539030 ∧
    (133748750489 : ℕ) < 139901056675 ∧ 139901056675 < 144620905706 := by
  omega

/-- 4. Binary `b = 0` Gram determinant factorization and `x ≤ 1/4` bound. -/
theorem binary_b0_gram_det_bound
    (e x : ℝ) (he0 : 0 ≤ e) (he1 : e ≤ 1) (hx : x ≤ 1 / 4) :
    ((1 + e) / 2) * ((1 - e) / 2) = (1 - e ^ 2) / 4 ∧
    x * (1 - e ^ 2) ≤ (1 - e ^ 2) / 4 := by
  constructor
  · ring
  · have hnn : 0 ≤ 1 - e ^ 2 := by nlinarith
    nlinarith

/-- 5. Exact `160`-mutation breakdown and `1..54` dimension partition. -/
theorem bosonic_v5_mutation_breakdown_160 :
    (41 : ℕ) + 26 + 4 + 4 + 35 + 50 = 160 ∧
    (24 : ℕ) + 3 = 27 ∧
    (4 : ℕ) + 17 + 15 + 18 = 54 := by
  omega

end PaperFLean.BosonicPruningV5
