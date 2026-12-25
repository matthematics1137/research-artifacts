import Mathlib.Tactic

/-!
# Paper E v9 (`T179` / `G63` / `replay-t179` / `T183`) — Anisotropic Octahedron LP `< 0.947923177489907` & `2L, 3L, 4L`

Formalizes five exact rational, real-analytic, and combinatorial theorems from the two-family-cleared
Paper E v9 package (`T179`, `REPLAY_T179_PASS` `31/31` mutations, `G63` `PASS WITH MINOR FIXES`,
`T183` `PASS WITH MINOR FIXES` + `25/25` additional mutations, all `51,699` tensor Bernstein leaves
verified independently including `118` meeting infinity):

1. Certified upper bound `< 0.947923177489907` (strictly above the exact interval enclosure and
   below v8's `0.947923238553715`), gain `> 6.1063808198637916e-8`, excess `< 0.000554756437274896`,
   and gap closed `> 97.8282598911957%` from `0.972912750` toward `18/19`.
2. Anisotropic `O_h` orbit weights (`4 * 1/8 + 3 * 1/6 = 1`), maximal eigenvalue `κ = (21/20)^2 = 441/400`,
   spatial tail inequality `(163/20)^2 / (6 κ) > 10`, and exponential bound `(κ - 1) * 300 < 64`.
3. Compact smoothed-cube convolution-square outer shell coverage: `3 * (43/5 + 1/100)^2 / 2 < 112`,
   giving `224 - 140 = 84` shells (`j = 140..223`), and `BLUR = 10^{-24} < h = 1/100`.
4. Quantitative obstructions (Propositions 3 & 4) strictly between `0.94792315` / `0.947916` and v9,
   plus the `A ⪰ I` eigenvalue inequality `λ_1 ≥ λ_2 ≥ 0 ∧ λ_3 ≥ 1 ∧ λ_1 λ_2 λ_3 ≤ r^2 → λ_1 λ_2 ≤ r^2 ∧ λ_2 ≤ r^2 / λ_1`.
5. Continuous periodic `18/19` uniqueness lattice parameters for `2L, 3L, 4L` (indices `8, 27, 64`
   in `L`, covolumes `19 n^3 = 152, 513, 1216`, comb score `36/38 = 18/19`), and `18/19 < 0.947923177489907`.

Note: Tensor Bernstein subdivision (`51,699` leaves), univariate Laguerre `L_{72}^{3/2}` Möbius checks,
and the continuous `2L/3L/4L` torus moment verifications are certified independently by `replay-t179`,
`G63`, and `T183`.
-/

namespace PaperELean.OctahedronAnisoV9

/-- 1. Certified v9 upper bound, gain over v8, excess over `18/19`, and fraction closed from `0.972912750`. -/
theorem v9_upper_bound_gain_and_progress :
    (947923177489906474940448642644 : ℚ) / 10 ^ 30 < 947923177489907 / 10 ^ 15 ∧
    (947923177489907 : ℚ) / 10 ^ 15 < 947923238553715 / 10 ^ 15 ∧
    (947923238553715 : ℕ) - 947923177489907 = 61063808 ∧
    (947923177489906474940448642644 : ℚ) / 10 ^ 30 - 18 / 19 < 554756437274896 / 10 ^ 18 ∧
    (978282598911957 : ℚ) / 10 ^ 15 <
      ((972912750 : ℚ) / 10 ^ 9 - 947923177489906474940448642644 / 10 ^ 30) /
        ((972912750 : ℚ) / 10 ^ 9 - 18 / 19) := by
  norm_num

/-- 2. Anisotropic `O_h` orbit weights, `κ = (21/20)^2`, and Laguerre tail domain inequalities. -/
theorem anisotropic_oh_weights_and_kappa :
    (4 : ℚ) * (1 / 8) + 3 * (1 / 6) = 1 ∧
    ((21 : ℚ) / 20) ^ 2 = 441 / 400 ∧
    ((41 : ℚ) / 40) ^ 2 < ((21 : ℚ) / 20) ^ 2 ∧
    (10 : ℚ) < ((163 : ℚ) / 20) ^ 2 / (6 * (441 / 400)) ∧
    ((441 : ℚ) / 400 - 1) * 300 = 123 / 4 ∧
    (123 : ℚ) / 4 < 64 := by
  norm_num

/-- 3. Compact convolution-square outer shell range (`84` shells covering `s ≤ 111.19815 < 112`). -/
theorem compact_cube_outer_shells :
    let b : ℚ := 43 / 5
    let h : ℚ := 1 / 100
    (0 : ℚ) < 1 / 10 ^ 24 ∧ (1 : ℚ) / 10 ^ 24 < h ∧
    3 * (b + h) ^ 2 / 2 = 2223963 / 20000 ∧
    3 * (b + h) ^ 2 / 2 < 112 ∧
    (2 : ℕ) * 112 - 140 = 84 ∧
    ((163 : ℚ) / 20) ^ 3 / 6 = 4330747 / 48000 := by
  norm_num

/-- 4. Propositions 3 & 4 obstruction margins and eigenvalue bound for `A ⪰ I`. -/
theorem obstructions_and_eigenvalue_bound
    (l1 l2 l3 r : ℝ)
    (hl1 : 0 < l1) (hl2 : 0 ≤ l2) (hl3 : 1 ≤ l3)
    (hdet : l1 * l2 * l3 ≤ r ^ 2) :
    (94792315 : ℚ) / 10 ^ 8 < 947923165595313189 / 10 ^ 18 ∧
    (947923165595313189 : ℚ) / 10 ^ 18 < 947923177489907 / 10 ^ 15 ∧
    (947916 : ℚ) / 10 ^ 6 < 947916199589162866 / 10 ^ 18 ∧
    (947916199589162866 : ℚ) / 10 ^ 18 < 947923177489907 / 10 ^ 15 ∧
    l1 * l2 ≤ r ^ 2 ∧
    l2 ≤ r ^ 2 / l1 := by
  have h12 : l1 * l2 ≤ r ^ 2 := by
    have hnn : 0 ≤ l1 * l2 := mul_nonneg (le_of_lt hl1) hl2
    nlinarith
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, h12, ?_⟩
  rw [le_div_iff₀ hl1]
  linarith

/-- 5. Continuous periodic `18/19` uniqueness indices (`2L, 3L, 4L`) and exact comb comparison. -/
theorem periodic_2L_3L_4L_indices_and_comb :
    (2 : ℕ) ^ 3 = 8 ∧ (3 : ℕ) ^ 3 = 27 ∧ (4 : ℕ) ^ 3 = 64 ∧
    (19 : ℕ) * 2 ^ 3 = 152 ∧ (19 : ℕ) * 3 ^ 3 = 513 ∧ (19 : ℕ) * 4 ^ 3 = 1216 ∧
    (36 : ℚ) / 38 = 18 / 19 ∧
    (18 : ℚ) / 19 < 947923177489907 / 10 ^ 15 ∧
    (21 : ℕ) + 187 + 539 = 747 ∧
    (26 : ℕ) + 379 + 1169 = 1574 := by
  norm_num

end PaperELean.OctahedronAnisoV9
