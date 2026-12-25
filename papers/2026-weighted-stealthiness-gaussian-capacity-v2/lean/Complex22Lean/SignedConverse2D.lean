import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real Finset

namespace Complex22Signed2D

def B : ℝ := 1 / sin (3 * π / 8)

theorem csc_exact : B = √(4 - 2 * √2) := by
  unfold B
  rw [show 3 * π / 8 = π / 2 - π / 8 by ring, sin_pi_div_two_sub,
    cos_pi_div_eight, one_div_div]
  apply (div_eq_iff (show √(2 + √2) ≠ 0 by positivity)).mpr
  rw [← Real.sqrt_mul (by linarith [Real.sqrt_two_lt_three_halves] :
    0 ≤ 4 - 2 * √2)]
  have h : (4 - 2 * √2) * (2 + √2) = 4 := by
    nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  rw [h, show (4 : ℝ) = 2^2 by norm_num, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]

theorem outer_lower : 1.08239220028 < B := by
  rw [csc_exact]
  apply Real.lt_sqrt_of_sq_lt
  have h : √2 < 1.41421356238 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  linarith

theorem gaussian_bound :
    4 / √(1 + (B - 1)^2) < 3.986491788 ∧ (3.986491788 : ℝ) < 4 := by
  refine ⟨?_, by norm_num⟩
  rw [div_lt_iff₀ (show 0 < √(1 + (B - 1)^2) by positivity), ← div_lt_iff₀' (by norm_num : (0 : ℝ) < 3.986491788)]
  apply Real.lt_sqrt_of_sq_lt
  nlinarith only [outer_lower, sq_nonneg (B - 1.08239220028)]

theorem gaussian_strict : 4 / √(1 + (B - 1)^2) < 4 :=
  gaussian_bound.1.trans gaussian_bound.2

def gram (x : ℝ) := cos x - (√2 - 1) * cos (5 * x)

theorem gram_factor (x y : ℝ) :
    let a := √(√2 - 1)
    gram (x - y) = cos x * cos y + sin x * sin y -
      (a * cos (5*x) * (a * cos (5*y)) + a * sin (5*x) * (a * sin (5*y))) := by
  dsimp only [gram]
  rw [mul_sub, cos_sub, cos_sub]
  have h := Real.sq_sqrt (sub_nonneg.mpr Real.one_lt_sqrt_two.le)
  linear_combination (cos (5*x)*cos (5*y) + sin (5*x)*sin (5*y))*h

theorem gram_diag : gram 0 = 2 - √2 ∧ 0 < gram 0 := by
  have h : gram 0 = 2 - √2 := by
    rw [gram, mul_zero, cos_zero]
    ring
  exact ⟨h, by rw [h]; linarith [Real.sqrt_two_lt_three_halves]⟩

theorem gram_zero (x : ℝ) (hx : x = 3*π/8 ∨ x = 4*π/8 ∨ x = 5*π/8) :
    gram x = 0 := by
  have h : cos (3*π/8) = (√2 - 1) * cos (π/8) := by
    have u := cos_sub (π/4) (π/8)
    have v := sin_sub (π/4) (π/8)
    rw [show π/4 - π/8 = π/8 by ring, cos_pi_div_four, sin_pi_div_four] at u v
    rw [show 3*π/8 = π/2 - π/8 by ring, cos_pi_div_two_sub]
    linarith only [u, v]
  unfold gram
  rcases hx with rfl | rfl | rfl
  · rw [show 5*(3*π/8) = 2*π - π/8 by ring, cos_two_pi_sub, h, sub_self]
  · rw [show 4*π/8 = π/2 by ring, show 5*(π/2) = π/2 + 2*π by ring,
      cos_add_two_pi, cos_pi_div_two, mul_zero, sub_zero]
  · rw [show 5*(5*π/8) = π/8 + π + 2*π by ring, cos_add_two_pi, cos_add_pi,
      show 5*π/8 = π - 3*π/8 by ring, cos_pi_sub, h]
    ring

theorem gram_even (x : ℝ) : gram (-x) = gram x := by
  unfold gram
  rw [mul_neg, cos_neg, cos_neg]

theorem chord8 {b : ℝ} (hb : b < B) : 2*b*sin (3*π/8) < 2 := by
  have h : 0 < sin (3*π/8) :=
    sin_pos_of_pos_of_lt_pi (by linarith [pi_pos]) (by linarith [pi_pos])
  have p := (lt_div_iff₀ h).mp hb
  linarith

theorem sector_distance {b r s t : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s)
    (h₁ : r ≤ b) (h₂ : s ≤ b) (ht : -(1/2) ≤ cos t) (hb : b < 2 / √3) :
    r^2 + s^2 - 2*r*s*cos t < 4 := by
  have h : b * √3 < 2 := (lt_div_iff₀ (show 0 < √3 by positivity)).mp hb
  have h' : (b * √3)^2 < 4 := by
    have h0 := hr.trans h₁
    nlinarith only [h, show 0 ≤ b * √3 by positivity]
  rw [mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)] at h'
  nlinarith only [h', mul_nonneg (mul_nonneg hr hs) (sub_nonneg.mpr ht),
    mul_self_le_mul_self hr h₁, mul_self_le_mul_self hs h₂, sq_nonneg (r-s)]

theorem advancing_fixed_zero {ι : Type} [Fintype ι] (t : ι → ℝ)
    (A : ι → ι → ℂ) (v : ι → ℂ)
    (edge : ∀ i j, A i j ≠ 0 → t i < t j)
    (fix : ∀ i, v i = ∑ j, A i j * v j) : ∀ i, v i = 0 := by
  classical
  intro i
  by_contra hi
  let s := univ.filter fun j => v j ≠ 0
  obtain ⟨j, hj, hm⟩ := exists_max_image s t ⟨i, mem_filter.mpr ⟨mem_univ _, hi⟩⟩
  apply (mem_filter.mp hj).2
  rw [fix j]
  refine sum_eq_zero fun k _ => ?_
  by_cases h : v k = 0
  · exact mul_eq_zero_of_right _ h
  have hk := hm k (mem_filter.mpr ⟨mem_univ _, h⟩)
  have hz : A j k = 0 := by
    by_contra ne
    exact (edge j k ne).not_ge hk
  rw [hz, zero_mul]

theorem sector_bound :
    1 / (1 + (2 / √3 - 1)^2) < 0.9766271095 ∧ (0.9766271095 : ℝ) < 1 := by
  have h : 1.1547005383 < 2 / √3 := by
    rw [lt_div_iff₀ (show 0 < √3 by positivity), ← lt_div_iff₀' (by norm_num : (0 : ℝ) < 1.1547005383)]
    exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨(div_lt_iff₀ (show 0 < 1 + (2 / √3 - 1)^2 by positivity)).2 ?_, by norm_num⟩
  nlinarith only [h, sq_nonneg (2 / √3 - 1.1547005383)]

theorem radius_limit {W R : ℝ} (hw : 0 ≤ W) (hr : 1 < R) (hr' : R < 2)
    (count : ∀ b c : ℝ, 1 < b → b < R → 0 < c → b+c < 2 →
      W * (b^2 + c^2) ≤ 2) :
    W ≤ 1 / (1 + (R - 1)^2) := by
  rw [le_div_iff₀ (show 0 < 1 + (R - 1)^2 by positivity)]
  apply le_of_not_gt
  intro h
  let d := W * (1 + (R - 1)^2) - 1
  have hd : 0 < d := sub_pos.mpr h
  have hr0 : 0 < R := by linarith
  let e := min ((R-1)/2) (d / (W*R+1))
  have he : 0 < e := lt_min (by linarith) (by positivity)
  have h₁ : e ≤ (R-1)/2 := min_le_left _ _
  have h₂ : e * (W*R+1) ≤ d :=
    (le_div_iff₀ (show 0 < W*R+1 by positivity)).mp (min_le_right _ _)
  have hc := count (R-e) (2-R) (by linarith) (by linarith) (by linarith) (by linarith)
  change e * (W*R+1) ≤ W * (1 + (R - 1)^2) - 1 at h₂
  nlinarith only [hc, he, h₂, mul_nonneg hw (sq_nonneg e)]

theorem signed_gap {W : ℝ} (hw : 0 ≤ W)
    (count : ∀ b c : ℝ, 1 < b → b < 2 / √3 → 0 < c → b+c < 2 →
      W * (b^2 + c^2) ≤ 2) : W < 0.9766271095 ∧ W < 1 := by
  have h : 1 < 2 / √3 := by
    rw [lt_div_iff₀ (show 0 < √3 by positivity), one_mul]
    exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h' : 2 / √3 < 2 := by
    rw [div_lt_iff₀ (show 0 < √3 by positivity)]
    linarith [show (1 : ℝ) < √3 from Real.lt_sqrt_of_sq_lt (by norm_num)]
  have q := (radius_limit hw h h' count).trans_lt sector_bound.1
  exact ⟨q, q.trans sector_bound.2⟩

end Complex22Signed2D
end
