import Mathlib.Tactic

/-!
# Paper A v6.1 (`T159`) — Effective `D_0`, Four-Lip Quadratic Slack Rescue & Band Accounting

Formalizes five headline arithmetic and algebraic relations from the two-family-cleared
Paper A v6.1 (`T159`, verified by `replay-t159`, `G52`, and `T162`):
1. Headline rate (`1.088106e-11`, `> +5.87%`), cutoff (`8,635,629,774,378`, `> -34.79%`),
   Mellin (`1.383 > 1.076`, `> +28.53%`), and amplitude (`25.15716 < 25.17 < 26.48`) improvements.
2. Exact completing-the-square rescue for the four-lip slit bound `R_s`: for all real
   `delta_c > 0`, `tau > 0`, `B_0`, `v`,
   `(delta_c / tau) * v ^ 2 + B_0 * v ≥ -(B_0 ^ 2 * tau) / (4 * delta_c)`.
3. Concrete budget at `S = 5.25514` (`b = 1.984`) and `S = 5.4` (`b = 2.001`) confirming
   `0.01757 - c_act(S) > 3.89e-5` on both branches, plus `2.3 + 0.8 = 3.1`.
4. Exact Mellin atom concavity algebraic inequality matching `replay.py:1565`:
   `(1383/1000)^3 * (4 * 10^12) > 9^3` and `3/2 - (2/9) * 9 = -1/2 < 0`.
5. Band telescoping identity (`25202574647207475063 - 8611228663479 = 25202566035978811584`),
   strictly increasing `D = 2..9` support counts `[9, 26, 73, 200, 549, 1407, 3830, 9694]`,
   and `4003^2 < K^9 < 4004^2` for `K = 6.3174929258`.

Note: Analytic contour/Mellin estimates and interval tables are verified independently
by `replay-t159`, `G52`, and `T162`.
-/

namespace PaperALean.EffectiveD0V6

/-- 1. Rate (`+5.87%`), cutoff (`-34.79%`), Mellin (`+28.53%`), and amplitude improvements. -/
theorem rate_and_cutoff_jumps :
    (10277585 : ℚ) / 10^18 < (1088106 : ℚ) / 10^17 ∧
    ((1088106 : ℚ) / 10^17 - (10277585 : ℚ) / 10^18) / ((10277585 : ℚ) / 10^18) > 587 / 10000 ∧
    (8635629774378 : ℚ) < 13244721662965 ∧
    ((13244721662965 : ℚ) - 8635629774378) / 13244721662965 > 3479 / 10000 ∧
    (1076 : ℚ) / 1000 < (1383 : ℚ) / 1000 ∧
    ((1383 : ℚ) / 1000 - (1076 : ℚ) / 1000) / ((1076 : ℚ) / 1000) > 2853 / 10000 ∧
    (2515716 : ℚ) / 10^5 < (2517 : ℚ) / 100 ∧
    (2517 : ℚ) / 100 < (2648 : ℚ) / 100 := by
  norm_num

/-- 2. Exact completing-the-square lower bound rescuing the four-lip slit estimate `R_s`. -/
theorem four_lip_quadratic_slack_rescue
    (delta_c tau B_0 v : ℝ)
    (hdc : 0 < delta_c) (htau : 0 < tau) :
    -(B_0 ^ 2 * tau) / (4 * delta_c) ≤ (delta_c / tau) * v ^ 2 + B_0 * v := by
  have hsq : 0 ≤ (delta_c / tau) * (v + B_0 * tau / (2 * delta_c)) ^ 2 := by
    positivity
  have hid : (delta_c / tau) * v ^ 2 + B_0 * v - (-(B_0 ^ 2 * tau) / (4 * delta_c)) =
      (delta_c / tau) * (v + B_0 * tau / (2 * delta_c)) ^ 2 := by
    field_simp [ne_of_gt hdc, ne_of_gt htau]
    ring
  linarith

/-- 3. Concrete `c_act(S)` margins at `S = 5.25514` (`b = 1.984`) and `S = 5.4` (`b = 2.001`),
       plus `2.3 + 0.8 = 3.1` matching the unchanged `R_s` coefficient. -/
theorem four_lip_concrete_budget :
    let c_act (b S : ℚ) := (1 : ℚ) / 4000 + (1001 / 1000) * b^2 / (8 * (998 / 1000)^2 * (1 + S^2))
    (1757 : ℚ) / 100000 - c_act (1984 / 1000) (525514 / 100000) > 389 / 10000000 ∧
    (1757 : ℚ) / 100000 - c_act (2001 / 1000) (54 / 10) > 389 / 10000000 ∧
    (1 : ℚ) / 4 * (1 / (4 * (389 / 10000000))) < (8 / 10) * 10000 ∧
    (23 : ℚ) / 10 + 8 / 10 = 31 / 10 := by
  norm_num

/-- 4. Mellin atom concavity algebraic guard (`replay.py:1565`) for `n >= 8e12`. -/
theorem mellin_atom_concavity :
    ((1383 : ℚ) / 1000) ^ 3 * (4 * 10^12) > 9 ^ 3 ∧
    (3 : ℚ) / 2 - (2 / 9) * 9 = -(1 / 2) ∧
    (-(1 : ℚ) / 2) < 0 := by
  norm_num

/-- 5. Exact 94-band telescoping identity, `D = 2..9` support chain, and `4003^2 < K^9 < 4004^2`. -/
theorem band_telescoping_and_support :
    (25202574647207475063 : ℕ) - 8611228663479 = 25202566035978811584 ∧
    (9 : ℕ) < 26 ∧ 26 < 73 ∧ 73 < 200 ∧ 200 < 549 ∧ 549 < 1407 ∧ 1407 < 3830 ∧ 3830 < 9694 ∧
    (4003 : ℚ) ^ 2 < ((63174929258 : ℚ) / 10^10) ^ 9 ∧
    ((63174929258 : ℚ) / 10^10) ^ 9 < (4004 : ℚ) ^ 2 := by
  norm_num

end PaperALean.EffectiveD0V6
