import HodgeCubeRealCoordinates
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp

/-! The genuine finite real coordinate unit Euclidean sphere, defined by
the exact sum-of-squares equation, is homeomorphic to the qualified real
supremum sphere by mutually inverse radial normalizations. Combined with
the earlier cube-boundary homeomorphism this identifies the actual cube
boundary with the usual unit sphere topology. No homology computation
or rank-one orientation is asserted. -/

namespace WST.Hodge.CubeEuclideanSphere
open CategoryTheory
open scoped BigOperators
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeRadialPair
noncomputable section

def sqSum {d : ℕ} (x : RealCoordinates d) : ℝ := ∑ i : Fin d, (x i)^2

theorem sqSum_nonneg {d : ℕ} (x : RealCoordinates d) : 0 ≤ sqSum x :=
  Finset.sum_nonneg (fun i _ => sq_nonneg (x i))

theorem sqSum_pos_of_coord_ne_zero {d : ℕ} (x : RealCoordinates d) (i : Fin d) (hi : x i ≠ 0) :
    0 < sqSum x :=
  (sq_pos_of_ne_zero hi).trans_le
    (Finset.single_le_sum (f := fun j : Fin d => (x j)^2) (fun j _ => sq_nonneg (x j))
      (Finset.mem_univ i))

theorem sqSum_continuous (d : ℕ) : Continuous (sqSum : RealCoordinates d → ℝ) := by
  unfold sqSum
  fun_prop

theorem sqSum_div {d : ℕ} (x : RealCoordinates d) (c : ℝ) :
    sqSum (fun i => x i / c) = sqSum x / c^2 := by
  unfold sqSum
  simp only [div_eq_mul_inv]
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [mul_pow,inv_pow]

def euclideanRadius {d : ℕ} (x : RealCoordinates d) : ℝ := Real.sqrt (sqSum x)

theorem euclideanRadius_nonneg {d : ℕ} (x : RealCoordinates d) : 0 ≤ euclideanRadius x :=
  Real.sqrt_nonneg _

theorem euclideanRadius_sq {d : ℕ} (x : RealCoordinates d) : euclideanRadius x ^ 2 = sqSum x :=
  Real.sq_sqrt (sqSum_nonneg x)

theorem euclideanRadius_continuous (d : ℕ) : Continuous (euclideanRadius : RealCoordinates d → ℝ) :=
  Real.continuous_sqrt.comp (sqSum_continuous d)

theorem euclideanRadius_div {d : ℕ} (x : RealCoordinates d) (c : ℝ) (hc : 0 < c) :
    euclideanRadius (fun i => x i / c) = euclideanRadius x / c := by
  unfold euclideanRadius
  rw [sqSum_div,Real.sqrt_div (sqSum_nonneg x),Real.sqrt_sq_eq_abs,abs_of_pos hc]

theorem realSupRadius_div {n : ℕ} (x : RealCoordinates (n+1)) (c : ℝ) (hc : 0 < c) :
    realSupRadius (fun i => x i / c) = realSupRadius x / c := by
  apply le_antisymm
  · apply Finset.sup'_le
    intro i _
    rw [abs_div,abs_of_pos hc]
    exact div_le_div_of_nonneg_right (realCoord_le_radius x i) (le_of_lt hc)
  · obtain ⟨i,hi⟩ := realSupRadius_attained x
    have h := realCoord_le_radius (fun j => x j / c) i
    change |x i / c| ≤ realSupRadius (fun j => x j / c) at h
    rw [abs_div,abs_of_pos hc,← hi] at h
    exact h

def euclideanSphere (n : ℕ) : Set (RealCoordinates (n+1)) := {x | sqSum x = 1}

theorem euclideanRadius_pos_of_supSphere {n : ℕ} (x : realSupSphere n) :
    0 < euclideanRadius x.val := by
  obtain ⟨i,hi⟩ := realSupRadius_attained x.val
  have h : realSupRadius x.val = 1 := x.property
  have hn : x.val i ≠ 0 := by
    intro hz
    rw [h,hz,abs_zero] at hi
    exact one_ne_zero hi
  exact Real.sqrt_pos.mpr (sqSum_pos_of_coord_ne_zero x.val i hn)

theorem realSupRadius_pos_of_euclidean {n : ℕ} (x : euclideanSphere n) :
    0 < realSupRadius x.val := by
  by_contra! hn
  have he : ∀ i, x.val i = 0 := by
    intro i
    exact abs_eq_zero.mp (le_antisymm ((realCoord_le_radius x.val i).trans hn) (abs_nonneg _))
  have h : sqSum x.val = 1 := x.property
  simp [sqSum,he] at h

theorem euclideanRadius_eq_one {n : ℕ} (x : euclideanSphere n) :
    euclideanRadius x.val = 1 := by
  have h : sqSum x.val = 1 := x.property
  rw [euclideanRadius,h,Real.sqrt_one]

-- Continuous coordinatewise division with any positive continuous divisor.
def continuousDivide {X : Type*} [TopologicalSpace X] {d : ℕ}
    (f : C(X,RealCoordinates d)) (g : C(X,ℝ)) (hg : ∀ x, 0 < g x) :
    C(X,RealCoordinates d) :=
  ⟨fun x i => f x i / g x, continuous_pi fun i =>
    ((continuous_apply i).comp f.continuous).div g.continuous (fun x => ne_of_gt (hg x))⟩

def supToEuclideanBase (n : ℕ) : C(realSupSphere n,RealCoordinates (n+1)) :=
  continuousDivide ⟨Subtype.val,continuous_subtype_val⟩
    ⟨fun x => euclideanRadius x.val,(euclideanRadius_continuous (n+1)).comp continuous_subtype_val⟩
    (fun x => euclideanRadius_pos_of_supSphere x)

theorem supToEuclidean_unit (n : ℕ) (x : realSupSphere n) :
    sqSum (supToEuclideanBase n x) = 1 := by
  change sqSum (fun i => x.val i / euclideanRadius x.val) = 1
  rw [sqSum_div,euclideanRadius_sq,div_self]
  exact ne_of_gt (Real.sqrt_pos.mp (euclideanRadius_pos_of_supSphere x))

def supToEuclidean (n : ℕ) : C(realSupSphere n,euclideanSphere n) :=
  ⟨fun x => ⟨supToEuclideanBase n x,supToEuclidean_unit n x⟩,
    (supToEuclideanBase n).continuous.subtype_mk _⟩

def euclideanToSupBase (n : ℕ) : C(euclideanSphere n,RealCoordinates (n+1)) :=
  continuousDivide ⟨Subtype.val,continuous_subtype_val⟩
    ⟨fun x => realSupRadius x.val,(realSupRadius_continuous n).comp continuous_subtype_val⟩
    (fun x => realSupRadius_pos_of_euclidean x)

theorem euclideanToSup_unit (n : ℕ) (x : euclideanSphere n) :
    realSupRadius (euclideanToSupBase n x) = 1 := by
  change realSupRadius (fun i => x.val i / realSupRadius x.val) = 1
  rw [realSupRadius_div x.val _ (realSupRadius_pos_of_euclidean x),div_self (ne_of_gt (realSupRadius_pos_of_euclidean x))]

def euclideanToSup (n : ℕ) : C(euclideanSphere n,realSupSphere n) :=
  ⟨fun x => ⟨euclideanToSupBase n x,euclideanToSup_unit n x⟩,
    (euclideanToSupBase n).continuous.subtype_mk _⟩

theorem supEuclidean_left_inverse (n : ℕ) (x : realSupSphere n) :
    euclideanToSup n (supToEuclidean n x) = x := by
  apply Subtype.ext
  funext i
  change (x.val i / euclideanRadius x.val) /
      realSupRadius (fun j => x.val j / euclideanRadius x.val) = x.val i
  have hg := euclideanRadius_pos_of_supSphere x
  have hr : realSupRadius x.val = 1 := x.property
  rw [realSupRadius_div x.val _ hg,hr]
  field_simp [ne_of_gt hg]

theorem supEuclidean_right_inverse (n : ℕ) (x : euclideanSphere n) :
    supToEuclidean n (euclideanToSup n x) = x := by
  apply Subtype.ext
  funext i
  change (x.val i / realSupRadius x.val) /
      euclideanRadius (fun j => x.val j / realSupRadius x.val) = x.val i
  have hg := realSupRadius_pos_of_euclidean x
  rw [euclideanRadius_div x.val _ hg,euclideanRadius_eq_one]
  field_simp [ne_of_gt hg]

def supEuclideanHomeomorph (n : ℕ) : realSupSphere n ≃ₜ euclideanSphere n where
  toFun := supToEuclidean n
  invFun := euclideanToSup n
  left_inv := supEuclidean_left_inverse n
  right_inv := supEuclidean_right_inverse n
  continuous_toFun := (supToEuclidean n).continuous
  continuous_invFun := (euclideanToSup n).continuous

def cubeBoundaryEuclideanHomeomorph (n : ℕ) : cubeBoundary (n+1) ≃ₜ euclideanSphere n :=
  (cubeBoundarySupSphereHomeomorph n).trans (supEuclideanHomeomorph n)

#print axioms sqSum_pos_of_coord_ne_zero
#print axioms sqSum_continuous
#print axioms sqSum_div
#print axioms euclideanRadius_continuous
#print axioms euclideanRadius_div
#print axioms realSupRadius_div
#print axioms euclideanRadius_pos_of_supSphere
#print axioms realSupRadius_pos_of_euclidean
#print axioms continuousDivide
#print axioms supToEuclidean_unit
#print axioms euclideanToSup_unit
#print axioms supEuclidean_left_inverse
#print axioms supEuclidean_right_inverse
#print axioms supEuclideanHomeomorph
#print axioms cubeBoundaryEuclideanHomeomorph
end
end WST.Hodge.CubeEuclideanSphere
