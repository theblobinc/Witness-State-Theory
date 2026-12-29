import HodgeSmallSingularChains
import Mathlib.Algebra.Category.ModuleCat.Adjunctions
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.LinearAlgebra.Finsupp.VectorSpace

/-! DRAFT: quotient of actual integral singular chains by the sum of the
three actual subspace-chain images C(A)+C(U)+C(V). The excluded simplex
summands are precisely the generators killed, and the complementary
singular simplex generators form an explicit free basis of the quotient.
This is a degreewise splitting, NOT a chain contraction. No subdivision,
excision, small-chain comparison quasi-isomorphism, or Thom/duality claim.
Imports earlier unqualified singular pair and small-chain drafts. -/

noncomputable section
namespace WST.Hodge.SmallQuotientFree
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairExact
open WST.Hodge.SmallSingularChains
open scoped Simplicial
universe u

local instance (p : Prop) : Decidable p := Classical.propDecidable p

variable (T : TopCat.{u}) (A U V : Set T)

def excluded (n : ℕ) (σ : ambientSSet T _⦋n⦌) : Prop :=
  inside T A n σ ∨ inside T U n σ ∨ inside T V n σ

noncomputable abbrev outsideIndex (n : ℕ) :=
  {σ : ambientSSet T _⦋n⦌ // ¬ excluded T A U V n σ}

noncomputable abbrev denominator (n : ℕ) :=
  (imageSub T A n ⊔ imageSub T U n) ⊔ imageSub T V n

noncomputable abbrev quotientObj (n : ℕ) :=
  ModuleCat.of ℤ ((absC T).X n ⧸ denominator T A U V n)

noncomputable abbrev outsideFree (n : ℕ) :=
  (ModuleCat.free ℤ).obj (outsideIndex T A U V n)

-- The projection to the complementary free module is the coproduct
-- descent of the actual ambient singular simplex summands.
noncomputable def projectionOnGenerator (n : ℕ) (σ : ambientSSet T _⦋n⦌) :
    Zcoeff ⟶ outsideFree T A U V n :=
  if h : ¬ excluded T A U V n σ then
    ModuleCat.ofHom (Finsupp.lsingle ⟨σ,h⟩)
  else 0

noncomputable def ambientProjection (n : ℕ) :
    (absC T).X n ⟶ outsideFree T A U V n :=
  Sigma.desc (projectionOnGenerator T A U V n)

theorem ambientProjection_generator (n : ℕ) (σ : ambientSSet T _⦋n⦌) :
    (ambientSSet T).ιChainComplex σ ≫ ambientProjection T A U V n =
      projectionOnGenerator T A U V n σ := by
  unfold ambientProjection SSet.ιChainComplex
  rw [Sigma.ι_comp_desc]

-- If all S-simplices are excluded, the actual S-chain inclusion is killed
-- by this projection, by inspection on each generator of C(S).
theorem inclusion_killed (S : Set T) (n : ℕ)
    (hs : ∀ σ : ambientSSet T _⦋n⦌, inside T S n σ → excluded T A U V n σ) :
    inc T S n ≫ ambientProjection T A U V n = 0 := by
  apply SSet.chainComplex_hom_ext
  intro a
  change (TopCat.toSSet.obj (TopCat.of S)).ιChainComplex a ≫
      (SSet.chainComplexMap (inclusionSSet T S) Zcoeff).f n ≫
        ambientProjection T A U V n =
    (TopCat.toSSet.obj (TopCat.of S)).ιChainComplex a ≫ 0
  rw [← Category.assoc,SSet.ι_chainComplexMap_f,ambientProjection_generator,
    comp_zero]
  unfold projectionOnGenerator
  rw [dif_neg (not_not.mpr (hs _ ⟨a,rfl⟩))]

theorem image_le_projection_ker (S : Set T) (n : ℕ)
    (hs : ∀ σ : ambientSSet T _⦋n⦌, inside T S n σ → excluded T A U V n σ) :
    imageSub T S n ≤ LinearMap.ker (ambientProjection T A U V n).hom := by
  rintro x ⟨a,rfl⟩
  exact LinearMap.mem_ker.mpr
    (congrArg (fun f : (subC T S).X n ⟶ outsideFree T A U V n => f a)
      (inclusion_killed T A U V S n hs))

theorem denominator_le_projection_ker (n : ℕ) :
    denominator T A U V n ≤ LinearMap.ker (ambientProjection T A U V n).hom := by
  apply sup_le
  · apply sup_le
    · exact image_le_projection_ker T A U V A n (fun _ h => Or.inl h)
    · exact image_le_projection_ker T A U V U n (fun _ h => Or.inr (Or.inl h))
  · exact image_le_projection_ker T A U V V n (fun _ h => Or.inr (Or.inr h))

noncomputable def quotientMap (n : ℕ) : (absC T).X n ⟶ quotientObj T A U V n :=
  ModuleCat.ofHom (denominator T A U V n).mkQ

noncomputable def quotientProjection (n : ℕ) :
    quotientObj T A U V n ⟶ outsideFree T A U V n :=
  ModuleCat.ofHom ((denominator T A U V n).liftQ
    (ambientProjection T A U V n).hom (denominator_le_projection_ker T A U V n))

theorem quotientProjection_spec (n : ℕ) :
    quotientMap T A U V n ≫ quotientProjection T A U V n =
      ambientProjection T A U V n := by
  apply ModuleCat.hom_ext
  exact Submodule.liftQ_mkQ _ _ _

-- The complementary free basis vector indexed by a surviving actual
-- singular simplex goes to its original integral singular generator.
noncomputable def ambientSection (n : ℕ) :
    outsideFree T A U V n ⟶ (absC T).X n :=
  ModuleCat.freeDesc (TypeCat.ofHom (fun a : outsideIndex T A U V n =>
    (ambientSSet T).ιChainComplex a.val (1 : ℤ)))

theorem ambientSection_generator (n : ℕ) (a : outsideIndex T A U V n) :
    ambientSection T A U V n (ModuleCat.freeMk a) =
      (ambientSSet T).ιChainComplex a.val (1 : ℤ) := by
  exact ModuleCat.freeDesc_apply _ _

theorem ambientSection_projection (n : ℕ) :
    ambientSection T A U V n ≫ ambientProjection T A U V n =
      𝟙 (outsideFree T A U V n) := by
  apply ModuleCat.free_hom_ext
  intro a
  change ambientProjection T A U V n
    (ambientSection T A U V n (ModuleCat.freeMk a)) = ModuleCat.freeMk a
  rw [ambientSection_generator]
  have h := congrArg (fun f : Zcoeff ⟶ outsideFree T A U V n => f 1)
    (ambientProjection_generator T A U V n a.val)
  rw [projectionOnGenerator,dif_pos a.property] at h
  simpa [ModuleCat.freeMk] using h

noncomputable def quotientSection (n : ℕ) :
    outsideFree T A U V n ⟶ quotientObj T A U V n :=
  ambientSection T A U V n ≫ quotientMap T A U V n

theorem quotientSection_projection (n : ℕ) :
    quotientSection T A U V n ≫ quotientProjection T A U V n =
      𝟙 (outsideFree T A U V n) := by
  rw [quotientSection, Category.assoc, quotientProjection_spec,ambientSection_projection]

-- Opposite inverse: excluded simplex generators vanish in the quotient.
theorem quotient_kills_subspace (S : Set T) (n : ℕ)
    (hs : imageSub T S n ≤ denominator T A U V n) :
    inc T S n ≫ quotientMap T A U V n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro a
  change (denominator T A U V n).mkQ (inc T S n a) = 0
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  exact hs ⟨a,rfl⟩

theorem quotient_kills_inside_generator (S : Set T) (n : ℕ)
    (σ : ambientSSet T _⦋n⦌) (h : inside T S n σ)
    (hs : imageSub T S n ≤ denominator T A U V n) :
    (ambientSSet T).ιChainComplex σ ≫ quotientMap T A U V n = 0 := by
  obtain ⟨a,rfl⟩ := h
  rw [← SSet.ι_chainComplexMap_f,Category.assoc]
  change _ ≫ inc T S n ≫ quotientMap T A U V n = 0
  rw [quotient_kills_subspace T A U V S n hs,comp_zero]

theorem quotient_kills_excluded_generator (n : ℕ)
    (σ : ambientSSet T _⦋n⦌) (h : excluded T A U V n σ) :
    (ambientSSet T).ιChainComplex σ ≫ quotientMap T A U V n = 0 := by
  rcases h with hA | hU | hV
  · exact quotient_kills_inside_generator T A U V A n σ hA (le_sup_left.trans le_sup_left)
  · exact quotient_kills_inside_generator T A U V U n σ hU (le_sup_right.trans le_sup_left)
  · exact quotient_kills_inside_generator T A U V V n σ hV le_sup_right

theorem ambientProjection_quotientSection (n : ℕ) :
    ambientProjection T A U V n ≫ quotientSection T A U V n =
      quotientMap T A U V n := by
  apply SSet.chainComplex_hom_ext
  intro σ
  rw [← Category.assoc,ambientProjection_generator]
  by_cases h : ¬ excluded T A U V n σ
  · rw [projectionOnGenerator,dif_pos h]
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change quotientMap T A U V n
      (ambientSection T A U V n (ModuleCat.freeMk ⟨σ,h⟩)) =
      quotientMap T A U V n ((ambientSSet T).ιChainComplex σ 1)
    rw [ambientSection_generator]
  · rw [projectionOnGenerator,dif_neg h,zero_comp]
    exact (quotient_kills_excluded_generator T A U V n σ (not_not.mp h)).symm

theorem quotientProjection_section (n : ℕ) :
    quotientProjection T A U V n ≫ quotientSection T A U V n =
      𝟙 (quotientObj T A U V n) := by
  letI : Epi (quotientMap T A U V n) :=
    (ModuleCat.epi_iff_surjective _).mpr (denominator T A U V n).mkQ_surjective
  apply (cancel_epi (quotientMap T A U V n)).mp
  rw [← Category.assoc,quotientProjection_spec,ambientProjection_quotientSection,Category.comp_id]

noncomputable def quotientIso (n : ℕ) :
    quotientObj T A U V n ≅ outsideFree T A U V n where
  hom := quotientProjection T A U V n
  inv := quotientSection T A U V n
  hom_inv_id := quotientProjection_section T A U V n
  inv_hom_id := quotientSection_projection T A U V n

-- Explicit integral basis indexed by the actual surviving simplices,
-- transported from the Finsupp single-one basis; not an arbitrary quotient.
noncomputable def quotientBasis (n : ℕ) :
    Basis (outsideIndex T A U V n) ℤ (quotientObj T A U V n) :=
  Finsupp.basisSingleOne.map (quotientIso T A U V n).symm.toLinearEquiv

theorem quotientBasis_generator (n : ℕ) (a : outsideIndex T A U V n) :
    quotientBasis T A U V n a =
      quotientMap T A U V n ((ambientSSet T).ιChainComplex a.val (1 : ℤ)) := by
  change quotientSection T A U V n (Finsupp.basisSingleOne a) = _
  change quotientMap T A U V n
    (ambientSection T A U V n (ModuleCat.freeMk a)) = _
  rw [ambientSection_generator]

theorem denominator_eq_projection_ker (n : ℕ) :
    denominator T A U V n = LinearMap.ker (ambientProjection T A U V n).hom := by
  apply le_antisymm (denominator_le_projection_ker T A U V n)
  intro x hx
  have hq : quotientProjection T A U V n (quotientMap T A U V n x)=0 := by
    have h := congrArg (fun f : (absC T).X n ⟶ outsideFree T A U V n => f x)
      (quotientProjection_spec T A U V n)
    exact h.trans (LinearMap.mem_ker.mp hx)
  have hinv : quotientSection T A U V n
      (quotientProjection T A U V n (quotientMap T A U V n x)) =
        quotientMap T A U V n x :=
    congrArg (fun f : quotientObj T A U V n ⟶ quotientObj T A U V n =>
      f (quotientMap T A U V n x)) (quotientProjection_section T A U V n)
  rw [hq] at hinv
  have hz : quotientMap T A U V n x=0 := by
    simpa using hinv.symm
  change x ∈ denominator T A U V n
  rw [← Submodule.ker_mkQ]
  exact LinearMap.mem_ker.mpr hz

theorem quotientFree (n : ℕ) : Module.Free ℤ (quotientObj T A U V n) :=
  Module.Free.of_basis (quotientBasis T A U V n)

theorem quotientProjective (n : ℕ) : Projective (quotientObj T A U V n) :=
  ModuleCat.projective_of_free (quotientBasis T A U V n)

-- Actual degreewise section of the original quotient map, with no
-- compatibility with the singular boundary assumed.
noncomputable def splitSection (n : ℕ) : quotientObj T A U V n ⟶ (absC T).X n :=
  quotientProjection T A U V n ≫ ambientSection T A U V n

theorem splitSection_spec (n : ℕ) :
    splitSection T A U V n ≫ quotientMap T A U V n = 𝟙 _ := by
  rw [splitSection,Category.assoc]
  exact quotientProjection_section T A U V n

-- The denominator is a subcomplex because it is a sum of actual
-- subspace chain images. This makes the quotient a chain complex,
-- whose degreewise projectivity has just been supplied.
theorem denominator_preserved (i j : ℕ) :
    denominator T A U V i ≤ (denominator T A U V j).comap ((absC T).d i j).hom := by
  apply sup_le
  · apply sup_le
    · intro x hx
      exact le_sup_left (le_sup_left (image_preserved T A i j hx))
    · intro x hx
      exact le_sup_left (le_sup_right (image_preserved T U i j hx))
  · intro x hx
    exact le_sup_right (image_preserved T V i j hx)

noncomputable def quotientD (i j : ℕ) :
    quotientObj T A U V i →ₗ[ℤ] quotientObj T A U V j :=
  (denominator T A U V i).mapQ (denominator T A U V j) ((absC T).d i j).hom
    (denominator_preserved T A U V i j)

theorem quotientD_squared (i j k : ℕ) (z : quotientObj T A U V i) :
    quotientD T A U V j k (quotientD T A U V i j z)=0 := by
  obtain ⟨x,rfl⟩ := (denominator T A U V i).mkQ_surjective z
  change (denominator T A U V k).mkQ ((absC T).d j k ((absC T).d i j x))=0
  have h : (absC T).d j k ((absC T).d i j x)=0 :=
    congrArg (fun f : (absC T).X i ⟶ (absC T).X k => f x) ((absC T).d_comp_d i j k)
  rw [h,map_zero]

noncomputable def quotientComplex : ChainComplex (ModuleCat.{u} ℤ) ℕ where
  X := quotientObj T A U V
  d i j := ModuleCat.ofHom (quotientD T A U V i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (denominator T A U V i).mkQ_surjective z
    change (denominator T A U V j).mkQ ((absC T).d i j x)=0
    rw [(absC T).shape i j h]
    simp
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact quotientD_squared T A U V i j k z

noncomputable def quotientChainMap : absC T ⟶ quotientComplex T A U V where
  f := quotientMap T A U V
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

theorem quotientComplex_degreewiseProjective (n : ℕ) :
    Projective ((quotientComplex T A U V).X n) :=
  quotientProjective T A U V n

#print axioms ambientProjection_generator
#print axioms denominator_le_projection_ker
#print axioms ambientSection_projection
#print axioms quotientProjection_section
#print axioms quotientIso
#print axioms quotientBasis_generator
#print axioms denominator_eq_projection_ker
#print axioms quotientBasis
#print axioms quotientFree
#print axioms quotientProjective
#print axioms splitSection_spec
#print axioms quotientComplex
#print axioms quotientChainMap
#print axioms quotientComplex_degreewiseProjective
end WST.Hodge.SmallQuotientFree
