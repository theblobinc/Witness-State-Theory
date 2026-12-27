import HodgeTameDirectSum
import HodgePackedZModBridge
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-! Conditional assembly of the actual packed block checker with the
block-separated linear independence endpoint. The vector family is
ordered in the published pivot row permutation; thus the decoded rows
are exactly the asserted evaluations, with no unproved transpose
convention or determinant-sign assumption. -/
namespace WST.Hodge.TamePackedAssembly
open WST.Hodge.TameDirectSum WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedListAssembly WST.Hodge.PackedZModBridge
open scoped BigOperators

theorem checked_block_rank
    {B V : Type*} [Fintype B] {p : Nat} [Fact p.Prime]
    [AddCommGroup V] [Module (ZMod p) V] (hp : p = 2 ∨ p = 3)
    (S : Submodule (ZMod p) V) [Module.Finite (ZMod p) S]
    (n : B → Nat) (v : ∀ b, Fin (n b) → S)
    (reorder : ∀ b, Fin (n b) ≃ Fin (n b))
    (probe : ∀ b, S →ₗ[ZMod p] (Fin (n b) → ZMod p))
    (trace : ∀ b, Trace (n b))
    (rows : ∀ b, List (Fin (n b) × Row (n b)))
    (indices : ∀ b, (rows b).map Prod.fst = List.ofFn (fun i : Fin (n b) => i))
    (checked : ∀ b, (rows b).all (fun ir => rowCheck p (trace b) ir.1 ir.2) = true)
    (cross : ∀ b c, b ≠ c → ∀ i, probe b (v c i) = 0)
    (diag : ∀ b i, probe b (v b (reorder b i)) =
        (decoded (p:=p) (familyFromRows (rows b))) i) :
    (∑ b, n b) ≤ Module.finrank (ZMod p) S := by
  apply span_finrank_lower S n (fun b i => v b (reorder b i)) probe
    (fun b => decoded (p:=p) (familyFromRows (rows b)))
  · intro b c h i
    exact cross b c h (reorder c i)
  · exact diag
  · intro b
    exact checked_list_det_ne_zero hp (trace b) (rows b) (indices b) (checked b)

-- The ambient rank step permits arbitrary reference-plane evaluations
-- of the translated vectors. Subtract ref(v)*h² inside S, then adjoin h².
theorem checked_full_rank_with_ambient
    {B V : Type*} [Fintype B] {p : Nat} [Fact p.Prime]
    [AddCommGroup V] [Module (ZMod p) V] (hp : p = 2 ∨ p = 3)
    (S : Submodule (ZMod p) V) [Module.Finite (ZMod p) S]
    (n : B → Nat) (v : ∀ b, Fin (n b) → S)
    (reorder : ∀ b, Fin (n b) ≃ Fin (n b))
    (probe : ∀ b, S →ₗ[ZMod p] (Fin (n b) → ZMod p))
    (trace : ∀ b, Trace (n b))
    (rows : ∀ b, List (Fin (n b) × Row (n b)))
    (indices : ∀ b, (rows b).map Prod.fst = List.ofFn (fun i : Fin (n b) => i))
    (checked : ∀ b, (rows b).all (fun ir => rowCheck p (trace b) ir.1 ir.2) = true)
    (cross : ∀ b c, b ≠ c → ∀ i, probe b (v c i) = 0)
    (diag : ∀ b i, probe b (v b (reorder b i)) =
        (decoded (p:=p) (familyFromRows (rows b))) i)
    (h : S) (ref : S →ₗ[ZMod p] ZMod p)
    (href : ref h = 1) (hprobe : ∀ b, probe b h = 0) :
    1 + (∑ b, n b) ≤ Module.finrank (ZMod p) S := by
  classical
  let v' : ∀ b, Fin (n b) → S := fun b i =>
    v b (reorder b i) - ref (v b (reorder b i)) • h
  have hi : LinearIndependent (ZMod p)
      (fun a : Sigma (fun b => Fin (n b)) => v' a.1 a.2) := by
    apply separated_of_determinants n v' probe
        (fun b => decoded (p:=p) (familyFromRows (rows b)))
    · intro b c hbc i
      simp only [v']
      rw [(ambient_correction (probe b) ref h _ href (hprobe b)).2]
      exact cross b c hbc (reorder c i)
    · intro b i
      simp only [v']
      rw [(ambient_correction (probe b) ref h _ href (hprobe b)).2]
      exact diag b i
    · intro b
      exact checked_list_det_ne_zero hp (trace b) (rows b) (indices b) (checked b)
  have hz : ∀ a : Sigma (fun b => Fin (n b)), ref (v' a.1 a.2) = 0 := by
    intro a
    simp only [v']
    exact (ambient_correction (probe a.1) ref h _ href (hprobe a.1)).1
  have hi' : LinearIndependent (ZMod p) (Sum.elim (fun _ : PUnit.{1} => h) (fun a : Sigma (fun b => Fin (n b)) => v' a.1 a.2)) :=
    ambient_independent _ h ref hi hz href
  have hc := hi'.fintype_card_le_finrank
  simpa [Fintype.card_sum, Fintype.card_sigma] using hc

-- If the genuine ambient mod-p Hodge space has the expected dimension,
-- the rank lower bound means the image of the integral cycle span is full.
theorem full_span_of_lower_bound
    {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] (S : Submodule K V)
    (r : Nat) (lower : r ≤ Module.finrank K S)
    (upper : Module.finrank K V ≤ r) : S = ⊤ := by
  apply Submodule.eq_top_of_finrank_eq
  exact le_antisymm S.finrank_le (upper.trans lower)

#print axioms checked_block_rank
#print axioms checked_full_rank_with_ambient
#print axioms full_span_of_lower_bound
end WST.Hodge.TamePackedAssembly
