import Mathlib.AlgebraicGeometry.OpenImmersion
import Mathlib.RingTheory.Localization.Away.Basic

/-! Identify the affine overlap of a chart with the actual principal
basic open, using the away-localization, rather than a formal Laurent
quotient alone. The chart-inversion identification and full GlueData
remain separate. -/
namespace WST.Hodge.AffineOverlapOpens
open CategoryTheory AlgebraicGeometry
universe u

variable {R : Type u} [CommRing R]

noncomputable def overlapMap (f : R) :=
  Scheme.Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away f)))

theorem overlap_open (f : R) : IsOpenImmersion (overlapMap f) := by
  unfold overlapMap
  infer_instance

theorem overlap_basicOpen (f : R) :
    (overlapMap f).opensRange = PrimeSpectrum.basicOpen f := by
  unfold overlapMap
  exact Scheme.Hom.opensRange_localizationAway (R := CommRingCat.of R) f

#print axioms overlapMap
#print axioms overlap_open
#print axioms overlap_basicOpen
end WST.Hodge.AffineOverlapOpens
