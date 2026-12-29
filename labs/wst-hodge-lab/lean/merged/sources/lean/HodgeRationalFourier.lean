import Mathlib.Data.Fin.Basic

/-! Candidate: kernel-decided finite Fourier identities in Z[z]/(z²-z+1).
The passage to the five-fold diagonal group and geometry is documented
separately; this does not assert a cycle-class comparison theorem. -/
namespace WST.Hodge.RationalFourier

def zpow (n : Nat) : Int × Int :=
  match n % 6 with
  | 0 => (1,0)
  | 1 => (0,1)
  | 2 => (-1,1)
  | 3 => (-1,0)
  | 4 => (0,-1)
  | _ => (1,-1)

def add (a b : Int × Int) : Int × Int := (a.1+b.1,a.2+b.2)
def mul (a b : Int × Int) : Int × Int :=
  (a.1*b.1-a.2*b.2, a.1*b.2+a.2*b.1+a.2*b.2)

theorem root_table_mul : ∀ a b : Fin 6,
    mul (zpow a.val) (zpow b.val) = zpow (a.val+b.val) := by decide

def trace (k : Fin 6) : Int × Int := add (zpow k.val) (zpow (6-k.val))
theorem trace_rational : ∀ k : Fin 6, (trace k).2 = 0 := by decide

def fourierSum (a b : Fin 6) : Int × Int :=
  (List.range 6).foldl (fun acc g =>
    add acc (zpow ((b.val + 6 - a.val)*g))) (0,0)

theorem finite_orthogonality : ∀ a b : Fin 6,
    fourierSum a b = if a=b then (6,0) else (0,0) := by decide

#print axioms root_table_mul
#print axioms trace_rational
#print axioms finite_orthogonality
end WST.Hodge.RationalFourier
