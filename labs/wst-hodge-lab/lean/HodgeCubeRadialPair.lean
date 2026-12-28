import HodgeCubeCollarComparison
import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Actual radial maps between the genuine cubical boundary pair and
coordinate-collar union pair. The cube is the already qualified product
of real standard intervals. Centered signed coordinates and the finite
sup radius give a continuous expansion using the positive denominator
max(1-2ε,ρ). Boundary points are fixed, collar points go to boundary.
No homotopy-invariance or relative homology equivalence is asserted. -/
namespace WST.Hodge.CubeRadialPair
open CategoryTheory Convexity
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.IntervalBoundary WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.RelativePairMap
noncomputable section

def centered (x : Δ 1) : ℝ := 2 * x.weights 1 - 1
abbrev SignedInterval := Set.Icc (-1 : ℝ) 1

theorem centered_continuous : Continuous centered := by
  unfold centered
  fun_prop

theorem centered_bound (x : Δ 1) : |centered x| ≤ 1 := by
  apply abs_le.mpr
  unfold centered
  constructor
  · linarith [x.weights_nonneg 1]
  · linarith [x.weights_apply_le_one 1]

theorem centered_injective : Function.Injective centered := by
  intro x y h
  unfold centered at h
  have h1 : x.weights 1 = y.weights 1 := by linarith
  apply StdSimplex.ext
  ext i
  rcases finTwo_cases i with rfl | rfl
  · linarith [x.total_fin_two,y.total_fin_two]
  · exact h1

theorem centered_v0 : centered v0 = -1 := by simp [centered,v0]
theorem centered_v1 : centered v1 = 1 := by norm_num [centered,v1]

def signedToUnit (y : SignedInterval) : Set.Icc (0 : ℝ) 1 :=
  ⟨(y.val + 1)/2,by constructor <;> linarith [y.property.1,y.property.2]⟩

def signedPoint (y : SignedInterval) : Δ 1 :=
  StdSimplex.equivIcc.symm (signedToUnit y)

theorem signedPoint_weight1 (y : SignedInterval) :
    (signedPoint y).weights 1 = (y.val+1)/2 :=
  congrArg Subtype.val (StdSimplex.equivIcc.apply_symm_apply (signedToUnit y))

theorem signedPoint_centered (y : SignedInterval) : centered (signedPoint y) = y.val := by
  rw [centered,signedPoint_weight1]
  ring

theorem signedPoint_continuous : Continuous signedPoint := by
  rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous_iff]
  unfold Function.comp
  refine continuous_pi fun j => ?_
  rcases finTwo_cases j with rfl | rfl
  · have h : (fun y : SignedInterval => (signedPoint y).weights 0) =
        fun y => 1-(y.val+1)/2 := by
          funext y
          linarith [(signedPoint y).total_fin_two,signedPoint_weight1 y]
    rw [h]
    fun_prop
  · simp_rw [signedPoint_weight1]
    fun_prop

def radius {n : ℕ} (x : Cube (n+1)) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun i : Fin (n+1) => |centered (x i)|)

theorem coordinate_le_radius {n : ℕ} (x : Cube (n+1)) (i : Fin (n+1)) :
    |centered (x i)| ≤ radius x :=
  Finset.le_sup' (fun i : Fin (n+1) => |centered (x i)|) (Finset.mem_univ i)

theorem radius_nonneg {n : ℕ} (x : Cube (n+1)) : 0 ≤ radius x :=
  (abs_nonneg (centered (x 0))).trans (coordinate_le_radius x 0)

theorem radius_le_one {n : ℕ} (x : Cube (n+1)) : radius x ≤ 1 := by
  apply Finset.sup'_le
  intro i _
  exact centered_bound (x i)

theorem radius_attained {n : ℕ} (x : Cube (n+1)) : ∃ i, radius x = |centered (x i)| := by
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty
    (fun i : Fin (n+1) => |centered (x i)|)
  exact ⟨i,hi⟩

theorem radius_continuous (n : ℕ) : Continuous (radius : Cube (n+1) → ℝ) := by
  unfold radius
  exact Continuous.finset_sup'_apply Finset.univ_nonempty
    (fun i _ => (centered_continuous.comp (continuous_apply i)).abs)

def cubeBoundary (d : ℕ) : Set (cubeTop d) :=
  ⋃ i : Fin d, plusFace i ∪ minusFace i

theorem radius_eq_one_iff_boundary {n : ℕ} (x : Cube (n+1)) :
    radius x = 1 ↔ x ∈ cubeBoundary (n+1) := by
  constructor
  · intro hx
    obtain ⟨i,hi⟩ := radius_attained x
    have ha : |centered (x i)| = 1 := hi.symm.trans hx
    apply Set.mem_iUnion.mpr
    refine ⟨i,?_⟩
    by_cases h : 0 ≤ centered (x i)
    · rw [abs_of_nonneg h] at ha
      left
      change x i = v1
      apply centered_injective
      simpa [centered_v1] using ha
    · rw [abs_of_neg (lt_of_not_ge h)] at ha
      right
      change x i = v0
      apply centered_injective
      rw [centered_v0]
      linarith
  · intro hx
    obtain ⟨i,hi | hi⟩ := Set.mem_iUnion.mp hx
    · change x i = v1 at hi
      have h := coordinate_le_radius x i
      rw [hi,centered_v1,abs_one] at h
      exact le_antisymm (radius_le_one x) h
    · change x i = v0 at hi
      have h := coordinate_le_radius x i
      rw [hi,centered_v0,abs_neg,abs_one] at h
      exact le_antisymm (radius_le_one x) h

theorem collarUnion_iff_radius {n : ℕ} (ε : ℝ) (x : Cube (n+1)) :
    x ∈ collarUnion (n+1) ε ↔ 1-2*ε < radius x := by
  constructor
  · intro hx
    obtain ⟨i,hi | hi⟩ := Set.mem_iUnion.mp hx
    · change 1-ε < (x i).weights 1 at hi
      have h : 1-2*ε < centered (x i) := by unfold centered; linarith
      exact h.trans_le ((le_abs_self _).trans (coordinate_le_radius x i))
    · change (x i).weights 1 < ε at hi
      have h : 1-2*ε < -centered (x i) := by unfold centered; linarith
      exact h.trans_le ((neg_le_abs _).trans (coordinate_le_radius x i))
  · intro hx
    obtain ⟨i,hi⟩ := radius_attained x
    rw [hi] at hx
    apply Set.mem_iUnion.mpr
    refine ⟨i,?_⟩
    by_cases h : 0 ≤ centered (x i)
    · rw [abs_of_nonneg h] at hx
      left
      change 1-ε < (x i).weights 1
      unfold centered at hx
      linarith
    · rw [abs_of_neg (lt_of_not_ge h)] at hx
      right
      change (x i).weights 1 < ε
      unfold centered at hx
      linarith

theorem boundary_subset_collar (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    cubeBoundary (n+1) ⊆ collarUnion (n+1) ε := by
  intro x hx
  apply (collarUnion_iff_radius ε x).mpr
  rw [(radius_eq_one_iff_boundary x).mpr hx]
  linarith

-- General normalized point map for a positive continuous scalar
-- denominator dominating the actual cube radius. This will also apply
-- to the puncture subspace with denominator radius itself.
def scaledPoint {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x)
    (x : X) (i : Fin (n+1)) : SignedInterval :=
  ⟨centered (f x i) / g x, abs_le.mp (by
    rw [abs_div,abs_of_pos (hg x)]
    apply (div_le_iff₀ (hg x)).mpr
    simpa using (coordinate_le_radius (f x) i).trans (hdom x))⟩

def scaledMap {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) :
    C(X,Cube (n+1)) where
  toFun x i := signedPoint (scaledPoint f g hg hdom x i)
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    have h : Continuous (fun x : X => centered (f x i) / g x) :=
      (centered_continuous.comp ((continuous_apply i).comp f.continuous)).div g.continuous
        (fun x => ne_of_gt (hg x))
    exact signedPoint_continuous.comp (h.subtype_mk _)

theorem scaledMap_centered {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ)) (hg : ∀ x, 0 < g x)
    (hdom : ∀ x, radius (f x) ≤ g x) (x : X) (i : Fin (n+1)) :
    centered (scaledMap f g hg hdom x i) = centered (f x i) / g x :=
  signedPoint_centered (scaledPoint f g hg hdom x i)

theorem scaledMap_radius {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ)) (hg : ∀ x, 0 < g x)
    (hdom : ∀ x, radius (f x) ≤ g x) (x : X) :
    radius (scaledMap f g hg hdom x) = radius (f x) / g x := by
  apply le_antisymm
  · apply Finset.sup'_le
    intro i _
    rw [scaledMap_centered,abs_div,abs_of_pos (hg x)]
    exact div_le_div_of_nonneg_right (coordinate_le_radius (f x) i) (le_of_lt (hg x))
  · obtain ⟨i,hi⟩ := radius_attained (f x)
    have h := coordinate_le_radius (scaledMap f g hg hdom x) i
    rw [scaledMap_centered,abs_div,abs_of_pos (hg x),← hi] at h
    exact h

def collarDenominator (n : ℕ) (ε : ℝ) : C(Cube (n+1),ℝ) :=
  ⟨fun x => max (1-2*ε) (radius x), continuous_const.max (radius_continuous n)⟩

theorem collarDenominator_pos (n : ℕ) (ε : ℝ) (hε : ε < 1/2) (x : Cube (n+1)) :
    0 < collarDenominator n ε x := by
  change 0 < max (1-2*ε) (radius x)
  exact (show 0 < 1-2*ε by linarith).trans_le (le_max_left _ _)

def collarRadial (n : ℕ) (ε : ℝ) (hε : ε < 1/2) : C(Cube (n+1),Cube (n+1)) :=
  scaledMap (ContinuousMap.id _) (collarDenominator n ε) (collarDenominator_pos n ε hε)
    (fun x => le_max_right _ _)

theorem collarRadial_centered (n : ℕ) (ε : ℝ) (hε : ε < 1/2) (x : Cube (n+1)) (i : Fin (n+1)) :
    centered (collarRadial n ε hε x i) = centered (x i) / collarDenominator n ε x :=
  scaledMap_centered _ _ _ _ x i

theorem collarRadial_radius (n : ℕ) (ε : ℝ) (hε : ε < 1/2) (x : Cube (n+1)) :
    radius (collarRadial n ε hε x) = radius x / collarDenominator n ε x :=
  scaledMap_radius _ _ _ _ x

theorem collarRadial_fixes_boundary (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (x : Cube (n+1)) (hx : x ∈ cubeBoundary (n+1)) : collarRadial n ε hε x = x := by
  have hr := (radius_eq_one_iff_boundary x).mpr hx
  have hg : collarDenominator n ε x = 1 := by
    change max (1-2*ε) (radius x) = 1
    rw [hr,max_eq_right (by linarith)]
  funext i
  apply centered_injective
  rw [collarRadial_centered,hg,div_one]

theorem collarRadial_maps_collar (n : ℕ) (ε : ℝ) (hε : ε < 1/2)
    (x : Cube (n+1)) (hx : x ∈ collarUnion (n+1) ε) :
    collarRadial n ε hε x ∈ cubeBoundary (n+1) := by
  have hr := (collarUnion_iff_radius ε x).mp hx
  have hg : collarDenominator n ε x = radius x := by
    change max (1-2*ε) (radius x) = radius x
    exact max_eq_right (le_of_lt hr)
  apply (radius_eq_one_iff_boundary _).mp
  rw [collarRadial_radius,hg,div_self (ne_of_gt ((show 0 < 1-2*ε by linarith).trans hr))]

def boundaryToCollarPair (n : ℕ) (ε : ℝ) (hp : 0 < ε) :
    PairMap (cubeTop (n+1)) (cubeBoundary (n+1)) (cubeTop (n+1)) (collarUnion (n+1) ε) :=
  ⟨𝟙 _,boundary_subset_collar n ε hp⟩

def collarToBoundaryPair (n : ℕ) (ε : ℝ) (hε : ε < 1/2) :
    PairMap (cubeTop (n+1)) (collarUnion (n+1) ε) (cubeTop (n+1)) (cubeBoundary (n+1)) :=
  ⟨TopCat.ofHom (collarRadial n ε hε),fun x hx => collarRadial_maps_collar n ε hε x hx⟩

#print axioms centered_continuous
#print axioms centered_bound
#print axioms centered_injective
#print axioms signedPoint_centered
#print axioms signedPoint_continuous
#print axioms coordinate_le_radius
#print axioms radius_attained
#print axioms radius_continuous
#print axioms radius_eq_one_iff_boundary
#print axioms collarUnion_iff_radius
#print axioms boundary_subset_collar
#print axioms scaledMap
#print axioms scaledMap_radius
#print axioms collarRadial_fixes_boundary
#print axioms collarRadial_maps_collar
#print axioms boundaryToCollarPair
#print axioms collarToBoundaryPair
end
end WST.Hodge.CubeRadialPair
