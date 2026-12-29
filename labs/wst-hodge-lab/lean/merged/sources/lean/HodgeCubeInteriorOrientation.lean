import HodgeCubeMoveHomotopy
import HodgeCubeLocalRankOne
import HodgeRelativeHomotopyNaturality

/-! A single actual boundary-relative class restricts to the ordered
local orientation class at every interior point of every positive
dimensional cube. The square uses literal continuous pair maps. -/
namespace WST.Hodge.CubeInteriorOrientation
open CategoryTheory AlgebraicTopology
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeMoveCenter WST.Hodge.CubeRadialHomotopy WST.Hodge.CubeRadialPair
open WST.Hodge.CubePuncturePairSupport WST.Hodge.CubePunctureRelative
open WST.Hodge.CubePunctureChainOrientation WST.Hodge.CubePuncturePrimitive WST.Hodge.CubeLocalRankOne
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.NestedRelativeComparison WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
noncomputable section

variable (n : ℕ) (a : RealCoordinates (n+1)) (ha : ∀ i, |a i| < 1)

def interiorPoint : Cube (n+1) := realToCube (n+1) ⟨a,fun i => le_of_lt (ha i)⟩

def interiorPuncture : Set (X n) := {x | x ≠ interiorPoint n a ha}

theorem interiorPoint_not_boundary : interiorPoint n a ha ∉ cubeBoundary (n+1) := by
  intro h
  have hs := (cubeBoundary_iff_supSphere _).mp h
  have he : centeredCoordinates (n+1) (interiorPoint n a ha) = a := by
    funext i
    exact realToCube_centered (n+1) _ i
  rw [he] at hs
  obtain ⟨i,hi⟩ := realSupRadius_attained a
  exact (ne_of_lt (ha i)) (hi.symm.trans hs)

def moveTopIso : X n ≅ X n where
  hom := TopCat.ofHom ⟨cubeMoveHomeomorph a ha,(cubeMoveHomeomorph a ha).continuous⟩
  inv := TopCat.ofHom ⟨(cubeMoveHomeomorph a ha).symm,(cubeMoveHomeomorph a ha).symm.continuous⟩
  hom_inv_id := by ext x : 1; exact (cubeMoveHomeomorph a ha).symm_apply_apply x
  inv_hom_id := by ext x : 1; exact (cubeMoveHomeomorph a ha).apply_symm_apply x

theorem moveTop_maps : Set.MapsTo (moveTopIso n a ha).hom (puncturedSet n) (interiorPuncture n a ha) := by
  intro x hx
  rw [punctured_eq_compl_center] at hx
  change x ≠ centerCube n at hx
  change cubeMoveHomeomorph a ha x ≠ interiorPoint n a ha
  intro he
  apply hx
  apply (cubeMoveHomeomorph a ha).injective
  exact he.trans (cubeMove_center n a ha).symm

theorem moveTop_inv_maps : Set.MapsTo (moveTopIso n a ha).inv (interiorPuncture n a ha) (puncturedSet n) := by
  intro x hx
  rw [punctured_eq_compl_center]
  change (cubeMoveHomeomorph a ha).symm x ≠ centerCube n
  intro he
  apply hx
  change x = interiorPoint n a ha
  calc
    x = cubeMoveHomeomorph a ha ((cubeMoveHomeomorph a ha).symm x) :=
      ((cubeMoveHomeomorph a ha).apply_symm_apply x).symm
    _ = interiorPoint n a ha := by rw [he,cubeMove_center]; rfl

def movePointPair : PairMap (X n) (puncturedSet n) (X n) (interiorPuncture n a ha) :=
  ⟨(moveTopIso n a ha).hom,moveTop_maps n a ha⟩

def movePointIso (k : ℕ) :
    relativeHomology (X n) (puncturedSet n) k ≅ relativeHomology (X n) (interiorPuncture n a ha) k :=
  relativeHomologyIso (moveTopIso n a ha) (moveTop_maps n a ha) (moveTop_inv_maps n a ha) k

def centerIncl : PairMap (X n) (cubeBoundary (n+1)) (X n) (puncturedSet n) :=
  ⟨𝟙 _, boundary_subset_puncture n⟩

def pointIncl : PairMap (X n) (cubeBoundary (n+1)) (X n) (interiorPuncture n a ha) :=
  ⟨𝟙 _,fun x hx he => interiorPoint_not_boundary n a ha (he ▸ hx)⟩

def moveBoundaryPair : PairMap (X n) (cubeBoundary (n+1)) (X n) (cubeBoundary (n+1)) :=
  ⟨(moveTopIso n a ha).hom,fun x hx => by
    change cubeMoveHomeomorph a ha x ∈ cubeBoundary (n+1)
    rw [← cubeMoveHomotopy_top a ha x]
    exact cubeMoveHomotopy_boundary n a ha v1 x hx⟩

theorem moveBoundary_homology_id (k : ℕ) :
    relativeHomologyMap (moveBoundaryPair n a ha) k = 𝟙 _ := by
  let H : C(Δ 1 × X n,X n) := cubeMoveHomotopy a ha
  have h : ∀ (t : Δ 1) (x : X n), x ∈ cubeBoundary (n+1) → H (t,x) ∈ cubeBoundary (n+1) :=
    cubeMoveHomotopy_boundary n a ha
  have h0 : endpointPair H h time0 = PairMap.id (X n) (cubeBoundary (n+1)) := by
    apply PairMap.ext_hom
    ext x : 1
    exact cubeMoveHomotopy_bottom a ha x
  have h1 : endpointPair H h time1 = moveBoundaryPair n a ha := by
    apply PairMap.ext_hom
    ext x : 1
    exact cubeMoveHomotopy_top a ha x
  rw [relativeEndpointMap_eq H h _ _ h0 h1 k,relativeHomologyMap_id]

theorem centerIncl_chain :
    relativeChainMap (centerIncl n) = (boundaryPunctureEquiv n).hom := by
  rw [boundaryPuncture_hom]
  apply HomologicalComplex.hom_f_injective
  funext k
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  obtain ⟨z,rfl⟩ := (imageSub (X n) (cubeBoundary (n+1)) k).mkQ_surjective x
  change relativeMapDegree (centerIncl n) k ((imageSub (X n) (cubeBoundary (n+1)) k).mkQ z) =
    (imageSub (X n) (puncturedSet n) k).mkQ z
  rw [relativeMap_mkQ]
  exact congrArg ((imageSub (X n) (puncturedSet n) k).mkQ)
    (congrArg (fun g : absC (X n) ⟶ absC (X n) => g.f k z) (singularF.map_id (X n)))

theorem interior_square (k : ℕ) :
    (boundaryPunctureHomologyIso n k).hom ≫ (movePointIso n a ha k).hom =
      relativeHomologyMap (pointIncl n a ha) k := by
  have h : PairMap.comp (centerIncl n) (movePointPair n a ha) =
      PairMap.comp (moveBoundaryPair n a ha) (pointIncl n a ha) := by
    apply PairMap.ext_hom
    simp [PairMap.comp,centerIncl,pointIncl,movePointPair,moveBoundaryPair]
  have h' := congrArg (fun f => relativeHomologyMap f k) h
  rw [relativeHomologyMap_comp,relativeHomologyMap_comp,moveBoundary_homology_id,
    Category.id_comp] at h'
  change relativeHomologyMap (centerIncl n) k ≫ (movePointIso n a ha k).hom = _ at h'
  unfold relativeHomologyMap at h'
  rw [centerIncl_chain] at h'
  exact h'

def interiorOrientedIso (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology (X n) (interiorPuncture n a ha) (n+1) ≅ Coeff :=
  (movePointIso n a ha (n+1)).symm ≪≫ actualLocalOrientedIso n ε hp hε

def interiorOrderedClass (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology (X n) (interiorPuncture n a ha) (n+1) :=
  (movePointIso n a ha (n+1)).hom (punctureClass n ε hp hε)

theorem interiorOrderedClass_unit (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (interiorOrientedIso n a ha ε hp hε).hom (interiorOrderedClass n a ha ε hp hε) = 1 := by
  change (actualLocalOrientedIso n ε hp hε).hom
    ((movePointIso n a ha (n+1)).inv ((movePointIso n a ha (n+1)).hom (punctureClass n ε hp hε))) = 1
  have he := congrArg (fun f => f (punctureClass n ε hp hε)) (movePointIso n a ha (n+1)).hom_inv_id
  change (movePointIso n a ha (n+1)).inv ((movePointIso n a ha (n+1)).hom (punctureClass n ε hp hε)) = _ at he
  rw [he]
  exact actualLocalOrientedIso_unit n ε hp hε

def commonBoundaryClass (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology (X n) (cubeBoundary (n+1)) (n+1) :=
  (boundaryPunctureHomologyIso n (n+1)).inv (punctureClass n ε hp hε)

theorem commonBoundaryClass_restrict (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (pointIncl n a ha) (n+1) (commonBoundaryClass n ε hp hε) =
      interiorOrderedClass n a ha ε hp hε := by
  rw [← interior_square]
  change (movePointIso n a ha (n+1)).hom
    ((boundaryPunctureHomologyIso n (n+1)).hom
      ((boundaryPunctureHomologyIso n (n+1)).inv (punctureClass n ε hp hε))) = _
  have he := congrArg (fun f => f (punctureClass n ε hp hε)) (boundaryPunctureHomologyIso n (n+1)).inv_hom_id
  change (boundaryPunctureHomologyIso n (n+1)).hom ((boundaryPunctureHomologyIso n (n+1)).inv (punctureClass n ε hp hε)) = _ at he
  rw [he]
  rfl

#print axioms interiorPoint_not_boundary
#print axioms moveTopIso
#print axioms moveTop_maps
#print axioms moveTop_inv_maps
#print axioms movePointIso
#print axioms moveBoundary_homology_id
#print axioms centerIncl_chain
#print axioms interior_square
#print axioms interiorOrientedIso
#print axioms interiorOrderedClass_unit
#print axioms commonBoundaryClass_restrict
end
end WST.Hodge.CubeInteriorOrientation
