import HodgeCubeRadialHomotopy

/-! Actual homeomorphism between the qualified product of real standard
intervals and the closed centered real coordinate cube, and its
restriction to the actual cubical boundary and the actual unit supremum
sphere in finite real coordinates. This is a genuine topological
comparison, not a homology assertion. -/

namespace WST.Hodge.CubeRealCoordinates
open CategoryTheory Convexity
open WST.Hodge.AffineSimplex WST.Hodge.CubeSimplexGeometry
open WST.Hodge.CubeCollarComparison WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
noncomputable section

abbrev RealCoordinates (d : ℕ) := Fin d → ℝ

def realCube (d : ℕ) : Set (RealCoordinates d) := {x | ∀ i, |x i| ≤ 1}

def centeredCoordinates (d : ℕ) : C(Cube d,RealCoordinates d) :=
  ⟨fun x i => centered (x i),continuous_pi fun i => centered_continuous.comp (continuous_apply i)⟩

def cubeToReal (d : ℕ) : C(Cube d,realCube d) :=
  ⟨fun x => ⟨centeredCoordinates d x,fun i => centered_bound (x i)⟩,
    (centeredCoordinates d).continuous.subtype_mk _⟩

def realToCube (d : ℕ) : C(realCube d,Cube d) where
  toFun x i := signedPoint ⟨x.val i,abs_le.mp (x.property i)⟩
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    have h : Continuous (fun x : realCube d => x.val i) :=
      (continuous_apply i).comp continuous_subtype_val
    exact signedPoint_continuous.comp (h.subtype_mk _)

theorem realToCube_centered (d : ℕ) (x : realCube d) (i : Fin d) :
    centered (realToCube d x i) = x.val i :=
  signedPoint_centered _

theorem cubeReal_left_inverse (d : ℕ) (x : Cube d) :
    realToCube d (cubeToReal d x) = x := by
  funext i
  apply centered_injective
  exact realToCube_centered d (cubeToReal d x) i

theorem cubeReal_right_inverse (d : ℕ) (x : realCube d) :
    cubeToReal d (realToCube d x) = x := by
  apply Subtype.ext
  funext i
  exact realToCube_centered d x i

def cubeRealHomeomorph (d : ℕ) : Cube d ≃ₜ realCube d where
  toFun := cubeToReal d
  invFun := realToCube d
  left_inv := cubeReal_left_inverse d
  right_inv := cubeReal_right_inverse d
  continuous_toFun := (cubeToReal d).continuous
  continuous_invFun := (realToCube d).continuous

def realSupRadius {n : ℕ} (x : RealCoordinates (n+1)) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun i : Fin (n+1) => |x i|)

theorem realCoord_le_radius {n : ℕ} (x : RealCoordinates (n+1)) (i : Fin (n+1)) :
    |x i| ≤ realSupRadius x :=
  Finset.le_sup' (fun i : Fin (n+1) => |x i|) (Finset.mem_univ i)

theorem realSupRadius_nonneg {n : ℕ} (x : RealCoordinates (n+1)) :
    0 ≤ realSupRadius x :=
  (abs_nonneg (x 0)).trans (realCoord_le_radius x 0)

theorem realSupRadius_attained {n : ℕ} (x : RealCoordinates (n+1)) :
    ∃ i, realSupRadius x = |x i| := by
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty
    (fun i : Fin (n+1) => |x i|)
  exact ⟨i,hi⟩

theorem realSupRadius_continuous (n : ℕ) :
    Continuous (realSupRadius : RealCoordinates (n+1) → ℝ) := by
  unfold realSupRadius
  exact Continuous.finset_sup'_apply Finset.univ_nonempty
    (fun i _ => (continuous_apply i).abs)

theorem centeredRadius {n : ℕ} (x : Cube (n+1)) :
    realSupRadius (centeredCoordinates (n+1) x) = radius x := rfl

theorem centeredCoordinates_center (n : ℕ) :
    centeredCoordinates (n+1) (centerCube n) = 0 := by
  funext i
  exact centered_centerCube n i

theorem realCube_iff_radius {n : ℕ} (x : RealCoordinates (n+1)) :
    x ∈ realCube (n+1) ↔ realSupRadius x ≤ 1 := by
  constructor
  · intro h
    apply Finset.sup'_le
    intro i _
    exact h i
  · intro h i
    exact (realCoord_le_radius x i).trans h

def realSupSphere (n : ℕ) : Set (RealCoordinates (n+1)) := {x | realSupRadius x = 1}

theorem cubeBoundary_iff_supSphere {n : ℕ} (x : Cube (n+1)) :
    x ∈ cubeBoundary (n+1) ↔ centeredCoordinates (n+1) x ∈ realSupSphere n := by
  change x ∈ cubeBoundary (n+1) ↔ realSupRadius (centeredCoordinates (n+1) x) = 1
  rw [centeredRadius]
  exact (radius_eq_one_iff_boundary x).symm

theorem cubeCollar_iff_realRadius {n : ℕ} (ε : ℝ) (x : Cube (n+1)) :
    x ∈ collarUnion (n+1) ε ↔ 1-2*ε < realSupRadius (centeredCoordinates (n+1) x) := by
  rw [centeredRadius]
  exact collarUnion_iff_radius ε x

def supSphereIntoRealCube (n : ℕ) : C(realSupSphere n,realCube (n+1)) :=
  ⟨fun x => ⟨x.val,(realCube_iff_radius x.val).mpr (le_of_eq x.property)⟩,
    continuous_subtype_val.subtype_mk _⟩

def cubeBoundaryToSupSphere (n : ℕ) : C(cubeBoundary (n+1),realSupSphere n) :=
  ⟨fun x => ⟨centeredCoordinates (n+1) x.val,(cubeBoundary_iff_supSphere x.val).mp x.property⟩,
    ((centeredCoordinates (n+1)).continuous.comp continuous_subtype_val).subtype_mk _⟩

def supSphereCubeBase (n : ℕ) : C(realSupSphere n,Cube (n+1)) :=
  (realToCube (n+1)).comp (supSphereIntoRealCube n)

theorem supSphereCube_centered (n : ℕ) (x : realSupSphere n) :
    centeredCoordinates (n+1) (supSphereCubeBase n x) = x.val := by
  funext i
  exact realToCube_centered (n+1) (supSphereIntoRealCube n x) i

theorem supSphereCube_boundary (n : ℕ) (x : realSupSphere n) :
    supSphereCubeBase n x ∈ cubeBoundary (n+1) := by
  apply (cubeBoundary_iff_supSphere _).mpr
  rw [supSphereCube_centered]
  exact x.property

def supSphereToCubeBoundary (n : ℕ) : C(realSupSphere n,cubeBoundary (n+1)) :=
  ⟨fun x => ⟨supSphereCubeBase n x,supSphereCube_boundary n x⟩,
    (supSphereCubeBase n).continuous.subtype_mk _⟩

theorem boundarySupSphere_left_inverse (n : ℕ) (x : cubeBoundary (n+1)) :
    supSphereToCubeBoundary n (cubeBoundaryToSupSphere n x) = x := by
  apply Subtype.ext
  funext i
  apply centered_injective
  exact congrFun (supSphereCube_centered n (cubeBoundaryToSupSphere n x)) i

theorem boundarySupSphere_right_inverse (n : ℕ) (x : realSupSphere n) :
    cubeBoundaryToSupSphere n (supSphereToCubeBoundary n x) = x := by
  apply Subtype.ext
  exact supSphereCube_centered n x

def cubeBoundarySupSphereHomeomorph (n : ℕ) : cubeBoundary (n+1) ≃ₜ realSupSphere n where
  toFun := cubeBoundaryToSupSphere n
  invFun := supSphereToCubeBoundary n
  left_inv := boundarySupSphere_left_inverse n
  right_inv := boundarySupSphere_right_inverse n
  continuous_toFun := (cubeBoundaryToSupSphere n).continuous
  continuous_invFun := (supSphereToCubeBoundary n).continuous

#print axioms centeredCoordinates
#print axioms realToCube_centered
#print axioms cubeReal_left_inverse
#print axioms cubeReal_right_inverse
#print axioms cubeRealHomeomorph
#print axioms realSupRadius_attained
#print axioms realSupRadius_continuous
#print axioms centeredCoordinates_center
#print axioms realCube_iff_radius
#print axioms cubeBoundary_iff_supSphere
#print axioms cubeCollar_iff_realRadius
#print axioms supSphereCube_boundary
#print axioms boundarySupSphere_left_inverse
#print axioms boundarySupSphere_right_inverse
#print axioms cubeBoundarySupSphereHomeomorph
end
end WST.Hodge.CubeRealCoordinates
