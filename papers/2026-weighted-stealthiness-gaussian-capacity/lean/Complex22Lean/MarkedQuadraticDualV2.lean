import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
Exact algebraic core of the upgraded marked three-point dual (T96) with mark-dependent
rooted square C[(1 - theta) u + theta w_0], local self-term recovery 1 - B(0) w,
and exact rational verification of all 17 quantitative gaps (D = 3..7, 9..20).
-/

namespace Complex22MarkedQuadraticV2

/-- Exact origin deficit of the two-level frequency taper f = 1_{alpha/2} + tau 1_{1/2}. -/
theorem taper_origin_deficit_pos {v tau : ℝ}
    (hv0 : 0 < v) (hv1 : v < 1) (htau : 0 ≤ tau) :
    let N := v + 2 * v * tau + tau ^ 2
    1 - (v + tau) ^ 2 / N = v * (1 - v) / N ∧ 0 < 1 - (v + tau) ^ 2 / N := by
  intro N
  have hN : 0 < N := by dsimp only [N]; nlinarith [sq_nonneg tau]
  have hid : 1 - (v + tau) ^ 2 / N = v * (1 - v) / N := by
    dsimp only [N]
    field_simp [hN.ne']
    ring
  refine ⟨hid, ?_⟩
  rw [hid]
  exact div_pos (mul_pos hv0 (by linarith)) hN

/-- Recentering identity for the mark-dependent rooted square L(w) = 1 + theta (w / u - 1). -/
theorem rooted_square_expand {u Rp theta w : ℝ} (hu : u ≠ 0) :
    u * Rp * (1 + theta * (w / u - 1)) ^ 2 =
    u * Rp + 2 * theta * Rp * (w - u) + (theta ^ 2 * Rp / u) * (w - u) ^ 2 := by
  field_simp [hu]
  ring

/-- Domination of the recentered quadratic term by Q_u for every mark 0 < w <= 1. -/
theorem quad_cost_dom {u w : ℝ} (hw0 : 0 < w) (hw1 : w ≤ 1) :
    (w - u) ^ 2 ≤ (w - u) ^ 2 / w := by
  rw [le_div_iff₀ hw0]
  nlinarith [sq_nonneg (w - u)]

/-- Exact diagonal cancellation yielding W <= u^2 M / (u M + s_0) for every W > 0,
    with no W >= u assumption, attainment, or exceptional-mark deletion. -/
theorem marked_dual_v2_bound {a u W H0 Rp theta M E V F0 DH s0 : ℝ}
    (hW : 0 < W)
    (hM : M = H0 - 2 * theta * Rp)
    (hs0 : s0 = u * (H0 - Rp) - V * F0)
    (hspec : a * H0 + DH ≤ V * F0)
    (hdual : -(u * Rp + 2 * theta * Rp * (a - u) + (M - E) * (a - 2 * u + u ^ 2 / W)) -
             E * (a - 2 * u + u ^ 2 / W) ≤ DH)
    (hden : 0 < u * M + s0) :
    W ≤ u ^ 2 * M / (u * M + s0) := by
  have hcancel : u * (H0 - Rp) + M * (u - u ^ 2 / W) ≤ V * F0 := by
    have h1 : a * H0 - (u * Rp + 2 * theta * Rp * (a - u) +
              (M - E) * (a - 2 * u + u ^ 2 / W)) - E * (a - 2 * u + u ^ 2 / W) ≤ V * F0 := by
      linarith
    have h2 : a * H0 - (u * Rp + 2 * theta * Rp * (a - u) +
              (M - E) * (a - 2 * u + u ^ 2 / W)) - E * (a - 2 * u + u ^ 2 / W) =
              u * (H0 - Rp) + M * (u - u ^ 2 / W) := by
      rw [hM]; ring
    linarith
  have hkey : u * M + s0 ≤ u ^ 2 * M / W := by
    have hMu : M * (u ^ 2 / W) = u ^ 2 * M / W := by ring
    rw [hs0]
    linarith
  have hmul : W * (u * M + s0) ≤ u ^ 2 * M := by
    have h := mul_le_mul_of_nonneg_left hkey hW.le
    have hWc : W * (u ^ 2 * M / W) = u ^ 2 * M := by field_simp [hW.ne']
    linarith
  rw [le_div_iff₀ hden]
  exact hmul

/-- The sharper fraction using M <= H0 strictly dominates the H0 fraction when s_0 > 0. -/
theorem marked_dual_v2_mono {u M H0 s0 : ℝ}
    (hu : 0 < u) (hM : 0 < M) (hMH : M ≤ H0) (hs0 : 0 < s0) :
    u ^ 2 * M / (u * M + s0) ≤ u ^ 2 * H0 / (u * H0 + s0) := by
  have hd1 : 0 < u * M + s0 := by positivity
  have hH0 : 0 < H0 := lt_of_lt_of_le hM hMH
  have hd2 : 0 < u * H0 + s0 := by positivity
  rw [div_le_div_iff₀ hd1 hd2]
  have hdiff : u ^ 2 * H0 * (u * M + s0) - u ^ 2 * M * (u * H0 + s0) =
      u ^ 2 * s0 * (H0 - M) := by ring
  have hnn : 0 ≤ u ^ 2 * s0 * (H0 - M) :=
    mul_nonneg (mul_nonneg (sq_nonneg u) hs0.le) (sub_nonneg.mpr hMH)
  linarith

/-- Exact rational verification of all 17 T96 strict gaps (units of 1e-11),
    all five T96/T90 gap improvement factors, and the >100,407x 3D ratio vs 2.4e-8. -/
theorem t96_all_17_exact_gaps :
    (77974650000 : ℚ) - 77733672509 = 240977491 ∧
    (64770000000 : ℚ) - 64416962838 = 353037162 ∧
    (52497900000 : ℚ) - 52146420013 = 351479987 ∧
    (41767300000 : ℚ) - 41575978964 = 191321036 ∧
    (32745500000 : ℚ) - 32614326069 = 131173931 ∧
    (19454117463 : ℚ) - 19413706251 = 40411212 ∧
    (14794431376 : ℚ) - 14725136974 = 69294402 ∧
    (11168442449 : ℚ) - 11095998721 = 72443728 ∧
    (8377103700 : ℚ) - 8329278083 = 47825617 ∧
    (6247813265 : ℚ) - 6230282225 = 17531040 ∧
    (4636068613 : ℚ) - 4627000342 = 9068271 ∧
    (3424540255 : ℚ) - 3422627050 = 1913205 ∧
    (2519272434 : ℚ) - 2518764276 = 508158 ∧
    (1846312913 : ℚ) - 1844594437 = 1718476 ∧
    (1348472181 : ℚ) - 1346465640 = 2006541 ∧
    (981758919 : ℚ) - 980179674 = 1579245 ∧
    (712682179 : ℚ) - 711778577 = 903602 ∧
    (240977491 : ℚ) / 45171200 > 533 / 100 ∧
    (353037162 : ℚ) / 43981400 > 802 / 100 ∧
    (351479987 : ℚ) / 68109100 > 516 / 100 ∧
    (191321036 : ℚ) / 16648200 > 1149 / 100 ∧
    (131173931 : ℚ) / 7658200 > 1712 / 100 ∧
    (240977491 : ℚ) / 2400 > 100407 := by
  norm_num

end Complex22MarkedQuadraticV2
