import HodgeSupportHomologyGluing

/-! Actual open-complement comparison for supported homology gluing.
The small-family quotient comparison is transported to the explicit
positive-degree integral homology quotient, so the compatibility
and uniqueness premises refer to the actual relative pair X,U∪V. -/
noncomputable section
namespace WST.Hodge.SupportHomologyComparison
open CategoryTheory
open WST.Hodge.SupportHomologyGluing WST.Hodge.SupportMayerVietoris

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

variable {K M N : CC}

theorem mapH_id (K : CC) (n : ℕ) :
    mapH (𝟙 K) n = LinearMap.id := by
  apply LinearMap.ext
  intro x
  obtain ⟨z,rfl⟩ := (Bnd K n).mkQ_surjective x
  rfl

theorem mapH_comp (f : K ⟶ M) (g : M ⟶ N) (n : ℕ) :
    mapH (f ≫ g) n = (mapH g n).comp (mapH f n) := by
  apply LinearMap.ext
  intro x
  obtain ⟨z,rfl⟩ := (Bnd K n).mkQ_surjective x
  rfl

theorem mapH_homotopy {f g : K ⟶ M} (h : Homotopy f g) (n : ℕ) :
    mapH f n = mapH g n := by
  apply LinearMap.ext
  intro x
  obtain ⟨z,rfl⟩ := (Bnd K n).mkQ_surjective x
  rw [mapH_mk,mapH_mk]
  apply q_eq_of_boundary
  refine ⟨h.hom (n+1) (n+2) z.val,?_⟩
  have hh := h.comm (n+1)
  rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
  have he := congrArg (fun a : K.X (n+1) ⟶ M.X (n+1) => a z.val) hh
  change f.f (n+1) z.val =
    h.hom n (n+1) (d K n z.val) +
      d M (n+1) (h.hom (n+1) (n+2) z.val) + g.f (n+1) z.val at he
  have hz : d K n z.val = 0 := z.property
  rw [hz,map_zero,zero_add] at he
  change d M (n+1) (h.hom (n+1) (n+2) z.val) = f.f (n+1) z.val-g.f (n+1) z.val
  rw [he]; abel

def mapHEquiv (e : HomotopyEquiv K M) (n : ℕ) : H K n ≃ₗ[ℤ] H M n :=
  LinearEquiv.ofLinear (mapH e.hom n) (mapH e.inv n)
    (by rw [← mapH_comp,mapH_homotopy e.homotopyInvHomId,mapH_id])
    (by rw [← mapH_comp,mapH_homotopy e.homotopyHomInvId,mapH_id])

variable (X : TopCat.{0}) (U V : Set X)

def actualComparison (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    H (R X U V) n ≃ₗ[ℤ] H (C X (U∪V)) n :=
  mapHEquiv (comparison X U V hU hV) n

def actualDifference (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    H (middle X U V) n →ₗ[ℤ] H (C X (U∪V)) n :=
  (actualComparison X U V hU hV n).toLinearMap.comp (supportedDifference X U V n)

theorem actual_exact (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    LinearMap.range (supportedRestrict X U V n) =
      LinearMap.ker (actualDifference X U V hU hV n) := by
  rw [supported_exact]
  ext x
  change supportedDifference X U V n x = 0 ↔
    actualComparison X U V hU hV n (supportedDifference X U V n x) = 0
  exact ⟨fun h => by rw [h,map_zero],fun h =>
    (actualComparison X U V hU hV n).injective (h.trans (map_zero _).symm)⟩

theorem actual_glue_exists (hU : IsOpen U) (hV : IsOpen V) (n : ℕ)
    (b : H (middle X U V) n) (agree : actualDifference X U V hU hV n b = 0) :
    ∃ a : H (L X U V) n, supportedRestrict X U V n a = b :=
  (actual_exact X U V hU hV n).ge agree

theorem actual_glue_unique (hU : IsOpen U) (hV : IsOpen V) (n : ℕ)
    (vanish : ∀ z : H (C X (U∪V)) (n+1), z = 0) :
    Function.Injective (supportedRestrict X U V n) := by
  apply supported_glue_unique
  intro z
  exact (actualComparison X U V hU hV (n+1)).injective
    ((vanish _).trans (map_zero _).symm)

theorem actual_glue_unique_exists (hU : IsOpen U) (hV : IsOpen V) (n : ℕ)
    (b : H (middle X U V) n) (agree : actualDifference X U V hU hV n b = 0)
    (vanish : ∀ z : H (C X (U∪V)) (n+1), z = 0) :
    ∃! a : H (L X U V) n, supportedRestrict X U V n a = b := by
  obtain ⟨a,ha⟩ := actual_glue_exists X U V hU hV n b agree
  exact ⟨a,ha,fun a' ha' => actual_glue_unique X U V hU hV n vanish (ha'.trans ha.symm)⟩

#print axioms mapH_id
#print axioms mapH_comp
#print axioms mapH_homotopy
#print axioms mapHEquiv
#print axioms actualComparison
#print axioms actualDifference
#print axioms actual_exact
#print axioms actual_glue_exists
#print axioms actual_glue_unique
#print axioms actual_glue_unique_exists
end WST.Hodge.SupportHomologyComparison
