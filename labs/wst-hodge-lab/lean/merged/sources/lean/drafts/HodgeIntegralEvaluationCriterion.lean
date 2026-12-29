import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic.Abel

/-! A split differential gives the integral universal-coefficient evaluation
criterion directly, without assuming a perfect pairing or a chosen Hodge basis.
The construction is independent of the Fermat chain-complex implementation. -/
namespace WST.Hodge.IntegralEvaluationCriterion

variable {A B C : Type*} [AddCommGroup A] [Module ℤ A]
  [AddCommGroup B] [Module ℤ B] [AddCommGroup C] [Module ℤ C]

def cycleProjection (d : B →ₗ[ℤ] C) (s : C →ₗ[ℤ] B)
    (hs : ∀ x, d (s (d x)) = d x) : B →ₗ[ℤ] LinearMap.ker d where
  toFun x := ⟨x - s (d x), by
    apply LinearMap.mem_ker.mpr
    rw [map_sub, hs, sub_self]⟩
  map_add' x y := by
    apply Subtype.ext
    change x + y - s (d (x + y)) = (x - s (d x)) + (y - s (d y))
    simp only [map_add]
    abel
  map_smul' a x := by
    apply Subtype.ext
    change a • x - s (d (a • x)) = a • (x - s (d x))
    simp only [map_smul, smul_sub]

theorem projection_on_cycles (d : B →ₗ[ℤ] C) (s : C →ₗ[ℤ] B)
    (hs : ∀ x, d (s (d x)) = d x) (x : LinearMap.ker d) :
    cycleProjection d s hs x.val = x := by
  apply Subtype.ext
  change x.val - s (d x.val) = x.val
  rw [LinearMap.mem_ker.mp x.property, map_zero, sub_zero]

def boundaryInCycles (b : A →ₗ[ℤ] B) (d : B →ₗ[ℤ] C)
    (hdb : ∀ x, d (b x) = 0) : A →ₗ[ℤ] LinearMap.ker d where
  toFun x := ⟨b x, LinearMap.mem_ker.mpr (hdb x)⟩
  map_add' x y := Subtype.ext (map_add b x y)
  map_smul' a x := Subtype.ext (map_smul b a x)

abbrev middleHomology (b : A →ₗ[ℤ] B) (d : B →ₗ[ℤ] C)
    (hdb : ∀ x, d (b x) = 0) :=
  LinearMap.ker d ⧸ LinearMap.range (boundaryInCycles b d hdb)

-- Any integral homology functional extends to an integral cochain.
def extendFunctional (b : A →ₗ[ℤ] B) (d : B →ₗ[ℤ] C)
    (hdb : ∀ x, d (b x) = 0) (s : C →ₗ[ℤ] B)
    (hs : ∀ x, d (s (d x)) = d x)
    (f : middleHomology b d hdb →ₗ[ℤ] ℤ) : B →ₗ[ℤ] ℤ :=
  f.comp ((LinearMap.range (boundaryInCycles b d hdb)).mkQ.comp
    (cycleProjection d s hs))

theorem extension_on_cycles (b : A →ₗ[ℤ] B) (d : B →ₗ[ℤ] C)
    (hdb : ∀ x, d (b x) = 0) (s : C →ₗ[ℤ] B)
    (hs : ∀ x, d (s (d x)) = d x)
    (f : middleHomology b d hdb →ₗ[ℤ] ℤ) (x : LinearMap.ker d) :
    extendFunctional b d hdb s hs f x.val =
      f ((LinearMap.range (boundaryInCycles b d hdb)).mkQ x) := by
  change f ((LinearMap.range (boundaryInCycles b d hdb)).mkQ
    (cycleProjection d s hs x.val)) = _
  rw [projection_on_cycles]

theorem extension_cocycle (b : A →ₗ[ℤ] B) (d : B →ₗ[ℤ] C)
    (hdb : ∀ x, d (b x) = 0) (s : C →ₗ[ℤ] B)
    (hs : ∀ x, d (s (d x)) = d x)
    (f : middleHomology b d hdb →ₗ[ℤ] ℤ) (x : A) :
    extendFunctional b d hdb s hs f (b x) = 0 := by
  change extendFunctional b d hdb s hs f (boundaryInCycles b d hdb x).val = 0
  rw [extension_on_cycles]
  have hz : (LinearMap.range (boundaryInCycles b d hdb)).mkQ
      (boundaryInCycles b d hdb x) = 0 :=
    Submodule.Quotient.eq_zero_iff_mem.mpr ⟨x, rfl⟩
  rw [hz, map_zero]

-- A cochain vanishing on every middle cycle is a genuine coboundary.
theorem zero_on_cycles_is_coboundary (d : B →ₗ[ℤ] C)
    (s : C →ₗ[ℤ] B) (hs : ∀ x, d (s (d x)) = d x)
    (f : B →ₗ[ℤ] ℤ) (hf : ∀ x : LinearMap.ker d, f x.val = 0) :
    ∃ g : C →ₗ[ℤ] ℤ, f = g.comp d := by
  refine ⟨f.comp s, ?_⟩
  ext x
  have h := hf (cycleProjection d s hs x)
  change f (x - s (d x)) = 0 at h
  rw [map_sub, sub_eq_zero] at h
  exact h

#print axioms projection_on_cycles
#print axioms extension_on_cycles
#print axioms extension_cocycle
#print axioms zero_on_cycles_is_coboundary
end WST.Hodge.IntegralEvaluationCriterion
