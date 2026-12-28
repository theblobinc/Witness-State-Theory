import HodgeNonlinearFamilyProfiles
import Mathlib.Data.List.Nodup
/-! Symbolic upstream nonlinear block coordinate norm and common shift
laws, using the 19 already-qualified weighted characters and odd
coefficient arithmetic. Only 30 local frequency/offset cases are
needed for each unit coefficient; no dense profile table replay.
Actual singular/Pham relations, geometric residue correspondence,
projected field DFT and rank remain separate. -/
namespace WST.Hodge.NonlinearWeightedNorms
open WST.Hodge.NonlinearIntegralBlockProfiles
open WST.Hodge.NonlinearFamilyProfiles (integerAt indexOf index_exact block_pointwise)
set_option maxRecDepth 12000
set_option maxHeartbeats 10000000

def residues : List (Fin 6) := List.ofFn id
def shiftOne (a : Fin 6) : Fin 6 := ⟨(a.val+1)%6,by omega⟩
def shiftThree (a : Fin 6) : Fin 6 := ⟨(a.val+3)%6,by omega⟩

def phaseAt (t : Datum) (a b c : Fin 6) : Fin 6 :=
  let u := character t.power
  ⟨(u.1*a.val+u.2.1*b.val+u.2.2*c.val)%6,by omega⟩

def termPair (t : Datum) (a b c : Fin 6) : Odd :=
  rotateOdd t.weighted (phaseAt t a b c).val

def termValue (t : Datum) (a b c : Fin 6) : Int := (termPair t a b c).2
def weightedBlock (k : Kind) (a b c : Fin 6) : Int :=
  ((data k).map (fun t => termValue t a b c)).sum
def blockValue (k : Kind) (a b c : Fin 6) : Int :=
  integerAt k (indexOf a b c)

theorem sum_map_add_int {α : Type} (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [ih,Int.add_assoc,Int.add_left_comm,Int.add_comm]

theorem sum_map_mul_int {α : Type} (xs : List α) (a : Int) (f : α → Int) :
    (xs.map (fun x => a*f x)).sum = a*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Int.mul_add]

theorem sum_terms_zero {α β : Type} (xs : List α) (ys : List β)
    (f : α → β → Int) (h : ∀ x ∈ xs, (ys.map (f x)).sum = 0) :
    (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh : ∀ z ∈ xs, (ys.map (f z)).sum = 0 :=
      fun z hz => h z (by simp [hz])
    simp only [List.map_cons,List.sum_cons]
    rw [sum_map_add_int,hx,ih hh]
    simp

theorem sum_map_neg_of {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = -g x) : (xs.map f).sum = -(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh : ∀ z ∈ xs, f z = -g z := fun z hz => h z (by simp [hz])
    simp [hx,ih hh,Int.neg_add]

theorem fold_snd {α : Type} (xs : List α) (f : α → Odd) (acc : Odd) :
    (xs.foldl (fun p t => (p.1+(f t).1,p.2+(f t).2)) acc).2 =
      acc.2+(xs.map (fun t => (f t).2)).sum := by
  induction xs generalizing acc with
  | nil => simp
  | cons t ts ih =>
    simp [List.foldl_cons,ih,Int.add_assoc]

theorem index_decode0 : ∀ a b c : Fin 6, (indexOf a b c).val/36 = a.val := by decide
theorem index_decode1 : ∀ a b c : Fin 6, (indexOf a b c).val/6%6 = b.val := by decide
theorem index_decode2 : ∀ a b c : Fin 6, (indexOf a b c).val%6 = c.val := by decide

theorem weighted_eq (k : Kind) (a b c : Fin 6) :
    weightedBlock k a b c = 1296*blockValue k a b c := by
  have h := congrArg Prod.snd (block_pointwise k (indexOf a b c))
  change (profileSum k (indexOf a b c).val).2 = 1296*blockValue k a b c at h
  unfold profileSum at h
  rw [index_decode0,index_decode1,index_decode2] at h
  have hf := fold_snd (data k) (fun t => termPair t a b c) (0,0)
  change ((data k).foldl (fun p t => (p.1+(termPair t a b c).1,p.2+(termPair t a b c).2)) (0,0)).2 =
    1296*blockValue k a b c at h
  rw [hf] at h
  simpa [weightedBlock,termValue] using h

#print axioms sum_map_add_int
#print axioms sum_map_mul_int
#print axioms sum_terms_zero
#print axioms sum_map_neg_of
#print axioms fold_snd
#print axioms index_decode0
#print axioms index_decode1
#print axioms index_decode2
#print axioms weighted_eq

-- Unit coefficient cancellation across a nonzero frequency in Z/6.
def affinePhase (a : Fin 5) (b t : Fin 6) : Nat :=
  ((a.val+1)*t.val+b.val)%6

theorem unitA_norm : ∀ a : Fin 5, ∀ b : Fin 6,
    (residues.map (fun t => (rotateOdd (1,0) (affinePhase a b t)).2)).sum = 0 := by decide
theorem unitB_norm : ∀ a : Fin 5, ∀ b : Fin 6,
    (residues.map (fun t => (rotateOdd (0,1) (affinePhase a b t)).2)).sum = 0 := by decide

theorem rotate_snd_linear (w : Odd) (j : Nat) :
    (rotateOdd w j).2 = w.1*(rotateOdd (1,0) j).2 + w.2*(rotateOdd (0,1) j).2 := by
  simp [rotateOdd]

theorem local_axis_norm (w : Odd) (a : Fin 5) (b : Fin 6) :
    (residues.map (fun t => (rotateOdd w (affinePhase a b t)).2)).sum = 0 := by
  simp only [rotate_snd_linear w]
  rw [sum_map_add_int,sum_map_mul_int,sum_map_mul_int,unitA_norm,unitB_norm]
  simp

theorem valid_term_power (k : Kind) (t : Datum) (h : t ∈ data k) :
    t.power.1 < 5 ∧ t.power.2.1 < 5 ∧ t.power.2.2 < 5 ∧
      t.power.1+t.power.2.1+t.power.2.2=6 := by
  have hk : k ∈ kinds := by cases k <;> decide
  have hv := (List.all_eq_true.mp all_powers_valid) k hk
  have ht := (List.all_eq_true.mp hv) t h
  unfold validPower at ht
  exact of_decide_eq_true ht

theorem mod_offset (u v w : Nat) : (u+v+w)%6 = (u+(v+w)%6)%6 := by omega

theorem term_norm0 (k : Kind) (t : Datum) (h : t ∈ data k) (b c : Fin 6) :
    (residues.map (fun a => termValue t a b c)).sum = 0 := by
  have hv := valid_term_power k t h
  let freq : Fin 5 := ⟨t.power.1,hv.1⟩
  let off : Fin 6 := ⟨((t.power.2.1+1)*b.val+(t.power.2.2+1)*c.val)%6,by omega⟩
  have eq : ∀ a : Fin 6, (phaseAt t a b c).val = affinePhase freq off a := by
    intro a
    change ((t.power.1+1)*a.val+(t.power.2.1+1)*b.val+(t.power.2.2+1)*c.val)%6 = _
    exact mod_offset _ _ _
  simp only [termValue,termPair,eq]
  exact local_axis_norm t.weighted freq off

theorem term_norm1 (k : Kind) (t : Datum) (h : t ∈ data k) (a c : Fin 6) :
    (residues.map (fun b => termValue t a b c)).sum = 0 := by
  have hv := valid_term_power k t h
  let freq : Fin 5 := ⟨t.power.2.1,hv.2.1⟩
  let off : Fin 6 := ⟨((t.power.1+1)*a.val+(t.power.2.2+1)*c.val)%6,by omega⟩
  have eq : ∀ b : Fin 6, (phaseAt t a b c).val = affinePhase freq off b := by
    intro b
    change ((t.power.1+1)*a.val+(t.power.2.1+1)*b.val+(t.power.2.2+1)*c.val)%6 = _
    rw [Nat.add_comm ((t.power.1+1)*a.val) ((t.power.2.1+1)*b.val)]
    exact mod_offset _ _ _
  simp only [termValue,termPair,eq]
  exact local_axis_norm t.weighted freq off

theorem term_norm2 (k : Kind) (t : Datum) (h : t ∈ data k) (a b : Fin 6) :
    (residues.map (fun c => termValue t a b c)).sum = 0 := by
  have hv := valid_term_power k t h
  let freq : Fin 5 := ⟨t.power.2.2,hv.2.2.1⟩
  let off : Fin 6 := ⟨((t.power.1+1)*a.val+(t.power.2.1+1)*b.val)%6,by omega⟩
  have eq : ∀ c : Fin 6, (phaseAt t a b c).val = affinePhase freq off c := by
    intro c
    change ((t.power.1+1)*a.val+(t.power.2.1+1)*b.val+(t.power.2.2+1)*c.val)%6 = _
    rw [Nat.add_comm (((t.power.1+1)*a.val)+((t.power.2.1+1)*b.val)) ((t.power.2.2+1)*c.val)]
    rw [← Nat.add_assoc]
    exact mod_offset _ _ _
  simp only [termValue,termPair,eq]
  exact local_axis_norm t.weighted freq off

theorem block_norm0 (k : Kind) (b c : Fin 6) :
    (residues.map (fun a => blockValue k a b c)).sum = 0 := by
  have h : (residues.map (fun a => weightedBlock k a b c)).sum = 0 :=
    sum_terms_zero (data k) residues (fun t a => termValue t a b c) (fun t ht => term_norm0 k t ht b c)
  simp only [weighted_eq] at h
  rw [sum_map_mul_int] at h
  omega

theorem block_norm1 (k : Kind) (a c : Fin 6) :
    (residues.map (fun b => blockValue k a b c)).sum = 0 := by
  have h : (residues.map (fun b => weightedBlock k a b c)).sum = 0 :=
    sum_terms_zero (data k) residues (fun t b => termValue t a b c) (fun t ht => term_norm1 k t ht a c)
  simp only [weighted_eq] at h
  rw [sum_map_mul_int] at h
  omega

theorem block_norm2 (k : Kind) (a b : Fin 6) :
    (residues.map (fun c => blockValue k a b c)).sum = 0 := by
  have h : (residues.map (fun c => weightedBlock k a b c)).sum = 0 :=
    sum_terms_zero (data k) residues (fun t c => termValue t a b c) (fun t ht => term_norm2 k t ht a b)
  simp only [weighted_eq] at h
  rw [sum_map_mul_int] at h
  have hh : (1296 : Int) * (residues.map (fun c => blockValue k a b c)).sum = 0 := h
  omega

#print axioms unitA_norm
#print axioms unitB_norm
#print axioms rotate_snd_linear
#print axioms local_axis_norm
#print axioms valid_term_power
#print axioms mod_offset
#print axioms term_norm0
#print axioms term_norm1
#print axioms term_norm2
#print axioms block_norm0
#print axioms block_norm1
#print axioms block_norm2

-- Uniform common shift adds 9 to each of the 19 actual block character
-- phases. Verify on their small phase data, not on any profile value.
def PhaseLaw (t : Datum) : Prop :=
  ∀ a b c : Fin 6, phaseAt t (shiftOne a) (shiftOne b) (shiftOne c) =
    shiftThree (phaseAt t a b c)
instance (t : Datum) : Decidable (PhaseLaw t) := by unfold PhaseLaw; infer_instance

theorem phase_laws (k : Kind) : (data k).all (fun t => decide (PhaseLaw t)) = true := by
  cases k <;> decide

theorem rotA_shift : ∀ p : Fin 6,
    (rotateOdd (1,0) (shiftThree p).val).2 = -(rotateOdd (1,0) p.val).2 := by decide
theorem rotB_shift : ∀ p : Fin 6,
    (rotateOdd (0,1) (shiftThree p).val).2 = -(rotateOdd (0,1) p.val).2 := by decide

theorem rotate_shift_snd (w : Odd) (p : Fin 6) :
    (rotateOdd w (shiftThree p).val).2 = -(rotateOdd w p.val).2 := by
  rw [rotate_snd_linear w (shiftThree p).val,rotate_snd_linear w p.val,rotA_shift,rotB_shift]
  simp only [Int.mul_neg]
  omega

theorem block_shift_step (k : Kind) (a b c : Fin 6) :
    blockValue k (shiftOne a) (shiftOne b) (shiftOne c) = -blockValue k a b c := by
  have hw : weightedBlock k (shiftOne a) (shiftOne b) (shiftOne c) =
      -weightedBlock k a b c := by
    unfold weightedBlock
    apply sum_map_neg_of
    intro t ht
    have ht' : PhaseLaw t := of_decide_eq_true ((List.all_eq_true.mp (phase_laws k)) t ht)
    unfold PhaseLaw at ht'
    simp only [termValue,termPair,ht' a b c]
    exact rotate_shift_snd _ _
  simp only [weighted_eq] at hw
  omega

#print axioms phase_laws
#print axioms rotA_shift
#print axioms rotB_shift
#print axioms rotate_shift_snd
#print axioms block_shift_step
end WST.Hodge.NonlinearWeightedNorms
