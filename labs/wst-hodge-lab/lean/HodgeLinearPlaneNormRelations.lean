import HodgeLinearSignedWordArithmetic
import HodgeConeFirstDifferenceLift
import HodgeNonlinearWeightedNorms
/-! Generic ordinary plane integer factor norm and common shift/rebase
invariance. The 1003 actual ordinary source descriptors use just 15
distinct inverse-permutation matching patterns; endpoint coverage is
checked once per pattern. Local first-difference cancellation is
symbolic for arbitrary labels and exponents. No actual singular Pham
geometry, DFT, or projected rank theorem. -/
namespace WST.Hodge.LinearPlaneNormRelations
open WST.Hodge.TameSourceDescriptorRegistry (SeedRaw)
open WST.Hodge.LinearReferencePlaneArithmetic (Edge edgeAt edges linearSources linear_count)
open WST.Hodge.LinearSignedWordArithmetic
  (side regularFactor rawProfile chartProfile labels flattened parity rawSeedAt typed_profile_eq)
open WST.Hodge.ConeFirstDifferenceLift (plus commonShift rebase rebase_eq_shift minus)
open WST.Hodge.NonlinearWeightedNorms (residues sum_map_mul_int)
set_option maxRecDepth 16000
set_option maxHeartbeats 15000000
abbrev Label6 := Fin 6 → Fin 6

theorem side_offset (z w : Int) : side (z+w) = side (z%12+w) := by
  have h : (z+w)%12 = (z%12+w)%12 := by omega
  unfold side
  rw [h]

theorem plus_norm_fin : ∀ z : Fin 12,
    (residues.map (fun t => side (Int.ofNat z.val+2*Int.ofNat t.val))).sum = 0 := by decide
theorem minus_norm_fin : ∀ z : Fin 12,
    (residues.map (fun t => side (Int.ofNat z.val-2*Int.ofNat t.val))).sum = 0 := by decide

theorem plus_norm (z : Int) :
    (residues.map (fun t => side (z+2*Int.ofNat t.val))).sum = 0 := by
  let a : Fin 12 := ⟨(z%12).toNat,by omega⟩
  have ha : Int.ofNat a.val=z%12 := by
    change Int.ofNat (z%12).toNat=z%12
    exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide))
  have h : (fun t : Fin 6 => side (z+2*Int.ofNat t.val)) =
      (fun t => side (Int.ofNat a.val+2*Int.ofNat t.val)) := by
    funext t
    rw [ha]
    exact side_offset _ _
  rw [h]
  exact plus_norm_fin a

theorem minus_norm (z : Int) :
    (residues.map (fun t => side (z-2*Int.ofNat t.val))).sum = 0 := by
  let a : Fin 12 := ⟨(z%12).toNat,by omega⟩
  have ha : Int.ofNat a.val=z%12 := by
    change Int.ofNat (z%12).toNat=z%12
    exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide))
  have h : (fun t : Fin 6 => side (z-2*Int.ofNat t.val)) =
      (fun t => side (Int.ofNat a.val-2*Int.ofNat t.val)) := by
    funext t
    rw [ha]
    simpa [Int.sub_eq_add_neg] using side_offset z (-(2*Int.ofNat t.val))
  rw [h]
  exact minus_norm_fin a

theorem diff_shift_mod : ∀ a b c : Fin 6,
    (2*(Int.ofNat (plus a c).val-Int.ofNat (plus b c).val))%12 =
      (2*(Int.ofNat a.val-Int.ofNat b.val))%12 := by decide

theorem side_common_diff (e : Int) (a b c : Fin 6) :
    side (-e+2*(Int.ofNat (plus a c).val-Int.ofNat (plus b c).val)) =
      side (-e+2*(Int.ofNat a.val-Int.ofNat b.val)) := by
  let x : Int := 2*(Int.ofNat (plus a c).val-Int.ofNat (plus b c).val)
  let y : Int := 2*(Int.ofNat a.val-Int.ofNat b.val)
  have h : x%12=y%12 := diff_shift_mod a b c
  change side (-e+x) = side (-e+y)
  calc
    side (-e+x) = side (x+(-e)) := congrArg side (Int.add_comm _ _)
    _ = side (x%12+(-e)) := side_offset x (-e)
    _ = side (y%12+(-e)) := by rw [h]
    _ = side (y+(-e)) := (side_offset y (-e)).symm
    _ = side (-e+y) := congrArg side (Int.add_comm _ _)

def endpoint (n : Nat) : Fin 6 := ⟨n%6,by omega⟩

theorem factor_common_shift (e : Edge) (g : Label6) (a : Fin 6) :
    regularFactor e (labels (commonShift g a)) = regularFactor e (labels g) :=
  side_common_diff e.2.2 (g (endpoint e.1)) (g (endpoint e.2.1)) a

theorem raw_common_shift (es : List Edge) (g : Label6) (a : Fin 6) :
    rawProfile es (labels (commonShift g a)) = rawProfile es (labels g) := by
  have h : (fun e : Edge => regularFactor e (labels (commonShift g a))) =
      (fun e => regularFactor e (labels g)) := funext (fun e => factor_common_shift e g a)
  unfold rawProfile
  rw [h]

theorem raw_rebase (es : List Edge) (g : Label6) :
    rawProfile es (labels (rebase g)) = rawProfile es (labels g) := by
  rw [rebase_eq_shift,raw_common_shift]

#print axioms side_offset
#print axioms plus_norm_fin
#print axioms minus_norm_fin
#print axioms plus_norm
#print axioms minus_norm
#print axioms diff_shift_mod
#print axioms side_common_diff
#print axioms factor_common_shift
#print axioms raw_common_shift
#print axioms raw_rebase

def setLabel (g : Label6) (i t : Fin 6) : Label6 :=
  fun j => if j = i then t else g j

def Active (e : Edge) (i : Fin 6) : Prop :=
  (endpoint e.1 = i ∧ endpoint e.2.1 ≠ i) ∨
  (endpoint e.1 ≠ i ∧ endpoint e.2.1 = i)

def Inactive (e : Edge) (i : Fin 6) : Prop :=
  endpoint e.1 ≠ i ∧ endpoint e.2.1 ≠ i

instance (e : Edge) (i : Fin 6) : Decidable (Active e i) := by unfold Active; infer_instance
instance (e : Edge) (i : Fin 6) : Decidable (Inactive e i) := by unfold Inactive; infer_instance

theorem inactive_factor (e : Edge) (i : Fin 6) (g : Label6) (t : Fin 6) (h : Inactive e i) :
    regularFactor e (labels (setLabel g i t)) = regularFactor e (labels g) := by
  change side (-e.2.2+2*(Int.ofNat (setLabel g i t (endpoint e.1)).val -
    Int.ofNat (setLabel g i t (endpoint e.2.1)).val)) =
    side (-e.2.2+2*(Int.ofNat (g (endpoint e.1)).val - Int.ofNat (g (endpoint e.2.1)).val))
  simp [setLabel,h.1,h.2]

theorem active_factor_norm (e : Edge) (i : Fin 6) (g : Label6) (h : Active e i) :
    (residues.map (fun t => regularFactor e (labels (setLabel g i t)))).sum = 0 := by
  rcases h with ⟨hl,hr⟩|⟨hl,hr⟩
  · let z : Int := -e.2.2 - 2*Int.ofNat (g (endpoint e.2.1)).val
    have hf : (fun t : Fin 6 => regularFactor e (labels (setLabel g i t))) =
        (fun t => side (z+2*Int.ofNat t.val)) := by
      funext t
      change side (-e.2.2+2*(Int.ofNat (setLabel g i t (endpoint e.1)).val -
        Int.ofNat (setLabel g i t (endpoint e.2.1)).val)) = _
      simp only [setLabel,hl,hr,if_true,if_false]
      unfold z
      congr 1
      omega
    rw [hf]
    exact plus_norm z
  · let z : Int := -e.2.2 + 2*Int.ofNat (g (endpoint e.1)).val
    have hf : (fun t : Fin 6 => regularFactor e (labels (setLabel g i t))) =
        (fun t => side (z-2*Int.ofNat t.val)) := by
      funext t
      change side (-e.2.2+2*(Int.ofNat (setLabel g i t (endpoint e.1)).val -
        Int.ofNat (setLabel g i t (endpoint e.2.1)).val)) = _
      simp only [setLabel,hl,hr,if_true,if_false]
      unfold z
      congr 1
      omega
    rw [hf]
    exact minus_norm z

def AxisCase (e0 e1 e2 : Edge) (i : Fin 6) : Prop :=
  (Active e0 i ∧ Inactive e1 i ∧ Inactive e2 i) ∨
  (Inactive e0 i ∧ Active e1 i ∧ Inactive e2 i) ∨
  (Inactive e0 i ∧ Inactive e1 i ∧ Active e2 i)

instance (e0 e1 e2 : Edge) (i : Fin 6) : Decidable (AxisCase e0 e1 e2 i) := by
  unfold AxisCase
  infer_instance

theorem scaled_zero (f F : Fin 6 → Int) (c : Int) (h : ∀ t, F t = c*f t)
    (hf : (residues.map f).sum=0) : (residues.map F).sum=0 := by
  have he : F = fun t => c*f t := funext h
  rw [he,sum_map_mul_int,hf]
  simp

theorem triple_norm (e0 e1 e2 : Edge) (i : Fin 6) (g : Label6)
    (h : AxisCase e0 e1 e2 i) :
    (residues.map (fun t => rawProfile [e0,e1,e2] (labels (setLabel g i t)))).sum=0 := by
  rcases h with ⟨h0,h1,h2⟩|⟨h0,h1,h2⟩|⟨h0,h1,h2⟩
  · refine scaled_zero (fun t => regularFactor e0 (labels (setLabel g i t))) _
      (-parity (flattened [e0,e1,e2])*regularFactor e1 (labels g)*regularFactor e2 (labels g)) ?_
      (active_factor_norm e0 i g h0)
    intro t
    simp only [rawProfile,List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,mul_one,
      inactive_factor e1 i g t h1,inactive_factor e2 i g t h2]
    ac_rfl
  · refine scaled_zero (fun t => regularFactor e1 (labels (setLabel g i t))) _
      (-parity (flattened [e0,e1,e2])*regularFactor e0 (labels g)*regularFactor e2 (labels g)) ?_
      (active_factor_norm e1 i g h1)
    intro t
    simp only [rawProfile,List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,mul_one,
      inactive_factor e0 i g t h0,inactive_factor e2 i g t h2]
    ac_rfl
  · refine scaled_zero (fun t => regularFactor e2 (labels (setLabel g i t))) _
      (-parity (flattened [e0,e1,e2])*regularFactor e0 (labels g)*regularFactor e1 (labels g)) ?_
      (active_factor_norm e2 i g h2)
    intro t
    simp only [rawProfile,List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,mul_one,
      inactive_factor e0 i g t h0,inactive_factor e1 i g t h1]
    ac_rfl

#print axioms inactive_factor
#print axioms active_factor_norm
#print axioms scaled_zero
#print axioms triple_norm

-- The endpoints depend only on the permutation, not on the translate
-- phases. These 15 exact patterns cover all 1003 physical source rows.
def ordinaryPermutations : List (List Nat) := [
  [0,1,2,3,4,5],
  [0,1,2,4,3,5],
  [0,1,2,4,5,3],
  [0,2,1,3,4,5],
  [0,2,1,4,3,5],
  [0,2,1,4,5,3],
  [0,2,3,1,4,5],
  [0,2,3,4,1,5],
  [0,2,3,4,5,1],
  [0,2,4,1,3,5],
  [0,2,4,1,5,3],
  [0,2,4,3,1,5],
  [0,2,4,3,5,1],
  [0,2,4,5,1,3],
  [0,2,4,5,3,1]
]

def representative (p : List Nat) : SeedRaw := ⟨.linear,p,0⟩
def axisAt (s : SeedRaw) (i : Fin 6) : Prop :=
  AxisCase (edgeAt s 0) (edgeAt s 2) (edgeAt s 4) i

instance (s : SeedRaw) (i : Fin 6) : Decidable (axisAt s i) := by unfold axisAt; infer_instance

theorem permutation_count : ordinaryPermutations.length = 15 := by decide

theorem all_permutation_members :
    linearSources.all (fun r => decide (r.2.permutation ∈ ordinaryPermutations)) = true := by decide

theorem all_representative_axes :
    ordinaryPermutations.all (fun p => decide (∀ i : Fin 6, axisAt (representative p) i)) = true := by decide

theorem actual_axis (j : Fin 1003) (i : Fin 6) : axisAt (rawSeedAt j) i := by
  let k : Fin linearSources.length := ⟨j.val,by rw [linear_count]; exact j.isLt⟩
  let r := linearSources.get k
  have h := (List.all_eq_true.mp all_permutation_members) r (List.get_mem _ k)
  have hp : r.2.permutation ∈ ordinaryPermutations := of_decide_eq_true h
  have h' := (List.all_eq_true.mp all_representative_axes) _ hp
  have ha : ∀ i : Fin 6, axisAt (representative r.2.permutation) i := of_decide_eq_true h'
  exact ha i

theorem ordinary_raw_norm (j : Fin 1003) (i : Fin 6) (g : Label6) :
    (residues.map (fun t => rawProfile (edges (rawSeedAt j)) (labels (setLabel g i t)))).sum = 0 :=
  triple_norm _ _ _ i g (actual_axis j i)

theorem ordinary_chart_norm (j : Fin 1003) (i : Fin 6) (g : Label6) :
    (residues.map (fun t => chartProfile (edges (rawSeedAt j)) (labels (setLabel g i t)))).sum = 0 := by
  have h : (fun t : Fin 6 => chartProfile (edges (rawSeedAt j)) (labels (setLabel g i t))) =
      (fun t => rawProfile (edges (rawSeedAt j)) (labels (setLabel g i t))) :=
    funext (fun t => typed_profile_eq j (setLabel g i t))
  rw [h]
  exact ordinary_raw_norm j i g

theorem ordinary_chart_rebase (j : Fin 1003) (g : Label6) :
    chartProfile (edges (rawSeedAt j)) (labels (rebase g)) =
      chartProfile (edges (rawSeedAt j)) (labels g) := by
  rw [typed_profile_eq,typed_profile_eq,raw_rebase]

#print axioms permutation_count
#print axioms all_permutation_members
#print axioms all_representative_axes
#print axioms actual_axis
#print axioms ordinary_raw_norm
#print axioms ordinary_chart_norm
#print axioms ordinary_chart_rebase
end WST.Hodge.LinearPlaneNormRelations
