import HodgeRelativePairDegreewiseExact
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.Finsupp.VectorSpace

/-! quotient of actual integral singular chains by the sum of the
three actual subspace-chain images C(A)+C(U)+C(V). The excluded simplex
summands are precisely the generators killed, and the complementary
singular simplex generators form an explicit free basis of the quotient.
This is a degreewise splitting, NOT a chain contraction. No subdivision,
excision, small-chain comparison quasi-isomorphism, or Thom/duality claim.
Uses only qualified relative pair and cached module projectivity; no small-chain draft imported. -/

noncomputable section
namespace WST.Hodge.SmallQuotientFreeCore
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairDegreewiseExact
open scoped Simplicial

local instance (p : Prop) : Decidable p := Classical.propDecidable p

variable (T : TopCat.{0}) (A U V : Set T)

noncomputable abbrev ambientSSet := TopCat.toSSet.obj T
noncomputable abbrev inclusionSSet (S : Set T) := TopCat.toSSet.map (inclusion T S)

def inside (S : Set T) (n : ℕ) (σ : ambientSSet T _⦋n⦌) : Prop :=
  ∃ a : (TopCat.toSSet.obj (TopCat.of S)) _⦋n⦌, (inclusionSSet T S).app _ a = σ

def excluded (n : ℕ) (σ : ambientSSet T _⦋n⦌) : Prop :=
  inside T A n σ ∨ inside T U n σ ∨ inside T V n σ

noncomputable abbrev outsideIndex (n : ℕ) :=
  {σ : ambientSSet T _⦋n⦌ // ¬ excluded T A U V n σ}

noncomputable abbrev denominator (n : ℕ) :=
  (imageSub T A n ⊔ imageSub T U n) ⊔ imageSub T V n

noncomputable abbrev quotientChains (n : ℕ) :=
  (absC T).X n ⧸ denominator T A U V n

local instance quotientModule (n : ℕ) : Module ℤ (quotientChains T A U V n) :=
  Submodule.Quotient.module (denominator T A U V n)

noncomputable abbrev quotientObj (n : ℕ) := ModuleCat.of ℤ (quotientChains T A U V n)

noncomputable abbrev outsideFree (n : ℕ) :=
  ModuleCat.of ℤ (outsideIndex T A U V n →₀ ℤ)

noncomputable abbrev generator (n : ℕ) (σ : ambientSSet T _⦋n⦌) :
    Zcoeff ⟶ (absC T).X n := (ambientSSet T).ιChainComplex σ

noncomputable abbrev subGenerator (S : Set T) (n : ℕ)
    (a : (TopCat.toSSet.obj (TopCat.of S)) _⦋n⦌) : Zcoeff ⟶ (subC T S).X n :=
  (TopCat.toSSet.obj (TopCat.of S)).ιChainComplex a

theorem inclusion_generator (S : Set T) (n : ℕ)
    (a : (TopCat.toSSet.obj (TopCat.of S)) _⦋n⦌) :
    subGenerator T S n a ≫ inc T S n = generator T n ((inclusionSSet T S).app _ a) := by
  exact SSet.ι_chainComplexMap_f (TopCat.toSSet.obj (TopCat.of S)) (ambientSSet T) (R := Zcoeff) (f := inclusionSSet T S) a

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
    generator T n σ ≫ ambientProjection T A U V n =
      projectionOnGenerator T A U V n σ := by
  unfold generator ambientProjection SSet.ιChainComplex
  exact Sigma.ι_comp_desc (projectionOnGenerator T A U V n) σ

-- If all S-simplices are excluded, the actual S-chain inclusion is killed
-- by this projection, by inspection on each generator of C(S).
theorem inclusion_killed (S : Set T) (n : ℕ)
    (hs : ∀ σ : ambientSSet T _⦋n⦌, inside T S n σ → excluded T A U V n σ) :
    inc T S n ≫ ambientProjection T A U V n = 0 := by
  apply SSet.chainComplex_hom_ext
  intro a
  change subGenerator T S n a ≫ (inc T S n ≫ ambientProjection T A U V n) =
    subGenerator T S n a ≫ 0
  rw [← Category.assoc,inclusion_generator,ambientProjection_generator,comp_zero]
  unfold projectionOnGenerator
  rw [dite_eq_right (not_not.mpr (hs _ ⟨a,rfl⟩))]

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
  ModuleCat.ofHom (Finsupp.linearCombination ℤ (fun a : outsideIndex T A U V n =>
    generator T n a.val (1 : ℤ)))

theorem ambientSection_generator (n : ℕ) (a : outsideIndex T A U V n) :
    ambientSection T A U V n (Finsupp.single a 1) =
      generator T n a.val (1 : ℤ) := by
  exact (Finsupp.linearCombination_single ℤ
    (v := fun b : outsideIndex T A U V n => generator T n b.val (1 : ℤ)) 1 a).trans
      (@one_smul ℤ ((absC T).X n) _ ((absC T).X n).isModule.toMulAction _)

theorem ambientSection_projection (n : ℕ) :
    ambientSection T A U V n ≫ ambientProjection T A U V n =
      𝟙 (outsideFree T A U V n) := by
  apply ModuleCat.hom_ext
  apply Finsupp.basisSingleOne.ext
  intro a
  change ambientProjection T A U V n
    (ambientSection T A U V n (Finsupp.single a 1)) = Finsupp.single a 1
  rw [ambientSection_generator]
  have h := congrArg (fun f : Zcoeff ⟶ outsideFree T A U V n => f 1)
    (ambientProjection_generator T A U V n a.val)
  rw [projectionOnGenerator,dite_eq_left a.property] at h
  exact h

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
    generator T n σ ≫ quotientMap T A U V n = 0 := by
  obtain ⟨a,rfl⟩ := h
  rw [← inclusion_generator T S n a,Category.assoc]
  rw [quotient_kills_subspace T A U V S n hs,comp_zero]

theorem quotient_kills_excluded_generator (n : ℕ)
    (σ : ambientSSet T _⦋n⦌) (h : excluded T A U V n σ) :
    generator T n σ ≫ quotientMap T A U V n = 0 := by
  rcases h with hA | hU | hV
  · exact quotient_kills_inside_generator T A U V A n σ hA (le_sup_left.trans le_sup_left)
  · exact quotient_kills_inside_generator T A U V U n σ hU (le_sup_right.trans le_sup_left)
  · exact quotient_kills_inside_generator T A U V V n σ hV le_sup_right

theorem ambientProjection_quotientSection (n : ℕ) :
    ambientProjection T A U V n ≫ quotientSection T A U V n =
      quotientMap T A U V n := by
  apply SSet.chainComplex_hom_ext
  intro σ
  change generator T n σ ≫ (ambientProjection T A U V n ≫ quotientSection T A U V n) =
    generator T n σ ≫ quotientMap T A U V n
  rw [← Category.assoc,ambientProjection_generator]
  by_cases h : ¬ excluded T A U V n σ
  · rw [projectionOnGenerator,dite_eq_left h]
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change quotientMap T A U V n
      (ambientSection T A U V n (Finsupp.single ⟨σ,h⟩ 1)) =
      quotientMap T A U V n (generator T n σ 1)
    rw [ambientSection_generator]
  · rw [projectionOnGenerator,dite_eq_right h,zero_comp]
    exact (quotient_kills_excluded_generator T A U V n σ (not_not.mp h)).symm

theorem quotientProjection_section (n : ℕ) :
    quotientProjection T A U V n ≫ quotientSection T A U V n =
      𝟙 (quotientObj T A U V n) := by
  let : Epi (quotientMap T A U V n) :=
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
    Module.Basis (outsideIndex T A U V n) ℤ (quotientObj T A U V n) :=
  Finsupp.basisSingleOne.map (quotientIso T A U V n).symm.toLinearEquiv

theorem quotientBasis_generator (n : ℕ) (a : outsideIndex T A U V n) :
    quotientBasis T A U V n a =
      quotientMap T A U V n (generator T n a.val (1 : ℤ)) := by
  change quotientSection T A U V n (Finsupp.basisSingleOne a) = _
  change quotientMap T A U V n
    (ambientSection T A U V n (Finsupp.single a 1)) = _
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
  rw [← Submodule.ker_mkQ (denominator T A U V n)]
  exact LinearMap.mem_ker.mpr hz

theorem quotientFree (n : ℕ) : Module.Free ℤ (quotientObj T A U V n) :=
  Module.Free.of_basis (quotientBasis T A U V n)

theorem quotientProjective (n : ℕ) : Module.Projective ℤ (quotientObj T A U V n) :=
  Module.Projective.of_basis (quotientBasis T A U V n)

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
      exact (show imageSub T A j ≤ denominator T A U V j from le_sup_left.trans le_sup_left) (image_preserved T A i j hx)
    · intro x hx
      exact (show imageSub T U j ≤ denominator T A U V j from le_sup_right.trans le_sup_left) (image_preserved T U i j hx)
  · intro x hx
    exact (show imageSub T V j ≤ denominator T A U V j from le_sup_right) (image_preserved T V i j hx)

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

noncomputable def quotientComplex : ChainComplex (ModuleCat.{0} ℤ) ℕ where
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
    Module.Projective ℤ ((quotientComplex T A U V).X n) :=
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
end WST.Hodge.SmallQuotientFreeCore
