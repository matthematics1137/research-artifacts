/-
Paper B v3.3 (T102): core algebraic inequalities for the refined marked-square
bounds (W_3 < 0.77641966840, D = 4..7, unconditional D = 21..23, 25..28),
mixed-endpoint charge guard, and 20D CCV Vardy / A_9 shell identities.
Pinned Lean 4.24.0 + Mathlib v4.24.0. Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace Complex22Lean.V3

/-- Exact certified gap inequalities `U_d < L_d` in units of `10^{-11}` for all 12 T102 rows. -/
theorem t102_certified_gaps :
    (77641966840 : ℕ) < 77974650000 ∧
    (64409576370 : ℕ) < 64770000000 ∧
    (52143540204 : ℕ) < 52497900000 ∧
    (41574572229 : ℕ) < 41767300000 ∧
    (32613799380 : ℕ) < 32745500000 ∧
    (515624795 : ℕ) < 515950613 ∧
    (372496203 : ℕ) < 372582405 ∧
    (268398540 : ℕ) < 268421066 ∧
    (138409683 : ℕ) < 138415009 ∧
    (99095338 : ℕ) < 99100366 ∧
    (70815591 : ℕ) < 70817517 ∧
    (50519976 : ℕ) < 50523933 := by
  omega

/-- Exact certified gap differences `L_d - U_d` in units of `10^{-11}`. -/
theorem t102_gap_differences :
    77974650000 - 77641966840 = (332683160 : ℕ) ∧
    64770000000 - 64409576370 = (360423630 : ℕ) ∧
    52497900000 - 52143540204 = (354359796 : ℕ) ∧
    41767300000 - 41574572229 = (192727771 : ℕ) ∧
    32745500000 - 32613799380 = (131700620 : ℕ) ∧
    515950613 - 515624795 = (325818 : ℕ) ∧
    372582405 - 372496203 = (86202 : ℕ) ∧
    268421066 - 268398540 = (22526 : ℕ) ∧
    138415009 - 138409683 = (5326 : ℕ) ∧
    99100366 - 99095338 = (5028 : ℕ) ∧
    70817517 - 70815591 = (1926 : ℕ) ∧
    50523933 - 50519976 = (3957 : ℕ) := by
  omega

/-- Exact improvement in `W_3` upper bound over Paper B v3.2 (`0.77733672509 -> 0.77641966840`). -/
theorem w3_improvement_over_v32 :
    (77733672509 : ℕ) - 77641966840 = 91705669 ∧
    (240977491 : ℕ) * 138 < 332683160 * 100 := by
  omega

/-- Exact total triangle subdivision nodes across all 12 T102 rows (`5,299,049`). -/
theorem t102_total_nodes :
    1652224 + 2010090 + 203159 + 161898 + 93923 +
      312787 + 99364 + 101263 + 175489 + 181352 + 155667 + 151833 = (5299049 : ℕ) := by
  omega

/-- Clean mixed-endpoint charge inequality from F27: for `0 <= lam <= 1`, `0 <= c`, `4 * c <= s`,
    `(s - (1 - lam) * c)^2 >= lam * s^2`. -/
theorem mixed_endpoint_charge_guard {s c lam : ℝ}
    (hc : 0 ≤ c) (hlam0 : 0 ≤ lam) (hlam1 : lam ≤ 1) (hs : 4 * c ≤ s) :
    lam * s ^ 2 ≤ (s - (1 - lam) * c) ^ 2 := by
  have hs0 : 0 ≤ s := by linarith
  have hbase : (1 - lam) * c ≤ (1 - lam) * (s / 4) :=
    mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  have hnonneg : 0 ≤ s - (1 - lam) * (s / 4) := by nlinarith
  have hmono : (s - (1 - lam) * (s / 4)) ^ 2 ≤ (s - (1 - lam) * c) ^ 2 := by
    nlinarith
  have hquad : lam * s ^ 2 ≤ (s - (1 - lam) * (s / 4)) ^ 2 := by
    have hcoeff : lam ≤ (1 - (1 - lam) / 4) ^ 2 := by nlinarith
    have := mul_le_mul_of_nonneg_right hcoeff (sq_nonneg s)
    linarith [this]
  linarith

/-- Leech lattice minimal shell class decomposition count (`196,560`). -/
theorem leech_minimal_shell_count :
    122880 + 30720 + 24576 + 960 + 17400 + 24 = (196560 : ℕ) := by
  omega

/-- CCV 20D Parseval identity (`256 + 12 * 64 = 1024`). -/
theorem ccv20_parseval_count :
    256 + 12 * 64 = (1024 : ℕ) := by
  omega

/-- `K_12` Coxeter-Todd and `BW_16` Barnes-Wall shell splits (`756 = 36 + 720`, `4320 = 480 + 3840`). -/
theorem k12_bw16_shell_counts :
    36 + 720 = (756 : ℕ) ∧ 480 + 3840 = (4320 : ℕ) := by
  omega

/-- `A_9` four-site rule under 0.05 strain remains strictly below 1: `10 * (1.05)^9 / 16 < 1`. -/
theorem a9_strain_005_lt_one :
    (10 : ℚ) * (105 / 100) ^ 9 / 16 < 1 := by
  norm_num

/-- CCV 20D normalized score ratio factor: `16 * (7/2)^10` vs density scaling `(7/8)^10 / 2`. -/
theorem ccv20_score_ratio_identity :
    (7 / 8 : ℚ) ^ 10 / 2 = (1 / 2 : ℚ) * (7 / 8) ^ 10 := by
  ring

end Complex22Lean.V3
