-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Combinatorics.Partitions.LyudogovskiyDimensionJump

open D5.S3.Combinatorics.Partitions.LyudogovskiySimplex

theorem wishpool_solution : wishpool_target_prop := by
  change IsLeast {bound : ℤ | ∀ (n : ℕ), 0 < n → ∀ p q : Nat.Partition n, (graph n).Adj p q →
    |(localDimension p : ℤ) - (localDimension q : ℤ)| ≤ bound} 2
  obtain ⟨upper, sharp⟩ := D5.S3.Combinatorics.Partitions.LyudogovskiyDimensionJump.result
  refine ⟨upper, ?_⟩
  intro bound hbound
  obtain ⟨p, q, _, _, hadj, hp, hq⟩ := sharp 4 (by decide)
  have h := hbound (3 * 4 - 1) (by decide) p q hadj
  rw [hp, hq] at h
  norm_num at h
  exact h
