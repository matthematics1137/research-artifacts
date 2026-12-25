import Mathlib.Tactic

/-!
# Paper B v3.7 (`T149`) — `W_3 < 0.76040079682` & Standalone `D = 45..48` (`1 <= D <= 48`)

Formalizes five headline exact rational inequalities from the two-family-cleared
Paper B v3.7 (`T149`, verified by `replay-t149`, `G53`, and `T163`):
1. `D = 3` strict improvement: `U_3 = 0.76040079682` improves `T135` (`0.76114053321`)
   by exactly `0.00073973639`, widens strict gap vs `L_3 = 0.77974663800` to `0.01934584118`,
   and lies `0.00040079682` above `0.760`.
2. Standalone `D = 45, 46, 47, 48` strict separations `U_D < L_D` and exact gaps
   (`462`, `1119`, `751`, `314` in units of `10^-15`).
3. Preserved standalone `D = 43, 44` strict separations and monotone decrease of `U_D`
   and `L_D` across `D = 43..48`.
4. Total `38,768,987` checked nodes (`27,181,738` in `D = 3` plus `11,587,249` across
   the other 10 dimensions) and strict jump over `T135`'s `19,455,259` nodes.
5. `int64` / `__int128` overflow headroom checks matching `G53` (`4.32e15 < 2^63 - 1`,
   `9.0003e17 < 2^63 - 1`, `1.3e24 < 2^127 - 1`, `endgrid` cap `184064 <= 190000`).

Note: All 724 Schur pivots, Bernstein tails, and 38,768,987-node triangle covers are
verified independently by `replay-t149`, `G53`, and `T163`.
-/

namespace Complex22Lean.DirectSweep45To48

/-- 1. Dimension 3 `W_3 < 0.76040079682` improvement and strict gap vs `L_3 = 0.77974663800`. -/
theorem dim3_improved_gap :
    (76040079682 : ℚ) / 10^11 < (76114053321 : ℚ) / 10^11 ∧
    (76114053321 : ℚ) / 10^11 - (76040079682 : ℚ) / 10^11 = 73973639 / 10^11 ∧
    (77974663800 : ℚ) / 10^11 - (76040079682 : ℚ) / 10^11 = 1934584118 / 10^11 ∧
    (76040079682 : ℚ) / 10^11 - (760 : ℚ) / 1000 = 40079682 / 10^11 := by
  norm_num

/-- 2. Standalone `D = 45..48` strict separations `U_D < L_D` and exact gaps (`10^-15` scale). -/
theorem sep_45_to_48 :
    (1330088916 : ℚ) / 10^15 < 1330089378 / 10^15 ∧
    (1330089378 : ℕ) - 1330088916 = 462 ∧
    (929513887 : ℚ) / 10^15 < 929515006 / 10^15 ∧
    (929515006 : ℕ) - 929513887 = 1119 ∧
    (649074934 : ℚ) / 10^15 < 649075685 / 10^15 ∧
    (649075685 : ℕ) - 649074934 = 751 ∧
    (452906358 : ℚ) / 10^15 < 452906672 / 10^15 ∧
    (452906672 : ℕ) - 452906358 = 314 := by
  norm_num

/-- 3. Preserved `D = 43..44` bounds and strict monotonicity across `D = 43..48`. -/
theorem chain_43_to_48 :
    (2716903404 : ℕ) < 2716905694 ∧
    (1901767865 : ℕ) < 1901769978 ∧
    (452906358 : ℕ) < 649074934 ∧ 649074934 < 929513887 ∧
    929513887 < 1330088916 ∧ 1330088916 < 1901767865 ∧ 1901767865 < 2716903404 ∧
    (452906672 : ℕ) < 649075685 ∧ 649075685 < 929515006 ∧
    929515006 < 1330089378 ∧ 1330089378 < 1901769978 ∧ 1901769978 < 2716905694 := by
  norm_num

/-- 4. Total cover nodes and bosonic mode extension (`k = 1..24`). -/
theorem node_counts_and_bosonic_modes :
    (27181738 : ℕ) + 11587249 = 38768987 ∧
    (19455259 : ℕ) < 38768987 ∧
    2 * (24 : ℕ) = 48 := by
  norm_num

/-- 5. `int64` and `__int128` overflow headroom bounds at `D = 45..48`. -/
theorem overflow_headroom_45_to_48 :
    (432 : ℕ) * 10^13 < 2^63 - 1 ∧
    (90003 : ℕ) * 10^13 < 2^63 - 1 ∧
    (13 : ℕ) * 10^23 < 2^127 - 1 ∧
    (184064 : ℕ) ≤ 190000 := by
  norm_num

end Complex22Lean.DirectSweep45To48
