import Init
/-! Exact closed-block coefficient and signed upstream integer-profile
arithmetic for nonlinear Fermat sextic seeds. Inputs are the published
closed A,D,L,W block Jacobian expressions and character weights in
nonlinear_block_period_independent.mjs (Git blob fc99045ce181a382742e130c469c680a06af5ed5).
This checks closed expression expansion in the truncated monomial
quotient, sparse integer coefficient arithmetic in the stated reduction
basis, and the 864 signed block values. It does not establish the actual
geometric Jacobian/residue determinant formula, the full-dimensional
geometric Pham comparison, finite-field DFT, projected rank, or Hodge
conjecture. -/
namespace WST.Hodge.NonlinearIntegralBlockProfiles
set_option maxRecDepth 12000
set_option maxHeartbeats 8000000

-- Coefficient n * mu^u * k^v; mu^4=mu^2-1, k^3=2.
abbrev Mono := Int × Nat × Nat
abbrev Coeff := List Mono
abbrev Four := Int × Int × Int × Int
abbrev Odd := Int × Int
abbrev Exp := Nat × Nat × Nat
abbrev Poly := List (Exp × Mono)

def mulMono (a b : Mono) : Mono :=
  (a.1*b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def times (a b : Coeff) : Coeff :=
  a.flatMap (fun x => b.map (mulMono x))
def scale (n : Int) (a : Coeff) : Coeff := a.map (fun m => (n*m.1,m.2.1,m.2.2))
def sqrt3 : Coeff := [(2,1,0),(-1,3,0)]
def muStep (v : Four) : Four := (-v.2.2.2,v.1,v.2.1+v.2.2.2,v.2.2.1)
def muPower : Nat → Four
  | 0 => (1,0,0,0)
  | n+1 => muStep (muPower n)
def muCoord (v : Four) (i : Nat) : Int :=
  if i = 0 then v.1 else if i = 1 then v.2.1 else if i = 2 then v.2.2.1 else v.2.2.2

def reduceCoord (c : Coeff) (i : Nat) : Int :=
  c.foldl (fun a m =>
    if m.2.2%3 = i/4 then
      a+m.1 * (2 : Int)^(m.2.2/3) * muCoord (muPower (m.2.1%12)) (i%4)
    else a) 0

def reduce12 (c : Coeff) : List Int := (List.range 12).map (reduceCoord c)

theorem mu_relation : muPower 4 = (-1,0,1,0) := by decide
theorem mu_period : muPower 12 = (1,0,0,0) := by decide
theorem k_relation : reduce12 [(1,0,3)] = [2,0,0,0,0,0,0,0,0,0,0,0] := by decide

def polyTerm (e : Exp) (c : Coeff) : Poly := c.map (fun m => (e,m))
def addExp (a b : Exp) : Exp := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def polyTimes (a b : Poly) : Poly :=
  a.flatMap (fun x => b.map (fun y => (addExp x.1 y.1,mulMono x.2 y.2)))
def polyCoeff (p : Poly) (e : Exp) : Coeff :=
  (p.filter (fun t => t.1 = e)).map Prod.snd

inductive Kind where
  | a | d | l | w
  deriving DecidableEq

def kinds : List Kind := [.a,.d,.l,.w]

-- Closed block expressions as given in the cited source, represented
-- before reduction of their coefficient monomials.
def closedBlock : Kind → Poly
  | .a => polyTimes
      (polyTimes (polyTerm (1,0,0) [(18,0,1)])
        (polyTerm (2,0,0) [(1,0,0)] ++ polyTerm (0,1,1) [(1,0,1)]))
      (polyTerm (0,0,3) [(1,0,0)] ++ polyTerm (0,3,0) [(-1,0,0)])
  | .d => polyTimes
      (polyTimes (polyTimes (polyTerm (0,0,0) (scale 12 sqrt3))
        (polyTerm (0,2,0) [(1,0,0)] ++ polyTerm (2,0,0) [(-1,0,0)]))
        (polyTerm (0,0,2) [(1,0,0)] ++ polyTerm (2,0,0) [(-1,0,0)]))
      (polyTerm (0,0,2) [(1,0,0)] ++ polyTerm (0,2,0) [(-1,0,0)])
  | .l => (List.range 5).flatMap (fun j => polyTerm (2,4-j,j) [(18,j+1,0)])
  | .w => polyTimes
      (polyTimes (polyTerm (1,0,1) (times [(12,3,0)] sqrt3))
        (polyTerm (0,2,0) [(1,0,2)] ++ polyTerm (0,0,2) [(1,0,0)] ++
          polyTerm (2,0,0) [(-1,0,0)]))
      (polyTerm (0,2,0) [(1,0,0)] ++ polyTerm (0,0,2) [(-1,0,1)])

-- Source exponents, reduced determinant coefficients, and exact odd
-- weighted coefficients in the basis (mu,mu^3).
structure Datum where
  power : Exp
  coeff : Coeff
  weighted : Odd

def data : Kind → List Datum
  | .a => [⟨(3,0,3),[(18,0,1)],(-432,216)⟩,⟨(3,3,0),[(-18,0,1)],(432,-216)⟩,⟨(1,1,4),[(18,0,2)],(-432,216)⟩,⟨(1,4,1),[(-18,0,2)],(432,-216)⟩]
  | .d => [⟨(2,4,0),[(24,1,0),(-12,3,0)],(-288,144)⟩,⟨(4,2,0),[(-24,1,0),(12,3,0)],(288,-144)⟩,⟨(4,0,2),[(24,1,0),(-12,3,0)],(-288,144)⟩,⟨(2,0,4),[(-24,1,0),(12,3,0)],(288,-144)⟩,⟨(0,2,4),[(24,1,0),(-12,3,0)],(-288,144)⟩,⟨(0,4,2),[(-24,1,0),(12,3,0)],(288,-144)⟩]
  | .l => [⟨(2,4,0),[(18,1,0)],(-216,0)⟩,⟨(2,3,1),[(18,2,0)],(-216,-216)⟩,⟨(2,2,2),[(18,3,0)],(0,-432)⟩,⟨(2,1,3),[(-18,0,0),(18,2,0)],(216,-432)⟩,⟨(2,0,4),[(-18,1,0),(18,3,0)],(216,-216)⟩]
  | .w => [⟨(1,4,1),[(-12,0,2),(24,2,2)],(0,-432)⟩,⟨(1,2,3),[(12,0,0),(-24,2,0)],(0,432)⟩,⟨(3,2,1),[(12,0,0),(-24,2,0)],(0,432)⟩,⟨(3,0,3),[(-12,0,1),(24,2,1)],(0,-432)⟩]

def literalBlock (k : Kind) : Poly :=
  (data k).flatMap (fun t => polyTerm t.power t.coeff)

def admissible : List Exp :=
  ((List.range 5).flatMap (fun a => (List.range 5).flatMap (fun b =>
    (List.range 5).map (fun c => (a,b,c))))).filter (fun e => e.1+e.2.1+e.2.2=6)

def checkClosed (k : Kind) : Bool :=
  admissible.all (fun e => decide
    (reduce12 (polyCoeff (closedBlock k) e) = reduce12 (polyCoeff (literalBlock k) e)))

theorem closed_a_exact : checkClosed .a = true := by decide
theorem closed_d_exact : checkClosed .d = true := by decide
theorem closed_l_exact : checkClosed .l = true := by decide
theorem closed_w_exact : checkClosed .w = true := by decide

#print axioms mu_relation
#print axioms mu_period
#print axioms k_relation
#print axioms closed_a_exact
#print axioms closed_d_exact
#print axioms closed_l_exact
#print axioms closed_w_exact

def character (e : Exp) : Exp := (e.1+1,e.2.1+1,e.2.2+1)
def gamma3 (a : Exp) : Coeff :=
  let l := [a.1,a.2.1,a.2.2]
  if l.contains 1 && l.contains 5 then [(6,0,0)]
  else if l.contains 1 then times [(1,0,5)] sqrt3
  else if l.contains 5 then times [(1,0,4)] sqrt3
  else if l.contains 2 then scale 2 sqrt3
  else [(3,0,0)]

def rootDifference (a : Nat) : Coeff := [(1,2*a,0),(-1,0,0)]
def weightedCoeff (t : Datum) : Coeff :=
  let a := character t.power
  times (times (times (times t.coeff (gamma3 a)) (rootDifference a.1))
    (rootDifference a.2.1)) (rootDifference a.2.2)

def oddEmbed (w : Odd) : List Int := [0,w.1,0,w.2,0,0,0,0,0,0,0,0]
def checkWeight (t : Datum) : Bool := decide (reduce12 (weightedCoeff t) = oddEmbed t.weighted)
def validPower (t : Datum) : Bool :=
  let e := t.power
  decide (e.1 < 5 ∧ e.2.1 < 5 ∧ e.2.2 < 5 ∧ e.1+e.2.1+e.2.2 = 6)

theorem block_term_counts : kinds.map (fun k => (data k).length) = [4,6,5,4] := by decide
theorem all_powers_valid : kinds.all (fun k => (data k).all validPower) = true := by decide
theorem weighted_a_exact : (data .a).all checkWeight = true := by decide
theorem weighted_d_exact : (data .d).all checkWeight = true := by decide
theorem weighted_l_exact : (data .l).all checkWeight = true := by decide
theorem weighted_w_exact : (data .w).all checkWeight = true := by decide

#print axioms block_term_counts
#print axioms all_powers_valid
#print axioms weighted_a_exact
#print axioms weighted_d_exact
#print axioms weighted_l_exact
#print axioms weighted_w_exact

-- Rotate the odd two-coordinate vector by zeta^phase = mu^(2*phase).
def rotateOdd (w : Odd) (j : Nat) : Odd :=
  let a := muPower ((1+2*j)%12)
  let b := muPower ((3+2*j)%12)
  (w.1*a.2.1+w.2*b.2.1,w.1*a.2.2.2+w.2*b.2.2.2)

theorem odd_rotation_closed : ∀ j : Fin 6,
    (muPower ((1+2*j.val)%12)).1 = 0 ∧ (muPower ((1+2*j.val)%12)).2.2.1 = 0 ∧
    (muPower ((3+2*j.val)%12)).1 = 0 ∧ (muPower ((3+2*j.val)%12)).2.2.1 = 0 := by decide

def profileSum (k : Kind) (n : Nat) : Odd :=
  let x := n/36
  let y := n/6%6
  let z := n%6
  (data k).foldl (fun acc t =>
    let a := character t.power
    let w := rotateOdd t.weighted ((a.1*x+a.2.1*y+a.2.2*z)%6)
    (acc.1+w.1,acc.2+w.2)) (0,0)

-- Exact integer profile obtained by the published coefficient pure-i
-- check; use multiplication, not division by a bad-prime denominator.
def integerProfile : Kind → List Int
  | .a => [0,1,0,0,0,-1,-1,0,0,0,1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,1,0,0,0,-1,-1,0,0,0,1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,1,0,0,0,-1,-1,0,0,0,1,0,0,1,0,0,0,-1,-1,0,0,0,1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,1,0,0,0,-1,-1,0,0,0,1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,-1,0,1,0,0,1,0,-1,0,0,-1,0,1,0,0,1,0,-1,0,0,0,0,1,0,0,0,-1,-1,0,0,0,1,0]
  | .d => [0,0,0,0,0,0,0,0,-1,0,0,1,0,1,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,-1,0,-1,0,0,1,0,0,0,1,0,0,-1,0,0,0,0,0,0,-1,0,0,1,0,0,0,0,-1,0,0,1,0,0,0,0,0,0,1,0,0,-1,0,0,0,-1,0,0,1,0,1,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,-1,0,-1,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,-1,0,-1,0,0,1,0,0,0,0,0,0,0,0,0,-1,0,0,1,0,1,0,0,-1,0,0,0,-1,0,0,1,0,0,0,0,0,0,1,0,0,-1,0,0,0,0,1,0,0,-1,0,0,0,0,0,0,-1,0,0,1,0,0,0,1,0,0,-1,0,-1,0,0,1,0,0,0,0,0,0,0,0,0,-1,0,0,1,0,1,0,0,-1,0,0,0,0,0,0,0,0]
  | .l => [-1,0,0,0,0,1,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,1,0,0,0,0,-1,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,-1,0,0,0,0,1,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,1,0,0,0,0,-1,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,-1,0,0,0,0,1,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,0,0,0,0,0,1,-1,1,0,0,0,0,-1,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1,0,0,0,0,0,-1,1]
  | .w => [0,0,0,0,0,0,-1,0,1,-1,0,1,1,-1,0,1,-1,0,0,0,0,0,0,0,1,0,-1,1,0,-1,-1,1,0,-1,1,0,0,1,-1,0,1,-1,0,0,0,0,0,0,-1,1,0,-1,1,0,0,-1,1,0,-1,1,0,0,0,0,0,0,1,-1,0,1,-1,0,0,-1,1,0,-1,1,1,0,-1,1,0,-1,0,0,0,0,0,0,0,1,-1,0,1,-1,-1,0,1,-1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,1,-1,0,1,1,-1,0,1,-1,0,0,0,0,0,0,0,1,0,-1,1,0,-1,-1,1,0,-1,1,0,0,1,-1,0,1,-1,0,0,0,0,0,0,-1,1,0,-1,1,0,0,-1,1,0,-1,1,0,0,0,0,0,0,1,-1,0,1,-1,0,0,-1,1,0,-1,1,1,0,-1,1,0,-1,0,0,0,0,0,0,0,1,-1,0,1,-1,-1,0,1,-1,0,1,0,0,0,0,0,0]

def profileCheck (k : Kind) : Bool :=
  decide ((List.range 216).map (profileSum k) =
    (integerProfile k).map (fun n => (0,1296*n)))

theorem profile_a_exact : profileCheck .a = true := by decide
theorem profile_d_exact : profileCheck .d = true := by decide
theorem profile_l_exact : profileCheck .l = true := by decide
theorem profile_w_exact : profileCheck .w = true := by decide
theorem all_integer_signs : kinds.all (fun k =>
    (integerProfile k).all (fun v => decide (v = 0 ∨ v = 1 ∨ v = -1))) = true := by decide
theorem profile_support_counts : kinds.map (fun k =>
    ((integerProfile k).filter (fun v => v ≠ 0)).length) = [72,48,72,96] := by decide

#print axioms odd_rotation_closed
#print axioms profile_a_exact
#print axioms profile_d_exact
#print axioms profile_l_exact
#print axioms profile_w_exact
#print axioms all_integer_signs
#print axioms profile_support_counts
end WST.Hodge.NonlinearIntegralBlockProfiles
