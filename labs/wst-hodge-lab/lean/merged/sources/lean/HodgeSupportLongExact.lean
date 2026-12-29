import HodgeSupportConnectingQuotient

/-! Exactness of the positive-degree supported cohomology sequence at
the level of actual integral cocycle/boundary quotients, including the
connecting homomorphism. The separate family-to-union comparison
identifies the small relative term in the actual dual homotopy category. -/
noncomputable section
namespace WST.Hodge.SupportLongExact
open CategoryTheory
open WST.Hodge.SupportConnecting WST.Hodge.SupportConnectingQuotient
open WST.Hodge.SupportCochainGluing
open WST.Hodge.SmallRelativeIntegralCochains

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

variable {K M : CC}

def mapZ (f : K ⟶ M) (n : ℕ) : Z K n →ₗ[ℤ] Z M n :=
  (((f.f n).hom).comp (Z K n).subtype).codRestrict (Z M n) (by
    intro z
    change d M n (f.f n z.val) = 0
    rw [d_map f,show d K n z.val = 0 from z.property,map_zero])

def mapH (f : K ⟶ M) (n : ℕ) : H K n →ₗ[ℤ] H M n :=
  (Bnd K n).liftQ ((Bnd M n).mkQ.comp (mapZ f (n+1))) (by
    rintro z ⟨x,rfl⟩
    apply (bnd_iff M n _).mpr
    exact ⟨f.f n x,d_map f n x⟩)

theorem mapH_mk (f : K ⟶ M) (n : ℕ) (z : Z K (n+1)) :
    mapH f n ((Bnd K n).mkQ z) = (Bnd M n).mkQ (mapZ f (n+1) z) := rfl

theorem q_eq_of_boundary (K : CC) (n : ℕ) (x y : Z K (n+1))
    (h : IsBoundary K n (x.val-y.val)) :
    (Bnd K n).mkQ x = (Bnd K n).mkQ y := by
  apply sub_eq_zero.mp
  rw [← map_sub]
  exact (bnd_iff K n _).mpr h

variable {A B C : CC} (f : A ⟶ B) (g : B ⟶ C)
  (hf : ∀ n, Function.Injective (f.f n))
  (hg : ∀ n, Function.Surjective (g.f n))
  (he : ∀ n (b : B.X n), g.f n b = 0 ↔ ∃ a : A.X n, f.f n a = b)

include hf hg he in
theorem exact_C_quotient (n : ℕ) :
    LinearMap.range (mapH g n) = LinearMap.ker (connecting f g hf hg he n) := by
  ext z
  obtain ⟨c,rfl⟩ := (Bnd C n).mkQ_surjective z
  change (∃ b : H B n, mapH g n b = (Bnd C n).mkQ c) ↔
    connecting f g hf hg he n ((Bnd C n).mkQ c) = 0
  constructor
  · rintro ⟨b,hb⟩
    obtain ⟨b,rfl⟩ := (Bnd B n).mkQ_surjective b
    rw [← hb,mapH_mk]
    exact (connecting_zero_iff f g hf hg he n _).mpr ⟨b.val,b.property,rfl⟩
  · intro hz
    obtain ⟨b,hb,heq⟩ := (connecting_zero_iff f g hf hg he n c).mp hz
    refine ⟨(Bnd B n).mkQ ⟨b,hb⟩,?_⟩
    rw [mapH_mk]
    exact congrArg (Bnd C n).mkQ (Subtype.ext heq)

include hf hg he in
theorem exact_A_quotient (n : ℕ) :
    LinearMap.range (connecting f g hf hg he n) = LinearMap.ker (mapH f (n+1)) := by
  ext z
  obtain ⟨a,rfl⟩ := (Bnd A (n+1)).mkQ_surjective z
  change (∃ c : H C n, connecting f g hf hg he n c = (Bnd A (n+1)).mkQ a) ↔
    mapH f (n+1) ((Bnd A (n+1)).mkQ a) = 0
  constructor
  · rintro ⟨c,hc⟩
    obtain ⟨c,rfl⟩ := (Bnd C n).mkQ_surjective c
    let a' := picked f g hf hg he (n+1) c
    have ha' := picked_spec f g hf hg he (n+1) c
    rw [connecting_spec f g hf hg he n c a' ha'] at hc
    rw [← hc,mapH_mk,bnd_iff]
    exact (exact_A f g he (n+1) a'.val).mpr ⟨c.val,c.property,ha'⟩
  · intro hz
    rw [mapH_mk,bnd_iff] at hz
    obtain ⟨c,hc,ha⟩ := (exact_A f g he (n+1) a.val).mp hz
    exact ⟨(Bnd C n).mkQ ⟨c,hc⟩,connecting_spec f g hf hg he n ⟨c,hc⟩ a ha⟩

include hf hg he in
theorem exact_B_quotient (n : ℕ) :
    LinearMap.range (mapH f n) = LinearMap.ker (mapH g n) := by
  ext z
  obtain ⟨b,rfl⟩ := (Bnd B n).mkQ_surjective z
  change (∃ a : H A n, mapH f n a = (Bnd B n).mkQ b) ↔
    mapH g n ((Bnd B n).mkQ b) = 0
  constructor
  · rintro ⟨a,ha⟩
    obtain ⟨a,rfl⟩ := (Bnd A n).mkQ_surjective a
    rw [← ha,mapH_mk,mapH_mk,bnd_iff]
    exact ⟨0,by rw [map_zero]; exact ((he (n+1) _).mpr ⟨a.val,rfl⟩).symm⟩
  · intro hz
    rw [mapH_mk,bnd_iff] at hz
    obtain ⟨a,ha,hba⟩ := (exact_B f g hf hg he n b.val b.property).mp hz
    refine ⟨(Bnd A n).mkQ ⟨a,ha⟩,?_⟩
    rw [mapH_mk]
    exact (q_eq_of_boundary B n b _ hba).symm

variable (X : TopCat.{0}) (U V : Set X)

theorem supported_exact_C_quotient (n : ℕ) :
    LinearMap.range (mapH (sg X U V) n) =
      LinearMap.ker (supportedConnecting X U V n) :=
  exact_C_quotient _ _ (dual_right_injective X U V)
    (dual_left_surjective X U V) (dual_exact_at X U V) n

theorem supported_exact_A_quotient (n : ℕ) :
    LinearMap.range (supportedConnecting X U V n) =
      LinearMap.ker (mapH (sf X U V) (n+1)) :=
  exact_A_quotient _ _ (dual_right_injective X U V)
    (dual_left_surjective X U V) (dual_exact_at X U V) n

theorem supported_exact_B_quotient (n : ℕ) :
    LinearMap.range (mapH (sf X U V) n) =
      LinearMap.ker (mapH (sg X U V) n) :=
  exact_B_quotient _ _ (dual_right_injective X U V)
    (dual_left_surjective X U V) (dual_exact_at X U V) n

#print axioms mapH
#print axioms mapH_mk
#print axioms q_eq_of_boundary
#print axioms exact_C_quotient
#print axioms exact_A_quotient
#print axioms exact_B_quotient
#print axioms supported_exact_C_quotient
#print axioms supported_exact_A_quotient
#print axioms supported_exact_B_quotient
end WST.Hodge.SupportLongExact
