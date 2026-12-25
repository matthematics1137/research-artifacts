import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open MeasureTheory
open scoped Real RealInnerProductSpace ComplexConjugate

noncomputable section

namespace PaperALosslessPacket

def a (d : ℝ) := 1 / Real.sqrt (1+d^2)
def b (d : ℝ) := d / Real.sqrt (1+d^2)
def ell (d : ℝ) := Real.sqrt (1+d^2) - d
def dGauss : ℝ := (6 * Real.sqrt 2 - 4) / 7

theorem parameters (d : ℝ) :
    0 < a d ∧ a d ^ 2 + b d ^ 2 = 1 ∧ b d = a d * d ∧
    a d * (d + ell d) = 1 ∧ a d * ell d = 1 - b d := by
  have hs : 0 < Real.sqrt (1+d^2) := by positivity
  have h := Real.sq_sqrt (show 0 ≤ 1+d^2 by positivity)
  unfold a b ell
  refine ⟨by positivity, ?_, by ring, ?_, ?_⟩
  · field_simp; nlinarith only [h]
  · field_simp; ring
  · field_simp

theorem angleRatio (d : ℝ) : b d / a d = d := by
  obtain ⟨ha,_,hb,_⟩ := parameters d
  rw [div_eq_iff ha.ne',hb,mul_comm]

theorem gaussBracket :
    640754482034 / 1000000000000 < dGauss ∧
    dGauss < 640754482035 / 1000000000000 := by
  have h₁ : 1414213562373095 / 1000000000000000 < Real.sqrt 2 :=
    Real.lt_sqrt_of_sq_lt (by norm_num)
  have h₂ : Real.sqrt 2 < 1414213562373096 / 1000000000000000 :=
    (Real.sqrt_lt (by norm_num) (by norm_num)).2 (by norm_num)
  unfold dGauss
  constructor <;> linarith

theorem gaussRoot :
    7*dGauss^2 + 8*dGauss - 8 = 0 ∧
    3 * Real.sqrt (1+dGauss^2) = 4*dGauss+1 := by
  have h : 7*dGauss^2 + 8*dGauss - 8 = 0 := by
    unfold dGauss
    nlinarith only [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  refine ⟨h, ?_⟩
  have he : (3 * Real.sqrt (1+dGauss^2))^2 = (4*dGauss+1)^2 := by
    nlinarith only [h, Real.sq_sqrt (show 0 ≤ 1+dGauss^2 by positivity)]
  have hp : 0 < dGauss := by linarith [gaussBracket.1]
  exact (sq_eq_sq₀ (by positivity) (by positivity)).mp he

def fourth (d u : ℝ) :=
  2 * (1 - b d) * (1+u)^2 / (1 + 2 * a d * u + u^2)

theorem atOne (d : ℝ) : fourth d 1 = 4 * (1-b d) / (1+a d) := by
  have ha := (parameters d).1
  unfold fourth
  field_simp; ring

theorem optimal {d u : ℝ} (hd : 0 < d) (hu : 0 < u) :
    fourth d u ≤ fourth d 1 := by
  obtain ⟨ha, he, hb, _⟩ := parameters d
  have hpos : 0 < b d := by rw [hb]; exact mul_pos ha hd
  have ha' : 0 ≤ 1-a d := by
    nlinarith only [he,sq_nonneg (a d-1),mul_pos hpos hpos]
  have hb' : 0 ≤ 1-b d := by
    nlinarith only [he,sq_nonneg (b d-1),sq_nonneg (a d)]
  rw [atOne]
  unfold fourth
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith only [mul_nonneg (mul_nonneg ha' hb') (sq_nonneg (u-1))]

theorem obstruction {d : ℝ} (hd : 0 < d) (hlt : d < dGauss) :
    1 + a d < 4 * (1 - b d) ∧ 1 < fourth d 1 := by
  have hq : 7*d^2 + 8*d - 8 < 0 := by
    nlinarith only [gaussRoot.1, mul_pos (sub_pos.mpr hlt)
      (show 0 < 7*(dGauss+d)+8 by linarith)]
  have hs : 0 < Real.sqrt (1+d^2) := by positivity
  have h : 4*d+1 < 3 * Real.sqrt (1+d^2) := by
    apply lt_of_not_ge
    intro he
    nlinarith only [hq, Real.sq_sqrt (show 0 ≤ 1+d^2 by positivity),
      pow_le_pow_left₀ (by positivity) he 2]
  have hx : 1 + a d < 4 * (1 - b d) := by
    unfold a b
    field_simp; linarith
  have ha := (parameters d).1
  exact ⟨hx, by rw [atOne, one_lt_div (by positivity)]; exact hx⟩

def radius (d : ℝ) :=
  min (Real.arctan d / 2)
    (min (-Real.log (Real.cos (Real.arctan d / 2))) (a d ^ 2 / 4))

def circle (d : ℝ) := a d ^ 2 * Real.exp (2 * radius d * (1/π - 1/9))

theorem circleStrict {d : ℝ} (hd : 0 < d) : a d ^ 2 < circle d := by
  have hp := Real.pi_pos
  have ht := Real.arctan_pos.mpr hd
  have hu := Real.arctan_lt_pi_div_two d
  have hc : 0 < Real.cos (Real.arctan d / 2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hc' : Real.cos (Real.arctan d / 2) < 1 := by
    rw [← Real.cos_zero]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi
      (by norm_num) (by linarith) (by linarith)
  have ha := (parameters d).1
  have hr : 0 < radius d :=
    lt_min (by positivity)
      (lt_min (neg_pos.mpr (Real.log_neg hc hc')) (by positivity))
  have hg : 0 < 1/π - 1/9 := by
    rw [sub_pos, div_lt_div_iff₀ (by norm_num) hp]
    linarith [Real.pi_lt_four]
  unfold circle
  exact lt_mul_of_one_lt_right (by positivity)
    (Real.one_lt_exp_iff.mpr (by positivity))

def cutoff : ℝ := 2585816746720 / 1000000000000
def ratio (l : ℝ) := l / (2-l)
def width (l : ℝ) := 1 - l/4 + ratio l / 4
def timeP (h : ℝ) := 1 + 1/(4*h)

set_option maxHeartbeats 1500000 in
theorem threshold {d : ℝ} (hd : cutoff ≤ d) :
    let l := ell d
    let r := ratio l
    let h := width l
    let t := timeP h
    0 < l ∧ l ≤ 1 ∧ 0 < r ∧ r ≤ 1 ∧ 0 < h ∧ 0 < t ∧ t ≤ d ∧
    2*h + t/2 ≤ d ∧ h + l/4 = 1 + r/4 ∧ 1 + 1/r = 2/l := by
  intro l r h t
  let L : ℝ := 186627706757401 / 1000000000000000
  let R := ratio L
  let H := width L
  let D := 2*H + (1+1/(4*H))/2
  unfold cutoff at hd
  have hd0 : 0 ≤ d := by linarith
  have hl : 0 < l := by
    dsimp only [l,ell]
    rw [sub_pos, Real.lt_sqrt hd0]
    linarith
  have hq : l*(2*d+l) = 1 := by
    dsimp only [l,ell]
    nlinarith only [Real.sq_sqrt (show 0 ≤ 1+d^2 by positivity)]
  have hub : l ≤ L := by
    dsimp only [l,ell]
    rw [sub_le_iff_le_add, Real.sqrt_le_iff]
    exact ⟨add_nonneg (by norm_num [L]) hd0,
      by dsimp only [L]; nlinarith only [hd]⟩
  have hLt : L < (1 : ℝ)/2 := by norm_num [L]
  have hdenL : 0 < 2-L := by norm_num [L]
  have hH : 3/4 ≤ H := by norm_num [H,width,ratio,L]
  have hf : L*(2*D+L) ≤ 1 := by norm_num [D,H,width,ratio,L]
  have hLpos : 0 < L := by norm_num [L]
  clear_value L
  have hden : 0 < 2-l := by linarith only [hub, hLt]
  have hr : 0 < r := div_pos hl hden
  have hru : r ≤ 1/2 := (div_le_iff₀ hden).2 (by linarith only [hub, hLt])
  have hrhi : r ≤ R :=
    (div_le_div_iff₀ hden hdenL).2 (by nlinarith only [hub])
  have hrlo : R-r ≤ L-l := by
    have hg := mul_nonneg (sub_nonneg.mpr hub)
      (show 0 ≤ 1-L-r by linarith only [hLt, hru])
    have he : r*(2-l) = l := div_mul_cancel₀ l hden.ne'
    rw [sub_le_iff_le_add]
    exact (div_le_iff₀ hdenL).2 (by nlinarith only [hg,he])
  have hb : H ≤ h := by
    change 1-L/4+R/4 ≤ 1-l/4+r/4
    linarith only [hrlo, hub]
  have hc : h ≤ H + (L-l)/4 := by
    change 1-l/4+r/4 ≤ 1-L/4+R/4+(L-l)/4
    linarith only [hrhi]
  have hp : 0 < h := by linarith
  have he : D + (L-l)/2 ≤ d := by
    have hg := mul_le_mul_of_nonneg_right hub
      (show 0 ≤ 2*d+l by positivity)
    rw [hq] at hg
    have hk := le_of_mul_le_mul_left (hf.trans hg) hLpos
    linarith only [hk, hub]
  have hi : 1/(4*h) ≤ 1/(4*H) := by
    rw [div_le_div_iff₀ (by positivity) (by linarith)]
    linarith only [hb]
  have ht : 1/(4*h) ≤ 1 :=
    (div_le_iff₀ (by positivity : 0 < 4*h)).2 (by linarith)
  refine ⟨hl, by linarith, hr, by linarith, hp, ?_, ?_, ?_, ?_, ?_⟩
  · dsimp only [t,timeP]; positivity
  · dsimp only [t,timeP]; linarith only [hd,ht]
  · dsimp only [D] at he
    dsimp only [t,timeP]
    linarith only [he,hc,hi]
  · change 1-l/4+r/4+l/4 = 1+r/4
    ring
  · dsimp only [r,ratio]
    field_simp; ring

abbrev V (n : ℕ) := EuclideanSpace ℝ (Fin n)
variable {n : ℕ} {ι κ : Type*} [Fintype ι] [Fintype κ]

def G (c : ℝ) (x : V n) := Real.exp (-(π*c) * ‖x‖^2)
def mass (n : ℕ) (c : ℝ) := (1/c) ^ ((n : ℝ)/2)
def mid (x y : V n) := (1/2 : ℝ) • (x+y)

lemma gp (c : ℝ) (x : V n) : 0 < G c x := Real.exp_pos _

lemma mp (n : ℕ) {c : ℝ} (hc : 0 < c) : 0 < mass n c := by
  unfold mass
  positivity

lemma flipG (c : ℝ) (x y : V n) : G c (x-y) = G c (y-x) := by
  unfold G
  rw [norm_sub_rev]

lemma decrease {c e : ℝ} (h : c ≤ e) (x : V n) : G e x ≤ G c x :=
  Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right
    (neg_le_neg (mul_le_mul_of_nonneg_left h Real.pi_pos.le)) (sq_nonneg _))

lemma massMul (n : ℕ) {c e : ℝ} (hc : 0 < c) (he : 0 < e) :
    mass n (c*e) = mass n c * mass n e := by
  unfold mass
  rw [show 1/(c*e) = 1/c * (1/e) by field_simp,
    Real.mul_rpow (by positivity) (by positivity)]

lemma merge {c e : ℝ} (h : 0 < c+e) (x y w : V n) :
    G c (w-x) * G e (w-y) =
      G (c+e) (w - ((c/(c+e)) • x + (e/(c+e)) • y)) *
        G (c*e/(c+e)) (x-y) := by
  unfold G
  rw [← Real.exp_add, ← Real.exp_add]
  congr 1
  simp only [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right,
    inner_add_left, inner_add_right,
    real_inner_smul_right, real_inner_comm]
  field_simp; ring

lemma splitG (c : ℝ) (x y w : V n) :
    G (2*c) (w-x) * G (2*c) (w-y) =
      G (4*c) (w-mid x y) * G c (x-y) := by
  unfold G mid
  rw [← Real.exp_add, ← Real.exp_add]
  congr 1
  simp only [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right,
    inner_add_right, real_inner_smul_right, real_inner_comm]
  ring

lemma total {c : ℝ} (hc : 0 < c) (x : V n) :
    (∫ w, G c (w-x)) = mass n c := by
  rw [integral_sub_right_eq_self (G c) x]
  unfold G mass
  rw [GaussianFourier.integral_rexp_neg_mul_sq_norm (mul_pos Real.pi_pos hc),
    finrank_euclideanSpace_fin,
    show π/(π*c) = 1/c by field_simp [Real.pi_ne_zero]]

lemma overlap {c e : ℝ} (h : 0 < c+e) (x y : V n) :
    (∫ w, G c (w-x) * G e (w-y)) =
      mass n (c+e) * G (c*e/(c+e)) (x-y) := by
  simp_rw [merge h x y]
  rw [integral_mul_const, total h]

lemma twins {c : ℝ} (hc : 0 < c) (x y : V n) :
    (∫ w, G (2*c) (w-x) * G (2*c) (w-y)) =
      mass n (4*c) * G c (x-y) := by
  simp_rw [splitG c x y]
  rw [integral_mul_const, total (by positivity)]

def phase (r : ℝ) := Complex.exp ((π*r : ℝ) * Complex.I)

lemma phaseAdd (r s : ℝ) : phase (r+s) = phase r * phase s := by
  simp only [phase, mul_add, Complex.ofReal_add, add_mul, Complex.exp_add]

lemma phaseConj (r : ℝ) : conj (phase r) = phase (-r) := by
  unfold phase
  rw [← Complex.exp_conj]
  simp

lemma phaseNorm (r : ℝ) : ‖phase r‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I _

lemma waveZero {c : ℝ} (hc : 0 < c) (s : V n) :
    (∫ w : V n, (G c w : ℂ) * phase ⟪s,w⟫) =
      (mass n c : ℂ) * (G (1/(4*c)) s : ℂ) := by
  have hπ := Real.pi_pos
  have h := GaussianFourier.integral_cexp_neg_mul_sq_norm_add
    (b := ((π*c : ℝ) : ℂ))
    (show 0 < ((π*c : ℝ) : ℂ).re from mul_pos hπ hc)
    ((π : ℂ) * Complex.I) s
  rw [finrank_euclideanSpace_fin] at h
  refine Eq.trans ?_ (h.trans ?_)
  · apply integral_congr_ae
    filter_upwards with w
    unfold G phase
    rw [Complex.ofReal_exp, ← Complex.exp_add]
    congr 1
    push_cast
    ring
  · unfold mass G
    rw [Complex.ofReal_cpow (by positivity), Complex.ofReal_exp]
    push_cast
    have hp : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hπ.ne'
    have hcp : (c : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hc.ne'
    rw [show (π : ℂ)/(π*c) = 1/(c : ℂ) by field_simp]
    congr 2
    rw [mul_pow, Complex.I_sq]
    field_simp

lemma wave {c : ℝ} (hc : 0 < c) (x s : V n) :
    (∫ w, (G c (w-x) : ℂ) * phase ⟪s,w⟫) =
      (mass n c : ℂ) * (G (1/(4*c)) s : ℂ) * phase ⟪s,x⟫ := by
  rw [← integral_add_right_eq_self _ x]
  simp_rw [add_sub_cancel_right, inner_add_right, phaseAdd, ← mul_assoc]
  rw [integral_mul_const, waveZero hc]

def atom (d : ℝ) (x : V n) :=
  (G (a d) x : ℂ) * phase (-b d * ‖x‖^2)

def F (l : ℝ) (v w : V n) :=
  (G (l/2) w : ℂ) * phase ⟪(2 : ℝ) • v,w⟫

def H (d : ℝ) (x y w : V n) :=
  (G (ell d/2) (x-y) : ℂ) * G (d/2) (w-(x-y)) * phase ⟪x+y,w⟫

lemma Fpair {l : ℝ} (hl : 0 < l) (v u : V n) :
    (∫ w, F l v w * conj (F l u w)) =
      (mass n l : ℂ) * G (1/l) (v-u) := by
  have e (w : V n) : F l v w * conj (F l u w) =
      (G l w : ℂ) * phase ⟪(2 : ℝ) • (v-u),w⟫ := by
    have hg : G (l/2) w * G (l/2) w = G l w := by
      unfold G
      rw [← Real.exp_add]
      congr 1
      ring
    unfold F
    rw [map_mul,Complex.conj_ofReal,phaseConj,smul_sub,inner_sub_left,
      sub_eq_add_neg,phaseAdd,← hg,Complex.ofReal_mul]
    ring
  simp_rw [e]
  rw [waveZero hl]
  have he : G (1/(4*l)) ((2 : ℝ) • (v-u)) = G (1/l) (v-u) := by
    simp only [G,norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]
    congr 1
    field_simp; ring
  rw [he]

lemma mixedSquare (d : ℝ) (u w : V n) :
    G (ell d/2) u * G (d/2) (w-u) * G (ell d/2) w =
      G (a d/2) u * G (1/(2*a d)) (w - b d • u) := by
  obtain ⟨ha, he, hb, hl, _⟩ := parameters d
  have hs : 1/(2*a d) = (d+ell d)/2 := by
    field_simp; nlinarith only [hl]
  have h₁ : (d+ell d)*b d = d := by
    rw [hb, ← mul_assoc, mul_comm _ (a d), hl, one_mul]
  have h₂ : (d+ell d) * (a d ^ 2 + b d ^ 2) = d+ell d := by
    rw [he,mul_one]
  have h₃ : (d+ell d)*b d ^ 2 + a d = d+ell d := by
    nlinarith only [h₂, congrArg (fun z : ℝ => z * a d) hl]
  rw [hs]
  unfold G
  simp only [← Real.exp_add, norm_sub_sq_real, norm_smul, Real.norm_eq_abs,
    mul_pow, sq_abs, real_inner_smul_right]
  congr 1
  nlinarith only [congrArg (fun z : ℝ => π*z*‖u‖^2) h₃,
    congrArg (fun z : ℝ => π*z*⟪w,u⟫) h₁]

set_option maxHeartbeats 1200000 in
lemma mixed (d : ℝ) (x y v : V n) :
    (∫ w, H d x y w * conj (F (ell d) v w)) =
      (((2*a d) ^ ((n : ℝ)/2) : ℝ) : ℂ) *
        (conj (atom d (x-v)) * atom d (y-v)) := by
  let u := x-y
  let s := x+y-(2 : ℝ) • v
  have ha := (parameters d).1
  have he (w : V n) : H d x y w * conj (F (ell d) v w) =
      (G (a d/2) u : ℂ) *
        ((G (1/(2*a d)) (w-b d • u) : ℂ) * phase ⟪s,w⟫) := by
    unfold H F
    rw [map_mul, Complex.conj_ofReal, phaseConj]
    dsimp only [s,u]
    rw [inner_sub_left, sub_eq_add_neg (⟪x+y,w⟫), phaseAdd]
    have h := congrArg Complex.ofReal (mixedSquare d (x-y) w)
    simp only [Complex.ofReal_mul] at h
    rw [← mul_assoc (G (a d/2) (x-y) : ℂ), ← h]
    ring
  simp_rw [he]
  rw [integral_const_mul, wave (by positivity), mass, one_div_one_div,
    show 1/(4*(1/(2*a d))) = a d/2 by field_simp; ring]
  have h₁ : G (a d/2) u * G (a d/2) s =
      G (a d) (x-v) * G (a d) (y-v) := by
    unfold G
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    simp only [u,s, ← real_inner_self_eq_norm_sq, inner_sub_left,
      inner_sub_right, inner_add_left, inner_add_right,
      real_inner_smul_right, real_inner_comm]
    ring
  have h₂ : ⟪s,b d • u⟫ =
      -(-b d * ‖x-v‖^2) + -b d * ‖y-v‖^2 := by
    simp only [s,u, ← real_inner_self_eq_norm_sq, inner_sub_left,
      inner_sub_right, inner_add_left,
      real_inner_smul_right, real_inner_comm]
    ring
  unfold atom
  rw [map_mul, Complex.conj_ofReal, phaseConj, h₂, phaseAdd]
  have h := congrArg Complex.ofReal h₁
  simp only [Complex.ofReal_mul] at h
  have e (A B C D : ℂ) : A * (B*C*D) = B*(A*C)*D := by ring
  rw [e,h]
  ring

lemma sumInt {𝕜 : Type*} [RCLike 𝕜] (f : ι → κ → V n → 𝕜)
    (hf : ∀ i j, Integrable (f i j)) :
    (∫ w, ∑ i, ∑ j, f i j w) = ∑ i, ∑ j, ∫ w, f i j w := by
  rw [integral_finset_sum _ (fun i _ =>
    integrable_finset_sum _ (fun j _ => hf i j))]
  exact Finset.sum_congr rfl fun i _ =>
    integral_finset_sum _ (fun j _ => hf i j)

set_option maxHeartbeats 1000000 in
theorem mixedFinite (d : ℝ) (x : ι → V n) (v : κ → V n)
    (p : ι → ℝ) (q : κ → ℝ) :
    (∑ k, (q k : ℂ) * ∫ w,
      (∑ i, ∑ j, (p i : ℂ) * p j * H d (x i) (x j) w) *
        conj (F (ell d) (v k) w)) =
      (((2*a d) ^ ((n : ℝ)/2) : ℝ) : ℂ) *
        ∑ k, (q k : ℂ) *
          (‖∑ i, (p i : ℂ) * atom d (x i - v k)‖ : ℂ)^2 := by
  have ha := (parameters d).1
  have hn (z : V n) : atom d z ≠ 0 :=
    mul_ne_zero (Complex.ofReal_ne_zero.mpr (gp _ _).ne')
      (Complex.exp_ne_zero _)
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hi (i j : ι) : Integrable (fun w =>
      H d (x i) (x j) w * conj (F (ell d) (v k) w)) := by
    apply Integrable.of_integral_ne_zero
    rw [mixed]
    exact mul_ne_zero (Complex.ofReal_ne_zero.mpr (by positivity))
      (mul_ne_zero ((RingEquiv.map_ne_zero_iff _).2 (hn (x i-v k))) (hn _))
  simp only [Finset.sum_mul, mul_assoc]
  rw [sumInt (fun i j w => (p i : ℂ) * (p j *
    (H d (x i) (x j) w * conj (F (ell d) (v k) w))))
    (fun i j => ((hi i j).const_mul _).const_mul _)]
  rw [← Complex.conj_mul', map_sum, Fintype.sum_mul_sum]
  simp only [integral_const_mul, mixed, map_mul, Complex.conj_ofReal,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  ring

def Q (p : ι → ℝ) (K : ι → ι → ℝ) :=
  ∑ i, ∑ j, p i * p j * K i j

lemma qInt (p : ι → ℝ) (K : V n → ι → ι → ℝ)
    (hk : ∀ i j, 0 < ∫ w, K w i j) :
    Integrable (fun w => Q p (K w)) ∧
    (∫ w, Q p (K w)) = Q p (fun i j => ∫ w, K w i j) := by
  have hi (i j : ι) : Integrable (fun w => p i * p j * K w i j) :=
    (Integrable.of_integral_ne_zero (hk i j).ne').const_mul _
  unfold Q
  refine ⟨integrable_finset_sum _ fun i _ =>
    integrable_finset_sum _ fun j _ => hi i j, ?_⟩
  rw [sumInt _ hi]
  simp only [integral_const_mul]

lemma qScale (p : ι → ℝ) (r : ℝ) (K : ι → ι → ℝ) :
    Q p (fun i j => r * K i j) = r * Q p K := by
  simp only [Q, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  ring

lemma matrixPSD (K : ι → ι → ℝ) (hs : ∀ i j, K j i = K i j)
    (hp : ∀ p, 0 ≤ Q p K) : (Matrix.of K).PosSemidef := by
  constructor
  · change (Matrix.of K).conjTranspose = Matrix.of K
    ext i j
    simpa using hs i j
  · intro p
    simpa [Matrix.mulVec, dotProduct, Q, Finset.mul_sum, mul_assoc,
      mul_left_comm, mul_comm] using hp p

lemma gaussianQ {c : ℝ} (hc : 0 < c) (x : ι → V n) (p : ι → ℝ) :
    0 ≤ Q p (fun i j => G c (x i-x j)) := by
  have h := (qInt p (fun w i j => G (2*c) (w-x i) * G (2*c) (w-x j))
    (fun i j => by
      rw [twins hc]
      exact mul_pos (mp n (by positivity)) (gp _ _))).2
  simp_rw [twins hc, qScale] at h
  apply nonneg_of_mul_nonneg_right _ (mp n (show 0 < 4*c by positivity))
  rw [← h]
  apply integral_nonneg
  intro w
  change 0 ≤ ∑ i, ∑ j, p i * p j * (G (2*c) (w-x i) * G (2*c) (w-x j))
  simpa only [Fintype.sum_mul_sum,mul_assoc,mul_comm,mul_left_comm]
    using mul_self_nonneg (∑ i, p i * G (2*c) (w-x i))

theorem gaussianPSD {c : ℝ} (hc : 0 < c) (x : ι → V n) :
    (Matrix.of fun i j => G c (x i-x j)).PosSemidef :=
  matrixPSD _ (fun _ _ => flipG _ _ _) (gaussianQ hc x)

theorem gaussianGram {γ : ℝ} (hg : 0 ≤ γ) (x : ι → V n) :
    (Matrix.of fun i j => Real.exp (-γ * ‖x i-x j‖^2)).PosSemidef := by
  rcases hg.eq_or_lt with h | h
  · subst γ
    refine matrixPSD _ ?_ ?_
    · simp
    intro p
    simpa [Q,Fintype.sum_mul_sum] using mul_self_nonneg (∑ i, p i)
  simpa only [G,mul_div_cancel₀ _ Real.pi_ne_zero] using
    gaussianPSD (div_pos h Real.pi_pos) x

lemma cross {c : ℝ} (hc : 0 < c) (x y : ι → V n) (p q : ι → ℝ) :
    2 * (∑ i, ∑ j, p i * q j * G c (x i-y j)) ≤
      Q p (fun i j => G c (x i-x j)) +
        Q q (fun i j => G c (y i-y j)) := by
  have h := gaussianQ hc (Sum.elim x y) (Sum.elim p (fun i => -q i))
  have he : (∑ i, ∑ j, q i * p j * G c (y i-x j)) =
      ∑ i, ∑ j, p i * q j * G c (x i-y j) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ =>
      Finset.sum_congr rfl fun j _ => ?_
    rw [flipG, mul_comm (q j)]
  simp [Q, Fintype.sum_sum_type, Finset.sum_add_distrib,
    Finset.sum_neg_distrib, neg_mul, mul_neg] at h
  unfold Q
  linarith only [h, he]

def insertK (s : ℝ) (x y : V n) := Real.exp (π*s*⟪x,y⟫)

lemma insertQ {s : ℝ} (hs : 0 ≤ s) (x : ι → V n) (p : ι → ℝ) :
    Q p (fun _ _ => 1) ≤
      Q p (fun i j => insertK s (x i) (x j)) := by
  rcases hs.eq_or_lt with h | h
  · subst s
    simp [insertK]
  let c := s/2
  let q := fun i => p i / G c (x i)
  have hq (i : ι) : q i * G c (x i) = p i :=
    div_mul_cancel₀ _ (gp _ _).ne'
  have hK (i j : ι) : G c (x i-x j) =
      G c (x i) * G c (x j) * insertK s (x i) (x j) := by
    simp only [G, insertK, c, ← Real.exp_add, norm_sub_sq_real]
    congr 1
    ring
  have H₁ : Q q (fun i j => G c (x i-x j)) =
      Q p (fun i j => insertK s (x i) (x j)) := by
    unfold Q
    refine Finset.sum_congr rfl fun i _ =>
      Finset.sum_congr rfl fun j _ => ?_
    dsimp only
    rw [hK, ← mul_assoc, mul_mul_mul_comm (q i) (q j), hq, hq]
  have H₂ := cross (show 0 < c by unfold c; positivity)
    x (fun _ => 0) q p
  rw [H₁] at H₂
  have hz : G c (0 : V n) = 1 := by simp [G]
  simp only [sub_zero,hz, mul_right_comm (q _) (p _) (G c _), hq] at H₂
  unfold Q at H₂ ⊢
  simp only [mul_one] at H₂ ⊢
  linarith only [H₂]

theorem insertionPSD {s : ℝ} (hs : 0 ≤ s) (x : ι → V n) :
    (Matrix.of fun i j => insertK s (x i) (x j) - 1).PosSemidef := by
  refine matrixPSD _ ?_ ?_
  · intro i j
    unfold insertK
    rw [real_inner_comm]
  intro p
  have h := sub_nonneg.mpr (insertQ hs x p)
  simpa only [Q, mul_sub, Finset.sum_sub_distrib] using h

theorem complexInsertion {s : ℝ} (hs : 0 ≤ s) (x : ι → V n)
    (z : ι → ℂ) :
    ‖∑ i, z i‖^2 ≤
      (∑ i, ∑ j, z i * conj (z j) *
        (insertK s (x i) (x j) : ℂ)).re := by
  have h := add_le_add (insertQ hs x (fun i => (z i).re))
    (insertQ hs x (fun i => (z i).im))
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  simpa only [Q, Complex.re_sum, Complex.im_sum, Complex.mul_re,
    Complex.conj_re, Complex.conj_im, Complex.ofReal_re, Complex.ofReal_im,
    mul_zero, sub_zero, mul_neg, sub_neg_eq_add, mul_one,
    Fintype.sum_mul_sum, add_mul, Finset.sum_add_distrib] using h

abbrev Two := Matrix (Fin 2) (Fin 2) ℝ

def sym (u v w : ℝ) : Two := !![u,v;v,w]
def T₁ (h : ℝ) := sym (1+h) (-h) h
def T₂ (h : ℝ) := sym h (-h) (1+h)
def B (h t : ℝ) := sym (h+1/(4*t)) (1/(4*t)-h) (h+1/(4*t))

lemma posTwo {u v w : ℝ} (hu : 0 < u) (hd : 0 < (sym u v w).det) :
    (sym u v w).PosDef := by
  constructor
  · unfold Matrix.IsHermitian
    ext i j
    fin_cases i <;> fin_cases j <;> simp [sym]
  · intro x hx
    have hq : 0 < (u*x 0 + v*x 1)^2 + (sym u v w).det * (x 1)^2 := by
      by_cases h : x 1 = 0
      · have h₀ : x 0 ≠ 0 := by
          intro he
          apply hx
          funext i
          fin_cases i <;> simp [h,he]
        simp only [h,mul_zero,add_zero,zero_pow (by decide : 2 ≠ 0)]
        positivity
      · positivity
    apply pos_of_mul_pos_right _ hu.le
    simp [sym, Matrix.det_fin_two, dotProduct, Matrix.mulVec,
      Fin.sum_univ_two] at hq ⊢
    nlinarith only [hq]

set_option maxHeartbeats 1500000 in
theorem precision {h : ℝ} (hh : 0 < h) :
    let t := timeP h
    (T₁ h).PosDef ∧ (T₂ h).PosDef ∧ (B h t).PosDef ∧
    (T₁ h).det = h ∧ (T₂ h).det = h ∧ (B h t).det = h/t ∧
    (B h t)⁻¹ = (1/2 : ℝ) • ((T₁ h)⁻¹ + (T₂ h)⁻¹) := by
  intro t
  have ht : 0 < t := by dsimp only [t,timeP]; positivity
  have d₁ : (T₁ h).det = h := by
    simp [T₁,sym,Matrix.det_fin_two]
    ring
  have d₂ : (T₂ h).det = h := by
    simp [T₂,sym,Matrix.det_fin_two]
    ring
  have d₃ : (B h t).det = h/t := by
    simp [B,sym,Matrix.det_fin_two]
    field_simp; ring
  refine ⟨?_,?_,?_,d₁,d₂,d₃,?_⟩
  · apply posTwo
    · positivity
    · rw [show sym (1+h) (-h) h = T₁ h from rfl,d₁]
      exact hh
  · apply posTwo hh
    change 0 < (T₂ h).det
    rw [d₂]
    exact hh
  · apply posTwo
    · positivity
    · change 0 < (B h t).det
      rw [d₃]
      positivity
  have e₁ : (T₁ h)⁻¹ = sym 1 1 (1+1/h) := by
    apply Matrix.inv_eq_right_inv
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [T₁,sym,Matrix.mul_apply,Fin.sum_univ_two] <;>
      (try field_simp) <;> ring
  have e₂ : (T₂ h)⁻¹ = sym (1+1/h) 1 1 := by
    apply Matrix.inv_eq_right_inv
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [T₂,sym,Matrix.mul_apply,Fin.sum_univ_two] <;>
      (try field_simp) <;> ring
  rw [e₁,e₂]
  apply Matrix.inv_eq_right_inv
  have he : 4*h*t = 4*h+1 := by
    dsimp only [t,timeP]
    field_simp
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [B,sym,Matrix.mul_apply,Fin.sum_univ_two,smul_eq_mul] <;>
    field_simp <;> nlinarith only [he]

lemma cancelMass (n : ℕ) {h t : ℝ} (hh : 0 < h) (ht : 0 < t) :
    mass n t * mass n (h/t) = mass n h := by
  rw [← massMul n ht (div_pos hh ht), mul_div_cancel₀ _ ht.ne']

def baseK (h t : ℝ) (p q : V n) :=
  G h (p-q) * G (1/(4*t)) (p+q)

lemma triple {h : ℝ} (hh : 0 < h) (x y z r : V n) :
    (∫ w, G (2*h) (w-(x-y)) * G (2*h) (w-(z-r)) *
      G 1 (x-(w+r))) =
      mass n (4*h) *
        (mass n (timeP h) * baseK h (timeP h) (x-z) (y-r)) := by
  have ht : 0 < timeP h := by unfold timeP; positivity
  have he (w : V n) : G 1 (x-(w+r)) = G 1 (w-(x-r)) := by
    rw [flipG, show w+r-x = w-(x-r) by abel]
  have ha : 4*h+1 = 4*h*timeP h := by
    unfold timeP
    field_simp
  have hb : 4*h*1/(4*h+1) = 1/timeP h := by
    rw [ha]
    field_simp
  have hm : mid (x-y) (z-r) - (x-r) =
      (-1/2 : ℝ) • ((x-z)+(y-r)) := by
    unfold mid
    module
  have hg (u : V n) :
      G (1/timeP h) ((-1/2 : ℝ) • u) = G (1/(4*timeP h)) u := by
    simp only [G,norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
    congr 1
    field_simp; ring
  simp_rw [splitG h, he, mul_right_comm (G (4*h) _) (G h _) (G 1 _)]
  rw [integral_mul_const, overlap (by positivity), hb, ha,
    massMul n (by positivity) ht, hm, hg,
    show x-y-(z-r) = x-z-(y-r) by abel]
  unfold baseK
  ring

set_option maxHeartbeats 1200000 in
theorem inverseQ {h : ℝ} (hh : 0 < h)
    (x y : ι → V n) (p : ι → ℝ) :
    2 * Q p (fun i j => mass n (timeP h) *
        baseK h (timeP h) (x i-x j) (y i-y j)) ≤
    Q p (fun i j => G h ((x i-x j)-(y i-y j)) * G 1 (x i-x j)) +
    Q p (fun i j => G h ((x i-x j)-(y i-y j)) * G 1 (y i-y j)) := by
  let U := fun (w : V n) i => G (2*h) (w-(x i-y i))
  let A := fun (z : ι → V n) w i j =>
    U w i * U w j * G 1 (z i-z j)
  let C := fun w i j => U w i * U w j * G 1 (x i-(w+y j))
  have hA (z : ι → V n) (i j : ι) : (∫ w, A z w i j) =
      mass n (4*h) *
        (G h ((x i-x j)-(y i-y j)) * G 1 (z i-z j)) := by
    dsimp only [A,U]
    rw [integral_mul_const, twins hh, mul_assoc,
      show x i-y i-(x j-y j) = x i-x j-(y i-y j) by abel]
  have hC (i j : ι) : (∫ w, C w i j) = mass n (4*h) *
      (mass n (timeP h) *
        baseK h (timeP h) (x i-x j) (y i-y j)) :=
    triple hh _ _ _ _
  have ht : 0 < timeP h := by unfold timeP; positivity
  have I (z : ι → V n) := qInt p (A z) (fun i j => by
    rw [hA]
    exact mul_pos (mp _ (by positivity)) (mul_pos (gp _ _) (gp _ _)))
  obtain ⟨ic,ec⟩ := qInt p C (fun i j => by
    rw [hC]
    exact mul_pos (mp _ (by positivity))
      (mul_pos (mp _ ht) (mul_pos (gp _ _) (gp _ _))))
  have hp (w : V n) : 2 * Q p (C w) ≤
      Q p (A x w) + Q p (A y w) := by
    have hc := cross (by norm_num : (0 : ℝ) < 1)
      x (fun i => w+y i)
      (fun i => p i * U w i) (fun i => p i * U w i)
    simpa only [Q,A,C,add_sub_add_left_eq_sub,
      mul_left_comm, mul_comm, mul_assoc] using hc
  have Hle : (∫ w, 2 * Q p (C w)) ≤ ∫ w, (Q p (A x w) + Q p (A y w)) :=
    integral_mono (ic.const_mul 2) ((I x).1.add (I y).1) hp
  rw [integral_const_mul, integral_add (I x).1 (I y).1,
    ec, (I x).2, (I y).2] at Hle
  simp_rw [hA,hC,qScale] at Hle
  rw [qScale]
  apply le_of_mul_le_mul_left _ (mp n (show 0 < 4*h by positivity))
  simp only [mul_add,mul_left_comm,mul_comm] at Hle ⊢
  exact Hle

def packet (d : ℝ) (x y w : V n) :=
  (G (d/2) (w-(x-y)) : ℂ) * phase ⟪x+y,w⟫

lemma packetWeight (d : ℝ) (x y w : V n) :
    H d x y w = (G (ell d/2) (x-y) : ℂ) * packet d x y w := by
  unfold H packet
  rw [mul_assoc]

def joined (d t : ℝ) (x y z r w : V n) :=
  packet d x y w * conj (packet d z r w) *
    (insertK (d-t) (w-(x-y)) (w-(z-r)) : ℂ)

def major (d t : ℝ) (p q : V n) :=
  mass n t * G ((2*d-t)/4) (p-q) * G (1/(4*t)) (p+q)

lemma insertedSquare (d t : ℝ) (u v w : V n) :
    G (d/2) (w-u) * G (d/2) (w-v) * insertK (d-t) (w-u) (w-v) =
      G ((2*d-t)/4) (u-v) * G t (w-mid u v) := by
  unfold G insertK mid
  simp only [← Real.exp_add]
  congr 1
  simp only [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right,
    inner_add_right, real_inner_smul_right, real_inner_comm]
  ring

lemma joinedInt (d : ℝ) {t : ℝ} (ht : 0 < t) (x y z r : V n) :
    (∫ w, joined d t x y z r w) =
      (major d t (x-z) (y-r) : ℂ) *
        phase ⟪(x-z)+(y-r),mid (x-y) (z-r)⟫ := by
  have E (w : V n) : joined d t x y z r w =
      (G ((2*d-t)/4) ((x-z)-(y-r)) : ℂ) *
        ((G t (w-mid (x-y) (z-r)) : ℂ) *
          phase ⟪(x-z)+(y-r),w⟫) := by
    unfold joined packet
    rw [map_mul, Complex.conj_ofReal, phaseConj,
      show x-z+(y-r) = x+y-(z+r) by abel, inner_sub_left,
      sub_eq_add_neg (⟪x+y,w⟫), phaseAdd,
      show x-z-(y-r) = x-y-(z-r) by abel]
    have e := congrArg Complex.ofReal (insertedSquare d t (x-y) (z-r) w)
    simp only [Complex.ofReal_mul] at e
    rw [← mul_assoc (G ((2*d-t)/4) (x-y-(z-r)) : ℂ), ← e]
    ring
  simp_rw [E]
  rw [integral_const_mul, wave ht]
  simp only [major,Complex.ofReal_mul]
  ring

set_option maxHeartbeats 1200000 in
theorem packetBound {d t : ℝ} (ht : 0 < t) (hd : t ≤ d)
    (x y : ι → V n) (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i) :
    (∫ w, ‖∑ i, (p i : ℂ) * packet d (x i) (y i) w‖^2) ≤
      Q p (fun i j => major d t (x i-x j) (y i-y j)) := by
  let K := fun i j => joined d t (x i) (y i) (x j) (y j)
  let L := fun i j (w : V n) => p i * p j * (K i j w).re
  have hm (u v : V n) : 0 < major d t u v :=
    mul_pos (mul_pos (mp _ ht) (gp _ _)) (gp _ _)
  have hi (i j : ι) : Integrable (K i j) := by
    apply Integrable.of_integral_ne_zero
    dsimp only [K]
    rw [joinedInt d ht]
    exact mul_ne_zero (Complex.ofReal_ne_zero.mpr (hm _ _).ne')
      (Complex.exp_ne_zero _)
  have hl (i j : ι) : Integrable (L i j) :=
    (hi i j).re.const_mul _
  have hu : Integrable (fun w => ∑ i, ∑ j, L i j w) :=
    integrable_finset_sum _ fun i _ =>
      integrable_finset_sum _ fun j _ => hl i j
  refine le_trans (integral_mono_of_nonneg
    (ae_of_all _ (fun w => sq_nonneg _)) hu (ae_of_all _ ?_)) ?_
  · intro w
    have h := complexInsertion (sub_nonneg.mpr hd)
      (fun i => w-(x i-y i))
      (fun i => (p i : ℂ) * packet d (x i) (y i) w)
    refine h.trans_eq ?_
    simp only [Complex.re_sum]
    refine Finset.sum_congr rfl fun i _ =>
      Finset.sum_congr rfl fun j _ => ?_
    dsimp only [L,K,joined]
    rw [map_mul, Complex.conj_ofReal]
    simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im]
    ring
  · rw [sumInt L hl]
    unfold Q
    refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
    dsimp only [L]
    rw [integral_const_mul]
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg (hp i) (hp j))
    have hr : (∫ w, (K i j w).re) = (∫ w, K i j w).re :=
      integral_re (hi i j)
    rw [hr]
    apply le_trans (Complex.re_le_norm _)
    dsimp only [K]
    rw [joinedInt d ht, norm_mul, phaseNorm, mul_one,
      Complex.norm_of_nonneg (hm _ _).le]

lemma expAM (u v : ℝ) :
    2 * Real.exp ((u+v)/2) ≤ Real.exp u + Real.exp v := by
  have e (w : ℝ) : Real.exp (w/2)^2 = Real.exp w := by
    rw [sq, ← Real.exp_add, add_halves]
  rw [add_div, Real.exp_add]
  nlinarith only [sq_nonneg (Real.exp (u/2) - Real.exp (v/2)), e u, e v]

theorem threeIff (d : ℝ) : 1 ≤ (d-1)/2 ↔ 3 ≤ d := by
  constructor <;> intro h <;> linarith

lemma schurKernel {d : ℝ} (hd : 3 ≤ d) (p q : V n) :
    2 * major d 1 p q ≤ G 1 (p-q) * (G 1 p + G 1 q) := by
  have he : major d 1 p q = G ((d-1)/2) (p-q) *
      Real.exp ((-(π*1)*‖p‖^2 + -(π*1)*‖q‖^2)/2) := by
    simp only [major,mass,div_one,Real.one_rpow,one_mul,G,
      ← Real.exp_add,norm_sub_sq_real,norm_add_sq_real]
    congr 1
    ring
  rw [he, mul_left_comm]
  exact mul_le_mul (decrease ((threeIff d).2 hd) _)
    (expAM _ _) (by positivity) (gp _ _).le

def packetEnergy (d : ℝ) (x y : ι → V n) (p : ι → ℝ) :=
  ∫ w, ‖∑ i, (p i : ℂ) * packet d (x i) (y i) w‖^2

def sides (h : ℝ) (x y : ι → V n) (p : ι → ℝ) :=
  Q p (fun i j => G h ((x i-x j)-(y i-y j)) * G 1 (x i-x j)) +
  Q p (fun i j => G h ((x i-x j)-(y i-y j)) * G 1 (y i-y j))

theorem schurPacket {d : ℝ} (hd : 3 ≤ d) (x y : ι → V n)
    (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i) :
    2 * packetEnergy d x y p ≤ sides 1 x y p := by
  apply le_trans (mul_le_mul_of_nonneg_left
    (packetBound (by norm_num : (0 : ℝ) < 1)
      (by linarith : 1 ≤ d) x y p hp)
    (by norm_num : (0 : ℝ) ≤ 2))
  simp only [sides,Q,Finset.mul_sum,← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
  rw [mul_left_comm, ← mul_add, ← mul_add]
  exact mul_le_mul_of_nonneg_left (schurKernel hd _ _)
    (mul_nonneg (hp i) (hp j))

theorem improvedPacket {d : ℝ} (hd : cutoff ≤ d) (x y : ι → V n)
    (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i) :
    2 * packetEnergy d x y p ≤ sides (width (ell d)) x y p := by
  obtain ⟨_,_,_,_,hh,ht,htd,hD,_,_⟩ := threshold hd
  refine le_trans (mul_le_mul_of_nonneg_left
    (packetBound ht htd x y p hp) (by norm_num : (0 : ℝ) ≤ 2)) ?_
  refine le_trans ?_ (inverseQ hh x y p)
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  unfold Q
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (hp i) (hp j))
  dsimp only
  unfold major baseK
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right
      (decrease (by linarith only [hD]) _) (gp _ _).le)
    (mp _ ht).le

theorem midpointIdentity (l h : ℝ) (x y z : V n) :
    G (l/2) (x-y) * G (l/2) (x-z) * G h (y-z) =
      G (h+l/4) (y-z) * G l (x-mid y z) := by
  unfold G mid
  simp only [← Real.exp_add]
  congr 1
  simp only [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right,
    inner_add_right, real_inner_smul_right, real_inner_comm]
  ring

lemma fourSquares (x z y r : V n) :
    (‖x-y‖^2 + ‖x-r‖^2 + (‖z-y‖^2 + ‖z-r‖^2))/4 =
      ‖mid x z - mid y r‖^2 + (‖x-z‖^2 + ‖y-r‖^2)/4 := by
  simp only [mid, ← real_inner_self_eq_norm_sq, inner_sub_left,
    inner_sub_right, inner_add_right,
    real_inner_smul_right, real_inner_comm]
  ring

lemma fourAM (u v w z : ℝ) :
    4 * Real.exp ((u+v+(w+z))/4) ≤
      Real.exp u + Real.exp v + (Real.exp w + Real.exp z) := by
  have h := expAM ((u+v)/2) ((w+z)/2)
  rw [show ((u+v)/2+(w+z)/2)/2 = (u+v+(w+z))/4 by ring] at h
  linarith only [h,expAM u v,expAM w z]

theorem midpointKernel {k s : ℝ} (hk : 1+s/4 ≤ k) (x z y r : V n) :
    4 * (G k (x-z) * G k (y-r) * G s (mid x z - mid y r)) ≤
      G 1 (x-z) * G 1 (y-r) *
        (G s (x-y) + G s (x-r) + (G s (z-y) + G s (z-r))) := by
  let E := fun u : V n => -(π*s)*‖u‖^2
  have he : G (1+s/4) (x-z) * G (1+s/4) (y-r) *
      G s (mid x z - mid y r) =
      G 1 (x-z) * G 1 (y-r) *
        Real.exp ((E (x-y)+E (x-r)+(E (z-y)+E (z-r)))/4) := by
    simp only [G,E,← Real.exp_add]
    congr 1
    nlinarith only [congrArg (fun t : ℝ => π*s*t) (fourSquares x z y r)]
  have h := mul_le_mul_of_nonneg_right
    (mul_le_mul (decrease hk (x-z)) (decrease hk (y-r))
      (gp _ _).le (gp _ _).le)
    (gp s (mid x z-mid y r)).le
  rw [he] at h
  refine le_trans (mul_le_mul_of_nonneg_left h
    (by norm_num : (0 : ℝ) ≤ 4)) ?_
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (fourAM _ _ _ _)
    (mul_pos (gp _ _) (gp _ _)).le

def energy (s : ℝ) (x : ι → V n) (p : ι → ℝ) :=
  Q p (fun i j => G s (x i-x j))

def midEnergy (k s : ℝ) (x : ι → V n) (p : ι → ℝ) :=
  energy s (fun ij : ι × ι => mid (x ij.1) (x ij.2))
    (fun ij => p ij.1 * p ij.2 * G k (x ij.1-x ij.2))

set_option maxHeartbeats 1500000 in
theorem midpointFinite {k s M : ℝ} (hk : 1+s/4 ≤ k)
    (x : ι → V n) (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i) (hM : 0 ≤ M)
    (row : ∀ i, ∑ j, p j * G 1 (x i-x j) ≤ M) :
    midEnergy k s x p ≤ M^2 * energy s x p := by
  let W := fun i j => p i * p j * G 1 (x i-x j)
  let K := fun i j => G s (x i-x j)
  have hw (i j : ι) : W i j = W j i := by
    dsimp only [W]
    rw [flipG,mul_comm (p i)]
  have hs (i : ι) : ∑ j, W i j ≤ p i*M := by
    simpa only [W,mul_assoc,Finset.mul_sum] using
      mul_le_mul_of_nonneg_left (row i) (hp i)
  have hsum (f : ι → ℝ) : (∑ i, ∑ j, W i j * (f i + f j)) =
      2 * ∑ i, (∑ j, W i j) * f i := by
    have e : (∑ i, ∑ j, W i j * f j) = ∑ i, ∑ j, W i j * f i := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun i _ =>
        Finset.sum_congr rfl fun j _ => by rw [hw]
    simp only [mul_add,Finset.sum_add_distrib,Finset.sum_mul,e,two_mul]
  let S := fun i => ∑ j, (∑ r, W j r) * K i j
  have aux (i j : ι) : (∑ y, ∑ r, W y r *
      (K i y + K i r + (K j y + K j r))) = 2 * (S i + S j) := by
    have hi := hsum (K i)
    have hj := hsum (K j)
    dsimp only [S]
    simp only [mul_add,Finset.sum_add_distrib] at hi hj ⊢
    linarith only [hi,hj]
  have h4 : 4 * midEnergy k s x p ≤
      ∑ i, ∑ j, W i j * (∑ y, ∑ r, W y r *
        (K i y + K i r + (K j y + K j r))) := by
    simp only [midEnergy,energy,Q,Fintype.sum_prod_type,Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
      Finset.sum_le_sum fun y _ => Finset.sum_le_sum fun r _ => ?_
    have e := mul_le_mul_of_nonneg_left
      (midpointKernel hk (x i) (x j) (x y) (x r))
      (mul_nonneg (mul_nonneg (hp i) (hp j)) (mul_nonneg (hp y) (hp r)))
    dsimp only [W,K]
    nlinarith only [e]
  simp_rw [aux, mul_left_comm (W _ _) 2, ← Finset.mul_sum, hsum] at h4
  have bound : (∑ i, (∑ j, W i j) * S i) ≤ M^2 * energy s x p := by
    simp only [S,energy,Q,Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
    have hn : 0 ≤ ∑ r, W j r := Finset.sum_nonneg fun r _ =>
      mul_nonneg (mul_nonneg (hp j) (hp r)) (gp _ _).le
    have h := mul_le_mul_of_nonneg_right
      (mul_le_mul (hs i) (hs j) hn (mul_nonneg (hp i) hM))
      (gp s (x i-x j)).le
    dsimp only [K]
    nlinarith only [h]
  linarith only [h4,bound]

theorem broadEnergy {s : ℝ} (hs : 0 < s) (hs' : s ≤ 1)
    (x : ι → V n) (p : ι → ℝ) :
    energy s x p ≤ mass n s * energy 1 x p := by
  rcases hs'.eq_or_lt with h | h
  · subst s
    simp [mass]
  have hden : 0 < 1-s := sub_pos.mpr h
  let c := s/(1-s)
  have hc : 0 < c := div_pos hs hden
  have he : (c+1)*s = c := by
    dsimp only [c]
    field_simp; ring
  have hf : c*1/(c+1) = s :=
    (div_eq_iff (by positivity : c+1 ≠ 0)).2 (by nlinarith only [he])
  let K := fun (w : V n) i j => G c (w-0) * G 1 (x i-(w+x j))
  have hi (i j : ι) : (∫ w, K w i j) =
      mass n (c+1) * G s (x i-x j) := by
    have ha (w : V n) : G 1 (x i-(w+x j)) = G 1 (w-(x i-x j)) := by
      rw [flipG,show w+x j-x i = w-(x i-x j) by abel]
    dsimp only [K]
    simp_rw [ha]
    rw [overlap (by positivity),hf,flipG,sub_zero]
  obtain ⟨hk,eq⟩ := qInt p K (fun i j => by
    rw [hi]
    exact mul_pos (mp _ (by positivity)) (gp _ _))
  have hu : Integrable (fun w : V n => G c (w-0)) :=
    Integrable.of_integral_ne_zero (by
      rw [total hc]
      exact (mp n hc).ne')
  have hp (w : V n) : Q p (K w) ≤ G c (w-0) * energy 1 x p := by
    dsimp only [K]
    rw [qScale]
    apply mul_le_mul_of_nonneg_left _ (gp _ _).le
    have h₀ := cross (by norm_num : (0 : ℝ) < 1)
      x (fun i => w+x i) p p
    simp only [add_sub_add_left_eq_sub,Q] at h₀
    unfold energy Q
    linarith only [h₀]
  have hb := integral_mono hk (hu.mul_const (energy 1 x p)) hp
  rw [eq, integral_mul_const, total hc] at hb
  simp_rw [hi,qScale] at hb
  have hm : mass n c = mass n (c+1)*mass n s := by
    rw [← massMul n (by positivity) hs,he]
  rw [hm,mul_assoc] at hb
  exact le_of_mul_le_mul_left hb (mp _ (by positivity))

theorem midpointBound {k s M : ℝ} (hs : 0 < s) (hs' : s ≤ 1)
    (hk : 1+s/4 ≤ k)
    (x : ι → V n) (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i) (hM : 0 ≤ M)
    (row : ∀ i, ∑ j, p j * G 1 (x i-x j) ≤ M) :
    midEnergy k s x p ≤ mass n s * M^3 * ∑ i, p i := by
  have hu : energy 1 x p ≤ (∑ i, p i)*M := by
    unfold energy Q
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun i _ => ?_
    simpa only [Finset.mul_sum,mul_assoc] using
      mul_le_mul_of_nonneg_left (row i) (hp i)
  refine (midpointFinite hk x p hp hM row).trans ?_
  have h := (broadEnergy hs hs' x p).trans
    (mul_le_mul_of_nonneg_left hu (mp _ hs).le)
  exact (mul_le_mul_of_nonneg_left h (sq_nonneg M)).trans_eq (by ring)

def dualG (s : ℝ) (v : V n) := G s v / mass n s

lemma overlapNorm {c e s : ℝ} (hc : 0 < c) (he : 0 < e) (hs : 0 < s)
    (h : (2*c+2*e)*s = 4*c*e) (x y : V n) :
    (∫ w, G (2*c) (w-x) / mass n c * (G (2*e) (w-y) / mass n e)) =
      mass n 4 * dualG s (x-y) := by
  have ht : 0 < 2*c+2*e := by positivity
  have heq : 2*c*(2*e)/(2*c+2*e) = s :=
    (div_eq_iff ht.ne').2 (by nlinarith only [h])
  have hm : mass n (2*c+2*e)*mass n s =
      mass n 4 * mass n c * mass n e := by
    rw [← massMul _ ht hs,h,massMul _ (by positivity) he,
      massMul _ (by norm_num) hc]
  simp_rw [div_mul_div_comm]
  rw [integral_div,overlap ht,heq]
  unfold dualG
  have h₁ := mp n hc
  have h₂ := mp n he
  have h₃ := mp n hs
  have hm' := congrArg (fun t : ℝ => t * G s (x-y)) hm
  field_simp [h₁.ne', h₂.ne', h₃.ne']
  rw [show 2 * (c + e) = 2 * c + 2 * e by ring]
  dsimp only at hm'
  linear_combination hm'

set_option maxHeartbeats 1500000 in
theorem midpointCS {l r : ℝ} (hl : 0 < l) (hr : 0 < r)
    (h : 1+1/r = 2/l)
    (x : ι → V n) (y : κ → V n) (p : ι → ℝ) (q : κ → ℝ) :
    2 * (∑ i, ∑ j, p i * q j * dualG l (x i-y j)) ≤
      energy 1 x p + Q q (fun i j => dualG r (y i-y j)) := by
  let z := Sum.elim x y
  let c := Sum.elim (fun _ : ι => (1 : ℝ)) (fun _ : κ => r)
  let s := Sum.elim
    (fun _ : ι => Sum.elim (fun _ : ι => (1 : ℝ)) (fun _ : κ => l))
    (fun _ : κ => Sum.elim (fun _ : ι => l) (fun _ : κ => r))
  let U := fun (w : V n) i => G (2*c i) (w-z i) / mass n (c i)
  have hc (i : ι ⊕ κ) : 0 < c i := by cases i <;> simp [c,hr]
  have hs (i j : ι ⊕ κ) : 0 < s i j := by
    cases i <;> cases j <;> simp [s,hl,hr]
  have he (i j : ι ⊕ κ) : (∫ w, U w i * U w j) =
      mass n 4 * dualG (s i j) (z i-z j) := by
    apply overlapNorm (hc i) (hc j) (hs i j)
    have ha := h
    field_simp at ha
    cases i <;> cases j
    · dsimp only [c, s, Sum.elim_inl]; norm_num
    · dsimp only [c, s, Sum.elim_inl, Sum.elim_inr]; nlinarith only [ha]
    · dsimp only [c, s, Sum.elim_inl, Sum.elim_inr]; nlinarith only [ha]
    · dsimp only [c, s, Sum.elim_inr]; ring
  let v := Sum.elim p (fun j => -q j)
  have hq := (qInt v (fun w i j => U w i * U w j) (fun i j => by
    rw [he]
    exact mul_pos (mp _ (by norm_num)) (div_pos (gp _ _) (mp _ (hs i j))))).2
  simp_rw [he,qScale] at hq
  have hn : 0 ≤ Q v (fun i j => dualG (s i j) (z i-z j)) := by
    apply nonneg_of_mul_nonneg_right _ (mp n (show (0 : ℝ) < 4 by norm_num))
    rw [← hq]
    apply integral_nonneg
    intro w
    change 0 ≤ ∑ i, ∑ j, v i * v j * (U w i * U w j)
    simpa only [Fintype.sum_mul_sum,mul_assoc,mul_left_comm,mul_comm] using
      mul_self_nonneg (∑ i, v i * U w i)
  have heq : (∑ j, ∑ i, q j * p i * dualG l (y j-x i)) =
      ∑ i, ∑ j, p i * q j * dualG l (x i-y j) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ =>
      Finset.sum_congr rfl fun j _ => ?_
    unfold dualG
    rw [flipG,mul_comm (q j)]
  have h1 (u : V n) : dualG 1 u = G 1 u := by simp [dualG,mass]
  simp [Q,Fintype.sum_sum_type,Finset.sum_add_distrib,
    Finset.sum_neg_distrib,neg_mul,mul_neg,v,z,s,h1] at hn
  unfold energy Q
  linarith only [hn,heq]

end PaperALosslessPacket
