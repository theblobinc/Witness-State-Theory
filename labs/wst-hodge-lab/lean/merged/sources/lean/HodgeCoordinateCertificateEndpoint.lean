import HodgeCoordinateChowAssembly
import HodgePackedBoundRowsEndpoint
import HodgeFourierPairCoordinates

/-! Unified relative endpoint. Actual geometric comparisons and checked
literal certificate data are inputs, not asserted axioms. -/
namespace WST.Hodge.CoordinateCertificateEndpoint
open WST.Hodge.CoordinateLattice WST.Hodge.CoordinateChowAssembly
open WST.Hodge.PackedBoundRowsEndpoint WST.Hodge.PackedExactRows
open WST.Hodge.PackedRowTrace WST.Hodge.DeterminantAnnihilator
open WST.Hodge.FourierPairCoordinates
open scoped BigOperators

structure CheckedMinor (n p : Nat) where
  trace : Trace n
  offset : Int
  rows : List (BoundRow n)
  indices : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin n => i)
  rank : (packedRows rows).all (fun ir => rowCheck p trace ir.1 ir.2) = true
  input : rows.all (boundRowCheck p offset) = true

variable {G Z D T : Type*} [Fintype G] [Fintype T]

def primitiveEval (H : Submodule ℚ (Option G → ℚ)) :
    IntegralHodge H →+ (G → ℤ) where
  toFun a g := a.val (some g)
  map_zero' := rfl
  map_add' _ _ := rfl

/-- No primitive-kernel hypothesis is needed when the ambient coordinate
is explicitly the degree-one plane and the hyperplane square has profile
(0,...,0,1). The lift uses integral coefficients only. -/
theorem coordinateFourierAnnihilator (H : Submodule ℚ (Option G → ℚ))
    (w : Z → IntegralHodge H) (hyper : FreeAbelianGroup Z)
    (hyperPrim : ∀ g : G, (cycleClass H w hyper).val (some g) = 0)
    (hyperPlane : (cycleClass H w hyper).val none = 1)
    (z : T → FreeAbelianGroup Z)
    (q : IntegralHodge H → T → ℤ × ℤ)
    (imag : IntegralHodge H → G → ℤ)
    (identity : ∀ (a : IntegralHodge H) (g : G),
      (∑ t, pairMul (q a t) ((cycleClass H w (z t)).val (some g), 0)) =
      (20155392 * a.val (some g), imag a g)) :
    Annihilates (cycleClass H w).range 20155392 := by
  intro a
  let c := lift z (q a)
  have hp : primitiveEval H (cycleClass H w c) =
      (20155392 : ℤ) • primitiveEval H a :=
    lift_from_pair_coordinates z (q a) (cycleClass H w) (primitiveEval H)
      a 20155392 (imag a) (identity a)
  let k : ℤ := 20155392 * a.val none - (cycleClass H w c).val none
  refine ⟨c + k • hyper, ?_⟩
  apply Subtype.ext
  funext j
  cases j with
  | none =>
    rw [map_add, map_zsmul]
    change (cycleClass H w c).val none + k * (cycleClass H w hyper).val none =
      20155392 * a.val none
    rw [hyperPlane, mul_one]
    dsimp [k]
    ring
  | some g =>
    rw [map_add, map_zsmul]
    change (cycleClass H w c).val (some g) +
      k * (cycleClass H w hyper).val (some g) = 20155392 * a.val (some g)
    rw [hyperPrim, mul_zero, add_zero]
    exact congrFun hp g

/-- Literal checked input determines the actual coordinate minor if and
only if its entries agree with the cycle evaluations. -/
theorem bound_eq_coordinate {n p : Nat} (H : Submodule ℚ (Option G → ℚ))
    (w : Z → IntegralHodge H) (pick : Fin n → Option G)
    (z : Fin n → FreeAbelianGroup Z) (cert : CheckedMinor n p)
    (entries : ∀ i j, boundMatrix cert.offset cert.rows i j =
      (cycleClass H w (z i)).val (pick j)) :
    boundMatrix cert.offset cert.rows =
      coordinateMinor H pick (fun i => cycleClass H w (z i)) := by
  ext i j
  exact entries i j

theorem checkedCoordinateChowSurjective {n : Nat}
    (H : Submodule ℚ (Option G → ℚ))
    (w : Z → IntegralHodge H) (rel : D → FreeAbelianGroup Z)
    (vanish : ∀ d, cycleClass H w (rel d) = 0)
    (pick2 pick3 : Fin n → Option G) (z2 z3 : Fin n → FreeAbelianGroup Z)
    (dim : Module.finrank ℚ H ≤ n)
    (c2 : CheckedMinor n 2) (c3 : CheckedMinor n 3)
    (entries2 : ∀ i j, boundMatrix c2.offset c2.rows i j =
      (cycleClass H w (z2 i)).val (pick2 j))
    (entries3 : ∀ i j, boundMatrix c3.offset c3.rows i j =
      (cycleClass H w (z3 i)).val (pick3 j))
    (hyper : FreeAbelianGroup Z)
    (hyperPrim : ∀ g : G, (cycleClass H w hyper).val (some g) = 0)
    (hyperPlane : (cycleClass H w hyper).val none = 1)
    (z : T → FreeAbelianGroup Z)
    (q : IntegralHodge H → T → ℤ × ℤ)
    (imag : IntegralHodge H → G → ℤ)
    (identity : ∀ (a : IntegralHodge H) (g : G),
      (∑ t, pairMul (q a t) ((cycleClass H w (z t)).val (some g), 0)) =
      (20155392 * a.val (some g), imag a g)) :
    Function.Surjective (coordinateChowClass H w rel vanish) := by
  have r2 := exact_list_det_mod_two c2.trace c2.offset c2.rows c2.indices c2.rank c2.input
  have r3 := exact_list_det_mod_three c3.trace c3.offset c3.rows c3.indices c3.rank c3.input
  rw [bound_eq_coordinate H w pick2 z2 c2 entries2] at r2
  rw [bound_eq_coordinate H w pick3 z3 c3 entries3] at r3
  apply coordinateChowSurjective H w rel vanish pick2 pick3 z2 z3
  · simpa using dim
  · exact r2
  · exact r3
  · exact coordinateFourierAnnihilator H w hyper hyperPrim hyperPlane z q imag identity

#print axioms coordinateFourierAnnihilator
#print axioms bound_eq_coordinate
#print axioms checkedCoordinateChowSurjective
end WST.Hodge.CoordinateCertificateEndpoint
