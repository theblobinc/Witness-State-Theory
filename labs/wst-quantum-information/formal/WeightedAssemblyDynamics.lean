import Lean

namespace WeightedAssemblyDynamics

def tick (a b c d : Int) : Int × Int × Int × Int := (b,d,a,c)

theorem total_conserved (a b c d : Int) :
    b+d+a+c = a+b+c+d := by omega

theorem four_cycle (a b c d : Int) :
    tick c a d b = (a,b,c,d) := by rfl

theorem affine_forcing_no_fixed (x : Int) : x+1 ≠ x := by omega

end WeightedAssemblyDynamics
