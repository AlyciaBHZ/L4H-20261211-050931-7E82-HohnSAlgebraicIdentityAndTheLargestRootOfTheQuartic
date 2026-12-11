import Mathlib

-- r = (1 + sqrt 13 + sqrt(2 sqrt 13 - 2)) / 4 and Q(y) = y^4 - y^3 - y^2 - y + 1 (source definition of r)
noncomputable def rConst : ℝ :=
  (1 + Real.sqrt 13 + Real.sqrt (2 * Real.sqrt 13 - 2)) / 4

noncomputable def lhs (y : ℝ) : ℝ :=
  (∑ i ∈ Finset.range 4, y⁻¹ ^ i) ^ 2 - 3 * ∑ i ∈ Finset.range 4, y⁻¹ ^ (2 * i)

def wishpool_target_prop : Prop :=
  (∀ y : ℝ, y ≠ 0 →
    lhs y = -(2 * (y ^ 2 + 1) * (y ^ 4 - y ^ 3 - y ^ 2 - y + 1)) / y ^ 6) ∧
  IsGreatest {y : ℝ | y ≠ 0 ∧ lhs y = 0} rConst
