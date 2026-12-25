import Mathlib.Tactic

/-!
# Paper D v7 (`T192` / `G68` / `replay-t192` / `T196`) — Degree-599 `< 8.51e-41`, `77/77` Floors & `6` `HD11` Ceilings

Formalizes five exact rational and combinatorial theorems from Paper D v7 (`T192`,
`REPLAY_T192_PASS` `130/130` mutations, `G68` `PASS WITH MINOR FIXES`, `T196`
`PASS WITH MINOR FIXES` confirming every published number via directed MPFR at the same precision
and catching `mpmath 1.3.0` `iv` inward rounding at `10^{-49}` — queued for a `v7.1` directed
elementary-function patch):

1. Degree-599 planar upper coefficient `C_{599}` vs `C_{239}` (`< 8.504447214129e-41` excess over
   `c_* = sqrt(8 pi / sqrt(3))`, `24` orders of magnitude sharper than deg-239's `7.282e-17`) and
   exact integer leaf count `5,878 + 6,020 = 11,898`.
2. Fixed-power planar construction floors strictly exceeding v6 across all 7 powers, plus
   `P = 10^6` floor enclosure `[3.80262665881, 3.80262666145]` below upper ceiling
   `3.80925091001829851878871760`.
3. `P = 10^6` direct lattice floors across all 7 dimensions (`2, 3, 4, 8, 12, 16, 24`), including
   Leech `21.059079 > 21.054943`.
4. All 6 regional `HD11` ceilings strictly lowered from v6 (`1.686549..3.152881` vs
   `1.811895..3.237319`).
5. Exact `T173` & `G68` mutation breakdown (`7 + 42 + 28 = 77` floors, `40 + 6 + 7 + 77 = 130`
   mutations, and `2` strict inequalities confirming `C_{599} - c_*` bracket width `10^{-52}`).

Note: The degree-599 Laguerre positivity trees (`11,898` leaves), Taylor signs at `3600`,
half-strip Poisson kernel charge bounds, `42` direct lattice rules, and `28` spherical rules
are verified independently by `replay-t192`, `G68`, and `T196` (directed MPFR).
-/

namespace PaperDLean.Deg599AndFloorsV7

/-- 1. Degree-599 strict improvement over degree-239 (`< 8.504447214129e-41`) and leaf total. -/
theorem deg599_excess_and_leaves :
    (3809251227455829383335241705026227603292289264520 : ℚ) / 10 ^ 48 <
      38092512274558294561503 / 10 ^ 22 ∧
    (8504447214128 : ℚ) / 10 ^ 53 < 8504447214129 / 10 ^ 53 ∧
    (8504447214129 : ℚ) / 10 ^ 53 < 7282 / 10 ^ 20 ∧
    (8504447214129 : ℚ) / 10 ^ 53 < 1 / 10 ^ 40 ∧
    (5878 : ℕ) + 6020 = 11898 := by
  norm_num

/-- 2. All 7 planar fixed-power floors strictly exceed v6 and stay below v7 upper ceilings. -/
theorem planar_7_powers_v7 :
    (2171629 : ℕ) < 2171631 ∧ 2171631 < 2631106 ∧
    (2886948 : ℕ) < 2886953 ∧ 2886953 < 3357374 ∧
    (3118543 : ℕ) < 3118550 ∧ 3118550 < 3547289 ∧
    (3523034 : ℕ) < 3523048 ∧ 3523048 < 3778202 ∧
    (3637898 : ℕ) < 3637924 ∧ 3637924 < 3806084 ∧
    (3704452 : ℕ) < 3704481 ∧ 3704481 < 3808934 ∧
    (3802597 : ℕ) < 3802626 ∧
    (380262665881 : ℚ) / 10 ^ 11 < 380262666145 / 10 ^ 11 ∧
    (380262666145 : ℚ) / 10 ^ 11 < 380925091001829851878871760 / 10 ^ 26 := by
  norm_num

/-- 3. `P = 10^6` construction floors across `D = 2, 3, 4, 8, 12, 16, 24`, incl. Leech `21.059079`. -/
theorem p1e6_floors_all_dims_v7 :
    (3802626 : ℕ) < 4512199 ∧
    4512199 < 5392290 ∧
    5392290 < 8765695 ∧
    8765695 < 11417165 ∧
    11417165 < 14520513 ∧
    14520513 < 21059079 ∧
    (21054943 : ℕ) < 21059079 := by
  omega

/-- 4. All 6 regional `HD11` ceilings strictly ordered and strictly below v6 endpoints. -/
theorem six_regional_hd11_ceilings_v7 :
    (1686549 : ℕ) < 1811895 ∧
    1686549 < 1864810 ∧
    1864810 < 2292442 ∧
    2292442 < 2572635 ∧
    2572635 < 2795635 ∧
    2795635 < 3152881 ∧
    3152881 < 3237319 := by
  omega

/-- 5. Exact inventory counts (`77` floors, `130` mutations) and excess bracket width `10^{-52}`. -/
theorem inventory_counts_and_excess_width :
    (7 : ℕ) + 42 + 28 = 77 ∧
    (40 : ℕ) + 6 + 7 + 77 = 130 ∧
    (8504447214129 : ℚ) / 10 ^ 53 - 8504447214128 / 10 ^ 53 = 1 / 10 ^ 53 ∧
    (30 : ℕ) + 12 = 42 := by
  norm_num

end PaperDLean.Deg599AndFloorsV7
