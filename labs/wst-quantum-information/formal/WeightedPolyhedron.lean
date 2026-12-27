import Lean

namespace WeightedPolyhedron

-- An oriented edge contributes opposite coefficients on its two endpoints.
def boundary (a b : Int) : Int := b-a

theorem opposite_edges_cancel (a b : Int) :
    boundary a b + boundary b a = 0 := by
  unfold boundary
  omega

theorem triangle_boundary_cancels (a b c : Int) :
    boundary a b + boundary b c + boundary c a = 0 := by
  unfold boundary
  omega

theorem tetrahedron_euler : (4 : Int) - 6 + 4 = 2 := by decide
theorem cube_euler : (8 : Int) - 12 + 6 = 2 := by decide

end WeightedPolyhedron
