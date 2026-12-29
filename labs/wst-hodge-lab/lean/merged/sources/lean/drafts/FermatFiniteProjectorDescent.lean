import Mathlib

/-!
# Finite rational projector and trace descent
A linear-algebra interface: actual geometric actions, cycle-class maps,
support cycles and trace maps must be supplied independently. No geometric
existence theorem is postulated by this file.
-/
namespace WST.FermatFiniteProjectorDescent

variable {G M N : Type*}
 [Group G] [Fintype G]
 [AddCommGroup M] [Module ℚ M]
 [AddCommGroup N] [Module ℚ N]

/-- Rational cycle average, valid for any finite group, not only cyclic groups. -/
noncomputable def avg (rho : G → M →ₗ[ℚ] M) (x : M) : M :=
  (Fintype.card G : ℚ)⁻¹ • ∑ g : G, rho g x

/-- The average is invariant by reindexing the finite group. -/
theorem avg_fixed (rho : G → M →ₗ[ℚ] M)
    (act : ∀ g h x, rho g (rho h x) = rho (g*h) x)
    (x : M) (g : G) : rho g (avg rho x) = avg rho x := by
  rw [avg, map_smul, map_sum]
  congr 1
  calc
    (∑ h : G, rho g (rho h x)) = ∑ h : G, rho (g*h) x :=
      Finset.sum_congr rfl (fun i _ => act g i x)
    _ = _ := Equiv.sum_comp (Equiv.mulLeft g) (fun h => rho h x)

/-- The average is the identity on invariant vectors. -/
theorem avg_of_fixed (rho : G → M →ₗ[ℚ] M)
    (x : M) (hx : ∀ g, rho g x = x) : avg rho x = x := by
  have hn : (Fintype.card G : ℚ) ≠ 0 := by
    exact_mod_cast Fintype.card_ne_zero
  rw [avg]
  simp only [hx, Finset.sum_const, Finset.card_univ]
  rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ hn, one_smul]

/-- Averaging is a rational idempotent projector. -/
theorem avg_idempotent (rho : G → M →ₗ[ℚ] M)
    (act : ∀ g h x, rho g (rho h x) = rho (g*h) x)
    (x : M) : avg rho (avg rho x) = avg rho x :=
  avg_of_fixed rho _ (avg_fixed rho act x)

/-- An invariant vector lies in the range of this projector, and conversely. -/
theorem avg_range_iff (rho : G → M →ₗ[ℚ] M)
    (act : ∀ g h x, rho g (rho h x) = rho (g*h) x)
    (x : M) : (∃ y, avg rho y = x) ↔ ∀ g, rho g x = x := by
  constructor
  · rintro ⟨y, rfl⟩ g
    exact avg_fixed rho act y g
  · intro h
    exact ⟨x, avg_of_fixed rho x h⟩

/-- The rational projector itself is an endomorphism of the cycle module. -/
noncomputable def projector (rho : G → M →ₗ[ℚ] M) : M →ₗ[ℚ] M :=
  (Fintype.card G : ℚ)⁻¹ • ∑ g : G, rho g

omit [Group G] in
theorem projector_apply (rho : G → M →ₗ[ℚ] M) (x : M) :
    projector rho x = avg rho x := by
  simp [projector, avg, LinearMap.sum_apply]

theorem projector_idempotent (rho : G → M →ₗ[ℚ] M)
    (act : ∀ g h x, rho g (rho h x) = rho (g*h) x) :
    (projector rho).comp (projector rho) = projector rho := by
  ext x
  simp [LinearMap.comp_apply, projector_apply, avg_idempotent rho act]

/- Class maps and arbitrary equivariant linear transfers commute with
averaging. For a cycle class map this is the required compatibility square. -/
omit [Group G] in
theorem avg_natural (rho : G → M →ₗ[ℚ] M) (sigma : G → N →ₗ[ℚ] N)
    (f : M →ₗ[ℚ] N)
    (eqv : ∀ g x, f (rho g x) = sigma g (f x))
    (x : M) : f (avg rho x) = avg sigma (f x) := by
  simp [avg, eqv]

/-- A linear observer which is invariant under the finite action has the
same value on the averaged vector. -/
theorem avg_observation (rho : G → M →ₗ[ℚ] M) (f : M →ₗ[ℚ] N)
    (invar : ∀ g x, f (rho g x) = f x) (x : M) :
    f (avg rho x) = f x := by
  have hn : (Fintype.card G : ℚ) ≠ 0 := by
    exact_mod_cast Fintype.card_ne_zero
  simp only [avg, map_smul, map_sum, invar, Finset.sum_const, Finset.card_univ]
  rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ hn, one_smul]

section Descent

variable {C D H J : Type*}
 [AddCommGroup C] [Module ℚ C] [AddCommGroup D] [Module ℚ D]
 [AddCommGroup H] [Module ℚ H] [AddCommGroup J] [Module ℚ J]

/- A support cycle descends with normalized nonzero trace degree. Averaging
the resulting rational cycle realizes the projection of the target class,
without assuming target algebraicity. -/
omit [Group G] in
theorem averaged_trace_descent
    (cl : C →ₗ[ℚ] H) (cl' : D →ₗ[ℚ] J)
    (push : C →ₗ[ℚ] D) (pushH : H →ₗ[ℚ] J)
    (comm : ∀ c, cl' (push c) = pushH (cl c))
    (lift : J →ₗ[ℚ] H)
    (rho : G → D →ₗ[ℚ] D) (sigma : G → J →ₗ[ℚ] J)
    (eqv : ∀ g c, cl' (rho g c) = sigma g (cl' c))
    (d : ℚ) (hd : d ≠ 0) (h : J)
    (hSupport : lift h ∈ LinearMap.range cl)
    (hTrace : pushH (lift h) = d • h) :
    ∃ c : D, cl' c = avg sigma h := by
  obtain ⟨c, hc⟩ := hSupport
  have normalized : cl' (d⁻¹ • push c) = h := by
    rw [map_smul, comm, hc, hTrace, smul_smul, inv_mul_cancel₀ hd, one_smul]
  refine ⟨avg rho (d⁻¹ • push c), ?_⟩
  rw [avg_natural rho sigma cl' eqv, normalized]

/-- The projected cycle has nonzero class whenever a separate invariant
linear observer detects the target class. In particular, the existence
of the projected target cycle is derived, not required by the hypotheses. -/
theorem averaged_trace_detected
    (cl : C →ₗ[ℚ] H) (cl' : D →ₗ[ℚ] J)
    (push : C →ₗ[ℚ] D) (pushH : H →ₗ[ℚ] J)
    (comm : ∀ c, cl' (push c) = pushH (cl c))
    (lift : J →ₗ[ℚ] H)
    (rho : G → D →ₗ[ℚ] D) (sigma : G → J →ₗ[ℚ] J)
    (eqv : ∀ g c, cl' (rho g c) = sigma g (cl' c))
    (d : ℚ) (hd : d ≠ 0) (h : J)
    (hSupport : lift h ∈ LinearMap.range cl)
    (hTrace : pushH (lift h) = d • h)
    (obs : J →ₗ[ℚ] ℂ) (invar : ∀ g x, obs (sigma g x) = obs x)
    (detect : obs h ≠ 0) :
    ∃ c : D, cl' c = avg sigma h ∧ obs (cl' c) ≠ 0 := by
  obtain ⟨c, hc⟩ := averaged_trace_descent cl cl' push pushH comm lift
    rho sigma eqv d hd h hSupport hTrace
  exact ⟨c, hc, by rwa [hc, avg_observation sigma obs invar]⟩

end Descent

#print axioms avg_fixed
#print axioms avg_of_fixed
#print axioms avg_idempotent
#print axioms avg_range_iff
#print axioms projector_apply
#print axioms projector_idempotent
#print axioms avg_natural
#print axioms avg_observation
#print axioms averaged_trace_descent
#print axioms averaged_trace_detected
end WST.FermatFiniteProjectorDescent
