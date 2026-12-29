import HodgeSmallSingularChains
import HodgeRelativeCohomologyTriple

/-! DRAFT: relative small-chain short exact sequence and its integral dual.
This works with actual quotient singular chains C(T)/C(A) and the images
of U,V,U∩V in it. Relative image intersection was previously bound by
simplex coproduct projectors. The complementary projector gives a degreewise
section of addition, and the overlap projector gives a degreewise retraction
of the signed overlap map. The cochain sequence is therefore exact over ℤ.
No small-to-full quasi-isomorphism, barycentric subdivision, excision,
full Mayer--Vietoris, Thom class, or supported duality theorem is asserted.
No kernel receipt; imports earlier unqualified modules. -/

noncomputable section
namespace WST.Hodge.RelativeSmallExact
open CategoryTheory AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairExact
open WST.Hodge.RelativeTripleExact
open WST.Hodge.RelativeCohomologyTriple
open WST.Hodge.SmallSingularChains
universe u

variable (T : TopCat.{u}) (A U V : Set T)

noncomputable abbrev R (S : Set T) (n : ℕ) := relativeImage T A S n
noncomputable abbrev Q (n : ℕ) := R T A U n ⊔ R T A V n
noncomputable abbrev P (S : Set T) (n : ℕ) := relativeProjector T A S n

theorem i_le_u (n : ℕ) : R T A (U ∩ V) n ≤ R T A U n := by
  rw [R,relativeImage_inter_eq_inf]
  exact inf_le_left

theorem i_le_v (n : ℕ) : R T A (U ∩ V) n ≤ R T A V n := by
  rw [R,relativeImage_inter_eq_inf]
  exact inf_le_right

theorem small_preserved (i j : ℕ) : Q T A U V i ≤ (Q T A U V j).comap (relD T A i j) := by
  apply sup_le
  · intro x hx
    exact le_sup_left (relativeImage_preserved T A U i j hx)
  · intro x hx
    exact le_sup_right (relativeImage_preserved T A V i j hx)

-- Restrict the actual relative singular boundary to an invariant family
-- of its submodules, so the small complex uses the actual boundary.
noncomputable def restrictedRelD
    (M : ∀ n : ℕ, Submodule ℤ (relChains T A n))
    (hM : ∀ i j, M i ≤ (M j).comap (relD T A i j)) (i j : ℕ) :
    M i →ₗ[ℤ] M j :=
  ((relD T A i j).comp (M i).subtype).codRestrict (M j)
    (fun x => hM i j x.property)

theorem restrictedRelD_squared
    (M : ∀ n : ℕ, Submodule ℤ (relChains T A n))
    (hM : ∀ i j, M i ≤ (M j).comap (relD T A i j))
    (i j k : ℕ) (x : M i) :
    restrictedRelD T A M hM j k (restrictedRelD T A M hM i j x) = 0 := by
  apply Subtype.ext
  exact relD_squared T A i j k x.val

noncomputable def restrictedRelComplex
    (M : ∀ n : ℕ, Submodule ℤ (relChains T A n))
    (hM : ∀ i j, M i ≤ (M j).comap (relD T A i j)) :
    ChainComplex (ModuleCat.{u} ℤ) ℕ where
  X n := ModuleCat.of ℤ (M n)
  d i j := ModuleCat.ofHom (restrictedRelD T A M hM i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    change relD T A i j x.val = 0
    rw [relD_shape T A i j h]
    rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact restrictedRelD_squared T A M hM i j k x

noncomputable abbrev relativeImageComplex (S : Set T) :=
  restrictedRelComplex T A (R T A S) (relativeImage_preserved T A S)

noncomputable abbrev relativeSmallComplex :=
  restrictedRelComplex T A (Q T A U V) (small_preserved T A U V)

-- Actual local relative chains C(S)/C(S∩A) compare to their image in
-- C(T)/C(A), where the intersection uses the inherited subspace topology.
-- This avoids identifying an arbitrary quotient subgroup with local chains.
theorem local_pullback (S : Set T) (n : ℕ) :
    LinearMap.ker ((imageSub T A n).mkQ.comp (inc T S n).hom) =
      abImage T (S ∩ A) S Set.inter_subset_left n := by
  rw [LinearMap.ker_comp,Submodule.ker_mkQ,
      nested_image_pullback T (S ∩ A) S Set.inter_subset_left n,
      image_inter_eq_inf T S A n]
  ext x
  constructor
  · intro hx
    exact ⟨⟨x,rfl⟩,hx⟩
  · intro hx
    exact hx.2

noncomputable def localToImageOnChains (S : Set T) (n : ℕ) :
    (subC T S).X n →ₗ[ℤ] R T A S n :=
  ((imageSub T A n).mkQ.comp (inc T S n).hom).codRestrict (R T A S n)
    (fun x => ⟨inc T S n x,⟨x,rfl⟩,rfl⟩)

theorem localToImage_ker (S : Set T) (n : ℕ) :
    LinearMap.ker (localToImageOnChains T A S n) =
      abImage T (S ∩ A) S Set.inter_subset_left n := by
  rw [← local_pullback T A S n]
  ext x
  rw [LinearMap.mem_ker,LinearMap.mem_ker]
  constructor
  · exact fun h => congrArg Subtype.val h
  · exact fun h => Subtype.ext h

noncomputable def localToImage (S : Set T) (n : ℕ) :
    abRel T (S ∩ A) S Set.inter_subset_left n →ₗ[ℤ] R T A S n :=
  (abImage T (S ∩ A) S Set.inter_subset_left n).liftQ (localToImageOnChains T A S n)
    (le_of_eq (localToImage_ker T A S n).symm)

theorem localToImage_injective (S : Set T) (n : ℕ) :
    Function.Injective (localToImage T A S n) := by
  apply LinearMap.ker_eq_bot.mp
  unfold localToImage
  apply Submodule.ker_liftQ_eq_bot'
  exact (localToImage_ker T A S n).symm

theorem localToImage_surjective (S : Set T) (n : ℕ) :
    Function.Surjective (localToImage T A S n) := by
  intro z
  obtain ⟨x,hx,hz⟩ := z.property
  obtain ⟨b,rfl⟩ := hx
  exact ⟨(abImage T (S ∩ A) S Set.inter_subset_left n).mkQ b,Subtype.ext hz⟩

noncomputable def localRelativeEquiv (S : Set T) (n : ℕ) :
    abRel T (S ∩ A) S Set.inter_subset_left n ≃ₗ[ℤ] R T A S n :=
  LinearEquiv.ofBijective (localToImage T A S n)
    ⟨localToImage_injective T A S n,localToImage_surjective T A S n⟩

theorem localToImage_comm (S : Set T) (i j : ℕ)
    (x : abRel T (S ∩ A) S Set.inter_subset_left i) :
    restrictedRelD T A (R T A S) (relativeImage_preserved T A S) i j
      (localToImage T A S i x) =
      localToImage T A S j
        (abRelD T (S ∩ A) S Set.inter_subset_left i j x) := by
  obtain ⟨b,rfl⟩ := (abImage T (S ∩ A) S Set.inter_subset_left i).mkQ_surjective x
  apply Subtype.ext
  change (imageSub T A j).mkQ ((absC T).d i j (inc T S i b)) =
    (imageSub T A j).mkQ (inc T S j ((subC T S).d i j b))
  exact congrArg ((imageSub T A j).mkQ)
    (congrArg (fun f : (subC T S).X i ⟶ (absC T).X j => f b)
      ((inclusionChains T S).comm i j))

noncomputable def localComparison (S : Set T) :
    abRelativeComplex T (S ∩ A) S Set.inter_subset_left ⟶ relativeImageComplex T A S where
  f n := ModuleCat.ofHom (localToImage T A S n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact localToImage_comm T A S i j x

noncomputable def overlapIn (n : ℕ) :
    R T A (U ∩ V) n →ₗ[ℤ] R T A U n × R T A V n where
  toFun x := (⟨x.val,i_le_u T A U V n x.property⟩,
    ⟨-x.val,(R T A V n).neg_mem (i_le_v T A U V n x.property)⟩)
  map_add' x y := by
    apply Prod.ext <;> apply Subtype.ext
    · rfl
    · exact neg_add _ _
  map_smul' a x := by
    apply Prod.ext <;> apply Subtype.ext
    · rfl
    · exact (smul_neg a x.val).symm

noncomputable def sumOut (n : ℕ) : R T A U n × R T A V n →ₗ[ℤ] Q T A U V n where
  toFun z := ⟨z.1.val+z.2.val,(Q T A U V n).add_mem
    (le_sup_left z.1.property) (le_sup_right z.2.property)⟩
  map_add' x y := by
    apply Subtype.ext
    change (x.1.val+y.1.val)+(x.2.val+y.2.val) =
      (x.1.val+x.2.val)+(y.1.val+y.2.val)
    abel
  map_smul' a x := by
    apply Subtype.ext
    exact (smul_add a x.1.val x.2.val).symm

theorem overlapIn_injective (n : ℕ) : Function.Injective (overlapIn T A U V n) := by
  intro x y h
  apply Subtype.ext
  exact congrArg (fun z : R T A U n × R T A V n => z.1.val) h

theorem range_eq_ker (n : ℕ) :
    LinearMap.range (overlapIn T A U V n) = LinearMap.ker (sumOut T A U V n) := by
  ext z
  constructor
  · rintro ⟨x,rfl⟩
    apply LinearMap.mem_ker.mpr
    apply Subtype.ext
    exact add_neg_cancel _
  · intro hz
    have hs : z.1.val+z.2.val=0 := congrArg Subtype.val (LinearMap.mem_ker.mp hz)
    have he : z.1.val = -z.2.val := by
      calc
        z.1.val = (z.1.val+z.2.val)-z.2.val := by abel
        _ = -z.2.val := by rw [hs]; simp
    have hV : z.1.val ∈ R T A V n := by
      rw [he]
      exact (R T A V n).neg_mem z.2.property
    have hI : z.1.val ∈ R T A (U ∩ V) n := by
      rw [R,relativeImage_inter_eq_inf]
      exact ⟨z.1.property,hV⟩
    refine ⟨⟨z.1.val,hI⟩,?_⟩
    apply Prod.ext <;> apply Subtype.ext
    · rfl
    · change -z.1.val=z.2.val
      rw [he,neg_neg]

-- Complementary simplex projection gives a canonical degreewise split
-- of sumOut on the small complex; unlike a chain-map splitting this
-- does not claim that the projection commutes with boundary.
theorem projectU_preservesV (n : ℕ) (x : relChains T A n) (hx : x ∈ R T A V n) :
    P T A U n x ∈ R T A V n := by
  have h : P T A U n x = P T A (V ∩ U) n x := by
    rw [← relativeProjector_inter T V U A n x,
      relativeProjector_fixes T A V n x hx]
  rw [h]
  exact i_le_u T A V U n (relativeProjector_mem T A (V ∩ U) n x)

theorem complementary_mem (n : ℕ) (z : Q T A U V n) :
    z.val - P T A U n z.val ∈ R T A V n := by
  obtain ⟨x,hx,y,hy,hxy⟩ := Submodule.mem_sup.mp z.property
  rw [← hxy,map_add,relativeProjector_fixes T A U n x hx]
  have he : (x+y)-(x+P T A U n y)=y-P T A U n y := by abel
  rw [he]
  exact (R T A V n).sub_mem hy (projectU_preservesV T A U V n y hy)

noncomputable def sumSection (n : ℕ) :
    Q T A U V n →ₗ[ℤ] R T A U n × R T A V n where
  toFun z := (⟨P T A U n z.val,relativeProjector_mem T A U n z.val⟩,
    ⟨z.val-P T A U n z.val,complementary_mem T A U V n z⟩)
  map_add' x y := by
    apply Prod.ext <;> apply Subtype.ext
    · exact map_add (P T A U n) _ _
    · change (x.val+y.val)-P T A U n (x.val+y.val) =
        (x.val-P T A U n x.val)+(y.val-P T A U n y.val)
      rw [map_add]
      abel
  map_smul' a x := by
    apply Prod.ext <;> apply Subtype.ext
    · exact map_smul (P T A U n) _ _
    · change a • x.val-P T A U n (a • x.val) =
        a • (x.val-P T A U n x.val)
      rw [map_smul,smul_sub]

theorem sumSection_spec (n : ℕ) (z : Q T A U V n) :
    sumOut T A U V n (sumSection T A U V n z) = z := by
  apply Subtype.ext
  change P T A U n z.val+(z.val-P T A U n z.val)=z.val
  abel

noncomputable def overlapRetraction (n : ℕ) :
    R T A U n × R T A V n →ₗ[ℤ] R T A (U ∩ V) n :=
  ((P T A (U ∩ V) n).comp ((R T A U n).subtype.comp (LinearMap.fst ℤ _ _))).codRestrict
    (R T A (U ∩ V) n) (fun z => relativeProjector_mem T A (U ∩ V) n z.1.val)

theorem overlapRetraction_spec (n : ℕ) (x : R T A (U ∩ V) n) :
    overlapRetraction T A U V n (overlapIn T A U V n x) = x := by
  apply Subtype.ext
  exact relativeProjector_fixes T A (U ∩ V) n x.val x.property

noncomputable def pairD (i j : ℕ) :
    R T A U i × R T A V i →ₗ[ℤ] R T A U j × R T A V j :=
  (restrictedRelD T A (R T A U) (relativeImage_preserved T A U) i j).prodMap
    (restrictedRelD T A (R T A V) (relativeImage_preserved T A V) i j)

noncomputable def pairComplex : ChainComplex (ModuleCat.{u} ℤ) ℕ where
  X n := ModuleCat.of ℤ (R T A U n × R T A V n)
  d i j := ModuleCat.ofHom (pairD T A U V i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext <;> apply Subtype.ext
    · change relD T A i j x.1.val=0
      rw [relD_shape T A i j h] <;> rfl
    · change relD T A i j x.2.val=0
      rw [relD_shape T A i j h] <;> rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · exact restrictedRelD_squared T A (R T A U) (relativeImage_preserved T A U) i j k x.1
    · exact restrictedRelD_squared T A (R T A V) (relativeImage_preserved T A V) i j k x.2

noncomputable def overlapChainMap :
    relativeImageComplex T A (U ∩ V) ⟶ pairComplex T A U V where
  f n := ModuleCat.ofHom (overlapIn T A U V n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext <;> apply Subtype.ext
    · rfl
    · exact map_neg (relD T A i j) x.val

noncomputable def sumChainMap : pairComplex T A U V ⟶ relativeSmallComplex T A U V where
  f n := ModuleCat.ofHom (sumOut T A U V n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    exact map_add (relD T A i j) x.1.val x.2.val

noncomputable def relativeSmallInclusion :
    relativeSmallComplex T A U V ⟶ relativeComplex T A where
  f n := ModuleCat.ofHom (Q T A U V n).subtype
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

noncomputable def relativeSmallSequence : ShortComplex (ChainComplex (ModuleCat.{u} ℤ) ℕ) :=
  ShortComplex.mk (overlapChainMap T A U V) (sumChainMap T A U V) (by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    change sumOut T A U V n (overlapIn T A U V n x)=0
    apply LinearMap.mem_ker.mp
    rw [← range_eq_ker]
    exact ⟨x,rfl⟩)

theorem relativeSmallSequence_shortExact : (relativeSmallSequence T A U V).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  constructor
  · exact (ShortComplex.moduleCat_exact_iff_range_eq_ker _).mpr (range_eq_ker T A U V n)
  · exact (ModuleCat.mono_iff_injective _).mpr (overlapIn_injective T A U V n)
  · exact (ModuleCat.epi_iff_surjective _).mpr
      (fun z => ⟨sumSection T A U V n z,sumSection_spec T A U V n z⟩)

-- The dual is integral: degreewise splits make restriction surjective,
-- and annihilation of overlap forces a functional to factor through sum.
theorem dual_range_eq_ker (n : ℕ) :
    LinearMap.range (precomp (sumOut T A U V n)) =
      LinearMap.ker (precomp (overlapIn T A U V n)) := by
  ext f
  constructor
  · rintro ⟨g,rfl⟩
    apply LinearMap.mem_ker.mpr
    apply LinearMap.ext
    intro x
    change g (sumOut T A U V n (overlapIn T A U V n x))=0
    have hz : sumOut T A U V n (overlapIn T A U V n x)=0 := by
      apply LinearMap.mem_ker.mp
      rw [← range_eq_ker]
      exact ⟨x,rfl⟩
    rw [hz,map_zero]
  · intro hf
    have hf0 := LinearMap.mem_ker.mp hf
    refine ⟨f.comp (sumSection T A U V n),?_⟩
    apply LinearMap.ext
    intro x
    have hz : x - sumSection T A U V n (sumOut T A U V n x) ∈
        LinearMap.ker (sumOut T A U V n) := by
      apply LinearMap.mem_ker.mpr
      rw [map_sub,sumSection_spec,sub_self]
    rw [← range_eq_ker] at hz
    obtain ⟨z,hz⟩ := hz
    have h0 : f (x-sumSection T A U V n (sumOut T A U V n x))=0 := by
      rw [← hz]
      exact LinearMap.congr_fun hf0 z
    rw [map_sub] at h0
    exact (sub_eq_zero.mp h0).symm

theorem dualFirst_injective (n : ℕ) : Function.Injective (precomp (sumOut T A U V n)) := by
  intro f g h
  apply LinearMap.ext
  intro z
  have hh := LinearMap.congr_fun h (sumSection T A U V n z)
  change f (sumOut T A U V n (sumSection T A U V n z)) =
    g (sumOut T A U V n (sumSection T A U V n z)) at hh
  simpa only [sumSection_spec] using hh

theorem dualSecond_surjective (n : ℕ) :
    Function.Surjective (precomp (overlapIn T A U V n)) := by
  intro f
  refine ⟨f.comp (overlapRetraction T A U V n),?_⟩
  apply LinearMap.ext
  intro x
  exact congrArg f (overlapRetraction_spec T A U V n x)

noncomputable def relativeSmallCochainSequence : ShortComplex (CochainComplex (ModuleCat.{u} ℤ) ℕ) :=
  ShortComplex.mk (dualMap (sumChainMap T A U V)) (dualMap (overlapChainMap T A U V)) (by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro g
    apply LinearMap.ext
    intro x
    change g (sumOut T A U V n (overlapIn T A U V n x))=0
    have hz : sumOut T A U V n (overlapIn T A U V n x)=0 := by
      apply LinearMap.mem_ker.mp
      rw [← range_eq_ker]
      exact ⟨x,rfl⟩
    rw [hz,map_zero])

theorem relativeSmallCochainSequence_shortExact :
    (relativeSmallCochainSequence T A U V).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  constructor
  · exact (ShortComplex.moduleCat_exact_iff_range_eq_ker _).mpr (dual_range_eq_ker T A U V n)
  · exact (ModuleCat.mono_iff_injective _).mpr (dualFirst_injective T A U V n)
  · exact (ModuleCat.epi_iff_surjective _).mpr (dualSecond_surjective T A U V n)

-- Cohomology of the SMALL complex, not yet H^*(T,A) by excision.
noncomputable def smallConnecting (n : ℕ) :
    (dualComplex (relativeImageComplex T A (U ∩ V))).homology n ⟶
      (dualComplex (relativeSmallComplex T A U V)).homology (n+1) :=
  (relativeSmallCochainSequence_shortExact T A U V).δ n (n+1) (by rfl)

theorem smallConnecting_exact_before (n : ℕ) :
    (ShortComplex.mk
      (HomologicalComplex.homologyMap (dualMap (overlapChainMap T A U V)) n)
      (smallConnecting T A U V n)
      ((relativeSmallCochainSequence_shortExact T A U V).comp_δ n (n+1) (by rfl))).Exact :=
  (relativeSmallCochainSequence_shortExact T A U V).homology_exact₃ n (n+1) (by rfl)

theorem smallConnecting_exact_after (n : ℕ) :
    (ShortComplex.mk (smallConnecting T A U V n)
      (HomologicalComplex.homologyMap (dualMap (sumChainMap T A U V)) (n+1))
      ((relativeSmallCochainSequence_shortExact T A U V).δ_comp n (n+1) (by rfl))).Exact :=
  (relativeSmallCochainSequence_shortExact T A U V).homology_exact₁ n (n+1) (by rfl)

theorem smallCohomology_middle_exact (n : ℕ) :
    (ShortComplex.mk
      (HomologicalComplex.homologyMap (dualMap (sumChainMap T A U V)) n)
      (HomologicalComplex.homologyMap (dualMap (overlapChainMap T A U V)) n) (by
        change HomologicalComplex.homologyMap (relativeSmallCochainSequence T A U V).f n ≫
          HomologicalComplex.homologyMap (relativeSmallCochainSequence T A U V).g n = 0
        rw [← HomologicalComplex.homologyMap_comp,
          (relativeSmallCochainSequence T A U V).zero,HomologicalComplex.homologyMap_zero])).Exact :=
  (relativeSmallCochainSequence_shortExact T A U V).homology_exact₂ n

#print axioms smallCohomology_middle_exact
#print axioms localRelativeEquiv
#print axioms localComparison
#print axioms range_eq_ker
#print axioms sumSection_spec
#print axioms overlapRetraction_spec
#print axioms relativeSmallSequence_shortExact
#print axioms dual_range_eq_ker
#print axioms relativeSmallCochainSequence_shortExact
#print axioms smallConnecting
#print axioms smallConnecting_exact_before
#print axioms smallConnecting_exact_after
end WST.Hodge.RelativeSmallExact
