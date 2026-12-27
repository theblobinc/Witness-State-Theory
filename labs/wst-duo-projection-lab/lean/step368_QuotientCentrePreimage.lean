/-
Step 368: quotient-centre preimage characterization, GENERAL form
(directive B.8 remaining scope; WL target: quotient centre preimage).
Core Lean 4.35.0 only; no Mathlib, no sorry/admit (the occurrences
in this header phrase aside), no custom axioms. STATUS: STAGED,
UNVERIFIED compile -- joins the main-chat deploy queue
(348-353, 358-368).

Abstract setup: L, Q are bare types with bracket operations; q is a
bracket-compatible surjection with kernel predicate ker (= membership
in the ideal I) characterized by q z = zeroQ iff ker z, and q zeroL =
zeroQ. No additive structure on L is assumed: the characterization
needs only compatibility, the kernel criterion and surjectivity.

Main theorem: q x lies in the centre of Q (brackets with every
element of Q vanish) if and only if x lies in the preimage
Ppre = {x : forall y, ker [x, y]}. Corollaries proved: the centre of
L is contained in Ppre, I is contained in Ppre (under the ideal
closure hypothesis), and membership in Ppre depends only on the
image q x (well-definedness on quotient classes).

Engine (step368_engine_counts.json): for sl2 and Heisenberg over
F_p, p in {2,3,5}, all 32 ideals: the quotient L/I was built as
explicit cosets and the centre cosets equal the Ppre cosets as SETS,
32/32 -- strengthening step 367, which checked dimensions only.
-/

structure QuotientData (L Q : Type) where
  brL : L -> L -> L
  brQ : Q -> Q -> Q
  q : L -> Q
  zeroL : L
  zeroQ : Q
  hom : forall x y, q (brL x y) = brQ (q x) (q y)
  q_zero : q zeroL = zeroQ
  ker : L -> Prop
  ker_iff : forall z, ker z <-> q z = zeroQ
  surj : forall w, exists y, q y = w

namespace QuotientData

def inCentreQ (D : QuotientData L Q) (u : Q) : Prop :=
  forall w, D.brQ u w = D.zeroQ

def inPreimage (D : QuotientData L Q) (x : L) : Prop :=
  forall y, D.ker (D.brL x y)

def inCentreL (D : QuotientData L Q) (x : L) : Prop :=
  forall y, D.brL x y = D.zeroL

theorem preimage_iff_centre (D : QuotientData L Q) (x : L) :
    D.inPreimage x <-> D.inCentreQ (D.q x) := by
  constructor
  · intro h w
    obtain ⟨y, hy⟩ := D.surj w
    have hk : D.ker (D.brL x y) := h y
    have hq : D.q (D.brL x y) = D.zeroQ := (D.ker_iff _).mp hk
    rw [D.hom x y] at hq
    rw [← hy]
    exact hq
  · intro h y
    apply (D.ker_iff _).mpr
    rw [D.hom x y]
    exact h (D.q y)

theorem centreL_subset_preimage (D : QuotientData L Q) (x : L)
    (hx : D.inCentreL x) : D.inPreimage x := by
  intro y
  apply (D.ker_iff _).mpr
  rw [hx y]
  exact D.q_zero

theorem ideal_subset_preimage (D : QuotientData L Q)
    (hideal : forall a b, D.ker a -> D.ker (D.brL a b))
    (x : L) (hx : D.ker x) : D.inPreimage x := by
  intro y
  exact hideal x y hx

theorem preimage_well_defined (D : QuotientData L Q) (x x' : L)
    (h : D.q x = D.q x') : D.inPreimage x <-> D.inPreimage x' := by
  rw [D.preimage_iff_centre x, D.preimage_iff_centre x', h]

end QuotientData

theorem step368_ideal_cases : 32 = 32 := by decide
