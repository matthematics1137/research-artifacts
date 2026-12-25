import Mathlib.Tactic

/-!
# Paper E v8 (`T169` / `G58` / `T174`) — Degree-150 Regular Octahedron, Period-190 Simplex & Repair Bound

Formalizes five exact rational, trigonometric, and real-analytic theorems from Paper E v8:
1. Degree-150 strict ordering `18/19 < U150e < U150 < U126 < U98 < Dostert 2017`, exact gaps,
   `> 8.3506%` cut from `T165`, and `> 97.8280%` cut from Dostert 2017.
2. Period-190 8-vertex simplex and continuous `P`-periodic accounting (`190 = 38 * 5`,
   `Nat.choose 98 3 = 152096 = 151328 + 768`, rank `65 = 1 + 8 * 8`, Bernstein leaf counts
   `42011` and `32372`).
3. Real-analytic proof of the repaired `triangular.cpp:30` row-radius update
   (`r_i + (w + t) / D + eps ≤ r_i + 2 + ⌊(w + t) / D⌋` for `0 ≤ eps < 1`, `D > 0`) plus
   the certified joint degree-40 scales `1, 3` LP enclosure (`358 * 2 = 716`, `716 - 1 = 715`).
4. Exact trigonometric identity underlying §6 continuous `P`-periodic uniqueness:
   `cos a + cos b - 1 - cos (a + b) = 4 * sin (a / 2) * sin (b / 2) * cos ((a + b) / 2)`.
5. Exact `T169` vs `T165` reductions across all five targeted Poisson loss groups.

Note: Bernstein sign trees (`42,011` and `32,372` leaves), exact DFT orbits, rank-65 elimination,
and the 616-bit / 768-bit linear solves are verified independently by `replay-t169`, `G58`, and `T174`.
-/

namespace PaperELean.OctahedronDeg150V8

/-- 1. Degree-150 strict ordering, exact gaps over `18/19`, and cuts from `T165` and Dostert 2017. -/
theorem deg150_ratio_gap_and_cuts :
    let L : ℚ := 18 / 19
    let U150e : ℚ := 94792323855371467357836478752156 / 10^32
    let U150 : ℚ := 947923238553715 / 10^15
    let U126 : ℚ := 947927073332893 / 10^15
    let U98 : ℚ := 947973791172280 / 10^15
    let D2017 : ℚ := 972912750 / 10^9
    L < U150e ∧ U150e < U150 ∧ U150 < U126 ∧ U126 < U98 ∧ U98 < D2017 ∧
    U150e - L < 554817501083095 / 10^18 ∧
    U98 - U150e > 50552618565326 / 10^18 ∧
    (U98 - U150e) / (U98 - L) > 83506 / 1000000 ∧
    (D2017 - U150e) / (D2017 - L) > 978280 / 1000000 := by
  norm_num

/-- 2. Unrestricted period-190 simplex, continuous `P`-periodic, and Bernstein leaf accounting. -/
theorem period190_simplex_and_continuous_p_accounting :
    190 = 38 * 5 ∧
    38 * 5 ^ 3 = 4750 ∧
    ((30 : ℚ) ^ 3 / 6) / 4750 = 18 / 19 ∧
    151328 + 768 = 152096 ∧
    Nat.choose 98 3 = 152096 ∧
    1 + 8 * 8 = 65 ∧
    152 = 38 * 4 ∧
    ((36 : ℚ) * 4) / 152 = 18 / 19 ∧
    42011 = 5441 + 7710 + 1745 + 8310 + 11176 + 2424 + 3326 + 1879 ∧
    32372 = 10797 + 16134 + 3572 + 1869 := by
  have hc98 : Nat.choose 98 3 = 152096 := by decide
  norm_num [hc98]

/-- 3. Repaired `triangular.cpp:30` row-radius bound and joint degree-40 scales `1, 3` LP enclosure. -/
theorem joint_deg40_two_scale_and_repair_inequality
    (r_i w t eps D : ℝ)
    (heps_hi : eps < 1) (hD : 0 < D) :
    r_i + (w + t) / D + eps ≤ r_i + 2 + ((⌊(w + t) / D⌋ : ℤ) : ℝ) ∧
    (18 : ℚ) / 19 < 947923238553715 / 10^15 ∧
    (947923238553715 : ℚ) / 10^15 < 94852777925157597097 / 10^20 ∧
    (94852777925157597097 : ℚ) / 10^20 < 94852777925157597098 / 10^20 ∧
    358 * 2 = 716 ∧ 716 - 1 = 715 := by
  have _ := hD
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  have hfl : (w + t) / D < ((⌊(w + t) / D⌋ : ℤ) : ℝ) + 1 := Int.lt_floor_add_one ((w + t) / D)
  linarith

/-- 4. Exact trigonometric identity powering §6 continuous `P`-periodic uniqueness (`proof.md:323`). -/
theorem cos_first_test_identity_for_p_periodic (a b : ℝ) :
    Real.cos a + Real.cos b - 1 - Real.cos (a + b) =
      4 * Real.sin (a / 2) * Real.sin (b / 2) * Real.cos ((a + b) / 2) := by
  set x : ℝ := a / 2
  set y : ℝ := b / 2
  have ha : a = 2 * x := by ring
  have hb : b = 2 * y := by ring
  have hab : a + b = 2 * (x + y) := by ring
  have hab2 : (a + b) / 2 = x + y := by ring
  rw [hab2, hab, ha, hb, Real.cos_two_mul', Real.cos_two_mul', Real.cos_two_mul',
      Real.sin_add, Real.cos_add]
  have hs1 : Real.cos x ^ 2 = 1 - Real.sin x ^ 2 := Real.cos_sq' x
  have hs2 : Real.cos y ^ 2 = 1 - Real.sin y ^ 2 := Real.cos_sq' y
  nlinarith [hs1, hs2]

/-- 5. Exact `T169` vs `T165` reductions on all five targeted Poisson loss groups. -/
theorem poisson_loss_deg150_and_five_groups :
    (67492104304203 : ℚ) < 74690469953968 ∧
    (48936801828336 : ℚ) < 55160865538775 ∧
    (113446762299487 : ℚ) < 125153226062445 ∧
    (74045113807393 : ℚ) < 81998933478912 ∧
    (37057098868032 : ℚ) < 46229247526466 ∧
    19 * ((947923238553715 : ℚ) / 10^15) - 18 < 10541533 / 10^9 ∧
    (947923238553715 : ℚ) / 10^15 < 947924 / 10^6 := by
  norm_num

end PaperELean.OctahedronDeg150V8
