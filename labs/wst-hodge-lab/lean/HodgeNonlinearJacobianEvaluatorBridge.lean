import HodgeNonlinearSixJacobianMatrix
import HodgeNonlinearBlockJacobianArithmetic
import Mathlib.Tactic.NormNum
/-! Connect the custom symbolic Leibniz evaluator to the independent
Mathlib Matrix.det endpoint through the same two 3×3 determinants.
The factor summation is symbolic, not an expansion of the six-variable
polynomials. The explicit sparse polynomial derivative matrix is then
instantiated from the four qualified defining-equation blocks, with
the unscaled cubic pair complement. Evaluation uses any commutative
coefficient ring and supplied variables; geometric residue comparison,
field action and rank remain separate. -/
namespace WST.Hodge.NonlinearJacobianEvaluatorBridge
open WST.Hodge.NonlinearSixJacobianTerms
  (Term smallPerms perms sign invCount blockKey evalTerm factorTerms fullTerms layout family_eval_factorization Layout)
open WST.Hodge.NonlinearSixJacobianMatrix (actualMatrix family_matrix_det)
open WST.Hodge.NonlinearFamilyProfiles (Family blocks)
open WST.Hodge.NonlinearIntegralBlockProfiles (Kind Poly polyTimes)
open WST.Hodge.NonlinearBlockJacobianArithmetic (equations derivative pa pb pc)
open Matrix
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

def leftMatrix {R : Type} [CommRing R] (x : Nat → R) : Matrix (Fin 3) (Fin 3) R :=
  fun i j => x (3*i.val+j.val)
def rightMatrix {R : Type} [CommRing R] (x : Nat → R) : Matrix (Fin 3) (Fin 3) R :=
  fun i j => x (9+3*i.val+j.val)

def leftTerm {R : Type} [CommRing R] (x : Nat → R) (p : List Nat) : R :=
  (sign p : R)*(((List.range 3).zip p).map (fun ij => x (3*ij.1+ij.2))).prod

def rightTerm {R : Type} [CommRing R] (x : Nat → R) (p : List Nat) : R :=
  (sign p : R)*(((List.range 3).zip p).map (fun ij => x (9+3*ij.1+ij.2))).prod

theorem small_perms_exact : smallPerms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]] := by decide

theorem left_sum_det {R : Type} [CommRing R] (x : Nat → R) :
    (smallPerms.map (leftTerm x)).sum=(leftMatrix x).det := by
  rw [small_perms_exact,Matrix.det_fin_three]
  have hr : List.range 3=[0,1,2] := by decide
  norm_num [leftTerm,leftMatrix,sign,invCount,hr] <;> ring

theorem right_sum_det {R : Type} [CommRing R] (x : Nat → R) :
    (smallPerms.map (rightTerm x)).sum=(rightMatrix x).det := by
  rw [small_perms_exact,Matrix.det_fin_three]
  have hr : List.range 3=[0,1,2] := by decide
  norm_num [rightTerm,rightMatrix,sign,invCount,hr] <;> ring

def pairTerm (l : Layout) (p q : List Nat) : Term :=
  ⟨blockKey p q,-l.secondScale*sign p*sign q,1⟩

theorem pair_eval {R : Type} [CommRing R] (x : Nat → R) (I : R)
    (l : Layout) (p q : List Nat) :
    evalTerm x I (pairTerm l p q) =
      (-(l.secondScale : R)*I)*leftTerm x p*rightTerm x q := by
  have hL : (x ∘ fun ij : Nat × Nat => 3*ij.1+ij.2) = (fun ij => x (3*ij.1+ij.2)) := rfl
  have hR : (x ∘ fun ij : Nat × Nat => 9+3*ij.1+ij.2) = (fun ij => x (9+3*ij.1+ij.2)) := rfl
  simp only [evalTerm,pairTerm,blockKey,List.map_append,List.prod_append,List.map_map,
    hL,hR,leftTerm,rightTerm,Int.cast_mul,Int.cast_neg,pow_one]
  ring

theorem inner_sum {R : Type} [CommRing R] (x : Nat → R) (I : R)
    (l : Layout) (p : List Nat) (qs : List (List Nat)) :
    ((qs.flatMap (fun q => [pairTerm l p q,pairTerm l p q])).map (evalTerm x I)).sum =
      (2*(-(l.secondScale : R)*I))*leftTerm x p*(qs.map (rightTerm x)).sum := by
  induction qs with
  | nil => simp
  | cons q qs ih =>
    simp only [List.flatMap_cons,List.map_append,List.sum_append,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero]
    rw [pair_eval,ih]
    ring

theorem outer_sum {R : Type} [CommRing R] (x : Nat → R) (I : R)
    (l : Layout) (ps qs : List (List Nat)) :
    ((ps.flatMap (fun p => qs.flatMap (fun q => [pairTerm l p q,pairTerm l p q]))).map (evalTerm x I)).sum =
      (2*(-(l.secondScale : R)*I))*(ps.map (leftTerm x)).sum*(qs.map (rightTerm x)).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    simp only [List.flatMap_cons,List.map_append,List.sum_append,List.map_cons,List.sum_cons]
    rw [inner_sum,ih]
    ring

theorem factor_eval_det {R : Type} [CommRing R] (x : Nat → R) (I : R) (l : Layout) :
    ((factorTerms l).map (evalTerm x I)).sum =
      (-2*I*(l.secondScale : R))*(leftMatrix x).det*(rightMatrix x).det := by
  change ((smallPerms.flatMap (fun p => smallPerms.flatMap (fun q =>
    [pairTerm l p q,pairTerm l p q]))).map (evalTerm x I)).sum=_
  rw [outer_sum,left_sum_det,right_sum_det]
  ring

theorem custom_matrix_det {R : Type} [CommRing R] (x : Nat → R) (I : R) (f : Family) :
    ((fullTerms (layout f)).map (evalTerm x I)).sum =
      (actualMatrix (layout f) (leftMatrix x) (rightMatrix x) I).det := by
  rw [family_eval_factorization, factor_eval_det, family_matrix_det]

def entries {R : Type} [CommRing R] (L H : Matrix (Fin 3) (Fin 3) R) : Nat → R :=
  fun n => if n<9 then L ⟨n/3%3,by omega⟩ ⟨n%3,by omega⟩
    else H ⟨(n-9)/3%3,by omega⟩ ⟨(n-9)%3,by omega⟩

theorem fin3_cases : ∀ i : Fin 3, i=0 ∨ i=1 ∨ i=2 := by decide

theorem entries_left {R : Type} [CommRing R] (L H : Matrix (Fin 3) (Fin 3) R) :
    leftMatrix (entries L H)=L := by
  ext i j
  rcases fin3_cases i with h|h|h <;> subst i
  all_goals rcases fin3_cases j with h|h|h <;> subst j <;> rfl

theorem entries_right {R : Type} [CommRing R] (L H : Matrix (Fin 3) (Fin 3) R) :
    rightMatrix (entries L H)=H := by
  ext i j
  rcases fin3_cases i with h|h|h <;> subst i
  all_goals rcases fin3_cases j with h|h|h <;> subst j <;> rfl

theorem arbitrary_blocks_det {R : Type} [CommRing R] (L H : Matrix (Fin 3) (Fin 3) R)
    (I : R) (f : Family) :
    ((fullTerms (layout f)).map (evalTerm (entries L H) I)).sum =
      (actualMatrix (layout f) L H I).det := by
  rw [custom_matrix_det,entries_left,entries_right]

-- Exact sparse polynomial interpretation: n*mu^u*k^v times x0^a*x1^b*x2^c.
def evalPoly {R : Type} [CommRing R] (mu k : R) (x : Fin 3 → R) (p : Poly) : R :=
  (p.map (fun t => (t.2.1 : R)*mu^t.2.2.1*k^t.2.2.2*
    x 0^t.1.1*x 1^t.1.2.1*x 2^t.1.2.2)).sum

def sparseJac {R : Type} [CommRing R] (mu k : R) (x : Fin 3 → R)
    (qgs : Poly × Poly × Poly) : Matrix (Fin 3) (Fin 3) R :=
  fun i j => evalPoly mu k x (derivative
    (if i=0 then qgs.1 else if i=1 then qgs.2.1 else qgs.2.2) j)

-- Cubic-triple-pair uses the unscaled abc block; the actual
-- complement row has multiplier three, already tracked by layout.
def cubicUnscaled : Poly × Poly × Poly :=
  let qgs := equations .d
  (qgs.1,qgs.2.1,polyTimes (polyTimes pa pb) pc)

def leftEquations (f : Family) : Poly × Poly × Poly :=
  if f=.cubicTriplePair then cubicUnscaled else equations (blocks f).1
def rightEquations (f : Family) : Poly × Poly × Poly :=
  if f=.cubicTriplePair then cubicUnscaled else equations (blocks f).2.1

def leftJac {R : Type} [CommRing R] (mu k : R) (x : Fin 3 → R)
    (f : Family) : Matrix (Fin 3) (Fin 3) R := sparseJac mu k x (leftEquations f)
def rightJac {R : Type} [CommRing R] (mu k : R) (x : Fin 3 → R)
    (f : Family) : Matrix (Fin 3) (Fin 3) R := sparseJac mu k x (rightEquations f)

theorem sparse_family_det {R : Type} [CommRing R] (mu k I : R) (x y : Fin 3 → R) (f : Family) :
    ((fullTerms (layout f)).map (evalTerm (entries (leftJac mu k x f) (rightJac mu k y f)) I)).sum =
      (actualMatrix (layout f) (leftJac mu k x f) (rightJac mu k y f) I).det :=
  arbitrary_blocks_det _ _ _ _

#print axioms small_perms_exact
#print axioms left_sum_det
#print axioms right_sum_det
#print axioms pair_eval
#print axioms inner_sum
#print axioms outer_sum
#print axioms factor_eval_det
#print axioms custom_matrix_det
#print axioms fin3_cases
#print axioms entries_left
#print axioms entries_right
#print axioms arbitrary_blocks_det
#print axioms sparse_family_det
end WST.Hodge.NonlinearJacobianEvaluatorBridge
