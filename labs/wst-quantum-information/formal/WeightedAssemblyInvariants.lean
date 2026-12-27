import Lean

namespace WeightedAssemblyInvariants

-- Elementary decoded coefficient conditions, not a certification of RREF.
def swapCoeffs (a b : Int) : Int × Int := (b,a)

theorem linear_swap_fixed (a b : Int) :
    swapCoeffs a b = (a,b) ↔ a = b := by
  constructor
  · intro h
    exact (congrArg Prod.fst h).symm
  · intro h
    subst b
    rfl

theorem swap_twice (a b : Int) :
    swapCoeffs (swapCoeffs a b).1 (swapCoeffs a b).2 = (a,b) := by rfl

theorem affine_fixed_unique (c : Int) :
    c = 2*c+1 ↔ c = -1 := by omega

theorem translation_inconsistent (c : Int) : ¬ (c = c+1) := by omega

end WeightedAssemblyInvariants
