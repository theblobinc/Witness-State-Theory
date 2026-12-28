import HodgeCubeRadialHomotopy
import HodgeNestedRelativeComparison

/-! Actual pair support for punctured-cube deformation. Both its pulled
cubical boundary and its pulled open collar are preserved by the
straight radial homotopy, whose endpoint lands in the pulled boundary.
This supplies exact geometric inputs to a separate relative prism
comparison, not the prism theorem itself. -/
noncomputable section
namespace WST.Hodge.CubePuncturePairSupport
open CategoryTheory Convexity
open WST.Hodge.AffineSimplex WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.OpenFamilyKernel
open WST.Hodge.RelativePairMap WST.Hodge.RelativeSingularCohomology

abbrev X (n : ℕ) := cubeTop (n+1)
abbrev P (n : ℕ) := TopCat.of (puncturedSet n)
abbrev boundaryPull (n : ℕ) : Set (P n) :=
  pull (X n) (puncturedSet n) (cubeBoundary (n+1))
abbrev collarPull (n : ℕ) (ε : ℝ) : Set (P n) :=
  pull (X n) (puncturedSet n) (collarUnion (n+1) ε)

theorem boundary_subset_puncture (n : ℕ) : cubeBoundary (n+1) ⊆ puncturedSet n := by
  intro x hx
  change 0 < radius x
  rw [(radius_eq_one_iff_boundary x).mpr hx]
  norm_num

theorem collar_subset_puncture (n : ℕ) (ε : ℝ) (hε : ε < 1/2) :
    collarUnion (n+1) ε ⊆ puncturedSet n := by
  intro x hx
  change 0 < radius x
  exact (show 0 < 1-2*ε by linarith).trans ((collarUnion_iff_radius ε x).mp hx)

theorem pull_boundary_fixed (n : ℕ) (t : Δ 1) (x : puncturedSet n)
    (hx : x ∈ boundaryPull n) : puncturedStraight n (t,x) = x := by
  let y : cubeBoundary (n+1) := ⟨x.val,hx⟩
  have hy : boundaryIntoPuncture n y = x := Subtype.ext rfl
  rw [← hy,puncturedStraight_fixes_boundary]

theorem pull_boundary_preserved (n : ℕ) (t : Δ 1) (x : puncturedSet n)
    (hx : x ∈ boundaryPull n) : puncturedStraight n (t,x) ∈ boundaryPull n := by
  rw [pull_boundary_fixed n t x hx]
  exact hx

theorem pull_collar_preserved (n : ℕ) (ε : ℝ) (t : Δ 1) (x : puncturedSet n)
    (hx : x ∈ collarPull n ε) : puncturedStraight n (t,x) ∈ collarPull n ε := by
  change (puncturedStraight n (t,x)).val ∈ collarUnion (n+1) ε
  apply (collarUnion_iff_radius ε _).mpr
  exact ((collarUnion_iff_radius ε x.val).mp hx).trans_le
    (puncturedStraight_radius_ge n t x)

theorem endpoint_boundary (n : ℕ) (x : puncturedSet n) :
    puncturedStraight n (v1,x) ∈ boundaryPull n := by
  rw [puncturedStraight_top]
  exact (puncturedRadialToBoundary n x).property

theorem endpoint_collar (n : ℕ) (ε : ℝ) (hp : 0 < ε) (x : puncturedSet n) :
    puncturedStraight n (v1,x) ∈ collarPull n ε :=
  boundary_subset_collar n ε hp (endpoint_boundary n x)

def punctureEndpoint (n : ℕ) : P n ⟶ P n :=
  TopCat.ofHom ((boundaryIntoPuncture n).comp (puncturedRadialToBoundary n))

theorem punctureEndpoint_eq (n : ℕ) (x : P n) :
    punctureEndpoint n x = puncturedStraight n (v1,x) :=
  (puncturedStraight_top n x).symm

def boundaryEndpointPair (n : ℕ) : PairMap (P n) (boundaryPull n) (P n) (boundaryPull n) :=
  ⟨punctureEndpoint n,fun x _ => (by rw [punctureEndpoint_eq]; exact endpoint_boundary n x)⟩

def collarEndpointPair (n : ℕ) (ε : ℝ) (hp : 0 < ε) :
    PairMap (P n) (collarPull n ε) (P n) (collarPull n ε) :=
  ⟨punctureEndpoint n,fun x _ => (by rw [punctureEndpoint_eq]; exact endpoint_collar n ε hp x)⟩

/-- An actual pair map with whole image in the target denominator
subspace induces the zero map of actual relative singular complexes. -/
theorem relativeMap_all_zero {T Y : TopCat.{0}} {A : Set T} {B : Set Y}
    (f : PairMap T A Y B) (hf : ∀ x, f.hom x ∈ B) :
    relativeChainMap f = 0 := by
  let lift : T ⟶ TopCat.of B := TopCat.ofHom ⟨fun x => ⟨f.hom x,hf x⟩,
    f.hom.hom.continuous.subtype_mk _⟩
  have hl : lift ≫ inclusion Y B = f.hom := by ext x; rfl
  apply HomologicalComplex.hom_f_injective
  funext k
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (imageSub T A k).mkQ_surjective z
  change relativeMapDegree f k ((imageSub T A k).mkQ x) = 0
  rw [relativeMap_mkQ]
  have hc : singularF.map f.hom = singularF.map lift ≫ inclusionChains Y B := by
    change singularF.map f.hom = singularF.map lift ≫ singularF.map (inclusion Y B)
    rw [← Functor.map_comp,hl]
  have he := congrArg (fun g : absC T ⟶ absC Y => g.f k x) hc
  change (singularF.map f.hom).f k x =
    inc Y B k ((singularF.map lift).f k x) at he
  rw [he]
  exact WST.Hodge.RelativePairDegreewiseExact.quotient_kills_inclusion Y B k ((singularF.map lift).f k x)

theorem boundaryEndpoint_zero (n : ℕ) :
    relativeChainMap (boundaryEndpointPair n) = 0 :=
  relativeMap_all_zero (boundaryEndpointPair n) (fun x => by
    change punctureEndpoint n x ∈ boundaryPull n
    rw [punctureEndpoint_eq]
    exact endpoint_boundary n x)

theorem collarEndpoint_zero (n : ℕ) (ε : ℝ) (hp : 0 < ε) :
    relativeChainMap (collarEndpointPair n ε hp) = 0 :=
  relativeMap_all_zero (collarEndpointPair n ε hp) (fun x => by
    change punctureEndpoint n x ∈ collarPull n ε
    rw [punctureEndpoint_eq]
    exact endpoint_collar n ε hp x)

#print axioms punctureEndpoint_eq
#print axioms relativeMap_all_zero
#print axioms boundaryEndpoint_zero
#print axioms collarEndpoint_zero
#print axioms boundary_subset_puncture
#print axioms collar_subset_puncture
#print axioms pull_boundary_fixed
#print axioms pull_boundary_preserved
#print axioms pull_collar_preserved
#print axioms endpoint_boundary
#print axioms endpoint_collar
end WST.Hodge.CubePuncturePairSupport
