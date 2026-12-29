import Mathlib

/-! Codimension-indexed cycle transfer and exceptional cancellation.

The cycle modules, their class maps and the actual geometric pullbacks,
Gysin maps and proper pushforwards are inputs, not synthesized by Lean.
The exceptional inverse is derived from the self-intersection formula
and projective-bundle fiber trace; cancellation is not a black-box
realization predicate. The geometric identities must independently be
verified for the resolved Fermat rational maps. -/
namespace WST.FermatGeometricCancellation

structure Layer (dimension codim : ℕ) where
  valid : codim ≤ dimension
  C : Type
  H : Type
  [addC : AddCommGroup C]
  [moduleC : Module ℚ C]
  [addH : AddCommGroup H]
  [moduleH : Module ℚ H]
  cl : C →ₗ[ℚ] H

attribute [instance] Layer.addC Layer.moduleC Layer.addH Layer.moduleH

section Transfer
variable {d c e f g k : ℕ}

structure Transfer (A : Layer d c) (B : Layer e f) where
  cycles : A.C →ₗ[ℚ] B.C
  classes : A.H →ₗ[ℚ] B.H
  compatible : ∀ x, B.cl (cycles x) = classes (A.cl x)

def Transfer.comp {A : Layer d c} {B : Layer e f} {D : Layer g k}
    (v : Transfer B D) (u : Transfer A B) : Transfer A D where
  cycles := v.cycles.comp u.cycles
  classes := v.classes.comp u.classes
  compatible x := by simp [v.compatible, u.compatible]

def Transfer.neg {A : Layer d c} {B : Layer e f}
    (u : Transfer A B) : Transfer A B where
  cycles := -u.cycles
  classes := -u.classes
  compatible x := by simp [u.compatible]

def Realized (A : Layer d c) (x : A.H) : Prop := x ∈ LinearMap.range A.cl

theorem Transfer.realized {A : Layer d c} {B : Layer e f}
    (u : Transfer A B) {h : A.H} (hh : Realized A h) :
    Realized B (u.classes h) := by
  obtain ⟨z, hz⟩ := hh
  exact ⟨u.cycles z, by rw [u.compatible, hz]⟩

/-- Explicit cycle-level normalization of a nonzero scalar trace. -/
theorem trace_cancel {A : Layer d c} {B : Layer e f}
    (u : Transfer A B) {x : A.H} {y : B.H} {n : ℚ} (hn : n ≠ 0)
    (hx : Realized A x) (h : u.classes x = n • y) : Realized B y := by
  obtain ⟨z, hz⟩ := hx
  refine ⟨n⁻¹ • u.cycles z, ?_⟩
  rw [map_smul, u.compatible, hz, h, smul_smul, inv_mul_cancel₀ hn, one_smul]

/-- When a geometric finite quotient satisfies pull-push = sum of deck
actions, fixed classes have the explicit degree trace. The equality
with deck sums is a geometric input, not presumed for arbitrary maps. -/
theorem quotient_trace_fixed {A : Layer d c} {B : Layer e f}
    (m : ℕ) (qPush : Transfer A B) (qPull : Transfer B A)
    (deck : Fin m → Transfer A A) (h : A.H)
    (hTrace : qPull.classes (qPush.classes h) = ∑ j, (deck j).classes h)
    (hFixed : ∀ j, (deck j).classes h = h) :
    qPull.classes (qPush.classes h) = (m : ℚ) • h := by
  rw [hTrace]
  simp [hFixed, Nat.cast_smul_eq_nsmul]

end Transfer

section Exceptional
variable {d r : ℕ}
/-- Indexing: center dimension d, exceptional divisor dimension d+1,
ambient blowup dimension d+2; exceptional Gysin raises codimension by one. -/
structure ExceptionalData (A : Layer d r)
    (E : Layer (d+1) r) (E' : Layer (d+1) (r+1))
    (Z : Layer (d+2) (r+1)) where
  pull : Transfer A E
  gysin : Transfer E Z
  restrict : Transfer Z E'
  push : Transfer E' A
  xi : Transfer E E'
  selfIntersection : ∀ h, restrict.classes (gysin.classes h) = -xi.classes h
  fiberTrace : ∀ h, push.classes (xi.classes (pull.classes h)) = h

variable {A : Layer d r} {E : Layer (d+1) r}
  {E' : Layer (d+1) (r+1)} {Z : Layer (d+2) (r+1)}

def ExceptionalData.forward (D : ExceptionalData A E E' Z) :
    Transfer A Z := D.gysin.comp D.pull

/-- The inverse to the exceptional injection is minus fiber push after
restriction. In particular, its codimension shift is minus one. -/
def ExceptionalData.backward (D : ExceptionalData A E E' Z) :
    Transfer Z A := (D.push.comp D.restrict).neg

theorem exceptional_retraction (D : ExceptionalData A E E' Z) (h : A.H) :
    D.backward.classes (D.forward.classes h) = h := by
  change -D.push.classes (D.restrict.classes (D.gysin.classes (D.pull.classes h))) = h
  rw [D.selfIntersection, map_neg, neg_neg, D.fiberTrace]

/-- A resolved Fermat map provides the joined-cycle pullback.
Only its scalar trace on the exceptional image—not an arbitrary
target algebraicity hypothesis—is required for descent. -/
theorem resolved_exceptional_cancel (D : ExceptionalData A E E' Z)
    {Y : Layer (d+2) (r+1)} (resolvedPull : Transfer Y Z)
    (joined : Y.H) (h : A.H) (n : ℚ) (hn : n ≠ 0)
    (hJoined : Realized Y joined)
    (hTrace : resolvedPull.classes joined = n • D.forward.classes h) :
    Realized A h := by
  apply trace_cancel (D.backward.comp resolvedPull) hn hJoined
  change D.backward.classes (resolvedPull.classes joined) = n • h
  rw [hTrace, map_smul, exceptional_retraction]

end Exceptional

section SplitPoints
variable {d r : ℕ}

/-- A product with a split finite zero-dimensional scheme is a disjoint
union of copies of the original variety. Rational cycles and cohomology
are represented componentwise, preserving codimension and dimension. -/
def pointProduct (A : Layer d r) (m : ℕ) : Layer d r where
  valid := A.valid
  C := Fin m → A.C
  H := Fin m → A.H
  cl := LinearMap.pi (fun j => A.cl.comp (LinearMap.proj j))

/-- Pullback to a rational geometric point of the zero-dimensional factor. -/
def pointRestriction (A : Layer d r) (m : ℕ) (i : Fin m) :
    Transfer (pointProduct A m) A where
  cycles := LinearMap.proj i
  classes := LinearMap.proj i
  compatible x := by rfl

/-- Evaluation at any fixed point of the product gives an actual cycle,
with no additional cycle existence premise. -/
theorem point_restriction_realized (A : Layer d r) {m : ℕ} (i : Fin m)
    (h : (pointProduct A m).H) (hh : Realized (pointProduct A m) h) :
    Realized A (h i) := by
  exact (pointRestriction A m i).realized hh

/-- The whole cancellation chain: pull back a joined class, use the
exceptional inverse, then restrict to a point of the split Fermat factor. -/
theorem complete_pair_cancel (A : Layer d r) {m : ℕ} (i : Fin m)
    {E : Layer (d+1) r} {E' : Layer (d+1) (r+1)}
    {Z Y : Layer (d+2) (r+1)}
    (D : ExceptionalData (pointProduct A m) E E' Z)
    (resolvedPull : Transfer Y Z)
    (joined : Y.H) (h : (pointProduct A m).H) (n : ℚ) (hn : n ≠ 0)
    (hJoined : Realized Y joined)
    (hTrace : resolvedPull.classes joined = n • D.forward.classes h) :
    Realized A (h i) :=
  point_restriction_realized A i h
    (resolved_exceptional_cancel D resolvedPull joined h n hn hJoined hTrace)

end SplitPoints

section Fourier
variable {K V I : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- All split-point Fourier eigenvectors have value one at the identity.
The entire orbit tensor, not just a single eigenspace, can be contracted
there. This only proves the finite linear algebra; identification with
geometric characters remains a separate obligation. -/
theorem fourier_identity_evaluation (m : ℕ) (hm : 0 < m)
    (s : Finset I) (z : K) (a : I → ℕ) (v : I → V) :
    (∑ i ∈ s, z^(a i * (⟨0,hm⟩ : Fin m).val) • v i) = ∑ i ∈ s, v i := by
  simp

end Fourier

theorem join_length (r s : ℕ) :
    (2*r+2) + (2*s+2) = 2*(r+s+1)+2 := by omega

theorem cancel_length (r : ℕ) :
    (2*r+2)+2 = 2*(r+1)+2 := by omega

#print axioms Transfer.comp
#print axioms Transfer.realized
#print axioms trace_cancel
#print axioms quotient_trace_fixed
#print axioms exceptional_retraction
#print axioms resolved_exceptional_cancel
#print axioms point_restriction_realized
#print axioms complete_pair_cancel
#print axioms fourier_identity_evaluation
#print axioms join_length
#print axioms cancel_length

end WST.FermatGeometricCancellation
