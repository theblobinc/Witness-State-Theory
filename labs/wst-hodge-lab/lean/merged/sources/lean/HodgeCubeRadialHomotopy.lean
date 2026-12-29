import HodgeCubeRadialPair

/-! Actual straight radial homotopies in the cubical boundary/collar
model, and the separate punctured cubical subspace deformation to its
boundary. Time is the actual standard real interval. Radius is
nondecreasing along the homotopies. The collar homotopy fixes boundary
and preserves the collar; the puncture homotopy never passes through
the center. No singular homotopy-invariance or relative isomorphism
is asserted here. -/

namespace WST.Hodge.CubeRadialHomotopy
open CategoryTheory Convexity
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.IntervalBoundary WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeRadialPair
noncomputable section

def blendFactor (t : Δ 1) (r : ℝ) : ℝ := t.weights 0 + t.weights 1 / r

theorem blendFactor_nonneg (t : Δ 1) (r : ℝ) (hr : 0 < r) : 0 ≤ blendFactor t r :=
  add_nonneg (t.weights_nonneg 0) (div_nonneg (t.weights_nonneg 1) (le_of_lt hr))

theorem blendFactor_ge_one (t : Δ 1) (r : ℝ) (hr : 0 < r) (hr1 : r ≤ 1) :
    1 ≤ blendFactor t r := by
  have h : t.weights 1 ≤ t.weights 1 / r := by
    apply (le_div_iff₀ hr).mpr
    calc
      _ ≤ t.weights 1 * 1 := mul_le_mul_of_nonneg_left hr1 (t.weights_nonneg 1)
      _ = _ := mul_one _
  unfold blendFactor
  linarith [t.total_fin_two]

def scaledStraight {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) :
    C(Δ 1 × X,Cube (n+1)) where
  toFun p i := iConvexComb p.1 (two (f p.2 i) (scaledMap f g hg hdom p.2 i))
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous_iff]
    unfold Function.comp
    refine continuous_pi fun j => ?_
    simp only [affine_coord,two]
    fun_prop

theorem scaledStraight_bottom {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) (x : X) :
    scaledStraight f g hg hdom (v0,x) = f x := by
  funext i
  change iConvexComb v0 (two (f x i) (scaledMap f g hg hdom x i)) = f x i
  simp [v0,two]

theorem scaledStraight_top {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) (x : X) :
    scaledStraight f g hg hdom (v1,x) = scaledMap f g hg hdom x := by
  funext i
  change iConvexComb v1 (two (f x i) (scaledMap f g hg hdom x i)) = _
  simp [v1,two]

theorem scaledStraight_fixes {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) (t : Δ 1) (x : X)
    (h : scaledMap f g hg hdom x = f x) :
    scaledStraight f g hg hdom (t,x) = f x := by
  funext i
  change iConvexComb t (two (f x i) (scaledMap f g hg hdom x i)) = f x i
  rw [h,two_same]
  exact iConvexComb_const t _

theorem scaledStraight_centered_convex {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) (t : Δ 1) (x : X) (i : Fin (n+1)) :
    centered (scaledStraight f g hg hdom (t,x) i) =
      t.weights 0 * centered (f x i) + t.weights 1 * centered (scaledMap f g hg hdom x i) := by
  unfold centered
  change 2 * (iConvexComb t (two (f x i) (scaledMap f g hg hdom x i))).weights 1 -1 = _
  rw [affine_coord,Fin.sum_univ_two]
  change 2 * (t.weights 0 * (f x i).weights 1 + t.weights 1 * (scaledMap f g hg hdom x i).weights 1) - 1 = _
  nlinarith [t.total_fin_two]

theorem scaledStraight_centered {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) (t : Δ 1) (x : X) (i : Fin (n+1)) :
    centered (scaledStraight f g hg hdom (t,x) i) =
      blendFactor t (g x) * centered (f x i) := by
  rw [scaledStraight_centered_convex,scaledMap_centered,blendFactor]
  ring

theorem scaledStraight_radius {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) (t : Δ 1) (x : X) :
    radius (scaledStraight f g hg hdom (t,x)) =
      blendFactor t (g x) * radius (f x) := by
  have hc := blendFactor_nonneg t (g x) (hg x)
  apply le_antisymm
  · apply Finset.sup'_le
    intro i _
    rw [scaledStraight_centered,abs_mul,abs_of_nonneg hc]
    exact mul_le_mul_of_nonneg_left (coordinate_le_radius (f x) i) hc
  · obtain ⟨i,hi⟩ := radius_attained (f x)
    have h := coordinate_le_radius (scaledStraight f g hg hdom (t,x)) i
    rw [scaledStraight_centered,abs_mul,abs_of_nonneg hc,← hi] at h
    exact h

theorem scaledStraight_radius_monotone {X : Type*} [TopologicalSpace X] {n : ℕ}
    (f : C(X,Cube (n+1))) (g : C(X,ℝ))
    (hg : ∀ x, 0 < g x) (hdom : ∀ x, radius (f x) ≤ g x) (t : Δ 1) (x : X)
    (h1 : g x ≤ 1) :
    radius (f x) ≤ radius (scaledStraight f g hg hdom (t,x)) := by
  rw [scaledStraight_radius]
  simpa using mul_le_mul_of_nonneg_right (blendFactor_ge_one t (g x) (hg x) h1)
    (radius_nonneg (f x))

def collarStraight (n : ℕ) (ε : ℝ) (hε : ε < 1/2) :
    C(Δ 1 × Cube (n+1),Cube (n+1)) :=
  scaledStraight (ContinuousMap.id _) (collarDenominator n ε) (collarDenominator_pos n ε hε)
    (fun _x => le_max_right _ _)

theorem collarStraight_bottom (n : ℕ) (ε : ℝ) (hε : ε < 1/2) (x : Cube (n+1)) :
    collarStraight n ε hε (v0,x) = x :=
  scaledStraight_bottom _ _ _ _ x

theorem collarStraight_top (n : ℕ) (ε : ℝ) (hε : ε < 1/2) (x : Cube (n+1)) :
    collarStraight n ε hε (v1,x) = collarRadial n ε hε x :=
  scaledStraight_top _ _ _ _ x

theorem collarStraight_fixes_boundary (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (t : Δ 1) (x : Cube (n+1)) (hx : x ∈ cubeBoundary (n+1)) :
    collarStraight n ε hε (t,x) = x :=
  scaledStraight_fixes _ _ _ _ t x (collarRadial_fixes_boundary n ε hp hε x hx)

theorem collarStraight_preserves_collar (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (t : Δ 1) (x : Cube (n+1)) (hx : x ∈ collarUnion (n+1) ε) :
    collarStraight n ε hε (t,x) ∈ collarUnion (n+1) ε := by
  apply (collarUnion_iff_radius ε _).mpr
  have hr := (collarUnion_iff_radius ε x).mp hx
  have hg : collarDenominator n ε x ≤ 1 := by
    change max (1-2*ε) (radius x) ≤ 1
    exact max_le (by linarith) (radius_le_one x)
  have hm : radius x ≤ radius (collarStraight n ε hε (t,x)) :=
    scaledStraight_radius_monotone (ContinuousMap.id _) (collarDenominator n ε)
      (collarDenominator_pos n ε hε) (fun x => le_max_right _ _) t x hg
  exact hr.trans_le hm

-- The true punctured cube (remove the actual centered point).
def centerCube (n : ℕ) : Cube (n+1) :=
  fun _ => signedPoint ⟨0,by constructor <;> norm_num⟩

theorem centered_centerCube (n : ℕ) (i : Fin (n+1)) :
    centered (centerCube n i) = 0 :=
  signedPoint_centered _

theorem radius_eq_zero_iff_center {n : ℕ} (x : Cube (n+1)) :
    radius x = 0 ↔ x = centerCube n := by
  constructor
  · intro hr
    funext i
    apply centered_injective
    rw [centered_centerCube]
    have h := coordinate_le_radius x i
    rw [hr] at h
    exact abs_eq_zero.mp (le_antisymm h (abs_nonneg _))
  · intro h
    subst x
    apply le_antisymm
    · apply Finset.sup'_le
      intro i _
      rw [centered_centerCube,abs_zero]
    · exact radius_nonneg _

def puncturedSet (n : ℕ) : Set (cubeTop (n+1)) := {x | 0 < radius x}

theorem punctured_eq_compl_center (n : ℕ) :
    puncturedSet n = ({centerCube n} : Set (cubeTop (n+1)))ᶜ := by
  ext x
  change (0 < radius x) ↔ x ≠ centerCube n
  constructor
  · intro hr h
    exact (ne_of_gt hr) ((radius_eq_zero_iff_center x).mpr h)
  · intro hx
    exact lt_of_le_of_ne (radius_nonneg x) (fun h => hx ((radius_eq_zero_iff_center x).mp h.symm))

def puncturedInclusion (n : ℕ) : C(puncturedSet n,Cube (n+1)) :=
  ⟨Subtype.val,continuous_subtype_val⟩

def puncturedDenominator (n : ℕ) : C(puncturedSet n,ℝ) :=
  ⟨fun x => radius x.val,(radius_continuous n).comp continuous_subtype_val⟩

def puncturedRadialBase (n : ℕ) : C(puncturedSet n,Cube (n+1)) :=
  scaledMap (puncturedInclusion n) (puncturedDenominator n) (fun x => x.property) (fun _ => le_rfl)

theorem puncturedRadial_radius (n : ℕ) (x : puncturedSet n) :
    radius (puncturedRadialBase n x) = 1 := by
  have h := scaledMap_radius (puncturedInclusion n) (puncturedDenominator n)
    (fun x => x.property) (fun _ => le_rfl) x
  change radius (puncturedRadialBase n x) = radius x.val / radius x.val at h
  rw [h,div_self (ne_of_gt x.property)]

def puncturedRadialToBoundary (n : ℕ) : C(puncturedSet n,cubeBoundary (n+1)) :=
  ⟨fun x => ⟨puncturedRadialBase n x,(radius_eq_one_iff_boundary _).mp (puncturedRadial_radius n x)⟩,
    (puncturedRadialBase n).continuous.subtype_mk _⟩

def boundaryIntoPuncture (n : ℕ) : C(cubeBoundary (n+1),puncturedSet n) :=
  ⟨fun x => ⟨x.val,by
    change 0 < radius x.val
    rw [(radius_eq_one_iff_boundary x.val).mpr x.property]
    norm_num⟩,continuous_subtype_val.subtype_mk _⟩

theorem puncturedRadial_centered (n : ℕ) (x : puncturedSet n) (i : Fin (n+1)) :
    centered (puncturedRadialBase n x i) = centered (x.val i) / radius x.val :=
  scaledMap_centered (puncturedInclusion n) (puncturedDenominator n) (fun y => y.property) (fun _ => le_rfl) x i

theorem puncturedRadial_retract (n : ℕ) (x : cubeBoundary (n+1)) :
    puncturedRadialToBoundary n (boundaryIntoPuncture n x) = x := by
  apply Subtype.ext
  change puncturedRadialBase n (boundaryIntoPuncture n x) = x.val
  funext i
  apply centered_injective
  rw [puncturedRadial_centered]
  change centered (x.val i) / radius x.val = centered (x.val i)
  rw [(radius_eq_one_iff_boundary x.val).mpr x.property,div_one]

def puncturedStraightBase (n : ℕ) : C(Δ 1 × puncturedSet n,Cube (n+1)) :=
  scaledStraight (puncturedInclusion n) (puncturedDenominator n) (fun x => x.property) (fun _ => le_rfl)

theorem puncturedStraight_radius_ge (n : ℕ) (t : Δ 1) (x : puncturedSet n) :
    radius x.val ≤ radius (puncturedStraightBase n (t,x)) :=
  scaledStraight_radius_monotone (puncturedInclusion n) (puncturedDenominator n)
    (fun x => x.property) (fun _ => le_rfl) t x (radius_le_one x.val)

def puncturedStraight (n : ℕ) : C(Δ 1 × puncturedSet n,puncturedSet n) :=
  ⟨fun p => ⟨puncturedStraightBase n p,p.2.property.trans_le (puncturedStraight_radius_ge n p.1 p.2)⟩,
    (puncturedStraightBase n).continuous.subtype_mk _⟩

theorem puncturedStraight_bottom (n : ℕ) (x : puncturedSet n) :
    puncturedStraight n (v0,x) = x := by
  apply Subtype.ext
  exact scaledStraight_bottom (puncturedInclusion n) (puncturedDenominator n)
    (fun x => x.property) (fun _ => le_rfl) x

theorem puncturedStraight_top (n : ℕ) (x : puncturedSet n) :
    puncturedStraight n (v1,x) = boundaryIntoPuncture n (puncturedRadialToBoundary n x) := by
  apply Subtype.ext
  exact scaledStraight_top (puncturedInclusion n) (puncturedDenominator n)
    (fun x => x.property) (fun _ => le_rfl) x

theorem puncturedStraight_fixes_boundary (n : ℕ) (t : Δ 1) (x : cubeBoundary (n+1)) :
    puncturedStraight n (t,boundaryIntoPuncture n x) = boundaryIntoPuncture n x := by
  apply Subtype.ext
  have h : puncturedRadialBase n (boundaryIntoPuncture n x) = x.val :=
    congrArg Subtype.val (puncturedRadial_retract n x)
  exact scaledStraight_fixes (puncturedInclusion n) (puncturedDenominator n)
    (fun x => x.property) (fun _ => le_rfl) t (boundaryIntoPuncture n x) h

#print axioms blendFactor_ge_one
#print axioms scaledStraight
#print axioms scaledStraight_bottom
#print axioms scaledStraight_top
#print axioms scaledStraight_fixes
#print axioms scaledStraight_centered
#print axioms scaledStraight_radius
#print axioms scaledStraight_radius_monotone
#print axioms collarStraight_bottom
#print axioms collarStraight_top
#print axioms collarStraight_fixes_boundary
#print axioms collarStraight_preserves_collar
#print axioms radius_eq_zero_iff_center
#print axioms punctured_eq_compl_center
#print axioms puncturedRadialToBoundary
#print axioms puncturedRadial_retract
#print axioms puncturedStraight_radius_ge
#print axioms puncturedStraight
#print axioms puncturedStraight_bottom
#print axioms puncturedStraight_top
#print axioms puncturedStraight_fixes_boundary
end
end WST.Hodge.CubeRadialHomotopy
