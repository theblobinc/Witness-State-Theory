import HodgeProjectiveCohomologyEvaluation
import HodgeCubeLocalCohomologyConcentration
import HodgeCubeLocalRankOne

/-! The genuine closed ordered cube orientation functional is an
actual relative integral cocycle. Its actual cohomology class evaluates
to +1 on the genuine original ordered local homology class and is
the unique such top class. This supplies the oriented point-support
cohomology generator rather than an arbitrary rank-one equivalence. -/
namespace WST.Hodge.CubeLocalOrderedCohomology
open CategoryTheory Limits
open WST.Hodge.ModuleCatConnecting WST.Hodge.ProjectiveHomologySplitting
open WST.Hodge.ProjectiveHomologyDual WST.Hodge.ProjectiveCohomologyEvaluation
open WST.Hodge.SmallRelativeIntegralCochains WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeLocalCohomologyConcentration WST.Hodge.CubeLocalRankOne
open WST.Hodge.CubePunctureChainOrientation WST.Hodge.CubePuncturePrimitive
open WST.Hodge.CubePuncturePairSupport WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubeRadialPair WST.Hodge.AffineSingularBoundary
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

abbrev PC (n : ℕ) := dualComplex (punctureC n)

def orientedCochainMap (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    Coeff ⟶ (PC n).X (n+1) :=
  ModuleCat.ofHom (LinearMap.toSpanSingleton ℤ _ (punctureOrientationFunctional n ε hp hε).hom)

theorem orientedCochainMap_closed (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    orientedCochainMap n ε hp hε ≫ (PC n).d (n+1) (n+2) = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro a
  change (a • (punctureOrientationFunctional n ε hp hε).hom).comp
    ((punctureC n).d (n+2) (n+1)).hom = 0
  apply LinearMap.ext
  intro y
  have hy := congrArg (fun f : (punctureC n).X (n+2) ⟶ Coeff => f y)
    (punctureOrientation_closed n ε hp hε)
  change a • punctureOrientationFunctional n ε hp hε
    ((punctureC n).d (n+2) (n+1) y) = 0
  change punctureOrientationFunctional n ε hp hε ((punctureC n).d (n+2) (n+1) y) = 0 at hy
  rw [hy,smul_zero]

def orientedCocycleLift (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    Coeff ⟶ (PC n).cycles (n+1) :=
  (PC n).liftCycles' (orientedCochainMap n ε hp hε) (n+2) rfl
    (orientedCochainMap_closed n ε hp hε)

def orientedCocycle (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (PC n).cycles (n+1) := orientedCocycleLift n ε hp hε 1

theorem orientedCocycle_cochain (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    cycleCochain (punctureC n) (n+1) (orientedCocycle n ε hp hε) =
      (punctureOrientationFunctional n ε hp hε).hom := by
  have he : orientedCocycleLift n ε hp hε ≫ (PC n).iCycles (n+1) =
      orientedCochainMap n ε hp hε := by
    unfold orientedCocycleLift
    apply HomologicalComplex.liftCycles_i
  have hh := congrArg (fun f : Coeff ⟶ (PC n).X (n+1) => f 1) he
  exact hh.trans (LinearMap.toSpanSingleton_apply_one ℤ
    ((punctureC n).X (n+1) →ₗ[ℤ] ℤ) (punctureOrientationFunctional n ε hp hε).hom)

def orderedTopClass (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (PC n).homology (n+1) := (PC n).homologyπ (n+1) (orientedCocycle n ε hp hε)

theorem orderedTopClass_eval (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (localDualIso n (n+1)).hom (orderedTopClass n ε hp hε)
      (punctureClass n ε hp hε) = 1 := by
  change (actualCohomologyDualIso (punctureC n)
    (relative_degree_projective (X n) (puncturedSet n)) (homology_projective n) (n+1)).hom
      ((PC n).homologyπ (n+1) (orientedCocycle n ε hp hε))
      ((punctureC n).homologyπ (n+1) (punctureCycleLift n ε hp hε 1)) = 1
  rw [actualCohomologyDual_eval,orientedCocycle_cochain]
  have h := congrArg (fun f : Coeff ⟶ (punctureC n).X (n+1) => f 1)
    (punctureCycleLift_beta n ε hp hε)
  change (punctureC n).iCycles (n+1) (punctureCycleLift n ε hp hε 1) =
    punctureGenerator n 1 at h
  rw [h]
  exact punctureOrientation_unit n ε hp hε

def orderedHomologyEquiv (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (punctureC n).homology (n+1) ≃ₗ[ℤ] ℤ :=
  (isoAddEquiv (actualLocalOrientedIso n ε hp hε)).toIntLinearEquiv

theorem orderedHomologyEquiv_inv_one (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (orderedHomologyEquiv n ε hp hε).symm 1 = punctureClass n ε hp hε := rfl

def orderedCohomologyEquiv (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (PC n).homology (n+1) ≃ₗ[ℤ] ℤ :=
  ((isoAddEquiv (localDualIso n (n+1))).toIntLinearEquiv).trans
    (dualIntEquiv (orderedHomologyEquiv n ε hp hε))

theorem orderedCohomologyEquiv_eval (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (v : (PC n).homology (n+1)) :
    orderedCohomologyEquiv n ε hp hε v =
      (localDualIso n (n+1)).hom v (punctureClass n ε hp hε) := rfl

theorem orderedTopClass_unique (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (v : (PC n).homology (n+1))
    (hv : (localDualIso n (n+1)).hom v (punctureClass n ε hp hε) = 1) :
    v = orderedTopClass n ε hp hε := by
  apply (orderedCohomologyEquiv n ε hp hε).injective
  rw [orderedCohomologyEquiv_eval,orderedCohomologyEquiv_eval,hv,orderedTopClass_eval]

theorem orderedTopClass_inv_one (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (orderedCohomologyEquiv n ε hp hε).symm 1 = orderedTopClass n ε hp hε := by
  apply orderedTopClass_unique n ε hp hε
  rw [← orderedCohomologyEquiv_eval,LinearEquiv.apply_symm_apply]

theorem punctureClass_independent_radius (n : ℕ) (ε δ : ℝ)
    (hp : 0 < ε) (hε : ε < 1/2) (hq : 0 < δ) (hδ : δ < 1/2) :
    punctureClass n ε hp hε = punctureClass n δ hq hδ := by
  have h : punctureCycleLift n ε hp hε = punctureCycleLift n δ hq hδ := by
    apply (cancel_mono ((punctureC n).iCycles (n+1))).mp
    rw [punctureCycleLift_beta,punctureCycleLift_beta]
  unfold punctureClass punctureClassMap
  rw [h]

theorem orderedTopClass_independent_radius (n : ℕ) (ε δ : ℝ)
    (hp : 0 < ε) (hε : ε < 1/2) (hq : 0 < δ) (hδ : δ < 1/2) :
    orderedTopClass n ε hp hε = orderedTopClass n δ hq hδ := by
  apply orderedTopClass_unique n δ hq hδ
  rw [← punctureClass_independent_radius n ε δ hp hε hq hδ,orderedTopClass_eval]

#print axioms orientedCochainMap_closed
#print axioms orientedCocycle_cochain
#print axioms orderedTopClass_eval
#print axioms orderedHomologyEquiv_inv_one
#print axioms orderedCohomologyEquiv_eval
#print axioms orderedTopClass_unique
#print axioms orderedTopClass_inv_one
#print axioms punctureClass_independent_radius
#print axioms orderedTopClass_independent_radius
end
end WST.Hodge.CubeLocalOrderedCohomology
