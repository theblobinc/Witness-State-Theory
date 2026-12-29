import HodgeAffineSingularBoundary
import HodgeRelativePairDegreewiseExact

/-! Actual standard real simplex relative cycle. For positive dimension r,
the identity continuous simplex determines an actual singular simplex,
and each geometric face factors through the subspace of points with at
least one zero barycentric coordinate. Hence its alternating singular
boundary dies in the actual relative chain quotient. The cycle gives an
element of Mathlib's actual relative singular homology object.

No claim of nonvanishing, primitivity, a fundamental/orientation generator,
local normalization, Thom class, cap product or duality. -/

namespace WST.Hodge.RelativeSimplexCycle
open CategoryTheory AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairDegreewiseExact
noncomputable section

abbrev simplexTop (r : ℕ) : TopCat.{0} := TopCat.of (Δ r)

abbrev boundary (r : ℕ) : Set (simplexTop r) :=
  {w | ∃ j : Fin (r+1), w.weights j = 0}

-- The identity map of the standard real simplex is the actual
-- continuous representative of this singular simplex.
def identitySimplex (r : ℕ) : SingularSimplex (simplexTop r) r :=
  (TopCat.toSSetObjEquiv (simplexTop r) (Opposite.op (SimplexCategory.mk r))).symm
    (ContinuousMap.id (Δ r))

theorem face_mem_boundary (n : ℕ) (j : Fin (n+2)) (w : Δ n) :
    faceEmbedding j w ∈ boundary (n+1) := by
  refine ⟨j, ?_⟩
  change (w.weights.mapDomain j.succAbove) j = 0
  exact Finsupp.mapDomain_of_notMem_range w.weights j
    (by rintro ⟨i,hi⟩; exact Fin.succAbove_ne j i hi)

-- Lift the actual continuous face map to a map into the boundary subspace.
def faceLiftRep (n : ℕ) (j : Fin (n+2)) :
    C(Δ n, TopCat.of (boundary (n+1))) :=
  ⟨fun w => ⟨faceEmbedding j w,face_mem_boundary n j w⟩,
    (faceEmbedding j).continuous.subtype_mk _⟩

def faceLiftSimplex (n : ℕ) (j : Fin (n+2)) :
    SingularSimplex (TopCat.of (boundary (n+1))) n :=
  (TopCat.toSSetObjEquiv (TopCat.of (boundary (n+1)))
    (Opposite.op (SimplexCategory.mk n))).symm (faceLiftRep n j)

-- Naturality of the actual singular representative under postcomposition
-- by a continuous map (restricted Yoneda's literal composition).
theorem representative_postcomp {X Y : TopCat.{0}} (f : X ⟶ Y)
    (n : ℕ) (s : SingularSimplex X n) :
    TopCat.toSSetObjEquiv Y (Opposite.op (SimplexCategory.mk n))
      ((TopCat.toSSet.map f).app (Opposite.op (SimplexCategory.mk n)) s) =
      f.hom.comp (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s) := by
  ext w : 1
  rfl

theorem faceLift_projects (n : ℕ) (j : Fin (n+2)) :
    (TopCat.toSSet.map (inclusion (simplexTop (n+1)) (boundary (n+1)))).app
        (Opposite.op (SimplexCategory.mk n)) (faceLiftSimplex n j) =
      (singularSet (simplexTop (n+1))).δ j (identitySimplex (n+1)) := by
  rw [← representativeFace_eq_delta]
  apply (TopCat.toSSetObjEquiv (simplexTop (n+1))
    (Opposite.op (SimplexCategory.mk n))).injective
  rw [representative_postcomp]
  simp only [representativeFace, faceLiftSimplex, identitySimplex, Equiv.apply_symm_apply]
  ext w : 1
  rfl

-- Use the qualified actual relative-chain ambient functor as the common
-- type of all morphisms. Its chain groups are kernel-definitionally the
-- singular-set chain groups, but this typed adapter avoids tactic
-- transparency mismatches between the two published module aliases.
def absGen {X : TopCat.{0}} {n : ℕ} (s : SingularSimplex X n) :
    Coeff ⟶ (absC X).X n := gen s

theorem absGen_map {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ)
    (s : SingularSimplex X n) :
    absGen s ≫ (singularF.map f).f n =
      absGen ((TopCat.toSSet.map f).app (Opposite.op (SimplexCategory.mk n)) s) := by
  change (singularSet X).ιChainComplex s ≫
    (SSet.chainComplexMap (TopCat.toSSet.map f) Coeff).f n =
      (singularSet Y).ιChainComplex ((TopCat.toSSet.map f).app _ s)
  rw [SSet.ι_chainComplexMap_f]

theorem absGen_boundary {X : TopCat.{0}} (n : ℕ)
    (s : SingularSimplex X (n+1)) :
    absGen s ≫ (absC X).d (n+1) n =
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val • absGen ((singularSet X).δ j s) := by
  change (singularSet X).ιChainComplex s ≫ (chains X).d (n+1) n =
    ∑ j : Fin (n+2), (-1 : ℤ)^j.val • (singularSet X).ιChainComplex ((singularSet X).δ j s)
  rw [SSet.ιChainComplex_d]

-- Canonical quotient projection annihilates the boundary-subspace chain
-- inclusion as a morphism of modules in every degree.
theorem boundary_inclusion_killed (r n : ℕ) :
    inc (simplexTop r) (boundary r) n ≫
      (projectionChains (simplexTop r) (boundary r)).f n = 0 :=
  HomologicalComplex.congr_hom (pairComplex (simplexTop r) (boundary r)).zero n

-- Each actual singular face generator vanishes after quotient projection.
theorem projected_face_zero (n : ℕ) (j : Fin (n+2)) :
    absGen ((singularSet (simplexTop (n+1))).δ j (identitySimplex (n+1))) ≫
      (projectionChains (simplexTop (n+1)) (boundary (n+1))).f n = 0 := by
  rw [← faceLift_projects]
  rw [← absGen_map]
  change (absGen (faceLiftSimplex n j) ≫ inc (simplexTop (n+1)) (boundary (n+1)) n) ≫
    (projectionChains (simplexTop (n+1)) (boundary (n+1))).f n = 0
  rw [Category.assoc,boundary_inclusion_killed] <;> simp

-- The alternating boundary, as a morphism in the actual singular chain
-- complex, has zero image under the actual relative quotient.
theorem projected_identity_boundary_zero (n : ℕ) :
    absGen (identitySimplex (n+1)) ≫
      (absC (simplexTop (n+1))).d (n+1) n ≫
      (projectionChains (simplexTop (n+1)) (boundary (n+1))).f n = 0 := by
  rw [← Category.assoc, absGen_boundary, Preadditive.sum_comp]
  apply Finset.sum_eq_zero
  intro j _
  rw [Preadditive.zsmul_comp]
  change (-1 : ℤ)^j.val • (absGen _ ≫ _) = 0
  rw [projected_face_zero,zsmul_zero]

noncomputable def relativeSimplexGenerator (n : ℕ) :
    Coeff ⟶ (relativeComplex (simplexTop (n+1)) (boundary (n+1))).X (n+1) :=
  absGen (identitySimplex (n+1)) ≫
    (projectionChains (simplexTop (n+1)) (boundary (n+1))).f (n+1)

theorem relativeSimplexGenerator_cycle (n : ℕ) :
    relativeSimplexGenerator n ≫
      (relativeComplex (simplexTop (n+1)) (boundary (n+1))).d (n+1) n = 0 := by
  unfold relativeSimplexGenerator
  rw [Category.assoc,
    (projectionChains (simplexTop (n+1)) (boundary (n+1))).comm (n+1) n]
  exact projected_identity_boundary_zero n

-- The actual relative chain represented by the identity simplex.
noncomputable def relativeSimplexChain (n : ℕ) :
    relChains (simplexTop (n+1)) (boundary (n+1)) (n+1) :=
  relativeSimplexGenerator n (1 : ℤ)

theorem relativeSimplexChain_boundary_zero (n : ℕ) :
    relD (simplexTop (n+1)) (boundary (n+1)) (n+1) n (relativeSimplexChain n) = 0 :=
  congrArg (fun f : Coeff ⟶
    (relativeComplex (simplexTop (n+1)) (boundary (n+1))).X n => f 1)
    (relativeSimplexGenerator_cycle n)

-- Construct the class in the actual categorical relative homology
-- object by the existing cycle lift and homology quotient map.
noncomputable def relativeSimplexCycleLift (n : ℕ) :
    Coeff ⟶ (relativeComplex (simplexTop (n+1)) (boundary (n+1))).cycles (n+1) :=
  (relativeComplex (simplexTop (n+1)) (boundary (n+1))).liftCycles'
    (relativeSimplexGenerator n) n (by rfl) (relativeSimplexGenerator_cycle n)

theorem relativeSimplexCycleLift_beta (n : ℕ) :
    relativeSimplexCycleLift n ≫
      (relativeComplex (simplexTop (n+1)) (boundary (n+1))).iCycles (n+1) =
      relativeSimplexGenerator n := by
  unfold relativeSimplexCycleLift
  apply HomologicalComplex.liftCycles_i

noncomputable def relativeSimplexClassMap (n : ℕ) :
    Coeff ⟶ relativeHomology (simplexTop (n+1)) (boundary (n+1)) (n+1) :=
  relativeSimplexCycleLift n ≫
    (relativeComplex (simplexTop (n+1)) (boundary (n+1))).homologyπ (n+1)

noncomputable def relativeSimplexClass (n : ℕ) :
    relativeHomology (simplexTop (n+1)) (boundary (n+1)) (n+1) :=
  relativeSimplexClassMap n 1

#print axioms identitySimplex
#print axioms face_mem_boundary
#print axioms faceLift_projects
#print axioms representative_postcomp
#print axioms absGen_map
#print axioms absGen_boundary
#print axioms boundary_inclusion_killed
#print axioms projected_face_zero
#print axioms projected_identity_boundary_zero
#print axioms relativeSimplexGenerator_cycle
#print axioms relativeSimplexChain_boundary_zero
#print axioms relativeSimplexCycleLift_beta
#print axioms relativeSimplexClass
end
end WST.Hodge.RelativeSimplexCycle
