import Mathlib

/-! Algebraic interface for the integral Pham presentation.
The integer matrix M expresses every eliminated generator in retained
generators. The graph of the relation is exactly a free integer module,
not merely rationally isomorphic to one. The source does not identify
the presented group with singular homology or check the sextic matrix.
-/
namespace WST.Hodge.PhamEvaluation

variable {I J : Type*} [Fintype I]

def extend (M : J → I → ℤ) (v : I → ℤ) : J → ℤ :=
  fun j => ∑ i, M j i * v i

theorem extend_add (M : J → I → ℤ) (v w : I → ℤ) :
    extend M (v+w) = extend M v + extend M w := by
  funext j
  simp [extend, mul_add, Finset.sum_add_distrib]

theorem extend_neg (M : J → I → ℤ) (v : I → ℤ) :
    extend M (-v) = -extend M v := by
  funext j
  simp [extend]

def evaluations (M : J → I → ℤ) :
    AddSubgroup ((I → ℤ) × (J → ℤ)) where
  carrier := {x | x.2 = extend M x.1}
  zero_mem' := by simp [extend]
  add_mem' := by
    intro a b ha hb
    change a.2 = extend M a.1 at ha
    change b.2 = extend M b.1 at hb
    change a.2+b.2 = extend M (a.1+b.1)
    rw [ha,hb,extend_add]
  neg_mem' := by
    intro a ha
    change a.2 = extend M a.1 at ha
    change -a.2 = extend M (-a.1)
    rw [ha,extend_neg]

def integralCoordinates (M : J → I → ℤ) :
    (I → ℤ) ≃+ evaluations M where
  toFun v := ⟨(v, extend M v), rfl⟩
  invFun x := x.val.1
  left_inv v := rfl
  right_inv x := by
    apply Subtype.ext
    exact Prod.ext rfl x.property.symm
  map_add' v w := by
    apply Subtype.ext
    exact Prod.ext rfl (extend_add M v w)

theorem retained_determine (M : J → I → ℤ) (x y : evaluations M)
    (h : x.val.1 = y.val.1) : x = y :=
  (integralCoordinates M).symm.injective h

theorem retained_divisibility (M : J → I → ℤ) (p : ℕ)
    (x : evaluations M) (v : I → ℤ) (h : x.val.1 = p • v) :
    x = p • integralCoordinates M v := by
  apply retained_determine M
  change x.val.1 = p • v
  exact h

-- The coordinate reduction kernel, over actual integer arrays. No
-- assertion is made that any given Hodge sublattice equals this graph.
theorem coordinate_lift (p : ℕ) (v : I → ℤ)
    (h : ∀ i, (p : ℤ) ∣ v i) :
    ∃ w : I → ℤ, v = p • w := by
  classical
  choose w hw using h
  refine ⟨w, ?_⟩
  funext i
  simpa [nsmul_eq_mul] using hw i


-- An elementary row operation on an integer presentation does not change
-- its annihilator. These lemmas are the certificate checker soundness
-- conditions for each unit pivot, not verification of the 520-step data.
def pairing (r v : I → ℤ) : ℤ := ∑ i, r i * v i

theorem pairing_add (r s v : I → ℤ) :
    pairing (r+s) v = pairing r v + pairing s v := by
  simp [pairing, add_mul, Finset.sum_add_distrib]

theorem pairing_scale (c : ℤ) (r v : I → ℤ) :
    pairing (fun i => c*r i) v = c*pairing r v := by
  simp [pairing, mul_assoc, Finset.mul_sum]

theorem row_add_equiv (c : ℤ) (r s v : I → ℤ) :
    (pairing r v = 0 ∧ pairing s v = 0) ↔
    (pairing (fun i => r i + c*s i) v = 0 ∧ pairing s v = 0) := by
  have e : pairing (fun i => r i + c*s i) v =
      pairing r v + c*pairing s v := by
    simp [pairing, add_mul, Finset.sum_add_distrib, mul_assoc, Finset.mul_sum]
  rw [e]
  constructor
  · rintro ⟨hr,hs⟩
    simp [hr,hs]
  · rintro ⟨hr,hs⟩
    exact ⟨by simpa [hs] using hr,hs⟩

theorem row_neg_equiv (r v : I → ℤ) :
    pairing (-r) v = 0 ↔ pairing r v = 0 := by
  simp [pairing]


-- The Hodge sublattice is the kernel of rational linear constraints on
-- full Betti coordinates. Here we prove the saturation property for
-- such a kernel; the geometric identification of the constraints is
-- an independent input. The integer multiplier is never inverted in
-- integral coordinates.
theorem rational_kernel_saturated {K : Type*}
    (f : (I → ℤ) →+ (K → ℚ)) (p : ℕ) (hp : p ≠ 0)
    (x : I → ℤ) (h : f (p • x) = 0) : f x = 0 := by
  rw [map_nsmul] at h
  funext k
  have hk := congrFun h k
  have hn : (p : ℚ) ≠ 0 := by exact_mod_cast hp
  have he : (p : ℚ) * f x k = 0 := by
    simpa [nsmul_eq_mul] using hk
  exact (mul_eq_zero.mp he).resolve_left hn

theorem kernel_reduction_lift {K : Type*}
    (f : (I → ℤ) →+ (K → ℚ)) (p : ℕ) (hp : p ≠ 0)
    (x : I → ℤ) (hx : f x = 0) (h : ∀ i, (p : ℤ) ∣ x i) :
    ∃ w : I → ℤ, f w = 0 ∧ x = p • w := by
  obtain ⟨w,hw⟩ := coordinate_lift p x h
  refine ⟨w, rational_kernel_saturated f p hp w ?_,hw⟩
  rwa [← hw]

#print axioms rational_kernel_saturated
#print axioms kernel_reduction_lift
#print axioms pairing_add
#print axioms pairing_scale
#print axioms row_add_equiv
#print axioms row_neg_equiv
#print axioms extend_add
#print axioms extend_neg
#print axioms evaluations
#print axioms integralCoordinates
#print axioms retained_determine
#print axioms retained_divisibility
#print axioms coordinate_lift
end WST.Hodge.PhamEvaluation
