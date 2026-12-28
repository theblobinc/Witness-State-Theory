import Mathlib.Data.List.Nodup
import Mathlib.Logic.Equiv.Basic
import HodgeConeFirstDifferenceLift
/-! Integer profile norm transport under finite coordinate permutation,
phase translation, homogeneous shift and scalar sign. Pure finite label
arithmetic, not the actual singular Pham or field-character action. -/
namespace WST.Hodge.IntegerProfileTransport
open WST.Hodge.ConeFirstDifferenceLift (plus minus commonShift rebase rebase_eq_shift)
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
abbrev Label6 := Fin 6 → Fin 6
abbrev Profile := Label6 → Int
def residues : List (Fin 6) := List.ofFn id
def setLabel (g : Label6) (i t : Fin 6) : Label6 :=
  fun j => if j = i then t else g j
def AxisNorm (f : Profile) : Prop :=
  ∀ i g, (residues.map (fun t => f (setLabel g i t))).sum = 0
def CommonInvariant (f : Profile) : Prop :=
  ∀ g a, f (commonShift g a) = f g

theorem plus_comm : ∀ a b : Fin 6, plus a b = plus b a := by decide
theorem plus_assoc : ∀ a b c : Fin 6, plus (plus a b) c = plus a (plus b c) := by decide
theorem phase_shift : ∀ a b c : Fin 6, plus (plus a b) c = plus (plus a c) b := by decide
theorem phase_perm : ∀ a : Fin 6, (residues.map (fun t => plus t a)).Perm residues := by decide
theorem neg_phase_perm : (residues.map (fun t => minus 0 t)).Perm residues := by decide

theorem perm_sum_map {α : Type} {xs ys : List α} (h : xs.Perm ys) (f : α → Int) :
    (xs.map f).sum = (ys.map f).sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp [Int.add_assoc,Int.add_comm,Int.add_left_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem phase_sum (f : Fin 6 → Int) (a : Fin 6) :
    (residues.map (fun t => f (plus t a))).sum = (residues.map f).sum := by
  have h := perm_sum_map (phase_perm a) f
  rw [List.map_map] at h
  exact h

theorem neg_phase_sum (f : Fin 6 → Int) :
    (residues.map (fun t => f (minus 0 t))).sum = (residues.map f).sum := by
  have h := perm_sum_map neg_phase_perm f
  rw [List.map_map] at h
  exact h

def affine (p : Fin 6 ≃ Fin 6) (a : Label6) (g : Label6) : Label6 :=
  fun j => plus (g (p j)) (a j)

theorem affine_setLabel (p : Fin 6 ≃ Fin 6) (a g : Label6) (i t : Fin 6) :
    affine p a (setLabel g i t) =
      setLabel (affine p a g) (p.symm i) (plus t (a (p.symm i))) := by
  funext j
  by_cases h : j = p.symm i
  · subst j
    simp [affine,setLabel]
  · have hp : p j ≠ i := by
      intro e
      apply h
      calc
        j = p.symm (p j) := (p.symm_apply_apply j).symm
        _ = p.symm i := congrArg p.symm e
    simp [affine,setLabel,h,hp]

theorem affine_commonShift (p : Fin 6 ≃ Fin 6) (a g : Label6) (t : Fin 6) :
    affine p a (commonShift g t) = commonShift (affine p a g) t := by
  funext j
  exact phase_shift _ _ _

theorem affine_norm (f : Profile) (h : AxisNorm f) (p : Fin 6 ≃ Fin 6) (a : Label6) :
    AxisNorm (fun g => f (affine p a g)) := by
  intro i g
  change (residues.map (fun t => f (affine p a (setLabel g i t)))).sum = 0
  have he : (fun t : Fin 6 => f (affine p a (setLabel g i t))) =
      (fun t => f (setLabel (affine p a g) (p.symm i) (plus t (a (p.symm i))))) := by
    funext t
    rw [affine_setLabel]
  rw [he]
  calc
    _ = (residues.map (fun t => f (setLabel (affine p a g) (p.symm i) t))).sum :=
      phase_sum (fun t => f (setLabel (affine p a g) (p.symm i) t)) (a (p.symm i))
    _ = 0 := h _ _

theorem affine_common (f : Profile) (h : CommonInvariant f) (p : Fin 6 ≃ Fin 6) (a : Label6) :
    CommonInvariant (fun g => f (affine p a g)) := by
  intro g t
  change f (affine p a (commonShift g t)) = f (affine p a g)
  rw [affine_commonShift]
  exact h _ _

theorem rebase_invariant (f : Profile) (h : CommonInvariant f) (g : Label6) :
    f (rebase g) = f g := by
  rw [rebase_eq_shift]
  exact h _ _

theorem sum_mul (xs : List (Fin 6)) (c : Int) (f : Fin 6 → Int) :
    (xs.map (fun t => c * f t)).sum = c * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Int.mul_add]

theorem scale_norm (f : Profile) (h : AxisNorm f) (c : Int) :
    AxisNorm (fun g => c*f g) := by
  intro i g
  rw [sum_mul,h i g,Int.mul_zero]

theorem scale_common (f : Profile) (h : CommonInvariant f) (c : Int) :
    CommonInvariant (fun g => c*f g) := by
  intro g t
  change c*f (commonShift g t) = c*f g
  rw [h g t]

theorem affine_rebase_norm (f : Profile) (hn : AxisNorm f) (hc : CommonInvariant f)
    (p : Fin 6 ≃ Fin 6) (a : Label6) (c : Int) :
    AxisNorm (fun g => c*f (rebase (affine p a g))) := by
  have he : (fun g => c*f (rebase (affine p a g))) =
      (fun g => c*f (affine p a g)) := funext (fun g => congrArg (fun z => c*z) (rebase_invariant f hc _))
  rw [he]
  exact scale_norm _ (affine_norm _ hn p a) c

theorem affine_rebase_common (f : Profile) (hc : CommonInvariant f)
    (p : Fin 6 ≃ Fin 6) (a : Label6) (c : Int) :
    CommonInvariant (fun g => c*f (rebase (affine p a g))) := by
  have he : (fun g => c*f (rebase (affine p a g))) =
      (fun g => c*f (affine p a g)) := funext (fun g => congrArg (fun z => c*z) (rebase_invariant f hc _))
  rw [he]
  exact scale_common _ (affine_common _ hc p a) c

#print axioms plus_comm
#print axioms plus_assoc
#print axioms phase_shift
#print axioms phase_perm
#print axioms neg_phase_perm
#print axioms perm_sum_map
#print axioms phase_sum
#print axioms neg_phase_sum
#print axioms affine_setLabel
#print axioms affine_commonShift
#print axioms affine_norm
#print axioms affine_common
#print axioms rebase_invariant
#print axioms sum_mul
#print axioms scale_norm
#print axioms scale_common
#print axioms affine_rebase_norm
#print axioms affine_rebase_common
end WST.Hodge.IntegerProfileTransport
