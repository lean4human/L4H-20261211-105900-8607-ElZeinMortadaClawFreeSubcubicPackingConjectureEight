import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
    (∀ v : V, G.degree v ≤ 3) →
    (∀ v a b c : V, G.Adj v a → G.Adj v b → G.Adj v c →
      a ≠ b → a ≠ c → b ≠ c → G.Adj a b ∨ G.Adj a c ∨ G.Adj b c) →
    ∃ color : V → Fin 4, ∀ u v : V, u ≠ v → color u = color v →
      if color u = 3 then (3 : ℕ∞) < G.edist u v
      else if color u = 2 then (2 : ℕ∞) < G.edist u v
      else (1 : ℕ∞) < G.edist u v
