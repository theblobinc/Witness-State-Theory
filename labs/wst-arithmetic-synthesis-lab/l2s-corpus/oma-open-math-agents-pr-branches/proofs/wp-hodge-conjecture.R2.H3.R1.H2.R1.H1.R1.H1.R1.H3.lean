import OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R1_H1_R1_H1_R1
import Mathlib

-- Proof of step wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.H3

/-!
# Finite Fredholm alternative for signed face sums over `ℚ`

Proves `OMA.R_wp_hodge_conjecture_R2_H3_R1_H2_R1_H1_R1_H1_R1.H3` unconditionally.
If the signed face system `∑ h, (-1)^h φ (face s h) = u s` (for `s ∈ E`) has no solution
`φ : F → ℚ`, then `u|_E` lies outside the range of the coboundary map
`L : (F → ℚ) → (E → ℚ)`. A linear functional on the finite-dimensional space `E → ℚ`
separates `u|_E` from that range; its coordinates give a cycle `A` supported on `E`
with vanishing signed boundary and nonzero pairing with `u`.
-/

open scoped BigOperators Classical

theorem OMA.solution : OMA.R_wp_hodge_conjecture_R2_H3_R1_H2_R1_H1_R1_H1_R1.H3 := by
  intro S F m face E u hno
  -- coboundary map onto the finite index type `E`
  let L : (F → ℚ) →ₗ[ℚ] (E → ℚ) :=
    { toFun := fun φ s => ∑ h : Fin m, (-1 : ℚ) ^ h.val * φ (face s.1 h)
      map_add' := fun φ ψ => by
        funext s
        simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
      map_smul' := fun c φ => by
        funext s
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        refine Finset.sum_congr rfl fun h _ => ?_
        ring }
  let x : E → ℚ := fun s => u s.1
  have hx : x ∉ LinearMap.range L := by
    rintro ⟨φ, hφ⟩
    apply hno
    refine ⟨φ, fun s hs => ?_⟩
    exact congrFun hφ ⟨s, hs⟩
  -- separating functional
  obtain ⟨χ, hχ⟩ : ∃ χ : Module.Dual ℚ ((E → ℚ) ⧸ LinearMap.range L),
      χ (Submodule.Quotient.mk x) ≠ 0 := by
    by_contra hall
    push Not at hall
    apply hx
    have h0 : (Submodule.Quotient.mk x : (E → ℚ) ⧸ LinearMap.range L) = 0 :=
      (Module.forall_dual_apply_eq_zero_iff ℚ _).mp hall
    exact (Submodule.Quotient.mk_eq_zero _).mp h0
  let ψ : Module.Dual ℚ (E → ℚ) := χ.comp (LinearMap.range L).mkQ
  have hψL : ∀ φ, ψ (L φ) = 0 := by
    intro φ
    show χ ((LinearMap.range L).mkQ (L φ)) = 0
    rw [Submodule.mkQ_apply,
      (Submodule.Quotient.mk_eq_zero _).mpr (LinearMap.mem_range_self L φ), map_zero]
  have hψx : ψ x ≠ 0 := hχ
  let a : E → ℚ := fun s => ψ (fun j => if s = j then 1 else 0)
  have hψ_sum : ∀ y : E → ℚ, ψ y = ∑ s, y s * a s := by
    intro y
    rw [LinearMap.pi_apply_eq_sum_univ ψ y]
    rfl
  -- the cycle `A`, supported on `E`
  let A : S →₀ ℚ := Finsupp.onFinset E (fun s => if h : s ∈ E then a ⟨s, h⟩ else 0) (by
    intro s hs
    by_contra hE
    exact hs (dif_neg hE))
  have hA : ∀ s (hs : s ∈ E), A s = a ⟨s, hs⟩ := by
    intro s hs
    simp [A, hs]
  have hsupp : A.support ⊆ E := Finsupp.support_onFinset_subset
  have conv : ∀ {M : Type} [AddCommMonoid M] (G : S → ℚ → M), (∀ s, G s 0 = 0) →
      ∑ s ∈ A.support, G s (A s) = ∑ s : E, G s.1 (a s) := by
    intro M _ G hG
    rw [Finset.sum_subset hsupp (fun s _ hs => by rw [Finsupp.notMem_support_iff.mp hs, hG])]
    rw [← Finset.sum_coe_sort E]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [hA s.1 s.2]
  refine ⟨A, hsupp, ?_, ?_⟩
  · -- vanishing signed boundary
    have h1 := conv (fun s c => ∑ h : Fin m, Finsupp.single (face s h) ((-1 : ℚ) ^ h.val * c))
      (fun s => by simp)
    beta_reduce at h1
    rw [h1]
    ext y
    have hy := hψL (fun z => if z = y then (1 : ℚ) else 0)
    rw [hψ_sum] at hy
    simp only [Finsupp.finsetSum_apply, Finsupp.single_apply, Finsupp.coe_zero, Pi.zero_apply]
    refine (Finset.sum_congr rfl fun s _ => ?_).trans hy
    simp only [L, LinearMap.coe_mk, AddHom.coe_mk]
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun h _ => ?_
    split_ifs <;> ring
  · -- nonzero pairing with `u`
    have h2 := conv (fun s c => c * u s) (fun s => by simp)
    beta_reduce at h2
    rw [h2]
    intro h0
    apply hψx
    rw [hψ_sum, ← h0]
    refine Finset.sum_congr rfl fun s _ => ?_
    simp only [x]
    ring
