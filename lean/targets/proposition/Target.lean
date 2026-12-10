import Mathlib.Data.List.GetD
import Mathlib.Data.Set.Card

/-- Classical pattern containment by an order-preserving relabeling of the ranks. -/
def archerBourneContains (pattern word : List ℕ) : Prop :=
  ∃ value : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < pattern.length → value i < value (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ pattern.length → value i ∈ word) ∧
    (pattern.map value).Sublist word

/-- The square of a permutation in one-line form. -/
def archerBourneSquare (word : List ℕ) : List ℕ :=
  word.map fun value => word.getD (value - 1) 0

/-- Permutations of the integers 1 through n with the three required avoidances. -/
def archerBourneAvoiders (n : ℕ) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧
    ¬ archerBourneContains [3, 1, 2] word ∧
    ¬ archerBourneContains [5, 4, 3, 2, 1] word ∧
    ¬ archerBourneContains [1, 3, 2] (archerBourneSquare word)}

noncomputable def archerBourneCount (n : ℕ) : ℕ :=
  (archerBourneAvoiders n).ncard

/-- The proposed inhomogeneous recurrence for all sizes at least six. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 6 ≤ n →
    archerBourneCount n =
      archerBourneCount (n - 1) + archerBourneCount (n - 2) +
        archerBourneCount (n - 3) + archerBourneCount (n - 4) + (n - 1)
