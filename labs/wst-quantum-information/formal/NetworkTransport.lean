import Std
namespace WSQIT.NetworkTransport
def transport {A B : Type} (f : A → Int) (g : B → A) (a b : Int) : B → Int :=
  fun x => a * f (g x) + b
theorem compose {A B C : Type} (f : A → Int) (g : B → A) (h : C → B)
    (a b c d : Int) :
    transport (transport f g a b) h c d =
      transport f (g ∘ h) (c*a) (c*b+d) := by
  funext x
  simp [transport, Function.comp_def, Int.mul_add, Int.mul_assoc, Int.add_assoc]
theorem identity_transport {A : Type} (f : A → Int) :
    transport f id 1 0 = f := by funext x; simp [transport]
theorem invariant_not_identity_map :
    transport (fun _ : Int => 0) (fun x : Int => -x) 1 0 = (fun _ : Int => 0) ∧
    (fun x : Int => -x) ≠ id := by
  constructor
  · funext x; simp [transport]
  · intro h
    have hh := congrFun h 1
    simp at hh
end WSQIT.NetworkTransport
