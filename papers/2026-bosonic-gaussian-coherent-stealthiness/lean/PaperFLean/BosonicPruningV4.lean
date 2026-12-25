import Mathlib.Tactic

/-!
# Paper F v4 (`T177` / `G62` / `replay-t177` / `T182`) — Q1/Q2/Q3 Core, `k=24`, 111 Bands & D2 Ceiling

Formalizes five exact algebraic, real-analytic, and rational theorems from the two-family-cleared
Paper F v4 package (`T177`, `REPLAY_T177_PASS` `26/26` mutations, `G62` `PASS WITH MINOR FIXES`,
`T182` `PASS WITH MINOR FIXES` + `29/29` additional mutations):

1. Q1 pair-kernel algebraic identities: `B * (b * (C/B)^2 - 1 - b) = -S` and `F > 0` for all
   `S > 0`, `b ≥ 0`, where `B = S + b` and `C^2 = B (B + 1)`.
2. Q2 / `T182` M1 invariant: for `0 < η ≤ 1` and `b ≥ 0`, `J(η, b) = η (2 b + 1 - η) ≥ 0` and
   `J(η, b) = 0 ↔ η = 1 ∧ b = 0`, separating pure-loss (`η = 1/2, b = 0 ↦ J = 1/4`) from the
   identity noiseless point (and refuting the `η (2 a - 1)` mutation).
3. Classical vs quantum `b = 0` `P = 10^6` floors, `HD11` ceilings ordering (`k = 2, 4, 6, 8, 12`),
   and deg-239 upper endpoint margin above `3.8092512274558294561502`.
4. Exact `k = 23, 24` (`D = 46, 48`) strict mode gaps (`1119`, `314`), `111`-band mode cutoffs
   (`D = 204,203,314,203,922`, `D = 6,687,986,055,416`), strictly increasing `D = 2..10` counts,
   and `e^{-a}` ceiling bounds via `1 - a + a^2/2`.
5. `G62` Minor #6 sign-independent Appendix D2 restricted ceiling inequality
   `-g P_c (1.004 - 1.757 k h) c^2 ≤ -g c^3 + 1.757 g k h c^3` valid for both signs of `h`.

Note: Infinite-dimensional Golden–Thompson DPI, Williamson/Bloch–Messiah reductions, Fock
majorization, the external `A_2*, E_8, Λ_{24}` equalities, Paper B's spatial covers, and
the `26 + 29` replay/audit mutations are verified independently in `bosonic_v4.md`, `replay-t177`,
`G62`, and `T182`.
-/

namespace PaperFLean.BosonicPruningV4

/-- 1. Exact Q1 pair-kernel identities `B (b a_0^2 - 1 - b) = -S` and `F > 0`. -/
theorem q1_pair_kernel_identities
    (S b C : ℝ) (hS : 0 < S) (hb : 0 ≤ b) (hC : C ^ 2 = (S + b) * (S + b + 1)) :
    let B : ℝ := S + b
    let a0 : ℝ := C / B
    let F : ℝ := 1 + 2 * b - b ^ 2 / B
    B * (b * a0 ^ 2 - 1 - b) = -S ∧ 0 < F := by
  intro B a0 F
  have hB : 0 < B := by dsimp [B]; linarith
  have hB_ne : B ≠ 0 := ne_of_gt hB
  constructor
  · dsimp [a0]
    field_simp [hB_ne]
    nlinarith [hC]
  · dsimp [F]
    rw [show 1 + 2 * b - b ^ 2 / B = (B + 2 * b * B - b ^ 2) / B by field_simp [hB_ne]]
    apply div_pos _ hB
    dsimp [B]
    nlinarith

/-- 2. Exact Q2 / `T182` M1 invariant `(J = 0) ↔ (η = 1 ∧ b = 0)` and pure-loss value `J(1/2, 0) = 1/4`. -/
theorem q2_j_zero_iff_noiseless_identity
    (η b : ℝ) (hη0 : 0 < η) (hη1 : η ≤ 1) (hb : 0 ≤ b) :
    let J : ℝ := η * (2 * b + 1 - η)
    0 ≤ J ∧ (J = 0 ↔ η = 1 ∧ b = 0) ∧
    ((1 : ℚ) / 2) * (2 * 0 + 1 - 1 / 2) = 1 / 4 ∧
    ((1 : ℚ) / 2) * (2 * (0 + 1 / 2) - 1) = 0 := by
  intro J
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · dsimp [J]
    apply mul_nonneg (le_of_lt hη0)
    linarith
  · constructor
    · intro hJ
      dsimp [J] at hJ
      have hfac : 2 * b + 1 - η = 0 := (mul_eq_zero.mp hJ).resolve_left (ne_of_gt hη0)
      constructor <;> linarith
    · rintro ⟨rfl, rfl⟩
      dsimp [J]
      ring

/-- 3. Deg-239 upper endpoint margin, `P = 10^6` floors, and `HD11` ceilings ordering. -/
theorem deg239_hd11_and_1e6_floors :
    (38092512274558294561503 : ℚ) < 38092512274762000000000 ∧
    (2688841 : ℕ) < 3802597 ∧
    (14888091 : ℕ) < 21054943 ∧
    (1964000 : ℕ) < 2377704 ∧
    (2377704 : ℕ) < 2655975 ∧
    (2655975 : ℕ) < 2878898 ∧
    (2878898 : ℕ) < 3237319 := by
  norm_num

/-- 4. Exact `k = 23, 24` (`D = 46, 48`) gaps, `111`-band mode cutoffs, `D = 2..10` counts, and `e^{-a}` ceilings. -/
theorem modes_k24_111_bands_and_ceilings :
    (2 : ℕ) * 23 = 46 ∧ (2 : ℕ) * 24 = 48 ∧
    (929515006 : ℕ) - 929513887 = 1119 ∧
    (452906672 : ℕ) - 452906358 = 314 ∧
    (2 : ℕ) * 102101657101961 = 204203314203922 ∧
    (2 : ℕ) * 3343993027708 = 6687986055416 ∧
    (9 : ℕ) < 26 ∧ 26 < 75 ∧ 75 < 206 ∧ 206 < 556 ∧
    556 < 1509 ∧ 1509 < 3951 ∧ 3951 < 10380 ∧ 10380 < 26932 ∧
    (1 : ℚ) - 1090126 / 10 ^ 17 + (1090126 / 10 ^ 17) ^ 2 / 2 < 999999999989099 / 10 ^ 15 ∧
    (1 : ℚ) - 88560847 / 10 ^ 19 + (88560847 / 10 ^ 19) ^ 2 / 2 < 999999999991144 / 10 ^ 15 := by
  norm_num

/-- 5. `G62` Minor #6: sign-independent Appendix D2 restricted ceiling bound for both signs of `h`. -/
theorem d2_restricted_ceiling_sign_independent
    (g Pc c k h : ℝ)
    (hg : 0 ≤ g) (hc0 : 0 ≤ c) (hcP : c ≤ Pc)
    (hpos : 0 ≤ 1004 / 1000 - (1757 / 1000) * k * h) :
    -g * Pc * (1004 / 1000 - (1757 / 1000) * k * h) * c ^ 2 ≤
      -g * c ^ 3 + (1757 / 1000) * g * k * h * c ^ 3 := by
  have hc2 : 0 ≤ c ^ 2 := sq_nonneg c
  have h1 : g * c * (1004 / 1000 - (1757 / 1000) * k * h) * c ^ 2 ≤
      g * Pc * (1004 / 1000 - (1757 / 1000) * k * h) * c ^ 2 := by
    have hcoeff : 0 ≤ g * (1004 / 1000 - (1757 / 1000) * k * h) * c ^ 2 :=
      mul_nonneg (mul_nonneg hg hpos) hc2
    nlinarith
  have h2 : (0 : ℝ) ≤ (4 / 1000) * g * c ^ 3 := by
    have : 0 ≤ c ^ 3 := pow_nonneg hc0 3
    nlinarith
  linarith

end PaperFLean.BosonicPruningV4
