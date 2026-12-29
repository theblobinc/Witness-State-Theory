import HodgeSingularAlexanderWhitney
import Mathlib.Data.Fintype.BigOperators
/-! Ordered Alexander–Whitney cup of integral singular 1-cochains.
The evaluation of the actual iterated cup cochain on any actual
singular simplex is the ordered product of its consecutive edge
evaluations. No coboundary Leibniz identity, cocycle assertion, collar
quotient, or orientation generator is asserted in this module. -/
namespace WST.Hodge.OrderedSingularCup
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial BigOperators
open WST.Hodge.SingularAlexanderWhitney
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000

theorem cup_generator (T : TopCat) (p q : ℕ) (a : Cochain T p) (b : Cochain T q)
    (s : SingularSimplex T (p+q)) :
    cup T p q a b (generator T s) =
      a (generator T (restrict T (front p q) s)) *
      b (generator T (restrict T (back p q) s)) := by
  have h := congrArg (fun f : Coeff ⟶ Coeff => f (1 : ℤ))
    (cup_on_summand T p q a b s)
  simpa [cupSummand,generator] using h

def edge (n : ℕ) (i : Fin n) : SimplexCategory.mk 1 ⟶ SimplexCategory.mk n :=
  interval 1 n i.val (by omega)

theorem edge_front (n : ℕ) (i : Fin n) :
    edge n i ≫ front n 1 = edge (n+1) i.castSucc := by
  ext j
  change 0+(i.val+j.val)=i.val+j.val
  omega

theorem edge_last (n : ℕ) : back n 1=edge (n+1) (Fin.last n) := by
  ext j
  rfl

theorem edge_one : edge 1 (0 : Fin 1)=𝟙 (SimplexCategory.mk 1) := by decide

theorem restrict_edge_one (T : TopCat) (s : SingularSimplex T 1) :
    restrict T (edge 1 (0 : Fin 1)) s=s := by
  rw [edge_one]
  unfold restrict
  simp

-- A left-associated nonempty ordered cup, so the degree is exactly n+1.
def orderedCup (T : TopCat) (n : ℕ) :
    (Fin (n+1) → Cochain T 1) → Cochain T (n+1) :=
  Nat.rec (motive := fun k => (Fin (k+1) → Cochain T 1) → Cochain T (k+1))
    (fun a => a 0)
    (fun k ih a => cup T (k+1) 1 (ih (fun i => a i.castSucc)) (a (Fin.last (k+1)))) n

theorem orderedCup_succ (T : TopCat) (n : ℕ) (a : Fin (n+1+1) → Cochain T 1) :
    orderedCup T (n+1) a =
      cup T (n+1) 1 (orderedCup T n (fun i => a i.castSucc)) (a (Fin.last (n+1))) := rfl

theorem orderedCup_eval (T : TopCat) (n : ℕ)
    (a : Fin (n+1) → Cochain T 1) (s : SingularSimplex T (n+1)) :
    (orderedCup T n a (generator T s) : ℤ)=
      ∏ i : Fin (n+1), (a i (generator T (restrict T (edge (n+1) i) s)) : ℤ) := by
  induction n with
  | zero =>
    rw [Fin.prod_univ_one,restrict_edge_one]
    rfl
  | succ n ih =>
    rw [orderedCup_succ,cup_generator,Fin.prod_univ_castSucc]
    rw [ih]
    rw [edge_last]
    congr 1
    apply Finset.prod_congr rfl
    intro i hi
    rw [restrict_comp,edge_front]

#print axioms cup_generator
#print axioms edge_front
#print axioms edge_last
#print axioms edge_one
#print axioms restrict_edge_one
#print axioms orderedCup
#print axioms orderedCup_eval
end
end WST.Hodge.OrderedSingularCup
