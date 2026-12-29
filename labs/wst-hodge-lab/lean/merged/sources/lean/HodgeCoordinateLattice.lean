import HodgeDeterminantAnnihilator
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
Coordinate bridge for the integral Hodge lattice.  The rational Hodge
subspace H must still be identified geometrically with the Hodge locus
in the integral Betti coordinate system.  No geometric theorem is claimed.
-/
namespace WST.Hodge.CoordinateLattice

open scoped BigOperators
open WST.Hodge.DeterminantAnnihilator

variable {J I : Type*} [Fintype J] [Fintype I] [DecidableEq I]

-- Integral period vectors embed into rational period vectors, canonically.
def coordCast (J : Type*) : (J → ℤ) →+ (J → ℚ) where
  toFun x j := x j
  map_zero' := by funext j; simp
  map_add' x y := by funext j; simp

theorem coordCast_injective : Function.Injective (coordCast J) := by
  intro x y h
  funext j
  have h' : (x j : ℚ) = (y j : ℚ) := congrFun h j
  exact_mod_cast h'

-- The subgroup of integral vectors whose rationalizations lie in H.
-- The integral lattice is a derived object, not a separately supplied A.
def IntegralHodge (H : Submodule ℚ (J → ℚ)) : AddSubgroup (J → ℤ) :=
  H.toAddSubgroup.comap (coordCast J)

def rationalize (H : Submodule ℚ (J → ℚ)) : IntegralHodge H →+ H where
  toFun x := ⟨coordCast J x, x.property⟩
  map_zero' := by apply Subtype.ext; exact (coordCast J).map_zero
  map_add' x y := by apply Subtype.ext; exact (coordCast J).map_add x y

theorem rationalize_injective (H : Submodule ℚ (J → ℚ)) :
    Function.Injective (rationalize H) := by
  intro x y h
  apply Subtype.ext
  exact coordCast_injective (congrArg Subtype.val h)

-- No torsion or rational denominator may enter a true integral Hodge lattice.
theorem integralHodge_saturated (H : Submodule ℚ (J → ℚ))
    (x : J → ℤ) (m : ℤ) (hm : m ≠ 0)
    (hx : m • x ∈ IntegralHodge H) : x ∈ IntegralHodge H := by
  change coordCast J (m • x) ∈ H at hx
  change coordCast J x ∈ H
  have hq : (m : ℚ) • coordCast J x ∈ H := by
    convert hx using 1
    funext j
    simp [coordCast, Pi.smul_apply, zsmul_eq_mul, Int.cast_mul]
  have hmQ : (m : ℚ) ≠ 0 := by exact_mod_cast hm
  have h := H.smul_mem (m : ℚ)⁻¹ hq
  rwa [smul_smul, inv_mul_cancel₀ hmQ, one_smul] at h

-- The selected coordinates are literally restrictions of the Betti vectors.
def selectedZ (H : Submodule ℚ (J → ℚ)) (pick : I → J) :
    IntegralHodge H →+ (I → ℤ) where
  toFun x i := x.val (pick i)
  map_zero' := by funext i; rfl
  map_add' x y := by funext i; rfl

def selectedQ (H : Submodule ℚ (J → ℚ)) (pick : I → J) :
    H →ₗ[ℚ] (I → ℚ) where
  toFun x i := x.val (pick i)
  map_add' x y := by funext i; rfl
  map_smul' c x := by funext i; rfl

theorem selected_commutes (H : Submodule ℚ (J → ℚ)) (pick : I → J)
    (x : IntegralHodge H) (i : I) :
    selectedQ H pick (rationalize H x) i = (selectedZ H pick x i : ℚ) :=
  rfl

-- If z gives actual integral cycle classes, its rows are literally
-- their selected Betti entries, with no arbitrary matrix/map premise.
def coordinateMinor (H : Submodule ℚ (J → ℚ)) (pick : I → J)
    (z : I → IntegralHodge H) : Matrix I I ℤ :=
  fun j i => selectedZ H pick (z j) i

noncomputable def qCombination (H : Submodule ℚ (J → ℚ))
    (z : I → IntegralHodge H) : (I → ℚ) →ₗ[ℚ] H where
  toFun c := ∑ j, c j • rationalize H (z j)
  map_add' c d := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' c d := by simp [Pi.smul_apply, smul_smul, Finset.smul_sum]

theorem selected_qCombination (H : Submodule ℚ (J → ℚ)) (pick : I → J)
    (z : I → IntegralHodge H) (c : I → ℚ) :
    selectedQ H pick (qCombination H z c) =
      ((Int.castRingHom ℚ).mapMatrix (coordinateMinor H pick z)).transpose.mulVec c := by
  funext i
  change selectedQ H pick (∑ j, c j • rationalize H (z j)) i =
      ∑ j, (selectedZ H pick (z j) i : ℚ) * c j
  rw [map_sum]
  simp [map_smul, selected_commutes, mul_comm]

-- The determinant of the signed integer minor controls rational coordinates.
-- Only the upper bound on dim H is needed (the minor implies the lower bound).
theorem selectedQ_injective_of_det (H : Submodule ℚ (J → ℚ)) (pick : I → J)
    (z : I → IntegralHodge H) (dim : Module.finrank ℚ H ≤ Fintype.card I)
    (ndet : (coordinateMinor H pick z).det ≠ 0) :
    Function.Injective (selectedQ H pick) := by
  let M := ((Int.castRingHom ℚ).mapMatrix (coordinateMinor H pick z)).transpose
  have hM : M.det ≠ 0 := by
    change (((Int.castRingHom ℚ).mapMatrix (coordinateMinor H pick z)).transpose).det ≠ 0
    rw [Matrix.det_transpose, ← RingHom.map_det]
    intro h0
    apply ndet
    change ((coordinateMinor H pick z).det : ℚ) = 0 at h0
    exact_mod_cast h0
  have surj := rational_projection_surjective M (qCombination H z)
       (selectedQ H pick) (selected_qCombination H pick z) hM
  have hlo := LinearMap.finrank_le_finrank_of_surjective surj
  have hhi : Module.finrank ℚ H ≤ Module.finrank ℚ (I → ℚ) := by
    simpa using dim
  have heq := le_antisymm hhi hlo
  exact (LinearMap.injective_iff_surjective_of_finrank_eq_finrank heq).mpr surj

theorem selectedZ_injective_of_det (H : Submodule ℚ (J → ℚ)) (pick : I → J)
    (z : I → IntegralHodge H) (dim : Module.finrank ℚ H ≤ Fintype.card I)
    (ndet : (coordinateMinor H pick z).det ≠ 0) :
    Function.Injective (selectedZ H pick) :=
  integral_projection_injective (rationalize H) (rationalize_injective H)
    (selectedQ H pick) (selectedQ_injective_of_det H pick z dim ndet)
    (selectedZ H pick) (selected_commutes H pick)

#print axioms coordCast_injective
#print axioms rationalize_injective
#print axioms integralHodge_saturated
#print axioms selected_commutes
#print axioms selected_qCombination
#print axioms selectedQ_injective_of_det
#print axioms selectedZ_injective_of_det

end WST.Hodge.CoordinateLattice
