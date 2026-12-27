import Lean

namespace WeightedGlobalSpectrum

def shift (p : Int × Int) : Int × Int := (0,p.1)
def keep (p : Int × Int) : Int × Int := (0,p.1+p.2)
def stablePart (p : Int × Int) : Int × Int := (0,p.1+p.2)
def lostPart (p : Int × Int) : Int × Int := (p.1,-p.1)

theorem shift_eventually_lost (p : Int × Int) :
    shift (shift p) = (0,0) := by rfl

theorem retained_image_idempotent (p : Int × Int) :
    keep (keep p) = keep p := by
  simp [keep]

theorem complementary_parts (a b : Int) :
    (stablePart (a,b)).1 + (lostPart (a,b)).1 = a ∧
    (stablePart (a,b)).2 + (lostPart (a,b)).2 = b := by
  simp [stablePart, lostPart] <;> omega

theorem lost_component_annihilated (p : Int × Int) :
    keep (lostPart p) = (0,0) := by
  simp [keep, lostPart] <;> omega

end WeightedGlobalSpectrum
