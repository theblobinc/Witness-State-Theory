import HodgeRelativePairExact
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Tactic.Abel

/-! DRAFT: actual small singular chains for a two-set cover. The intersection
of chain images is proved from the singular simplex coproduct generators
and the actual subspace inclusions, not from arbitrary subgroup algebra.

This is the algebraic Mayer--Vietoris input for C(U)+C(V), valid for
arbitrary subsets. For an open cover, the additional barycentric subdivision
chain homotopy/excision step comparing these small chains to ALL chains
of U∪V is still required. No full Mayer--Vietoris, Thom, or duality theorem.
Depends on the unqualified relative singular and pair exact drafts. -/

noncomputable section
namespace WST.Hodge.SmallSingularChains
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairExact
open scoped Simplicial
universe u

local instance (p : Prop) : Decidable p := Classical.propDecidable p

variable (T : TopCat.{u}) (U V : Set T)

noncomputable abbrev ambientSSet := TopCat.toSSet.obj T
noncomputable abbrev inclusionSSet (S : Set T) := TopCat.toSSet.map (inclusion T S)

-- A simplex is in the image precisely when its actual continuous map
-- takes values in the subspace. This uses restricted ULift Yoneda, the
-- definition of Mathlib's singular simplicial set.
def inside (S : Set T) (n : ℕ) (σ : ambientSSet T _⦋n⦌) : Prop :=
  ∃ a : (TopCat.toSSet.obj (TopCat.of S)) _⦋n⦌, (inclusionSSet T S).app _ a = σ

theorem inside_iff (S : Set T) (n : ℕ) (σ : ambientSSet T _⦋n⦌) :
    inside T S n σ ↔ ∀ x : SimplexCategory.toTop.obj ⦋n⦌, σ.down x ∈ S := by
  constructor
  · rintro ⟨a,rfl⟩ x
    exact (a.down x).property
  · intro h
    let a : SimplexCategory.toTop.obj ⦋n⦌ ⟶ TopCat.of S :=
      TopCat.ofHom ⟨fun x => ⟨σ.down x,h x⟩, σ.down.hom.continuous.subtype_mk _⟩
    refine ⟨ULift.up a, ?_⟩
    apply ULift.ext
    change a ≫ inclusion T S = σ.down
    ext x
    rfl

theorem inside_inter_iff (n : ℕ) (σ : ambientSSet T _⦋n⦌) :
    inside T (U ∩ V) n σ ↔ inside T U n σ ∧ inside T V n σ := by
  rw [inside_iff,inside_iff,inside_iff]
  constructor
  · intro h
    exact ⟨fun x => (h x).1,fun x => (h x).2⟩
  · rintro ⟨hU,hV⟩ x
    exact ⟨hU x,hV x⟩

-- Projection on the ambient singular free summands indexed by simplices
-- supported in S; on a generator it is identity or zero.
noncomputable def projector (S : Set T) (n : ℕ) :
    (absC T).X n ⟶ (absC T).X n :=
  actualRetraction T S n ≫ inc T S n

theorem projector_generator (S : Set T) (n : ℕ) (σ : ambientSSet T _⦋n⦌) :
    (ambientSSet T).ιChainComplex σ ≫ projector T S n =
      if inside T S n σ then (ambientSSet T).ιChainComplex σ else 0 := by
  classical
  unfold projector actualRetraction simplexRetraction
  rw [← Category.assoc,SSet.ιChainComplex,Sigma.ι_comp_desc]
  by_cases h : inside T S n σ
  · rw [if_pos h]
    change (if h' : ∃ a : (TopCat.toSSet.obj (TopCat.of S)) _⦋n⦌,
      (inclusionSSet T S).app _ a = σ then
        (TopCat.toSSet.obj (TopCat.of S)).ιChainComplex (Classical.choose h') else 0) ≫
      inc T S n = _
    rw [dif_pos h]
    change _ ≫ (SSet.chainComplexMap (inclusionSSet T S) Zcoeff).f n = _
    rw [SSet.ι_chainComplexMap_f,Classical.choose_spec h] <;> rfl
  · rw [if_neg h]
    change (if h' : ∃ a : (TopCat.toSSet.obj (TopCat.of S)) _⦋n⦌,
      (inclusionSSet T S).app _ a = σ then
        (TopCat.toSSet.obj (TopCat.of S)).ιChainComplex (Classical.choose h') else 0) ≫
      inc T S n = 0
    rw [dif_neg h,zero_comp]

theorem projector_inter (n : ℕ) :
    projector T U n ≫ projector T V n = projector T (U ∩ V) n := by
  classical
  apply SSet.chainComplex_hom_ext
  intro σ
  rw [← Category.assoc,projector_generator,projector_generator]
  by_cases hU : inside T U n σ
  · rw [if_pos hU,projector_generator]
    by_cases hV : inside T V n σ
    · rw [if_pos hV,if_pos ((inside_inter_iff T U V n σ).mpr ⟨hU,hV⟩)]
    · rw [if_neg hV,if_neg (fun h => hV ((inside_inter_iff T U V n σ).mp h).2)]
  · rw [if_neg hU,zero_comp,
      if_neg (fun h => hU ((inside_inter_iff T U V n σ).mp h).1)]

theorem projector_fixes_image (S : Set T) (n : ℕ) (x : (absC T).X n)
    (hx : x ∈ imageSub T S n) : projector T S n x = x := by
  obtain ⟨y,rfl⟩ := hx
  have h : inc T S n ≫ projector T S n = inc T S n := by
    rw [projector,← Category.assoc,actualRetraction_spec,Category.id_comp]
  exact congrArg (fun f : (subC T S).X n ⟶ (absC T).X n => f y) h

theorem projector_mem_image (S : Set T) (n : ℕ) (x : (absC T).X n) :
    projector T S n x ∈ imageSub T S n :=
  ⟨actualRetraction T S n x,rfl⟩

-- Central geometric-generator binding: actual intersections of free
-- singular chain images, including arbitrary non-finitely generated groups.
theorem image_inter_eq_inf (n : ℕ) :
    imageSub T (U ∩ V) n = imageSub T U n ⊓ imageSub T V n := by
  apply le_antisymm
  · exact le_inf (nestedImages T (U ∩ V) U Set.inter_subset_left n)
      (nestedImages T (U ∩ V) V Set.inter_subset_right n)
  · intro z hz
    have hu := projector_fixes_image T U n z hz.1
    have hv := projector_fixes_image T V n z hz.2
    have h : projector T (U ∩ V) n z = z := by
      rw [← projector_inter]
      change projector T V n (projector T U n z) = z
      rw [hu,hv]
    rw [← h]
    exact projector_mem_image T (U ∩ V) n z

noncomputable abbrev smallSub (n : ℕ) := imageSub T U n ⊔ imageSub T V n

theorem small_preserved (i j : ℕ) :
    smallSub T U V i ≤ (smallSub T U V j).comap ((absC T).d i j).hom := by
  apply sup_le
  · intro x hx
    exact le_sup_left (image_preserved T U i j hx)
  · intro x hx
    exact le_sup_right (image_preserved T V i j hx)

-- Generic restriction of the actual ambient differential to an invariant
-- family of submodules (used for U, V, U∩V and the small chains).
noncomputable def restrictedD
    (P : ∀ n : ℕ, Submodule ℤ ((absC T).X n))
    (hP : ∀ i j, P i ≤ (P j).comap ((absC T).d i j).hom) (i j : ℕ) :
    P i →ₗ[ℤ] P j :=
  (((absC T).d i j).hom.comp (P i).subtype).codRestrict (P j)
    (fun x => hP i j x.property)

theorem restrictedD_squared
    (P : ∀ n : ℕ, Submodule ℤ ((absC T).X n))
    (hP : ∀ i j, P i ≤ (P j).comap ((absC T).d i j).hom)
    (i j k : ℕ) (x : P i) :
    restrictedD T P hP j k (restrictedD T P hP i j x) = 0 := by
  apply Subtype.ext
  exact congrArg (fun f : (absC T).X i ⟶ (absC T).X k => f x.val)
    ((absC T).d_comp_d i j k)

noncomputable def restrictedComplex
    (P : ∀ n : ℕ, Submodule ℤ ((absC T).X n))
    (hP : ∀ i j, P i ≤ (P j).comap ((absC T).d i j).hom) :
    ChainComplex (ModuleCat.{u} ℤ) ℕ where
  X n := ModuleCat.of ℤ (P n)
  d i j := ModuleCat.ofHom (restrictedD T P hP i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    change (absC T).d i j x.val = 0
    rw [(absC T).shape i j h]
    rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact restrictedD_squared T P hP i j k x

noncomputable abbrev imageComplex (S : Set T) :=
  restrictedComplex T (imageSub T S) (image_preserved T S)

noncomputable abbrev smallComplex :=
  restrictedComplex T (smallSub T U V) (small_preserved T U V)

-- The actual singular chains of a subspace compare to their ambient image.
noncomputable def imageComparison (S : Set T) : subC T S ⟶ imageComplex T S where
  f n := ModuleCat.ofHom ((inc T S n).hom.codRestrict (imageSub T S n)
    (fun x => ⟨x,rfl⟩))
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    exact congrArg (fun f : (subC T S).X i ⟶ (absC T).X j => f x)
      ((inclusionChains T S).comm i j)

theorem imageComparison_bijective (S : Set T) (n : ℕ) :
    Function.Bijective ((imageComparison T S).f n) := by
  constructor
  · intro x y h
    exact inclusion_degree_injective T S n (congrArg Subtype.val h)
  · intro z
    obtain ⟨x,hx⟩ := z.property
    exact ⟨x,Subtype.ext hx⟩

-- This is the actual inclusion whose quasi-isomorphism needs the subsequent
-- subdivision/excision argument for open covers; it is not claimed here.
noncomputable def smallInclusion : smallComplex T U V ⟶ absC T where
  f n := ModuleCat.ofHom (smallSub T U V n).subtype
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

-- Degreewise sequence C(U∩V) → C(U) ⊕ C(V) → Csmall,
-- using the actual ambient images; first map (x,-x), second map sum.
noncomputable def overlapIn (n : ℕ) :
    imageSub T (U ∩ V) n →ₗ[ℤ] imageSub T U n × imageSub T V n where
  toFun x := (⟨x.val,nestedImages T (U ∩ V) U Set.inter_subset_left n x.property⟩,
    ⟨-x.val,(imageSub T V n).neg_mem
      (nestedImages T (U ∩ V) V Set.inter_subset_right n x.property)⟩)
  map_add' x y := by
    apply Prod.ext <;> apply Subtype.ext
    · rfl
    · exact neg_add _ _
  map_smul' a x := by
    apply Prod.ext <;> apply Subtype.ext
    · rfl
    · exact (smul_neg a x.val).symm

noncomputable def sumOut (n : ℕ) :
    imageSub T U n × imageSub T V n →ₗ[ℤ] smallSub T U V n where
  toFun z := ⟨z.1.val + z.2.val,
    (smallSub T U V n).add_mem (le_sup_left z.1.property) (le_sup_right z.2.property)⟩
  map_add' x y := by
    apply Subtype.ext
    change (x.1.val + y.1.val) + (x.2.val + y.2.val) =
      (x.1.val + x.2.val) + (y.1.val + y.2.val)
    abel
  map_smul' a x := by
    apply Subtype.ext
    exact (smul_add a x.1.val x.2.val).symm

theorem overlapIn_injective (n : ℕ) : Function.Injective (overlapIn T U V n) := by
  intro x y h
  apply Subtype.ext
  exact congrArg (fun z : imageSub T U n × imageSub T V n => z.1.val) h

theorem sumOut_surjective (n : ℕ) : Function.Surjective (sumOut T U V n) := by
  intro z
  obtain ⟨x,hx,y,hy,hxy⟩ := Submodule.mem_sup.mp z.property
  exact ⟨(⟨x,hx⟩,⟨y,hy⟩),Subtype.ext hxy⟩

theorem small_range_eq_ker (n : ℕ) :
    LinearMap.range (overlapIn T U V n) = LinearMap.ker (sumOut T U V n) := by
  ext z
  constructor
  · rintro ⟨x,rfl⟩
    apply LinearMap.mem_ker.mpr
    apply Subtype.ext
    change x.val + -x.val = 0
    exact add_neg_cancel _
  · intro hz
    have hs : z.1.val + z.2.val = 0 :=
      congrArg Subtype.val (LinearMap.mem_ker.mp hz)
    have he : z.1.val = -z.2.val := by
      calc
        z.1.val = (z.1.val + z.2.val)-z.2.val := by abel
        _ = -z.2.val := by rw [hs]; simp
    have hV : z.1.val ∈ imageSub T V n := by
      rw [he]
      exact (imageSub T V n).neg_mem z.2.property
    have hi : z.1.val ∈ imageSub T (U ∩ V) n := by
      rw [image_inter_eq_inf]
      exact ⟨z.1.property,hV⟩
    refine ⟨⟨z.1.val,hi⟩,?_⟩
    apply Prod.ext <;> apply Subtype.ext
    · rfl
    · change -z.1.val = z.2.val
      rw [he,neg_neg]

-- The degreewise short exact sequence intertwines the actual differential.
noncomputable def pairD (i j : ℕ) :
    imageSub T U i × imageSub T V i →ₗ[ℤ] imageSub T U j × imageSub T V j :=
  (restrictedD T (imageSub T U) (image_preserved T U) i j).prodMap
    (restrictedD T (imageSub T V) (image_preserved T V) i j)

theorem overlapIn_comm (i j : ℕ) (x : imageSub T (U ∩ V) i) :
    pairD T U V i j (overlapIn T U V i x) =
      overlapIn T U V j
        (restrictedD T (imageSub T (U ∩ V)) (image_preserved T (U ∩ V)) i j x) := by
  apply Prod.ext <;> apply Subtype.ext
  · rfl
  · exact map_neg ((absC T).d i j).hom x.val

theorem sumOut_comm (i j : ℕ) (x : imageSub T U i × imageSub T V i) :
    restrictedD T (smallSub T U V) (small_preserved T U V) i j (sumOut T U V i x) =
      sumOut T U V j (pairD T U V i j x) := by
  apply Subtype.ext
  exact map_add ((absC T).d i j).hom x.1.val x.2.val

noncomputable def imagePairComplex : ChainComplex (ModuleCat.{u} ℤ) ℕ where
  X n := ModuleCat.of ℤ (imageSub T U n × imageSub T V n)
  d i j := ModuleCat.ofHom (pairD T U V i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    apply Prod.ext <;> apply Subtype.ext
    · change (absC T).d i j z.1.val = 0
      rw [(absC T).shape i j h] <;> rfl
    · change (absC T).d i j z.2.val = 0
      rw [(absC T).shape i j h] <;> rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    apply Prod.ext
    · exact restrictedD_squared T (imageSub T U) (image_preserved T U) i j k z.1
    · exact restrictedD_squared T (imageSub T V) (image_preserved T V) i j k z.2

noncomputable def overlapChainMap :
    imageComplex T (U ∩ V) ⟶ imagePairComplex T U V where
  f n := ModuleCat.ofHom (overlapIn T U V n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact overlapIn_comm T U V i j x

noncomputable def sumChainMap : imagePairComplex T U V ⟶ smallComplex T U V where
  f n := ModuleCat.ofHom (sumOut T U V n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact sumOut_comm T U V i j x

noncomputable def smallSequence : ShortComplex (ChainComplex (ModuleCat.{u} ℤ) ℕ) :=
  ShortComplex.mk (overlapChainMap T U V) (sumChainMap T U V) (by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    change sumOut T U V n (overlapIn T U V n x) = 0
    apply LinearMap.mem_ker.mp
    rw [← small_range_eq_ker]
    exact ⟨x,rfl⟩)

theorem smallSequence_shortExact : (smallSequence T U V).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  constructor
  · exact (ShortComplex.moduleCat_exact_iff_range_eq_ker _).mpr (small_range_eq_ker T U V n)
  · exact (ModuleCat.mono_iff_injective _).mpr (overlapIn_injective T U V n)
  · exact (ModuleCat.epi_iff_surjective _).mpr (sumOut_surjective T U V n)

-- Relative-cover addendum: these coordinate projectors also preserve
-- the image of any subspace A, because the simplex image intersection
-- relation is symmetric. Therefore they act on actual relative chains.
variable (A : Set T)

theorem projector_preserves_relative (S : Set T) (n : ℕ) :
    imageSub T A n ≤ (imageSub T A n).comap (projector T S n).hom := by
  intro x hx
  have hA := projector_fixes_image T A n x hx
  have hcomm : projector T S n ≫ projector T A n =
      projector T A n ≫ projector T S n := by
    rw [projector_inter,projector_inter,Set.inter_comm]
  have h : projector T A n (projector T S n x) = projector T S n x := by
    calc
      _ = projector T S n (projector T A n x) :=
        congrArg (fun f : (absC T).X n ⟶ (absC T).X n => f x) hcomm
      _ = _ := by rw [hA]
  change projector T S n x ∈ imageSub T A n
  rw [← h]
  exact projector_mem_image T A n _

noncomputable def relativeProjector (S : Set T) (n : ℕ) :
    relChains T A n →ₗ[ℤ] relChains T A n :=
  (imageSub T A n).mapQ (imageSub T A n) (projector T S n).hom
    (projector_preserves_relative T A S n)

noncomputable abbrev relativeImage (S : Set T) (n : ℕ) :=
  (imageSub T S n).map (imageSub T A n).mkQ

theorem relativeProjector_mem (S : Set T) (n : ℕ) (z : relChains T A n) :
    relativeProjector T A S n z ∈ relativeImage T A S n := by
  obtain ⟨x,rfl⟩ := (imageSub T A n).mkQ_surjective z
  exact ⟨projector T S n x,projector_mem_image T S n x,rfl⟩

theorem relativeProjector_fixes (S : Set T) (n : ℕ) (z : relChains T A n)
    (hz : z ∈ relativeImage T A S n) : relativeProjector T A S n z = z := by
  obtain ⟨x,hx,rfl⟩ := hz
  change (imageSub T A n).mkQ (projector T S n x) = (imageSub T A n).mkQ x
  rw [projector_fixes_image T S n x hx]

theorem relativeProjector_inter (n : ℕ) (z : relChains T A n) :
    relativeProjector T A V n (relativeProjector T A U n z) =
      relativeProjector T A (U ∩ V) n z := by
  obtain ⟨x,rfl⟩ := (imageSub T A n).mkQ_surjective z
  change (imageSub T A n).mkQ (projector T V n (projector T U n x)) =
    (imageSub T A n).mkQ (projector T (U ∩ V) n x)
  exact congrArg ((imageSub T A n).mkQ)
    (congrArg (fun f : (absC T).X n ⟶ (absC T).X n => f x) (projector_inter T U V n))

-- The intersection identity now holds after quotienting by all chains
-- supported in A, rather than assuming arbitrary images preserve infima.
theorem relativeImage_inter_eq_inf (n : ℕ) :
    relativeImage T A (U ∩ V) n =
      relativeImage T A U n ⊓ relativeImage T A V n := by
  apply le_antisymm
  · exact le_inf (Submodule.map_mono
      (nestedImages T (U ∩ V) U Set.inter_subset_left n))
      (Submodule.map_mono (nestedImages T (U ∩ V) V Set.inter_subset_right n))
  · intro z hz
    have hu := relativeProjector_fixes T A U n z hz.1
    have hv := relativeProjector_fixes T A V n z hz.2
    have h : relativeProjector T A (U ∩ V) n z = z := by
      rw [← relativeProjector_inter T U V A n z,hu,hv]
    rw [← h]
    exact relativeProjector_mem T A (U ∩ V) n z

theorem relativeImage_preserved (S : Set T) (i j : ℕ) :
    relativeImage T A S i ≤ (relativeImage T A S j).comap (relD T A i j) := by
  rintro z ⟨x,hx,rfl⟩
  exact ⟨(absC T).d i j x,image_preserved T S i j hx,(relD_mkQ T A i j x).symm⟩

#print axioms relativeImage_inter_eq_inf
#print axioms relativeImage_preserved
#print axioms imageComparison_bijective
#print axioms smallInclusion
#print axioms smallSequence_shortExact
#print axioms inside_iff
#print axioms projector_inter
#print axioms image_inter_eq_inf
#print axioms small_preserved
#print axioms smallComplex
#print axioms overlapIn_injective
#print axioms sumOut_surjective
#print axioms small_range_eq_ker
#print axioms overlapIn_comm
#print axioms sumOut_comm
end WST.Hodge.SmallSingularChains
