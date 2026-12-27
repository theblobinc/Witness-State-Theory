import Std
namespace WSQIT.EdgeTransport
def pull {A B : Type} (f : A → Int) (g : B → A) : B → Int := fun b => f (g b)
theorem pull_comp {A B C : Type} (f : A → Int) (g : B → A) (h : C → B) :
    pull (pull f g) h = pull f (g ∘ h) := rfl
theorem pull_reference {A B : Type} (f : A → Int) (g : B → A) (a : A) (b : B)
    (h : g b = a) : pull f g b = f a := by simp [pull,h]
theorem dimension_restriction_collision :
    pull (fun p : Int × Int => p.1 - p.2) (fun x : Int => (x,x)) =
    (fun _ : Int => 0) := by funext x; simp [pull]
theorem original_not_identically_neutral :
    (fun p : Int × Int => p.1-p.2) ≠ (fun _ : Int × Int => 0) := by
  intro h
  have hh := congrFun h (1,0)
  simp at hh
end WSQIT.EdgeTransport
