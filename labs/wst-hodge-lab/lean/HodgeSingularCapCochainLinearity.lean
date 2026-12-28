import HodgeSingularCapNeighbor
/-! Actual singular cap cochain subtraction in the canonical integral
additive action, and the cochain representative-difference identity
for p=2,n=4. The neighboring actual differential proof supplies
the coboundary-on-cycle boundary identity. Actual quotient assembly,
relative support, and geometric Thom/Chern comparison remain separate. -/
namespace WST.Hodge.SingularCapCochainLinearity
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial
open WST.Hodge.SingularAlexanderWhitney
open WST.Hodge.SingularCapDifferential (boundary cap_generator)
open WST.Hodge.SingularCapNeighbor (cap_coboundary_on_cycle)

theorem cap_cochain_sub (T : TopCat) (p q : ℕ) (a b : Cochain T p) :
    cap T p q (a-b)=cap T p q a-cap T p q b := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T p q (a-b) (generator T s)=cap T p q a (generator T s)-cap T p q b (generator T s)
  rw [cap_generator,cap_generator,cap_generator]
  change ((a (generator T (restrict T (front p q) s)) : ℤ) -
      (b (generator T (restrict T (front p q) s)) : ℤ)) •
        (generator T (restrict T (back p q) s) : Chains T q) =
    (a (generator T (restrict T (front p q) s)) : ℤ) • generator T (restrict T (back p q) s) -
      (b (generator T (restrict T (front p q) s)) : ℤ) • generator T (restrict T (back p q) s)
  simpa only [sub_eq_add_neg] using sub_zsmul (generator T (restrict T (back p q) s) : Chains T q)
    (a (generator T (restrict T (front p q) s)) : ℤ)
    (b (generator T (restrict T (front p q) s)) : ℤ)

theorem cochain_representative_difference (T : TopCat) (a a' : Cochain T 2)
    (b : Cochain T 1) (h : a'-a=boundary T 1 ≫ b) (z : Chains T 4)
    (hz : boundary T 3 z=0) :
    cap T 2 2 a' z-cap T 2 2 a z=boundary T 2 (cap T 1 3 b z) := by
  have hu := congrArg (fun f : Chains T 4 ⟶ Chains T 2 => f z)
    (cap_cochain_sub T 2 2 a' a)
  change cap T 2 2 (a'-a) z=cap T 2 2 a' z-cap T 2 2 a z at hu
  rw [←hu,h]
  exact cap_coboundary_on_cycle T b z hz

#print axioms cap_cochain_sub
#print axioms cochain_representative_difference
end WST.Hodge.SingularCapCochainLinearity
