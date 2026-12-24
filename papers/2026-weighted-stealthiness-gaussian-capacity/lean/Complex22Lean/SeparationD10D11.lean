import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.AddChar
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section
open Real Finset

namespace Complex22Sep1011

def turn (x : ℝ) := Complex.exp ((x : ℂ) * Complex.I)

theorem turn_pair (x : ℝ) : turn x + turn (-x) = ↑(2 * cos x) := by
  unfold turn
  rw [Complex.ofReal_neg, ← Complex.two_cos, Complex.ofReal_mul,
    Complex.ofReal_cos, Complex.ofReal_ofNat]

theorem turn_add (x y : ℝ) : turn (x+y) = turn x * turn y := by
  unfold turn
  rw [Complex.ofReal_add, add_mul, Complex.exp_add]

theorem turn_period (x : ℝ) : turn (x + 2*π) = turn x := by
  rw [turn_add, show turn (2*π) = 1 by
    unfold turn
    rw [Complex.ofReal_mul, Complex.ofReal_ofNat, Complex.exp_two_pi_mul_I], mul_one]

def c : ℝ := 2 * cos (π/7)

theorem c_pos : 0 < c := by
  have h : 0 < cos (π/7) :=
    cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
  exact mul_pos (by norm_num) h

theorem c_poly : c^3 - c^2 - 2*c + 1 = 0 := by
  have h : cos (2*(2*(π/7))) = -cos (3*(π/7)) := by
    rw [show 2*(2*(π/7)) = π - 3*(π/7) by ring, cos_pi_sub]
  rw [cos_two_mul, cos_two_mul, cos_three_mul] at h
  have f : (c+2) * (c^3 - c^2 - 2*c + 1) = 0 := by
    unfold c
    linear_combination 2*h
  exact (mul_eq_zero.mp f).resolve_left (by linarith [c_pos])

theorem weighted10 (x : ℝ) (hx : x = 6*π/7 ∨ x = -(6*π/7)) :
    (c : ℂ) + turn x + turn (-x) = 0 := by
  have h : cos x = -cos (π/7) := by
    have h₀ : cos (6*π/7) = -cos (π/7) := by
      rw [show 6*π/7 = π - π/7 by ring, cos_pi_sub]
    rcases hx with rfl | rfl
    · exact h₀
    · rw [cos_neg, h₀]
  rw [add_assoc, turn_pair, ← Complex.ofReal_add, h, c,
    show 2*cos (π/7) + 2*(-cos (π/7)) = 0 by ring, Complex.ofReal_zero]

def q10 (i j n : ℤ) := 6*(5*i-2*j)^2 + 25*j*(10-j) + 250*(n-j)

theorem metric10 (i j n : ℝ) :
    500 * (3/10*(i-2/5*j)^2 + (n-j^2/10)/2) =
      6*(5*i-2*j)^2 + 25*j*(10-j) + 250*(n-j) := by ring

theorem square_cost (x : ℤ) : x ≤ x^2 ∧ x^2 % 2 = x % 2 := by
  constructor
  · rcases le_or_gt x 0 with h | h
    · exact h.trans (sq_nonneg x)
    · nlinarith [show 1 ≤ x by omega, sq_nonneg (x-1)]
  · rw [sq, Int.mul_emod]
    rcases (show x%2 = 0 ∨ x%2 = 1 by omega) with h | h <;> norm_num [h]

set_option maxHeartbeats 1500000 in
theorem shell10 (i j n : ℤ) (hj : 0 ≤ j) (hj' : j < 10)
    (hn : j ≤ n) (hp : n%2 = j%2) (he : (i+j)%2 = 0)
    (lo : 0 < q10 i j n) (hi : q10 i j n < 500) :
    n = j ∧ ((i = 1 ∧ j = 1) ∨ (i = 0 ∧ j = 2) ∨
      (i = 4 ∧ j = 8) ∨ (i = 3 ∧ j = 9)) := by
  unfold q10 at lo hi
  have h := mul_nonneg hj (show 0 ≤ 10-j by omega)
  have hs := sq_nonneg (5*i-2*j)
  have hn' : n = j := by
    have : n-j < 2 := by linarith only [hs, h, hi]
    omega
  refine ⟨hn', ?_⟩
  subst n
  have hb : (5*i-2*j)^2 < 100 := by linarith
  have h₁ : -10 < 5*i-2*j := by nlinarith [sq_nonneg (5*i-2*j+10)]
  have h₂ : 5*i-2*j < 10 := by nlinarith [sq_nonneg (5*i-2*j-10)]
  have il : -1 ≤ i := by omega
  have iu : i ≤ 5 := by omega
  interval_cases i <;> interval_cases j <;> omega

variable {G : Type} [AddCommGroup G]

theorem inv_pair (A : AddChar G ℂ) (v : G) : A v * A (-v) = 1 := by
  rw [← A.map_add_eq_mul, add_neg_cancel, A.map_zero_eq_one]

def killed (F : G → ℂ) (v : G) : Prop := F v = 0 ∧ F (-v) = 0

theorem two_phase {A : AddChar G ℂ} {a b : ℂ} (h : a+b ≠ 0) {v : G}
    (hv : killed (fun x => a + b*A x) v) : A v = -1 := by
  obtain ⟨hp, hm⟩ := hv
  have e := inv_pair A v
  have p : (a+b)*(A v+1) = 0 := by
    linear_combination hp + A v*hm - b*e
  exact eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp p).resolve_left h)

def cubic (z : ℂ) := z^2 + z + 1 = 0

theorem three_phase {A D : AddChar G ℂ} {v : G}
    (hv : killed (fun x => 1 + A x + D x) v) : cubic (A v) := by
  obtain ⟨hp, hm⟩ := hv
  have ha := inv_pair A v
  have hd := inv_pair D v
  unfold cubic
  linear_combination (A v+1)*hp - A v*D v*hm + D v*ha + A v*hd

theorem cube {x : ℂ} (h : cubic x) : x^3 = 1 := by
  unfold cubic at h
  linear_combination (x-1)*h

theorem nontrivial_cube {x : ℂ} (h : cubic x) : x ≠ 1 := by
  rintro rfl
  norm_num [cubic] at h

theorem other_root {x y : ℂ} (hx : cubic x) (hy : cubic y) (ne : x ≠ y) :
    x = y^2 := by
  unfold cubic at hx hy
  have h : (x-y)*(x-y^2) = 0 := by linear_combination hx + (y-x-1)*hy
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr ne))

def edges (s : Fin 10 → G) (t : G) (F : G → ℂ) :=
  (∀ i, killed F (s i)) ∧ ∀ i j, i ≠ j → killed F (s i + s j - t)

theorem stars (A : AddChar G ℂ) {s : Fin 10 → G} {t : G}
    (rel : ∑ i, s i = 3 • t) : (∏ i, A (s i)) = A t ^ 3 := by
  calc
    _ = A (∑ i, s i) :=
      (map_prod A.toMonoidHom (fun i => Multiplicative.ofAdd (s i)) univ).symm
    _ = _ := by rw [rel, A.map_nsmul_eq_pow]

theorem chord (A : AddChar G ℂ) (u v t : G) :
    A u * A v = A t * A (u+v-t) := by
  rw [← A.map_add_eq_mul, ← A.map_add_eq_mul]
  apply congrArg A
  abel

theorem no_two10 (A : AddChar G ℂ) {s : Fin 10 → G} {t : G}
    (rel : ∑ i, s i = 3 • t) {a b : ℂ} (h : a+b ≠ 0)
    (H : edges s t (fun x => a+b*A x)) : False := by
  have hz (i) := two_phase h (H.1 i)
  have e := chord A (s 0) (s 1) t
  rw [hz, hz, two_phase h (H.2 0 1 (by decide))] at e
  have ht : A t = -1 := by linear_combination e
  have p := stars A rel
  simp only [hz, ht, prod_const, card_univ, Fintype.card_fin] at p
  norm_num at p

set_option maxHeartbeats 800000 in
theorem no_three10 (A D : AddChar G ℂ) {s : Fin 10 → G} {t : G}
    (rel : ∑ i, s i = 3 • t) (H : edges s t (fun x => 1+A x+D x)) : False := by
  let z i := A (s i)
  have hz (i) : cubic (z i) := three_phase (H.1 i)
  have ht : A t ^ 3 = 1 := by
    have e := congrArg (fun x : ℂ => x^3) (chord A (s 0) (s 1) t).symm
    simpa only [mul_pow, cube (three_phase (H.2 0 1 (by decide))),
      cube (three_phase (H.1 0)), cube (three_phase (H.1 1)), mul_one] using e
  have bad {i j : Fin 10} (ne : i ≠ j) : z i*z j ≠ A t := by
    intro h
    have e := (chord A (s i) (s j) t).symm.trans h
    exact nontrivial_cube (three_phase (H.2 i j ne))
      (mul_left_cancel₀ (A.val_isUnit t).ne_zero (e.trans (mul_one _).symm))
  have escape (i : Fin 10) (m : ℂ) (hm : m^3 = 1) : ∃ j, j ≠ i ∧ z j ≠ m := by
    by_contra h
    have p : (∏ j ∈ univ.erase i, z j) = m^9 := by
      calc
        _ = ∏ _j ∈ univ.erase i, m := by
          refine prod_congr rfl fun j hj => ?_
          by_contra he
          exact h ⟨j, (mem_erase.mp hj).1, he⟩
        _ = _ := by rw [prod_const, card_erase_of_mem (mem_univ i), card_univ,
          Fintype.card_fin]
    have m9 : m^9 = 1 := by rw [show 9 = 3*3 by decide, pow_mul, hm, one_pow]
    have ep : (∏ j, z j) = 1 := (stars A rel).trans ht
    rw [← mul_prod_erase _ _ (mem_univ i), p, m9, mul_one] at ep
    exact nontrivial_cube (hz i) ep
  by_cases he : A t = 1
  · obtain ⟨i,hi,hh⟩ := escape 0 (z 0) (cube (hz 0))
    apply bad hi
    rw [other_root (hz i) (hz 0) hh, he]
    have h₀ := cube (hz 0)
    linear_combination h₀
  have ht' : cubic (A t) := by
    have e : (A t-1)*(A t^2 + A t + 1) = 0 := by linear_combination ht
    exact (mul_eq_zero.mp e).resolve_left (sub_ne_zero.mpr he)
  obtain ⟨i,_,hi⟩ := escape 0 (A t) ht
  obtain ⟨j,hji,hj⟩ := escape i (A t) ht
  apply bad hji
  rw [other_root (hz j) ht' hj, other_root (hz i) ht' hi]
  linear_combination (A t) * ht

def root (n : ℕ) (j : ℤ) := turn (j * (2*π) / n)

theorem cyclic (n : ℕ) (j : ℤ) (hn : 0 < n) (hj : j % (n : ℤ) ≠ 0) :
    ∑ i ∈ range n, root n j ^ i = 0 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have h : root n j ≠ 1 := by
    intro e
    have u := congrArg Complex.re e
    unfold root turn at u
    rw [Complex.exp_ofReal_mul_I_re, Complex.one_re, Real.cos_eq_one_iff] at u
    obtain ⟨m, hm⟩ := u
    have v : (j : ℝ) = n * (m : ℝ) := by
      apply mul_right_cancel₀ Real.two_pi_pos.ne'
      have hmul : (j : ℝ) * (2 * π) = (m : ℝ) * (2 * π) * (n : ℝ) :=
        (div_eq_iff hn').mp hm.symm
      linarith
    exact hj (Int.dvd_iff_emod_eq_zero.mp ⟨m, by exact_mod_cast v⟩)
  have p : root n j ^ n = 1 := by
    unfold root turn
    rw [← Complex.exp_nat_mul, ← mul_assoc, ← Complex.ofReal_natCast,
      ← Complex.ofReal_mul, mul_div_cancel₀ _ hn', Complex.ofReal_mul,
      Complex.ofReal_intCast, Complex.ofReal_mul, Complex.ofReal_ofNat,
      mul_assoc, Complex.exp_int_mul_two_pi_mul_I]
  have e := geom_sum_mul (root n j) n
  rw [p, sub_self] at e
  exact (mul_eq_zero.mp e).resolve_right (sub_ne_zero.mpr h)

theorem rule10 (i j n y : ℤ) (hj : 0 ≤ j) (hj' : j < 10)
    (hn : j ≤ n) (hp : n%2 = j%2) (he : (i+j)%2 = 0)
    (lo : 0 < q10 i j n) (hi : q10 i j n < 500) (hy : y = 0 ∨ y = 1) :
    let m := (i+j)/2
    (c : ℂ) + root 7 (3*m) + root 7 (-(3*m)) = 0 ∧
      ∑ k ∈ range 4, root 4 (m+y) ^ k = 0 := by
  dsimp only
  have hh := (shell10 i j n hj hj' hn hp he lo hi).2
  have hm : (i+j)/2 = 1 ∨ (i+j)/2 = 6 := by omega
  constructor
  · rcases hm with h | h
    · rw [h]
      have u : root 7 (3*1) = turn (6*π/7) := by
        unfold root
        congr 1
        push_cast
        ring
      have v : root 7 (-(3*1)) = turn (-(6*π/7)) := by
        unfold root
        congr 1
        push_cast
        ring
      exact (congrArg₂ (fun a b : ℂ => (c : ℂ)+a+b) u v).trans
        (weighted10 _ (.inl rfl))
    · rw [h]
      unfold root
      have u : ((↑(3*(6:ℤ)) : ℝ) * (2*π) / 7) =
          -(6*π/7) + 2*π + 2*π + 2*π := by push_cast; ring
      have v : ((↑(-(3*(6:ℤ))) : ℝ) * (2*π) / 7) + 2*π + 2*π + 2*π =
          6*π/7 := by push_cast; ring
      have e := congrArg turn v
      rw [turn_period, turn_period, turn_period] at e
      rw [Nat.cast_ofNat, u, turn_period, turn_period, turn_period, e]
      simpa only [neg_neg] using weighted10 (-(6*π/7)) (.inr rfl)
  · exact cyclic 4 _ (by decide) (by omega)

def ham (a b c₀ d e f g : ℤ) : Prop :=
  (a+c₀+e+g)%2 = 0 ∧ (b+c₀+f+g)%2 = 0 ∧ (d+e+f+g)%2 = 0

theorem bit_cost (x : ℤ) : x^2 = x%2 ∨ 4 ≤ x^2 := by
  by_cases h : x^2 < 4
  · have hl : -1 ≤ x := by
      by_contra! p
      nlinarith [show x ≤ -2 by omega, sq_nonneg (x+2)]
    have hu : x ≤ 1 := by
      by_contra! p
      nlinarith [show 2 ≤ x by omega, sq_nonneg (x-2)]
    interval_cases x <;> decide
  · exact Or.inr (le_of_not_gt h)

set_option maxHeartbeats 1500000 in
theorem ham_min (a b c₀ d e f g : ℤ) (H : ham a b c₀ d e f g)
    (n : ℤ) (hn : n = a^2+b^2+c₀^2+d^2+e^2+f^2+g^2) : n = 0 ∨ 3 ≤ n := by
  obtain ⟨h₁,h₂,h₃⟩ := H
  subst hn
  have h0a : 0 ≤ a^2 := sq_nonneg a
  have h0b : 0 ≤ b^2 := sq_nonneg b
  have h0c : 0 ≤ c₀^2 := sq_nonneg c₀
  have h0d : 0 ≤ d^2 := sq_nonneg d
  have h0e : 0 ≤ e^2 := sq_nonneg e
  have h0f : 0 ≤ f^2 := sq_nonneg f
  have h0g : 0 ≤ g^2 := sq_nonneg g
  rcases bit_cost a with ha | ha; swap; · right; linarith
  rcases bit_cost b with hb | hb; swap; · right; linarith
  rcases bit_cost c₀ with hc | hc; swap; · right; linarith
  rcases bit_cost d with hd | hd; swap; · right; linarith
  rcases bit_cost e with he | he; swap; · right; linarith
  rcases bit_cost f with hf | hf; swap; · right; linarith
  rcases bit_cost g with hg | hg; swap; · right; linarith
  rw [ha, hb, hc, hd, he, hf, hg]
  clear ha hb hc hd he hf hg h0a h0b h0c h0d h0e h0f h0g
  have haux : ∀ u1 u2 u3 u4 u5 u6 u7 : Fin 2,
      (u1.val + u3.val + u5.val + u7.val) % 2 = 0 →
      (u2.val + u3.val + u6.val + u7.val) % 2 = 0 →
      (u4.val + u5.val + u6.val + u7.val) % 2 = 0 →
      u1.val + u2.val + u3.val + u4.val + u5.val + u6.val + u7.val = 0 ∨
      3 ≤ u1.val + u2.val + u3.val + u4.val + u5.val + u6.val + u7.val := by
    decide
  have hr := haux
    ⟨(a % 2).toNat, by omega⟩ ⟨(b % 2).toNat, by omega⟩
    ⟨(c₀ % 2).toNat, by omega⟩ ⟨(d % 2).toNat, by omega⟩
    ⟨(e % 2).toNat, by omega⟩ ⟨(f % 2).toNat, by omega⟩
    ⟨(g % 2).toNat, by omega⟩
    (by dsimp; omega) (by dsimp; omega) (by dsimp; omega)
  dsimp at hr
  omega

def q11 (x y k : ℤ) := 5*x + 9*y + 4*k^2

set_option maxHeartbeats 1200000 in
theorem even11 (h v s k : ℤ) (hh : h = 0 ∨ 3 ≤ h) (hv : -v ≤ s ∧ s ≤ v)
    (hs : s%2 = v%2) (hk : k%2 = (h+v)%2)
    (lo : 0 < q11 (4*h) (4*v) k) (hi : q11 (4*h) (4*v) k ≤ 66) :
    (q11 (4*h) (4*v) k = 16 ∨ q11 (4*h) (4*v) k = 40 ∨
      q11 (4*h) (4*v) k = 64) ∧ k%3 ≠ 0 ∧ (k+2*s)%5 ≠ 0 := by
  unfold q11 at *
  have h₂ : k^2 ≤ 16 := by omega
  have hl : -4 ≤ k := by
    by_contra! p
    nlinarith [show k ≤ -5 by omega, sq_nonneg (k+5)]
  have hu : k ≤ 4 := by
    by_contra! p
    nlinarith [show 5 ≤ k by omega, sq_nonneg (k-5)]
  interval_cases k
  all_goals
    norm_num at lo hi hk ⊢
    have hv0 : 0 ≤ v := by omega
    have hh' : h = 0 ∨ h = 3 := by omega
    have hv' : v = 0 ∨ v = 1 := by omega
    rcases hh' with rfl | rfl <;> rcases hv' with rfl | rfl
    all_goals
      have hs' : s = -1 ∨ s = 0 ∨ s = 1 := by omega
      rcases hs' with rfl | rfl | rfl <;> omega

theorem odd11 (x y k : ℤ) (hx : 7 ≤ x) (hy : 3 ≤ y)
    (hi : q11 x y k < 66) : x = 7 ∧ y = 3 ∧ k = 0 ∧ q11 x y k = 62 := by
  unfold q11 at *
  have h := sq_nonneg k
  have h₀ : k^2 = 0 := by omega
  have hk := sq_eq_zero_iff.mp h₀
  have hxy : 5 * x + 9 * y < 66 := by linarith
  have hx7 : x = 7 := by
    by_contra hne
    have : 8 ≤ x := by omega
    linarith
  have hy3 : y = 3 := by
    by_contra hne
    have : 4 ≤ y := by omega
    linarith
  refine ⟨hx7, hy3, hk, ?_⟩
  rw [hx7, hy3, hk]
  norm_num

theorem odd_cost (x : ℤ) : 1 ≤ (2*x+1)^2 := by
  rcases le_or_gt 0 x with h | h
  · nlinarith
  · nlinarith [show x ≤ -1 by omega, sq_nonneg (x+1)]

def mass (s z : ℂ) := (2 + z + s*z + 2*s*z^2) / 6

theorem weights11 : (0 : ℚ) < 1/6 ∧ (0 : ℚ) < 1/3 ∧
    (1/3 + 1/6 + 1/6 + 1/3 : ℚ) = 1 := by norm_num

theorem weighted11 (k : ℤ) (hk : k%3 ≠ 0) : mass 1 (root 3 k) = 0 := by
  have h := cyclic 3 k (by decide) hk
  simp only [sum_range_succ, range_zero, sum_empty, zero_add, pow_zero, pow_one] at h
  unfold mass
  linear_combination h / 3

theorem row11 : mass (-1) (root 3 0) = 0 := by
  rw [show root 3 0 = 1 by simp [root, turn], mass]
  ring

theorem boundary11 : q11 7 3 1 = 66 ∧ mass (-1) (root 3 1) ≠ 0 := by
  refine ⟨by decide, ?_⟩
  have h := cyclic 3 1 (by decide) (by decide)
  simp only [sum_range_succ, range_zero, sum_empty, zero_add, pow_zero, pow_one] at h
  intro he
  unfold mass at he
  have e : root 3 1 = -2 := by linear_combination h + 3*he
  rw [e] at h
  norm_num at h

theorem even_rule11 (h v s k : ℤ) (hh : h = 0 ∨ 3 ≤ h) (hv : -v ≤ s ∧ s ≤ v)
    (hs : s%2 = v%2) (hk : k%2 = (h+v)%2)
    (lo : 0 < q11 (4*h) (4*v) k) (hi : q11 (4*h) (4*v) k < 66) :
    mass 1 (root 3 k) = 0 ∧ ∑ i ∈ range 5, root 5 (k+2*s) ^ i = 0 := by
  obtain ⟨_,u,r⟩ := even11 h v s k hh hv hs hk lo hi.le
  exact ⟨weighted11 k u, cyclic 5 _ (by decide) r⟩

theorem odd_rule11 (x y s k : ℤ) (hx : 7 ≤ x) (hy : 3 ≤ y)
    (hs : -y ≤ s ∧ s ≤ y) (hp : s%2 = 1) (hi : q11 x y k < 66) :
    mass (-1) (root 3 k) = 0 ∧ ∑ i ∈ range 5, root 5 (k+s) ^ i = 0 := by
  obtain ⟨_,hy',hk,_⟩ := odd11 x y k hx hy hi
  subst k
  exact ⟨row11, cyclic 5 _ (by decide) (by omega)⟩

theorem axis_pair (A D : AddChar G ℂ) (a b d : ℂ) (hm : a+b+d ≠ 0) (e : G)
    (h : killed (fun x => a+b*A x+d*D x) e)
    (h₂ : a+b*A (e+e)+d*D (e+e) = 0) :
    A e + D e + A e*D e = 0 := by
  rw [A.map_add_eq_mul, D.map_add_eq_mul] at h₂
  have u := inv_pair A e
  have v := inv_pair D e
  obtain ⟨hp, hn⟩ := h
  have p : (a+b+d)*(A e + D e + A e*D e) = 0 := by
    linear_combination (A e+D e+1)*hp + A e*D e*hn - b*D e*u - d*A e*v - h₂
  exact (mul_eq_zero.mp p).resolve_left hm

set_option maxHeartbeats 800000 in
theorem uniform11 (A D : AddChar G ℂ) (a b d : ℂ) (hm : a+b+d ≠ 0) (e : G)
    (h : killed (fun x => a+b*A x+d*D x) e)
    (h₂ : killed (fun x => a+b*A x+d*D x) (e+e)) : b = a ∧ d = a := by
  have p := axis_pair A D a b d hm e h h₂.1
  have h' : killed (fun x => a+b*A x+d*D x) (-e) :=
    ⟨h.2, by rw [neg_neg]; exact h.1⟩
  have n := axis_pair A D a b d hm (-e) h' (by rw [← neg_add]; exact h₂.2)
  have u := inv_pair A e
  have v := inv_pair D e
  have s : A e + D e + 1 = 0 := by
    linear_combination A e*D e*n - (D e+D e*D (-e))*u - (A e+1)*v
  have m : A e*D e = 1 := by linear_combination p - s
  have ne : A e ≠ D e := by
    intro eq
    rw [eq] at m s
    have bad : (3 : ℂ) = 0 := by linear_combination (2*D e-1)*s - 4*m
    norm_num at bad
  have hp : a+b*A e+d*D e = 0 := h.1
  have hn : a+b*A (-e)+d*D (-e) = 0 := h.2
  rw [mul_left_cancel₀ (A.val_isUnit e).ne_zero (u.trans m.symm),
      mul_left_cancel₀ (D.val_isUnit e).ne_zero
        (v.trans ((mul_comm _ _).trans m).symm)] at hn
  have f : (A e-D e)*(b-d) = 0 := by linear_combination hp - hn
  have bd := sub_eq_zero.mp ((mul_eq_zero.mp f).resolve_left (sub_ne_zero.mpr ne))
  subst d
  have ba : b = a := by linear_combination b*s - hp
  exact ⟨ba,ba⟩

def small11 (e w : G) (s : Fin 6 → G) (F : G → ℂ) :=
  killed F e ∧ killed F (e+e) ∧ killed F w ∧
    ∀ i, killed F (s i) ∧ killed F (s i-e)

def lifts (t : G) (x : Fin 7 → G) (y : Fin 3 → G) : Fin 6 → G :=
  ![t-x 0+x 1+x 2, t+x 0+x 3+x 4, t+x 0+x 5+x 6, t+y 0, t+y 1, t+y 2]

theorem lifts_rel (t w : G) (x : Fin 7 → G) (y : Fin 3 → G)
    (hw : w+w = (∑ i, x i) + ∑ i, y i) :
    ∑ i, lifts t x y i = w+w+3 • (t+t) := by
  rw [hw, Fin.sum_univ_six, Fin.sum_univ_seven, Fin.sum_univ_three]
  change t-x 0+x 1+x 2 + (t+x 0+x 3+x 4) + (t+x 0+x 5+x 6) +
    (t+y 0) + (t+y 1) + (t+y 2) = _
  abel

theorem no_two11 (A : AddChar G ℂ) (e : G) {a b : ℂ} (h : a+b ≠ 0)
    (u : killed (fun x => a+b*A x) e) (v : killed (fun x => a+b*A x) (e+e)) :
    False := by
  have p := two_phase h v
  rw [A.map_add_eq_mul, two_phase h u] at p
  norm_num at p

set_option maxHeartbeats 800000 in
theorem no_three11 (A D : AddChar G ℂ) (e w : G) (s : Fin 6 → G)
    (rel : ∑ i, s i = w+w+3 • e)
    {a b d : ℂ} (hm : a+b+d ≠ 0) (H : small11 e w s (fun x => a+b*A x+d*D x)) :
    False := by
  obtain ⟨hb,hd⟩ := uniform11 A D a b d hm e H.1 H.2.1
  subst b
  subst d
  have ha : a ≠ 0 := by intro h; apply hm; rw [h]; ring
  have q (v : G) (hv : killed (fun x => a+a*A x+a*D x) v) : cubic (A v) := by
    have u (x : G) (hx : a+a*A x+a*D x = 0) : 1+A x+D x = 0 := by
      have p : a*(1+A x+D x) = 0 := by linear_combination hx
      exact (mul_eq_zero.mp p).resolve_left ha
    exact three_phase (D := D) ⟨u v hv.1, u (-v) hv.2⟩
  have he := q e H.1
  have hs (i : Fin 6) : A (s i) = (A e)^2 := by
    apply other_root (q _ (H.2.2.2 i).1) he
    intro h
    apply nontrivial_cube (q _ (H.2.2.2 i).2)
    apply mul_right_cancel₀ (A.val_isUnit e).ne_zero
    rw [← A.map_add_eq_mul, sub_add_cancel, one_mul, h]
  have p : (∏ i, A (s i)) = A (w+w+3 • e) := by
    rw [← rel]
    exact (map_prod A.toMonoidHom (fun i => Multiplicative.ofAdd (s i)) univ).symm
  simp only [hs, prod_const, card_univ, Fintype.card_fin, A.map_add_eq_mul,
    A.map_nsmul_eq_pow, cube he, mul_one] at p
  have h6 : ((A e)^2)^6 = 1 := by
    rw [← pow_mul, show 2*6 = 3*4 by decide, pow_mul, cube he, one_pow]
  rw [h6] at p
  have hw := cube (q w H.2.2.1)
  apply nontrivial_cube (q w H.2.2.1)
  linear_combination hw + A w*p

def four (A D E : AddChar G ℂ) (v : G) :=
  killed (fun x => 1+A x+D x+E x) v

theorem antipode {A D E : AddChar G ℂ} {v : G} (h : four A D E v) :
    A v = -1 ∨ D v = -1 ∨ E v = -1 := by
  obtain ⟨hp,hn⟩ := h
  have x := inv_pair A v
  have y := inv_pair D v
  have z := inv_pair E v
  have p : (A v+1)*(D v+1)*(E v+1) = 0 := by
    linear_combination hp + A v*D v*E v*hn - D v*E v*x - A v*E v*y - A v*D v*z
  rcases mul_eq_zero.mp p with h₁ | h₁
  · rcases mul_eq_zero.mp h₁ with h₂ | h₂
    · exact Or.inl (eq_neg_of_add_eq_zero_left h₂)
    · exact Or.inr (Or.inl (eq_neg_of_add_eq_zero_left h₂))
  · exact Or.inr (Or.inr (eq_neg_of_add_eq_zero_left h₁))

theorem paired {A D E : AddChar G ℂ} {e v : G}
    (hd : D e = -A e) (he : E e = -1) (ha : A e*A e = -1)
    (h : four A D E v) (k : four A D E (v-e)) : A v = -1 ∨ A v = -A e := by
  have r (U : AddChar G ℂ) : U (v-e)*U e = U v := by
    rw [← U.map_add_eq_mul, sub_add_cancel]
  have rd := r D
  have re := r E
  rw [hd] at rd
  rw [he] at re
  have u : 1+A v+D v+E v = 0 := h.1
  have m : 1+A (v-e)+D (v-e)+E (v-e) = 0 := k.1
  have p : A e*(1-E v)+A v-D v = 0 := by
    linear_combination A e*m - r A + rd + A e*re
  rcases antipode h with x | y | z
  · exact Or.inl x
  · have f : (A e+1)*(A v+1) = 0 := by
      linear_combination p + A e*u + (1-A e)*y
    have ne : A e+1 ≠ 0 := by
      intro g
      rw [eq_neg_of_add_eq_zero_left g] at ha
      norm_num at ha
    exact Or.inl (eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp f).resolve_left ne))
  · right
    linear_combination (p + u + (A e-1)*z) / 2

def bit (x p : ℂ) : ℕ := if x = p then 0 else 1

set_option maxHeartbeats 1000000 in
theorem one_flip {a p x y z : ℂ} (ha : a*a = -1)
    (hp : p = -1 ∨ p = -a) (hx : x = -1 ∨ x = -a)
    (hy : y = -1 ∨ y = -a) (hz : z = -1 ∨ z = -a)
    (m : x*y*z = a*p) : bit x p + bit y p + bit z p = 1 := by
  have h₁ : a ≠ 1 := by rintro rfl; norm_num at ha
  have h₂ : a ≠ -1 := by rintro rfl; norm_num at ha
  have h₃ : a ≠ -a := by
    intro e
    have h : a = 0 := by linear_combination e / 2
    rw [h] at ha
    norm_num at ha
  have h₄ : -a ≠ 1 := fun e => h₂ (by linear_combination -e)
  rcases hp with rfl | rfl <;> rcases hx with rfl | rfl <;>
    rcases hy with rfl | rfl <;> rcases hz with rfl | rfl
  all_goals norm_num [bit, h₁, Ne.symm h₁]
  all_goals
    exfalso
    simp only [neg_mul, mul_neg, neg_neg, one_mul, mul_one, ha] at m
    first
    | exact h₁ m
    | exact h₁ m.symm
    | exact h₂ m
    | exact h₂ m.symm
    | exact h₃ m
    | exact h₄ m
    | exact h₄ m.symm
    | exact h₁ (neg_inj.mp m)
    | exact h₁ (neg_inj.mp m.symm)
    | norm_num at m

def mark (A : AddChar G ℂ) (x : G) : ℕ := bit (A (x+x)) 1

theorem flip_mark (A : AddChar G ℂ) (p x : G) :
    mark A x = bit (A (p-(x+x))) (A p) := by
  have iff' : A (p-(x+x)) = A p ↔ A (x+x) = 1 := by
    have h : A (p-(x+x))*A (x+x) = A p := by
      rw [← A.map_add_eq_mul, sub_add_cancel]
    constructor
    · intro e
      rw [e] at h
      exact mul_left_cancel₀ (A.val_isUnit p).ne_zero (h.trans (mul_one _).symm)
    · intro e
      rwa [e, mul_one] at h
  simp only [mark, bit, iff']

def entry (i j k r : Fin 7) : ℤ := if r = i ∨ r = j ∨ r = k then 1 else 0

abbrev line (i j k : Fin 7) : Prop :=
  i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
    ham (entry i j k 0) (entry i j k 1) (entry i j k 2) (entry i j k 3)
      (entry i j k 4) (entry i j k 5) (entry i j k 6)

theorem fano (b : Fin 7 → ℕ)
    (h : ∀ i j k, line i j k → b i + b j + b k = 1) : False := by
  have h₁ := h 0 1 2 (by unfold line ham; decide +kernel)
  have h₂ := h 0 3 4 (by unfold line ham; decide +kernel)
  have h₃ := h 0 5 6 (by unfold line ham; decide +kernel)
  have h₄ := h 1 3 5 (by unfold line ham; decide +kernel)
  have h₅ := h 1 4 6 (by unfold line ham; decide +kernel)
  have h₆ := h 2 3 6 (by unfold line ham; decide +kernel)
  have h₇ := h 2 4 5 (by unfold line ham; decide +kernel)
  have m : 3*(b 0+b 1+b 2+b 3+b 4+b 5+b 6) = 7 := by
    omega
  omega

def tests (t : G) (x : Fin 7 → G) (P : G → Prop) : Prop :=
  P (t+t) ∧ P ((t+t)+(t+t)) ∧
    ∀ i j k, line i j k →
      let p := t+x i+x j+x k
      ∀ v, v = p ∨ v = p-(x i+x i) ∨ v = p-(x j+x j) ∨ v = p-(x k+x k) →
        P v ∧ P (v-(t+t))

theorem reorder {t : G} {x : Fin 7 → G} {P Q : G → Prop}
    (h : tests t x P) (f : ∀ v, P v → Q v) : tests t x Q := by
  refine ⟨f _ h.1, f _ h.2.1, ?_⟩
  intro i j k l
  dsimp only
  intro v hv
  have r := h.2.2 i j k l v hv
  exact ⟨f _ r.1, f _ r.2⟩

theorem rotate (A D E : AddChar G ℂ) (v : G) (h : four A D E v) : four D E A v := by
  obtain ⟨p,n⟩ := h
  constructor
  · linear_combination p
  · linear_combination n

set_option maxHeartbeats 800000 in
theorem oriented (A D E : AddChar G ℂ) (t : G) (x : Fin 7 → G)
    (H : tests t x (four A D E)) (he : E (t+t) = -1) : False := by
  let e := t+t
  have hd : D e = -A e := by
    have u : 1+A e+D e+E e = 0 := H.1.1
    linear_combination u - he
  have ha : A e*A e = -1 := by
    have u : 1+A (e+e)+D (e+e)+E (e+e) = 0 := H.2.1.1
    rw [A.map_add_eq_mul, D.map_add_eq_mul, E.map_add_eq_mul, hd,
      show E e = -1 from he] at u
    linear_combination u / 2
  apply fano (fun i => mark A (x i))
  intro i j k l
  let p := t+x i+x j+x k
  have val (v : G)
      (hv : v = p ∨ v = p-(x i+x i) ∨ v = p-(x j+x j) ∨ v = p-(x k+x k)) :
      A v = -1 ∨ A v = -A e := by
    obtain ⟨h,g⟩ := H.2.2 i j k l v hv
    exact paired hd he ha h g
  rw [flip_mark A p (x i), flip_mark A p (x j), flip_mark A p (x k)]
  refine one_flip ha (val p (.inl rfl)) (val _ (.inr (.inl rfl)))
    (val _ (.inr (.inr (.inl rfl)))) (val _ (.inr (.inr (.inr rfl)))) ?_
  rw [← A.map_add_eq_mul, ← A.map_add_eq_mul, ← A.map_add_eq_mul]
  apply congrArg A
  dsimp only [p,e]
  abel

theorem no_four11 (A D E : AddChar G ℂ) (t : G) (x : Fin 7 → G)
    (H : tests t x (four A D E)) : False := by
  rcases antipode H.1 with h | h | h
  · exact oriented D E A t x (reorder H (rotate A D E)) h
  · exact oriented E A D t x (reorder (reorder H (rotate A D E)) (rotate D E A)) h
  · exact oriented A D E t x H h

end Complex22Sep1011
end
