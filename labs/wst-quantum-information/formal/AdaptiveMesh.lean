import Std
namespace WSQIT.AdaptiveMesh
def embed (x : Int) : Int := 2*x
def midpoint (a b : Int) : Int := a+b
theorem embedding_injective (a b : Int) (h : embed a = embed b) : a = b := by
  unfold embed at h
  omega
theorem midpoint_orientation (a b : Int) : midpoint a b = midpoint b a := by
  simp [midpoint, Int.add_comm]
theorem midpoint_distinct (a b : Int) (h : a ≠ b) :
    midpoint a b ≠ embed a ∧ midpoint a b ≠ embed b := by
  unfold midpoint embed
  omega
-- Decoded integer coordinates; the wire uses typed WST scalars.
end WSQIT.AdaptiveMesh
