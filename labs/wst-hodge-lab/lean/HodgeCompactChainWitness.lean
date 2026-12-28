import HodgeSmallCoverIntersection
import HodgeSingularSubdivisionLebesgue

/-! Every actual singular chain in the image of a subspace already has
a compact support contained in that subspace. This is the finite-chain
compact witness needed for support continuity and pointwise detection.
No local compactness, Hausdorffness or geometric homology assumed. -/
namespace WST.Hodge.CompactChainWitness
open CategoryTheory CategoryTheory.Limits AlgebraicTopology Convexity
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativeSimplexCycle WST.Hodge.SmallCoverIntersection
open WST.Hodge.SingularSubdivisionLebesgue
noncomputable section

variable (X : TopCat.{0}) (A : Set X) (n : ℕ)

def compactImage : Submodule ℤ ((absC X).X n) where
  carrier := {x | ∃ K : Set X, IsCompact K ∧ K ⊆ A ∧ x ∈ imageSub X K n}
  zero_mem' := ⟨∅,isCompact_empty,Set.empty_subset _,(imageSub X ∅ n).zero_mem⟩
  add_mem' := by
    rintro x y ⟨K,hK,hKA,hx⟩ ⟨L,hL,hLA,hy⟩
    exact ⟨K ∪ L,hK.union hL,Set.union_subset hKA hLA,
      (imageSub X (K ∪ L) n).add_mem
        (nestedImages X K (K ∪ L) Set.subset_union_left n hx)
        (nestedImages X L (K ∪ L) Set.subset_union_right n hy)⟩
  smul_mem' := by
    rintro r x ⟨K,hK,hKA,hx⟩
    exact ⟨K,hK,hKA,(imageSub X K n).smul_mem r hx⟩

theorem compactImage_le : compactImage X A n ≤ imageSub X A n := by
  rintro x ⟨K,_,hKA,hx⟩
  exact nestedImages X K A hKA n hx

theorem gen_compact_witness (s : SingularSimplex (TopCat.of A) n) (c : ℤ) :
    (inc X A n) (absGen s c) ∈ compactImage X A n := by
  let t := (TopCat.toSSet.map (inclusion X A)).app (Opposite.op (SimplexCategory.mk n)) s
  let f := TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) t
  let K : Set X := Set.range f
  let g : CoordModel n → X := fun z => f ((coordsHomeo n).symm z)
  have hg : IsCompact (Set.range g) := isCompact_range (f.continuous.comp (coordsHomeo n).symm.continuous)
  have he : Set.range g = K := by
    ext z
    constructor
    · rintro ⟨w,rfl⟩; exact ⟨(coordsHomeo n).symm w,rfl⟩
    · rintro ⟨w,rfl⟩; exact ⟨coordsHomeo n w,by simp [g]⟩
  have hK : IsCompact K := he ▸ hg
  have hKA : K ⊆ A := by
    rintro x ⟨w,rfl⟩
    change (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) t) w ∈ A
    change TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))
      ((TopCat.toSSet.map (inclusion X A)).app (Opposite.op (SimplexCategory.mk n)) s) w ∈ A
    rw [representative_postcomp]
    exact (TopCat.toSSetObjEquiv (TopCat.of A) (Opposite.op (SimplexCategory.mk n)) s w).property
  have hL : liesIn X n t K := fun w => ⟨w,rfl⟩
  obtain ⟨u,hu⟩ := (simplex_lift_iff X n t K).mpr hL
  refine ⟨K,hK,hKA,absGen u c,?_⟩
  have h1 := congrArg (fun g => g c) (absGen_map (inclusion X K) n u)
  have h2 := congrArg (fun g => g c) (absGen_map (inclusion X A) n s)
  change (inc X K n) (absGen u c) = absGen _ c at h1
  change (inc X A n) (absGen s c) = absGen t c at h2
  rw [hu] at h1
  exact h1.trans h2.symm

local instance compactModule : Module ℤ (((absC X).X n) ⧸ compactImage X A n) :=
  Submodule.Quotient.module (compactImage X A n)

def compactProjection :
    (absC X).X n ⟶ ModuleCat.of ℤ (((absC X).X n) ⧸ compactImage X A n) :=
  ModuleCat.ofHom (compactImage X A n).mkQ

theorem compactProjection_kills :
    inc X A n ≫ compactProjection X A n = 0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro c
  change ((absGen s ≫ inc X A n ≫ compactProjection X A n) c) = ((absGen s ≫ 0) c)
  rw [comp_zero]
  change (compactImage X A n).mkQ ((inc X A n) (absGen s c)) = 0
  have h : (inc X A n) (absGen s c) ∈ LinearMap.ker (compactImage X A n).mkQ := by
    rw [Submodule.ker_mkQ]
    exact gen_compact_witness X A n s c
  exact h

theorem imageSub_le_compactImage : imageSub X A n ≤ compactImage X A n := by
  rintro x ⟨y,rfl⟩
  have h := congrArg (fun g => g y) (compactProjection_kills X A n)
  change (compactImage X A n).mkQ ((inc X A n) y) = 0 at h
  have hy : (inc X A n) y ∈ LinearMap.ker (compactImage X A n).mkQ := h
  rw [Submodule.ker_mkQ] at hy
  exact hy

theorem imageSub_eq_compactImage : imageSub X A n = compactImage X A n :=
  le_antisymm (imageSub_le_compactImage X A n) (compactImage_le X A n)

theorem compact_chain_witness (x : (absC X).X n) (hx : x ∈ imageSub X A n) :
    ∃ K : Set X, IsCompact K ∧ K ⊆ A ∧ x ∈ imageSub X K n :=
  imageSub_le_compactImage X A n hx

/-- A chain supported off a point is supported off an entire open
neighborhood of that point in a Hausdorff space. -/
theorem point_away_open [T2Space X] (p : X) (x : (absC X).X n)
    (hx : x ∈ imageSub X ({p}ᶜ) n) :
    ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ x ∈ imageSub X Uᶜ n := by
  obtain ⟨K,hK,hKp,hxK⟩ := compact_chain_witness X ({p}ᶜ) n x hx
  have hp : p ∉ K := fun h => hKp h rfl
  exact ⟨Kᶜ,hK.isClosed.isOpen_compl,hp,by simpa using hxK⟩

#print axioms compactImage
#print axioms compactImage_le
#print axioms gen_compact_witness
#print axioms compactProjection_kills
#print axioms imageSub_le_compactImage
#print axioms imageSub_eq_compactImage
#print axioms compact_chain_witness
#print axioms point_away_open
end
end WST.Hodge.CompactChainWitness
