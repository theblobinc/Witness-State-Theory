import Std
namespace WSQIT.NetworkAudit
-- Finite algebraic implication: if a map has a two-sided inverse, a
-- transport loop closes iff the alternative route agrees with the direct route.
theorem close_iff_agree {A B : Type} (direct alternate : A → B) (back : B → A)
    (leftInv : ∀ a, back (direct a) = a)
    (rightInv : ∀ b, direct (back b) = b) :
    (∀ a, back (alternate a) = a) ↔ alternate = direct := by
  constructor
  · intro h
    funext a
    calc
      alternate a = direct (back (alternate a)) := (rightInv _).symm
      _ = direct a := congrArg direct (h a)
  · intro h a
    rw [h]
    exact leftInv a
theorem local_inverse_not_global_cycle :
    (∀ x : Int, -(-x) = x) ∧ (fun x : Int => -x) ≠ id := by
  constructor
  · intro x; omega
  · intro h
    have hh := congrFun h 1
    simp at hh
end WSQIT.NetworkAudit
