import Mathlib.Tactic

/-!
# Paper E v6 (`T155`) — Exact Regular Octahedron Autocorrelation, Infinite-`Z^3` `18/19` & 3D `l_p`

Formalizes five headline exact rational/algebraic relations from the two-family-cleared
Paper E v6 (`T155`, verified by `replay-t155`, `G51a`, `G51b`, and `T161`):
1. Exact rational autocorrelation upper bound
   `U = 23535506640097933764025473057404484 / 24794911296341522234747757761113645 < 0.949207132012229`
   and exact gap above Minkowski's `18/19` (`< 0.001838710959597`) and reciprocal (`> 1.053510836860334`).
2. Exact gap-cut percentages: `> 92.80188192%` vs Dostert et al. 2017 (`0.972912750`),
   `> 83.26259986%` vs `T136`, and `> 69.95030557%` vs `T144`.
3. Exact origin and mass consistency from the verified `profile.json` energy, integral,
   and two diagonal additions (`b1 = 709700810427598140148740`, `b2 = 2028961270547280272406592`).
4. Exact PSD quadratic-form identity underlying every autocorrelation repair step:
   for any nonnegative symmetric increment `w` and phase `c`, `w * (a^2 + b^2 - 2 a b c) >= 0`
   when `|c| <= 1` (plus `431,940^2 = 186,572,163,600` ordered cell pairs and `6,616 = 6,474 + 6 + 136`).
5. Widened 3D `l_p` separation `[1.9736525, 2.0345687]` enclosing `[1.973677, 2.034568]`
   and strict endpoint gaps, plus `139/168 < 18/19` shell-mixture bound.

Note: Full `186.57B`-pair correlation, `8,129,260`-coefficient exterior checks, and the
infinite-`Z^3` degree-13 Bernstein octree are verified independently by `replay-t155`,
`G51a`, `G51b`, and `T161`.
-/

namespace PaperELean.OctahedronAutocorrV6

def U_t155 : ℚ :=
  23535506640097933764025473057404484 / 24794911296341522234747757761113645

/-- 1. Exact rational upper bound `< 0.949207132012229`, exact gap above `18/19`, and reciprocal. -/
theorem octahedron_v6_ratio_gap_reciprocal :
    (18 : ℚ) / 19 < U_t155 ∧
    U_t155 < (949207132012229 : ℚ) / 10^15 ∧
    U_t155 - (18 : ℚ) / 19 =
      866222827713341291024348390639586 / 471103314630488922460207397461159255 ∧
    U_t155 - (18 : ℚ) / 19 < (1838710959597 : ℚ) / 10^15 ∧
    (1053510836860334 : ℚ) / 10^15 < 1 / U_t155 := by
  unfold U_t155
  norm_num

/-- 2. Exact share of gap removed vs Dostert et al. 2017, T136, and T144. -/
theorem octahedron_v6_gap_cuts :
    let L : ℚ := 18 / 19
    let B_dos : ℚ := 972912750 / 10^9
    let B_136 : ℚ := 21600267205174272 / 22538921703728321
    let B_144 : ℚ := 48600472940918532 / 50971283867782445
    100 * (B_dos - U_t155) / (B_dos - L) > (9280188192 : ℚ) / 10^8 ∧
    100 * (B_136 - U_t155) / (B_136 - L) > (8326259986 : ℚ) / 10^8 ∧
    100 * (B_144 - U_t155) / (B_144 - L) > (6995030557 : ℚ) / 10^8 := by
  unfold U_t155
  norm_num

/-- 3. Exact origin, diagonal additions, and `D_12` mass identity from `profile.json` + `receipt.txt`. -/
theorem origin_and_diagonal_identity :
    let E0 : ℕ := 74732876593129618284631220540
    let I0 : ℕ := 78732000000000596
    let b1 : ℕ := 709700810427598140148740
    let b2 : ℕ := 2028961270547280272406592
    let orig_num : ℕ := 896795711023393299955245886961
    let int_num : ℕ := 4958982259268304446949551552222729
    ((96 * E0 + 2 * b1 + 4 * b2 : ℚ) / (6 * 96 * 10^24)) =
      (orig_num : ℚ) / (72 * 10^24) ∧
    ((4 * 27^3 : ℚ) / 6) * ((orig_num : ℚ) / (72 * 10^24)) /
      ((int_num : ℚ) / (288 * 10^23)) = U_t155 ∧
    (120 * int_num - 96 * I0^2) % 18 = 0 ∧
    (120 * int_num - 96 * I0^2) / 18 = 454862454095677012923708 ∧
    (454862454095677012923708 : ℕ) ≤ b1 ∧
    2 * (454862454095677012923708 : ℕ) ≤ b2 := by
  unfold U_t155
  norm_num

/-- 4. Elementary PSD repair step inequality + ordered-pair & infinite-`Z^3` octree counts. -/
theorem repair_psd_and_counts (w a b c : ℝ) (hw : 0 ≤ w) (hc : |c| ≤ 1) :
    0 ≤ w * (a ^ 2 + b ^ 2 - 2 * a * b * c) ∧
    (431940 : ℕ) ^ 2 = 186572163600 ∧
    1 + 7 * 945 = (6474 : ℕ) + 6 + 136 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  have h1 : -1 ≤ c ∧ c ≤ 1 := abs_le.mp hc
  nlinarith [sq_nonneg (a - b), sq_nonneg (a + b), mul_nonneg hw (sq_nonneg (a - b)),
             mul_nonneg hw (sq_nonneg (a + b))]

/-- 5. Widened 3D `l_p` interval `[1.9736525, 2.0345687]` and `139/168 < 18/19` shell bound. -/
theorem lp_interval_and_shell_bound :
    (19736525 : ℚ) / 10^7 < (1973677 : ℚ) / 10^6 ∧
    (2034568 : ℚ) / 10^6 < (20345687 : ℚ) / 10^7 ∧
    (7693790616 : ℚ) / 10^10 < (7693790664 : ℚ) / 10^10 ∧
    (7711647318 : ℚ) / 10^10 < (7711647355 : ℚ) / 10^10 ∧
    (139 : ℚ) / 168 < 18 / 19 := by
  norm_num

end PaperELean.OctahedronAutocorrV6
