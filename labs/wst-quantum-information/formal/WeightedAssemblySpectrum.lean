import Lean

namespace WeightedAssemblySpectrum

def shear (p : Int × Int) : Int × Int := (p.1+p.2,p.2)
def nilpotent (p : Int × Int) : Int × Int := (p.2,0)
def rotate (p : Int × Int) : Int × Int := (-p.2,p.1)

theorem shear_twice (p : Int × Int) :
    shear (shear p) = (p.1+2*p.2,p.2) := by
  simp [shear]
  omega

theorem nilpotent_index_two :
    nilpotent (0,1) ≠ (0,0) ∧
    ∀ p : Int × Int, nilpotent (nilpotent p) = (0,0) := by
  constructor
  · decide
  · intro p
    rfl

theorem rotation_order_four (p : Int × Int) :
    rotate (rotate (rotate (rotate p))) = p := by
  cases p
  simp [rotate]

end WeightedAssemblySpectrum
