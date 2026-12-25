/-
Zero-type core for WST Rev 14 (Tier Z4).

Lean 4 + Mathlib. Build with `lake env lean ZeroTypeKernel.lean` in a
compatible Mathlib project. See STATUS.md for actual compilation status:
this file is UNCOMPILED as shipped in the working copy; compilation on
prod4 in the pinned project is the verification step and is queued.

Scope: the finite fragment of Sections 11.1.3-11.1.4. A finite zero type
is a pair (order, leading coefficient) with order in Z (negative orders
are pole types, order 0 is nonvanishing) and a nonzero rational leading
coefficient. Flat germs and the identically zero germ are separate
constructors, never assigned a finite order. The soundness theorem at
the end is Proposition 11.1b for a linear/tree fragment of typed
expressions built from multiplication, nonzero scaling, reciprocation
and squaring, relative to the stated germ-operation hypotheses -- the
same "soundness relative to trusted leaf/operation semantics" shape as
Proposition 11.1. Addition is deliberately NOT an operation of the
expression language: by Proposition 11.1a(iii) its type map exists only
under the non-cancellation side condition, so a sum node would be class
C and is left to the Python checker (verify_no_collapse.py), which
verifies the side condition from the germs.
-/
-- WST-BINDING: Proposition 11.1b

import Mathlib.Tactic

namespace ZeroTypeKernel

/-- A finite zero type: exact order (negative for a pole) and the
nonzero leading jet coefficient. -/
structure FiniteZeroType where
  order : ℤ
  lead : ℚ
  lead_ne : lead ≠ 0

/-- Product of finite zero types (Proposition 11.1a(i)). -/
def mulF (a b : FiniteZeroType) : FiniteZeroType :=
  ⟨a.order + b.order, a.lead * b.lead, mul_ne_zero a.lead_ne b.lead_ne⟩

/-- Reciprocal of a finite zero type (Proposition 11.1a(ii) with the
denominator the germ itself): order negates, leading coefficient
inverts. Class B in the audit of Section 11.1.4. -/
def recipF (a : FiniteZeroType) : FiniteZeroType :=
  ⟨-a.order, a.lead⁻¹, inv_ne_zero a.lead_ne⟩

/-- Transport by an exact nonzero scale. Class B. Scale by zero is not
defined here: it collapses every type to the identically zero germ and
is class F, so it has no constructor in this kernel. -/
def scaleF (c : ℚ) (hc : c ≠ 0) (a : FiniteZeroType) : FiniteZeroType :=
  ⟨a.order, c * a.lead, mul_ne_zero hc a.lead_ne⟩

/-- The square rule: order doubles, leading coefficient squares. Class
D in the audit: the sign of the leading coefficient is the discarded
datum (see `squareF_sign_loss` below). -/
def squareF (a : FiniteZeroType) : FiniteZeroType :=
  ⟨2 * a.order, a.lead * a.lead, mul_ne_zero a.lead_ne a.lead_ne⟩

/-- Natural power of a finite zero type (Section 11.1.9): order
scales by n, leading coefficient raises to n. Deterministic; the
square rule is the case n = 2 (see `powF_two`). -/
def powF (a : FiniteZeroType) (n : ℕ) : FiniteZeroType :=
  ⟨(n : ℤ) * a.order, a.lead ^ n, pow_ne_zero n a.lead_ne⟩

/-- Composition of finite zero types (Section 11.1.9): for an outer
type (m, cf) and an inner type (k, cg) with the inner germ vanishing
at the point, the composed type is (m * k, cf * cg ^ m), the integer
power taken in Q (pole outer types included). The vanishing side
condition is a germ-level hypothesis (hComp in expr_sound); the type
map itself is the deterministic content formalized here. -/
def compF (f g : FiniteZeroType) : FiniteZeroType :=
  ⟨f.order * g.order, f.lead * g.lead ^ f.order,
    mul_ne_zero f.lead_ne (zpow_ne_zero f.order g.lead_ne)⟩

theorem powF_order (a : FiniteZeroType) (n : ℕ) :
    (powF a n).order = (n : ℤ) * a.order := rfl

theorem powF_lead (a : FiniteZeroType) (n : ℕ) :
    (powF a n).lead = a.lead ^ n := rfl

theorem compF_order (f g : FiniteZeroType) :
    (compF f g).order = f.order * g.order := rfl

theorem compF_lead (f g : FiniteZeroType) :
    (compF f g).lead = f.lead * g.lead ^ f.order := rfl

/-- The power rule at n = 2 recovers the square rule, on both
components. -/
theorem powF_two (a : FiniteZeroType) :
    (powF a 2).order = (squareF a).order ∧
    (powF a 2).lead = (squareF a).lead := by
  constructor
  · simp [powF, squareF]
  · simp [powF, squareF, pow_two]

theorem mulF_order (a b : FiniteZeroType) :
    (mulF a b).order = a.order + b.order := rfl

theorem mulF_lead (a b : FiniteZeroType) :
    (mulF a b).lead = a.lead * b.lead := rfl

theorem recipF_order (a : FiniteZeroType) :
    (recipF a).order = -a.order := rfl

theorem recipF_lead (a : FiniteZeroType) :
    (recipF a).lead = a.lead⁻¹ := rfl

/-- Reciprocation is involutive on finite types (the type-level content
of its class B verdict). -/
theorem recipF_involutive_order (a : FiniteZeroType) :
    (recipF (recipF a)).order = a.order := by
  simp [recipF]

theorem recipF_involutive_lead (a : FiniteZeroType) :
    (recipF (recipF a)).lead = a.lead := by
  simp [recipF]

/-- Nonzero scaling is injective on the leading coefficient (and the
identity on orders), so no type information is lost. -/
theorem scaleF_lead_injective {c : ℚ} (hc : c ≠ 0) (a b : FiniteZeroType)
    (h : (scaleF c hc a).lead = (scaleF c hc b).lead) : a.lead = b.lead :=
  mul_left_cancel₀ hc h

theorem scaleF_order (c : ℚ) (hc : c ≠ 0) (a : FiniteZeroType) :
    (scaleF c hc a).order = a.order := rfl

/-- Concrete finite types for the loss witnesses. -/
def t12 : FiniteZeroType := ⟨1, 2, by norm_num⟩
def t23 : FiniteZeroType := ⟨2, 3, by norm_num⟩
def t16 : FiniteZeroType := ⟨1, 6, by norm_num⟩
def t21 : FiniteZeroType := ⟨2, 1, by norm_num⟩
def t11 : FiniteZeroType := ⟨1, 1, by norm_num⟩
def t1m1 : FiniteZeroType := ⟨1, -1, by norm_num⟩

/-- Multiplication is many-to-one on finite types: (1,2).(2,3) and
(1,6).(2,1) have the same product type (3,6) although the factor types
differ. This is the class D verdict for multiplication; factor
attribution (not formalized here) is the extra data that restores
bijectivity. -/
theorem mulF_many_to_one :
    (mulF t12 t23).order = (mulF t16 t21).order ∧
    (mulF t12 t23).lead = (mulF t16 t21).lead ∧
    t12.lead ≠ t16.lead := by
  refine ⟨by norm_num [mulF, t12, t23, t16, t21],
    by norm_num [mulF, t12, t23, t16, t21], by norm_num [t12, t16]⟩

/-- Squaring loses exactly the sign of the leading coefficient:
(1,1) and (1,-1) have the same square type. -/
theorem squareF_sign_loss :
    (squareF t11).order = (squareF t1m1).order ∧
    (squareF t11).lead = (squareF t1m1).lead ∧
    t11.lead ≠ t1m1.lead := by
  refine ⟨by norm_num [squareF, t11, t1m1],
    by norm_num [squareF, t11, t1m1], by norm_num [t11, t1m1]⟩

/-- A zero type in the sense of Definition 11.1: a finite type, the
identically zero germ, or a flat germ carrying its declared rate data
(here a single rational scale; the general rate datum is text-level). -/
inductive ZeroType where
  | finite (t : FiniteZeroType)
  | identicallyZero
  | flat (scale : ℚ)

/-- The collapse map of Definition 11.2, as a partial value: a pole
type (negative order) has no value at the point, a nonvanishing type
collapses to its value, and every vanishing type -- positive order,
flat, or identically zero -- collapses to the same value 0. -/
def collapsedValue : ZeroType → Option ℚ
  | .finite t => if 0 < t.order then some 0
                 else if t.order = 0 then some t.lead else none
  | .identicallyZero => some 0
  | .flat _ => some 0

/-- The order recorded by a zero type, when it has one. Used to state
that collapsed-equal types can still be distinct. -/
def typeOrder : ZeroType → Option ℤ
  | .finite t => some t.order
  | .identicallyZero => none
  | .flat _ => none

/-- The collapse is many-to-one: the distinct finite types (1,1) and
(2,1) both collapse to the value 0. Equality of collapsed values
therefore carries no information about equality of zero types
(Definition 11.2). -/
theorem collapse_many_to_one :
    collapsedValue (.finite t11) = some 0 ∧
    collapsedValue (.finite ⟨2, 1, by norm_num⟩) = some 0 ∧
    typeOrder (.finite t11) ≠ typeOrder (.finite ⟨2, 1, by norm_num⟩) := by
  refine ⟨by simp [collapsedValue, t11], by simp [collapsedValue],
    by simp [typeOrder, t11]⟩

/-- The identically zero germ is a third, distinct inhabitant of the
same collapsed fibre. -/
theorem collapse_identically_zero :
    collapsedValue .identicallyZero = some 0 ∧
    typeOrder .identicallyZero ≠ typeOrder (.finite t11) := by
  exact ⟨rfl, by simp [typeOrder, t11]⟩

section Soundness

variable {Germ : Type}
variable (ZT : Germ → FiniteZeroType)
variable (gMul : Germ → Germ → Germ)
variable (gScale : ℚ → Germ → Germ)
variable (gRecip gSquare : Germ → Germ)
variable (gPow : Germ → ℕ → Germ)
variable (gComp : Germ → Germ → Germ)

/-- Typed expressions over germs: the no-collapse fragment of
Section 11.1.4 built from class B operations and the class D square
(whose loss is declared in the text audit; the type map itself is the
deterministic content formalized here). A leaf carries a germ and its
declared type; there is no addition node (class C, side condition
checked from the germs, not from types) and no continuation or
bare-bijection transport node (class F). -/
inductive Expr where
  | leaf (g : Germ) (t : FiniteZeroType)
  | mul (a b : Expr)
  | scale (c : ℚ) (hc : c ≠ 0) (a : Expr)
  | recip (a : Expr)
  | square (a : Expr)
  | pow (a : Expr) (n : ℕ)
  | comp (a b : Expr)

/-- The germ an expression denotes, under the germ operations. -/
def evalGerm : Expr (Germ := Germ) → Germ
  | .leaf g _ => g
  | .mul a b => gMul (evalGerm a) (evalGerm b)
  | .scale c _ a => gScale c (evalGerm a)
  | .recip a => gRecip (evalGerm a)
  | .square a => gSquare (evalGerm a)
  | .pow a n => gPow (evalGerm a) n
  | .comp a b => gComp (evalGerm a) (evalGerm b)

/-- The type an expression computes, by the type maps of
Proposition 11.1a and the Section 11.1.4 audit. -/
def evalType : Expr (Germ := Germ) → FiniteZeroType
  | .leaf _ t => t
  | .mul a b => mulF (evalType a) (evalType b)
  | .scale c hc a => scaleF c hc (evalType a)
  | .recip a => recipF (evalType a)
  | .square a => squareF (evalType a)
  | .pow a n => powF (evalType a) n
  | .comp a b => compF (evalType a) (evalType b)

/-- Leaf correctness: every leaf's declared type is the germ's actual
zero type, recursively through the expression. This is the trusted
leaf hypothesis of Proposition 11.1b, made a predicate so the theorem
assumes nothing about internal nodes. -/
def LeafTypesCorrect : Expr (Germ := Germ) → Prop
  | .leaf g t => ZT g = t
  | .mul a b => LeafTypesCorrect a ∧ LeafTypesCorrect b
  | .scale _ _ a => LeafTypesCorrect a
  | .recip a => LeafTypesCorrect a
  | .square a => LeafTypesCorrect a
  | .pow a _ => LeafTypesCorrect a
  | .comp a b => LeafTypesCorrect a ∧ LeafTypesCorrect b

/-- Typed soundness of the fragment (Proposition 11.1b, kernel form).
Relative to the germ-operation hypotheses -- the zero type of a
product germ is the product of the zero types, and likewise for
nonzero scaling, reciprocation and squaring, which are
Proposition 11.1a(i)-(ii) and the audit computations -- the type
computed from the leaf types along the expression equals the zero
type of the denoted germ. A type conclusion drawn from such an
expression is therefore determined by typed data, not by collapsed
values. -/
theorem expr_sound
    (hMul : ∀ a b : Germ, ZT (gMul a b) = mulF (ZT a) (ZT b))
    (hScale : ∀ (c : ℚ) (hc : c ≠ 0) (a : Germ),
      ZT (gScale c a) = scaleF c hc (ZT a))
    (hRecip : ∀ a : Germ, ZT (gRecip a) = recipF (ZT a))
    (hSquare : ∀ a : Germ, ZT (gSquare a) = squareF (ZT a))
    (hPow : ∀ (a : Germ) (n : ℕ), ZT (gPow a n) = powF (ZT a) n)
    (hComp : ∀ a b : Germ, ZT (gComp a b) = compF (ZT a) (ZT b))
    (e : Expr (Germ := Germ)) (h : LeafTypesCorrect ZT e) :
    ZT (evalGerm gMul gScale gRecip gSquare gPow gComp e) =
      evalType e := by
  induction e with
  | leaf g t => exact h
  | mul a b ih1 ih2 =>
      obtain ⟨h1, h2⟩ := h
      simp only [evalGerm, evalType]
      rw [hMul, ih1 h1, ih2 h2]
  | scale c hc a ih =>
      simp only [evalGerm, evalType]
      rw [hScale c hc, ih h]
  | recip a ih =>
      simp only [evalGerm, evalType]
      rw [hRecip, ih h]
  | square a ih =>
      simp only [evalGerm, evalType]
      rw [hSquare, ih h]
  | pow a n ih =>
      simp only [evalGerm, evalType]
      rw [hPow, ih h]
  | comp a b ih1 ih2 =>
      obtain ⟨h1, h2⟩ := h
      simp only [evalGerm, evalType]
      rw [hComp, ih1 h1, ih2 h2]

end Soundness

section EnclosedReal

/-- An enclosed real (Definition 11.5a): a real quantity registered by
rational endpoints. This is the typing support for extending the
anchored class of Definition 11.5 from rational `c` to enclosed real
`c` (Section 11.6.8). -/
structure EncReal where
  lo : ℚ
  hi : ℚ
  hle : lo ≤ hi

/-- Membership: the enclosed value lies between the endpoints. -/
def EncReal.Contains (e : EncReal) (x : ℚ) : Prop := e.lo ≤ x ∧ x ≤ e.hi

/-- Refinement by meeting two enclosures of the same value. The
overlap hypothesis is exactly the statement that the two enclosures
are consistent (they share a value); without it the meet could be
empty, so it is carried explicitly. -/
def EncReal.meet (e f : EncReal)
    (h : max e.lo f.lo ≤ min e.hi f.hi) : EncReal where
  lo := max e.lo f.lo
  hi := min e.hi f.hi
  hle := h

/-- The meet still contains any value both enclosures contain. -/
theorem EncReal.meet_contains {e f : EncReal} {x : ℚ}
    (h : max e.lo f.lo ≤ min e.hi f.hi)
    (he : e.Contains x) (hf : f.Contains x) :
    (e.meet f h).Contains x := by
  refine ⟨max_le he.1 hf.1, le_min he.2 hf.2⟩

/-- The canonical wrapped-D0 coefficient at `rho = 0` is `2 * pi`; its
coarse enclosure from `333/106 < pi < 355/113` and its finer enclosure
from the next convergent pair are consistent (the finer refines the
coarser), and the `2 * pi` and `4 * pi` enclosures are disjoint, so the
coefficient is registered per named background, never as a constant
across backgrounds (Proposition 11.6h). All statements are exact
rational comparisons, discharged by `norm_num`. -/
def encTwoPiCoarse : EncReal := ⟨666 / 106, 710 / 113, by norm_num⟩

def encTwoPiFine : EncReal := ⟨207986 / 33102, 208696 / 33215, by norm_num⟩

def encFourPiCoarse : EncReal := ⟨1332 / 106, 1420 / 113, by norm_num⟩

theorem enc_fine_refines_coarse :
    encTwoPiCoarse.lo ≤ encTwoPiFine.lo ∧
    encTwoPiFine.hi ≤ encTwoPiCoarse.hi := by
  refine ⟨by norm_num [encTwoPiCoarse, encTwoPiFine],
    by norm_num [encTwoPiCoarse, encTwoPiFine]⟩

theorem enc_fine_width_lt :
    encTwoPiFine.hi - encTwoPiFine.lo <
    encTwoPiCoarse.hi - encTwoPiCoarse.lo := by
  norm_num [encTwoPiCoarse, encTwoPiFine]

theorem enc_two_pi_disjoint_four_pi :
    encTwoPiCoarse.hi < encFourPiCoarse.lo := by
  norm_num [encTwoPiCoarse, encFourPiCoarse]

end EnclosedReal

end ZeroTypeKernel
#print axioms ZeroTypeKernel.powF_order
#print axioms ZeroTypeKernel.powF_lead
#print axioms ZeroTypeKernel.compF_order
#print axioms ZeroTypeKernel.compF_lead
#print axioms ZeroTypeKernel.powF_two
#print axioms ZeroTypeKernel.mulF_order
#print axioms ZeroTypeKernel.mulF_lead
#print axioms ZeroTypeKernel.recipF_order
#print axioms ZeroTypeKernel.recipF_lead
#print axioms ZeroTypeKernel.recipF_involutive_order
#print axioms ZeroTypeKernel.recipF_involutive_lead
#print axioms ZeroTypeKernel.scaleF_lead_injective
#print axioms ZeroTypeKernel.scaleF_order
#print axioms ZeroTypeKernel.mulF_many_to_one
#print axioms ZeroTypeKernel.squareF_sign_loss
#print axioms ZeroTypeKernel.collapse_many_to_one
#print axioms ZeroTypeKernel.collapse_identically_zero
#print axioms ZeroTypeKernel.expr_sound
#print axioms ZeroTypeKernel.EncReal.meet_contains
#print axioms ZeroTypeKernel.enc_fine_refines_coarse
#print axioms ZeroTypeKernel.enc_fine_width_lt
#print axioms ZeroTypeKernel.enc_two_pi_disjoint_four_pi
