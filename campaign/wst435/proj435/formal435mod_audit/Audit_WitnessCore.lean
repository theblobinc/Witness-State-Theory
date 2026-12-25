/-
Restricted algebraic core for WST Rev 5.
Lean 4 + Mathlib. Build with `lake env lean WitnessCore.lean` in a
compatible Mathlib project. See STATUS.md for actual compilation status.
No axioms beyond the supplied hypotheses are added here.
-/
import Mathlib.Tactic

namespace WitnessStateTheory

universe u v w z

structure Codec (X : Type u) (C : Type v) where
  encode : X → C
  decode : C → X
  decode_encode : ∀ x, decode (encode x) = x
  encode_decode : ∀ c, encode (decode c) = c

variable {X : Type u} {Y : Type v} {Z : Type w}
variable {CX : Type u} {CY : Type v} {CZ : Type w}

def transport (eX : Codec X CX) (eY : Codec Y CY) (f : X → Y) : CX → CY :=
  fun c => eY.encode (f (eX.decode c))

theorem decode_transport (eX : Codec X CX) (eY : Codec Y CY) (f : X → Y) (c : CX) :
    eY.decode (transport eX eY f c) = f (eX.decode c) := by
  exact eY.decode_encode _

theorem transport_comp (eX : Codec X CX) (eY : Codec Y CY) (eZ : Codec Z CZ)
    (f : X → Y) (g : Y → Z) :
    transport eX eZ (g ∘ f) = transport eY eZ g ∘ transport eX eY f := by
  funext c
  simp only [transport, Function.comp_apply, eY.decode_encode]

def transport₂ (eX : Codec X CX) (eY : Codec Y CY) (eZ : Codec Z CZ)
    (f : X → Y → Z) : CX → CY → CZ :=
  fun c d => eZ.encode (f (eX.decode c) (eY.decode d))

theorem decode_transport₂ (eX : Codec X CX) (eY : Codec Y CY) (eZ : Codec Z CZ)
    (f : X → Y → Z) (c : CX) (d : CY) :
    eZ.decode (transport₂ eX eY eZ f c d) = f (eX.decode c) (eY.decode d) := by
  exact eZ.decode_encode _

def descend (s : Setoid X) (obs : X → Y)
    (inv : ∀ a b : X, s.r a b → obs a = obs b) : Quotient s → Y :=
  Quotient.lift obs inv

theorem descend_mk (s : Setoid X) (obs : X → Y)
    (inv : ∀ a b : X, s.r a b → obs a = obs b) (x : X) :
    descend s obs inv (Quotient.mk s x) = obs x := rfl

theorem descend_unique (s : Setoid X) (obs : X → Y)
    (inv : ∀ a b : X, s.r a b → obs a = obs b) (g : Quotient s → Y)
    (hg : ∀ x : X, g (Quotient.mk s x) = obs x) : g = descend s obs inv := by
  funext a
  refine Quotient.inductionOn a ?_
  intro x
  exact hg x

-- A one-carrier algebraic abstraction. Q represents the total differential;
-- grade restrictions and analytic hypotheses are external to this interface.
section Projection
variable {V : Type u} [AddCommGroup V]
variable (Q P h : V →+ V)

def IsCycle (x : V) : Prop := Q x = 0

def IsBoundary (x : V) : Prop := ∃ y : V, Q y = x

theorem projected_cycle (qp : ∀ x : V, Q (P x) = 0) (x : V) :
    IsCycle Q (P x) := qp x

theorem projected_boundary_zero (pq : ∀ x : V, P (Q x) = 0)
    (x : V) (hx : IsBoundary Q x) : P x = 0 := by
  obtain ⟨y, hy⟩ := hx
  rw [← hy]
  exact pq y

theorem representative_difference
    (homotopy : ∀ x : V, x - P x = Q (h x) + h (Q x))
    (x : V) (hx : IsCycle Q x) : IsBoundary Q (x - P x) := by
  refine ⟨h x, ?_⟩
  have hx' : Q x = 0 := hx
  rw [homotopy, hx', map_zero, add_zero]

theorem projected_equal_of_boundary (pq : ∀ x : V, P (Q x) = 0)
    (x y : V) (hb : IsBoundary Q (x - y)) : P x = P y := by
  have hh : P (x - y) = 0 := projected_boundary_zero Q P pq (x - y) hb
  rw [map_sub] at hh
  exact sub_eq_zero.mp hh

end Projection
end WitnessStateTheory
#print axioms WitnessStateTheory.decode_transport
#print axioms WitnessStateTheory.transport_comp
#print axioms WitnessStateTheory.decode_transport₂
#print axioms WitnessStateTheory.descend_mk
#print axioms WitnessStateTheory.descend_unique
#print axioms WitnessStateTheory.projected_cycle
#print axioms WitnessStateTheory.projected_boundary_zero
#print axioms WitnessStateTheory.representative_difference
#print axioms WitnessStateTheory.projected_equal_of_boundary
