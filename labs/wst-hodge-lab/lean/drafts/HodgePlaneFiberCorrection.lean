import Std

/-! Unqualified draft: one explicit six-plane cycle supplies the
primitive-zero, reference-one correction needed by the endpoint.
The actual cycle/plane comparison is a separate geometric premise. -/
namespace HodgePlaneFiberCorrection
def sum6 (f : Fin 6 → Int) : Int :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5

def oddSide (e : Nat) : Int :=
  if e % 12 = 1 then 1 else if e % 12 = 11 then -1 else 0

def phaseSide (reverse : Bool) (offset j : Fin 6) : Int :=
  oddSide (1 + 2 * (offset.val + (if reverse then 6-j.val else j.val)))

def referenceGram (k j : Fin 6) : Int := if j = k then 21 else -4

theorem six_phase_cancels : ∀ (reverse : Bool) (offset : Fin 6),
    sum6 (phaseSide reverse offset) = 0 := by decide

theorem six_reference_one : ∀ k : Fin 6, sum6 (referenceGram k) = 1 := by decide

theorem add_scaled_sum (c : Int) (f : Fin 6 → Int) :
    sum6 (fun j => c * f j) = c * sum6 f := by
  simp [sum6, Int.mul_add]

theorem six_primitive_zero (c : Int) (reverse : Bool) (offset : Fin 6) :
    sum6 (fun j => c * phaseSide reverse offset j) = 0 := by
  rw [add_scaled_sum, six_phase_cancels]
  simp

-- Pure evaluation consequence for the sum of six named plane classes,
-- when the actual plane topology and intersection formulas are bound.
theorem six_plane_correction {G : Type}
    (primitive : Fin 6 → G → Int) (reference : Fin 6 → Int)
    (coefficient : G → Int) (offset : G → Fin 6) (reverse : G → Bool)
    (k : Fin 6)
    (hp : ∀ j g, primitive j g =
      coefficient g * phaseSide (reverse g) (offset g) j)
    (hr : ∀ j, reference j = referenceGram k j) :
    (∀ g, sum6 (fun j => primitive j g) = 0) ∧ sum6 reference = 1 := by
  constructor
  · intro g
    have e : (fun j => primitive j g) =
        (fun j => coefficient g * phaseSide (reverse g) (offset g) j) :=
      funext fun j => hp j g
    rw [e]
    exact six_primitive_zero (coefficient g) (reverse g) (offset g)
  · rw [funext hr]
    exact six_reference_one k

#print axioms six_phase_cancels
#print axioms six_reference_one
#print axioms add_scaled_sum
#print axioms six_primitive_zero
#print axioms six_plane_correction
end HodgePlaneFiberCorrection
