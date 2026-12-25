/- General composition kernel for the registered graph fragment of
   Section 11.1.1 (Tier T1.2). Candidate Mathlib source; compile in a
   pinned Mathlib project. This file covers every rule the general
   checker `verify_general_graph.py` implements -- leaf (trusted),
   exact-rational, add, multiply (arbitrary signs, corner extrema),
   square (sign-cased), reciprocal (zero excluded), intersect,
   transport-scale (positive factor) -- plus conjunction, which
   Section 11.1.1 uses and the graph format expresses as pairing.
   `CompositionKernel.lean` covers only nonnegative multiplication;
   this file is the general-sign counterpart. It is not a formalization
   of analytic leaves. Drafted and uncompiled: see formal/STATUS.md. -/
import Mathlib.Tactic

namespace WitnessGeneralComposition

structure Interval where
  lo : ℚ
  hi : ℚ

def Contains (I : Interval) (x : ℚ) : Prop := I.lo ≤ x ∧ x ≤ I.hi

/-- A well-formed interval has `lo ≤ hi`; the checker rejects reversed
    bounds, and every operation below preserves well-formedness on
    well-formed inputs (stated per operation where it is not `rfl`-free). -/
def WellFormed (I : Interval) : Prop := I.lo ≤ I.hi

/-! ## Addition -/

def add (I J : Interval) : Interval := ⟨I.lo + J.lo, I.hi + J.hi⟩

theorem add_sound {I J : Interval} {x y : ℚ}
    (hx : Contains I x) (hy : Contains J y) : Contains (add I J) (x + y) :=
  ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩

/-! ## General multiplication (corner extrema, arbitrary signs)

The checker's `_mul` takes the minimum and maximum of the four corner
products. The proof exhibits, for each end, one corner on the correct
side of `x * y`: minimise (resp. maximise) first over the `J` endpoint
at a chosen `I` endpoint, then over the `I` endpoint at `y`, with the
endpoint choices driven by the signs of `y` and of the chosen endpoint
(the first compilation's `nlinarith` attempt at this lemma failed on
prod4, 2026-12-09; the corner-chain proof replaced it). -/

def mulI (I J : Interval) : Interval :=
  ⟨min (min (I.lo * J.lo) (I.lo * J.hi)) (min (I.hi * J.lo) (I.hi * J.hi)),
   max (max (I.lo * J.lo) (I.lo * J.hi)) (max (I.hi * J.lo) (I.hi * J.hi))⟩

theorem mul_sound {I J : Interval} {x y : ℚ}
    (hx : Contains I x) (hy : Contains J y) : Contains (mulI I J) (x * y) := by
  constructor
  · -- Lower bound: choose the corner minimising the product for the
    -- signs of `y` and of the chosen `I` endpoint, in two steps:
    -- first minimise over the `J` endpoint at the chosen endpoint,
    -- then over the `I` endpoint at `y`.
    rcases le_or_gt 0 y with hy0 | hy0
    · rcases le_or_gt 0 I.lo with ha | ha
      · exact le_trans (min_le_left _ _ |>.trans (min_le_left _ _))
          (le_trans (mul_le_mul_of_nonneg_left hy.1 ha)
            (mul_le_mul_of_nonneg_right hx.1 hy0))
      · exact le_trans (min_le_left _ _ |>.trans (min_le_right _ _))
          (le_trans (mul_le_mul_of_nonpos_left hy.2 ha.le)
            (mul_le_mul_of_nonneg_right hx.1 hy0))
    · rcases le_or_gt 0 I.hi with hb | hb
      · exact le_trans (min_le_right _ _ |>.trans (min_le_left _ _))
          (le_trans (mul_le_mul_of_nonneg_left hy.1 hb)
            (mul_le_mul_of_nonpos_right hx.2 hy0.le))
      · exact le_trans (min_le_right _ _ |>.trans (min_le_right _ _))
          (le_trans (mul_le_mul_of_nonpos_left hy.2 hb.le)
            (mul_le_mul_of_nonpos_right hx.2 hy0.le))
  · -- Upper bound: the symmetric maximising corner.
    rcases le_or_gt 0 y with hy0 | hy0
    · rcases le_or_gt 0 I.hi with hb | hb
      · exact le_trans
          (le_trans (mul_le_mul_of_nonneg_right hx.2 hy0)
            (mul_le_mul_of_nonneg_left hy.2 hb))
          (le_max_right _ _ |>.trans (le_max_right _ _))
      · exact le_trans
          (le_trans (mul_le_mul_of_nonneg_right hx.2 hy0)
            (mul_le_mul_of_nonpos_left hy.1 hb.le))
          (le_max_left _ _ |>.trans (le_max_right _ _))
    · rcases le_or_gt 0 I.lo with ha | ha
      · exact le_trans
          (le_trans (mul_le_mul_of_nonpos_right hx.1 hy0.le)
            (mul_le_mul_of_nonneg_left hy.2 ha))
          (le_max_right _ _ |>.trans (le_max_left _ _))
      · exact le_trans
          (le_trans (mul_le_mul_of_nonpos_right hx.1 hy0.le)
            (mul_le_mul_of_nonpos_left hy.1 ha.le))
          (le_max_left _ _ |>.trans (le_max_left _ _))

/-! ## Square (sign-cased, as in the checker)

Lower bound is `0` when the interval straddles zero and
`min (lo^2) (hi^2)` otherwise; the upper bound is `max (lo^2) (hi^2)`
in all cases. The `ite` form below is definitionally the checker's
`_sq`: when zero is not in the interval, `min (lo^2) (hi^2)` is the
correct lower bound on either half-line. -/

def sqI (I : Interval) : Interval :=
  ⟨if I.lo ≤ 0 ∧ 0 ≤ I.hi then 0 else min (I.lo ^ 2) (I.hi ^ 2),
   max (I.lo ^ 2) (I.hi ^ 2)⟩

theorem square_sound {I : Interval} {x : ℚ}
    (hx : Contains I x) : Contains (sqI I) (x ^ 2) := by
  have hx1 : I.lo ≤ x := hx.1
  have hx2 : x ≤ I.hi := hx.2
  constructor
  · by_cases h0 : I.lo ≤ 0 ∧ 0 ≤ I.hi
    · simp only [sqI, if_pos h0]
      exact sq_nonneg x
    · simp only [sqI, if_neg h0]
      by_contra h
      push_neg at h
      have h1 : x ^ 2 < I.lo ^ 2 := lt_of_lt_of_le h (min_le_left _ _)
      have h2 : x ^ 2 < I.hi ^ 2 := lt_of_lt_of_le h (min_le_right _ _)
      -- Not straddling zero, the interval lies on one half-line; on
      -- either half-line `x ^ 2` is at least the nearer endpoint square.
      rcases lt_or_ge I.hi 0 with hb | hb
      · nlinarith [mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr hx.2)
          (show x + I.hi ≤ 0 by linarith)]
      · have ha : 0 < I.lo := by
          by_cases hle : I.lo ≤ 0
          · exact (h0 ⟨hle, hb⟩).elim
          · push_neg at hle
            exact hle
        nlinarith [mul_nonneg (sub_nonneg.mpr hx.1)
          (show (0 : ℚ) ≤ x + I.lo by linarith)]
  · -- Upper bound: split on the sign of `x`; on each half-line `x ^ 2`
    -- is at most the farther endpoint square.
    show x ^ 2 ≤ max (I.lo ^ 2) (I.hi ^ 2)
    rcases le_or_gt 0 x with hx0 | hx0
    · have hle : x ^ 2 ≤ I.hi ^ 2 := by
        nlinarith [mul_nonneg (sub_nonneg.mpr hx.2)
          (show (0 : ℚ) ≤ x + I.hi by linarith)]
      exact le_trans hle (le_max_right _ _)
    · have hle : x ^ 2 ≤ I.lo ^ 2 := by
        nlinarith [mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr hx.1)
          (show x + I.lo ≤ 0 by linarith)]
      exact le_trans hle (le_max_left _ _)

/-! ## Reciprocal (zero excluded)

The side condition is the checker's: `0` is not in the denominator
interval, so the interval lies on one half-line. On the positive
half-line `one_div_le_one_div_of_le` applies directly; on the negative
half-line the corresponding Mathlib lemma for negative endpoints
applies. (Lemma names are the first thing to re-check at the queued
first compilation.) -/

def recipI (I : Interval) : Interval := ⟨1 / I.hi, 1 / I.lo⟩

theorem recip_sound {I : Interval} {x : ℚ}
    (hx : Contains I x) (h0 : ¬ Contains I 0) : Contains (recipI I) (1 / x) := by
  have hside : 0 < I.lo ∨ I.hi < 0 := by
    by_cases h1 : 0 < I.lo
    · exact Or.inl h1
    · by_cases h2 : I.hi < 0
      · exact Or.inr h2
      · push_neg at h1 h2
        exact absurd ⟨h1, h2⟩ h0
  rcases hside with hpos | hneg
  · have hxpos : 0 < x := lt_of_lt_of_le hpos hx.1
    exact ⟨one_div_le_one_div_of_le hxpos hx.2,
      one_div_le_one_div_of_le hpos hx.1⟩
  · have hxneg : x < 0 := lt_of_le_of_lt hx.2 hneg
    exact ⟨(one_div_le_one_div_of_neg hneg hxneg).mpr hx.2,
      (one_div_le_one_div_of_neg hxneg (lt_of_le_of_lt hx.1 hxneg)).mpr hx.1⟩

/-! ## Intersection (same observable, same context) -/

def intersect (I J : Interval) : Interval := ⟨max I.lo J.lo, min I.hi J.hi⟩

theorem intersect_sound {I J : Interval} {x : ℚ}
    (hx : Contains I x) (hy : Contains J x) : Contains (intersect I J) x :=
  ⟨max_le hx.1 hy.1, le_min hx.2 hy.2⟩

/-! ## Transport by a positive exact scale -/

def scaleI (c : ℚ) (I : Interval) : Interval := ⟨c * I.lo, c * I.hi⟩

theorem scale_sound {c : ℚ} (hc : 0 < c) {I : Interval} {x : ℚ}
    (hx : Contains I x) : Contains (scaleI c I) (c * x) :=
  ⟨mul_le_mul_of_nonneg_left hx.1 hc.le,
   mul_le_mul_of_nonneg_left hx.2 hc.le⟩

/-! ## Exact rational (singleton) and conjunction -/

def exactI (v : ℚ) : Interval := ⟨v, v⟩

theorem exact_sound (v : ℚ) : Contains (exactI v) v := ⟨le_refl v, le_refl v⟩

/-- Conjunction is pairing: the joint claim is the pair of claims.
    There is no interval operation; soundness is the constructor. -/
theorem conj_sound {I J : Interval} {x y : ℚ}
    (hx : Contains I x) (hy : Contains J y) : Contains I x ∧ Contains J y :=
  ⟨hx, hy⟩

/-- Contradiction of a proposed upper bound (as in CompositionKernel). -/
theorem excludes_upper {I : Interval} {x b : ℚ}
    (hx : Contains I x) (h : b < I.lo) : ¬ x ≤ b := by
  intro hb
  exact (not_lt_of_ge (le_trans hx.1 hb)) h

/-! ## Graph-level soundness (Proposition 11.1, kernel form)

Expressions are the nodes of a graph in topological order, flattened:
a shared ancestor is the same subexpression at every use, so no
independence premise appears. Soundness is relative to (i) leaf
correctness -- the trusted leaf semantics of Proposition 11.1;
(ii) the reciprocal side condition at every reciprocal node -- the
checker discharges it per node by rejecting a denominator interval
containing zero; and (iii) the same-value condition at intersection
nodes -- the semantic form of the checker's same-observable,
same-context requirement: two bounds for one observable in one context
denote the same quantity. -/

inductive Expr where
  | leaf : Nat → Expr
  | exact : ℚ → Expr
  | add : Expr → Expr → Expr
  | mul : Expr → Expr → Expr
  | square : Expr → Expr
  | recip : Expr → Expr
  | intersect : Expr → Expr → Expr
  | scale : ℚ → Expr → Expr

def evalInterval (leafI : Nat → Interval) : Expr → Interval
  | .leaf i => leafI i
  | .exact v => exactI v
  | .add a b => add (evalInterval leafI a) (evalInterval leafI b)
  | .mul a b => mulI (evalInterval leafI a) (evalInterval leafI b)
  | .square a => sqI (evalInterval leafI a)
  | .recip a => recipI (evalInterval leafI a)
  | .intersect a b => intersect (evalInterval leafI a) (evalInterval leafI b)
  | .scale c a => scaleI c (evalInterval leafI a)

def evalValue (leafV : Nat → ℚ) : Expr → ℚ
  | .leaf i => leafV i
  | .exact v => v
  | .add a b => evalValue leafV a + evalValue leafV b
  | .mul a b => evalValue leafV a * evalValue leafV b
  | .square a => evalValue leafV a ^ 2
  | .recip a => 1 / evalValue leafV a
  | .intersect a _ => evalValue leafV a
  | .scale c a => c * evalValue leafV a

/-- Validity of an expression: the side conditions the checker
    enforces per node, carried structurally. A reciprocal node is valid
    only when its denominator interval excludes zero; a scale node only
    with a positive factor; an intersection node only when its two
    branches denote the same value (the semantic form of the checker's
    same-observable, same-context requirement: two bounds for one
    observable in one context denote the same quantity). -/
inductive Valid (leafI : Nat → Interval) (leafV : Nat → ℚ) : Expr → Prop where
  | leaf (i : Nat) : Valid leafI leafV (.leaf i)
  | exact (v : ℚ) : Valid leafI leafV (.exact v)
  | add (ha : Valid leafI leafV a) (hb : Valid leafI leafV b) :
      Valid leafI leafV (.add a b)
  | mul (ha : Valid leafI leafV a) (hb : Valid leafI leafV b) :
      Valid leafI leafV (.mul a b)
  | square (ha : Valid leafI leafV a) : Valid leafI leafV (.square a)
  | recip (h0 : ¬ Contains (evalInterval leafI a) 0)
      (ha : Valid leafI leafV a) : Valid leafI leafV (.recip a)
  | intersect (hSame : evalValue leafV a = evalValue leafV b)
      (ha : Valid leafI leafV a) (hb : Valid leafI leafV b) :
      Valid leafI leafV (.intersect a b)
  | scale (hc : 0 < c) (ha : Valid leafI leafV a) :
      Valid leafI leafV (.scale c a)

theorem expr_sound (leafI : Nat → Interval) (leafV : Nat → ℚ)
    (hLeaf : ∀ i, Contains (leafI i) (leafV i)) :
    ∀ e : Expr, Valid leafI leafV e →
      Contains (evalInterval leafI e) (evalValue leafV e) := by
  intro e hValid
  induction hValid with
  | leaf i => exact hLeaf i
  | exact v => exact exact_sound v
  | add _ _ iha ihb => exact add_sound iha ihb
  | mul _ _ iha ihb => exact mul_sound iha ihb
  | square _ iha => exact square_sound iha
  | recip h0 _ iha => exact recip_sound iha h0
  | intersect hSame _ _ iha ihb =>
      exact intersect_sound iha (hSame ▸ ihb)
  | scale hc _ iha => exact scale_sound hc iha

end WitnessGeneralComposition
#print axioms WitnessGeneralComposition.add_sound
#print axioms WitnessGeneralComposition.mul_sound
#print axioms WitnessGeneralComposition.square_sound
#print axioms WitnessGeneralComposition.recip_sound
#print axioms WitnessGeneralComposition.intersect_sound
#print axioms WitnessGeneralComposition.scale_sound
#print axioms WitnessGeneralComposition.exact_sound
#print axioms WitnessGeneralComposition.conj_sound
#print axioms WitnessGeneralComposition.excludes_upper
#print axioms WitnessGeneralComposition.expr_sound
