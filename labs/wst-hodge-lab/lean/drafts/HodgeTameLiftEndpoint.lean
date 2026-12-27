import HodgeCoordinateCertificateEndpoint
import Mathlib.Tactic.Abel

/-! UNQUALIFIED DRAFT. Separate arithmetic endpoint for the tame rank
method: once modular lifting has been supplied, no square global
minor, determinant, quotient finiteness or scalar-extension rank
proof is needed for the 2/3-primary annihilator closure. -/
namespace WST.Hodge.TameLiftEndpoint
open scoped BigOperators
open WST.Hodge.DeterminantAnnihilator
open WST.Hodge.CoordinateLattice
open WST.Hodge.CoordinateChowAssembly
open WST.Hodge.CoordinateCertificateEndpoint

variable {A : Type*} [AddCommGroup A]

def LiftsMod (L : AddSubgroup A) (p : ℤ) : Prop :=
  ∀ x : A, ∃ y : A, x - p • y ∈ L

theorem lift_pow (L : AddSubgroup A) (p : ℤ) (h : LiftsMod L p) :
    ∀ n : Nat, ∀ x : A, ∃ y : A, x - p^n • y ∈ L := by
  intro n
  induction n with
  | zero =>
    intro x
    exact ⟨x, by simp⟩
  | succ n ih =>
    intro x
    obtain ⟨y, hy⟩ := ih x
    obtain ⟨z, hz⟩ := h y
    refine ⟨z, ?_⟩
    have hh := L.add_mem hy (L.zsmul_mem hz (p^n))
    have he : (x - p^n • y) + p^n • (y - p • z) =
        x - p^(n+1) • z := by
      rw [smul_sub, pow_succ, mul_smul]
      abel
    rwa [he] at hh

theorem close_from_lifts (L : AddSubgroup A) (p q : ℤ) (a b : Nat)
    (hp : LiftsMod L p) (hq : LiftsMod L q)
    (kill : Annihilates L (p^a*q^b)) : L = ⊤ := by
  apply top_unique
  intro x _
  obtain ⟨y, hy⟩ := lift_pow L p hp a x
  obtain ⟨z, hz⟩ := lift_pow L q hq b y
  have hh := L.add_mem hy (L.zsmul_mem hz (p^a))
  have he : (x - p^a • y) + p^a • (y - q^b • z) =
      x - (p^a*q^b) • z := by
    rw [smul_sub, mul_smul]
    abel
  rw [he] at hh
  have hx := L.add_mem hh (kill z)
  convert hx using 1 <;> abel

theorem sextic_close_from_lifts (L : AddSubgroup A)
    (h2 : LiftsMod L 2) (h3 : LiftsMod L 3)
    (kill : Annihilates L 20155392) : L = ⊤ := by
  have hnumeric : (2:ℤ)^10*3^9 = 20155392 := by decide
  exact close_from_lifts L 2 3 10 9 h2 h3 (by simpa only [hnumeric] using kill)

theorem tame_chow_surjective {C : Type*} [AddCommGroup C]
    (R : AddSubgroup C) (cl : C →+ A) (relations : R ≤ cl.ker)
    (h2 : LiftsMod cl.range 2) (h3 : LiftsMod cl.range 3)
    (kill : Annihilates cl.range 20155392) :
    Function.Surjective (QuotientAddGroup.lift R cl relations) := by
  have hr := sextic_close_from_lifts cl.range h2 h3 kill
  intro x
  have hx : x ∈ cl.range := by rw [hr]; exact AddSubgroup.mem_top x
  obtain ⟨c,hc⟩ := hx
  exact ⟨QuotientAddGroup.mk c, hc⟩

variable {G Z D T : Type*} [Fintype G] [Fintype T]


-- Coordinatewise divisibility lifts to divisibility in the saturated
-- integral Hodge subgroup, with no appeal to an integral basis theorem.
theorem coordinateLift_of_match (H : Submodule ℚ (Option G → ℚ))
    (w : Z → IntegralHodge H) (p : ℤ) (hp : p ≠ 0)
    (cover : ∀ a : IntegralHodge H, ∃ c : FreeAbelianGroup Z,
      ∀ j : Option G, ∃ k : ℤ, a.val j - (cycleClass H w c).val j = p*k) :
    LiftsMod (cycleClass H w).range p := by
  classical
  intro a
  obtain ⟨c,hc⟩ := cover a
  let z : Option G → ℤ := fun j => Classical.choose (hc j)
  have hz : p • z = a.val - (cycleClass H w c).val := by
    funext j
    change p * z j = a.val j - (cycleClass H w c).val j
    exact (Classical.choose_spec (hc j)).symm
  have hmem : p • z ∈ IntegralHodge H := by
    rw [hz]
    exact (IntegralHodge H).sub_mem a.property (cycleClass H w c).property
  let b : IntegralHodge H := ⟨z, integralHodge_saturated H z p hp hmem⟩
  refine ⟨b,c,?_⟩
  apply Subtype.ext
  funext j
  change (cycleClass H w c).val j = a.val j - p * z j
  have hj := congrFun hz j
  change p * z j = a.val j - (cycleClass H w c).val j at hj
  omega

-- The same qualified Fourier annihilator and Chow quotient are reused.
-- The two square-minor premises are replaced by modular lifting (the
-- actual rank/dimension/source-binding argument must establish these).
theorem tameCoordinateChowSurjective
    (H : Submodule ℚ (Option G → ℚ))
    (w : Z → IntegralHodge H) (rel : D → FreeAbelianGroup Z)
    (vanish : ∀ d, cycleClass H w (rel d) = 0)
    (h2 : LiftsMod (cycleClass H w).range 2)
    (h3 : LiftsMod (cycleClass H w).range 3)
    (hyper : FreeAbelianGroup Z)
    (hyperPrim : ∀ g : G, (cycleClass H w hyper).val (some g) = 0)
    (hyperPlane : (cycleClass H w hyper).val none = 1)
    (z : T → FreeAbelianGroup Z)
    (q : IntegralHodge H → T → ℤ × ℤ)
    (imag : IntegralHodge H → G → ℤ)
    (identity : ∀ (a : IntegralHodge H) (g : G),
      (∑ t, WST.Hodge.FourierPairCoordinates.pairMul (q a t)
        ((cycleClass H w (z t)).val (some g), 0)) =
      (20155392 * a.val (some g), imag a g)) :
    Function.Surjective (coordinateChowClass H w rel vanish) := by
  exact tame_chow_surjective (rationalEquivalence rel) (cycleClass H w)
    (divisorRelations_le_kernel H w rel vanish) h2 h3
    (coordinateFourierAnnihilator H w hyper hyperPrim hyperPlane z q imag identity)

#print axioms lift_pow
#print axioms close_from_lifts
#print axioms sextic_close_from_lifts
#print axioms tame_chow_surjective
#print axioms coordinateLift_of_match
#print axioms tameCoordinateChowSurjective
end WST.Hodge.TameLiftEndpoint
