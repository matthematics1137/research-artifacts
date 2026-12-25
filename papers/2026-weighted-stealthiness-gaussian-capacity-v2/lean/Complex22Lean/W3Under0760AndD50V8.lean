import Mathlib.Tactic

/-!
# Paper B v3.8 (`T166` / `G61` / `T181`) — `W_3 < 0.760`, `D = 49, 50`, and Range Clarification

Formalizes five exact rational, real-analytic, and combinatorial theorems from Paper B v3.8
(`T166`, verified by `REPLAY_T166_PASS` `53,134,695` nodes / `0` unresolved, `G61`
`PASS WITH MINOR FIXES`, and `T181` `33/33` mutations detected; note `T181`'s scope fix at
`summary.md:5` distinguishing equality cases `d ∈ {1, 2, 8, 24}` from strict gaps):

1. `W_3 < 0.75994145043 < 0.760 < 0.76040079682 < L_3 = 0.77974663800` proved uniformly
   over the exact `s_0` and `M` enclosures at `u = 19/25`.
2. `D = 49` and `D = 50` `10^21`-scale floor separations, strict gap arithmetic, and exact
   triangle node totals (`41,547,302` targeted, `53,134,695` full 13-row total).
3. Triangle-subset squared-median bound `(r^2 + (r + t)^2) / 2 - t^2 / 4 = (r + t/2)^2 ≤ 9 b^2 / 4`
   and exact `D = 49, 50` kernel table headroom (`488,853 < 496,000 < 496,948`).
4. High-dimensional radial Wronskian energy dissipation algebraic identity
   `2*Y*Y' + 2*Y'*(-q*Y)/q - q'*Y'^2/q^2 = -q'*Y'^2/q^2 ≤ 0` and `q(32) > 0`
   for `m ∈ {49, 50, 51, 52}`.
5. Exact 13-row strict comparison inequalities (`d ∈ {3..7, 43..50}`) and the `d = 1`
   non-strict boundary (`W_1 ≥ 1 ≥ Δ_LP,1 → ¬(W_1 < Δ_LP,1)`).

Note: Full Laguerre/Schur matrix positivity, Bernstein tail subdivision, dual shell sums,
and the `53,134,695`-node C++20 `cover.cpp` spatial cover are verified independently by
`replay-t166`, `G61`, and `T181`.
-/

namespace Complex22Lean.W3Under0760AndD50V8

/-- 1. Uniform `W_3 < 0.75994145043 < 0.760` over exact `(s_0, M)` enclosures at `u = 19/25`. -/
theorem w3_under_0760_and_exact_ratio
    (s0 M : ℝ)
    (hs0_lo : (37999415102272 : ℝ) / 10 ^ 18 ≤ s0)
    (hs0_hi : s0 < (37999415102273 : ℝ) / 10 ^ 18)
    (hM_lo : (648962628723310068 : ℝ) / 10 ^ 18 ≤ M)
    (hM_hi : M < (648962628723310069 : ℝ) / 10 ^ 18) :
    let u : ℝ := 19 / 25
    u ^ 2 * M / (u * M + s0) < (75994145043 : ℝ) / 10 ^ 11 ∧
    (759941450422587180 : ℝ) / 10 ^ 18 ≤ u ^ 2 * M / (u * M + s0) ∧
    (75994145043 : ℝ) / 10 ^ 11 < 760 / 1000 ∧
    (77974663800 : ℕ) - 75994145043 = 1980518757 ∧
    (76040079682 : ℕ) - 75994145043 = 45934639 ∧
    (76000000000 : ℕ) - 75994145043 = 5854957 := by
  intro u
  norm_num at hs0_lo hs0_hi hM_lo hM_hi
  have hden_pos : 0 < u * M + s0 := by
    dsimp [u]
    linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [div_lt_iff₀ hden_pos]
    dsimp [u]
    norm_num
    linarith
  · rw [le_div_iff₀ hden_pos]
    dsimp [u]
    norm_num
    linarith
  · norm_num
  · omega
  · omega
  · omega

/-- 2. Exact `D = 49, 50` `10^21`-scale rounding separation and triangle node totals. -/
theorem d49_d50_floor_separation_and_gaps :
    (315796274634540 : ℚ) / 10 ^ 6 < 315796275 ∧
    (315796376 : ℚ) ≤ 315796376727071 / 10 ^ 6 ∧
    (315796376 : ℕ) - 315796275 = 101 ∧
    (315796376727071 : ℕ) - 315796274634540 = 102092531 ∧
    (220039261176654 : ℚ) / 10 ^ 6 < 220039262 ∧
    (220039266 : ℚ) ≤ 220039266737679 / 10 ^ 6 ∧
    (220039266 : ℕ) - 220039262 = 4 ∧
    (220039266737679 : ℕ) - 220039261176654 = 5561025 ∧
    (40919092 : ℕ) + 400611 + 227599 = 41547302 ∧
    (40919092 : ℕ) + 1828811 + 6564096 + 590487 + 712171 + 380841 + 388547 +
      280878 + 274149 + 277290 + 290123 + 400611 + 227599 = 53134695 := by
  norm_num

/-- 3. Triangle-subset median cap `Y_t ≤ 9 b^2 / 4` and exact `D = 49, 50` table headroom. -/
theorem triangle_median_cap_and_table_headroom
    (r t b : ℝ) (hr0 : 0 ≤ r) (hrb : r ≤ b) (ht0 : 0 ≤ t) (htb : t ≤ b) :
    (r ^ 2 + (r + t) ^ 2) / 2 - t ^ 2 / 4 = (r + t / 2) ^ 2 ∧
    (r + t / 2) ^ 2 ≤ 9 * b ^ 2 / 4 ∧
    (9 : ℚ) * (92800 / 12800) ^ 2 / 4 = 118265625 / 1000000 ∧
    (118265625 : ℚ) / 1000000 * 4000 ≤ 473063 ∧
    (473063 : ℕ) < 496000 ∧
    (9 : ℚ) * (94336 / 12800) ^ 2 / 4 = 122213025 / 1000000 ∧
    (122213025 : ℚ) / 1000000 * 4000 ≤ 488853 ∧
    (488853 : ℕ) < 496000 ∧
    (496000 : ℕ) - 488853 = 7147 ∧
    (496000 : ℕ) < 496948 := by
  refine ⟨by ring, by nlinarith, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-- 4. Wronskian radial energy dissipation identity and strict positivity of `q(32)` for `m = 49..52`. -/
theorem dual_high_wronskian_energy_monotone_and_q_pos
    (p z Y Y1 Y2 : ℝ)
    (hp : 1 ≤ p) (hz : 0 < z)
    (hq : 0 < 1 - p * (p - 1) / z ^ 2)
    (hode : Y2 = -(1 - p * (p - 1) / z ^ 2) * Y) :
    let q : ℝ := 1 - p * (p - 1) / z ^ 2
    let q1 : ℝ := 2 * p * (p - 1) / z ^ 3
    2 * Y * Y1 + 2 * Y1 * Y2 / q - q1 * Y1 ^ 2 / q ^ 2 ≤ 0 ∧
    (1024 : ℚ) - (24 : ℚ) * 23 = 472 ∧
    (1024 : ℚ) - (49 / 2 : ℚ) * (47 / 2) = 1793 / 4 ∧
    (1024 : ℚ) - (25 : ℚ) * 24 = 424 ∧
    (1024 : ℚ) - (51 / 2 : ℚ) * (49 / 2) = 1597 / 4 ∧
    (1597 : ℚ) / 4 = 39925 / 100 := by
  intro q q1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have hq_ne : q ≠ 0 := ne_of_gt hq
    have hsimp : 2 * Y * Y1 + 2 * Y1 * Y2 / q - q1 * Y1 ^ 2 / q ^ 2 = -(q1 * Y1 ^ 2 / q ^ 2) := by
      rw [hode]
      change 2 * Y * Y1 + 2 * Y1 * (-q * Y) / q - q1 * Y1 ^ 2 / q ^ 2 = -(q1 * Y1 ^ 2 / q ^ 2)
      field_simp [hq_ne]
      ring
    rw [hsimp]
    have hq1_nn : 0 ≤ q1 := by
      dsimp [q1]
      apply div_nonneg
      · nlinarith
      · positivity
    have hnum_nn : 0 ≤ q1 * Y1 ^ 2 := mul_nonneg hq1_nn (sq_nonneg Y1)
    linarith [div_nonneg hnum_nn (sq_nonneg q)]
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num

/-- 5. Exact 13 strict rows (`d ∈ {3..7, 43..50}`) and the `d = 1` non-strict equality boundary. -/
theorem marked_range_d1_boundary_and_13_strict_rows
    (W1 DLP1 : ℝ) (hW1 : 1 ≤ W1) (hLP1 : DLP1 ≤ 1) :
    ¬ (W1 < DLP1) ∧
    (75994145043 : ℕ) < 77974663800 ∧
    (63901409178 : ℕ) < 64770484400 ∧
    (51555751044 : ℕ) < 52497990000 ∧
    (41337513143 : ℕ) < 41767333300 ∧
    (32410599272 : ℕ) < 32745541500 ∧
    (2716903404 : ℕ) < 2716905694 ∧
    (1901767865 : ℕ) < 1901769978 ∧
    (1330088916 : ℕ) < 1330089378 ∧
    (929513887 : ℕ) < 929515006 ∧
    (649074934 : ℕ) < 649075685 ∧
    (452906358 : ℕ) < 452906672 ∧
    (315796275 : ℕ) < 315796376 ∧
    (220039262 : ℕ) < 220039266 := by
  refine ⟨by linarith, by omega, by omega, by omega, by omega, by omega, by omega,
    by omega, by omega, by omega, by omega, by omega, by omega, by omega⟩

end Complex22Lean.W3Under0760AndD50V8
