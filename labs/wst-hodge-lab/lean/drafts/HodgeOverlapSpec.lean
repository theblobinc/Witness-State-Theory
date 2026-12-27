import HodgeOverlapCocycle
import Mathlib.AlgebraicGeometry.Scheme

/-! Contravariant affine Spec transition isomorphisms for the Laurent
quotient ring. This is the local scheme cocycle, not the global relative
projective bundle. Open-immersion/localization identification and actual
Scheme.GlueData are separate gates. -/
namespace WST.Hodge.OverlapSpec
open CategoryTheory AlgebraicGeometry WST.Hodge.OverlapCoordinateRing

universe u
variable (R : Type u) [CommRing R]

noncomputable abbrev overlapScheme : Scheme :=
  Scheme.Spec.obj (Opposite.op (CommRingCat.of (Q R)))

noncomputable def specEnd (f : Q R →+* Q R) :
    overlapScheme R ⟶ overlapScheme R :=
  Scheme.Spec.map (CommRingCat.ofHom f).op

theorem specEnd_id : specEnd R (RingHom.id (Q R)) = 𝟙 (overlapScheme R) := by
  change Scheme.Spec.map (𝟙 (Opposite.op (CommRingCat.of (Q R)))) = _
  simp

theorem specEnd_comp (f g : Q R →+* Q R) :
    specEnd R f ≫ specEnd R g = specEnd R (f.comp g) := by
  unfold specEnd
  rw [← Functor.map_comp]
  rfl

noncomputable def rescaleIso (a : Rˣ) : overlapScheme R ≅ overlapScheme R where
  hom := specEnd R (rescale R a)
  inv := specEnd R (rescale R a⁻¹)
  hom_inv_id := by rw [specEnd_comp,rescale_comp,mul_inv_cancel,rescale_one,specEnd_id]
  inv_hom_id := by rw [specEnd_comp,rescale_comp,inv_mul_cancel,rescale_one,specEnd_id]

noncomputable def chartInvertIso : overlapScheme R ≅ overlapScheme R where
  hom := specEnd R (chartInvert R)
  inv := specEnd R (chartInvert R)
  hom_inv_id := by rw [specEnd_comp,invert_squared,specEnd_id]
  inv_hom_id := by rw [specEnd_comp,invert_squared,specEnd_id]

theorem scheme_transition_cocycle (a b c : Rˣ) :
    (rescaleIso R (a*b⁻¹)).hom ≫ (rescaleIso R (b*c⁻¹)).hom =
    (rescaleIso R (a*c⁻¹)).hom := by
  change specEnd R (rescale R (a*b⁻¹)) ≫ specEnd R (rescale R (b*c⁻¹)) =
    specEnd R (rescale R (a*c⁻¹))
  rw [specEnd_comp,transition_cocycle]

#print axioms specEnd
#print axioms specEnd_id
#print axioms specEnd_comp
#print axioms rescaleIso
#print axioms chartInvertIso
#print axioms scheme_transition_cocycle
end WST.Hodge.OverlapSpec
