import Mathlib.Combinatorics.Enumerative.Partition.YoungDiagram
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Data.Finset.Powerset

/-- A positive part contributes one occurrence. A zero part is omitted. -/
def LyudogovskiyJump.part (k : ℕ) : Multiset ℕ := if k = 0 then 0 else {k}

/-- One unit moves from a donor of size `a + 1` to a separate occurrence of
size `b`. The choice `b = 0` starts a new part. Endpoints are distinct. -/
def LyudogovskiyJump.adjacent {n : ℕ} (p q : Nat.Partition n) : Prop :=
  p ≠ q ∧ ∃ (remaining : Multiset ℕ) (a b : ℕ),
    p.parts = {a + 1} + part b + remaining ∧
    q.parts = part a + {b + 1} + remaining

/-- All finite cliques of the partition graph. -/
noncomputable def LyudogovskiyJump.cliques (n : ℕ) : Finset (Finset (Nat.Partition n)) := by
  classical
  exact Finset.univ.powerset.filter
    (fun s => (s : Set (Nat.Partition n)).Pairwise adjacent)

/-- The largest simplex dimension among the cliques containing `p`. -/
noncomputable def LyudogovskiyJump.localDimension {n : ℕ} (p : Nat.Partition n) : ℕ :=
  ((cliques n).filter (p ∈ ·)).sup (fun s => s.card - 1)

/-- Problem 8.4. The least upper bound over all positive sizes and all edges is two. -/
def wishpool_target_prop : Prop :=
  IsLeast {bound : ℤ | ∀ (n : ℕ), 0 < n → ∀ p q : Nat.Partition n, LyudogovskiyJump.adjacent p q →
    |(LyudogovskiyJump.localDimension p : ℤ) - (LyudogovskiyJump.localDimension q : ℤ)| ≤ bound} 2
