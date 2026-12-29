import HodgeNonlinearIntegralBlockProfiles
/-! Exact sparse polynomial differentiation and determinant expansion
of the four published nonlinear three-coordinate block equation
factorizations, independently of closedBlock. Inputs qA,qD,qW and
linear are taken from nonlinear_block_period_independent.mjs
(Git blob fc99045ce181a382742e130c469c680a06af5ed5). Coefficient
normal form uses the existing mu^4=mu^2-1, k^3=2 arithmetic.
This verifies the full polynomial coefficient identities, before
the monomial truncation. It is not a geometric residue/Betti theorem,
field action, projected matrix or rank. -/
namespace WST.Hodge.NonlinearBlockJacobianArithmetic
open WST.Hodge.NonlinearIntegralBlockProfiles
set_option maxRecDepth 15000
set_option maxHeartbeats 10000000

def pterm (e : Exp) (c : Coeff) : Poly := polyTerm e c
def one : Poly := pterm (0,0,0) [(1,0,0)]
def pa : Poly := pterm (1,0,0) [(1,0,0)]
def pb : Poly := pterm (0,1,0) [(1,0,0)]
def pc : Poly := pterm (0,0,1) [(1,0,0)]
def pscale (c : Coeff) (p : Poly) : Poly := polyTimes (pterm (0,0,0) c) p
def pneg (p : Poly) : Poly := pscale [(-1,0,0)] p
def psq (p : Poly) : Poly := polyTimes p p
def pcube (p : Poly) : Poly := polyTimes (psq p) p
def ppow (p : Poly) : Nat → Poly
  | 0 => one
  | n+1 => polyTimes p (ppow p n)

def qA : Poly × Poly × Poly :=
  let A := psq pa
  let B := pscale [(1,0,1)] (polyTimes pb pc)
  (A ++ pneg B,psq A ++ polyTimes A B ++ psq B,pcube pb ++ pcube pc)

def qD : Poly × Poly × Poly :=
  let A := psq pa
  let B := psq pb
  let C := psq pc
  (A ++ B ++ C,
   psq A ++ psq B ++ psq C ++ pneg (polyTimes A B) ++ pneg (polyTimes A C) ++ pneg (polyTimes B C),
   pscale sqrt3 (polyTimes (polyTimes pa pb) pc))

def qW : Poly × Poly × Poly :=
  let A := psq pa
  let V := pscale [(1,0,2)] (psq pb) ++ psq pc
  (A ++ V,psq A ++ pneg (polyTimes A V) ++ psq V,
   pscale (times [(1,3,0)] sqrt3) (polyTimes pb (psq pb ++ pscale [(1,0,1)] (psq pc))))

def qL : Poly × Poly × Poly :=
  let v := pscale [(1,1,0)] pc
  (pb ++ pneg v,
   (List.range 6).flatMap (fun j => polyTimes (ppow pb (5-j)) (ppow v j)),
   pcube pa)

def equations : Kind → Poly × Poly × Poly
  | .a => qA
  | .d => qD
  | .l => qL
  | .w => qW

def sextic : Poly := ppow pa 6 ++ ppow pb 6 ++ ppow pc 6
def factorSum (k : Kind) : Poly :=
  let (q,g,s) := equations k
  polyTimes q g ++ psq s

def expAt (e : Exp) (i : Fin 3) : Nat :=
  if i=0 then e.1 else if i=1 then e.2.1 else e.2.2

def expDec (e : Exp) (i : Fin 3) : Exp :=
  if i=0 then (e.1-1,e.2.1,e.2.2)
  else if i=1 then (e.1,e.2.1-1,e.2.2) else (e.1,e.2.1,e.2.2-1)

def derivative (p : Poly) (i : Fin 3) : Poly :=
  p.filterMap (fun t =>
    let n := expAt t.1 i
    if n=0 then none else some (expDec t.1 i,(Int.ofNat n*t.2.1,t.2.2.1,t.2.2.2)))

def jacobian (q g s : Poly) : Poly :=
  let p (i j k : Fin 3) := polyTimes (polyTimes (derivative q i) (derivative g j)) (derivative s k)
  p 0 1 2 ++ p 1 2 0 ++ p 2 0 1 ++ pneg (p 0 2 1) ++ pneg (p 1 0 2) ++ pneg (p 2 1 0)

def actualJacobian (k : Kind) : Poly :=
  let (q,g,s) := equations k
  jacobian q g s

def support (p : Poly) : List Exp := p.map Prod.fst
def samePolyCheck (p q : Poly) : Bool :=
  (support p ++ support q).all (fun e =>
    decide (reduce12 (polyCoeff p e) = reduce12 (polyCoeff q e)))

theorem coefficient_zero_outside (p : Poly) (e : Exp) (h : e ∉ support p) :
    polyCoeff p e=[] := by
  induction p with
  | nil => rfl
  | cons t ts ih =>
    have ht : e ≠ t.1 := by
      intro he
      apply h
      simp [support,he]
    have hs : e ∉ support ts := by
      intro hm
      apply h
      simp [support] at hm ⊢
      exact Or.inr hm
    have hne : t.1 ≠ e := Ne.symm ht
    simpa [polyCoeff,hne] using ih hs

theorem samePoly_sound (p q : Poly) (h : samePolyCheck p q=true) (e : Exp) :
    reduce12 (polyCoeff p e) = reduce12 (polyCoeff q e) := by
  by_cases hm : e ∈ support p ++ support q
  · exact of_decide_eq_true ((List.all_eq_true.mp h) e hm)
  · have h1 : e ∉ support p := fun he => hm (List.mem_append_left _ he)
    have h2 : e ∉ support q := fun he => hm (List.mem_append_right _ he)
    rw [coefficient_zero_outside p e h1,coefficient_zero_outside q e h2]

theorem factor_a : samePolyCheck (factorSum .a) sextic=true := by decide
theorem factor_d : samePolyCheck (factorSum .d) sextic=true := by decide
theorem factor_l : samePolyCheck (factorSum .l) sextic=true := by decide
theorem factor_w : samePolyCheck (factorSum .w) sextic=true := by decide

theorem actual_factor_identity (k : Kind) (e : Exp) :
    reduce12 (polyCoeff (factorSum k) e) = reduce12 (polyCoeff sextic e) := by
  apply samePoly_sound
  cases k
  · exact factor_a
  · exact factor_d
  · exact factor_l
  · exact factor_w

theorem jacobian_a : samePolyCheck (actualJacobian .a) (closedBlock .a)=true := by decide
theorem jacobian_d : samePolyCheck (actualJacobian .d) (closedBlock .d)=true := by decide
theorem jacobian_l : samePolyCheck (actualJacobian .l) (closedBlock .l)=true := by decide
theorem jacobian_w : samePolyCheck (actualJacobian .w) (closedBlock .w)=true := by decide

theorem actual_jacobian_identity (k : Kind) (e : Exp) :
    reduce12 (polyCoeff (actualJacobian k) e) =
      reduce12 (polyCoeff (closedBlock k) e) := by
  apply samePoly_sound
  cases k
  · exact jacobian_a
  · exact jacobian_d
  · exact jacobian_l
  · exact jacobian_w

theorem closed_certificate (k : Kind) : checkClosed k=true := by
  cases k
  · exact closed_a_exact
  · exact closed_d_exact
  · exact closed_l_exact
  · exact closed_w_exact

theorem actual_jacobian_literal (k : Kind) (e : Exp) (h : e ∈ admissible) :
    reduce12 (polyCoeff (actualJacobian k) e) =
      reduce12 (polyCoeff (literalBlock k) e) := by
  rw [actual_jacobian_identity]
  exact of_decide_eq_true ((List.all_eq_true.mp (closed_certificate k)) e h)

#print axioms coefficient_zero_outside
#print axioms samePoly_sound
#print axioms factor_a
#print axioms factor_d
#print axioms factor_l
#print axioms factor_w
#print axioms actual_factor_identity
#print axioms jacobian_a
#print axioms jacobian_d
#print axioms jacobian_l
#print axioms jacobian_w
#print axioms actual_jacobian_identity
#print axioms closed_certificate
#print axioms actual_jacobian_literal
end WST.Hodge.NonlinearBlockJacobianArithmetic
