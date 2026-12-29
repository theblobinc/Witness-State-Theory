import HodgeCubeCupChainEvaluation
import HodgeSingularPointCupCocycle
import HodgeCubeCollarCycle
import HodgeSupportedSingularCap
import Mathlib.Tactic.Linarith
/-! Actual ordered coordinate cube cup factors through the genuine
coordinate-collar chain-sum quotient, is closed there, and evaluates
+1 on the actual signed cube collar generator (0<epsilon<1/2).
This is the concrete relative cocycle/normalization prerequisite;
transfer to the full union pair and rank-one orientation are separate. -/
namespace WST.Hodge.CubeCollarCupFunctional
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial BigOperators
open WST.Hodge.SingularAlexanderWhitney (Coeff Chains Cochain singularSet SingularSimplex generator)
open WST.Hodge.SingularPointCup (pointVertex orderedPointCup orderedPointCup_eval)
open WST.Hodge.SingularPointCupCocycle (orderedPointCup_cocycle)
open WST.Hodge.RelativeSingularCohomology (absC subC inc inclusion imageSub)
open WST.Hodge.SupportedSingularCap (inc_generator incSSet)
open WST.Hodge.CubeSimplexGeometry (cubeTop)
open WST.Hodge.CubeSignedFaces (cubeChainMap)
open WST.Hodge.CubeCupSimplexEvaluation (cubeStep cubeOrientationCup)
open WST.Hodge.CubeCupChainEvaluation (cube_orientation_chain_eval)
open WST.Hodge.CubeCollarCycle
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

theorem pointVertex_inclusion (T : TopCat.{0}) (S : Set T) {n : ℕ}
    (s : SingularSimplex (TopCat.of S) n) (j : Fin (n+1)) :
    pointVertex T ((incSSet T S).app _ s) j=
      (pointVertex (TopCat.of S) s j).val := rfl

theorem orderedPointCup_included_zero (T : TopCat.{0}) (S : Set T) (n : ℕ)
    (f : Fin (n+1) → T → ℤ) (i : Fin (n+1)) (c : ℤ)
    (h : ∀ x : S, f i x.val=c) :
    inc T S (n+1) ≫ orderedPointCup T n f=0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change orderedPointCup T n f (inc T S (n+1) (generator (TopCat.of S) s))=0
  let t : SingularSimplex T (n+1) := (incSSet T S).app _ s
  have hi : inc T S (n+1) (generator (TopCat.of S) s)=generator T t :=
    inc_generator T S (n+1) s
  have hz : (∏ k : Fin (n+1), (f k (pointVertex T t k.succ)-f k (pointVertex T t k.castSucc)))=0 := by
    apply Finset.prod_eq_zero (Finset.mem_univ i)
    change f i (pointVertex T ((incSSet T S).app _ s) i.succ)-
      f i (pointVertex T ((incSSet T S).app _ s) i.castSucc)=0
    rw [pointVertex_inclusion,pointVertex_inclusion,h,h,sub_self]
  exact (congrArg (fun x : Chains T (n+1) => orderedPointCup T n f x) hi).trans
    ((orderedPointCup_eval T n f t).trans hz)

theorem cubeStep_plus (d : ℕ) (ε : ℝ) (hε : ε<1/2) (i : Fin d)
    (x : plusCollar ε i) : cubeStep d i x.val=1 := by
  have hx : 1-ε < (x.val i).weights 1 := x.property
  have he : (1/2 : ℝ)<1-ε := by linarith
  exact if_pos (lt_trans he hx)

theorem cubeStep_minus (d : ℕ) (ε : ℝ) (hε : ε<1/2) (i : Fin d)
    (x : minusCollar ε i) : cubeStep d i x.val=0 := by
  have hx : (x.val i).weights 1<ε := x.property
  exact if_neg (not_lt_of_ge (le_of_lt (lt_trans hx hε)))

theorem collarDenom_killed (n : ℕ) (ε : ℝ) (hε : ε<1/2) :
    collarDenom (n+1) ε (n+1) ≤ LinearMap.ker (cubeOrientationCup n).hom := by
  unfold collarDenom
  refine iSup_le fun i => sup_le ?_ ?_
  · rintro z ⟨x,rfl⟩
    change cubeOrientationCup n (inc (cubeTop (n+1)) (plusCollar ε i) (n+1) x)=0
    exact congrArg (fun g : Chains (TopCat.of (plusCollar (d := n+1) ε i)) (n+1) ⟶ Coeff => g x)
      (orderedPointCup_included_zero (cubeTop (n+1)) (plusCollar ε i) n
        (cubeStep (n+1)) i 1 (cubeStep_plus (n+1) ε hε i))
  · rintro z ⟨x,rfl⟩
    change cubeOrientationCup n (inc (cubeTop (n+1)) (minusCollar ε i) (n+1) x)=0
    exact congrArg (fun g : Chains (TopCat.of (minusCollar (d := n+1) ε i)) (n+1) ⟶ Coeff => g x)
      (orderedPointCup_included_zero (cubeTop (n+1)) (minusCollar ε i) n
        (cubeStep (n+1)) i 0 (cubeStep_minus (n+1) ε hε i))

local instance collarModule (d : ℕ) (ε : ℝ) (n : ℕ) : Module ℤ (collarChains d ε n) :=
  Submodule.Quotient.module (collarDenom d ε n)

def collarCupFunctional (n : ℕ) (ε : ℝ) (hε : ε<1/2) :
    (collarComplex (n+1) ε).X (n+1) ⟶ Coeff :=
  ModuleCat.ofHom ((collarDenom (n+1) ε (n+1)).liftQ
    (cubeOrientationCup n).hom (collarDenom_killed n ε hε))

theorem collarCupFunctional_projection (n : ℕ) (ε : ℝ) (hε : ε<1/2) :
    (collarProjection (n+1) ε).f (n+1) ≫ collarCupFunctional n ε hε=cubeOrientationCup n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

theorem collarCupFunctional_closed (n : ℕ) (ε : ℝ) (hε : ε<1/2) :
    (collarComplex (n+1) ε).d (n+2) (n+1) ≫ collarCupFunctional n ε hε=0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (collarDenom (n+1) ε (n+2)).mkQ_surjective z
  change cubeOrientationCup n ((absC (cubeTop (n+1))).d (n+2) (n+1) x)=0
  exact congrArg (fun g : Chains (cubeTop (n+1)) (n+2) ⟶ Coeff => g x)
    (orderedPointCup_cocycle (cubeTop (n+1)) n (cubeStep (n+1)))

theorem collarCupFunctional_unit (n : ℕ) (ε : ℝ) (hε : ε<1/2) :
    collarCupFunctional n ε hε (cubeCollarGenerator n ε (1 : ℤ))=1 := by
  change (cubeChainMap (n+1) ≫ cubeOrientationCup n) (1 : ℤ)=1
  exact cube_orientation_chain_eval n

#print axioms pointVertex_inclusion
#print axioms orderedPointCup_included_zero
#print axioms cubeStep_plus
#print axioms cubeStep_minus
#print axioms collarDenom_killed
#print axioms collarCupFunctional
#print axioms collarCupFunctional_projection
#print axioms collarCupFunctional_closed
#print axioms collarCupFunctional_unit
end
end WST.Hodge.CubeCollarCupFunctional
