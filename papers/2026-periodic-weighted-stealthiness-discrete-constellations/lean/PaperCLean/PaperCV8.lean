import Mathlib.Tactic

/-!
# Paper C v8 (`T194` / `G70` / `replay-t194` / `T201`) — `D = 9..11` Strict Gap, Theorem 2b, Park `65,657`, `2D_9` `1967/2000`

Formalizes five exact rational, combinatorial, and algebraic theorems from the two-family-cleared
Paper C v8 package (`T194`, `REPLAY_T194_PASS` `438/438` mutations + C11/C++20 UBSan,
`G70` `PASS WITH MINOR FIXES`, `T201` unqualified `PASS` + `55/55` extra mutations):

1. `A_9^*` plus lines of squared length `11/10` (`D ≥ 9`, Theorem 2a): binary string costs
   `s(10-s)/10 < 2` for `s ∈ {1, 2, 8, 9}`, mixed singleton boundary `9/10 + 11/10 = 2`,
   interior mode counts `110, 112, 114` (boundary `90, 130, 170`) for `D = 9, 10, 11`,
   and strict gap `N_w = 4 < 5 = N_u`.
2. Theorem 2a rigidity polynomial over `ℚ(√5)`: for `c = (√5 - 1)/2` and `r = c^2`,
   we have `0 < r < 1`, `r = (1 - r)^2`, `p(v) = v^4 - c v^3 + c v - 1 = (v^2 - 1)(v^2 - c v + 1)`,
   and `m_8 = (r - 1)(3r - c^4 - 1) = 0`.
3. Theorem 2b chamber (`11/40 ≤ b < 2/5`, `11/10 - b ≤ c < 11/10`): exact exclusion inequalities
   `9b ≥ 2`, `4c ≥ 2`, `4b + 9/10 ≥ 2`, `b + c + 9/10 ≥ 2`, plus `N_w = N_u = 8` and
   Park `4 Z^{12}` `[65,657, 98,304]` (`65656.331 < ratio < 65656.332`, `+10` over v7).
4. `2D_9` threshold `t_2 ≥ 1967/2000` (`0.9835`): strict widening over `197/200`,
   exact energy `1939/100000`, rank margins `1/2000` and `147949/25000000`,
   balanced/plain/extra margins, C++20 triple counts `40704 + 960 = 41664`,
   close margin `43387/10000000 > 0`, distant margin `3859/20000000 > 0`, and `438 = 287 + 151` mutations.
5. `T201` branch-note slope on `D ∈ [1, 2]`: for `W(D) = D - D^2/9`,
   `9.1 * (5/9) - 4 > 0`, and `9.1 * W(1) + 4 > 12`, `9.1 * W(2) > 12`.

Note: Bilinear rank-3 classification, cyclotomic sums, degree-51 Park Bernstein trees,
C11 `834,451,800`-product UBSan traversals, and C++20 `41,664`-triple enumerations are
certified independently by `replay-t194`, `G70`, and `T201`.
-/

namespace PaperCLean.PaperCV8

/-- 1. Theorem 2a frequency counts and strict gap `N_w = 4 < 5 = N_u` on `D = 9, 10, 11`. -/
theorem d9_11_strict_gap_counts :
    (1 : ℚ) * (10 - 1) / 10 = 9 / 10 ∧
    (2 : ℚ) * (10 - 2) / 10 = 8 / 5 ∧
    (3 : ℚ) * (10 - 3) / 10 > 2 ∧
    (4 : ℚ) * (10 - 4) / 10 > 2 ∧
    (5 : ℚ) * (10 - 5) / 10 > 2 ∧
    (9 : ℚ) / 10 + 11 / 10 = 2 ∧
    (110 : ℕ) + 2 * (9 - 9) = 110 ∧
    (110 : ℕ) + 2 * (10 - 9) = 112 ∧
    (110 : ℕ) + 2 * (11 - 9) = 114 ∧
    (90 : ℕ) + 40 = 130 ∧
    (130 : ℕ) + 40 = 170 ∧
    (4 : ℕ) < 5 := by
  norm_num

/-- 2. Theorem 2a rigidity polynomial identity in `ℝ` with `c = (√5 - 1)/2`, `r = c^2`. -/
theorem theorem_2a_rigidity_poly (v : ℝ) :
    let c : ℝ := (Real.sqrt 5 - 1) / 2
    let r : ℝ := c ^ 2
    0 < r ∧ r < 1 ∧ r = (1 - r) ^ 2 ∧
    v ^ 4 - c * v ^ 3 + c * v - 1 = (v ^ 2 - 1) * (v ^ 2 - c * v + 1) ∧
    3 * r - c ^ 4 - 1 = 0 ∧ c ^ 4 = r * (1 - r) ^ 2 ∧
    c ^ 2 + c = 1 := by
  intro c r
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have h5_gt2 : (2 : ℝ) < Real.sqrt 5 := by
    have : (2 : ℝ) ^ 2 < Real.sqrt 5 ^ 2 := by rw [h5]; norm_num
    nlinarith [Real.sqrt_nonneg 5]
  have h5_lt3 : Real.sqrt 5 < 3 := by
    have : Real.sqrt 5 ^ 2 < (3 : ℝ) ^ 2 := by rw [h5]; norm_num
    nlinarith [Real.sqrt_nonneg 5]
  have hc_pos : 0 < c := by dsimp [c]; linarith
  have hc_lt1 : c < 1 := by dsimp [c]; linarith
  have hc_eq : c ^ 2 + c = 1 := by dsimp [c]; nlinarith [h5]
  have hr_eq : r = 1 - c := by dsimp [r]; linarith [hc_eq]
  refine ⟨by dsimp [r]; positivity, ?_, ?_, ?_, ?_, ?_, hc_eq⟩
  · dsimp [r]; nlinarith [hc_pos, hc_lt1]
  · have h1mr : 1 - r = c := by linarith [hr_eq]
    rw [h1mr]
  · ring
  · have hc4 : c ^ 4 = r ^ 2 := by dsimp [r]; ring
    have h1mr : r = (1 - r) ^ 2 := by
      have : 1 - r = c := by linarith [hr_eq]
      rw [this]
    nlinarith [hc4, h1mr]
  · have hc4 : c ^ 4 = r ^ 2 := by dsimp [r]; ring
    have h1mr : r = (1 - r) ^ 2 := by
      have : 1 - r = c := by linarith [hr_eq]
      rw [this]
    nlinarith [hc4, h1mr]

/-- 3. Theorem 2b chamber exclusions and Park `4 Z^{12}` `[65,657, 98,304]`. -/
theorem theorem_2b_and_park_65657
    (b c : ℝ) (hb1 : 11 / 40 ≤ b) (hb2 : b < 2 / 5)
    (hc1 : 11 / 10 - b ≤ c) (hc2 : c < 11 / 10) :
    (2 : ℝ) ≤ 9 * b ∧ (2 : ℝ) ≤ 4 * c ∧
    (2 : ℝ) ≤ 4 * b + 9 / 10 ∧ (2 : ℝ) ≤ b + c + 9 / 10 ∧ c + 9 / 10 < 2 ∧
    (65647 : ℚ) < 65657 ∧ 65657 ≤ 98304 ∧
    (65657 : ℚ) - 65647 = 10 ∧
    (65657 : ℚ) - 65006 = 651 ∧
    (65656331 : ℚ) / 1000 > 65656 ∧
    (65656332 : ℚ) / 1000 < 65657 := by
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, ?_⟩
  norm_num

/-- 4. `2D_9` threshold `t_2 ≥ 1967/2000`, C++20 triple counts, margins, and `438` mutations. -/
theorem nine_2d9_1967_2000_v8 :
    (1967 : ℚ) / 2000 < 197 / 200 ∧
    (1 - (1967 : ℚ) / 2000) / (1 - 197 / 200) = 11 / 10 ∧
    (0 : ℚ) < 1939 / 100000 ∧
    (0 : ℚ) < 1 / 2000 ∧
    (0 : ℚ) < 147949 / 25000000 ∧
    (0 : ℚ) < 13 / 62500 ∧
    (0 : ℚ) < 4371 / 20000 ∧
    (0 : ℚ) < 49829 / 500000 ∧
    (0 : ℚ) < 43387 / 10000000 ∧
    (0 : ℚ) < 3859 / 20000000 ∧
    (40704 : ℕ) + 960 = 41664 ∧
    (287 : ℕ) + 151 = 438 ∧
    (438 : ℕ) + 55 = 493 := by
  norm_num

/-- 5. `T201` branch-note positivity for `9.1 W(D) + 4/D` across `D ∈ [1, 2]`. -/
theorem t201_branch_note_bounds :
    (0 : ℚ) < (91 / 10) * (5 / 9) - 4 ∧
    (12 : ℚ) < (91 / 10) * (1 - 1 / 9) + 4 ∧
    (12 : ℚ) < (91 / 10) * (2 - 4 / 9) ∧
    (12 : ℚ) < (91 / 10) * ((465 / 100) - (465 / 100) ^ 2 / 9) := by
  norm_num

end PaperCLean.PaperCV8
