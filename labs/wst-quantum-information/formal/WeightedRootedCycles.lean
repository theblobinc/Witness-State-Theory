import Lean

namespace WeightedRootedCycles

def embed (p : Nat × Nat) : Nat × Nat × Nat := (p.1,p.2,0)
def project (p : Nat × Nat × Nat) : Nat × Nat := (p.1,p.2.1)

theorem projection_after_embedding (p : Nat × Nat) :
    project (embed p) = p := by
  cases p
  rfl

theorem embedding_after_projection_not_identity :
    embed (project (1,2,3)) ≠ (1,2,3) := by decide

theorem root_asymmetry :
    (∀ p : Nat × Nat, project (embed p) = p) ∧
    (∃ q : Nat × Nat × Nat, embed (project q) ≠ q) := by
  exact ⟨projection_after_embedding, ⟨(1,2,3), embedding_after_projection_not_identity⟩⟩

end WeightedRootedCycles
