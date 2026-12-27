import Std
namespace WSQIT.SharedPolygonEdge
def reverseEdge {A : Type} (e : A × A) : A × A := (e.2,e.1)
theorem reverse_twice {A : Type} (e : A × A) :
    reverseEdge (reverseEdge e) = e := by cases e; rfl
theorem shared_boundary {A : Type} (a b : A) :
    reverseEdge (a,b) = (b,a) := rfl
theorem embedding_preserves_edge {A B : Type} (f : A → B) (a b : A) :
    reverseEdge (f a,f b) = (f b,f a) := rfl
end WSQIT.SharedPolygonEdge
