import Mathlib

/-! Alternative arithmetic endpoint: a rational basis of actual cycle
classes and a square integer evaluation minor supply a determinant
annihilator by the adjugate identity. Combine two such annihilators,
known nonzero modulo 2 and modulo 3, with the established 2/3-primary
Fourier annihilator. This avoids constructing A/pA or proving its rank.
The actual cycle classes and evaluation embedding remain geometric inputs. -/
namespace WST.Hodge.DeterminantAnnihilator
variable {A : Type*} [AddCommGroup A]

def Annihilates (L : AddSubgroup A) (d : ℤ) : Prop :=
  ∀ x : A, d • x ∈ L

theorem annihilator_mul (L : AddSubgroup A) (d c : ℤ)
    (h : Annihilates L d) : Annihilates L (c*d) := by
  intro x
  rw [mul_smul]
  exact L.zsmul_mem (h x) c

-- If (1-q) annihilates A/L, then (1-q^n) does. The induction is
-- quotient-free and uses only closure under integer multiples.
theorem geometric_annihilator (L : AddSubgroup A) (q : ℤ)
    (h : Annihilates L (1-q)) (n : Nat) :
    Annihilates L (1-q^n) := by
  induction n with
  | zero =>
    intro x
    simp
  | succ n ih =>
    intro x
    have ha := ih x
    have hb := L.zsmul_mem (h x) (q^n)
    have hc := L.add_mem ha hb
    have he : (1-q^n) + q^n*(1-q) = 1-q^(n+1) := by
      rw [pow_succ]
      ring
    rw [← mul_smul,← add_smul,he] at hc
    exact hc

-- det2 ≡ 1 mod 2 and det3 ≡ 1 mod 3. Use the actual determinant
-- residue 1, not merely a guessed invertibility assertion.
theorem eliminate_bad_primes (L : AddSubgroup A) (a b : Nat)
    (D2 D3 t2 t3 : ℤ)
    (h2 : Annihilates L D2) (h3 : Annihilates L D3)
    (c2 : D2 = 1-2*t2) (c3 : D3 = 1-3*t3)
    (kill : Annihilates L ((2:ℤ)^a*3^b)) : L = ⊤ := by
  have g2 : Annihilates L (1-(2*t2)^a) :=
    geometric_annihilator L (2*t2) (by rwa [← c2]) a
  have g3 : Annihilates L (1-(3*t3)^b) :=
    geometric_annihilator L (3*t3) (by rwa [← c3]) b
  apply top_unique
  intro x _
  have ha := L.zsmul_mem (g2 x) ((3:ℤ)^b)
  have hb := L.zsmul_mem (kill x) (t2^a)
  have hc := L.add_mem ha hb
  have he : (3:ℤ)^b*(1-(2*t2)^a) + t2^a*(2^a*3^b) = 3^b := by
    rw [mul_pow]
    ring
  rw [← mul_smul,← mul_smul,← add_smul,he] at hc
  have hd := L.zsmul_mem hc (t3^b)
  have hf := L.add_mem (g3 x) hd
  have hcoeff : 1-(3*t3)^b + t3^b*3^b = (1:ℤ) := by
    rw [mul_pow]
    ring
  rw [← mul_smul,← add_smul,hcoeff,one_smul] at hf
  exact hf

section Minor
variable {I : Type*} [Fintype I] [DecidableEq I]

-- B maps integer coefficients of selected actual cycles into the
-- integral Hodge lattice. e selects their evaluations on n chosen
-- homology generators. The determinant identity is exact over Z.
theorem det_annihilates (L : AddSubgroup A)
    (M : Matrix I I ℤ) (B : (I → ℤ) →+ A) (e : A →+ (I → ℤ))
    (he : Function.Injective e) (hB : ∀ c, B c ∈ L)
    (matrix : ∀ c, e (B c) = M.mulVec c) :
    Annihilates L M.det := by
  intro x
  have hc : B (M.adjugate.mulVec (e x)) ∈ L := hB _
  have eq : B (M.adjugate.mulVec (e x)) = M.det • x := by
    apply he
    rw [matrix, Matrix.mulVec_mulVec, Matrix.mul_adjugate]
    rw [map_zsmul]
    simp
  rwa [eq] at hc

-- Surjectivity on the selected rational evaluation coordinates follows
-- explicitly from the adjugate; no arbitrary reduction-space rank input.
theorem rational_projection_surjective {V : Type*}
    [AddCommGroup V] [Module ℚ V]
    (M : Matrix I I ℚ) (B : (I → ℚ) →ₗ[ℚ] V)
    (e : V →ₗ[ℚ] (I → ℚ)) (matrix : ∀ c, e (B c) = M.mulVec c)
    (hdet : M.det ≠ 0) : Function.Surjective e := by
  intro y
  refine ⟨B (M.det⁻¹ • M.adjugate.mulVec y),?_⟩
  rw [matrix,Matrix.mulVec_smul,Matrix.mulVec_mulVec,Matrix.mul_adjugate]
  rw [Matrix.smul_mulVec,Matrix.one_mulVec,smul_smul,inv_mul_cancel₀ hdet,one_smul]

-- If the integral lattice embeds into the rational Hodge space and the
-- evaluation projections commute with that embedding, injectivity of the
-- rational projection descends to the integral projection.
theorem integral_projection_injective {V : Type*} [AddCommGroup V]
    [Module ℚ V] (inc : A →+ V) (hi : Function.Injective inc)
    (eQ : V →ₗ[ℚ] (I → ℚ)) (heQ : Function.Injective eQ)
    (eZ : A →+ (I → ℤ)) (commutes : ∀ x i, eQ (inc x) i = (eZ x i : ℚ)) :
    Function.Injective eZ := by
  intro x y eq
  apply hi
  apply heQ
  funext i
  rw [commutes,commutes,eq]

-- If e_Q applied to actual selected rational cycle generators is
-- surjective and source/target have the same finite dimension, the
-- selected coordinate evaluation is injective on the whole Hodge space.
-- This is the only rank comparison needed by the determinant route.
theorem rational_projection_injective {V W : Type*}
    [AddCommGroup V] [Module ℚ V] [FiniteDimensional ℚ V]
    [AddCommGroup W] [Module ℚ W] [FiniteDimensional ℚ W]
    (e : V →ₗ[ℚ] W) (h : Function.Surjective e)
    (dim : Module.finrank ℚ V = Module.finrank ℚ W) :
    Function.Injective e :=
  (LinearMap.injective_iff_surjective_of_finrank_eq_finrank dim).mpr h
end Minor

-- Exact specialization: the numerical annihilator is not the determinant
-- of either minor. The geometry must still identify A and the cycle maps.
theorem sextic_close (L : AddSubgroup A) (D2 D3 t2 t3 : ℤ)
    (h2 : Annihilates L D2) (h3 : Annihilates L D3)
    (c2 : D2 = 1-2*t2) (c3 : D3 = 1-3*t3)
    (kill : Annihilates L 20155392) : L = ⊤ := by
  apply eliminate_bad_primes L 10 9 D2 D3 t2 t3 h2 h3 c2 c3
  exact kill

#print axioms annihilator_mul
#print axioms geometric_annihilator
#print axioms eliminate_bad_primes
#print axioms det_annihilates
#print axioms rational_projection_surjective
#print axioms integral_projection_injective
#print axioms rational_projection_injective
#print axioms sextic_close
end WST.Hodge.DeterminantAnnihilator
