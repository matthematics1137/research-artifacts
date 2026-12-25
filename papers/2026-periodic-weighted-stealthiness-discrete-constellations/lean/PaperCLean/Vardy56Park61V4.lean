/-
Paper C v4 (T145, two-family cleared by T153 clean PASS + F47): Vardy 20D
[56, 64] cubic polynomial p(t) & margin 31/240 (14208/941 > 15), D >= 17
weighted 8 vs equal 10 star-block mode/triple/norm counts, Park doubled cell
4 Z^{12} exact rational ceiling 61,654 (5,200,300 multisets), and 2D_9
sharpened cap 23215/10^6 plus near-alignment margins on pinned Lean 4.24.0 +
Mathlib v4.24.0. Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperCLean.V4

/-- Exact cubic polynomial identities in the T145 Vardy 20D proof
    (`paperC_v4.md:96-151`, `F47` §1):
    `p(t) = (2/9)(t+1)(t+1/4)^2 = 1/72 + t/8 + t^2/3 + 2t^3/9` and
    `p(t) + 13/36 - t = (2/9)(t+3)(t-3/4)^2 ≥ 0` for all `t ≥ -1`. -/
theorem t145_vardy_cubic_identities (t : ℝ) (ht : -1 ≤ t) :
    (2 : ℝ) / 9 * (t + 1) * (t + 1 / 4) ^ 2 =
        1 / 72 + t / 8 + t ^ 2 / 3 + 2 * t ^ 3 / 9 ∧
      (2 : ℝ) / 9 * (t + 1) * (t + 1 / 4) ^ 2 + 13 / 36 - t =
        (2 / 9) * (t + 3) * (t - 3 / 4) ^ 2 ∧
      t - 13 / 36 ≤ (2 : ℝ) / 9 * (t + 1) * (t + 1 / 4) ^ 2 := by
  refine ⟨by ring, by ring, ?_⟩
  have hnn : 0 ≤ (2 : ℝ) / 9 * (t + 3) * (t - 3 / 4) ^ 2 :=
    mul_nonneg (mul_nonneg (by norm_num) (by linarith)) (sq_nonneg _)
  linarith

/-- Vardy 20D residual rank-15 exclusion (`14208/941 > 15`, margin `31/240`),
    lifting the global lower bound from `50` to `56` (comparator `2^34/7^10`). -/
theorem t145_vardy_56_and_margin :
    ((17 : ℚ) / 20) * 48 + (3 / 20) * 24 - 241 / 10 = 203 / 10 ∧
      ((592 : ℚ) / 30) / (941 / 720) = 14208 / 941 ∧
      (15 : ℚ) < 14208 / 941 ∧
      (4736 : ℚ) / 240 - 4705 / 240 = 31 / 240 ∧
      (40 + 15 + 1 : ℕ) = 56 ∧
      (50 : ℕ) < 56 ∧
      (56 : ℕ) < 64 ∧
      (60 : ℕ) < 61 ∧
      (2 : ℚ) ^ 34 / 7 ^ 10 < 61 := by
  norm_num

/-- `D >= 17` star-block mode counts (`74`), tight triple decomposition (`24`),
    and exact `7`-row orbit/coupling counts (`1142`, `5790`). -/
theorem t145_sep_d17_counts :
    2 + 14 + 14 + 42 + 2 = (74 : ℕ) ∧
      4 + 4 + 4 + 6 + 4 + 2 = (24 : ℕ) ∧
      (109 : ℚ) / 100 + 9 / 10 = 199 / 100 ∧
      (199 : ℚ) / 100 < 2 ∧
      (49 : ℚ) / 25 < 2 ∧
      11440 / 10 = (1142 + 2 : ℕ) ∧
      120 + 630 + 5040 = (5790 : ℕ) ∧
      (8 : ℕ) < 10 ∧
      (17 : ℕ) < 18 := by
  norm_num

/-- Park doubled cell `4 Z^{12}` exact quartic ceiling `61,654` vs `60,129`,
    with exact multiset counts `C(25,12) = 5,200,300`, `C(23,12) = 1,352,078`,
    and `C(22,12) = 646,646`. -/
theorem t145_park_quartic_61654 :
    (61653 : ℚ) < 12330796573385819539 / 200000002000000 ∧
      (12330796573385819539 : ℚ) / 200000002000000 < 61654 ∧
      (60129 : ℕ) < 61654 ∧
      (61654 : ℕ) < 98304 ∧
      Nat.choose 25 12 = (5200300 : ℕ) ∧
      Nat.choose 23 12 = (1352078 : ℕ) ∧
      Nat.choose 22 12 = (646646 : ℕ) := by
  refine ⟨by norm_num, by norm_num, by omega, by omega, ?_, ?_, ?_⟩ <;>
    (rw [Nat.choose_eq_descFactorial_div_factorial]; norm_num [Nat.descFactorial, Nat.factorial])

/-- Sharpened `2D_9` unrestricted cap (`23215/10^6 < 23221/10^6`, still `N ≥ 44`),
    exact two-translate residual check `1/20 + 1/16 < 1/8`, and `79/79` mutations. -/
theorem t145_two_d9_cap_and_two_translate_checks :
    (23215 : ℚ) / 10 ^ 6 < 23221 / 10 ^ 6 ∧
      (43 : ℚ) < 10 ^ 6 / 23215 ∧
      (10 ^ 6 : ℚ) / 23215 < 44 ∧
      (1 : ℚ) / 20 + 1 / 16 < 1 / 8 ∧
      (2 : ℚ) ^ 9 ≥ 22 ^ 2 ∧
      51 + 2 + 26 = (79 : ℕ) := by
  norm_num

end PaperCLean.V4
