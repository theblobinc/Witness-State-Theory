import HodgeNormalCubeCoordinates

/-! Literal radial clipping of the actual open normal ball onto the genuine
closed real cube. The denominator is positive even at the centre.
The two maps preserve punctures and are strictly inverse in the cube direction. -/
namespace WST.Hodge.NormalCubeRetraction
open Set Metric CategoryTheory Convexity
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.NormalCubeCoordinates
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
noncomputable section

def denom (e : ℝ) (z : Normal) : ℝ :=
  max (e/4) (Finset.univ.sup' Finset.univ_nonempty (fun i : Fin 4 => |coord z i|))

theorem denom_pos (e : ℝ) (he : 0 < e) (z : Normal) : 0 < denom e z :=
  lt_of_lt_of_le (by linarith : 0 < e/4) (le_max_left _ _)

theorem coord_abs_le_denom (e : ℝ) (z : Normal) (i : Fin 4) :
    |coord z i| ≤ denom e z := by
  exact (Finset.le_sup' (fun i : Fin 4 => |coord z i|) (Finset.mem_univ i)).trans (le_max_right _ _)

theorem denom_continuous (e : ℝ) : Continuous (denom e) := by
  unfold denom
  have hc (i : Fin 4) : Continuous (fun z => coord z i) :=
    (continuous_apply i).comp coord_continuous
  exact continuous_const.max (Continuous.finset_sup'_apply Finset.univ_nonempty (fun i _ => (hc i).abs))

def signedClip (e : ℝ) (he : 0 < e) (z : Normal) (i : Fin 4) : SignedInterval :=
  ⟨coord z i / denom e z, abs_le.mp (by
    rw [abs_div,abs_of_pos (denom_pos e he z)]
    exact (div_le_one (denom_pos e he z)).2 (coord_abs_le_denom e z i))⟩

def ballToCube (e : ℝ) (he : 0 < e) (z : NormalBall e) : Cube 4 :=
  fun i => signedPoint (signedClip e he z.val i)

theorem ballToCube_centered (e : ℝ) (he : 0 < e) (z : NormalBall e) (i : Fin 4) :
    centered (ballToCube e he z i) = coord z.val i / denom e z.val :=
  signedPoint_centered _

theorem ballToCube_continuous (e : ℝ) (he : 0 < e) : Continuous (ballToCube e he) := by
  apply continuous_pi
  intro i
  apply signedPoint_continuous.comp
  apply Continuous.subtype_mk
  exact (((continuous_apply i).comp coord_continuous).comp continuous_subtype_val).div
    ((denom_continuous e).comp continuous_subtype_val) (fun z => ne_of_gt (denom_pos e he z.val))

theorem denom_cube (e : ℝ) (he : 0 < e) (x : Cube 4) :
    denom e (cubeIntoBall e he x).val = e/4 := by
  unfold denom
  rw [cubeIntoBall_coord]
  apply max_eq_left
  apply Finset.sup'_le
  intro i _
  exact cubeCoords_bound e he x i

theorem strict_retract (e : ℝ) (he : 0 < e) (x : Cube 4) :
    ballToCube e he (cubeIntoBall e he x) = x := by
  funext i
  apply centered_injective
  rw [ballToCube_centered,denom_cube e he,cubeIntoBall_coord]
  unfold cubeCoords
  field_simp [ne_of_gt (by linarith : 0 < e/4)]

theorem coord_zero : coord (0 : Normal) = 0 := by
  funext i
  fin_cases i <;> simp [coord]

theorem cubeIntoBall_center_iff (e : ℝ) (he : 0 < e) (x : Cube 4) :
    (cubeIntoBall e he x).val = 0 ↔ x = centerCube 3 := by
  constructor
  · intro h
    have hh := congrArg coord h
    rw [cubeIntoBall_coord,coord_zero] at hh
    funext i
    apply centered_injective
    rw [centered_centerCube]
    have hi := congrFun hh i
    change (e/4)*centered (x i) = 0 at hi
    exact (mul_eq_zero.mp hi).resolve_left (by linarith)
  · intro h
    apply normalRealHomeomorph.injective
    change coord (cubeIntoBall e he x).val = coord 0
    rw [cubeIntoBall_coord,coord_zero]
    funext i
    subst x
    simp [cubeCoords,centered_centerCube]

theorem ballToCube_center_iff (e : ℝ) (he : 0 < e) (z : NormalBall e) :
    ballToCube e he z = centerCube 3 ↔ z.val = 0 := by
  constructor
  · intro h
    apply normalRealHomeomorph.injective
    change coord z.val = coord 0
    rw [coord_zero]
    funext i
    have hi := congrArg (fun x : Cube 4 => centered (x i)) h
    rw [ballToCube_centered,centered_centerCube] at hi
    exact (div_eq_zero_iff.mp hi).resolve_right (ne_of_gt (denom_pos e he z.val))
  · intro h
    funext i
    apply centered_injective
    rw [ballToCube_centered,centered_centerCube,h,coord_zero]
    simp

#print axioms ballToCube_continuous
#print axioms strict_retract
#print axioms cubeIntoBall_center_iff
#print axioms ballToCube_center_iff
end
end WST.Hodge.NormalCubeRetraction
