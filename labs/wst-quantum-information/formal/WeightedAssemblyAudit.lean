import Lean

namespace WeightedAssemblyAudit

def swap (p : Int × Int) : Int × Int := (p.2,p.1)
def first (p : Int × Int) : Int := p.1
def sum (p : Int × Int) : Int := p.1+p.2

theorem sum_fixed (p : Int × Int) : sum (swap p) = sum p := by
  simp [sum, swap, Int.add_comm]

theorem first_not_fixed : first (swap (1,2)) ≠ first (1,2) := by decide

theorem reference_fixed : first (swap (0,0)) = first (0,0) := by decide

theorem double_swap (p : Int × Int) : swap (swap p) = p := by
  cases p
  rfl

end WeightedAssemblyAudit
