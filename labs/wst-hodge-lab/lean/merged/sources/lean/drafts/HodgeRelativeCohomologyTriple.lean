import HodgeRelativeTripleExact

/-! DRAFT: integral cohomology exact triple for actual A ⊆ B ⊆ T.
The degreewise B→T retraction preserves the A-image, so it descends to
the relative chain quotients. Dualizing degreewise gives a short exact
cochain-complex sequence; the Mathlib snake map supplies the connecting
cohomology homomorphism. This is not excision, relative Thom normalization,
Poincare-Alexander duality, or a geometric Chern-class theorem.
Imports three preceding unqualified drafts; no kernel receipt. -/

noncomputable section
namespace WST.Hodge.RelativeCohomologyTriple
open CategoryTheory AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairExact
open WST.Hodge.RelativeTripleExact
universe u

def precomp {M N : Type u} [AddCommGroup M] [Module ℤ M]
    [AddCommGroup N] [Module ℤ N] (f : M →ₗ[ℤ] N) :
    (N →ₗ[ℤ] ℤ) →ₗ[ℤ] (M →ₗ[ℤ] ℤ) where
  toFun g := g.comp f
  map_add' _ _ := by apply LinearMap.ext; intro x; rfl
  map_smul' _ _ := by apply LinearMap.ext; intro x; rfl

-- Actual integral linear dual of the chain complex, not a rational dual.
noncomputable def dualComplex (K : ChainComplex (ModuleCat.{u} ℤ) ℕ) :
    CochainComplex (ModuleCat.{u} ℤ) ℕ where
  X n := ModuleCat.of ℤ (K.X n →ₗ[ℤ] ℤ)
  d i j := ModuleCat.ofHom (precomp (K.d j i).hom)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro f
    apply LinearMap.ext
    intro x
    change f (K.d j i x) = 0
    rw [K.shape j i h]
    simp
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro f
    apply LinearMap.ext
    intro x
    change f (K.d j i (K.d k j x)) = 0
    have h : K.d j i (K.d k j x) = 0 :=
      congrArg (fun g : K.X k ⟶ K.X i => g x) (K.d_comp_d k j i)
    rw [h,map_zero]

noncomputable def dualMap {K L : ChainComplex (ModuleCat.{u} ℤ) ℕ} (f : K ⟶ L) :
    dualComplex L ⟶ dualComplex K where
  f n := ModuleCat.ofHom (precomp (f.f n).hom)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro g
    apply LinearMap.ext
    intro x
    change g (f.f i (K.d j i x)) = g (L.d j i (f.f j x))
    exact congrArg g (congrArg (fun a : K.X j ⟶ L.X i => a x) (f.comm j i)).symm

variable (T : TopCat.{u}) (A B : Set T) (hAB : A ⊆ B)

-- The actual degreewise B-retraction fixes every simplex from B,
-- including the nested A-image. Thus it descends through the A quotient.
theorem retraction_preserves_a (n : ℕ) :
    imageSub T A n ≤ (abImage T A B hAB n).comap (actualRetraction T B n).hom := by
  rintro z ⟨a,rfl⟩
  refine ⟨abInc T A B hAB n a, ?_⟩
  rw [← nested_chain_comp T A B hAB n a]
  exact (congrArg (fun f : (subC T B).X n ⟶ (subC T B).X n =>
    f (abInc T A B hAB n a)) (actualRetraction_spec T B n)).symm

noncomputable def relativeRetraction (n : ℕ) :
    relChains T A n →ₗ[ℤ] abRel T A B hAB n :=
  (imageSub T A n).mapQ (abImage T A B hAB n) (actualRetraction T B n).hom
    (retraction_preserves_a T A B hAB n)

theorem relativeRetraction_spec (n : ℕ) (x : abRel T A B hAB n) :
    relativeRetraction T A B hAB n (tripleLeftActual T A B hAB n x) = x := by
  obtain ⟨b,rfl⟩ := (abImage T A B hAB n).mkQ_surjective x
  rw [tripleLeftActual_mkQ]
  change (abImage T A B hAB n).mkQ
    (actualRetraction T B n (inc T B n b)) = (abImage T A B hAB n).mkQ b
  exact congrArg ((abImage T A B hAB n).mkQ)
    (congrArg (fun f : (subC T B).X n ⟶ (subC T B).X n => f b)
      (actualRetraction_spec T B n))

-- The retraction is degreewise, not an asserted cochain-complex homotopy.
theorem tripleRightLeft_zero (n : ℕ) (x : abRel T A B hAB n) :
    tripleRightMap T A B hAB n (tripleLeftActual T A B hAB n x) = 0 := by
  apply LinearMap.mem_ker.mp
  rw [← tripleActual_range_eq_ker]
  exact ⟨x,rfl⟩

theorem dualFirst_injective (n : ℕ) :
    Function.Injective (precomp (tripleRightMap T A B hAB n)) := by
  intro f g h
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := tripleRight_surjective T A B hAB n z
  exact LinearMap.congr_fun h x

theorem dualSecond_surjective (n : ℕ) :
    Function.Surjective (precomp (tripleLeftActual T A B hAB n)) := by
  intro f
  refine ⟨f.comp (relativeRetraction T A B hAB n), ?_⟩
  apply LinearMap.ext
  intro x
  exact congrArg f (relativeRetraction_spec T A B hAB n x)

-- Exactness in the middle of the dual sequence, using the real quotient
-- map. A functional vanishing on C(B)/C(A) kills the B-image and factors
-- through C(T)/C(B), with no divisibility premise.
theorem dual_range_eq_ker (n : ℕ) :
    LinearMap.range (precomp (tripleRightMap T A B hAB n)) =
    LinearMap.ker (precomp (tripleLeftActual T A B hAB n)) := by
  ext f
  constructor
  · rintro ⟨g,rfl⟩
    apply LinearMap.mem_ker.mpr
    apply LinearMap.ext
    intro b
    change g (tripleRightMap T A B hAB n (tripleLeftActual T A B hAB n b)) = 0
    rw [tripleRightLeft_zero,map_zero]
  · intro hf
    have hf0 := LinearMap.mem_ker.mp hf
    let g := (imageSub T B n).liftQ (f.comp (imageSub T A n).mkQ) (by
      rintro z ⟨b,rfl⟩
      apply LinearMap.mem_ker.mpr
      change f ((imageSub T A n).mkQ (inc T B n b)) = 0
      rw [← tripleLeftActual_mkQ T A B hAB n b]
      exact LinearMap.congr_fun hf0 ((abImage T A B hAB n).mkQ b))
    refine ⟨g,?_⟩
    apply LinearMap.ext
    intro x
    obtain ⟨y,rfl⟩ := (imageSub T A n).mkQ_surjective x
    rfl

noncomputable def cochainTriple :
    ShortComplex (CochainComplex (ModuleCat.{u} ℤ) ℕ) :=
  ShortComplex.mk (dualMap (tripleRightChains T A B hAB))
    (dualMap (tripleLeftActualChains T A B hAB)) (by
      apply HomologicalComplex.hom_f_injective
      funext n
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro g
      apply LinearMap.ext
      intro b
      change g (tripleRightMap T A B hAB n (tripleLeftActual T A B hAB n b)) = 0
      rw [tripleRightLeft_zero,map_zero])

theorem cochainTriple_shortExact : (cochainTriple T A B hAB).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  constructor
  · exact (ShortComplex.moduleCat_exact_iff_range_eq_ker _).mpr (dual_range_eq_ker T A B hAB n)
  · exact (ModuleCat.mono_iff_injective _).mpr (dualFirst_injective T A B hAB n)
  · exact (ModuleCat.epi_iff_surjective _).mpr (dualSecond_surjective T A B hAB n)

-- Actual categorical cohomology in degree n, using integer cochains.
-- Neither this categorical object nor its explicit quotient model below
-- is identified here with de Rham data.
noncomputable abbrev Hrel (n : ℕ) (S : Set T) :=
  (dualComplex (relativeComplex T S)).homology n

-- Positive-degree bridge to the explicit cocycles/coboundaries construction.
-- All three terms are the same relative singular cochain maps.
noncomputable def Hrel_quotientIso (n : ℕ) (S : Set T) :
    Hrel T (n+1) S ≅ ModuleCat.of ℤ (relativeCohomologySucc T S n) := by
  let K := dualComplex (relativeComplex T S)
  have hp : (ComplexShape.up ℕ).prev (n+1) = n :=
    (ComplexShape.up ℕ).prev_eq' (show (ComplexShape.up ℕ).Rel n (n+1) from rfl)
  have hn : (ComplexShape.up ℕ).next (n+1) = n+1+1 :=
    (ComplexShape.up ℕ).next_eq'
      (show (ComplexShape.up ℕ).Rel (n+1) (n+1+1) from rfl)
  exact (K.homologyIsoSc' n (n+1) (n+1+1) hp hn) ≪≫
    (K.sc' n (n+1) (n+1+1)).moduleCatHomologyIso

noncomputable abbrev Hleft (n : ℕ) :=
  (dualComplex (abRelativeComplex T A B hAB)).homology n

noncomputable def cohomFirst (n : ℕ) : Hrel T n B ⟶ Hrel T n A :=
  HomologicalComplex.homologyMap (dualMap (tripleRightChains T A B hAB)) n

noncomputable def cohomSecond (n : ℕ) : Hrel T n A ⟶ Hleft T A B hAB n :=
  HomologicalComplex.homologyMap (dualMap (tripleLeftActualChains T A B hAB)) n

noncomputable def cohomConnecting (n : ℕ) : Hleft T A B hAB n ⟶ Hrel T (n+1) B :=
  (cochainTriple_shortExact T A B hAB).δ n (n+1) (by rfl)

-- Exact segments H^n(T,B) → H^n(T,A) → H^n(B,A) → H^(n+1)(T,B).
noncomputable def middleSegment (n : ℕ) : ShortComplex (ModuleCat.{u} ℤ) :=
  ShortComplex.mk (cohomFirst T A B hAB n) (cohomSecond T A B hAB n) (by
    change HomologicalComplex.homologyMap (cochainTriple T A B hAB).f n ≫
      HomologicalComplex.homologyMap (cochainTriple T A B hAB).g n = 0
    rw [← HomologicalComplex.homologyMap_comp,(cochainTriple T A B hAB).zero,
      HomologicalComplex.homologyMap_zero])

theorem middleSegment_exact (n : ℕ) : (middleSegment T A B hAB n).Exact :=
  (cochainTriple_shortExact T A B hAB).homology_exact₂ n

noncomputable def adjacentSegment (n : ℕ) : ShortComplex (ModuleCat.{u} ℤ) :=
  ShortComplex.mk (cohomSecond T A B hAB n) (cohomConnecting T A B hAB n)
    ((cochainTriple_shortExact T A B hAB).comp_δ n (n+1) (by rfl))

theorem adjacentSegment_exact (n : ℕ) : (adjacentSegment T A B hAB n).Exact :=
  (cochainTriple_shortExact T A B hAB).homology_exact₃ n (n+1) (by rfl)

-- Conditional Cartier-support consequence, specialized by n=2.
-- These are actual cohomology vanishing premises, NOT asserted geometric facts.
theorem cohomRestriction_mono (n : ℕ) (h : IsZero (Hrel T n B)) :
    Mono (cohomSecond T A B hAB n) :=
  ((middleSegment T A B hAB n).exact_iff_mono (h.eq_of_src _ _)).mp
    (middleSegment_exact T A B hAB n)

theorem cohomRestriction_epi (n : ℕ) (h : IsZero (Hrel T (n+1) B)) :
    Epi (cohomSecond T A B hAB n) :=
  ((adjacentSegment T A B hAB n).exact_iff_epi (h.eq_of_tgt _ _)).mp
    (adjacentSegment_exact T A B hAB n)

theorem cartierRestriction_isIso (h2 : IsZero (Hrel T 2 B)) (h3 : IsZero (Hrel T 3 B)) :
    IsIso (cohomSecond T A B hAB 2) := by
  letI : Mono (cohomSecond T A B hAB 2) := cohomRestriction_mono T A B hAB 2 h2
  letI : Epi (cohomSecond T A B hAB 2) := cohomRestriction_epi T A B hAB 2 h3
  exact isIso_of_mono_of_epi _

#print axioms dualComplex
#print axioms dualMap
#print axioms relativeRetraction_spec
#print axioms dual_range_eq_ker
#print axioms cochainTriple_shortExact
#print axioms Hrel_quotientIso
#print axioms cohomConnecting
#print axioms middleSegment_exact
#print axioms adjacentSegment_exact
#print axioms cartierRestriction_isIso
end WST.Hodge.RelativeCohomologyTriple
