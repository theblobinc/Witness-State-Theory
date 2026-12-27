import Lean

namespace WeightedCellularHomology

-- Decoded oriented boundary of an edge has total coefficient zero.
theorem edge_boundary (a : Int) : -a+a=0 := by omega

-- Boundary of a directed triangle has zero boundary at every vertex.
theorem triangle_boundary (a : Int) :
    -a+a=0 ∧ a-a=0 ∧ a-a=0 := by omega

theorem shared_face_cancellation (a : Int) : a + (-a) = 0 := by omega

-- Elementary Euler rank telescoping in a three-dimensional chain.
theorem euler_telescope (n0 n1 n2 n3 r1 r2 r3 : Int) :
    (n0-r1)-(n1-r1-r2)+(n2-r2-r3)-(n3-r3)
      = n0-n1+n2-n3 := by omega

end WeightedCellularHomology
