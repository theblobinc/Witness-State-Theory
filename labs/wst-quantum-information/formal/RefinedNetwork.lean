import Std
namespace WSQIT.RefinedNetwork
inductive PortValue where
  | absent
  | bound (value : Int)
  deriving DecidableEq
def apply (f : Int → Int) : PortValue → PortValue
  | .absent => .absent
  | .bound x => .bound (f x)
theorem composition (f g : Int → Int) (p : PortValue) :
    apply g (apply f p) = apply (g ∘ f) p := by cases p <;> rfl
theorem absent_stays_absent (f : Int → Int) : apply f .absent = .absent := rfl
theorem bound_ne_absent (f : Int → Int) (x : Int) :
    apply f (.bound x) ≠ .absent := by intro h; cases h
theorem neutral_is_bound : PortValue.bound 0 ≠ PortValue.absent := by decide
end WSQIT.RefinedNetwork
