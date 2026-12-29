import HodgeOpenNeighborhoodExcision

/-! Actual singular simplex projectors descend degreewise to the
relative quotient by an arbitrary marked subspace A. The single-small
relative submodules for two open sets intersect exactly in the
single-small submodule for their intersection, and sum to the
two-small submodule. These algebraic facts require no openness;
they are the degreewise core of actual relative open-cover MV. -/
namespace WST.Hodge.RelativeOpenCoverProjectors
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.SmallCoverIntersection
open WST.Hodge.SmallQuotientFreeCore WST.Hodge.SmallRelativeDeformationRetract
open WST.Hodge.OpenNeighborhoodExcision
noncomputable section

variable (X : TopCat.{0}) (A U V : Set X)
local instance relMod (n : ℕ) : Module ℤ (relChains X A n) :=
  Submodule.Quotient.module (imageSub X A n)

theorem projector_commutes (n : ℕ) (x : (absC X).X n) :
    projector X V n (projector X U n x) = projector X U n (projector X V n x) := by
  have h := congrArg (fun f : (absC X).X n ⟶ (absC X).X n => f x) (projectors_inter X U V n)
  have h' := congrArg (fun f : (absC X).X n ⟶ (absC X).X n => f x) (projectors_inter X V U n)
  change projector X V n (projector X U n x) = projector X (U∩V) n x at h
  change projector X U n (projector X V n x) = projector X (V∩U) n x at h'
  rw [Set.inter_comm V U] at h'
  exact h.trans h'.symm

theorem projector_preserves_marked (n : ℕ) :
    imageSub X A n ≤ (imageSub X A n).comap (projector X U n).hom := by
  intro x hx
  have h := projector_commutes X U A n x
  rw [projector_fixes X A n hx] at h
  change projector X U n x ∈ imageSub X A n
  rw [← h]
  exact projector_mem X A n _

def relativeProjector (n : ℕ) : relChains X A n →ₗ[ℤ] relChains X A n :=
  (imageSub X A n).mapQ (imageSub X A n) (projector X U n).hom
    (projector_preserves_marked X A U n)

theorem relativeProjector_mk (n : ℕ) (x : (absC X).X n) :
    relativeProjector X A U n ((imageSub X A n).mkQ x) =
      (imageSub X A n).mkQ (projector X U n x) := rfl

theorem relativeProjector_inter (n : ℕ) (x : relChains X A n) :
    relativeProjector X A V n (relativeProjector X A U n x) =
      relativeProjector X A (U∩V) n x := by
  obtain ⟨y,rfl⟩ := (imageSub X A n).mkQ_surjective x
  rw [relativeProjector_mk,relativeProjector_mk,relativeProjector_mk]
  exact congrArg ((imageSub X A n).mkQ) (congrArg
    (fun f : (absC X).X n ⟶ (absC X).X n => f y) (projectors_inter X U V n))

abbrev singleK (n : ℕ) := K X A U A n

theorem marked_image_zero (n : ℕ) :
    (imageSub X A n).map (imageSub X A n).mkQ = ⊥ := by
  apply le_antisymm _ bot_le
  rintro x ⟨y,hy,rfl⟩
  rw [Submodule.mem_bot]
  exact (Submodule.Quotient.mk_eq_zero _).mpr hy

theorem singleK_eq_image (n : ℕ) :
    singleK X A U n = (imageSub X U n).map (imageSub X A n).mkQ := by
  change K X A U A n = _
  refine (K_eq_denominator_image X A U A n).trans ?_
  rw [denominator_sum X U A,Submodule.map_sup,marked_image_zero,sup_bot_eq]

theorem singleK_projector_mem (n : ℕ) (x : relChains X A n) :
    relativeProjector X A U n x ∈ singleK X A U n := by
  obtain ⟨y,rfl⟩ := (imageSub X A n).mkQ_surjective x
  rw [relativeProjector_mk,singleK_eq_image]
  exact ⟨projector X U n y,projector_mem X U n y,rfl⟩

theorem singleK_projector_fixes (n : ℕ) {x : relChains X A n}
    (hx : x ∈ singleK X A U n) :
    relativeProjector X A U n x = x := by
  rw [singleK_eq_image] at hx
  obtain ⟨y,hy,rfl⟩ := hx
  rw [relativeProjector_mk,projector_fixes X U n hy]

theorem singleK_mono (h : U ⊆ V) (n : ℕ) :
    singleK X A U n ≤ singleK X A V n := by
  rw [singleK_eq_image,singleK_eq_image]
  exact Submodule.map_mono (WST.Hodge.RelativePairDegreewiseExact.nestedImages X U V h n)

theorem singleK_inter (n : ℕ) :
    singleK X A U n ⊓ singleK X A V n = singleK X A (U∩V) n := by
  apply le_antisymm
  · intro x hx
    have h := relativeProjector_inter X A U V n x
    rw [singleK_projector_fixes X A U n hx.1,singleK_projector_fixes X A V n hx.2] at h
    rw [h]
    exact singleK_projector_mem X A (U∩V) n x
  · exact le_inf (singleK_mono X A (U∩V) U Set.inter_subset_left n)
      (singleK_mono X A (U∩V) V Set.inter_subset_right n)

theorem twoK_eq_sum (n : ℕ) :
    K X A U V n = singleK X A U n ⊔ singleK X A V n := by
  rw [K_eq_denominator_image,singleK_eq_image,singleK_eq_image]
  unfold denominator
  rw [Submodule.map_sup,Submodule.map_sup,marked_image_zero,bot_sup_eq]
  rfl

theorem projector_from_single_into_inter (n : ℕ) {x : relChains X A n}
    (hx : x ∈ singleK X A U n) :
    relativeProjector X A V n x ∈ singleK X A (U∩V) n := by
  have h := relativeProjector_inter X A U V n x
  rw [singleK_projector_fixes X A U n hx] at h
  rw [h]
  exact singleK_projector_mem X A (U∩V) n x

#print axioms projector_preserves_marked
#print axioms relativeProjector_inter
#print axioms singleK_eq_image
#print axioms singleK_projector_mem
#print axioms singleK_projector_fixes
#print axioms singleK_mono
#print axioms singleK_inter
#print axioms twoK_eq_sum
#print axioms projector_from_single_into_inter
end
end WST.Hodge.RelativeOpenCoverProjectors
