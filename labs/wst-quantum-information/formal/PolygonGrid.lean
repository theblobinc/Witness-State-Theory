import Std
namespace WSQIT.PolygonGrid
-- Arbitrary dimension is an index type; an embedding retains all original coordinates.
def embed {A B : Type} (p : A → Int) (q : B → Int) : Sum A B → Int
  | .inl a => p a
  | .inr b => q b
def projectLeft {A B : Type} (p : Sum A B → Int) : A → Int :=
  fun a => p (.inl a)
theorem embedding_projection {A B : Type} (p : A → Int) (q : B → Int) :
    projectLeft (embed p q) = p := rfl
theorem embedding_injective_left {A B : Type} (p r : A → Int) (q : B → Int)
    (h : embed p q = embed r q) : p = r := by
  exact congrArg projectLeft h
def project2 (p : Int × Int × Int) : Int × Int := (p.1,p.2.1)
theorem projection_collision : project2 (1,2,3) = project2 (1,2,4) := rfl
theorem distinct_originals : ((1,2,3) : Int × Int × Int) ≠ (1,2,4) := by decide
end WSQIT.PolygonGrid
