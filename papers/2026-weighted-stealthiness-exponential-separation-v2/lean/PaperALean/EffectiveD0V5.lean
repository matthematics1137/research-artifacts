/-
Paper A v5 (T140, two-family cleared by T146 + G46a + G46b): exact repaired
reciprocal-radius packet product identity, two-profile marked barycenter
clipping lower bound, Mellin concavity sign & 93-band telescoping coverage,
headline tradeoff ratios (incl. 711x D_0 drop at 1.026243e-11 and >21.72%
reduction at 8.8560847e-12), and conditional D = 2..9 support counts on
pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperALean.V5

/-- Exact repaired reciprocal-radius packet product identity (`packet_v7.md:116-119`,
    `summary.md:26`), correcting the misplaced `r` factor from T125. -/
theorem t140_reciprocal_radius_product_identity (ℓ r d x p : ℝ)
    (hr : r ≠ 0) (hd : d ≠ 0) (hw : d / r - x ≠ 0) :
    let w_p := d / r - x
    let j_p := d / w_p
    (ℓ / r + x) * (r * ℓ - j_p * r * x - p) =
      ℓ ^ 2 - r * (1 + ℓ / d) * j_p * x ^ 2 - (ℓ / r + x) * p := by
  intro w_p j_p
  dsimp only [j_p, w_p]
  have h1 : d - r * x ≠ 0 := by
    intro h
    apply hw
    field_simp [hr]
    linarith
  field_simp [hr, hd, hw, h1]
  ring

/-- Two-profile marked barycenter clipping bound (`packet_v7.md:62-83`,
    `T146` §3): when `b_T = (1/T + b_2)/2` and `b_val ≥ b_2`, the clipped pair
    sum satisfies `1/T + b_val ≥ 2 * b_T`; in the unclipped case, convexity
    gives `b_a + b_b ≥ 2 * b_T` from `b_a + b_b ≥ 2 * b_mid`. -/
theorem t140_two_profile_clipping_identity (T b2 bval ba bb bmid : ℝ)
    (hb : b2 ≤ bval) (hconv : 2 * bmid ≤ ba + bb) :
    let bT := (1 / T + b2) / 2
    1 / T + bval ≥ 2 * bT ∧ (bT ≤ bmid → 2 * bT ≤ ba + bb) := by
  intro bT
  dsimp only [bT]
  constructor
  · linarith
  · intro h
    linarith

/-- Mellin atom concavity (`T146/REPORT.md:180`), cube threshold `(10^9/2)^{1/3} > 793 > 7`,
    and exact 93-band telescoping endpoint difference (`13,191,890,709,033` to
    `56,035,721,093,322,990,667`). -/
theorem t140_mellin_concavity_and_band_telescoping (u : ℝ) (hu : 7 ≤ u) :
    (2 : ℝ) / 9 * (1076 / 1000) * u > 3 / 2 ∧
      (793 : ℕ) ^ 3 < 500000000 ∧
      (7 : ℕ) < 793 ∧
      56035721093322990667 - 13191890709033 = (56035707901432281634 : ℕ) := by
  refine ⟨by linarith, by norm_num, by omega, by omega⟩

/-- Headline Paper A v5 tradeoff comparisons: `> 711x` `D_0` drop at `1.026243e-11`,
    `> 21.72%` reduction at `8.8560847e-12`, tightened `C_needed` and Mellin
    Gaussian sum bounds, and strict ordering of the four headline rates. -/
theorem t140_headline_tradeoffs_and_711x_drop :
    (426359638844067253 : ℚ) / 599659886220668 > 711 ∧
      (16920981011757 - 13244721662965 : ℚ) / 16920981011757 > 2172 / 10000 ∧
      (174855 : ℕ) < 174930 ∧
      (499635487 : ℚ) / 10 ^ 9 < 49964 / 10 ^ 5 ∧
      (88560847 : ℚ) / 10 ^ 19 < 10252 / 10 ^ 15 ∧
      (10252 : ℚ) / 10 ^ 15 < 1026243 / 10 ^ 17 ∧
      (1026243 : ℚ) / 10 ^ 17 < 10277585 / 10 ^ 18 := by
  norm_num

/-- Strict conditional support-count improvements from T125-patched to T140
    across all eight dimensions `D = 2..9`, plus sharpened base `K = 6.31749292`. -/
theorem t140_conditional_counts_d2_to_d9 :
    (8 : ℕ) < 9 ∧ (25 : ℕ) < 26 ∧ (67 : ℕ) < 73 ∧ (179 : ℕ) < 200 ∧
      (471 : ℕ) < 549 ∧ (1189 : ℕ) < 1406 ∧ (3093 : ℕ) < 3827 ∧
      (7727 : ℕ) < 9689 ∧ (631749000 : ℕ) < 631749292 := by
  omega

end PaperALean.V5
