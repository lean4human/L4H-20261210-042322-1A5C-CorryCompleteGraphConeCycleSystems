import Mathlib

/-- A circuit of the graphic matroid is the edge set of a simple cycle. -/
def CorryCompleteGraph.IsCircuit {V : Type} (G : SimpleGraph V)
    (C : Set (Sym2 V)) : Prop :=
  ∃ (v : V) (p : G.Walk v v), p.IsCycle ∧ C = p.edgeSet

/-- A cycle of the matroid is a union of circuits. -/
def CorryCompleteGraph.IsCycle {V : Type} (G : SimpleGraph V)
    (C : Set (Sym2 V)) : Prop :=
  ∀ e ∈ C, ∃ D, CorryCompleteGraph.IsCircuit G D ∧ e ∈ D ∧ D ⊆ C

/-- The edges belonging to exactly one member of the family. -/
def CorryCompleteGraph.uniqueUnion {V : Type} (S : Set (Set (Sym2 V))) : Set (Sym2 V) :=
  {e | ∃! C, C ∈ S ∧ e ∈ C}

/-- The size is the corank of the graphic matroid of the complete graph. -/
def CorryCompleteGraph.IsCycleSystem {n : ℕ} (F : Set (Set (Sym2 (Fin n)))) : Prop :=
  F.ncard = Nat.choose (n - 1) 2 ∧
    (∀ C ∈ F, CorryCompleteGraph.IsCycle (⊤ : SimpleGraph (Fin n)) C) ∧
    (∀ S ⊆ F, S.Nonempty →
      ∃ D, CorryCompleteGraph.IsCircuit (⊤ : SimpleGraph (Fin n)) D ∧
        D ⊆ CorryCompleteGraph.uniqueUnion S)

/-- The family of edge sets of all triangles through the chosen vertex. -/
def CorryCompleteGraph.coneCycleSystem {n : ℕ} (v : Fin n) : Set (Set (Sym2 (Fin n))) :=
  {C | ∃ u w : Fin n, u ≠ v ∧ w ≠ v ∧ u ≠ w ∧
    C = {Sym2.mk (v, u), Sym2.mk (u, w), Sym2.mk (w, v)}}

/-- Corry et al., Question 6.3. Classification on the given complete graph. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5 ≤ n → ∀ F : Set (Set (Sym2 (Fin n))),
    CorryCompleteGraph.IsCycleSystem F ↔ ∃ v : Fin n, F = CorryCompleteGraph.coneCycleSystem v
