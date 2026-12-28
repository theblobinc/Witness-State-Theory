import HodgeComplexElementaryPath
import HodgeFermatTransitionOrientation

/-! Typed elementary factorization word certificates. A checked matrix
equality to an actual chart coefficient supplies a continuous,
puncture-preserving path to that coefficient. No theorem asserting that
every invertible complex matrix admits a word is used. -/
namespace WST.Hodge.ComplexElementaryWord
open WST.Hodge.ComplexElementaryPath
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionOrientation
open Matrix Set Function Topology
noncomputable section

inductive Elementary (n : ℕ) where
  | add (i j : Fin n) (distinct : i ≠ j) (c : ℂ)
  | scale (i : Fin n) (c : ℂ) (nonzero : c ≠ 0)
  | swap (i j : Fin n) (distinct : i ≠ j)

variable {n : ℕ}

def opAction : Elementary n → Vec n → Vec n
  | .add i j _ c => rowAdd i j c
  | .scale i c _ => rowScale i c
  | .swap i j _ => rowSwap i j

def opPath : Elementary n → (ℝ × Vec n → Vec n)
  | .add i j _ c => rowAddPath i j c
  | .scale i c _ => rowScalePath i c
  | .swap i j _ => swapPath i j

theorem opPath_continuous (e : Elementary n) : Continuous (opPath e) := by
  cases e with
  | add i j h c => exact rowAddPath_continuous i j c
  | scale i c h => exact rowScalePath_continuous i c
  | swap i j h => exact swapPath_continuous i j

theorem opPath_start (e : Elementary n) (x : Vec n) : opPath e (0,x) = x := by
  cases e with
  | add i j h c => exact rowAddPath_start i j c x
  | scale i c h => exact rowScalePath_start i c x
  | swap i j h => exact swapPath_start i j x

theorem opPath_finish (e : Elementary n) (x : Vec n) : opPath e (1,x) = opAction e x := by
  cases e with
  | add i j h c => exact rowAddPath_finish i j c x
  | scale i c h => exact rowScalePath_finish i h x
  | swap i j h => exact swapPath_finish h x

theorem opPath_center (e : Elementary n) (t : ℝ) : opPath e (t,0) = 0 := by
  cases e with
  | add i j h c => exact rowAddPath_center i j c t
  | scale i c h => exact rowScalePath_center i c t
  | swap i j h => exact swapPath_center i j t

theorem opPath_ne_zero (e : Elementary n) (t : ℝ) {x : Vec n} (hx : x ≠ 0) :
    opPath e (t,x) ≠ 0 := by
  cases e with
  | add i j h c => exact rowAddPath_ne_zero h c t hx
  | scale i c h => exact rowScalePath_ne_zero i c t hx
  | swap i j h => exact swapPath_ne_zero h t hx

def unitRow (i s : Fin n) : ℂ := if s=i then 1 else 0

def opMatrix : Elementary n → Matrix (Fin n) (Fin n) ℂ
  | .add i j _ c => fun r s => if r=i then unitRow i s + c*unitRow j s else unitRow r s
  | .scale i c _ => fun r s => if r=i then c*unitRow i s else unitRow r s
  | .swap i j _ => fun r s => if r=i then unitRow j s else if r=j then unitRow i s else unitRow r s

theorem unitRow_action (i : Fin n) (x : Vec n) :
    (∑ s : Fin n, unitRow i s*x s) = x i := by
  simp [unitRow,ite_mul]

theorem opMatrix_action (e : Elementary n) (x : Vec n) : opMatrix e *ᵥ x = opAction e x := by
  funext r
  cases e with
  | add i j h c =>
    by_cases hr : r=i
    · change (∑ s : Fin n, (if r=i then unitRow i s+c*unitRow j s else unitRow r s)*x s) =
        (if r=i then x i+c*x j else x r)
      simp only [if_pos hr,add_mul,Finset.sum_add_distrib,mul_assoc,← Finset.mul_sum,unitRow_action]
    · change (∑ s : Fin n, (if r=i then unitRow i s+c*unitRow j s else unitRow r s)*x s) =
        (if r=i then x i+c*x j else x r)
      simp only [if_neg hr,unitRow_action]
  | scale i c h =>
    by_cases hr : r=i
    · change (∑ s : Fin n, (if r=i then c*unitRow i s else unitRow r s)*x s) =
        (if r=i then c*x i else x r)
      simp only [if_pos hr,mul_assoc,← Finset.mul_sum,unitRow_action]
    · change (∑ s : Fin n, (if r=i then c*unitRow i s else unitRow r s)*x s) =
        (if r=i then c*x i else x r)
      simp only [if_neg hr,unitRow_action]
  | swap i j h =>
    change (∑ s : Fin n, (if r=i then unitRow j s else if r=j then unitRow i s else unitRow r s)*x s) =
        (if r=i then x j else if r=j then x i else x r)
    by_cases hr : r=i
    · simp only [if_pos hr,unitRow_action]
    · by_cases hr' : r=j
      · simp only [if_neg hr,if_pos hr',unitRow_action]
      · simp only [if_neg hr,if_neg hr',unitRow_action]

def wordMatrix : List (Elementary n) → Matrix (Fin n) (Fin n) ℂ
  | [] => 1
  | e :: es => opMatrix e * wordMatrix es

def wordAction : List (Elementary n) → Vec n → Vec n
  | [] => id
  | e :: es => opAction e ∘ wordAction es

theorem wordMatrix_action (es : List (Elementary n)) (x : Vec n) :
    wordMatrix es *ᵥ x = wordAction es x := by
  induction es with
  | nil => exact Matrix.one_mulVec x
  | cons e es ih =>
    change (opMatrix e * wordMatrix es) *ᵥ x = opAction e (wordAction es x)
    rw [← Matrix.mulVec_mulVec, ih, opMatrix_action]

def wordPath (es : List (Elementary n)) : ℝ × Vec n → Vec n :=
  pathProduct (es.map opPath)

theorem wordPath_continuous (es : List (Elementary n)) : Continuous (wordPath es) := by
  apply pathProduct_continuous
  intro f hf
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hf
  exact opPath_continuous e

theorem wordPath_start (es : List (Elementary n)) (x : Vec n) : wordPath es (0,x) = x := by
  apply pathProduct_start
  intro f hf y
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hf
  exact opPath_start e y

theorem wordPath_center (es : List (Elementary n)) (t : ℝ) : wordPath es (t,0) = 0 := by
  apply pathProduct_center
  intro f hf s
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hf
  exact opPath_center e s

theorem wordPath_ne_zero (es : List (Elementary n)) (t : ℝ) (x : Vec n) (hx : x ≠ 0) :
    wordPath es (t,x) ≠ 0 := by
  apply pathProduct_ne_zero _ _ t x hx
  intro f hf s y hy
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hf
  exact opPath_ne_zero e s hy

theorem wordPath_finish (es : List (Elementary n)) (x : Vec n) :
    wordPath es (1,x) = wordAction es x := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    change opPath e (1,wordPath es (1,x)) = opAction e (wordAction es x)
    rw [ih,opPath_finish]

theorem wordPath_matrix_finish (es : List (Elementary n)) (x : Vec n) :
    wordPath es (1,x) = wordMatrix es *ᵥ x := by
  rw [wordPath_finish,wordMatrix_action]

theorem actualCoefficient_word_path {j k l m : Fin 6}
    (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v : V)
    (es : List (Elementary 4))
    (he : wordMatrix es = coefficientMatrix hjk hlm a v) :
    ∃ H : ℝ × V → V, Continuous H ∧ (∀ h, H (0,h) = h) ∧
      (∀ h, H (1,h) = transitionLinear hjk hlm a v h) ∧
      (∀ t, H (t,0) = 0) ∧ (∀ t h, h ≠ 0 → H (t,h) ≠ 0) := by
  refine ⟨wordPath es, wordPath_continuous es,wordPath_start es,?_,wordPath_center es,wordPath_ne_zero es⟩
  intro h
  rw [wordPath_matrix_finish,he]
  funext i
  exact coefficientMatrix_action hjk hlm a v h i

#print axioms opPath_continuous
#print axioms opPath_start
#print axioms opPath_finish
#print axioms opPath_center
#print axioms opPath_ne_zero
#print axioms opMatrix_action
#print axioms wordMatrix_action
#print axioms wordPath_continuous
#print axioms wordPath_start
#print axioms wordPath_center
#print axioms wordPath_ne_zero
#print axioms wordPath_matrix_finish
#print axioms actualCoefficient_word_path
end
end WST.Hodge.ComplexElementaryWord
