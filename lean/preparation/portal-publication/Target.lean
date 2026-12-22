import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Finite

def HasTriplePacking {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ p : Fin k × Fin 3 ↪ V, ∀ i : Fin k,
    G.Adj (p (i, 0)) (p (i, 1)) ∧ G.Adj (p (i, 1)) (p (i, 2))

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] (k : ℕ),
    3 < Fintype.card V →
    (∀ S : Finset V, S.card < 3 → (G.induce ((S : Set V)ᶜ)).Connected) →
    G.IsRegularOfDegree 3 → 3 * k ≤ Fintype.card V → HasTriplePacking G k
