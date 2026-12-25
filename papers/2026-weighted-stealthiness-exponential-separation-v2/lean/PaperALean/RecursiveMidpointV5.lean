/-
Paper A v3+ (T113): cleared algebraic, recursive-midpoint, six-site partition,
D=9 transport count, sufficient-dimension ceilings, and upper-edge persistence
lemma on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperALean.V5

/-- Exact algebraic step for the recursive midpoint threshold. -/
theorem midpoint_c_diff_eq (c r : ℝ) :
    (1 + c + r / 4) / 2 - c = (1 + r / 4 - c) / 2 := by
  ring

/-- Monotone threshold shift when `rNext < rCurr` at recursion depth `j`. -/
theorem midpoint_c_shift_neg {c rCurr rNext : ℝ} {j : ℕ} (h : rNext < rCurr) :
    (1 + (c + (1 / (2 : ℝ) ^ j) * rNext / 4) + rCurr / 4) / 2 <
      (1 + (c + (1 / (2 : ℝ) ^ j) * rCurr / 4) + rCurr / 4) / 2 := by
  have hpow : 0 < (1 / (2 : ℝ) ^ j) := by positivity
  nlinarith

/-- Exact six-site sharpness partition (`15 * 6 * 2 * 3 = 540 = 504 + 24 + 8 + 4`). -/
theorem six_site_sharpness_split :
    15 * 6 * 2 * 3 = (540 : ℕ) ∧ 504 + 24 + 8 + 4 = (540 : ℕ) := by
  omega

/-- Conditional transport support count at `D = 9` in T113 (`3518 + 4209 = 7727 > 3996`). -/
theorem transport_d9_count_t113 :
    3518 + 4209 = (7727 : ℕ) ∧ (3996 : ℕ) < 7727 := by
  omega

/-- Exact ordering of the five cleared T113 cutoffs (plus the 2.408e13 benchmark). -/
theorem t113_cutoffs_ordered :
    (23969117476729 : ℕ) < 24084271066845 ∧
      (24084271066845 : ℕ) < 144618489563828 ∧
      (144618489563828 : ℕ) < 313437371919454 ∧
      (313437371919454 : ℕ) < 779942197031126 ∧
      (779942197031126 : ℕ) < 458429723185183319 := by
  omega

/-- Stated rounded dimension figures are valid upper ceilings for the exact T113 cutoffs. -/
theorem t113_rounded_ceilings_valid :
    (458429723185183319 : ℕ) < 4585 * 10 ^ 14 ∧
      (779942197031126 : ℕ) < 7800 * 10 ^ 11 ∧
      (313437371919454 : ℕ) < 3135 * 10 ^ 11 ∧
      (144618489563828 : ℕ) < 1447 * 10 ^ 11 := by
  norm_num

/-- Upper-edge persistence lemma (formalizing F33b fix #1): once `(Ru - eta) * N > 1`,
    the function `x ↦ (Ru - eta) * x - log (2 * x)` is strictly increasing on `[N, ∞)`. -/
theorem upper_edge_strictMonoOn {Ru eta N : ℝ}
    (hdiff : 0 < Ru - eta) (hN : 0 < N) (hpers : 1 < (Ru - eta) * N) :
    StrictMonoOn (fun x : ℝ => (Ru - eta) * x - Real.log (2 * x)) (Set.Ici N) := by
  have hderiv : ∀ x ∈ Set.Ici N,
      HasDerivAt (fun s : ℝ => (Ru - eta) * s - Real.log (2 * s))
        ((Ru - eta) - 1 / x) x := by
    intro x hx
    have hxpos : 0 < x := lt_of_lt_of_le hN hx
    have h2xne : (2 : ℝ) * x ≠ 0 := by linarith
    have hlin : HasDerivAt (fun s : ℝ => (Ru - eta) * s) (Ru - eta) x := by
      simpa using (hasDerivAt_id x).const_mul (Ru - eta)
    have harg : HasDerivAt (fun s : ℝ => (2 : ℝ) * s) 2 x := by
      simpa using (hasDerivAt_id x).const_mul (2 : ℝ)
    have hlog : HasDerivAt (fun s : ℝ => Real.log (2 * s)) (2 / (2 * x)) x :=
      harg.log h2xne
    have hsimp : (2 : ℝ) / (2 * x) = 1 / x := by
      field_simp [hxpos.ne']
    rw [hsimp] at hlog
    exact hlin.sub hlog
  apply strictMonoOn_of_deriv_pos (convex_Ici N)
  · intro x hx
    exact (hderiv x hx).continuousAt.continuousWithinAt
  · intro x hx
    have hxmem : x ∈ Set.Ici N := interior_subset hx
    have hxpos : 0 < x := lt_of_lt_of_le hN hxmem
    rw [(hderiv x hxmem).deriv]
    have hprod : 1 < (Ru - eta) * x :=
      lt_of_lt_of_le hpers (mul_le_mul_of_nonneg_left hxmem hdiff.le)
    have hlt : 1 / x < Ru - eta := by
      rw [div_lt_iff₀ hxpos]
      linarith
    linarith

/-- Corollary: if the upper-edge log test passes at `N` and `(Ru - eta) * N > 1`,
    it holds for every `x ≥ N`. -/
theorem upper_edge_persists {Ru eta N x : ℝ}
    (hdiff : 0 < Ru - eta) (hN : 0 < N)
    (hpers : 1 < (Ru - eta) * N)
    (hlog : Real.log (2 * N) < (Ru - eta) * N)
    (hx : N ≤ x) :
    Real.log (2 * x) < (Ru - eta) * x := by
  have hmono := upper_edge_strictMonoOn hdiff hN hpers
  rcases eq_or_lt_of_le hx with rfl | hlt
  · exact hlog
  · have hstep := hmono Set.left_mem_Ici hx hlt
    linarith

end PaperALean.V5
