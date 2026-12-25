import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

noncomputable section
open Set Finset
open Real (log)
namespace Complex22Check

/- Exact 2D rank-m tail identity (triangular levels) and uniform bounded-statistic
   constant c2(beta/2) > 0.432 for all 0 < beta < 1. -/

theorem two_mul_div_lt_log_one_add {t : ℝ} (ht : 0 < t) :
    2 * t / (2 + t) < log (1 + t) := by
  let h : ℝ → ℝ := fun x => log (1 + x) - 2 * x / (2 + x)
  have hderiv : ∀ x ∈ Ici (0 : ℝ), HasDerivAt h (x ^ 2 / ((1 + x) * (2 + x) ^ 2)) x := by
    intro x hx
    have h1 : (1 + x : ℝ) ≠ 0 := by linarith [mem_Ici.mp hx]
    have h2 : (2 + x : ℝ) ≠ 0 := by linarith [mem_Ici.mp hx]
    have hd1 : HasDerivAt (fun y : ℝ => log (1 + y)) (1 / (1 + x)) x := by
      convert (Real.hasDerivAt_log h1).comp x ((hasDerivAt_id x).const_add 1) using 1
      field_simp
    have hd2 : HasDerivAt (fun y : ℝ => 2 * y / (2 + y)) (4 / (2 + x) ^ 2) x := by
      convert ((hasDerivAt_id x).const_mul 2).div ((hasDerivAt_id x).const_add 2) h2 using 1
      simp only [id_eq]
      field_simp
      ring
    convert hd1.sub hd2 using 1
    field_simp
    ring
  have hmono : StrictMonoOn h (Ici 0) :=
    strictMonoOn_of_deriv_pos (convex_Ici 0)
      (fun x hx => (hderiv x hx).continuousAt.continuousWithinAt)
      (fun x hx => by
        have hx' : 0 < x := by simpa [interior_Ici] using hx
        rw [(hderiv x (le_of_lt hx')).deriv]
        positivity)
  have hpos : h 0 < h t := hmono (mem_Ici.mpr (le_refl 0)) (mem_Ici.mpr (le_of_lt ht)) ht
  have hzero : h 0 = 0 := by simp [h]
  rw [hzero] at hpos
  dsimp [h] at hpos
  linarith

theorem rank2D_partial_sum (L : ℕ) (x : ℝ) :
    (∑ n ∈ Finset.range L, ((n : ℝ) + 1) * (1 - x) ^ 2 * x ^ n) =
      1 - ((L : ℝ) * (1 - x) + 1) * x ^ L := by
  induction L with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ih, Nat.cast_succ, pow_succ]
    ring

theorem rank2D_tail_formula (L : ℕ) (r : ℝ) :
    1 - (∑ n ∈ Finset.range L, ((n : ℝ) + 1) * (1 - r ^ 2) ^ 2 * (r ^ 2) ^ n) =
      ((L : ℝ) * (1 - r ^ 2) + 1) * r ^ (2 * L) := by
  rw [rank2D_partial_sum, pow_mul]
  ring

def c2_fun (a : ℝ) : ℝ := ((1 + a) * log (1 + a) - a) / a ^ 2

theorem c2_strictAnti : StrictAntiOn c2_fun (Ioi 0) := by
  have hderiv : ∀ a ∈ Ioi (0 : ℝ),
      HasDerivAt c2_fun ((2 * a - (2 + a) * log (1 + a)) / a ^ 3) a := by
    intro a ha
    have ha0 : a ≠ 0 := ne_of_gt ha
    have h1a : (1 + a : ℝ) ≠ 0 := by linarith [mem_Ioi.mp ha]
    have hnum : HasDerivAt (fun x : ℝ => (1 + x) * log (1 + x) - x) (log (1 + a)) a := by
      have hlog : HasDerivAt (fun x : ℝ => log (1 + x)) (1 / (1 + a)) a := by
        convert (Real.hasDerivAt_log h1a).comp a ((hasDerivAt_id a).const_add 1) using 1
        field_simp
      have hmul := ((hasDerivAt_id a).const_add 1).mul hlog
      convert hmul.sub (hasDerivAt_id a) using 1
      simp only [id_eq]
      field_simp
      ring
    have hden : HasDerivAt (fun x : ℝ => x ^ 2) (2 * a) a := by
      convert hasDerivAt_pow 2 a using 1; ring
    convert hnum.div hden (pow_ne_zero 2 ha0) using 1
    field_simp
    ring
  exact strictAntiOn_of_deriv_neg (convex_Ioi 0)
    (fun a ha => (hderiv a ha).continuousAt.continuousWithinAt)
    (fun a ha => by
      have ha' : 0 < a := by simpa [interior_Ioi] using ha
      rw [(hderiv a ha').deriv]
      have hlt := two_mul_div_lt_log_one_add ha'
      have hmul : 2 * a < (2 + a) * log (1 + a) := by
        have h2a : 0 < 2 + a := by linarith
        exact (div_lt_iff₀ h2a).mp hlt |> fun h => by linarith
      exact div_neg_of_neg_of_pos (by linarith) (pow_pos ha' 3))

theorem c2_at_half : c2_fun (1 / 2) = 6 * log (3 / 2) - 2 := by
  unfold c2_fun
  norm_num
  ring

theorem log_three_halves_gt : (40534 / 100000 : ℝ) < log (3 / 2) := by
  have hfac : (3 / 2 : ℝ) =
      (1 + 1 / 16) * (1 + 1 / 17) * (1 + 1 / 18) * (1 + 1 / 19) *
      (1 + 1 / 20) * (1 + 1 / 21) * (1 + 1 / 22) * (1 + 1 / 23) := by norm_num
  rw [hfac]
  repeat rw [Real.log_mul (by norm_num) (by norm_num)]
  have h16 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 16)
  have h17 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 17)
  have h18 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 18)
  have h19 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 19)
  have h20 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 20)
  have h21 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 21)
  have h22 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 22)
  have h23 := two_mul_div_lt_log_one_add (by norm_num : (0 : ℝ) < 1 / 23)
  norm_num at h16 h17 h18 h19 h20 h21 h22 h23
  linarith

theorem c2_uniform_lower {β : ℝ} (h0 : 0 < β) (h1 : β < 1) :
    (432 / 1000 : ℝ) < c2_fun (β / 2) := by
  have hanti : c2_fun (1 / 2) < c2_fun (β / 2) :=
    c2_strictAnti (show 0 < β / 2 by linarith) (by norm_num : (0 : ℝ) < 1 / 2) (by linarith)
  rw [c2_at_half] at hanti
  linarith [log_three_halves_gt]

end Complex22Check
