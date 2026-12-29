import OMAStatements.S_wp_hodge_conjecture
import Mathlib

/-!
Exact relative *charge* interfaces on OMA's actual singular chains.
The quotient on ambient chains below is not asserted to be relative homology
on arbitrary chains: it is the image of the usual H(X) -> H(X,Y) on cycles
once the standard comparison is supplied. No geometry is inferred from ranks.
-/
open OMA.S_wp_hodge_conjecture
open scoped Classical

noncomputable section
namespace WST.OMAPrimitiveRelativeCharge

variable {E : Type*} [TopologicalSpace E]

private theorem chainIn_zero (Y : Set E) (q : ℕ) :
    ChainIn Y (0 : Chain q E) := by
  intro s hs
  exact (hs rfl).elim

private theorem chainIn_add {q : ℕ} {Y : Set E} {a b : Chain q E}
    (ha : ChainIn Y a) (hb : ChainIn Y b) : ChainIn Y (a+b) := by
  intro s hs t
  by_cases h : a s = 0
  · exact hb s (by simpa [Finsupp.add_apply, h] using hs) t
  · exact ha s h t

private theorem chainIn_smul {q : ℕ} {Y : Set E} (r : ℚ) {a : Chain q E}
    (ha : ChainIn Y a) : ChainIn Y (r • a) := by
  intro s hs t
  apply ha s _ t
  intro h
  exact hs (by simp [Finsupp.smul_apply, h])

private theorem cycle_zero (q : ℕ) : IsCycle (0 : Chain q E) := by
  cases q with
  | zero => trivial
  | succ j =>
    change boundary j (0 : Chain (j+1) E) = 0
    exact map_zero _

private theorem cycle_add {q : ℕ} {a b : Chain q E}
    (ha : IsCycle a) (hb : IsCycle b) : IsCycle (a+b) := by
  cases q with
  | zero => trivial
  | succ j =>
    change boundary j a = 0 at ha
    change boundary j b = 0 at hb
    change boundary j (a+b) = 0
    rw [map_add, ha, hb, add_zero]

private theorem cycle_smul {q : ℕ} (r : ℚ) {a : Chain q E}
    (ha : IsCycle a) : IsCycle (r • a) := by
  cases q with
  | zero => trivial
  | succ j =>
    change boundary j a = 0 at ha
    change boundary j (r • a) = 0
    rw [map_smul, ha, smul_zero]

/-- The exact space of chains representable by a Y-supported cycle modulo an
X-supported boundary. Closure uses only the actual OMA chain operations. -/
def reconstructedSpace (q : ℕ) (X Y : Set E) : Submodule ℚ (Chain q E) where
  carrier := {c | ∃ y : Chain q E, ChainIn Y y ∧ IsCycle y ∧
    ∃ b : Chain (q+1) E, ChainIn X b ∧ c = y + boundary q b}
  zero_mem' := by
    exact ⟨0, chainIn_zero Y q, cycle_zero q, 0, chainIn_zero X (q+1), by simp⟩
  add_mem' := by
    rintro a b ⟨y, hy, hc, e, he, hye⟩ ⟨z, hz, hd, f, hf, hzf⟩
    refine ⟨y+z, chainIn_add hy hz, cycle_add hc hd, e+f, chainIn_add he hf, ?_⟩
    rw [hye, hzf, map_add]
    abel
  smul_mem' := by
    rintro r a ⟨y, hy, hc, e, he, hye⟩
    refine ⟨r • y, chainIn_smul r hy, cycle_smul r hc,
      r • e, chainIn_smul r he, ?_⟩
    rw [hye, smul_add, map_smul]

abbrev relativeCharge (q : ℕ) (X Y : Set E) :=
  (reconstructedSpace q X Y).mkQ

/-- Zero charge is exactly actual reconstruction, not only a rank test. -/
theorem zero_charge_iff {q : ℕ} {X Y : Set E} (c : Chain q E) :
    relativeCharge q X Y c = 0 ↔
      ∃ y : Chain q E, ChainIn Y y ∧ IsCycle y ∧
        ∃ b : Chain (q+1) E, ChainIn X b ∧ c = y + boundary q b := by
  exact Submodule.Quotient.mk_eq_zero (reconstructedSpace q X Y)

/-- A zero-charge witness and a boundary-closed functional produce one
actual supported detector. The functional need not be smooth. -/
theorem detector_of_zero_charge {q : ℕ} {X Y : Set E}
    (B : Chain q E →ₗ[ℚ] ℚ) (closed : ∀ b, ChainIn X b → B (boundary q b) = 0)
    {c : Chain q E} (hne : B c ≠ 0) (hzero : relativeCharge q X Y c = 0) :
    ∃ y : Chain q E, ChainIn Y y ∧ IsCycle y ∧ B y ≠ 0 := by
  obtain ⟨y, hy, hc, b, hb, h⟩ := (zero_charge_iff c).mp hzero
  refine ⟨y, hy, hc, ?_⟩
  intro hz
  apply hne
  rw [h, map_add, hz, closed b hb, add_zero]

/-- Functional annihilation of all Y-supported cycles is exactly its
ability to descend to the charge quotient, if it kills X boundaries. -/
theorem descends_iff {q : ℕ} {X Y : Set E}
    (B : Chain q E →ₗ[ℚ] ℚ) (closed : ∀ b, ChainIn X b → B (boundary q b) = 0) :
    (∃ Bq : (Chain q E ⧸ reconstructedSpace q X Y) →ₗ[ℚ] ℚ,
      Bq.comp (relativeCharge q X Y) = B) ↔
    ∀ y : Chain q E, ChainIn Y y → IsCycle y → B y = 0 := by
  constructor
  · rintro ⟨Bq, he⟩ y hy hc
    have hzero : relativeCharge q X Y y = 0 :=
      (zero_charge_iff y).mpr ⟨y, hy, hc, 0, chainIn_zero X (q+1), by simp⟩
    rw [← he, LinearMap.comp_apply, hzero, map_zero]
  · intro quiet
    have hker : reconstructedSpace q X Y ≤ LinearMap.ker B := by
      rintro c ⟨y, hy, hc, b, hb, he⟩
      rw [LinearMap.mem_ker, he, map_add, quiet y hy hc, closed b hb, add_zero]
    refine ⟨(reconstructedSpace q X Y).liftQ B hker, ?_⟩
    apply LinearMap.ext
    intro c
    rfl

/-- A pool uses every permitted algebraic support separately. No claim that
a recursive union of supports again satisfies SmallSupport is needed. -/
def supportGenerators {n l : ℕ} (X : Set (HSpace n)) :
    Set (Chain (2*l) (HSpace n)) :=
  {y | ∃ Y, Y ⊆ X ∧ SmallSupport n l Y ∧ ChainIn Y y ∧ IsCycle y}

def boundaryGenerators {n l : ℕ} (X : Set (HSpace n)) :
    Set (Chain (2*l) (HSpace n)) :=
  {c | ∃ b : Chain (2*l+1) (HSpace n), ChainIn X b ∧ c = boundary (2*l) b}

/-- C are the actual higher-cap chains of the primitive obligation.
Including C is essential: those are annihilated by the requested B. -/
def primitiveChargeSpace {n l : ℕ} (X : Set (HSpace n))
    (C : Set (Chain (2*l) (HSpace n))) : Submodule ℚ (Chain (2*l) (HSpace n)) :=
  Submodule.span ℚ ((supportGenerators X : Set (Chain (2*l) (HSpace n))) ∪
    boundaryGenerators X ∪ C)

/-- Replay a zero class modulo the pool, boundaries and higher caps.
The nonzero evaluation has to occur on a single actual small support. -/
theorem primitive_detector_of_pool_membership {n l : ℕ} {X : Set (HSpace n)}
    (C : Set (Chain (2*l) (HSpace n)))
    (B : Chain (2*l) (HSpace n) →ₗ[ℚ] ℚ)
    (closed : ∀ b, ChainIn X b → B (boundary (2*l) b) = 0)
    (capClosed : ∀ c ∈ C, B c = 0)
    (a : Chain (2*l) (HSpace n)) (hne : B a ≠ 0)
    (hmem : a ∈ primitiveChargeSpace X C) :
    ∃ Y, Y ⊆ X ∧ SmallSupport n l Y ∧
      ∃ y : Chain (2*l) (HSpace n), ChainIn Y y ∧ IsCycle y ∧ B y ≠ 0 := by
  by_contra hn
  have hker : primitiveChargeSpace X C ≤ LinearMap.ker B := by
    apply Submodule.span_le.mpr
    intro x hx
    apply LinearMap.mem_ker.mpr
    rcases hx with (hx | hx) | hx
    · obtain ⟨Y, hYX, hsmall, hy, hc⟩ := hx
      by_contra hne'
      exact hn ⟨Y, hYX, hsmall, x, hy, hc, hne'⟩
    · obtain ⟨b, hb, he⟩ := hx
      rw [he, closed b hb]
    · exact capClosed x hx
  exact hne (LinearMap.mem_ker.mp (hker hmem))

theorem primitive_detector_of_zero_pool_charge {n l : ℕ} {X : Set (HSpace n)}
    (C : Set (Chain (2*l) (HSpace n)))
    (B : Chain (2*l) (HSpace n) →ₗ[ℚ] ℚ)
    (closed : ∀ b, ChainIn X b → B (boundary (2*l) b) = 0)
    (capClosed : ∀ c ∈ C, B c = 0)
    (a : Chain (2*l) (HSpace n)) (hne : B a ≠ 0)
    (hzero : (primitiveChargeSpace X C).mkQ a = 0) :
    ∃ Y, Y ⊆ X ∧ SmallSupport n l Y ∧
      ∃ y : Chain (2*l) (HSpace n), ChainIn Y y ∧ IsCycle y ∧ B y ≠ 0 :=
  primitive_detector_of_pool_membership C B closed capClosed a hne
    ((Submodule.Quotient.mk_eq_zero (primitiveChargeSpace X C)).mp hzero)

/-- Elementary separation of a class outside a rational submodule. -/
theorem exists_separator_of_not_mem {V : Type*} [AddCommGroup V] [Module ℚ V]
    (S : Submodule ℚ V) (a : V) (ha : a ∉ S) :
    ∃ L : V →ₗ[ℚ] ℚ, (∀ s ∈ S, L s = 0) ∧ L a = 1 := by
  let q : V →ₗ[ℚ] (V ⧸ S) := S.mkQ
  let x : V ⧸ S := q a
  have hx : x ≠ 0 := fun h => ha ((Submodule.Quotient.mk_eq_zero S).mp h)
  let phi : ℚ →ₗ[ℚ] (V ⧸ S) := LinearMap.toSpanSingleton ℚ _ x
  have hi : Function.Injective phi := by
    intro u v h
    have hz : (u-v) • x = 0 := by rw [sub_smul, sub_eq_zero]; exact h
    rcases smul_eq_zero.mp hz with hz | hz
    · exact sub_eq_zero.mp hz
    · exact absurd hz hx
  let e : ℚ ≃ₗ[ℚ] LinearMap.range phi := LinearEquiv.ofInjective phi hi
  obtain ⟨g, hg⟩ := LinearMap.exists_extend e.symm.toLinearMap
  let L : V →ₗ[ℚ] ℚ := g.comp q
  refine ⟨L, ?_, ?_⟩
  · intro s hs
    have hqs : q s = 0 := (Submodule.Quotient.mk_eq_zero S).mpr hs
    simp [L, hqs]
  · have hxe : x = (LinearMap.range phi).subtype (e 1) := by
      change x = phi 1
      simp [phi]
    change g x = 1
    rw [hxe]
    simpa [LinearMap.comp_apply] using LinearMap.congr_fun hg (e 1)

/-- Converse: a detector for every permitted rational separator is exactly
the vanishing of the primitive charge modulo boundaries and caps. -/
theorem zero_pool_charge_of_universal_detectors {n l : ℕ} {X : Set (HSpace n)}
    (C : Set (Chain (2*l) (HSpace n))) (a : Chain (2*l) (HSpace n))
    (h : ∀ B : Chain (2*l) (HSpace n) →ₗ[ℚ] ℚ,
      (∀ b, ChainIn X b → B (boundary (2*l) b) = 0) →
      (∀ c ∈ C, B c = 0) → B a ≠ 0 →
      ∃ Y, Y ⊆ X ∧ SmallSupport n l Y ∧
        ∃ y : Chain (2*l) (HSpace n), ChainIn Y y ∧ IsCycle y ∧ B y ≠ 0) :
    (primitiveChargeSpace X C).mkQ a = 0 := by
  apply (Submodule.Quotient.mk_eq_zero (primitiveChargeSpace X C)).mpr
  by_contra hn
  obtain ⟨L, hL, hLa⟩ := exists_separator_of_not_mem (primitiveChargeSpace X C) a hn
  have hbd : ∀ b, ChainIn X b → L (boundary (2*l) b) = 0 := by
    intro b hb
    apply hL
    apply Submodule.subset_span
    exact Or.inl (Or.inr ⟨b, hb, rfl⟩)
  have hcap : ∀ c ∈ C, L c = 0 := by
    intro c hc
    apply hL
    apply Submodule.subset_span
    exact Or.inr hc
  obtain ⟨Y, hYX, hsmall, y, hy, hcyc, hne⟩ := h L hbd hcap (by rw [hLa]; exact one_ne_zero)
  apply hne
  apply hL
  apply Submodule.subset_span
  exact Or.inl (Or.inl ⟨Y, hYX, hsmall, hy, hcyc⟩)

/-- The supplied Fourier pool's last two fields alone contradict residual
orthogonality. The projector, eigenvalue, orbit and positivity hypotheses
cannot produce a seed by themselves. -/
theorem seed_conflicts_with_residual_orthogonality
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    (Alg : Submodule ℚ V) (B : V →ₗ[ℚ] V →ₗ[ℚ] ℚ) (r : V)
    (horth : ∀ a ∈ Alg, B r a = 0)
    (hseed : ∃ z ∈ Alg, B r z ≠ 0) : False := by
  obtain ⟨z, hz, hn⟩ := hseed
  exact hn (horth z hz)

#print axioms zero_charge_iff
#print axioms detector_of_zero_charge
#print axioms descends_iff
#print axioms primitive_detector_of_pool_membership
#print axioms primitive_detector_of_zero_pool_charge
#print axioms exists_separator_of_not_mem
#print axioms zero_pool_charge_of_universal_detectors
#print axioms seed_conflicts_with_residual_orthogonality
end WST.OMAPrimitiveRelativeCharge
