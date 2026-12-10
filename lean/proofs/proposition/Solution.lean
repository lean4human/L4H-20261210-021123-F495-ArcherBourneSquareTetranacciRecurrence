-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.PermutationSquare.PermutationSquareRefutation

open D5.S3.Combinatorics D5.S3.Combinatorics.PermutationSquare

private theorem archerBourneContains_eq (pattern : List ℕ)
    (hranks : Nonnesting.NonnestingDefs.letters pattern = pattern.length) (word : List ℕ) :
    archerBourneContains pattern word ↔ Nonnesting.NonnestingDefs.Occurs pattern word := by
  simp [archerBourneContains, Nonnesting.NonnestingDefs.Occurs, ArrowWilfDefs.Contains, hranks]

private theorem archerBourneAvoiders_eq (n : ℕ) :
    archerBourneAvoiders n = PermutationSquareDefs.avoiders n := by
  ext word
  simp only [archerBourneAvoiders, PermutationSquareDefs.avoiders, Set.mem_setOf_eq,
    archerBourneContains_eq [3, 1, 2] (by decide),
    archerBourneContains_eq [5, 4, 3, 2, 1] (by decide),
    archerBourneContains_eq [1, 3, 2] (by decide),
    archerBourneSquare, PermutationSquareDefs.square]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, PermutationSquareDefs.claim,
    archerBourneCount, PermutationSquareDefs.a, archerBourneAvoiders_eq]
    using PermutationSquareRefutation.result
