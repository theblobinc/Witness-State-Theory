import Mathlib

/-! Direct finite certificates for all three degree-114 frontier seeds,
the length-ten carrier, and rho, using only surface words, a unit translate
of the four-curve beta, and complementary pairs. The geometry of the
transfer operations remains an explicit interface. -/
namespace WST.Fermat114SeedBridges

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def beta : List Nat := [39,80,109,5,108,1,43,103,82,25,32,57]
def carrier : List Nat := [39,57,63,80,103,1,25,43,57,102]
def seed1 : List Nat := [1,7,78,79,86,91]
def seed2 : List Nat := [1,13,43,72,103,110]
def seed3 : List Nat := [1,13,43,80,102,103]
def rho : List Nat := [23,41,64,66,71,77]
def surface0 : List Nat := [6,63,102,57]
def surface1 : List Nat := [13,51,89,75]
def unitWord (u : Nat) (a : List Nat) : List Nat := a.map fun x => u*x % 114
def pairWord (p : List Nat) : List Nat := p.flatMap fun x => [x,114-x]
def hodgeCheck (a : List Nat) : Bool :=
  decide (a.length % 2 = 0) &&
  a.all (fun x => decide (0 < x ∧ x < 114)) &&
  (List.range 114).all (fun t =>
    if Nat.gcd t 114 = 1 then
      decide ((a.map (fun x => (t*x)%114)).sum = (a.length/2)*114)
    else true)

def validSurface (a : List Nat) : Bool := decide (a.length = 4) && hodgeCheck a
def validPair (x : Nat) : Bool := decide (0 < x ∧ x < 114)

structure GeometryRules (R : List Nat → Prop) where
  surface : ∀ a, a.length = 4 → hodgeCheck a = true → R a
  perm : ∀ {a b}, a.Perm b → R b → R a
  join : ∀ {a b}, R a → R b → R (a ++ b)
  cancel : ∀ {a x}, 0 < x → x < 114 → R (a ++ [x,114-x]) → R a
  unit : ∀ {a u}, Nat.gcd u 114 = 1 → R a → R (unitWord u a)

variable {R : List Nat → Prop}

theorem join_surfaces (G : GeometryRules R) (p : List (List Nat))
    (a : List Nat) (ha : R a) (hv : p.all validSurface = true) :
    R (a ++ p.flatten) := by
  induction p generalizing a with
  | nil => simpa using ha
  | cons w p ih =>
    simp only [List.all_cons, Bool.and_eq_true] at hv
    have hw := hv.1
    simp only [validSurface, Bool.and_eq_true, decide_eq_true_eq] at hw
    have hj := G.join ha (G.surface w hw.1 hw.2)
    simpa [List.append_assoc] using ih (a ++ w) hj hv.2

theorem cancel_pairs (G : GeometryRules R) (p a : List Nat)
    (hv : p.all validPair = true) (ha : R (a ++ pairWord p)) : R a := by
  induction p generalizing a with
  | nil => simpa [pairWord] using ha
  | cons x p ih =>
    simp only [List.all_cons, Bool.and_eq_true] at hv
    have hx := hv.1
    simp only [validPair, decide_eq_true_eq] at hx
    have h' : R ((a ++ [x,114-x]) ++ pairWord p) := by
      simpa [pairWord, List.append_assoc] using ha
    exact G.cancel hx.1 hx.2 (ih (a ++ [x,114-x]) hv.2 h')

theorem replay (G : GeometryRules R) (hb : R beta)
    (target : List Nat) (u : Nat) (surfaces : List (List Nat)) (pairs : List Nat)
    (hu : Nat.gcd u 114 = 1)
    (hs : surfaces.all validSurface = true)
    (hp : pairs.all validPair = true)
    (hm : (target ++ pairWord pairs).Perm (unitWord u beta ++ surfaces.flatten)) :
    R target :=
  cancel_pairs G pairs target hp
    (G.perm hm (join_surfaces G surfaces _ (G.unit hu hb) hs))

theorem all_words_hodge :
    [beta,carrier,seed1,seed2,seed3,rho, surface0, surface1,
     [21,78,72,57],[7,45,83,93],[110,72,34,12],[9,66,96,57],[3,41,79,105],
     unitWord 31 beta, unitWord 35 beta].all hodgeCheck = true := by decide

theorem carrier_bridge (G : GeometryRules R) (hb : R beta) : R carrier :=
  replay G hb carrier 1 [surface0] [5,6,32] (by decide) (by decide) (by decide) (by decide)

theorem seed1_bridge (G : GeometryRules R) (hb : R beta) : R seed1 :=
  replay G hb seed1 31 [[21,78,72,57],[7,45,83,93]] [21,31,34,41,42,45,57]
    (by decide) (by decide) (by decide) (by decide)

theorem seed2_bridge (G : GeometryRules R) (hb : R beta) : R seed2 :=
  replay G hb seed2 1 [surface0,[110,72,34,12],surface1] [5,6,12,25,32,34,39,51,57]
    (by decide) (by decide) (by decide) (by decide)

theorem seed3_bridge (G : GeometryRules R) (hb : R beta) : R seed3 :=
  replay G hb seed3 1 [surface0,surface1] [5,6,25,32,39,51,57]
    (by decide) (by decide) (by decide) (by decide)

theorem rho_bridge (G : GeometryRules R) (hb : R beta) : R rho :=
  replay G hb rho 35 [[9,66,96,57],[3,41,79,105]] [3,9,18,20,35,53,57]
    (by decide) (by decide) (by decide) (by decide)

theorem all_bridges (G : GeometryRules R) (hb : R beta) :
    R carrier ∧ R seed1 ∧ R seed2 ∧ R seed3 ∧ R rho :=
  ⟨carrier_bridge G hb,seed1_bridge G hb,seed2_bridge G hb,seed3_bridge G hb,rho_bridge G hb⟩

#print axioms join_surfaces
#print axioms cancel_pairs
#print axioms replay
#print axioms all_words_hodge
#print axioms carrier_bridge
#print axioms seed1_bridge
#print axioms seed2_bridge
#print axioms seed3_bridge
#print axioms rho_bridge
#print axioms all_bridges

end WST.Fermat114SeedBridges
