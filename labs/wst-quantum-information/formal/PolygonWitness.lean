import Std
namespace WSQIT.Polygon
-- A vertex is indexed by its support and the local operator labels.
-- This abstract reindexing theorem does not assert NumPy floating equality.
def flatten {S : Type} {V : S → Type} {A : Type}
    (f : (s : S) → V s → A) : (Sigma V) → A := fun p => f p.1 p.2
def unflatten {S : Type} {V : S → Type} {A : Type}
    (f : (Sigma V) → A) : (s : S) → V s → A := fun s v => f ⟨s,v⟩
theorem flatten_inverse {S : Type} {V : S → Type} {A : Type}
    (f : (Sigma V) → A) : flatten (unflatten f) = f := by
  funext p
  cases p
  rfl
theorem unflatten_inverse {S : Type} {V : S → Type} {A : Type}
    (f : (s : S) → V s → A) : unflatten (flatten f) = f := rfl
-- Actual entries of twice the Bell density matrix in a two-bit basis.
abbrev BitPair := Bool × Bool
def amplitude (phase : Int) (p : BitPair) : Int :=
  if p.1 != p.2 then 0 else if p.1 then phase else 1
def twiceRho (phase : Int) (p q : BitPair) : Int :=
  amplitude phase p * amplitude phase q
def marginalA (phase : Int) (a c : Bool) : Int :=
  twiceRho phase (a,false) (c,false) + twiceRho phase (a,true) (c,true)
def marginalB (phase : Int) (b d : Bool) : Int :=
  twiceRho phase (false,b) (false,d) + twiceRho phase (true,b) (true,d)
theorem bell_marginalA (a c : Bool) : marginalA 1 a c = marginalA (-1) a c := by
  cases a <;> cases c <;> decide
theorem bell_marginalB (b d : Bool) : marginalB 1 b d = marginalB (-1) b d := by
  cases b <;> cases d <;> decide
theorem bell_global_distinct : twiceRho 1 (false,false) (true,true) ≠
    twiceRho (-1) (false,false) (true,true) := by decide
theorem bell_marginalA_identity (a c : Bool) :
    marginalA 1 a c = if a = c then 1 else 0 := by
  cases a <;> cases c <;> decide
theorem bell_marginalB_identity (b d : Bool) :
    marginalB 1 b d = if b = d then 1 else 0 := by
  cases b <;> cases d <;> decide
end WSQIT.Polygon
