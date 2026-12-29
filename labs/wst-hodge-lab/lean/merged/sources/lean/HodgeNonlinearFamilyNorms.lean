import HodgeIntegerProfileTransport
import HodgeNonlinearWeightedNorms
/-! Six-coordinate nonlinear integer profile laws, obtained from the
qualified local weighted-character block norms, with exact cyclic
right-block order and common-shift sign cancellation. No dense table
replay, geometric residue identification or projected rank. -/
namespace WST.Hodge.NonlinearFamilyNorms
open WST.Hodge.NonlinearIntegralBlockProfiles (Kind)
open WST.Hodge.NonlinearFamilyProfiles (Family blocks integralFamilyProfile)
open WST.Hodge.NonlinearWeightedNorms (blockValue block_norm0 block_norm1 block_norm2 block_shift_step shiftOne)
open WST.Hodge.IntegerProfileTransport (Label6 Profile residues setLabel AxisNorm CommonInvariant sum_mul plus_assoc)
open WST.Hodge.ConeFirstDifferenceLift (commonShift plus)
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000

def pairProfile (k l : Kind) (cyclic : Bool) (g : Label6) : Int :=
  -(blockValue k (g 0) (g 1) (g 2) *
    (if cyclic then blockValue l (g 5) (g 3) (g 4)
      else blockValue l (g 3) (g 4) (g 5)))

theorem pair_binding (f : Family) (g : Label6) :
    integralFamilyProfile f g = pairProfile (blocks f).1 (blocks f).2.1 (blocks f).2.2 g := by
  unfold integralFamilyProfile pairProfile WST.Hodge.NonlinearFamilyProfiles.leftIndex WST.Hodge.NonlinearFamilyProfiles.rightIndex blockValue
  split <;> rfl

theorem scaled_zero (f F : Fin 6 → Int) (c : Int) (h : ∀ t, F t = c*f t)
    (hf : (residues.map f).sum = 0) : (residues.map F).sum = 0 := by
  have he : F = fun t => c*f t := funext h
  rw [he,sum_mul,hf,Int.mul_zero]

theorem index_cases : ∀ i : Fin 6, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by decide

theorem pair_norm (k l : Kind) (cyclic : Bool) : AxisNorm (pairProfile k l cyclic) := by
  intro i g
  rcases index_cases i with h|h|h|h|h|h <;> subst i
  all_goals cases cyclic
  · refine scaled_zero (fun t => blockValue k t (g 1) (g 2)) _ (-(blockValue l (g 3) (g 4) (g 5))) ?_ (block_norm0 k (g 1) (g 2))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue k t (g 1) (g 2)) _ (-(blockValue l (g 5) (g 3) (g 4))) ?_ (block_norm0 k (g 1) (g 2))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue k (g 0) t (g 2)) _ (-(blockValue l (g 3) (g 4) (g 5))) ?_ (block_norm1 k (g 0) (g 2))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue k (g 0) t (g 2)) _ (-(blockValue l (g 5) (g 3) (g 4))) ?_ (block_norm1 k (g 0) (g 2))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue k (g 0) (g 1) t) _ (-(blockValue l (g 3) (g 4) (g 5))) ?_ (block_norm2 k (g 0) (g 1))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue k (g 0) (g 1) t) _ (-(blockValue l (g 5) (g 3) (g 4))) ?_ (block_norm2 k (g 0) (g 1))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue l t (g 4) (g 5)) _ (-(blockValue k (g 0) (g 1) (g 2))) ?_ (block_norm0 l (g 4) (g 5))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue l (g 5) t (g 4)) _ (-(blockValue k (g 0) (g 1) (g 2))) ?_ (block_norm1 l (g 5) (g 4))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue l (g 3) t (g 5)) _ (-(blockValue k (g 0) (g 1) (g 2))) ?_ (block_norm1 l (g 3) (g 5))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue l (g 5) (g 3) t) _ (-(blockValue k (g 0) (g 1) (g 2))) ?_ (block_norm2 l (g 5) (g 3))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue l (g 3) (g 4) t) _ (-(blockValue k (g 0) (g 1) (g 2))) ?_ (block_norm2 l (g 3) (g 4))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]
  · refine scaled_zero (fun t => blockValue l t (g 3) (g 4)) _ (-(blockValue k (g 0) (g 1) (g 2))) ?_ (block_norm0 l (g 3) (g 4))
    intro t
    simp [pairProfile,setLabel,Int.mul_comm,Int.neg_mul,Int.mul_neg]

theorem step_is_shift : ∀ a : Fin 6, shiftOne a = plus a 1 := by decide
theorem shift_zero : ∀ a : Fin 6, plus a 0 = a := by decide
theorem shift_next : ∀ a : Fin 6, plus a 1 = ⟨(a.val+1)%6,by omega⟩ := by decide

theorem pair_step (k l : Kind) (cyclic : Bool) (g : Label6) :
    pairProfile k l cyclic (commonShift g 1) = pairProfile k l cyclic g := by
  cases cyclic <;> simp only [pairProfile, commonShift, ← step_is_shift,
    Bool.false_eq_true, if_false, if_true, block_shift_step, Int.neg_mul, Int.mul_neg, Int.neg_neg]

theorem common_zero (g : Label6) : commonShift g 0 = g := by
  funext j
  exact shift_zero _

theorem common_comp (g : Label6) (a b : Fin 6) :
    commonShift (commonShift g a) b = commonShift g (plus a b) := by
  funext j
  exact plus_assoc _ _ _

theorem pair_common (k l : Kind) (cyclic : Bool) : CommonInvariant (pairProfile k l cyclic) := by
  intro g a
  have h0 : pairProfile k l cyclic (commonShift g 0) = pairProfile k l cyclic g := by
    rw [common_zero]
  have h1 := pair_step k l cyclic g
  have h2 : pairProfile k l cyclic (commonShift g 2) = pairProfile k l cyclic g := by
    calc
      _ = pairProfile k l cyclic (commonShift (commonShift g 1) 1) := by rw [common_comp]; rfl
      _ = pairProfile k l cyclic (commonShift g 1) := pair_step _ _ _ _
      _ = _ := h1
  have h3 : pairProfile k l cyclic (commonShift g 3) = pairProfile k l cyclic g := by
    calc
      _ = pairProfile k l cyclic (commonShift (commonShift g 2) 1) := by rw [common_comp]; rfl
      _ = pairProfile k l cyclic (commonShift g 2) := pair_step _ _ _ _
      _ = _ := h2
  have h4 : pairProfile k l cyclic (commonShift g 4) = pairProfile k l cyclic g := by
    calc
      _ = pairProfile k l cyclic (commonShift (commonShift g 3) 1) := by rw [common_comp]; rfl
      _ = pairProfile k l cyclic (commonShift g 3) := pair_step _ _ _ _
      _ = _ := h3
  have h5 : pairProfile k l cyclic (commonShift g 5) = pairProfile k l cyclic g := by
    calc
      _ = pairProfile k l cyclic (commonShift (commonShift g 4) 1) := by rw [common_comp]; rfl
      _ = pairProfile k l cyclic (commonShift g 4) := pair_step _ _ _ _
      _ = _ := h4
  rcases index_cases a with h|h|h|h|h|h <;> subst a
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5

theorem family_norm (f : Family) : AxisNorm (integralFamilyProfile f) := by
  have he := funext (pair_binding f)
  rw [he]
  exact pair_norm _ _ _

theorem family_common (f : Family) : CommonInvariant (integralFamilyProfile f) := by
  have he := funext (pair_binding f)
  rw [he]
  exact pair_common _ _ _

#print axioms pair_binding
#print axioms scaled_zero
#print axioms index_cases
#print axioms pair_norm
#print axioms step_is_shift
#print axioms shift_zero
#print axioms shift_next
#print axioms pair_step
#print axioms common_zero
#print axioms common_comp
#print axioms pair_common
#print axioms family_norm
#print axioms family_common
end WST.Hodge.NonlinearFamilyNorms
