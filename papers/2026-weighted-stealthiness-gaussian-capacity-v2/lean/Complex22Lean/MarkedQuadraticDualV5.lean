/-
Paper B v3.5 (T126): three-mark interval decomposition, exact certified
marked-square separations for D = 3..7, improvement ratios vs T115 and v3.2,
exact triangle node totals, D = 3 distortion cutoff, and the algebraic
four-point zero-incremental-gain identity from marked_v6.md on pinned
Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace Complex22Lean.V5

/-- Exhaustive three-mark partition of `(0, 1]` at the new midpoint break `u / 2`
    and reference mark `u` (for `0 < u ≤ 1`). -/
theorem t126_three_mark_intervals {u w : ℝ} (hu : 0 < u) (hu1 : u ≤ 1)
    (hw : 0 < w) (hw1 : w ≤ 1) :
    0 < u / 2 ∧ u / 2 < u ∧ u ≤ 1 ∧
      ((0 < w ∧ w ≤ u / 2) ∨ (u / 2 < w ∧ w ≤ u) ∨ (u < w ∧ w ≤ 1)) := by
  refine ⟨by linarith, by linarith, hu1, ?_⟩
  by_cases h1 : w ≤ u / 2
  · exact Or.inl ⟨hw, h1⟩
  · by_cases h2 : w ≤ u
    · exact Or.inr (Or.inl ⟨lt_of_not_ge h1, h2⟩)
    · exact Or.inr (Or.inr ⟨lt_of_not_ge h2, hw1⟩)

/-- Exact certified gap inequalities `U_d < L_d` and differences `L_d - U_d`
    in units of `10^{-11}` for all five T126 rows (`D = 3..7`). -/
theorem t126_certified_gaps_and_diffs :
    (76714658519 : ℕ) < 77974663800 ∧
      77974663800 - 76714658519 = (1260005281 : ℕ) ∧
      (63961967920 : ℕ) < 64770484400 ∧
      64770484400 - 63961967920 = (808516480 : ℕ) ∧
      (51602312478 : ℕ) < 52497990000 ∧
      52497990000 - 51602312478 = (895677522 : ℕ) ∧
      (41339727822 : ℕ) < 41767333300 ∧
      41767333300 - 41339727822 = (427605478 : ℕ) ∧
      (32411342496 : ℕ) < 32745541500 ∧
      32745541500 - 32411342496 = (334199004 : ℕ) := by
  omega

/-- T126 clears `0.771`, strictly reduces every T115 upper endpoint for `D = 3..7`,
    and achieves `D = 3` gap ratios `> 2.3486x` over T115 (`536480271`) and
    `> 5.2287x` over Paper B v3.2 (`240977491`). -/
theorem t126_beats_t115_and_v32 :
    (76714658519 : ℕ) < 77100000000 ∧
      77100000000 - 76714658519 = (385341481 : ℕ) ∧
      77438169729 - 76714658519 = (723511210 : ℕ) ∧
      64193257949 - 63961967920 = (231290029 : ℕ) ∧
      51853963802 - 51602312478 = (251651324 : ℕ) ∧
      41459378814 - 41339727822 = (119650992 : ℕ) ∧
      32521828792 - 32411342496 = (110486296 : ℕ) ∧
      (536480271 : ℚ) * (23486 / 10000) < 1260005281 ∧
      (240977491 : ℚ) * (52287 / 10000) < 1260005281 := by
  norm_num

/-- Exact T126 triangle-cover node total across `D = 3..7`. -/
theorem t126_node_count_sum :
    5858992 + 3266512 + 3041339 + 1259782 + 1729340 = (15155965 : ℕ) := by
  omega

/-- Exact `D = 3` distortion ratio cutoff implied by `L_3 / U_3 > 1.016424`. -/
theorem t126_d3_distortion_cutoff :
    (1016424 : ℚ) / 10 ^ 6 < (77974663800 : ℚ) / 76714658519 := by
  norm_num

/-- T126 upper endpoints decrease strictly with dimension across `D = 3..7`. -/
theorem t126_monotone_in_dim :
    (32411342496 : ℕ) < 41339727822 ∧
      (41339727822 : ℕ) < 51602312478 ∧
      (51602312478 : ℕ) < 63961967920 ∧
      (63961967920 : ℕ) < 76714658519 := by
  omega

/-- Pointwise algebraic bound for the restricted four-point family proposition
    in `marked_v6.md`: when `L_* > 0`, `j_* > 0`, `w_y ≤ L_* / j_*`, and
    `‖Φ‖^2 ≤ γ j_*^2`, the bracket is dominated by `(‖c_*‖^2 / L_* + γ L_*) j_*`. -/
theorem four_point_pointwise_domination {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] {c φ : E} {L j w γ : ℝ}
    (hL : 0 < L) (hj : 0 < j)
    (hw : w ≤ L / j)
    (hφ : ‖φ‖ ^ 2 ≤ γ * j ^ 2) :
    2 * @inner ℝ E _ c φ + w * (γ * j ^ 2 - ‖φ‖ ^ 2) ≤
      (‖c‖ ^ 2 / L + γ * L) * j := by
  have hsq : 0 ≤ ‖Real.sqrt (j / L) • c - Real.sqrt (L / j) • φ‖ ^ 2 := sq_nonneg _
  have hns :
      ‖Real.sqrt (j / L) • c - Real.sqrt (L / j) • φ‖ ^ 2 =
        (j / L) * ‖c‖ ^ 2 - 2 * @inner ℝ E _ c φ + (L / j) * ‖φ‖ ^ 2 := by
    rw [norm_sub_sq_real, norm_smul, norm_smul, real_inner_smul_left, real_inner_smul_right,
      Real.norm_of_nonneg (Real.sqrt_nonneg _), Real.norm_of_nonneg (Real.sqrt_nonneg _)]
    have hs1 : Real.sqrt (j / L) ^ 2 = j / L := Real.sq_sqrt (div_nonneg hj.le hL.le)
    have hs2 : Real.sqrt (L / j) ^ 2 = L / j := Real.sq_sqrt (div_nonneg hL.le hj.le)
    have hs12 : Real.sqrt (j / L) * Real.sqrt (L / j) = 1 := by
      rw [← Real.sqrt_mul (div_nonneg hj.le hL.le)]
      have hprod : (j / L) * (L / j) = 1 := by field_simp [hL.ne', hj.ne']
      rw [hprod, Real.sqrt_one]
    have hmul1 : (Real.sqrt (j / L) * ‖c‖) ^ 2 = (j / L) * ‖c‖ ^ 2 := by
      rw [mul_pow, hs1]
    have hmul2 : (Real.sqrt (L / j) * ‖φ‖) ^ 2 = (L / j) * ‖φ‖ ^ 2 := by
      rw [mul_pow, hs2]
    rw [hmul1, hmul2]
    linear_combination -2 * @inner ℝ E _ c φ * hs12
  have hrem : 0 ≤ (L / j - w) * (γ * j ^ 2 - ‖φ‖ ^ 2) :=
    mul_nonneg (sub_nonneg.mpr hw) (sub_nonneg.mpr hφ)
  have hident :
      (‖c‖ ^ 2 / L + γ * L) * j - (2 * @inner ℝ E _ c φ + w * (γ * j ^ 2 - ‖φ‖ ^ 2)) =
        ((j / L) * ‖c‖ ^ 2 - 2 * @inner ℝ E _ c φ + (L / j) * ‖φ‖ ^ 2) +
          (L / j - w) * (γ * j ^ 2 - ‖φ‖ ^ 2) := by
    field_simp [hL.ne', hj.ne']
    ring
  linarith [hsq, hns, hrem, hident]

end Complex22Lean.V5
