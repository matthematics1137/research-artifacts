import Mathlib.Tactic

/-!
# Paper D v6 (`T171` / `T173`) — Degree-239 Planar Converse, Regional Widths & 77 Floor Improvements

Formalizes five exact rational and algebraic theorems from the two-family-cleared
Paper D v6 certificate (`T171`, verified by `replay-t171`, `G57` `PASS WITH MINOR FIXES`,
and `T173` `PASS WITH MINOR FIXES`):
1. Unconditional planar converse degree-239 improvement chain (`deg 159 -> 199 -> 219 -> 239`),
   exact rational squared enclosure of `2 * a * P_239(0) / Q_239(0)` inside
   `(3.8092512274558294561501^2, 3.8092512274558294561503^2)`, direct `3 * c_*^4 = 64 * pi^2`
   enclosure of `c_*`, and `< 7.282e-17` gap above `c_*`.
2. Planar and Leech `P = 10^6` strict orderings across `T152`, `T171`, earlier restricted
   ceilings, open targets, and converse endpoints, plus all 7 fixed-power planar converse rows
   strictly beating `T152`.
3. Exact rational verification of the six regional Jensen cubed ceilings `local(D) < end^3`
   for `D ∈ {3, 4, 8, 12, 16, 24}` (`1.811895, 1.964000, 2.377704, 2.655975, 2.878898, 3.237319`).
4. Algebraic real-analysis theorem proving that optimal regional cube widths `h₁, h₂ > 0`
   (`bᵢ = 2 aᵢ hᵢ³`) strictly beat any uniform cube width `H > 0` whenever `h₁ ≠ h₂`.
5. Exact counts (`7 + 42 + 28 = 77`, `1589 + 1589 = 3178`, `519 + 510 = 1029`) and strict
   `HD11 < HD8 < T152` asymptotic upper-endpoint inequalities across all six dimensions.

Note: Exact polynomial ray sign certificates, analytic sheet bounds, and outward interval
quadratures are verified independently by `replay-t171`, `G57`, and `T173`.
-/

namespace PaperDLean.Deg239AndRegionalV6

/-- 1. Degree-239 strict improvement chain, exact squared rational enclosure, `c_*` bound, and `< 7.282e-17` gap. -/
theorem deg239_converse_chain_and_gap :
    let a : ℚ := 7255197456927240 / 10^15
    let P239 : ℚ := 931626115282800411168561595168
    let Q239 : ℚ := 931626115281563625479512484206
    let u239_lo : ℚ := 38092512274558294561501 / 10^22
    let u239_hi : ℚ := 38092512274558294561503 / 10^22
    let u219 : ℚ := 38092512274558331883853 / 10^22
    let u199 : ℚ := 38092512274558336159140 / 10^22
    let u159 : ℚ := 38092512274757653794 / 10^19
    let cmin_q : ℚ := 3809251227455829383335 / 10^21
    let cmax_q : ℚ := 3809251227455829383336 / 10^21
    let pi_lo : ℚ := 314159265358979323846264 / 10^23
    let pi_hi : ℚ := 314159265358979323846265 / 10^23
    u239_lo ^ 2 < 2 * a * P239 / Q239 ∧
    2 * a * P239 / Q239 < u239_hi ^ 2 ∧
    3 * cmin_q ^ 4 < 64 * pi_lo ^ 2 ∧
    64 * pi_hi ^ 2 < 3 * cmax_q ^ 4 ∧
    cmax_q < u239_lo ∧
    u239_hi - cmin_q < 7282 / 10^20 ∧
    u239_hi < u219 ∧ u219 < u199 ∧ u199 < u159 := by
  norm_num

/-- 2. Planar and Leech `P = 10^6` strict orderings and all 7 fixed-power planar converse rows vs `T152`. -/
theorem planar_and_leech_p1e6_v6_ordering :
    (3802579 : ℚ) / 10^6 < (380259638001 : ℚ) / 10^11 ∧
    (380259638001 : ℚ) / 10^11 < (380259703103 : ℚ) / 10^11 ∧
    (380259703103 : ℚ) / 10^11 < (3804752664 : ℚ) / 10^9 ∧
    (3804752664 : ℚ) / 10^9 < (3805 : ℚ) / 10^3 ∧
    (3805 : ℚ) / 10^3 < (3809250910018298591605 : ℚ) / 10^21 ∧
    (21051649 : ℚ) / 10^6 < (21054943 : ℚ) / 10^6 ∧
    (21054943 : ℚ) / 10^6 < (2105494376210 : ℚ) / 10^11 ∧
    (2105494376210 : ℚ) / 10^11 < (21137832 : ℚ) / 10^6 ∧
    (21137832 : ℚ) / 10^6 < (2115 : ℚ) / 10^2 ∧
    (2115 : ℚ) / 10^2 < (21369873889639 : ℚ) / 10^12 ∧
    (2631105699827617924929 : ℚ) / 10^21 < (2631105699841387961 : ℚ) / 10^18 ∧
    (3357373418201341584684 : ℚ) / 10^21 < (3357373418218912582 : ℚ) / 10^18 ∧
    (3547288485163763410101 : ℚ) / 10^21 < (3547288485182328338 : ℚ) / 10^18 ∧
    (3778201142539054483546 : ℚ) / 10^21 < (3778201142558827906 : ℚ) / 10^18 ∧
    (3806083972594086281381 : ℚ) / 10^21 < (3806083972614005630 : ℚ) / 10^18 ∧
    (3808933861255752233481 : ℚ) / 10^21 < (3808933861275686497 : ℚ) / 10^18 ∧
    (3809250910018298591605 : ℚ) / 10^21 < (3809250910038234515 : ℚ) / 10^18 := by
  norm_num

/-- 3. Exact rational verification of the six regional Jensen cubed ceilings `local(D) < end^3`. -/
private def regionalLocal (D : ℕ) : ℚ :=
  let d : ℚ := (D : ℚ) / 2
  let a : ℚ := (D : ℚ) * ((D : ℚ) - 1) / 36
  let c : ℚ := (3 * d - 1) / 12
  let b : ℚ := 2 * (D : ℚ) * (181393778809 / 10^11)
  let z : ℚ := (d + 2 / 3) / ((D : ℚ) + 2 / 3)
  let ratio : ℚ :=
    if D = 3 then
      ((2 / 5 : ℚ) / (3 * (314159265 / 10^8) / 32)) ^ 2
    else
      let r : ℚ := (Nat.choose D (D / 2) : ℚ) *
        ∏ i ∈ Finset.Icc 1 (D / 2), ((i : ℚ) / ((i : ℚ) + d - 1 / 3))
      r ^ 3
  (3 / (2 * (D : ℚ))) ^ 3 * b ^ 2 * ratio * (c + (a - c) * z)

theorem regional_jensen_cubed_ceilings :
    regionalLocal 3 < (1811895 / 10^6 : ℚ) ^ 3 ∧
    regionalLocal 4 < (1964000 / 10^6 : ℚ) ^ 3 ∧
    regionalLocal 8 < (2377704 / 10^6 : ℚ) ^ 3 ∧
    regionalLocal 12 < (2655975 / 10^6 : ℚ) ^ 3 ∧
    regionalLocal 16 < (2878898 / 10^6 : ℚ) ^ 3 ∧
    regionalLocal 24 < (3237319 / 10^6 : ℚ) ^ 3 := by
  simp only [regionalLocal]
  have hc4 : Nat.choose 4 2 = 6 := by decide
  have hc8 : Nat.choose 8 4 = 70 := by decide
  have hc12 : Nat.choose 12 6 = 924 := by decide
  have hc16 : Nat.choose 16 8 = 12870 := by decide
  have hc24 : Nat.choose 24 12 = 2704156 := by decide
  norm_num [Finset.prod_Icc_succ_top, hc4, hc8, hc12, hc16, hc24]

/-- 4. Regional optimal cube widths strictly beat any uniform cube width `H > 0` whenever `h₁ ≠ h₂`. -/
theorem regional_width_strictly_beats_uniform
    (w₁ w₂ a₁ a₂ b₁ b₂ h₁ h₂ H : ℝ)
    (hw₁ : 0 < w₁) (hw₂ : 0 < w₂)
    (ha₁ : 0 < a₁) (ha₂ : 0 < a₂)
    (hh₁ : 0 < h₁) (hh₂ : 0 < h₂) (hH : 0 < H)
    (hb₁ : b₁ = 2 * a₁ * h₁ ^ 3)
    (hb₂ : b₂ = 2 * a₂ * h₂ ^ 3) :
    3 * (w₁ * a₁ * h₁ ^ 2 + w₂ * a₂ * h₂ ^ 2) ≤
      w₁ * (a₁ * H ^ 2 + b₁ / H) + w₂ * (a₂ * H ^ 2 + b₂ / H) ∧
    (h₁ ≠ h₂ →
      3 * (w₁ * a₁ * h₁ ^ 2 + w₂ * a₂ * h₂ ^ 2) <
        w₁ * (a₁ * H ^ 2 + b₁ / H) + w₂ * (a₂ * H ^ 2 + b₂ / H)) := by
  have hterm : ∀ (a b h : ℝ), 0 < a → 0 < h → b = 2 * a * h ^ 3 →
      a * H ^ 2 + b / H - 3 * a * h ^ 2 = a * (H - h) ^ 2 * (H + 2 * h) / H := by
    intro a b h _ _ hb
    rw [hb]
    field_simp [ne_of_gt hH]
    ring
  have hdiff :
      w₁ * (a₁ * H ^ 2 + b₁ / H) + w₂ * (a₂ * H ^ 2 + b₂ / H) -
        3 * (w₁ * a₁ * h₁ ^ 2 + w₂ * a₂ * h₂ ^ 2) =
      w₁ * (a₁ * (H - h₁) ^ 2 * (H + 2 * h₁) / H) +
      w₂ * (a₂ * (H - h₂) ^ 2 * (H + 2 * h₂) / H) := by
    rw [← hterm a₁ b₁ h₁ ha₁ hh₁ hb₁, ← hterm a₂ b₂ h₂ ha₂ hh₂ hb₂]
    ring
  have ht1_nn : 0 ≤ w₁ * (a₁ * (H - h₁) ^ 2 * (H + 2 * h₁) / H) := by positivity
  have ht2_nn : 0 ≤ w₂ * (a₂ * (H - h₂) ^ 2 * (H + 2 * h₂) / H) := by positivity
  constructor
  · linarith
  · intro hne
    by_cases hH1 : H = h₁
    · have hH2 : H ≠ h₂ := fun heq => hne (hH1.symm.trans heq)
      have hsq : 0 < (H - h₂) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hH2)
      have ht2_pos : 0 < w₂ * (a₂ * (H - h₂) ^ 2 * (H + 2 * h₂) / H) := by positivity
      linarith
    · have hsq : 0 < (H - h₁) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hH1)
      have ht1_pos : 0 < w₁ * (a₁ * (H - h₁) ^ 2 * (H + 2 * h₁) / H) := by positivity
      linarith

/-- 5. Exact improvement tally, switch/leaf counts, and strict `HD11 < HD8 < T152` chain in all six dims. -/
theorem seventy_seven_v6_improvements_and_hd_chain :
    7 + 42 + 28 = 77 ∧
    1589 + 1589 = 3178 ∧
    519 + 510 = 1029 ∧
    (1811895 : ℚ) / 10^6 < (2648535999 : ℚ) / 10^9 ∧
    (2648535999 : ℚ) / 10^9 < (2852525024 : ℚ) / 10^9 ∧
    (1964000 : ℚ) / 10^6 < (2468494924 : ℚ) / 10^9 ∧
    (2468494924 : ℚ) / 10^9 < (2720467628 : ℚ) / 10^9 ∧
    (2377704 : ℚ) / 10^6 < (2559218592 : ℚ) / 10^9 ∧
    (2559218592 : ℚ) / 10^9 < (2901660258 : ℚ) / 10^9 ∧
    (2655975 : ℚ) / 10^6 < (2760872299 : ℚ) / 10^9 ∧
    (2760872299 : ℚ) / 10^9 < (3156008674 : ℚ) / 10^9 ∧
    (2878898 : ℚ) / 10^6 < (2950991797 : ℚ) / 10^9 ∧
    (2950991797 : ℚ) / 10^9 < (3386476839 : ℚ) / 10^9 ∧
    (3237319 : ℚ) / 10^6 < (3280753512 : ℚ) / 10^9 ∧
    (3280753512 : ℚ) / 10^9 < (3779089530 : ℚ) / 10^9 := by
  norm_num

end PaperDLean.Deg239AndRegionalV6
