import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.LinearAlgebra.Quotient.Basic

/-! Relative integral singular chains and positive-degree cohomology for
an actual topological pair (T,A), using the subspace inclusion and the image
of its chain morphism, not an arbitrary supplied boundary or cocycle model.

For cohomology supported on a closed set D, substitute A = T minus D (the
complement with its subspace topology). This only constructs the relative
chain/cochain objects. Excision, Thom classes, cap products, duality,
left injectivity at each chain degree, long exact sequence and the integral
Chern-class comparison remain separate
obligations. Qualification is recorded separately by a source-bound kernel receipt. -/

noncomputable section
namespace WST.Hodge.RelativeSingularCohomology
open CategoryTheory AlgebraicTopology
-- Universe-zero covers the actual Fermat projective quotient topology.

noncomputable abbrev singularF : TopCat.{0} ⥤ ChainComplex (ModuleCat.{0} ℤ) ℕ :=
  (singularChainComplexFunctor (ModuleCat.{0} ℤ)).obj (ModuleCat.of ℤ ℤ)

variable (T : TopCat.{0}) (A : Set T)

def inclusion : TopCat.of A ⟶ T :=
  TopCat.ofHom ⟨Subtype.val, continuous_subtype_val⟩

noncomputable abbrev absC := singularF.obj T
noncomputable abbrev subC := singularF.obj (TopCat.of A)
noncomputable def inclusionChains : subC T A ⟶ absC T :=
  singularF.map (inclusion T A)

noncomputable abbrev inc (n : ℕ) := (inclusionChains T A).f n
noncomputable abbrev imageSub (n : ℕ) := LinearMap.range (inc T A n).hom
noncomputable abbrev relChains (n : ℕ) := (absC T).X n ⧸ imageSub T A n

-- The canonical quotient action, not the generic Z-action reconstructed
-- from its additive group, must be used throughout the linear-map API.
local instance relChainsModule (n : ℕ) : Module ℤ (relChains T A n) :=
  Submodule.Quotient.module (imageSub T A n)

-- Direct proof that the actual subspace chain image is preserved by the
-- ambient differential, using naturality of the singular chain functor.
theorem image_preserved (i j : ℕ) :
    imageSub T A i ≤ (imageSub T A j).comap ((absC T).d i j).hom := by
  rintro z ⟨y,rfl⟩
  change (absC T).d i j (inc T A i y) ∈ imageSub T A j
  refine ⟨(subC T A).d i j y, ?_⟩
  exact (congrArg (fun f : (subC T A).X i ⟶ (absC T).X j => f y)
    ((inclusionChains T A).comm i j)).symm

noncomputable def relD (i j : ℕ) : relChains T A i →ₗ[ℤ] relChains T A j :=
  (imageSub T A i).mapQ (imageSub T A j) ((absC T).d i j).hom
    (image_preserved T A i j)

theorem relD_mkQ (i j : ℕ) (x : (absC T).X i) :
    relD T A i j ((imageSub T A i).mkQ x) =
      (imageSub T A j).mkQ ((absC T).d i j x) := rfl

theorem relD_squared (i j k : ℕ) (z : relChains T A i) :
    relD T A j k (relD T A i j z) = 0 := by
  obtain ⟨x,rfl⟩ := (imageSub T A i).mkQ_surjective z
  rw [relD_mkQ, relD_mkQ]
  have h : (absC T).d j k ((absC T).d i j x) = 0 :=
    congrArg (fun f : (absC T).X i ⟶ (absC T).X k => f x)
      ((absC T).d_comp_d i j k)
  rw [h, map_zero]

theorem relD_shape (i j : ℕ) (h : ¬ (ComplexShape.down ℕ).Rel i j) :
    relD T A i j = 0 := by
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (imageSub T A i).mkQ_surjective z
  rw [relD_mkQ, (absC T).shape i j h]
  simp

noncomputable def relativeComplex : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X n := ModuleCat.of ℤ (relChains T A n)
  d i j := ModuleCat.ofHom (relD T A i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    exact relD_shape T A i j h
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact relD_squared T A i j k z

-- Degreewise quotient chain map and exactness at the ambient term.
noncomputable def projectionChains : absC T ⟶ relativeComplex T A where
  f n := ModuleCat.ofHom (imageSub T A n).mkQ
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact relD_mkQ T A i j x

theorem projection_surjective (n : ℕ) :
    Function.Surjective (imageSub T A n).mkQ :=
  (imageSub T A n).mkQ_surjective

theorem image_eq_projection_ker (n : ℕ) :
    LinearMap.range (inc T A n).hom = LinearMap.ker (imageSub T A n).mkQ :=
  (Submodule.ker_mkQ _).symm

noncomputable abbrev relativeHomology (n : ℕ) := (relativeComplex T A).homology n

-- Cochains relative to A, with coboundary given by precomposition with
-- the actual descended singular boundary.
noncomputable abbrev cochains (n : ℕ) := relChains T A n →ₗ[ℤ] ℤ
noncomputable def delta (n : ℕ) : cochains T A n →ₗ[ℤ] cochains T A (n+1) where
  toFun f := f.comp (relD T A (n+1) n)
  map_add' _ _ := by apply LinearMap.ext; intro x; rfl
  map_smul' _ _ := by apply LinearMap.ext; intro x; rfl

theorem delta_squared (n : ℕ) (f : cochains T A n) :
    delta T A (n+1) (delta T A n f) = 0 := by
  apply LinearMap.ext
  intro z
  change f (relD T A (n+1) n (relD T A (n+1+1) (n+1) z)) = 0
  rw [relD_squared, map_zero]

noncomputable def cocycles (n : ℕ) : Submodule ℤ (cochains T A n) :=
  LinearMap.ker (delta T A n)

local instance cocyclesModule (n : ℕ) : Module ℤ (cocycles T A n) :=
  (cocycles T A n).module

noncomputable def coboundaryIntoCocyclesAt (n : ℕ) :
    cochains T A n →ₗ[ℤ] cocycles T A (n+1) :=
  (delta T A n).codRestrict (cocycles T A (n+1)) (fun f =>
    LinearMap.mem_ker.mpr (delta_squared T A n f))

-- Positive-degree cohomology H^(n+1)(T,A; Z). H^0 has no incoming
-- coboundary and can be treated separately as ker(delta 0).
noncomputable abbrev relativeCohomologySucc (n : ℕ) :=
  cocycles T A (n+1) ⧸ LinearMap.range (coboundaryIntoCocyclesAt T A n)

-- Cartier support lives in degree two, while middle-degree cohomology
-- for the fourfold (including the hyperplane square) uses degree four.
noncomputable abbrev relativeCohomology2 := relativeCohomologySucc T A 1
noncomputable abbrev cocycles4 := cocycles T A 4
noncomputable abbrev coboundaryIntoCocycles := coboundaryIntoCocyclesAt T A 3
noncomputable abbrev relativeCohomology4 := relativeCohomologySucc T A 3

-- Relative cochains are precisely the ambient linear cochains killing
-- the image of the inclusion. Here the two inverse constructions are
-- given directly. This does not depend on a choice of section of the quotient.
abbrev ambientAnnihilator (n : ℕ) :=
  {f : (absC T).X n →ₗ[ℤ] ℤ // ∀ y : (subC T A).X n, f (inc T A n y) = 0}

noncomputable def relativeToAmbient (n : ℕ) (f : cochains T A n) :
    ambientAnnihilator T A n :=
  ⟨f.comp (imageSub T A n).mkQ, by
    intro y
    change f ((imageSub T A n).mkQ (inc T A n y)) = 0
    have h : inc T A n y ∈ imageSub T A n := ⟨y,rfl⟩
    have hz : (imageSub T A n).mkQ (inc T A n y) = 0 := by
      rw [← LinearMap.mem_ker, Submodule.ker_mkQ]
      exact h
    rw [hz, map_zero]⟩

noncomputable def ambientToRelative (n : ℕ) (f : ambientAnnihilator T A n) :
    cochains T A n :=
  (imageSub T A n).liftQ f.val (by
    rintro x ⟨y,rfl⟩
    exact LinearMap.mem_ker.mpr (f.property y))

theorem ambientToRelative_mkQ (n : ℕ) (f : ambientAnnihilator T A n)
    (x : (absC T).X n) :
    ambientToRelative T A n f ((imageSub T A n).mkQ x) = f.val x :=
  Submodule.liftQ_apply (imageSub T A n) f.val x

noncomputable def relativeCochainEquiv (n : ℕ) :
    cochains T A n ≃ ambientAnnihilator T A n where
  toFun := relativeToAmbient T A n
  invFun := ambientToRelative T A n
  left_inv f := by
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (imageSub T A n).mkQ_surjective z
    exact ambientToRelative_mkQ T A n (relativeToAmbient T A n f) x
  right_inv f := by
    apply Subtype.ext
    apply LinearMap.ext
    intro x
    change ambientToRelative T A n f ((imageSub T A n).mkQ x) = f.val x
    exact ambientToRelative_mkQ T A n f x

-- This comparison also intertwines the differential, not just the carriers.
theorem relativeToAmbient_delta (n : ℕ) (f : cochains T A n)
    (x : (absC T).X (n+1)) :
    (relativeToAmbient T A (n+1) (delta T A n f)).val x =
      (relativeToAmbient T A n f).val ((absC T).d (n+1) n x) := by
  change f (relD T A (n+1) n ((imageSub T A (n+1)).mkQ x)) =
    f ((imageSub T A n).mkQ ((absC T).d (n+1) n x))
  rw [relD_mkQ]

#print axioms relativeToAmbient_delta
#print axioms image_preserved
#print axioms relD_squared
#print axioms relD_shape
#print axioms relativeComplex
#print axioms projectionChains
#print axioms projection_surjective
#print axioms image_eq_projection_ker
#print axioms delta_squared
#print axioms relativeCohomologySucc
#print axioms relativeCohomology2
#print axioms relativeCohomology4
#print axioms ambientToRelative_mkQ
#print axioms relativeCochainEquiv
end WST.Hodge.RelativeSingularCohomology
