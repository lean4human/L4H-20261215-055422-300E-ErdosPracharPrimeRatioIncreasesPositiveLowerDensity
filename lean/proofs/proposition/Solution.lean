import Target
import OAI.NumberTheory.PrimeGaps.RatioCorollary

private noncomputable def primeRatio (n : ℕ) : ℝ :=
  (Nat.nth Nat.Prime n : ℝ) / ((n : ℝ) + 1)

private def zeroBased (N : ℕ) : Set ℕ :=
  {n | n < N ∧ primeRatio n < primeRatio (n + 1)}

private theorem succ_mem_ratioIncreaseIndices (n : ℕ) :
    n.succ ∈ OAI.Problem344.ratioIncreaseIndices ↔ primeRatio n < primeRatio (n + 1) := by
  have hn : 1 ≤ n + 1 := by omega
  simp [OAI.Problem344.ratioIncreaseIndices, OAI.Problem344.primeAt, primeRatio,
    Nat.succ_eq_add_one, hn, Nat.cast_add]

private theorem initialCount_eq_ncard (N : ℕ) :
    OAI.Problem344.initialCount OAI.Problem344.ratioIncreaseIndices N = (zeroBased N).ncard := by
  classical
  let oneBased := (Finset.Icc 1 N).filter (fun k => k ∈ OAI.Problem344.ratioIncreaseIndices)
  have hImage : Nat.succ '' zeroBased N = (oneBased : Set ℕ) := by
    ext k
    change (∃ n ∈ zeroBased N, n.succ = k) ↔ k ∈ oneBased
    constructor
    · rintro ⟨n, hn, rfl⟩
      change n < N ∧ primeRatio n < primeRatio (n + 1) at hn
      exact Finset.mem_filter.mpr
        ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, (succ_mem_ratioIncreaseIndices n).mpr hn.2⟩
    · intro hk
      obtain ⟨hkInterval, hkIncrease⟩ := Finset.mem_filter.mp hk
      obtain ⟨hkFirst, hkLast⟩ := Finset.mem_Icc.mp hkInterval
      cases k with
      | zero => omega
      | succ n =>
        refine ⟨n, ?_, rfl⟩
        change n < N ∧ primeRatio n < primeRatio (n + 1)
        exact ⟨by omega, (succ_mem_ratioIncreaseIndices n).mp hkIncrease⟩
  change oneBased.card = (zeroBased N).ncard
  rw [← Set.ncard_coe_finset oneBased, ← hImage]
  exact Set.ncard_image_of_injective (zeroBased N) Nat.succ_injective

private theorem positive_density_iff_target :
    0 < OAI.Problem344.lowerAsymptoticDensity OAI.Problem344.ratioIncreaseIndices ↔
      wishpool_target_prop := by
  unfold wishpool_target_prop
  constructor
  · intro hDensity
    obtain ⟨c, hcWitness, hcPos⟩ :=
      (lt_csSup_iff
        (OAI.Problem344.density_witnesses_bddAbove OAI.Problem344.ratioIncreaseIndices)
        ⟨0, OAI.Problem344.zero_mem_density_witnesses OAI.Problem344.ratioIncreaseIndices⟩).mp hDensity
    obtain ⟨N₀, hBound⟩ := hcWitness
    refine ⟨c, hcPos, max N₀ 1, by omega, ?_⟩
    intro N hN
    have hNPos : (0 : ℝ) < (N : ℝ) := by
      exact_mod_cast (show 0 < N by omega)
    change c * (N : ℝ) ≤ ((zeroBased N).ncard : ℝ)
    rw [← initialCount_eq_ncard N]
    exact (le_div_iff₀ hNPos).mp (hBound N (le_trans (le_max_left _ _) hN))
  · rintro ⟨c, hcPos, N₀, _, hBound⟩
    apply OAI.Problem344.positive_lowerAsymptoticDensity_of_linear_count
    refine ⟨c, hcPos, N₀, ?_⟩
    intro N hN
    rw [initialCount_eq_ncard N]
    exact hBound N hN

theorem wishpool_solution : wishpool_target_prop :=
  positive_density_iff_target.mp OAI.Problem344.positive_lower_density_prime_ratio_increases
