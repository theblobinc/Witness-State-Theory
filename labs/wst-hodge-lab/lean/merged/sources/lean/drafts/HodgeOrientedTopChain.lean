import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Logic.Relation

/-! The top-chain calculation for a finite, coherently oriented, closed
triangulated manifold. The two-facet incidences and dual-graph connectivity
are explicit premises. Actual triangulation, geometric orientation and
simplicial/singular comparison are not supplied by this draft. -/
namespace WST.Hodge.OrientedTopChain
open scoped BigOperators

variable {T F : Type*} [Fintype T] [DecidableEq T]

/-- Orient each facet so that its two incident oriented top simplices
have respectively +1 and -1 incidence. -/
def incidence (l r : F → T) (f : F) (t : T) : ℤ :=
  if t = l f then 1 else if t = r f then -1 else 0

def boundaryCoefficient (l r : F → T) (c : T → ℤ) (f : F) : ℤ :=
  ∑ t, incidence l r f t * c t

theorem boundary_eq_difference (l r : F → T)
    (hne : ∀ f, l f ≠ r f) (c : T → ℤ) (f : F) :
    boundaryCoefficient l r c f = c (l f) - c (r f) := by
  classical
  have hs (t : T) : incidence l r f t * c t =
      (if t = l f then c t else 0) - (if t = r f then c t else 0) := by
    by_cases hl : t = l f
    · subst t
      simp [incidence, hne f]
    · by_cases hr : t = r f
      · subst t
        simp [incidence, Ne.symm (hne f)]
      · simp [incidence, hl, hr]
  unfold boundaryCoefficient
  simp_rw [hs]
  rw [Finset.sum_sub_distrib]
  have hsum (a : T) : (∑ t, if t = a then c t else 0) = c a := by
    calc
      (∑ t, if t = a then c t else 0) = (if a = a then c a else 0) := by
        apply Finset.sum_eq_single
        · intro b _ hb
          simp [hb]
        · simp
      _ = c a := by simp
  rw [hsum, hsum]

def Adjacent (l r : F → T) (t u : T) : Prop :=
  ∃ f, (l f = t ∧ r f = u) ∨ (l f = u ∧ r f = t)

theorem adjacent_coeff (l r : F → T) (hne : ∀ f, l f ≠ r f)
    (c : T → ℤ) (hc : ∀ f, boundaryCoefficient l r c f = 0)
    {t u : T} (h : Adjacent l r t u) : c t = c u := by
  obtain ⟨f, hf | hf⟩ := h
  all_goals
    have hh := hc f
    rw [boundary_eq_difference l r hne] at hh
    have hcoeff := sub_eq_zero.mp hh
  · simpa only [hf.1, hf.2] using hcoeff
  · simpa only [hf.1, hf.2] using hcoeff.symm

theorem path_coeff (l r : F → T) (hne : ∀ f, l f ≠ r f)
    (c : T → ℤ) (hc : ∀ f, boundaryCoefficient l r c f = 0)
    {t u : T} (p : Relation.ReflTransGen (Adjacent l r) t u) :
    c t = c u := by
  induction p with
  | refl => rfl
  | tail _ h ih => exact ih.trans (adjacent_coeff l r hne c hc h)

/-- In a connected dual graph a top cycle has one common coefficient.
The constant +1 function is thus the primitive orientation generator in
the normalized simplex basis; no higher boundaries occur in dimension n. -/
theorem top_cycle_iff_constant (l r : F → T)
    (hne : ∀ f, l f ≠ r f) (root : T)
    (hconn : ∀ t, Relation.ReflTransGen (Adjacent l r) root t)
    (c : T → ℤ) :
    (∀ f, boundaryCoefficient l r c f = 0) ↔ (∀ t, c t = c root) := by
  constructor
  · intro hc t
    exact (path_coeff l r hne c hc (hconn t)).symm
  · intro hc f
    rw [boundary_eq_difference l r hne, hc (l f), hc (r f), sub_self]

theorem fundamental_coefficients (l r : F → T) (hne : ∀ f, l f ≠ r f) :
    ∀ f, boundaryCoefficient l r (fun _ => 1) f = 0 := by
  intro f
  rw [boundary_eq_difference l r hne, sub_self]

#print axioms boundary_eq_difference
#print axioms top_cycle_iff_constant
#print axioms fundamental_coefficients
end WST.Hodge.OrientedTopChain
