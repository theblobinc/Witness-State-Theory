import HodgeNonlinearFamilyProfiles
import HodgeReferencePlaneArithmetic

/-! Typed routing of the 1244 physical nonlinear source rows to the
qualified upstream signed integer block-product family model. Actual
source permutations and translate indices are from the qualified exact
registry, and nonlinearAddresses is the independently qualified
reference-column address order. Inverse permutation, phase digits,
coordinate-five rebasing and permutation sign follow the published
fourfold_cold_replay.py (blob c1531076457dffc2f29837c62a0f8760f3d37d37).
No actual singular-chain/determinant/residue comparison, field DFT,
projected source entry or rank claim. -/
namespace WST.Hodge.NonlinearSeedRegistryBinding
open WST.Hodge.TameSourceDescriptorRegistry
open WST.Hodge.ReferencePlaneArithmetic
open WST.Hodge.NonlinearFamilyProfiles
set_option maxRecDepth 16000
set_option maxHeartbeats 8000000

def familyOf : SeedFamily → Option Family
  | .linear => none
  | .aokiShioda => some .aokiShioda
  | .type3 => some .type3
  | .aokiDiagonal => some .aokiDiagonal
  | .weightedLinear => some .weightedLinear
  | .aokiWeighted => some .aokiWeighted
  | .diagonalWeighted => some .diagonalWeighted
  | .weightedWeighted => some .weightedWeighted

theorem family_nonlin (k : SeedFamily) (h : k ≠ .linear) :
    ∃ f, familyOf k = some f := by
  cases k <;> simp_all [familyOf]

def plus6 (x y : Fin 6) : Fin 6 :=
  ⟨(x.val+y.val)%6,by omega⟩
def minus6 (x y : Fin 6) : Fin 6 :=
  ⟨(x.val+6-y.val)%6,by omega⟩

def phaseDigit (t : Fin 7776) (i : Fin 6) : Fin 6 :=
  if i.val = 5 then 0 else ⟨(((137*t.val+19)%7776)/6^i.val)%6,by omega⟩

def inversePermutationLabel (s : SeedDescriptor) (g : Label6) : Label6 :=
  fun j =>
    let i := s.permutation.symm j
    plus6 (g i) (phaseDigit s.translateIndex i)

def descriptorLabel (s : SeedDescriptor) (g : Label6) : Label6 :=
  fun j => minus6 (inversePermutationLabel s g j) (inversePermutationLabel s g 5)

def inversions : List Nat → Nat
  | [] => 0
  | a::as => (as.filter (fun b => b < a)).length + inversions as

def descriptorSign (s : SeedDescriptor) : Int :=
  if inversions (List.ofFn (fun j : Fin 6 => (s.permutation j).val)) % 2 = 0 then 1 else -1

def seedProfile (s : SeedDescriptor) (f : Family) (g : Label6) : Int :=
  descriptorSign s * integralFamilyProfile f (descriptorLabel s g)

def descriptorProfile (d : Descriptor) (g : Label6) : Option Int :=
  match d with
  | .seed s => (familyOf s.family).map (fun f => seedProfile s f g)
  | _ => none

theorem seed_profile_route (s : SeedDescriptor) (f : Family) (g : Label6)
    (h : familyOf s.family = some f) :
    descriptorProfile (.seed s) g = some (seedProfile s f g) := by
  simp [descriptorProfile,h]

theorem descriptor_profile_normalization (s : SeedDescriptor) (f : Family)
    (g : Label6) :
    weightedFamilyProduct f (descriptorLabel s g) =
      (blockDEN * integralFamilyProfile f (descriptorLabel s g),0) :=
  weighted_family_normalization _ _

#print axioms family_nonlin
#print axioms seed_profile_route
#print axioms descriptor_profile_normalization

-- A structural ordinal lemma: no replay of all dense rawRow lookups.
theorem address_mem_ordinal (n : Nat) (xs : List SeedRaw)
    (q : Nat × SeedFamily) (h : q ∈ nonlinearAddresses n xs) :
    ∃ k : Fin xs.length, q.1 = n+k.val ∧
      (xs.get k).family = q.2 ∧ q.2 ≠ .linear := by
  induction xs generalizing n with
  | nil => simp [nonlinearAddresses] at h
  | cons s xs ih =>
    by_cases hl : s.family = .linear
    · have hh : q ∈ nonlinearAddresses (n+1) xs := by
        simpa [nonlinearAddresses,hl] using h
      obtain ⟨k,hk,hf,hn⟩ := ih (n+1) hh
      refine ⟨⟨k.val+1,by simpa using Nat.succ_lt_succ k.isLt⟩,?_,?_,hn⟩
      · change q.1 = n+(k.val+1)
        omega
      · simpa using hf
    · have hh : q = (n,s.family) ∨ q ∈ nonlinearAddresses (n+1) xs := by
        simpa [nonlinearAddresses,hl] using h
      rcases hh with hq|hh
      · subst q
        exact ⟨⟨0,by simp⟩,by simp,by rfl,hl⟩
      · obtain ⟨k,hk,hf,hn⟩ := ih (n+1) hh
        refine ⟨⟨k.val+1,by simpa using Nat.succ_lt_succ k.isLt⟩,?_,?_,hn⟩
        · change q.1 = n+(k.val+1)
          omega
        · simpa using hf

theorem basis_raw_at (k : Fin basisRows.length) :
    rawRow ⟨k.val,by have h : k.val < 1751 := lt_of_lt_of_eq k.isLt basisRows_len; omega⟩ =
      .seed (basisRows.get k) := by
  have h : k.val < 1751 := lt_of_lt_of_eq k.isLt basisRows_len
  simp only [rawRow,Fin.val_mk,h,dite_true]

theorem extra_raw_at (k : Fin extraRows.length) :
    rawRow ⟨1752+k.val,by have h : k.val < 496 := lt_of_lt_of_eq k.isLt extraRows_len; omega⟩ =
      .seed (extraRows.get k) := by
  have h1 : ¬ 1752+k.val < 1751 := by omega
  have h2 : ¬ 1752+k.val = 1751 := by omega
  have h3 : 1752+k.val < 2248 := by
    have hk : k.val < 496 := lt_of_lt_of_eq k.isLt extraRows_len
    omega
  simp only [rawRow,Fin.val_mk,h1,h2,h3,dite_false,dite_true]
  apply congrArg RawDescriptor.seed
  apply congrArg (fun i : Fin extraRows.length => extraRows.get i)
  apply Fin.ext
  change (1752+k.val)-1752 = k.val
  omega

theorem raw_nonlin_address (q : Nat × SeedFamily) (h : q ∈ expectedSeedAddresses) :
    ∃ i : Fin 2293, ∃ r : SeedRaw, i.val = q.1 ∧
      rawRow i = .seed r ∧ r.family = q.2 ∧ q.2 ≠ .linear := by
  have hh : q ∈ nonlinearAddresses 0 basisRows ∨
      q ∈ nonlinearAddresses 1752 extraRows := by
    simpa [expectedSeedAddresses] using h
  rcases hh with h|h
  · obtain ⟨k,hk,hf,hn⟩ := address_mem_ordinal 0 basisRows q h
    refine ⟨⟨k.val,by have h' : k.val < 1751 := lt_of_lt_of_eq k.isLt basisRows_len; omega⟩,
      basisRows.get k,?_,basis_raw_at k,hf,hn⟩
    change k.val=q.1
    omega
  · obtain ⟨k,hk,hf,hn⟩ := address_mem_ordinal 1752 extraRows q h
    refine ⟨⟨1752+k.val,by have h' : k.val < 496 := lt_of_lt_of_eq k.isLt extraRows_len; omega⟩,
      extraRows.get k,?_,extra_raw_at k,hf,hn⟩
    change 1752+k.val=q.1
    omega

theorem typed_descriptor_seed (r : RawDescriptor) (h : ValidRaw r)
    (s : SeedRaw) (hr : r = .seed s) (hs : ValidSeed s) :
    typedDescriptor r h = .seed (typedSeed s hs) := by
  subst r
  rfl

theorem typed_seed_family (r : SeedRaw) (h : ValidSeed r) :
    (typedSeed r h).family = r.family := by
  rcases h with ⟨hlen,hnd,hb,ht⟩
  rfl

theorem nonlinear_row_count : expectedSeedAddresses.length = 1244 := by
  rw [← seed_addresses]
  simp [seed_count]

-- Every exact nonlinear row address has a typed descriptor and an
-- instantiated signed integer source profile, for arbitrary labels.
theorem typed_nonlin_address (q : Nat × SeedFamily)
    (h : q ∈ expectedSeedAddresses) (g : Label6) :
    ∃ i : Fin 2293, ∃ s : SeedDescriptor, ∃ f : Family,
      i.val = q.1 ∧ typedRow i = .seed s ∧ s.family = q.2 ∧
      familyOf q.2 = some f ∧
      descriptorProfile (typedRow i) g = some (seedProfile s f g) := by
  obtain ⟨i,r,hi,hr,hf,hn⟩ := raw_nonlin_address q h
  obtain ⟨f,hfamily⟩ := family_nonlin q.2 hn
  have hv : ValidSeed r := by
    have v := rawRow_valid i
    rw [hr] at v
    exact v
  let s := typedSeed r hv
  have hs : typedRow i = .seed s :=
    typed_descriptor_seed _ _ _ hr hv
  have hsf : s.family=q.2 := (typed_seed_family r hv).trans hf
  exact ⟨i,s,f,hi,hs,hsf,hfamily,by
    rw [hs]
    apply seed_profile_route
    rw [hsf]
    exact hfamily⟩

#print axioms address_mem_ordinal
#print axioms basis_raw_at
#print axioms extra_raw_at
#print axioms raw_nonlin_address
#print axioms typed_descriptor_seed
#print axioms typed_seed_family
#print axioms nonlinear_row_count
#print axioms typed_nonlin_address
end WST.Hodge.NonlinearSeedRegistryBinding
