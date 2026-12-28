import HodgeRelativeSingularCohomology
import Mathlib.Topology.Category.TopCat.EpiMono
import Mathlib.CategoryTheory.Limits.FunctorCategory.EpiMono

/-! Degreewise retractions for the actual singular chain inclusion,
degreewise exact pair sequence, relative cochain extension and nested-support
quotient sequence. Uses the qualified universe-zero relative-chain module
(blob 90c1b0e70790973647776de515f2657db1d14409). The categorical ShortExact
assembly is deliberately separated because its two direct cached imports
are unavailable. This is chain algebra, not excision or supported duality. -/

noncomputable section
namespace WST.Hodge.RelativePairDegreewiseExact
open CategoryTheory Limits AlgebraicTopology
open scoped Simplicial
open WST.Hodge.RelativeSingularCohomology

noncomputable abbrev Zcoeff : ModuleCat.{0} ℤ := ModuleCat.of ℤ ℤ

-- The summand indexed by y is sent back to its unique preimage simplex,
-- if it is in the image, and to zero otherwise. This is a degreewise
-- retraction, NOT a chain map (faces of outside simplices may be inside).
noncomputable def simplexRetraction {X Y : SSet.{0}} (f : X ⟶ Y) (n : ℕ) :
    (Y.chainComplex Zcoeff).X n ⟶ (X.chainComplex Zcoeff).X n := by
  classical
  exact Sigma.desc (fun y : Y _⦋n⦌ =>
    if h : ∃ x : X _⦋n⦌, f.app _ x = y then
      X.ιChainComplex (Classical.choose h)
    else 0)

theorem simplexRetraction_spec {X Y : SSet.{0}} (f : X ⟶ Y) (n : ℕ)
    (hf : Function.Injective (f.app (Opposite.op ⦋n⦌))) :
    (SSet.chainComplexMap f Zcoeff).f n ≫ simplexRetraction f n = 𝟙 _ := by
  classical
  apply SSet.chainComplex_hom_ext
  intro x
  rw [← Category.assoc, SSet.ι_chainComplexMap_f, Category.comp_id]
  unfold simplexRetraction
  rw [SSet.ιChainComplex, Sigma.ι_comp_desc]
  have h : ∃ z : X _⦋n⦌, f.app _ z = f.app _ x := ⟨x,rfl⟩
  rw [dif_pos h, hf (Classical.choose_spec h)]

variable (T : TopCat.{0}) (A : Set T)

local instance relChainModule (S : Set T) (n : ℕ) : Module ℤ (relChains T S n) :=
  Submodule.Quotient.module (imageSub T S n)

local instance imageChainModule (S : Set T) (n : ℕ) : Module ℤ (imageSub T S n) :=
  (imageSub T S n).module

theorem actualInclusion_mono : Mono (inclusion T A) :=
  (TopCat.mono_iff_injective _).mpr (fun _ _ h => Subtype.ext h)

theorem actualSimplexInclusion_injective (n : ℕ) :
    Function.Injective ((TopCat.toSSet.map (inclusion T A)).app (Opposite.op ⦋n⦌)) := by
  letI : Mono (inclusion T A) := actualInclusion_mono T A
  letI : Mono (TopCat.toSSet.map (inclusion T A)) := inferInstance
  exact (CategoryTheory.mono_iff_injective _).mp inferInstance

noncomputable def actualRetraction (n : ℕ) :
    (absC T).X n ⟶ (subC T A).X n :=
  simplexRetraction (TopCat.toSSet.map (inclusion T A)) n

theorem actualRetraction_spec (n : ℕ) :
    inc T A n ≫ actualRetraction T A n = 𝟙 _ :=
  simplexRetraction_spec _ n (actualSimplexInclusion_injective T A n)

theorem inclusion_degree_injective (n : ℕ) : Function.Injective (inc T A n) := by
  intro x y h
  have hx : actualRetraction T A n (inc T A n x) = x :=
    congrArg (fun f : (subC T A).X n ⟶ (subC T A).X n => f x)
      (actualRetraction_spec T A n)
  have hy : actualRetraction T A n (inc T A n y) = y :=
    congrArg (fun f : (subC T A).X n ⟶ (subC T A).X n => f y)
      (actualRetraction_spec T A n)
  exact hx.symm.trans ((congrArg (fun z => actualRetraction T A n z) h).trans hy)

theorem quotient_kills_inclusion (n : ℕ) (y : (subC T A).X n) :
    (imageSub T A n).mkQ (inc T A n y) = 0 := by
  rw [← LinearMap.mem_ker, Submodule.ker_mkQ]
  exact ⟨y,rfl⟩

noncomputable def pairComplex :
    ShortComplex (ChainComplex (ModuleCat.{0} ℤ) ℕ) :=
  ShortComplex.mk (inclusionChains T A) (projectionChains T A) (by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro y
    exact quotient_kills_inclusion T A n y)

theorem pair_degreewise_exact (n : ℕ) :
    Function.Injective ((pairComplex T A).f.f n) ∧
      LinearMap.range ((pairComplex T A).f.f n).hom =
        LinearMap.ker ((pairComplex T A).g.f n).hom ∧
      Function.Surjective ((pairComplex T A).g.f n) :=
  ⟨inclusion_degree_injective T A n,image_eq_projection_ker T A n,
    projection_surjective T A n⟩

-- A degreewise integral cochain on A extends by assigning zero to all
-- simplices of T outside A, so restriction is onto without a divisibility
-- or vector-space premise.
noncomputable def restrictCochain (n : ℕ) (f : (absC T).X n →ₗ[ℤ] ℤ) :
    (subC T A).X n →ₗ[ℤ] ℤ := f.comp (inc T A n).hom

noncomputable def extendCochain (n : ℕ) (f : (subC T A).X n →ₗ[ℤ] ℤ) :
    (absC T).X n →ₗ[ℤ] ℤ := f.comp (actualRetraction T A n).hom

theorem restrict_extend (n : ℕ) (f : (subC T A).X n →ₗ[ℤ] ℤ) :
    restrictCochain T A n (extendCochain T A n f) = f := by
  apply LinearMap.ext
  intro x
  exact congrArg f (congrArg (fun g : (subC T A).X n ⟶ (subC T A).X n => g x)
    (actualRetraction_spec T A n))

theorem restrict_surjective (n : ℕ) : Function.Surjective (restrictCochain T A n) :=
  fun f => ⟨extendCochain T A n f, restrict_extend T A n f⟩

theorem restrict_kernel_lift (n : ℕ) (f : (absC T).X n →ₗ[ℤ] ℤ)
    (h : restrictCochain T A n f = 0) :
    ∃ g : cochains T A n, g.comp (imageSub T A n).mkQ = f := by
  let fa : ambientAnnihilator T A n :=
    ⟨f, fun y => LinearMap.congr_fun h y⟩
  refine ⟨ambientToRelative T A n fa, ?_⟩
  exact congrArg Subtype.val ((relativeCochainEquiv T A n).right_inv fa)

-- For nested supports: A ⊆ B ⊆ T, the actual chain images satisfy P≤Q.
variable (B : Set T) (hAB : A ⊆ B)

def nestedInclusion : TopCat.of A ⟶ TopCat.of B :=
  TopCat.ofHom ⟨fun x => ⟨x.val,hAB x.property⟩,
    continuous_subtype_val.subtype_mk _⟩

theorem nestedInclusion_comp :
    nestedInclusion T A B hAB ≫ inclusion T B = inclusion T A := by
  ext x <;> rfl

theorem nestedImages (hAB : A ⊆ B) (n : ℕ) : imageSub T A n ≤ imageSub T B n := by
  rintro z ⟨y,rfl⟩
  have h := singularF.map_comp (nestedInclusion T A B hAB) (inclusion T B)
  rw [nestedInclusion_comp] at h
  exact ⟨(singularF.map (nestedInclusion T A B hAB)).f n y,
    (congrArg (fun f : subC T A ⟶ absC T => f.f n y) h).symm⟩

noncomputable abbrev tripleLeftChains (n : ℕ) :=
  imageSub T B n ⧸ (imageSub T A n).comap (imageSub T B n).subtype

local instance tripleLeftChainsModule (n : ℕ) : Module ℤ (tripleLeftChains T A B n) :=
  Submodule.Quotient.module ((imageSub T A n).comap (imageSub T B n).subtype)

-- The quotient of the two actual ambient chain images injects into
-- C_n(T)/P, and maps onto the kernel of its projection to C_n(T)/Q.
noncomputable def tripleLeftMap (n : ℕ) :
    tripleLeftChains T A B n →ₗ[ℤ] relChains T A n :=
  ((imageSub T A n).comap (imageSub T B n).subtype).liftQ
    ((imageSub T A n).mkQ.comp (imageSub T B n).subtype)
    (by rw [LinearMap.ker_comp, Submodule.ker_mkQ])

noncomputable def tripleRightMap (hAB : A ⊆ B) (n : ℕ) :
    relChains T A n →ₗ[ℤ] relChains T B n :=
  (imageSub T A n).mapQ (imageSub T B n) LinearMap.id
    (by simpa using nestedImages T A B hAB n)

theorem tripleLeft_injective (n : ℕ) :
    Function.Injective (tripleLeftMap T A B n) := by
  apply LinearMap.ker_eq_bot.mp
  unfold tripleLeftMap
  apply Submodule.ker_liftQ_eq_bot'
  rw [LinearMap.ker_comp, Submodule.ker_mkQ]

theorem tripleRight_surjective (n : ℕ) :
    Function.Surjective (tripleRightMap T A B hAB n) := by
  intro z
  obtain ⟨x,rfl⟩ := (imageSub T B n).mkQ_surjective z
  exact ⟨(imageSub T A n).mkQ x,rfl⟩

theorem triple_range_eq_ker (n : ℕ) :
    LinearMap.range (tripleLeftMap T A B n) =
    LinearMap.ker (tripleRightMap T A B hAB n) := by
  unfold tripleLeftMap tripleRightMap
  rw [Submodule.range_liftQ, Submodule.ker_mapQ, LinearMap.range_comp,
      Submodule.range_subtype, Submodule.comap_id]

theorem tripleRight_comm (i j : ℕ) (x : relChains T A i) :
    tripleRightMap T A B hAB j (relD T A i j x) =
      relD T B i j (tripleRightMap T A B hAB i x) := by
  obtain ⟨y,rfl⟩ := (imageSub T A i).mkQ_surjective x
  rfl

noncomputable def tripleRightChains (hAB : A ⊆ B) : relativeComplex T A ⟶ relativeComplex T B where
  f n := ModuleCat.ofHom (tripleRightMap T A B hAB n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact (tripleRight_comm T A B hAB i j z).symm

-- The left term here is the explicit quotient of images Q/P. A further
-- comparison with relativeComplex (TopCat.of B) of the corresponding
-- subspace A, including its differential, is not asserted by this draft.
-- Neither the relative triple LES nor excision/Thom/duality follows
-- without additional qualified topological machinery.

#print axioms simplexRetraction_spec
#print axioms actualSimplexInclusion_injective
#print axioms actualRetraction_spec
#print axioms pair_degreewise_exact
#print axioms inclusion_degree_injective
#print axioms restrict_extend
#print axioms restrict_kernel_lift
#print axioms nestedImages
#print axioms tripleLeft_injective
#print axioms tripleRight_surjective
#print axioms triple_range_eq_ker
#print axioms tripleRightChains
end WST.Hodge.RelativePairDegreewiseExact
