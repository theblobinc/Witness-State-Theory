import Std
namespace WSQIT.Stabilizer
-- Local binary symplectic labels; phase handled separately in the executable kernel.
structure Label where
  x : Bool
  z : Bool
  deriving DecidableEq
def add (a b : Label) : Label := ⟨Bool.xor a.x b.x, Bool.xor a.z b.z⟩
def symp (a b : Label) : Bool := Bool.xor (a.x && b.z) (a.z && b.x)
def h (a : Label) : Label := ⟨a.z,a.x⟩
def s (a : Label) : Label := ⟨a.x,Bool.xor a.x a.z⟩
theorem symp_self (a : Label) : symp a a = false := by
  cases a with | mk x z => cases x <;> cases z <;> decide
theorem symp_symmetric (a b : Label) : symp a b = symp b a := by
  cases a with | mk x z =>
    cases b with | mk u v => cases x <;> cases z <;> cases u <;> cases v <;> decide
theorem h_preserves (a b : Label) : symp (h a) (h b) = symp a b := by
  cases a with | mk x z =>
    cases b with | mk u v => cases x <;> cases z <;> cases u <;> cases v <;> decide
theorem s_preserves (a b : Label) : symp (s a) (s b) = symp a b := by
  cases a with | mk x z =>
    cases b with | mk u v => cases x <;> cases z <;> cases u <;> cases v <;> decide
theorem symp_add (a b c : Label) :
    symp (add a b) c = Bool.xor (symp a c) (symp b c) := by
  cases a with | mk x z =>
    cases b with | mk u v =>
      cases c with | mk p q =>
        cases x <;> cases z <;> cases u <;> cases v <;> cases p <;> cases q <;> decide
def pairSymp (a b : Label × Label) :=
  Bool.xor (symp a.1 b.1) (symp a.2 b.2)
def cx (a : Label × Label) : Label × Label :=
  (⟨a.1.x,Bool.xor a.1.z a.2.z⟩,⟨Bool.xor a.1.x a.2.x,a.2.z⟩)
theorem cx_preserves (a b : Label × Label) : pairSymp (cx a) (cx b) = pairSymp a b := by
  rcases a with ⟨⟨x,z⟩,⟨u,v⟩⟩
  rcases b with ⟨⟨p,q⟩,⟨r,t⟩⟩
  cases x <;> cases z <;> cases u <;> cases v <;>
    cases p <;> cases q <;> cases r <;> cases t <;> decide
end WSQIT.Stabilizer
