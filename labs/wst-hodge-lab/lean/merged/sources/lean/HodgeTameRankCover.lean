import HodgePrimitiveIntegerRelation
import HodgeTameLiftEndpoint
import Mathlib.RingTheory.Localization.Module
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Dimension.Finite

/-! UNQUALIFIED DRAFT. Alternative rank-to-modular-lift adapter.
The actual tame direct-sum independence and geometric binding are
premises; no new packed rank or geometric theorem is asserted. -/
namespace WST.Hodge.TameRankCover
open WST.Hodge.CoordinateLattice WST.Hodge.CoordinateChowAssembly
open WST.Hodge.PrimitiveIntegerRelation WST.Hodge.TameLiftEndpoint
open scoped BigOperators

variable {J I : Type*} [Fintype J] [Fintype I]

def reduceRow (p : Nat) (x : J → ℤ) : J → ZMod p :=
  fun j => (x j : ZMod p)

def evalCoordinate (H : Submodule ℚ (J → ℚ)) (j : J) :
    IntegralHodge H →+ ℤ where
  toFun x := x.val j
  map_zero' := rfl
  map_add' _ _ := rfl

theorem mod_independent_relation_divisible (p : Nat) [Fact p.Prime]
    (v : I → J → ℤ)
    (hli : LinearIndependent (ZMod p) (fun i => reduceRow p (v i))) :
    ∀ c : I → ℤ, Relation v c → ∀ i, (p : ℤ) ∣ c i := by
  intro c hc i
  have hs : ∑ i, (c i : ZMod p) • reduceRow p (v i) = 0 := by
    funext j
    have hj := congrArg (fun x : ℤ => (x : ZMod p)) (hc j)
    simpa [reduceRow, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      Int.cast_sum, Int.cast_mul] using hj
  have hi := (Fintype.linearIndependent_iff.mp hli) (fun i => (c i : ZMod p)) hs i
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd (c i) p).mp hi

theorem rationalized_independent (p : Nat) [Fact p.Prime]
    (H : Submodule ℚ (J → ℚ)) (v : I → IntegralHodge H)
    (hli : LinearIndependent (ZMod p) (fun i => reduceRow p (v i).val)) :
    LinearIndependent ℚ (fun i => rationalize H (v i)) := by
  have hp : 1 < (p : ℤ) := by exact_mod_cast (Fact.out : p.Prime).one_lt
  have hz : LinearIndependent ℤ (fun i => rationalize H (v i)) := by
    apply Fintype.linearIndependent_iff.mpr
    intro c hc i
    apply relation_coeff_zero (fun i => (v i).val) (p : ℤ) hp
      (mod_independent_relation_divisible p (fun i => (v i).val) hli) c ?_ i
    have hzsum : ∑ i, c i • v i = 0 := by
      apply rationalize_injective H
      simpa only [map_sum, map_zsmul, map_zero] using hc
    intro j
    have hj := congrArg (evalCoordinate H j) hzsum
    simpa [evalCoordinate, map_sum, map_zsmul, zsmul_eq_mul] using hj
  exact (LinearIndependent.iff_fractionRing ℤ ℚ).mp hz

-- An additional reduced row outside the span contradicts the rational
-- dimension bound after adjoining it via Option.none.
theorem reduction_covered (p : Nat) [Fact p.Prime]
    (H : Submodule ℚ (J → ℚ)) (v : I → IntegralHodge H)
    (dim : Module.finrank ℚ H ≤ Fintype.card I)
    (hli : LinearIndependent (ZMod p) (fun i => reduceRow p (v i).val))
    (a : IntegralHodge H) :
    reduceRow p a.val ∈ Submodule.span (ZMod p)
      (Set.range (fun i => reduceRow p (v i).val)) := by
  classical
  by_contra h
  let ext : Option I → IntegralHodge H := fun i => i.casesOn' a v
  have hx : LinearIndependent (ZMod p) (fun i => reduceRow p (ext i).val) := by
    have hh := hli.option h
    convert hh using 1
    funext i
    cases i <;> rfl
  have hQ := rationalized_independent p H ext hx
  have hcard := hQ.fintype_card_le_finrank
  simp at hcard
  omega

-- Integer lifts of the coefficients in the finite reduced span give an
-- actual cycle combination. Coordinatewise divisibility then feeds the
-- already-qualified saturated-lattice modular-lift adapter.
variable {G Z : Type*} [Fintype G]

theorem rank_to_modular_lift (p : Nat) [Fact p.Prime]
    (H : Submodule ℚ (Option G → ℚ)) (w : Z → IntegralHodge H)
    (z : I → FreeAbelianGroup Z)
    (dim : Module.finrank ℚ H ≤ Fintype.card I)
    (hli : LinearIndependent (ZMod p)
      (fun i => reduceRow p (cycleClass H w (z i)).val)) :
    LiftsMod (cycleClass H w).range (p : ℤ) := by
  classical
  have hp : (p : ℤ) ≠ 0 := by
    exact_mod_cast (Fact.out : p.Prime).ne_zero
  apply coordinateLift_of_match H w (p : ℤ) hp
  intro a
  have hs := reduction_covered p H (fun i => cycleClass H w (z i)) dim hli a
  obtain ⟨c,hc⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ZMod p)).mp hs
  choose b hb using fun i : I => ZMod.intCast_surjective (c i)
  let C : FreeAbelianGroup Z := ∑ i, b i • z i
  refine ⟨C, fun j => ?_⟩
  have hC : (cycleClass H w C).val j =
      ∑ i, b i * (cycleClass H w (z i)).val j := by
    change evalCoordinate H j (cycleClass H w C) = _
    simp [C, evalCoordinate, map_sum, map_zsmul, zsmul_eq_mul, Finset.sum_apply]
  have hmod : ((cycleClass H w C).val j : ZMod p) = (a.val j : ZMod p) := by
    rw [hC, Int.cast_sum]
    have hj := congrFun hc j
    simpa [reduceRow, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      Int.cast_mul, hb] using hj
  have hd : ((a.val j - (cycleClass H w C).val j : ℤ) : ZMod p) = 0 := by
    rw [Int.cast_sub, hmod, sub_self]
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp hd

#print axioms mod_independent_relation_divisible
#print axioms rationalized_independent
#print axioms reduction_covered
#print axioms rank_to_modular_lift
end WST.Hodge.TameRankCover
