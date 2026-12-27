import Lean

namespace WeightedHomologyRepresentatives

-- Elementary decoded examples of a cocycle and its boundary kernel.
def observe (p : Int × Int) : Int := p.1 + p.2
def boundary (b : Int) : Int × Int := (b,-b)

theorem boundary_annihilated (b : Int) :
    observe (boundary b) = 0 := by
  simp [observe, boundary] <;> omega

theorem representative_normalized : observe (1,0) = 1 := by decide

theorem coordinate_extraction (a b : Int) :
    observe (a+b,-b) = a := by
  simp [observe]
  omega

theorem residual_certificate (x y a b : Int)
    (h1 : x=a+b) (h2 : y= -b) :
    observe (x,y)=a := by
  simp [observe,h1,h2]
  omega

end WeightedHomologyRepresentatives
