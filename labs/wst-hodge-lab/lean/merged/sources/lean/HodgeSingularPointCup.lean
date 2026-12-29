import HodgeOrderedSingularCup
import HodgeSingularCapDifferential
/-! Actual endpoint point-functions and their integral singular
coboundaries. Every point function gives a genuine zero-cochain via the
singular coproduct, its first coboundary is a cocycle, and the actual
iterated ordered cup of these coboundaries evaluates on consecutive
vertices as the product of point-function differences. No assertion
that the iterated cup itself is a cocycle or descends to a collar
quotient is made here. -/
namespace WST.Hodge.SingularPointCup
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory Convexity
open scoped Simplicial BigOperators
open WST.Hodge.SingularAlexanderWhitney
open WST.Hodge.SingularCapDifferential (boundary boundary_generator)
open WST.Hodge.OrderedSingularCup (edge orderedCup orderedCup_eval)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def pointVertex (T : TopCat.{0}) {n : ℕ} (s : SingularSimplex T n) (j : Fin (n+1)) : T :=
  TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) s (StdSimplex.single j)

theorem pointVertex_restrict (T : TopCat.{0}) {m n : ℕ}
    (f : SimplexCategory.mk m ⟶ SimplexCategory.mk n) (s : SingularSimplex T n)
    (j : Fin (m+1)) :
    pointVertex T (restrict T f s) j = pointVertex T s (f.toOrderHom j) := by
  change (TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) s)
    ((StdSimplex.single j).map f.toOrderHom) =
      (TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) s)
        (StdSimplex.single (f.toOrderHom j))
  rw [StdSimplex.map_single]

def pointCochain (T : TopCat.{0}) (f : T → ℤ) : Cochain T 0 :=
  Sigma.desc (fun s => f (pointVertex T s 0) • (𝟙 Coeff))

theorem pointCochain_generator (T : TopCat.{0}) (f : T → ℤ) (s : SingularSimplex T 0) :
    pointCochain T f (generator T s)=f (pointVertex T s 0) := by
  have hm : (singularSet T).ιChainComplex (R := Coeff) s ≫ pointCochain T f =
      f (pointVertex T s 0) • (𝟙 Coeff) := by
    unfold pointCochain
    exact Sigma.ι_comp_desc _ _
  have h := congrArg (fun g : Coeff ⟶ Coeff => g (1 : ℤ)) hm
  simpa [generator] using h

def pointDifference (T : TopCat.{0}) (f : T → ℤ) : Cochain T 1 :=
  boundary T 0 ≫ pointCochain T f

theorem pointDifference_eval (T : TopCat.{0}) (f : T → ℤ) (s : SingularSimplex T 1) :
    pointDifference T f (generator T s)=f (pointVertex T s 1)-f (pointVertex T s 0) := by
  have h : boundary T 0 (generator T s)=
      generator T (restrict T (δ (0 : Fin 2)) s)-generator T (restrict T (δ (1 : Fin 2)) s) := by
    rw [boundary_generator,Fin.sum_univ_two]
    norm_num
    abel
  change pointCochain T f (boundary T 0 (generator T s))=_
  rw [h,map_sub,pointCochain_generator,pointCochain_generator,pointVertex_restrict,pointVertex_restrict]
  rfl

theorem pointDifference_cocycle (T : TopCat.{0}) (f : T → ℤ) :
    boundary T 1 ≫ pointDifference T f=0 := by
  have h : boundary T 1 ≫ boundary T 0=0 :=
    ((singularSet T).chainComplex Coeff).d_comp_d 2 1 0
  unfold pointDifference
  rw [←Category.assoc,h,zero_comp]

def orderedPointCup (T : TopCat.{0}) (n : ℕ) (f : Fin (n+1) → T → ℤ) :
    Cochain T (n+1) := orderedCup T n (fun i => pointDifference T (f i))

theorem orderedPointCup_eval (T : TopCat.{0}) (n : ℕ) (f : Fin (n+1) → T → ℤ)
    (s : SingularSimplex T (n+1)) :
    (orderedPointCup T n f (generator T s) : ℤ)=
      ∏ i : Fin (n+1), (f i (pointVertex T s i.succ)-f i (pointVertex T s i.castSucc)) := by
  unfold orderedPointCup
  rw [orderedCup_eval]
  apply Finset.prod_congr rfl
  intro i hi
  rw [pointDifference_eval,pointVertex_restrict,pointVertex_restrict]
  have h1 : (edge (n+1) i).toOrderHom (1 : Fin 2)=i.succ := by apply Fin.ext; rfl
  have h0 : (edge (n+1) i).toOrderHom (0 : Fin 2)=i.castSucc := by apply Fin.ext; rfl
  rw [h1,h0]

#print axioms pointVertex_restrict
#print axioms pointCochain_generator
#print axioms pointDifference
#print axioms pointDifference_eval
#print axioms pointDifference_cocycle
#print axioms orderedPointCup_eval
end
end WST.Hodge.SingularPointCup
