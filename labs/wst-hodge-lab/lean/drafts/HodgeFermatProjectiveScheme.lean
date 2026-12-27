import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Scheme
import Mathlib.AlgebraicGeometry.IdealSheaf.Subscheme
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Analysis.Complex.Basic

/-! The global reduced closed projective scheme cut out set-theoretically
by the Fermat sextic. This uses Mathlib's Proj and ideal-sheaf gluing, not
a supplied Scheme or chart cocycle. The equality with the scheme-theoretic
principal homogeneous ideal (reducedness), its analytic comparison,
smoothness, and the cone resolution remain distinct obligations. -/
namespace WST.Hodge.FermatProjectiveScheme
open CategoryTheory AlgebraicGeometry TopologicalSpace
open scoped BigOperators

attribute [local instance] MvPolynomial.gradedAlgebra

abbrev R := MvPolynomial (Fin 6) ℂ
abbrev grade := MvPolynomial.homogeneousSubmodule (Fin 6) ℂ

noncomputable def ambient : Scheme := AlgebraicGeometry.Proj grade

noncomputable def sextic : R := ∑ i : Fin 6, (MvPolynomial.X i) ^ 6

noncomputable def closedLocus : Closeds ambient :=
  ⟨ProjectiveSpectrum.zeroLocus grade {sextic},
    ProjectiveSpectrum.isClosed_zeroLocus grade {sextic}⟩

noncomputable def fermatIdealSheaf : ambient.IdealSheafData :=
  Scheme.IdealSheafData.vanishingIdeal closedLocus

noncomputable def fermatScheme : Scheme := fermatIdealSheaf.subscheme

noncomputable def inclusion : fermatScheme ⟶ ambient :=
  fermatIdealSheaf.subschemeι

theorem inclusion_range : Set.range inclusion = (closedLocus : Set ambient) := by
  rw [fermatIdealSheaf.range_subschemeι]
  simp [fermatIdealSheaf]

#print axioms ambient
#print axioms closedLocus
#print axioms fermatScheme
#print axioms inclusion_range
end WST.Hodge.FermatProjectiveScheme
