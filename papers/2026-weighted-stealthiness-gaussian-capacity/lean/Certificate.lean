import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

noncomputable section
namespace Complex22Check

/- Exact algebraic verification of the degree-3 2D radial Laguerre Fourier
   certificate Q3(v) = (7/4 + v)(v - 15/2)^2 >= 0 proving Delta_LP,2 <= 387287/420000
   and 4 * sqrt(Delta_LP,2) < 3.84107 < 4. -/

def ft3 (a : ℝ × ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ × ℝ :=
  (a.1 + 2 * a.2.1 + 8 * a.2.2.1 + 48 * a.2.2.2,
   -a.2.1 - 8 * a.2.2.1 - 72 * a.2.2.2,
   a.2.2.1 + 18 * a.2.2.2,
   -a.2.2.2)

def evalPoly (a : ℝ × ℝ × ℝ × ℝ) (x : ℝ) : ℝ :=
  a.1 + a.2.1 * x + a.2.2.1 * x ^ 2 + a.2.2.2 * x ^ 3

def L0 (_v : ℝ) : ℝ := 1
def L1 (v : ℝ) : ℝ := 1 - v
def L2 (v : ℝ) : ℝ := 1 - 2 * v + v ^ 2 / 2
def L3 (v : ℝ) : ℝ := 1 - 3 * v + 3 * v ^ 2 / 2 - v ^ 3 / 6

def Q3 (v : ℝ) : ℝ := (7 / 4 + v) * (v - 15 / 2) ^ 2
def P3 (u : ℝ) : ℝ := 1607 / 16 + 4 * u + (19 / 4) * u ^ 2 - u ^ 3

theorem ft3_involutive (a : ℝ × ℝ × ℝ × ℝ) : ft3 (ft3 a) = a := by
  rcases a with ⟨a0, a1, a2, a3⟩
  ext <;> simp [ft3] <;> ring

theorem ft3_laguerre_eigen (v : ℝ) :
    evalPoly (ft3 (1, 0, 0, 0)) v = L0 v ∧
    evalPoly (ft3 (1, -1, 0, 0)) v = -L1 v ∧
    evalPoly (ft3 (1, -2, 1 / 2, 0)) v = L2 v ∧
    evalPoly (ft3 (1, -3, 3 / 2, -1 / 6)) v = -L3 v := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [ft3, evalPoly, L0, L1, L2, L3] <;> ring

theorem Q3_eq_poly (v : ℝ) : Q3 v = evalPoly (1575 / 16, 30, -53 / 4, 1) v := by
  simp [Q3, evalPoly]
  ring

theorem Q3_nonneg {v : ℝ} (hv : 0 ≤ v) : 0 ≤ Q3 v := by
  unfold Q3
  have h1 : 0 ≤ 7 / 4 + v := by linarith
  have h2 : 0 ≤ (v - 15 / 2) ^ 2 := sq_nonneg _
  exact mul_nonneg h1 h2

theorem Q3_zero : Q3 0 = 1575 / 16 := by
  unfold Q3
  norm_num

theorem P3_zero : P3 0 = 1607 / 16 := by
  unfold P3
  norm_num

theorem Q3_ft_eq_P3 : ft3 (1575 / 16, 30, -53 / 4, 1) = (1607 / 16, 4, 19 / 4, -1) := by
  ext <;> simp [ft3] <;> norm_num

theorem P3_ft_eq_Q3 : ft3 (1607 / 16, 4, 19 / 4, -1) = (1575 / 16, 30, -53 / 4, 1) := by
  ext <;> simp [ft3] <;> norm_num

theorem P3_eq_poly (u : ℝ) : P3 u = evalPoly (1607 / 16, 4, 19 / 4, -1) u := by
  simp [P3, evalPoly]
  ring

theorem P3_neg_tail {u : ℝ} (hu : 723 / 100 ≤ u) : P3 u < 0 := by
  let t := u - 723 / 100
  have ht : 0 ≤ t := sub_nonneg.mpr hu
  have hrep : P3 u = -(69823 / 250000) - (841337 / 10000) * t - (847 / 50) * t ^ 2 - t ^ 3 := by
    have : u = 723 / 100 + t := by dsimp [t]; ring
    rw [this]
    unfold P3
    ring
  rw [hrep]
  have ht2 : 0 ≤ t ^ 2 := sq_nonneg t
  have ht3 : 0 ≤ t ^ 3 := pow_nonneg ht 3
  nlinarith

theorem delta_LP2_eq : ((723 / 100 : ℝ) / 8) * (P3 0 / Q3 0) = 387287 / 420000 := by
  rw [P3_zero, Q3_zero]
  norm_num

theorem delta_LP2_lt_one : (387287 / 420000 : ℝ) < 1 := by
  norm_num

theorem exponent_2D_lt_bound : 4 * Real.sqrt (387287 / 420000) < 384107 / 100000 := by
  have hs : Real.sqrt (387287 / 420000) < (384107 / 100000) / 4 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  linarith

theorem exponent_2D_strict_separation : 4 * Real.sqrt (387287 / 420000) < 4 := by
  linarith [exponent_2D_lt_bound]

/- Exact algebraic verification of the degree-5 2D radial Laguerre Fourier
   certificate Q5(v) = (16167/10000 + v)(v - 50815/10000)^2 (v - 166816/10000)^2 >= 0
   proving Delta_LP,2 <= 106288498240866566123/116354753998799083300
   and 4 * sqrt(Delta_LP,2) < 3.82307 (within 0.363% of A2 = sqrt(8*pi/sqrt(3))). -/

abbrev Vec6 := ℝ × ℝ × ℝ × ℝ × ℝ × ℝ

def ft5 (a : Vec6) : Vec6 :=
  let (a0, a1, a2, a3, a4, a5) := a
  (a0 + 2 * a1 + 8 * a2 + 48 * a3 + 384 * a4 + 3840 * a5,
   -a1 - 8 * a2 - 72 * a3 - 768 * a4 - 9600 * a5,
   a2 + 18 * a3 + 288 * a4 + 4800 * a5,
   -a3 - 32 * a4 - 800 * a5,
   a4 + 50 * a5,
   -a5)

def evalPoly5 (a : Vec6) (x : ℝ) : ℝ :=
  let (a0, a1, a2, a3, a4, a5) := a
  a0 + a1 * x + a2 * x ^ 2 + a3 * x ^ 3 + a4 * x ^ 4 + a5 * x ^ 5

def L4 (v : ℝ) : ℝ := 1 - 4 * v + 3 * v ^ 2 - (2 / 3) * v ^ 3 + (1 / 24) * v ^ 4
def L5 (v : ℝ) : ℝ := 1 - 5 * v + 5 * v ^ 2 - (5 / 3) * v ^ 3 + (5 / 24) * v ^ 4 - (1 / 120) * v ^ 5

def Q5 (v : ℝ) : ℝ :=
  (16167 / 10000 + v) * (v - 50815 / 10000) ^ 2 * (v - 166816 / 10000) ^ 2

def q5Coeffs : Vec6 :=
  (45378354059531642487 / 3906250000000000,
   38142067533802817 / 31250000000000,
   -2649800257070233 / 1000000000000,
   57279881487 / 100000000,
   -83819 / 2000,
   1)

def p5Coeffs : Vec6 :=
  (31643140697662565487 / 3906250000000000,
   41338663276255433 / 31250000000000,
   390642410589767 / 1000000000000,
   -3169481487 / 100000000,
   16181 / 2000,
   -1)

def P5 (u : ℝ) : ℝ := evalPoly5 p5Coeffs u

theorem ft5_involutive (a : Vec6) : ft5 (ft5 a) = a := by
  rcases a with ⟨a0, a1, a2, a3, a4, a5⟩
  ext <;> simp [ft5] <;> ring

theorem ft5_laguerre_eigen (v : ℝ) :
    evalPoly5 (ft5 (1, 0, 0, 0, 0, 0)) v = L0 v ∧
    evalPoly5 (ft5 (1, -1, 0, 0, 0, 0)) v = -L1 v ∧
    evalPoly5 (ft5 (1, -2, 1 / 2, 0, 0, 0)) v = L2 v ∧
    evalPoly5 (ft5 (1, -3, 3 / 2, -1 / 6, 0, 0)) v = -L3 v ∧
    evalPoly5 (ft5 (1, -4, 3, -2 / 3, 1 / 24, 0)) v = L4 v ∧
    evalPoly5 (ft5 (1, -5, 5, -5 / 3, 5 / 24, -1 / 120)) v = -L5 v := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [ft5, evalPoly5, L0, L1, L2, L3, L4, L5] <;> ring

theorem Q5_eq_poly (v : ℝ) : Q5 v = evalPoly5 q5Coeffs v := by
  unfold Q5 evalPoly5 q5Coeffs
  ring

theorem Q5_nonneg {v : ℝ} (hv : 0 ≤ v) : 0 ≤ Q5 v := by
  unfold Q5
  have h1 : 0 ≤ 16167 / 10000 + v := by linarith
  have h2 : 0 ≤ (v - 50815 / 10000) ^ 2 := sq_nonneg _
  have h3 : 0 ≤ (v - 166816 / 10000) ^ 2 := sq_nonneg _
  exact mul_nonneg (mul_nonneg h1 h2) h3

theorem Q5_zero : Q5 0 = 45378354059531642487 / 3906250000000000 := by
  unfold Q5
  norm_num

theorem P5_zero : P5 0 = 31643140697662565487 / 3906250000000000 := by
  unfold P5 evalPoly5 p5Coeffs
  norm_num

theorem Q5_ft_eq_P5 : ft5 q5Coeffs = p5Coeffs := by
  unfold q5Coeffs p5Coeffs ft5
  ext <;> norm_num

theorem P5_ft_eq_Q5 : ft5 p5Coeffs = q5Coeffs := by
  unfold q5Coeffs p5Coeffs ft5
  ext <;> norm_num

theorem P5_eq_poly (u : ℝ) : P5 u = evalPoly5 p5Coeffs u := rfl

theorem P5_neg_tail {u : ℝ} (hu : 1048 / 100 ≤ u) : P5 u < 0 := by
  let t := u - 1048 / 100
  have ht : 0 ≤ t := sub_nonneg.mpr hu
  have hrep : P5 u =
      -(426679028928592527 / 976562500000000)
      - (374947673952944591 / 15625000000000) * t
      - (6784571381723033 / 1000000000000) * t ^ 2
      - (79084505487 / 100000000) * t ^ 3
      - (88619 / 2000) * t ^ 4
      - t ^ 5 := by
    have hu_eq : u = 1048 / 100 + t := by dsimp [t]; ring
    rw [hu_eq]
    unfold P5 evalPoly5 p5Coeffs
    ring
  rw [hrep]
  have ht2 : 0 ≤ t ^ 2 := sq_nonneg t
  have ht3 : 0 ≤ t ^ 3 := pow_nonneg ht 3
  have ht4 : 0 ≤ t ^ 4 := pow_nonneg ht 4
  have ht5 : 0 ≤ t ^ 5 := pow_nonneg ht 5
  nlinarith

theorem delta5_LP2_eq :
    ((1048 / 100 : ℝ) / 8) * (P5 0 / Q5 0) = 106288498240866566123 / 116354753998799083300 := by
  rw [P5_zero, Q5_zero]
  norm_num

theorem delta5_LP2_lt_one :
    (106288498240866566123 / 116354753998799083300 : ℝ) < 1 := by
  norm_num

theorem exponent_2D_deg5_lt_bound :
    4 * Real.sqrt (106288498240866566123 / 116354753998799083300) < 382307 / 100000 := by
  have hs : Real.sqrt (106288498240866566123 / 116354753998799083300) < (382307 / 100000) / 4 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  linarith

theorem exponent_2D_deg5_strict_separation :
    4 * Real.sqrt (106288498240866566123 / 116354753998799083300) < 4 := by
  linarith [exponent_2D_deg5_lt_bound]

end Complex22Check
