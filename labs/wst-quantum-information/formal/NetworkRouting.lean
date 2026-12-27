import Std
namespace WSQIT.NetworkRouting
-- A failed composed relation need not uniquely identify a failed edge.
def composed (a b x : Int) : Int := (a*x)+b
theorem same_residual_distinct_repairs :
    composed 1 1 1 = composed 2 0 1 ∧ (1 : Int) ≠ 2 := by decide
-- A functional match implies a reference match, not conversely.
theorem functional_implies_reference {D : Type} (f g : D → Int) (h : f = g) (p : D) :
    f p = g p := congrFun h p
theorem reference_not_functional :
    (fun x : Int => x) 0 = (fun x : Int => -x) 0 ∧
    (fun x : Int => x) ≠ (fun x : Int => -x) := by
  constructor
  · rfl
  · intro h
    have hh := congrFun h 1
    simp at hh
end WSQIT.NetworkRouting
