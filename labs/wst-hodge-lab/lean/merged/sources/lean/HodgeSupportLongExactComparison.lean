import HodgeSupportLongExact

/-! Homotopy invariance of the explicit integral cohomology quotients
in positive degree. Applies the qualified actual family comparison to
the supported long exact sequence, replacing its small term by the
actual relative cochain complex for X,U∪V. -/
noncomputable section
namespace WST.Hodge.SupportLongExactComparison
open CategoryTheory
open WST.Hodge.SupportConnecting WST.Hodge.SupportConnectingQuotient
open WST.Hodge.SupportLongExact WST.Hodge.SupportMayerVietoris
open WST.Hodge.SmallRelativeIntegralCochains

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
  refine ⟨h.hom (n+1) n z.val,?_⟩
  have hh := h.comm (n+1)
  rw [Homotopy.dNext_cochainComplex,Homotopy.prevD_succ_cochainComplex] at hh
  have he := congrArg (fun a : K.X (n+1) ⟶ M.X (n+1) => a z.val) hh
  change f.f (n+1) z.val =
    h.hom (n+2) (n+1) (K.d (n+1) (n+2) z.val) +
      (M.d n (n+1)) (h.hom (n+1) n z.val) + g.f (n+1) z.val at he
  have hz : K.d (n+1) (n+2) z.val = 0 := z.property
  rw [hz,map_zero,zero_add] at he
  change M.d n (n+1) (h.hom (n+1) n z.val) = f.f (n+1) z.val-g.f (n+1) z.val
  rw [he]; abel

def mapHEquiv (e : HomotopyEquiv K M) (n : ℕ) : H K n ≃ₗ[ℤ] H M n :=
  LinearEquiv.ofLinear (mapH e.hom n) (mapH e.inv n)
    (by rw [← mapH_comp,mapH_homotopy e.homotopyInvHomId,mapH_id])
    (by rw [← mapH_comp,mapH_homotopy e.homotopyHomInvId,mapH_id])

variable (X : TopCat.{0}) (U V : Set X)
abbrev Actual := dualComplex (C X (U∪V))

def actualComparison (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    H (Actual X U V) n ≃ₗ[ℤ] H (SA X U V) n :=
  mapHEquiv (dualHomotopyEquiv (comparison X U V hU hV)) n

def actualConnecting (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    H (SC X U V) n →ₗ[ℤ] H (Actual X U V) (n+1) :=
  (actualComparison X U V hU hV (n+1)).symm.toLinearMap.comp
    (supportedConnecting X U V n)

def actualFirst (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    H (Actual X U V) n →ₗ[ℤ] H (SB X U V) n :=
  (mapH (sf X U V) n).comp (actualComparison X U V hU hV n).toLinearMap

theorem actual_exact_C (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    LinearMap.range (mapH (sg X U V) n) =
      LinearMap.ker (actualConnecting X U V hU hV n) := by
  rw [supported_exact_C_quotient]
  ext x
  change supportedConnecting X U V n x = 0 ↔
    (actualComparison X U V hU hV (n+1)).symm (supportedConnecting X U V n x) = 0
  exact ⟨fun h => by rw [h,map_zero],fun h =>
    (actualComparison X U V hU hV (n+1)).symm.injective (h.trans (map_zero _).symm)⟩

theorem actual_exact_A (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    LinearMap.range (actualConnecting X U V hU hV n) =
      LinearMap.ker (actualFirst X U V hU hV (n+1)) := by
  let e := actualComparison X U V hU hV (n+1)
  ext x
  change (∃ c, e.symm (supportedConnecting X U V n c) = x) ↔
    mapH (sf X U V) (n+1) (e x) = 0
  constructor
  · rintro ⟨c,hc⟩
    have he : supportedConnecting X U V n c = e x := by
      rw [← hc,e.apply_symm_apply]
    exact (supported_exact_A_quotient X U V n).le ⟨c,he⟩
  · intro h
    have hk : e x ∈ LinearMap.ker (mapH (sf X U V) (n+1)) := h
    obtain ⟨c,hc⟩ := (supported_exact_A_quotient X U V n).ge hk
    exact ⟨c,by rw [hc,e.symm_apply_apply]⟩

theorem actual_exact_B (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    LinearMap.range (actualFirst X U V hU hV n) =
      LinearMap.ker (mapH (sg X U V) n) := by
  rw [← supported_exact_B_quotient]
  let e := actualComparison X U V hU hV n
  ext x
  change (∃ a, mapH (sf X U V) n (e a) = x) ↔ ∃ b, mapH (sf X U V) n b = x
  exact ⟨fun ⟨a,h⟩ => ⟨e a,h⟩,fun ⟨b,h⟩ => ⟨e.symm b,by rw [e.apply_symm_apply,h]⟩⟩

#print axioms mapH_id
#print axioms mapH_comp
#print axioms mapH_homotopy
#print axioms mapHEquiv
#print axioms actualComparison
#print axioms actualConnecting
#print axioms actualFirst
#print axioms actual_exact_C
#print axioms actual_exact_A
#print axioms actual_exact_B
end WST.Hodge.SupportLongExactComparison
