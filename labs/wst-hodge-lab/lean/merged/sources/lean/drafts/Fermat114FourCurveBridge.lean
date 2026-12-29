import Mathlib

/-! Exact finite arithmetic for the alternative four-curve construction.
The geometric premises are separate: the four-curve class must have been
realized and the join, surface and complementary cancellation rules must be
justified by geometric correspondences, not by arithmetic alone. -/
namespace WST.Fermat114FourCurveBridge

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def beta : List Nat := [39,80,109,5,108,1,43,103,82,25,32,57]
def surfaceWord : List Nat := [6,63,102,57]
def carrier : List Nat := [39,57,63,80,103,1,25,43,57,102]

def hodgeCheck (a : List Nat) : Bool :=
  decide (a.length % 2 = 0) &&
  a.all (fun x => decide (0 < x ∧ x < 114)) &&
  (List.range 114).all (fun t =>
    if Nat.gcd t 114 = 1 then
      decide ((a.map (fun x => (t*x)%114)).sum = (a.length/2)*114)
    else true)

theorem betaHodge : hodgeCheck beta = true := by decide
theorem surfaceHodge : hodgeCheck surfaceWord = true := by decide
theorem carrierHodge : hodgeCheck carrier = true := by decide

/-- Exact equality of residue multisets. -/
theorem bridgePerm :
    (carrier ++ [5,109,6,108,32,82]).Perm (beta ++ surfaceWord) := by decide

/-- The four-curve construction reduces to the established degree-114
carrier by a single surface and three complementary pair deletions. -/
theorem fourCurve_to_carrier
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck a = true → R a)
    (fourCurve : R beta)
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 114 → R (a ++ [x,114-x]) → R a) :
    R carrier := by
  have s : R surfaceWord := surface surfaceWord (by decide) surfaceHodge
  have h1 := perm bridgePerm (join fourCurve s)
  have h2 : R (carrier ++ [5,109,6,108]) :=
    cancel (x := 32) (by decide) (by decide) h1
  have h3 : R (carrier ++ [5,109]) :=
    cancel (x := 6) (by decide) (by decide) h2
  exact cancel (a := carrier) (x := 5) (by decide) (by decide) h3

#print axioms betaHodge
#print axioms surfaceHodge
#print axioms carrierHodge
#print axioms bridgePerm
#print axioms fourCurve_to_carrier

end WST.Fermat114FourCurveBridge
