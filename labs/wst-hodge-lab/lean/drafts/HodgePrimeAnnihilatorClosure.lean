import HodgePrimeAnnihilatorArithmetic
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Group.Action.Basic

/-! Quotient-free additive subgroup closure from the qualified explicit
integer Bezout identity. No matrices, cohomology, or geometric claim. -/
namespace WST.Hodge.PrimeAnnihilatorClosure
open WST.Hodge.PrimeAnnihilatorArithmetic
variable {A : Type*} [AddCommGroup A]

theorem close_from_bezout (L : AddSubgroup A) (D2 D3 t2 t3 : Int)
    (h2 : ∀ x : A, D2 • x ∈ L)
    (h3 : ∀ x : A, D3 • x ∈ L)
    (c2 : D2 = 1-2*t2) (c3 : D3 = 1-3*t3 ∨ D3 = 2-3*t3)
    (kill : ∀ x : A, (20155392 : Int) • x ∈ L) : L = ⊤ := by
  obtain ⟨u,v,w,hu⟩ := determinant_bezout D2 D3 t2 t3 c2 c3
  apply top_unique
  intro x _
  have hx := L.add_mem (L.add_mem (L.zsmul_mem (h2 x) u) (L.zsmul_mem (h3 x) v))
    (L.zsmul_mem (kill x) w)
  have hc : u*D2 + v*D3 + w*20155392 = 1 := by
    simpa only [mul_comm u D2, mul_comm v D3, mul_comm w 20155392] using hu
  have he : u • (D2 • x) + v • (D3 • x) + w • ((20155392 : Int) • x) = x := by
    rw [← mul_smul, ← mul_smul, ← add_smul, ← mul_smul, ← add_smul, hc, one_smul]
  rwa [he] at hx

#print axioms close_from_bezout
end WST.Hodge.PrimeAnnihilatorClosure
