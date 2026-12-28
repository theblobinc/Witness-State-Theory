import HodgeCubeEuclideanSphere

/-! Actual upper/lower open cover of the genuine Euclidean sphere in
finite real coordinates, and actual stereographic homeomorphisms of
each member with a real coordinate space of one dimension lower.
The intersection corresponds to that coordinate space punctured at
zero. These are explicit topological maps, not a Mayer–Vietoris
sequence, homology rank assertion, or orientation theorem. -/

namespace WST.Hodge.SphereOpenCover
open CategoryTheory
open scoped BigOperators
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeEuclideanSphere
noncomputable section

def dropLast {n : ℕ} (x : RealCoordinates (n+2)) : RealCoordinates (n+1) :=
  fun i => x i.castSucc

def addLast {n : ℕ} (v : RealCoordinates (n+1)) (a : ℝ) : RealCoordinates (n+2) :=
  Fin.lastCases a v

theorem addLast_last {n : ℕ} (v : RealCoordinates (n+1)) (a : ℝ) :
    addLast v a (Fin.last (n+1)) = a := by simp [addLast]

theorem addLast_castSucc {n : ℕ} (v : RealCoordinates (n+1)) (a : ℝ) (i : Fin (n+1)) :
    addLast v a i.castSucc = v i := by simp [addLast]

theorem sqSum_split {n : ℕ} (x : RealCoordinates (n+2)) :
    sqSum x = sqSum (dropLast x) + (x (Fin.last (n+1)))^2 := by
  unfold sqSum dropLast
  rw [Fin.sum_univ_castSucc]

theorem sqSum_addLast {n : ℕ} (v : RealCoordinates (n+1)) (a : ℝ) :
    sqSum (addLast v a) = sqSum v + a^2 := by
  rw [sqSum_split,addLast_last]
  have h : dropLast (addLast v a) = v := funext (addLast_castSucc v a)
  rw [h]

theorem sqSum_scale {d : ℕ} (v : RealCoordinates d) (a : ℝ) :
    sqSum (fun i => a*v i) = a^2 * sqSum v := by
  unfold sqSum
  simp only [mul_pow]
  rw [Finset.mul_sum]

def upper (n : ℕ) : Set (euclideanSphere (n+1)) :=
  {x | -1 < x.val (Fin.last (n+1))}

def lower (n : ℕ) : Set (euclideanSphere (n+1)) :=
  {x | x.val (Fin.last (n+1)) < 1}

theorem upper_open (n : ℕ) : IsOpen (upper n) := by
  unfold upper
  exact isOpen_lt continuous_const ((continuous_apply _).comp continuous_subtype_val)

theorem lower_open (n : ℕ) : IsOpen (lower n) := by
  unfold lower
  exact isOpen_lt ((continuous_apply _).comp continuous_subtype_val) continuous_const

theorem upper_lower_cover (n : ℕ) : upper n ∪ lower n = Set.univ := by
  apply Set.eq_univ_of_forall
  intro x
  by_cases h : -1 < x.val (Fin.last (n+1))
  · exact Or.inl h
  · exact Or.inr (show x.val (Fin.last (n+1)) < 1 from by linarith [le_of_not_gt h])

def upperUnderlying (n : ℕ) : C(upper n,RealCoordinates (n+2)) :=
  ⟨fun x => x.val.val,continuous_subtype_val.comp continuous_subtype_val⟩

theorem upperDenom_pos (n : ℕ) (x : upper n) :
    0 < 1 + x.val.val (Fin.last (n+1)) := by
  have h : -1 < x.val.val (Fin.last (n+1)) := x.property
  linarith

def upperProject (n : ℕ) : C(upper n,RealCoordinates (n+1)) where
  toFun x i := x.val.val i.castSucc / (1+x.val.val (Fin.last (n+1)))
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    exact ((continuous_apply i.castSucc).comp (upperUnderlying n).continuous).div
      (continuous_const.add ((continuous_apply (Fin.last (n+1))).comp (upperUnderlying n).continuous))
      (fun x => ne_of_gt (upperDenom_pos n x))

def stereoDenom {d : ℕ} (v : RealCoordinates d) : ℝ := 1 + sqSum v

theorem stereoDenom_pos {d : ℕ} (v : RealCoordinates d) : 0 < stereoDenom v := by
  unfold stereoDenom
  linarith [sqSum_nonneg v]

def upperInverseVector {n : ℕ} (v : RealCoordinates (n+1)) : RealCoordinates (n+2) :=
  addLast (fun i => 2*v i / stereoDenom v) ((1-sqSum v) / stereoDenom v)

theorem upperInverseVector_last {n : ℕ} (v : RealCoordinates (n+1)) :
    upperInverseVector v (Fin.last (n+1)) = (1-sqSum v) / stereoDenom v :=
  addLast_last _ _

theorem upperInverseVector_castSucc {n : ℕ} (v : RealCoordinates (n+1)) (i : Fin (n+1)) :
    upperInverseVector v i.castSucc = 2*v i / stereoDenom v := addLast_castSucc _ _ i

theorem upperInverseVector_unit {n : ℕ} (v : RealCoordinates (n+1)) :
    sqSum (upperInverseVector v) = 1 := by
  unfold upperInverseVector
  rw [sqSum_addLast,sqSum_div,sqSum_scale]
  have h := ne_of_gt (stereoDenom_pos v)
  unfold stereoDenom at h ⊢
  field_simp [h] <;> ring

theorem upperInverseVector_upper {n : ℕ} (v : RealCoordinates (n+1)) :
    -1 < upperInverseVector v (Fin.last (n+1)) := by
  rw [upperInverseVector_last]
  apply (lt_div_iff₀ (stereoDenom_pos v)).mpr
  unfold stereoDenom
  linarith

theorem upperInverseVector_continuous (n : ℕ) :
    Continuous (upperInverseVector : RealCoordinates (n+1) → RealCoordinates (n+2)) := by
  have hD : Continuous (stereoDenom : RealCoordinates (n+1) → ℝ) :=
    continuous_const.add (sqSum_continuous (n+1))
  refine continuous_pi fun i => ?_
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp_rw [upperInverseVector_last]
    exact (continuous_const.sub (sqSum_continuous (n+1))).div hD (fun x => ne_of_gt (stereoDenom_pos x))
  · simp_rw [upperInverseVector_castSucc]
    exact (continuous_const.mul (continuous_apply j)).div hD (fun x => ne_of_gt (stereoDenom_pos x))

def upperInverseSphere (n : ℕ) : C(RealCoordinates (n+1),euclideanSphere (n+1)) :=
  ⟨fun v => ⟨upperInverseVector v,upperInverseVector_unit v⟩,
    (upperInverseVector_continuous n).subtype_mk _⟩

def upperInverse (n : ℕ) : C(RealCoordinates (n+1),upper n) :=
  ⟨fun v => ⟨upperInverseSphere n v,upperInverseVector_upper v⟩,
    (upperInverseSphere n).continuous.subtype_mk _⟩

theorem upperProject_inverse (n : ℕ) (v : RealCoordinates (n+1)) :
    upperProject n (upperInverse n v) = v := by
  funext i
  change (upperInverseVector v i.castSucc) / (1+upperInverseVector v (Fin.last (n+1))) = v i
  rw [upperInverseVector_castSucc,upperInverseVector_last]
  have h := ne_of_gt (stereoDenom_pos v)
  unfold stereoDenom at h ⊢
  field_simp [h] <;> ring

theorem upperProject_sqSum (n : ℕ) (x : upper n) :
    sqSum (upperProject n x) =
      (1-(x.val.val (Fin.last (n+1)))^2)/(1+x.val.val (Fin.last (n+1)))^2 := by
  change sqSum (fun i => dropLast x.val.val i / (1+x.val.val (Fin.last (n+1)))) = _
  rw [sqSum_div]
  have h := sqSum_split x.val.val
  have h1 : sqSum x.val.val = 1 := x.val.property
  rw [h1] at h
  rw [show sqSum (dropLast x.val.val) = 1-(x.val.val (Fin.last (n+1)))^2 by linarith]

theorem upperInverse_project (n : ℕ) (x : upper n) : upperInverse n (upperProject n x) = x := by
  apply Subtype.ext
  apply Subtype.ext
  change upperInverseVector (upperProject n x) = x.val.val
  have hd := ne_of_gt (upperDenom_pos n x)
  have hs := upperProject_sqSum n x
  have hD : stereoDenom (upperProject n x) = 2 / (1+x.val.val (Fin.last (n+1))) := by
    unfold stereoDenom
    rw [hs]
    field_simp [hd] <;> ring
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · rw [upperInverseVector_last,hD,hs]
    field_simp [hd] <;> ring
  · rw [upperInverseVector_castSucc,hD]
    change (2*(x.val.val j.castSucc / (1+x.val.val (Fin.last (n+1))))) /
      (2/(1+x.val.val (Fin.last (n+1)))) = x.val.val j.castSucc
    field_simp [hd] <;> ring

def upperHomeomorph (n : ℕ) : upper n ≃ₜ RealCoordinates (n+1) where
  toFun := upperProject n
  invFun := upperInverse n
  left_inv := upperInverse_project n
  right_inv := upperProject_inverse n
  continuous_toFun := (upperProject n).continuous
  continuous_invFun := (upperInverse n).continuous

def sphereNeg (n : ℕ) : C(euclideanSphere n,euclideanSphere n) :=
  ⟨fun x => ⟨fun i => -x.val i,by
    change sqSum (fun i => -x.val i) = 1
    have h : sqSum x.val = 1 := x.property
    simpa [sqSum] using h⟩,
    (continuous_pi fun i => ((continuous_apply i).comp continuous_subtype_val).neg).subtype_mk _⟩

def lowerToUpper (n : ℕ) : C(lower n,upper n) :=
  ⟨fun x => ⟨sphereNeg (n+1) x.val,by
    change -1 < -x.val.val (Fin.last (n+1))
    have h : x.val.val (Fin.last (n+1)) < 1 := x.property
    linarith⟩,((sphereNeg (n+1)).continuous.comp continuous_subtype_val).subtype_mk _⟩

def upperToLower (n : ℕ) : C(upper n,lower n) :=
  ⟨fun x => ⟨sphereNeg (n+1) x.val,by
    change -x.val.val (Fin.last (n+1)) < 1
    have h : -1 < x.val.val (Fin.last (n+1)) := x.property
    linarith⟩,((sphereNeg (n+1)).continuous.comp continuous_subtype_val).subtype_mk _⟩

def lowerUpperHomeomorph (n : ℕ) : lower n ≃ₜ upper n where
  toFun := lowerToUpper n
  invFun := upperToLower n
  left_inv x := by
    apply Subtype.ext
    apply Subtype.ext
    funext i
    change -(-x.val.val i) = x.val.val i
    simp
  right_inv x := by
    apply Subtype.ext
    apply Subtype.ext
    funext i
    change -(-x.val.val i) = x.val.val i
    simp
  continuous_toFun := (lowerToUpper n).continuous
  continuous_invFun := (upperToLower n).continuous

def lowerHomeomorph (n : ℕ) : lower n ≃ₜ RealCoordinates (n+1) :=
  (lowerUpperHomeomorph n).trans (upperHomeomorph n)

theorem sqSum_pos_iff_group_nonzero {d : ℕ} (v : RealCoordinates d) :
    0 < sqSum v ↔ v ≠ 0 := by
  constructor
  · intro h hv
    subst v
    simp [sqSum] at h
  · intro h
    by_contra! hno
    apply h
    funext i
    change v i = 0
    by_contra hi
    exact (not_lt_of_ge hno) (sqSum_pos_of_coord_ne_zero v i hi)

theorem upperProject_nonzero_iff_lower (n : ℕ) (x : upper n) :
    upperProject n x ≠ 0 ↔ x.val ∈ lower n := by
  have hx := upperInverse_project n x
  have hlast := congrArg (fun y : upper n => y.val.val (Fin.last (n+1))) hx
  change upperInverseVector (upperProject n x) (Fin.last (n+1)) = x.val.val (Fin.last (n+1)) at hlast
  rw [upperInverseVector_last] at hlast
  rw [← sqSum_pos_iff_group_nonzero]
  change 0 < sqSum (upperProject n x) ↔ x.val.val (Fin.last (n+1)) < 1
  rw [← hlast,div_lt_iff₀ (stereoDenom_pos (upperProject n x))]
  unfold stereoDenom
  constructor <;> intro h <;> linarith

def puncturedReal (d : ℕ) : Set (RealCoordinates d) := {x | x ≠ 0}

abbrev overlap (n : ℕ) : Set (euclideanSphere (n+1)) := upper n ∩ lower n

def overlapToUpper (n : ℕ) : C(overlap n,upper n) :=
  ⟨fun x => ⟨x.val,x.property.1⟩,continuous_subtype_val.subtype_mk _⟩

def overlapToPuncture (n : ℕ) : C(overlap n,puncturedReal (n+1)) :=
  ⟨fun x => ⟨upperProject n (overlapToUpper n x),
    (upperProject_nonzero_iff_lower n (overlapToUpper n x)).mpr x.property.2⟩,
    ((upperProject n).continuous.comp (overlapToUpper n).continuous).subtype_mk _⟩

def punctureToOverlap (n : ℕ) : C(puncturedReal (n+1),overlap n) :=
  ⟨fun y => ⟨(upperInverse n y.val).val,⟨(upperInverse n y.val).property,
    (upperProject_nonzero_iff_lower n (upperInverse n y.val)).mp
      (by rw [upperProject_inverse]; exact y.property)⟩⟩,
    (continuous_subtype_val.comp ((upperInverse n).continuous.comp continuous_subtype_val)).subtype_mk _⟩

theorem overlapPuncture_left_inverse (n : ℕ) (x : overlap n) :
    punctureToOverlap n (overlapToPuncture n x) = x := by
  apply Subtype.ext
  change (upperInverse n (upperProject n (overlapToUpper n x))).val = (overlapToUpper n x).val
  exact congrArg (fun y : upper n => y.val) (upperInverse_project n (overlapToUpper n x))

theorem overlapPuncture_right_inverse (n : ℕ) (x : puncturedReal (n+1)) :
    overlapToPuncture n (punctureToOverlap n x) = x := by
  apply Subtype.ext
  exact upperProject_inverse n x.val

def overlapPunctureHomeomorph (n : ℕ) : overlap n ≃ₜ puncturedReal (n+1) where
  toFun := overlapToPuncture n
  invFun := punctureToOverlap n
  left_inv := overlapPuncture_left_inverse n
  right_inv := overlapPuncture_right_inverse n
  continuous_toFun := (overlapToPuncture n).continuous
  continuous_invFun := (punctureToOverlap n).continuous

#print axioms upper_open
#print axioms lower_open
#print axioms upper_lower_cover
#print axioms upperProject
#print axioms upperInverseVector_unit
#print axioms upperInverseVector_continuous
#print axioms upperProject_inverse
#print axioms upperInverse_project
#print axioms upperHomeomorph
#print axioms lowerUpperHomeomorph
#print axioms lowerHomeomorph
#print axioms upperProject_sqSum
#print axioms upperProject_nonzero_iff_lower
#print axioms overlapPuncture_left_inverse
#print axioms overlapPuncture_right_inverse
#print axioms overlapPunctureHomeomorph
end
end WST.Hodge.SphereOpenCover
