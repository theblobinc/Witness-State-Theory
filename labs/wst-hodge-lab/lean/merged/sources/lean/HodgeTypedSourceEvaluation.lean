import HodgeLinearSignedWordArithmetic
import HodgeNonlinearSeedRegistryBinding
import HodgeSignedConeRegistryBinding

/-! Total arithmetic source-evaluation model on the exact Fin2293
physical row registry: ordinary linear plane signed word, nonlinear
integer block-product source, explicit signed cone orbit word, or
primitive-zero ambient class. The independent full reference column is
reused exactly. Prior qualified source/ordinal/profiles are composed
without replaying dense matrices. Actual geometric signed evaluations,
Chow/Betti and field-projected input/rank binding remain separate. -/
namespace WST.Hodge.TypedSourceEvaluation
open WST.Hodge.TameSourceDescriptorRegistry
open WST.Hodge.LinearReferencePlaneArithmetic
  (legacyLinear linearSources linear_count edges referenceValueAt ambient_reference_value)
open WST.Hodge.LinearSignedWordArithmetic
  (rawSeedAt rawProfile chartProfile labels typed_profile_eq)
open WST.Hodge.ReferencePlaneArithmetic (expectedSeedAddresses)
open WST.Hodge.NonlinearSeedRegistryBinding
  (familyOf seedProfile family_nonlin basis_raw_at extra_raw_at raw_nonlin_address
    typed_descriptor_seed typed_seed_family nonlinear_row_count)
open WST.Hodge.NonlinearFamilyProfiles (Family)
open WST.Hodge.SignedConeProfileBinding (coneWordProfile coneNormalProfile concrete_word_eq)
open WST.Hodge.SignedConeRegistryBinding
  (coneRowIndex registryWordNatAt registryWordAt literalWordAt raw_row_cone typed_words_exact)
set_option maxRecDepth 16000
set_option maxHeartbeats 12000000
abbrev Label6 := Fin 6 → Fin 6

-- No missing/default row: the exact raw descriptor and its validity
-- proof determine which already qualified arithmetic profile is used.
noncomputable def primitiveFrom : (r : RawDescriptor) → ValidRaw r → Label6 → Int
  | .seed s,h,g =>
    match familyOf s.family with
    | none => rawProfile (edges s) (labels g)
    | some f => seedProfile (typedSeed s h) f g
  | .ambient,_,_ => 0
  | .cone w,h,g => coneWordProfile (typedWord w h) g

noncomputable def primitiveAt (i : Fin 2293) (g : Label6) : Int :=
  primitiveFrom (rawRow i) (rawRow_valid i) g

noncomputable def sourceAt (i : Fin 2293) (g : Label6) : Int × Int :=
  (primitiveAt i g,referenceValueAt i)

theorem reference_component (i : Fin 2293) (g : Label6) :
    (sourceAt i g).2 = referenceValueAt i := rfl

theorem family_none_iff (k : SeedFamily) : familyOf k = none ↔ k = .linear := by
  cases k <;> decide

theorem primitive_congr (r t : RawDescriptor) (h : ValidRaw r) (ht : ValidRaw t)
    (e : r = t) (g : Label6) :
    primitiveFrom r h g = primitiveFrom t ht g := by
  subst t
  rfl

theorem primitive_at_congr (i : Fin 2293) (r : RawDescriptor)
    (h : rawRow i = r) (v : ValidRaw r) (g : Label6) :
    primitiveAt i g = primitiveFrom r v g :=
  primitive_congr _ _ _ _ h g

theorem ambient_source (g : Label6) :
    sourceAt ⟨1751,by decide⟩ g = (0,1) := by
  have hr : rawRow ⟨1751,by decide⟩ = .ambient :=
    (rawRow_ambient_iff _).mpr rfl
  have hp : primitiveAt ⟨1751,by decide⟩ g = 0 :=
    primitive_at_congr _ _ hr True.intro g
  apply Prod.ext
  · exact hp
  · exact ambient_reference_value

#print axioms reference_component
#print axioms family_none_iff
#print axioms primitive_congr
#print axioms primitive_at_congr
#print axioms ambient_source

-- Preserve actual ordinary row ordinal using structural list induction.
theorem linear_mem_ordinal (n : Nat) (xs : List SeedRaw)
    (q : Nat × SeedRaw) (h : q ∈ legacyLinear n xs) :
    ∃ k : Fin xs.length, q.1 = n+k.val ∧ xs.get k = q.2 ∧ q.2.family = .linear := by
  induction xs generalizing n with
  | nil => simp [legacyLinear] at h
  | cons s xs ih =>
    by_cases hl : s.family = .linear
    · have hh : q = (n,s) ∨ q ∈ legacyLinear (n+1) xs := by
        simpa [legacyLinear,hl] using h
      rcases hh with hq|hh
      · subst q
        exact ⟨⟨0,by simp⟩,by simp,by rfl,hl⟩
      · obtain ⟨k,hk,hs,hfam⟩ := ih (n+1) hh
        refine ⟨⟨k.val+1,by simpa using Nat.succ_lt_succ k.isLt⟩,?_,?_,hfam⟩
        · change q.1 = n+(k.val+1)
          omega
        · simpa using hs
    · have hh : q ∈ legacyLinear (n+1) xs := by
        simpa [legacyLinear,hl] using h
      obtain ⟨k,hk,hs,hfam⟩ := ih (n+1) hh
      refine ⟨⟨k.val+1,by simpa using Nat.succ_lt_succ k.isLt⟩,?_,?_,hfam⟩
      · change q.1 = n+(k.val+1)
        omega
      · simpa using hs

theorem raw_linear_address (q : Nat × SeedRaw) (h : q ∈ linearSources) :
    ∃ i : Fin 2293, i.val = q.1 ∧ rawRow i = .seed q.2 ∧ q.2.family = .linear := by
  have hh : q ∈ legacyLinear 0 basisRows ∨ q ∈ legacyLinear 1752 extraRows := by
    simpa [linearSources] using h
  rcases hh with h|h
  · obtain ⟨k,hk,hs,hfam⟩ := linear_mem_ordinal 0 basisRows q h
    refine ⟨⟨k.val,by have hb : k.val < 1751 := lt_of_lt_of_eq k.isLt basisRows_len; omega⟩,
      ?_,(basis_raw_at k).trans (congrArg RawDescriptor.seed hs),hfam⟩
    change k.val=q.1
    omega
  · obtain ⟨k,hk,hs,hfam⟩ := linear_mem_ordinal 1752 extraRows q h
    refine ⟨⟨1752+k.val,by have he : k.val < 496 := lt_of_lt_of_eq k.isLt extraRows_len; omega⟩,
      ?_,(extra_raw_at k).trans (congrArg RawDescriptor.seed hs),hfam⟩
    change 1752+k.val=q.1
    omega

def ordinaryOrdinal (j : Fin 1003) : Nat :=
  (linearSources.get ⟨j.val,by rw [linear_count]; exact j.isLt⟩).1

theorem ordinary_source (j : Fin 1003) (g : Label6) :
    ∃ i : Fin 2293, i.val = ordinaryOrdinal j ∧ rawRow i = .seed (rawSeedAt j) ∧
      primitiveAt i g = chartProfile (edges (rawSeedAt j)) (labels g) := by
  let k : Fin linearSources.length := ⟨j.val,by rw [linear_count]; exact j.isLt⟩
  let q := linearSources.get k
  obtain ⟨i,hi,hr,hlin⟩ := raw_linear_address q (List.get_mem _ k)
  have hv : ValidSeed q.2 := by
    have h := rawRow_valid i
    rw [hr] at h
    exact h
  have hp : primitiveAt i g = rawProfile (edges q.2) (labels g) := by
    rw [primitive_at_congr i (.seed q.2) hr hv g]
    simp [primitiveFrom,familyOf,hlin]
  exact ⟨i,hi,hr,hp.trans (typed_profile_eq j g).symm⟩

theorem nonlinear_source (q : Nat × SeedFamily) (h : q ∈ expectedSeedAddresses)
    (g : Label6) :
    ∃ i : Fin 2293, ∃ s : SeedDescriptor, ∃ f : Family,
      i.val = q.1 ∧ typedRow i = .seed s ∧ s.family = q.2 ∧
      familyOf q.2 = some f ∧ primitiveAt i g = seedProfile s f g := by
  obtain ⟨i,r,hi,hr,hf,hn⟩ := raw_nonlin_address q h
  obtain ⟨f,hfamily⟩ := family_nonlin q.2 hn
  have hv : ValidSeed r := by
    have h := rawRow_valid i
    rw [hr] at h
    exact h
  let s := typedSeed r hv
  have hs : typedRow i = .seed s := typed_descriptor_seed _ _ _ hr hv
  have hsf : s.family = q.2 := (typed_seed_family r hv).trans hf
  have hp : primitiveAt i g = seedProfile s f g := by
    rw [primitive_at_congr i (.seed r) hr hv g]
    simp [primitiveFrom,hf,hfamily,s]
  exact ⟨i,s,f,hi,hs,hsf,hfamily,hp⟩

theorem cone_source (j : Fin 45) (g : Label6) :
    primitiveAt (coneRowIndex j) g = coneNormalProfile (literalWordAt j) g := by
  have hr := raw_row_cone j
  have hv : ValidWord (registryWordNatAt j) := by
    have h := rawRow_valid (coneRowIndex j)
    rw [hr] at h
    exact h
  have hp : primitiveAt (coneRowIndex j) g = coneWordProfile (registryWordAt j) g :=
    primitive_at_congr _ _ hr hv g
  rw [hp,typed_words_exact]
  exact (concrete_word_eq _ _).symm

theorem source_class_counts :
    linearSources.length + expectedSeedAddresses.length + coneWords.length + 1 = 2293 := by
  rw [linear_count,nonlinear_row_count,coneWords_len]

#print axioms linear_mem_ordinal
#print axioms raw_linear_address
#print axioms ordinary_source
#print axioms nonlinear_source
#print axioms cone_source
#print axioms source_class_counts
#print axioms primitiveFrom
#print axioms primitiveAt
#print axioms sourceAt
end WST.Hodge.TypedSourceEvaluation
