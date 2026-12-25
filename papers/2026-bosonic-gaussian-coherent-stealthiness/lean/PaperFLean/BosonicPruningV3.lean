/-
Paper F v3 (T148, two-family cleared by T154 + F48): exact algebraic core of
the repaired §7 two-tilt gap identity, optimal Hölder weight balance for (19),
binary common-squeeze maximizing identity, upgraded P=10^6 quantum/classical
mode bounds & c_4 ceiling, and Table D effective mode cutoffs & upward e^{-a}
ceilings on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperFLean.V3

/-- Exact cross-occupation weight omitted by Paper F v2's erroneous trace
    identity (`bosonic_v3.md:591-600`, `T143` §1, `F48` §1): for real `u, v`,
    `u^2 + v^2 - 2 u v = (u - v)^2 ≥ 0`, strictly positive whenever `u ≠ v`. -/
theorem t148_cross_occupation_gap_identity (u v : ℝ) :
    u ^ 2 + v ^ 2 - 2 * u * v = (u - v) ^ 2 ∧
      0 ≤ (u - v) ^ 2 ∧
      (u ≠ v → 0 < (u - v) ^ 2) := by
  refine ⟨by ring, sq_nonneg (u - v), ?_⟩
  intro hne
  exact sq_pos_of_ne_zero (sub_ne_zero.mpr hne)

/-- Exact Hölder weight balance restoring (19) in `bosonic_v3.md:629-633`:
    `θ = 2√B / (2√B + 1)` solves `-θ/2 + (1 - θ) √B = 0` for all `B > 0`. -/
theorem t148_holder_weight_balance (B : ℝ) (hB : 0 < B) :
    let s := Real.sqrt B
    let θ := 2 * s / (2 * s + 1)
    0 < θ ∧ θ < 1 ∧ -θ / 2 + (1 - θ) * s = 0 := by
  intro s θ
  have hs : 0 < s := Real.sqrt_pos.mpr hB
  have hden : 0 < 2 * s + 1 := by linarith
  refine ⟨div_pos (by linarith) hden, ?_, ?_⟩
  · rw [div_lt_one hden]; linarith
  · dsimp only [θ]
    field_simp [hden.ne']
    ring

/-- Exact common-squeeze binary maximizing identity (`bosonic_v3.md:700-711`):
    for `y > 0` and `h = (y - 1)^2 / (4 y)`, `4 y (S - h) = 4 S (S + 1) - (y - 1 - 2 S)^2`,
    attaining its unique maximum `4 S (S + 1)` at `y = 1 + 2 S`. -/
theorem t148_binary_common_squeeze_identity (S y : ℝ) (hy : y ≠ 0) :
    4 * y * (S - (y - 1) ^ 2 / (4 * y)) = 4 * S * (S + 1) - (y - 1 - 2 * S) ^ 2 ∧
      4 * y * (S - (y - 1) ^ 2 / (4 * y)) ≤ 4 * S * (S + 1) := by
  have heq : 4 * y * (S - (y - 1) ^ 2 / (4 * y)) = 4 * S * (S + 1) - (y - 1 - 2 * S) ^ 2 := by
    field_simp [hy]
    ring
  exact ⟨heq, by rw [heq]; nlinarith [sq_nonneg (y - 1 - 2 * S)]⟩

/-- Upgraded `P = 10^6` bosonic `b = 0` and `b = 1` bounds, `c_4` ceiling
    improvement (`5.60851474 > 5.5985847680 > 5.5972591221`), and standalone
    `k = 22` (`D = 44`) strict mode separation. -/
theorem t148_bosonic_1e6_and_mode22 :
    (2688508 : ℕ) < 2688790 ∧
      (3292736 : ℕ) < 3293083 ∧
      (14876008 : ℕ) < 18219316 ∧
      (55972591221 : ℕ) < 55985847680 ∧
      (55985847680 : ℕ) < 56085147400 ∧
      (1901767865 : ℕ) < 1901769978 ∧
      1901769978 - 1901767865 = (2113 : ℕ) := by
  omega

/-- Exact `k_0 = ⌈D_0 / 2⌉` mode cutoffs and strictly-rounded-up `e^{-a}`
    ceilings (via `e^{-a} < 1 - a + a^2 / 2`) for all four Table D rows. -/
theorem t148_table_d_mode_cutoffs_and_ceilings :
    (2864876666750754 + 1) / 2 = (1432438333375377 : ℕ) ∧
      (422185004717212 + 1) / 2 = (211092502358606 : ℕ) ∧
      (106464304321719 + 1) / 2 = (53232152160860 : ℕ) ∧
      (13244721662965 + 1) / 2 = (6622360831483 : ℕ) ∧
      (1 : ℚ) - 10277585 / 10 ^ 18 + (10277585 / 10 ^ 18) ^ 2 / 2 < 999999999989723 / 10 ^ 15 ∧
      (1 : ℚ) - 10252 / 10 ^ 15 + (10252 / 10 ^ 15) ^ 2 / 2 < 999999999989749 / 10 ^ 15 ∧
      (1 : ℚ) - 1013 / 10 ^ 14 + (1013 / 10 ^ 14) ^ 2 / 2 < 999999999989871 / 10 ^ 15 ∧
      (1 : ℚ) - 88560847 / 10 ^ 19 + (88560847 / 10 ^ 19) ^ 2 / 2 < 999999999991144 / 10 ^ 15 := by
  norm_num

end PaperFLean.V3
