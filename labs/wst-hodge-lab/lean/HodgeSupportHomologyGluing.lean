import HodgeSupportMayerVietoris

/-! Actual supported relative homology gluing in positive degrees.
For supports K,L with complements U,V, the left term uses U∩V,
and the local pair maps into the small quotient for U∪V.
The precise compactness or geometric vanishing assumptions are not
needed for the algebraic existence theorem; uniqueness needs the
next-degree intersection homology to vanish. -/
noncomputable section
namespace WST.Hodge.SupportHomologyGluing
open CategoryTheory
open WST.Hodge.SupportMayerVietoris

abbrev CC := ChainComplex (ModuleCat.{0} ℤ) ℕ

def d (K : CC) (n : ℕ) := K.d (n+1) n

theorem d_sq (K : CC) (n : ℕ) (x : K.X (n+2)) :
    d K n (d K (n+1) x) = 0 :=
  congrArg (fun h : K.X (n+2) ⟶ K.X n => h x) (K.d_comp_d (n+2) (n+1) n)

theorem d_map {K M : CC} (h : K ⟶ M) (n : ℕ) (x : K.X (n+1)) :
    d M n (h.f (n+1) x) = h.f n (d K n x) :=
  congrArg (fun a : K.X (n+1) ⟶ M.X n => a x) (h.comm (n+1) n)

def Z (K : CC) (n : ℕ) : Submodule ℤ (K.X (n+1)) :=
  LinearMap.ker (d K n).hom

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module

def intoZ (K : CC) (n : ℕ) : K.X (n+2) →ₗ[ℤ] Z K n :=
  (d K (n+1)).hom.codRestrict (Z K n) (fun x => d_sq K n x)

def Bnd (K : CC) (n : ℕ) : Submodule ℤ (Z K n) :=
  LinearMap.range (intoZ K n)

abbrev H (K : CC) (n : ℕ) := Z K n ⧸ Bnd K n

local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

def IsBoundary (K : CC) (n : ℕ) (x : K.X (n+1)) : Prop :=
  ∃ b : K.X (n+2), d K (n+1) b = x

theorem bnd_iff (K : CC) (n : ℕ) (z : Z K n) :
    (Bnd K n).mkQ z = 0 ↔ IsBoundary K n z.val := by
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  constructor
  · rintro ⟨x,hx⟩
    exact ⟨x,congrArg Subtype.val hx⟩
  · rintro ⟨x,hx⟩
    exact ⟨x,Subtype.ext hx⟩

def mapZ {K M : CC} (f : K ⟶ M) (n : ℕ) : Z K n →ₗ[ℤ] Z M n :=
  (((f.f (n+1)).hom).comp (Z K n).subtype).codRestrict (Z M n) (by
    intro z
    change d M n (f.f (n+1) z.val) = 0
    rw [d_map f,show d K n z.val = 0 from z.property,map_zero])

def mapH {K M : CC} (f : K ⟶ M) (n : ℕ) : H K n →ₗ[ℤ] H M n :=
  (Bnd K n).liftQ ((Bnd M n).mkQ.comp (mapZ f n)) (by
    rintro z ⟨x,rfl⟩
    apply (bnd_iff M n _).mpr
    exact ⟨f.f (n+2) x,d_map f (n+1) x⟩)

theorem mapH_mk {K M : CC} (f : K ⟶ M) (n : ℕ) (z : Z K n) :
    mapH f n ((Bnd K n).mkQ z) = (Bnd M n).mkQ (mapZ f n z) := rfl

theorem q_eq_of_boundary (K : CC) (n : ℕ) (x y : Z K n)
    (h : IsBoundary K n (x.val-y.val)) :
    (Bnd K n).mkQ x = (Bnd K n).mkQ y := by
  apply sub_eq_zero.mp
  rw [← map_sub]
  exact (bnd_iff K n _).mpr h

section Generic
variable {A B C : CC} (f : A ⟶ B) (g : B ⟶ C)
  (hf : ∀ n, Function.Injective (f.f n))
  (hg : ∀ n, Function.Surjective (g.f n))
  (he : ∀ n (b : B.X n), g.f n b = 0 ↔ ∃ a : A.X n, f.f n a = b)

include hf hg he in
theorem exact_middle_representatives (n : ℕ) (b : B.X (n+1))
    (hb : d B n b = 0) :
    IsBoundary C n (g.f (n+1) b) ↔
      ∃ a : A.X (n+1), d A n a = 0 ∧ IsBoundary B n (b-f.f (n+1) a) := by
  constructor
  · rintro ⟨y,hy⟩
    obtain ⟨w,hw⟩ := hg (n+2) y
    have hz : g.f (n+1) (b-d B (n+1) w) = 0 := by
      rw [map_sub,← d_map g,hw,hy,sub_self]
    obtain ⟨a,ha⟩ := (he (n+1) _).mp hz
    refine ⟨a,?_,w,?_⟩
    · apply hf n
      rw [map_zero,← d_map f,ha,map_sub,d_sq,hb,sub_self]
    · rw [ha]; abel
  · rintro ⟨a,_,w,hw⟩
    refine ⟨g.f (n+2) w,?_⟩
    rw [d_map g,hw,map_sub,show g.f (n+1) (f.f (n+1) a)=0 from (he (n+1) _).mpr ⟨a,rfl⟩,sub_zero]

include hf hg he in
theorem exact_middle (n : ℕ) :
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
    obtain ⟨a,ha,hba⟩ := (exact_middle_representatives f g hf hg he n b.val b.property).mp hz
    refine ⟨(Bnd A n).mkQ ⟨a,ha⟩,?_⟩
    rw [mapH_mk]
    exact (q_eq_of_boundary B n b _ hba).symm

include hf hg he in
theorem injective_if_next_vanishes (n : ℕ) (vanish : ∀ z : H C (n+1), z = 0) :
    Function.Injective (mapH f n) := by
  apply LinearMap.ker_eq_bot.mp
  rw [Submodule.eq_bot_iff]
  intro z hz
  obtain ⟨a,rfl⟩ := (Bnd A n).mkQ_surjective z
  change mapH f n ((Bnd A n).mkQ a) = 0 at hz
  rw [mapH_mk,bnd_iff] at hz
  obtain ⟨b,hb⟩ := hz
  have hb' : d B (n+1) b = f.f (n+1) a.val := hb
  have hc : d C (n+1) (g.f (n+2) b) = 0 := by
    rw [d_map g,hb']
    exact (he (n+1) _).mpr ⟨a.val,rfl⟩
  have hzero := vanish ((Bnd C (n+1)).mkQ ⟨g.f (n+2) b,hc⟩)
  obtain ⟨c,hc'⟩ := (bnd_iff C (n+1) _).mp hzero
  obtain ⟨w,hw⟩ := hg (n+3) c
  have hk : g.f (n+2) (b-d B (n+2) w) = 0 := by
    rw [map_sub,← d_map g,hw]
    change g.f (n+2) b - d C (n+2) c = 0
    rw [show d C (n+2) c = g.f (n+2) b from hc',sub_self]
  obtain ⟨v,hv⟩ := (he (n+2) _).mp hk
  apply (bnd_iff A n a).mpr
  refine ⟨v,hf (n+1) ?_⟩
  rw [← d_map f,hv,map_sub,d_sq,sub_zero,hb']

end Generic

variable (X : TopCat.{0}) (U V : Set X)

def supportedRestrict (n : ℕ) : H (L X U V) n →ₗ[ℤ] H (middle X U V) n :=
  mapH (left X U V) n

def supportedDifference (n : ℕ) : H (middle X U V) n →ₗ[ℤ] H (R X U V) n :=
  mapH (right X U V) n

theorem supported_exact (n : ℕ) :
    LinearMap.range (supportedRestrict X U V n) =
    LinearMap.ker (supportedDifference X U V n) :=
  exact_middle _ _ (left_injective X U V) (right_surjective X U V) (exact_at X U V) n

theorem supported_glue_exists (n : ℕ) (b : H (middle X U V) n)
    (agree : supportedDifference X U V n b = 0) :
    ∃ a : H (L X U V) n, supportedRestrict X U V n a = b :=
  (supported_exact X U V n).ge agree

theorem supported_glue_unique (n : ℕ) (vanish : ∀ z : H (R X U V) (n+1), z = 0) :
    Function.Injective (supportedRestrict X U V n) :=
  injective_if_next_vanishes _ _ (left_injective X U V) (right_surjective X U V)
    (exact_at X U V) n vanish

theorem supported_glue_unique_exists (n : ℕ) (b : H (middle X U V) n)
    (agree : supportedDifference X U V n b = 0)
    (vanish : ∀ z : H (R X U V) (n+1), z = 0) :
    ∃! a : H (L X U V) n, supportedRestrict X U V n a = b := by
  obtain ⟨a,ha⟩ := supported_glue_exists X U V n b agree
  exact ⟨a,ha,fun a' ha' => supported_glue_unique X U V n vanish (ha'.trans ha.symm)⟩

#print axioms bnd_iff
#print axioms mapH
#print axioms q_eq_of_boundary
#print axioms exact_middle_representatives
#print axioms exact_middle
#print axioms injective_if_next_vanishes
#print axioms supported_exact
#print axioms supported_glue_exists
#print axioms supported_glue_unique
#print axioms supported_glue_unique_exists
end WST.Hodge.SupportHomologyGluing
