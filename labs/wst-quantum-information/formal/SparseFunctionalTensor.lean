import Std
namespace WSQIT.SparseFunctionalTensor
-- Decoded scalar algebra; an absent binding is not a scalar.
inductive Coefficient where
  | absent
  | bound (v : Int)
  deriving DecidableEq
theorem absent_ne_neutral : Coefficient.absent ≠ Coefficient.bound 0 := by decide
theorem omit_neutral (a b : Int) : a + 0*b = a := by omega
theorem omit_neutral_left (a b : Int) : 0*a+b=b := by omega
theorem reference_collision_not_functional :
    (fun x : Int => x) 0 = (fun _ : Int => 0) 0 ∧
    (fun x : Int => x) ≠ (fun _ : Int => 0) := by
  constructor
  · rfl
  · intro h
    have hh := congrFun h 1
    simp at hh
end WSQIT.SparseFunctionalTensor
