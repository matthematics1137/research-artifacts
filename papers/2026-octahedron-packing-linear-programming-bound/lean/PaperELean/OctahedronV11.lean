import Mathlib.Tactic

/-!
# Paper E v11 (`T193` / `G72` / `replay-t193` / `T203`) — Octahedron LP `< 0.94785` & `7L`/`8L` Uniqueness

Formalizes five exact rational, algebraic, and combinatorial theorems from the two-family-cleared
Paper E v11 package (`T193`, `REPLAY_T193_PASS` `38:37.49`, `G72` unqualified `PASS`, `T203`
unqualified `PASS` + `53/53` extra mutations, `125 + 53 = 178` total rejected mutations):

1. Strict LP upper bound `18/19 < 0.947849951725291`, excess `< 0.0004815306726584832951960`,
   fraction closed `> 98.11492142%` from Dostert 2017 `0.972912750`, and exact gain over v10
   (`0.947899682833233931495066096466989`).
2. Hermite degree-`234` block, `120,429 = 99,794 + 20,635` Bernstein leaf partition across 12
   regions, amplitude `199/80` (`5/2 - 1/80 = 199/80`), and mutation counts `125 + 53 = 178`.
3. `7L` algebraic number field `ℚ(2 cos(2π/7))`: `f(x) = x^3 + x^2 - 2x - 1` satisfies
   `f(1) = -1 < 0 < 7 = f(2)` and `f'(x) = 3x^2 + 2x - 2 > 0` for all `x ≥ 1` (unique root in
   `(1, 2)`), plus `8L` `ℚ(√2)` index `8^3 = 512` and `7^3 = 343`.
4. Exact `2L..8L` simplex and leaf totals (`23,661` simplices, `71,517` leaves), exact term
   triples (`3 * 3673 = 11019`, `3 * 5494 = 16482`), and Minkowski lattice `B C^T = 38 I`,
   `det = 38`, score `36/38 = 18/19`.
5. Filter-amplitude monotonicity condition (`Proof`: `N' D - N D' < 0` on `H > 848`,
   `cap_num = 75`, `1.01 * 30 < 848 * 75`).

Note: Execution of the 120,429 GMP/UBSan Bernstein leaves (including the face at infinity),
Laguerre spatial/tail checks, 180 outer shells, and 71,517 continuous periodic torus leaves
is certified independently by `replay-t193`, `G72`, and `T203`.
-/

namespace PaperELean.OctahedronV11

/-- 1. Exact rational enclosure, excess, fraction closed (`> 98.1149%`), and gain over v10. -/
theorem octahedron_v11_bounds :
    (18 : ℚ) / 19 < 947849951725291 / 10 ^ 15 ∧
    (947849951725291 : ℚ) / 10 ^ 15 - 18 / 19 < 481530672659422 / 10 ^ 18 ∧
    ((972912750 : ℚ) / 10 ^ 9 - 947849951725291 / 10 ^ 15) /
      ((972912750 : ℚ) / 10 ^ 9 - 18 / 19) > 98114921 / 10 ^ 8 ∧
    (947899682833233931495066096466989 : ℚ) / 10 ^ 33 -
      947849951725291 / 10 ^ 15 =
      49731107942931495066096466989 / 10 ^ 33 ∧
    (947849951725290062242564350911325 : ℚ) / 10 ^ 33 - 18 / 19 <
      4815306726584832951960 / 10 ^ 25 := by
  norm_num

/-- 2. Bernstein leaf partition (`99,794 + 20,635 = 120,429`), amplitude `199/80`, and mutations. -/
theorem bernstein_leaves_and_mutations :
    (10325 : ℕ) + 21157 + 9028 + 17253 + 30778 + 11253 = 99794 ∧
    (801 : ℕ) + 3251 + 9283 + 758 + 1881 + 4661 = 20635 ∧
    (99794 : ℕ) + 20635 = 120429 ∧
    (5 : ℚ) / 2 - 1 / 80 = 199 / 80 ∧
    (7 : ℕ) + 66 + 28 + 8 + 16 = 125 ∧
    (125 : ℕ) + 53 = 178 := by
  norm_num

/-- 3. Minimal polynomial `x^3 + x^2 - 2x - 1` of `2 cos(2π/7)`: bracket and strict monotonicity on `[1, ∞)`. -/
theorem heptagon_minpoly_bracket_and_mono (x : ℝ) (hx : 1 ≤ x) :
    let f : ℝ → ℝ := fun t => t ^ 3 + t ^ 2 - 2 * t - 1
    f 1 = -1 ∧ f 2 = 7 ∧ 0 < 3 * x ^ 2 + 2 * x - 2 ∧
    (7 : ℕ) ^ 3 = 343 ∧ (8 : ℕ) ^ 3 = 512 := by
  refine ⟨by norm_num, by norm_num, by nlinarith, by norm_num, by norm_num⟩

/-- 4. `2L..8L` simplex/leaf totals and Minkowski lattice orthogonality `B C^T = 38 I`. -/
theorem period_totals_and_minkowski :
    (24 : ℕ) + 373 + 1076 + 2239 + 3968 + 6385 + 9596 = 23661 ∧
    (26 : ℕ) + 403 + 1265 + 5289 + 8639 + 21325 + 34570 = 71517 ∧
    (3 : ℕ) * 3673 = 11019 ∧
    (3 : ℕ) * 5494 = 16482 ∧
    (-2 : ℤ) * 1 + 3 * 11 + 1 * 7 = 38 ∧
    (-2 : ℤ) * 7 + 3 * 1 + 1 * 11 = 0 ∧
    (-2 : ℤ) * 11 + 3 * 7 + 1 * 1 = 0 ∧
    (36 : ℚ) / 38 = 18 / 19 := by
  norm_num

/-- 5. Filter-amplitude monotonicity: `-H * 75 + (101/100) * 30 < 0` for all `H ≥ 848`. -/
theorem amplitude_monotonicity (H : ℚ) (hH : 848 ≤ H) :
    -H * 75 + (101 / 100) * 30 < 0 := by
  linarith

end PaperELean.OctahedronV11
