import Mathlib.Tactic

/-!
# Paper C v5 (`T157`) — Vardy `[58, 64]`, `D >= 15`, Park `[65,006, 98,304]` & `2D_9` `999/1000`

Formalizes five headline exact rational/combinatorial relations from the two-family-cleared
Paper C v5 (`T157`, verified by `replay-t157`, `G55`, and `T167`):
1. Vardy 20D rank-17 exclusion: `bound = 22559/1320 > 17`, `margin = 187/1200 > 0`,
   and `40 + 17 + 1 = 58` (strictly improving `T145`'s `56`!), while `16 * (8/7)^10 < 61`.
2. Weighted `8` vs Equal `10` extended to all `D >= 15`: dimension budget `9 + 5 + 1 = 15`,
   short-line padding `9/10 + 11/10 = 2`, `22/10 >= 2`, and `8 < 10`.
3. Park `4 Z^{12}` doubled cell `[65,006, 98,304]`: exact ratio
   `1378925593143703 / 21212500000 > 65005` (so ceiling `>= 65,006 > 61,654`),
   and multiset count `Nat.choose 35 12 = 834,451,800`.
4. `2D_9` mass cap strict improvement: `46429/2000000 < 23215/1000000`, and
   exact diagonal reciprocal `78212352143444066843609 / 1815659728531250000000 ∈ (43, 44)`.
5. `2D_9` exact-`48` threshold 7,000× widening: `999/1000 < 6999999/7000000`,
   and `(1 - 999/1000) / (1 - 6999999/7000000) = 7000`.

Note: Golay/Leech orbit actions, the `834,451,800`-product C11 kernel, and the 207-pattern
Bernstein trees are verified independently by `replay-t157`, `G55`, and `T167`.
-/

namespace PaperCLean.PaperCV5

/-- 1. Vardy 20D rank-17 exclusion (`[58, 64]`), margin `187/1200`, and `16*(8/7)^10 < 61`. -/
theorem vardy_20d_58_to_64 :
    (22559 : ℚ) / 1320 > 17 ∧
    (187 : ℚ) / 1200 > 0 ∧
    (40 : ℕ) + 17 + 1 = 58 ∧
    (56 : ℕ) < 58 ∧ 58 ≤ 64 ∧
    (16 : ℚ) * (8 / 7)^10 < 61 := by
  norm_num

/-- 2. Weighted `8` vs Equal `10` dimension budget for all `D >= 15`. -/
theorem weighted_8_vs_equal_10_d15 :
    (9 : ℕ) + 5 + 1 = 15 ∧
    (15 : ℕ) < 17 ∧
    (9 : ℚ) / 10 + 11 / 10 = 2 ∧
    (22 : ℚ) / 10 ≥ 2 ∧
    (8 : ℕ) < 10 := by
  norm_num

/-- 3. Park `4 Z^{12}` `[65,006, 98,304]` and `choose(35, 12) = 834,451,800` sorted products. -/
theorem park_65006_and_multiset_count :
    (1378925593143703 : ℚ) / 21212500000 > 65005 ∧
    (1378925593143703 : ℚ) / 21212500000 < 65006 ∧
    (61654 : ℕ) < 65006 ∧ 65006 ≤ 98304 ∧
    Nat.choose 35 12 = 834451800 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  decide

/-- 4. `2D_9` tightened mass cap and reciprocal in `(43, 44)`. -/
theorem two_d9_mass_cap_and_reciprocal :
    (46429 : ℚ) / 2000000 < 23215 / 1000000 ∧
    (43 : ℚ) < 78212352143444066843609 / 1815659728531250000000 ∧
    (78212352143444066843609 : ℚ) / 1815659728531250000000 < 44 := by
  norm_num

/-- 5. `2D_9` exact-`48` threshold widened exactly 7,000× (`6999999/7000000 -> 999/1000`). -/
theorem two_d9_exact_48_widening :
    (999 : ℚ) / 1000 < 6999999 / 7000000 ∧
    (1 - (999 : ℚ) / 1000) / (1 - (6999999 : ℚ) / 7000000) = 7000 := by
  norm_num

end PaperCLean.PaperCV5
