import Mathlib

noncomputable def unitDistancePairs {d : ℕ} (points : Finset (EuclideanSpace ℝ (Fin d))) : ℕ := by
  classical
  exact ((points.powersetCard 2).filter fun pair =>
    ∃ x ∈ pair, ∃ y ∈ pair, dist x y = 1).card

noncomputable def maxUnitDistances (d n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ points : Finset (EuclideanSpace ℝ (Fin d)),
    points.card = n ∧ unitDistancePairs points = k}

def wishpool_target_prop : Prop :=
  ∃ c₂ c₃ : ℝ, 0 < c₂ ∧ 0 < c₃ ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    c₂ * (n : ℝ) ^ (4 / 3 : ℝ) * Real.log (Real.log (n : ℝ)) < (maxUnitDistances 3 n : ℝ) ∧
    (maxUnitDistances 3 n : ℝ) < c₃ * (n : ℝ) ^ (5 / 3 : ℝ)
