import Init

/-! Finite support draft: sorted character census for degrees eight and nine.
No geometric statements, no rank matrix certificate, no compile receipt.
The multiset counts use permutation multiplicities; sorting invariance
is a separate mathematical fact. -/
namespace WST.Hodge.HigherConeSupport

set_option maxRecDepth 4096
set_option maxHeartbeats 0

def sortedTuples : Nat → Nat → Nat → List (List Nat)
  | 0, _, _ => [[]]
  | n + 1, m, lo =>
    (List.range (m-lo)).flatMap fun k =>
      (sortedTuples n m (lo+k)).map fun t => (lo+k)::t

def units (m : Nat) : List Nat :=
  (List.range m).filter fun k => Nat.gcd k m == 1

def isHodge (m : Nat) (a : List Nat) : Bool :=
  (units m).all fun k =>
    (a.map fun j => (k*j)%m).foldl (·+·) 0 == 3*m

def hasPair (m : Nat) : List Nat → Bool
  | [] => false
  | a::xs => xs.any (fun b => a+b == m) || hasPair m xs

def residual (m : Nat) : List (List Nat) :=
  (sortedTuples 6 m 1).filter fun a => isHodge m a && !hasPair m a

theorem octic_residual :
    residual 8 = [[1,1,5,5,6,6],[2,2,3,3,7,7]] := by decide

theorem nonic_residual : residual 9 = [] := by decide

theorem octic_permutation_count : 2*(720/(2*2*2)) = (180 : Nat) := by decide

#print axioms octic_residual
#print axioms nonic_residual
#print axioms octic_permutation_count
end WST.Hodge.HigherConeSupport
