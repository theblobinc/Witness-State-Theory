import HodgeTameRankCover

/-! Conditional tame rank-to-Chow endpoint. This composes two separately
qualified bridges. It needs actual integral cycle rows whose reductions
are independent at the two bad primes, independent rational dimension
bounds, the integral hyperplane correction, and the Fourier identity.
It does not prove these geometric or concrete rank hypotheses. -/

namespace WST.Hodge.TameRankToChowEndpoint
open WST.Hodge.CoordinateLattice WST.Hodge.CoordinateChowAssembly
open WST.Hodge.TameLiftEndpoint WST.Hodge.TameRankCover
open scoped BigOperators

variable {G Z D T I₂ I₃ : Type*}
  [Fintype G] [Fintype T] [Fintype I₂] [Fintype I₃]

/-- No explicit modular-lift premise remains. Different finite families
of integral cycles may witness independence at 2 and 3. The dimension
bounds compare their cardinalities to the rational Hodge dimension. -/
theorem tameCoordinateChowSurjective_of_rank
    (H : Submodule ℚ (Option G → ℚ))
    (w : Z → IntegralHodge H) (rel : D → FreeAbelianGroup Z)
    (vanish : ∀ d, cycleClass H w (rel d) = 0)
    (z₂ : I₂ → FreeAbelianGroup Z) (z₃ : I₃ → FreeAbelianGroup Z)
    (dim₂ : Module.finrank ℚ H ≤ Fintype.card I₂)
    (dim₃ : Module.finrank ℚ H ≤ Fintype.card I₃)
    (hli₂ : LinearIndependent (ZMod 2)
      (fun i => reduceRow 2 (cycleClass H w (z₂ i)).val))
    (hli₃ : LinearIndependent (ZMod 3)
      (fun i => reduceRow 3 (cycleClass H w (z₃ i)).val))
    (hyper : FreeAbelianGroup Z)
    (hyperPrim : ∀ g : G, (cycleClass H w hyper).val (some g) = 0)
    (hyperPlane : (cycleClass H w hyper).val none = 1)
    (z : T → FreeAbelianGroup Z)
    (q : IntegralHodge H → T → ℤ × ℤ)
    (imag : IntegralHodge H → G → ℤ)
    (identity : ∀ (a : IntegralHodge H) (g : G),
      (∑ t, WST.Hodge.FourierPairCoordinates.pairMul (q a t)
        ((cycleClass H w (z t)).val (some g), 0)) =
      (20155392 * a.val (some g), imag a g)) :
    Function.Surjective (coordinateChowClass H w rel vanish) := by
  letI : Fact (Nat.Prime 2) := ⟨by decide⟩
  letI : Fact (Nat.Prime 3) := ⟨by decide⟩
  exact tameCoordinateChowSurjective H w rel vanish
    (rank_to_modular_lift 2 H w z₂ dim₂ hli₂)
    (rank_to_modular_lift 3 H w z₃ dim₃ hli₃)
    hyper hyperPrim hyperPlane z q imag identity

#print axioms tameCoordinateChowSurjective_of_rank
end WST.Hodge.TameRankToChowEndpoint
