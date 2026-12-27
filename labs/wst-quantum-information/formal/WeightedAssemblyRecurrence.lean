import Lean

namespace WeightedAssemblyRecurrence

def swap (p : Int × Int) : Int × Int := (p.2,p.1)
def project (p : Int × Int) : Int × Int := (0,p.2)

theorem swap_period_two (p : Int × Int) (h : p.1 ≠ p.2) :
    swap p ≠ p ∧ swap (swap p) = p := by
  constructor
  · intro e
    have e1 := congrArg Prod.fst e
    exact h e1.symm
  · cases p
    rfl

theorem projection_idempotent (p : Int × Int) :
    project (project p) = project p := by rfl

theorem invariant_sum (p : Int × Int) :
    (swap p).1 + (swap p).2 = p.1 + p.2 := by
  simp [swap, Int.add_comm]

theorem translation_has_no_fixed_point (x : Int) : x + 1 ≠ x := by omega

end WeightedAssemblyRecurrence
