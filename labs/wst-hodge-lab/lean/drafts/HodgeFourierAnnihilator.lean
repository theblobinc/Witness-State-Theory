import Mathlib

/-! Integral Fourier annihilator interface for the sextic.
Use pairs of integer coordinates representing 1 and z, z²=z-1.
The geometric diagonal orbit, Fourier projection and inversion identities
are premises, not Lean theorems about the Fermat variety. No localization
or rational division is needed in the multiplier argument.
-/
namespace WST.Hodge.FourierAnnihilator

variable {I : Type*}
abbrev Profile (I : Type*) := I → ℤ
abbrev QuadProfile (I : Type*) := Profile I × Profile I

def qmul (c : ℤ × ℤ) (x : QuadProfile I) : QuadProfile I :=
  (c.1 • x.1 - c.2 • x.2,
   c.2 • x.1 + (c.1+c.2) • x.2)

def conjugate (c : ℤ × ℤ) : ℤ × ℤ := (c.1+c.2,-c.2)
def qnorm (c : ℤ × ℤ) : ℤ := c.1*c.1+c.1*c.2+c.2*c.2

theorem qmul_mem (L : Submodule ℤ (Profile I)) (c : ℤ × ℤ)
    (x : QuadProfile I) (hx : x ∈ L.prod L) :
    qmul c x ∈ L.prod L := by
  change x.1 ∈ L ∧ x.2 ∈ L at hx
  change _ ∈ L ∧ _ ∈ L
  exact ⟨L.sub_mem (L.smul_mem c.1 hx.1) (L.smul_mem c.2 hx.2),
    L.add_mem (L.smul_mem c.2 hx.1) (L.smul_mem (c.1+c.2) hx.2)⟩

theorem conjugate_clears (c : ℤ × ℤ) (x : QuadProfile I) :
    qmul (conjugate c) (qmul c x) = qnorm c • x := by
  apply Prod.ext
  · funext i
    simp [qmul,conjugate,qnorm,Pi.smul_apply,zsmul_eq_mul] <;> ring
  · funext i
    simp [qmul,conjugate,qnorm,Pi.smul_apply,zsmul_eq_mul] <;> ring

theorem qmul_smul (c : ℤ × ℤ) (m : ℤ) (x : QuadProfile I) :
    qmul c (m • x) = m • qmul c x := by
  apply Prod.ext
  · funext i
    simp [qmul,Pi.smul_apply,zsmul_eq_mul] <;> ring
  · funext i
    simp [qmul,Pi.smul_apply,zsmul_eq_mul] <;> ring

theorem norm_multiple_mem (L : Submodule ℤ (Profile I))
    (c : ℤ × ℤ) (x : QuadProfile I) (M : ℤ)
    (projected : qmul c x ∈ L.prod L) (divides : qnorm c ∣ M) :
    M • x ∈ L.prod L := by
  have hn : qnorm c • x ∈ L.prod L := by
    have hc := qmul_mem L (conjugate c) (qmul c x) projected
    rwa [conjugate_clears] at hc
  obtain ⟨k,hk⟩ := divides
  rw [hk,mul_comm (qnorm c) k,mul_smul]
  exact (L.prod L).smul_mem k hn

-- Taking the first integral coordinate descends the quadratic extension:
-- each projected frequency is in the doubled orbit span after multiplication
-- by M. The unnormalized inversion formula supplies the other factor N.
theorem explicit_annihilator (L : Submodule ℤ (Profile I))
    {J : Type*} (s : Finset J) (chi : J → QuadProfile I)
    (c w : J → ℤ × ℤ) (x : Profile I) (M N : ℤ)
    (projected : ∀ j ∈ s, qmul (c j) (chi j) ∈ L.prod L)
    (divides : ∀ j ∈ s, qnorm (c j) ∣ M)
    (inversion : (N • x, (0 : Profile I)) =
      ∑ j ∈ s, qmul (w j) (chi j)) :
    (M*N) • x ∈ L := by
  have h : M • (N • x, (0 : Profile I)) ∈ L.prod L := by
    rw [inversion,Finset.smul_sum]
    apply (L.prod L).sum_mem
    intro j hj
    rw [← qmul_smul]
    exact qmul_mem L (w j) (M • chi j)
      (norm_multiple_mem L (c j) (chi j) M (projected j hj) (divides j hj))
  change M • (N • x) ∈ L ∧ _ at h
  simpa only [mul_smul] using h.1

-- The actual hyperplane-square cycle evaluates to (0,1) in the
-- primitive-plus-plane coordinate presentation. It corrects the last
-- coordinate after producing a primitive-profile lift, without division.
theorem plane_completion (L : Submodule ℤ (Profile I × ℤ))
    (x : Profile I) (d N : ℤ)
    (plane : ((0 : Profile I), (1 : ℤ)) ∈ L)
    (lift : ∃ k : ℤ, (N • x,k) ∈ L) :
    N • (x,d) ∈ L := by
  obtain ⟨k,hk⟩ := lift
  have h := L.add_mem hk (L.smul_mem (N*d-k) plane)
  have he : (N • x,k) + (N*d-k) • ((0 : Profile I),(1 : ℤ)) =
      N • (x,d) := by
    apply Prod.ext
    · simp
    · simp [zsmul_eq_mul] <;> ring
  rwa [he] at h

theorem sextic_multiplier :
    (2:ℤ)^10 * 3^8 * 6^5 = 2^15*3^13 := by decide

#print axioms qmul_mem
#print axioms conjugate_clears
#print axioms qmul_smul
#print axioms norm_multiple_mem
#print axioms explicit_annihilator
#print axioms plane_completion
#print axioms sextic_multiplier
end WST.Hodge.FourierAnnihilator
