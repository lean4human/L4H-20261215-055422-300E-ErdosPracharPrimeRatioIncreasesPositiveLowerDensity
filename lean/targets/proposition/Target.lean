import Mathlib

def wishpool_target_prop : Prop :=
  let u : ℕ → ℝ := fun n => (Nat.nth Nat.Prime n : ℝ) / ((n : ℝ) + 1)
  ∃ c : ℝ, 0 < c ∧ ∃ N₀ : ℕ, 0 < N₀ ∧ ∀ N : ℕ, N₀ ≤ N →
    c * (N : ℝ) ≤ (Set.ncard {n : ℕ | n < N ∧ u n < u (n + 1)} : ℝ)
