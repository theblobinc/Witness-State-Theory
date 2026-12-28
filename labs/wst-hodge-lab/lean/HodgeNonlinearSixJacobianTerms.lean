import Mathlib.Data.List.Nodup
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import HodgeNonlinearFamilyProfiles
/-! Compact formal six-coordinate Leibniz determinant factorization
for the nine published split defining-equation families. Each nonzero
cell is a formal derivative variable (one of eighteen) with an
integer multiplier and power of i. The 720 signed permutations have
72 supported terms; their exact formal monomial multiset equals the
two copies of -i times the product of the two 3×3 determinants (with
the cubic-pair complement scale where applicable). The right cyclic
coordinate order and the interleaved Aoki-Shioda row order are exact.
No geometric residue theorem, field projection or rank. -/
namespace WST.Hodge.NonlinearSixJacobianTerms
open WST.Hodge.NonlinearFamilyProfiles (Family)
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

structure Layout where
  reordered : Bool
  cyclic : Bool
  secondScale : Int
  deriving DecidableEq

def standard : Layout := ⟨false,false,1⟩
def aokiOrder : Layout := ⟨true,false,1⟩
def cyclicOrder : Layout := ⟨false,true,1⟩
def cubicScale : Layout := ⟨false,false,3⟩

def layout : Family → Layout
  | .aokiShioda => aokiOrder
  | .cubicTripleLinear => cyclicOrder
  | .cubicTriplePair => cubicScale
  | _ => standard

-- Actual row order: q,g,p,h,s+i*t,c*(s-i*t), with the two-row
-- interleaving for Aoki-Shioda. Derivative roles are q,g,s,p,h,t.
def rowOrder (l : Layout) : List Nat :=
  if l.reordered then [0,1,4,5,2,3] else [0,1,2,3,4,5]

structure Cell where
  varIndex : Nat
  coefficient : Int
  imagPower : Nat
  deriving DecidableEq

-- Left physical coordinates x0,x1,x2; right (x3,x4,x5), or
-- the even cyclic order (x5,x3,x4). 0..17 addresses index the
-- six derivative roles with three local coordinates each.
def cell (l : Layout) (row col : Nat) : Option Cell :=
  let right := 3 ≤ col
  let j := if right then if l.cyclic then (col-3+1)%3 else col-3 else col
  let r := (rowOrder l)[row]?.getD 6
  if r<2 then
    if right then none else some ⟨3*r+j,1,0⟩
  else if r<4 then
    if right then some ⟨3*(r+1)+j,1,0⟩ else none
  else if r<6 then
    let c := if r=5 then l.secondScale else 1
    if right then some ⟨15+j,if r=5 then -c else c,1⟩
    else some ⟨6+j,c,0⟩
  else none

def perms : Nat → List Nat → List (List Nat)
  | 0,_ => [[]]
  | n+1,xs => xs.flatMap (fun x => (perms n (xs.erase x)).map (fun p => x::p))

def invCount : List Nat → Nat
  | [] => 0
  | x::xs => (xs.filter (fun y => y<x)).length+invCount xs
def sign (p : List Nat) : Int := if invCount p%2=0 then 1 else -1

def rawCells (l : Layout) (p : List Nat) : List Cell :=
  ((List.range 6).zip p).filterMap (fun rc => cell l rc.1 rc.2)

structure Term where
  varIndices : List Nat
  coefficient : Int
  imagPower : Nat
  deriving DecidableEq

def canonical (cs : List Cell) : List Nat :=
  (List.range 18).filter (fun i => cs.any (fun c => c.varIndex=i))

def fullTerm (l : Layout) (p : List Nat) : Option Term :=
  let cs := rawCells l p
  if cs.length=6 then
    some ⟨canonical cs,sign p*(cs.map Cell.coefficient).prod,(cs.map Cell.imagPower).sum⟩
  else none

def fullPerms : List (List Nat) := perms 6 (List.range 6)
def smallPerms : List (List Nat) := perms 3 (List.range 3)
def fullTerms (l : Layout) : List Term := fullPerms.filterMap (fullTerm l)

def blockKey (p q : List Nat) : List Nat :=
  ((List.range 3).zip p).map (fun x => 3*x.1+x.2) ++
  ((List.range 3).zip q).map (fun x => 9+3*x.1+x.2)

def factorTerms (l : Layout) : List Term :=
  smallPerms.flatMap (fun p => smallPerms.flatMap (fun q =>
    let t : Term := ⟨blockKey p q,-l.secondScale*sign p*sign q,1⟩
    [t,t]))

def supportedCanonical (l : Layout) : Bool :=
  fullPerms.all (fun p =>
    let cs := rawCells l p
    if cs.length=6 then decide ((cs.map Cell.varIndex).Perm (canonical cs)) else true)

theorem permutation_counts : fullPerms.length=720 ∧ smallPerms.length=6 := by decide
theorem standard_support : supportedCanonical standard=true := by decide
theorem aoki_support : supportedCanonical aokiOrder=true := by decide
theorem cyclic_support : supportedCanonical cyclicOrder=true := by decide
theorem cubic_support : supportedCanonical cubicScale=true := by decide

theorem standard_terms : (fullTerms standard).Perm (factorTerms standard) := by decide
theorem aoki_terms : (fullTerms aokiOrder).Perm (factorTerms aokiOrder) := by decide
theorem cyclic_terms : (fullTerms cyclicOrder).Perm (factorTerms cyclicOrder) := by decide
theorem cubic_terms : (fullTerms cubicScale).Perm (factorTerms cubicScale) := by decide

theorem family_term_equivalence (f : Family) :
    (fullTerms (layout f)).Perm (factorTerms (layout f)) := by
  cases f
  · exact aoki_terms
  · exact standard_terms
  · exact cyclic_terms
  · exact cubic_terms
  · exact standard_terms
  · exact standard_terms
  · exact standard_terms
  · exact standard_terms
  · exact standard_terms

theorem family_support_canonical (f : Family) : supportedCanonical (layout f)=true := by
  cases f
  · exact aoki_support
  · exact standard_support
  · exact cyclic_support
  · exact cubic_support
  · exact standard_support
  · exact standard_support
  · exact standard_support
  · exact standard_support
  · exact standard_support

theorem supported_count (f : Family) : (fullTerms (layout f)).length=72 := by
  cases f <;> decide

-- Exact formal polynomial monomial multisets can be evaluated in any
-- supplied commutative ring (in particular a formal polynomial ring).
def evalTerm {R : Type} [CommRing R] (x : Nat → R) (I : R) (t : Term) : R :=
  (t.coefficient : R) * I^t.imagPower * (t.varIndices.map x).prod

theorem perm_sum {R : Type} [CommRing R] {xs ys : List Term}
    (h : xs.Perm ys) (e : Term → R) : (xs.map e).sum=(ys.map e).sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp [add_assoc,add_comm,add_left_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem family_eval_factorization {R : Type} [CommRing R] (f : Family)
    (x : Nat → R) (I : R) :
    ((fullTerms (layout f)).map (evalTerm x I)).sum =
      ((factorTerms (layout f)).map (evalTerm x I)).sum :=
  perm_sum (family_term_equivalence f) _

#print axioms permutation_counts
#print axioms standard_support
#print axioms aoki_support
#print axioms cyclic_support
#print axioms cubic_support
#print axioms standard_terms
#print axioms aoki_terms
#print axioms cyclic_terms
#print axioms cubic_terms
#print axioms family_term_equivalence
#print axioms family_support_canonical
#print axioms supported_count
#print axioms perm_sum
#print axioms family_eval_factorization
end WST.Hodge.NonlinearSixJacobianTerms
