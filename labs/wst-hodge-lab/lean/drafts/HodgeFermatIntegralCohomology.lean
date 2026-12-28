import HodgeFermatSingularBetti
import Mathlib.LinearAlgebra.Quotient.Basic

/-! Actual integral degree-four singular cohomology as cocycles modulo
coboundaries, and evaluation on singular cycles modulo boundaries.
The universal coefficient isomorphism and the comparison with Mathlib's
categorical homology object are separate. -/
noncomputable section
namespace WST.Hodge.FermatIntegralCohomology
open CategoryTheory AlgebraicTopology
open WST.Hodge.FermatSingularBetti

noncomputable def singularChains : ChainComplex (ModuleCat ℤ) ℕ :=
  ((singularChainComplexFunctor (ModuleCat ℤ)).obj (ModuleCat.of ℤ ℤ)).obj fermatTop

noncomputable abbrev C (n : ℕ) := singularChains.X n
noncomputable abbrev d (i j : ℕ) : C i →ₗ[ℤ] C j := (singularChains.d i j).hom

theorem boundary_squared (x : C 5) : d 4 3 (d 5 4 x) = 0 := by
  exact congrArg (fun f : singularChains.X 5 ⟶ singularChains.X 3 => f x)
    (singularChains.d_comp_d 5 4 3)

def precompose {M N : Type*} [AddCommGroup M] [Module ℤ M]
    [AddCommGroup N] [Module ℤ N] (f : M →ₗ[ℤ] N) :
    (N →ₗ[ℤ] ℤ) →ₗ[ℤ] (M →ₗ[ℤ] ℤ) where
  toFun g := g.comp f
  map_add' _ _ := by ext; rfl
  map_smul' _ _ := by ext; rfl

noncomputable def cycles4 : Submodule ℤ (C 4) := LinearMap.ker (d 4 3)

-- Use the module structure induced by the actual chain submodule, rather
-- than allowing the generic integer-module instance to create a diamond.
local instance cycles4Module : Module ℤ cycles4 := cycles4.module

noncomputable def boundaryIntoCycles : C 5 →ₗ[ℤ] cycles4 where
  toFun x := ⟨d 5 4 x, boundary_squared x⟩
  map_add' _ _ := Subtype.ext (map_add _ _ _)
  map_smul' a x := by
    apply Subtype.ext
    change d 5 4 (a • x) = a • d 5 4 x
    exact map_smul _ _ _

noncomputable def boundaries4 : Submodule ℤ cycles4 := LinearMap.range boundaryIntoCycles
noncomputable abbrev HomologyQuot4 := cycles4 ⧸ boundaries4

noncomputable def cocycles4 : Submodule ℤ (C 4 →ₗ[ℤ] ℤ) :=
  LinearMap.ker (precompose (d 5 4))

local instance cocycles4Module : Module ℤ cocycles4 := cocycles4.module

theorem cocycle_kills_boundary (f : cocycles4) (x : C 5) :
    f.val (d 5 4 x) = 0 := by
  exact LinearMap.congr_fun (LinearMap.mem_ker.mp f.property) x

noncomputable def coboundaryIntoCocycles : (C 3 →ₗ[ℤ] ℤ) →ₗ[ℤ] cocycles4 where
  toFun f := ⟨f.comp (d 4 3), by
    apply LinearMap.mem_ker.mpr
    ext x
    change f (d 4 3 (d 5 4 x)) = 0
    rw [boundary_squared, map_zero]⟩
  map_add' _ _ := by apply Subtype.ext; ext; rfl
  map_smul' _ _ := by apply Subtype.ext; ext; rfl

noncomputable def coboundaries4 : Submodule ℤ cocycles4 := LinearMap.range coboundaryIntoCocycles

noncomputable abbrev IntegralCohomology4 := cocycles4 ⧸ coboundaries4

noncomputable def evaluateCycle (f : cocycles4) : cycles4 →ₗ[ℤ] ℤ :=
  f.val.comp cycles4.subtype

theorem evaluateCycle_kills_boundaries (f : cocycles4) :
    boundaries4 ≤ LinearMap.ker (evaluateCycle f) := by
  rintro x ⟨y,rfl⟩
  apply LinearMap.mem_ker.mpr
  change f.val (d 5 4 y) = 0
  exact cocycle_kills_boundary f y

noncomputable def evaluateHomology (f : cocycles4) : HomologyQuot4 →ₗ[ℤ] ℤ :=
  boundaries4.liftQ (evaluateCycle f) (evaluateCycle_kills_boundaries f)

theorem evaluateHomology_mk (f : cocycles4) (x : cycles4) :
    evaluateHomology f (boundaries4.mkQ x) = f.val x.val := by
  simp [evaluateHomology, evaluateCycle]

noncomputable def evaluationCocycle : cocycles4 →ₗ[ℤ] (HomologyQuot4 →ₗ[ℤ] ℤ) where
  toFun := evaluateHomology
  map_add' f g := by
    apply LinearMap.ext
    intro x
    obtain ⟨y,rfl⟩ := boundaries4.mkQ_surjective x
    rfl
  map_smul' a f := by
    apply LinearMap.ext
    intro x
    obtain ⟨y,rfl⟩ := boundaries4.mkQ_surjective x
    rfl

theorem evaluation_kills_coboundaries : coboundaries4 ≤ LinearMap.ker evaluationCocycle := by
  rintro f ⟨g,rfl⟩
  apply LinearMap.mem_ker.mpr
  apply LinearMap.ext
  intro x
  obtain ⟨y,rfl⟩ := boundaries4.mkQ_surjective x
  change g (d 4 3 y.val) = 0
  rw [LinearMap.mem_ker.mp y.property, map_zero]

noncomputable def cohomologyEvaluation :
    IntegralCohomology4 →ₗ[ℤ] (HomologyQuot4 →ₗ[ℤ] ℤ) :=
  coboundaries4.liftQ evaluationCocycle evaluation_kills_coboundaries

theorem cohomologyEvaluation_mk (f : cocycles4) (x : cycles4) :
    cohomologyEvaluation (coboundaries4.mkQ f) (boundaries4.mkQ x) = f.val x.val := by
  simp [cohomologyEvaluation, evaluationCocycle, evaluateHomology_mk]

#print axioms boundary_squared
#print axioms cocycle_kills_boundary
#print axioms evaluateCycle_kills_boundaries
#print axioms evaluateHomology_mk
#print axioms evaluation_kills_coboundaries
#print axioms cohomologyEvaluation_mk
end WST.Hodge.FermatIntegralCohomology
