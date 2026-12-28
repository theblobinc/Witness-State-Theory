import HodgeSphereOpenCover

/-! Actual topological contraction of each stereographic member of the
sphere cover and a separate actual deformation of their intersection
to the unit sphere in one lower dimension. These are continuous maps
and homotopies with real standard interval time; no Mayer–Vietoris
homology sequence or rank-one generator result follows here alone. -/

namespace WST.Hodge.SphereCoverDeformation
open CategoryTheory Convexity
open WST.Hodge.AffineSimplex WST.Hodge.IntervalPrism WST.Hodge.CubeRealCoordinates
open WST.Hodge.CubeEuclideanSphere WST.Hodge.CubeRadialHomotopy WST.Hodge.SphereOpenCover
noncomputable section

-- Contract any space homeomorphic to finite-dimensional real coordinates.
def chartContract {X : Type*} [TopologicalSpace X] {d : ℕ}
    (h : X ≃ₜ RealCoordinates d) : C(Δ 1 × X,X) where
  toFun p := h.symm (fun i => p.1.weights 0 * h p.2 i)
  continuous_toFun := by
    apply h.continuous_invFun.comp
    refine continuous_pi fun i => ?_
    have ht : Continuous (fun p : Δ 1 × X => p.1.weights 0) := by fun_prop
    exact ht.mul ((continuous_apply i).comp (h.continuous_toFun.comp continuous_snd))

theorem chartContract_bottom {X : Type*} [TopologicalSpace X] {d : ℕ}
    (h : X ≃ₜ RealCoordinates d) (x : X) : chartContract h (v0,x) = x := by
  change h.symm (fun i => v0.weights 0 * h x i) = x
  have he : (fun i => v0.weights 0 * h x i) = h x := by
    funext i
    simp [v0]
  rw [he,h.symm_apply_apply]

theorem chartContract_top {X : Type*} [TopologicalSpace X] {d : ℕ}
    (h : X ≃ₜ RealCoordinates d) (x : X) : chartContract h (v1,x) = h.symm 0 := by
  change h.symm (fun i => v1.weights 0 * h x i) = h.symm 0
  congr 1
  funext i
  simp [v1]

def upperContract (n : ℕ) : C(Δ 1 × upper n,upper n) := chartContract (upperHomeomorph n)
def lowerContract (n : ℕ) : C(Δ 1 × lower n,lower n) := chartContract (lowerHomeomorph n)

theorem upperContract_bottom (n : ℕ) (x : upper n) : upperContract n (v0,x) = x :=
  chartContract_bottom (upperHomeomorph n) x

theorem upperContract_top (n : ℕ) (x : upper n) :
    upperContract n (v1,x) = (upperHomeomorph n).symm 0 := chartContract_top (upperHomeomorph n) x

theorem lowerContract_bottom (n : ℕ) (x : lower n) : lowerContract n (v0,x) = x :=
  chartContract_bottom (lowerHomeomorph n) x

theorem lowerContract_top (n : ℕ) (x : lower n) :
    lowerContract n (v1,x) = (lowerHomeomorph n).symm 0 := chartContract_top (lowerHomeomorph n) x

theorem puncturedRadius_pos (n : ℕ) (x : puncturedReal (n+1)) :
    0 < euclideanRadius x.val :=
  Real.sqrt_pos.mpr ((sqSum_pos_iff_group_nonzero x.val).mpr x.property)

def puncturedNormalizeBase (n : ℕ) : C(puncturedReal (n+1),RealCoordinates (n+1)) :=
  continuousDivide ⟨Subtype.val,continuous_subtype_val⟩
    ⟨fun x => euclideanRadius x.val,(euclideanRadius_continuous (n+1)).comp continuous_subtype_val⟩
    (fun x => puncturedRadius_pos n x)

theorem puncturedNormalize_unit (n : ℕ) (x : puncturedReal (n+1)) :
    sqSum (puncturedNormalizeBase n x) = 1 := by
  change sqSum (fun i => x.val i / euclideanRadius x.val) = 1
  rw [sqSum_div,euclideanRadius_sq,div_self]
  exact ne_of_gt ((sqSum_pos_iff_group_nonzero x.val).mpr x.property)

def puncturedNormalize (n : ℕ) : C(puncturedReal (n+1),euclideanSphere n) :=
  ⟨fun x => ⟨puncturedNormalizeBase n x,puncturedNormalize_unit n x⟩,
    (puncturedNormalizeBase n).continuous.subtype_mk _⟩

def sphereIntoPunctured (n : ℕ) : C(euclideanSphere n,puncturedReal (n+1)) :=
  ⟨fun x => ⟨x.val,(sqSum_pos_iff_group_nonzero x.val).mp
    (by have h : sqSum x.val = 1 := x.property; rw [h]; norm_num)⟩,
    continuous_subtype_val.subtype_mk _⟩

theorem puncturedNormalize_retract (n : ℕ) (x : euclideanSphere n) :
    puncturedNormalize n (sphereIntoPunctured n x) = x := by
  apply Subtype.ext
  funext i
  change x.val i / euclideanRadius x.val = x.val i
  rw [euclideanRadius_eq_one,div_one]

theorem blendFactor_pos (t : Δ 1) (r : ℝ) (hr : 0 < r) : 0 < blendFactor t r := by
  by_cases h : t.weights 1 = 0
  · have h0 := t.total_fin_two
    rw [h,add_zero] at h0
    rw [blendFactor,h0,h,zero_div,add_zero]
    norm_num
  · have h1 : 0 < t.weights 1 := lt_of_le_of_ne (t.weights_nonneg 1) (Ne.symm h)
    exact add_pos_of_nonneg_of_pos (t.weights_nonneg 0) (div_pos h1 hr)

def puncturedRealStraightBase (n : ℕ) :
    C(Δ 1 × puncturedReal (n+1),RealCoordinates (n+1)) where
  toFun p i := blendFactor p.1 (euclideanRadius p.2.val) * p.2.val i
  continuous_toFun := by
    have h0 : Continuous (fun p : Δ 1 × puncturedReal (n+1) => p.1.weights 0) := by fun_prop
    have h1 : Continuous (fun p : Δ 1 × puncturedReal (n+1) => p.1.weights 1) := by fun_prop
    have hg : Continuous (fun p : Δ 1 × puncturedReal (n+1) => euclideanRadius p.2.val) :=
      (euclideanRadius_continuous (n+1)).comp (continuous_subtype_val.comp continuous_snd)
    have hb : Continuous (fun p : Δ 1 × puncturedReal (n+1) => blendFactor p.1 (euclideanRadius p.2.val)) :=
      h0.add (h1.div hg (fun p => ne_of_gt (puncturedRadius_pos n p.2)))
    exact continuous_pi fun i => hb.mul ((continuous_apply i).comp (continuous_subtype_val.comp continuous_snd))

theorem puncturedRealStraight_nonzero (n : ℕ) (p : Δ 1 × puncturedReal (n+1)) :
    puncturedRealStraightBase n p ≠ 0 := by
  intro h
  apply p.2.property
  funext i
  have hi := congrFun h i
  change blendFactor p.1 (euclideanRadius p.2.val) * p.2.val i = 0 at hi
  exact (mul_eq_zero.mp hi).resolve_left (ne_of_gt (blendFactor_pos p.1 _ (puncturedRadius_pos n p.2)))

def puncturedRealStraight (n : ℕ) : C(Δ 1 × puncturedReal (n+1),puncturedReal (n+1)) :=
  ⟨fun p => ⟨puncturedRealStraightBase n p,puncturedRealStraight_nonzero n p⟩,
    (puncturedRealStraightBase n).continuous.subtype_mk _⟩

theorem puncturedRealStraight_bottom (n : ℕ) (x : puncturedReal (n+1)) :
    puncturedRealStraight n (v0,x) = x := by
  apply Subtype.ext
  funext i
  change blendFactor v0 (euclideanRadius x.val) * x.val i = x.val i
  simp [blendFactor,v0]

theorem puncturedRealStraight_top (n : ℕ) (x : puncturedReal (n+1)) :
    puncturedRealStraight n (v1,x) = sphereIntoPunctured n (puncturedNormalize n x) := by
  apply Subtype.ext
  funext i
  change blendFactor v1 (euclideanRadius x.val) * x.val i = x.val i / euclideanRadius x.val
  simp [blendFactor,v1,div_eq_mul_inv,mul_comm]

theorem puncturedRealStraight_fixes_sphere (n : ℕ) (t : Δ 1) (x : euclideanSphere n) :
    puncturedRealStraight n (t,sphereIntoPunctured n x) = sphereIntoPunctured n x := by
  apply Subtype.ext
  funext i
  change blendFactor t (euclideanRadius x.val) * x.val i = x.val i
  rw [euclideanRadius_eq_one]
  simp [blendFactor,t.total_fin_two]

-- Transfer the ordinary punctured-coordinate deformation along the
-- actual overlap homeomorphism. The lower-dimensional sphere is an
-- actual subspace image of the overlap with two actual maps.
def overlapToSphere (n : ℕ) : C(overlap n,euclideanSphere n) :=
  (puncturedNormalize n).comp (overlapToPuncture n)

def sphereToOverlap (n : ℕ) : C(euclideanSphere n,overlap n) :=
  (punctureToOverlap n).comp (sphereIntoPunctured n)

theorem overlapSphere_retract (n : ℕ) (x : euclideanSphere n) :
    overlapToSphere n (sphereToOverlap n x) = x := by
  change puncturedNormalize n (overlapToPuncture n (punctureToOverlap n (sphereIntoPunctured n x))) = x
  rw [overlapPuncture_right_inverse,puncturedNormalize_retract]

def overlapStraight (n : ℕ) : C(Δ 1 × overlap n,overlap n) :=
  (punctureToOverlap n).comp ((puncturedRealStraight n).comp
    ⟨fun p => (p.1,overlapToPuncture n p.2),
      continuous_fst.prodMk ((overlapToPuncture n).continuous.comp continuous_snd)⟩)

theorem overlapStraight_bottom (n : ℕ) (x : overlap n) :
    overlapStraight n (v0,x) = x := by
  change punctureToOverlap n (puncturedRealStraight n (v0,overlapToPuncture n x)) = x
  rw [puncturedRealStraight_bottom,overlapPuncture_left_inverse]

theorem overlapStraight_top (n : ℕ) (x : overlap n) :
    overlapStraight n (v1,x) = sphereToOverlap n (overlapToSphere n x) := by
  change punctureToOverlap n (puncturedRealStraight n (v1,overlapToPuncture n x)) = _
  rw [puncturedRealStraight_top]
  rfl

theorem overlapStraight_fixes_sphere_image (n : ℕ) (t : Δ 1) (x : euclideanSphere n) :
    overlapStraight n (t,sphereToOverlap n x) = sphereToOverlap n x := by
  change punctureToOverlap n (puncturedRealStraight n
    (t,overlapToPuncture n (punctureToOverlap n (sphereIntoPunctured n x)))) = _
  rw [overlapPuncture_right_inverse,puncturedRealStraight_fixes_sphere]
  rfl

#print axioms chartContract
#print axioms chartContract_bottom
#print axioms chartContract_top
#print axioms upperContract_bottom
#print axioms upperContract_top
#print axioms lowerContract_bottom
#print axioms lowerContract_top
#print axioms puncturedNormalize_unit
#print axioms puncturedNormalize_retract
#print axioms blendFactor_pos
#print axioms puncturedRealStraight_nonzero
#print axioms puncturedRealStraight
#print axioms puncturedRealStraight_bottom
#print axioms puncturedRealStraight_top
#print axioms puncturedRealStraight_fixes_sphere
#print axioms overlapSphere_retract
#print axioms overlapStraight
#print axioms overlapStraight_bottom
#print axioms overlapStraight_top
#print axioms overlapStraight_fixes_sphere_image
end
end WST.Hodge.SphereCoverDeformation
