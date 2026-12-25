/-
Paper C (Periodic Weighted Stealthiness on Lattice Tori, T105):
core algebraic, combinatorial, and exact rational inequalities formalized on
pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperCLean

/-- Golay weight enumerator, Leech minimal shell, and 20D Vardy clique pair counts. -/
theorem vardy20_combinatorial_counts :
    1 + 759 + 2576 + 759 + 1 = (4096 : ℕ) ∧
      1104 + 97152 + 98304 = (196560 : ℕ) ∧
      36 + 288 + 168 + 288 = (780 : ℕ) ∧
      24 + 96 = (120 : ℕ) ∧
      120 + 6144 + 15360 + 122880 = (144504 : ℕ) := by
  omega

/-- CCV improvement window at `R^2 = 4`: `16 * (8/7)^10 < 61` (so beating CCV needs `41..60` sites). -/
theorem vardy20_ccv_window_lt_61 :
    (16 : ℚ) * (8 / 7) ^ 10 < 61 ∧ (60 : ℚ) < 16 * (8 / 7) ^ 10 := by
  norm_num

/-- Vardy 20D Parseval two- and three-clique bound: `1/2 + 1/3 < 1`, strictly ruling out 40-saturation. -/
theorem vardy20_clique_sum_lt_one :
    (1 / 2 : ℚ) + 1 / 3 < 1 := by
  norm_num

/-- Infinite `A_{m-1}` family frequency cutoff: for `m >= 10`, `3 * (m - 3) > 2 * m`. -/
theorem a_family_freq_cutoff {m : ℕ} (hm : 10 ≤ m) :
    2 * m < 3 * (m - 3) := by
  omega

/-- Infinite `A_{m-1}` family parameter `k = (m - 2) / 4` satisfies `m/6 < k < m/4` for `m > 6`. -/
theorem a_family_k_bounds {m : ℝ} (hm : 6 < m) :
    m / 6 < (m - 2) / 4 ∧ (m - 2) / 4 < m / 4 := by
  constructor <;> linarith

/-- Infinite `A_{m-1}` four-site mass positivity: if `a - b + 2c = 0` and
    `a + b + 2(2c^2 - 1) = 0`, then `a > 0` and `b > 0` for every `0 < c < 1/2`. -/
theorem a_family_four_site_positive {a b c : ℝ}
    (hc0 : 0 < c) (hc1 : c < 1 / 2)
    (h1 : a - b + 2 * c = 0)
    (h2 : a + b + 2 * (2 * c ^ 2 - 1) = 0) :
    0 < a ∧ 0 < b := by
  have ha : a = 1 - c - 2 * c ^ 2 := by linarith
  have hb : b = 1 + c - 2 * c ^ 2 := by linarith
  constructor
  · rw [ha]; nlinarith
  · rw [hb]; nlinarith

/-- Small cases of the `A_{m-1}` family (`m = 10, 14, 22`): `3 | (m - 1)` or `3 | (m - 2)`, and `4 | (m - 2)`. -/
theorem a_family_small_cases :
    (3 ∣ (10 - 1 : ℕ) ∧ 4 ∣ (10 - 2 : ℕ)) ∧
      (3 ∣ (14 - 2 : ℕ) ∧ 4 ∣ (14 - 2 : ℕ)) ∧
      (3 ∣ (22 - 1 : ℕ) ∧ 4 ∣ (22 - 2 : ℕ)) := by
  omega

/-- General divisibility for `m ≡ 2` or `m ≡ 10 (mod 12)` with `m >= 10`. -/
theorem a_family_divisibility {m : ℕ} (hm : 10 ≤ m)
    (hmod : m % 12 = 2 ∨ m % 12 = 10) :
    (3 ∣ m - 1 ∨ 3 ∣ m - 2) ∧ 4 ∣ m - 2 := by
  omega

/-- `2D_9` improved unrestricted squared-mass bound `46453/2000000` implies `N >= 44`. -/
theorem two_d9_mass_bound_44 :
    (465000000 - 470000 : ℚ) / (2 * 10 ^ 10) = 46453 / 2000000 ∧
      (46453 / 2000000 : ℚ) < 93 / 4000 ∧
      (43 : ℚ) < 2000000 / 46453 ∧
      (2000000 / 46453 : ℚ) < 44 := by
  norm_num

/-- `2D_9` pattern count partition sum equals `207`. -/
theorem two_d9_pattern_count :
    71 + 41 + 31 + 23 + 16 + 11 + 7 + 4 + 2 + 1 = (207 : ℕ) := by
  omega

/-- `2D_9` half-integer grid bound: `1369600/30153 > 45` (and `4 ∣ N` pushes minimum to `48`). -/
theorem two_d9_half_grid_48 :
    (45 : ℚ) < 1369600 / 30153 ∧
      (1369600 / 30153 : ℚ) < 46 ∧
      (48 : ℕ) % 4 = 0 ∧ (46 : ℕ) % 4 ≠ 0 ∧ (47 : ℕ) % 4 ≠ 0 := by
  norm_num

end PaperCLean
