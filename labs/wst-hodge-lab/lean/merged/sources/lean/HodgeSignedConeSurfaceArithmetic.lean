import Mathlib.Data.List.Nodup
/-! Exact sparse signed surface source of the explicit cone.
Four seed profiles and 37 independently evaluated term determinants
are extracted from explicit_cone_primitive_independent.mjs (Git blob
136872cdd7a18f4ce873b940336f83040dd6e38c). The actual E periods, 37 shift
descriptors and coefficients are from divisor-equation-target.json (blob
5da53d82616194939f93622666fd3528814414a7); signed 216-entry surface
target from cone-completion.json (blob
8188801a8db40171eb8c1aa766a6cf58730f22c8).
Both sign supports and typed affine address bijection are checked, so
zero complement follows. Actual defining-equation determinant calculations
and geometric residue comparison remain premises. No DFT or rank claim. -/
namespace WST.Hodge.SignedConeSurfaceArithmetic
set_option maxRecDepth 30000
set_option maxHeartbeats 25000000
abbrev Label := Fin 6 × Fin 6 × Fin 6
def plus (a b : Fin 6) : Fin 6 := ⟨(a.val+b.val)%6, by omega⟩
def minus (a b : Fin 6) : Fin 6 := ⟨(a.val+6-b.val)%6, by omega⟩
theorem minus_plus : ∀ a b : Fin 6, minus (plus a b) b = a := by decide
theorem plus_minus : ∀ a b : Fin 6, plus (minus a b) b = a := by decide
def shiftForward (s g : Label) : Label :=
  (plus g.1 s.1,plus g.2.1 s.2.1,plus g.2.2 s.2.2)
def shiftBackward (s g : Label) : Label :=
  (minus g.1 s.1,minus g.2.1 s.2.1,minus g.2.2 s.2.2)
theorem shift_left (s g : Label) : shiftBackward s (shiftForward s g) = g := by
  rcases s with ⟨a,b,c⟩
  rcases g with ⟨x,y,z⟩
  simp [shiftForward,shiftBackward,minus_plus]
theorem shift_right (s g : Label) : shiftForward s (shiftBackward s g) = g := by
  rcases s with ⟨a,b,c⟩
  rcases g with ⟨x,y,z⟩
  simp [shiftForward,shiftBackward,plus_minus]
inductive PermKind where
  | identity | swap01 | swap12 | cycle0231 | cycle1302
  deriving DecidableEq
def permCode : PermKind → List Nat
  | .identity => [0,1,2,3]
  | .swap01 => [1,0,2,3]
  | .swap12 => [0,2,1,3]
  | .cycle0231 => [0,2,3,1]
  | .cycle1302 => [1,3,0,2]
def permNegative : PermKind → Bool
  | .swap01 | .swap12 | .cycle1302 => true
  | _ => false
-- Five homogeneous coordinate permutations, rebasing the fourth to zero.
def permForward (p : PermKind) (g : Label) : Label :=
  let (a,b,c) := g
  match p with
  | .identity => (a,b,c)
  | .swap01 => (b,a,c)
  | .swap12 => (a,c,b)
  | .cycle0231 => (minus a b,minus c b,minus 0 b)
  | .cycle1302 => (minus b c,minus 0 c,minus a c)
def permBackward (p : PermKind) (g : Label) : Label :=
  let (a,b,c) := g
  match p with
  | .identity => (a,b,c)
  | .swap01 => (b,a,c)
  | .swap12 => (a,c,b)
  | .cycle0231 => (minus a c,minus 0 c,minus b c)
  | .cycle1302 => (minus c b,minus a b,minus 0 b)
def permCodeForward (p : PermKind) (g : Label) : Label :=
  let x : List (Fin 6) := [g.1,g.2.1,g.2.2,0]
  let z := (permCode p).map (fun k => x[k]?.getD 0)
  let r := z[3]?.getD 0
  (minus (z[0]?.getD 0) r,minus (z[1]?.getD 0) r,minus (z[2]?.getD 0) r)
theorem perm_code_exact (p : PermKind) (g : Label) :
    permForward p g = permCodeForward p g := by
  rcases g with ⟨a,b,c⟩
  cases p <;> revert a b c <;> decide
def inversionCount : List Nat → Nat
  | [] => 0
  | a::as => (as.filter (fun b => b < a)).length + inversionCount as
theorem perm_sign_exact (p : PermKind) :
    permNegative p = decide (inversionCount (permCode p) % 2 = 1) := by
  cases p <;> decide
theorem perm_left (p : PermKind) (g : Label) :
    permBackward p (permForward p g) = g := by
  rcases g with ⟨a,b,c⟩
  cases p <;> revert a b c <;> decide
theorem perm_right (p : PermKind) (g : Label) :
    permForward p (permBackward p g) = g := by
  rcases g with ⟨a,b,c⟩
  cases p <;> revert a b c <;> decide
def encode (g : Label) : Fin 216 :=
  ⟨36*g.1.val + 6*g.2.1.val + g.2.2.val, by
    have h0 := g.1.isLt; have h1 := g.2.1.isLt; have h2 := g.2.2.isLt; omega⟩
def decode (i : Fin 216) : Label :=
  (⟨i.val/36,by omega⟩,⟨i.val/6%6,by omega⟩,⟨i.val%6,by omega⟩)
theorem encode_decode : ∀ i : Fin 216, encode (decode i) = i := by decide
theorem decode_encode (g : Label) : decode (encode g) = g := by
  rcases g with ⟨a,b,c⟩
  revert a b c
  decide
inductive SurfaceKind where
  | line | aoki | diagonal | weighted
  deriving DecidableEq
structure Term where
  kind : SurfaceKind
  permutation : PermKind
  shift : Label
  coefficient : Int
  sign : Int
  degree : Int
def forward (t : Term) (i : Fin 216) : Fin 216 :=
  encode (shiftForward t.shift (permForward t.permutation (decode i)))
def backward (t : Term) (i : Fin 216) : Fin 216 :=
  encode (permBackward t.permutation (shiftBackward t.shift (decode i)))
theorem address_left (t : Term) (i : Fin 216) : backward t (forward t i) = i := by
  simp [backward,forward,decode_encode,shift_left,perm_left,encode_decode]
theorem address_right (t : Term) (i : Fin 216) : forward t (backward t i) = i := by
  simp [backward,forward,decode_encode,perm_right,shift_right,encode_decode]
#print axioms minus_plus
#print axioms plus_minus
#print axioms shift_left
#print axioms shift_right
#print axioms perm_code_exact
#print axioms perm_sign_exact
#print axioms perm_left
#print axioms perm_right
#print axioms encode_decode
#print axioms decode_encode
#print axioms address_left
#print axioms address_right
structure Support where
  pos : List (Fin 216)
  neg : List (Fin 216)
def valueAt (s : Support) (i : Fin 216) : Int :=
  if i ∈ s.pos then 1 else if i ∈ s.neg then -1 else 0
def seed : SurfaceKind → Support
  | .line => ⟨[0,31,37,42,79,84,121,126,163,168,205,210],[1,30,36,43,78,85,120,127,162,169,204,211]⟩
  | .aoki => ⟨[1,10,17,20,27,30,39,42,49,58,65,68,77,80,87,90,97,106,109,118,125,128,135,138,147,150,157,166,173,176,185,188,195,198,205,214],[5,6,15,22,25,32,37,44,53,54,63,70,75,82,85,92,101,102,113,114,123,130,133,140,145,152,161,162,171,178,183,190,193,200,209,210]⟩
  | .diagonal => ⟨[11,13,26,34,38,51,59,66,76,78,91,99,116,124,137,139,149,156,164,177,181,189,202,204],[8,16,29,31,41,48,56,69,73,81,94,96,119,121,134,142,146,159,167,174,184,186,199,207]⟩
  | .weighted => ⟨[8,11,12,15,24,27,31,34,37,40,49,52,56,59,66,69,74,77,78,81,91,94,98,101,116,119,120,123,132,135,139,142,145,148,157,160,164,167,174,177,182,185,186,189,199,202,206,209],[6,9,13,16,26,29,30,33,38,41,48,51,55,58,67,70,73,76,80,83,92,95,96,99,114,117,121,124,134,137,138,141,146,149,156,159,163,166,175,178,181,184,188,191,200,203,204,207]⟩
def explicitE : List Int := [1,0,0,-1,0,0,0,0,1,0,0,-1,-1,0,-1,1,0,1,1,0,0,-1,0,0,0,0,1,0,0,-1,-1,0,-1,1,0,1,-1,1,0,1,-1,0,0,-1,0,0,1,0,1,0,0,-1,0,0,-1,1,0,1,-1,0,0,-1,0,0,1,0,1,0,0,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,1,0,0,0,0,-1,0,0,1,1,0,1,-1,0,-1,-1,0,0,1,0,0,0,0,-1,0,0,1,1,0,1,-1,0,-1,1,-1,0,-1,1,0,0,1,0,0,-1,0,-1,0,0,1,0,0,1,-1,0,-1,1,0,0,1,0,0,-1,0,-1,0,0,1,0,0]
def terms : List Term := [
  ⟨.line,.identity,(0,0,5),-1,-1,-1⟩,
  ⟨.line,.identity,(0,1,3),1,-1,-1⟩,
  ⟨.line,.identity,(0,2,0),-1,-1,-1⟩,
  ⟨.line,.identity,(0,3,3),1,-1,-1⟩,
  ⟨.line,.identity,(0,5,0),1,-1,-1⟩,
  ⟨.line,.identity,(0,5,2),1,-1,-1⟩,
  ⟨.line,.swap12,(0,0,1),-1,1,1⟩,
  ⟨.line,.swap12,(0,0,2),-2,1,1⟩,
  ⟨.line,.swap12,(0,1,1),2,1,1⟩,
  ⟨.line,.swap12,(0,2,3),1,1,1⟩,
  ⟨.line,.swap12,(0,3,2),-2,1,1⟩,
  ⟨.line,.swap12,(0,4,1),2,1,1⟩,
  ⟨.line,.swap12,(0,4,3),-1,1,1⟩,
  ⟨.line,.swap12,(0,5,0),-1,1,1⟩,
  ⟨.line,.swap12,(0,5,2),-1,-1,-1⟩,
  ⟨.line,.swap12,(0,5,3),-2,-1,-1⟩,
  ⟨.line,.cycle0231,(0,0,0),1,1,1⟩,
  ⟨.line,.cycle0231,(0,0,1),1,-1,-1⟩,
  ⟨.line,.cycle0231,(0,0,4),1,-1,-1⟩,
  ⟨.line,.cycle0231,(0,0,5),-1,-1,-1⟩,
  ⟨.line,.cycle0231,(1,0,5),-1,-1,-1⟩,
  ⟨.line,.cycle0231,(2,0,0),1,1,1⟩,
  ⟨.line,.cycle0231,(2,0,1),1,-1,-1⟩,
  ⟨.line,.cycle0231,(2,0,3),-1,-1,-1⟩,
  ⟨.line,.cycle0231,(3,0,2),1,-1,-1⟩,
  ⟨.line,.cycle0231,(3,0,4),-1,-1,-1⟩,
  ⟨.line,.cycle0231,(3,0,5),1,-1,-1⟩,
  ⟨.line,.cycle0231,(4,0,0),-1,1,1⟩,
  ⟨.line,.cycle0231,(4,0,3),2,-1,-1⟩,
  ⟨.line,.cycle0231,(4,0,4),-1,-1,-1⟩,
  ⟨.line,.cycle0231,(5,0,2),1,1,1⟩,
  ⟨.line,.cycle0231,(5,0,3),-1,1,1⟩,
  ⟨.line,.cycle0231,(5,0,5),2,1,1⟩,
  ⟨.aoki,.swap01,(0,0,2),1,1,6⟩,
  ⟨.weighted,.swap01,(0,0,0),-1,-1,-6⟩,
  ⟨.weighted,.cycle1302,(0,0,0),1,1,6⟩,
  ⟨.weighted,.cycle1302,(1,0,2),1,-1,-6⟩
]
def termDeterminants : List Support := [
  ⟨[5,30,36,47,78,89,120,131,162,173,204,215],[0,35,41,42,83,84,125,126,167,168,209,210]⟩,
  ⟨[4,9,46,51,88,93,130,135,172,177,183,214],[3,10,45,52,87,94,129,136,171,178,184,213]⟩,
  ⟨[7,12,49,54,91,96,133,138,144,175,181,186],[6,13,48,55,90,97,132,139,145,174,180,187]⟩,
  ⟨[16,21,58,63,100,105,111,142,148,153,190,195],[15,22,57,64,99,106,112,141,147,154,189,196]⟩,
  ⟨[25,30,36,67,73,78,115,120,157,162,199,204],[24,31,37,66,72,79,114,121,156,163,198,205]⟩,
  ⟨[27,32,38,69,75,80,117,122,159,164,201,206],[26,33,39,68,74,81,116,123,158,165,200,207]⟩,
  ⟨[0,7,37,44,74,81,111,118,148,155,185,186],[1,6,38,43,75,80,112,117,149,154,180,191]⟩,
  ⟨[1,8,38,45,75,82,112,119,149,150,180,187],[2,7,39,44,76,81,113,118,144,155,181,186]⟩,
  ⟨[6,13,43,50,80,87,117,124,154,161,191,192],[7,12,44,49,81,86,118,123,155,160,186,197]⟩,
  ⟨[14,21,51,58,88,95,125,126,156,163,193,200],[15,20,52,57,89,94,120,131,157,162,194,199]⟩,
  ⟨[19,26,56,63,93,100,130,137,167,168,198,205],[20,25,57,62,94,99,131,136,162,173,199,204]⟩,
  ⟨[24,31,61,68,98,105,135,142,172,179,209,210],[25,30,62,67,99,104,136,141,173,178,204,215]⟩,
  ⟨[26,33,63,70,100,107,137,138,168,175,205,212],[27,32,64,69,101,106,132,143,169,174,206,211]⟩,
  ⟨[0,35,37,66,74,103,111,140,148,177,185,214],[5,30,36,67,73,104,110,141,147,178,184,215]⟩,
  ⟨[2,31,39,68,76,105,113,142,144,179,181,210],[1,32,38,69,75,106,112,143,149,174,180,211]⟩,
  ⟨[3,32,40,69,77,106,108,143,145,174,182,211],[2,33,39,70,76,107,113,138,144,175,181,212]⟩,
  ⟨[0,7,14,21,28,35,41,42,49,56,63,70],[5,6,13,20,27,34,36,43,50,57,64,71]⟩,
  ⟨[1,8,15,22,29,30,36,43,50,57,64,71],[0,7,14,21,28,35,37,44,51,58,65,66]⟩,
  ⟨[4,11,12,19,26,33,39,46,53,54,61,68],[3,10,17,18,25,32,40,47,48,55,62,69]⟩,
  ⟨[5,6,13,20,27,34,40,47,48,55,62,69],[4,11,12,19,26,33,41,42,49,56,63,70]⟩,
  ⟨[41,42,49,56,63,70,76,83,84,91,98,105],[40,47,48,55,62,69,77,78,85,92,99,106]⟩,
  ⟨[72,79,86,93,100,107,113,114,121,128,135,142],[77,78,85,92,99,106,108,115,122,129,136,143]⟩,
  ⟨[73,80,87,94,101,102,108,115,122,129,136,143],[72,79,86,93,100,107,109,116,123,130,137,138]⟩,
  ⟨[75,82,89,90,97,104,110,117,124,131,132,139],[74,81,88,95,96,103,111,118,125,126,133,140]⟩,
  ⟨[110,117,124,131,132,139,145,152,159,166,173,174],[109,116,123,130,137,138,146,153,160,167,168,175]⟩,
  ⟨[112,119,120,127,134,141,147,154,161,162,169,176],[111,118,125,126,133,140,148,155,156,163,170,177]⟩,
  ⟨[113,114,121,128,135,142,148,155,156,163,170,177],[112,119,120,127,134,141,149,150,157,164,171,178]⟩,
  ⟨[144,151,158,165,172,179,185,186,193,200,207,214],[149,150,157,164,171,178,180,187,194,201,208,215]⟩,
  ⟨[147,154,161,162,169,176,182,189,196,203,204,211],[146,153,160,167,168,175,183,190,197,198,205,212]⟩,
  ⟨[148,155,156,163,170,177,183,190,197,198,205,212],[147,154,161,162,169,176,184,191,192,199,206,213]⟩,
  ⟨[1,8,15,22,29,30,182,189,196,203,204,211],[2,9,16,23,24,31,181,188,195,202,209,210]⟩,
  ⟨[2,9,16,23,24,31,183,190,197,198,205,212],[3,10,17,18,25,32,182,189,196,203,204,211]⟩,
  ⟨[4,11,12,19,26,33,185,186,193,200,207,214],[5,6,13,20,27,34,184,191,192,199,206,213]⟩,
  ⟨[1,9,17,19,27,35,38,46,48,56,64,66,77,79,87,95,97,105,108,116,124,126,134,142,147,155,157,165,173,175,184,186,194,202,204,212],[3,11,13,21,29,31,36,44,52,54,62,70,73,81,89,91,99,107,112,114,122,130,132,140,149,151,159,167,169,177,182,190,192,200,208,210]⟩,
  ⟨[8,11,13,16,26,29,31,34,36,39,50,53,54,57,68,71,73,76,78,81,91,94,96,99,115,118,122,125,133,136,140,143,146,149,156,159,164,167,174,177,180,183,187,190,198,201,205,208],[7,10,14,17,25,28,32,35,38,41,48,51,56,59,66,69,72,75,79,82,90,93,97,100,116,119,121,124,134,137,139,142,144,147,158,161,162,165,176,179,181,184,186,189,199,202,204,207]⟩,
  ⟨[36,39,44,47,48,51,56,59,60,63,68,71,73,76,78,81,85,88,90,93,97,100,102,105,146,149,150,153,158,161,162,165,170,173,174,177,180,183,187,190,192,195,199,202,204,207,211,214],[38,41,42,45,50,53,54,57,62,65,66,69,72,75,79,82,84,87,91,94,96,99,103,106,144,147,152,155,156,159,164,167,168,171,176,179,181,184,186,189,193,196,198,201,205,208,210,213]⟩,
  ⟨[2,5,6,9,14,17,18,21,26,29,30,33,74,77,79,82,86,89,91,94,98,101,103,106,108,111,116,119,120,123,128,131,132,135,140,143,181,184,188,191,193,196,200,203,205,208,212,215],[0,3,8,11,12,15,20,23,24,27,32,35,73,76,80,83,85,88,92,95,97,100,104,107,110,113,114,117,122,125,126,129,134,137,138,141,182,185,187,190,194,197,199,202,206,209,211,214]⟩
]
def signedTarget : List Int := [1,1,2,-6,1,1,1,-1,1,3,-2,-2,-1,1,-2,0,2,0,0,1,0,-1,-1,1,-2,0,3,0,-1,0,1,-2,-4,4,1,0,-1,1,4,-2,-4,2,1,-2,0,2,2,-3,0,0,0,-2,1,1,0,1,0,1,-2,0,-1,-2,1,2,0,0,1,2,-5,-1,3,0,-1,-1,3,4,-5,0,0,-1,-2,0,4,-1,1,0,1,-2,-1,1,0,0,1,1,0,-2,0,-2,-2,2,1,1,0,4,-1,-5,1,1,0,-2,-2,6,0,-2,-1,2,-2,-3,2,2,0,0,2,0,-2,0,0,-2,1,0,2,-1,2,0,-3,0,0,1,-1,2,4,-3,-2,0,0,0,-5,2,4,-1,-1,2,1,-3,-2,3,0,-1,1,2,-1,-1,0,-1,-1,0,1,1,2,2,-1,-2,0,-1,-1,-2,5,1,-2,-1,1,1,-2,-4,4,0,0,0,2,1,-4,1,0,0,-2,2,1,-1,0,1,-1,-1,0,1,-1,2,2,-2,0,-1,0,-4,1,4,-1,0]
def seedKinds : List SurfaceKind := [.line,.aoki,.diagonal,.weighted]
def validSupport (s : Support) : Bool :=
  decide (s.pos.Nodup ∧ s.neg.Nodup) &&
  s.pos.all (fun i => decide (i ∉ s.neg))
def sameListSupport (xs ys : List (Fin 216)) : Bool :=
  xs.all (fun i => decide (i ∈ ys)) && ys.all (fun i => decide (i ∈ xs))
theorem sameListSupport_mem (xs ys : List (Fin 216))
    (h : sameListSupport xs ys = true) (i : Fin 216) :
    i ∈ xs ↔ i ∈ ys := by
  have h' : xs.all (fun i => decide (i ∈ ys)) = true ∧
      ys.all (fun i => decide (i ∈ xs)) = true := by
    simpa [sameListSupport] using h
  exact ⟨fun hmem => of_decide_eq_true ((List.all_eq_true.mp h'.1) i hmem),
    fun hmem => of_decide_eq_true ((List.all_eq_true.mp h'.2) i hmem)⟩
def orientedSeed (t : Term) : Support :=
  let s := seed t.kind
  if permNegative t.permutation then ⟨s.neg,s.pos⟩ else s
def mappedSupport (t : Term) : Support :=
  let s := orientedSeed t
  ⟨s.pos.map (forward t),s.neg.map (forward t)⟩
def termCheck (t : Term × Support) : Bool :=
  let s := mappedSupport t.1
  sameListSupport s.pos t.2.pos && sameListSupport s.neg t.2.neg
theorem map_address_mem (t : Term) (xs : List (Fin 216)) (i : Fin 216) :
    i ∈ xs.map (forward t) ↔ backward t i ∈ xs := by
  constructor
  · intro h
    obtain ⟨j,hj,hij⟩ := List.mem_map.mp h
    rw [← hij,address_left]
    exact hj
  · intro h
    exact List.mem_map.mpr ⟨backward t i,h,address_right t i⟩
-- Both nonzero supports are transported, hence the zero complement too.
theorem checked_profile_eq (t : Term) (s : Support)
    (h : termCheck (t,s) = true) (i : Fin 216) :
    valueAt s i = valueAt (orientedSeed t) (backward t i) := by
  have hs : sameListSupport (mappedSupport t).pos s.pos = true ∧
      sameListSupport (mappedSupport t).neg s.neg = true := by
    simpa [termCheck] using h
  have hp := sameListSupport_mem _ _ hs.1 i
  have hn := sameListSupport_mem _ _ hs.2 i
  change i ∈ (orientedSeed t).pos.map (forward t) ↔ i ∈ s.pos at hp
  change i ∈ (orientedSeed t).neg.map (forward t) ↔ i ∈ s.neg at hn
  rw [map_address_mem] at hp hn
  simp [valueAt,← hp,← hn]
theorem seed_valid : seedKinds.all (fun k => validSupport (seed k)) = true := by decide
theorem swapped_value (s : Support) (i : Fin 216)
    (h : ¬(i ∈ s.pos ∧ i ∈ s.neg)) :
    valueAt ⟨s.neg,s.pos⟩ i = -valueAt s i := by
  by_cases hp : i ∈ s.pos <;> by_cases hn : i ∈ s.neg <;>
    simp_all [valueAt]
theorem seed_disjoint (k : SurfaceKind) (i : Fin 216) :
    ¬(i ∈ (seed k).pos ∧ i ∈ (seed k).neg) := by
  have hk : k ∈ seedKinds := by cases k <;> decide
  have hv := (List.all_eq_true.mp seed_valid) k hk
  have h' : (seed k).pos.all (fun j => decide (j ∉ (seed k).neg)) = true := by
    have hx : decide ((seed k).pos.Nodup ∧ (seed k).neg.Nodup) = true ∧
        (seed k).pos.all (fun j => decide (j ∉ (seed k).neg)) = true := by
      simpa [validSupport] using hv
    exact hx.2
  intro h
  exact (of_decide_eq_true ((List.all_eq_true.mp h') i h.1)) h.2
theorem oriented_seed_value (t : Term) (i : Fin 216) :
    valueAt (orientedSeed t) i =
      (if permNegative t.permutation then -1 else 1) * valueAt (seed t.kind) i := by
  cases h : permNegative t.permutation
  · simp [orientedSeed,h]
  · simp [orientedSeed,h,swapped_value _ _ (seed_disjoint t.kind i)]
theorem seed_support_counts :
    seedKinds.map (fun k => (seed k).pos.length + (seed k).neg.length) =
      [24,72,48,96] := by decide
theorem term_count : terms.length = 37 := by decide
theorem determinant_count : termDeterminants.length = 37 := by decide
theorem determinant_valid : termDeterminants.all validSupport = true := by decide
def validTerm (t : Term) : Bool :=
  decide ((t.sign = 1 ∨ t.sign = -1) ∧
    t.degree = t.sign * (if t.kind = .line then 1 else 6))
theorem valid_terms : terms.all validTerm = true := by decide
def allTerms := terms.zip termDeterminants
theorem all_support_exact : allTerms.all termCheck = true := by decide
theorem term_profile_at (i : Fin allTerms.length) (j : Fin 216) :
    valueAt (allTerms.get i).2 j =
      valueAt (orientedSeed (allTerms.get i).1) (backward (allTerms.get i).1 j) := by
  have h := (List.all_eq_true.mp all_support_exact) (allTerms.get i) (List.get_mem _ i)
  exact checked_profile_eq _ _ h j
theorem nonzero_comparison_count :
    termDeterminants.foldl (fun a s => a+s.pos.length+s.neg.length) 0 = 1152 := by decide
#print axioms sameListSupport_mem
#print axioms map_address_mem
#print axioms checked_profile_eq
#print axioms seed_valid
#print axioms swapped_value
#print axioms seed_disjoint
#print axioms oriented_seed_value
#print axioms seed_support_counts
#print axioms term_count
#print axioms determinant_count
#print axioms determinant_valid
#print axioms valid_terms
#print axioms all_support_exact
#print axioms term_profile_at
#print axioms nonzero_comparison_count
def hyperplaneShift : Int := -1
def signedDegree : Int :=
  6 - 6*hyperplaneShift - terms.foldl (fun a t => a+t.coefficient*t.degree) 0
def reconstructAt (i : Fin 216) : Int :=
  (explicitE[i.val]?.getD 0) -
    allTerms.foldl (fun a q => a+q.1.coefficient*q.1.sign*valueAt q.2 i) 0
def reconstructed : List Int :=
  (List.range 216).map (fun i => reconstructAt ⟨i%216,by omega⟩)
theorem explicit_length : explicitE.length = 216 := by decide
theorem target_length : signedTarget.length = 216 := by decide
theorem signed_degree_zero : signedDegree = 0 := by decide
theorem reconstructed_exact : reconstructed = signedTarget := by decide
def signedSurfaceAt (i : Fin 216) : Int :=
  signedTarget.get ⟨i.val,by rw [target_length]; exact i.isLt⟩
#print axioms explicit_length
#print axioms target_length
#print axioms signed_degree_zero
#print axioms reconstructed_exact
#print axioms signedSurfaceAt
end WST.Hodge.SignedConeSurfaceArithmetic
