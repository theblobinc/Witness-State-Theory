import Std
namespace WSQIT.EdgeWitnessRelation
-- Shared boundary coordinates do not force equality of attached witnesses.
def residual {D : Type} (f g : D → Int) (x : D) : Int := f x - g x
theorem equal_functions_residual {D : Type} (f g : D → Int) (h : f = g) (x : D) :
    residual f g x = 0 := by subst g; simp [residual]
theorem residual_point_only :
    residual (fun x : Int => x) (fun x : Int => -x) 0 = 0 := rfl
theorem residual_functions_distinct :
    (fun x : Int => x) ≠ (fun x : Int => -x) := by
  intro h
  have h1 := congrFun h 1
  omega
end WSQIT.EdgeWitnessRelation
