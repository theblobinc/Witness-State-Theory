import HodgeSupportMayerVietoris

/-! A split degreewise supported cochain exact row. The splitting below
uses actual singular-simplex projectors; it is not a chain splitting.
Thus it supplies the cochain gluing input without assuming Thom duality. -/
noncomputable section
namespace WST.Hodge.SupportCochainGluing
open CategoryTheory
open WST.Hodge.RelativeSingularCohomology WST.Hodge.SmallCoverIntersection
open WST.Hodge.SupportMayerVietoris WST.Hodge.SmallRelativeIntegralCochains

variable (X : TopCat.{0}) (U V : Set X) (n : ℕ)

local instance qModule (A : Set X) :
    Module ℤ (relChains X A n) := Submodule.Quotient.module (imageSub X A n)

def keepU : (absC X).X n →ₗ[ℤ] (absC X).X n :=
  (projector X U n).hom

theorem keepU_mem_inter (x : (absC X).X n) (hx : x ∈ imageSub X V n) :
    keepU X U n x ∈ imageSub X (U∩V) n := by
  have h := congrArg (fun f : (absC X).X n ⟶ (absC X).X n => f x)
    (projectors_inter X V U n)
  change projector X U n (projector X V n x) = projector X (V∩U) n x at h
  rw [projector_fixes X V n hx] at h
  change projector X U n x ∈ imageSub X (U∩V) n
  rw [h,Set.inter_comm U V]
  exact projector_mem X (V∩U) n x

def removeU : (absC X).X n →ₗ[ℤ] (absC X).X n :=
  LinearMap.id - keepU X U n

def collapseU : relChains X U n →ₗ[ℤ] relChains X (U∩V) n :=
  (imageSub X U n).liftQ ((imageSub X (U∩V) n).mkQ.comp (removeU X U n))
    (by
      intro x hx
      change (imageSub X (U∩V) n).mkQ (x - projector X U n x) = 0
      rw [projector_fixes X U n hx,sub_self,map_zero])

def collapseV : relChains X V n →ₗ[ℤ] relChains X (U∩V) n :=
  (imageSub X V n).liftQ ((imageSub X (U∩V) n).mkQ.comp (keepU X U n))
    (by
      intro x hx
      change (imageSub X (U∩V) n).mkQ (keepU X U n x) = 0
      rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
      exact keepU_mem_inter X U V n x hx)

def retract : (middle X U V).X n ⟶ (L X U V).X n :=
  ofAdd {
    toFun := fun x => collapseU X U V n x.1 + collapseV X U V n x.2
    map_zero' := by
      change collapseU X U V n 0 + collapseV X U V n 0 = 0
      rw [map_zero,map_zero,add_zero]
    map_add' := by
      intro x y
      change (relChains X U n × relChains X V n) at x y
      change collapseU X U V n (x.1+y.1) + collapseV X U V n (x.2+y.2) =
        (collapseU X U V n x.1 + collapseV X U V n x.2) +
        (collapseU X U V n y.1 + collapseV X U V n y.2)
      rw [(collapseU X U V n).map_add,(collapseV X U V n).map_add]
      abel }

theorem retract_spec : (left X U V).f n ≫ retract X U V n = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (imageSub X (U∩V) n).mkQ_surjective z
  change (imageSub X (U∩V) n).mkQ (x - projector X U n x) +
    (imageSub X (U∩V) n).mkQ (projector X U n x) =
    (imageSub X (U∩V) n).mkQ x
  rw [← map_add]
  congr 1
  abel

theorem dual_right_injective :
    Function.Injective ((dualMap (right X U V)).f n) := by
  intro f g h
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := right_surjective X U V n z
  exact congrArg (fun v : (middle X U V).X n →ₗ[ℤ] ℤ => v x) h

theorem dual_left_surjective :
    Function.Surjective ((dualMap (left X U V)).f n) := by
  intro f
  refine ⟨precomp (retract X U V n) f,?_⟩
  have h := precomp_comp ((left X U V).f n) (retract X U V n)
  rw [retract_spec,precomp_id] at h
  exact congrArg (fun g : dualObj ((L X U V).X n) ⟶ dualObj ((L X U V).X n) => g f) h.symm

theorem dual_exact_at (f : (dualComplex (middle X U V)).X n) :
    (dualMap (left X U V)).f n f = 0 ↔
      ∃ g : (dualComplex (R X U V)).X n, (dualMap (right X U V)).f n g = f := by
  change precomp ((left X U V).f n) f = 0 ↔
    ∃ g : (R X U V).X n →ₗ[ℤ] ℤ, precomp ((right X U V).f n) g = f
  change ((middle X U V).X n →ₗ[ℤ] ℤ) at f
  constructor
  · intro h
    let r := ((right X U V).f n).hom
    have hk : LinearMap.ker r ≤ LinearMap.ker f := by
      intro x hx
      obtain ⟨y,hy⟩ := (exact_at X U V n x).mp hx
      rw [← hy]
      exact LinearMap.congr_fun h y
    let E := r.quotKerEquivOfSurjective (right_surjective X U V n)
    let g := ((LinearMap.ker r).liftQ f hk).comp E.symm.toLinearMap
    refine ⟨g,?_⟩
    apply LinearMap.ext
    intro x
    change g (r x) = f x
    change (LinearMap.ker r).liftQ f hk (E.symm (r x)) = f x
    have he : E ((LinearMap.ker r).mkQ x) = r x := rfl
    rw [← he,E.symm_apply_apply]
    rfl
  · rintro ⟨g,rfl⟩
    apply LinearMap.ext
    intro y
    change g ((right X U V).f n ((left X U V).f n y)) = 0
    rw [(exact_at X U V n _).mpr ⟨y,rfl⟩,map_zero]

#print axioms keepU_mem_inter
#print axioms retract
#print axioms retract_spec
#print axioms dual_right_injective
#print axioms dual_left_surjective
#print axioms dual_exact_at
end WST.Hodge.SupportCochainGluing
