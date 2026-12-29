import HodgeGeneralPrismRelative

/-! Actual relative homology naturality under a genuine continuous
pair homotopy. The endpoint maps are those of the already-qualified
actual signed relative prism. In particular any selected ordered
class and any integral evaluation of its transported homology class
are unchanged. No orientation rank or chart equality is assumed. -/
namespace WST.Hodge.RelativeHomotopyNaturality
open CategoryTheory AlgebraicTopology
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
noncomputable section

variable {X Y : TopCat.{0}} {A : Set X} {B : Set Y}

theorem relativeHomotopyMap_eq {f g : PairMap X A Y B}
    (h : Homotopy (relativeChainMap f) (relativeChainMap g)) (n : ℕ) :
    relativeHomologyMap f n = relativeHomologyMap g n :=
  h.homologyMap_eq n

theorem actualEndpointHomology_eq (H : C(Δ 1 × X,Y))
    (h : ∀ (t : Δ 1) (x : X), x ∈ A → H (t,x) ∈ B) (n : ℕ) :
    relativeHomologyMap (endpointPair H h time1) n =
      relativeHomologyMap (endpointPair H h time0) n :=
  relativeHomotopyMap_eq (actualRelativeHomotopy H h) n

/-- The same result with arbitrary declared endpoints, provided their
actual pair maps are the two endpoints of the supplied homotopy. -/
theorem relativeEndpointMap_eq (H : C(Δ 1 × X,Y))
    (h : ∀ (t : Δ 1) (x : X), x ∈ A → H (t,x) ∈ B)
    (f g : PairMap X A Y B)
    (h0 : endpointPair H h time0 = f)
    (h1 : endpointPair H h time1 = g) (n : ℕ) :
    relativeHomologyMap g n = relativeHomologyMap f n := by
  have he := actualEndpointHomology_eq H h n
  rw [h0,h1] at he
  exact he

/-- Ordered class transport retains its actual selected class map;
no arbitrary replacement by a signed isomorphism. -/
theorem relativeOrderedClassMap_eq {f g : PairMap X A Y B}
    (h : Homotopy (relativeChainMap f) (relativeChainMap g)) (n : ℕ)
    (z : Coeff ⟶ relativeHomology X A n) :
    z ≫ relativeHomologyMap f n = z ≫ relativeHomologyMap g n := by
  rw [relativeHomotopyMap_eq h n]

theorem relativeOrderedEvaluation_eq {f g : PairMap X A Y B}
    (h : Homotopy (relativeChainMap f) (relativeChainMap g)) (n : ℕ)
    (z : Coeff ⟶ relativeHomology X A n)
    (φ : relativeHomology Y B n ⟶ Coeff) :
    z ≫ relativeHomologyMap f n ≫ φ = z ≫ relativeHomologyMap g n ≫ φ := by
  rw [relativeHomotopyMap_eq h n]

#print axioms relativeHomotopyMap_eq
#print axioms actualEndpointHomology_eq
#print axioms relativeEndpointMap_eq
#print axioms relativeOrderedClassMap_eq
#print axioms relativeOrderedEvaluation_eq
end
end WST.Hodge.RelativeHomotopyNaturality
