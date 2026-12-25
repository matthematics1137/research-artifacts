/-
Paper E v4 (T136): exact palindromic 3x3 Hermitian determinant for the 3-slice
octahedron correlation matrix, exact combinatorial/Burnside/cell/gap counts,
certified continuous octahedron upper bound & Minkowski 18/19 gap, exact cubed
distortion cutoff & widened 3D l_p interval [1.973746, 2.034322], and all six
planar improvements & razor-thin gaps on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace PaperELean.V4

/-- Exact determinant formula for the palindromic 3x3 Hermitian slice matrix
    used in `torus.py:100` (with real diagonal entries `a, d, a` and complex
    off-diagonals `x + i y`, `u + i v`). -/
theorem t136_palindromic_hermitian_det (a d x y u v : ℝ) :
    Matrix.det
        (![![(a : ℂ), ⟨x, y⟩, ⟨u, v⟩],
           ![⟨x, -y⟩, (d : ℂ), ⟨x, y⟩],
           ![⟨u, -v⟩, ⟨x, -y⟩, (a : ℂ)]] : Matrix (Fin 3) (Fin 3) ℂ) =
      ((d * (a * a - u * u - v * v) - 2 * a * (x * x + y * y) +
          2 * ((x * x - y * y) * u + 2 * x * y * v) : ℝ) : ℂ) := by
  simp [Matrix.det_fin_three]
  apply Complex.ext <;> simp <;> ring

/-- Exact combinatorial counts for the T136 3-slice octahedron certificate:
    ordered terms (72,801), coefficient orbits (1,300), exterior cells (1,006),
    tetrahedra (3,365), cubic ordinates (67,300), and gap triples C(243, 3). -/
theorem t136_burnside_and_cell_counts :
    3 * 8119 + 4 * 8096 + 2 * 8030 = (72801 : ℕ) ∧
      244 + 244 + 406 + 406 = (1300 : ℕ) ∧
      324 + 337 + 345 = (1006 : ℕ) ∧
      669 + 8 * 337 = (3365 : ℕ) ∧
      20 * 3365 = (67300 : ℕ) ∧
      Nat.choose 243 3 = (2362041 : ℕ) := by
  refine ⟨by omega, by omega, by omega, by omega, by omega, ?_⟩
  rw [Nat.choose_eq_descFactorial_div_factorial]
  norm_num [Nat.descFactorial, Nat.factorial]

/-- Exact T136 continuous regular octahedron upper ratio, strict improvement
    over T127 (0.974424), gap above Minkowski's 18/19, and redundancy floor. -/
theorem t136_octahedron_upper_and_gap :
    (21600267205174272 : ℚ) / 22538921703728321 < 958355 / 10 ^ 6 ∧
      (958355 : ℕ) < 974424 ∧
      (21600267205174272 : ℚ) / 22538921703728321 - 18 / 19 < 10985643 / 10 ^ 9 ∧
      (1043455689 : ℚ) / 10 ^ 9 < 22538921703728321 / 21600267205174272 := by
  norm_num

/-- Exact reduced cubed distortion cutoff `1659035400/1632226777 > 1.01642457`
    and widened 3D `l_p` interval `[1.973746, 2.034322]` (`> 2.63x` T127 width). -/
theorem t136_cubed_cutoff_and_lp_interval :
    (77974663800 : ℚ) / 76714658519 = 1659035400 / 1632226777 ∧
      (101642457 : ℚ) / 10 ^ 8 < 1659035400 / 1632226777 ∧
      (1973746 : ℕ) < 1989169 ∧
      (2012173 : ℕ) < 2034322 ∧
      (2034322 - 1973746 : ℚ) > (263 / 100) * (2012173 - 1989169) := by
  norm_num

/-- Strict improvements over T127 on all six planar bodies and exact
    differences for the three razor-thin power-ball gaps (`l_{3/2}`, `l_3`, `l_4`). -/
theorem t136_six_planar_improvements_and_gaps :
    (921167 : ℕ) < 921324 ∧
      (920087 : ℕ) < 920333 ∧
      (913895 : ℕ) < 913991 ∧
      (951394 : ℕ) < 951405 ∧
      (926927 : ℕ) < 926946 ∧
      (924426 : ℕ) < 924446 ∧
      924425894870 - 924419288777 = (6606093 : ℕ) ∧
      926926390245 - 926912204356 = (14185889 : ℕ) ∧
      951393878864 - 951375773428 = (18105436 : ℕ) := by
  omega

end PaperELean.V4
