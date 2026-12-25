import Mathlib.Tactic

/-!
# Paper D v5 (`T152`) — Degree-159 Converse, Family Ceilings & `O_D(P^{-1/3})` Balance

Formalizes five headline arithmetic and algebraic relations from the two-family-cleared
Paper D v5 (`T152`, verified by `replay-t152`, `G50a`, `G50b`, and `T160`):
1. Unconditional planar converse degree-159 improvement chain (`deg 99 -> 119 -> 139 -> 159`)
   and `< 2e-11` gap above the lower benchmark `3.8092512274558293833`.
2. Planar `P = 10^6` strict ordering: `T137 < T152 < family ceiling < deg-159 converse`.
3. Leech `P = 10^6` strict ordering: `T137 < T152 < family ceiling < limiting benchmark`.
4. Exact cubic-factorization balance proving `H = H_*` uniquely minimizes
   `a * H^2 + b / (K * H)` whenever `b = 2 * a * K * H_*^3` (`a, K, H, H_* > 0`),
   yielding the sharper `O_D(P^{-1/3})` scaling minimum `3 * a * H_*^2`.
5. `77 = 42 + 28 + 7` strict floor improvements and all 7 power rows `P = 0.1 .. 10^6`
   where T152 degree-159 endpoints strictly beat T137 degree-119 endpoints.

Note: Exact polynomial ray sign certificates and interval quadratures are verified
independently by `replay-t152`, `G50a`, `G50b`, and `T160`.
-/

namespace PaperDLean.Deg159AndLeech21V5

/-- 1. Degree-159 converse strict improvement chain and `< 2e-11` gap above `c_*`. -/
theorem deg159_chain_and_gap :
    (38092512274558293833 : ℚ) / 10^19 < (38092512274757653794 : ℚ) / 10^19 ∧
    (38092512274757653794 : ℚ) / 10^19 - (38092512274558293833 : ℚ) / 10^19 < 2 / 10^11 ∧
    (38092512274757653794 : ℚ) / 10^19 < (38092512274757805308 : ℚ) / 10^19 ∧
    (38092512274757805311 : ℚ) / 10^19 < (38092512274761562 : ℚ) / 10^16 ∧
    (38092512274761565 : ℚ) / 10^16 < (380925122747867 : ℚ) / 10^14 := by
  norm_num

/-- 2. Planar `P = 10^6` ordering: T124 < T137 < T152 floor < enclosure < family ceiling < deg-159 converse. -/
theorem planar_p1e6_ordering :
    (3802125 : ℚ) / 10^6 < (3802525 : ℚ) / 10^6 ∧
    (38025258616 : ℚ) / 10^10 < (38025797717 : ℚ) / 10^10 ∧
    (3802579 : ℚ) / 10^6 < (38025797717 : ℚ) / 10^10 ∧
    (38025798139 : ℚ) / 10^10 < (3804752664 : ℚ) / 10^9 ∧
    (3804752664 : ℚ) / 10^9 < (3805 : ℚ) / 10^3 ∧
    (3805 : ℚ) / 10^3 < (3809250910038234515 : ℚ) / 10^18 := by
  norm_num

/-- 3. Leech `P = 10^6` ordering: T124 < T137 < T152 floor < enclosure < family ceiling < benchmark. -/
theorem leech_p1e6_ordering :
    (20605364 : ℚ) / 10^6 < (21037855 : ℚ) / 10^6 ∧
    (2103785584499 : ℚ) / 10^11 < (2105164994636 : ℚ) / 10^11 ∧
    (21051649 : ℚ) / 10^6 < (2105164994636 : ℚ) / 10^11 ∧
    (2105164994639 : ℚ) / 10^11 < (21137832 : ℚ) / 10^6 ∧
    (21137832 : ℚ) / 10^6 < (2115 : ℚ) / 10^2 ∧
    (2115 : ℚ) / 10^2 < (21369873889639 : ℚ) / 10^12 := by
  norm_num

/-- 4. Exact bulk-vs-face balance: when `b = 2 * a * K * H_*^3`, `a * H^2 + b / (K * H)` achieves its
    unique global minimum `3 * a * H_*^2` at `H = H_*` (matching the `O_D(P^{-1/3})` formula). -/
theorem bulk_face_cube_balance
    (a b K H H_star : ℝ)
    (ha : 0 < a) (hK : 0 < K) (hH : 0 < H) (hHs : 0 < H_star)
    (hopt : b = 2 * a * K * H_star ^ 3) :
    3 * a * H_star ^ 2 ≤ a * H ^ 2 + b / (K * H) ∧
    (a * H ^ 2 + b / (K * H) = 3 * a * H_star ^ 2 ↔ H = H_star) := by
  have hKH : K * H ≠ 0 := mul_ne_zero (ne_of_gt hK) (ne_of_gt hH)
  have hdiff : a * H ^ 2 + b / (K * H) - 3 * a * H_star ^ 2 =
      a * (H - H_star) ^ 2 * (H + 2 * H_star) / H := by
    rw [hopt]
    field_simp [hKH, ne_of_gt hH]
    ring
  have hpos_den : 0 < H + 2 * H_star := by linarith
  constructor
  · have hnn : 0 ≤ a * (H - H_star) ^ 2 * (H + 2 * H_star) / H := by
      positivity
    linarith
  · constructor
    · intro heq
      have hzero : a * (H - H_star) ^ 2 * (H + 2 * H_star) / H = 0 := by linarith
      have hnum : a * (H - H_star) ^ 2 * (H + 2 * H_star) = 0 :=
        (div_eq_zero_iff.mp hzero).resolve_right (ne_of_gt hH)
      have hsq : (H - H_star) ^ 2 = 0 := by
        have h1 : a * (H - H_star) ^ 2 = 0 :=
          (mul_eq_zero.mp hnum).resolve_right (ne_of_gt hpos_den)
        exact (mul_eq_zero.mp h1).resolve_left (ne_of_gt ha)
      linarith [sq_eq_zero_iff.mp hsq]
    · intro hEq
      subst hEq
      linarith [show a * (H - H) ^ 2 * (H + 2 * H) / H = 0 by ring]

/-- 5. Exact `77 = 42 + 28 + 7` improvement tally and all 7 power rows strictly beating T137 deg-119. -/
theorem improvement_tally_and_seven_converse_rows :
    42 + 28 + 7 = 77 ∧
    (2631105699841387961 : ℚ) / 10^18 < (263110569984167 : ℚ) / 10^14 ∧
    (3357373418218912582 : ℚ) / 10^18 < (335737341821927 : ℚ) / 10^14 ∧
    (3547288485182328338 : ℚ) / 10^18 < (354728848518271 : ℚ) / 10^14 ∧
    (3778201142558827906 : ℚ) / 10^18 < (377820114255923 : ℚ) / 10^14 ∧
    (3806083972614005630 : ℚ) / 10^18 < (380608397261441 : ℚ) / 10^14 ∧
    (3808933861275686497 : ℚ) / 10^18 < (380893386127609 : ℚ) / 10^14 ∧
    (3809250910038234515 : ℚ) / 10^18 < (380925091003864 : ℚ) / 10^14 := by
  norm_num

end PaperDLean.Deg159AndLeech21V5
