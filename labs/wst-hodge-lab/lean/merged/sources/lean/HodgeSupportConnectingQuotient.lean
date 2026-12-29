import HodgeSupportConnecting

/-! The actual quotient-level positive-degree connecting homomorphism.
Cocycles and boundaries are those of the given cochain complex.
The representative proof is supplied by HodgeSupportConnecting. -/
noncomputable section
namespace WST.Hodge.SupportConnectingQuotient
open CategoryTheory
open WST.Hodge.SupportConnecting
open WST.Hodge.SupportCochainGluing
open WST.Hodge.SmallRelativeIntegralCochains

def Z (K : CC) (n : ℕ) : Submodule ℤ (K.X n) :=
  LinearMap.ker (d K n).hom

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module

def intoZ (K : CC) (n : ℕ) : K.X n →ₗ[ℤ] Z K (n+1) :=
  (d K n).hom.codRestrict (Z K (n+1)) (fun x => d_sq K n x)

def Bnd (K : CC) (n : ℕ) : Submodule ℤ (Z K (n+1)) :=
  LinearMap.range (intoZ K n)

abbrev H (K : CC) (n : ℕ) := Z K (n+1) ⧸ Bnd K n

local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

theorem bnd_iff (K : CC) (n : ℕ) (z : Z K (n+1)) :
    (Bnd K n).mkQ z = 0 ↔ IsBoundary K n z.val := by
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  constructor
  · rintro ⟨x,hx⟩
    exact ⟨x,congrArg Subtype.val hx⟩
  · rintro ⟨x,hx⟩
    exact ⟨x,Subtype.ext hx⟩

variable {A B C : CC} (f : A ⟶ B) (g : B ⟶ C)
  (hf : ∀ n, Function.Injective (f.f n))
  (hg : ∀ n, Function.Surjective (g.f n))
  (he : ∀ n (b : B.X n), g.f n b = 0 ↔ ∃ a : A.X n, f.f n a = b)

/-- A chosen connecting cocycle for a given cycle; its quotient class
is independent of that choice by the already qualified theorem. -/
def picked (n : ℕ) (z : Z C n) : Z A (n+1) :=
  let a := Classical.choose (connect_exists f g hg he n z.val z.property)
  ⟨a,connect_cocycle f g hf n z.val a
    (Classical.choose_spec (connect_exists f g hg he n z.val z.property))⟩

theorem picked_spec (n : ℕ) (z : Z C n) :
    Connect f g n z.val (picked f g hf hg he n z).val :=
  Classical.choose_spec (connect_exists f g hg he n z.val z.property)

theorem picked_eq_class (n : ℕ) (z : Z C (n+1)) (a : Z A (n+2))
    (ha : Connect f g (n+1) z.val a.val) :
    (Bnd A (n+1)).mkQ (picked f g hf hg he (n+1) z) =
      (Bnd A (n+1)).mkQ a := by
  apply sub_eq_zero.mp
  rw [← map_sub]
  apply (bnd_iff A (n+1) _).mpr
  exact connect_difference_boundary f g hf he (n+1) z.val _
    a.val (picked_spec f g hf hg he (n+1) z) ha

def toClass (n : ℕ) (z : Z C (n+1)) : H A (n+1) :=
  (Bnd A (n+1)).mkQ (picked f g hf hg he (n+1) z)

theorem toClass_add (n : ℕ) (z w : Z C (n+1)) :
    toClass f g hf hg he n (z+w) =
      toClass f g hf hg he n z + toClass f g hf hg he n w := by
  unfold toClass
  rw [← map_add]
  apply picked_eq_class
  exact connect_add f g (n+1) z.val w.val _ _
    (picked_spec f g hf hg he (n+1) z) (picked_spec f g hf hg he (n+1) w)

theorem toClass_boundary (n : ℕ) (x : C.X n) :
    toClass f g hf hg he n (intoZ C n x) = 0 := by
  unfold toClass
  have hz : Connect f g (n+1) (0 : C.X (n+1)) (0 : A.X (n+2)) :=
    ⟨0,map_zero _,by rw [map_zero,map_zero]⟩
  have h := connect_adjust_boundary f g hg n 0 0 x hz
  rw [zero_add] at h
  have h' : Connect f g (n+1) (intoZ C n x).val (0 : Z A (n+2)).val := h
  rw [picked_eq_class f g hf hg he n (intoZ C n x) 0 h',map_zero]

theorem toClass_zero (n : ℕ) : toClass f g hf hg he n 0 = 0 := by
  have h : (intoZ C n) 0 = 0 := map_zero _
  simpa only [h] using toClass_boundary f g hf hg he n 0

def linearToClass (n : ℕ) : Z C (n+1) →ₗ[ℤ] H A (n+1) := by
  let q : Z C (n+1) →+ H A (n+1) :=
    {toFun := toClass f g hf hg he n
     map_zero' := toClass_zero f g hf hg he n
     map_add' := toClass_add f g hf hg he n}
  exact {
    toFun := q
    map_add' := q.map_add
    map_smul' := by
      intro r x
      change q ((Z C (n+1)).module.smul r x) =
        (Submodule.Quotient.module (Bnd A (n+1))).smul r (q x)
      exact (congrArg q (int_smul_eq_zsmul (Z C (n+1)).module r x)).trans
        ((q.map_zsmul r x).trans
          (int_smul_eq_zsmul (Submodule.Quotient.module (Bnd A (n+1))) r (q x)).symm) }

def connecting (n : ℕ) : H C n →ₗ[ℤ] H A (n+1) :=
  (Bnd C n).liftQ (linearToClass f g hf hg he n) (by
    rintro z ⟨x,rfl⟩
    exact toClass_boundary f g hf hg he n x)

theorem connecting_spec (n : ℕ) (z : Z C (n+1)) (a : Z A (n+2))
    (ha : Connect f g (n+1) z.val a.val) :
    connecting f g hf hg he n ((Bnd C n).mkQ z) = (Bnd A (n+1)).mkQ a :=
  picked_eq_class f g hf hg he n z a ha

/-- Exactness at the domain of the actual connecting homomorphism. -/
theorem connecting_zero_iff (n : ℕ) (z : Z C (n+1)) :
    connecting f g hf hg he n ((Bnd C n).mkQ z) = 0 ↔
      ∃ b : B.X (n+1), IsCycle B (n+1) b ∧ g.f (n+1) b = z.val := by
  let a := picked f g hf hg he (n+1) z
  have ha := picked_spec f g hf hg he (n+1) z
  rw [connecting_spec f g hf hg he n z a ha,bnd_iff]
  exact exact_C f g hf he (n+1) z.val a.val ha

variable (X : TopCat.{0}) (U V : Set X)
def supportedConnecting (n : ℕ) :
    H (SC X U V) n →ₗ[ℤ] H (SA X U V) (n+1) :=
  connecting (sf X U V) (sg X U V) (dual_right_injective X U V)
    (dual_left_surjective X U V) (dual_exact_at X U V) n

#print axioms bnd_iff
#print axioms picked_spec
#print axioms picked_eq_class
#print axioms toClass_add
#print axioms toClass_boundary
#print axioms connecting
#print axioms connecting_spec
#print axioms connecting_zero_iff
#print axioms supportedConnecting
end WST.Hodge.SupportConnectingQuotient
