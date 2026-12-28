import HodgeCubeMoveCenter

/-! Continuous boundary-preserving motion of the cube center to any actual
interior point. This supplies a genuine pair-homotopy geometric input. -/
namespace WST.Hodge.CubeMoveCenter
open CategoryTheory Convexity
open WST.Hodge.AffineSimplex WST.Hodge.IntervalPrism
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeSimplexGeometry
open WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
noncomputable section

theorem moveParam_bound {d : ℕ} (a : RealCoordinates d)
    (ha : ∀ i, |a i| < 1) (t : Δ 1) (i : Fin d) :
    |t.weights 1 * a i| < 1 := by
  rw [abs_mul,abs_of_nonneg (t.weights_nonneg 1)]
  have ht : t.weights 1 ≤ 1 := by
    linarith [t.weights_nonneg 0,t.total_fin_two]
  have hh := mul_le_mul_of_nonneg_right ht (abs_nonneg (a i))
  rw [one_mul] at hh
  exact hh.trans_lt (ha i)

def realMoveHomotopy {d : ℕ} (a : RealCoordinates d)
    (ha : ∀ i, |a i| < 1) : C(Δ 1 × realCube d,realCube d) where
  toFun p := moveRealCube (fun i => p.1.weights 1 * a i)
    (moveParam_bound a ha p.1) p.2
  continuous_toFun := by
    apply Continuous.subtype_mk
    refine continuous_pi fun i => ?_
    have ht : Continuous (fun p : Δ 1 × realCube d => p.1.weights 1) := by fun_prop
    have hx : Continuous (fun p : Δ 1 × realCube d => p.2.val i) :=
      (continuous_apply i).comp (continuous_subtype_val.comp continuous_snd)
    have hs := ht.mul (continuous_const : Continuous (fun _ : Δ 1 × realCube d => a i))
    change Continuous (fun p : Δ 1 × realCube d =>
      moveCoordinate (p.1.weights 1 * a i) (p.2.val i))
    unfold moveCoordinate
    exact (hx.add hs).div (continuous_const.add (hs.mul hx)) (fun p =>
      ne_of_gt (moveDenominator_pos _ _ (moveParam_bound a ha p.1 i) (p.2.property i)))

theorem realMoveHomotopy_bottom {d : ℕ} (a : RealCoordinates d)
    (ha : ∀ i, |a i| < 1) (x : realCube d) : realMoveHomotopy a ha (v0,x) = x := by
  apply Subtype.ext
  funext i
  change moveCoordinate (v0.weights 1 * a i) (x.val i) = x.val i
  simp [v0,moveCoordinate]

theorem realMoveHomotopy_top {d : ℕ} (a : RealCoordinates d)
    (ha : ∀ i, |a i| < 1) (x : realCube d) :
    realMoveHomotopy a ha (v1,x) = moveRealCube a ha x := by
  apply Subtype.ext
  funext i
  change moveCoordinate (v1.weights 1 * a i) (x.val i) = moveCoordinate (a i) (x.val i)
  simp [v1]

theorem realMoveHomotopy_boundary (n : ℕ) (a : RealCoordinates (n+1))
    (ha : ∀ i, |a i| < 1) (t : Δ 1) (x : realCube (n+1))
    (hx : x.val ∈ realSupSphere n) : (realMoveHomotopy a ha (t,x)).val ∈ realSupSphere n := by
  obtain ⟨i,hi⟩ := realSupRadius_attained x.val
  have hr : |x.val i| = 1 := hi.symm.trans hx
  have he := moveRealCube_boundary_coordinate (fun i => t.weights 1 * a i)
    (moveParam_bound a ha t) x i hr
  apply le_antisymm
  · exact (realCube_iff_radius _).mp (realMoveHomotopy a ha (t,x)).property
  · have hle := realCoord_le_radius (realMoveHomotopy a ha (t,x)).val i
    have he' : (realMoveHomotopy a ha (t,x)).val i = x.val i := he
    rw [he',hr] at hle
    exact hle

def cubeMoveHomeomorph {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1) :
    Cube d ≃ₜ Cube d :=
  (cubeRealHomeomorph d).trans ((realCubeMoveHomeomorph a ha).trans (cubeRealHomeomorph d).symm)

def cubeMoveHomotopy {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1) :
    C(Δ 1 × Cube d,Cube d) where
  toFun p := realToCube d (realMoveHomotopy a ha (p.1, cubeToReal d p.2))
  continuous_toFun := by
    apply (realToCube d).continuous.comp
    exact (realMoveHomotopy a ha).continuous.comp
      (continuous_fst.prodMk ((cubeToReal d).continuous.comp continuous_snd))

theorem cubeMoveHomotopy_bottom {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1)
    (x : Cube d) : cubeMoveHomotopy a ha (v0,x) = x := by
  change realToCube d (realMoveHomotopy a ha (v0,cubeToReal d x)) = x
  rw [realMoveHomotopy_bottom,cubeReal_left_inverse]

theorem cubeMoveHomotopy_top {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1)
    (x : Cube d) : cubeMoveHomotopy a ha (v1,x) = cubeMoveHomeomorph a ha x := by
  change realToCube d (realMoveHomotopy a ha (v1,cubeToReal d x)) =
    realToCube d (moveRealCube a ha (cubeToReal d x))
  rw [realMoveHomotopy_top]

theorem cubeMoveHomotopy_boundary (n : ℕ) (a : RealCoordinates (n+1))
    (ha : ∀ i, |a i| < 1) (t : Δ 1) (x : Cube (n+1))
    (hx : x ∈ cubeBoundary (n+1)) : cubeMoveHomotopy a ha (t,x) ∈ cubeBoundary (n+1) := by
  apply (cubeBoundary_iff_supSphere _).mpr
  have he : centeredCoordinates (n+1) (cubeMoveHomotopy a ha (t,x)) =
      (realMoveHomotopy a ha (t,cubeToReal (n+1) x)).val := by
    funext i
    exact realToCube_centered (n+1) _ i
  rw [he]
  exact realMoveHomotopy_boundary n a ha t _ ((cubeBoundary_iff_supSphere x).mp hx)

theorem cubeMove_center (n : ℕ) (a : RealCoordinates (n+1))
    (ha : ∀ i, |a i| < 1) :
    cubeMoveHomeomorph a ha (centerCube n) = realToCube (n+1) ⟨a,fun i => le_of_lt (ha i)⟩ := by
  change realToCube (n+1) (realCubeMoveHomeomorph a ha (cubeToReal (n+1) (centerCube n))) = _
  have he : cubeToReal (n+1) (centerCube n) = (⟨0,fun i => by simp⟩ : realCube (n+1)) := by
    apply Subtype.ext
    exact centeredCoordinates_center n
  rw [he,realCubeMove_center]

#print axioms moveParam_bound
#print axioms realMoveHomotopy
#print axioms realMoveHomotopy_bottom
#print axioms realMoveHomotopy_top
#print axioms realMoveHomotopy_boundary
#print axioms cubeMoveHomeomorph
#print axioms cubeMoveHomotopy
#print axioms cubeMoveHomotopy_bottom
#print axioms cubeMoveHomotopy_top
#print axioms cubeMoveHomotopy_boundary
#print axioms cubeMove_center
end
end WST.Hodge.CubeMoveCenter