import Mathlib

/-! Exact finite residue-flux identities for six-coordinate Fermat characters.
The carry cocycle is arithmetic, not a construction of an algebraic cycle. -/
namespace WST.Hodge.TotientFlux
open scoped BigOperators

def ageNumerator (m : ℕ) (a : Fin 6 → ℕ) (u : ℕ) : ℕ :=
  ∑ i, (u * a i) % m

def carryCount (m : ℕ) (a : Fin 6 → ℕ) (u v : ℕ) : ℕ :=
  ∑ i, ((u * a i) % m + (v * a i) % m) / m

def Balanced (m : ℕ) (a : Fin 6 → ℕ) : Prop :=
  ∀ u : ℕ, Nat.Coprime u m → ageNumerator m a u = 3 * m

theorem residue_flux (m : ℕ) (a : Fin 6 → ℕ) (u v : ℕ) :
    ageNumerator m a (u + v) + m * carryCount m a u v =
      ageNumerator m a u + ageNumerator m a v := by
  unfold ageNumerator carryCount
  rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [Nat.add_mul, Nat.add_mod]
  exact Nat.mod_add_div _ _

theorem balanced_carry (m : ℕ) (hm : 0 < m) (a : Fin 6 → ℕ)
    (h : Balanced m a) (u v : ℕ)
    (hu : Nat.Coprime u m) (hv : Nat.Coprime v m)
    (huv : Nat.Coprime (u + v) m) :
    carryCount m a u v = 3 := by
  have hf := residue_flux m a u v
  rw [h _ hu, h _ hv, h _ huv] at hf
  have he : m * carryCount m a u v = m * 3 := by omega
  exact Nat.eq_of_mul_eq_mul_left hm he

theorem carry_cocycle (m : ℕ) (hm : 0 < m) (a : Fin 6 → ℕ) (u v w : ℕ) :
    carryCount m a u v + carryCount m a (u + v) w =
      carryCount m a v w + carryCount m a u (v + w) := by
  have h1 := residue_flux m a u v
  have h2 := residue_flux m a (u + v) w
  have h3 := residue_flux m a v w
  have h4 := residue_flux m a u (v + w)
  rw [Nat.add_assoc] at h2
  apply Nat.eq_of_mul_eq_mul_left hm
  rw [Nat.mul_add, Nat.mul_add]
  omega

#print axioms residue_flux
#print axioms balanced_carry
#print axioms carry_cocycle
/-- The finite orbit has exactly Euler's totient many multiplier representatives. -/
def unitsBelow (m : ℕ) : Finset ℕ :=
  (Finset.range m).filter (fun u => Nat.Coprime m u)

theorem unit_count (m : ℕ) : (unitsBelow m).card = m.totient := by
  exact (Nat.totient_eq_card_coprime m).symm

theorem age_mod (m : ℕ) (a : Fin 6 → ℕ) (u : ℕ) :
    ageNumerator m a (u % m) = ageNumerator m a u := by
  unfold ageNumerator
  apply Finset.sum_congr rfl
  intro i _
  exact Nat.mod_mul_mod _ _ _

/-- A finite Euler-totient test is sufficient for the entire unit orbit. -/
theorem balanced_iff_finite (m : ℕ) (hm : 0 < m) (a : Fin 6 → ℕ) :
    Balanced m a ↔ ∀ u ∈ unitsBelow m, ageNumerator m a u = 3 * m := by
  constructor
  · intro h u hu
    exact h u (Finset.mem_filter.mp hu).2.symm
  · intro h u hu
    have hcop : Nat.Coprime m (u % m) := by
      change Nat.gcd m (u % m) = 1
      rw [Nat.gcd_comm m (u % m), ← Nat.gcd_rec m u]
      exact hu.symm
    have hmem : u % m ∈ unitsBelow m :=
      Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt u hm), hcop⟩
    rw [← age_mod m a u]
    exact h _ hmem

/-- Works also for even m, when two units cannot have a unit sum.
An arbitrary displacement t has a basepoint-independent carry whenever
both endpoints remain in the balanced unit orbit. -/
theorem balanced_step (m : ℕ) (a : Fin 6 → ℕ) (h : Balanced m a)
    (u t : ℕ) (hu : Nat.Coprime u m) (hut : Nat.Coprime (u + t) m) :
    m * carryCount m a u t = ageNumerator m a t := by
  have hf := residue_flux m a u t
  rw [h _ hu, h _ hut] at hf
  omega

theorem balanced_step_independent (m : ℕ) (hm : 0 < m) (a : Fin 6 → ℕ)
    (h : Balanced m a) (u v t : ℕ)
    (hu : Nat.Coprime u m) (hv : Nat.Coprime v m)
    (hut : Nat.Coprime (u + t) m) (hvt : Nat.Coprime (v + t) m) :
    carryCount m a u t = carryCount m a v t := by
  apply Nat.eq_of_mul_eq_mul_left hm
  rw [balanced_step m a h u t hu hut, balanced_step m a h v t hv hvt]

#print axioms unit_count
#print axioms balanced_iff_finite
#print axioms balanced_step_independent

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

theorem frontier_70_0 : Balanced 70 ![1,20,24,42,61,62] :=
  (balanced_iff_finite 70 (by decide) _).mpr (by decide)
#print axioms frontier_70_0

theorem frontier_110_1 : Balanced 110 ![1,24,62,71,81,91] :=
  (balanced_iff_finite 110 (by decide) _).mpr (by decide)
#print axioms frontier_110_1

theorem frontier_110_2 : Balanced 110 ![1,31,55,71,81,91] :=
  (balanced_iff_finite 110 (by decide) _).mpr (by decide)
#print axioms frontier_110_2

theorem frontier_114_3 : Balanced 114 ![1,7,78,79,86,91] :=
  (balanced_iff_finite 114 (by decide) _).mpr (by decide)
#print axioms frontier_114_3

theorem frontier_114_4 : Balanced 114 ![1,13,43,72,103,110] :=
  (balanced_iff_finite 114 (by decide) _).mpr (by decide)
#print axioms frontier_114_4

theorem frontier_114_5 : Balanced 114 ![1,13,43,80,102,103] :=
  (balanced_iff_finite 114 (by decide) _).mpr (by decide)
#print axioms frontier_114_5

theorem frontier_140_6 : Balanced 140 ![2,40,48,84,122,124] :=
  (balanced_iff_finite 140 (by decide) _).mpr (by decide)
#print axioms frontier_140_6

theorem frontier_168_7 : Balanced 168 ![1,25,79,121,127,151] :=
  (balanced_iff_finite 168 (by decide) _).mpr (by decide)
#print axioms frontier_168_7

end WST.Hodge.TotientFlux
