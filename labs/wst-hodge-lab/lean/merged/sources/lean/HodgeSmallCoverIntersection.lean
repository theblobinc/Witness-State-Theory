import HodgeRelativeSimplexCycle

/-! Actual singular chain images of two subspaces intersect exactly
in the singular chain image of their set intersection. The proof
uses the actual degreewise simplex retraction and the free coproduct
generators, not an assumption of a disjoint cover or topology. -/
noncomputable section
namespace WST.Hodge.SmallCoverIntersection
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairDegreewiseExact WST.Hodge.RelativeSimplexCycle

variable (X : TopCat.{0}) (U V : Set X)

def liesIn (n : ℕ) (s : SingularSimplex X n) (S : Set X) : Prop :=
  ∀ w, TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s w ∈ S

theorem simplex_lift_iff (n : ℕ) (s : SingularSimplex X n) (S : Set X) :
    (∃ t : SingularSimplex (TopCat.of S) n,
      (TopCat.toSSet.map (inclusion X S)).app (Opposite.op (SimplexCategory.mk n)) t = s) ↔
      liesIn X n s S := by
  constructor
  · rintro ⟨t,rfl⟩ w
    rw [representative_postcomp]
    exact (TopCat.toSSetObjEquiv (TopCat.of S) (Opposite.op (SimplexCategory.mk n)) t w).property
  · intro h
    let f := TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s
    let g : C(Δ n,TopCat.of S) := ⟨fun w => ⟨f w,h w⟩,f.continuous.subtype_mk _⟩
    let t := (TopCat.toSSetObjEquiv (TopCat.of S) (Opposite.op (SimplexCategory.mk n))).symm g
    refine ⟨t,?_⟩
    apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).injective
    rw [representative_postcomp]
    change (inclusion X S).hom.comp
      ((TopCat.toSSetObjEquiv (TopCat.of S) (Opposite.op (SimplexCategory.mk n))) t) = f
    rw [show (TopCat.toSSetObjEquiv (TopCat.of S) (Opposite.op (SimplexCategory.mk n))) t = g from Equiv.apply_symm_apply _ _]
    ext w : 1
    rfl

def projector (S : Set X) (n : ℕ) : (absC X).X n ⟶ (absC X).X n :=
  actualRetraction X S n ≫ inc X S n

theorem proj_gen_in (n : ℕ) (s : SingularSimplex X n) (S : Set X)
    (h : liesIn X n s S) : absGen s ≫ projector X S n = absGen s := by
  obtain ⟨t,ht⟩ := (simplex_lift_iff X n s S).mpr h
  have hg : absGen t ≫ inc X S n = absGen s := by
    rw [show inc X S n = (singularF.map (inclusion X S)).f n from rfl,absGen_map,ht]
  calc
    _ = (absGen t ≫ inc X S n) ≫ (actualRetraction X S n ≫ inc X S n) := by rw [hg,projector]
    _ = absGen t ≫ ((inc X S n ≫ actualRetraction X S n) ≫ inc X S n) := by simp only [Category.assoc]
    _ = absGen s := by rw [actualRetraction_spec,Category.id_comp,hg]

theorem proj_gen_out (n : ℕ) (s : SingularSimplex X n) (S : Set X)
    (h : ¬ liesIn X n s S) : absGen s ≫ projector X S n = 0 := by
  classical
  rw [projector,← Category.assoc]
  have hh : ¬ ∃ t : SingularSimplex (TopCat.of S) n,
      (TopCat.toSSet.map (inclusion X S)).app (Opposite.op (SimplexCategory.mk n)) t = s :=
    fun h' => h ((simplex_lift_iff X n s S).mp h')
  have hz : absGen s ≫ actualRetraction X S n = 0 := by
    change (singularSet X).ιChainComplex s ≫ simplexRetraction (TopCat.toSSet.map (inclusion X S)) n = 0
    unfold simplexRetraction
    rw [SSet.ιChainComplex,Sigma.ι_comp_desc,dif_neg hh]
  rw [hz,zero_comp]

theorem projectors_inter (n : ℕ) :
    projector X U n ≫ projector X V n = projector X (U ∩ V) n := by
  classical
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ (projector X U n ≫ projector X V n) =
    absGen s ≫ projector X (U ∩ V) n
  rw [← Category.assoc]
  by_cases hu : liesIn X n s U
  · rw [proj_gen_in X n s U hu]
    by_cases hv : liesIn X n s V
    · have hi : liesIn X n s (U ∩ V) := fun w => ⟨hu w,hv w⟩
      rw [proj_gen_in X n s V hv,proj_gen_in X n s (U ∩ V) hi]
    · have hi : ¬ liesIn X n s (U ∩ V) := fun h => hv (fun w => (h w).2)
      rw [proj_gen_out X n s V hv,proj_gen_out X n s (U ∩ V) hi]
  · have hi : ¬ liesIn X n s (U ∩ V) := fun h => hu (fun w => (h w).1)
    rw [proj_gen_out X n s U hu,zero_comp,proj_gen_out X n s (U ∩ V) hi]

theorem projector_fixes (S : Set X) (n : ℕ) {x : (absC X).X n}
    (hx : x ∈ imageSub X S n) : projector X S n x = x := by
  obtain ⟨y,rfl⟩ := hx
  have h : inc X S n ≫ projector X S n = inc X S n := by
    rw [projector,← Category.assoc,actualRetraction_spec,Category.id_comp]
  exact congrArg (fun f : (subC X S).X n ⟶ (absC X).X n => f y) h

theorem projector_mem (S : Set X) (n : ℕ) (x : (absC X).X n) :
    projector X S n x ∈ imageSub X S n :=
  ⟨actualRetraction X S n x,rfl⟩

theorem image_inter (n : ℕ) :
    imageSub X U n ⊓ imageSub X V n = imageSub X (U ∩ V) n := by
  apply le_antisymm
  · intro x hx
    have h := congrArg (fun f : (absC X).X n ⟶ (absC X).X n => f x)
      (projectors_inter X U V n)
    change projector X V n (projector X U n x) = projector X (U ∩ V) n x at h
    rw [projector_fixes X U n hx.1,projector_fixes X V n hx.2] at h
    rw [h]
    exact projector_mem X (U ∩ V) n x
  · exact le_inf (nestedImages X (U ∩ V) U Set.inter_subset_left n)
      (nestedImages X (U ∩ V) V Set.inter_subset_right n)

#print axioms simplex_lift_iff
#print axioms proj_gen_in
#print axioms proj_gen_out
#print axioms projectors_inter
#print axioms projector_fixes
#print axioms projector_mem
#print axioms image_inter
end WST.Hodge.SmallCoverIntersection
