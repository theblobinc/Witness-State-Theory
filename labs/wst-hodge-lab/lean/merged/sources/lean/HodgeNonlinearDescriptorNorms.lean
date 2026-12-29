import HodgeNonlinearFamilyNorms
import HodgeTypedSourceEvaluation
/-! Transfer of the qualified six-coordinate nonlinear integer norm
and common-shift laws to every typed source descriptor, using exact
inverse permutation, phase and coordinate-five rebasing. The 1244
physical nonlinear row addresses inherit those laws on the total
integer primitive source evaluator. Actual singular/Pham geometry,
projected field action and rank are separate. -/
namespace WST.Hodge.NonlinearDescriptorNorms
open WST.Hodge.TameSourceDescriptorRegistry
open WST.Hodge.NonlinearFamilyProfiles (Family integralFamilyProfile)
open WST.Hodge.NonlinearFamilyNorms (family_norm family_common)
open WST.Hodge.IntegerProfileTransport (Label6 AxisNorm CommonInvariant affine affine_rebase_norm affine_rebase_common)
open WST.Hodge.ConeFirstDifferenceLift (rebase)
open WST.Hodge.NonlinearSeedRegistryBinding (plus6 minus6 phaseDigit inversePermutationLabel descriptorLabel descriptorSign seedProfile familyOf family_nonlin raw_nonlin_address)
open WST.Hodge.ReferencePlaneArithmetic (expectedSeedAddresses)
open WST.Hodge.TypedSourceEvaluation (primitiveAt primitiveFrom primitive_at_congr)
set_option maxRecDepth 12000
set_option maxHeartbeats 5000000

def descriptorPhase (s : SeedDescriptor) : Label6 :=
  fun j => phaseDigit s.translateIndex (s.permutation.symm j)

theorem inverse_affine (s : SeedDescriptor) (g : Label6) :
    inversePermutationLabel s g = affine s.permutation.symm (descriptorPhase s) g := rfl

theorem descriptor_rebase (s : SeedDescriptor) (g : Label6) :
    descriptorLabel s g = rebase (affine s.permutation.symm (descriptorPhase s) g) := rfl

theorem seed_transport (s : SeedDescriptor) (f : Family) :
    seedProfile s f = (fun g => descriptorSign s *
      integralFamilyProfile f (rebase (affine s.permutation.symm (descriptorPhase s) g))) := rfl

theorem seed_norm (s : SeedDescriptor) (f : Family) : AxisNorm (seedProfile s f) := by
  rw [seed_transport]
  exact affine_rebase_norm _ (family_norm f) (family_common f) _ _ _

theorem seed_common (s : SeedDescriptor) (f : Family) : CommonInvariant (seedProfile s f) := by
  rw [seed_transport]
  exact affine_rebase_common _ (family_common f) _ _ _

theorem raw_seed_exact (i : Fin 2293) (r : SeedRaw) (hr : rawRow i = .seed r)
    (v : ValidSeed r) (f : Family) (hf : familyOf r.family = some f) :
    primitiveAt i = seedProfile (typedSeed r v) f := by
  funext g
  rw [primitive_at_congr i (.seed r) hr v g]
  simp [primitiveFrom,hf]

theorem raw_seed_norm (i : Fin 2293) (r : SeedRaw) (hr : rawRow i = .seed r)
    (v : ValidSeed r) (f : Family) (hf : familyOf r.family = some f) :
    AxisNorm (primitiveAt i) := by
  rw [raw_seed_exact i r hr v f hf]
  exact seed_norm _ _

theorem raw_seed_common (i : Fin 2293) (r : SeedRaw) (hr : rawRow i = .seed r)
    (v : ValidSeed r) (f : Family) (hf : familyOf r.family = some f) :
    CommonInvariant (primitiveAt i) := by
  rw [raw_seed_exact i r hr v f hf]
  exact seed_common _ _

theorem nonlinear_address_norms (q : Nat × SeedFamily) (hq : q ∈ expectedSeedAddresses) :
    ∃ i : Fin 2293, i.val=q.1 ∧ AxisNorm (primitiveAt i) ∧ CommonInvariant (primitiveAt i) := by
  obtain ⟨i,r,hi,hr,hf,hn⟩ := raw_nonlin_address q hq
  have hv : ValidSeed r := by
    have h := rawRow_valid i
    rw [hr] at h
    exact h
  obtain ⟨f,hfamily⟩ := family_nonlin q.2 hn
  have hff : familyOf r.family=some f := by rw [hf,hfamily]
  exact ⟨i,hi,raw_seed_norm i r hr hv f hff,raw_seed_common i r hr hv f hff⟩

#print axioms inverse_affine
#print axioms descriptor_rebase
#print axioms seed_transport
#print axioms seed_norm
#print axioms seed_common
#print axioms raw_seed_exact
#print axioms raw_seed_norm
#print axioms raw_seed_common
#print axioms nonlinear_address_norms
end WST.Hodge.NonlinearDescriptorNorms
