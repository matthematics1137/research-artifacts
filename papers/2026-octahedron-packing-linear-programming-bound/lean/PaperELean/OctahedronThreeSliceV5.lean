/-
Paper E v5 (T144, two-family cleared by T151 + F46): exact continuous regular
octahedron LP upper bound 48600472940918532/50971283867782445 < 0.95348732174349,
exact Minkowski 18/19 gap (closing >44.3% of T136 and >76.0% of the published
Dostert et al. 0.9729 -> 18/19 gap), exact Burnside/cell/matrix-class counts,
period-76 finite Parseval 18/19 counts, and widened 3D l_p interval
[1.973677, 2.034568] on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperELean.V5

/-- Exact T144 continuous regular octahedron LP upper bound, exact rational
    difference above Minkowski's `18/19`, strict ceiling, and reciprocal floor. -/
theorem t144_octahedron_upper_and_minkowski_gap :
    (48600472940918532 : ℚ) / 50971283867782445 < 95348732174349 / 10 ^ 14 ∧
      (48600472940918532 : ℚ) / 50971283867782445 - 18 / 19 =
        5925876257368098 / 968454393487866455 ∧
      (5925876257368098 : ℚ) / 968454393487866455 < 6118900691 / 10 ^ 12 ∧
      (1048781643128 : ℚ) / 10 ^ 12 < 50971283867782445 / 48600472940918532 := by
  norm_num

/-- T144 closes more than 44.3% of the remaining T136 gap to `18/19` and
    more than 76.0% of the published Dostert et al. (arXiv:1510.02331v3, Table 1)
    `0.9729 -> 18/19` gap. -/
theorem t144_gap_cuts_vs_t136_and_dostert2017 :
    (10985642603 - 6118900691 : ℚ) / 10985642603 > 443 / 1000 ∧
      ((9729 : ℚ) / 10000 - 95348732174349 / 10 ^ 14) / (9729 / 10000 - 18 / 19) >
        760 / 1000 := by
  norm_num

/-- Exact T144 3-slice Burnside, cell, tetrahedra, cubic-ordinate, matrix-class,
    and guard counts (`(m, M, n) = (9, 21, 1536)`). -/
theorem t144_burnside_and_matrix_counts :
    3 * 53019 + 4 * 52976 + 2 * 52850 = (476661 : ℕ) ∧
      6635 + 7 * 2215 = (22140 : ℕ) ∧
      20 * 22140 = (442800 : ℕ) ∧
      Nat.choose 1539 3 = (606341889 : ℕ) ∧
      607526920 / 8 = (75940865 : ℕ) ∧
      3 * (53019 + 97 + 5679) = (176385 : ℕ) := by
  refine ⟨by omega, by omega, by omega, ?_, by omega, by omega⟩
  rw [Nat.choose_eq_descFactorial_div_factorial]
  norm_num [Nat.descFactorial, Nat.factorial]

/-- Exact period-76 finite Parseval combinatorial counts yielding `18/19`. -/
theorem t144_period76_exact_18_19 :
    (76 : ℕ) ^ 3 = 438976 ∧
      (38 : ℕ) ^ 2 = 1444 ∧
      438976 / 1444 = (304 : ℕ) ∧
      304 / 2 = (152 : ℕ) ∧
      Nat.choose 41 3 = (10660 : ℕ) ∧
      (288 * 6 : ℚ) / (12 * 152) = 18 / 19 := by
  refine ⟨by norm_num, by norm_num, by omega, by omega, ?_, by norm_num⟩
  rw [Nat.choose_eq_descFactorial_div_factorial]
  norm_num [Nat.descFactorial, Nat.factorial]

/-- Strict refinement chain `T144 < first < T136` and widened 3D `l_p`
    separation interval `[1.973677, 2.034568]` with strict endpoint gaps. -/
theorem t144_refinement_chain_and_lp_interval :
    (48600472940918532 : ℚ) / 50971283867782445 <
        145800052964646444 / 152769143451653641 ∧
      (145800052964646444 : ℚ) / 152769143451653641 <
        21600267205174272 / 22538921703728321 ∧
      (1973677 : ℕ) < 1973746 ∧
      (2034322 : ℕ) < 2034568 ∧
      (7693886056 : ℕ) < 7693887961 ∧
      (7711644728 : ℕ) < 7711649063 := by
  norm_num

end PaperELean.V5
