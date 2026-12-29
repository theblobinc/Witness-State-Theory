import Mathlib

/-! Linear core of a geometry-preserving correspondence transfer.
The maps, comparison pairing and algebraicity of pushforward are geometric
inputs. No assertion that arbitrary X admits a detecting cover is made. -/
namespace WST.HodgeCoverTransferGate

variable {V W : Type*} [AddCommGroup V] [Module ℚ V]
  [AddCommGroup W] [Module ℚ W]

theorem pull_nonzero_of_push_pull
    (pull : V →ₗ[ℚ] W) (push : W →ₗ[ℚ] V) (d : ℚ)
    (hd : d ≠ 0) (law : ∀ v, push (pull v) = d • v)
    {r : V} (hr : r ≠ 0) : pull r ≠ 0 := by
  intro h
  have e := law r
  rw [h, map_zero] at e
  exact (smul_ne_zero hd hr) e.symm

theorem transferred_detector
    (BX : V →ₗ[ℚ] V →ₗ[ℚ] ℚ) (BY : W →ₗ[ℚ] W →ₗ[ℚ] ℚ)
    (pull : V →ₗ[ℚ] W) (push : W →ₗ[ℚ] V)
    (adj : ∀ r z, BX r (push z) = BY (pull r) z)
    (AX : Submodule ℚ V) (AY : Submodule ℚ W)
    (realizes : ∀ z ∈ AY, push z ∈ AX)
    {r : V} {z : W} (hz : z ∈ AY) (detect : BY (pull r) z ≠ 0) :
    push z ∈ AX ∧ BX r (push z) ≠ 0 := by
  exact ⟨realizes z hz, by rwa [adj]⟩

theorem finite_cover_detector
    (BX : V →ₗ[ℚ] V →ₗ[ℚ] ℚ) (BY : W →ₗ[ℚ] W →ₗ[ℚ] ℚ)
    (pull : V →ₗ[ℚ] W) (push : W →ₗ[ℚ] V)
    (d : ℚ) (hd : d ≠ 0) (law : ∀ v, push (pull v) = d • v)
    (adj : ∀ r z, BX r (push z) = BY (pull r) z)
    (AX : Submodule ℚ V) (AY : Submodule ℚ W)
    (realizes : ∀ z ∈ AY, push z ∈ AX)
    (source : ∀ w, w ≠ 0 → ∃ z ∈ AY, BY w z ≠ 0)
    {r : V} (hr : r ≠ 0) :
    ∃ z ∈ AX, BX r z ≠ 0 := by
  obtain ⟨z, hz, hd⟩ := source (pull r) (pull_nonzero_of_push_pull pull push d hd law hr)
  obtain ⟨hm, hdet⟩ := transferred_detector BX BY pull push adj AX AY realizes hz hd
  exact ⟨push z, hm, hdet⟩

theorem transferred_seed_strict_rank
    [FiniteDimensional ℚ V]
    (BX : V →ₗ[ℚ] V →ₗ[ℚ] ℚ) (BY : W →ₗ[ℚ] W →ₗ[ℚ] ℚ)
    (pull : V →ₗ[ℚ] W) (push : W →ₗ[ℚ] V)
    (adj : ∀ r z, BX r (push z) = BY (pull r) z)
    (S : Submodule ℚ V) {r : V} {z : W}
    (orth : ∀ s ∈ S, BX r s = 0)
    (detect : BY (pull r) z ≠ 0) :
    Module.finrank ℚ ↥(S ⊔ Submodule.span ℚ {push z}) =
      Module.finrank ℚ ↥S + 1 := by
  have h : push z ∉ S := by
    intro hs
    exact detect ((adj r z).symm.trans (orth _ hs))
  exact Submodule.finrank_sup_span_singleton h

#print axioms pull_nonzero_of_push_pull
#print axioms transferred_detector
#print axioms finite_cover_detector
#print axioms transferred_seed_strict_rank
end WST.HodgeCoverTransferGate
