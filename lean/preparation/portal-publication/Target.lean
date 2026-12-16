import Mathlib

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧
    {pair : ℕ × ℕ | 0 < pair.2 ∧ 2 * pair.2 ≤ pair.1 ∧
      max ((pair.1 : ℝ) / (pair.2 : ℝ)) (C * Real.log (pair.2 : ℝ)) <
        ((pair.1.choose pair.2).minFac : ℝ)}.Finite
