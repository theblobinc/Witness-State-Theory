import HodgeCubePunctureRelative
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.MetricSpace.Bounded

/-! Actual compact convex support comparison. An outward radial homotopy
on the punctured ambient vector space preserves the complement of
a bounded convex set containing its center, and the terminal image lies
entirely in that complement. The genuine signed relative prism contracts
the nested relative kernel. The resulting equivalence is the canonical
restriction from compact convex support to point support, in every degree.
No interior-point assumption is used, including for degenerate boxes. -/
namespace WST.Hodge.CompactConvexSupport
open CategoryTheory Convexity
open WST.Hodge.AffineSimplex WST.Hodge.RelativePairMap
open WST.Hodge.RelativeSingularCohomology WST.Hodge.OpenFamilyKernel
open WST.Hodge.GeneralPrismRelative WST.Hodge.GeneralPrismFaces
open WST.Hodge.NestedRelativeComparison WST.Hodge.CubePuncturePairSupport
open Set
noncomputable section

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
abbrev X (E : Type) [TopologicalSpace E] := TopCat.of E

def punctureSet (x : E) : Set (X E) := {y | y ≠ x}
abbrev punctureTop (x : E) := TopCat.of (punctureSet x)
def outside (K : Set E) : Set (X E) := {y | y ∉ K}
abbrev outsidePull (K : Set E) (x : E) : Set (punctureTop x) :=
  pull (X E) (punctureSet x) (outside K)

theorem outside_subset_puncture {K : Set E} {x : E} (hx : x ∈ K) :
    outside K ⊆ punctureSet x := by
  intro y hy h
  exact hy (h.symm ▸ hx)

def radialFactor (x y : E) (R t : ℝ) : ℝ :=
  1 + t * (R / ‖y-x‖)
def outward (x y : E) (R t : ℝ) : E :=
  x + radialFactor x y R t • (y-x)

theorem radialFactor_ge_one (x y : E) {R t : ℝ} (hR : 0 ≤ R) (ht : 0 ≤ t) :
    1 ≤ radialFactor x y R t := by
  unfold radialFactor
  linarith [mul_nonneg ht (div_nonneg hR (norm_nonneg (y-x)))]

theorem outward_sub (x y : E) (R t : ℝ) :
    outward x y R t - x = radialFactor x y R t • (y-x) := by
  simp [outward]

theorem outward_ne_center {x y : E} {R t : ℝ} (hy : y ≠ x) (hR : 0 ≤ R) (ht : 0 ≤ t) :
    outward x y R t ≠ x := by
  intro hz
  have hc : 0 < radialFactor x y R t := lt_of_lt_of_le zero_lt_one (radialFactor_ge_one x y hR ht)
  have h := outward_sub x y R t
  rw [hz,sub_self] at h
  exact (smul_ne_zero hc.ne' (sub_ne_zero.mpr hy)) h.symm

theorem outward_zero (x y : E) (R : ℝ) : outward x y R 0 = y := by
  simp [outward,radialFactor]

theorem outward_preserves_outside {K : Set E} (hK : Convex ℝ K) {x y : E}
    (hx : x ∈ K) (hy : y ∉ K) {R t : ℝ} (hR : 0 ≤ R) (ht : 0 ≤ t) :
    outward x y R t ∉ K := by
  intro hz
  let c := radialFactor x y R t
  have hc : 1 ≤ c := radialFactor_ge_one x y hR ht
  have hc0 : 0 < c := lt_of_lt_of_le zero_lt_one hc
  have hi : c⁻¹ ∈ Icc (0:ℝ) 1 := by
    refine ⟨inv_nonneg.mpr hc0.le,?_⟩
    rw [← one_div]
    exact (div_le_iff₀ hc0).mpr (by simpa using hc)
  have hback := hK.add_smul_sub_mem hx hz hi
  rw [outward_sub,show radialFactor x y R t = c by rfl,smul_smul,inv_mul_cancel₀ hc0.ne',one_smul,add_sub_cancel] at hback
  exact hy hback

theorem outward_endpoint_norm {x y : E} {R : ℝ} (hy : y ≠ x) (hR : 0 ≤ R) :
    ‖outward x y R 1 - x‖ = ‖y-x‖ + R := by
  have hd : ‖y-x‖ ≠ 0 := norm_ne_zero_iff.mpr (sub_ne_zero.mpr hy)
  have hc := radialFactor_ge_one x y hR (by norm_num : (0:ℝ) ≤ 1)
  rw [outward_sub,norm_smul,Real.norm_of_nonneg (zero_le_one.trans hc)]
  simp [radialFactor,add_mul,div_mul_cancel₀ _ hd]

theorem outward_endpoint_outside {K : Set E} {x y : E}
    (hy : y ≠ x) {R : ℝ} (hR : 0 ≤ R) (hbound : ∀ z ∈ K, ‖z-x‖ ≤ R) :
    outward x y R 1 ∉ K := by
  intro hz
  have he := hbound _ hz
  rw [outward_endpoint_norm hy hR] at he
  have hp : 0 < ‖y-x‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hy)
  linarith

def radialHomotopy (x : E) (R : ℝ) (hR : 0 ≤ R) :
    C(Δ 1 × punctureTop x,punctureTop x) := by
  refine ⟨fun p => ⟨outward x p.2.val R (p.1.weights 1),
    outward_ne_center p.2.property hR (p.1.weights_nonneg _)⟩,?_⟩
  apply Continuous.subtype_mk
  have hy : Continuous (fun p : Δ 1 × punctureTop x => p.2.val - x) :=
    (continuous_subtype_val.comp continuous_snd).sub continuous_const
  have ht : Continuous (fun p : Δ 1 × punctureTop x => p.1.weights 1) :=
    (show Continuous (fun t : Δ 1 => t.weights 1) by fun_prop).comp continuous_fst
  have hc : Continuous (fun p : Δ 1 × punctureTop x =>
      radialFactor x p.2.val R (p.1.weights 1)) := by
    unfold radialFactor
    exact continuous_const.add (ht.mul (continuous_const.div hy.norm
      (fun p => norm_ne_zero_iff.mpr (sub_ne_zero.mpr p.2.property))))
  exact continuous_const.add (hc.smul hy)

theorem radialHomotopy_support (K : Set E) (hK : Convex ℝ K) (x : E) (hx : x ∈ K)
    (R : ℝ) (hR : 0 ≤ R) (t : Δ 1) (y : punctureTop x) (hy : y ∈ outsidePull K x) :
    radialHomotopy x R hR (t,y) ∈ outsidePull K x :=
  outward_preserves_outside hK hx hy hR (t.weights_nonneg _)

theorem radialHomotopy_start (x : E) (R : ℝ) (hR : 0 ≤ R) (y : punctureTop x) :
    radialHomotopy x R hR (time0,y) = y := by
  apply Subtype.ext
  change outward x y.val R (time0.weights 1) = y.val
  rw [show time0.weights 1 = 0 by simp [time0,StdSimplex.single]]
  exact outward_zero x y.val R

theorem radialHomotopy_end (K : Set E) (x : E) (R : ℝ) (hR : 0 ≤ R)
    (hbound : ∀ z ∈ K, ‖z-x‖ ≤ R) (y : punctureTop x) :
    radialHomotopy x R hR (time1,y) ∈ outsidePull K x := by
  change outward x y.val R (time1.weights 1) ∉ K
  rw [show time1.weights 1 = 1 by simp [time1,StdSimplex.single]]
  exact outward_endpoint_outside y.property hR hbound

def outsideContraction (K : Set E) (hK : Convex ℝ K) (x : E) (hx : x ∈ K)
    (R : ℝ) (hR : 0 ≤ R) (hbound : ∀ z ∈ K, ‖z-x‖ ≤ R) :
    Homotopy (𝟙 (relativeComplex (punctureTop x) (outsidePull K x))) 0 := by
  let H := radialHomotopy x R hR
  let hp := radialHomotopy_support K hK x hx R hR
  have h0 : endpointPair H hp time0 = PairMap.id (punctureTop x) (outsidePull K x) := by
    apply PairMap.ext_hom
    ext y : 1
    exact radialHomotopy_start x R hR y
  have h1 : relativeChainMap (endpointPair H hp time1) = 0 :=
    relativeMap_all_zero _ (radialHomotopy_end K x R hR hbound)
  have h := actualRelativeHomotopy H hp
  rw [h0,relativeChainMap_id,h1] at h
  exact h.symm

def boundedConvexSupportEquiv (K : Set E) (hK : Convex ℝ K) (x : E) (hx : x ∈ K)
    (R : ℝ) (hR : 0 ≤ R) (hbound : ∀ z ∈ K, ‖z-x‖ ≤ R) :
    HomotopyEquiv (relativeComplex (X E) (outside K))
      (relativeComplex (X E) (punctureSet x)) :=
  nestedComparisonEquiv (X E) (punctureSet x) (outside K)
    (outside_subset_puncture hx) (outsideContraction K hK x hx R hR hbound)

def compactConvexSupportEquiv (K : Set E) (hK : Convex ℝ K) (hc : IsCompact K)
    (x : E) (hx : x ∈ K) :
    HomotopyEquiv (relativeComplex (X E) (outside K))
      (relativeComplex (X E) (punctureSet x)) := by
  let R := Classical.choose (hc.isBounded.subset_closedBall x)
  have hR := Classical.choose_spec (hc.isBounded.subset_closedBall x)
  have hR0 : 0 ≤ R := by
    have h := hR hx
    simpa [Metric.mem_closedBall] using h
  exact boundedConvexSupportEquiv K hK x hx R hR0
    (fun z hz => by simpa [Metric.mem_closedBall,dist_eq_norm] using hR hz)

theorem compactConvexSupport_hom (K : Set E) (hK : Convex ℝ K) (hc : IsCompact K)
    (x : E) (hx : x ∈ K) :
    (compactConvexSupportEquiv K hK hc x hx).hom =
      rightChains (X E) (punctureSet x) (outside K) (outside_subset_puncture hx) := by
  rfl

def compactConvexSupportHomologyIso (K : Set E) (hK : Convex ℝ K) (hc : IsCompact K)
    (x : E) (hx : x ∈ K) (n : ℕ) :
    (relativeComplex (X E) (outside K)).homology n ≅
      (relativeComplex (X E) (punctureSet x)).homology n :=
  (compactConvexSupportEquiv K hK hc x hx).toHomologyIso n

#print axioms outside_subset_puncture
#print axioms radialFactor_ge_one
#print axioms outward_sub
#print axioms outward_ne_center
#print axioms outward_zero
#print axioms outward_preserves_outside
#print axioms outward_endpoint_norm
#print axioms outward_endpoint_outside
#print axioms radialHomotopy_support
#print axioms radialHomotopy_start
#print axioms radialHomotopy_end
#print axioms outsideContraction
#print axioms boundedConvexSupportEquiv
#print axioms compactConvexSupportEquiv
#print axioms compactConvexSupport_hom
#print axioms compactConvexSupportHomologyIso
end
end WST.Hodge.CompactConvexSupport
