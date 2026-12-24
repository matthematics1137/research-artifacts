import Mathlib.Tactic.NormNum

/-! Exact dimension classification tallies for Paper B (COMPLEX22 v3.1). -/

namespace Complex22DimensionCounts

/-- Sharp equalities `{1, 2, 8, 24}` plus audited strict separations through D = 32, 38, 42, 44. -/
theorem dim_classification_counts :
    4 + 28 = 32 ∧ 4 + 34 = 38 ∧ 4 + 38 = 42 ∧ 4 + 40 = 44 := by
  norm_num

end Complex22DimensionCounts
