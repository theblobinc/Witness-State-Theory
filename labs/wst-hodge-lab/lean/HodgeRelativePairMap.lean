import HodgeRelativeSimplexCycle

/-! Actual continuous maps of topological pairs induce maps on the
integral relative singular quotient complexes. The construction preserves
identity and composition; an actual isomorphism of spaces with mutually
preserved subspaces induces a relative homology isomorphism.

It also transports the previously constructed actual standard-simplex
relative homology class, with an equality to the class of the pushed
singular representative. No nonvanishing, fundamental/orientation generator,
cycle-class/Chow identification, excision, Thom or duality is asserted. -/

namespace WST.Hodge.RelativePairMap
open CategoryTheory Limits AlgebraicTopology
open scoped Simplicial
open WST.Hodge.AffineSimplex
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativeSimplexCycle
noncomputable section

structure PairMap (T : TopCat.{0}) (A : Set T) (Y : TopCat.{0}) (B : Set Y) where
  hom : T ⟶ Y
  mapsTo : Set.MapsTo hom A B

theorem PairMap.ext_hom {T Y : TopCat.{0}} {A : Set T} {B : Set Y}
    {f g : PairMap T A Y B} (h : f.hom = g.hom) : f = g := by
  cases f
  cases g
  cases h
  rfl

def PairMap.id (T : TopCat.{0}) (A : Set T) : PairMap T A T A :=
  ⟨𝟙 T,fun x hx => hx⟩

def PairMap.comp {T Y Z : TopCat.{0}} {A : Set T} {B : Set Y} {C : Set Z}
    (f : PairMap T A Y B) (g : PairMap Y B Z C) : PairMap T A Z C :=
  ⟨f.hom ≫ g.hom,fun x hx => g.mapsTo (f.mapsTo hx)⟩

variable {T Y Z : TopCat.{0}} {A : Set T} {B : Set Y} {C : Set Z}

-- Use the actual quotient module action from the relative construction.
local instance relModule (X : TopCat.{0}) (S : Set X) (n : ℕ) :
    Module ℤ (relChains X S n) := Submodule.Quotient.module (imageSub X S n)

def subspaceMap (f : PairMap T A Y B) : TopCat.of A ⟶ TopCat.of B :=
  TopCat.ofHom ⟨fun x => ⟨f.hom x,f.mapsTo x.property⟩,
    (f.hom.hom.continuous.comp continuous_subtype_val).subtype_mk _⟩

theorem subspaceMap_inclusion (f : PairMap T A Y B) :
    subspaceMap f ≫ inclusion Y B = inclusion T A ≫ f.hom := by
  ext x <;> rfl

theorem inclusion_natural (f : PairMap T A Y B) :
    singularF.map (subspaceMap f) ≫ inclusionChains Y B =
      inclusionChains T A ≫ singularF.map f.hom := by
  calc
    _ = singularF.map (subspaceMap f ≫ inclusion Y B) :=
      (singularF.map_comp _ _).symm
    _ = singularF.map (inclusion T A ≫ f.hom) :=
      congrArg (fun h : TopCat.of A ⟶ Y => singularF.map h) (subspaceMap_inclusion f)
    _ = _ := singularF.map_comp _ _

theorem pairMap_image_preserved (f : PairMap T A Y B) (n : ℕ) :
    imageSub T A n ≤ (imageSub Y B n).comap ((singularF.map f.hom).f n).hom := by
  rintro z ⟨a,rfl⟩
  exact ⟨(singularF.map (subspaceMap f)).f n a,
    congrArg (fun g : subC T A ⟶ absC Y => g.f n a) (inclusion_natural f)⟩

noncomputable def relativeMapDegree (f : PairMap T A Y B) (n : ℕ) :
    relChains T A n →ₗ[ℤ] relChains Y B n :=
  (imageSub T A n).mapQ (imageSub Y B n) ((singularF.map f.hom).f n).hom
    (pairMap_image_preserved f n)

theorem relativeMap_mkQ (f : PairMap T A Y B) (n : ℕ) (x : (absC T).X n) :
    relativeMapDegree f n ((imageSub T A n).mkQ x) =
      (imageSub Y B n).mkQ ((singularF.map f.hom).f n x) := rfl

theorem relativeMap_comm (f : PairMap T A Y B) (i j : ℕ) (x : relChains T A i) :
    relD Y B i j (relativeMapDegree f i x) =
      relativeMapDegree f j (relD T A i j x) := by
  obtain ⟨a,rfl⟩ := (imageSub T A i).mkQ_surjective x
  rw [relativeMap_mkQ,relD_mkQ,relD_mkQ,relativeMap_mkQ]
  exact congrArg ((imageSub Y B j).mkQ)
    (congrArg (fun g : (absC T).X i ⟶ (absC Y).X j => g a)
      ((singularF.map f.hom).comm i j))

noncomputable def relativeChainMap (f : PairMap T A Y B) :
    relativeComplex T A ⟶ relativeComplex Y B where
  f n := ModuleCat.ofHom (relativeMapDegree f n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact relativeMap_comm f i j x

theorem relativeProjection_natural (f : PairMap T A Y B) (n : ℕ) :
    (projectionChains T A).f n ≫ (relativeChainMap f).f n =
      (singularF.map f.hom).f n ≫ (projectionChains Y B).f n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  exact relativeMap_mkQ f n x

theorem relativeChainMap_id (T : TopCat.{0}) (A : Set T) :
    relativeChainMap (PairMap.id T A) = 𝟙 _ := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  obtain ⟨a,rfl⟩ := (imageSub T A n).mkQ_surjective x
  change relativeMapDegree (PairMap.id T A) n ((imageSub T A n).mkQ a) =
    (imageSub T A n).mkQ a
  rw [relativeMap_mkQ]
  exact congrArg ((imageSub T A n).mkQ)
    (congrArg (fun g : absC T ⟶ absC T => g.f n a) (singularF.map_id T))

theorem relativeChainMap_comp (f : PairMap T A Y B) (g : PairMap Y B Z C) :
    relativeChainMap (PairMap.comp f g) = relativeChainMap f ≫ relativeChainMap g := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  obtain ⟨a,rfl⟩ := (imageSub T A n).mkQ_surjective x
  change relativeMapDegree (PairMap.comp f g) n ((imageSub T A n).mkQ a) =
    relativeMapDegree g n (relativeMapDegree f n ((imageSub T A n).mkQ a))
  rw [relativeMap_mkQ,relativeMap_mkQ,relativeMap_mkQ]
  exact congrArg ((imageSub Z C n).mkQ)
    (congrArg (fun k : absC T ⟶ absC Z => k.f n a) (singularF.map_comp f.hom g.hom))

noncomputable def relativeHomologyMap (f : PairMap T A Y B) (n : ℕ) :
    relativeHomology T A n ⟶ relativeHomology Y B n :=
  HomologicalComplex.homologyMap (relativeChainMap f) n

theorem relativeHomologyMap_id (T : TopCat.{0}) (A : Set T) (n : ℕ) :
    relativeHomologyMap (PairMap.id T A) n = 𝟙 _ := by
  unfold relativeHomologyMap
  rw [relativeChainMap_id,HomologicalComplex.homologyMap_id]

theorem relativeHomologyMap_comp (f : PairMap T A Y B) (g : PairMap Y B Z C) (n : ℕ) :
    relativeHomologyMap (PairMap.comp f g) n =
      relativeHomologyMap f n ≫ relativeHomologyMap g n := by
  unfold relativeHomologyMap
  rw [relativeChainMap_comp,HomologicalComplex.homologyMap_comp]

-- A genuine homeomorphism of the underlying spaces with a forward and
-- inverse subspace condition induces an actual relative chain/homology iso.
noncomputable def relativeChainIso (h : T ≅ Y)
    (hAB : Set.MapsTo h.hom A B) (hBA : Set.MapsTo h.inv B A) :
    relativeComplex T A ≅ relativeComplex Y B where
  hom := relativeChainMap (⟨h.hom,hAB⟩ : PairMap T A Y B)
  inv := relativeChainMap (⟨h.inv,hBA⟩ : PairMap Y B T A)
  hom_inv_id := by
    rw [← relativeChainMap_comp]
    have he : PairMap.comp (⟨h.hom,hAB⟩ : PairMap T A Y B)
        (⟨h.inv,hBA⟩ : PairMap Y B T A) = PairMap.id T A :=
      PairMap.ext_hom h.hom_inv_id
    rw [he,relativeChainMap_id]
  inv_hom_id := by
    rw [← relativeChainMap_comp]
    have he : PairMap.comp (⟨h.inv,hBA⟩ : PairMap Y B T A)
        (⟨h.hom,hAB⟩ : PairMap T A Y B) = PairMap.id Y B :=
      PairMap.ext_hom h.inv_hom_id
    rw [he,relativeChainMap_id]

noncomputable def relativeHomologyIso (h : T ≅ Y)
    (hAB : Set.MapsTo h.hom A B) (hBA : Set.MapsTo h.inv B A) (n : ℕ) :
    relativeHomology T A n ≅ relativeHomology Y B n :=
  HomologicalComplex.homologyMapIso (relativeChainIso h hAB hBA) n

-- Transport the qualified actual standard-simplex identity representative
-- under an arbitrary actual continuous pair map.
noncomputable def pushedSimplex (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) : SingularSimplex Y (n+1) :=
  (TopCat.toSSet.map f.hom).app (Opposite.op (SimplexCategory.mk (n+1))) (identitySimplex (n+1))

noncomputable def pushedGenerator (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) :
    Coeff ⟶ (relativeComplex Y B).X (n+1) :=
  absGen (pushedSimplex n f) ≫ (projectionChains Y B).f (n+1)

theorem pushedGenerator_natural (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) :
    relativeSimplexGenerator n ≫ (relativeChainMap f).f (n+1) = pushedGenerator n f := by
  unfold relativeSimplexGenerator pushedGenerator pushedSimplex
  rw [Category.assoc,relativeProjection_natural,← Category.assoc,absGen_map]

theorem pushedGenerator_cycle (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) :
    pushedGenerator n f ≫ (relativeComplex Y B).d (n+1) n = 0 := by
  rw [← pushedGenerator_natural,Category.assoc,(relativeChainMap f).comm (n+1) n,
    ← Category.assoc,relativeSimplexGenerator_cycle]
  simp

noncomputable def pushedCycleLift (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) :
    Coeff ⟶ (relativeComplex Y B).cycles (n+1) :=
  (relativeComplex Y B).liftCycles' (pushedGenerator n f) n (by rfl)
    (pushedGenerator_cycle n f)

theorem pushedCycleLift_natural (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) :
    relativeSimplexCycleLift n ≫ HomologicalComplex.cyclesMap (relativeChainMap f) (n+1) =
      pushedCycleLift n f := by
  apply (cancel_mono ((relativeComplex Y B).iCycles (n+1))).mp
  rw [Category.assoc,HomologicalComplex.cyclesMap_i,← Category.assoc,
    relativeSimplexCycleLift_beta,pushedGenerator_natural]
  symm
  unfold pushedCycleLift
  apply HomologicalComplex.liftCycles_i

noncomputable def pushedClassMap (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) : Coeff ⟶ relativeHomology Y B (n+1) :=
  pushedCycleLift n f ≫ (relativeComplex Y B).homologyπ (n+1)

theorem relativeSimplexClassMap_natural (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) :
    relativeSimplexClassMap n ≫ relativeHomologyMap f (n+1) = pushedClassMap n f := by
  unfold relativeSimplexClassMap relativeHomologyMap
  rw [Category.assoc,HomologicalComplex.homologyπ_naturality,← Category.assoc,
    pushedCycleLift_natural]
  rfl

theorem relativeSimplexClass_natural (n : ℕ)
    (f : PairMap (simplexTop (n+1)) (boundary (n+1)) Y B) :
    relativeHomologyMap f (n+1) (relativeSimplexClass n) = pushedClassMap n f 1 :=
  congrArg (fun g : Coeff ⟶ relativeHomology Y B (n+1) => g 1)
    (relativeSimplexClassMap_natural n f)

#print axioms subspaceMap_inclusion
#print axioms inclusion_natural
#print axioms pairMap_image_preserved
#print axioms relativeMap_comm
#print axioms relativeProjection_natural
#print axioms relativeChainMap_id
#print axioms relativeChainMap_comp
#print axioms relativeHomologyMap_id
#print axioms relativeHomologyMap_comp
#print axioms relativeChainIso
#print axioms relativeHomologyIso
#print axioms pushedGenerator_natural
#print axioms pushedGenerator_cycle
#print axioms pushedCycleLift_natural
#print axioms relativeSimplexClassMap_natural
#print axioms relativeSimplexClass_natural

end
end WST.Hodge.RelativePairMap
