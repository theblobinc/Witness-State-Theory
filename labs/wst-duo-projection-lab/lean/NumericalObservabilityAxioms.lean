/-
Step 453: numerical observability, abstract layer (adopted directive B.7
successor). Core Lean 4.35.0 only; no Mathlib, no custom axioms.
Content: the effective-dimension counting function on a scaled-integer
spectrum (singular values represented as naturals at a declared scale):
it is bounded by the spectrum length, antitone in the tolerance, zero on
the empty spectrum, and additive over concatenation up to the sum bound.
The float spectrum computation itself is computationally verified in the
engine (results/step453_numerical_observability.json), not claimed here.
-/

namespace DuoProj453

/-- Effective dimension: count of spectral entries strictly above tol. -/
def effDim : List Nat -> Nat -> Nat
  | [], _ => 0
  | s :: rest, tol => (if tol < s then 1 else 0) + effDim rest tol

theorem effDim_nil (tol : Nat) : effDim [] tol = 0 := rfl

theorem effDim_le_length : forall (sv : List Nat) (tol : Nat),
    effDim sv tol <= sv.length := by
  intro sv
  induction sv with
  | nil => intro tol; simp [effDim]
  | cons s rest ih =>
    intro tol
    have h := ih tol
    simp only [effDim, List.length_cons]
    by_cases h2 : tol < s <;> simp [h2] <;> omega

theorem effDim_antitone : forall (sv : List Nat) {t1 t2 : Nat},
    t1 <= t2 -> effDim sv t2 <= effDim sv t1 := by
  intro sv
  induction sv with
  | nil => intro t1 t2 _; simp [effDim]
  | cons s rest ih =>
    intro t1 t2 h
    simp only [effDim]
    have hr := ih h
    split
    next h2 =>
      split
      next h1 => omega
      next h1 =>
        have : t2 < s := h2
        have : t1 < s := by omega
        exact absurd this h1
    next h2 =>
      split
      next => omega
      next => omega

theorem effDim_append_le : forall (a b : List Nat) (tol : Nat),
    effDim (a ++ b) tol <= effDim a tol + effDim b tol := by
  intro a
  induction a with
  | nil => intro b tol; simp [effDim]
  | cons s rest ih =>
    intro b tol
    simp only [List.cons_append, effDim]
    have hr := ih b tol
    split <;> omega

theorem effDim_pos_of_mem : forall (sv : List Nat) (tol s : Nat),
    s ∈ sv -> tol < s -> 1 <= effDim sv tol := by
  intro sv
  induction sv with
  | nil => intro tol s hm; simp at hm
  | cons x rest ih =>
    intro tol s hm hlt
    simp only [effDim]
    rcases List.mem_cons.mp hm with rfl | hm2
    · rw [if_pos hlt]; omega
    · have hr := ih tol s hm2 hlt
      split <;> omega

end DuoProj453

#print axioms DuoProj453.effDim_nil
#print axioms DuoProj453.effDim_le_length
#print axioms DuoProj453.effDim_antitone
#print axioms DuoProj453.effDim_append_le
#print axioms DuoProj453.effDim_pos_of_mem
