import HodgeLinearPlaneNormRelations
import HodgeNonlinearDescriptorNorms
import HodgeConeWordNorms
/-! Total 2293-row arithmetic primitive evaluator norm closure.
Every row is routed structurally: 1003 ordinary linear sources,
1244 nonlinear sources, 45 signed cone sources, and one ambient
primitive-zero row. Qualified per-class cancellation proves all six
coordinate sums and common diagonal/rebase invariance without any
dense table replay. This is not actual singular Pham realization,
Chow/Betti binding, field projection or rank. -/
namespace WST.Hodge.AllSourceNorms
open WST.Hodge.TameSourceDescriptorRegistry
open WST.Hodge.LinearReferencePlaneArithmetic (legacyLinear linearSources edges edgeAt)
open WST.Hodge.LinearSignedWordArithmetic (rawProfile labels)
open WST.Hodge.LinearPlaneNormRelations (axisAt representative ordinaryPermutations all_permutation_members all_representative_axes triple_norm raw_common_shift)
open WST.Hodge.NonlinearSeedRegistryBinding (familyOf family_nonlin basis_raw_at extra_raw_at)
open WST.Hodge.NonlinearDescriptorNorms (raw_seed_norm raw_seed_common)
open WST.Hodge.IntegerProfileTransport (Profile Label6 residues setLabel AxisNorm CommonInvariant rebase_invariant)
open WST.Hodge.ConeFirstDifferenceLift (commonShift rebase)
open WST.Hodge.SignedConeRegistryBinding (coneRowIndex)
open WST.Hodge.ConeWordNorms (physical_cone_norms)
open WST.Hodge.TypedSourceEvaluation (primitiveAt primitiveFrom primitive_at_congr sourceAt)
set_option maxRecDepth 16000
set_option maxHeartbeats 6000000

def Norms (f : Profile) : Prop := AxisNorm f ∧ CommonInvariant f

theorem linear_mem_address (n : Nat) (xs : List SeedRaw) (s : SeedRaw)
    (hm : s ∈ xs) (hl : s.family = .linear) :
    ∃ m, (m,s) ∈ legacyLinear n xs := by
  induction xs generalizing n with
  | nil => simp at hm
  | cons r rs ih =>
    rcases List.mem_cons.mp hm with h|h
    · subst r
      exact ⟨n,by simp [legacyLinear,hl]⟩
    · obtain ⟨m,hm'⟩ := ih (n+1) h
      refine ⟨m,?_⟩
      by_cases hr : r.family = .linear
      · simp [legacyLinear,hr,hm']
      · simpa [legacyLinear,hr] using hm'

theorem linear_membership (s : SeedRaw) (h : s ∈ basisRows ∨ s ∈ extraRows)
    (hl : s.family = .linear) :
    ∃ m, (m,s) ∈ linearSources := by
  rcases h with h|h
  · obtain ⟨m,hm⟩ := linear_mem_address 0 basisRows s h hl
    exact ⟨m,List.mem_append_left _ hm⟩
  · obtain ⟨m,hm⟩ := linear_mem_address 1752 extraRows s h hl
    exact ⟨m,List.mem_append_right _ hm⟩

theorem linear_axis (s : SeedRaw) (h : s ∈ basisRows ∨ s ∈ extraRows)
    (hl : s.family = .linear) (i : Fin 6) : axisAt s i := by
  obtain ⟨m,hm⟩ := linear_membership s h hl
  have hp : s.permutation ∈ ordinaryPermutations :=
    of_decide_eq_true ((List.all_eq_true.mp all_permutation_members) (m,s) hm)
  have ha : ∀ i : Fin 6, axisAt (representative s.permutation) i :=
    of_decide_eq_true ((List.all_eq_true.mp all_representative_axes) _ hp)
  exact ha i

theorem linear_profile_norms (s : SeedRaw) (h : s ∈ basisRows ∨ s ∈ extraRows)
    (hl : s.family = .linear) : Norms (fun g => rawProfile (edges s) (labels g)) := by
  constructor
  · intro i g
    exact triple_norm _ _ _ i g (linear_axis s h hl i)
  · intro g t
    exact raw_common_shift _ g t

theorem seed_row_norms (i : Fin 2293) (s : SeedRaw) (hr : rawRow i = .seed s)
    (h : s ∈ basisRows ∨ s ∈ extraRows) : Norms (primitiveAt i) := by
  have hv : ValidSeed s := by
    have v := rawRow_valid i
    rw [hr] at v
    exact v
  by_cases hl : s.family = .linear
  · have he : primitiveAt i = fun g => rawProfile (edges s) (labels g) := by
      funext g
      rw [primitive_at_congr i (.seed s) hr hv g]
      simp [primitiveFrom,familyOf,hl]
    rw [he]
    exact linear_profile_norms s h hl
  · obtain ⟨f,hf⟩ := family_nonlin s.family hl
    exact ⟨raw_seed_norm i s hr hv f hf,raw_seed_common i s hr hv f hf⟩

theorem ambient_norms (i : Fin 2293) (h : i.val=1751) : Norms (primitiveAt i) := by
  have hr : rawRow i = .ambient := (rawRow_ambient_iff i).mpr h
  have he : primitiveAt i = fun _ => 0 :=
    funext (fun g => primitive_at_congr i .ambient hr True.intro g)
  rw [he]
  constructor
  · intro j g
    change (residues.map (fun _ : Fin 6 => (0:Int))).sum=0
    decide
  · intro g t
    rfl

theorem all_row_norms (i : Fin 2293) : Norms (primitiveAt i) := by
  by_cases h1 : i.val < 1751
  · let k : Fin basisRows.length := ⟨i.val,by rw [basisRows_len]; exact h1⟩
    have hr : rawRow i = .seed (basisRows.get k) := by
      have e : i = ⟨k.val,by have h : k.val < 1751 := lt_of_lt_of_eq k.isLt basisRows_len; omega⟩ :=
        Fin.ext rfl
      exact (congrArg rawRow e).trans (basis_raw_at k)
    exact seed_row_norms i _ hr (Or.inl (List.get_mem _ k))
  · by_cases ha : i.val=1751
    · exact ambient_norms i ha
    · by_cases hb : i.val < 2248
      · let k : Fin extraRows.length := ⟨i.val-1752,by rw [extraRows_len]; omega⟩
        have hr : rawRow i = .seed (extraRows.get k) := by
          have e : i = ⟨1752+k.val,by have h : k.val < 496 := lt_of_lt_of_eq k.isLt extraRows_len; omega⟩ := by
            apply Fin.ext
            change i.val = 1752+(i.val-1752)
            omega
          exact (congrArg rawRow e).trans (extra_raw_at k)
        exact seed_row_norms i _ hr (Or.inr (List.get_mem _ k))
      · let j : Fin 45 := ⟨i.val-2248,by have hi := i.isLt; omega⟩
        have e : coneRowIndex j = i := by
          apply Fin.ext
          change 2248+(i.val-2248)=i.val
          omega
        rw [←e]
        exact physical_cone_norms j

theorem all_axis_norm (i : Fin 2293) (j : Fin 6) (g : Label6) :
    (residues.map (fun t => primitiveAt i (setLabel g j t))).sum = 0 :=
  (all_row_norms i).1 j g

theorem all_common_shift (i : Fin 2293) (g : Label6) (a : Fin 6) :
    primitiveAt i (commonShift g a) = primitiveAt i g :=
  (all_row_norms i).2 g a

theorem all_rebase (i : Fin 2293) (g : Label6) :
    primitiveAt i (rebase g) = primitiveAt i g :=
  rebase_invariant _ (all_row_norms i).2 g

theorem full_source_common (i : Fin 2293) (g : Label6) (a : Fin 6) :
    sourceAt i (commonShift g a) = sourceAt i g := by
  apply Prod.ext
  · exact all_common_shift i g a
  · rfl

theorem full_source_rebase (i : Fin 2293) (g : Label6) :
    sourceAt i (rebase g) = sourceAt i g := by
  apply Prod.ext
  · exact all_rebase i g
  · rfl

#print axioms linear_mem_address
#print axioms linear_membership
#print axioms linear_axis
#print axioms linear_profile_norms
#print axioms seed_row_norms
#print axioms ambient_norms
#print axioms all_row_norms
#print axioms all_axis_norm
#print axioms all_common_shift
#print axioms all_rebase
#print axioms full_source_common
#print axioms full_source_rebase
end WST.Hodge.AllSourceNorms
