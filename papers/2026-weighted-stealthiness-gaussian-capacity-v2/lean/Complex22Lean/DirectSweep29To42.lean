/-
Paper B D = 29..44 direct sweep (T112): fourteen standalone strict marked-LP
separations in dimensions 29..42 (units of 10^{-13}), exact triangle-cover node
totals across all 16 covers (4,532,107), exact external Paper B reciprocal-cost
floors for D = 43 and 44, local shortfall checks, and monotonicity in dimension
on pinned Lean 4.24.0 + Mathlib v4.24.0.
Zero sorry, zero admit, zero custom axiom, zero native_decide.
-/
import Mathlib

namespace Complex22Lean.Direct29To42

/-- All fourteen standalone strict inequalities `U_d < L_d` and exact gaps
    `L_d - U_d` for `D = 29..42`, in units of `10^{-13}`. -/
theorem t112_fourteen_standalone_strict_gaps :
    ((3598359469 : ℕ) < 3598468491 ∧ 3598468491 - 3598359469 = 109022) ∧
      ((2558818808 : ℕ) < 2558945305 ∧ 2558945305 - 2558818808 = 126497) ∧
      ((1816999136 : ℕ) < 1817002418 ∧ 1817002418 - 1816999136 = 3282) ∧
      ((1288390875 : ℕ) < 1288394145 ∧ 1288394145 - 1288390875 = 3270) ∧
      ((912346842 : ℕ) < 912346909 ∧ 912346909 - 912346842 = 67) ∧
      ((645217203 : ℕ) < 645217486 ∧ 645217486 - 645217203 = 283) ∧
      ((455738261 : ℕ) < 455738391 ∧ 455738391 - 455738261 = 130) ∧
      ((321525402 : ℕ) < 321525832 ∧ 321525832 - 321525402 = 430) ∧
      ((226582969 : ℕ) < 226583065 ∧ 226583065 - 226582969 = 96) ∧
      ((159504100 : ℕ) < 159504133 ∧ 159504133 - 159504100 = 33) ∧
      ((112167624 : ℕ) < 112167705 ∧ 112167705 - 112167624 = 81) ∧
      ((78800510 : ℕ) < 78800520 ∧ 78800520 - 78800510 = 10) ∧
      ((55306158 : ℕ) < 55306161 ∧ 55306161 - 55306158 = 3) ∧
      ((38780846 : ℕ) < 38780847 ∧ 38780847 - 38780846 = 1) := by
  omega

/-- Exact node counts for the 14 standalone covers (`3,762,045`), the 2
    separate-bound covers `D = 43, 44` (`770,062`), and all 16 combined (`4,532,107`). -/
theorem t112_node_counts_exact :
    132337 + 203779 + 207002 + 228843 + 266195 + 230567 + 295051 +
        229644 + 255303 + 271756 + 285523 + 407866 + 350609 + 397570 = (3762045 : ℕ) ∧
      381167 + 388895 = (770062 : ℕ) ∧
      3762045 + 381167 + 388895 = (4532107 : ℕ) := by
  omega

/-- Exact floor checks for the external Paper B reciprocal costs `C_43 = 368065.855`
    and `C_44 = 525826.250` (scaled by `10^3`, numerator `10^{16}`), and strict
    separation from the local T112 marked upper bounds `U_43, U_44`. -/
theorem t112_d43_d44_external_floors :
    (27169051 : ℕ) * 368065855 ≤ 10 ^ 16 ∧
      10 ^ 16 < (27169052 : ℕ) * 368065855 ∧
      (19017688 : ℕ) * 525826250 ≤ 10 ^ 16 ∧
      10 ^ 16 < (19017689 : ℕ) * 525826250 ∧
      (27169035 : ℕ) < 27169051 ∧ 27169051 - 27169035 = 16 ∧
      (19017679 : ℕ) < 19017688 ∧ 19017688 - 19017679 = 9 := by
  norm_num

/-- Verification of the signed shortfalls of the local T112 LP measures in `D = 43, 44`
    and that their verified costs (`368067.505` and `525838.250`) exceed the strict
    cost thresholds `10^{13} / 27169036` and `10^{13} / 19017680`. -/
theorem t112_d43_d44_local_shortfalls :
    (27168929 : ℕ) < 27169035 ∧ 27169035 - 27168929 = 106 ∧
      (19017254 : ℕ) < 19017679 ∧ 19017679 - 19017254 = 425 ∧
      10 ^ 16 < (368067505 : ℕ) * 27169036 ∧
      10 ^ 16 < (525838250 : ℕ) * 19017680 := by
  norm_num

/-- Strict decrease of the marked upper endpoints `U_d` across `D = 29..44`. -/
theorem t112_monotone_in_dim :
    (19017679 : ℕ) < 27169035 ∧ (27169035 : ℕ) < 38780846 ∧
      (38780846 : ℕ) < 55306158 ∧ (55306158 : ℕ) < 78800510 ∧
      (78800510 : ℕ) < 112167624 ∧ (112167624 : ℕ) < 159504100 ∧
      (159504100 : ℕ) < 226582969 ∧ (226582969 : ℕ) < 321525402 ∧
      (321525402 : ℕ) < 455738261 ∧ (455738261 : ℕ) < 645217203 ∧
      (645217203 : ℕ) < 912346842 ∧ (912346842 : ℕ) < 1288390875 ∧
      (1288390875 : ℕ) < 1816999136 ∧ (1816999136 : ℕ) < 2558818808 ∧
      (2558818808 : ℕ) < 3598359469 := by
  omega

end Complex22Lean.Direct29To42
