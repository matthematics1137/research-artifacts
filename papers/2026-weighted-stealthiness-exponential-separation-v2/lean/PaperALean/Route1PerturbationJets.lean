/- DRAFT — UNCOMPILED pending desktop lake build -/

import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Push

noncomputable section
open Complex
open scoped ComplexConjugate

namespace Complex22Route1Jets

/- T04 §§2–4 and T05 §4.1.
   The intended specialization is κ = π / 4 and p > 1. -/

def b (κ : ℝ) (w : ℂ) : ℂ :=
  Complex.tanh ((κ : ℂ) * w)

def denC (δ A B : ℝ) (t : ℂ) : ℂ :=
  (A : ℂ) - (B : ℂ) * t ^ 2 + I * (δ : ℂ) * t

def rat (κ δ A B : ℝ) (t : ℂ) : ℂ :=
  (I * t / denC δ A B t) / (κ : ℂ)

def psi (κ δ p : ℝ) (w : ℂ) : ℂ :=
  rat κ δ 1 (1 / p) (b κ w)

def psiStar (κ δ p : ℝ) (w : ℂ) : ℂ :=
  rat κ δ (1 / p) 1 (b κ w)

def qRat (κ δ p : ℝ) (t w : ℂ) : ℂ :=
  3 * rat κ δ 1 (1 / p) t - 3 * I * w - w ^ 2

def qStarRat (κ δ p : ℝ) (t w : ℂ) : ℂ :=
  3 * rat κ δ (1 / p) 1 t - I * w - 2 - w ^ 2

def Q (κ δ p : ℝ) (w : ℂ) : ℂ :=
  qRat κ δ p (b κ w) w

def QStar (κ δ p : ℝ) (w : ℂ) : ℂ :=
  qStarRat κ δ p (b κ w) w

def zRat (t w : ℂ) : ℂ :=
  t * (2 / w - I)

-- Rational change of chart under b* = -1/b.
theorem rat_flip (κ δ A B : ℝ) {t : ℂ} (ht : t ≠ 0) :
    rat κ δ A B (-1 / t) = rat κ δ B A t := by
  have hscale : -(t ^ 2) ≠ 0 :=
    neg_ne_zero.mpr (pow_ne_zero 2 ht)
  have hn : -(t ^ 2) * (I * (-1 / t)) = I * t := by
    field_simp [ht]
  have hd : -(t ^ 2) * denC δ A B (-1 / t) =
      denC δ B A t := by
    unfold denC
    field_simp [ht]; ring
  unfold rat
  rw [← mul_div_mul_left (I * (-1 / t))
    (denC δ A B (-1 / t)) hscale, hn, hd]

theorem q_flip (κ δ p : ℝ) {t : ℂ} (ht : t ≠ 0) (w : ℂ) :
    qRat κ δ p (-1 / t) (-w - 2 * I) =
      qStarRat κ δ p t w := by
  unfold qRat qStarRat
  rw [rat_flip κ δ 1 (1 / p) ht]
  linear_combination 2 * Complex.I_sq

theorem z_flip_mul {t w : ℂ} (ht : t ≠ 0)
    (hw : w ≠ 0) (hs : -w - 2 * I ≠ 0) :
    zRat (-1 / t) (-w - 2 * I) * zRat t w = 1 := by
  unfold zRat
  field_simp [ht, hw, hs]
  apply Complex.ext <;>
    simp [Complex.mul_re, Complex.mul_im] <;> ring

theorem z_flip {t w : ℂ} (ht : t ≠ 0)
    (hw : w ≠ 0) (hs : -w - 2 * I ≠ 0) :
    zRat (-1 / t) (-w - 2 * I) = 1 / zRat t w := by
  have h := z_flip_mul ht hw hs
  have hn : zRat t w ≠ 0 := by
    intro hz
    rw [hz, mul_zero] at h
    exact zero_ne_one h
  exact (eq_div_iff hn).mpr h

-- The alternative starred formula displayed in T04 (1).
theorem rat_star_explicit (κ δ : ℝ) {p : ℝ}
    (hp : p ≠ 0) (t : ℂ) :
    rat κ δ (1 / p) 1 t =
      (I * (p : ℂ) * t /
        (1 - (p : ℂ) * t ^ 2 + I * (δ : ℂ) * p * t)) /
        (κ : ℂ) := by
  have hpC : (p : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hp
  have hd :
      (p : ℂ) * denC δ (1 / p) 1 t =
        1 - (p : ℂ) * t ^ 2 + I * (δ : ℂ) * p * t := by
    unfold denC
    push_cast
    field_simp [hpC]
  have hn : (p : ℂ) * (I * t) = I * (p : ℂ) * t := by ring
  unfold rat
  rw [← mul_div_mul_left (I * t) (denC δ (1 / p) 1 t) hpC,
      hn, hd]

-- Values and complex first derivatives at zero.

@[simp] theorem b_zero (κ : ℝ) : b κ 0 = 0 := by
  simp [b]

@[simp] theorem rat_zero (κ δ A B : ℝ) :
    rat κ δ A B 0 = 0 := by
  simp [rat]

theorem b_hasDerivAt_zero (κ : ℝ) :
    HasDerivAt (b κ) (κ : ℂ) 0 := by
  have h := (hasDerivAt_id' (0 : ℂ)).const_mul (κ : ℂ)
  have hn := h.csinh
  have hd := h.ccosh
  have hz : Complex.cosh ((κ : ℂ) * 0) ≠ 0 := by simp
  have hq := hn.fun_div hd hz
  simpa [b, Complex.tanh_eq_sinh_div_cosh] using hq

-- The quotient rule needs only the nonzero constant denominator A.
theorem rat_hasDerivAt_zero {κ A : ℝ} (δ B : ℝ)
    (hκ : κ ≠ 0) (hA : A ≠ 0) :
    HasDerivAt (fun w : ℂ => rat κ δ A B (b κ w))
      (I / (A : ℂ)) 0 := by
  have hb := b_hasDerivAt_zero κ
  have hn := hb.const_mul I
  have hd :=
    (((hb.fun_mul hb).const_mul (B : ℂ)).const_sub (A : ℂ)).fun_add
      (hb.const_mul (I * (δ : ℂ)))
  have hAC : (A : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hA
  have hκC : (κ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hκ
  have hz :
      (A : ℂ) - (B : ℂ) * (b κ 0 * b κ 0) +
        I * (δ : ℂ) * b κ 0 ≠ 0 := by
    simpa using hAC
  have hq := (hn.fun_div hd hz).div_const (κ : ℂ)
  have he :
      HasDerivAt
        (fun w : ℂ =>
          (I * b κ w /
            ((A : ℂ) - (B : ℂ) * (b κ w * b κ w) +
              I * (δ : ℂ) * b κ w)) / (κ : ℂ))
        (I / (A : ℂ)) 0 := by
    refine hq.congr_deriv ?_
    simp only [b_zero, mul_zero, zero_mul, sub_zero, add_zero]
    field_simp [hAC, hκC]
  simpa only [rat, denC, sq] using he

theorem psi_hasDerivAt_zero {κ : ℝ} (δ p : ℝ)
    (hκ : κ ≠ 0) :
    HasDerivAt (psi κ δ p) I 0 := by
  unfold psi
  simpa only [Complex.ofReal_one, div_one] using
    (rat_hasDerivAt_zero (κ := κ) (A := 1) δ (1 / p)
      hκ one_ne_zero)

theorem psiStar_hasDerivAt_zero {κ p : ℝ} (δ : ℝ)
    (hκ : κ ≠ 0) (hp : p ≠ 0) :
    HasDerivAt (psiStar κ δ p) (I * (p : ℂ)) 0 := by
  have h := rat_hasDerivAt_zero (κ := κ) (A := 1 / p)
    δ 1 hκ (one_div_ne_zero hp)
  have hpC : (p : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hp
  unfold psiStar
  refine h.congr_deriv ?_
  push_cast
  field_simp [hpC]

@[simp] theorem Q_zero (κ δ p : ℝ) : Q κ δ p 0 = 0 := by
  simp [Q, qRat]

@[simp] theorem QStar_zero (κ δ p : ℝ) :
    QStar κ δ p 0 = -2 := by
  simp [QStar, qStarRat]

theorem Q_hasDerivAt_zero {κ : ℝ} (δ p : ℝ)
    (hκ : κ ≠ 0) :
    HasDerivAt (Q κ δ p) 0 0 := by
  have hw := hasDerivAt_id' (0 : ℂ)
  have h :=
    (((psi_hasDerivAt_zero δ p hκ).const_mul (3 : ℂ)).fun_sub
      (hw.const_mul (3 * I))).fun_sub (hw.fun_mul hw)
  have he : HasDerivAt
      (fun w : ℂ => 3 * psi κ δ p w - 3 * I * w - w * w)
      0 0 := by
    refine h.congr_deriv ?_
    ring
  convert he using 1
  ext w
  simp [Q, qRat, psi, sq]

theorem QStar_hasDerivAt_zero {κ p : ℝ} (δ : ℝ)
    (hκ : κ ≠ 0) (hp : p ≠ 0) :
    HasDerivAt (QStar κ δ p) (I * (3 * (p : ℂ) - 1)) 0 := by
  have hw := hasDerivAt_id' (0 : ℂ)
  have h :=
    ((((psiStar_hasDerivAt_zero δ hκ hp).const_mul (3 : ℂ)).fun_sub
      (hw.const_mul I)).sub_const (2 : ℂ)).fun_sub (hw.fun_mul hw)
  have he : HasDerivAt
      (fun w : ℂ => 3 * psiStar κ δ p w - I * w - 2 - w * w)
      (I * (3 * (p : ℂ) - 1)) 0 := by
    refine h.congr_deriv ?_
    ring
  convert he using 1
  ext w
  simp [QStar, qStarRat, psiStar, sq]

theorem Q_deriv_zero {κ : ℝ} (δ p : ℝ) (hκ : κ ≠ 0) :
    deriv (Q κ δ p) 0 = 0 :=
  (Q_hasDerivAt_zero δ p hκ).deriv

theorem QStar_deriv_zero {κ p : ℝ} (δ : ℝ)
    (hκ : κ ≠ 0) (hp : p ≠ 0) :
    deriv (QStar κ δ p) 0 = I * (3 * (p : ℂ) - 1) :=
  (QStar_hasDerivAt_zero δ hκ hp).deriv

-- Algebraic pole locations.

def disc (δ p : ℝ) : ℝ :=
  4 * p - δ ^ 2 * p ^ 2

def pole (δ p r : ℝ) : ℂ :=
  (I * (δ : ℂ) * p + (r : ℂ)) / 2

def rootPlus (δ p : ℝ) : ℂ :=
  pole δ p (Real.sqrt (disc δ p))

def rootMinus (δ p : ℝ) : ℂ :=
  pole δ p (-Real.sqrt (disc δ p))

theorem disc_pos {δ p : ℝ} (hp : 0 < p)
    (hsmall : δ ^ 2 * p < 4) :
    0 < disc δ p := by
  unfold disc
  nlinarith [mul_pos hp (sub_pos.mpr hsmall)]

theorem pole_im (δ p r : ℝ) :
    (pole δ p r).im = δ * p / 2 := by
  norm_num [pole, Complex.div_im, Complex.normSq_apply,
    Complex.mul_re, Complex.mul_im]

theorem root_im_pos {δ p : ℝ} (hp : 0 < p) (hδ : 0 < δ)
    (hsmall : δ ^ 2 * p < 4) :
    0 < disc δ p ∧
    (rootPlus δ p).im = δ * p / 2 ∧
    (rootMinus δ p).im = δ * p / 2 ∧
    0 < (rootPlus δ p).im ∧ 0 < (rootMinus δ p).im := by
  have h : 0 < δ * p / 2 := by positivity
  unfold rootPlus rootMinus
  exact ⟨disc_pos hp hsmall, pole_im _ _ _, pole_im _ _ _,
    by rw [pole_im]; exact h,
    by rw [pole_im]; exact h⟩

theorem pole_factorization {δ p : ℝ} (hp : 0 < p)
    (hsmall : δ ^ 2 * p < 4) (t : ℂ) :
    (t - rootPlus δ p) * (t - rootMinus δ p) =
      t ^ 2 - I * (δ : ℂ) * p * t - p := by
  let r := Real.sqrt (disc δ p)
  have hr : r ^ 2 = disc δ p :=
    Real.sq_sqrt (disc_pos hp hsmall).le
  have hrC : (r : ℂ) ^ 2 =
      4 * (p : ℂ) - (δ : ℂ) ^ 2 * (p : ℂ) ^ 2 := by
    rw [← Complex.ofReal_pow, hr]
    unfold disc
    push_cast
    ring
  change (t - pole δ p r) * (t - pole δ p (-r)) = _
  unfold pole
  rw [Complex.ofReal_neg]
  linear_combination
    ((δ : ℂ) ^ 2 * (p : ℂ) ^ 2 / 4) * Complex.I_sq -
      (1 / 4 : ℂ) * hrC

theorem denominator_factorization {δ p : ℝ} (hp : 0 < p)
    (hsmall : δ ^ 2 * p < 4) (t : ℂ) :
    denC δ 1 (1 / p) t =
      -((t - rootPlus δ p) * (t - rootMinus δ p)) /
        (p : ℂ) := by
  rw [pole_factorization hp hsmall]
  unfold denC
  have hpC : (p : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hp.ne'
  push_cast
  field_simp [hpC]; ring

theorem denominator_roots {δ p : ℝ} (hp : 0 < p)
    (hsmall : δ ^ 2 * p < 4) :
    denC δ 1 (1 / p) (rootPlus δ p) = 0 ∧
    denC δ 1 (1 / p) (rootMinus δ p) = 0 := by
  constructor
  · rw [denominator_factorization hp hsmall]
    simp
  · rw [denominator_factorization hp hsmall]
    simp

-- A stronger exclusion result valid for every positive δ.
-- The imaginary part of denC(t) times the conjugate of t is positive
-- throughout the closed lower half-plane away from zero.
theorem denominator_lower_halfplane {δ A B : ℝ}
    (hδ : 0 < δ) (hA : 0 < A) (hB : 0 ≤ B)
    {t : ℂ} (ht : t.im ≤ 0) :
    denC δ A B t ≠ 0 := by
  by_cases hz : t = 0
  · subst t
    simp [denC, hA.ne']
  have hnorm : 0 < t.re ^ 2 + t.im ^ 2 := by
    have hn : t.re ≠ 0 ∨ t.im ≠ 0 := by
      by_contra h
      push_neg at h
      exact hz (Complex.ext h.1 h.2)
    rcases hn with hr | hi
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hr)
        (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _)
        (sq_pos_of_ne_zero hi)
  have hid :
      (denC δ A B t * conj t).im =
        -(A + B * (t.re ^ 2 + t.im ^ 2)) * t.im +
          δ * (t.re ^ 2 + t.im ^ 2) := by
    simp [denC, sq, Complex.mul_re, Complex.mul_im]
    ring
  have ha : 0 < A + B * (t.re ^ 2 + t.im ^ 2) :=
    add_pos_of_pos_of_nonneg hA (mul_nonneg hB hnorm.le)
  have hfirst :
      0 ≤ -(A + B * (t.re ^ 2 + t.im ^ 2)) * t.im :=
    mul_nonneg_of_nonpos_of_nonpos (neg_nonpos.mpr ha.le) ht
  have hpos : 0 < (denC δ A B t * conj t).im := by
    rw [hid]
    exact add_pos_of_nonneg_of_pos hfirst (mul_pos hδ hnorm)
  intro hd
  rw [hd, zero_mul, Complex.zero_im] at hpos
  exact lt_irrefl _ hpos

-- Real-axis rationalization.

def denR (δ A B t : ℝ) : ℝ :=
  (A - B * t ^ 2) ^ 2 + δ ^ 2 * t ^ 2

def reRat (κ δ A B t : ℝ) : ℝ :=
  δ * t ^ 2 / (κ * denR δ A B t)

theorem rat_re (κ δ A B t : ℝ) :
    (rat κ δ A B (t : ℂ)).re = reRat κ δ A B t := by
  unfold rat reRat
  rw [Complex.div_ofReal_re, Complex.div_re]
  simp [denC, denR, Complex.normSq_apply, Complex.mul_re,
    Complex.mul_im, sq, div_eq_mul_inv, mul_inv_rev]; ring

theorem psi_re (κ δ p t : ℝ) :
    (rat κ δ 1 (1 / p) (t : ℂ)).re =
      δ * t ^ 2 /
        (κ * ((1 - t ^ 2 / p) ^ 2 + δ ^ 2 * t ^ 2)) := by
  rw [rat_re]
  unfold reRat denR
  rw [show 1 / p * t ^ 2 = t ^ 2 / p by ring]

theorem psiStar_re (κ δ p t : ℝ) :
    (rat κ δ (1 / p) 1 (t : ℂ)).re =
      δ * t ^ 2 /
        (κ * ((t ^ 2 - 1 / p) ^ 2 + δ ^ 2 * t ^ 2)) := by
  rw [rat_re]
  unfold reRat denR
  rw [one_mul, show (1 / p - t ^ 2) ^ 2 =
    (t ^ 2 - 1 / p) ^ 2 by ring]

theorem b_real (κ s : ℝ) :
    b κ (s : ℂ) = (Real.tanh (κ * s) : ℂ) := by
  rw [b, Complex.ofReal_tanh, Complex.ofReal_mul]

theorem Q_re (κ δ p s : ℝ) :
    (Q κ δ p (s : ℂ)).re =
      3 * reRat κ δ 1 (1 / p) (Real.tanh (κ * s)) - s ^ 2 := by
  unfold Q qRat
  rw [b_real]
  simp only [Complex.sub_re, Complex.mul_re, Complex.mul_im, Complex.I_re,
    Complex.I_im, Complex.ofReal_re, Complex.ofReal_im, Complex.re_ofNat,
    Complex.im_ofNat, rat_re, sq]
  ring

theorem QStar_re (κ δ p s : ℝ) :
    (QStar κ δ p (s : ℂ)).re =
      3 * reRat κ δ (1 / p) 1 (Real.tanh (κ * s)) - 2 - s ^ 2 := by
  unfold QStar qStarRat
  rw [b_real]
  simp only [Complex.sub_re, Complex.mul_re, Complex.I_re,
    Complex.I_im, Complex.ofReal_re, Complex.ofReal_im, Complex.re_ofNat,
    Complex.im_ofNat, rat_re, sq]
  ring

-- Denominator separation and the resulting quadratic damping.

theorem denR_gap {δ A B t g : ℝ} (hg : 0 ≤ g)
    (hgap : g ≤ |A - B * t ^ 2|) :
    g ^ 2 ≤ denR δ A B t := by
  have h := pow_le_pow_left₀ hg hgap 2
  rw [sq_abs] at h
  unfold denR
  exact le_trans h
    (le_add_of_nonneg_right (mul_nonneg (sq_nonneg _) (sq_nonneg _)))

theorem denR_global {δ c t : ℝ} (hc : 0 ≤ c)
    (hc1 : c < 1) (ht : t ^ 2 ≤ 1) :
    (1 - c) ^ 2 ≤ denR δ 1 c t := by
  apply denR_gap (sub_nonneg.mpr hc1.le)
  have h : 1 - c ≤ 1 - c * t ^ 2 := by
    nlinarith [mul_le_mul_of_nonneg_left ht hc]
  exact le_trans h (le_abs_self _)

theorem denR_star_gap {δ c t g : ℝ} (hg : 0 ≤ g)
    (hgap : g ≤ |t ^ 2 - c|) :
    g ^ 2 ≤ denR δ c 1 t := by
  apply denR_gap hg
  rw [one_mul, abs_sub_comm]
  exact hgap

theorem exceptional_gap {lo hi c t : ℝ}
    (h : t ^ 2 ≤ lo ∨ hi ≤ t ^ 2) :
    min (c - lo) (hi - c) ≤ |t ^ 2 - c| := by
  rcases h with h | h
  · have h1 := min_le_left (c - lo) (hi - c)
    have h2 := neg_le_abs (t ^ 2 - c)
    linarith
  · have h1 := min_le_right (c - lo) (hi - c)
    have h2 := le_abs_self (t ^ 2 - c)
    linarith

theorem reRat_sixth {κ δ A B t s g : ℝ}
    (hκ : 0 < κ) (hδ : 0 ≤ δ) (hg : 0 < g)
    (hden : g ^ 2 ≤ denR δ A B t)
    (ht : t ^ 2 ≤ κ ^ 2 * s ^ 2)
    (hsmall : δ ≤ g ^ 2 / (6 * κ)) :
    reRat κ δ A B t ≤ s ^ 2 / 6 := by
  have hd : 0 < denR δ A B t :=
    lt_of_lt_of_le (by positivity) hden
  have hs : δ * (6 * κ) ≤ g ^ 2 :=
    (le_div_iff₀ (by positivity)).mp hsmall
  have h1 := mul_le_mul_of_nonneg_left ht hδ
  have h2 := mul_le_mul_of_nonneg_right hs
    (show 0 ≤ κ * s ^ 2 by positivity)
  have h3 := mul_le_mul_of_nonneg_right hden
    (show 0 ≤ κ * s ^ 2 by positivity)
  unfold reRat
  rw [div_le_iff₀ (mul_pos hκ hd)]
  nlinarith only [h1, h2, h3]

theorem Q_damping {κ δ p s : ℝ}
    (hκ : 0 < κ) (hδ : 0 ≤ δ)
    (hc : 0 ≤ 1 / p) (hc1 : 1 / p < 1)
    (ht1 : Real.tanh (κ * s) ^ 2 ≤ 1)
    (ht2 : Real.tanh (κ * s) ^ 2 ≤ κ ^ 2 * s ^ 2)
    (hsmall : δ ≤ (1 - 1 / p) ^ 2 / (6 * κ)) :
    (Q κ δ p (s : ℂ)).re ≤ -(s ^ 2) / 2 := by
  have hd := denR_global (δ := δ) hc hc1 ht1
  have hr := reRat_sixth hκ hδ (sub_pos.mpr hc1) hd ht2 hsmall
  rw [Q_re]
  linarith

theorem QStar_damping {κ δ p s g : ℝ}
    (hκ : 0 < κ) (hδ : 0 ≤ δ) (hg : 0 < g)
    (hgap : g ≤ |Real.tanh (κ * s) ^ 2 - 1 / p|)
    (ht : Real.tanh (κ * s) ^ 2 ≤ κ ^ 2 * s ^ 2)
    (hsmall : δ ≤ g ^ 2 / (6 * κ)) :
    (QStar κ δ p (s : ℂ)).re ≤ -2 - s ^ 2 / 2 := by
  have hd := denR_star_gap (δ := δ) hg.le hgap
  have hr := reRat_sixth hκ hδ hg hd ht hsmall
  rw [QStar_re]
  linarith

end Complex22Route1Jets
