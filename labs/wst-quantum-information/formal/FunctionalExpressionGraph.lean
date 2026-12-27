import Std
namespace WSQIT.FunctionalExpressionGraph
-- A value lookup and an occurrence identifier are distinct components.
structure Occurrence where
  id : Nat
  node : Nat
  deriving DecidableEq
def evaluate (values : Nat → Int) (o : Occurrence) : Int := values o.node
theorem shared_node_same_value (values : Nat → Int) (a b : Occurrence)
    (h : a.node = b.node) : evaluate values a = evaluate values b := by
  simp [evaluate, h]
theorem shared_node_distinct_occurrences :
    (Occurrence.mk 1 2).node = (Occurrence.mk 3 2).node ∧
    Occurrence.mk 1 2 ≠ Occurrence.mk 3 2 := by decide
theorem reuse_preserves_multiplicity (values : Nat → Int) (a b : Occurrence)
    (h : a.node = b.node) :
    evaluate values a + evaluate values b = 2 * evaluate values a := by
  rw [← shared_node_same_value values a b h]
  omega
end WSQIT.FunctionalExpressionGraph
