import Init
/-! Standalone integer first-difference lift arithmetic on six homogeneous
labels. The formula in explicit_cone_primitive_independent.mjs (Git blob
136872cdd7a18f4ce873b940336f83040dd6e38c) uses surface labels
(g0-g5+1,g1-g5+1,g2-g5+1), and the first-difference factor
delta_(g4-g3,0)-delta_(g4-g3,5). This module works with an arbitrary
surface profile and proves the exact arithmetic sign, independent block
translation/rebase invariance and local cancellation.
Actual geometric residue-lift theorem and its signedSurfaceAt
instantiation, field-character action, DFT and rank remain separate. -/
namespace WST.Hodge.ConeFirstDifferenceLift
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

abbrev Label6 := Fin 6 → Fin 6
abbrev SurfaceProfile := Fin 216 → Int

def plus (a b : Fin 6) : Fin 6 :=
  ⟨(a.val+b.val)%6,Nat.mod_lt _ (by decide)⟩
def minus (a b : Fin 6) : Fin 6 :=
  ⟨(a.val+6-b.val)%6,Nat.mod_lt _ (by decide)⟩

theorem minus_common_shift : ∀ a b c : Fin 6,
    minus (plus a c) (plus b c) = minus a b := by decide
theorem minus_as_plus : ∀ a b : Fin 6, minus a b = plus a (minus 0 b) := by decide
theorem minus_self : ∀ a : Fin 6, minus a a = 0 := by decide

def indexOf (a b c : Fin 6) : Fin 216 :=
  ⟨(36*a.val+6*b.val+c.val)%216,Nat.mod_lt _ (by decide)⟩

theorem index_exact : ∀ a b c : Fin 6,
    (indexOf a b c).val = 36*a.val+6*b.val+c.val := by decide

def surfaceIndex (g : Label6) : Fin 216 :=
  indexOf (plus (minus (g 0) (g 5)) 1)
    (plus (minus (g 1) (g 5)) 1) (plus (minus (g 2) (g 5)) 1)

def localSign (d : Fin 6) : Int := if d = 0 then 1 else if d = 5 then -1 else 0

-- The exact local sign convention, including the zero complement.
theorem local_sign_convention : ∀ d : Fin 6,
    localSign d = if d.val % 6 = 0 then 1
      else if d.val % 6 = 5 then -1 else 0 := by decide

theorem local_sign_values :
    List.ofFn (fun d : Fin 6 => localSign d) = [1,0,0,0,0,-1] := by decide

def pairDifference (g : Label6) : Fin 6 := minus (g 4) (g 3)
def lift (f : SurfaceProfile) (g : Label6) : Int :=
  f (surfaceIndex g) * localSign (pairDifference g)

theorem first_difference (f : SurfaceProfile) (g : Label6) :
    lift f g = if pairDifference g = 0 then f (surfaceIndex g)
      else if pairDifference g = 5 then -f (surfaceIndex g) else 0 := by
  by_cases h0 : pairDifference g = 0
  · simp [lift,localSign,h0]
  · by_cases h5 : pairDifference g = 5
    · simp [lift,localSign,h0,h5]
    · simp [lift,localSign,h0,h5]

-- Stronger than common shift: the two disjoint blocks admit
-- independent homogeneous translations.
def blockShift (g : Label6) (a b : Fin 6) : Label6 :=
  fun i => if i = 3 ∨ i = 4 then plus (g i) b else plus (g i) a

theorem surface_block_invariant (g : Label6) (a b : Fin 6) :
    surfaceIndex (blockShift g a b) = surfaceIndex g := by
  simp [surfaceIndex,blockShift,minus_common_shift]

theorem difference_block_invariant (g : Label6) (a b : Fin 6) :
    pairDifference (blockShift g a b) = pairDifference g := by
  simp [pairDifference,blockShift,minus_common_shift]

theorem lift_block_invariant (f : SurfaceProfile) (g : Label6) (a b : Fin 6) :
    lift f (blockShift g a b) = lift f g := by
  simp only [lift,surface_block_invariant,difference_block_invariant]

def commonShift (g : Label6) (a : Fin 6) : Label6 := fun i => plus (g i) a

theorem common_is_block (g : Label6) (a : Fin 6) :
    commonShift g a = blockShift g a a := by
  funext i
  simp [commonShift,blockShift]

theorem lift_common_invariant (f : SurfaceProfile) (g : Label6) (a : Fin 6) :
    lift f (commonShift g a) = lift f g := by
  rw [common_is_block,lift_block_invariant]

def rebase (g : Label6) : Label6 := fun i => minus (g i) (g 5)

theorem rebase_eq_shift (g : Label6) :
    rebase g = commonShift g (minus 0 (g 5)) := by
  funext i
  exact minus_as_plus _ _

theorem rebase_fixed (g : Label6) : rebase g 5 = 0 := minus_self _

theorem lift_rebase_invariant (f : SurfaceProfile) (g : Label6) :
    lift f (rebase g) = lift f g := by
  rw [rebase_eq_shift,lift_common_invariant]

-- The pair's first-difference factor sums to zero in either coordinate.
theorem local_left_norm : ∀ a : Fin 6,
    (List.ofFn (fun b : Fin 6 => localSign (minus b a))).sum = 0 := by decide
theorem local_right_norm : ∀ a : Fin 6,
    (List.ofFn (fun b : Fin 6 => localSign (minus a b))).sum = 0 := by decide

#print axioms minus_common_shift
#print axioms minus_as_plus
#print axioms minus_self
#print axioms index_exact
#print axioms local_sign_convention
#print axioms local_sign_values
#print axioms first_difference
#print axioms surface_block_invariant
#print axioms difference_block_invariant
#print axioms lift_block_invariant
#print axioms common_is_block
#print axioms lift_common_invariant
#print axioms rebase_eq_shift
#print axioms rebase_fixed
#print axioms lift_rebase_invariant
#print axioms local_left_norm
#print axioms local_right_norm
end WST.Hodge.ConeFirstDifferenceLift
