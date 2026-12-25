/-
Collapse / spectral-tower kernel for WST Rev 44 (Tier T33.4).
Lean 4 + Mathlib. Build with `lake env lean CollapseTowerKernel.lean`
in the pinned project (Lean 4.35.0, Mathlib 56a00585).
See STATUS.md for actual compilation status.

Scope, stated exactly: this file formalizes the two algebraic cores
that Tier T33.4 names --
  (1) the counting core of the general n-node collapse theorem
      (Proposition 11.3q, Section 11.3.19): the generic fibre is n!,
      a column-sum multiplicity profile multiplies the fibre by the
      product of its factorials, the record count and the function
      count are related to (n!)^2 and n! by the same factorial
      products (stated in division-free multiplicative form, with
      the divisibility hypothesis explicit), and the channel-
      blindness count prod_j (s_j + 1) for two-channel nonnegative
      integer matrices with given column sums;
  (2) the finite multiplicity correction of the parameterized
      spectral-tower theorem (Proposition 11.6aj, Section 11.6.18):
      a perturbation list adds exactly its sum to zeta_O(0), and a
      single perturbation of size Delta multiplies the determinant
      factor by f^Delta (integer power), composing additively in
      the exponent.
The orbit-stabilizer argument itself (the action of S_n on records)
and the Hurwitz-zeta analytic content of Proposition 11.6aj are NOT
formalized here: the theorems proved are the counting and correction
identities the book's suites check, over the abstract profiles.
No `sorry` placeholders are used.
-/
import Mathlib.Tactic

namespace WitnessStateTheory

section CollapseCounting

/-- The factorial product of a multiplicity profile. -/
def prodFact (l : List ℕ) : ℕ := (l.map Nat.factorial).prod

theorem prodFact_nil : prodFact [] = 1 := rfl

theorem prodFact_cons (a : ℕ) (l : List ℕ) :
    prodFact (a :: l) = Nat.factorial a * prodFact l := by
  simp [prodFact]

theorem prodFact_pos (l : List ℕ) : 0 < prodFact l := by
  unfold prodFact
  apply List.prod_pos
  intro x hx
  rw [List.mem_map] at hx
  obtain ⟨a, _, rfl⟩ := hx
  exact Nat.factorial_pos a

/-- The generic fibre of Proposition 11.3q(ii): n! at every n. -/
def genericFibre (n : ℕ) : ℕ := Nat.factorial n

theorem genericFibre_pos (n : ℕ) : 0 < genericFibre n :=
  Nat.factorial_pos n

theorem genericFibre_succ (n : ℕ) :
    genericFibre (n + 1) = (n + 1) * genericFibre n := by
  simp [genericFibre, Nat.factorial_succ]

/-- The fibre with a column-sum multiplicity profile: the generic
fibre multiplied by the profile's factorial product
(Proposition 11.3q(ii)). -/
def fibreWithSums (n : ℕ) (ms : List ℕ) : ℕ :=
  Nat.factorial n * prodFact ms

theorem fibreWithSums_nil (n : ℕ) :
    fibreWithSums n [] = genericFibre n := by
  simp [fibreWithSums, genericFibre, prodFact]

theorem fibreWithSums_cons (n a : ℕ) (ms : List ℕ) :
    fibreWithSums n (a :: ms) = Nat.factorial a * fibreWithSums n ms := by
  simp [fibreWithSums, prodFact_cons]
  ring

theorem fibreWithSums_pos (n : ℕ) (ms : List ℕ) :
    0 < fibreWithSums n ms :=
  Nat.mul_pos (Nat.factorial_pos n) (prodFact_pos ms)

/-- The number of Sigma functions at distinct poles with the given
column-sum profile (Proposition 11.3q(ii)): n! divided by the
profile's factorial product. -/
def functionCount (n : ℕ) (ms : List ℕ) : ℕ :=
  Nat.factorial n / prodFact ms

/-- Division-free form of Proposition 11.3q(ii): fibre times
function count equals (n!)^2, under the explicit divisibility
hypothesis the quotient requires. -/
theorem fibre_mul_functionCount (n : ℕ) (ms : List ℕ)
    (hdiv : prodFact ms ∣ Nat.factorial n) :
    fibreWithSums n ms * functionCount n ms = (Nat.factorial n) ^ 2 := by
  unfold fibreWithSums functionCount
  calc (Nat.factorial n * prodFact ms) * (Nat.factorial n / prodFact ms)
      = Nat.factorial n * (prodFact ms * (Nat.factorial n / prodFact ms)) := by ring
    _ = Nat.factorial n * Nat.factorial n := by rw [Nat.mul_div_cancel' hdiv]
    _ = (Nat.factorial n) ^ 2 := by ring

/-- The record count of Proposition 11.3q(i): (n!)^2 divided by the
pole multiplicity profile's factorial product. -/
def recordCount (n : ℕ) (mu : List ℕ) : ℕ :=
  (Nat.factorial n) ^ 2 / prodFact mu

/-- Division-free form of Proposition 11.3q(i) and (iii): the record
count times the pole profile's factorial product is (n!)^2, under
the explicit divisibility hypothesis. -/
theorem recordCount_mul (n : ℕ) (mu : List ℕ)
    (hdiv : prodFact mu ∣ (Nat.factorial n) ^ 2) :
    recordCount n mu * prodFact mu = (Nat.factorial n) ^ 2 :=
  Nat.div_mul_cancel hdiv

/-- The channel-blindness count of Proposition 11.3q(vi): the number
of nonnegative-integer two-channel matrices with given column sums
is the product of (s_j + 1) over the columns. -/
def channelCount (ss : List ℕ) : ℕ := (ss.map (· + 1)).prod

theorem channelCount_nil : channelCount [] = 1 := rfl

theorem channelCount_cons (s : ℕ) (ss : List ℕ) :
    channelCount (s :: ss) = (s + 1) * channelCount ss := by
  simp [channelCount]

theorem channelCount_single (s : ℕ) : channelCount [s] = s + 1 := by
  simp [channelCount]

theorem channelCount_pos (ss : List ℕ) : 0 < channelCount ss := by
  unfold channelCount
  apply List.prod_pos
  intro x hx
  rw [List.mem_map] at hx
  obtain ⟨a, _, rfl⟩ := hx
  exact Nat.succ_pos a

end CollapseCounting

section MultiplicityCorrection

/-- zeta_O(0) under a finite multiplicity perturbation list, over an
unperturbed base value: the base plus the sum of the perturbations
(Proposition 11.6aj(i): M(0) gains exactly sum Delta m). -/
def zetaZero (base : ℚ) (perts : List ℤ) : ℚ :=
  base + (perts.map (fun d : ℤ => (d : ℚ))).sum

theorem zetaZero_nil (base : ℚ) : zetaZero base [] = base := by
  simp [zetaZero]

theorem zetaZero_single (base : ℚ) (d : ℤ) :
    zetaZero base [d] = base + (d : ℚ) := by
  simp [zetaZero]

/-- A single perturbation adds exactly its size to zeta_O(0),
whatever the remaining perturbations are. -/
theorem zetaZero_cons (base : ℚ) (d : ℤ) (perts : List ℤ) :
    zetaZero base (d :: perts) = zetaZero base perts + (d : ℚ) := by
  simp [zetaZero]
  ring

/-- Perturbations compose additively in zeta_O(0): concatenating two
perturbation lists adds the two corrections. -/
theorem zetaZero_append (base : ℚ) (p q : List ℤ) :
    zetaZero base (p ++ q) = zetaZero base p + (q.map (fun d : ℤ => (d : ℚ))).sum := by
  simp [zetaZero, List.map_append, List.sum_append]
  ring

/-- The determinant factor under one perturbation of size `d` at a
mode with factor `f`: the unperturbed value times f^d (integer
power; Proposition 11.6aj(ii): a perturbation Delta at (j, k)
multiplies det' by (k + a_j)^(d * Delta), here with the single-mode
factor abstracted as f). -/
def detPerturbed (v f : ℚ) (d : ℤ) : ℚ := v * f ^ d

theorem detPerturbed_zero (v f : ℚ) : detPerturbed v f 0 = v := by
  simp [detPerturbed]

theorem detPerturbed_one (v f : ℚ) : detPerturbed v f 1 = v * f := by
  simp [detPerturbed]

/-- Perturbations compose additively in the exponent. -/
theorem detPerturbed_add (v f : ℚ) (hf : f ≠ 0) (a b : ℤ) :
    detPerturbed v f (a + b) = detPerturbed v f a * f ^ b := by
  simp [detPerturbed, zpow_add₀ hf]
  ring

end MultiplicityCorrection

end WitnessStateTheory
#print axioms WitnessStateTheory.prodFact_nil
#print axioms WitnessStateTheory.prodFact_cons
#print axioms WitnessStateTheory.prodFact_pos
#print axioms WitnessStateTheory.genericFibre_pos
#print axioms WitnessStateTheory.genericFibre_succ
#print axioms WitnessStateTheory.fibreWithSums_nil
#print axioms WitnessStateTheory.fibreWithSums_cons
#print axioms WitnessStateTheory.fibreWithSums_pos
#print axioms WitnessStateTheory.fibre_mul_functionCount
#print axioms WitnessStateTheory.recordCount_mul
#print axioms WitnessStateTheory.channelCount_nil
#print axioms WitnessStateTheory.channelCount_cons
#print axioms WitnessStateTheory.channelCount_single
#print axioms WitnessStateTheory.channelCount_pos
#print axioms WitnessStateTheory.zetaZero_nil
#print axioms WitnessStateTheory.zetaZero_single
#print axioms WitnessStateTheory.zetaZero_cons
#print axioms WitnessStateTheory.zetaZero_append
#print axioms WitnessStateTheory.detPerturbed_zero
#print axioms WitnessStateTheory.detPerturbed_one
#print axioms WitnessStateTheory.detPerturbed_add
