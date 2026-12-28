import Mathlib

/-!
# Rational cycle averages and detected transfer

This is a linear-algebra interface, not a formalization of algebraic varieties.
`C` is a space of rational cycles, `H` their cohomological target and `cl` a
cycle-class map. The hypotheses must be supplied by actual geometry. The
averaged cycle is rational even when its character observation is complex.
-/
namespace WST.Fermat114ProjectedCycle

variable {C H D J : Type*}
  [AddCommGroup C] [Module ℚ C] [AddCommGroup H] [Module ℚ H]
  [AddCommGroup D] [Module ℚ D] [AddCommGroup J] [Module ℚ J]

/-- A genuine class is one in the image of the specified cycle-class map. -/
def Realized (cl : C →ₗ[ℚ] H) (h : H) : Prop := ∃ c : C, cl c = h

/-- The rational cycle obtained by averaging a finite family of cycle maps.
No nonrational eigenprojector is used to define the cycle. -/
noncomputable def averageCycle (g : ℕ → C →ₗ[ℚ] C) (n : ℕ) (c : C) : C :=
  ((n : ℚ)⁻¹) • ∑ j ∈ Finset.range n, g j c

/-- Compatibility of cycle averaging and class averaging follows from linearity. -/
theorem average_class (cl : C →ₗ[ℚ] H) (g : ℕ → C →ₗ[ℚ] C)
    (n : ℕ) (c : C) :
    cl (averageCycle g n c) = ((n : ℚ)⁻¹) • ∑ j ∈ Finset.range n, cl (g j c) := by
  simp [averageCycle]

/-- Telescoping the finite root-of-unity sum. -/
theorem geom_telescopes {K : Type*} [Field K] (z : K) (n : ℕ) :
    (∑ j ∈ Finset.range n, z ^ j) * (z - 1) = z ^ n - 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, add_mul, ih, pow_succ]
    ring

/-- Finite root-of-unity orthogonality; no geometric premise occurs. -/
theorem geom_diagonal {K : Type*} [Field K] [CharZero K] [DecidableEq K]
    (z : K) (n : ℕ) (hn : n ≠ 0) (hz : z ^ n = 1) :
    (∑ j ∈ Finset.range n, z ^ j) / (n : K) = if z = 1 then 1 else 0 := by
  by_cases h : z = 1
  · subst z
    simp [show (n : K) ≠ 0 by exact_mod_cast hn]
  · have he := geom_telescopes z n
    rw [hz, sub_self] at he
    have hs : (∑ j ∈ Finset.range n, z ^ j) = 0 :=
      (mul_eq_zero.mp he).resolve_right (sub_ne_zero.mpr h)
    simp [hs, h]

/-- The rational average preserves the matching complex character observation
and kills a nonmatching one. `eigen` is the precise equivariance hypothesis
on actual cycle maps and an independent complex-valued observer. -/
theorem average_character (cl : C →ₗ[ℚ] H) (g : ℕ → C →ₗ[ℚ] C)
    (obs : H →ₗ[ℚ] ℂ) (c : C) (z : ℂ) (n : ℕ) (hn : n ≠ 0)
    (hz : z ^ n = 1)
    (eigen : ∀ j ∈ Finset.range n, obs (cl (g j c)) = z ^ j * obs (cl c)) :
    obs (cl (averageCycle g n c)) = if z = 1 then obs (cl c) else 0 := by
  classical
  rw [average_class, map_smul, map_sum]
  have hsum : (∑ j ∈ Finset.range n, obs (cl (g j c))) =
      (∑ j ∈ Finset.range n, z ^ j) * obs (cl c) := by
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl eigen
  rw [hsum, Rat.smul_def]
  push_cast
  calc
    _ = ((∑ j ∈ Finset.range n, z ^ j) / (n : ℂ)) * obs (cl c) := by ring
    _ = _ := by
      rw [geom_diagonal z n hn hz]
      split_ifs <;> simp

/-- A cycle-level correspondence, with the class identity made explicit. -/
structure CycleTransfer (cl : C →ₗ[ℚ] H) (cl' : D →ₗ[ℚ] J) where
  cycleMap : C →ₗ[ℚ] D
  classMap : H →ₗ[ℚ] J
  commutes : ∀ c, cl' (cycleMap c) = classMap (cl c)

/-- Transport of an actual representative (not merely a cohomology class). -/
theorem realized_transfer {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    (T : CycleTransfer cl cl') {h : H} (hh : Realized cl h) :
    Realized cl' (T.classMap h) := by
  obtain ⟨c, hc⟩ := hh
  exact ⟨T.cycleMap c, by rw [T.commutes, hc]⟩

/-- A nonzero observation detects an actual pushed cycle under a trace identity.
The identity is only required on the selected observed class, not on all of H. -/
theorem projected_trace_nonzero {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    (T : CycleTransfer cl cl') (p : H →ₗ[ℚ] H) (q : J →ₗ[ℚ] J)
    (S : J →ₗ[ℚ] H) (c : C) (d : ℚ) (hd : d ≠ 0)
    (hproject : q (T.classMap (cl c)) = T.classMap (p (cl c)))
    (htrace : S (T.classMap (p (cl c))) = d • p (cl c))
    (hdetect : p (cl c) ≠ 0) : q (cl' (T.cycleMap c)) ≠ 0 := by
  rw [T.commutes, hproject]
  intro hz
  rw [hz, map_zero] at htrace
  exact hdetect ((smul_eq_zero.mp htrace.symm).resolve_left hd)

/-- Matched observation on a rational average forces the averaged cycle
class to be nonzero. -/
theorem matched_average_nonzero (cl : C →ₗ[ℚ] H) (g : ℕ → C →ₗ[ℚ] C)
    (obs : H →ₗ[ℚ] ℂ) (c : C) (n : ℕ) (hn : n ≠ 0)
    (eigen : ∀ j ∈ Finset.range n, obs (cl (g j c)) = obs (cl c))
    (h : obs (cl c) ≠ 0) : obs (cl (averageCycle g n c)) ≠ 0 := by
  have he := average_character cl g obs c 1 n hn (by simp)
    (by intro j hj; simpa using eigen j hj)
  rw [he]
  simpa using h

#print axioms average_class
#print axioms geom_diagonal
#print axioms average_character
#print axioms realized_transfer
#print axioms projected_trace_nonzero
#print axioms matched_average_nonzero
end WST.Fermat114ProjectedCycle
