import HodgeTameSourceDescriptorRegistry
import HodgeSignedConeProfileBinding

/-! Exact 45 cone orbit words now connected to the typed 2293-row
registry and the qualified signed cone integer profile. The physical
registry order is 2248..2292 (zero-based); words, signs and normal-form
profiles are from the prior qualified modules. No dense profile replay,
actual geometric residue/Pham/Betti comparison, field projection or
projected rank asserted. -/
namespace WST.Hodge.SignedConeRegistryBinding
open WST.Hodge.TameSourceDescriptorRegistry
open WST.Hodge.TameManifestSelectors
open WST.Hodge.SignedConeWordNormalization
open WST.Hodge.SignedConeProfileBinding
set_option maxRecDepth 15000
set_option maxHeartbeats 8000000

def coneRowIndex (i : Fin 45) : Fin 2293 := ⟨2248+i.val,by omega⟩

def registryWordNatAt (i : Fin 45) : List Nat :=
  coneWords.get ⟨i.val,by rw [coneWords_len]; exact i.isLt⟩

def registryWordAt (i : Fin 45) : List (Fin 10) :=
  let k : Fin coneWords.length := ⟨i.val,by rw [coneWords_len]; exact i.isLt⟩
  typedWord (coneWords.get k) (validWordAt coneWords coneWords_valid k)

def literalWordAt (i : Fin 45) : List (Fin 10) :=
  literalWords.get ⟨i.val,by rw [literal_count]; exact i.isLt⟩

theorem raw_words_exact :
    coneWords = literalWords.map (fun w => w.map Fin.val) := by decide

theorem typed_words_exact : ∀ i : Fin 45, registryWordAt i = literalWordAt i := by decide

#print axioms raw_words_exact
#print axioms typed_words_exact

theorem raw_row_cone (i : Fin 45) :
    rawRow (coneRowIndex i) = .cone (registryWordNatAt i) := by
  have h1 : ¬ (coneRowIndex i).val < 1751 := by
    change ¬ 2248 + i.val < 1751
    omega
  have h2 : ¬ (coneRowIndex i).val = 1751 := by
    change ¬ 2248 + i.val = 1751
    omega
  have h3 : ¬ (coneRowIndex i).val < 2248 := by
    change ¬ 2248 + i.val < 2248
    omega
  simp only [rawRow,h1,h2,h3,dite_false,registryWordNatAt]
  apply congrArg RawDescriptor.cone
  apply congrArg (fun k : Fin coneWords.length => coneWords.get k)
  apply Fin.ext
  change (2248+i.val)-2248 = i.val
  omega

theorem typed_descriptor_cone (r : RawDescriptor) (h : ValidRaw r)
    (w : List Nat) (hr : r = .cone w) (hw : ValidWord w) :
    typedDescriptor r h = .cone (typedWord w hw) := by
  subst r
  rfl

theorem typed_row_cone (i : Fin 45) :
    typedRow (coneRowIndex i) = .cone (registryWordAt i) := by
  unfold typedRow registryWordAt
  exact typed_descriptor_cone _ _ _ (raw_row_cone i) _

theorem typed_row_literal (i : Fin 45) :
    typedRow (coneRowIndex i) = .cone (literalWordAt i) := by
  rw [typed_row_cone,typed_words_exact]

theorem typed_row_profile (i : Fin 45) (g : Fin 6 → Fin 6) :
    ∃ w : List (Fin 10), typedRow (coneRowIndex i) = .cone w ∧
      coneNormalProfile (literalWordAt i) g = coneWordProfile w g :=
  ⟨literalWordAt i,typed_row_literal i,concrete_word_eq _ _⟩

theorem selected2_cone_literal (b : Fin 122) (j : Fin (block2 b).rank)
    (h : 2248 ≤ (row2 b j).val) :
    ∃ i : Fin 45, coneRowIndex i = row2 b j ∧
      selectedDescriptor2 b j = .cone (literalWordAt i) := by
  let i : Fin 45 := ⟨(row2 b j).val-2248,by have h' := (row2 b j).isLt; omega⟩
  have e : coneRowIndex i = row2 b j := by
    apply Fin.ext
    change 2248 + ((row2 b j).val-2248) = (row2 b j).val
    omega
  exact ⟨i,e,by unfold selectedDescriptor2; rw [← e,typed_row_literal]⟩

theorem selected3_cone_literal (b : Fin 32) (j : Fin (block3 b).rank)
    (h : 2248 ≤ (row3 b j).val) :
    ∃ i : Fin 45, coneRowIndex i = row3 b j ∧
      selectedDescriptor3 b j = .cone (literalWordAt i) := by
  let i : Fin 45 := ⟨(row3 b j).val-2248,by have h' := (row3 b j).isLt; omega⟩
  have e : coneRowIndex i = row3 b j := by
    apply Fin.ext
    change 2248 + ((row3 b j).val-2248) = (row3 b j).val
    omega
  exact ⟨i,e,by unfold selectedDescriptor3; rw [← e,typed_row_literal]⟩

#print axioms raw_row_cone
#print axioms typed_descriptor_cone
#print axioms typed_row_cone
#print axioms typed_row_literal
#print axioms typed_row_profile
#print axioms selected2_cone_literal
#print axioms selected3_cone_literal
end WST.Hodge.SignedConeRegistryBinding
