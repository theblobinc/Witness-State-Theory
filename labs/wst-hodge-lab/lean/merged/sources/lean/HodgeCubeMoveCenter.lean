import HodgeCubeRealCoordinates

/-! UNQUALIFIED DRAFT (no kernel compile receipt). Actual coordinatewise moving-center homeomorphisms of the closed real cube.
For an interior coordinate a, the Mobius map (x+a)/(1+a*x) is a genuine
homeomorphism of [-1,1] fixing both endpoints. Product maps move the center
to every interior point; this module does not yet assert a homology transport. -/
namespace WST.Hodge.CubeMoveCenter
open CategoryTheory
open WST.Hodge.CubeRealCoordinates
noncomputable section

def moveCoordinate (a x : ℝ) : ℝ := (x+a)/(1+a*x)

theorem moveDenominator_pos (a x : ℝ) (ha : |a| < 1) (hx : |x| ≤ 1) :
    0 < 1+a*x := by
  have h : |a*x| < 1 := by
    rw [abs_mul]
    have hle := mul_le_mul_of_nonneg_left hx (abs_nonneg a)
    rw [mul_one] at hle
    exact hle.trans_lt ha
  linarith [(abs_lt.mp h).1]

theorem moveCoordinate_bound (a x : ℝ) (ha : |a| < 1) (hx : |x| ≤ 1) :
    |moveCoordinate a x| ≤ 1 := by
  have hd := moveDenominator_pos a x ha hx
  have ha' := abs_lt.mp ha
  have hx' := abs_le.mp hx
  apply abs_le.mpr
  unfold moveCoordinate
  constructor
  · apply (le_div_iff₀ hd).mpr
    nlinarith [mul_nonneg (show 0 ≤ 1+a by linarith [ha'.1])
      (show 0 ≤ 1+x by linarith [hx'.1])]
  · apply (div_le_iff₀ hd).mpr
    nlinarith [mul_nonneg (show 0 ≤ 1-a by linarith [ha'.2])
      (show 0 ≤ 1-x by linarith [hx'.2])]

theorem moveCoordinate_inverse (a x : ℝ) (ha : |a| < 1) (hx : |x| ≤ 1) :
    moveCoordinate (-a) (moveCoordinate a x) = x := by
  have h₁ := ne_of_gt (moveDenominator_pos a x ha hx)
  have h₂ := ne_of_gt (moveDenominator_pos (-a) (moveCoordinate a x)
    (by simpa using ha) (moveCoordinate_bound a x ha hx))
  change (moveCoordinate a x + -a) / (1 + -a * moveCoordinate a x) = x
  apply (div_eq_iff h₂).mpr
  have hm : x + a = moveCoordinate a x * (1 + a*x) :=
    (div_eq_iff h₁).mp (show (x+a)/(1+a*x) = moveCoordinate a x from rfl)
  nlinarith only [hm]

theorem moveCoordinate_zero (a : ℝ) : moveCoordinate a 0 = a := by
  simp [moveCoordinate]

theorem moveCoordinate_neg_one (a : ℝ) (ha : |a| < 1) : moveCoordinate a (-1) = -1 := by
  have hd := ne_of_gt (moveDenominator_pos a (-1) ha (by norm_num))
  apply (div_eq_iff hd).mpr
  ring

theorem moveCoordinate_one (a : ℝ) (ha : |a| < 1) : moveCoordinate a 1 = 1 := by
  have hd := ne_of_gt (moveDenominator_pos a 1 ha (by norm_num))
  apply (div_eq_iff hd).mpr
  ring

def moveRealCube {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1) :
    C(realCube d,realCube d) where
  toFun x := ⟨fun i => moveCoordinate (a i) (x.val i),
    fun i => moveCoordinate_bound (a i) (x.val i) (ha i) (x.property i)⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    refine continuous_pi fun i => ?_
    have hc : Continuous (fun x : realCube d => x.val i) :=
      (continuous_apply i).comp continuous_subtype_val
    change Continuous (fun x : realCube d => moveCoordinate (a i) (x.val i))
    unfold moveCoordinate
    exact (hc.add continuous_const).div
      (continuous_const.add (continuous_const.mul hc))
      (fun x => ne_of_gt (moveDenominator_pos (a i) (x.val i) (ha i) (x.property i)))

theorem moveRealCube_inverse {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1)
    (x : realCube d) : moveRealCube (-a) (fun i => by simpa using ha i) (moveRealCube a ha x) = x := by
  apply Subtype.ext
  funext i
  exact moveCoordinate_inverse (a i) (x.val i) (ha i) (x.property i)

def realCubeMoveHomeomorph {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1) :
    realCube d ≃ₜ realCube d where
  toFun := moveRealCube a ha
  invFun := moveRealCube (-a) (fun i => by simpa using ha i)
  left_inv := moveRealCube_inverse a ha
  right_inv := by
    intro x
    have h := moveRealCube_inverse (-a) (fun i => by simpa using ha i) x
    simpa only [neg_neg] using h
  continuous_toFun := (moveRealCube a ha).continuous
  continuous_invFun := (moveRealCube (-a) (fun i => by simpa using ha i)).continuous

theorem realCubeMove_center {d : ℕ} (a : RealCoordinates d) (ha : ∀ i, |a i| < 1) :
    realCubeMoveHomeomorph a ha ⟨0,fun i => by simp⟩ =
      ⟨a,fun i => le_of_lt (ha i)⟩ := by
  apply Subtype.ext
  funext i
  exact moveCoordinate_zero (a i)

theorem moveRealCube_boundary_coordinate {d : ℕ} (a : RealCoordinates d)
    (ha : ∀ i, |a i| < 1) (x : realCube d) (i : Fin d) (hx : |x.val i| = 1) :
    (moveRealCube a ha x).val i = x.val i := by
  change moveCoordinate (a i) (x.val i) = x.val i
  by_cases h : 0 ≤ x.val i
  · rw [abs_of_nonneg h] at hx
    rw [hx]
    exact moveCoordinate_one (a i) (ha i)
  · rw [abs_of_neg (lt_of_not_ge h)] at hx
    have h' : x.val i = -1 := by linarith
    rw [h']
    exact moveCoordinate_neg_one (a i) (ha i)

#print axioms moveDenominator_pos
#print axioms moveCoordinate_bound
#print axioms moveCoordinate_inverse
#print axioms moveCoordinate_zero
#print axioms moveCoordinate_neg_one
#print axioms moveCoordinate_one
#print axioms moveRealCube
#print axioms moveRealCube_inverse
#print axioms realCubeMoveHomeomorph
#print axioms realCubeMove_center
#print axioms moveRealCube_boundary_coordinate
end
end WST.Hodge.CubeMoveCenter