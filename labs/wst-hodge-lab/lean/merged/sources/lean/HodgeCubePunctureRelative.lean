import HodgeCubePuncturePairSupport
import HodgeGeneralPrismRelative

/-! Actual punctured cube relative contraction and nested comparison:
the signed geometric prism transports the actual radial deformation,
its endpoint map is literally zero in the relative quotient, and
the nested split exact comparison identifies the full cube boundary
(and collar) pair with the actual punctured cube pair in all degrees.
Integral cochain comparison is the dual of the actual chain map. -/
noncomputable section
namespace WST.Hodge.CubePunctureRelative
open CategoryTheory Convexity
open WST.Hodge.AffineSimplex WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubePuncturePairSupport WST.Hodge.RelativePairMap
open WST.Hodge.RelativeSingularCohomology WST.Hodge.NestedRelativeComparison
open WST.Hodge.SmallRelativeIntegralCochains
open WST.Hodge.GeneralPrismRelative WST.Hodge.GeneralPrismFaces

def boundaryContraction (n : ℕ) :
    Homotopy (𝟙 (relativeComplex (P n) (boundaryPull n))) 0 := by
  let H : C(Δ 1 × P n,P n) := puncturedStraight n
  let hp : ∀ (t : Δ 1) (x : P n), x ∈ boundaryPull n → H (t,x) ∈ boundaryPull n :=
    pull_boundary_preserved n
  have h0 : endpointPair H hp time0 = PairMap.id (P n) (boundaryPull n) := by
    apply PairMap.ext_hom
    ext x : 1
    exact puncturedStraight_bottom n x
  have h1 : endpointPair H hp time1 = boundaryEndpointPair n := by
    apply PairMap.ext_hom
    ext x : 1
    exact (punctureEndpoint_eq n x).symm
  have h := actualRelativeHomotopy (X := P n) (Y := P n) (A := boundaryPull n) (B := boundaryPull n) H hp
  rw [h0,h1,relativeChainMap_id,boundaryEndpoint_zero] at h
  exact h.symm

def collarContraction (n : ℕ) (ε : ℝ) (hpε : 0 < ε) :
    Homotopy (𝟙 (relativeComplex (P n) (collarPull n ε))) 0 := by
  let H : C(Δ 1 × P n,P n) := puncturedStraight n
  let hp : ∀ (t : Δ 1) (x : P n), x ∈ collarPull n ε → H (t,x) ∈ collarPull n ε :=
    pull_collar_preserved n ε
  have h0 : endpointPair H hp time0 = PairMap.id (P n) (collarPull n ε) := by
    apply PairMap.ext_hom
    ext x : 1
    exact puncturedStraight_bottom n x
  have h1 : endpointPair H hp time1 = collarEndpointPair n ε hpε := by
    apply PairMap.ext_hom
    ext x : 1
    exact (punctureEndpoint_eq n x).symm
  have h := actualRelativeHomotopy (X := P n) (Y := P n) (A := collarPull n ε) (B := collarPull n ε) H hp
  rw [h0,h1,relativeChainMap_id,collarEndpoint_zero] at h
  exact h.symm

def boundaryPunctureEquiv (n : ℕ) :
    HomotopyEquiv (relativeComplex (X n) (cubeBoundary (n+1)))
      (relativeComplex (X n) (puncturedSet n)) :=
  nestedComparisonEquiv (X n) (puncturedSet n) (cubeBoundary (n+1))
    (boundary_subset_puncture n) (boundaryContraction n)

def collarPunctureEquiv (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    HomotopyEquiv (relativeComplex (X n) (collarUnion (n+1) ε))
      (relativeComplex (X n) (puncturedSet n)) :=
  nestedComparisonEquiv (X n) (puncturedSet n) (collarUnion (n+1) ε)
    (collar_subset_puncture n ε hε) (collarContraction n ε hp)

theorem boundaryPuncture_hom (n : ℕ) :
    (boundaryPunctureEquiv n).hom = rightChains (X n) (puncturedSet n)
      (cubeBoundary (n+1)) (boundary_subset_puncture n) := rfl

theorem collarPuncture_hom (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (collarPunctureEquiv n ε hp hε).hom = rightChains (X n) (puncturedSet n)
      (collarUnion (n+1) ε) (collar_subset_puncture n ε hε) := rfl

def boundaryPunctureHomologyIso (n k : ℕ) :
    (relativeComplex (X n) (cubeBoundary (n+1))).homology k ≅
      (relativeComplex (X n) (puncturedSet n)).homology k :=
  (boundaryPunctureEquiv n).toHomologyIso k

def collarPunctureHomologyIso (n k : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (relativeComplex (X n) (collarUnion (n+1) ε)).homology k ≅
      (relativeComplex (X n) (puncturedSet n)).homology k :=
  (collarPunctureEquiv n ε hp hε).toHomologyIso k

def boundaryPunctureCochainEquiv (n : ℕ) :
    HomotopyEquiv (dualComplex (relativeComplex (X n) (puncturedSet n)))
      (dualComplex (relativeComplex (X n) (cubeBoundary (n+1)))) :=
  dualHomotopyEquiv (boundaryPunctureEquiv n)

def collarPunctureCochainEquiv (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    HomotopyEquiv (dualComplex (relativeComplex (X n) (puncturedSet n)))
      (dualComplex (relativeComplex (X n) (collarUnion (n+1) ε))) :=
  dualHomotopyEquiv (collarPunctureEquiv n ε hp hε)

def boundaryPunctureCohomologyIso (n k : ℕ) :
    (dualComplex (relativeComplex (X n) (puncturedSet n))).homology k ≅
      (dualComplex (relativeComplex (X n) (cubeBoundary (n+1)))).homology k :=
  (boundaryPunctureCochainEquiv n).toHomologyIso k

def collarPunctureCohomologyIso (n k : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (dualComplex (relativeComplex (X n) (puncturedSet n))).homology k ≅
      (dualComplex (relativeComplex (X n) (collarUnion (n+1) ε))).homology k :=
  (collarPunctureCochainEquiv n ε hp hε).toHomologyIso k

#print axioms boundaryContraction
#print axioms collarContraction
#print axioms boundaryPunctureEquiv
#print axioms collarPunctureEquiv
#print axioms boundaryPuncture_hom
#print axioms collarPuncture_hom
#print axioms boundaryPunctureHomologyIso
#print axioms collarPunctureHomologyIso
#print axioms boundaryPunctureCochainEquiv
#print axioms collarPunctureCochainEquiv
#print axioms boundaryPunctureCohomologyIso
#print axioms collarPunctureCohomologyIso
end WST.Hodge.CubePunctureRelative
