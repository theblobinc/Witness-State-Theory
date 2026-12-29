import HodgeAllSourceNorms
import HodgeTameSourceQueryIndex
/-! Connect the total typed integer source evaluator to the exact
five-digit source-query grid. Homogeneous coordinate five is zero
in the published full source rows; arbitrary labels rebase without
changing sourceAt. The supplied matrix function is now instantiated
by primitiveAt, and signedInput list getters are specialized exactly.
No DFT computation, literal projection/rank or geometric identification. -/
namespace WST.Hodge.TypedSourceQueryBinding
open WST.Hodge.IntegerProfileTransport (Label6)
open WST.Hodge.ConeFirstDifferenceLift (rebase rebase_fixed)
open WST.Hodge.AllSourceNorms (all_rebase full_source_rebase)
open WST.Hodge.TypedSourceEvaluation (primitiveAt sourceAt)
open WST.Hodge.TameSourceQueryIndex
open WST.Hodge.TameManifestSelectors
open HodgeTameCanonicalCRT (crt4 crt3)
set_option maxRecDepth 12000
set_option maxHeartbeats 5000000

def labelOfDigits (d : Digits 6) : Label6 :=
  fun i => if i=0 then d.d0 else if i=1 then d.d1 else if i=2 then d.d2
    else if i=3 then d.d3 else if i=4 then d.d4 else 0

def digitsOfLabel (g : Label6) : Digits 6 := ⟨g 0,g 1,g 2,g 3,g 4⟩

theorem digit_label_roundtrip (d : Digits 6) : digitsOfLabel (labelOfDigits d) = d := by
  cases d
  rfl

theorem label_digit_roundtrip (g : Label6) (h : g 5=0) :
    labelOfDigits (digitsOfLabel g) = g := by
  funext i
  have hc : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by revert i; decide
  rcases hc with e|e|e|e|e|e <;> subst i <;> simp [labelOfDigits,digitsOfLabel,h]

theorem label_fifth_zero (d : Digits 6) : labelOfDigits d 5=0 := rfl

def decodeLabel (q : Fin 7776) : Label6 := labelOfDigits (decode6 q)

def encodeLabel (g : Label6) : Fin 7776 := encode6 (digitsOfLabel (rebase g))

theorem decode_encode_label (g : Label6) : decodeLabel (encodeLabel g)=rebase g := by
  unfold decodeLabel encodeLabel
  rw [decode_encode6]
  exact label_digit_roundtrip _ (rebase_fixed g)

theorem fixed_rebase (g : Label6) (h : g 5=0) : rebase g=g := by
  funext i
  have hz : ∀ t : Fin 6, WST.Hodge.ConeFirstDifferenceLift.minus t 0=t := by decide
  change WST.Hodge.ConeFirstDifferenceLift.minus (g i) (g 5)=g i
  rw [h,hz]

theorem encode_decode_label (q : Fin 7776) : encodeLabel (decodeLabel q)=q := by
  unfold encodeLabel decodeLabel
  rw [fixed_rebase _ (label_fifth_zero _),digit_label_roundtrip,encode_decode6]

noncomputable def modelSource (i : Fin 2293) (q : Fin 7776) : Int :=
  primitiveAt i (decodeLabel q)

noncomputable def modelPair (i : Fin 2293) (q : Fin 7776) : Int × Int :=
  sourceAt i (decodeLabel q)

theorem modelPair_primitive (i : Fin 2293) (q : Fin 7776) :
    (modelPair i q).1=modelSource i q := rfl

theorem modelSource_all_labels (i : Fin 2293) (g : Label6) :
    modelSource i (encodeLabel g)=primitiveAt i g := by
  unfold modelSource
  rw [decode_encode_label,all_rebase]

theorem modelPair_all_labels (i : Fin 2293) (g : Label6) :
    modelPair i (encodeLabel g)=sourceAt i g := by
  unfold modelPair
  rw [decode_encode_label,full_source_rebase]

theorem modelSource_digits (i : Fin 2293) (d : Digits 6) :
    modelSource i (encode6 d)=primitiveAt i (labelOfDigits d) := by
  unfold modelSource decodeLabel
  rw [decode_encode6]

theorem model_input2_get (b : Fin 122) (i j : Fin (block2 b).rank) (t : Digits 3) :
    (signedInput2 modelSource b i j).get
      (Fin.cast (signedInput2_length modelSource b i j).symm (encode3 t)) =
      primitiveAt (row2 b i) (labelOfDigits (zipDigits crt4 (decode2 (wild2 b j)) t)) := by
  rw [signedInput2_get]
  exact modelSource_digits _ _

theorem model_input3_get (b : Fin 32) (i j : Fin (block3 b).rank) (t : Digits 2) :
    (signedInput3 modelSource b i j).get
      (Fin.cast (signedInput3_length modelSource b i j).symm (encode2 t)) =
      primitiveAt (row3 b i) (labelOfDigits (zipDigits crt3 (decode3 (wild3 b j)) t)) := by
  rw [signedInput3_get]
  exact modelSource_digits _ _

#print axioms digit_label_roundtrip
#print axioms label_digit_roundtrip
#print axioms label_fifth_zero
#print axioms decode_encode_label
#print axioms fixed_rebase
#print axioms encode_decode_label
#print axioms modelPair_primitive
#print axioms modelSource_all_labels
#print axioms modelPair_all_labels
#print axioms modelSource_digits
#print axioms model_input2_get
#print axioms model_input3_get
end WST.Hodge.TypedSourceQueryBinding
