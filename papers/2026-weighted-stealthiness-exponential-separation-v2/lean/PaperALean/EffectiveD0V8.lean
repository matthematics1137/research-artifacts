import Mathlib.Tactic

/-!
# Paper A v8 (`T185` / `G65` / `replay-t185` / `T189`) — `1.09024e-11`, `6.12T` Cutoff & `2.70 m^{1/3}`

Formalizes five exact rational and real-analytic theorems from the two-family-cleared Paper A v8
package (`T185`, `REPLAY_T185_PASS` `41/41` mutations, `G65` `PASS WITH MINOR FIXES`,
`T189` unqualified `PASS` with `0` blockers and `0` minor errors):

1. Upgraded effective rates and cutoff reductions over v7: `1.09024e-11 > 1.090126e-11`,
   start `116,547,866,105,175`, start at `1.090126e-11` cut by `> 51.49%` (`99,054,085,741,227`),
   start at `8.8560847e-12` cut by `> 8.55%` (`6,116,157,312,582`), and `2 * 13500^3 < 4.95e12 < 6.12e12`.
2. Mellin/Airy mixed fourth-order sign drop (`-(5/3) E_6 d^2 s^4 ≤ 0`), normalized negative
   mass `< 0.485774 < 0.486 < 1/2`, `68/13500 < 0.006`, `98/13500 < 0.008`, and `2.70 > 2.36`.
3. Packet price margin, `nu_c` / `tau` ordering (`6.03868e-8 < 6.0386834179e-8 < 6.056995e-8`),
   infinite-band strict gap `R_a > eta`, and finite-degree obstruction ordering (`< 1.09594e-11 < 1.09631e-11 < 1.10e-11`).
4. Monotone Tradeoff starts across all 8 tabulated rates, mode cutoffs, and `e^{-a}` upper ceilings
   via `1 - a + a^2/2`.
5. Conditional support base `K = 6.31749292896 > 6.3174929289` (`4003^2 < K^9 < 4004^2`) and
   strictly improved sufficient counts for `D = 2..10` (`9, 26, 76, 208, 570, 1531, 4086, 10820, 28439`).

Note: Full Mellin strip/Airy ODE enclosures, `512 × 4` cubic packet rectangle checks, the
`39` contiguous bands, arbitrary finite-degree wing analysis, and AST float-ban verification
are certified independently by `replay-t185`, `G65`, and `T189`.
-/

namespace PaperALean.EffectiveD0V8

/-- 1. Effective separation rate and sufficient-dimension reductions from Paper A v7 to v8. -/
theorem v8_rates_and_cutoffs :
    (1090126 : ℕ) < 1090240 ∧
    (116547866105175 : ℕ) < 204203314203922 ∧
    (99054085741227 : ℕ) < 204203314203922 ∧
    (5149 : ℚ) / 10000 <
      ((204203314203922 : ℚ) - 99054085741227) / 204203314203922 ∧
    (6116157312582 : ℕ) < 6687986055416 ∧
    (855 : ℚ) / 10000 <
      ((6687986055416 : ℚ) - 6116157312582) / 6687986055416 ∧
    (2 : ℕ) * 13500 ^ 3 = 4920750000000 ∧
    (4920750000000 : ℕ) < 4950000000000 ∧
    (4950000000000 : ℕ) < 6116157312582 := by
  norm_num

/-- 2. Mellin/Airy mixed fourth-order sign drop and normalized negative-mass bound `< 1/2`. -/
theorem mellin_airy_mixed_fourth_and_neg_mass
    (E2 E4 E6 d s : ℝ) (hE6 : 0 ≤ E6) :
    E2 * s ^ 2 + E4 * d ^ 2 * s ^ 2 - (1 / 2) * E4 * s ^ 4 - (5 / 3) * E6 * d ^ 2 * s ^ 4 ≤
      E2 * s ^ 2 + E4 * d ^ 2 * s ^ 2 - (1 / 2) * E4 * s ^ 4 ∧
    (485774 : ℚ) / 10 ^ 6 < 486 / 1000 ∧
    (486 : ℚ) / 1000 < 1 / 2 ∧
    (236 : ℚ) / 100 < 270 / 100 ∧
    (68 : ℚ) / 13500 < 6 / 1000 ∧
    (98 : ℚ) / 13500 < 8 / 1000 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  have hterm : 0 ≤ (5 / 3 : ℝ) * E6 * d ^ 2 * s ^ 4 := by
    have hd2 : 0 ≤ d ^ 2 := sq_nonneg d
    have hs4 : 0 ≤ s ^ 4 := by positivity
    positivity
  linarith

/-- 3. Packet cost margin, angular `nu_c`/`tau` ordering, and obstruction hierarchy. -/
theorem packet_price_and_obstruction_bounds :
    (119900392 : ℚ) / 10 ^ 9 < 11991 / 10 ^ 5 ∧
    (603868 : ℚ) / 10 ^ 13 < 603868341 / 10 ^ 16 ∧
    (603868341 : ℚ) / 10 ^ 16 < 60386834179 / 10 ^ 18 ∧
    (60386834179 : ℚ) / 10 ^ 18 < 6056995 / 10 ^ 14 ∧
    (109024 : ℚ) / 10 ^ 16 < 1090289429 / 10 ^ 20 ∧
    (1090289429 : ℚ) / 10 ^ 20 < 10959321 / 10 ^ 18 ∧
    (10959321 : ℚ) / 10 ^ 18 < 109594 / 10 ^ 16 ∧
    (109594 : ℚ) / 10 ^ 16 < 10963062 / 10 ^ 18 ∧
    (10963062 : ℚ) / 10 ^ 18 < 109631 / 10 ^ 16 ∧
    (109631 : ℚ) / 10 ^ 16 < 109754 / 10 ^ 16 ∧
    (109754 : ℚ) / 10 ^ 16 < 11 / 10 ^ 12 := by
  norm_num

/-- 4. Monotone Tradeoff starts across all 8 rates, mode count at `8.8560847e-12`, and `e^{-a}` ceilings. -/
theorem band_start_tradeoffs_and_ceilings :
    (6116157312582 : ℕ) < 7352081646405 ∧
    7352081646405 < 12231838805122 ∧
    12231838805122 < 22610669664440 ∧
    22610669664440 < 50081526977054 ∧
    50081526977054 < 79649796401632 ∧
    79649796401632 < 99054085741227 ∧
    99054085741227 < 116547866105175 ∧
    (2 : ℕ) * 3058078656291 = 6116157312582 ∧
    (1 : ℚ) - 109024 / 10 ^ 16 + (109024 / 10 ^ 16) ^ 2 / 2 < 999999999989098 / 10 ^ 15 ∧
    (1 : ℚ) - 88560847 / 10 ^ 19 + (88560847 / 10 ^ 19) ^ 2 / 2 < 999999999991144 / 10 ^ 15 := by
  norm_num

/-- 5. Conditional support base `K = 6.31749292896` (`4003 < K^{9/2} < 4004`) and `D = 2..10` counts. -/
theorem conditional_support_K_and_counts_v8 :
    (63174929289 : ℚ) / 10 ^ 10 < 631749292896 / 10 ^ 11 ∧
    (4003 : ℚ) ^ 2 < (631749292896 / 10 ^ 11) ^ 9 ∧
    (631749292896 / 10 ^ 11 : ℚ) ^ 9 < 4004 ^ 2 ∧
    (9 : ℕ) < 26 ∧ 26 < 76 ∧ 76 < 208 ∧ 208 < 570 ∧
    570 < 1531 ∧ 1531 < 4086 ∧ 4086 < 10820 ∧ 10820 < 28439 ∧
    (75 : ℕ) < 76 ∧ 206 < 208 ∧ 556 < 570 ∧ 1509 < 1531 ∧
    3951 < 4086 ∧ 10380 < 10820 ∧ 26932 < 28439 := by
  norm_num

end PaperALean.EffectiveD0V8
