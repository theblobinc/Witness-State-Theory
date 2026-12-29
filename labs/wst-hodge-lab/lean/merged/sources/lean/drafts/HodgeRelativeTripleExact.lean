import HodgeRelativePairExact
import Mathlib.Algebra.Homology.HomologySequence

/-! DRAFT: actual nested topological pair A ⊆ B ⊆ T, the left relative
complex C(B)/C(A), its canonical identification with the quotient Q/P
of ambient chain images, and the triple short exact chain sequence.
Imports both preceding UNQUALIFIED relative-pair drafts; no kernel receipt.
The connecting homology map is the existing Mathlib snake construction.
No cohomology LES, excision, Thom class, cap product or supported duality. -/

noncomputable section
namespace WST.Hodge.RelativeTripleExact
open CategoryTheory AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairExact
universe u

variable (T : TopCat.{u}) (A B : Set T) (hAB : A ⊆ B)

noncomputable def abChainMap : subC T A ⟶ subC T B :=
  singularF.map (nestedInclusion T A B hAB)
noncomputable abbrev abInc (n : ℕ) := (abChainMap T A B hAB).f n
noncomputable abbrev abImage (n : ℕ) := LinearMap.range (abInc T A B hAB n).hom
noncomputable abbrev abRel (n : ℕ) := (subC T B).X n ⧸ abImage T A B hAB n

theorem nested_chain_comp (n : ℕ) (a : (subC T A).X n) :
    inc T B n (abInc T A B hAB n a) = inc T A n a := by
  have h := singularF.map_comp (nestedInclusion T A B hAB) (inclusion T B)
  rw [nestedInclusion_comp] at h
  exact (congrArg (fun f : subC T A ⟶ absC T => f.f n a) h).symm

-- Pulling back the A-image along the actual B-inclusion gives exactly
-- the A-image inside B, because the B-inclusion is injective.
theorem nested_image_pullback (n : ℕ) :
    abImage T A B hAB n = (imageSub T A n).comap (inc T B n).hom := by
  ext b
  constructor
  · rintro ⟨a,rfl⟩
    exact ⟨a,(nested_chain_comp T A B hAB n a).symm⟩
  · rintro ⟨a,ha⟩
    exact ⟨a, inclusion_degree_injective T B n
      ((nested_chain_comp T A B hAB n a).trans ha)⟩

noncomputable def bToImage (n : ℕ) :
    (subC T B).X n →ₗ[ℤ] imageSub T B n :=
  (inc T B n).hom.codRestrict (imageSub T B n) (fun b => ⟨b,rfl⟩)

theorem bToImage_surjective (n : ℕ) :
    Function.Surjective (bToImage T B n) := by
  intro q
  obtain ⟨b,hb⟩ := q.property
  exact ⟨b, Subtype.ext hb⟩

theorem image_comap (n : ℕ) :
    ((imageSub T A n).comap (imageSub T B n).subtype).comap (bToImage T B n)
      = abImage T A B hAB n := by
  ext b
  change inc T B n b ∈ imageSub T A n ↔ b ∈ abImage T A B hAB n
  rw [nested_image_pullback]

-- Linear equivalence of actual B-relative chains with the Q/P quotient
-- inside ambient chains; in particular no arbitrary replacement basis.
noncomputable def relativeToImage (n : ℕ) :
    abRel T A B hAB n →ₗ[ℤ] tripleLeftChains T A B n :=
  (abImage T A B hAB n).mapQ
    ((imageSub T A n).comap (imageSub T B n).subtype) (bToImage T B n)
    (le_of_eq (image_comap T A B hAB n).symm)

theorem relativeToImage_injective (n : ℕ) :
    Function.Injective (relativeToImage T A B hAB n) := by
  apply LinearMap.ker_eq_bot.mp
  unfold relativeToImage
  rw [Submodule.ker_mapQ, image_comap, Submodule.mkQ_map_self]

theorem relativeToImage_surjective (n : ℕ) :
    Function.Surjective (relativeToImage T A B hAB n) := by
  intro z
  obtain ⟨q,rfl⟩ :=
    ((imageSub T A n).comap (imageSub T B n).subtype).mkQ_surjective z
  obtain ⟨b,rfl⟩ := bToImage_surjective T B n q
  exact ⟨(abImage T A B hAB n).mkQ b,rfl⟩

noncomputable def relativeImageEquiv (n : ℕ) :
    abRel T A B hAB n ≃ₗ[ℤ] tripleLeftChains T A B n :=
  LinearEquiv.ofBijective (relativeToImage T A B hAB n)
    ⟨relativeToImage_injective T A B hAB n,relativeToImage_surjective T A B hAB n⟩

theorem abImage_preserved (i j : ℕ) :
    abImage T A B hAB i ≤ (abImage T A B hAB j).comap ((subC T B).d i j).hom := by
  rintro z ⟨a,rfl⟩
  change (subC T B).d i j (abInc T A B hAB i a) ∈ abImage T A B hAB j
  exact ⟨(subC T A).d i j a,
    (congrArg (fun f : (subC T A).X i ⟶ (subC T B).X j => f a)
      ((abChainMap T A B hAB).comm i j)).symm⟩

noncomputable def abRelD (i j : ℕ) :
    abRel T A B hAB i →ₗ[ℤ] abRel T A B hAB j :=
  (abImage T A B hAB i).mapQ (abImage T A B hAB j) ((subC T B).d i j).hom
    (abImage_preserved T A B hAB i j)

theorem abRelD_mkQ (i j : ℕ) (b : (subC T B).X i) :
    abRelD T A B hAB i j ((abImage T A B hAB i).mkQ b) =
      (abImage T A B hAB j).mkQ ((subC T B).d i j b) := rfl

theorem abRelD_squared (i j k : ℕ) (z : abRel T A B hAB i) :
    abRelD T A B hAB j k (abRelD T A B hAB i j z) = 0 := by
  obtain ⟨b,rfl⟩ := (abImage T A B hAB i).mkQ_surjective z
  rw [abRelD_mkQ, abRelD_mkQ]
  have h : (subC T B).d j k ((subC T B).d i j b) = 0 :=
    congrArg (fun f : (subC T B).X i ⟶ (subC T B).X k => f b)
      ((subC T B).d_comp_d i j k)
  rw [h,map_zero]

theorem abRelD_shape (i j : ℕ) (h : ¬ (ComplexShape.down ℕ).Rel i j) :
    abRelD T A B hAB i j = 0 := by
  apply LinearMap.ext
  intro z
  obtain ⟨b,rfl⟩ := (abImage T A B hAB i).mkQ_surjective z
  rw [abRelD_mkQ, (subC T B).shape i j h]
  simp

noncomputable def abRelativeComplex : ChainComplex (ModuleCat.{u} ℤ) ℕ where
  X n := ModuleCat.of ℤ (abRel T A B hAB n)
  d i j := ModuleCat.ofHom (abRelD T A B hAB i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    exact abRelD_shape T A B hAB i j h
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact abRelD_squared T A B hAB i j k z

-- Differential on Q/P transported by the canonical equivalence above.
noncomputable def imageD (i j : ℕ) :
    tripleLeftChains T A B i →ₗ[ℤ] tripleLeftChains T A B j :=
  (relativeImageEquiv T A B hAB j).toLinearMap.comp
    ((abRelD T A B hAB i j).comp (relativeImageEquiv T A B hAB i).symm.toLinearMap)

theorem imageD_comm (i j : ℕ) (x : abRel T A B hAB i) :
    imageD T A B hAB i j (relativeImageEquiv T A B hAB i x) =
      relativeImageEquiv T A B hAB j (abRelD T A B hAB i j x) := by
  change _ = _
  simp [imageD]

theorem imageD_squared (i j k : ℕ) (z : tripleLeftChains T A B i) :
    imageD T A B hAB j k (imageD T A B hAB i j z) = 0 := by
  obtain ⟨x,rfl⟩ := (relativeImageEquiv T A B hAB i).surjective z
  rw [imageD_comm, imageD_comm,abRelD_squared,map_zero]

-- Left arrow on actual C(B)/C(A), induced by B→T. It is composition
-- of the ambient image comparison and the previous canonical Q/P injection.
noncomputable def tripleLeftActual (n : ℕ) :
    abRel T A B hAB n →ₗ[ℤ] relChains T A n :=
  (tripleLeftMap T A B n).comp (relativeToImage T A B hAB n)

theorem tripleLeftActual_mkQ (n : ℕ) (b : (subC T B).X n) :
    tripleLeftActual T A B hAB n ((abImage T A B hAB n).mkQ b) =
      (imageSub T A n).mkQ (inc T B n b) := rfl

theorem tripleLeftActual_comm (i j : ℕ) (x : abRel T A B hAB i) :
    relD T A i j (tripleLeftActual T A B hAB i x) =
      tripleLeftActual T A B hAB j (abRelD T A B hAB i j x) := by
  obtain ⟨b,rfl⟩ := (abImage T A B hAB i).mkQ_surjective x
  rw [tripleLeftActual_mkQ,relD_mkQ,abRelD_mkQ,tripleLeftActual_mkQ]
  exact congrArg ((imageSub T A j).mkQ)
    (congrArg (fun f : (subC T B).X i ⟶ (absC T).X j => f b)
      ((inclusionChains T B).comm i j))

noncomputable def tripleLeftActualChains :
    abRelativeComplex T A B hAB ⟶ relativeComplex T A where
  f n := ModuleCat.ofHom (tripleLeftActual T A B hAB n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact tripleLeftActual_comm T A B hAB i j x

theorem tripleLeftActual_injective (n : ℕ) :
    Function.Injective (tripleLeftActual T A B hAB n) :=
  (tripleLeft_injective T A B n).comp (relativeToImage_injective T A B hAB n)

theorem tripleActual_range_eq_ker (n : ℕ) :
    LinearMap.range (tripleLeftActual T A B hAB n) =
    LinearMap.ker (tripleRightMap T A B hAB n) := by
  rw [← triple_range_eq_ker T A B hAB n]
  ext z
  constructor
  · rintro ⟨b,rfl⟩
    exact ⟨relativeToImage T A B hAB n b,rfl⟩
  · rintro ⟨q,rfl⟩
    obtain ⟨b,rfl⟩ := relativeToImage_surjective T A B hAB n q
    exact ⟨b,rfl⟩

noncomputable def actualTriple :
    ShortComplex (ChainComplex (ModuleCat.{u} ℤ) ℕ) :=
  ShortComplex.mk (tripleLeftActualChains T A B hAB) (tripleRightChains T A B hAB) (by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro b
    change tripleRightMap T A B hAB n (tripleLeftActual T A B hAB n b) = 0
    apply LinearMap.mem_ker.mp
    rw [← tripleActual_range_eq_ker]
    exact ⟨b,rfl⟩)

theorem actualTriple_shortExact : (actualTriple T A B hAB).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  constructor
  · exact (ShortComplex.moduleCat_exact_iff_range_eq_ker _).mpr
      (tripleActual_range_eq_ker T A B hAB n)
  · exact (ModuleCat.mono_iff_injective _).mpr (tripleLeftActual_injective T A B hAB n)
  · exact (ModuleCat.epi_iff_surjective _).mpr (tripleRight_surjective T A B hAB n)

-- Existing Mathlib homology snake map applied to the actual triple,
-- from H_(n+1)(T,B) to H_n(B,A). This is not a cohomology or excision claim.
noncomputable def tripleConnecting (n : ℕ) :
    (relativeComplex T B).homology (n+1) ⟶ (abRelativeComplex T A B hAB).homology n :=
  (actualTriple_shortExact T A B hAB).δ (n+1) n (by rfl)

-- These exactness statements are the neighboring homology segments
-- of the triple, not statements about the cohomology LES.
theorem tripleHomology_exact_after (n : ℕ) :
    (ShortComplex.mk (tripleConnecting T A B hAB n)
      (HomologicalComplex.homologyMap (tripleLeftActualChains T A B hAB) n)
      ((actualTriple_shortExact T A B hAB).δ_comp (n+1) n (by rfl))).Exact :=
  (actualTriple_shortExact T A B hAB).homology_exact₁ (n+1) n (by rfl)

theorem tripleHomology_exact_before (n : ℕ) :
    (ShortComplex.mk
      (HomologicalComplex.homologyMap (tripleRightChains T A B hAB) (n+1))
      (tripleConnecting T A B hAB n)
      ((actualTriple_shortExact T A B hAB).comp_δ (n+1) n (by rfl))).Exact :=
  (actualTriple_shortExact T A B hAB).homology_exact₃ (n+1) n (by rfl)

#print axioms tripleHomology_exact_after
#print axioms tripleHomology_exact_before
#print axioms nested_image_pullback
#print axioms relativeImageEquiv
#print axioms abRelD_squared
#print axioms abRelativeComplex
#print axioms imageD_comm
#print axioms imageD_squared
#print axioms tripleLeftActualChains
#print axioms tripleActual_range_eq_ker
#print axioms actualTriple_shortExact
#print axioms tripleConnecting
end WST.Hodge.RelativeTripleExact
