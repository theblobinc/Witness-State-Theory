import HodgeConeSixCoordinateNorms
import HodgeTypedSourceEvaluation
/-! Transport of integer cone profile norm relations along arbitrary
signed orbit words, via a genuine finite coordinate equivalence for
the normalized order. The literal 45 selected cone rows inherit both
axis cancellation and common-shift invariance in primitiveAt.
Actual geometric Pham comparison and field rank remain separate. -/
namespace WST.Hodge.ConeWordNorms
open WST.Hodge.IntegerProfileTransport (Label6 AxisNorm CommonInvariant affine affine_norm affine_common scale_norm scale_common)
open WST.Hodge.SignedConeWordNormalization (Normal initial normStep swapIndex normalized materialize evalSigned)
open WST.Hodge.SignedConeProfileBinding (coneProfile coneNormalProfile coneWordProfile concrete_word_eq)
open WST.Hodge.ConeSixCoordinateNorms (cone_norm cone_common)
open WST.Hodge.SignedConeRegistryBinding (coneRowIndex literalWordAt)
open WST.Hodge.TypedSourceEvaluation (primitiveAt cone_source)
set_option maxRecDepth 12000
set_option maxHeartbeats 5000000

theorem swap_involution : ∀ j : Fin 10, ∀ i : Fin 6,
    swapIndex j (swapIndex j i) = i := by decide

def swapEquiv (j : Fin 10) : Fin 6 ≃ Fin 6 :=
  ⟨swapIndex j,swapIndex j,swap_involution j,swap_involution j⟩

def HasEquiv (n : Normal) : Prop :=
  ∃ e : Fin 6 ≃ Fin 6, ∀ i, e i=n.order i

theorem initial_equiv : HasEquiv initial := ⟨Equiv.refl _,fun _ => rfl⟩

theorem step_equiv (n : Normal) (j : Fin 10) (h : HasEquiv n) :
    HasEquiv (normStep n j) := by
  obtain ⟨e,he⟩ := h
  by_cases hj : j.val < 5
  · refine ⟨e,?_⟩
    intro i
    simpa [normStep,hj] using he i
  · refine ⟨(swapEquiv j).trans e,?_⟩
    intro i
    simpa [normStep,hj,swapEquiv] using he (swapIndex j i)

theorem fold_equiv (w : List (Fin 10)) (n : Normal) (h : HasEquiv n) :
    HasEquiv (w.foldl normStep n) := by
  induction w generalizing n with
  | nil => exact h
  | cons j w ih =>
    exact ih _ (step_equiv n j h)

theorem normalized_equiv (w : List (Fin 10)) : HasEquiv (normalized w) :=
  fold_equiv _ _ initial_equiv

def wordSign (n : Normal) : Int := if n.negative then -1 else 1

theorem materialize_affine (n : Normal) (e : Fin 6 ≃ Fin 6)
    (he : ∀ i, e i=n.order i) (g : Label6) :
    materialize n g = (affine e n.phase g,n.negative) := by
  apply Prod.ext
  · funext i
    change WST.Hodge.SignedConeWordNormalization.plus (g (n.order i)) (n.phase i) =
      WST.Hodge.ConeFirstDifferenceLift.plus (g (e i)) (n.phase i)
    rw [he i]
    rfl
  · rfl

theorem normal_affine (n : Normal) (e : Fin 6 ≃ Fin 6)
    (he : ∀ i, e i=n.order i) :
    (fun g => evalSigned coneProfile (materialize n g)) =
      (fun g => wordSign n * coneProfile (affine e n.phase g)) := by
  funext g
  rw [materialize_affine n e he g]
  cases hb : n.negative <;> simp [evalSigned,wordSign,hb]

theorem normal_norm (w : List (Fin 10)) : AxisNorm (coneNormalProfile w) := by
  obtain ⟨e,he⟩ := normalized_equiv w
  unfold coneNormalProfile
  rw [normal_affine _ e he]
  exact scale_norm _ (affine_norm _ cone_norm e (normalized w).phase) _

theorem normal_common (w : List (Fin 10)) : CommonInvariant (coneNormalProfile w) := by
  obtain ⟨e,he⟩ := normalized_equiv w
  unfold coneNormalProfile
  rw [normal_affine _ e he]
  exact scale_common _ (affine_common _ cone_common e (normalized w).phase) _

theorem word_norm (w : List (Fin 10)) : AxisNorm (coneWordProfile w) := by
  rw [← funext (concrete_word_eq w)]
  exact normal_norm w

theorem word_common (w : List (Fin 10)) : CommonInvariant (coneWordProfile w) := by
  rw [← funext (concrete_word_eq w)]
  exact normal_common w

theorem physical_cone_norms (j : Fin 45) :
    AxisNorm (primitiveAt (coneRowIndex j)) ∧ CommonInvariant (primitiveAt (coneRowIndex j)) := by
  rw [funext (cone_source j)]
  exact ⟨normal_norm _,normal_common _⟩

#print axioms swap_involution
#print axioms initial_equiv
#print axioms step_equiv
#print axioms fold_equiv
#print axioms normalized_equiv
#print axioms materialize_affine
#print axioms normal_affine
#print axioms normal_norm
#print axioms normal_common
#print axioms word_norm
#print axioms word_common
#print axioms physical_cone_norms
end WST.Hodge.ConeWordNorms
