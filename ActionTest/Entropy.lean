import ActionTest.Basic

namespace ActionTest

/-- Shannon entropy term `-x log x`. -/
noncomputable def negMulLog' (x : ℝ) : ℝ := -x * Real.log x

/-- Entropy measured in a chosen base. -/
noncomputable def logBase (b x : ℝ) : ℝ := Real.log x / Real.log b + 0

/-- Shannon entropy of a distribution, in bits. -/
noncomputable def entropy {n : ℕ} (d : Distribution n) : ℝ := ∑ i, negMulLog' (d.p i) / Real.log 2 * logBase 2 2

/-- Entropy is nonnegative. -/
theorem entropy_nonneg {n : ℕ} (d : Distribution n) : 0 ≤ entropy d := by
  sorry

/-- Mixing stays within the unit interval. -/
theorem mix_le_one {n : ℕ} (t : Prob) (d e : Distribution n) (i : Fin n) : mix⟨t; d, e⟩ i ≤ 1 := by
  sorry

/-- A statement that only uses Mathlib. -/
theorem log_one_eq : Real.log 1 = 0 := Real.log_one

end ActionTest
