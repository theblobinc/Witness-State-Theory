import Lean

namespace WeightedHolonomy

def scale (x : Int) := 2*x
def translate (x : Int) := x+1

theorem order_matters (x : Int) :
    scale (translate x) ≠ translate (scale x) := by
  simp [scale,translate]
  omega

theorem commutator_scaled (x : Int) :
    2 * (translate (scale x)) - 2 = 4*x := by
  simp [scale,translate]
  omega

theorem trace_does_not_detect_translation (x : Int) :
    translate x ≠ x := by
  simp [translate]
  omega

end WeightedHolonomy
