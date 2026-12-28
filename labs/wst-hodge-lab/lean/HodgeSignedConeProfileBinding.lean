import HodgeSignedConeSurfaceArithmetic
import HodgeConeFirstDifferenceLift
import HodgeSignedConeWordNormalization

/-! Minimal binding of the qualified signed 216-entry surface source to
the qualified first-difference lift and signed orbit-word normalization.
Only generic kernel theorems are specialized here; no dense literal
profile reduction is performed. The actual geometric residue/Pham/Betti
comparison, typed registry linkage, and projected-rank proof are separate. -/
namespace WST.Hodge.SignedConeProfileBinding

abbrev Label6 := Fin 6 → Fin 6

def coneProfile : Label6 → Int :=
  WST.Hodge.ConeFirstDifferenceLift.lift
    WST.Hodge.SignedConeSurfaceArithmetic.signedSurfaceAt

def coneWordProfile (w : List (Fin 10)) (g : Label6) : Int :=
  WST.Hodge.SignedConeWordNormalization.evalSigned coneProfile
    (WST.Hodge.SignedConeWordNormalization.runWord w g)

def coneNormalProfile (w : List (Fin 10)) (g : Label6) : Int :=
  WST.Hodge.SignedConeWordNormalization.evalSigned coneProfile
    (WST.Hodge.SignedConeWordNormalization.materialize
      (WST.Hodge.SignedConeWordNormalization.normalized w) g)

theorem concrete_first_difference (g : Label6) :
    coneProfile g =
      if WST.Hodge.ConeFirstDifferenceLift.pairDifference g = 0 then
        WST.Hodge.SignedConeSurfaceArithmetic.signedSurfaceAt
          (WST.Hodge.ConeFirstDifferenceLift.surfaceIndex g)
      else if WST.Hodge.ConeFirstDifferenceLift.pairDifference g = 5 then
        -WST.Hodge.SignedConeSurfaceArithmetic.signedSurfaceAt
          (WST.Hodge.ConeFirstDifferenceLift.surfaceIndex g)
      else 0 :=
  WST.Hodge.ConeFirstDifferenceLift.first_difference
    WST.Hodge.SignedConeSurfaceArithmetic.signedSurfaceAt g

theorem concrete_word_eq (w : List (Fin 10)) (g : Label6) :
    coneNormalProfile w g = coneWordProfile w g :=
  WST.Hodge.SignedConeWordNormalization.evaluate_normalized coneProfile w g

#print axioms coneProfile
#print axioms coneWordProfile
#print axioms coneNormalProfile
#print axioms concrete_first_difference
#print axioms concrete_word_eq
end WST.Hodge.SignedConeProfileBinding
