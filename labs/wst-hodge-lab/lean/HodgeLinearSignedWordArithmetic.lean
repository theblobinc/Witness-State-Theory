import HodgeLinearReferencePlaneArithmetic
import HodgePhamOrientationWords

/-! Finite chart-orientation and signed-word arithmetic for the 1003
ordinary plane descriptors. Based on plane_signed_pham.py (Git blob
0e07a279e3a6aa2befcc092d42141736bb4c1967). Actual oriented local
intersection and singular-chain comparison remain classical premises.
No DFT, projected rank, or actual Betti geometry asserted here. -/
namespace WST.Hodge.LinearSignedWordArithmetic
open WST.Hodge.LinearReferencePlaneArithmetic
open WST.Hodge.PhamOrientationWords
set_option maxRecDepth 30000
set_option maxHeartbeats 30000000

def side (e : Int) : Int :=
  if e % 12 = 1 then 1 else if e % 12 = 11 then -1 else 0

theorem side_neg (e : Int) : side (-e) = -side e := by
  unfold side
  split_ifs <;> omega

theorem side_local (t : Fin 6) :
    side (2 * Int.ofNat t.val + 1) = localSign t.val := by
  have h : ∀ u : Fin 6, side (2 * Int.ofNat u.val + 1) = localSign u.val := by decide
  exact h t

-- Pullback x_i = mu^e x_j: all regular edges use the same signed word.
def regularFactor (e : Edge) (g : Nat → Int) : Int :=
  side (-e.2.2 + 2*(g e.1 - g e.2.1))

-- The chart edge starts with coordinate five; it is reversed iff
-- its original right endpoint was coordinate five.
def chartFactor (e : Edge) (g : Nat → Int) : Int :=
  if e.2.1 = 5 then side (e.2.2 + 2*(g e.2.1 - g e.1))
  else regularFactor e g

def reversalFactor (e : Edge) : Int := if e.2.1 = 5 then -1 else 1

theorem chartFactor_eq (e : Edge) (g : Nat → Int) :
    chartFactor e g = reversalFactor e * regularFactor e g := by
  by_cases h : e.2.1 = 5
  · simp [chartFactor, reversalFactor, regularFactor, h]
    rw [show e.2.2 + 2*(g 5 - g e.1) = -(-e.2.2 + 2*(g e.1 - g 5)) by omega]
    exact side_neg _
  · simp [chartFactor, reversalFactor, h]

theorem reverseEdge_factor (e : Edge) (g : Nat → Int) :
    regularFactor (e.2.1,e.1,-e.2.2) g = -regularFactor e g := by
  unfold regularFactor
  rw [show -(-e.2.2) + 2*(g e.2.1 - g e.1) = -(-e.2.2 + 2*(g e.1 - g e.2.1)) by omega]
  exact side_neg _

def inversionCount : List Nat → Nat
  | [] => 0
  | x::xs => (xs.filter (fun y => y < x)).length + inversionCount xs

def parity (xs : List Nat) : Int := if inversionCount xs % 2 = 0 then 1 else -1

def flattened (es : List Edge) : List Nat := es.flatMap (fun e => [e.1,e.2.1])

def chartOrder (es : List Edge) : List Nat :=
  match es.find? (fun e => e.1 = 5 || e.2.1 = 5) with
  | none => []
  | some e =>
    (if e.1 = 5 then e.2.1 else e.1) ::
      flattened (es.filter (fun e => e.1 ≠ 5 && e.2.1 ≠ 5))

def reversalProduct (es : List Edge) : Int := (es.map reversalFactor).prod

def Orientation (es : List Edge) : Prop :=
  parity (chartOrder es) * reversalProduct es = -parity (flattened es)

def checkOrientation (es : List Edge) : Bool :=
  decide (parity (chartOrder es) * reversalProduct es = -parity (flattened es))

theorem orientation_all :
    linearSources.all (fun r => checkOrientation (edges r.2)) = true := by decide

theorem orientation_at (i : Fin linearSources.length) :
    Orientation (edges (linearSources.get i).2) := by
  have h := (List.all_eq_true.mp orientation_all) (linearSources.get i) (List.get_mem _ i)
  unfold Orientation
  unfold checkOrientation at h
  exact of_decide_eq_true h

theorem chart_factor_product (es : List Edge) (g : Nat → Int) :
    (es.map (fun e => chartFactor e g)).prod =
      reversalProduct es * (es.map (fun e => regularFactor e g)).prod := by
  induction es with
  | nil => simp [reversalProduct]
  | cons e es ih =>
    change chartFactor e g * (es.map (fun x => chartFactor x g)).prod =
      (reversalFactor e * reversalProduct es) *
        (regularFactor e g * (es.map (fun x => regularFactor x g)).prod)
    rw [chartFactor_eq, ih]
    ac_rfl

def rawProfile (es : List Edge) (g : Nat → Int) : Int :=
  -parity (flattened es) * (es.map (fun e => regularFactor e g)).prod

def chartProfile (es : List Edge) (g : Nat → Int) : Int :=
  parity (chartOrder es) * (es.map (fun e => chartFactor e g)).prod

theorem chartProfile_eq_raw (es : List Edge) (g : Nat → Int) (h : Orientation es) :
    chartProfile es g = rawProfile es g := by
  unfold chartProfile rawProfile
  unfold Orientation at h
  rw [chart_factor_product, ← mul_assoc, h]

def rawSeedAt (i : Fin 1003) :=
  (linearSources.get ⟨i.val, by rw [linear_count]; exact i.isLt⟩).2

def labels (g : Fin 6 → Fin 6) (j : Nat) : Int :=
  Int.ofNat (g ⟨j%6, by omega⟩).val

-- A pointwise equality for all labels, not a finite DFT table check.
theorem typed_profile_eq (i : Fin 1003) (g : Fin 6 → Fin 6) :
    chartProfile (edges (rawSeedAt i)) (labels g) =
      rawProfile (edges (rawSeedAt i)) (labels g) := by
  apply chartProfile_eq_raw
  exact orientation_at ⟨i.val, by rw [linear_count]; exact i.isLt⟩

-- Three independent local phase differences: four positive, four
-- negative, 208 zero. This alone does not prove label-fibre geometry.
def differenceCube : List Int :=
  (List.range 6).flatMap (fun a => (List.range 6).flatMap (fun b =>
    (List.range 6).map (fun c => localSign a * localSign b * localSign c)))

theorem differenceCube_counts :
    [1,-1,0].map (fun x : Int => (differenceCube.filter (fun y => y = x)).length)
      = [4,4,208] := by decide

#print axioms side_neg
#print axioms side_local
#print axioms chartFactor_eq
#print axioms reverseEdge_factor
#print axioms orientation_all
#print axioms orientation_at
#print axioms chart_factor_product
#print axioms chartProfile_eq_raw
#print axioms rawSeedAt
#print axioms typed_profile_eq
#print axioms differenceCube_counts
end WST.Hodge.LinearSignedWordArithmetic
